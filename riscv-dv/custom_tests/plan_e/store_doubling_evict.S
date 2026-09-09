# store_doubling_evict — DEFINITIVE reproduction: write a memcpy-style pattern,
# FORCE the line out to DRAM via cache eviction (conflicting aliases), then read
# it back (a MISS that refills from true DRAM). This bypasses store->load
# forwarding and cache-hit read-back, so it observes exactly what LANDED IN DRAM —
# mirroring the silicon evidence (reading __log_buf directly from DRAM via JTAG).
#
# Dcache geometry: 32B lines, 128 sets, index = paddr[11:5], 2-way.
# Conflicting addresses share paddr[11:5]; addresses 0x1000 apart alias the same
# set. 3+ touches to one set evict the LRU way -> writeback to DRAM.
#
# Region: copy a 51-byte string into 0x80130000 (set S). Then touch
# 0x80131000, 0x80132000, 0x80133000 (same set S, different tags) to evict
# 0x80130000's line to DRAM. Then read 0x80130000.. back (refill from DRAM) and
# require exact pattern + guard 0xEE past the 51-byte end.
#
# PASS = gp==1.

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    li   s0, 0x80100000        # SRC base
    li   gp, 0

    # source pattern: 64 bytes value=(i+1)
    li   t1, 0
    li   t2, 64
sf:
    bge  t1, t2, sfd
    add  t3, s0, t1
    addi t4, t1, 1
    andi t4, t4, 0xFF
    sb   t4, 0(t3)
    addi t1, t1, 1
    j    sf
sfd:

    li   s1, 0x80130000        # DST (set S)
    # guard 64 bytes 0xEE
    li   t1, 0
    li   t2, 64
    li   t6, 0xEE
g:
    bge  t1, t2, gd
    add  t3, s1, t1
    sb   t6, 0(t3)
    addi t1, t1, 1
    j    g
gd:
    # memcpy 51 bytes: 6 sd + sh + sb
    li   t1, 0
    li   t2, 48
mb:
    bge  t1, t2, mt
    add  t3, s0, t1
    add  t4, s1, t1
    ld   t6, 0(t3)
    sd   t6, 0(t4)
    addi t1, t1, 8
    j    mb
mt:
    add  t3, s0, t1
    add  t4, s1, t1
    lh   t6, 0(t3)
    sh   t6, 0(t4)            # trailing halfword (doubling-prone)
    addi t1, t1, 2
    add  t3, s0, t1
    add  t4, s1, t1
    lb   t6, 0(t3)
    sb   t6, 0(t4)           # final byte

    fence rw, rw

    # ---- FORCE EVICTION: touch 3 aliasing lines (same set, diff tag) ----
    # store to each so they occupy the 2 ways and push 0x80130000 out.
    li   t5, 0xAA
    li   t3, 0x80131000
    sb   t5, 0(t3)
    li   t3, 0x80132000
    sb   t5, 0(t3)
    li   t3, 0x80133000
    sb   t5, 0(t3)
    li   t3, 0x80134000
    sb   t5, 0(t3)
    li   t3, 0x80135000
    sb   t5, 0(t3)
    fence rw, rw

    # ---- read back 0x80130000 (now a MISS -> refill from DRAM) ----
    li   t1, 0
    li   t2, 51
rv:
    bge  t1, t2, rvg
    add  t3, s0, t1
    add  t4, s1, t1
    lbu  t5, 0(t3)           # expected = source
    lbu  t6, 0(t4)           # got from DRAM
    bne  t5, t6, fail
    addi t1, t1, 1
    j    rv
rvg:
    # guard bytes 51,52,53 from DRAM must still be 0xEE (no trailing doubling)
    li   t2, 0xEE
    add  t4, s1, t1          # @51
    lbu  t6, 0(t4)
    bne  t2, t6, fail
    addi t4, t4, 1
    lbu  t6, 0(t4)           # @52
    bne  t2, t6, fail
    addi t4, t4, 1
    lbu  t6, 0(t4)           # @53
    bne  t2, t6, fail

all_pass:
    li   gp, 1
fail:
    j    done
done:
    ecall

.align 2
mtvec_handler:
    j    mtvec_handler
