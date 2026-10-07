// auipc_pf.S — the EXACT ld.so sequence with the fault in the EXACT position.
//
// ld.so _dl_start / elf_machine_load_address:
//   1660c: auipc s11,0xfffea      s11 = B + 0x60C
//   16610: addi  s11,s11,-1548    s11 = B              <- write LOST on silicon
//   16614: sb    a3,-538(s6)      FIRST write to .data page 0x2a000 -> STORE PAGE FAULT
//   16618: sd    s11,-1360(s6)    stores the surviving auipc value = B + 0x60C
//
// So the faulting store is exactly ONE instruction after the addi, which puts the addi at
// rob_head when pf_now asserts. data_path.sv:7638 then forces .rob_id_mem to rob_head, rob.sv
// stamps .exception on the addi, and rob.sv:829 commit_reg = reg_write & ~exception discards
// its write. s11 keeps the auipc value -> off by EXACTLY the addi immediate (0x60C).
//
// This test reproduces that adjacency verbatim: same encodings, faulting store as the NEXT
// instruction. Golden value computed once with a wide gap (no fault window) for comparison.
// x18 stage  x19 iters  x20 mismatches  x21 first bad  x22 expected  x23 faults  x25 delta
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x25, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        // Sv39: L2[2] identity 1GiB (S-accessible). L2[1] left ZERO -> VA 0x40000000 FAULTS.
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF
        addi    t1, t0, 16
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 2
        li      x28, 0x40000000         // UNMAPPED -> store page fault, like ld.so's first .data write
        li      x24, 3000
        // ---- GOLDEN: same pair, wide gap, no fault anywhere near it ----
1:      auipc   x26, 0xfffea
        nop
        nop
        nop
        nop
        addi    x26, x26, -1548         // x26 = golden(pc@1)
        // enter S-mode
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 131072
        csrc    mstatus, t1
        la      t0, sloop
        csrw    mepc, t0
        li      x18, 3
        mret

sloop:
        li      x18, 4
loop:
        // ======== the ld.so pair, verbatim encodings ========
2:      auipc   x27, 0xfffea
        addi    x27, x27, -1548
        // ======== the fault in the EXACT ld.so position: NEXT instruction ========
        sb      x0, 0(x28)              // store page fault; addi is at rob_head right now
        // handler skips the store and returns here
        // expected = golden + (pc@2 - pc@1)
        addi    x26, x26, 0             // (keep x26 live)
        add     x22, x26, x0
        li      t2, 80
        add     x22, x22, t2
        bne     x27, x22, bad
next:   addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall
bad:    addi    x20, x20, 1
        bnez    x21, skipc
        mv      x21, x27
        sub     x25, x27, x22           // delta: 0x60C == the addi immediate == write lost
skipc:  addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 98
        ecall

m_handler:
        addi    x23, x23, 1             // count faults
        // LINUX-LIKE: install the missing mapping and return to mepc UNCHANGED, so the
        // faulting instruction RE-EXECUTES. If the corruption survives this, it is real;
        // if it vanishes, the mepc+=4 variant was reproducing a handler artifact.
        li      t0, 0x80100000
        li      t2, 0x200000EF          // PPN=0x80000 -> PA 0x80000000 (real DRAM); PPN=0 would fault again
        addi    t1, t0, 8               // L2[1]
        sd      t2, 0(t1)
        sfence.vma
        mret

        .section .data
        .align  6
pool:   .dword 0
