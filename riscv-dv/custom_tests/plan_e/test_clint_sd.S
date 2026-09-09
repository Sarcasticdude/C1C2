# Plan E: CLINT MTIMECMP 64-bit `sd` round-trip — Issue 5 (2026-06-06)
#
# Per ACLINT MTIMER spec, MTIMECMP is a 64-bit register at MMIO offset 0x4000.
# Both 32-bit-pair and 64-bit accesses must be supported.
#
# CURRENT RTL STATE (2026-06-06, no Issue 5 RTL fix yet):
#   - AXI is 64-bit; AXI→WB bridge is 64-bit; CLINT dat_i is 32-bit.
#   - soc_top.sv connects 64-bit wb_m2s_clint_dat to 32-bit clint_top.dat_i →
#     SystemVerilog implicit truncation drops the high 32 bits.
#   - A 64-bit `sd` to MTIMECMP_LOW writes only mtimecmp_lo; mtimecmp_hi never
#     gets the high half.
#   - OpenSBI sees mcause=7 in some sequencing — workaround in patch 0011.
#
# This test PROVES the workaround behavior is consistent: two 32-bit stores
# DO round-trip cleanly. When Issue 5 RTL fix lands, replace the two `sw` with
# a single `sd` and the test should still PASS.
#
# PASS: gp = 1.  FAIL: gp = 2..5.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 5                 # sentinel: trap → gp=5
    mret

main:
    li      t0, 0x20014000        # MTIMECMP_LOW
    li      t1, 0x20014004        # MTIMECMP_HIGH

    # 1) Two 32-bit stores (current working path, matches patch 0011)
    li      t2, 0xCAFEF00D
    sw      t2, 0(t0)
    li      t3, 0xDEADBEEF
    sw      t3, 0(t1)

    # 2) Read back via 32-bit loads
    lwu     t4, 0(t0)
    bne     t4, t2, fail_lo
    lwu     t4, 0(t1)
    bne     t4, t3, fail_hi

    # 3) Clear mtimecmp to avoid spurious timer IRQ later
    li      t2, 0
    sw      t2, 0(t1)             # clear hi first to prevent compare
    sw      t2, 0(t0)
    lwu     t4, 0(t0)
    bnez    t4, fail_clear_lo
    lwu     t4, 0(t1)
    bnez    t4, fail_clear_hi

    li      gp, 1
    j       done

fail_lo:       li gp, 2; j done
fail_hi:       li gp, 3; j done
fail_clear_lo: li gp, 4; j done
fail_clear_hi: li gp, 6; j done
# gp=5 reserved for trap

done:
    ecall

.align 2
mtvec_handler:
    j       done2
done2:
    ecall
