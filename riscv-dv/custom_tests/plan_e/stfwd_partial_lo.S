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
    li t1, 0xCCCCCCCCCCCCCCCC
    sd t1, 0(s0)
    fence
    li t2, 0xBBBBBBBB
    sw t2, 0(s0)           # store LOW word only, stays in queue
    ld a0, 0(s0)          # lo forwarded=BB, hi from mem=CC -> 0xCCCCCCCCBBBBBBBB
    li s1, 0xCCCCCCCCBBBBBBBB
    bne a0, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
