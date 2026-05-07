# Three reads (hi/lo/hi) — replicate the structure of clint_mtime_test.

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
    lwu     t3, 0(t1)               # hi1
    lwu     t2, 0(t0)               # lo
    lwu     t4, 0(t1)               # hi2 (re-read)
    li      gp, 1
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
