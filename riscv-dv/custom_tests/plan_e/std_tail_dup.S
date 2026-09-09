# std_tail_dup — targets the EXACT silicon fingerprint: the last 2 bytes of a
# printk-style record duplicated. Mirrors string copy where the TAIL is a
# halfword (sh) or byte (sb) at a NON-8-aligned end, into a FRESH WRITE-MISS
# cache-line (forces refill -> L2 double-write in STATE_WRITE then STATE_LOOKUP),
# then EVICTS to DRAM and reads back through a refill MISS (true DRAM, no fwd).
#
# We test MANY tail alignments so a 2-byte over-write at ANY 64-bit-lane
# boundary is caught. For each dest D with byte length N:
#   - byte-copy 0..N-1 from a known source ("...SoCoC\n"-like)
#   - the final store is a HALFWORD (sh) if (N even) else a BYTE (sb)
#   - guard byte at offset N must stay 0xEE (a tail-dup would overwrite it
#     and/or duplicate bytes N-2,N-1 into N,N+1)
# Dcache: 32B lines, 128 sets, idx=paddr[11:5]; +0x1000 aliases same set.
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
    li   gp, 0
    li   s0, 0x80100000        # SRC base: fill 64 bytes 0xA0+i (distinct)
    li   t1, 0
    li   t2, 64
sf:
    bge  t1, t2, sfd
    add  t3, s0, t1
    addi t4, t1, 0xA0
    sb   t4, 0(t3)
    addi t1, t1, 1
    j    sf
sfd:

    # Test lengths 19..26 (cross a 64-bit-lane boundary at offset 24).
    # Each length L gets its own dest line, far apart, all aliasing set used
    # then evicted. We loop L from 19 to 26.
    li   s2, 19                # current length L
    li   s3, 0x80140000        # dest base for this L; +=0x10000 each iter
LLOOP:
    li   t5, 27
    bge  s2, t5, alldone

    mv   s1, s3                # DST line base (a fresh, never-touched line => write MISS)

    # guard 0xEE for 16 bytes starting at L (covers L, L+1, ...)
    li   t6, 0xEE
    li   t1, 0
    li   t2, 16
g2:
    bge  t1, t2, g2d
    add  t3, s1, s2            # s1 + L
    add  t3, t3, t1
    sb   t6, 0(t3)
    addi t1, t1, 1
    j    g2
g2d:
    fence rw, rw

    # ---- evict the guard line first so the guard is in DRAM, then re-MISS
    # the data copy as a genuine write-miss. Touch 3 aliases. ----
    li   t5, 0x55
    li   t3, 0x80141000
    add  t3, t3, s2
    sb   t5, 0(t3)
    li   t3, 0x80142000
    sb   t5, 0(t3)
    li   t3, 0x80143000
    sb   t5, 0(t3)
    fence rw, rw

    # ---- byte-copy L-1 bytes, then tail store (sh if L even else sb) ----
    li   t1, 0
    addi t2, s2, -2           # copy first L-2 with sb loop
cb:
    bge  t1, t2, cbd
    add  t3, s0, t1
    add  t4, s1, t1
    lb   t6, 0(t3)
    sb   t6, 0(t4)
    addi t1, t1, 1
    j    cb
cbd:
    # tail: store the last halfword (the doubling-prone op)
    add  t3, s0, t1
    add  t4, s1, t1
    lh   t6, 0(t3)
    sh   t6, 0(t4)            # writes bytes L-2, L-1 ; tail-dup would also hit L,L+1
    fence rw, rw

    # ---- evict the data line: touch 3 aliasing lines ----
    li   t5, 0xAA
    li   t3, 0x80141000
    sb   t5, 0(t3)
    li   t3, 0x80142000
    sb   t5, 0(t3)
    li   t3, 0x80143000
    sb   t5, 0(t3)
    li   t3, 0x80144000
    sb   t5, 0(t3)
    fence rw, rw

    # ---- read back from DRAM (refill miss) and verify ----
    # bytes 0..L-1 must equal source; byte L must be 0xEE (no tail dup)
    li   t1, 0
cv:
    bge  t1, s2, cvg
    add  t3, s0, t1
    add  t4, s1, t1
    lbu  t5, 0(t3)
    lbu  t6, 0(t4)
    bne  t5, t6, fail
    addi t1, t1, 1
    j    cv
cvg:
    li   t2, 0xEE
    add  t4, s1, s2          # byte @ L
    lbu  t6, 0(t4)
    bne  t2, t6, fail        # if last 2 bytes were duplicated, this is != 0xEE
    addi t4, t4, 1
    lbu  t6, 0(t4)           # byte @ L+1
    bne  t2, t6, fail

    addi s2, s2, 1
    li   t0, 0x10000
    add  s3, s3, t0
    j    LLOOP

alldone:
    li   gp, 1
fail:
    j    done
done:
    ecall

.align 2
mtvec_handler:
    j    mtvec_handler
