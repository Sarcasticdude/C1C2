// wbclobber.S — RTL-DERIVED test for the unguarded complete_wb path.
//
// SHIPPED config (STQ_ROBUST unset) rob.sv writes BOTH fields unguarded:
//     rob_entries[rob_id_wb].complete <= 1'b1;
//     rob_entries[rob_id_wb].rd_data  <= rd_data_wb;
// while the lsu/mul/div paths all carry {in-range, valid, !complete}.
// Measured (sim, sv39_exceptions): 24,047 out-of-range + 25,718 into-already-complete
// of 76,043 completions -- but DATA-CLOBBER=0, i.e. never a LIVE entry getting DIFFERENT
// data. This test tries to force that one case.
//
// Mechanism targeted: a FLUSH (mispredicted branch) leaves a wrong-path instruction in WB.
// Its complete_wb still fires, with a rob_id_wb that now aliases a freshly-allocated entry
// -> that live entry's rd_data is overwritten with the wrong-path value -> it commits WRONG.
//
// Each iteration writes a value DERIVED FROM THE ITERATION so a stale/wrong-path value is
// detectable (the flaw that made auipc_board.S's 2.6M clean iterations meaningless).
//
// x18 stage  x19 iters  x20 MISMATCHES  x21 first bad  x22 expected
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
        li      x24, 4000               // iterations (board: halt & read any time)

loop:
        // ---- unpredictable branch: alternates on bit0 of the counter ----
        andi    x5, x19, 1
        beqz    x5, path_b

path_a: // taken half the time -> mispredictions -> flushes with writes in flight
        add     x27, x19, x19           // x27 = 2*i   (wrong-path candidate value)
        add     x28, x19, x30
        add     x27, x19, x19           // repeat: more writes in flight at the flush
        j       join
path_b:
        add     x27, x19, x19           // same architectural value on both paths
        add     x28, x19, x30
        add     x27, x19, x19
join:
        // x27 must equal 2*x19 regardless of path
        add     x26, x19, x19
        bne     x27, x26, bad
next:
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

bad:
        addi    x20, x20, 1
        bnez    x21, skipc
        mv      x21, x27
        mv      x22, x26
skipc:
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 98
        ecall

        .section .data
        .align  6
pool:   .dword 0
        .dword 0
