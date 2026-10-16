# S2: the SoC DMA (xbar master 3) reading RX_DATA (+0xC00) through the crossbar, no card data.
#   P1 : UNDERFLOW starts clear
#   P2 : DMA 8-byte copy from RX_DATA on an empty FIFO: the DMA stops with a bus error (SLVERR)
#        and UNDERFLOW is set
#   P3 : UNDERFLOW is write-1-to-clear
# (Any master's read of an empty RX_DATA returns SLVERR; a CPU load would trap, so the CPU
#  only reads RX_DATA when RX_LEVEL says there is data: see s3_card_dma.c.)
# Result: a0 = PASS_MAGIC, s4 (x20) = failures, s3 = number of completed checks.
#include "../../../tests/directed/dma/common.h"
.equ SDC_RX,      0x20003C00
.equ SDC_STATUS,  0x20003C10
.equ DSTB,        0x80400000

.macro EXPECT reg, imm
    li   t5, \imm
    beq  \reg, t5, 99f
    addi s4, s4, 1
99: addi s3, s3, 1
.endm

    .section .text.init
    .globl _start
_start:
    li   s4, 0
    li   s3, 0

    # ---- P1: UNDERFLOW clear ----
    li   t6, SDC_STATUS
    lw   t0, 0(t6)
    andi t0, t0, 1
    EXPECT t0, 0

    # ---- P2: DMA reads an empty FIFO -> bus error + UNDERFLOW ----
    li a1, SDC_RX; li a2, DSTB; li a3, 8; li a4, 8; li a5, 3; li a6, CFG_WRAP; li a7, CFG_INC
    call dma_copy
    andi t0, a0, ST_ERROR
    EXPECT t0, ST_ERROR
    andi t0, a1, ERR_BUS
    EXPECT t0, ERR_BUS
    li   t6, SDC_STATUS
    lw   t0, 0(t6)
    andi t0, t0, 1
    EXPECT t0, 1

    # ---- P3: W1C ----
    li   t1, 1
    sw   t1, 0(t6)
    lw   t0, 0(t6)
    andi t0, t0, 1
    EXPECT t0, 0

    PASS_EXIT

# dma_copy: a1 src, a2 dst, a3 total, a4 chunk, a5 width, a6 src cfg, a7 dst cfg
#   returns a0 = STATUS, a1 = ERROR_CODE (same sequence as tests/directed/dma/d1_memcpy.S)
dma_copy:
    li   t6, DMA
    li   t0, ST_DONE | ST_ABORTED | ST_ERROR | ST_CHUNK
    sw   t0, R_STATUS(t6)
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
    sw   t0, R_CTRL(t6)
    li   t2, 2000000
2:  lw   t1, R_STATUS(t6)
    andi t3, t1, ST_DONE | ST_ERROR
    bnez t3, 4f
    addi t2, t2, -1
    bnez t2, 2b
    addi s4, s4, 1                      # timed out
4:  mv   a0, t1
    lw   a1, R_ERR(t6)
    ret
