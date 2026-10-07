// mret2.S - M->S mret privilege-vs-fetch race, clean register discipline.
// Temps: t0,t1,t2 (x5,x6,x7) ONLY.  Results: x18..x23 (s2..s7), never reused.
// No ecall anywhere -> the TB dumps the regfile at +sim_timeout, no confound.
//
// x18 stage: 1=mtvec set 2=ptbl built 3=satp on 4=pre-mret 5=s_target 6=handler
// x19 = 0xA11 if the mret target executed        <-- PASS marker
// x20 = mcause   x21 = mtval   x22 = mepc        <-- FAIL evidence
// x23 = handler entry count
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0

        la      t0, m_handler
        csrw    mtvec, t0

        // PMP: one NAPOT entry covering all of memory, RWX for S/U.
        // Without this, NO pmp entry matches and S/U accesses are DENIED,
        // which raises instruction access fault (mcause=1) on the very first
        // S-mode fetch -- indistinguishable from the bug under test.
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F                // A=NAPOT(3)<<3 | X|W|R
        csrw    pmpcfg0, t0
        li      x18, 1

        li      t0, 0x80100000          // Sv39 root table
        mv      t1, t0
        li      t2, 512
zloop:  sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zloop

        li      t2, 0x200000EF          // PPN 0x80000, 1GiB leaf, D A G X W R V
        addi    t1, t0, 16              // entry[2]   -> identity VA 0x80000000
        sd      t2, 0(t1)
        li      t1, 4080                // entry[510] -> VA 0xFFFFFFFF80000000
        add     t1, t0, t1
        sd      t2, 0(t1)
        li      x18, 2

        li      t1, 0x8000000000080100  // satp = Sv39 | PPN(0x80100000)
        csrw    satp, t1
        sfence.vma
        li      x18, 3

        la      t0, s_target
#ifdef ARM_HI
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0xFFFFFFFF80000000
        add     t0, t0, t1
#endif
        csrw    mepc, t0
        li      t1, 6144                // clear MPP
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 131072              // clear MPRV
        csrc    mstatus, t1
        li      x18, 4
#ifdef COLD_ITLB
        sfence.vma                      // ITLB empty -> the mret target fetch
                                        // MUST run an I-side HPTW walk inside
                                        // the redirect->commit privilege window
#endif
        mret                            // <=== instruction under test

s_target:
        li      x19, 0xA11
        li      x18, 5
        j       endspin

m_handler:
        addi    x23, x23, 1
        csrr    x20, mcause
        csrr    x21, mtval
        csrr    x22, mepc
        li      x18, 6
        j       endspin

endspin:
        j       endspin
