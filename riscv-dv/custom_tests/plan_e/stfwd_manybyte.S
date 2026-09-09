.section .text
.globl _start
_start:
    la t0, mtvec_handler
    csrw mtvec, t0
    li t0, 0x1800
    csrw mstatus, t0
    la t0, main
    csrw mepc, t0
    mret
main:
    li s0, 0x80100000
    li gp, 0
    li t1, 0x11
    sb t1, 0(s0)
    li t1, 0x22
    sb t1, 1(s0)
    li t1, 0x33
    sb t1, 2(s0)
    li t1, 0x44
    sb t1, 3(s0)
    li t1, 0x55
    sb t1, 4(s0)
    li t1, 0x66
    sb t1, 5(s0)
    li t1, 0x77
    sb t1, 6(s0)
    li t1, 0x88
    sb t1, 7(s0)
    ld a0, 0(s0)            # expect 0x8877665544332211
    li s1, 0x8877665544332211
    bne a0, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
