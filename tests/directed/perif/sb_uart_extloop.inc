/* U6: external pin loopback (+uart_ext_loop=<n>: the TB wires this UART's TX pin to its RX
 * pin). 256 byte values out and back through the real pins. Scoreboard: TX BUS = PIN = INTENT;
 * the program checks every byte that comes back. */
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
1:  bgeu    s1, s2, 3f
    lbu     t1, 0(s1)
    sw      t1, U_THR(s0)
    li      a1, 0x01
    jal     ra, wait_lsr_set
    andi    t0, a0, 0x1E
    beqz    t0, 2f
    FAIL(3)
2:  lwu     t2, U_RBR(s0)
    lbu     t1, 0(s1)
    andi    t1, t1, UMASK
    andi    t2, t2, UMASK
    CHECK_EQ(t1, t2, 4)
    addi    s1, s1, 1
    j       1b
3:  li      a1, 0x40
    jal     ra, wait_lsr_set
    li      a0, 4000
    jal     ra, delay
    PASS
#include "sb_uart.inc"
