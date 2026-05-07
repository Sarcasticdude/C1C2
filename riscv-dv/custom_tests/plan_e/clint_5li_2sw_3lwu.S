# 5 li + 2 sw + 3 lwu — direct repro of mtimecmp_test prefix that hung.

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
    li      t0, 0x2001BFF8          # MTIME lo
    li      t1, 0x2001BFFC          # MTIME hi
    li      t2, 0x20014000          # MTIMECMP lo
    li      t3, 0x20014004          # MTIMECMP hi
    li      t4, -1
    sw      t4, 0(t2)
    sw      t4, 0(t3)
    lwu     t5, 0(t1)               # hi
    lwu     t4, 0(t0)               # lo (REUSES t4 for snapshot — RAW hazard)
    lwu     t6, 0(t1)               # hi (re-read for carry)
    li      gp, 1
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
