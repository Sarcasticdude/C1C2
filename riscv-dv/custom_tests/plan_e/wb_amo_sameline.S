# wb_amo_sameline — directed repro #5: amoadd.w on ONE word of a 32B line while
# OTHER words in the SAME line are concurrently stored AND the line is evicted/
# refilled. amo_evict_interleave kept the AMO counter ALONE in its line and put
# the evictors in OTHER lines, so the AMO line itself was only ever read/written
# by the AMO. THIS test puts the AMO counter and a separately-stored neighbor in
# the SAME 32B line, so:
#   - the AMO RMW reads/writes word0, while
#   - a plain sw updates word1 of the same line each iter, AND
#   - the line is dirty-evicted/refilled by a same-set sweep.
# This stresses the 64-bit L2 return word-stitch + the line writeback MERGE when
# an AMO word and a normal-store word coexist in one evicted line (the high/low
# word stitching on the 256-bit refill/evict bus). Also runs an amoadd.d on a
# doubleword in the same line (exercises full 64-bit AMO return high word).
#
# Layout in one 32B line at BASE (set 0):
#   word0  @ BASE+0  : AW  (amoadd.w +1 each iter)        expect N
#   word1  @ BASE+4  : NB  (plain sw, set to i each iter)  expect N-1 at end
#   dword  @ BASE+8  : AD  (amoadd.d +0x100000007 each)    expect N*0x100000007
#
# PASS gp=1: AW==N AND NB==N-1 AND AD==N*0x100000007.
# gp=2 AW bad, gp=3 NB bad (neighbor corrupted by AMO-line writeback),
# gp=4 AD bad (64-bit AMO high word).

.section .text
.globl _start
.equ N,        24
.equ BASE,     0x80100000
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
    li      s2, BASE
    sw      x0, 0(s2)              # AW=0
    sw      x0, 4(s2)              # NB=0
    sd      x0, 8(s2)              # AD=0
    li      s4, N
    li      s5, 0
    li      a0, 1                  # AW delta
    li      a1, 0x100000007        # AD delta (hi word nonzero)

loop:
    amoadd.w a2, a0, (s2)          # word0 AMO RMW
    addi     a3, s2, 4
    sw       s5, 0(a3)             # word1 plain store = i (same line as AMO)
    addi     a3, s2, 8
    amoadd.d a4, a1, (a3)          # dword AMO RMW (same line)

    # evict/refill the whole line
    li      a5, EVICT0
    li      a6, ESTRIDE
    li      a7, KEV
ev_loop:
    sd      s5, 0(a5)
    add     a5, a5, a6
    addi    a7, a7, -1
    bnez    a7, ev_loop

    addi    s5, s5, 1
    bne     s5, s4, loop

    # verify AW
    lw      t1, 0(s2)
    li      t2, N
    bne     t1, t2, fail_aw
    # verify NB (last stored value was N-1)
    lw      t1, 4(s2)
    li      t2, N
    addi    t2, t2, -1
    bne     t1, t2, fail_nb
    # verify AD = N * 0x100000007
    ld      t1, 8(s2)
    li      t2, N
    li      t3, 0x100000007
    mul     t4, t2, t3
    bne     t1, t4, fail_ad

    li      gp, 1
    j       done
fail_aw:
    li      gp, 2
    mv      t6, t1
    j       done
fail_nb:
    li      gp, 3
    mv      t6, t1
    j       done
fail_ad:
    li      gp, 4
    mv      t6, t1
    j       done
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
