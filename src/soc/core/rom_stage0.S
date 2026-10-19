# =============================================================================
# rom_stage0.S -- Concordia-2 boot ROM, stage 0.
#
# Runs from the boot ROM at 0xFFFFF000 (the reset PC). Its ONLY job is to pull
# stage 1 off the SD card into DRAM and jump to it.
#
# HARD CONSTRAINTS, all from the boot ROM being instruction-fetch only:
#   * no .rodata, no strings, no tables -- a load from a ROM address reads nothing
#   * no stack, so nested calls use SEPARATE link registers, allocated below
#   * every constant is an immediate baked into an instruction
#   * .option norvc: the ROM is word-indexed, compressed instructions misalign it
#
# SD_RESET (GPIO[9]) -- RESOLVED 2026-09-30 from the Nexys A7 Reference Manual, s11:
#   "Once control over the SD bus is passed from the microcontroller to the FPGA, the
#    SD_RESET signal needs to be actively driven LOW by the FPGA to power the microSD
#    card slot."
# rgpio_out resets to 0, so GPIO[9] is already LOW and the card is powered with NO
# software action. Stage 0 deliberately never sets bit 9.
#
# *** HAZARD: every progress write below stores the WHOLE 32-bit RGPIO_OUT. A progress
# *** code that set bit 9 (0x200) would CUT POWER TO THE CARD mid-boot. The codes are
# *** chosen to avoid bit 9; keep it that way when adding more.
#
# Also from s11: the on-board PIC24 shares the SD bus and POWER-CYCLES the slot once the
# FPGA is configured, so the card is freshly powered when stage 0 starts -- exactly what
# the 74-clock + CMD0 sequence below assumes. The unbounded CMD0 retry also rides out
# that power cycle for free.
#
# PROGRESS CODES are written to GPIO RGPIO_OUT, so the LEDs show how far it got
# with no JTAG attached. On a hang, the LED value says which step failed:
#   0x0001 SPI configured        0x0002 CMD0 accepted (card in SPI mode)
#   0x0004 CMD8 accepted         0x0008 ACMD41 done (card ready)
#   0x0010 CMD18 issued          0x0020 copy complete
#   0x8000 about to jump to stage 1   (LED15 -- also the gate-1 silicon marker)
#
# SPI2 register map (simple_spi on Wishbone, soc_top.sv:1661):
#   0x20000280 SPCR  bit6 SPE, bit4 MSTR (HW-forced), bit3 CPOL, bit2 CPHA, [1:0] SPR
#   0x20000284 SPSR  bit0 RFEMPTY, bit2 WFEMPTY, bit7 SPIF (W1C), bit6 WCOL (W1C)
#   0x20000288 SPDR  write = TX FIFO, read = RX FIFO
#   0x2000028C SPER  [1:0] SPRE     espr = {SPRE, SPR}
#   0x20000290 SS    ss_o = ~ss_r -- write 1 to ASSERT CS, 0 to release
#
# Clock: core_clk 10.15625 MHz, f_sck = core_clk / (2*(clkcnt+1)).
#   SPCR=0x43 (SPR=11, SPER=0) -> espr 0b0011 -> /32 -> 317 kHz  (SD init needs <=400 kHz)
#   SPCR=0x40 (SPR=00, SPER=0) -> espr 0b0000 -> /2  -> 5.08 MHz (bulk)
#
# NOTE: we poll RFEMPTY (SPSR bit 0), never SPIF. SPIF is write-1-to-clear
# (simple_spi.sv:194) and a driver that polls it without clearing sees every byte
# after the first complete instantly. Reading SPDR re-arms RFEMPTY by itself, so
# this loop needs no W1C handling at all.
#
# CRCs: the card ignores command CRCs once in SPI mode. Only CMD0 (0x95) and
# CMD8 (0x87) need real ones and both are hardcoded. CMD18 sends 0x01 as a dummy
# and the two data-block CRC bytes are read and discarded. Stage 1 checks CRC16
# properly -- a table would not fit here.
# =============================================================================
    .option norvc
    .section .text
    .globl _start

