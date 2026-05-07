# Simplest mtime test: one read, set gp, ecall.
# Used to bisect the hang seen after first successful MMIO read.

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
    lwu     a0, 0(t0)               # single read
    li      gp, 1                   # set pass marker regardless
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
