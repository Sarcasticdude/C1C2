# cdc_stress_rw — CDC data-integrity hammer for the Y2 axi_cdc (core_clk<->mig_clk).
#
# Goal: keep ALL FIVE axi_cdc gray-FIFOs (AW/W/AR/B/R) continuously busy with
# back-to-back DRAM traffic that crosses the clock-domain boundary, then verify
# EVERY value read back == value written. A functional CDC bug (dropped /
# duplicated / reordered beat, gray-pointer glitch, full/empty miscount, data-word
# corruption under full FIFO) appears as a data mismatch -> gp stays 0.
#
# Strategy:
#  - Region = 256 cache lines (32 bytes each) at 0x80100000 = 8 KB, far bigger than
#    the L2 so reads/writes constantly miss -> constant line-fill (AR/R) + writeback
#    (AW/W/B) traffic to DRAM across the CDC.
#  - PASS 1: streaming write of a position-dependent pattern v(i) = base ^ (i*GOLDEN)
#    over all 2048 doublewords, ascending (fills the cache, evicts older lines ->
#    writeback bursts).
#  - PASS 2: streaming read-verify ascending — each must equal v(i). This races a
#    fresh fill (AR/R) against the trailing writebacks of PASS 1 still draining
#    through the CDC.
#  - PASS 3: interleaved read-modify-write — for each dword: ld, xor with a key,
#    sd back (mixes AR/R and AW/W/B on the SAME lines, maximal concurrent FIFO
#    occupancy), strided to thrash lines.
#  - PASS 4: read-verify the RMW result. Any single corrupted beat anywhere in the
#    CDC across 4 passes over 2048 dwords (each touched >=4x) fails the compare.
#
# value pattern uses a 64-bit golden-ratio multiplier so high and low words both
# vary per element (catches a high-word-only or low-word-only drop, and any
# index<->data reorder).

.equ  REGION_BASE, 0x80100000
.equ  NDWORDS,     2048           # 2048 * 8 = 16 KB region (256 lines)
.equ  RMW_KEY,     0x5a5aa5a5     # xor key for PASS 3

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

# value(i) in a register: v = (i * GOLDEN) ^ SALT, 64-bit.
# GOLDEN = 0x9E3779B97F4A7C15 (64-bit golden ratio), SALT = 0xA5A5A5A5A5A5A5A5.
# Computed inline; clobbers a4,a5,a6.
#   in: a3 = i ; out: a2 = value(i)
.macro GEN_VALUE
    li      a4, 0x9E3779B9          # GOLDEN high
    slli    a4, a4, 32
    li      a5, 0x7F4A7C15          # GOLDEN low
    add     a4, a4, a5              # a4 = GOLDEN (64-bit)
    mul     a2, a3, a4              # a2 = i * GOLDEN (low 64 bits)
    li      a6, 0xA5A5A5A5
    slli    a5, a6, 32
    or      a6, a6, a5              # a6 = 0xA5A5A5A5A5A5A5A5
    xor     a2, a2, a6              # a2 = value(i)
.endm

main:
    # ===================== PASS 1: streaming WRITE ascending =====================
    li      s0, REGION_BASE
    li      s1, NDWORDS
    li      a3, 0                   # i = 0
p1_w:
    GEN_VALUE                       # a2 = value(i)
    slli    t3, a3, 3
    add     t4, s0, t3
    sd      a2, 0(t4)
    addi    a3, a3, 1
    blt     a3, s1, p1_w

    # ===================== PASS 2: streaming READ-VERIFY ascending ===============
    li      a3, 0
p2_v:
    GEN_VALUE                       # expected value(i) -> a2
    slli    t3, a3, 3
    add     t4, s0, t3
    ld      t5, 0(t4)
    bne     t5, a2, fail
    addi    a3, a3, 1
    blt     a3, s1, p2_v

    # ===================== PASS 3: interleaved READ-MODIFY-WRITE =================
    # Stride by 7 dwords (coprime to 2048) to thrash lines while covering all i once.
    # idx = (k*7) & (NDWORDS-1). RMW: new = old ^ KEY (full 64-bit key).
    li      a7, RMW_KEY
    slli    t0, a7, 32
    or      a7, a7, t0              # a7 = 0x5a5aa5a55a5aa5a5
    li      t1, NDWORDS
    addi    t1, t1, -1              # mask = NDWORDS-1
    li      t2, 0                   # k = 0
    li      s2, NDWORDS
p3_rmw:
    li      t6, 7
    mul     a3, t2, t6
    and     a3, a3, t1             # idx = (k*7) & mask
    slli    t3, a3, 3
    add     t4, s0, t3
    ld      a2, 0(t4)              # old
    xor     a2, a2, a7             # new = old ^ KEY
    sd      a2, 0(t4)              # write back
    addi    t2, t2, 1
    blt     t2, s2, p3_rmw

    # ===================== PASS 4: READ-VERIFY RMW result ascending =============
    # expected(i) = value(i) ^ KEY  (each i touched exactly once in PASS 3)
    li      a3, 0
p4_v:
    GEN_VALUE                       # value(i) -> a2
    xor     a2, a2, a7             # expected = value(i) ^ KEY
    slli    t3, a3, 3
    add     t4, s0, t3
    ld      t5, 0(t4)
    bne     t5, a2, fail
    addi    a3, a3, 1
    blt     a3, s1, p4_v

    # all 4 passes clean -> PASS
    li      gp, 1
    j       done
fail:
    li      gp, 0                   # explicit fail (also: gp left 0)
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
