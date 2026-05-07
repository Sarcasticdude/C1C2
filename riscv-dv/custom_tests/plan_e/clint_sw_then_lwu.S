# sw to MMIO then lwu from MMIO — bisect store-then-load hang.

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
    li      t0, 0x20014000          # MTIMECMP lo
    li      t1, 0x2001BFF8          # MTIME lo
    li      t2, -1
    sw      t2, 0(t0)               # write
    lwu     a0, 0(t1)               # read mtime
    li      gp, 1
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
