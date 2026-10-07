// auipc_board.S — the ld.so l_addr sequence, for SILICON. Verilator could not
// reproduce the bug in ~50k iterations; the board runs ~100x more per second, and it
// is the machine that actually fails.
//
// VERBATIM ld.so 0x1660c/0x16610 encodings (fffead97 / 9f4d8d93), same register s11,
// >32-instruction body so the 5-bit rob_id WRAPS between producer and consumer
// (rst.sv:87 clears the RST entry on a bare rob_id equality; FWD_GEN_FIX, which adds
// the generation tag, is enabled in ZERO wraps).
//
// Self-checking, runs forever. Halt over JTAG at any time and read:
//   x19 = iterations completed   x20 = MISMATCHES (>0 => REPRODUCED)
//   x21 = first bad value        x23 = reference (correct) value
// No ecall / no mtvec dependence: a trap would clobber the result registers.
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 2
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x23, 0
        la      x30, pool
        li      x9,  7
        li      x10, 1000003
        li      x11, 0
        li      x12, 0
        li      x13, 0
        li      x14, 0
        li      x15, 0
        li      x16, 0

loop:
1:      auipc   x27, 0xfffea
        addi    x27, x27, -1548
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
        sd      x27, 16(x30)
        ld      x25, 16(x30)
        bnez    x19, cmp
        mv      x23, x25
        j       next
cmp:    beq     x25, x23, next
        addi    x20, x20, 1
        bnez    x21, next
        mv      x21, x25
next:   addi    x19, x19, 1
        j       loop

        .section .data
        .align  6
pool:   .dword 0x1122334455667788
        .dword 0
        .dword 0
        .dword 0
