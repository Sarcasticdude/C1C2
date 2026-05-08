# Test A2: S-mode ecall (exception cause 9)
# Verifies: mret to S-mode, ecall from S-mode generates mcause=9,
#           handler returns to S-mode, final termination via M-mode ecall.
#
# Flow: M-mode _start -> mret to S-mode -> ecall (cause 9) -> M-mode handler
#       -> mret back to S-mode -> S-mode does ecall again -> handler terminates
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

    # Disable all interrupts
    csrw mie, zero

    # Configure PMP to allow full access for S/U modes
    li   t0, -1
    srli t0, t0, 1
    csrw pmpaddr0, t0
    li   t0, 0x1F            # A=NAPOT, XWR=111
    csrw pmpcfg0, t0

    # Set MPP=S-mode (01), MPIE=1
    # mstatus: MPP[12:11]=01 (S-mode), MPIE[7]=1
    li   t0, 0x0880
    csrw mstatus, t0

    # Set mepc to supervisor code
    la   t0, supervisor_code
    csrw mepc, t0

    # Jump to S-mode
    mret

supervisor_code:
    # We are now in S-mode
    li   a0, 100
    li   a1, 200
    add  a2, a0, a1          # a2 = 300

    # First ecall from S-mode -> should trap with mcause=9
    ecall

    # After handler returns:
    addi a3, a2, 1           # a3 = 301

    # Second ecall from S-mode -> handler will terminate
    ecall

    # Should never reach here
    j    fail

.align 4
mtvec_handler:
    csrr s0, mcause

    # Check cause 9 (S-mode ecall)
    li   s1, 9
    bne  s0, s1, check_other

    # Count ecalls
    la   s2, ecall_count
    lw   s3, 0(s2)
    addi s3, s3, 1
    sw   s3, 0(s2)

    # If 2nd ecall, terminate
    li   s4, 2
    beq  s3, s4, terminate

    # First ecall: advance mepc, return to S-mode
    csrr s2, mepc
    addi s2, s2, 4
    csrw mepc, s2

    # MPP is already S-mode (01) since we trapped from S-mode
    mret

check_other:
    li   s1, 11
    beq  s0, s1, do_terminate
    j    fail

terminate:
    # Switch to M-mode for termination
    li   s0, 0x1800          # MPP=M(11)
    csrs mstatus, s0
    la   s0, final_ecall
    csrw mepc, s0
    mret

final_ecall:
    ecall                    # cause 11 -> terminates simulation

do_terminate:
    ecall               # M-mode ecall (cause 11) -> terminates simulation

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
