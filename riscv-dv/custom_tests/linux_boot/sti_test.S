# Test A6: Supervisor timer interrupt (STI, cause 0x80000000_00000005)
# Verifies: Timer interrupt delegated to S-mode via mideleg, S-mode handler
#           catches it with scause=0x80000000_00000005.
#
# Flow: M-mode sets mtimecmp, delegates timer to S-mode, enters S-mode.
#       S-mode enables STIE and SIE, spins until timer fires.
#       S-mode handler verifies scause, clears timer, terminates.
#
# CLINT addresses:
#   mtimecmp_lo: 0x20000c00
#   mtimecmp_hi: 0x20000c04
#   mtime_lo:    0x20000c08
#   mtime_hi:    0x20000c0c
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

    # Configure PMP to allow full access for S/U modes
    li   t0, -1
    srli t0, t0, 1
    csrw pmpaddr0, t0
    li   t0, 0x1F            # A=NAPOT, XWR=111
    csrw pmpcfg0, t0

    # Step 1: Disable timer by setting mtimecmp to max
    li   t0, 0x20000c00
    li   t1, -1
    sw   t1, 0(t0)          # mtimecmp_lo = 0xFFFFFFFF
    sw   t1, 4(t0)          # mtimecmp_hi = 0xFFFFFFFF

    # Step 2: Delegate timer interrupt to S-mode
    # mideleg bit 5 = STIP (supervisor timer interrupt)
    li   t0, (1 << 5)
    csrw mideleg, t0

    # Step 3: Read mtime, set mtimecmp = mtime + 300
    li   t0, 0x20000c08
    lw   a0, 0(t0)          # mtime_lo
    lw   a1, 4(t0)          # mtime_hi
    addi a0, a0, 300
    li   t2, 300
    bltu a0, t2, sti_carry
    j    sti_no_carry
sti_carry:
    addi a1, a1, 1
sti_no_carry:
    li   t0, 0x20000c00
    sw   a0, 0(t0)          # mtimecmp_lo
    sw   a1, 4(t0)          # mtimecmp_hi

    # Step 4: Enable MIE in mstatus (needed so interrupts can be taken)
    # Also enable M-mode timer for delegation to work
    li   t0, 0x80           # MTIE bit (mie[7])
    csrw mie, t0

    # Step 5: Set up S-mode trap vector (we can do this from M-mode)
    la   t0, stvec_handler
    csrw stvec, t0

    # Step 6: Enter S-mode
    # MPP=S(01), MPIE=1
    li   t0, 0x0880
    csrw mstatus, t0
    la   t0, s_mode_entry
    csrw mepc, t0
    mret

s_mode_entry:
    # Now in S-mode
    # Enable STIE in sie (bit 5 = supervisor timer interrupt enable)
    li   t0, 0x20
    csrw sie, t0

    # Enable global S-mode interrupts (SIE = bit 1 of sstatus)
    csrsi sstatus, 0x2

    # Spin waiting for timer interrupt
    li   a2, 0
s_spin:
    addi a2, a2, 1
    li   t0, 50000
    blt  a2, t0, s_spin

    # Timer never fired
    j    s_fail

.align 4
stvec_handler:
    # S-mode trap handler
    csrr s0, scause

    # Check interrupt bit (bit 63)
    srli s1, s0, 63
    beqz s1, s_not_interrupt

    # Extract cause code
    andi s2, s0, 0x3F

    # Verify cause == 5 (supervisor timer interrupt)
    li   s3, 5
    bne  s2, s3, s_fail

    # Timer interrupt received in S-mode! Success.
    # Clear timer by setting mtimecmp to max (need to ecall to M-mode for MMIO)
    # Actually, sstatus/sie are accessible from S-mode but CLINT MMIO at
    # 0x20000c00 might need M-mode access depending on PMP.
    # For now, just disable STIE to prevent re-entry.
    li   t0, 0x20
    csrc sie, t0

    # Disable S-mode global interrupts
    li   t0, 0x2
    csrc sstatus, t0

    # Terminate: ecall from S-mode (cause 9) -> M-mode
    la   t0, s_ecall_term
    csrw sepc, t0
    sret

s_ecall_term:
    ecall                    # S-mode ecall (cause 9) -> M-mode

s_not_interrupt:
    # Synchronous exception in S-mode handler
    j    s_fail

s_fail:
    j    s_fail

.align 4
mtvec_handler:
    # M-mode handler
    csrr s0, mcause

    # Cause 9 (S-mode ecall) -> terminate
    li   s1, 9
    beq  s0, s1, m_terminate

    # Cause 11 (M-mode ecall) -> terminate
    li   s1, 11
    beq  s0, s1, do_terminate

    # Check if timer interrupt reached M-mode (shouldn't happen - it's delegated)
    srli s1, s0, 63
    bnez s1, timer_in_mmode

    j    fail

timer_in_mmode:
    # Timer interrupt in M-mode - clear it and forward to S-mode
    # This happens if the delegation isn't working correctly
    # Set mtimecmp high to clear
    li   t0, 0x20000c00
    li   t1, -1
    sw   t1, 0(t0)
    sw   t1, 4(t0)
    # Still mark as fail since it should have been delegated
    j    fail

m_terminate:
    # Clear timer before terminating
    li   t0, 0x20000c00
    li   t1, -1
    sw   t1, 0(t0)
    sw   t1, 4(t0)

    li   s0, 0x1800
    csrs mstatus, s0
    la   s0, final_ecall
    csrw mepc, s0
    mret

final_ecall:
    ecall                    # cause 11 -> terminates simulation

do_terminate:
    j    halt

fail:
    j    fail

halt:
    j    halt

.section .data
.align 6
tohost:      .dword 0
fromhost:    .dword 0
