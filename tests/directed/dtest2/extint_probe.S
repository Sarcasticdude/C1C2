// extint_probe.S -- does a write to Concordia's SIM_MEIP register raise a machine external
// interrupt, and does Sail do the same?
// ACT InterruptsS/InterruptsSSm fail with trap signature word 0 differing in mode (expected
// M-mode, actual S-mode). The ACT model's RVMODEL_SET_MEXT_INT writes CLINT_BASE+0x8000, a
// simulation-only register that exists only in Concordia's RTL (SIM_INT_GEN), and
// RVMODEL_SET_SEXT_INT writes a PLIC that Sail's config does not have. If Sail raises no
// interrupt here, the reference cannot reproduce these tests at all.
// x18 stage(99=end)  x20 traps  x21 first mcause
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        csrw    mideleg, zero           // nothing delegated: a MEI must land in M-mode
        li      t0, 0x800               // mie.MEIE (bit 11)
        csrw    mie, t0
        li      t0, 0x8                 // mstatus.MIE
        csrs    mstatus, t0
        li      x18, 2
        li      t1, 0x20018000          // SIM_MEIP (CLINT_BASE + 0x8000), bit0 = MEIP
        li      t2, 1
        sw      t2, 0(t1)
        nop
        nop
        nop
        nop
        nop
        nop
        li      x18, 99
        ecall
        .balign 4
m_handler:
        addi    x20, x20, 1
        bnez    x21, mh_s
        csrr    x21, mcause
mh_s:
        li      t1, 0x20018000
        sw      zero, 0(t1)             // clear so we do not loop
        csrw    mie, zero
        li      t1, 0x1800
        csrs    mstatus, t1
        li      x18, 99
        ecall
