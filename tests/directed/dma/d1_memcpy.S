# D1: the CPU programs the DMA through uncached 32-bit lw/sw and copies DRAM -> DRAM.
#   R : register read-back through dma_lite_bridge (incl. the +4 lane), CFG_REGWEN idle value
#   C1-C5 : 8/4/2/1/8-byte copies, tails, odd offsets
#   C6 : multi-chunk 8-byte copy (GO per chunk, chunk_done W1C)
#   C7 : fixed source + wrap (the SPI-burst-register pattern), 8-byte reads of one word
#   E1 : 8-byte copy from a misaligned source -> ERROR_CODE.src, then cleared by STATUS W1C
#   E2 : source at an unmapped address -> bus error (crossbar DECERR)
#   E3 : an 8-byte sd to a DMA register is rejected by the bridge (registers unchanged)
# D$ rules (docs/DMA_INTEGRATION_PLAN.md section 6): sources are written by the CPU and then
# written back with fence.i; every destination is a fresh area the CPU never touched before
# the copy, and is read only after the DMA finished.
# Result: a0 = PASS_MAGIC, s4 (x20) = failures, s3 = number of completed cases.
#include "common.h"
.equ SRCB, 0x80200000       # case n source:      SRCB + n*0x1000
.equ DSTB, 0x80400000       # case n destination: DSTB + n*0x1000

    .section .text.init
    .globl _start
_start:
    li   s4, 0
    li   s3, 0

    # ---- R: register read-back (values with bit 31 = 0: lw sign-extends) ----
    li   t0, 0x12345678
    DMAW R_SRC_LO, t0
    li   t1, 0x01020304
    DMAW R_SRC_HI, t1                   # +4 lane of the 64-bit beat
    li   t2, 0x0BADC0DE
    DMAW R_DST_LO, t2
    DMAR t3, R_SRC_LO
    CHECK_EQ t3, t0
    DMAR t3, R_SRC_HI
    CHECK_EQ t3, t1
    DMAR t3, R_DST_LO
    CHECK_EQ t3, t2
    DMAR t3, R_REGWEN                   # 0x6 when not busy
    li   t4, 6
    CHECK_EQ t3, t4
    DMAW R_SRC_HI, zero
    DMAW R_DST_HI, zero
    addi s3, s3, 1

    # ---- C1: 8-byte, 256 bytes ----
    li a1, SRCB+0x1000; li a2, DSTB+0x1000; li a3, 256; li a4, 256; li a5, 3; li a6, CFG_INC; li a7, CFG_INC
    call copy_ok
    # ---- C2: 4-byte, 102 bytes (2-byte tail) ----
    li a1, SRCB+0x2000; li a2, DSTB+0x2000; li a3, 102; li a4, 102; li a5, 2; li a6, CFG_INC; li a7, CFG_INC
    call copy_ok
    # ---- C3: 2-byte, 37 bytes, src+2 dst+6 ----
    li a1, SRCB+0x3002; li a2, DSTB+0x3006; li a3, 37; li a4, 37; li a5, 1; li a6, CFG_INC; li a7, CFG_INC
    call copy_ok
    # ---- C4: 1-byte, 19 bytes, src+3 dst+5 ----
    li a1, SRCB+0x4003; li a2, DSTB+0x4005; li a3, 19; li a4, 19; li a5, 0; li a6, CFG_INC; li a7, CFG_INC
    call copy_ok
    # ---- C5: 8-byte, 61 bytes (5-byte tail), src+8 dst+24 ----
    li a1, SRCB+0x5008; li a2, DSTB+0x5018; li a3, 61; li a4, 61; li a5, 3; li a6, CFG_INC; li a7, CFG_INC
    call copy_ok
    # ---- C6: 8-byte, 512 bytes in 4 chunks of 128 ----
    li a1, SRCB+0x6000; li a2, DSTB+0x6000; li a3, 512; li a4, 128; li a5, 3; li a6, CFG_INC; li a7, CFG_INC
    call copy_ok

    # ---- C7: fixed source with wrap, 8-byte, 64 bytes -> the same 8 bytes 8 times ----
    li   a1, SRCB+0x7000
    li   a2, 8
    call fill
    fence.i
    li a1, SRCB+0x7000; li a2, DSTB+0x7000; li a3, 64; li a4, 64; li a5, 3; li a6, CFG_WRAP; li a7, CFG_INC
    call dma_copy
    andi t0, a0, ST_DONE | ST_ERROR
    li   t1, ST_DONE
    CHECK_EQ t0, t1
    li a1, SRCB+0x7000; li a2, DSTB+0x7000; li a3, 64; li a4, 7
    call check
    addi s3, s3, 1

    # ---- E1: misaligned 8-byte source -> source-address error, then cleared ----
    li a1, SRCB+0x1004; li a2, DSTB+0x8000; li a3, 16; li a4, 16; li a5, 3; li a6, CFG_INC; li a7, CFG_INC
    call dma_copy
    andi t0, a0, ST_ERROR
    li   t1, ST_ERROR
    CHECK_EQ t0, t1
    andi t0, a1, 0xFF
    li   t1, ERR_SRC
    CHECK_EQ t0, t1
    li   t0, ST_ERROR
    DMAW R_STATUS, t0
    DMAR t2, R_ERR
    andi t2, t2, 0xFF
    CHECK_EQ t2, zero
    DMAR t2, R_STATUS
    andi t2, t2, ST_ERROR | ST_BUSY
    CHECK_EQ t2, zero
    addi s3, s3, 1

    # ---- E2: unmapped source -> bus error ----
    li a1, 0x30000000; li a2, DSTB+0x9000; li a3, 16; li a4, 16; li a5, 2; li a6, CFG_INC; li a7, CFG_INC
    call dma_copy
    andi t0, a0, ST_ERROR
    li   t1, ST_ERROR
    CHECK_EQ t0, t1
    andi t0, a1, ERR_BUS
    li   t1, ERR_BUS
    CHECK_EQ t0, t1
    li   t0, ST_ERROR
    DMAW R_STATUS, t0
    addi s3, s3, 1

    # ---- E3: an 8-byte store spans two registers: the bridge rejects it ----
    li   t0, 0x11111111
    DMAW R_DST_LO, t0
    li   t1, 0x22222222
    li   t6, DMA
    sw   t1, R_DST_HI(t6)
    li   t2, 0x7777777755555555
    sd   t2, R_DST_LO(t6)               # SLVERR, nothing written
    DMAR t3, R_DST_LO
    CHECK_EQ t3, t0
    DMAR t3, R_DST_HI
    CHECK_EQ t3, t1
    DMAW R_DST_HI, zero
    addi s3, s3, 1

    # ---- the DMA is idle and unlocked at the end ----
    DMAR t0, R_STATUS
    andi t0, t0, ST_BUSY
    CHECK_EQ t0, zero
    DMAR t0, R_REGWEN
    li   t1, 6
    CHECK_EQ t0, t1
    PASS_EXIT

