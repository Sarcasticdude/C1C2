// robgap_livelock.S -- the ROB gap as a HANG, not just a wrong value.
//
// robgap_age2.S phase B never advanced: 6934 faults, loop counter still 0. Reason: the
// faulting store is the FIRST instruction of the loop body, so the instruction sitting at
// rob_head when it faults is the PREVIOUS iteration's `addi x19,x19,1`. The head-forcing
// (data_path.sv:7710) stamps .exception on that addi, and rob.sv:847
//   commit_reg = rob_entries[head].reg_write & ~rob_entries[head].exception;
// discards the increment. The counter never advances -> the loop never terminates.
//
// This isolates that single loop so the [SUPPRESS] victim print is not consumed by an
// earlier phase. Expected on baseline: x19 stays 0, x17 climbs without bound, stage stays 4.
// Expected with DFAULT_ATTRIB_FIX: x19 == x24, stage == 99.
//
// x17 faults  x18 stage  x19 iters (THE COUNTER)  x24 limit
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x17, 0
        li      x19, 0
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
        li      x28, 0x40000000
        li      x30, 0x40001000
        li      x24, 500
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048
        csrs    mstatus, t1
        li      t1, 0x120000
        csrc    mstatus, t1
        la      t0, sloop
        csrw    mepc, t0
        li      x18, 3
        mret

sloop:
        li      x18, 4
        la      x29, cont
loop:
        sb      x0, 0(x30)              // faults FIRST -> head is the previous `addi x19`
        lb      x9, 0(x28)
cont:
        addi    x19, x19, 1             // THE COUNTER -- destroyed on baseline
        blt     x19, x24, loop
        li      x18, 99
        ecall

m_handler:
        addi    x17, x17, 1
        csrw    mepc, x29
        mret
