// deleg_regress.S - strong privilege/delegation regression aimed at the
// instruction-access-fault (mcause=1) seen on the Linux boot.
//
// Mirrors the silicon conditions read from OpenSBI on the board:
//   medeleg = 0xb109  -> instruction access fault (bit 1) and illegal
//                        instruction (bit 2) are NOT delegated, so they
//                        round-trip S->M->mret->S continuously.
//
// Every trap returns to s_dispatch at a HIGH kernel VA (0xFFFFFFFF8.......),
// so each iteration performs an xret whose target fetch must be TRANSLATED --
// the exact window the MRET/SRET privilege-vs-fetch races live in. Each
// iteration also drops to U-mode through a U=1 alias, giving U->S, U->M,
// M->S and S->U transitions with translated targets.
//
// Faults cycled: ecall(8,deleg) illegal(2,M) load PF(13,deleg)
//                store PF(15,deleg) instr access fault(1,M,deliberate)
//
// x18 stage         x19 total traps     x20 unexpected mcause  x21 its tval
// x22 S-handler hits x23 M-handler hits x24 iterations done    x25 expect-IAF
// x26 fault index    x27 iterations left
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
        li      x24, 0
        li      x25, 0
        li      x26, 0

        la      t0, m_handler                  // mtvec: identity (M has no translation)
        csrw    mtvec, t0
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F                       // NAPOT all, RWX for S/U
        csrw    pmpcfg0, t0
        li      x18, 1

        // ---------------- Sv39 page tables @0x80100000 ----------------
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl

        li      t2, 0x200000EF                 // 1GiB leaf -> PA 0x80000000, U=0
        addi    t1, t0, 16                     // L2[2]  : identity VA 0x80000000
        sd      t2, 0(t1)
        li      t1, 4080                       // L2[510]: VA 0xFFFFFFFF80000000 (high alias)
        add     t1, t0, t1
        sd      t2, 0(t1)

        li      t2, 0x200000FF                 // same page, U=1 (user alias)
        addi    t1, t0, 8                      // L2[1]  : VA 0x40000000
        sd      t2, 0(t1)

        li      t2, 0x100000FF                 // 1GiB leaf -> PA 0x40000000 (below DRAM, no PMA), U=1
        addi    t1, t0, 40                     // L2[5]  : VA 0x140000000 -> deliberate IAF
        sd      t2, 0(t1)
        // L2[8] (VA 0x200000000) deliberately left INVALID -> page faults
        li      x18, 2

        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma

        li      t1, 0xb109                     // medeleg exactly as silicon reports
        csrw    medeleg, t1

        // stvec = HIGH VA of s_handler  (S trap entry fetch must translate)
        la      t0, s_handler
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0xFFFFFFFF80000000
        add     t0, t0, t1
        csrw    stvec, t0

        // a1 = HIGH VA of s_dispatch (every xret returns here, translated)
        la      t0, s_dispatch
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0xFFFFFFFF80000000
        add     a1, t0, t1
        // a2 = U-alias VA of u_code
        la      t0, u_code
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0x40000000
        add     a2, t0, t1
        // a3 = VA 0x140000000 (maps to PA 0, U=1) -> deliberate instr access fault
        li      a3, 0x140000000

        li      x27, 3000                      // iterations
        li      x18, 3

        csrw    mepc, a1                       // enter S at the HIGH VA
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                       // MPP = S
        csrs    mstatus, t1
        li      t1, 131072
        csrc    mstatus, t1
        li      x18, 4
        mret

// ---------------- S-mode dispatcher (runs at a HIGH VA) ----------------
        .align 12
s_dispatch:
        beqz    x27, all_done
        addi    x27, x27, -1
        addi    x24, x24, 1
        li      x25, 0
        li      t0, 1
        beq     x24, t0, sd_iaf                // iteration 1 ONLY: deliberate cause-1,
                                               // proves the detector + M path really fire.
                                               // (a fetch to a non-existent PA costs ~200k
                                               //  cycles in bus-watchdog timeout, so it must
                                               //  not be in the per-iteration cycle)
        addi    x26, x26, 1
        li      t0, 4
        blt     x26, t0, sd_user
        li      x26, 0
sd_user:
        csrw    sepc, a2                       // U-alias: cheap fault types 0..3
        j       sd_ret
sd_iaf:
        li      x25, 1
        csrw    sepc, a3
sd_ret:
        li      t0, 256                        // clear SPP -> sret returns to U
        csrc    sstatus, t0
        sret

all_done:
        li      x18, 9
        j       endspin

// ---------------- U-mode fault generator (U=1 alias) ----------------
        .align 12
u_code:
        // NOTE: no `ecall` anywhere -- the TB terminates the simulation on the
        // first ecall_mem, which silently capped the previous run at 5 iterations.
        li      t0, 0
        beq     x26, t0, u_illegal
        li      t0, 1
        beq     x26, t0, u_loadpf
        li      t0, 2
        beq     x26, t0, u_storepf
u_instrpf:
        li      t1, 0x200000000
        jr      t1                             // cause 12 instr page fault, delegated -> S
u_illegal:
        .word   0x00000000                     // cause 2, NOT delegated -> M
u_loadpf:
        li      t1, 0x200000000
        ld      t2, 0(t1)                      // cause 13, delegated -> S
u_storepf:
        li      t1, 0x200000000
        sd      t2, 0(t1)                      // cause 15, delegated -> S
        j       u_instrpf

// ---------------- S-mode trap handler (entered at a HIGH VA) ----------------
        .align 12
s_handler:
        addi    x22, x22, 1
        addi    x19, x19, 1
        csrr    t0, scause
        li      t1, 1
        bne     t0, t1, sh_ok
        bnez    x25, sh_ok                     // an expected IAF? fine
        bnez    x20, sh_ok                     // keep only the first
        mv      x20, t0                        // BUG: unexpected cause=1 in S
        csrr    x21, stval
sh_ok:
        csrw    sepc, a1                       // back to the dispatcher (HIGH VA)
        li      t0, 256
        csrs    sstatus, t0                    // SPP = S
        sret

// ---------------- M-mode trap handler (identity) ----------------
        .align 12
m_handler:
        addi    x23, x23, 1
        addi    x19, x19, 1
        csrr    t0, mcause
        li      t1, 1
        bne     t0, t1, mh_ok
        bnez    x25, mh_ok                     // deliberate IAF for idx 4
        bnez    x20, mh_ok
        mv      x20, t0                        // BUG: unexpected instr access fault
        csrr    x21, mtval
mh_ok:
        csrw    mepc, a1                       // back to the dispatcher (HIGH VA)
        li      t0, 6144
        csrc    mstatus, t0
        li      t0, 2048                       // MPP = S
        csrs    mstatus, t0
        mret

endspin:
        j       endspin
