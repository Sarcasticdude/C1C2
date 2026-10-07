# T1c: like T1, but a long-latency divu (result unused) precedes every 10 sd, so the commit boundary
#      where an interrupt can be taken is delayed while younger stores keep issuing from MEM.
#  - mtimecmp = mtime + K0 + k, k swept 0..KMAX-1 (1 mtime tick = 3 core clocks)
#  - handler adds a 0..15-nop sled (s2 % 16) for single-instruction phase granularity
#  - each outer iteration: hot burst (60 sd, D$ hits) + miss burst (16 sd, stride 128 B over a
#    128 KB window -> D$ misses), then verify every slot of this generation.
# Result regs (TB dumps reg_file at the end): x10/a0 = PASS_MAGIC or fail code,
#   x18/s2 = interrupts taken, x20/s4 = mismatches, x8/s0 = first bad address, x22/s6 = generations
#include "common.h"
#include "bursts.h"
#include "bursts3.h"
#ifndef NIRQ
#define NIRQ 800
#endif
#ifndef KMAX
#define KMAX 401
#endif
#ifndef K0
#define K0 30
#endif
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s0, 0
    li   s2, 0
    li   s3, NIRQ
    li   s4, 0
    li   s6, 0
    li   gp, 0
    li   s5, HOTBUF
    # arm the first interrupt
    li   t0, CLINT_MTIME
    ld   t0, 0(t0)
    addi t0, t0, 20
    li   t1, CLINT_MTIMECMP
    sd   t0, 0(t1)
    li   t0, 0x80
    csrs mie, t0
    csrsi mstatus, 8
outer:
    addi s6, s6, 1
    slli s7, s6, 8
    andi s1, s6, 63
    slli s1, s1, 11
    li   t0, MISSBUF
    add  s1, s1, t0
    LOAD_DATA
    DIV_HOT_BURST
    DIV_MISS_BURST
    VERIFY s5, 8, 60
    VERIFY s1, 128, 16
    bltu s2, s3, outer
    # done
    csrci mstatus, 8
    li   a0, PASS_MAGIC
    beqz s4, finish
    li   a0, 0xBAD00001
finish:
    ecall
1:  j 1b

    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 0x8000000000000007
    bne  t3, t4, bad_trap
    addi s2, s2, 1
    addi gp, gp, 1
    li   t4, KMAX
    bltu gp, t4, 1f
    li   gp, 0
1:
    andi t5, s2, 15
    slli t5, t5, 2
    la   t6, sled_end
    sub  t6, t6, t5
    jr   t6
    .rept 16
    nop
    .endr
sled_end:
    li   t6, CLINT_MTIMECMP
    bgeu s2, s3, 2f
    li   t5, CLINT_MTIME
    ld   t5, 0(t5)
    add  t5, t5, gp
    addi t5, t5, K0
    sd   t5, 0(t6)
    mret
2:
    li   t5, -1
    sd   t5, 0(t6)
    li   t5, 0x80
    csrc mie, t5
    mret
bad_trap:
    csrr t5, mepc
    li   a0, 0xBADE0000
    or   a0, a0, t3
    ecall
