// medeleg_warl.S -- what does medeleg read back after writing all-ones?
// Decides fix 3 (MEDELEG bit 0 read-only when C is implemented) against Sail directly,
// instead of relying on a value recorded in a comment.
// x18 stage  x19 medeleg readback  x21 mideleg readback  x22 misa
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      t0, -1
        csrw    medeleg, t0
        csrr    x19, medeleg            // <-- the measurement
        li      t0, -1
        csrw    mideleg, t0
        csrr    x21, mideleg
        csrr    x22, misa
        li      x18, 99
        ecall
