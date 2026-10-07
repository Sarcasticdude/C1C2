// robgap_consist.S -- gap 1: the exception carries NO rob_id, so cause/epc/mtval can
// describe DIFFERENT instructions.
//
// BOOM v4 rob.scala:436  rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx)) := true.B
//   and :589 io.com_xcpt.bits.cause := r_xcpt_uop.exc_cause -- one latched uop supplies
//   cause, epc and badvaddr together, so they are consistent BY CONSTRUCTION.
// Concordia-2 data_path.sv:7638 .rob_id_mem(dfault_fire ? rob_head : rob_id_mem)
//   stamps whatever sits at the head, then rob.sv:866-869 mixes sources:
//     commit_exception_code <- the STORE's cause      (stamped value)
//     commit_mtval          <- the STORE's address    (stamped value)
//     commit_exception_pc   <- rob_entries[head].pc   (the HEAD's own PC field)
//
// SELF-CONTAINED CHECK, no label arithmetic: the handler FETCHES THE INSTRUCTION WORD AT
// mepc and decodes its opcode. mcause 15 is "store/AMO page fault", so the instruction at
// mepc MUST be a STORE (opcode 0b0100011 = 0x23). If mcause says 15 while the instruction
// at mepc is an OP-IMM (0x13, i.e. the addi), cause and epc describe different
// instructions -- which no correct RISC-V implementation can report.
//
// x18 stage x19 iters x20 INCONSISTENT x21 first bad opcode x22 first bad instr word
// x23 faults x26 consistent count
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x26, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF
        addi    t1, t0, 16
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x28, 0x40000000
        la      x29, fault_store
        li      x24, 2000
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048
        csrs    mstatus, t1
        li      t1, 131072
        csrc    mstatus, t1
        la      t0, sloop
        csrw    mepc, t0
        li      x18, 3
        mret

sloop:
        li      x18, 4
loop:
        auipc   x27, 0xfffea
        addi    x27, x27, -1548         // OP-IMM, opcode 0x13
fault_store:
        sb      x0, 0(x28)              // STORE, opcode 0x23  -- the real faulting instr
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

// M-mode: satp is not in effect (MPRV=0) and the text is identity mapped, so mepc can be
// dereferenced directly to read back the instruction the core blamed.
m_handler:
        addi    x23, x23, 1
        csrr    t0, mepc
        lw      t1, 0(t0)               // the instruction word the core says faulted
        andi    t2, t1, 0x7f            // opcode field
        li      t3, 0x23                // STORE
        beq     t2, t3, mh_ok           // cause 15 + a store at mepc: consistent
        addi    x20, x20, 1             // cause 15 but mepc names a NON-STORE
        bnez    x22, mh_next
        mv      x21, t2
        mv      x22, t1
        j       mh_next
mh_ok:
        addi    x26, x26, 1
mh_next:
        addi    t0, x29, 4
        csrw    mepc, t0
        mret
