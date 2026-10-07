// robgap_age.S -- gap 3: NO AGE ARBITRATION between concurrent exceptions.
//
// BOOM v4 rob.scala:670
//   val lxcpt_older = IsOlder(io.lxcpt.bits.uop.rob_idx, io.csr_replay.bits.uop.rob_idx, rob_head_idx)
//   -> when two exceptions are in flight, BOOM explicitly keeps the OLDER one.
// Concordia-2: no IsOlder anywhere; the LSU exception path just stamps, and dfault_fire
//   holds for ~10 cycles (data_path.sv:3891 pf_q), so a YOUNGER fault raised inside that
//   window can overwrite the older one's stamp.
//
// RISC-V requires the trap to be reported for the OLDEST excepting instruction in program
// order. Here the LOAD is older than the STORE and they fault on DIFFERENT pages, so
// cause and mtval independently identify which one won:
//     lb -> cause 13 (load page fault),      mtval 0x40000000
//     sb -> cause 15 (store/AMO page fault), mtval 0x40001000
// Reporting 15 / 0x40001000 means the younger exception displaced the older one.
//
// x18 stage x19 iters x20 WRONG-CAUSE x21 first bad cause x22 WRONG-MTVAL x23 faults
// x25 first bad mtval x26 cause13 count x17 cause15 count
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
        li      x26, 0
        li      x17, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF
        addi    t1, t0, 16              // L2[2] identity; L2[1] (0x40000000) left ZERO
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x28, 0x40000000         // LOAD target  -> cause 13
        li      x30, 0x40001000         // STORE target -> cause 15 (different page)
        la      x29, fault_load
        li      x24, 2000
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
fault_load:
        lb      x5, 0(x28)              // OLDER fault: load page fault, mtval 0x40000000
        sb      x0, 0(x30)              // YOUNGER fault: store page fault, mtval 0x40001000
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

m_handler:
        addi    x23, x23, 1
        csrr    t0, mcause
        csrr    t1, mtval
        li      t2, 13
        bne     t0, t2, mh_notload
        addi    x26, x26, 1             // correctly reported the OLDER load
        j       mh_mt
mh_notload:
        li      t2, 15
        bne     t0, t2, mh_mt
        addi    x17, x17, 1             // reported the YOUNGER store  <-- violation
        addi    x20, x20, 1
        bnez    x21, mh_mt
        mv      x21, t0
mh_mt:
        li      t2, 0x40000000
        beq     t1, t2, mh_done         // mtval names the load's page: OK
        addi    x22, x22, 1
        bnez    x25, mh_done
        mv      x25, t1
mh_done:
        addi    t0, x29, 8              // resume past BOTH the lb and the sb
        csrw    mepc, t0
        mret
