// cillegal_epc.S -- is mepc exact for a COMPRESSED ILLEGAL instruction (0x0000)?
//
// ACT ExceptionsS/ExceptionsU/Sstvala all fail with XEPC 2 bytes too high on an
// illegal-instruction trap (expected 0x80000266, actual 0x80000268 -> pc+2 not pc).
// mepc_rvc.S already proved c.ebreak at 2-mod-4 records an EXACT mepc, so the suspect is
// the all-zero compressed instruction specifically -- Concordia treats o_inst==0 as its
// IADU bubble marker (ZERO_INST_ILLEGAL), so the real c.illegal may take a different path.
//
// Cases: c.illegal (0x0000) at 2-mod-4 and at 4-mod-4; c.ebreak at 2-mod-4 as the control
// that is already known good.
//
// x18 stage(99=end)  x19 expected mepc  x20 ERRORS  x24 first bad mepc  x25 case
// x26 case id  x27 traps  x30 first mcause
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x24, 0
        li      x25, 0
        li      x26, 0
        li      x27, 0
        li      x30, 0
        li      x28, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0

// ---- case 1: c.illegal (0x0000) at a 2-mod-4 address ----
        li      x26, 1
        li      x28, 2
        la      x19, c1
        li      x18, 2
        .balign 4
        .2byte  0x0001                  // c.nop -> c1 lands at 2-mod-4
c1:     .2byte  0x0000                  // c.illegal
        li      x21, 1
        .balign 4

// ---- case 2: c.illegal at a 4-mod-4 address ----
        li      x26, 2
        li      x28, 2
        la      x19, c2
        li      x18, 3
        .balign 4
c2:     .2byte  0x0000
        li      x22, 1
        .balign 4

// ---- case 3 (control): c.ebreak at 2-mod-4, known good ----
        li      x26, 3
        li      x28, 2
        la      x19, c3
        li      x18, 4
        .balign 4
        .2byte  0x0001
c3:     .2byte  0x9002                  // c.ebreak
        li      x23, 1
        .balign 4

        li      x18, 99
        ecall

        .balign 4
m_handler:
        addi    x27, x27, 1
        csrr    t0, mepc
        bnez    x30, mh_hc
        csrr    t1, mcause
        mv      x30, t1
mh_hc:
        beq     t0, x19, mh_ok          // mepc must be EXACTLY the faulting PC
        addi    x20, x20, 1
        bnez    x24, mh_ok
        mv      x24, t0
        mv      x25, x26
mh_ok:
        li      t1, 0x1800
        csrs    mstatus, t1
        add     t0, x19, x28            // resume from expected pc + size (non-cascading)
        csrw    mepc, t0
        mret
