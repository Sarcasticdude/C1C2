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
    li t1, 0xDEADBEEFDEADBEEF
    sd t1, 8(s0)            # prefill X+8 in memory, then fence to drain
    fence
    li t1, 0xAAAAAAAAAAAAAAAA
    sd t1, 0(s0)            # store to X (NOT X+8), stays in queue
    ld a0, 8(s0)          # load X+8: must read memory 0xDEADBEEFDEADBEEF, NOT forward from X
    li s1, 0xDEADBEEFDEADBEEF
    bne a0, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
