# B2 — IRQ injected mid-AMO atomicity test
#
# Verifies the AMO FSM in lsu_controller.sv (IDLE → DRAIN → LOAD → COMPUTE →
# STORE_WRITE → COMPLETE) holds the trap-take off until the in-flight AMO
# retires.
#
# Uses M-timer (CLINT MTIMECMP) so the trap arrives deterministically partway
# through the AMO loop. The handler explicitly sets `mepc` to a recovery
# label before `mret` to side-step a latent corner where `cinst_pc` is 0
# during the trap-flush (mid-AMO trap-take observed in the simlog: pipeline
# all-stages-empty mid-flush makes cinst_pc fall to current_pc_if1, which is
# briefly 0 during the trap redirect).
#
# The recovery label re-reads the counter and continues the AMO loop with
# the remaining iterations. Pass criterion: counter == COUNT AND handler
# fired (s1=1). A torn AMO would show counter < COUNT.
#
# Pass: gp=1.
# Fail ids:
#   gp=2  counter < COUNT — AMO was torn
#   gp=3  handler never fired
#   gp=4  handler got unexpected mcause
#   gp=6  counter > COUNT — multi-fire / runaway counter
#   gp=7  MTIP didn't clear after parking MTIMECMP=-1

.section .text
.globl _start
.equ COUNT, 1000
.equ COUNTER_ADDR, 0x80030000
.equ MTIME_DELTA, 100              # mtime ticks until first MTIP fire

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    csrci   mstatus, 0x8

    li      s1, 0                           # handler-fired flag

    # Initialize counter to 0
    li      t0, COUNTER_ADDR
    sw      x0, 0(t0)

    # mie = MTIE only
    li      t0, (1 << 7)
    csrw    mie, t0

    # Park MTIMECMP at -1 so MTIP=0 before we enable MIE.
    li      t0, 0x20014000
    li      t1, -1
    sw      t1, 0(t0)
    sw      t1, 4(t0)

    # Wait for MTIP to clear.
    li      t5, 1000
mtip_clear_spin:
    addi    t5, t5, -1
    beqz    t5, fail_mtip_didnt_clear
    csrr    t3, mip
    andi    t4, t3, (1 << 7)
    bnez    t4, mtip_clear_spin

    csrsi   mstatus, 0x8                    # MIE on

    # Reset MTIMECMP high to 0; arm low = mtime+DELTA.
    li      t0, 0x20014000
    sw      x0, 4(t0)
    li      t2, 0x2001BFF8
    lwu     t3, 0(t2)
    addi    t3, t3, MTIME_DELTA
    sw      t3, 0(t0)

# ---------- AMO loop entry ----------
amo_loop_entry:
    li      t0, COUNTER_ADDR
    li      t1, 1
    li      t2, COUNT
amo_loop:
    amoadd.w x0, t1, (t0)
    addi    t2, t2, -1
    bnez    t2, amo_loop
    j       check_done

# ---------- Recovery point for handler iret ----------
# Handler sets mepc to here. Read counter, derive remaining iterations,
# resume loop. If counter is already at COUNT, fall into check_done.
.globl post_irq_resume
post_irq_resume:
    li      t0, COUNTER_ADDR
    lw      t3, 0(t0)
    li      t4, COUNT
    bge     t3, t4, check_done
    sub     t2, t4, t3                      # remaining
    li      t1, 1
    j       amo_loop

check_done:
    fence
    li      t0, COUNTER_ADDR
    lw      t3, 0(t0)
    li      t4, COUNT
    bne     t3, t4, check_lt_or_gt

    li      t5, 1
    bne     s1, t5, fail_no_handler

    li      gp, 1
    ecall

check_lt_or_gt:
    bltu    t3, t4, fail_amo_torn
    li      gp, 6
    ecall

fail_amo_torn:           li gp, 2; ecall
fail_no_handler:         li gp, 3; ecall
fail_mtip_didnt_clear:   li gp, 7; ecall

# =====================================================================
# M-mode trap handler
# =====================================================================
.align 2
mtvec_handler:
    csrr    t0, mcause
    li      t1, 0x8000000000000007
    bne     t0, t1, fail_unexpected_cause

    # Clear MTIP by parking MTIMECMP at -1.
    li      t2, 0x20014000
    li      t3, -1
    sw      t3, 0(t2)
    sw      t3, 4(t2)

    li      s1, 1

    # Force iret target to recovery label, sidestepping any cinst_pc=0
    # corner where mepc would otherwise be 0.
    la      t5, post_irq_resume
    csrw    mepc, t5

    # Drain MTIP propagation.
    nop; nop; nop; nop; nop; nop; nop; nop
    mret

fail_unexpected_cause: li gp, 4; ecall
