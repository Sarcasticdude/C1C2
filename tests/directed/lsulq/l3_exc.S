# L3: precise exceptions right behind queued loads. Each case issues 4 hot loads, then a
# faulting instruction; the handler checks mcause, mepc (the faulting instruction itself)
# and mtval, then skips it. The queued loads' values are checked after the handler.
#   misaligned load (4), illegal instruction (2), load access fault at an unmapped PA (5),
#   store access fault (7) and a misaligned load with the queue full.
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches/wrong trap state, s2 (x18) = traps taken
#include "common.h"
.macro QLOADS
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    ld   a2, 16(s5)
    ld   a3, 24(s5)
.endm
.macro QCHECK
    EXPECT a0, 0
    EXPECT a1, 1
    EXPECT a2, 2
    EXPECT a3, 3
.endm
# CASE cause, tval-expected-reg : arm the expectation (s8 = cause, s9 = mepc, s10 = tval)
.macro ARM cause, label, tval
    li   s8, \cause
    la   s9, \label
    li   s10, \tval
.endm
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    FILL BUF, 8, 64
    li   s5, BUF

    ARM  4, f1, BUF+1
    QLOADS
f1: ld   t0, 1(s5)              # misaligned
    QCHECK

    ARM  2, f2, 0
    QLOADS
f2: .word 0x00000000            # illegal (tval: 0 or the instruction bits = 0)
    QCHECK

    ARM  5, f3, 0x10
    QLOADS
    li   t1, 0x10
f3: ld   t0, 0(t1)              # PA 0x10: no PMA region -> load access fault
    QCHECK

    ARM  7, f4, 0x18
    QLOADS
    li   t1, 0x18
f4: sd   t0, 0(t1)              # store access fault behind queued loads
    QCHECK

    ARM  4, f5, BUF+3
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    ld   a2, 16(s5)
    ld   a3, 24(s5)
    ld   a4, 32(s5)
    ld   a5, 40(s5)
    ld   a6, 48(s5)
    ld   a7, 56(s5)
f5: lw   t0, 3(s5)              # misaligned, queue full in front
    QCHECK
    EXPECT a4, 4
    EXPECT a5, 5
    EXPECT a6, 6
    EXPECT a7, 7

    li   t0, 5
    beq  s2, t0, 1f
    addi s4, s4, 1              # wrong number of traps
1:  PASS_EXIT

    .align 6
trap_vec:
    addi s2, s2, 1
    csrr t3, mcause
    beq  t3, s8, 1f
    addi s4, s4, 1
1:  csrr t3, mepc
    beq  t3, s9, 2f
    addi s4, s4, 1
2:  li   t4, 2
    beq  s8, t4, 3f             # illegal: tval may be 0 or the bits; skip the check
    csrr t3, mtval
    beq  t3, s10, 3f
    addi s4, s4, 1
3:  csrr t3, mepc
    addi t3, t3, 4
    csrw mepc, t3
    li   s8, -1                 # any second trap for the same case is wrong
    mret
