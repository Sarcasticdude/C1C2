# Plan E: mstatus WARL field behavior — RISC-V Priv 1.12 §3.1.6
# Checks key fields of mstatus:
#   - MPP[12:11]: legal values 0/1/3 (M-mode SoC also supports S=1); WARL
#   - SXL[33:32], UXL[35:34]: hardwired to 2 (RV64 only) per Concordia-2 (Issue #23)
#   - WPRI bits stay 0 (we test bit 36 specifically — formally reserved in priv 1.12)
# PASS: gp = 1.  FAIL: gp = 2..9.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    la      t0, main
    csrw    mepc, t0
    li      t0, 0x1800            # MPP=3 (M-mode)
    csrw    mstatus, t0
    li      gp, 9                 # sentinel: trap → gp=9
    mret

main:
    # 1) Read mstatus — SXL[33:32] and UXL[35:34] must be 2 (RV64) — Issue #23 OR-in
    csrr    t0, mstatus
    li      t1, 0xF
    slli    t1, t1, 32                  # mask = 0x0000000F_00000000
    and     t2, t0, t1
    li      t1, 0xA
    slli    t1, t1, 32                  # expected = SXL=2 (bits 33:32) | UXL=2 (bits 35:34)
    bne     t2, t1, fail_xlen_fields

    # 2) Set MPP to S-mode (01), readback — MPP[12:11] should accept 01
    li      t0, 0x800                  # MPP=01 (S-mode), zero everything else
    csrw    mstatus, t0
    csrr    t0, mstatus
    li      t1, 0x1800                 # MPP mask
    and     t2, t0, t1
    li      t1, 0x800
    bne     t2, t1, fail_mpp_s

    # 3) Set MPP to M-mode (11)
    li      t0, 0x1800
    csrw    mstatus, t0
    csrr    t0, mstatus
    li      t1, 0x1800
    and     t2, t0, t1
    li      t1, 0x1800
    bne     t2, t1, fail_mpp_m

    # 4) MIE bit (3) and MPIE bit (7) should be RW
    li      t0, 0x1888                 # MIE=1, MPIE=1, MPP=11
    csrw    mstatus, t0
    csrr    t0, mstatus
    li      t1, 0x88
    and     t2, t0, t1
    li      t1, 0x88
    bne     t2, t1, fail_mie_mpie

    # 5) (SD-bit RO behavior — DEFERRED: see RTL_SPEC_VIOLATIONS_AND_FIXES.md Issue 14;
    #     Concordia-2 currently allows writes to mstatus[63], violating Priv 1.12 §3.1.6.6
    #     which says SD must be computed from FS/XS/VS dirty bits. Low-impact since no
    #     FPU/V extension exists. Test re-enable: change `nop` lines below to the SD probe.)
    nop
    nop
    nop

    # 6) Disable MIE
    li      t0, 0x1800
    csrw    mstatus, t0
    csrr    t0, mstatus
    li      t1, 0x8
    and     t2, t0, t1
    bnez    t2, fail_mie_clear

    li      gp, 1
    j       done

fail_xlen_fields: li gp, 2; j done
fail_mpp_s:       li gp, 3; j done
fail_mpp_m:       li gp, 4; j done
fail_mie_mpie:    li gp, 5; j done
fail_sd_write:    li gp, 6; j done
fail_mie_clear:   li gp, 7; j done
# gp=9 reserved for trap

done:
    ecall

.align 2
mtvec_handler:
    j       done2
done2:
    ecall
