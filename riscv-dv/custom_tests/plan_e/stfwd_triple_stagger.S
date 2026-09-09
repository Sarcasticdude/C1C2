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
    li t1, 0xA0A0A0A0A0A0A0A0
    sd t1, 0(s0)             # A older, all bytes
    li t1, 0x1111111111111111
    sd t1, 64(s0)           # filler
    li t2, 0xBBBB
    sh t2, 2(s0)            # B, bytes 2-3
    li t1, 0x2222222222222222
    sd t1, 72(s0)           # filler
    li t3, 0xCC
    sb t3, 7(s0)           # C youngest, byte 7
    ld a0, 0(s0)          # expect bytes: 7=CC 6=A0 5=A0 4=A0 3=BB 2=BB 1=A0 0=A0
    li s1, 0xCCA0A0A0BBBBA0A0
    bne a0, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
