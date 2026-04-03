# Focused test for mtval CSR correctness on store address misalignment (cause 6)
# NOTE: vectored MTVEC mode only applies to interrupts; synchronous exceptions always
#       go to BASE, so we use a single handler that dispatches on mcause.

.include "user_define.h"
.globl _start
.section .text
_start:
    .include "user_init.s"
    csrr x5, 0xf14
    li   x6, 0
    beq  x5, x6, 0f
0:
    la   x14, h0_start
    jalr x0, x14, 0

h0_start:
    li   x5, 0x40001105
    csrw 0x301, x5            # misa

kernel_sp:
    la   x10, kernel_stack_end

trap_vec_init:
    la   x5, mtvec_handler
    # Non-vectored (mode=0): all exceptions go to BASE
    csrw 0x305, x5            # mtvec

mepc_setup:
    la   x5, init
    csrw 0x341, x5

init_machine_mode:
    li   x5, 0x1800
    csrw 0x300, x5            # mstatus = M-mode
    li   x5, 0x0
    csrw 0x304, x5            # mie = 0
    mret

init:
    li   x1, 0
    li   x2, 0
    li   x3, 0
    la   x23, user_stack_end

main:
    # -----------------------------------------------
    # Trigger store address misalignment (cause = 6)
    # Address 0x80020001 is word-misaligned
    # Expected mtval = 0x80020001
    # -----------------------------------------------
    li   t0, 0x80020001       # misaligned address
    li   t1, 0xDEADBEEF       # value to store
    sw   t1, 0(t0)            # --> store address misalignment exception

    # -----------------------------------------------
    # After handler returns (mepc+4):
    # Check if saved_mtval == 0x80020001
    # -----------------------------------------------
    la   t2, saved_mtval
    ld   t3, 0(t2)            # t3 = saved_mtval
    li   t4, 0x80020001       # expected mtval value
    bne  t3, t4, test_fail

    # PASSED
    la   t5, pass_flag
    li   t6, 1
    sd   t6, 0(t5)

test_end:
    nop
    nop
    nop
    nop
    ebreak

test_fail:
    la   t5, pass_flag
    li   t6, 0xDEAD
    sd   t6, 0(t5)
    j    test_end

# -----------------------------------------------
# Single exception handler (non-vectored BASE)
# -----------------------------------------------
.align 2
mtvec_handler:
    # Check mcause: is it a store address misalignment (cause=6)?
    csrr  t0, 0x342           # mcause
    li    t1, 6
    bne   t0, t1, skip_mtval_save

    # Cause 6: read mtval and save it
    csrr  t0, 0x343           # mtval
    la    t1, saved_mtval
    sd    t0, 0(t1)

skip_mtval_save:
    # Advance mepc past the faulting instruction (+4)
    csrr  t0, 0x341           # mepc
    addi  t0, t0, 4
    csrw  0x341, t0
    mret

.section .data
.align 8
saved_mtval:    .dword 0
pass_flag:      .dword 0

.align 12
user_stack_start:
    .rept 512
    .byte 0x0
    .endr
user_stack_end:

kernel_stack_start:
    .rept 512
    .byte 0x0
    .endr
kernel_stack_end:
