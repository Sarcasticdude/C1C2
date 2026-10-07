# T2: commit-time EXCEPTION (misaligned ld, mcause=4) directly in front of a back-to-back sd burst.
#  - 0..8 nops between the faulting ld and the first sd (sweeps the trap vs store-start alignment)
#  - two burst kinds: hot (20 sd, D$ hits) and miss (16 sd, stride 128 B, fresh 2 KB window each time)
#  - the handler checks whether any of the first 4 burst slots ALREADY holds the value the
#    (architecturally not yet executed) younger stores will write -> tp counts "early writes"
#  - handler does mepc += 4 and returns; each block is then verified (s4 = mismatches)
# Result regs: a0 = PASS_MAGIC/fail code, s2 = exceptions taken, s4 = mismatches, s0 = first bad addr,
#   tp(x4) = early (pre-handler-visible) younger-store writes, s6 = generations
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
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 16
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 32
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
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
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 4 nops ----
    slli s7, s6, 12
    ori  s7, s7, 64
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 5 nops ----
    slli s7, s6, 12
    ori  s7, s7, 80
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 6 nops ----
    slli s7, s6, 12
    ori  s7, s7, 96
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 7 nops ----
    slli s7, s6, 12
    ori  s7, s7, 112
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- hot burst, 8 nops ----
    slli s7, s6, 12
    ori  s7, s7, 128
    mv   sp, s5
    li   ra, 8
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    HOT_BURST20
    VERIFY s5, 8, 20
    # ---- miss burst, 0 nops ----
    slli s7, s6, 12
    ori  s7, s7, 0
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 0
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 1 nops ----
    slli s7, s6, 12
    ori  s7, s7, 16
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 1
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 2 nops ----
    slli s7, s6, 12
    ori  s7, s7, 32
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 2
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 3 nops ----
    slli s7, s6, 12
    ori  s7, s7, 48
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 3
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 4 nops ----
    slli s7, s6, 12
    ori  s7, s7, 64
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 4
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 5 nops ----
    slli s7, s6, 12
    ori  s7, s7, 80
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 5
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 6 nops ----
    slli s7, s6, 12
    ori  s7, s7, 96
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 6
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 7 nops ----
    slli s7, s6, 12
    ori  s7, s7, 112
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 7
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    # ---- miss burst, 8 nops ----
    slli s7, s6, 12
    ori  s7, s7, 128
    li   t0, 9
    mul  t0, s6, t0
    addi t0, t0, 8
    andi t0, t0, 63
    slli t0, t0, 11
    li   s1, MISSBUF
    add  s1, s1, t0
    mv   sp, s1
    li   ra, 128
    LOAD_DATA
    ld   t3, 1(s5)          # misaligned -> mcause 4 at commit
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    MISS_BURST
    VERIFY s1, 128, 16
    li   t0, 20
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
    bne  t3, t4, bad_trap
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
