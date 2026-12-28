/* U2: the TB drives all 256 byte values on RX. The program checks each one itself (LSR error
 * bits clear, RBR = intent under the word-length mask), and the scoreboard compares
 * PIN (driven) = BUS (RBR reads) = INTENT. */
#include "apb_common.h"
#include "sb_intent.h"
#define UMASK ((1 << (5 + (ULCR & 3))) - 1)
    SB_BEGIN 1
    SB_STREAM 0, SBU, SB_RX, ULCR, 2, UDL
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
    jal     ra, sb_go
    la      s1, sb_d0
    la      s2, sb_e0
1:  bgeu    s1, s2, 3f
    li      a1, 0x01                 # DR
    jal     ra, wait_lsr_set
    andi    t0, a0, 0x1E             # OE PE FE BI
    beqz    t0, 2f
    FAIL(3)
2:  lwu     t1, U_RBR(s0)
    andi    t1, t1, UMASK
    lbu     t2, 0(s1)
    andi    t2, t2, UMASK
    CHECK_EQ(t1, t2, 4)
    addi    s1, s1, 1
    j       1b
3:  li      a0, 4000
    jal     ra, delay
    lwu     t0, U_LSR(s0)            # nothing extra may have arrived
    andi    t0, t0, 1
    beqz    t0, 4f
    FAIL(5)
4:  PASS
#include "sb_uart.inc"
