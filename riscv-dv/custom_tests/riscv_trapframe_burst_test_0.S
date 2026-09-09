# AUTO-GENERATED trap-frame SAVE/RESTORE burst directed test
.globl _start
.section .text
.option norvc
_start:
    csrr t0, mhartid
    bnez t0, fail
    la   t0, mtvec_handler
    csrw mtvec, t0
    csrw mie, zero
    li   t0, -1
    srli t0, t0, 1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   gp, 0
    la   sp, trap_frame
    li   t0, 0xc5a100005eed0001
    li   t1, 0xc5a100015eed0005
    li   t2, 0xc5a100025eed0009
    li   s0, 0xc5a100035eed000d
    li   s1, 0xc5a100045eed0011
    li   a0, 0xc5a100055eed0015
    li   a1, 0xc5a100065eed0019
    li   a2, 0xc5a100075eed001d
    li   a3, 0xc5a100085eed0021
    li   a4, 0xc5a100095eed0025
    li   a5, 0xc5a1000a5eed0029
    li   a6, 0xc5a1000b5eed002d
    li   a7, 0xc5a1000c5eed0031
    li   s2, 0xc5a1000d5eed0035
    li   s3, 0xc5a1000e5eed0039
    li   s4, 0xc5a1000f5eed003d
    li   s5, 0xc5a100105eed0041
    li   s6, 0xc5a100115eed0045
    li   s7, 0xc5a100125eed0049
    li   s8, 0xc5a100135eed004d
    li   s9, 0xc5a100145eed0051
    li   s10, 0xc5a100155eed0055
    li   s11, 0xc5a100165eed0059
    li   t3, 0xc5a100175eed005d
    li   t4, 0xc5a100185eed0061
    li   t5, 0xc5a100195eed0065
    li   t6, 0xc5a1001a5eed0069
    li   ra, 0xc5a1001b5eed006d
    # ---- SAVE burst: 28 back-to-back sd (like trap entry) ----
    sd   t0, 0(sp)
    sd   t1, 8(sp)
    sd   t2, 16(sp)
    sd   s0, 24(sp)
    sd   s1, 32(sp)
    sd   a0, 40(sp)
    sd   a1, 48(sp)
    sd   a2, 56(sp)
    sd   a3, 64(sp)
    sd   a4, 72(sp)
    sd   a5, 80(sp)
    sd   a6, 88(sp)
    sd   a7, 96(sp)
    sd   s2, 104(sp)
    sd   s3, 112(sp)
    sd   s4, 120(sp)
    sd   s5, 128(sp)
    sd   s6, 136(sp)
    sd   s7, 144(sp)
    sd   s8, 152(sp)
    sd   s9, 160(sp)
    sd   s10, 168(sp)
    sd   s11, 176(sp)
    sd   t3, 184(sp)
    sd   t4, 192(sp)
    sd   t5, 200(sp)
    sd   t6, 208(sp)
    sd   ra, 216(sp)
    # ---- handler body: clobber regs so restore reads memory ----
    fence
    li   t0, 0
    li   t1, 0
    li   t2, 0
    li   s0, 0
    li   s1, 0
    li   a0, 0
    li   a1, 0
    li   a2, 0
    li   a3, 0
    li   a4, 0
    li   a5, 0
    li   a6, 0
    li   a7, 0
    li   s2, 0
    li   s3, 0
    li   s4, 0
    li   s5, 0
    li   s6, 0
    li   s7, 0
    li   s8, 0
    li   s9, 0
    li   s10, 0
    li   s11, 0
    li   t3, 0
    li   t4, 0
    li   t5, 0
    li   t6, 0
    li   ra, 0
    # ---- RESTORE burst: 28 back-to-back ld (like trap exit) ----
    ld   t0, 0(sp)
    ld   t1, 8(sp)
    ld   t2, 16(sp)
    ld   s0, 24(sp)
    ld   s1, 32(sp)
    ld   a0, 40(sp)
    ld   a1, 48(sp)
    ld   a2, 56(sp)
    ld   a3, 64(sp)
    ld   a4, 72(sp)
    ld   a5, 80(sp)
    ld   a6, 88(sp)
    ld   a7, 96(sp)
    ld   s2, 104(sp)
    ld   s3, 112(sp)
    ld   s4, 120(sp)
    ld   s5, 128(sp)
    ld   s6, 136(sp)
    ld   s7, 144(sp)
    ld   s8, 152(sp)
    ld   s9, 160(sp)
    ld   s10, 168(sp)
    ld   s11, 176(sp)
    ld   t3, 184(sp)
    ld   t4, 192(sp)
    ld   t5, 200(sp)
    ld   t6, 208(sp)
    ld   ra, 216(sp)
    # ---- self-check restored values ----
    la   ra, check_frame
    sd   t0, 0(ra)
    sd   t1, 8(ra)
    sd   t2, 16(ra)
    sd   s0, 24(ra)
    sd   s1, 32(ra)
    sd   a0, 40(ra)
    sd   a1, 48(ra)
    sd   a2, 56(ra)
    sd   a3, 64(ra)
    sd   a4, 72(ra)
    sd   a5, 80(ra)
    sd   a6, 88(ra)
    sd   a7, 96(ra)
    sd   s2, 104(ra)
    sd   s3, 112(ra)
    sd   s4, 120(ra)
    sd   s5, 128(ra)
    sd   s6, 136(ra)
    sd   s7, 144(ra)
    sd   s8, 152(ra)
    sd   s9, 160(ra)
    sd   s10, 168(ra)
    sd   s11, 176(ra)
    sd   t3, 184(ra)
    sd   t4, 192(ra)
    sd   t5, 200(ra)
    sd   t6, 208(ra)
    sd   ra, 216(ra)
    la   s0, check_frame
    li   s1, 0
    li   s2, 28
check_loop:
    slli t0, s1, 3
    add  t1, s0, t0
    ld   t2, 0(t1)
    li   t3, 0xC5A10000
    add  t3, t3, s1
    slli t3, t3, 32
    li   t4, 0x5EED0001
    slli t5, s1, 2
    add  t4, t4, t5
    or   t3, t3, t4
    bne  t2, t3, fail
    addi s1, s1, 1
    blt  s1, s2, check_loop
    li   gp, 1
    j    done
fail:
    li   gp, 0
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
.section .bss
.align 6
trap_frame:
    .zero 512
check_frame:
    .zero 512
