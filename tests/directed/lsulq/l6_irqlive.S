# L6: interrupt liveness. A tight loop of independent loads with no consumer keeps the load
# queue full; a pending timer interrupt must still be taken (interrupts wait for an empty
# queue). The loop only exits once the handler has run NIRQ times; a starved interrupt hangs
# the test (TIMEOUT). The loop counter t2 also bounds it: if it reaches 0 first, fail.
# Result: a0 = PASS_MAGIC, s4 (x20) = failures, s2 (x18) = interrupts taken
#include "common.h"
#ifndef NIRQ
#define NIRQ 20
#endif
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    FILL BUF, 8, 64
    li   s5, BUF
    li   t2, 200000                  # iteration bound: interrupts every ~60 cycles must arrive long before
    li   t0, CLINT_MTIME
    ld   t0, 0(t0)
    addi t0, t0, 20
    li   t1, CLINT_MTIMECMP
    sd   t0, 0(t1)
    li   t0, 0x80
    csrs mie, t0
    csrsi mstatus, 8
    li   s3, NIRQ
loop:
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    ld   a2, 16(s5)
    ld   a3, 24(s5)
    ld   a4, 32(s5)
    ld   a5, 40(s5)
    ld   a6, 48(s5)
    ld   a7, 56(s5)
    addi t2, t2, -1
    beqz t2, starved
    bltu s2, s3, loop
    csrci mstatus, 8
    EXPECT a0, 0
    EXPECT a7, 7
    PASS_EXIT
starved:
    li   s4, 0x5EA
    PASS_EXIT

    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 0x8000000000000007
    beq  t3, t4, 1f
    li   a0, 0xBAD7
    ecall
1:  addi s2, s2, 1
    li   t3, CLINT_MTIME
    ld   t4, 0(t3)
    addi t4, t4, 20
    li   t3, CLINT_MTIMECMP
    sd   t4, 0(t3)
    mret
