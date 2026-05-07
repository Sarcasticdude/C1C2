# sw, sw, lwu — bisect: 2 stores then a load.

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
    li      t0, 0x20014000
    li      t1, 0x20014004
    li      t2, 0x2001BFF8
    li      t3, -1
    sw      t3, 0(t0)               # store 1 to MTIMECMP_LO
    sw      t3, 0(t1)               # store 2 to MTIMECMP_HI
    lwu     a0, 0(t2)               # load MTIME
    li      gp, 1
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
