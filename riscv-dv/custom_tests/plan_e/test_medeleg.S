# Plan E: medeleg WARL behavior — RISC-V Priv 1.12 §3.1.13
#
# medeleg controls which exceptions get delegated from M-mode to S-mode.
# Per spec: writes are WARL with implementation-defined legal mask. Bit 11
# (M-mode ecall) is always 0 — you can't delegate M-mode ECALL to S-mode.
#
# This test verifies medeleg accepts the standard delegation bits OpenSBI sets:
#   bit 0  — instruction misaligned
#   bit 1  — instruction access fault
#   bit 2  — illegal instruction
#   bit 3  — breakpoint
#   bit 4  — load address misaligned
#   bit 5  — load access fault
#   bit 6  — store/AMO address misaligned
#   bit 7  — store/AMO access fault
#   bit 8  — ecall from U-mode
#   bit 9  — ecall from S-mode (S-mode can't be delegated to S; usually masked)
#   bit 11 — ecall from M-mode (MUST be 0)
#   bit 12 — instruction page fault
#   bit 13 — load page fault
#   bit 15 — store/AMO page fault
#
# PASS: gp = 1.  FAIL: gp = 2..9.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 9                 # sentinel
    mret

main:
    # 1) Initial medeleg should be 0 (reset value)
    csrr    t0, medeleg
    bnez    t0, fail_init

    # 2) Write the canonical OpenSBI delegation mask, read back, verify
    #    Mask: bits 0,1,2,3,4,5,6,7,8,12,13,15 (exclude 9,10,11,14)
    #    = 0xb1ff (no bit 9,10,11; with 12,13,15)
    li      t0, 0xb1ff
    csrw    medeleg, t0
    csrr    t1, medeleg
    bne     t0, t1, fail_openSBI_mask

    # 3) Try to set bit 11 (M-ecall delegation). Per spec, MUST stay 0.
    li      t0, 0x800             # bit 11 only
    csrw    medeleg, t0
    csrr    t1, medeleg
    li      t3, 0x800
    and     t2, t1, t3
    bnez    t2, fail_m_ecall_delegated

    # 4) Clear medeleg, verify
    li      t0, 0
    csrw    medeleg, t0
    csrr    t1, medeleg
    bnez    t1, fail_clear

    # 5) Write all-ones, read back — must have bit 11 (and any reserved bits) cleared
    li      t0, -1                # all ones
    csrw    medeleg, t0
    csrr    t1, medeleg
    li      t3, 0x800
    and     t2, t1, t3         # bit 11
    bnez    t2, fail_all_ones_m_ecall

    li      gp, 1
    j       done

fail_init:                li gp, 2; j done
fail_openSBI_mask:        li gp, 3; j done
fail_m_ecall_delegated:   li gp, 4; j done
fail_clear:               li gp, 5; j done
fail_all_ones_m_ecall:    li gp, 6; j done
# gp=9 reserved for trap

done:
    ecall

.align 2
mtvec_handler:
    j       done2
done2:
    ecall
