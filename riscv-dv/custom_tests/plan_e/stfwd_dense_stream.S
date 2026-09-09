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
    li t1, 0xFFFFFFFF00000000
    sd t1, 0(s0)
    li t1, 0x00000000FFFFFFFF
    sd t1, 0(s0)
    ld a0, 0(s0)           # expect 0x00000000FFFFFFFF
    li t2, 0x11111111
    sw t2, 4(s0)          # hi
    ld a1, 0(s0)           # expect 0x11111111FFFFFFFF
    li t2, 0x22222222
    sw t2, 0(s0)          # lo
    ld a2, 0(s0)           # expect 0x1111111122222222
    li s1, 0x00000000FFFFFFFF
    bne a0, s1, fail
    li s1, 0x11111111FFFFFFFF
    bne a1, s1, fail
    li s1, 0x1111111122222222
    bne a2, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
