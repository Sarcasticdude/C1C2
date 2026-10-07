// sfence_drop.S - can an sfence.vma be DROPPED when a TLB fill coincides with it?
//
// data_path.sv:1122  TLBFlush = sfencevmaM_pure & ~sfencevma_seen_q
//                             & ~DTLBWriteM & ~ITLBWriteF;
// The flush is suppressed while a TLB write is in flight, and sfencevma_seen_q only
// latches when TLBFlush actually fires. If the sfence is in MEM for a single cycle and
// a DTLB/ITLB fill lands in that same cycle, no flush ever happens and the sfence is
// silently lost -> a STALE TLB entry survives -> a later load reads the WRONG PHYSICAL
// PAGE and returns a valid-looking but wrong word. That is the ld.so symptom.
//
// Test: remap one VA between two physical pages holding different patterns, with TLB
// churn deliberately driven right up against each sfence. Any read of the previous
// page's pattern after a remap means the sfence was dropped.
//
//   VA_T = 0x100000000 (3-level leaf, PTE at 0x80102000)
//   PA_A = 0x80300000 filled 0xAAAA...   PA_B = 0x80301000 filled 0xBBBB...
//
// x18 stage  x19 remaps done  x20 expected  x21 got  x22 stale-hits  x23 direction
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
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0

        // tables: L2 @0x80100000, L1b @0x80101000, L0b @0x80102000
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 1536
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF          // L2[2] 1GiB identity  -> PA 0x80000000
        addi    t1, t0, 16
        sd      t2, 0(t1)
        li      t2, 0x20040401          // L2[4] -> L1b
        addi    t1, t0, 32
        sd      t2, 0(t1)
        li      t2, 0x20040801          // L1b[0] -> L0b
        li      t1, 0x80101000
        sd      t2, 0(t1)
        li      t2, 0x200C00EF          // L0b[0] -> PA 0x80300000 (page A)
        li      t1, 0x80102000
        sd      t2, 0(t1)

        // fill the two physical pages with distinct patterns
        li      t0, 0x80300000
        li      t1, 0xAAAAAAAAAAAAAAA0
        li      t2, 512
fa:     sd      t1, 0(t0)
        addi    t0, t0, 8
        addi    t2, t2, -1
        bnez    t2, fa
        li      t0, 0x80301000
        li      t1, 0xBBBBBBBBBBBBBBB0
        li      t2, 512
fb:     sd      t1, 0(t0)
        addi    t0, t0, 8
        addi    t2, t2, -1
        bnez    t2, fb

        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 3
        la      t0, s_body
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048
        csrs    mstatus, t1
        mret

        .align 12
s_body:
        li      a0, 0x80102000          // the leaf PTE to rewrite
        li      a1, 0x100000000         // VA under test
        li      a2, 0x200C00EF          // PTE -> page A (PA 0x80300000)
        li      a3, 0x200C04EF          // PTE -> page B (PA 0x80301000)
        li      a4, 0xAAAAAAAAAAAAAAA0
        li      a5, 0xBBBBBBBBBBBBBBB0
        li      a6, 0x81000000          // churn buffer (drives TLB fills)
        li      t4, 4096                // page stride (addi imm is only 12-bit)
        li      t3, 3000
loop:
        // ---- remap VA_T -> page B, with TLB churn right before the sfence ----
        sd      a3, 0(a0)
        ld      t2, 0(a6)               // touch another page: forces a DTLB fill
        add     a6, a6, t4              // next page each time -> guaranteed miss
        sfence.vma                      // <- may coincide with that fill's TLB write
        ld      t2, 0(a1)
        beq     t2, a5, okb
        addi    x22, x22, 1
        bnez    x20, okb
        mv      x20, a5
        mv      x21, t2                 // 0xAAAA.. here == STALE translation
        li      x23, 1
okb:
        // ---- remap back to page A, same churn ----
        sd      a2, 0(a0)
        ld      t2, 0(a6)
        add     a6, a6, t4
        sfence.vma
        ld      t2, 0(a1)
        beq     t2, a4, oka
        addi    x22, x22, 1
        bnez    x20, oka
        mv      x20, a4
        mv      x21, t2
        li      x23, 2
oka:
        li      t1, 0x81400000          // wrap the churn pointer
        blt     a6, t1, nowrap
        li      a6, 0x81000000
nowrap:
        addi    x19, x19, 1
        addi    t3, t3, -1
        bnez    t3, loop
        li      x18, 7
        j       endspin
m_handler:
        csrr    x20, mcause
        csrr    x21, mtval
        li      x18, 9
endspin:
        j       endspin
