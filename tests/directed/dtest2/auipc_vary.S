// auipc_vary.S — FIXES the fatal flaw in auipc_board.S/auipc_exact.S: those loops
// computed the SAME value every iteration, so a STALE read of s11 (the exact silicon
// signature: s11 keeps a previous/auipc value) returned an identical value and the
// check PASSED. 2.6M silicon iterations proved nothing.
//
// Here the value under test CHANGES every iteration: after the exact ld.so pair we
// fold in the iteration counter, so any stale/missed forward yields a DIFFERENT number.
//   x27 = (auipc+addi result) + x19      <- unique per iteration
//   x26 = independently computed expected value
// A missed forward (forward_rd1_id==000 -> register file, which holds the PREVIOUS
// iteration's s11) is now detectable.
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 2
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        la      x30, pool
        li      x11, 0
        li      x12, 0
        li      x13, 0
        li      x14, 0
        li      x15, 0
        li      x16, 0
        // golden base, computed once with a wide gap (no forwarding pressure)
1:      auipc   x28, 0xfffea
        nop
        nop
        nop
        nop
        addi    x28, x28, -1548         // x28 = golden base value
loop:
        // ---- exact ld.so pair, back-to-back (the window under test) ----
2:      auipc   x27, 0xfffea
        addi    x27, x27, -1548
        add     x27, x27, x19           // make it iteration-unique
        addi    x11, x11, 1
        addi    x12, x12, 2
        addi    x13, x13, 3
        addi    x14, x14, 4
        addi    x15, x15, 5
        addi    x16, x16, 1
        addi    x11, x11, 2
        addi    x12, x12, 3
        addi    x13, x13, 4
        addi    x14, x14, 5
        addi    x15, x15, 1
        addi    x16, x16, 2
        addi    x11, x11, 3
        addi    x12, x12, 4
        addi    x13, x13, 5
        addi    x14, x14, 1
        addi    x15, x15, 2
        addi    x16, x16, 3
        addi    x11, x11, 4
        addi    x12, x12, 5
        addi    x13, x13, 1
        addi    x14, x14, 2
        addi    x15, x15, 3
        addi    x16, x16, 4
        addi    x11, x11, 5
        addi    x12, x12, 1
        addi    x13, x13, 2
        addi    x14, x14, 3
        addi    x15, x15, 4
        addi    x16, x16, 5
        addi    x11, x11, 1
        addi    x12, x12, 2
        addi    x13, x13, 3
        addi    x14, x14, 4
        // expected = golden + (pc2 - pc1 adjustment) + x19 ; pc delta folded below
        add     x26, x28, x19
        addi    x26, x26, PCDELTA
        sd      x27, 16(x30)
        ld      x25, 16(x30)
        beq     x25, x26, next
        addi    x20, x20, 1
        bnez    x21, next
        mv      x21, x25
        mv      x22, x26
next:   addi    x19, x19, 1
        j       loop
        .section .data
        .align  6
pool:   .dword 0
        .dword 0
        .dword 0
        .dword 0
