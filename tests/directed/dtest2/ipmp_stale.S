// ipmp_stale.S -- reproduce the I-side PMP staleness that kills Linux at handle_exception.
//
// RTL under test (mmu.sv, I-side instance):
//   flopr PmpInputReg(.q({PhysicalAddress_q, ..., ExecuteAccessF_q, ..., EffectivePrivilegeModeW_q}));
//   pmpchecker(.PhysicalAddress(PhysicalAddress_q), .EffectivePrivilegeModeW(EffectivePrivilegeModeW_q), ...)
//   InstrAccessFaultF = ((PMAInstrAccessFaultF & ~TLBMiss)
//                      | (PMPInstrAccessFaultF & ~TLBMiss_q)) & ~TLBPageFault;
// pmpchecker.sv:85,91:
//   EnforcePMP           = (EffectivePrivilegeModeW != M_MODE) | MatchingL;
//   PMPInstrAccessFaultF = EnforcePMP & ExecuteAccessF & ~MatchingX;
//
// Both pmpchecker operands are one cycle OLD, and the only gate is the equally-old
// ~TLBMiss_q. Nothing checks that the registered {PA, privilege} still belong to the PC the
// fault is delivered against. data_path.sv:1589-1597 applies exactly that guard to the other
// late term (hptw_instr_access_fault & iwalk_pc_match) but not to this one.
//
// Two independent ways to desynchronize the pair:
//   PHASE A -- ADDRESS staleness. Jump to a MAPPED but PMP-denied PA. The verdict for that
//     PA lands one cycle late, by which time the fetch PC has moved on, so the fault should
//     be attributed to the wrong address. Correct: mepc == mtval == the jump target.
//   PHASE B -- PRIVILEGE staleness, under-enforcement. mret from M straight onto a
//     PMP-denied address. On that first S-mode fetch EffectivePrivilegeModeW_q is still
//     M_MODE, so EnforcePMP == 0 and the fetch is wrongly ALLOWED. An instruction planted
//     there will EXECUTE. This is the same stale register that, in the opposite direction
//     (S -> M trap entry), blames a spurious fault on the M handler's first instruction --
//     the silicon signature: cause=1, epc == badaddr == handle_exception+0x0, SPP=1.
//
// PMP: entry 1 = TOR 0x80000000..0x84000000 XWR. Text and page tables live inside it.
// Target 0x85000000 is OUTSIDE it but INSIDE DRAM, so PMA permits and only PMP denies --
// isolating the term under test from PMAInstrAccessFaultF (which is gated by the LIVE TLBMiss).
//
// x18 stage x19 faultsA x20 WRONG-EPC-A x21 first bad mepc x22 expected(0x85000000)
// x23 mcause A  x24 UNDER-ENFORCED (phase B executed a denied instruction)  x25 faultsB
// x26 phase  x27 mcause B  x28 mtval A
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x23, 0
        li      x24, 0
        li      x25, 0
        li      x26, 0
        li      x27, 0
        li      x28, 0
        la      t0, m_handler
        csrw    mtvec, t0               // handler INSIDE the PMP window
        // PMP entry 1: TOR 0x80000000 .. 0x84000000, X+W+R
        li      t0, 0x20000000          // pmpaddr0 = 0x80000000 >> 2
        csrw    pmpaddr0, t0
        li      t0, 0x21000000          // pmpaddr1 = 0x84000000 >> 2
        csrw    pmpaddr1, t0
        li      t0, 0x0F00              // cfg1 = TOR | X | W | R ; cfg0 = OFF
        csrw    pmpcfg0, t0

        li      x9,  0x85000000         // MAPPED, PMA-ok, PMP-DENIED for S/U
        mv      x22, x9                 // expected mepc/mtval

        // ---- plant an instruction at the denied address, from M-mode (no match => M allows)
        li      t1, 0x00100C13          // addi x24, x0, 1   <- proves it EXECUTED
        sw      t1, 0(x9)
        li      t1, 0x00000073          // ecall
        sw      t1, 4(x9)
        fence.i

        // ---- page tables at 0x80100000 (inside the PMP window)
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF          // V R W X G A D, U=0  -> S-mode executable
        addi    t1, t0, 16              // L2[2] = 1 GiB identity map of 0x80000000..0xBFFFFFFF
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma

        li      t1, 6144                // clear MPP
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 0x120000            // clear MPRV(17) and TVM(20)
        csrc    mstatus, t1

// ================= PHASE A: address staleness =================
        li      x26, 0
        la      x29, contB              // handler re-points this per phase
        la      t0, sloopA
        csrw    mepc, t0
        li      x18, 3
        mret
sloopA:
        li      x18, 4
        // S-mode, paging on. Jump to the mapped-but-PMP-denied address.
        // The fetch at x9 must fault with cause 1, and mepc/mtval must name x9 EXACTLY.
        jalr    x0, 0(x9)
        // unreachable: the fetch at x9 faults and the handler chains into phase B
        li      x18, 90
        ecall

// ================= PHASE B: privilege staleness =================
// Entered from the handler once phase A has reported. mret lands DIRECTLY on the denied
// address, so the privilege change and the denied fetch are adjacent.
contB:
        li      x18, 99
        ecall

m_handler:
        csrr    t0, mcause
        li      t1, 11                  // ecall from S-mode = 9 ; from M = 11
        beq     t0, t1, mh_ecall
        li      t1, 9
        beq     t0, t1, mh_ecall
        // ---- a real fault ----
        bnez    x26, mh_fb
        addi    x19, x19, 1             // phase A fault
        mv      x23, t0                 // mcause
        csrr    t2, mtval
        mv      x28, t2
        csrr    t2, mepc
        beq     t2, x22, mh_setupB      // mepc names the jump target: CORRECT
        addi    x20, x20, 1             // WRONG address blamed
        bnez    x21, mh_setupB
        mv      x21, t2
mh_setupB:
        // still in M-mode: arm phase B and mret STRAIGHT onto the denied address, so the
        // U/S->M privilege register change is adjacent to the denied fetch.
        li      x18, 6
        li      x26, 1
        la      x29, contB
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        csrw    mepc, x9
        mret
mh_fb:  addi    x25, x25, 1             // phase B fault (the CORRECT outcome there)
        mv      x27, t0
        j       mh_ret
mh_ecall:
        j       mh_ecall                // should not happen mid-test
mh_ret:
        csrw    mepc, x29
        mret
