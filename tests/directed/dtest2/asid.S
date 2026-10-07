// asid.S - the three conditions the ld.so failure has that NONE of my earlier tests did:
//   (1) the loads execute in U-MODE
//   (2) the data page is READ-ONLY and file-backed-like (R=1,W=0,U=1)
//   (3) a satp switch to a DIFFERENT ADDRESS SPACE with a DIFFERENT ASID, no sfence
//       -- exactly what execve does before ld.so runs
//
// Why this can explain every observation: my page-offset argument only excluded a wrong
// PAGE for the FINAL load (a4+8, which used a genuinely wrong address). It says nothing
// about the load that PRODUCES d_ptr. If THAT load hits the wrong page (same offset,
// different page) then d_ptr is arbitrary, a4 is wrong, and the final load legitimately
// reads .dynstr and returns "ard\0".
//
// tlbcamline.sv:105 has a MatchASID term. Two address spaces map the SAME VA to
// DIFFERENT PAs under DIFFERENT ASIDs. Switching satp between them needs NO sfence
// (each ASID's mapping is fixed), so the TLB MUST disambiguate by ASID. If it does not,
// a read under ASID 2 returns space A's page -> detected immediately.
//
//   space A: root 0x80100000, ASID 1, VA 0x100000000 -> PA 0x80300000 (pattern 0xAAAA..)
//   space B: root 0x80110000, ASID 2, VA 0x100000000 -> PA 0x80301000 (pattern 0xBBBB..)
//
// x18 stage  x19 switches done  x20 expected  x21 got  x22 mismatches  x23 space (1=A,2=B)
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
        li      t0, 0x20000000          // PMP TOR over DRAM (PMP_G=3 => no NAPOT)
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0

        // zero the five table pages: 0x80100000,0x80101000,0x80102000,0x80103000,0x80110000
        li      t0, 0x80100000
        li      t1, 0x80104000
zl1:    sd      zero, 0(t0)
        addi    t0, t0, 8
        blt     t0, t1, zl1
        li      t0, 0x80110000
        li      t1, 0x80111000
zl2:    sd      zero, 0(t0)
        addi    t0, t0, 8
        blt     t0, t1, zl2

        li      t2, 0x200000FF          // 1GiB identity leaf, U=1 (code runs in U-mode)
        li      t0, 0x80100000
        addi    t1, t0, 16              // A: L2[2]
        sd      t2, 0(t1)
        li      t0, 0x80110000
        addi    t1, t0, 16              // B: L2[2]  (same identity window)
        sd      t2, 0(t1)

        li      t2, 0x20040401          // -> L1 @0x80101000 (shared L1 page, distinct L0)
        li      t0, 0x80100000
        addi    t1, t0, 32              // A: L2[4] -> L1
        sd      t2, 0(t1)
        li      t0, 0x80110000
        addi    t1, t0, 32              // B: L2[4] -> L1
        sd      t2, 0(t1)

        // A uses L0 @0x80102000 ; B uses L0 @0x80103000 -> need separate L1 pages.
        // Give B its own L1 at 0x80103000 and its L0 at 0x80104000 to keep them distinct.
        li      t2, 0x20040801          // A: L1[0] -> L0 @0x80102000
        li      t1, 0x80101000
        sd      t2, 0(t1)
        li      t2, 0x200C00D3          // A: L0[0] -> PA 0x80300000, RO + U
        li      t1, 0x80102000
        sd      t2, 0(t1)

        li      t2, 0x20040C01          // B: L1[0] -> L0 @0x80103000
        li      t1, 0x80110000
        addi    t1, t1, 32              // rewrite B L2[4] to its own L1 @0x80103000
        li      t2, 0x20040C01
        sd      t2, 0(t1)
        li      t2, 0x20041001          // B: L1[0] -> L0 @0x80104000
        li      t1, 0x80103000
        sd      t2, 0(t1)
        li      t2, 0x200C04D3          // B: L0[0] -> PA 0x80301000, RO + U
        li      t1, 0x80104000
        sd      t2, 0(t1)

        // fill the two physical data pages with distinct self-describing patterns
        li      t0, 0x80300000
        li      t1, 0xAAAAAAAAAAAAAAA1
        li      t2, 512
fa:     sd      t1, 0(t0)
        addi    t0, t0, 8
        addi    t2, t2, -1
        bnez    t2, fa
        li      t0, 0x80301000
        li      t1, 0xBBBBBBBBBBBBBBB2
        li      t2, 512
fb:     sd      t1, 0(t0)
        addi    t0, t0, 8
        addi    t2, t2, -1
        bnez    t2, fb
        fence
        li      x18, 2

        // enter U-MODE at u_body. satp starts as space A; sfence once here only.
        li      t1, 0x8000100000080100  // satp A: MODE=8, ASID=1, root 0x80100000
        csrw    satp, t1
        sfence.vma
        la      t0, u_body
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1             // MPP = U (00)
        li      t1, 131072
        csrc    mstatus, t1             // MPRV = 0
        li      x18, 3
        mret

        .align 12
u_body:                                 // ---- runs in U-MODE ----
        li      a1, 0x100000000         // the VA mapped differently in A and B
        li      a4, 0xAAAAAAAAAAAAAAA1  // expected under space A
        li      a5, 0xBBBBBBBBBBBBBBB2  // expected under space B
        li      t3, 4000
loop:
        // read under space A (satp already A on the first pass)
        ld      t0, 0(a1)
        beq     t0, a4, okA
        addi    x22, x22, 1
        bnez    x20, okA
        mv      x20, a4
        mv      x21, t0
        li      x23, 1
okA:
        // switch to space B via the M handler (no ecall anywhere)
        .word   0x00000000              // illegal instr -> M handler switches satp to B
        // back in U-mode, now under space B
        ld      t0, 0(a1)
        beq     t0, a5, okB
        addi    x22, x22, 1
        bnez    x20, okB
        mv      x20, a5
        mv      x21, t0
        li      x23, 2
okB:
        .word   0x00000000              // illegal instr -> M handler switches satp back to A
        addi    x19, x19, 1
        addi    t3, t3, -1
        bnez    t3, loop
        li      x18, 7
        j       uspin
uspin:  j       uspin

        .align 12
m_handler:                              // toggles satp A<->B with NO sfence
        csrr    t1, mcause
        li      t2, 2
        bne     t1, t2, m_bad
        csrr    t1, satp
        srli    t2, t1, 44
        andi    t2, t2, 3               // current ASID
        li      t1, 1
        beq     t2, t1, to_B
        li      t1, 0x8000100000080100  // -> space A (ASID 1)
        j       m_set
to_B:   li      t1, 0x8000200000080110  // -> space B (ASID 2)
m_set:
        csrw    satp, t1
        // NO sfence.vma: distinct ASIDs with fixed mappings => the TLB must
        // disambiguate by ASID. If it does not, the next U-mode load reads the
        // OTHER space's physical page and the test catches it.
        csrr    t1, mepc
        addi    t1, t1, 4               // skip the illegal instruction
        csrw    mepc, t1
        li      t1, 6144
        csrc    mstatus, t1             // MPP = U
        mret
m_bad:
        csrr    x20, mcause
        csrr    x21, mtval
        li      x18, 9
        j       mspin
mspin:  j       mspin
