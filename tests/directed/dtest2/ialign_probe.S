// ialign_probe.S -- with Zca supported, does a jalr to a 2-mod-4 target raise
// instruction-address-misaligned (cause 0) or not?
// This decides whether IALIGN fix 1 (inst_addr_malign_mem gated by ~misa.C, making cause 0
// unreachable) matches the reference. ACT ExceptionsSm-00 EXPECTS cause 0 and Concordia now
// gives cause 1, so the reference and the fix may disagree.
// x18 stage  x20 traps  x21 first mcause  x22 first mtval  x23 misa
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0xff
        li      x22, 0
        csrr    x23, misa
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0

        li      x18, 2
        la      t1, tgt                 // an aligned, valid target
        addi    t1, t1, 2               // ... offset by 2 -> a 2-mod-4 address
        jalr    x0, 0(t1)               // legal with IALIGN=16; cause 0 with IALIGN=32
        li      x18, 90                 // reached only if no trap and it fell through
        ecall

        .balign 4
tgt:
        nop
        nop
        li      x18, 99
        ecall

        .balign 4
m_handler:
        addi    x20, x20, 1
        li      t2, 0xff
        bne     x21, t2, mh_skip
        csrr    x21, mcause
        csrr    x22, mtval
mh_skip:
        li      x18, 98
        ecall
