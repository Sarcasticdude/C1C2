// msip_works.S -- is Concordia's CLINT msip (0x20010000) a REAL software-interrupt source?
// The 9 remaining ACT failures all diverge on a store to 0x20010000: Sail faults, Concordia
// does not. Concordia's clint_wb.sv declares MSIP=0x20010000 and drives msip_out=msip[0],
// so the question is whether that write actually raises a machine software interrupt (mcause 3)
// -- i.e. whether Concordia is right and Sail merely lacks the register.
// x18 stage(99=end)  x20 traps  x21 first mcause  x23 msip readback
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0
        li      x23, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        li      t0, 0x8                 // mie.MSIE (bit 3)
        csrw    mie, t0
        li      t0, 0x8                 // mstatus.MIE
        csrs    mstatus, t0
        li      x18, 2
        lui     t1, 0x20010             // CLINT msip
        li      t2, 1
        sw      t2, 0(t1)               // raise the machine software interrupt
        lw      x23, 0(t1)              // read it back
        nop
        nop
        nop
        nop
        li      x18, 99
        ecall
        .balign 4
m_handler:
        addi    x20, x20, 1
        bnez    x21, mh_skip
        csrr    x21, mcause
mh_skip:
        lui     t1, 0x20010             // clear msip so we do not loop
        sw      zero, 0(t1)
        li      t1, 0
        csrw    mie, t1
        li      t1, 0x1800
        csrs    mstatus, t1
        mret