# --------------------------------------------------------------------------------------
# copy_ok: fill the source, write it back, run the copy, expect DONE, check the destination.
#   a1 src, a2 dst, a3 total, a4 chunk, a5 width, a6 src cfg, a7 dst cfg
copy_ok:
    mv   s5, ra
    mv   s6, a1
    mv   s7, a2
    mv   s8, a3
    mv   a2, a3                          # fill(src, total)
    call fill
    fence.i                              # D$ write-back: the DMA reads DRAM
    mv   a1, s6
    mv   a2, s7
    mv   a3, s8
    call dma_copy
    andi t0, a0, ST_DONE | ST_ERROR
    li   t1, ST_DONE
    CHECK_EQ t0, t1
    mv   a1, s6
    mv   a2, s7
    mv   a3, s8
    li   a4, -1
    call check
    addi s3, s3, 1
    mv   ra, s5
    ret

# fill: byte at address A = ((A * 7) ^ 0x5A) & 0xFF.   a1 addr, a2 len
fill:
    beqz a2, 2f
1:  li   t0, 7
    mul  t0, a1, t0
    xori t0, t0, 0x5A
    sb   t0, 0(a1)
    addi a1, a1, 1
    addi a2, a2, -1
    bnez a2, 1b
2:  ret

# check: dst[i] == pattern(src + (i & a4)).  a1 src, a2 dst, a3 len, a4 mask (-1 = increment)
check:
    li   t2, 0
1:  bgeu t2, a3, 2f
    and  t3, t2, a4
    add  t3, t3, a1
    li   t0, 7
    mul  t0, t3, t0
    xori t0, t0, 0x5A
    andi t0, t0, 0xFF
    add  t4, a2, t2
    lbu  t5, 0(t4)
    beq  t0, t5, 3f
    addi s4, s4, 1
3:  addi t2, t2, 1
    j    1b
2:  ret

# dma_copy: program and run one job, chunk by chunk.
#   a1 src, a2 dst, a3 total, a4 chunk, a5 width, a6 src cfg, a7 dst cfg
#   returns a0 = STATUS at the end (DONE or ERROR), a1 = ERROR_CODE
dma_copy:
    li   t6, DMA
    li   t0, ST_DONE | ST_ABORTED | ST_ERROR | ST_CHUNK
    sw   t0, R_STATUS(t6)               # clear old status
    sw   a1, R_SRC_LO(t6)
    sw   zero, R_SRC_HI(t6)
    sw   a2, R_DST_LO(t6)
    sw   zero, R_DST_HI(t6)
    sw   a3, R_TOTAL(t6)
    sw   a4, R_CHUNK(t6)
    sw   a5, R_WIDTH(t6)
    sw   a6, R_SCFG(t6)
    sw   a7, R_DCFG(t6)
    li   t0, CTRL_GO | CTRL_INIT
1:  sw   t0, R_CTRL(t6)
    li   t2, 2000000                    # poll bound
2:  lw   t1, R_STATUS(t6)
    andi t3, t1, ST_DONE | ST_ERROR
    bnez t3, 4f
    andi t3, t1, ST_CHUNK
    bnez t3, 3f
    addi t2, t2, -1
    bnez t2, 2b
    addi s4, s4, 1                      # timed out
    j    4f
3:  li   t3, ST_CHUNK                    # chunk done: clear it and GO again
    sw   t3, R_STATUS(t6)
    li   t0, CTRL_GO
    j    1b
4:  mv   a0, t1
    lw   a1, R_ERR(t6)
    ret
