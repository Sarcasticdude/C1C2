// clint_msip.S -- does a store to the CLINT base (msip, 0x20010000) fault?
// All 9 remaining ACT failures diverge on exactly this store, in the common
// rvtest_boot_to_mmode_csr_init prologue: Sail executes it then traps; Concordia does not.
// PMP is wide open and we stay in M-mode, so neither can confound the result.
// x18 stage(99=end)  x20 traps  x21 first mcause  x22 first mtval
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0
        li      x22, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1                  // PMP NAPOT over everything, X+W+R
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0

        li      x18, 2
        lui     t0, 0x20010             // CLINT base = msip
        sw      zero, 0(t0)             // <-- the store under test
        li      x18, 3
        lui     t0, 0x20014             // mtimecmp (a DECODED CLINT register)
        sw      zero, 0(t0)             // control: this one must not fault
        li      x18, 99
        ecall

        .balign 4
m_handler:
        addi    x20, x20, 1
        bnez    x21, mh_skip
        csrr    x21, mcause
        csrr    x22, mtval
mh_skip:
        csrr    t0, mepc
        addi    t0, t0, 4
        csrw    mepc, t0
        li      t1, 0x1800
        csrs    mstatus, t1
        mret
