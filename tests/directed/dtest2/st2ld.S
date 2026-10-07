// st2ld.S - store -> load to the SAME address, with no forwarding path.
//
// The queueless LSU has NO store-to-load forwarding, so a load must obtain the
// value from the D-cache. If a store's cache write lands one cycle AFTER the LSU
// reports the store done, a following load to that address reads STALE data. This
// is the same validity-window class as the two LSU bugs already found, and it is
// the shape that builds ld.so's a4: l_info[]/d_ptr/l_addr are heap words written
// by ld.so and read back shortly after.
//
// Gap in my earlier stfwd_hash.S: it stored to one address and loaded a DIFFERENT
// one, so it never tested same-address store->load at all.
//
// Cases per iteration:
//   1  sd then ld, same address, back-to-back
//   2  sd then ld with 1 filler instruction
//   3  sd then ld with 3 fillers
//   4  sd (8B) then lw (4B) low half  -- partial-width read-back
//   5  pointer chain: store ptr, load ptr, dereference (the a4 pattern)
//
// x18 stage  x19 iters  x20 expected  x21 got  x22 mismatches  x23 which case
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

        li      a0, 0x81000000          // working area
        li      a1, 0x81200000          // pointer target area
        li      t3, 20000               // iterations
        li      a2, 0x1122334455667700  // pattern seed
        li      x18, 1
loop:
        addi    a2, a2, 1

        // --- case 1: back-to-back same address
        sd      a2, 0(a0)
        ld      t0, 0(a0)
        beq     t0, a2, c2
        addi    x22, x22, 1
        bnez    x20, c2
        mv      x20, a2
        mv      x21, t0
        li      x23, 1
c2:     // --- case 2: one filler between
        sd      a2, 8(a0)
        addi    t2, t2, 0
        ld      t0, 8(a0)
        beq     t0, a2, c3
        addi    x22, x22, 1
        bnez    x20, c3
        mv      x20, a2
        mv      x21, t0
        li      x23, 2
c3:     // --- case 3: three fillers
        sd      a2, 16(a0)
        addi    t2, t2, 0
        addi    t2, t2, 0
        addi    t2, t2, 0
        ld      t0, 16(a0)
        beq     t0, a2, c4
        addi    x22, x22, 1
        bnez    x20, c4
        mv      x20, a2
        mv      x21, t0
        li      x23, 3
c4:     // --- case 4: sd 8B then lw low 4B
        sd      a2, 24(a0)
        lw      t0, 24(a0)
        slli    t1, a2, 32
        srli    t1, t1, 32
        slli    t0, t0, 32
        srli    t0, t0, 32
        beq     t0, t1, c5
        addi    x22, x22, 1
        bnez    x20, c5
        mv      x20, t1
        mv      x21, t0
        li      x23, 4
c5:     // --- case 5: pointer chain (the a4 pattern): store ptr, load it, deref
        sd      a2, 0(a1)               // the value the pointer will reach
        sd      a1, 32(a0)              // store the POINTER into the struct
        ld      t1, 32(a0)              // load the pointer back
        ld      t0, 0(t1)               // dereference it
        beq     t0, a2, cdone
        addi    x22, x22, 1
        bnez    x20, cdone
        mv      x20, a2
        mv      x21, t0
        li      x23, 5
cdone:
        addi    a0, a0, 64              // next cache line each iteration
        li      t1, 0x81100000
        blt     a0, t1, nowrap
        li      a0, 0x81000000
nowrap:
        addi    x19, x19, 1
        addi    t3, t3, -1
        bnez    t3, loop
        li      x18, 7
spin:   j       spin
