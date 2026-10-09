# L7: stage-2 (LSULQ_SV39) loads under Sv39 translation, in S-mode (or U-mode with -DUMODE).
#  - data read through VA 0x4000_0000 + x, mapped to PA 0x8000_0000 + x (VA != PA), so a queue
#    that issued the VA, or a stale translation, reads the wrong memory
#  - code mapped with 4 KiB pages; every load burst ends exactly at a page boundary, so the
#    next fetch takes an ITLB miss / I-side walk while the queued loads are still in flight
#  - sfence.vma at the top of every round (cold ITLB + DTLB: pre-check walks and I-walks)
#  - alias: store through VA 0x8001_xxxx, load the same PA through VA 0x4001_xxxx
#  - load page fault (VA 0xC000_0000, unmapped) right behind queued loads: mcause, mtval, mepc
#  - MMIO load (mtime via the identity gigapage) right behind queued loads
# Ends with ecall from S/U (the TB stops there). a0 = PASS_MAGIC, s4 (x20) = mismatches,
# s2 (x18) = page faults taken (must be ROUNDS).
#include "common.h"
    .option norvc
.equ ROOT,   0x80300000            # L2 table
.equ L1T,    0x80301000            # L1 table for VA 0x8000_0000..0xBFFF_FFFF
.equ L0T,    0x80302000            # L0 table for VA 0x8000_0000..0x801F_FFFF (4 KiB pages)
.equ ALIAS,  0x40000000            # VA alias of PA 0x8000_0000
.equ ROUNDS, 4
#ifdef UMODE
.equ LEAF,   0xDF                  # D A U X W R V
.equ GLEAF,  0xD7                  # D A U W R V
.equ MPPVAL, 0                     # MPP = U
#else
.equ LEAF,   0xCF                  # D A X W R V
.equ GLEAF,  0xC7                  # D A W R V
.equ MPPVAL, 2048                  # MPP = S
#endif

# 8 loads through the alias (slots k..k+7), ending exactly at a 4 KiB code boundary, then the
# checks on the next page, whose first fetch misses the ITLB while the loads are queued.
.macro BURST k
    .balign 4096
0:  li   t1, ALIAS + 0x10000 + (\k) * 8
    j    1f
    .skip 4096 - 32 - (. - 0b)
1:  ld   a0, 0(t1)
    ld   a1, 8(t1)
    ld   a2, 16(t1)
    ld   a3, 24(t1)
    ld   a4, 32(t1)
    ld   a5, 40(t1)
    ld   a6, 48(t1)
    ld   a7, 56(t1)
    EXPECT a0, (\k)
    EXPECT a1, (\k)+1
    EXPECT a2, (\k)+2
    EXPECT a3, (\k)+3
    EXPECT a4, (\k)+4
    EXPECT a5, (\k)+5
    EXPECT a6, (\k)+6
    EXPECT a7, (\k)+7
.endm

    .section .text.init
    .globl _start
_start:
    la   t0, m_trap
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    FILL BUF, 8, 64
    FILL MISSBUF, 4096, 8
    # ---- page tables ----
    li   t0, ROOT
    li   t2, 3*512
1:  sd   zero, 0(t0)
    addi t0, t0, 8
    addi t2, t2, -1
    bnez t2, 1b
    li   t0, ROOT
    li   t1, GLEAF                 # [0] VA 0..1G -> PA 0 (MMIO), gigapage
    sd   t1, 0(t0)
    li   t1, (0x80000 << 10) | GLEAF   # [1] VA 0x4000_0000 -> PA 0x8000_0000 (alias), gigapage
    sd   t1, 8(t0)
    li   t1, ((L1T >> 12) << 10) | 1   # [2] VA 0x8000_0000 -> L1 table
    sd   t1, 16(t0)
                                   # [3] VA 0xC000_0000: unmapped -> page fault
    li   t0, L1T
    li   t1, ((L0T >> 12) << 10) | 1   # L1[0] -> L0 table (4 KiB pages for the first 2 MiB)
    sd   t1, 0(t0)
    li   t1, (0x80200 << 10) | LEAF    # L1[1..] identity 2 MiB megapages (page tables live here)
    li   t3, (0x200 << 10)
    li   t2, 511
    addi t0, t0, 8
