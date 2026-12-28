/* T3 apb_b2b -- back-to-back stores to different peripherals with no gap, then read back. */
#include "apb_common.h"
TEST_START
    li      s0, UART2
    li      s1, GPIO
    li      s2, PTC
    li      s3, I2C
    li      s4, SPIF
    li      s5, 64                  # iterations
    li      s6, 0x10
loop:
    andi    a0, s6, 0xFF
    sw      a0, U_SCR(s0)
    sw      s6, G_OUT(s1)
    sw      s6, P_LRC(s2)
    sw      a0, I_PRERLO(s3)
    sw      a0, S_SPER(s4)
    sw      s6, P_HRC(s2)
    lwu     t1, U_SCR(s0)
    CHECK_EQ(t1, a0, 2)
    lwu     t1, G_OUT(s1)
    CHECK_EQ(t1, s6, 3)
    lwu     t1, P_LRC(s2)
    CHECK_EQ(t1, s6, 4)
    lwu     t1, I_PRERLO(s3)
    CHECK_EQ(t1, a0, 5)
    lwu     t1, S_SPER(s4)
    CHECK_EQ(t1, a0, 6)
    lwu     t1, P_HRC(s2)
    CHECK_EQ(t1, s6, 7)
    li      t0, 0x01010101
    add     s6, s6, t0
    addi    s5, s5, -1
    bnez    s5, loop
    PASS
