# cdc_hiword_evict — real-MIG + Y2 axi_cdc UPPER-WORD tear hunter.
#
# Goal: force many 64-bit read beats to cross the axi_cdc (core_clk<->mig_clk 8:1)
# and the real MIG read-reorder path, CONCURRENT with in-flight writebacks, then
# scoreboard ALL 64 bits (esp the upper word) of every readback. A torn / stale /
# reordered upper word on any read beat -> MISMATCH.
#
# Why this stresses the residual path cheaply (sim is ~30 core-clk cyc/s):
#  - L2 is 2-way x 128-set x 32B = 8KB (l2_cache_core.sv). Three lines at stride
#    (stride 0x1000) alias to the SAME set (index=addr[11:5], tag=addr[31:12]); the
#    third write evicts the first (2-way LRU) -> a WRITEBACK (AW/W/B) while the read
#    of that line forces a REFILL (AR/R FIFOs) -> both CDC directions busy at once.
#  - 4 independent sets at 32KB stride hit different DRAM banks/rows -> exercises
#    the real MIG's out-of-order read return + the axi_mig_id_adapter 8:1 id map.
#  - Each line carries 4 dwords (full 32B = the 4 lower/upper 64b beats of the L2
#    beat-lines and the CDC data words) each with a DISTINCT hi-word pattern, so a
#    per-beat upper-word drop is caught, not just a whole-line drop.
#
# Pattern: v(idx) = (idx * GOLDEN) ^ SALT (64-bit golden-ratio multiply makes BOTH
# words vary and be unique per write across the whole run). idx is unique per
# (k,set,line,dword) so a stale/duplicated beat from a different write is caught too.
#
# Report via +repro_os GPR sentinels:
#   PASS      -> t6(x31)=0x600d600d
#   MISMATCH  -> t6=0xbad0bad0, t5(x30)=observed, t4(x29)=expected, t3(x28)=addr[31:0]
#   M-except  -> t6=0xdeadbeef, t3=mcause, t4=mtval, t5=mepc

.equ REGION_BASE, 0x80100000
.equ SET_STRIDE,  0x8000        # 32KB between the 4 sets (different bank/row)
.equ ALIAS_STRIDE,0x1000        # same L2 set, different tag (forces conflict evict)
.equ NSETS,       4
.equ NALIAS,      3             # 3 aliasing lines/set: 3rd evicts 1st (2-way)
.equ NDW,         4             # 4 dwords per 32B line (all 4 beats)
.equ KITERS,      8             # outer iterations (rotates patterns)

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

# GEN_VALUE: in a3=idx -> out a2=value(idx); clobbers a4,a5,a6
.macro GEN_VALUE
    li   a4, 0x9E3779B9
    slli a4, a4, 32
    li   a5, 0x7F4A7C15
    add  a4, a4, a5             # a4 = GOLDEN (64b)
    mul  a2, a3, a4            # a2 = idx*GOLDEN
    li   a6, 0xA5A5A5A5
    slli a5, a6, 32
    or   a6, a6, a5            # a6 = 0xA5A5A5A5A5A5A5A5
    xor  a2, a2, a6           # a2 = value(idx)
.endm

# Compute unique idx in a3 from (k=s7, set=s8, alias=s9, dw=s10) held in regs.
# idx = ((k*NSETS + set)*NALIAS + alias)*NDW + dw
.macro CALC_IDX
    li   a3, NSETS
    mul  a3, s7, a3           # k*NSETS
    add  a3, a3, s8           # +set
    li   t0, NALIAS
    mul  a3, a3, t0           # *NALIAS
    add  a3, a3, s9           # +alias
    li   t0, NDW
    mul  a3, a3, t0           # *NDW
    add  a3, a3, s10          # +dw
.endm

# Compute address in a1 from (set=s8, alias=s9, dw=s10)
#   addr = REGION_BASE + set*SET_STRIDE + alias*ALIAS_STRIDE + dw*8
.macro CALC_ADDR
    li   a1, REGION_BASE
    li   t0, SET_STRIDE
    mul  t1, s8, t0
    add  a1, a1, t1
    li   t0, ALIAS_STRIDE
    mul  t1, s9, t0
    add  a1, a1, t1
    slli t1, s10, 3
    add  a1, a1, t1
.endm

main:
    li   s7, 0                  # k
k_loop:
    # ---------- WRITE phase: all sets/aliases/dwords ascending ----------
    li   s8, 0                  # set
kw_set:
    li   s9, 0                  # alias
kw_alias:
    li   s10, 0                 # dw
kw_dw:
    CALC_IDX
    GEN_VALUE                   # a2 = value(idx)
    CALC_ADDR                   # a1 = addr
    sd   a2, 0(a1)
    addi s10, s10, 1
    li   t0, NDW
    blt  s10, t0, kw_dw
    addi s9, s9, 1
    li   t0, NALIAS
    blt  s9, t0, kw_alias
    addi s8, s8, 1
    li   t0, NSETS
    blt  s8, t0, kw_set

    fence

    # ---------- READ-VERIFY phase: races refills vs trailing writebacks ----------
    li   s8, 0
kr_set:
    li   s9, 0
kr_alias:
    li   s10, 0
kr_dw:
    CALC_IDX
    GEN_VALUE                   # expected -> a2
    CALC_ADDR                   # addr -> a1
    ld   t5, 0(a1)             # observed -> t5 (x30)
    bne  t5, a2, mismatch
    addi s10, s10, 1
    li   t0, NDW
    blt  s10, t0, kr_dw
    addi s9, s9, 1
    li   t0, NALIAS
    blt  s9, t0, kr_alias
    addi s8, s8, 1
    li   t0, NSETS
    blt  s8, t0, kr_set

    addi s7, s7, 1
    li   t0, KITERS
    blt  s7, t0, k_loop

    # ---------- all iterations clean -> PASS ----------
    li   gp, 1
    li   t6, 0x600d600d
    j    spin

mismatch:
    mv   t4, a2                 # x29 = expected
    # t5 (x30) already = observed
    mv   t3, a1                 # x28 = failing address
    li   gp, 0
    li   t6, 0xbad0bad0
spin:
    j    spin

.align 2
mtvec_handler:
    csrr t3, mcause
    csrr t4, mtval
    csrr t5, mepc
    li   t6, 0xdeadbeef
    j    mtvec_handler
