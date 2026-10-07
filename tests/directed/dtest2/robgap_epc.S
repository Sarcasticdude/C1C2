// robgap_epc.S — DIRECT test of Concordia-2's ROB exception-attribution gap vs BOOM.
//
// BOOM v4 rob.scala:436  rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx)) := true.B
//   the LSU exception CARRIES the faulting uop's rob_idx; the ROB stamps THAT entry, and
//   reports cause/badvaddr from the LATCHED faulting uop (rob.scala:589-591).
// Concordia data_path.sv:7638  .rob_id_mem(dfault_fire ? rob_head : rob_id_mem)
//   forces the stamp onto whatever is AT THE HEAD, and rob.sv:868 then reports
//   commit_exception_pc = rob_entries[head].pc  -- the HEAD's PC, not the faulting one's.
//
// MEASURED DIRECTLY (no inference from a corrupted value): the handler compares mepc
// against the KNOWN address of the faulting store. If mepc != that address, the exception
// was attributed to the wrong instruction. The addi sits one instruction before the store,
// so a misattribution to rob_head should give mepc == store_pc - 4.
//
// x18 stage  x19 iters  x20 MISATTRIBUTIONS  x21 first bad mepc  x22 expected(store pc)
// x23 faults  x25 delta(mepc - store_pc)
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x23, 0
        li      x25, 0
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
        addi    t1, t0, 16              // L2[2] identity; L2[1] left ZERO -> 0x40000000 faults
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x28, 0x40000000         // unmapped -> store page fault every iteration
        la      x29, fault_store        // the TRUE faulting-instruction address
        mv      x22, x29                // expected mepc
        li      x24, 2000
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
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
        // the ld.so pair: the addi is at rob_head when the next instruction faults
        auipc   x27, 0xfffea
        addi    x27, x27, -1548
fault_store:
        sb      x0, 0(x28)              // STORE PAGE FAULT -- the TRUE faulting instruction
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

// M-handler: record whether mepc names the faulting store or something else,
// then force progress by resuming just past the store regardless.
m_handler:
        addi    x23, x23, 1
        csrr    t0, mepc
        beq     t0, x29, mh_ok          // mepc == the store's PC  -> correctly attributed
        addi    x20, x20, 1             // MISATTRIBUTED
        bnez    x21, mh_ok
        mv      x21, t0                 // first bad mepc
        sub     x25, t0, x29            // delta: -4 == stamped on the PRECEDING addi
mh_ok:
        addi    t0, x29, 4              // always resume just past the faulting store
        csrw    mepc, t0
        mret

        .section .data
        .align  6
pool:   .dword 0
