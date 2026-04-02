# FENCE.I test
# Verifies that FENCE.I:
#   1. Does not raise illegal instruction
#   2. Pipeline flushes and PC redirects to pc_plus_4 after fence.i
#   3. Instructions after fence.i execute correctly
# Note: We don't test self-modifying code here; just verify the instruction
# executes and pipeline continues correctly.
.globl _start
.section .text
.option norvc

_start:
    csrr t0, mhartid
    li   t1, 0
    bne  t0, t1, halt

    la   t0, mtvec_handler
    csrw mtvec, t0

    csrw mie, zero
    li   t0, 0x1800
    csrw mstatus, t0

main:
    # Set baseline register values
    li   a5, 0xAA

    # FENCE.I — flush instruction pipeline
    fence.i

    # This instruction must execute after the fence (pipeline redirect works)
    li   a5, 0xBB

    # Verify a5 == 0xBB
    li   t0, 0xBB
    bne  a5, t0, fail

    # Test FENCE (plain) — should be a no-op for single-hart, execution continues
    li   a5, 0xCC
    fence
    li   a5, 0xDD
    li   t0, 0xDD
    bne  a5, t0, fail

    # PASS
    ecall

fail:
    li   a0, 0xDEAD
    j    fail

halt:
    j    halt

.align 4
mtvec_handler:
    csrr s0, mcause
    li   s1, 11
    beq  s0, s1, pass_handler
    j    fail
pass_handler:
    csrr s0, mepc
    addi s0, s0, 4
    csrw mepc, s0
    mret
