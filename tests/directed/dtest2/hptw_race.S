// hptw_race.S - stress the SHARED HPTW with concurrent I-side and D-side walks.
//
// Target: data_path.sv:1486  (hptw_instr_access_fault & iwalk_pc_match)
// A D-side walk's access fault mis-attributed to the I-side fetch, or a wrong
// PTE delivered by the HPTW read-data mux, yields instruction access fault
// (mcause=1) on a kernel VA whose PTE is actually correct -- the Linux signature.
//
// Each iteration: sfence.vma (both TLBs cold) -> a load needing a 3-level D-side
// walk -> immediately a jump to another page needing an I-side walk. The two
// walks overlap in the shared HPTW.
//
// Temps: t0,t1,t2,t3(x28 unused as result). Results: x18..x23.
// x18 = 9 if the loop completed all iterations cleanly
// x19 = iterations completed
// x20 = mcause  x21 = mtval  x22 = mepc   (first unexpected trap)
// x23 = trap count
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
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        li      x18, 1

        // ---- page tables ----
        // L2 root @0x80100000 : entry[2] = 1GiB identity leaf (code/stack)
        //                       entry[3] = pointer to L1 @0x80101000
        // L1      @0x80101000 : entry[0] = pointer to L0 @0x80102000
        // L0      @0x80102000 : entry[0] = 4KiB leaf -> PA 0x80103000 (data page)
        // => VA 0x00000000C0000000 reaches PA 0x80103000 via a FULL 3-level walk
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 1536                // zero 3 tables (3*512 dwords)
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl

        li      t2, 0x200000EF          // 1GiB leaf -> PA 0x80000000, DAGXWRV
        addi    t1, t0, 16              // L2[2] : identity 0x80000000
        sd      t2, 0(t1)

        li      t2, 0x20040401          // pointer PTE -> PPN 0x80101, V only
        addi    t1, t0, 24              // L2[3] : VA 0xC0000000
        sd      t2, 0(t1)

        li      t2, 0x20040801          // pointer PTE -> PPN 0x80102, V only
        li      t1, 0x80101000          // L1[0]
        sd      t2, 0(t1)

        li      t2, 0x20040CEF          // 4KiB leaf -> PPN 0x80103, DAGXWRV
        li      t1, 0x80102000          // L0[0]
        sd      t2, 0(t1)
        li      x18, 2

        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 3

        // drop to S-mode at s_loop (identity VA)
        la      t0, s_loop
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 131072
        csrc    mstatus, t1
        li      x18, 4
        mret

        // ---------------- S-mode stress loop ----------------
        .align 12
s_loop:
        li      t0, 4000                // iterations
        li      t1, 0xC0000000          // VA needing a 3-level D-side walk
iter:
        sfence.vma                      // both TLBs cold
        ld      t2, 0(t1)               // D-side walk starts
        j       far_page                // I-side walk starts (different page)
        .align 12
far_page:
        addi    t0, t0, -1
        addi    x19, x19, 1
        bnez    t0, iter
        li      x18, 9                  // completed cleanly
        j       endspin

        // ---------------- M-mode trap handler ----------------
m_handler:
        addi    x23, x23, 1
        bnez    x20, endspin            // keep only the FIRST trap's evidence
        csrr    x20, mcause
        csrr    x21, mtval
        csrr    x22, mepc
        j       endspin
endspin:
        j       endspin
