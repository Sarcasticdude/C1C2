# Plan E: mtval/stval software round-trip — Priv 1.12 §3.1.10
#
# Verifies the CSR R/W path for mtval (0x343) and stval (0x143):
# csrw value, csrr same value (full 64-bit). Both must round-trip cleanly.
#
# Hardware-capture path (mtval = faulting VA on a real trap) is verified
# end-to-end by hade_off_fault_test.S (page-fault → trap handler reads mtval).
# This test focuses on the orthogonal software-write path, which is what
# OpenSBI exception handlers use when manually constructing trap context for
# delegation (`sbi_trap_redirect`).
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
    li      gp, 9                 # sentinel: trap → gp=9
    mret

main:
    # 1) mtval round-trip with high-bits set
    li      t0, 0xdeadbeefcafe1234
    csrw    mtval, t0
    csrr    t1, mtval
    bne     t0, t1, fail_mtval

    # 2) mtval clear
    li      t0, 0
    csrw    mtval, t0
    csrr    t1, mtval
    bnez    t1, fail_mtval_clear

    # 3) stval round-trip
    li      t0, 0x123456789abcdef0
    csrw    stval, t0
    csrr    t1, stval
    bne     t0, t1, fail_stval

    # 4) stval clear
    li      t0, 0
    csrw    stval, t0
    csrr    t1, stval
    bnez    t1, fail_stval_clear

    # 5) mtval and stval are independent
    li      t0, 0xaaaaaaaaaaaaaaaa
    csrw    mtval, t0
    li      t0, 0x5555555555555555
    csrw    stval, t0
    csrr    t1, mtval
    li      t2, 0xaaaaaaaaaaaaaaaa
    bne     t1, t2, fail_distinct

    # 6) Top bit must round-trip (no sign-extension oddity)
    li      t0, 1
    slli    t0, t0, 63
    csrw    mtval, t0
    csrr    t1, mtval
    bne     t0, t1, fail_top_bit

    li      gp, 1
    j       done

fail_mtval:       li gp, 2; j done
fail_mtval_clear: li gp, 3; j done
fail_stval:       li gp, 4; j done
fail_stval_clear: li gp, 5; j done
fail_distinct:    li gp, 6; j done
fail_top_bit:     li gp, 7; j done
# gp=9 reserved for trap

done:
    ecall

.align 2
mtvec_handler:
    j       done2
done2:
    ecall
