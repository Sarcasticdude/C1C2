# sv39 + LINK-PLACED spanning slliw at index 0x2a (offset 0xa80). Cold-loaded code, executed under sv39.
#   gp=1 slliw executed (fetch OK) | gp=5 ILLEGAL (REPRODUCED) | gp=4 other-trap | gp=BAD hang
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   a1, 0x80100000
    li   a2, 0x80101000
    li   t1, 0x80101000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0x1
    sd   t1, 16(a1)           # root[2] -> L1
    li   t1, 0x80000000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0xCF
    sd   t1, 0(a2)            # L1[0] = 2MB megapage RWX -> 0x80000000
    fence
    sfence.vma
    li   t0, 0x8000000000080100
    csrw satp, t0
    sfence.vma
    li   t0, 0x800
    csrw mstatus, t0
    la   t0, smode_entry
    csrw mepc, t0
    mret
smode_entry:
    li   a4, 0x0000babe
    li   gp, 0xBAD
    li   t0, 0x80000a80
    jr   t0
.org 0xa80
    c.nop                     # 0x80000a80
    slliw a4, a4, 0x10        # 0x80000a82  SPANNING under sv39
    li   gp, 1                # 0x80000a86  reached iff slliw not illegal
    ecall                     # 0x80000a88
.org 0xb00
.align 2
mtvec_handler:
    csrr t5, mcause
    li   t3, 2
    bne  t5, t3, mother
    li   gp, 5
    ecall
mother:
    li   gp, 4
    ecall
