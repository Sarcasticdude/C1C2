# L2: M-mode timer-interrupt storm over back-to-back LOAD bursts, so traps land while the load
# queue holds entries and while a queued load is on the D$ port (killed in flight).
#  - mtimecmp = mtime + K0 + gp, gp swept 0..KMAX-1 (phase sweep across the bursts)
#  - each iteration: 15 hot loads (D$ hits) + 8 miss loads (one D$ set), every value checked
#  - the handler touches only t3, t4, gp, s2 (the checks use t5/t6)
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches, s2 (x18) = interrupts taken
#include "common.h"
#ifndef NIRQ
#define NIRQ 400
#endif
#ifndef KMAX
#define KMAX 97
#endif
#ifndef K0
#define K0 15
#endif
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s3, NIRQ
    li   s4, 0
    li   gp, 0
    FILL BUF, 8, 64
    FILL MISSBUF, 4096, 8
    li   s5, BUF
    li   s6, MISSBUF
    li   t0, CLINT_MTIME
    ld   t0, 0(t0)
    addi t0, t0, 20
    li   t1, CLINT_MTIMECMP
    sd   t0, 0(t1)
    li   t0, 0x80
    csrs mie, t0
    csrsi mstatus, 8
outer:
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    ld   a2, 16(s5)
    ld   a3, 24(s5)
    ld   a4, 32(s5)
    ld   a5, 40(s5)
    ld   a6, 48(s5)
    ld   a7, 56(s5)
    ld   s8, 64(s5)
    ld   s9, 72(s5)
    ld   s10, 80(s5)
    ld   s11, 88(s5)
    ld   t0, 96(s5)
    ld   t1, 104(s5)
    ld   t2, 112(s5)
    EXPECT a0, 0
    EXPECT a1, 1
    EXPECT a2, 2
    EXPECT a3, 3
    EXPECT a4, 4
    EXPECT a5, 5
    EXPECT a6, 6
    EXPECT a7, 7
    EXPECT s8, 8
    EXPECT s9, 9
    EXPECT s10, 10
    EXPECT s11, 11
    EXPECT t0, 12
    EXPECT t1, 13
    EXPECT t2, 14
    li   t0, 4096
    mv   t1, s6
    ld   a0, 0(t1)
    add  t1, t1, t0
    ld   a1, 0(t1)
    add  t1, t1, t0
    ld   a2, 0(t1)
    add  t1, t1, t0
    ld   a3, 0(t1)
    add  t1, t1, t0
    ld   a4, 0(t1)
    add  t1, t1, t0
    ld   a5, 0(t1)
    add  t1, t1, t0
    ld   a6, 0(t1)
    add  t1, t1, t0
    ld   a7, 0(t1)
    EXPECT a0, 0
    EXPECT a1, 1
    EXPECT a2, 2
    EXPECT a3, 3
    EXPECT a4, 4
    EXPECT a5, 5
    EXPECT a6, 6
    EXPECT a7, 7
    # dependent use and a WAR store straight after queued loads, under interrupts
    ld   a0, 120(s5)
    ld   a1, 0(s5)
    addi a2, a1, 7
    sd   a2, 120(s5)
    EXPECT a0, 15
    li   t5, SEED + 7
    beq  a2, t5, 1f
    addi s4, s4, 1
1:  ld   a3, 120(s5)
    beq  a3, t5, 2f
    addi s4, s4, 1
2:  li   t5, SEED ^ (15 * 0x0101010101010101)
    sd   t5, 120(s5)            # restore slot 15
    bltu s2, s3, outer
    csrci mstatus, 8
    PASS_EXIT

    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 0x8000000000000007
    beq  t3, t4, 1f
    li   a0, 0xBAD7
    ecall
1:  addi s2, s2, 1
    addi gp, gp, 1
    li   t4, KMAX
    bltu gp, t4, 2f
    li   gp, 0
2:  li   t3, CLINT_MTIME
    ld   t4, 0(t3)
    add  t4, t4, gp
    addi t4, t4, K0
    bltu s2, s3, 3f
    li   t4, -1
3:  li   t3, CLINT_MTIMECMP
    sd   t4, 0(t3)
    mret
