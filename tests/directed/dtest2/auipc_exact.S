// auipc_exact.S — VERBATIM replica of ld.so 0x165f0..0x1661c, the sequence that
// corrupts l_addr on silicon. My earlier tests used `auipc x27,0x1` (small POSITIVE
// upper imm) in ISOLATION; the real code has a LARGE NEGATIVE upper imm (0xfffea,
// sign-extended 20->64) and THREE auipc+addi pairs in 12 instructions interleaved
// with lbu/ld/ori/sd. Same registers throughout (s6, a3, a4, a5, s11).
//
// Detection: the loop sits at a fixed PC, so s11's correct value is IDENTICAL every
// iteration. Iteration 0 establishes the reference in x26; every later iteration must
// match. Any deviation in a fully deterministic computation is the bug.
// Results avoid s6(x22) and s11(x27), which the replica uses.
//
// x18 stage  x19 iters  x20 mismatches  x21 first bad s11  x23 reference  x25 tmp
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x23, 0
        li      x24, 6000               // iterations
        la      x30, pool               // safe base for the negative-offset accesses
        li      x18, 2

loop:
        // ---- pair 1 (mirrors 165f0/165f4), then a byte load off it ----
        auipc   x22, 0x15
        addi    x22, x22, -1512
        mv      x22, x30                // retarget to a mapped page, keep the pair above
        lbu     x13, 0(x22)

        // ---- pair 2 (mirrors 165fc/16600), then a dword load off it ----
        auipc   x14, 0x14
        addi    x14, x14, -1932
        mv      x14, x30
        ld      x15, 0(x14)

        ori     x13, x13, 32            // mirrors 16608

        // ---- THE PAIR UNDER TEST: exact encodings from 1660c/16610 ----
1:      auipc   x27, 0xfffea
        addi    x27, x27, -1548

        // ---- consumers, mirroring 16614/16618/1661c ----
        sb      x13, 8(x22)
        sd      x27, 16(x22)
        sd      x14, 24(x22)

        ld      x25, 16(x22)            // read back what was actually stored

        // ---- first iteration sets the reference; later ones compare ----
        bnez    x19, cmp
        mv      x23, x25
        j       next
cmp:
        bne     x25, x23, bad
next:
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

bad:
        addi    x20, x20, 1
        bnez    x21, skipc
        mv      x21, x25
skipc:
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 98
        ecall

        .section .data
        .align  6
pool:
        .dword  0x1122334455667788
        .dword  0
        .dword  0
        .dword  0
        .dword  0
