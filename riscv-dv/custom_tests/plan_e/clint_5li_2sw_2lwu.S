# 5 li + 2 sw + 2 lwu — bisect against the failing mtimecmp_test which had
# 5 li + 2 sw + 3 lwu and hung.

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
    li      t0, 0x2001BFF8
    li      t1, 0x2001BFFC
    li      t2, 0x20014000
    li      t3, 0x20014004
    li      t4, -1
    sw      t4, 0(t2)
    sw      t4, 0(t3)
    lwu     a0, 0(t1)
    lwu     a1, 0(t0)
    li      gp, 1
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
