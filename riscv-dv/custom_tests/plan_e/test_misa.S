# Plan E: misa.S / misa.U bits — Issue 10 (2026-06-06)
# Verifies csr_file.sv:947 — misa reports bit 18 (S-mode) and bit 20 (U-mode)
# Without fix: misa = 0x8000_0000_0000_1105 (only I+M+A+C)
# With fix:    misa = 0x8000_0000_0014_1105 (I+M+A+C + S + U)
# PASS: gp = 1.  FAIL: gp = 2..6.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    csrr    t0, misa

    # 1) MXL[63:62] == 2 (RV64)
    srli    t1, t0, 62
    li      t2, 2
    bne     t1, t2, fail_mxl

    # 2) Bit 8 (I) set
    li      t1, 1 << 8
    and     t2, t0, t1
    beqz    t2, fail_i

    # 3) Bit 12 (M) set
    li      t1, 1 << 12
    and     t2, t0, t1
    beqz    t2, fail_m

    # 4) Bit 18 (S) set — Issue 10 fix
    li      t1, 1 << 18
    and     t2, t0, t1
    beqz    t2, fail_s

    # 5) Bit 20 (U) set — Issue 10 fix
    li      t1, 1 << 20
    and     t2, t0, t1
    beqz    t2, fail_u

    li      gp, 1
    j       done

fail_mxl: li gp, 2; j done
fail_i:   li gp, 3; j done
fail_m:   li gp, 4; j done
fail_s:   li gp, 5; j done
fail_u:   li gp, 6; j done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
