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
    li t1, 0x1111111111111111
    sd t1, 64(s0)
    li t1, 0x2222222222222222
    sd t1, 72(s0)
    li t1, 0x3333333333333333
    sd t1, 80(s0)
    li t1, 0xAAAAAAAAAAAAAAAA
    sd t1, 0(s0)              # A older, full word at X
    li t1, 0x4444444444444444
    sd t1, 88(s0)
    li t1, 0x5555555555555555
    sd t1, 96(s0)
    li t1, 0x6666666666666666
    sd t1, 104(s0)
    li t2, 0xBBBBBBBB
    sw t2, 4(s0)             # B younger, HIGH word at X
    ld a0, 0(s0)            # expect 0xBBBBBBBBAAAAAAAA
    li s1, 0xBBBBBBBBAAAAAAAA
    bne a0, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
