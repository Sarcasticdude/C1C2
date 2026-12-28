/* U3: echo. The TB sends 64 bytes; the program returns each RBR byte through THR. Scoreboard:
 * RX (PIN driven = BUS RBR = INTENT) and TX (BUS THR = PIN decoded = INTENT): end to end in
 * both directions, checked against what the TB sent, not against the DUT's own TX. */
#include "apb_common.h"
#include "sb_intent.h"
#define UMASK ((1 << (5 + (ULCR & 3))) - 1)
    .macro SB_RAND64
    .set sbr, 0x2545F491
    .rept 64
    .set sbr, (sbr * 1103515245 + 12345) & 0x7FFFFFFF
    .byte (sbr >> 16) & 0xFF
    .endr
    .endm
    SB_BEGIN 2
    SB_STREAM 0, SBU, SB_RX, ULCR, 4, UDL
    SB_STREAM 1, SBU, SB_TX, ULCR, 0, UDL
    SB_DATA 0
    SB_RAND64
    SB_DATA_END 0
    SB_DATA 1
    SB_RAND64
    SB_DATA_END 1
    SB_END
TEST_START
    li      s0, UBASE
    jal     ra, uart_init
    jal     ra, sb_go
    li      s1, 64
1:  li      a1, 0x01
    jal     ra, wait_lsr_set
    lwu     t1, U_RBR(s0)
    sw      t1, U_THR(s0)
    addi    s1, s1, -1
    bnez    s1, 1b
    li      a1, 0x40
    jal     ra, wait_lsr_set
    li      a0, 4000
    jal     ra, delay
    PASS
#include "sb_uart.inc"
