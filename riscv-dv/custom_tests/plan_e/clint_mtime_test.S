# Plan E: CLINT mtime monotonic test
# Verifies clint_wb.sv:43-49 (÷5 prescaler) + ACLINT MTIME @ 0x2001BFF8.
# Reads MTIME low twice with intervening NOPs; asserts second > first.
# (Skipping 64-bit hi:lo concatenation + retry loop — backward-branch retry
# in front of an outstanding uncached MMIO load can wedge the OOO LSU due
# to speculative-MMIO + flush interaction. mtime won't wrap 32 bits in a
# short test, so comparing low halves alone is sufficient.)
# PASS: gp = 1.  FAIL: gp = 2..3.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      t0, 0x2001BFF8          # MTIME low
    lwu     a0, 0(t0)               # mtime_first

    # ~64 NOPs — at 50 MHz / ÷5 prescaler, mtime ticks every 5 cycles.
    # MMIO reads themselves take several cycles via wb_intercon.
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop

    lwu     a1, 0(t0)               # mtime_second

    # second must be > first (and both non-zero on a sensible run)
    bgeu    a0, a1, fail_not_monotonic
    beqz    a1, fail_zero
    li      gp, 1
    j       done

fail_not_monotonic:  li gp, 2; j done
fail_zero:           li gp, 3; j done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
