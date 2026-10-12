# L15: stores that must be visible to the I-side or to the page-table walker (LSUDQ_CQ).
#  A) self-modifying code (M-mode): store "addi a0, x0, i ; ret" into a code buffer, fence.i,
#     call it, expect a0 == i; 32 times back to back (the stores are still in the committed
#     queue when fence.i arrives: its D$ drain must wait for them).
#  B) Sv39 (S-mode): VA 0x4000_0000 is a 4 KiB page whose PTE is rewritten with a STORE and
#     then sfence.vma, alternating between two physical pages with different data; 32 rounds,
#     with 0 or 3 nops between the PTE store and sfence.vma. Also a store through the VA read
#     back through the identity mapping of the same PA.
# Ends with ecall from S (the TB stops there). a0 = PASS_MAGIC, s4 (x20) = mismatches.
#include "common.h"
    .option norvc
.equ CODEBUF, 0x80080000
.equ ROOT,    0x80300000
.equ L1T,     0x80301000
.equ L0T,     0x80302000
.equ PG1,     0x80500000
.equ PG2,     0x80501000
.equ TVA,     0x40000000
.equ GLEAF,   0xCF                 # D A X W R V (S-mode)
.equ DLEAF,   0xC7                 # D A W R V

.macro CHK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm

    .section .text.init
    .globl _start
_start:
    la   t0, m_trap
    csrw mtvec, t0
    li   s4, 0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0

    # ---- A) self-modifying code ----
    li   s5, CODEBUF
    li   s3, 0
    li   t6, 0x00008067            # ret
1:  slli t0, s3, 20
    ori  t0, t0, 0x513             # addi a0, x0, s3
    sw   t0, 0(s5)
    sw   t6, 4(s5)
    fence.i
    li   a0, -1
    jalr ra, 0(s5)
    beq  a0, s3, 2f
    addi s4, s4, 1
2:  addi s3, s3, 1
    li   t0, 32
    bltu s3, t0, 1b

    # ---- B) page tables ----
    li   t0, ROOT
    li   t2, 3*512
3:  sd   zero, 0(t0)
    addi t0, t0, 8
    addi t2, t2, -1
    bnez t2, 3b
    li   t0, ROOT
    li   t1, GLEAF                 # [0] VA 0..1G -> PA 0 (MMIO)
    sd   t1, 0(t0)
    li   t1, ((L1T >> 12) << 10) | 1   # [1] VA 0x4000_0000 -> L1T
    sd   t1, 8(t0)
    li   t1, (0x80000 << 10) | GLEAF   # [2] VA 0x8000_0000 -> PA 0x8000_0000 (identity)
    sd   t1, 16(t0)
    li   t0, L1T
    li   t1, ((L0T >> 12) << 10) | 1   # L1T[0] -> L0T
    sd   t1, 0(t0)
    li   t0, L0T
    li   t1, ((PG1 >> 12) << 10) | DLEAF
    sd   t1, 0(t0)
    li   t0, PG1
    li   t1, 0x1111
    sd   t1, 0(t0)
    li   t0, PG2
    li   t1, 0x2222
    sd   t1, 0(t0)
    fence
    li   t0, (8 << 60) | (ROOT >> 12)
    csrw satp, t0
    sfence.vma
    li   t0, 0x1800
    csrc mstatus, t0
    li   t0, 0x800                 # MPP = S
    csrs mstatus, t0
    la   t0, s_main
    csrw mepc, t0
    mret

s_main:
    li   s5, L0T                   # PTE slot (identity-mapped VA == PA)
    li   s6, ((PG1 >> 12) << 10) | DLEAF
    li   s7, ((PG2 >> 12) << 10) | DLEAF
    li   s8, TVA
    li   s3, 0
4:  sd   s7, 0(s5)                 # map PG2, no gap
    sfence.vma
    ld   t2, 0(s8)
    CHK  t2, 0x2222
    sd   s6, 0(s5)                 # map PG1, 3 nops
    nop
    nop
    nop
    sfence.vma
    ld   t2, 0(s8)
    CHK  t2, 0x1111
    addi s3, s3, 1
    li   t0, 32
    bltu s3, t0, 4b
    # store through the VA (PG1), read through the identity mapping of the same PA
    li   t1, 0x3333
    sd   t1, 8(s8)
    li   t0, PG1
    ld   t2, 8(t0)
    CHK  t2, 0x3333
    li   t1, 0x4444
    sd   t1, 16(t0)                # and the reverse
    ld   t2, 16(s8)
    CHK  t2, 0x4444
    PASS_EXIT

    .align 6
m_trap:
    li   a0, 0xBAD5
    ecall
