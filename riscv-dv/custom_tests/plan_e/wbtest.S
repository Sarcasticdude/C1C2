# Minimal store->dirty-evict->refill-load correctness test (1 iteration).
# Store a known value, force eviction (dirty writeback), reload (refill from DDR).
# Leave readback in a0 (reg-file, DM-readable). a0==0xCAFEBABE => OK; else => writeback/refill CORRUPT.
.section .text
.globl _start
_start:
    la t0, mtvec_handler
    csrw mtvec, t0
    li t0, 0x1800
    csrw mstatus, t0
    la t0, main
    csrw mepc, t0
    mret
main:
    li s2, 0x80100000          # TGT line
    li t0, 0xCAFEBABE
    sw t0, 0(s2)               # store known value (dirties TGT)
    # force eviction of TGT's set: 6 stores to same-set lines (4KB stride), dirty
    li t4, 0x80108000
    li t3, 0x1000
    li t2, 6
ev:
    sd t2, 0(t4)
    add t4, t4, t3
    addi t2, t2, -1
    bnez t2, ev
    lw a0, 0(s2)               # refill-load: read TGT back from DDR
    li a1, 0xCAFEBABE          # expected (in a1 for easy compare via DM)
    li gp, 1                   # mark reached (gp=1 means completed)
done:
    ebreak
    j done
.align 2
mtvec_handler:
    li gp, 9                   # gp=9 => trapped (fault)
    j mtvec_handler
