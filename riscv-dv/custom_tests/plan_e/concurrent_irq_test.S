# B1 — concurrent IRQ priority test (M-ext vs M-timer)
#
# Arms BOTH mip.MEIP and mip.MTIP to be pending simultaneously, then enables
# mstatus.MIE. Privileged spec §3.1.9: M-ext (cause 11) > M-timer (cause 7).
# So the FIRST trap delivered must be M-external. The handler captures the
# first cause (s3) for the priority check, then claims/completes M-ext.
# After mret, MTIP is still pending → second trap is M-timer; that handler
# clears MTIMECMP=-1 and, on completion of both, ECALLs to end the test.
#
# Setup:
#   - PLIC source 1 (PTC, idle), priority=1, threshold=0, M-context enabled.
#     TB plusargs: +plic_inject_source=1 +plic_inject_at=N drives
#     gateway_pending[1] for one cycle, latching ip_reg[1].
#   - mie = MEIE | MTIE; mstatus.MIE held off until both bits arm.
#   - MTIMECMP = 1000 (÷5 prescaler → MTIP rises around cycle ~5000).
#   - Spin reading mip until both bits set, then enable MIE.
#
# Handler ECALLs directly on success (like plic_irq_inject_test.S) — avoids
# the latent cinst_pc=0/mepc=0 corner when csrsi fires the trap on its own
# instruction. State (s1) is a bitmask: bit0=ext_done, bit1=timer_done.
#
# Pass: gp=1.
# Fail ids:
#   gp=2  first trap was M-timer (priority order wrong)
#   gp=3  PLIC claim returned wrong source ID
#   gp=4  busy spin timed out without both bits handled
#   gp=5  arm spin timed out (one or both mip bits never set together)
#   gp=6  unexpected mcause delivered to handler

.section .text
.globl _start
.equ EXPECTED_SOURCE, 1

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    # MPP=11, MPIE=0, MIE=0. After mret: MIE=0 in main.
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    csrci   mstatus, 0x8                    # defensive: pin MIE=0

    li      s1, 0                           # bitmask: bit0 ext, bit1 timer
    li      s3, 0                           # first mcause seen

    # ---------- PLIC setup ----------
    li      t0, 0x21000000 + (EXPECTED_SOURCE * 4)
    li      t1, 1
    sw      t1, 0(t0)                       # priority[1] = 1
    li      t0, 0x21002000
    li      t1, (1 << EXPECTED_SOURCE)
    sw      t1, 0(t0)                       # enable[ctx=0] bit 1
    li      t0, 0x21200000
    sw      x0, 0(t0)                       # threshold[ctx=0] = 0

    # mie = MEIE | MTIE
    li      t0, (1 << 11) | (1 << 7)
    csrw    mie, t0

    # MTIMECMP @ 0x20014000 (low) / 0x20014004 (high). Low = 1000.
    li      t0, 0x20014000
    li      t1, 1000
    sw      t1, 0(t0)
    sw      x0, 4(t0)

    # Wait for both mip bits before enabling MIE.
    li      t2, (1 << 11) | (1 << 7)
    li      t5, 200000
arm_spin:
    addi    t5, t5, -1
    beqz    t5, fail_arm_timeout
    csrr    t3, mip
    and     t4, t3, t2
    bne     t4, t2, arm_spin

    # Enable MIE. Trap fires next; handler ECALLs on success.
    csrsi   mstatus, 0x8

    # Busy spin as a fallback timeout. The handler should ECALL before
    # this expires when both flags are set.
    li      a0, 1000000
busy_spin:
    addi    a0, a0, -1
    bnez    a0, busy_spin
    li      gp, 4
    ecall

fail_arm_timeout:   li gp, 5; ecall

# =====================================================================
# M-mode trap handler — by-cause dispatch; ECALLs on completion of both.
# =====================================================================
.align 2
mtvec_handler:
    csrr    t0, mcause

    # Capture first cause for the priority check.
    bnez    s3, after_first
    mv      s3, t0
after_first:

    li      t1, 0x800000000000000B
    beq     t0, t1, h_ext
    li      t1, 0x8000000000000007
    beq     t0, t1, h_timer
    li      gp, 6
    ecall

h_ext:
    li      t2, 0x21200004
    lw      t3, 0(t2)                       # claim
    li      t4, EXPECTED_SOURCE
    bne     t3, t4, fail_wrong_id
    sw      t3, 0(t2)                       # complete
    ori     s1, s1, 1
    j       check_done

h_timer:
    li      t2, 0x20014000
    li      t3, -1
    sw      t3, 0(t2)
    sw      t3, 4(t2)
    ori     s1, s1, 2
    j       check_done

check_done:
    li      t0, 3
    bne     s1, t0, more_irqs               # not done yet — mret for the next IRQ

    # Both done — verify priority and exit.
    li      t0, 0x800000000000000B
    bne     s3, t0, fail_priority
    li      gp, 1
    ecall

more_irqs:
    # Drain MEIP/MTIP propagation (PLIC ip_reg → csr_file irq_*_ff are FFs).
    nop; nop; nop; nop; nop; nop; nop; nop
    mret

fail_wrong_id:  li gp, 3; ecall
fail_priority:  li gp, 2; ecall
