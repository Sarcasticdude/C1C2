// mepc_rvc.S -- does mepc keep bit[1] for a trap taken at a 2-mod-4 PC?
//
// Concordia implements C (misa bit 2), so IALIGN=16 and a 2-mod-4 PC is ordinary.
// csr_file.sv masked mepc with 0xFFFF_FFFF_FFFF_FFFC on EVERY trap entry, clearing
// bit[1], so a trap at a 2-mod-4 PC recorded mepc = pc-2 and mret resumed two bytes
// early -- mid-instruction in RVC code.  cvw csr.sv:204 keeps bit[1] when ZCA is
// supported.  This test measures mepc exactness at both alignments, for both a
// 32-bit and a compressed trapping instruction.
//
// ebreak / c.ebreak are used rather than ecall: the TB treats the FIRST ecall as
// end-of-test, which would truncate the run after case A.
//
// The handler resumes from the EXPECTED pc + size, never from the mepc it read, so a
// wrong mepc is recorded without cascading into a runaway -- the test still reaches
// its end and reports.
//
// x18 stage(99=end)  x19 expected mepc  x20 ERRORS  x26 case id  x27 traps
// x21 A-arrived  x22 B-arrived  x23 C-arrived  x29 D-arrived
// x24 first bad mepc  x25 case id of first bad mepc  x30 first mcause
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x24, 0
        li      x25, 0
        li      x26, 0
        li      x27, 0
        li      x29, 0
        li      x30, 0
        li      x28, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1                  // PMP: NAPOT over everything, X+W+R
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0

// ---------- case A: 32-bit ebreak at a 2-mod-4 address ----------
        li      x26, 1
        li      x28, 4                  // resume increment
        la      x19, caseA_pc
        li      x18, 2
        .balign 4
        .2byte  0x0001                  // c.nop -> caseA_pc lands at 2-mod-4
caseA_pc:
        .4byte  0x00100073              // ebreak, 32-bit, straddles the word boundary
        li      x21, 1                  // mret must land exactly here (caseA_pc+4)
        .balign 4

// ---------- case B: 32-bit ebreak at a 4-mod-4 address (control) ----------
        li      x26, 2
        li      x28, 4
        la      x19, caseB_pc
        li      x18, 3
        .balign 4
caseB_pc:
        .4byte  0x00100073
        li      x22, 1

// ---------- case C: compressed c.ebreak at a 2-mod-4 address ----------
        li      x26, 3
        li      x28, 2
        la      x19, caseC_pc
        li      x18, 4
        .balign 4
        .2byte  0x0001                  // c.nop -> caseC_pc lands at 2-mod-4
caseC_pc:
        .2byte  0x9002                  // c.ebreak, 2 bytes, at 2-mod-4
        li      x23, 1                  // mret must land exactly here (caseC_pc+2)
        .balign 4

// ---------- case D: compressed c.ebreak at a 4-mod-4 address (control) ----------
        li      x26, 4
        li      x28, 2
        la      x19, caseD_pc
        li      x18, 5
        .balign 4
caseD_pc:
        .2byte  0x9002
        li      x29, 1
        .balign 4

// ---------- done ----------
        li      x18, 99
        ecall

// ---------- M-mode trap handler: all 32-bit, 4-aligned, no RVC confound ----------
        .option norvc
        .balign 4
m_handler:
        addi    x27, x27, 1
        csrr    t0, mepc
        bnez    x30, mh_havecause
        csrr    t1, mcause
        mv      x30, t1
mh_havecause:
        beq     t0, x19, mh_ok          // mepc must be EXACTLY the trapping PC
        addi    x20, x20, 1
        bnez    x24, mh_ok
        mv      x24, t0                 // record the first bad mepc
        mv      x25, x26                // ... and which case produced it
mh_ok:
        li      t1, 0x1800              // re-arm MPP=M so mret cannot drop privilege
        csrs    mstatus, t1
        add     t0, x19, x28            // resume from EXPECTED pc + size (non-cascading)
        csrw    mepc, t0
        mret
