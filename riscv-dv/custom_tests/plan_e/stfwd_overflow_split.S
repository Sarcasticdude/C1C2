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
    li t1, 0xAAAAAAAAAAAAAAAA
    sd t1, 0(s0)             # A: full word at X (OLDEST)
    li t1, 0x0101010101010101
    sd t1, 128(s0)
    li t1, 0x0202020202020202
    sd t1, 136(s0)
    li t1, 0x0303030303030303
    sd t1, 144(s0)
    li t1, 0x0404040404040404
    sd t1, 152(s0)
    li t1, 0x0505050505050505
    sd t1, 160(s0)
    li t1, 0x0606060606060606
    sd t1, 168(s0)
    li t1, 0x0707070707070707
    sd t1, 176(s0)
    li t1, 0x0808080808080808
    sd t1, 184(s0)
    li t2, 0xBBBBBBBB
    sw t2, 4(s0)             # B: HIGH word at X (YOUNGER than A and all fillers)
    ld a0, 0(s0)            # expect hi=B lo=A = 0xBBBBBBBBAAAAAAAA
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
