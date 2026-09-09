# FAITHFUL repro: exact fdt_check_header sequence (c.nop + 4 lbu loads + slliw assembly)
# placed so slliw lands at offset 0xa82 (icache index 0x2a), under sv39. Run on MIG-LITE timing.
#   gp=1 slliw fetched OK (no illegal) | gp=5 ILLEGAL (REPRODUCED) | gp=4 other | bad=hang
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
    sd   t1, 16(a1)
    li   t1, 0x80000000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0xCF
    sd   t1, 0(a2)
    # FDT magic buffer at 0x80001000 for the lbu loads
    li   t0, 0x80001000
    li   t1, 0xedfe0dd0
    sw   t1, 0(t0)
    fence
    fence.i
    li   t0, 0x8000000000080100
    csrw satp, t0
    sfence.vma
    li   t0, 0x800
    csrw mstatus, t0
    la   t0, smode_entry
    csrw mepc, t0
    mret
smode_entry:
    li   a0, 0x80001000        # lbu base
    li   gp, 0xBAD
    li   t0, 0x80000a70
    jr   t0
.org 0xa70
    c.nop                      # a70 : forces 2-byte misalignment (like kernel c.nop@74)
    lbu  a4, 1(a0)             # a72 spanning
    lbu  a2, 0(a0)             # a76 spanning
    lbu  a1, 3(a0)             # a7a spanning
    lbu  a3, 2(a0)             # a7e spanning
    slliw a4, a4, 0x10         # a82 SPANNING  <- the silicon corruptor
    slliw a2, a2, 0x18         # a86 spanning
    or   a4, a4, a2            # a8a
    slliw a3, a3, 0x8          # a8c spanning
    or   a4, a4, a1            # a90
    or   a4, a4, a3            # a92
    sext.w a4, a4              # a94
    li   gp, 1                 # reached -> slliw fetched OK
    ecall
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
