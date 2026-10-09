# L1: functional basics with the load queue: back-to-back independent loads, dependent
# use right after a load, WAR / RAW through memory, a load feeding a store's address
# and data, an MMIO load and an AMO behind queued loads, and a misses burst.
#include "common.h"
    .section .text.init
    .globl _start
_start:
    li   s4, 0
    FILL BUF, 8, 64
    FILL MISSBUF, 4096, 8

    li   s5, BUF
    # back-to-back independent loads (queue fills: 8 loads, depth 4)
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    ld   a2, 16(s5)
    ld   a3, 24(s5)
    ld   a4, 32(s5)
    ld   a5, 40(s5)
    ld   a6, 48(s5)
    ld   a7, 56(s5)
    EXPECT a0, 0
    EXPECT a1, 1
    EXPECT a2, 2
    EXPECT a3, 3
    EXPECT a4, 4
    EXPECT a5, 5
    EXPECT a6, 6
    EXPECT a7, 7

    # sub-word loads, all widths/signs, back to back (same dword 9: SEED ^ 9*K)
    lb   a0, 72(s5)
    lbu  a1, 73(s5)
    lh   a2, 74(s5)
    lhu  a3, 76(s5)
    lw   a4, 72(s5)
    lwu  a5, 76(s5)
    ld   a6, 72(s5)
    srai t0, a6, 0          # rebuild each from the dword and compare
    slli t1, a6, 56
    srai t1, t1, 56
    bne  a0, t1, 9f
    srli t1, a6, 8
    andi t1, t1, 0xff
    bne  a1, t1, 9f
    slli t1, a6, 32
    srai t1, t1, 48
    bne  a2, t1, 9f
    srli t1, a6, 32
    slli t1, t1, 48
    srli t1, t1, 48
    bne  a3, t1, 9f
    sext.w t1, a6
    bne  a4, t1, 9f
    srli t1, a6, 32
    bne  a5, t1, 9f
    j    10f
9:  addi s4, s4, 1
10:
    # dependent use immediately after the load (ROB scoreboard path)
    ld   a0, 8(s5)
    addi a1, a0, 1
    ld   a2, 16(s5)
    add  a3, a2, a1
    li   t0, SEED ^ 0x0101010101010101
    addi t0, t0, 1
    bne  a1, t0, 11f
    li   t1, SEED ^ (2 * 0x0101010101010101)
    add  t1, t1, t0
    bne  a3, t1, 11f
    j    12f
11: addi s4, s4, 1
12:
    # pointer chase: slot 20 holds &slot 21, slot 21 holds &slot 22, slot 22 holds 0x1234
    addi t0, s5, 168
    sd   t0, 160(s5)
    addi t0, s5, 176
    sd   t0, 168(s5)
    li   t0, 0x1234
    sd   t0, 176(s5)
    addi t1, s5, 160
    ld   t1, 0(t1)
    ld   t1, 0(t1)
    ld   t1, 0(t1)
    li   t0, 0x1234
    beq  t1, t0, 13f
    addi s4, s4, 1
13:
    # WAR: older load must see the OLD value even if a store to the same address follows at once
    li   t0, 0x1111
    sd   t0, 192(s5)
    ld   a0, 0(s5)          # unrelated queued loads in front
    ld   a1, 8(s5)
    ld   a2, 192(s5)        # must read 0x1111
    li   t1, 0x2222
    sd   t1, 192(s5)
    li   t0, 0x1111
    beq  a2, t0, 14f
    addi s4, s4, 1
14: ld   a3, 192(s5)        # RAW through memory: must read 0x2222
    li   t1, 0x2222
    beq  a3, t1, 15f
    addi s4, s4, 1
15:
    # load feeds a store's data and address
    ld   a0, 24(s5)
    addi t2, s5, 200
    sd   a0, 0(t2)
    ld   a1, 200(s5)
    EXPECT a1, 3
    addi t0, s5, 208
    sd   t0, 216(s5)
    ld   t1, 216(s5)
    li   t2, 0x77
    sd   t2, 0(t1)
    ld   t3, 208(s5)
    li   t2, 0x77
    beq  t3, t2, 16f
    addi s4, s4, 1
16:
    # MMIO load (uncached, blocking) right behind queued loads: mtime must be readable
    ld   a0, 0(s5)
    ld   a1, 8(s5)
    li   t0, CLINT_MTIME
    ld   a2, 0(t0)
    ld   a3, 0(t0)
    EXPECT a0, 0
    EXPECT a1, 1
    bgeu a3, a2, 17f
    addi s4, s4, 1
17:
    # AMO right behind queued loads
    li   t0, 5
    sd   t0, 232(s5)
    ld   a0, 16(s5)
    ld   a1, 24(s5)
    addi t1, s5, 232
    li   t2, 3
    amoadd.d a2, t2, (t1)
    ld   a3, 232(s5)
    EXPECT a0, 2
    EXPECT a1, 3
    li   t0, 5
    bne  a2, t0, 18f
    li   t0, 8
    bne  a3, t0, 18f
    j    19f
18: addi s4, s4, 1
19:
    # miss burst: 8 loads to one D$ set (evictions/refills), back to back
    li   s6, MISSBUF
    li   t6, 4096
    ld   a0, 0(s6)
    add  s6, s6, t6
    ld   a1, 0(s6)
    add  s6, s6, t6
    ld   a2, 0(s6)
    add  s6, s6, t6
    ld   a3, 0(s6)
    add  s6, s6, t6
    ld   a4, 0(s6)
    add  s6, s6, t6
    ld   a5, 0(s6)
    add  s6, s6, t6
    ld   a6, 0(s6)
    add  s6, s6, t6
    ld   a7, 0(s6)
    EXPECT a0, 0
    EXPECT a1, 1
    EXPECT a2, 2
    EXPECT a3, 3
    EXPECT a4, 4
    EXPECT a5, 5
    EXPECT a6, 6
    EXPECT a7, 7

    PASS_EXIT
