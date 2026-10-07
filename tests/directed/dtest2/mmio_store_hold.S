// mmio_store_hold.S -- regression test for the MEASURED deadlock that killed the first
// DFAULT_PRECISE attempt (data_path.sv, the "MEASURED:" note above precise_block_w).
//
// That attempt held a store at the ROB head until its DMMU pre-check resolved. An UNCACHED
// (MMIO) store never resolves its pre-check, because `dmmu_serve_mem` is suppressed by
// `uncached_stall` -- so holding it is a circular wait. Linux does MMIO constantly and stalled
// dead at "Btrfs loaded", twice, with and without a counter bound.
//
// The current code excludes uncached stores with `is_dcacheable`; DFAULT_PRECISE2 (B-3) keeps
// that exclusion and changes only the RELEASE condition. This test must pass under every
// DFAULT_PRECISE* configuration, and is the gate that the exclusion still works.
//
// M-mode, paging off: MMIO is how CLINT is accessed in practice, and no PMP region needs to
// cover 0x2001_0000 (M-mode with no locked region is permitted).
//
// Target: CLINT mtimecmp at 0x2001_4000 -- an 8-byte UNCACHED store. Writing a far-future value
// is harmless. Interleaved with a CACHEABLE DRAM store so both paths are exercised per iteration.
//
// PASS: x18 = 99 and x19 = x24. DEADLOCK: x18 stays 4 and x19 stops advancing.
// x18 stage  x19 iters  x24 limit  x26 mmio stores  x27 dram stores  x20 ERRORS (must stay 0)
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0                  // error count: nothing should increment this
        li      x26, 0
        li      x27, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      x28, 0x20014000         // CLINT mtimecmp — UNCACHED / MMIO
        li      x29, 0x80200000         // DRAM — CACHEABLE
        li      x30, 0x7FFFFFFFFFFFFFFF // far-future compare value: never fires
        li      x24, 2000
        li      x18, 4
loop:
        // --- the uncached store that deadlocked the earlier hold ---
        sd      x30, 0(x28)
        addi    x26, x26, 1
        // --- a cacheable store: the pre-check candidate the hold is FOR ---
        sd      x19, 0(x29)
        addi    x27, x27, 1
        // --- a cacheable LOAD too, so the D-side pre-check runs both ways ---
        ld      x31, 0(x29)
        // --- back-to-back MMIO, the worst case for a head-hold ---
        sd      x30, 0(x28)
        sd      x30, 8(x28)
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

m_handler:                              // no trap is expected; record and stop if one happens
        li      x18, 98
        ecall
