// sret_user_fault.S -- sret S->U where the first USER fetch legitimately faults.
// Derived from sret_to_user.S; the user page has X=0, so the first user instruction MUST raise an
// instruction page fault (cause 12) charged to the USER PC (0x80200000).
//
// This is the directed analogue of the silicon modprobe failure, where the fault was charged to
// the HANDLER's first instruction (epc == badaddr == handle_exception+0x0) instead of the
// faulting user PC. PASS: x24 == 12 and x22 == 0x80200000. A cause of 1, or an mepc that is not
// the user PC, is the defect.
// data_path.sv (SRET_PRIV_FETCH note): "ACT U-mode tests enter U via mret, so this path was not
// covered." Every Linux userspace entry is an sret S->U, and the first userspace program
// (modprobe) is where the boot dies.
//
// SRET_PRIV_FETCH exists because without it the first user fetches were translated as S, and S
// may not execute a U page -> ITLB page fault on the user entry point; xv6 livelocked at initcode
// VA 0xe4. It fixes that by presenting U to the I-MMU from the MEM-stage sret redirect, which
// makes the I-MMU and D-MMU disagree for a window. C-3 removes that look-ahead, so this test is
// the gate that the sret S->U entry still works.
//
// Needs TWO granularities: kernel text/tables must be U=0 (so S can execute them) and the user
// page U=1 (so U can). A single 1 GiB leaf cannot do both, so: L2[2] -> non-leaf -> L1, with
// L1[0] = 2 MiB U=0 (0x8000_0000..0x801F_FFFF, kernel) and L1[1] = 2 MiB U=1
// (0x8020_0000..0x803F_FFFF, user).
//
// x18 stage  x25 USER INSTRUCTION EXECUTED (1 = first user fetch did NOT spuriously fault)
// x20 ERROR COUNT (chain convention: must be 0 on pass)
// x21 mcause at the trap (expect 8 = ecall from U)  x22 mepc (expect the user ecall PC)
// x23 trap count  x24 first bad mcause
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x20, 0                  // error count
        li      x25, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x24, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, 0x20000000          // PMP TOR 0x80000000..0x88000000, XWR
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0

        // ---- plant the user program at PA 0x80200000 (M-mode, paging off) ----
        li      t0, 0x80200000
        li      t1, 0x00100C93          // addi x25, x0, 1   <- proves the user fetch succeeded
        sw      t1, 0(t0)
        li      t1, 0x00000073          // ecall              <- back to M
        sw      t1, 4(t0)
        fence.i

        // ---- page tables ----
        // L2 table @ 0x80100000 ; L1 table @ 0x80101000
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 1024
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        // L2[2] -> non-leaf pointing at the L1 table (PPN of 0x80101000 = 0x80101), V only
        li      t2, 0x80101
        slli    t2, t2, 10
        ori     t2, t2, 0x01            // V=1, no R/W/X -> non-leaf
        addi    t1, t0, 16              // &L2[2]
        sd      t2, 0(t1)
        // L1[0] = 2 MiB leaf @ PA 0x80000000, V R W X A D, U=0  (kernel text + tables)
        li      t2, 0x200000CF          // PPN=0x80000, flags 0xCF = V R W X A D (U clear)
        li      t1, 0x80101000
        sd      t2, 0(t1)
        // L1[1] = 2 MiB leaf @ PA 0x80200000, V R W X A D U=1   (user page)
        li      t2, 0x200800D7          // PPN=0x80200, flags 0xD7 = V R W U A D (X=0)
        addi    t1, t1, 8               // &L1[1]
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma

        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 0x120000            // clear MPRV, TVM
        csrc    mstatus, t1
        la      t0, s_entry
        csrw    mepc, t0
        li      x18, 3
        mret

// ---- S-mode: return to USER via SRET (the uncovered path) ----
s_entry:
        li      x18, 4
        li      t1, 256                 // sstatus.SPP (bit 8) = 0 -> sret returns to U
        csrc    sstatus, t1
        li      t0, 0x80200000
        csrw    sepc, t0
        li      x18, 5
        sret                            // <-- S -> U. First user fetch is at 0x80200000.

m_handler:
        addi    x23, x23, 1
        csrr    t0, mcause
        csrr    t1, mepc
        li      t2, 12                  // EXPECTED: instruction page fault on the user page
        bne     t0, t2, mh_bad
        mv      x21, t0
        mv      x22, t1
        li      x18, 99
        ecall                           // ends the test (x20 must be 1)
mh_bad:
        li      x20, 1                  // unexpected cause -> ERROR
        bnez    x24, mh_stop
        mv      x24, t0                 // record the unexpected cause (12 = instr page fault,
        mv      x22, t1                 // 1 = instr access fault -> the spurious-fault case)
mh_stop:
        li      x18, 98
        ecall
