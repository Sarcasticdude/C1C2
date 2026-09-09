# ZICCLSM misaligned-cacheable STORE behavior. Preset two aligned words, then do a
# misaligned SW, then read back the aligned words to see WHERE the store landed.
# Correct HW would write bytes across the boundary; a broken (aligned-down) HW writes
# to (addr & ~3) corrupting the wrong word. gp=1 => correct; gp=3 => aligned-down/corrupt.
# x26=word@0x80004000  x27=word@0x80004004
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   gp, 0xBAD
    li   a0, 0x80004000
    li   t1, 0xAAAAAAAA
    sw   t1, 0(a0)               # word@0x80004000 = 0xAAAAAAAA
    li   t1, 0xBBBBBBBB
    sw   t1, 4(a0)               # word@0x80004004 = 0xBBBBBBBB
    fence
    # misaligned SW of 0x11223344 at 0x80004002 (spans the two words)
    li   t2, 0x11223344
    sw   t2, 2(a0)               # correct: bytes at 2,3,4,5 => word0=0x3344AAAA, word1=0xBBBB1122
    fence
    lw   x26, 0(a0)              # read back aligned word0
    lw   x27, 4(a0)             # read back aligned word1
    # correct result:
    li   t3, 0x3344AAAA
    li   t4, 0xBBBB1122
    bne  x26, t3, wrong
    bne  x27, t4, wrong
    li   gp, 1
1:  j 1b
wrong:
    li   gp, 3
2:  j 2b
.align 2
mtvec_handler:
    csrr x28, mcause
    csrr x29, mtval
    li   gp, 2                   # trapped (would be ZICCLSM=0 behavior)
3:  j 3b
