// hptw2.S - genuinely CONCURRENT 3-level I-side and D-side HPTW walks.
//
// v1 flaw: the jump target shared the loop's 1GiB megapage, so it hit the ITLB
// entry already filled that iteration -> no second I-side walk, nothing to race.
// Here the jump target is reached through its OWN 3-level chain at VA 4GiB,
// aliasing the same physical code page, so each iteration forces:
//     D-side 3-level walk (load @ VA 0xC0000000)
//   + I-side 3-level walk (jump @ VA 0x100000000)
// both into the shared HPTW, with both TLBs cold from sfence.vma.
//
// tables: L2 @0x80100000  L1a @0x80101000  L0a @0x80102000  (data, VA 0xC0000000)
//                         L1b @0x80104000  L0b @0x80105000  (code, VA 0x100000000)
// x18 = 9 clean   x19 = iterations   x20/21/22 = first trap mcause/mtval/mepc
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

        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 3072                // zero 6 x 4KiB tables
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl

        li      t2, 0x200000EF          // L2[2] 1GiB identity leaf -> PA 0x80000000
        addi    t1, t0, 16
        sd      t2, 0(t1)
        li      t2, 0x20040401          // L2[3] -> L1a (VA 0xC0000000, data)
        addi    t1, t0, 24
        sd      t2, 0(t1)
        li      t2, 0x20041001          // L2[4] -> L1b (VA 0x100000000, code)
        addi    t1, t0, 32
        sd      t2, 0(t1)
        li      t2, 0x20040801          // L1a[0] -> L0a
        li      t1, 0x80101000
        sd      t2, 0(t1)
        li      t2, 0x20040CEF          // L0a[0] 4KiB leaf -> PA 0x80103000 (data)
        li      t1, 0x80102000
        sd      t2, 0(t1)
        li      t2, 0x20041401          // L1b[0] -> L0b
        li      t1, 0x80104000
        sd      t2, 0(t1)
        li      t2, 0x200008EF          // L0b[0] 4KiB leaf -> PA 0x80002000 (far_page)
        li      t1, 0x80105000
        sd      t2, 0(t1)

        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma

        la      t0, s_loop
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
s_loop:
        li      t0, 4000
        li      t1, 0xC0000000          // data VA  -> 3-level D walk
        la      t3, iter                // absolute VA of iter (identity)
        li      t4, 0x100000000         // code VA  -> 3-level I walk (alias)
        la      a0, endspin             // absolute VA of endspin
iter:
        sfence.vma                      // both TLBs cold
        ld      t2, 0(t1)               // D-side walk starts
        jr      t4                      // I-side walk starts, DIFFERENT chain
        j       endspin

        .align 12
far_page:                               // PA 0x80002000, entered via VA 4GiB
        addi    t0, t0, -1
        addi    x19, x19, 1
        beqz    t0, fdone               // same page -> PC-relative is fine
        jr      t3                      // absolute jump back to iter
fdone:
        li      x18, 9
        jr      a0

m_handler:
        addi    x23, x23, 1
        bnez    x20, endspin
        csrr    x20, mcause
        csrr    x21, mtval
        csrr    x22, mepc
        j       endspin
endspin:
        j       endspin
