# Two consecutive MMIO reads to bisect the hang.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      t0, 0x2001BFF8          # MTIME low
    li      t1, 0x2001BFFC          # MTIME high
    lwu     a0, 0(t0)               # read 1: lo
    lwu     a1, 0(t1)               # read 2: hi
    li      gp, 1
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
