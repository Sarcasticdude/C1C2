// pmp_tor_bare.S - isolate PMP TOR from the MMU. satp=0 (bare), so PA==VA and
// translation is never involved. M sets a TOR region over DRAM, mrets to S, and
// S just runs. If this faults, PMP TOR enforcement itself is broken.
//   ARM_TOR   : entry1 = TOR [0x80000000,0x88000000) RWX
//   ARM_NAPOT : the all-space NAPOT entry that previously passed (control)
// x18=5 reached S   x19=0xA11   x20=mcause x21=mtval x22=mepc  x23=trap count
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
        la      t0, m_handler
        csrw    mtvec, t0
#ifdef ARM_TOR
        li      t0, 0x20000000          // 0x80000000>>2  (lower bound)
        csrw    pmpaddr0, t0
        li      t0, 0x22000000          // 0x88000000>>2  (upper bound)
        csrw    pmpaddr1, t0
        li      t0, 0x0F00              // cfg0=OFF, cfg1=TOR|RWX
        csrw    pmpcfg0, t0
#else
        li      t0, -1                  // control: all-space NAPOT (known good)
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
#endif
        csrw    satp, zero              // BARE: no translation at all
        sfence.vma
        li      x18, 3
        la      t0, s_target
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP=S
        csrs    mstatus, t1
        li      x18, 4
        mret
s_target:
        li      x19, 0xA11
        li      x18, 5
        j       endspin
m_handler:
        addi    x23, x23, 1
        csrr    x20, mcause
        csrr    x21, mtval
        csrr    x22, mepc
        j       endspin
endspin:
        j       endspin
