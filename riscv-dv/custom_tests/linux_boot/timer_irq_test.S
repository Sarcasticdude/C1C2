# Test A4: Machine timer interrupt (MTI, cause 0x80000000_00000007)
# Verifies: CLINT timer fires, mcause has interrupt bit set + cause 7,
#           handler clears timer and terminates.
#
# CLINT register addresses (Concordia-2 specific):
#   mtimecmp_lo: 0x20000c00
#   mtimecmp_hi: 0x20000c04
#   mtime_lo:    0x20000c08
#   mtime_hi:    0x20000c0c
#   msip:        0x20000c10
#
# CRITICAL: mtime and mtimecmp both start at 0, so timer_irq is HIGH from reset.
#           Must set mtimecmp very high BEFORE enabling MTIE.
#
.globl _start
.section .text
.option norvc

_start:
    csrr t0, mhartid
    bnez t0, fail

    # Set up M-mode trap vector
    la   t0, mtvec_handler
    csrw mtvec, t0

    # FIRST: Disable timer interrupt by setting mtimecmp to max value
    # This prevents immediate interrupt when we enable MTIE
    li   t0, 0x20000c00     # mtimecmp_lo address
    li   t1, -1              # 0xFFFFFFFF
    sw   t1, 0(t0)          # mtimecmp_lo = 0xFFFFFFFF
    sw   t1, 4(t0)          # mtimecmp_hi = 0xFFFFFFFF
    # Now timer_irq should be LOW (mtime << mtimecmp)

    # Read current mtime
    li   t0, 0x20000c08     # mtime_lo address
    lw   a0, 0(t0)          # read mtime_lo
    lw   a1, 4(t0)          # read mtime_hi

    # Set mtimecmp = mtime + 200 (small delay, ~200 cycles)
    addi a0, a0, 200
    # Handle carry: if a0 wrapped around (became negative/less than 200), increment hi
    li   t2, 200
    bltu a0, t2, mtime_carry
    j    mtime_no_carry
mtime_carry:
    addi a1, a1, 1
mtime_no_carry:
    li   t0, 0x20000c00     # mtimecmp address
    sw   a0, 0(t0)          # mtimecmp_lo
    sw   a1, 4(t0)          # mtimecmp_hi

    # Mark that we haven't seen the interrupt yet
    la   t0, irq_seen
    sw   zero, 0(t0)

    # Enable machine timer interrupt (MTIE = bit 7 of mie)
    li   t0, 0x80
    csrw mie, t0

    # Enable global interrupts (MIE = bit 3 of mstatus)
    csrsi mstatus, 0x8

    # Spin waiting for timer interrupt
    li   a2, 0
spin:
    addi a2, a2, 1
    li   t0, 50000           # Timeout after ~50000 iterations
    blt  a2, t0, spin

    # If we get here, timer interrupt never fired
    j    fail

.align 4
mtvec_handler:
    csrr s0, mcause

    # Check interrupt bit (bit 63)
    srli s1, s0, 63
    beqz s1, not_interrupt

    # Extract cause code (lower bits)
    andi s2, s0, 0x3F

    # Verify cause == 7 (machine timer interrupt)
    li   s3, 7
    bne  s2, s3, fail

    # Mark interrupt as seen
    la   s4, irq_seen
    li   s5, 1
    sw   s5, 0(s4)

    # Clear timer interrupt by setting mtimecmp to max
    li   t0, 0x20000c00
    li   t1, -1
    sw   t1, 0(t0)
    sw   t1, 4(t0)

    # Disable MTIE to prevent re-entry
    li   t0, 0x80
    csrc mie, t0

    # Disable global interrupts
    li   t0, 0x8
    csrc mstatus, t0

    # Return to termination code
    la   t0, success
    csrw mepc, t0
    mret

not_interrupt:
    # Synchronous exception in handler - unexpected
    j    fail

success:
    # Timer interrupt was caught successfully
    # Terminate via M-mode ecall
    ecall

fail:
    j    fail

halt:
    j    halt

.section .data
.align 6
tohost:      .dword 0
fromhost:    .dword 0
.align 2
irq_seen:   .word 0
