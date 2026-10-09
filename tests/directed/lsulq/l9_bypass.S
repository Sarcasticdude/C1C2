# L9: separate LQ/SQ (LSUDQ) without forwarding. Loads may pass older queued stores to other
# memory and must wait for an overlapping one (same 8-byte word, intersecting bytes).
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches
#include "common.h"
.macro CHECK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm
    .section .text.init
    .globl _start
_start:
    li   s4, 0
    FILL BUF, 8, 64
    li   s5, BUF
    # 1. store A, load B (other word): the load may bypass; values must be right
    li   t0, 0x1111
    sd   t0, 0(s5)
    ld   a0, 64(s5)
    ld   a1, 0(s5)
    EXPECT a0, 8
    CHECK a1, 0x1111
    # 2. byte store into a word, then a dword load of that word (overlap -> wait)
    li   t0, 0xAB
    sb   t0, 19(s5)                   # byte 3 of slot 2
    ld   a0, 16(s5)
    li   t5, (SEED ^ (2 * 0x0101010101010101)) & 0xFFFFFFFF00FFFFFF
    li   t6, 0xAB000000
    or   t5, t5, t6
    beq  a0, t5, 2f
    addi s4, s4, 1
2:  # 3. same word, disjoint bytes: sw upper half, lw lower half (may bypass)
    li   t0, 0x55667788
    sw   t0, 28(s5)                   # upper half of slot 3
    lwu  a0, 24(s5)                   # lower half: unchanged
    li   t5, (SEED ^ (3 * 0x0101010101010101)) & 0xFFFFFFFF
    beq  a0, t5, 3f
    addi s4, s4, 1
3:  lwu  a1, 28(s5)
    CHECK a1, 0x55667788
    # 4. two stores to one word, load in between and after
    li   t0, 0x10
    li   t1, 0x20
    sh   t0, 32(s5)
    lhu  a0, 32(s5)
    sh   t1, 32(s5)
    lhu  a1, 32(s5)
    CHECK a0, 0x10
    CHECK a1, 0x20
    # 5. loop: store slot i, load slot i-1 and slot i (just written) and an untouched slot
    li   t2, 8                        # i
    li   s6, 0x7000
4:  slli t3, t2, 3
    add  t3, t3, s5
    add  t4, s6, t2
    sd   t4, 0(t3)                    # slot i <- 0x7000+i
    ld   a0, -8(t3)                   # slot i-1 (written last iteration, or FILL for i=8)
    ld   a1, 0(t3)                    # slot i: must see this store
    ld   a2, 256(t3)                  # slot i+32: untouched, bypass candidate
    bne  a1, t4, 5f
    li   t5, 8
    beq  t2, t5, 6f
    addi t5, t4, -1
    bne  a0, t5, 5f
6:  addi t2, t2, 1
    li   t5, 24
    bltu t2, t5, 4b
    j    7f
5:  addi s4, s4, 1
    j    6b
7:  PASS_EXIT
