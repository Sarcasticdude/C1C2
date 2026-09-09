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
    li t2, 0x4
    li t3, 0x2
    li t4, 0x6
    li s0, 0x4
    li s1, 0x2
    li s2, 0x6
    sw t2, 0(t0)
    sw t3, 0(t1)
    lwu a0, 0(t0)
    lwu a1, 0(t1)
    li gp, 1
    j done
done:
    ecall
.align 2
mtvec_handler:
    csrr s3, mcause
    csrr s4, mepc
    csrr s5, mtval
    li gp, 7
    ecall
trap2: j trap2
