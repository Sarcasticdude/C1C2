// branch_misalign.S -- does a TAKEN 32-bit branch at a 2-mod-4 address reach its target?
//
// Found via riscv-dv c2_rand_instr_m_0: the generated prologue is
//   80000000: f14022f3  csrr t0,mhartid     (32-bit)
//   80000004: 4301      c.li t1,0           (16-bit)   -> next PC 0x80000006
//   80000006: 00628263  beq  t0,t1,8000000a (32-bit at 2-mod-4, straddles the 4-byte boundary)
// t0==t1==0 so the branch is TAKEN, and Concordia's next retired PC was 0x4 -- it left the
// program entirely and then spun on instruction access faults at 0x4/0x8 forever (300k+ retires).
// All 11 riscv-dv programs wedge identically, because riscv-dv emits this exact prologue.
//
// RVC makes a 2-mod-4 32-bit instruction completely ordinary, and Linux is built with RVC
// throughout, so if this is real it affects the whole kernel image.
//
// Both cases are TAKEN branches to a nearby label. The ONLY difference is the branch's own
// alignment. PMP permits everything and the privilege never changes, so neither can confound it
// (two earlier attempts today were confounded exactly that way).
//
// x18 stage  x20 ERRORS  x21 arrived-from-2mod4-branch  x22 arrived-from-4mod4-branch
// x23 traps  x24 first mcause  x25 first mepc
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x24, 0
        li      x25, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1                  // PMP: NAPOT over everything, X+W+R
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        li      x5, 7                   // equal operands -> every branch below is TAKEN
        li      x6, 7

// ---------- control: 32-bit taken branch at a 4-mod-4 address ----------
        .balign 4
        li      x18, 2
        .balign 4
aligned_br:
        beq     x5, x6, tgt_aligned     // 4-mod-4
        li      x20, 1                  // fell through = branch not taken (would be a different bug)
tgt_aligned:
        li      x22, 1

// ---------- under test: 32-bit taken branch at a 2-mod-4 address ----------
        .balign 4
        li      x18, 3
        .balign 4
        .option rvc
        c.nop                           // 2 bytes -> pushes the branch to 2-mod-4
        .option norvc
misaligned_br:
        beq     x5, x6, tgt_misaligned  // 2-mod-4, straddles the 4-byte fetch boundary
        li      x20, 2                  // fell through
tgt_misaligned:
        li      x21, 1
        li      x18, 99
        ecall

m_handler:
        addi    x23, x23, 1
        csrr    t0, mcause
        csrr    t1, mepc
        bnez    x24, mh_skip
        mv      x24, t0
        mv      x25, t1
mh_skip:
        li      x20, 3                  // any trap here is an error
        li      x18, 98
        ecall
