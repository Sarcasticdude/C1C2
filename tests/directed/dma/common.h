# Shared definitions for the DMA directed tests (docs/DMA_INTEGRATION_PLAN.md).
# M-mode, satp=Bare. Result: a0 = PASS_MAGIC, s4 (x20) = failures.
.equ PASS_MAGIC,  0x600D600D

# DMA registers (xbar slave 7). 32-bit lw/sw only.
.equ DMA,         0x20002000
.equ R_INTR_EN,   0x04
.equ R_SRC_LO,    0x10
.equ R_SRC_HI,    0x14
.equ R_DST_LO,    0x18
.equ R_DST_HI,    0x1C
.equ R_REGWEN,    0x34
.equ R_TOTAL,     0x38
.equ R_CHUNK,     0x3C
.equ R_WIDTH,     0x40
.equ R_CTRL,      0x44
.equ R_SCFG,      0x48
.equ R_DCFG,      0x4C
.equ R_STATUS,    0x50
.equ R_ERR,       0x54

.equ CTRL_GO,     0x80000000
.equ CTRL_INIT,   0x00000100
.equ ST_BUSY,     0x01
.equ ST_DONE,     0x02
.equ ST_ABORTED,  0x04
.equ ST_ERROR,    0x08
.equ ST_CHUNK,    0x20
.equ ERR_SRC,     0x01
.equ ERR_DST,     0x02
.equ ERR_SIZE,    0x08
.equ ERR_BUS,     0x10

.equ CFG_INC,     0x1          # SRC/DST_CONFIG: [0] increment
.equ CFG_WRAP,    0x2          #                 [1] wrap at each chunk

# DMA register write / read (t6 = DMA base)
.macro DMAW off, reg
    li   t6, DMA
    sw   \reg, \off(t6)
.endm
.macro DMAR reg, off
    li   t6, DMA
    lw   \reg, \off(t6)
.endm

# CHECK_EQ a, b : s4 += (a != b)
.macro CHECK_EQ a, b
    beq  \a, \b, 99f
    addi s4, s4, 1
99:
.endm

.macro PASS_EXIT
    li   a0, PASS_MAGIC
    bnez s4, 98f
    ecall
98: li   a0, 0xBAD
    ecall
.endm
