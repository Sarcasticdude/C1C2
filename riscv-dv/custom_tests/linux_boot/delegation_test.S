# Test A3: Exception delegation (medeleg)
# Verifies: U-mode ecall (cause 8) delegated to S-mode handler via medeleg,
#           S-mode handler catches it with scause=8, returns via sret.
#
# Flow: M-mode _start -> set medeleg[8]=1 -> mret to S-mode
#       -> S-mode sets stvec, enters U-mode via sret
#       -> U-mode ecall -> trapped to S-mode (scause=8) -> sret to U-mode
#       -> U-mode ecall again -> S-mode handler -> ecall from S-mode (cause 9) -> M-mode terminates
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

    # Delegate U-mode ecall (cause 8) to S-mode
    li   t0, (1 << 8)
    csrw medeleg, t0

    # Set MPP=S-mode (01), MPIE=1
    li   t0, 0x0880
    csrw mstatus, t0

    # Set mepc to S-mode code
    la   t0, s_mode_entry
    csrw mepc, t0

    # Enter S-mode
    mret

s_mode_entry:
    # Now in S-mode
    # Set up S-mode trap vector
    la   t0, stvec_handler
    csrw stvec, t0

    # Set SPP=U(0), SPIE=1
    # sstatus: SPP[8]=0 (U-mode), SPIE[5]=1
    li   t0, 0x0020
    csrw sstatus, t0

    # Set sepc to U-mode code
    la   t0, u_mode_entry
    csrw sepc, t0

    # Enter U-mode via sret
    sret

u_mode_entry:
    # Now in U-mode
    li   a0, 0xCAFE

    # First ecall from U-mode -> delegated to S-mode (scause=8)
    ecall

    # After S-mode handler returns via sret:
    addi a1, a0, 1           # a1 = 0xCAFF

    # Second ecall -> S-mode handler terminates
    ecall

    # Should never reach here
    j    fail

.align 4
stvec_handler:
    # S-mode trap handler (for delegated exceptions)
    csrr s0, scause

    # Verify scause == 8 (U-mode ecall, delegated to S-mode)
    li   s1, 8
    bne  s0, s1, s_fail

    # Count ecalls
    la   s2, secall_count
    lw   s3, 0(s2)
    addi s3, s3, 1
    sw   s3, 0(s2)

    # If 2nd delegated ecall, escalate to M-mode to terminate
    li   s4, 2
    beq  s3, s4, s_terminate

    # First ecall: advance sepc past ecall, return to U-mode via sret
    csrr s2, sepc
    addi s2, s2, 4
    csrw sepc, s2
    sret

s_terminate:
    # From S-mode, do ecall (cause 9, NOT delegated) -> goes to M-mode
    ecall

s_fail:
    j    s_fail

.align 4
mtvec_handler:
    # M-mode handler - for non-delegated traps
    csrr s0, mcause

    # Cause 8 should NOT reach here (it's delegated!)
    li   s1, 8
    beq  s0, s1, fail

    # Cause 9 (S-mode ecall) -> terminate
    li   s1, 9
    beq  s0, s1, m_terminate

    # Cause 11 (M-mode ecall) -> terminate
    li   s1, 11
    beq  s0, s1, do_terminate

    j    fail

m_terminate:
    # Switch to M-mode and do final ecall
    li   s0, 0x1800          # MPP=M(11)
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
.align 2
secall_count: .word 0
