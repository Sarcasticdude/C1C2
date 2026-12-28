/* G1: RGPIO_OUT / RGPIO_OE to the pins. io_sel = 0 hands pins 0..14 to GPIO too; walking 1,
 * walking 0 and two patterns through OUT, then OE; every value read back. The TB's
 * gpio_pin_chk (+gpio_check) checks the pins against the BUS writes. io_sel is restored. */
#include "apb_common.h"
TEST_START
    li      s0, GPIO
    sw      zero, G_IOSEL(s0)
    li      t0, -1
    sw      t0, G_OE(s0)
    li      s1, 1
1:  sw      s1, G_OUT(s0)
    lwu     t1, G_OUT(s0)
    CHECK_EQ(t1, s1, 2)
    not     t2, s1
    li      t3, 0xFFFFFFFF
    and     t2, t2, t3
    sw      t2, G_OUT(s0)
    lwu     t1, G_OUT(s0)
    CHECK_EQ(t1, t2, 3)
    slli    s1, s1, 1
    li      t3, 0xFFFFFFFF
    and     s1, s1, t3
    bnez    s1, 1b
    li      t2, 0xA5C35A3C
    sw      t2, G_OUT(s0)
    li      t2, 0x0F0F00FF                # OE pattern
    sw      t2, G_OE(s0)
    lwu     t1, G_OE(s0)
    CHECK_EQ(t1, t2, 4)
    li      t0, 0x5A
    sb      t0, G_OUT+2(s0)              # byte strobe on byte 2 only
    lwu     t1, G_OUT(s0)
    li      t2, 0xA55A5A3C
    CHECK_EQ(t1, t2, 5)
    li      t0, 200
2:  addi    t0, t0, -1
    bnez    t0, 2b
    li      t0, 0x7FFF
    sw      t0, G_IOSEL(s0)              # restore: pins 0..14 back to the peripherals
    li      t0, -1
    sw      t0, G_OE(s0)
    PASS
