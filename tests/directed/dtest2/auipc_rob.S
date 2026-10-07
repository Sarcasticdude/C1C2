// auipc_rob.S — ROB-ID ALIASING test. rob_id is 5 bits (32 entries) and rst.sv:87
// clears an RST entry on `rst_entries[commit_rd].rob_id == commit_rob_id` with NO
// generation tag (FWD_GEN_FIX, which adds one, is enabled in ZERO wraps). A false
// match marks s11 valid-in-regfile while a younger write is still pending, and
// forwarding_unit.sv:100-106 then falls through to 3'b000 = REGISTER FILE, which
// holds the committed auipc value -> off-by-imm, exactly the ld.so l_addr signature.
//
// My earlier 3 tests looped in ~10-16 instructions: rob_id CANNOT wrap in that span,
// so the mechanism was never exercised. This loop body is >32 instructions so rob_id
// wraps between the auipc/addi pair and the consumer of s11.
//
// x18 stage  x19 iters  x20 mismatches  x21 first bad  x23 reference
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x23, 0
        li      x24, 4000
        la      x30, pool
        li      x9,  7
        li      x10, 1000003
        li      x18, 2

loop:
        // exact ld.so pair; s11 written twice (auipc then addi)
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
        // consumer of s11 AFTER rob_id has wrapped
        sd      x27, 16(x30)
        ld      x25, 16(x30)
        bnez    x19, cmp
        mv      x23, x25
        j       next
cmp:    bne     x25, x23, bad
next:   addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall
bad:    addi    x20, x20, 1
        bnez    x21, skipc
        mv      x21, x25
skipc:  addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 98
        ecall
        .section .data
        .align  6
pool:   .dword 0x1122334455667788
        .dword 0
        .dword 0
        .dword 0
