# B1: branch prediction vs interrupt EPC. A loop of predicted control transfers (jal, c.j, a call
# and return, an indirect call through the BTB, a taken loop branch) runs with a timer interrupt
# every ~15-25 mtime ticks. A correctly predicted taken jump does not flush, but the ROB must still
# record it as taken so that an interrupt taken on it returns to the TARGET (mepc = target), never
# to the dead instruction after it. The handler fails the test if mepc is ever a dead address, and
# the call counters must match at the end.
# Result: a0 = PASS_MAGIC, s4 (x20) = failures, s2 = interrupts taken
#include "common.h"
.equ NITER, 3000
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    li   s5, 0                       # fn calls
    li   s6, 0                       # returns seen
    la   s7, fn2
    li   t2, NITER
    li   t0, CLINT_MTIME
    ld   t0, 0(t0)
    addi t0, t0, 15
    li   t1, CLINT_MTIMECMP
    sd   t0, 0(t1)
    li   t0, 0x80
    csrs mie, t0
    csrsi mstatus, 8
loop:
    j    1f                          # jal x0: predicted at the push
dead1:
    li   s4, 0xBAD1
1:
    .option push
    .option rvc
    c.j  2f                          # c.j
    .option pop
dead2:
    li   s4, 0xBAD2
2:  jal  ra, fn1                     # call: RAS push; fn1 returns with ret (RAS pop)
    addi s6, s6, 1
    jalr ra, 0(s7)                   # indirect call: BTB (after the first one)
    addi s6, s6, 1
    addi t2, t2, -1
    bnez t2, loop                    # taken loop branch: BHT
    csrci mstatus, 8
    li   t0, 2*NITER
    beq  s5, t0, 3f
    addi s4, s4, 1
3:  li   t0, 2*NITER
    beq  s6, t0, 4f
    addi s4, s4, 1
4:  bnez s2, 5f                      # at least one interrupt must have landed
    addi s4, s4, 1
5:  PASS_EXIT

fn1:
    addi s5, s5, 1
    ret
dead3:
    li   s4, 0xBAD3
fn2:
    addi s5, s5, 1
    .option push
    .option rvc
    c.jr ra                          # compressed return
    .option pop
dead4:
    li   s4, 0xBAD4

    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 0x8000000000000007
    beq  t3, t4, 1f
    li   a0, 0xBAD7
    ecall
1:  addi s2, s2, 1
    csrr t3, mepc
    la   t4, dead1
    beq  t3, t4, 8f
    la   t4, dead2
    beq  t3, t4, 8f
    la   t4, dead3
    beq  t3, t4, 8f
    la   t4, dead4
    beq  t3, t4, 8f
    j    9f
8:  addi s4, s4, 1                   # interrupted "after" a predicted jump: wrong EPC
9:  li   t3, CLINT_MTIME
    ld   t4, 0(t3)
    andi t3, s2, 7
    add  t4, t4, t3
    addi t4, t4, 15
    li   t3, CLINT_MTIMECMP
    sd   t4, 0(t3)
    mret
