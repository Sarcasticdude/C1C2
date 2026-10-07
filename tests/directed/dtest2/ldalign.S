// ldalign.S - target the load-ALIGNER sign-extension high-word path that
// LDALIGN_LATCH protects in lsu.sv:895 but which lsu_ql.sv OMITS.
//
// lsu_ql.sv:459  assign lsu_rob_data_o = ... (ctx_q.is_ld ? ld_aligned : '0);
//   -> the ROB captures the load_aligner's LIVE combinational mux+replicate cone.
// lsu.sv:895 (LDALIGN_LATCH) registers {complete,rob_id,data} one cycle so the ROB
//   samples a STATIC flop instead. That fix is NOT in the queueless LSU.
//
// The documented silicon symptom is the sign-extension high word dropping to 0:
//   0xffffffff_fffff023 -> 0x00000000_fffff023
// So this test hammers SIGN-EXTENDING sub-word loads of NEGATIVE values (lb/lh/lw)
// and verifies the high word. Any load whose high 32 bits are 0 where they should
// be 0xffffffff is the exact reported failure.
//
// x18 stage  x19 loads checked  x20 expected  x21 got  x22 mismatches  x23 which width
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

        // pattern buffer: every byte 0xFF so lb/lh/lw all sign-extend to all-ones
        li      a0, 0x81000000
        li      a1, 0x81010000
        li      t0, -1                  // 0xFFFFFFFFFFFFFFFF
        mv      t1, a0
fill:   sd      t0, 0(t1)
        addi    t1, t1, 8
        blt     t1, a1, fill
        fence
        li      x18, 1

        li      t3, 20000               // iterations
        li      a2, -1                  // expected value for all three widths
        mv      t4, a0
loop:
        // --- lb : sign-extend byte 0xFF -> 0xFFFFFFFFFFFFFFFF
        lb      t0, 0(t4)
        beq     t0, a2, c_lh
        addi    x22, x22, 1
        bnez    x20, c_lh
        mv      x20, a2
        mv      x21, t0
        li      x23, 1
c_lh:   // --- lh : sign-extend half 0xFFFF
        lh      t0, 0(t4)
        beq     t0, a2, c_lw
        addi    x22, x22, 1
        bnez    x20, c_lw
        mv      x20, a2
        mv      x21, t0
        li      x23, 2
c_lw:   // --- lw : sign-extend word 0xFFFFFFFF  (the documented failing case)
        lw      t0, 0(t4)
        beq     t0, a2, c_ld
        addi    x22, x22, 1
        bnez    x20, c_ld
        mv      x20, a2
        mv      x21, t0
        li      x23, 3
c_ld:   // --- ld : full 8 bytes, no sign extension (control)
        ld      t0, 0(t4)
        beq     t0, a2, done_i
        addi    x22, x22, 1
        bnez    x20, done_i
        mv      x20, a2
        mv      x21, t0
        li      x23, 4
done_i:
        addi    x19, x19, 1
        addi    t4, t4, 8               // walk the buffer to vary cache state
        blt     t4, a1, no_wrap
        mv      t4, a0
no_wrap:
        addi    t3, t3, -1
        bnez    t3, loop
        li      x18, 7
spin:   j       spin
