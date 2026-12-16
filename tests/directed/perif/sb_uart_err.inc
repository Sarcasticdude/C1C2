/* U4a: receive-error injection, 8E1. Per character the TB injects (sb_intent inject codes):
 *   0x41 none | 0x42 parity error | 0x43 framing error | break | 0x44 +2 % baud | 0x45 -2 % baud
 *   | 0x46 none
 * Expected per UART16550 spec §4.7 (LSR read BEFORE RBR -- the flags describe the character at
 * the top of the FIFO, and reading LSR clears them):
 *   parity  -> PE set; OE FE BI clear; RBR = the byte as sent
 *   framing -> FE set; OE PE BI clear; RBR = the byte as sent.
 *              Then ONE MORE character (2026-12-15, verification finding F7): like a 16550 the
 *              receiver re-synchronises, it takes the bad stop bit as the start bit of the next
 *              character. The line is idle (1) after it, so that character is 0xFF with parity
 *              bit 1, which is a parity error in 8E1: RBR = 0xFF, PE set; OE FE BI clear.
 *   break   -> BI set; OE clear; RBR = 0x00 (FE/PE not checked: the spec does not say)
 *   others  -> OE PE FE BI clear; RBR exact
 */
#include "apb_common.h"
#include "sb_intent.h"
#define UMASK ((1 << (5 + (ULCR & 3))) - 1)
    SB_BEGIN 1
    SB_STREAM 0, SBU, SB_RX, 0x1B, 15, 4, 1
    SB_DATA 0
    .byte 0x41, 0x42, 0x43, 0x00, 0x44, 0x45, 0x46
    SB_DATA_END 0
    SB_INJ 0
    .byte 0, 1, 2, 3, 4, 5, 0
    SB_INJ_END 0
    SB_END
    .data
    .balign 4
    /* per char: expected RBR, LSR bits that must be set, LSR bits that must be clear */
exp_tab:
    .byte 0x41, 0x00, 0x1E
    .byte 0x42, 0x04, 0x1A
    .byte 0x43, 0x08, 0x16
    .byte 0xFF, 0x04, 0x1A           /* re-synchronised character after the framing error */
    .byte 0x00, 0x10, 0x02
    .byte 0x44, 0x00, 0x1E
    .byte 0x45, 0x00, 0x1E
    .byte 0x46, 0x00, 0x1E
    .text
TEST_START
    li      s0, UBASE
    jal     ra, uart_init
    jal     ra, sb_go
    la      s1, exp_tab
    li      s2, 8
    li      s3, 0x10                 # failure id base: 0x10 + 2*char (+1 for data)
1:  li      a1, 0x01
    jal     ra, wait_lsr_set         # a0 = LSR with DR set: its error bits are for this char
    lbu     t2, 1(s1)
    and     t3, a0, t2
    bne     t3, t2, 8f               # a required flag missing
    lbu     t2, 2(s1)
    and     t3, a0, t2
    bnez    t3, 8f                   # a forbidden flag set
    lwu     t1, U_RBR(s0)
    lbu     t2, 0(s1)
    bne     t1, t2, 9f
    addi    s1, s1, 3
    addi    s3, s3, 2
    addi    s2, s2, -1
    bnez    s2, 1b
    PASS
8:  mv      gp, s3
    mv      s4, a0                   # LSR for the post-mortem
    ecall
9:  addi    gp, s3, 1
    mv      s4, t1
    ecall
#include "sb_uart.inc"
