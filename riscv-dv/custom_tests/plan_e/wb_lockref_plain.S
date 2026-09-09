# wb_lockref_plain — directed repro of the LATE-init lockref/refcount 32-bit
# COUNT corruption, using the REAL kernel access shape that amo_evict_interleave
# did NOT cover: a PLAIN (non-atomic) lw/addi/sw read-modify-write counter, with
# the counter's 32B L2 line REPEATEDLY DIRTY-EVICTED and REFILLED *between* the
# lw and the sw of each iteration by interleaved same-set evictor stores.
#
# WHY this is the uncovered pattern:
#   - amo_evict_interleave used amoadd.w (the LSU AMO RMW path, lsu.sv:134-141
#     latched ack). lockref/refcount in Linux update the COUNT field with a plain
#     load + store under a spinlock — that is the NORMAL load + NORMAL store path
#     (the one Common Issue #6 / LDRET_ACKLATCH is about), not the AMO path.
#   - Here the evictor sweep is placed BETWEEN the lw and the sw, so the line is
#     guaranteed dirty-evicted-then-refilled across the RMW window: the sw must
#     write back into a line that was just refilled, and the NEXT iteration's lw
#     reads a line that may have been refilled from the just-written-back copy.
#     If the L2 load-return high-word (or any word) is corrupted on a refill-hit,
#     or a writeback word is dropped, the running count diverges.
#
# L2 geometry (l2_cache_core_vipt.sv): 128 sets x 4 ways x 32B line.
#   set index = paddr[11:5]. Stride 0x1000 (4KB) = same set, new tag.
#
# Counter CW at 0x80100000 (set 0). Evictors EVICT0.. at 0x80110000 +k*0x1000
# (also set 0, distinct tags). KEV=6 (> 4 ways) forces CW eviction every pass.
#
# PASS (gp=1): CW == N (each iter adds 1).  FAIL gp=2: CW mismatch (got in t1).

.section .text
.globl _start
.equ N,        24
.equ CW_ADDR,  0x80100000
.equ EVICT0,   0x80110000
.equ ESTRIDE,  0x1000
.equ KEV,      6

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s2, CW_ADDR
    sw      x0, 0(s2)              # CW = 0
    li      s4, N
    li      s5, 0                  # i = 0

loop:
    # ---- plain (non-atomic) RMW of the 32-bit count ----
    lw      t0, 0(s2)              # read count
    addi    t0, t0, 1              # +1

    # ---- evictor sweep BETWEEN read and write: dirty-evict CW's line ----
    li      t4, EVICT0
    li      t1, ESTRIDE
    li      t2, KEV
ev_loop:
    sd      s5, 0(t4)              # dirty store -> forces dirty-writeback eviction
    add     t4, t4, t1
    addi    t2, t2, -1
    bnez    t2, ev_loop

    sw      t0, 0(s2)             # write back the incremented count (line refilled)

    addi    s5, s5, 1
    bne     s5, s4, loop

    # ---- verify ----
    lw      t1, 0(s2)
    li      t2, N
    bne     t1, t2, fail_cw

    li      gp, 1
    j       done
fail_cw:
    li      gp, 2
    j       done
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
