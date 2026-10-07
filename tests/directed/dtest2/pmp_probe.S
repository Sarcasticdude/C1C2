// pmp_probe.S - what does the hardware ACTUALLY store in the PMP CSRs?
// No MMU, no privilege change. Write, read back, park.
// x18=pmpaddr0 x19=pmpaddr1 x20=pmpcfg0 x21=pmpaddr0 after -1  x22=pmpcfg0 after 0x1F
        .option norvc
        .section .text
        .globl _start
_start:
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        csrr    x18, pmpaddr0
        csrr    x19, pmpaddr1
        csrr    x20, pmpcfg0
        // now the all-ones NAPOT form that DID work
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0
        csrr    x21, pmpaddr0
        csrr    x22, pmpcfg0
spin:   j       spin
