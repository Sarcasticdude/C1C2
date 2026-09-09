# amo_evict_interleave — Candidate #1 directed test for the prod14 atomic-count
# corruption. Reproduces the signature: a 32-bit AND a 64-bit atomically-updated
# counter, each living in a cache line that is REPEATEDLY EVICTED/REFILLED by
# interleaved accesses to OTHER lines that map to the SAME L2 SET, while the AMO
# read-modify-write happens. If the AMO RMW reads stale data after an eviction,
# or its writeback is dropped when its line is concurrently evicted/refilled, the
# accumulated count will NOT equal the expected N*delta.
#
# L2 geometry (l2_cache_core_vipt.sv:135): 128 sets x 4 ways x 32B line.
#   set index = paddr[11:5]  (line = 32B, 128 sets -> 7 index bits at [11:5]).
#   Two addresses collide in the same set iff they share paddr[11:5] and differ
#   in paddr[>=12]. Stride 0x1000 (4KB) lands in the SAME set, different tag ->
#   forces way allocation/eviction once >4 distinct tags touch one set.
#
# Sequence per iteration i (loop N times):
#   1. amoadd.w on the 32-bit counter  CW (line A, set S)
#   2. amoadd.d on the 64-bit counter  CD (line B, set S, i.e. CW+0x20 stays in
#      set S only if [11:5] equal -> we put CD in a DIFFERENT set to also test a
#      second line; primary collision pressure is the EVICTOR sweep below)
#   3. touch K=6 evictor lines E0..E5, all in set S of CW, each 0x1000 apart, with
#      a store (dirties them, forcing dirty-writeback eviction = STATE_EVICT path).
#      With 4 ways and >4 tags hitting set S, every pass evicts CW's line and the
#      next amoadd.w must REFILL it. This is the atomic-x-eviction interaction the
#      isolated riscv_amo_test never exercises (it keeps the AMO line resident).
#
# PASS (gp=1): CW == N*0x10  AND  CD == N*0x100000007  (64-bit, exercises hi word).
# FAIL ids: gp=2 CW mismatch (32-bit atomic corrupted)
#           gp=3 CD mismatch (64-bit atomic corrupted)
#
# All addresses are DDR (cacheable) and identity-mapped (M-mode, no paging), so
# paddr == vaddr and the set/tag analysis above is exact.

.section .text
.globl _start
.equ N,        256
.equ CW_ADDR,  0x80100000          # 32-bit counter line (set S = bits[11:5]=0)
.equ CD_ADDR,  0x80101000          # 64-bit counter (different set, also swept-adjacent)
.equ EVICT0,   0x80110000          # evictor base: set S of CW (bits[11:5]==0), tag differs
.equ ESTRIDE,  0x1000              # 4KB stride -> same set, new tag each step
.equ KEV,      6                   # number of evictor lines per pass (> 4 ways)

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # zero both counters
    li      s2, CW_ADDR
    sw      x0, 0(s2)
    li      s3, CD_ADDR
    sd      x0, 0(s3)

    li      s4, N                   # iteration count
    li      s5, 0                   # i = 0

    li      a0, 0x10                # 32-bit add delta
    li      a6, 0x100000007         # 64-bit add delta (hi word non-zero!)

loop:
    # 1) 32-bit atomic increment on CW
    amoadd.w a1, a0, (s2)

    # 2) 64-bit atomic increment on CD
    amoadd.d a3, a6, (s3)

    # 3) evictor sweep: KEV dirtying stores to set S of CW, 4KB apart.
    #    t4 = running evictor address; t2 = remaining count.
    li      t4, EVICT0
    li      t1, ESTRIDE
    li      t2, KEV
ev_loop:
    sd      s5, 0(t4)               # dirty store (value = i, irrelevant)
    add     t4, t4, t1              # next evictor line (+4KB -> same set, new tag)
    addi    t2, t2, -1
    bnez    t2, ev_loop

    addi    s5, s5, 1
    bne     s5, s4, loop

    # ---- verify 32-bit counter ----
    lw      t1, 0(s2)               # signed lw -> compare low 32 bits
    li      t2, N
    li      t3, 0x10
    mul     t4, t2, t3              # expected = N*0x10
    # sign-extend expected to match lw (N*0x10 = 0x1000 fits, positive)
    bne     t1, t4, fail_cw

    # ---- verify 64-bit counter ----
    ld      t1, 0(s3)
    li      t2, N
    li      t3, 0x100000007
    mul     t4, t2, t3              # expected = N*0x100000007 (uses hi word)
    bne     t1, t4, fail_cd

    li      gp, 1                   # PASS
    j       done

fail_cw:
    li      gp, 2
    j       done
fail_cd:
    li      gp, 3
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
