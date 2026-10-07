// stfwd_hash.S - replicate the ld.so _dl_setup_hash failure in hardware.
//
// Exact instruction shape from ld-linux-riscv64-lp64.so.1 @0xed3c:
//     lw    a3, 0(a4)        // nbuckets
//     sw    a3, 780(a0)      // l->l_nbuckets = nbuckets   (780 = 0x30C, HIGH word)
//     lw    a5, 8(a4)        // bitmask_nwords             (8-byte aligned, LOW word)
//     lw    a1, 4(a4)        // symbias
// If the 3rd instruction falsely forwards the store's data, a5 gets nbuckets(217)
// instead of bitmask_nwords(16) -> (217 & 216) != 0 -> ld.so asserts.
//
// The store's address is swept so every low-bit relationship against the load
// address is exercised; a single mismatch reproduces the bug.
//
// x18 = 7 loop completed   x19 = iterations done
// x20 = first bad a5 value x21 = the a0 used   x22 = mismatch count
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0

        // "hash table" at 0x80300000: nbuckets=217 symbias=1 bitmask_nwords=16 shift=10
        li      a4, 0x80300000
        li      t0, 217
        sw      t0, 0(a4)
        li      t0, 1
        sw      t0, 4(a4)
        li      t0, 16
        sw      t0, 8(a4)
        li      t0, 10
        sw      t0, 12(a4)
        fence
        li      x18, 1

        // sweep the store base a0 over 8192 doubleword positions around a 1 MiB window
        li      a0, 0x80400000
        li      t3, 8192
loop:
        // the exact ld.so sequence
        lw      a3, 0(a4)               // nbuckets
        sw      a3, 780(a0)             // HIGH-word store (0x30C)
        lw      a5, 8(a4)               // bitmask_nwords  <- must be 16
        lw      a1, 4(a4)               // symbias

        li      t1, 16
        beq     a5, t1, ok
        addi    x22, x22, 1
        bnez    x20, ok                 // keep the FIRST failure only
        mv      x20, a5                 // the wrong value we got
        mv      x21, a0                 // the store address that caused it
ok:
        addi    x19, x19, 1
        addi    a0, a0, 8               // next doubleword
        addi    t3, t3, -1
        bnez    t3, loop

        li      x18, 7
spin:   j       spin
