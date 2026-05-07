# A1 — mideleg[5] S-timer interrupt delegation
#
# Verifies that with mideleg[5]=1 a pending STIP, sie.STIE=1, sstatus.SIE=1
# while running in S-mode causes the trap to enter `stvec` (S-mode handler)
# rather than `mtvec`. CLAUDE.md flagged the timer demux as possibly needing
# the same direct-routing treatment as the external IRQ Phase 2 fix; this
# test answers that question definitively.
#
# Approach: rather than wait for CLINT MTIME to tick (which requires extra
# OpenSBI-style "MTIP -> STIP promotion" software), we set mip.STIP=1
# directly from M-mode (Privileged spec 1.12 §3.1.9 makes STIP M-mode
# writable). Then we mret to S-mode with the right enables; the S-timer
# trap should fire on the very next cycle.
#
# Pass: gp=1 set inside `stvec_handler` after scause==(1<<63)|5.
# fail ids:
#   gp=2  M-mode trap fired instead of S-mode (the bug we're checking for)
#   gp=3  S-mode trap fired but scause wrong
#   gp=4  no trap fired within bound (S-mode just spun)

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    la      t0, stvec_handler
    csrw    stvec, t0
    li      t0, 0x1800              # MPP=11 (M); start at main from M-mode
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # 0) PMP — allow S-mode full access. Without this, the S-mode
    #    instruction fetch right after mret faults with cause=1.
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT, RWX
    csrw    pmpcfg0, t0

    # 1) Delegate S-timer (bit 5 of mideleg)
    li      t0, (1 << 5)
    csrw    mideleg, t0

    # 2) Enable S-timer in mie/sie (mideleg[5]=1 makes bit 5 of mie shadow
    #    sie.STIE — same write either way).
    li      t0, (1 << 5)
    csrw    mie, t0

    # 3) Pre-set STIP in mip (M-mode write of a normally-S-only bit).
    li      t0, (1 << 5)
    csrs    mip, t0

    # 4) mret to S-mode with sstatus.SIE=1.
    #    mstatus[1]=SIE, mstatus[12:11]=MPP. Set MPP=01, SIE=1, MPIE=0.
    #    mstatus = (0b01 << 11) | (1 << 1) = 0x802.
    li      t0, 0x802
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    mret

# ====================================================================
# S-mode payload — should NOT execute; the pending S-timer interrupt
# should trap to stvec_handler immediately on entering S-mode.
# ====================================================================
smode_payload:
    # If we ran more than a few instructions here, the IRQ was missed.
    # Burn ~256 cycles waiting for the trap, then mark gp=4 and ecall.
    li      a0, 256
1:  addi    a0, a0, -1
    bnez    a0, 1b
    li      gp, 4                   # FAIL: no trap in bound
    ecall

# ====================================================================
# S-mode trap handler — expected target
# ====================================================================
.align 2
stvec_handler:
    csrr    t0, scause
    # Expected scause: (1<<63) | 5  -- S-timer interrupt
    # Use the constant 0x8000_0000_0000_0005 directly.
    li      t1, 0x8000000000000005
    bne     t0, t1, fail_scause

    li      gp, 1                   # PASS
    ecall

fail_scause:
    li      gp, 3
    ecall

# ====================================================================
# M-mode trap handler — should NOT fire if delegation works
# ====================================================================
.align 2
mtvec_handler:
    li      gp, 2                   # FAIL: S-timer hit M instead of S
    ecall
