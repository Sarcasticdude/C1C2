# L11: AMOs queued in the store queue (LSUDQ_AMOQ); also a correctness test on any LSU.
# M-mode, satp=Bare. a0 = PASS_MAGIC, s4 (x20) = mismatches, s2 (x18) = interrupts taken.
#include "common.h"
#ifndef NITER
#define NITER 300
#endif
.macro CHECK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    li   s5, BUF
    sd   zero, 0(s5)
    sd   zero, 8(s5)
    sd   zero, 16(s5)
    # 1. AMO result used by the very next instruction (ROB dependency, AMO left MEM)
    li   t0, 40
    sd   t0, 0(s5)
    li   t1, 2
    amoadd.d a0, t1, (s5)
    addi a1, a0, 1
    CHECK a1, 41
    # 2. AMO then a load of the same word (forward from the computed AMO or wait) and of
    #    another word (may bypass)
    li   t0, 7
    sd   t0, 8(s5)
    addi t2, s5, 8
    li   t1, 5
    amoadd.d a0, t1, (t2)
    ld   a1, 8(s5)              # same word: 12
    ld   a2, 64(s5)             # other word (FILL not done: just must not hang)
    lw   a3, 8(s5)              # sub-word of the AMO'd dword
    CHECK a0, 7
    CHECK a1, 12
    CHECK a3, 12
    # 3. LR/SC loop with a taken jump between LR and SC (younger redirect in MEM while the
    #    LR/SC are queued); must succeed, value incremented once per pass
    addi t2, s5, 16
    li   s6, 0
3:  lr.d t0, (t2)
    j    4f
    nop
4:  addi t0, t0, 1
    sc.d t1, t0, (t2)
    bnez t1, 3b
    addi s6, s6, 1
    li   t5, 10
    bltu s6, t5, 3b
    ld   a0, 16(s5)
    CHECK a0, 10
    # 4. amoadd counter under a timer-interrupt storm: exactly NITER increments
    addi t2, s5, 24
    sd   zero, 0(t2)
    li   t0, CLINT_MTIME
    ld   t0, 0(t0)
    addi t0, t0, 20
    li   t1, CLINT_MTIMECMP
    sd   t0, 0(t1)
    li   t0, 0x80
    csrs mie, t0
    csrsi mstatus, 8
    li   s6, NITER
    li   t1, 1
5:  amoadd.d zero, t1, (t2)
    ld   a2, 32(s5)             # unrelated load between AMOs
    addi s6, s6, -1
    bnez s6, 5b
    csrci mstatus, 8
    ld   a0, 24(s5)
    CHECK a0, NITER
    li   t0, 1
    bgeu s2, t0, 6f             # the storm must have hit
    addi s4, s4, 1
6:  # 5. amoswap/amoor/amomax mix on one word, then readback
    li   t0, 0x10
    sd   t0, 40(s5)
    addi t2, s5, 40
    li   t1, 0x3
    amoor.d  a0, t1, (t2)       # 0x10 -> 0x13
    li   t1, 0x20
    amomax.d a1, t1, (t2)       # 0x13 -> 0x20
    li   t1, 0x55
    amoswap.d a2, t1, (t2)      # 0x20 -> 0x55
    ld   a3, 40(s5)
    CHECK a0, 0x10
    CHECK a1, 0x13
    CHECK a2, 0x20
    CHECK a3, 0x55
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
    addi t4, t4, 25
    li   t3, CLINT_MTIMECMP
    sd   t4, 0(t3)
    mret
