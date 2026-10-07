// va_alias.S - does the same PHYSICAL page, accessed through two different
// VIRTUAL addresses, return coherent data?
//
// This mirrors the ld.so failure: the kernel WRITES initramfs pages through its
// linear-map VA (a large mapping), then ld.so READS them through a user VA (a 4 KiB
// mapping). Same PA, two VAs, two page sizes. If any level indexes/tags on virtual
// bits above the page offset, the dirty line and the fetched line diverge and the
// reader sees stale data.
//
//   VA_A = 0x80300000    identity, via a 1 GiB MEGAPAGE  (the "kernel linear map")
//   VA_B = 0x100000000   via a full 3-level 4 KiB leaf    (the "user mapping")
//   both -> PA 0x80300000
//
// x18 stage  x19 iterations  x20 expected  x21 got  x22 mismatches  x23 direction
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
        // PMP TOR over DRAM only (NAPOT is unusable: PMP_G=3 masks pmpaddr[2:0])
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0

        // ---- page tables @0x80100000 : L2, L1b @0x80101000, L0b @0x80102000 ----
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 1536
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl

        li      t2, 0x200000EF          // 1GiB leaf -> PA 0x80000000  (VA_A window)
        addi    t1, t0, 16              // L2[2]
        sd      t2, 0(t1)
        li      t2, 0x20040401          // -> L1b
        addi    t1, t0, 32              // L2[4]  (VA 0x100000000)
        sd      t2, 0(t1)
        li      t2, 0x20040801          // -> L0b
        li      t1, 0x80101000
        sd      t2, 0(t1)
        li      t2, 0x200C00EF          // 4KiB leaf -> PPN 0x80300 = PA 0x80300000
        li      t1, 0x80102000
        sd      t2, 0(t1)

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
        li      t1, 131072
        csrc    mstatus, t1
        li      x18, 4
        mret

        .align 12
s_body:
        li      a0, 0x80300000          // VA_A  (megapage / "kernel" view)
        li      a1, 0x100000000         // VA_B  (4 KiB leaf / "user" view)
        li      t3, 2000                // iterations
        li      a2, 0x1000              // pattern seed
iter:
        // --- direction 1: write via VA_A, read via VA_B ---
        sw      a2, 0(a0)
        lw      t0, 0(a1)
        beq     t0, a2, d1ok
        addi    x22, x22, 1
        bnez    x20, d1ok
        mv      x20, a2
        mv      x21, t0
        li      x23, 1
d1ok:
        // --- direction 2: write via VA_B, read via VA_A ---
        addi    a2, a2, 1
        sw      a2, 8(a1)
        lw      t0, 8(a0)
        beq     t0, a2, d2ok
        addi    x22, x22, 1
        bnez    x20, d2ok
        mv      x20, a2
        mv      x21, t0
        li      x23, 2
d2ok:
        // --- direction 3: the ld.so shape -- store elsewhere, then alias-read ---
        sw      a2, 780(a0)             // HIGH-word store, like l->l_nbuckets
        lw      t0, 8(a1)               // alias read of the just-written dword
        beq     t0, a2, d3ok
        addi    x22, x22, 1
        bnez    x20, d3ok
        mv      x20, a2
        mv      x21, t0
        li      x23, 3
d3ok:
        addi    a2, a2, 1
        addi    x19, x19, 1
        addi    t3, t3, -1
        bnez    t3, iter
        li      x18, 7
        j       endspin
m_handler:
        csrr    x20, mcause
        csrr    x21, mtval
        li      x18, 9
endspin:
        j       endspin
