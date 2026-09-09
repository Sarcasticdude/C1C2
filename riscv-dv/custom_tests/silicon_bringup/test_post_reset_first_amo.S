// test_post_reset_first_amo.S — Silicon bring-up smoke #3.
// 2026-06-08: this would have isolated the AMO hypothesis quickly if
// the reset bug hadn't been the actual cause. Still useful as a
// regression catch: any future AMO-path RTL change must pass this.
//
// Goal: first instruction is an AMO (amoswap) on a known DDR address.
// Verifies the entire AMO -> cache -> AXI -> MIG path is alive from
// reset, with no prior loads/stores to "warm up" any state machine.
//
// On the silicon-reset-bug build this would never execute (gp never
// set, no UART). On a healthy build it should complete in <20 cycles.

.section .text
.globl _start
_start:
    li t0, 0x80100000   // DDR, dcacheable
    li t1, 0x12345678   // value to swap in
    li t2, 0xDEADBEEF   // sentinel; cleared by amoswap.w
    sw t2, 0(t0)        // initialize memory
    fence
    amoswap.w t3, t1, (t0)  // t3 <- mem[t0]; mem[t0] <- t1
    bne t3, t2, fail   // expected old value DEADBEEF
    lw t4, 0(t0)
    bne t4, t1, fail   // expected new value 0x12345678

    li gp, 1
    ecall

fail:
    li gp, 0xdead
    ecall

.align 2
mtvec_handler:
    j mtvec_handler
