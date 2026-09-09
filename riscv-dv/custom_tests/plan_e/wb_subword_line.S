# wb_subword_line — directed repro #3: partial-word (sb/sh) writes to a cache row;
# also store-one-word then load-of-an-ADJACENT-word in the same 32B region
# AFTER eviction. This exercises the L2 read-modify-write merge on a sub-doubleword
# store (store_unit.sv byte-select + the line-merge on writeback) interleaved with
# eviction/refill — a path amo_evict_interleave (full-word amoadd only) never hit.
#
# Layout in one 32B line at BASE (set 0):
#   word0 @ BASE+0  : count A, updated with sb (byte) writes
#   word1 @ BASE+4  : count B, updated with sh (halfword) writes
#   word2 @ BASE+8  : guard   0xDEADBEEF (must never change)
#   word6 @ BASE+24 : count C, updated with sw, then READ BACK via an adjacent
#                     word load to catch a word-stitch/merge error after refill.
#
# Each iter:
#   - lbu/incr/sb on the byte at word0 (wraps mod 256, we keep it small: N<=200)
#   - lhu/incr/sh on the halfword at word1
#   - sw count C at word6
#   - evict/refill the line (same-set sweep)
#   - load word2 (guard) and word6 (C) back; verify mid-stream that guard intact
#
# PASS gp=1: A==N&0xFF, B==N, C==N, guard==0xDEADBEEF at the end.
# gp=2 A bad, gp=3 B bad, gp=4 C bad, gp=5 guard corrupted (the killer: a sub-word
# store to one word corrupting an adjacent word in the same line on writeback).

.section .text
.globl _start
.equ N,        24
.equ BASE,     0x80100000
.equ EVICT0,   0x80110000
.equ ESTRIDE,  0x1000
.equ KEV,      6
.equ GUARD,    0xDEADBEEF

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
    sw      x0, 0(s2)              # A=0
    sw      x0, 4(s2)              # B=0
    li      t0, GUARD
    sw      t0, 8(s2)              # guard
    sw      x0, 24(s2)             # C=0
    li      s4, N
    li      s5, 0

loop:
    # A: byte RMW
    lbu     t0, 0(s2)
    addi    t0, t0, 1
    sb      t0, 0(s2)
    # B: halfword RMW
    lhu     t0, 4(s2)
    addi    t0, t0, 1
    sh      t0, 4(s2)
    # C: word RMW
    lw      t0, 24(s2)
    addi    t0, t0, 1
    sw      t0, 24(s2)

    # evict/refill the whole line
    li      a4, EVICT0
    li      a5, ESTRIDE
    li      a6, KEV
ev_loop:
    sd      s5, 0(a4)
    add     a4, a4, a5
    addi    a6, a6, -1
    bnez    a6, ev_loop

    # mid-stream guard check after refill: word2 must still be GUARD.
    # lwu (zero-extend): GUARD has bit31 set; signed lw would sign-extend and
    # mismatch the zero-extended li — a compare artifact, NOT data corruption.
    lwu     t1, 8(s2)
    li      t2, GUARD
    bne     t1, t2, fail_guard

    addi    s5, s5, 1
    bne     s5, s4, loop

    # final verify
    lbu     t1, 0(s2)
    li      t2, N
    andi    t2, t2, 0xFF
    bne     t1, t2, fail_a
    lhu     t1, 4(s2)
    li      t2, N
    bne     t1, t2, fail_b
    lw      t1, 24(s2)
    li      t2, N
    bne     t1, t2, fail_c

    li      gp, 1
    j       done
fail_a:
    li      gp, 2
    j       done
fail_b:
    li      gp, 3
    j       done
fail_c:
    li      gp, 4
    j       done
fail_guard:
    li      gp, 5
    mv      t6, t1
    j       done
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
