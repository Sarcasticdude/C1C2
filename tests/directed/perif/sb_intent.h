/* sb_intent.h -- declare scoreboard streams (docs/PERIPHERAL_VERIFICATION.md §2.1).
 *
 * A test lists each stream's bytes ONCE. The program reads them from the table (it is part of
 * the loaded image); scripts/sb_extract.py pulls the same section out of the ELF into
 * <test>.sbi for the TB scoreboard. Layout of section .sb_intent:
 *
 *   +0   'SBIN' (0x4E494253)          +4  number of streams
 *   +8   16-byte descriptor per stream:
 *          u8 periph  u8 dir  u8 lcr  u8 flags  u16 dl  u16 count  u32 data_off  u32 inj_off
 *        offsets are from the start of the section; inj_off 0 = no per-byte inject codes
 *
 * periph : SB_UART1 1, SB_UART2 2, SB_SPIF 3, SB_SPI2 4, SB_I2C 5, SB_GPIO 6, SB_PTC 7
 * dir    : SB_TX 0 (DUT -> pin), SB_RX 1 (pin -> DUT)
 * flags  : [3:0] idle bit times the TB driver leaves after each RX character,
 *          [7]   SB_NOBUS: do not compare the BUS tap (e.g. deliberately mis-clocked input)
 * inject (RX, per byte): 0 none, 1 parity, 2 framing, 3 break, 4 +2 % baud, 5 -2 % baud,
 *          6 +6 % baud, 7 -6 % baud; | 0x80 (SB_CHUNK) = wait for a further go before
 *          this byte (the go is a write of 0xA5 to that UART's SCR)
 *
 * Usage:
 *     SB_BEGIN 2
 *     SB_STREAM 0, SB_UART2, SB_TX, 0x03, 0, 1
 *     SB_STREAM 1, SB_UART2, SB_RX, 0x03, 4, 1, 1   (last arg 1: has inject codes)
 *     SB_DATA 0
 *       .byte 'H', 'i'
 *     SB_DATA_END 0
 *     SB_DATA 1
 *       .byte 0x55, 0xAA
 *     SB_DATA_END 1
 *     SB_INJ 1                      (optional)
 *       .byte 0, 1
 *     SB_INJ_END 1
 *     SB_END
 * The program addresses stream n's bytes as sb_d<n> and its count as (sb_e<n> - sb_d<n>).
 */
#define SB_UART1 1
#define SB_UART2 2
#define SB_SPIF  3
#define SB_SPI2  4
#define SB_I2C   5
#define SB_GPIO  6
#define SB_PTC   7
#define SB_TX    0
#define SB_RX    1
#define SB_NOBUS 0x80
#define SB_CHUNK 0x80

    .macro SB_BEGIN nstreams
    .pushsection .sb_intent, "a"
    .balign 4
sb_intent:
    .word 0x4E494253
    .word \nstreams
    .popsection
    .endm

    .macro SB_STREAM id, periph, dir, lcr, flags, dl, inj=0
    .pushsection .sb_intent, "a"
    .byte \periph, \dir, \lcr, \flags
    .half \dl
    .half sb_e\id - sb_d\id
    .word sb_d\id - sb_intent
    .if \inj
    .word sb_i\id - sb_intent
    .else
    .word 0
    .endif
    .popsection
    .endm

    .macro SB_DATA id
    .pushsection .sb_intent, "a"
sb_d\id:
    .endm
    .macro SB_DATA_END id
sb_e\id:
    .popsection
    .endm
    .macro SB_INJ id
    .pushsection .sb_intent, "a"
sb_i\id:
    .endm
    .macro SB_INJ_END id
    .popsection
    .endm
    .macro SB_END
    .endm
