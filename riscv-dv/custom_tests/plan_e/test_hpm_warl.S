# Plan E: HPM counter/event WARL hardwired-zero — Issue 8 (2026-06-06)
# Per RISC-V Privileged Spec §3.1.13: mhpmcounter3..31 + mhpmevent3..31 are
# optional. If unimplemented, they MUST exist as WARL hardwired-zero.
# Our RTL adds 12'hB03..B1F and 12'h323..33F to csr_file.sv non_existent
# allowlist → reads return 0, writes dropped, no trap.
# Also covers mcountinhibit (0x320) and mstateen0 (0x30C / 0x31C) — Issue 13.
#
# PASS: gp = 1.  FAIL: gp = 2..8.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 8                 # sentinel: any trap → gp=8
    mret

main:
    # mhpmcounter3 = 0xB03 — write nonzero, read back 0
    li      t0, 0xdeadbeef
    csrw    0xB03, t0
    csrr    t1, 0xB03
    bnez    t1, fail_hpmc3

    # mhpmcounter5 = 0xB05
    li      t0, 0xfa
    csrw    0xB05, t0
    csrr    t1, 0xB05
    bnez    t1, fail_hpmc5

    # mhpmcounter31 = 0xB1F (boundary)
    li      t0, 0x123456
    csrw    0xB1F, t0
    csrr    t1, 0xB1F
    bnez    t1, fail_hpmc31

    # mhpmevent3 = 0x323
    li      t0, 0x1
    csrw    0x323, t0
    csrr    t1, 0x323
    bnez    t1, fail_hpme3

    # mhpmevent31 = 0x33F (boundary)
    li      t0, 0x7f
    csrw    0x33F, t0
    csrr    t1, 0x33F
    bnez    t1, fail_hpme31

    # mcountinhibit = 0x320
    li      t0, 0xfff
    csrw    0x320, t0
    csrr    t1, 0x320
    bnez    t1, fail_minh

    # mstateen0 = 0x30C — Issue 13
    li      t0, 0xffffffff
    csrw    0x30C, t0
    csrr    t1, 0x30C
    bnez    t1, fail_mstateen

    li      gp, 1
    j       done

fail_hpmc3:    li gp, 2; j done
fail_hpmc5:    li gp, 3; j done
fail_hpmc31:   li gp, 4; j done
fail_hpme3:    li gp, 5; j done
fail_hpme31:   li gp, 6; j done
fail_minh:     li gp, 7; j done
# gp=8 reserved for illegal-instr trap
fail_mstateen: li gp, 9; j done

done:
    ecall

.align 2
mtvec_handler:
    j       done2
done2:
    ecall
