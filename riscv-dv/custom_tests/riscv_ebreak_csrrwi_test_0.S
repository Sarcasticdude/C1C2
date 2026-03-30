# Minimal ebreak + csrrwi test
# Tests that csrrwi after ebreak does NOT execute before the ebreak exception is processed

.include "user_define.h"
.globl _start
.section .text
.option norvc

_start:
    # Setup stack pointer (in data section)
    la sp, _stack_top

    # Setup trap handler
    la t0, mtvec_handler
    csrw mtvec, t0

    # Initialize mscratch to a known value
    li t0, 0xDEAD
    csrw mscratch, t0

    # Warm up pipeline with some NOPs
    nop
    nop
    nop
    nop

    # ===== Critical sequence =====
    # ebreak triggers exception (code 3)
    # csrrwi should NOT execute until after mret from handler
    ebreak
    csrrwi t1, mscratch, 0x1F   # write 0x1F to mscratch, read old value into t1
    # After return from handler: t1 should contain 0xDEAD (the original value)
    # mscratch should now contain 0x1F

    # Verify: read mscratch
    csrr t2, mscratch   # t2 should be 0x1F

    # Second test: ebreak again to ensure handler still works
    ebreak
    csrrwi t3, mscratch, 0x0A   # write 0x0A, read old into t3
    # t3 should be 0x1F (from previous csrrwi)

    csrr t4, mscratch   # t4 should be 0x0A

    # Write results to memory for checking
    la a0, test_results
    sd t1, 0(a0)     # expected: 0xDEAD
    sd t2, 8(a0)     # expected: 0x1F
    sd t3, 16(a0)    # expected: 0x1F
    sd t4, 24(a0)    # expected: 0x0A

    # End test
    li gp, 1
    j write_tohost

.align 2
mtvec_handler:
    # Simple ebreak handler: increment mepc by 4, return
    # Clobbers s11 (caller-saved in this test context, not used by test)
    csrr s11, mepc
    addi s11, s11, 4
    csrw mepc, s11
    mret

write_tohost:
    sw gp, tohost, t5
_exit:
    j write_tohost

.section .data
.align 6; .global tohost; tohost: .dword 0;
.align 6; .global fromhost; fromhost: .dword 0;

.align 3
test_results:
    .dword 0
    .dword 0
    .dword 0
    .dword 0

.align 4
_stack:
    .space 4096
_stack_top:
