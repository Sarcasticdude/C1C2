# Plan E: SCOUNTEREN spec-compliance — Issue 12 (2026-06-06)
# Per RISC-V Privileged Spec §3.1.11: scounteren MUST be implemented when
# S-mode is implemented. Our RTL fix adds it as WARL hardwired-zero
# (csr_file.sv non_existent allowlist; reads return 0, writes silently dropped).
#
# Before fix: writing 0x106 raised illegal-instruction trap.
# After fix:  write any value, read back 0 (hardwired-zero), no trap.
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
    # Sentinel: any trap → gp=4 (illegal-instr regression)
    li      gp, 4
    mret

main:
    # 1) initial scounteren must be 0
    csrr    t0, 0x106             # scounteren
    bnez    t0, fail_initial

    # 2) write 0x7, read back, expect 0 (hardwired-zero)
    li      t0, 0x7
    csrw    0x106, t0
    csrr    t1, 0x106
    bnez    t1, fail_w7

    # 3) write 0xffffffff, read back, expect 0
    li      t0, 0xffffffff
    csrw    0x106, t0
    csrr    t1, 0x106
    bnez    t1, fail_wmax

    # 4) verify mcounteren behaves the same (Issue 8 — also hardwired-zero)
    li      t0, 0xffffffff
    csrw    0x306, t0             # mcounteren
    csrr    t1, 0x306
    bnez    t1, fail_mcounteren

    # Reached here ⇒ no illegal-instruction trap fired and all reads == 0
    li      gp, 1
    j       done

fail_initial:    li gp, 2; j done
fail_w7:         li gp, 3; j done
# gp=4 reserved for illegal-instr trap (set in _start)
fail_wmax:       li gp, 5; j done
fail_mcounteren: li gp, 6; j done

done:
    ecall

.align 2
mtvec_handler:
    # On any unexpected trap (illegal-instr), gp stays at 4 (set in _start)
    # and we ecall to finish. The TB sees gp != 1 → test fails.
    j       done2
done2:
    ecall