# ---- register allocation -----------------------------------------------------
#  s2 x18  SPI2 base                    s3 x19  RGPIO_OUT
#  s4 x20  DRAM destination pointer     s5 x21  blocks remaining
#  s6 x22  bytes remaining in block     s7 x23  accumulated progress code
#  ra x1   link: spi_xfer   (leaf)      s8 x24  link: send_cmd (calls spi_xfer)
#  s9 x25  link: wait_r1   (calls spi_xfer)
#  s10 x26 CCS: 0 = SDSC byte addressing, nonzero = SDHC/SDXC block addressing
#  a0..a5, t0..t2                       scratch
# ------------------------------------------------------------------------------

_start:
    lui   s2, 0x20000
    addi  s2, s2, 0x280            # s2 = SPI2 base
    lui   s3, 0x20000
    addi  s3, s3, 0x104            # s3 = RGPIO_OUT
    li    s7, 0                    # progress accumulator

    # ---- configure SPI2: enable, mode 0, /256 ----
    # espr = {SPER[1:0], SPCR[1:0]} = 0111 -> clkcnt 0x7f -> /256 (simple_spi.sv:265).
    # SD init must stay <= 400 kHz: /256 covers cores up to 102 MHz (72.2 MHz -> 282 kHz,
    # 46.43 MHz -> 181 kHz, 10.16 MHz -> 40 kHz). /128 (the 46 MHz c28rom build) is only
    # in spec up to 51.2 MHz.
    # ROM_SD_DIV512 (assembled into rom_512.mem, selected by `ifdef ROM_SD_DIV512` in soc_top):
    # cores above 102.4 MHz need espr 1000 -> clkcnt 0xff -> /512 (152.9 MHz -> 299 kHz).
.ifdef ROM_SD_DIV512
    li    t0, 0x02
    sw    t0, 12(s2)               # SPER = 2
    li    t0, 0x40
    sw    t0, 0(s2)                # SPCR = SPE | mode0 | SPR=00  -> espr 1000 = /512
.else
    li    t0, 0x01
    sw    t0, 12(s2)               # SPER = 1
    li    t0, 0x43
    sw    t0, 0(s2)                # SPCR = SPE | mode0 | SPR=11
.endif
    ori   s7, s7, 0x0001
    sw    s7, 0(s3)                # progress 0x0001

    # ---- 80 clocks with CS HIGH: SD power-up requires >=74 ----
    li    t0, 0                    # release CS
    sw    t0, 16(s2)
    li    a5, 10
pwrup:
    li    a0, 0xFF
    jal   ra, spi_xfer
    addi  a5, a5, -1
    bnez  a5, pwrup

    li    t0, 1                    # assert CS for everything from here
    sw    t0, 16(s2)

    # ---- CMD0: GO_IDLE_STATE -> enters SPI mode. Retry until R1 == 0x01 ----
cmd0:
    li    a1, 0                    # arg
    li    a2, 0x40                 # 0x40 | 0
    li    a3, 0x95                 # real CRC7, required before SPI mode
    jal   s8, send_cmd
    jal   s9, wait_r1
    li    t1, 0x01
    bne   a0, t1, cmd0
    ori   s7, s7, 0x0002
    sw    s7, 0(s3)

    # ---- CMD8: SEND_IF_COND, arg 0x1AA. R7 = R1 + 4 trailing bytes ----
    li    a1, 0x1AA
    li    a2, 0x48
    li    a3, 0x87
    jal   s8, send_cmd
    jal   s9, wait_r1
    li    a5, 4                    # drain the 4-byte R7 tail
cmd8tail:
    li    a0, 0xFF
    jal   ra, spi_xfer
    addi  a5, a5, -1
    bnez  a5, cmd8tail
    ori   s7, s7, 0x0004
    sw    s7, 0(s3)

    # ---- CMD55 + ACMD41(HCS=1) until R1 == 0x00 (card out of idle) ----
