/* T2 apb_lane_sweep -- byte lanes and widths on the APB path.
 *  GPIO OUT (32-bit, byte strobes): sb at +0..+3, sh at +0/+2, sw; every load width at
 *  every legal offset must see the right bytes.
 *  UART2 SCR (8-bit): sb/sh/sw/sd store; lbu/lhu/lwu read it ZERO-extended, lb sign-extends.
 *  sd to UART2 +0x18 (MSR, read-only | SCR): two APB writes, SCR gets the upper word's byte;
 *  with PSLVERR enforced the MSR half faults (store access fault), the SCR half still lands.
 *  ld of GPIO OE (+0x08, addr[2]=0): one read, the word returned in both halves. */
#include "apb_common.h"
TEST_START
    li      s0, GPIO
    li      t0, -1
    sw      t0, G_OE(s0)
    sw      zero, G_OUT(s0)
    /* bytes */
    li      t0, 0x11
    sb      t0, G_OUT+0(s0)
    li      t0, 0x22
    sb      t0, G_OUT+1(s0)
    li      t0, 0x33
    sb      t0, G_OUT+2(s0)
    li      t0, 0x44
    sb      t0, G_OUT+3(s0)
    lwu     t1, G_OUT(s0)
    li      t2, 0x44332211
    CHECK_EQ(t1, t2, 2)
    lbu     t1, G_OUT+0(s0)
    li      t2, 0x11
    CHECK_EQ(t1, t2, 3)
    lbu     t1, G_OUT+1(s0)
    li      t2, 0x22
    CHECK_EQ(t1, t2, 4)
    lbu     t1, G_OUT+2(s0)
    li      t2, 0x33
    CHECK_EQ(t1, t2, 5)
    lbu     t1, G_OUT+3(s0)
    li      t2, 0x44
    CHECK_EQ(t1, t2, 6)
    lhu     t1, G_OUT+0(s0)
    li      t2, 0x2211
    CHECK_EQ(t1, t2, 7)
    lhu     t1, G_OUT+2(s0)
    li      t2, 0x4433
    CHECK_EQ(t1, t2, 8)
    /* halfwords */
    li      t0, 0xBEEF
    sh      t0, G_OUT+0(s0)
    li      t0, 0xDEAD
    sh      t0, G_OUT+2(s0)
    lwu     t1, G_OUT(s0)
    li      t2, 0xDEADBEEF
    CHECK_EQ(t1, t2, 9)
    lw      t1, G_OUT(s0)           # sign extension of a 32-bit load
    li      t2, 0xFFFFFFFFDEADBEEF
    CHECK_EQ(t1, t2, 10)
    lb      t1, G_OUT+3(s0)
    li      t2, -34                 # 0xDE sign-extended
    CHECK_EQ(t1, t2, 11)
    /* ld of OE (+0x08): word in both halves */
    li      t0, 0x0F0F00FF
    sw      t0, G_OE(s0)
    ld      t1, G_OE(s0)
    li      t2, 0x0F0F00FF0F0F00FF
    CHECK_EQ(t1, t2, 12)

    /* UART2 SCR, 8-bit */
    li      s1, UART2
    li      t0, 0x5A
    sb      t0, U_SCR(s1)
    lbu     t1, U_SCR(s1)
    CHECK_EQ(t1, t0, 13)
    lwu     t1, U_SCR(s1)           # zero-extended, not replicated
    CHECK_EQ(t1, t0, 14)
    lhu     t1, U_SCR(s1)
    CHECK_EQ(t1, t0, 15)
    li      t0, 0x12A5
    sh      t0, U_SCR(s1)           # low byte lands
    lbu     t1, U_SCR(s1)
    li      t2, 0xA5
    CHECK_EQ(t1, t2, 16)
    lb      t1, U_SCR(s1)
    li      t2, -91                 # 0xA5 sign-extended
    CHECK_EQ(t1, t2, 17)
    li      t0, 0x7E
    sw      t0, U_SCR(s1)
    lwu     t1, U_SCR(s1)
    CHECK_EQ(t1, t0, 18)
    /* sd: low word -> MSR (read-only), high word -> SCR. With PSLVERR rules enforced
     * (CX_APB_ERR_MODE = 2) the MSR half is rejected (class C2), the SCR half is still
     * written, and the store takes an access fault (mcause 7). In off/shadow mode there is no
     * fault. Either way SCR must hold the upper word's byte. */
    li      t0, 0x000000C300000099
    li      s11, 1
    sd      t0, U_MSR(s1)
    fence
    bnez    s11, 1f                 # no fault (off / shadow mode)
    li      t2, 7
    CHECK_EQ(s10, t2, 20)
1:  li      s11, 0
    lbu     t1, U_SCR(s1)
    li      t2, 0xC3
    CHECK_EQ(t1, t2, 19)
    PASS
