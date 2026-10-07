// mret_misalign4.S -- does an MRET/SRET at a 2-mod-4 address redirect to the wrong PC?
//
// Found via CVA6's issues/xret-mprv-clear-rv64.S. There the sequence was
//   80000106: csrw mepc,t0      (t0 = 0x8000010e)
//   8000010a: mret              <- 4-byte insn at a 2-mod-4 address
//   8000010e: ecall             <- where mret must land
// and Concordia trapped with cause=2 (illegal instruction) at epc=0x8000010c, i.e. mret+2 --
// NOT an instruction boundary. The redirect appears to land 2 bytes short of mepc.
//
// 2-mod-4 placement of a 4-byte instruction is entirely legal in RVC code, and the kernel's trap
// return can sit at such an address, so this would be a real Linux hazard.
//
// This test places MRET at a KNOWN 2-mod-4 address using a 2-byte c.nop, and again at a
// 4-mod-4 address as the control. Each returns to a target that records its own arrival.
//
// CORRECTED 2026-09-25: the first version set MPP=M only ONCE. Per spec `mret` sets MPP to U on
// return, so the SECOND mret dropped to U-mode where PMP (no entries configured) correctly denies
// every fetch -- MMU_DBG showed PMA=0 PMP=1 and mstatus.MPP=0. That confounded alignment with a
// privilege change. Now: PMP explicitly permits all of DRAM, and MPP=M is re-armed before EACH
// mret, so the ONLY variable between the control and the test is the mret's 4-byte alignment.
//
// x18 stage  x20 ERRORS  x21 arrived-from-misaligned-mret  x22 arrived-from-aligned-mret
// x23 unexpected-trap count  x24 first unexpected mcause  x25 first unexpected mepc
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x24, 0
        li      x25, 0
        la      t0, m_handler
        csrw    mtvec, t0
        // PMP entry 0: NAPOT covering the whole address space, X+W+R -> never the variable
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F                // A=NAPOT(3)<<3 | XWR(7)
        csrw    pmpcfg0, t0
        li      t1, 6144                // MPP = M so mret stays in M
        csrs    mstatus, t1

// ---------- control: MRET at a 4-mod-4 address ----------
        .balign 4
        la      t0, tgt_aligned
        csrw    mepc, t0
        li      x18, 2
        .balign 4                       // <-- mret is 4-byte aligned here
aligned_mret:
        mret
        .balign 4
tgt_aligned:
        li      x22, 1                  // arrived correctly from the aligned mret

// ---------- the case under test: MRET at a 2-mod-4 address ----------
        li      t1, 6144                // RE-ARM MPP = M (the previous mret cleared it to U)
        csrs    mstatus, t1
        la      t0, tgt_misaligned
        csrw    mepc, t0
        li      x18, 3
        .balign 4
        .option rvc
        c.nop                           // 2 bytes -> pushes the mret to 2-mod-4
        .option norvc
misaligned_mret:
        mret                            // <-- 4-byte insn at a 2-mod-4 address
        .balign 4
tgt_misaligned:
        li      x21, 1                  // arrived correctly from the misaligned mret
        li      x18, 99
        ecall

m_handler:
        addi    x23, x23, 1
        csrr    t0, mcause
        csrr    t1, mepc
        bnez    x24, mh_skip
        mv      x24, t0
        mv      x25, t1
mh_skip:
        li      x20, 1                  // ANY trap here is an error
        li      x18, 98
        ecall