2:  sd   t1, 0(t0)
    add  t1, t1, t3
    addi t0, t0, 8
    addi t2, t2, -1
    bnez t2, 2b
    li   t0, L0T                   # L0[i] -> PA 0x8000_0000 + i*4K
    li   t1, (0x80000 << 10) | LEAF
    li   t3, (1 << 10)
    li   t2, 512
3:  sd   t1, 0(t0)
    add  t1, t1, t3
    addi t0, t0, 8
    addi t2, t2, -1
    bnez t2, 3b
    li   t0, (8 << 60) | (ROOT >> 12)
    csrw satp, t0
    sfence.vma
    la   t0, s_main
    csrw mepc, t0
    li   t1, 6144
    csrc mstatus, t1
    li   t1, MPPVAL
    csrs mstatus, t1
    li   t1, 131072                # MPRV = 0
    csrc mstatus, t1
    li   s6, ROUNDS
    mret

s_main:
#ifndef UMODE
    sfence.vma
#endif
    BURST 0
    BURST 8
    BURST 16
    BURST 0
    .balign 4096
    # alias: store through the identity VA, load through the alias VA
    li   t1, 0x80010100
    li   t2, 0x1234ABCD
    sd   t2, 0(t1)
    li   t1, ALIAS + 0x10000
    ld   a0, 0(t1)
    ld   a1, 8(t1)
    ld   a2, 0x100(t1)
    EXPECT a0, 0
    EXPECT a1, 1
    li   t5, 0x1234ABCD
    beq  a2, t5, 4f
    addi s4, s4, 1
4:  # misses through the alias (same D$ set, VA != PA)
    li   t1, ALIAS + 0x100000
    li   t2, 4096
    ld   a0, 0(t1)
    add  t1, t1, t2
    ld   a1, 0(t1)
    add  t1, t1, t2
    ld   a2, 0(t1)
    add  t1, t1, t2
    ld   a3, 0(t1)
    EXPECT a0, 0
    EXPECT a1, 1
    EXPECT a2, 2
    EXPECT a3, 3
    # MMIO behind queued loads
    li   t1, ALIAS + 0x10000
    ld   a0, 0(t1)
    ld   a1, 8(t1)
    li   t2, CLINT_MTIME
    ld   a2, 0(t2)
    ld   a3, 0(t2)
    EXPECT a0, 0
    EXPECT a1, 1
    bgeu a3, a2, 5f
    addi s4, s4, 1
5:  # load page fault behind queued loads; handler checks mcause/mtval/mepc, skips it
    li   t1, ALIAS + 0x10000
    ld   a0, 0(t1)
    ld   a1, 8(t1)
    ld   a2, 16(t1)
    ld   a3, 24(t1)
    li   t2, 0xC0000000
pf: ld   t0, 0(t2)
    EXPECT a0, 0
    EXPECT a3, 3
    addi s6, s6, -1
    bnez s6, s_main
    li   t0, ROUNDS
    beq  s2, t0, 6f
    addi s4, s4, 1
6:  PASS_EXIT

    .balign 64
m_trap:
    csrr t3, mcause
    li   t4, 13                    # load page fault
    beq  t3, t4, 1f
    li   a0, 0xBAD7
    li   s4, 0xBAD7
    ecall                          # unexpected trap: stop with a0/s4 = 0xBAD7, mcause in t3
1:  csrr t3, mtval
    li   t4, 0xC0000000
    beq  t3, t4, 2f
    addi s4, s4, 1
2:  csrr t3, mepc
    la   t4, pf
    beq  t3, t4, 3f
    addi s4, s4, 1
3:  addi t3, t3, 4
    csrw mepc, t3
    addi s2, s2, 1
    mret
