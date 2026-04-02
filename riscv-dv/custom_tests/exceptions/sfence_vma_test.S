# SFENCE.VMA test
# Verifies that SFENCE.VMA:
#   1. Does not raise illegal instruction (execution continues)
#   2. Pipeline flushes correctly (next instruction after sfence.vma runs)
#   3. TLB flush signals assert without hanging the core
# No Sv39 paging required - we just verify the instruction executes and
# the pipeline redirect fires (pc_plus_4_mem is the next PC).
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
    # Baseline: set a5 = 0xAA before fence, expect it to be 0xBB after
    li   a5, 0xAA

    # SFENCE.VMA x0, x0 — flush all TLB entries for all ASIDs
    sfence.vma x0, x0

    # This instruction must execute (verifies pipeline redirect works)
    li   a5, 0xBB

    # Verify a5 == 0xBB
    li   t0, 0xBB
    bne  a5, t0, fail

    # Test sfence.vma with specific rs1 (vaddr) and rs2 (asid)
    li   a0, 0x80001000     # some virtual address
    li   a1, 1              # ASID = 1
    sfence.vma a0, a1

    # Instruction after second sfence.vma must also execute
    li   a5, 0xCC
    li   t0, 0xCC
    bne  a5, t0, fail

    # PASS: terminate via ecall (M-mode ecall = cause 11, testbench breaks on this)
    ecall

fail:
    li   a0, 0xDEAD
    j    fail

halt:
    j    halt

.align 4
mtvec_handler:
    # Check if it's an ecall (cause 11) = PASS signal
    csrr s0, mcause
    li   s1, 11
    beq  s0, s1, pass_handler
    # Any other trap is unexpected — spin in fail
    j    fail
pass_handler:
    # Clean exit: advance mepc past ecall and finish
    csrr s0, mepc
    addi s0, s0, 4
    csrw mepc, s0
    mret

