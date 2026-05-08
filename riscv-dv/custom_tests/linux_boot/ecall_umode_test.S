# Test A1: U-mode ecall (exception cause 8)
# Verifies: mret to U-mode, ecall from U-mode generates mcause=8,
#           handler returns to U-mode, second ecall terminates via M-mode.
#
# Flow: M-mode _start -> mret to U-mode -> ecall (cause 8) -> M-mode handler
#       -> mret back to U-mode -> ecall (cause 8) -> handler terminates via M-mode ecall
#
.globl _start
.section .text
.option norvc

_start:
    # Verify hart 0
    csrr t0, mhartid
    bnez t0, fail

    # Set up M-mode trap vector (direct mode)
    la   t0, mtvec_handler
    csrw mtvec, t0

    # Disable all interrupts
    csrw mie, zero

    # Configure PMP to allow full access for S/U modes
    # PMP entry 0: NAPOT covering entire address space (addr = 0x1FFFFFFF -> 2^32 range)
    # pmpcfg0[7:0] = L(0) | 00 | A=NAPOT(01) | X(1) | W(1) | R(1) = 0x1F
    li   t0, -1              # 0xFFFFFFFFFFFFFFFF -> NAPOT for all addresses
    srli t0, t0, 1           # 0x7FFFFFFFFFFFFFFF
    csrw pmpaddr0, t0
    li   t0, 0x1F            # A=NAPOT, XWR=111
    csrw pmpcfg0, t0

    # Clear mstatus, set MPP=U-mode (00), MPIE=1
    # mstatus: MPP[12:11]=00 (U-mode), MPIE[7]=1
    li   t0, 0x0080
    csrw mstatus, t0

    # Set mepc to user code
    la   t0, user_code
    csrw mepc, t0

    # Jump to U-mode
    mret

user_code:
    # We are now in U-mode
    # Do some computation to verify core is functional
    li   a0, 42
    li   a1, 58
    add  a2, a0, a1          # a2 = 100

    # First ecall from U-mode -> should trap with mcause=8
    ecall

    # After handler returns us here:
    # a3 should still be whatever we set (handler doesn't touch it)
    addi a3, a2, 1           # a3 = 101

    # Second ecall from U-mode -> handler will terminate
    ecall

    # Should never reach here
    j    fail

.align 4
mtvec_handler:
    # Save context (use s-registers carefully)
    csrr s0, mcause

    # Verify cause == 8 (U-mode ecall)
    li   s1, 8
    bne  s0, s1, check_other

    # U-mode ecall handler
    # Count ecalls using memory counter
    la   s2, ecall_count
    lw   s3, 0(s2)
    addi s3, s3, 1
    sw   s3, 0(s2)

    # If this is the 2nd ecall, terminate
    li   s4, 2
    beq  s3, s4, terminate

    # First ecall: advance mepc past ecall (4 bytes), return to U-mode
    csrr s2, mepc
    addi s2, s2, 4
    csrw mepc, s2

    # MPP should already be U-mode (00) since we trapped from U-mode
    # mret will return to U-mode
    mret

check_other:
    # If cause 11 (M-mode ecall), terminate
    li   s1, 11
    beq  s0, s1, do_terminate
    # Unexpected exception
    j    fail

terminate:
    # Switch to M-mode for termination ecall
    # Read mstatus, set MPP=M (11)
    li   s0, 0x1800          # MPP bits [12:11] = 11
    csrs mstatus, s0
    la   s0, final_ecall
    csrw mepc, s0
    mret

final_ecall:
    # Now in M-mode, this ecall (cause 11) terminates simulation
    ecall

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
.align 2
ecall_count: .word 0
