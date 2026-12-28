# B3 — IRQ during MMIO stream
#
# Stresses the uc_done_q rob_id-aware gate (Common Issue #17) and the
# load_unit selective flush (Common Issue #18) together: a tight loop of
# back-to-back uncached store + load to a PLIC priority register, with an
# M-timer IRQ arriving mid-stream. After the trap, the LSU must:
#   - not wedge (uc_done_q properly clears across trap-induced flush)
#   - not return SLVERR for in-flight stores (would surface as ld_access_fault)
#   - drain or cleanly complete pending UC ops before iret
#
# Target register: PLIC priority[2] @ 0x21000008. Source 2 (i2c_irq) is
# never enabled in this test's PLIC context, so writes don't affect IRQ
# delivery — it's just a writable MMIO scratch.
#
# Uses M-timer IRQ (MTIMECMP delta) for deterministic mid-loop arrival.
# Handler sets mepc to recovery label (sidestep cinst_pc=0 corner).
#
# Pass: gp=1.
# Fail ids:
#   gp=2  read-back didn't match last write — uncached MMIO data corrupted
#   gp=3  handler never fired
#   gp=4  handler got unexpected mcause (e.g., access-fault from SLVERR)
#   gp=5  loop counter mismatch (stuck or runaway)
#   gp=7  MTIP didn't clear

.section .text
.globl _start
.equ COUNT, 200
.equ MMIO_SCRATCH, 0x21000008      # PLIC priority[2]
.equ MTIME_DELTA, 100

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
    li      s2, 0                           # iteration counter (visible at end)

    # mie = MTIE only (MEIE off so PLIC source-2 writes don't trigger anything)
    li      t0, (1 << 7)
    csrw    mie, t0

    # Park MTIMECMP at -1 to clear MTIP.
    li      t0, 0x20014000
    li      t1, -1
    sw      t1, 0(t0)
    sw      t1, 4(t0)

    li      t5, 1000
mtip_clear_spin:
    addi    t5, t5, -1
    beqz    t5, fail_mtip_didnt_clear
    csrr    t3, mip
    andi    t4, t3, (1 << 7)
    bnez    t4, mtip_clear_spin

    csrsi   mstatus, 0x8                    # MIE on

    # Arm MTIMECMP = mtime + DELTA.
    li      t0, 0x20014000
    sw      x0, 4(t0)
    li      t2, 0x2001BFF8
    lwu     t3, 0(t2)
    addi    t3, t3, MTIME_DELTA
    sw      t3, 0(t0)

# ---------- MMIO loop ----------
mmio_loop_entry:
    li      t0, MMIO_SCRATCH
    li      s2, 0
mmio_loop:
    sw      s2, 0(t0)                       # uncached store
    lwu     t1, 0(t0)                       # uncached load (read-back)
    andi    t3, s2, 7                       # priority is PRIORITY_WIDTH = 3 bits wide
    bne     t1, t3, fail_readback_mismatch  # data must match
    addi    s2, s2, 1
    li      t2, COUNT
    bne     s2, t2, mmio_loop

    j       check_done

# ---------- Recovery point for handler iret ----------
.globl post_irq_resume
post_irq_resume:
    # Resume from current iteration in s2; t0 may be clobbered.
    li      t0, MMIO_SCRATCH
    j       mmio_loop

check_done:
    fence

    li      t2, COUNT
    bne     s2, t2, fail_count

    li      t5, 1
    bne     s1, t5, fail_no_handler

    li      gp, 1
    ecall

fail_readback_mismatch:  li gp, 2; ecall
fail_no_handler:         li gp, 3; ecall
fail_count:              li gp, 5; ecall
fail_mtip_didnt_clear:   li gp, 7; ecall

# =====================================================================
# M-mode trap handler — clear MTIP, route iret to recovery.
# =====================================================================
.align 2
mtvec_handler:
    csrr    t0, mcause

    # Allow only M-timer. Anything else (e.g. mcause=5/7 access fault from
    # SLVERR) → fail.
    li      t1, 0x8000000000000007
    bne     t0, t1, fail_unexpected_cause

    # Clear MTIP via MTIMECMP=-1.
    li      t2, 0x20014000
    li      t3, -1
    sw      t3, 0(t2)
    sw      t3, 4(t2)

    li      s1, 1

    # Route iret to recovery (sidestep cinst_pc=0 corner).
    la      t5, post_irq_resume
    csrw    mepc, t5

    nop; nop; nop; nop; nop; nop; nop; nop
    mret

fail_unexpected_cause: li gp, 4; ecall
