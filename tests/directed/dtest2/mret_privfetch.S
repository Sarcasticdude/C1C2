// mret_privfetch.S - directed test for the M->S mret privilege-vs-fetch race
// (MRET_PRIV_FETCH_FIX, data_path.sv:1131-1152).
//
// Mechanism under test: the PC redirect to mepc on `mret` fires at MEM, but
// current_priv_mode updates at COMMIT (>=1 cycle later). So the FIRST fetch of
// mepc is translated by the I-MMU while privilege still reads M(3). priv==M
// forces tlbcontrol.sv:67 Translate=0, so the RAW VA goes to the PMA checker.
//   - ARM_LO (control): target VA == PA (identity). Untranslated raw VA still
//     hits a valid PMA region -> must PASS whether or not the bug exists.
//   - ARM_HI (test):    target is a high kernel VA. Untranslated raw VA hits no
//     PMA region -> instruction access fault (mcause=1) IF the bug exists.
//
// PASS: x28 = 0xA11
// FAIL: x28 = 0, x30 = mcause (1 = instruction access fault), x31 = mtval (VA),
//       x29 = mepc
        .option norvc
        .section .text
        .globl _start
_start:
        li      x28, 0
        li      x29, 0
        li      x30, 0
        li      x31, 0

        // mtvec = m_handler (identity low PA), direct mode
        la      t0, m_handler
        csrw    mtvec, t0

        // ---- Sv39 root page table at PA 0x80100000 ----
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zloop:
        sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zloop

        // leaf PTE: PPN=0x80000 (PA 0x80000000), 1GiB megapage, D A G X W R V
        li      t3, 0x200000EF

        // entry[2]   -> VA 0x0000000080000000 (identity; VPN2 = 0x80000000>>30 = 2)
        addi    t4, t0, 16
        sd      t3, 0(t4)

        // entry[510] -> VA 0xFFFFFFFF80000000 (high kernel VA; VPN2 = 510)
        li      t5, 4080                // 510*8
        add     t4, t0, t5
        sd      t3, 0(t4)

        // satp = Sv39(8)<<60 | PPN(0x80100000)=0x80100
        li      t5, 0x8000000000080100
        csrw    satp, t5
        sfence.vma

        // ---- mret target ----
        la      t0, s_target
#ifdef ARM_HI
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0xFFFFFFFF80000000
        add     t0, t0, t1
#endif
        csrw    mepc, t0

        // mstatus: MPP = S(01), MPRV = 0
        li      t1, 6144                // 3<<11
        csrc    mstatus, t1
        li      t1, 2048                // 1<<11
        csrs    mstatus, t1
        li      t1, 131072              // 1<<17 (MPRV)
        csrc    mstatus, t1

        mret                            // <=== instruction under test

        // ---------------- S-mode target ----------------
s_target:
        li      x28, 0xA11              // reached => translation was correct
        ecall                           // ends the sim (TB watches ecall_mem)
tspin:  j       tspin

        // ---------------- M-mode trap handler ----------------
m_handler:
        csrr    x30, mcause
        csrr    x31, mtval
        csrr    x29, mepc
fspin:  j       fspin                   // no ecall: let +sim_timeout dump the regfile
