// pfsuppress.S — RTL-DERIVED. Targets the deferred-fault exception MISATTRIBUTION:
//   data_path.sv:3881  pf_now      = dmmu_serve_mem & (LSULoadPageFaultM | LSUStoreAmoPageFaultM)
//   data_path.sv:3891  dfault_fire = pf_now | pf_q        (pf_q holds ~10 cycles)
//   data_path.sv:7638  .rob_id_mem(dfault_fire ? rob_head : rob_id_mem)   <- DFAULT_ATTRIB_FIX=0
//   rob.sv             rob_entries[rob_id_mem].exception <= exception_mem
//   rob.sv             commit_reg = rob_entries[head].reg_write & ~rob_entries[head].exception
// => a page fault stamps .exception on WHATEVER is at rob_head for ~10 cycles, and each such
//    instruction commits with its REGISTER WRITE THROWN AWAY -> that register keeps its
//    PREVIOUS COMMITTED value. That is the ld.so l_addr signature (s11 keeps the auipc value).
//
// WHY MY EARLIER TESTS MEASURED suppressed=0: wbclobber.S has no MMU, and auipc_umode_sim.S
// maps everything -- so pf_now could NEVER assert. Both were vacuous for this mechanism.
// THIS test generates a REAL store page fault every iteration, with real-rd writes in flight.
//
// x18 stage  x19 iters  x20 MISMATCHES  x21 first bad  x22 expected  x23 faults taken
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
        la      t0, m_handler
        csrw    mtvec, t0
        // PMP: TOR over DRAM
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        // Sv39 root at 0x80100000: L2[2] = identity 1GiB (S-accessible). L2[1] left ZERO
        // => any access to VA 0x40000000..0x7FFFFFFF takes a PAGE FAULT. That is our fault source.
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF          // V R W X G A D  (S-mode accessible)
        addi    t1, t0, 16              // L2[2] -> VA 0x80000000 identity
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 2
        // enter S-mode at sloop
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 131072
        csrc    mstatus, t1
        la      x30, pool
        li      x9,  1000003
        li      x10, 7
        li      x28, 0x40000000         // UNMAPPED VA -> store page fault
        li      x24, 3000
        la      t0, sloop
        csrw    mepc, t0
        li      x18, 3
        mret

sloop:
        li      x18, 4                  // running in S-mode, paging on
loop:
        // --- x20 gets a known OLD value, committed ---
        li      x27, 0x11110000
        // --- long-latency op to keep the ROB populated across the fault window ---
        div     x11, x9, x10
        // --- NEW value into x27 (a REAL rd), in flight when the fault fires ---
        add     x27, x19, x19           // x27 = 2*i   <- must survive
        add     x12, x19, x30
        add     x13, x19, x30
        // --- the PAGE FAULT: store to the unmapped page. dfault_fire high ~10 cycles,
        // --- stamping .exception on whatever is at rob_head, including the add above.
        sd      x0, 0(x28)
        // handler skips the store and returns here
        add     x26, x19, x19           // expected value
        bne     x27, x26, bad
next:   addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall
bad:    addi    x20, x20, 1
        bnez    x21, skipc
        mv      x21, x27
        mv      x22, x26
skipc:  addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 98
        ecall

// M-mode handler: count the fault, skip the faulting instruction, return to S-mode
m_handler:
        addi    x23, x23, 1
        csrr    t0, mepc
        addi    t0, t0, 4
        csrw    mepc, t0
        mret

        .section .data
        .align  6
pool:   .dword 0
        .dword 0
