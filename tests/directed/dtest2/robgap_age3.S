// robgap_age3.S -- age2 with the phases SWAPPED (store-first runs FIRST) so the
// [SUPPRESS] victim print is not consumed by the load-first phase. robgap_age.S was void: mtval never once showed the
// SECOND page, so the two faults never coexisted and nothing was arbitrated.
//
// Fix: run BOTH orders. If each phase reports its OWN first instruction, in-order exception
// reporting holds. If either phase reports its SECOND instruction, the younger exception
// displaced the older -- the gap BOOM closes with
//   rob.scala:670  IsOlder(io.lxcpt.bits.uop.rob_idx, io.csr_replay.bits.uop.rob_idx, rob_head_idx)
// and which Concordia-2 has no equivalent of.
//
// The two faults use DIFFERENT pages, so mcause AND mtval independently name the winner,
// and the per-page tallies are the vacuity witness.
//
// x17 faults x18 stage x19 iters x20 A-reported-YOUNGER x21 B-reported-YOUNGER
// x22 mtval==0x40000000 seen  x23 mtval==0x40001000 seen  x26 phase
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x17, 0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x26, 0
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
        addi    t1, t0, 16
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x28, 0x40000000         // LOAD page
        li      x30, 0x40001000         // STORE page
        li      x24, 1000
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048
        csrs    mstatus, t1
        li      t1, 0x120000
        csrc    mstatus, t1
        la      t0, sloopB0
        csrw    mepc, t0
        li      x18, 3
        mret

// store-first phase FIRST
sloopB0:
        li      x18, 5
        li      x26, 1
        li      x19, 0
        la      x29, contB0
loopB0:
        sb      x0, 0(x30)
        lb      x9, 0(x28)
contB0:
        addi    x19, x19, 1
        blt     x19, x24, loopB0
        j       sloopA

// phase A: LOAD is older -> must report cause 13 / mtval 0x40000000
sloopA:
        li      x18, 4
        li      x26, 0
        la      x29, contA
loopA:
        lb      x9, 0(x28)
        sb      x0, 0(x30)
contA:
        addi    x19, x19, 1
        blt     x19, x24, loopA

        li      x18, 99
        ecall

m_handler:
        addi    x17, x17, 1
        csrr    t0, mcause
        csrr    t1, mtval
        li      t2, 0x40000000          // vacuity witness: which page was blamed
        bne     t1, t2, mh_w2
        addi    x22, x22, 1
        j       mh_c
mh_w2:  li      t2, 0x40001000
        bne     t1, t2, mh_c
        addi    x23, x23, 1
mh_c:
        bnez    x26, mh_pb
        li      t2, 15                  // phase A: 15 == the YOUNGER store won
        bne     t0, t2, mh_done
        addi    x20, x20, 1
        j       mh_done
mh_pb:  li      t2, 13                  // phase B: 13 == the YOUNGER load won
        bne     t0, t2, mh_done
        addi    x21, x21, 1
mh_done:
        csrw    mepc, x29               // resume past BOTH instructions
        mret
