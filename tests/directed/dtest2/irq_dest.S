// irq_dest.S -- interrupt DESTINATION when an M-target and an S-target interrupt are valid together.
// SSI is NOT delegated (taken in M), SEI is delegated (taken in S). In S-mode with SIE=1 both are
// valid; the M-target one must win: trap to M (mtvec), mcause = 0x8000000000000001.
// csr_file.sv trap_to_s_mode ORs g_s_*_S without masking M-target interrupts, so a trap can go to
// S (stvec) with the M interrupt's cause. PASS: x20 = 0 at the ecall.
        .option norvc
        .section .text
        .globl _start
_start:
        li      x20, 0xbad
        li      x21, 0
        la      t0, m_handler
        csrw    mtvec, t0
        la      t0, s_handler
        csrw    stvec, t0
        csrw    scause, zero            // any S-mode trap leaves scause != 0
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        li      t0, (1<<9)              // mideleg: SEI only
        csrw    mideleg, t0
        li      t0, (1<<1)|(1<<9)       // mie: SSIE | SEIE
        csrw    mie, t0
        li      t0, (1<<1)|(1<<9)       // mip: SSIP | SEIP (software-writable from M)
        csrs    mip, t0
        li      t0, (3<<11)|(1<<3)      // MPP=0, MIE=0
        csrc    mstatus, t0
        li      t0, (1<<11)|(1<<1)      // MPP=S, SIE=1
        csrs    mstatus, t0
        la      t0, s_code
        csrw    mepc, t0
        mret
s_code:
        nop
        nop
        nop
        nop
        j       s_code
m_handler:
        csrr    x21, mcause
        li      t0, 0x8000000000000001
        bne     x21, t0, 1f
        csrr    x22, scause
        li      x20, 3                  // FAIL: an S-mode trap came first (misdelivered, then re-taken in M)
        bnez    x22, 1f
        li      x20, 0                  // PASS: the undelegated SSI was taken in M, nothing went to S
1:      j       done
s_handler:
        csrr    x21, scause
        li      x20, 2                  // FAIL: delivered to S
done:   li      t1, 64                  // let x20/x21 retire: the TB stops at the ecall in MEM
2:      addi    t1, t1, -1
        bnez    t1, 2b
        ecall
