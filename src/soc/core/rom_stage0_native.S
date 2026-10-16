# =============================================================================
# rom_stage0_native.S -- Concordia-2 boot ROM, stage 0, SD card in NATIVE 4-bit mode.
#
# Build with SDCARD_NATIVE (SD pins on the LiteSDCard controller, sdcard_wrap, xbar slave 8).
# The SPI-mode stage 0 is rom_stage0.S (rom.mem); this file builds rom_native.mem.
# Same job: copy stage 1 (64 blocks from LBA 64) to 0x80100000 and jump to it.
#
# HARD CONSTRAINTS (boot ROM is instruction-fetch only, 1 KB = 256 words):
#   * no .rodata, no stack; nested calls use separate link registers (below)
#   * every constant is an immediate
#   * .option norvc: the ROM is word-indexed
#
# SD CONTROLLER (sdcard_wrap): base 0x20003000. s2 = base + 0x800 so every offset fits a
# 12-bit immediate:
#   s2+0x004 DIV        SD clock = core_clk / divider (9 bits)
#   s2+0x008 INIT       write 1: 80 initialisation clocks
#   s2+0x00C CMDTO      command timeout, core cycles
#   s2+0x018 SETTINGS   0 = 1-bit bus, 1 = 4-bit
#   s2+0x01C ARG / 0x020 CMD (cmd<<8 | data<<5 | crc<<2 | resp) / 0x024 SEND
#   s2+0x034 RESP_LO    response bits [31:0]
#   s2+0x038 CMDEVT     [0] done [1] error [2] timeout [3] crc
#   s2+0x03C DATAEVT    same bits for the data transfer
#   s2+0x040 BLKLEN / 0x044 BLKCNT
#   s2+0x400 RX_DATA    64-bit; a read takes the next 8 bytes (empty -> bus error, so only
#                       read after RX_LEVEL says there is data)
#   s2+0x408 RX_LEVEL   bytes waiting
#   s2+0x428 RX_FLUSH   write 1: empty the FIFO
#
# CLOCKS: identification must run at <= 400 kHz (SD spec 4.2). DIV_ID = 256 gives 390 kHz at
# 100 MHz; a core clock above 102 MHz needs a larger value (max 511):
#   build with  -DDIV_ID=510  for 200 MHz.  After CMD3 the card runs at DIV_RUN (4: 25 MHz at
# 100 MHz). Stage 1 may switch the card to high speed later.
#
# RETRIES (no timeouts can hang it): CMD8 is retried from CMD0 until the card answers (late
# power-up); ACMD41 until the card reports ready; the CMD18 read is retried from scratch on
# a command error, a data CRC error, a data timeout, or data ending early.
#
# PROGRESS CODES, written to GPIO RGPIO_OUT (0x20000104) as in rom_stage0.S. Bit 9 is never
# set (Nexys SD power). 0x0001 controller set up  0x0002 CMD8 answered  0x0004 card ready
# 0x0008 4-bit, full speed  0x0010 CMD18 started  0x0020 stage 1 copied  0x8000 jumping.
# 0x0040 is OR-ed in on every read retry.
# =============================================================================
#ifndef DIV_ID
#define DIV_ID  256
#endif
#ifndef DIV_RUN
#define DIV_RUN 4
#endif
#define CMDTO_CYC 0x40000              /* 262144 cycles: 2.6 ms at 100 MHz (64 clocks at 390 kHz = 164 us) */
#define STAGE1_LBA 64                  /* must match mkdisk.py / write_stage1.sh */
#define NWORDS (64 * 512 / 8)          /* 64 blocks = 32 KB = 4096 x 8 bytes */

#define R_NONE  0
#define R_SHORT 1
#define R_LONG  2
#define R_BUSY  3
#define CRC     4
#define RD      (1 << 5)
#define CMDW(c, r) (((c) << 8) | (r))

    .option norvc
    .section .text
    .globl _start

# ---- register allocation ------------------------------------------------------
#  s2 x18  SD controller base + 0x800       s3 x19  RGPIO_OUT
#  s4 x20  DRAM destination pointer         s5 x21  words remaining
#  s7 x23  progress accumulator             s8 x24  link: sd_cmd
#  s10 x26 CCS (0 = byte addressing)        s11 x27 RCA << 16
#  a0 result of sd_cmd (error bits), a1 argument, a2 command word, t0..t2 scratch
# --------------------------------------------------------------------------------

_start:
    lui   s2, 0x20004
    addi  s2, s2, -0x800           # s2 = 0x20003800
    lui   s3, 0x20000
    addi  s3, s3, 0x104            # s3 = RGPIO_OUT
    li    s7, 0

    # ---- controller: identification clock, 1-bit, command timeout, 80 clocks ----
    li    t0, DIV_ID
    sw    t0, 0x004(s2)
    sw    zero, 0x018(s2)
    li    t0, CMDTO_CYC
    sw    t0, 0x00C(s2)
    ori   s7, s7, 0x0001
    sw    s7, 0(s3)

cmd0:
    li    t0, 1
    sw    t0, 0x008(s2)            # 80 initialisation clocks
    li    t0, 160 * DIV_ID         # wait for them: 80 SD clocks = 80 * DIV_ID core cycles, x2 margin
init_wait:
    addi  t0, t0, -1
    bnez  t0, init_wait
    li    a1, 0
    li    a2, CMDW(0, R_NONE)      # CMD0: GO_IDLE_STATE (no response)
    jal   s8, sd_cmd
    li    a1, 0x1AA                # CMD8: SEND_IF_COND, 2.7-3.6 V, check pattern 0xAA
    li    a2, CMDW(8, R_SHORT | CRC)
    jal   s8, sd_cmd
    bnez  a0, cmd0                 # no answer (card not powered up yet): start over
    ori   s7, s7, 0x0002
    sw    s7, 0(s3)

