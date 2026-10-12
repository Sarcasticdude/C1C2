# L14: traps against committed and speculative stores (LSUDQ_CQ), any LSU build.
#  A) an older store, then a faulting instruction, then a younger store. The handler must
#     already see the older store (it retired: committed stores survive the trap) and must NOT
#     see the younger one (it was speculative: dropped). After mret both are re-checked.
#     Faults: illegal instruction (2), misaligned load (4), load access fault (5), store access
#     fault (7); 0..3 nops between the older store and the fault; a variant with 7 older
#     stores in front so the committed queue is full at the trap.
#  B) M-mode timer-interrupt storm (phase sweep, like L2) over a store-heavy loop: every store
#     is read back at once; the handler stores and re-reads its own counter slots.
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches, s2 (x18) = exceptions + interrupts taken
#include "common.h"
#ifndef NIRQ
#define NIRQ 200
#endif
.equ DATA,  0x80070000
.equ HREG,  0x80071000
.equ KMAX,  61
.equ K0,    15

.macro CHK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm

# CASE cause, label, n, new, faulting-instruction...
.macro FCASE cause, n, newv, younger
    li   t0, 0x0BAD0000
    sd   t0, 0(s10)                # older slot: old value
    sd   t0, 0(s6)                 # younger slot: old value
    fence
    li   s11, \newv
    li   s7, 0x0BAD0000
    li   s8, \cause
.endm

    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    li   gp, 0
    li   s10, DATA
    li   s6, DATA + 64             # other line

    # ---- A) faults between an older and a younger store ----
    .irp n, 0, 1, 2, 3
    FCASE 2, \n, 0x2000 + \n
    la   s9, 20f
    li   t0, 0x2000 + \n
    sd   t0, 0(s10)
    .rept \n
    nop
    .endr
20: .word 0x00000000               # illegal
    li   t1, 0x3000 + \n
    sd   t1, 0(s6)
    ld   t2, 0(s6)
    CHK  t2, 0x3000 + \n
    ld   t2, 0(s10)
    CHK  t2, 0x2000 + \n

    FCASE 4, \n, 0x4000 + \n
    la   s9, 21f
    li   t0, 0x4000 + \n
    sd   t0, 0(s10)
    .rept \n
    nop
    .endr
21: ld   t2, 1(s10)                # misaligned load
    li   t1, 0x5000 + \n
    sd   t1, 0(s6)
    ld   t2, 0(s6)
    CHK  t2, 0x5000 + \n

    FCASE 5, \n, 0x6000 + \n
    la   s9, 22f
    li   t3, 0x10
    li   t0, 0x6000 + \n
    sd   t0, 0(s10)
    .rept \n
    nop
    .endr
22: ld   t2, 0(t3)                 # PA 0x10: load access fault
    li   t1, 0x7000 + \n
    sd   t1, 0(s6)
    ld   t2, 0(s6)
    CHK  t2, 0x7000 + \n

    FCASE 7, \n, 0x8000 + \n
    la   s9, 23f
    li   t3, 0x18
    li   t0, 0x8000 + \n
    sd   t0, 0(s10)
    .rept \n
    nop
    .endr
23: sd   t0, 0(t3)                 # PA 0x18: store access fault
    li   t1, 0x9000 + \n
    sd   t1, 0(s6)
    ld   t2, 0(s6)
    CHK  t2, 0x9000 + \n
    .endr

    # committed queue full at the trap: 7 stores to other dwords, then the checked one
    FCASE 2, 0, 0xA000
    la   s9, 24f
    li   t0, 1
    sd   t0, 8(s10)
    sd   t0, 16(s10)
    sd   t0, 24(s10)
    sd   t0, 32(s10)
    sd   t0, 40(s10)
    sd   t0, 48(s10)
    sd   t0, 56(s10)
    li   t0, 0xA000
    sd   t0, 0(s10)
24: .word 0x00000000
    li   t1, 0xB000
    sd   t1, 0(s6)
    ld   t2, 56(s10)
    CHK  t2, 1
    ld   t2, 0(s6)
    CHK  t2, 0xB000
    li   t0, 17
    beq  s2, t0, 25f
    addi s4, s4, 1                 # wrong number of exceptions
25:
    # ---- B) timer-interrupt storm over stores ----
    li   s8, -1                    # no exception expected from here on
    li   s3, NIRQ
    li   s5, DATA + 0x400
    li   t0, CLINT_MTIME
    ld   t0, 0(t0)
    addi t0, t0, 20
    li   t1, CLINT_MTIMECMP
    sd   t0, 0(t1)
    li   t0, 0x80
    csrs mie, t0
    csrsi mstatus, 8
    li   a7, 0                     # iteration
30: slli a6, a7, 8
    sd   a6, 0(s5)
    addi a0, a6, 1
    sd   a0, 8(s5)
    addi a1, a6, 2
    sd   a1, 16(s5)
    addi a2, a6, 3
    sd   a2, 24(s5)
    sw   a2, 36(s5)
    sh   a1, 42(s5)
    sb   a0, 47(s5)
    ld   t2, 0(s5)
    bne  t2, a6, 31f
    ld   t2, 8(s5)
    bne  t2, a0, 31f
    ld   t2, 16(s5)
    bne  t2, a1, 31f
    ld   t2, 24(s5)
    bne  t2, a2, 31f
    lwu  t2, 36(s5)
    slli t6, a2, 32
    srli t6, t6, 32
    bne  t2, t6, 31f
    lhu  t2, 42(s5)
    slli t6, a1, 48
    srli t6, t6, 48
    bne  t2, t6, 31f
    lbu  t2, 47(s5)
    andi t6, a0, 0xFF
    bne  t2, t6, 31f
    j    32f
31: addi s4, s4, 1
32: addi a7, a7, 1
    bltu s2, s3, 30b
    csrci mstatus, 8
    PASS_EXIT

    .align 6
trap_vec:
    csrr t3, mcause
    bltz t3, irq
    # exception: cause, epc, older store visible, younger store not
    addi s2, s2, 1
    beq  t3, s8, 1f
    addi s4, s4, 1
1:  csrr t3, mepc
    beq  t3, s9, 2f
    addi s4, s4, 1
2:  ld   t3, 0(s10)
    beq  t3, s11, 3f
    addi s4, s4, 1                 # committed (older) store lost or not yet visible
3:  ld   t3, 0(s6)
    beq  t3, s7, 4f
    addi s4, s4, 1                 # speculative (younger) store landed
4:  csrr t3, mepc
    addi t3, t3, 4
    csrw mepc, t3
    li   s8, -1
    mret
irq:
    slli t3, t3, 1
    srli t3, t3, 1
    li   t4, 7
    beq  t3, t4, 5f
    li   a0, 0xBAD7
    ecall
5:  addi s2, s2, 1
    andi t3, s2, 7                 # handler slot: HREG + (s2 & 7) * 8 <- s2, read back
    slli t3, t3, 3
    li   t4, HREG
    add  t3, t3, t4
    sd   s2, 0(t3)
    ld   t4, 0(t3)
    beq  t4, s2, 6f
    addi s4, s4, 1
6:  addi gp, gp, 1
    li   t4, KMAX
    bltu gp, t4, 7f
    li   gp, 0
7:  li   t3, CLINT_MTIME
    ld   t4, 0(t3)
    add  t4, t4, gp
    addi t4, t4, K0
    bltu s2, s3, 8f
    li   t4, -1
8:  li   t3, CLINT_MTIMECMP
    sd   t4, 0(t3)
    mret
