// sig_probe.S -- does Sail's simple_interrupt_generator at 0x21001000 raise an external
// interrupt? If so, the ACT model's RVMODEL_SET_*EXT_INT macros can poke it alongside
// Concordia's PLIC, and InterruptsS/InterruptsSSm become reproducible on both models
// instead of being reference-limited.
// Tries a few plausible encodings: bit0, MEIP bit(11), SEIP bit(9), all-ones.
// x18 stage  x20 traps  x21 first mcause  x22 which write triggered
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
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        csrw    mideleg, zero
        li      t0, 0xA00               // ONLY MEIE(11)+SEIE(9): MTIE would fire at once
                                        // because mtimecmp is unset (measured: mcause 0x...007)
        csrw    mie, t0
        li      t0, 0x8
        csrs    mstatus, t0
        li      t1, 0x20014000          // mtimecmp: push it far out
        li      t2, -1
        sd      t2, 0(t1)
        li      t3, 0x21001000          // SIG_PLATFORM_ADDRESS

        li      x22, 1
        li      t2, 1
        sw      t2, 0(t3)
        nop
        nop
        nop
        li      x22, 2
        li      t2, 0x800               // bit 11 = MEIP
        sw      t2, 0(t3)
        nop
        nop
        nop
        li      x22, 3
        li      t2, 0x200               // bit 9 = SEIP
        sw      t2, 0(t3)
        nop
        nop
        nop
        li      x22, 4
        li      t2, -1
        sw      t2, 0(t3)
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
        sw      zero, 0(t3)             // clear
        csrw    mie, zero
        li      t1, 0x1800
        csrs    mstatus, t1
        li      x18, 98
        ecall
