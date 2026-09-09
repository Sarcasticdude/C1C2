# stfwd_split_lowyoung: older sd (full 64b A) then younger sw (low 32b B) same word,
# then ld. Youngest-per-byte => low=B, high=A. Whole-entry pick would corrupt.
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
    sd t1, 0(s0)              # store A (older), all 8 bytes
    li t2, 0xBBBBBBBB
    sw t2, 0(s0)             # store B (younger), low 4 bytes
    ld a0, 0(s0)            # load: expect 0xAAAAAAAABBBBBBBB
    li s1, 0xAAAAAAAABBBBBBBB
    bne a0, s1, fail
    li gp, 1
fail:
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
