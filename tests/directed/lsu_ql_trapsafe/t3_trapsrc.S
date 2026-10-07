# T3: trap-source sweep in front of a back-to-back sd burst.
#  fault kinds: misaligned ld (mcause 4), misaligned sd (mcause 6), all-zero illegal instr (mcause 2)
#  x {0,1,2} nops x {hot burst, miss burst}; handler: early-write check (tp), mepc += 4, mret.
# Result regs: a0 = PASS_MAGIC/fail, s2 = exceptions, s4 = mismatches, s0 = first bad addr, tp = early writes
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

    # ---- misaligned ld, hot burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 0
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- misaligned ld, hot burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 16
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- misaligned ld, hot burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 32
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- misaligned ld, miss burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 48
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 3
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- misaligned ld, miss burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 64
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 4
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- misaligned ld, miss burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 80
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 5
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- misaligned sd, hot burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 96
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    sd   t3, 1(s5)
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- misaligned sd, hot burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 112
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    sd   t3, 1(s5)
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- misaligned sd, hot burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 128
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    sd   t3, 1(s5)
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- misaligned sd, miss burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 144
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 9
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    sd   t3, 1(s5)
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- misaligned sd, miss burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 160
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 10
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    sd   t3, 1(s5)
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- misaligned sd, miss burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 176
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 11
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    sd   t3, 1(s5)
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- illegal (all-zero) instr, hot burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 192
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    .word 0x00000000
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- illegal (all-zero) instr, hot burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 208
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    .word 0x00000000
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- illegal (all-zero) instr, hot burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 224
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    .word 0x00000000
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- illegal (all-zero) instr, miss burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 240
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 15
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    .word 0x00000000
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- illegal (all-zero) instr, miss burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 256
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 16
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    .word 0x00000000
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- illegal (all-zero) instr, miss burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 272
    li   t0, 18
    mul  t0, s6, t0
    addi t0, t0, 17
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    .word 0x00000000
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    li   t0, 12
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
    csrr t5, mepc
    li   a0, 0xBADE0000
    or   a0, a0, t3
    ecall
