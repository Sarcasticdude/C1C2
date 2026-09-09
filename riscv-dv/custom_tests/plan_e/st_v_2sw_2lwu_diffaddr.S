.section .text
.globl _start
_start:
    la t0, mtvec_handler ; csrw mtvec, t0
    li t0, 0x1800 ; csrw mstatus, t0
    la t0, main ; csrw mepc, t0
    mret
main:
    li t0, 0x21200000
    li t1, 0x21201000
    li t5, 0x21000004
    li t6, 0x21000008
    li t2, 0x4
    li t3, 0x2
    sw t2, 0(t0)
    sw t3, 0(t1)
    lwu a0, 0(t5)
    lwu a1, 0(t6)
    li gp, 1
    j done
done:
    ecall
.align 2
mtvec_handler: j mtvec_handler
