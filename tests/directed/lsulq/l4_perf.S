# L4: load-throughput microbenchmark. ITER iterations of 8 independent loads followed by the
# adds that use them (sum of slots 0..7), all D$ hits. Self-checking; compare the ECALL time
# of the lsu_ql and LSULQ simulators to measure the queue.
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches
#include "common.h"
#ifndef ITER
#define ITER 200
#endif
    .section .text.init
    .globl _start
_start:
    li   s4, 0
    FILL BUF, 8, 64
    li   s5, BUF
    li   s3, ITER
    li   s2, 0                  # running sum
    # expected per-iteration sum of slots 0..7
    li   s6, 0
    li   t0, 0
    li   t3, 0x0101010101010101
    li   t2, SEED
1:  mul  t4, t0, t3
    xor  t4, t4, t2
    add  s6, s6, t4
    addi t0, t0, 1
    li   t4, 8
    bltu t0, t4, 1b
loop:
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    ld   a2, 16(s5)
    ld   a3, 24(s5)
    ld   a4, 32(s5)
    ld   a5, 40(s5)
    ld   a6, 48(s5)
    ld   a7, 56(s5)
    add  a0, a0, a1
    add  a2, a2, a3
    add  a4, a4, a5
    add  a6, a6, a7
    add  a0, a0, a2
    add  a4, a4, a6
    add  a0, a0, a4
    beq  a0, s6, 2f
    addi s4, s4, 1
2:  addi s3, s3, -1
    bnez s3, loop
    PASS_EXIT
