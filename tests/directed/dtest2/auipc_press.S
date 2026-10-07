// auipc_press.S — RTL-derived: the addi after auipc loses its effect only when the
// ID/EXE hazard machinery is ACTIVE. auipc_wb.S was clean because NO hazard term ever
// fired (no div/mul/load hazard, no rob_stall) so id_exe_reg_clr never asserted.
//
// Traced mechanism: result(addi) = alu_op1_exe + alu_op2_exe
//   alu_op1_exe = auipc_exe ? current_pc_exe : rdata1_frw_exe
//   alu_op2_exe = alu_src_exe ? imm_exe : rdata2_frw_exe
// Silicon shows result == op1, i.e. the immediate contributed 0 -> either imm_exe was
// zeroed (a bubble that still committed) or the addi never committed at all.
// id_exe_reg_clr = ... | (exe_mem_reg_en & (div_hazard|mul_hazard|load_hazard_id|
//                   load_hazard|rob_stall_id)) | branch_hazard | ...
// So: put each of those hazards right ON the auipc/addi pair and sweep.
//
// Each arm computes &target two ways (both pc-relative, different PCs) and compares.
// x18 arm  x19 iters  x20 TOTAL mismatches  x21 first bad  x22 expected  x23 arm-of-fail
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
        la      x6,  scratch
        li      x24, 4000               // iterations per arm
        li      x9,  7                  // div operand
        li      x10, 1000003

// ---------- arm 1: DIV in flight (div_hazard / div_conflict) ----------
        li      x18, 1
        li      x19, 0
a1:     div     x11, x10, x9            // long-latency, holds commit back
1:      auipc   x27, %pcrel_hi(target)
        addi    x27, x27, %pcrel_lo(1b)
        sb      x13, 0(x6)
        sd      x27, 8(x6)
        ld      x27, 8(x6)
2:      auipc   x28, %pcrel_hi(target)
        addi    x28, x28, %pcrel_lo(2b)
        bne     x27, x28, bad
        addi    x19, x19, 1
        blt     x19, x24, a1

// ---------- arm 2: LOAD HAZARD feeding the pair (load_hazard_id) ----------
        li      x18, 2
        li      x19, 0
a2:     ld      x13, 0(x6)              // load whose rd is consumed immediately
        add     x13, x13, x9            // consumer -> load_hazard_id
3:      auipc   x27, %pcrel_hi(target)
        addi    x27, x27, %pcrel_lo(3b)
        sd      x27, 8(x6)
        ld      x27, 8(x6)
4:      auipc   x28, %pcrel_hi(target)
        addi    x28, x28, %pcrel_lo(4b)
        bne     x27, x28, bad
        addi    x19, x19, 1
        blt     x19, x24, a2

// ---------- arm 3: MUL in flight (mul_hazard) ----------
        li      x18, 3
        li      x19, 0
a3:     mul     x11, x10, x9
5:      auipc   x27, %pcrel_hi(target)
        addi    x27, x27, %pcrel_lo(5b)
        sd      x27, 8(x6)
        ld      x27, 8(x6)
6:      auipc   x28, %pcrel_hi(target)
        addi    x28, x28, %pcrel_lo(6b)
        bne     x27, x28, bad
        addi    x19, x19, 1
        blt     x19, x24, a3

// ---------- arm 4: BRANCH immediately before the pair (branch_hazard) ----------
        li      x18, 4
        li      x19, 0
a4:     beq     x0, x0, 7f              // taken branch -> branch_hazard flush
7:      auipc   x27, %pcrel_hi(target)
        addi    x27, x27, %pcrel_lo(7b)
        sd      x27, 8(x6)
        ld      x27, 8(x6)
8:      auipc   x28, %pcrel_hi(target)
        addi    x28, x28, %pcrel_lo(8b)
        bne     x27, x28, bad
        addi    x19, x19, 1
        blt     x19, x24, a4

// ---------- arm 5: div + load + branch all together ----------
        li      x18, 5
        li      x19, 0
a5:     div     x11, x10, x9
        ld      x13, 0(x6)
        add     x13, x13, x9
        beq     x0, x0, 9f
9:      auipc   x27, %pcrel_hi(target)
        addi    x27, x27, %pcrel_lo(9b)
        sb      x13, 0(x6)
        sd      x27, 8(x6)
        ld      x27, 8(x6)
10:     auipc   x28, %pcrel_hi(target)
        addi    x28, x28, %pcrel_lo(10b)
        bne     x27, x28, bad
        addi    x19, x19, 1
        blt     x19, x24, a5

        li      x18, 99                 // all arms completed
        ecall

bad:
        addi    x20, x20, 1
        bnez    x21, skip
        mv      x21, x27
        mv      x22, x28
        mv      x23, x18                // which arm failed
skip:
        addi    x19, x19, 1
        blt     x19, x24, resume
resume:
        li      x18, 98
        ecall

        .section .data
        .align  6
scratch:
        .dword  0
        .dword  0
target:
        .dword  0xDEADBEEF
