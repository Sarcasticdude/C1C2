// robgap_coincide2.S -- jalr variant: indirect target forces a MEM redirect EVERY iteration.
// MEM-stage ROB events, held on rob_head for the whole deferred-fault window.
//
// data_path.sv:3963  wire dfault_fire = pf_now | pf_q;        (pf_q holds ~10 cycles)
// data_path.sv:7710  .rob_id_mem(dfault_fire ? rob_head : rob_id_mem)
// rob.sv:632-650     ONE block, indexed by rob_id_mem, drives SEVEN entry fields plus the
//                    selective-flush RANGE, tail and num_entries:
//   if (pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) begin
//     rob_entries[rob_id_mem].pc_select <= pc_sel_mem;
//     rob_entries[rob_id_mem].exception <= exception_mem;     // ASSIGNED, not set
//     ...
//     for (i) if ((i - head) > (rob_id_mem - head)) rob_entries[i] <= '0;
//     tail <= (rob_id_mem + 1) % DEPTH;
//   end
//
// BOOM v4 gives every ROB-directed message its own Valid(UInt(robAddrSz.W)) -- brupdate,
// lxcpt and csr_replay each carry their OWN rob_idx, so a branch resolving while an
// exception is in flight cannot be applied to the exception's entry or vice versa.
//
// Concordia shares one index, so a branch redirect / sfence / fence.i / xret that reaches
// MEM while dfault_fire is high is applied to rob_head. Three software-visible effects:
//   (a) .exception <= exception_mem with exception_mem=0 ERASES the pending store fault
//       -> the trap is LOST.          Observable: faults < iterations.
//   (b) the flush loop wipes every entry younger than HEAD (not younger than the branch)
//       and sets tail=head+1          -> in-flight register writes LOST.
//   (c) pc_select/next_pc land on the head -> redirect from the wrong slot.
//
// This test places an UNPREDICTABLE branch (phase A) and an sfence.vma (phase B)
// immediately after a faulting store, so they resolve inside the window.
//
// x18 stage x19 iters x20 wrong-mepc x21 first bad magic x22 LOST-A x23 faultsA
// x16 LOST-B x17 faultsB x25 first bad mepc x26 phase
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x16, 0
        li      x17, 0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x25, 0
        li      x26, 0
        li      x12, 0
        li      x13, 1
        li      x8,  0x11112222         // MAGIC for x9
        li      x15, 0x33334444         // MAGIC for x10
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
        addi    t1, t0, 16              // L2[2] identity; L2[1] (0x40000000) left ZERO
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x28, 0x40000000         // unmapped -> store page fault
        li      x24, 1500
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 0x120000            // clear MPRV(17) and TVM(20) so S-mode sfence works
        csrc    mstatus, t1
        la      t0, sloopA
        csrw    mepc, t0
        li      x18, 3
        mret

// ---------------- phase A: unpredictable BRANCH inside the dfault window ----------------
sloopA:
        li      x18, 4
        li      x26, 0
        la      x29, contA              // handler resumes here
        la      x30, fsA                // expected mepc
loopA:
        li      x9,  0x11112222         // writes that MUST survive the trap
        li      x10, 0x33334444
fsA:
        sb      x0, 0(x28)              // FAULT -> dfault_fire armed for ~10 cycles
        la      x12, tA                 // indirect target: unpredictable by construction
        jalr    x0, 0(x12)              // resolves INSIDE the dfault window
        nop
tA:     nop
contA:
        addi    x19, x19, 1
        blt     x19, x24, loopA

// ---------------- phase B: SFENCE.VMA inside the dfault window ----------------
        li      x18, 5
        li      x26, 1
        li      x19, 0
        la      x29, contB
        la      x30, fsB
loopB:
        li      x9,  0x11112222
        li      x10, 0x33334444
fsB:
        sb      x0, 0(x28)              // FAULT -> dfault_fire armed
        sfence.vma                      // sfencevmaM inside the window
        nop
contB:
        addi    x19, x19, 1
        blt     x19, x24, loopB

        li      x18, 99
        ecall

m_handler:
        bnez    x26, mh_b
        addi    x23, x23, 1             // phase A fault
        j       mh_chk
mh_b:   addi    x17, x17, 1             // phase B fault
mh_chk:
        csrr    t0, mepc
        beq     t0, x30, mh_pc
        addi    x20, x20, 1
        bnez    x25, mh_pc
        mv      x25, t0
mh_pc:
        // did the two writes issued just before the faulting store survive?
        beq     x9, x8, mh_c2
        bnez    x26, mh_lb1
        addi    x22, x22, 1
        j       mh_rec
mh_lb1: addi    x16, x16, 1
mh_rec: bnez    x21, mh_c2
        mv      x21, x9
mh_c2:
        beq     x10, x15, mh_res
        bnez    x26, mh_lb2
        addi    x22, x22, 1
        j       mh_res
mh_lb2: addi    x16, x16, 1
mh_res:
        li      x9,  0xDEAD             // poison so each iteration is an independent trial
        li      x10, 0xBEEF
        csrw    mepc, x29
        mret
