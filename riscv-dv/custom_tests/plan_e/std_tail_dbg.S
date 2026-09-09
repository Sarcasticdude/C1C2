# std_tail_dbg — single-length diagnostic. Copy 22 bytes into a fresh write-miss
# cacheline with trailing sh, evict to DRAM, refill, CAPTURE the read-back bytes
# at offsets 20,21,22,23 into saved regs s4..s7 so we can see exactly what landed.
# If the silicon "last-2-bytes-duplicated" bug were RTL, byte@22 (guard) would
# equal byte@20 and byte@23 would equal byte@21.
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret
main:
    li   gp, 0
    li   s0, 0x80100000
    li   t1, 0
    li   t2, 64
sf:
    bge  t1, t2, sfd
    add  t3, s0, t1
    addi t4, t1, 0xA0
    sb   t4, 0(t3)
    addi t1, t1, 1
    j    sf
sfd:
    li   s1, 0x80150000        # fresh dest line
    # guard 0xEE at offsets 22..37
    li   t6, 0xEE
    li   t1, 22
    li   t2, 38
g:
    bge  t1, t2, gd
    add  t3, s1, t1
    sb   t6, 0(t3)
    addi t1, t1, 1
    j    g
gd:
    fence rw, rw
    # evict guard line to DRAM
    li   t5, 0x55
    li   t3, 0x80151000
    sb   t5, 0(t3)
    li   t3, 0x80152000
    sb   t5, 0(t3)
    li   t3, 0x80153000
    sb   t5, 0(t3)
    fence rw, rw
    # copy 20 bytes by sb, then a final sh (bytes 20,21) — write MISS line
    li   t1, 0
    li   t2, 20
cb:
    bge  t1, t2, cbd
    add  t3, s0, t1
    add  t4, s1, t1
    lb   t6, 0(t3)
    sb   t6, 0(t4)
    addi t1, t1, 1
    j    cb
cbd:
    add  t3, s0, t1
    add  t4, s1, t1
    lh   t6, 0(t3)
    sh   t6, 0(t4)            # tail halfword at offset 20,21
    fence rw, rw
    # evict data line
    li   t5, 0xAA
    li   t3, 0x80151000
    sb   t5, 0(t3)
    li   t3, 0x80152000
    sb   t5, 0(t3)
    li   t3, 0x80153000
    sb   t5, 0(t3)
    li   t3, 0x80154000
    sb   t5, 0(t3)
    fence rw, rw
    # read back bytes 20,21,22,23 from DRAM into s4..s7
    li   t4, 0x80150014        # s1+20
    lbu  s4, 0(t4)             # expect 0xB4 (0xA0+20)
    lbu  s5, 1(t4)             # expect 0xB5 (0xA0+21)
    lbu  s6, 2(t4)             # expect 0xEE (guard) ; tail-dup => 0xB4
    lbu  s7, 3(t4)             # expect 0xEE (guard) ; tail-dup => 0xB5
    li   gp, 1
done:
    ecall
.align 2
mtvec_handler:
    j    mtvec_handler
