# cdc_probe — minimal real-MIG + Y2 axi_cdc smoke: write 8 hiword-distinct
# dwords to DRAM, read back, compare all 64 bits. Reports via +repro_os GPR
# sentinels: t6(x31)=0x600d600d PASS, 0xbad0bad0 MISMATCH with t5=observed,
# t4=expected, t3=index. Kept tiny so total sim time ~= MIG calibration time
# (used to measure fixed overhead + cyc/sec before the big stress test).
.equ REGION_BASE, 0x80100000
.equ N, 8
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret
main:
    li   s0, REGION_BASE
    li   s1, N
    # pattern(i) = (0xDEADBEEF00000000 | i) ^ (i<<40)  -> both words vary
    li   a3, 0
w_loop:
    li   a4, 0xDEADBEEF
    slli a4, a4, 32
    or   a2, a4, a3          # hi=DEADBEEF, lo=i
    slli a5, a3, 40
    xor  a2, a2, a5          # perturb hi word by i<<40
    slli t3, a3, 3
    add  t4, s0, t3
    sd   a2, 0(t4)
    addi a3, a3, 1
    blt  a3, s1, w_loop
    fence
    # read-verify
    li   a3, 0
r_loop:
    li   a4, 0xDEADBEEF
    slli a4, a4, 32
    or   a2, a4, a3
    slli a5, a3, 40
    xor  a2, a2, a5          # expected -> a2
    slli t3, a3, 3
    add  t4, s0, t3
    ld   t5, 0(t4)          # observed -> t5 (x30)
    bne  t5, a2, mismatch
    addi a3, a3, 1
    blt  a3, s1, r_loop
    # PASS
    li   gp, 1
    li   t6, 0x600d600d
    j    spin
mismatch:
    mv   t4, a2             # x29 = expected
    # t5 already = observed (x30)
    mv   t3, a3             # x28 = index
    li   gp, 0
    li   t6, 0xbad0bad0
spin:
    j    spin
.align 2
mtvec_handler:
    li   t6, 0xdeadbeef     # M-exception sentinel
    csrr t3, mcause
    csrr t4, mtval
    csrr t5, mepc
    j    mtvec_handler
