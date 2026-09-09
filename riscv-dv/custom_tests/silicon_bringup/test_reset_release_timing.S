// test_reset_release_timing.S — Silicon bring-up smoke #1.
// 2026-06-08: created after silicon root-cause finding that core_reset_n
// was stuck at 0 due to unconstrained CDC. This test ensures any future
// reset-release regression is caught BEFORE we waste a silicon round.
//
// Goal: verify the core executes at least 8 instructions after reset
// deassert and is able to set a non-zero value in gp (x3). If the test
// completes the writes to gp and reaches done:, gp=1 -> PASS.
//
// On silicon with the reset bug, the core never runs -> gp never set ->
// debug UART poll shows no progress -> obvious failure indicator.

.section .text
.globl _start
_start:
    // 8 simple ALU + a few stores, no memory load, no AMO.
    li t0, 0xAAAA
    li t1, 0x5555
    or t2, t0, t1
    and t3, t0, t1
    xor t4, t0, t1
    add t5, t0, t1
    sub t6, t5, t0
    addi s0, zero, 7
    bne t6, t1, fail
    addi s0, s0, 1
    bne s0, 8, fail
    li gp, 1            // PASS
    j done

fail:
    li gp, 0xdead       // FAIL
    j done

done:
    // Spin so testbench can sample gp before $finish.
    li t0, 100
spin:
    addi t0, t0, -1
    bnez t0, spin
    // Cause a synthetic ecall so the runner sees a trap and exits.
    ecall

.align 2
mtvec_handler:
    j mtvec_handler
