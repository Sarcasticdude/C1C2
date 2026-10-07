/* T4 apb_load_after_store -- store then immediately load the same register, 4 slaves. */
#include "apb_common.h"
TEST_START
    li      s0, 200
    li      s1, 0x3C
loop:
    li      a0, UART2 + U_SCR
    andi    t0, s1, 0xFF
    sw      t0, 0(a0)
    lwu     t1, 0(a0)
    CHECK_EQ(t1, t0, 2)
    li      a0, GPIO + G_OUT
    sw      s1, 0(a0)
    lwu     t1, 0(a0)
    CHECK_EQ(t1, s1, 3)
    li      a0, PTC + P_LRC
    sw      s1, 0(a0)
    lwu     t1, 0(a0)
    CHECK_EQ(t1, s1, 4)
    li      a0, I2C + I_PRERHI
    sb      t0, 0(a0)
    lbu     t1, 0(a0)
    CHECK_EQ(t1, t0, 5)
    li      t2, 0x9E3779B9
    mul     s1, s1, t2
    srli    s1, s1, 32
    addi    s0, s0, -1
    bnez    s0, loop
    PASS
