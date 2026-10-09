/* U1: all 256 byte values out of THR. Scoreboard: INTENT = BUS (THR writes) = PIN (decoded,
 * masked to the word length), no PE/FE/BI on the pin. Before each 16-byte burst the program
 * waits for LSR.5 (TX FIFO empty, spec §4.7), so the 16-deep FIFO never overflows. */
#include "apb_common.h"
#include "sb_intent.h"
#define UMASK ((1 << (5 + (ULCR & 3))) - 1)
    SB_BEGIN 1
    SB_STREAM 0, SBU, SB_TX, ULCR, 0, UDL
    SB_DATA 0
    .set sbv, 0
    .rept 256
    .byte sbv
    .set sbv, sbv + 1
    .endr
    SB_DATA_END 0
    SB_END
TEST_START
    li      s0, UBASE
    jal     ra, uart_init
    la      s1, sb_d0
    la      s2, sb_e0
    li      s3, 0
1:  bgeu    s1, s2, 3f
    andi    t0, s3, 15
    bnez    t0, 2f
    li      a1, 0x20
    jal     ra, wait_lsr_set
2:  lbu     t1, 0(s1)
    sw      t1, U_THR(s0)
    addi    s1, s1, 1
    addi    s3, s3, 1
    j       1b
3:  li      a1, 0x40                 # TEMT
    jal     ra, wait_lsr_set
    li      a0, 4000                 # let the monitor see the last stop bit
    jal     ra, delay
    PASS
#include "sb_uart.inc"
