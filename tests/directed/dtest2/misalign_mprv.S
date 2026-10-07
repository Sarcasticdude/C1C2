// misalign_mprv.S -- reproduce OpenSBI's misaligned-store emulation path.
//
// WHAT HUNG ON SILICON (2026-10-02, SD boot, bitstream 987858cc):
//   Linux reaches 57 kernel lines and stops immediately before
//       cpu0: Ratio of byte access time to unaligned word access is N.N
//   which is check_unaligned_access() -- it DELIBERATELY issues misaligned
//   accesses. Halted state, 5 samples with resume in between:
//       pc    = 0x80002570  PINNED, priv=3 (M-mode)  -> `lui a0,0x20`
//       mcause= 6           Store/AMO address misaligned
//       mepc  = 0x80001d40                            -> `addi sp,sp,-16`
//       mtval = 0xffffffd802d05f79   kernel linear-map VA, genuinely misaligned
//   Both addresses are inside OpenSBI (0x80000000..0x800421A0); neither is a
//   store. So the trap was TAKEN and then an access never completed -- a pinned
//   PC on a `lui` is a wedged pipeline, not a handler loop.
//
// THE OPERATION UNDER TEST is the three-way interaction:
//   kernel (S-mode, translated) issues a misaligned store
//     -> core traps to M-mode, mcause=6, mtval = the VIRTUAL address
//       -> OpenSBI emulates it byte-wise at that VA using MPRV (MPP=S), so the
//          accesses go through S-mode translation while running in M-mode
//         -> mepc += 4, mret, repeat
//
// Eliminated by inspection, NOT by measurement -- which is what this test does:
//   mmu.sv:83        EffectivePrivilegeModeW = IMMU ? PrivilegeModeW
//                                                   : (STATUS_MPRV ? STATUS_MPP : PrivilegeModeW)
//   tlbcontrol.sv:67 Translate = (SATP_MODE != NO_TRANSLATE)
//                              & (EffectivePrivilegeModeW != M_MODE) & ~DisableTranslation
//   dmmu is instantiated .IMMU(0) and fed STATUS_MPRV / STATUS_MPP, so MPRV
//   *should* enable translation for M-mode data accesses.
//
// HARNESS RULES (each one has silently invalidated a directed test before):
//   - pmpaddr0 = -1, pmpcfg0 = 0x1F FIRST. With no PMP entry RISC-V denies all
//     S/U accesses, giving mcause=1 that is indistinguishable from a real bug.
//     OpenSBI does the same on real boots ("region05 0x0-0xffff... S/U: R,W,X").
//   - NEVER end with ecall: the TB stops at the first one, so you cannot tell
//     "target ran" from "trap fired". Spin and let +sim_timeout dump the regfile.
//   - t3/t4/t5/t6 ARE x28..x31. Temps in t0-t2 only; results in x18-x23.
//
// RESULTS
//   x18 stage reached          (9 = finished the loop)
//   x19 iterations completed
//   x20 misaligned traps handled   (must equal x19 if every store trapped)
//   x21 unexpected mcause          (0 = none; non-zero names the surprise)
//   x22 readback mismatches        (0 = emulation wrote the right bytes)
//   x23 0xA11 on clean completion
//
// A CLEAN PASS IS INFORMATIVE: it means the bug needs microarchitectural state a
// real boot accumulates, and the next step is VCS capture-and-replay
// (STATE_RESTORE / +repro_dir), not more directed tests.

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

        // ---- PMP: whole address space, R/W/X for S/U (documented recipe) ----
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F                // A=NAPOT, X|W|R
        csrw    pmpcfg0, t0
        li      x18, 1

        // ---- page table @0x80100000 : identity 1 GiB megapage for DRAM ----
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl

        li      t2, 0x200000EF          // 1 GiB leaf -> PA 0x80000000, V R W X G A D, U=0
        addi    t1, t0, 16              // L2[2]  => VA 0x80000000 identity
        sd      t2, 0(t1)
        li      x18, 2

        li      t1, 0x8000000000080100  // Sv39, root PPN 0x80100
        csrw    satp, t1
        sfence.vma
        li      x18, 3

        // ---- drop to S-mode: MPP=S, MPRV=0 ----
        la      t0, s_body
        csrw    mepc, t0
        li      t1, 6144                // clear MPP[12:11]
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S (01)
        csrs    mstatus, t1
        li      t1, 131072              // clear MPRV
        csrc    mstatus, t1
        li      x18, 4
        mret

        .align 12
s_body:
        li      a0, 0x80300000          // buffer, identity-mapped, S-accessible
        li      a3, 0x1122334455667788  // pattern the handler will store
        li      a4, 2000                // iterations (the kernel benchmark loops too)

        // ---- CONTROL: an ALIGNED store must NOT trap ----
        sd      a3, 0(a0)
        ld      t0, 0(a0)
        bne     t0, a3, ctl_bad
        li      x18, 5
        j       loop
ctl_bad:
        li      x18, 0x5AD              // control failed => harness is broken,
        j       spin                    // any later result is meaningless

loop:
        // ---- the operation under test: MISALIGNED store at VA+1 ----
        // traps mcause=6 -> m_handler emulates byte-wise under MPRV -> mret
        sd      a3, 1(a0)

        // ---- verify the emulation actually wrote the 8 bytes ----
        lbu     t0, 1(a0)
        andi    t1, a3, 0xFF
        bne     t0, t1, mism
        lbu     t0, 8(a0)               // top byte of the misaligned dword
        li      t1, 0x11
        bne     t0, t1, mism
        j       nxt
mism:   addi    x22, x22, 1
nxt:
        addi    x19, x19, 1
        addi    a4, a4, -1
        bnez    a4, loop

        li      x18, 9
        li      x23, 0xA11
spin:   j       spin

// =============================================================================
// M-mode handler: emulate the misaligned store exactly as OpenSBI does --
// byte-wise at the VIRTUAL address from mtval, with MPRV set so the accesses
// are translated by S-mode page tables while running in M-mode.
// Clobbers t0-t2 ONLY (a3 carries the data across the trap; x18-x23 are results).
// =============================================================================
        .align 12
m_handler:
        csrr    t0, mcause
        li      t1, 6                   // Store/AMO address misaligned
        bne     t0, t1, unexpected
        addi    x20, x20, 1

        csrr    t1, mtval               // faulting VIRTUAL address
        li      t2, 131072              // MPRV
        csrs    mstatus, t2             // MPRV=1 (MPP is already S from the trap)

        sb      a3, 0(t1)               // byte 0
        srli    t0, a3, 8
        sb      t0, 1(t1)
        srli    t0, a3, 16
        sb      t0, 2(t1)
        srli    t0, a3, 24
        sb      t0, 3(t1)
        srli    t0, a3, 32
        sb      t0, 4(t1)
        srli    t0, a3, 40
        sb      t0, 5(t1)
        srli    t0, a3, 48
        sb      t0, 6(t1)
        srli    t0, a3, 56
        sb      t0, 7(t1)

        li      t2, 131072
        csrc    mstatus, t2             // MPRV=0
        csrr    t0, mepc
        addi    t0, t0, 4               // norvc: the store is 4 bytes
        csrw    mepc, t0
        mret

unexpected:
        csrr    t0, mcause
        bnez    x21, u_spin             // keep the FIRST surprise only
        mv      x21, t0
        li      x18, 0xBAD
u_spin: j       u_spin
