// auipc_umode.S — the ld.so auipc/addi pair in U-MODE with Sv39 PAGING ON.
// Every previous auipc test (6 of them, incl. 2.6M silicon iterations) ran bare-metal
// M-MODE with translation OFF. The real failure is U-mode under Sv39 during ld.so
// bootstrap, and translation changes ITLB-miss/walk stalls -> ROB occupancy -> the
// forwarding/RST conditions the corruption depends on. mret_window.S, the only test
// today that reproduced anything, was also the only one with Sv39 + a privilege change.
//
// Value under test CHANGES every iteration (x19 folded in), so a STALE read of s11 is
// detectable -- the flaw that made auipc_board.S's 2.6M clean iterations meaningless.
//
// Halt over JTAG and read:  s3(x19)=iters  s4(x20)=MISMATCHES  s5(x21)=bad  s6(x22)=expected
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        la      t0, m_trap
        csrw    mtvec, t0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        // ---- PMP: TOR over DRAM (PMP_G=3 -> NAPOT unusable) ----
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        // ---- Sv39: L2[2] = 1GiB identity megapage, U-accessible (0xEF = V R W X U A D) ----
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000FF
        addi    t1, t0, 16              // L2[2] -> VA 0x80000000
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 2
        // ---- golden base: same pair but with a WIDE gap (no forward pressure) ----
1:      auipc   x28, 0xfffea
        nop
        nop
        nop
        nop
        addi    x28, x28, -1548
        // ---- enter U-MODE (MPP=0) at uloop ----
        li      t1, 6144                // clear MPP[12:11]
        csrc    mstatus, t1
        li      t1, 131072              // clear MPRV
        csrc    mstatus, t1
        la      x30, pool
        li      x11, 0
        li      x12, 0
        li      x13, 0
        li      x14, 0
        li      x15, 0
        li      x16, 0
        li      x18, 3
        la      t0, uloop
        csrw    mepc, t0
        mret

uloop:
        li      x18, 4                  // running in U-mode, paging on
loop:
        // ---- the exact ld.so pair, back-to-back ----
2:      auipc   x27, 0xfffea
        addi    x27, x27, -1548
        add     x27, x27, x19           // iteration-unique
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
        add     x26, x28, x19
        addi    x26, x26, 100
        sd      x27, 16(x30)
        ld      x25, 16(x30)
        beq     x25, x26, next
        addi    x20, x20, 1
        bnez    x21, next
        mv      x21, x25
        mv      x22, x26
next:   addi    x19, x19, 1
        li      x17, 3000
        blt     x19, x17, loop
        li      x18, 99
        ecall

m_trap:
        // record the trap and stop: x23=mcause x24=mepc x18=90
        csrr    x23, mcause
        csrr    x24, mepc
        li      x18, 90
        ecall

        .section .data
        .align  6
pool:   .dword 0
        .dword 0
        .dword 0
        .dword 0
