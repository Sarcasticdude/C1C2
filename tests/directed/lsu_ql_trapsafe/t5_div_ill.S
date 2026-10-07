# T4/T5 (prefix='divu gp, s7, s6', ill, hot,miss, nops 0..3, 4 gens): single trap source in front of a sd burst.
#include "common.h"
#include "bursts.h"
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s0, 0
    li   s2, 0
    li   s4, 0
    li   s6, 0
    li   tp, 0
    li   s5, HOTBUF
outer:
    addi s6, s6, 1

    # ---- hot burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 0
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 16
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 32
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 3 nops ----
    slli s7, s6, 12
    ori  s7, s7, 48
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- miss burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 64
    li   t0, 32
    mul  t0, s6, t0
    addi t0, t0, 4
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 80
    li   t0, 32
    mul  t0, s6, t0
    addi t0, t0, 5
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 96
    li   t0, 32
    mul  t0, s6, t0
    addi t0, t0, 6
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 3 nops ----
    slli s7, s6, 12
    ori  s7, s7, 112
    li   t0, 32
    mul  t0, s6, t0
    addi t0, t0, 7
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    divu gp, s7, s6
    .word 0x00000000
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    li   t0, 4
    bltu s6, t0, outer
    li   a0, PASS_MAGIC
    beqz s4, finish
    li   a0, 0xBAD00001
finish:
    ecall
1:  j 1b
    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 4
    beq  t3, t4, okexc
    li   t4, 6
    beq  t3, t4, okexc
    li   t4, 2
    bne  t3, t4, bad_trap
okexc:
    addi s2, s2, 1
    mv   t6, sp
    li   t4, 0
chk:
    ld   t5, 0(t6)
    or   t3, s7, t4
    beq  t5, t3, early
    add  t6, t6, ra
    addi t4, t4, 1
    li   t3, 4
    bltu t4, t3, chk
    j    hdone
early:
    addi tp, tp, 1
hdone:
    csrr t5, mepc
    addi t5, t5, 4
    csrw mepc, t5
    mret
bad_trap:
    li   a0, 0xBADE0000
    or   a0, a0, t3
    ecall
