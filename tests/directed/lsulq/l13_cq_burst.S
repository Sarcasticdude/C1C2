# L13: store bursts longer than the store buffer (8 with LSUDQ_CQ), with D$ misses and dirty
# evictions, read back immediately and again at the end.
#  1) 24 stores into one D$ set (stride 4096: 24 lines through 4 ways), then a read-back loop
#  2) store slot i then load slot i and slot i-1 right away, 64 slots across 8 lines
#  3) 64 byte stores, then every byte read back with lbu, then the dwords with ld
#  4) 16 missing stores interleaved with loads of hot lines (loads bypass draining stores)
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches
#include "common.h"
.equ STRM,  0x80050000
.equ BYTES, 0x80060000
.equ CONF2, 0x80280000

    .section .text.init
    .globl _start
_start:
    li   s4, 0
    FILL BUF, 8, 64                # hot lines for part 4

    # 1) 24-store burst through one set, then read back
    FILL MISSBUF, 4096, 24
    li   t0, 0
    li   t1, MISSBUF
    li   t2, SEED
    li   t3, 0x0101010101010101
1:  mul  t4, t0, t3
    xor  t4, t4, t2
    ld   t6, 0(t1)
    beq  t6, t4, 2f
    addi s4, s4, 1
2:  addi t0, t0, 1
    li   t5, 4096
    add  t1, t1, t5
    li   t5, 24
    bltu t0, t5, 1b

    # 2) store slot i, load slot i and slot i-1 at once
    li   t0, 0
    li   t1, STRM
    li   t2, 0x5A00000000000000
3:  or   t4, t2, t0
    sd   t4, 0(t1)
    ld   t6, 0(t1)
    beq  t6, t4, 4f
    addi s4, s4, 1
4:  beqz t0, 5f
    ld   t6, -8(t1)
    addi t5, t4, -1
    beq  t6, t5, 5f
    addi s4, s4, 1
5:  addi t0, t0, 1
    addi t1, t1, 8
    li   t5, 64
    bltu t0, t5, 3b

    # 3) 64 byte stores, read back as bytes, then as dwords
    li   t0, 0
    li   t1, BYTES
6:  addi t4, t0, 1
    sb   t4, 0(t1)
    addi t0, t0, 1
    addi t1, t1, 1
    li   t5, 64
    bltu t0, t5, 6b
    li   t0, 0
    li   t1, BYTES
7:  lbu  t6, 0(t1)
    addi t4, t0, 1
    beq  t6, t4, 8f
    addi s4, s4, 1
8:  addi t0, t0, 1
    addi t1, t1, 1
    li   t5, 64
    bltu t0, t5, 7b
    li   t1, BYTES
    ld   t6, 0(t1)
    li   t5, 0x0807060504030201
    beq  t6, t5, 9f
    addi s4, s4, 1
9:  ld   t6, 56(t1)
    li   t5, 0x403F3E3D3C3B3A39
    beq  t6, t5, 10f
    addi s4, s4, 1
10:
    # 4) missing stores interleaved with hot loads
    li   t0, 0
    li   t1, CONF2
    li   s5, BUF
11: li   t4, 0x7700
    or   t4, t4, t0
    sd   t4, 0(t1)
    slli t2, t0, 3
    andi t2, t2, 0x1F8
    add  t2, t2, s5
    ld   t6, 0(t2)                 # BUF slot (t0 & 63): SEED ^ (t0 * K)
    li   t3, 0x0101010101010101
    andi t4, t0, 63
    mul  t4, t4, t3
    li   t3, SEED
    xor  t4, t4, t3
    beq  t6, t4, 12f
    addi s4, s4, 1
12: addi t0, t0, 1
    li   t5, 4096
    add  t1, t1, t5
    li   t5, 16
    bltu t0, t5, 11b
    li   t0, 0
    li   t1, CONF2
13: ld   t6, 0(t1)
    li   t4, 0x7700
    or   t4, t4, t0
    beq  t6, t4, 14f
    addi s4, s4, 1
14: addi t0, t0, 1
    li   t5, 4096
    add  t1, t1, t5
    li   t5, 16
    bltu t0, t5, 13b
    PASS_EXIT