acmd41:
    li    a1, 0
    li    a2, CMDW(55, R_SHORT | CRC)   # CMD55: next command is an ACMD
    jal   s8, sd_cmd
    lui   a1, 0x40FF8              # ACMD41 arg 0x40FF8000: HCS + 2.7-3.6 V window (an empty
    li    a2, CMDW(41, R_SHORT)    # window would only be an inquiry). R3 has no valid CRC.
    jal   s8, sd_cmd
    lw    t0, 0x034(s2)            # OCR; bit 31 = powered up (lw sign-extends: ready < 0)
    bgez  t0, acmd41
    lui   t1, 0x40000
    and   s10, t0, t1              # CCS: 1 = block addressing (SDHC/SDXC)
    ori   s7, s7, 0x0004
    sw    s7, 0(s3)

    li    a1, 0
    li    a2, CMDW(2, R_LONG | CRC)     # CMD2: ALL_SEND_CID
    jal   s8, sd_cmd
    li    a1, 0
    li    a2, CMDW(3, R_SHORT | CRC)    # CMD3: SEND_RELATIVE_ADDR
    jal   s8, sd_cmd
    lw    t0, 0x034(s2)            # R6: RCA in bits [31:16] (lw sign-extends)
    srli  t0, t0, 16
    slli  t0, t0, 48               # RCA in [63:48]
    srli  s11, t0, 32              # s11 = RCA << 16, zero-extended

    li    t0, DIV_RUN              # identification done: full speed
    sw    t0, 0x004(s2)
    mv    a1, s11
    li    a2, CMDW(7, R_BUSY | CRC)     # CMD7: SELECT_CARD
    jal   s8, sd_cmd
    mv    a1, s11
    li    a2, CMDW(55, R_SHORT | CRC)
    jal   s8, sd_cmd
    li    a1, 2
    li    a2, CMDW(6, R_SHORT | CRC)    # ACMD6: SET_BUS_WIDTH 4-bit
    jal   s8, sd_cmd
    li    t0, 1
    sw    t0, 0x018(s2)            # controller: 4-bit
    ori   s7, s7, 0x0008
    sw    s7, 0(s3)

    # ---- CMD18: 64 blocks from STAGE1_LBA, retried until clean ----
read:
    li    t0, 1
    sw    t0, 0x428(s2)            # RX_FLUSH: drop anything left from a failed attempt
    li    t0, 512
    sw    t0, 0x040(s2)
    li    t0, 64
    sw    t0, 0x044(s2)
    li    a1, STAGE1_LBA
    bnez  s10, lba_ok
    slli  a1, a1, 9                # SDSC: byte address
lba_ok:
    li    a2, CMDW(18, R_SHORT | CRC | RD)   # CMD18: READ_MULTIPLE_BLOCK
    jal   s8, sd_cmd
    bnez  a0, fail
    ori   s7, s7, 0x0010
    sw    s7, 0(s3)

# RV64 LUI SIGN-EXTENSION TRAP (see rom_stage0.S): lui of 0x80100 gives 0xFFFFFFFF80100000.
    lui   s4, 0x80100
    slli  s4, s4, 32
    srli  s4, s4, 32               # s4 = 0x0000000080100000
    li    s5, NWORDS
wloop:
    lw    t0, 0x408(s2)            # RX_LEVEL
    bnez  t0, wtake
    lw    t1, 0x03C(s2)            # empty: did the transfer end early (error)?
    andi  t1, t1, 1
    bnez  t1, fail
    j     wloop
wtake:
    ld    t0, 0x400(s2)            # RX_DATA: next 8 bytes
    sd    t0, 0(s4)
    addi  s4, s4, 8
    addi  s5, s5, -1
    bnez  s5, wloop

dwait:
    lw    t2, 0x03C(s2)            # DATAEVT: wait for done
    andi  t1, t2, 1
    beqz  t1, dwait
    li    a1, 0
    li    a2, CMDW(12, R_BUSY | CRC)    # CMD12: STOP_TRANSMISSION
    jal   s8, sd_cmd
    andi  t2, t2, 0xE              # data error / timeout / CRC: read again
    bnez  t2, retry
    ori   s7, s7, 0x0020
    sw    s7, 0(s3)

    # ---- hand off to stage 1 (stores went through the D-cache) ----
    fence   rw, rw
    fence.i
    lui   t1, 0x8
    or    s7, s7, t1
    sw    s7, 0(s3)                # 0x8000: about to jump
    lui   t0, 0x80100
    slli  t0, t0, 32
    srli  t0, t0, 32
    jr    t0

fail:                              # stop the card if it is still sending, then read again
    li    a1, 0
    li    a2, CMDW(12, R_BUSY | CRC)
    jal   s8, sd_cmd
retry:
    ori   s7, s7, 0x0040
    sw    s7, 0(s3)
    j     read

# -----------------------------------------------------------------------------
# sd_cmd -- send one command and wait for it to finish.
#   a1 = argument, a2 = command word.  Returns a0 = CMDEVT error bits (0 = OK).
#   Link register: s8. Uses t0, t1.
# -----------------------------------------------------------------------------
sd_cmd:
    sw    a1, 0x01C(s2)
    sw    a2, 0x020(s2)
    li    t0, 1
    sw    t0, 0x024(s2)
cwait:
    lw    t0, 0x038(s2)
    andi  t1, t0, 1
    beqz  t1, cwait
    andi  a0, t0, 0xE
    jr    s8
