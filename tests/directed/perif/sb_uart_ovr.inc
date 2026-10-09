/* U4b: overrun. The TB sends 18 characters without the program reading any. Spec §4.7 OE: "If
 * the FIFO is full and another character has been received in the receiver shift register ...
 * it will overwrite the data in the shift register but the FIFO will remain intact."
 * Expected: LSR.OE = 1 and DR = 1; RBR returns exactly the first 16 characters in order; then
 * DR = 0. The scoreboard compares PIN only (SB_NOBUS): 16 of the 18 are meant to be lost. */
#include "apb_common.h"
#include "sb_intent.h"
#define UMASK ((1 << (5 + (ULCR & 3))) - 1)
    SB_BEGIN 1
    SB_STREAM 0, SBU, SB_RX, 0x03, SB_NOBUS | 1, 2
    SB_DATA 0
    .set sbv, 0x30
    .rept 18
    .byte sbv
    .set sbv, sbv + 1
    .endr
    SB_DATA_END 0
    SB_END
TEST_START
    li      s0, UBASE
    li      t0, 0x83                 # 8N1, DL = 2
    sw      t0, U_LCR(s0)
    sw      zero, U_DLM(s0)
    li      t0, 2
    sw      t0, U_DLL(s0)
    li      t0, 0x03
    sw      t0, U_LCR(s0)
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    sw      zero, U_IER(s0)
    jal     ra, sb_go
    li      a0, 60000                # 18 characters x ~350 clocks, generously
    jal     ra, delay
    lwu     t0, U_LSR(s0)
    andi    t1, t0, 0x03
    li      t2, 0x03                 # OE and DR
    CHECK_EQ(t1, t2, 2)
    li      s1, 0x30
    li      s2, 16
1:  lwu     t0, U_LSR(s0)
    andi    t0, t0, 1
    bnez    t0, 2f
    FAIL(3)                          # fewer than 16 retained
2:  lwu     t1, U_RBR(s0)
    CHECK_EQ(t1, s1, 4)
    addi    s1, s1, 1
    addi    s2, s2, -1
    bnez    s2, 1b
    lwu     t0, U_LSR(s0)
    andi    t0, t0, 1
    beqz    t0, 3f
    FAIL(5)                          # more than 16 retained
3:  PASS
#include "sb_uart.inc"
