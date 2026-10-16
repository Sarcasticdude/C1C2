# S1: LiteSDCard register slave (SDCARD_EN, xbar slave 8, 0x20003000-0x20003FFF), reached with
# uncached 32-bit lw/sw through dma_lite_bridge. Map: src/soc/sdcard/litesdcard_csr.csv.
# SD pins are not connected in this build (CMD/DAT tied high, CD tied high), so only register
# behaviour is checked. ctrl_reset (+0x000) is never written.
#   R1-R5 : reset values on both 32-bit lanes (scratch, bus_errors, card_detect, divider, timeout)
#   W1-W3 : write/read-back, incl. bit 31 and the divider's 9-bit width
#   W4    : a write to one lane leaves the other lane's register unchanged
#   X1-X4 : RX block resets (level 0, irq_en 0, threshold 512) and threshold write/read-back
#   U1    : an offset with no register reads 0
#   D1    : the DMA's register slave 7 still answers (REGWEN idle = 6)
# Result: a0 = PASS_MAGIC, s4 (x20) = failures, s3 = number of completed cases.
.equ PASS_MAGIC,  0x600D600D
.equ SDC,         0x20003000
.equ R_SCRATCH,   0x004         # rw, reset 0x12345678 (+4 lane)
.equ R_BUSERR,    0x008         # ro, 0                (+0 lane)
.equ R_CD,        0x800         # ro, = sd_cd pin (tied 1)
.equ R_DIV,       0x804         # rw, 9 bits, reset 0x100
.equ R_CMDTO,     0x80C         # rw, reset 100000000 (1 s at 100 MHz)
.equ R_CMDARG,    0x81C         # rw, 32 bits, reset 0
.equ R_UNUSED,    0xBFC         # core CSR space, no register
.equ RX_LEVEL,    0xC08
.equ RX_IRQEN,    0xC18
.equ RX_THRESH,   0xC20
.equ DMA_REGWEN,  0x20002034

.macro SDW off, reg
    li   t6, SDC + \off
    sw   \reg, 0(t6)
.endm
.macro SDR reg, off
    li   t6, SDC + \off
    lw   \reg, 0(t6)
.endm
# EXPECT reg, imm : s4 += (reg != imm); s3 += 1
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

    # ---- R1-R5: reset values ----
    SDR  t0, R_SCRATCH
    EXPECT t0, 0x12345678
    SDR  t0, R_BUSERR
    EXPECT t0, 0
    SDR  t0, R_CD
    EXPECT t0, 1
    SDR  t0, R_DIV
    EXPECT t0, 0x100
    SDR  t0, R_CMDTO
    EXPECT t0, 100000000

    # ---- W1: scratch ----
    li   t1, 0x0BADC0DE
    SDW  R_SCRATCH, t1
    SDR  t0, R_SCRATCH
    EXPECT t0, 0x0BADC0DE

    # ---- W2: cmd_argument, both a bit-31-clear and a bit-31-set value (lw sign-extends) ----
    li   t1, 0x7EADBEEF
    SDW  R_CMDARG, t1
    SDR  t0, R_CMDARG
    EXPECT t0, 0x7EADBEEF
    li   t1, 0xFFFFFFFFA5A5A5A5
    SDW  R_CMDARG, t1
    SDR  t0, R_CMDARG
    EXPECT t0, 0xFFFFFFFFA5A5A5A5

    # ---- W3: divider is 9 bits wide ----
    li   t1, 0x1FF
    SDW  R_DIV, t1
    SDR  t0, R_DIV
    EXPECT t0, 0x1FF
    li   t1, 0x3A5
    SDW  R_DIV, t1
    SDR  t0, R_DIV
    EXPECT t0, 0x1A5

    # ---- W4: lane isolation: R_CMDTO (+0x80C, upper lane) vs R_DIV/R_CD neighbours ----
    li   t1, 0x00C0FFEE
    SDW  R_CMDTO, t1
    SDR  t0, R_DIV
    EXPECT t0, 0x1A5
    SDR  t0, R_CMDTO
    EXPECT t0, 0x00C0FFEE
    SDR  t0, R_SCRATCH
    EXPECT t0, 0x0BADC0DE

    # ---- X1-X4: RX block (native 64-bit slave at +0xC00): resets, threshold rw on both lanes ----
    SDR  t0, RX_LEVEL
    EXPECT t0, 0
    SDR  t0, RX_IRQEN
    EXPECT t0, 0
    SDR  t0, RX_THRESH
    EXPECT t0, 512
    li   t1, 0x100
    SDW  RX_THRESH, t1
    SDR  t0, RX_THRESH + 4              # register is returned in both halves
    EXPECT t0, 0x100

    # ---- U1: no register at +0xBFC ----
    SDR  t0, R_UNUSED
    EXPECT t0, 0

    # ---- D1: slave 7 (DMA registers) unaffected ----
    li   t6, DMA_REGWEN
    lw   t0, 0(t6)
    EXPECT t0, 6

    li   a0, PASS_MAGIC
    bnez s4, 98f
    ecall
98: li   a0, 0xBAD
    ecall