acmd41:
    li    a1, 0                    # CMD55: APP_CMD
    li    a2, 0x77
    li    a3, 0x65
    jal   s8, send_cmd
    jal   s9, wait_r1
    lui   a1, 0x40000              # ACMD41 arg = 0x40000000, HCS=1
    li    a2, 0x69
    li    a3, 0x77
    jal   s8, send_cmd
    jal   s9, wait_r1
    bnez  a0, acmd41               # 0x01 = still busy, loop
    ori   s7, s7, 0x0008
    sw    s7, 0(s3)

    # ---- CMD58: READ_OCR. OCR bit30 (CCS) says how CMD18 addresses blocks ----
    # ACMD41 with HCS=1 REQUESTS high capacity but does not guarantee it. On an SDSC
    # card CMD18's argument is a BYTE address, not a block number -- sending an LBA
    # would silently read sector 0 and we would jump into garbage. This costs ~10
    # instructions and turns that into a correct read.
    li    a1, 0
    li    a2, 0x7A                 # 0x40 | 58
    li    a3, 0x01
    jal   s8, send_cmd
    jal   s9, wait_r1
    li    a0, 0xFF
    jal   ra, spi_xfer             # OCR[31:24]; bit6 of this byte = CCS (OCR bit30)
    andi  s10, a0, 0x40            # s10 != 0 -> SDHC/SDXC, block addressing
    li    a5, 3
ocrtail:
    li    a0, 0xFF
    jal   ra, spi_xfer             # drain OCR[23:0]
    addi  a5, a5, -1
    bnez  a5, ocrtail

    # ---- card initialised: go faster, /16 ----
    # SPER stays 1: espr 0101 -> clkcnt 7 -> /16 = 4.51 MHz at 72.2 MHz, 2.90 MHz at 46.43 MHz
    # (0.63 MHz at 10.16 MHz). Stage 0 only loads stage 1's 32 KB, so speed does not matter here.
    # Stage 1 (CORE_46M build) rewrites SPER itself, so this value does not leak into it.
.ifdef ROM_SD_DIV512
    li    t0, 0x01
    sw    t0, 12(s2)               # SPER = 1 (was 2 for the /512 init)
.endif
    li    t0, 0x41
    sw    t0, 0(s2)                # SPCR = SPE | mode0 | SPR=01

    # ---- CMD18: READ_MULTIPLE_BLOCK from START_LBA ----
    # START_LBA. NOTE: this 64 is duplicated in the card-prep recipe
    # (SD_BOOT_PLAN.md section 8, `dd ... seek=64`). Change both together.
    li    a1, 64
    bnez  s10, lba_ok              # SDHC: argument IS the block number
    slli  a1, a1, 9                # SDSC: argument is a byte address = LBA * 512
lba_ok:
    li    a2, 0x52
    li    a3, 0x01                 # dummy CRC, ignored in SPI mode
    jal   s8, send_cmd
    jal   s9, wait_r1
    ori   s7, s7, 0x0010
    sw    s7, 0(s3)

    # ---- copy NBLOCKS x 512 B into DRAM ----
# RV64 LUI SIGN-EXTENSION TRAP: `lui rd, 0x80100` does NOT give 0x0000000080100000.
# LUI places imm<<12 in bits [31:12] and SIGN-EXTENDS bit 31 into [63:32], so any
# address with bit 31 set (i.e. all of DRAM at 0x8xxxxxxx) comes out as
# 0xFFFFFFFF8xxxxxxx. That address matches no PMA region -> store access fault
# (cause 7, mtval=0xffffffff80100000), which is exactly how this first failed.
# The slli/srli pair zero-extends it back. The SPI (0x2...) and ACMD41 (0x4...)
# constants are safe because their bit 31 is clear.
    lui   s4, 0x80100
    slli  s4, s4, 32
    srli  s4, s4, 32               # s4 = 0x0000000080100000, stage 1 load address
    li    s5, 64                   # NBLOCKS (64 x 512 = 32 KB)
blkloop:
tokwait:
    li    a0, 0xFF                 # spin until the 0xFE data token
    jal   ra, spi_xfer
    li    t1, 0xFE
    bne   a0, t1, tokwait

    li    s6, 512
