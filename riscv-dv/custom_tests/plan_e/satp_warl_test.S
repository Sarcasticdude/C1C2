# Plan E: SATP WARL legalizer test
# Verifies csr_file.sv:537-557 — illegal MODE writes (sv57=10, sv48=9 etc.)
# preserve previous MODE field while updating ASID/PPN. Legal MODE writes
# (Bare=0, Sv39=8) commit whole.
# PASS: gp = 1.  FAIL: gp = 2..7 (specific failure id).

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=11 → mret returns to M-mode
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # 1) initial SATP must be 0 (reset value)
    csrr    t0, satp
    bnez    t0, fail_initial

    # 2) write legal Sv39: MODE=8, PPN=0x80008
    li      t0, 0x8000000000080008
    csrw    satp, t0
    csrr    t1, satp
    bne     t0, t1, fail_sv39_write

    # 3) illegal sv57: MODE=10, PPN=0x12345.
    #    Expected: MODE stays 8, ASID/PPN updated → 0x8000000000012345
    li      t0, 0xa000000000012345
    csrw    satp, t0
    csrr    t1, satp
    li      t2, 0x8000000000012345
    bne     t1, t2, fail_sv57_warl

    # 4) illegal sv48: MODE=9, PPN=0x77777.
    #    Expected: MODE stays 8, ASID/PPN updated → 0x8000000000077777
    li      t0, 0x9000000000077777
    csrw    satp, t0
    csrr    t1, satp
    li      t2, 0x8000000000077777
    bne     t1, t2, fail_sv48_warl

    # 5) legal Bare: MODE=0
    li      t0, 0x0
    csrw    satp, t0
    csrr    t1, satp
    bnez    t1, fail_bare_write

    # 6) write garbage MODE=15 (also illegal). Expect MODE stays 0.
    li      t0, 0xf000000000000abc
    csrw    satp, t0
    csrr    t1, satp
    li      t2, 0x0000000000000abc
    bne     t1, t2, fail_garbage_warl

    li      gp, 1                   # PASS
    j       done

fail_initial:        li gp, 2; j done
fail_sv39_write:     li gp, 3; j done
fail_sv57_warl:      li gp, 4; j done
fail_sv48_warl:      li gp, 5; j done
fail_bare_write:     li gp, 6; j done
fail_garbage_warl:   li gp, 7; j done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler           # ecall trap → spin; tb_mig_top will $finish