bytloop:
    li    a0, 0xFF
    jal   ra, spi_xfer
    sb    a0, 0(s4)
    addi  s4, s4, 1
    addi  s6, s6, -1
    bnez  s6, bytloop

    li    a0, 0xFF                 # discard the 2 CRC16 bytes
    jal   ra, spi_xfer
    li    a0, 0xFF
    jal   ra, spi_xfer

    addi  s5, s5, -1
    bnez  s5, blkloop

    # ---- CMD12: STOP_TRANSMISSION ----
    li    a1, 0
    li    a2, 0x4C
    li    a3, 0x01
    jal   s8, send_cmd
    jal   s9, wait_r1
    li    a0, 0xFF                 # one idle byte: the card drives MISO busy-low for a
    jal   ra, spi_xfer             # while after STOP_TRANSMISSION (CVA6 sd.c does the same)
    ori   s7, s7, 0x0020
    sw    s7, 0(s3)

    li    t0, 0                    # release CS
    sw    t0, 16(s2)

    # ---- hand off to stage 1 ----
    # MANDATORY before jumping to code we just wrote. The 32 KB went through the
    # D-cache; instruction fetch does not see those stores on its own. This worked
    # by luck until now only because nothing had ever touched 0x80100000 -- stage 1
    # hit the same bug for real and silently executed stale memory instead of the
    # image it had just copied, with no fault to show anything was wrong.
    fence   rw, rw                 # make the stores globally visible
    fence.i                        # invalidate the I-cache

    lui   t1, 0x8                  # 0x8000 exceeds the 12-bit ORI immediate,
    or    s7, s7, t1               # so build it with LUI
    sw    s7, 0(s3)                # LED15: about to jump
    lui   t0, 0x80100              # same sign-extension trap as above
    slli  t0, t0, 32
    srli  t0, t0, 32               # t0 = 0x0000000080100000
    jr    t0

# -----------------------------------------------------------------------------
# spi_xfer -- shift one byte. a0 in = byte to send, a0 out = byte received.
# SPI is full duplex, so sending 0xFF is how you clock a byte IN.
# Link register: ra. Leaf -- must not call anything.
# -----------------------------------------------------------------------------
spi_xfer:
    sw    a0, 8(s2)                # SPDR <- byte (this starts the shift)
xwait:
    lw    t0, 4(s2)                # SPSR
    andi  t0, t0, 1                # bit0 = RFEMPTY
    bnez  t0, xwait                # spin while RX FIFO empty
    lw    a0, 8(s2)                # pop SPDR (re-arms RFEMPTY)
    andi  a0, a0, 0xFF
    jr    ra

# -----------------------------------------------------------------------------
# send_cmd -- emit a 6-byte SD command frame.
#   a2 = 0x40|index, a1 = 32-bit argument, a3 = CRC byte
# Link register: s8. Calls spi_xfer (which uses ra), so ra must be free here.
# -----------------------------------------------------------------------------
send_cmd:
    li    a0, 0xFF                 # one idle byte before the frame
    jal   ra, spi_xfer
    mv    a0, a2
    jal   ra, spi_xfer             # start + transmission + command index
    srli  a0, a1, 24
    andi  a0, a0, 0xFF
    jal   ra, spi_xfer             # arg[31:24]
    srli  a0, a1, 16
    andi  a0, a0, 0xFF
    jal   ra, spi_xfer             # arg[23:16]
    srli  a0, a1, 8
    andi  a0, a0, 0xFF
    jal   ra, spi_xfer             # arg[15:8]
    andi  a0, a1, 0xFF
    jal   ra, spi_xfer             # arg[7:0]
    mv    a0, a3
    jal   ra, spi_xfer             # CRC7<<1|1
    jr    s8

# -----------------------------------------------------------------------------
# wait_r1 -- clock bytes until the card answers. R1 always has bit7 == 0.
# Returns the response in a0. Link register: s9.
# No timeout: a card that never answers hangs here with the LEDs showing the
# last completed step, which is the whole point of the progress codes.
# -----------------------------------------------------------------------------
wait_r1:
    li    a0, 0xFF
    jal   ra, spi_xfer
    andi  t0, a0, 0x80
    bnez  t0, wait_r1
    jr    s9
