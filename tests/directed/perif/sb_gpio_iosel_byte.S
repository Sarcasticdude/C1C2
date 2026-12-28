/* G3b: byte-wide writes to io_sel (gpio_top +0x0C, 15 bits). A store's byte strobes select the
 * bytes it writes (WISHBONE SEL / APB PSTRB semantics): sb to +0x0C writes bits [7:0], sb to
 * +0x0D writes bits [14:8]. Read back after each; gpio_pin_chk checks pin ownership. */
#include "apb_common.h"
TEST_START
    li      s0, GPIO
    li      t0, -1
    sw      t0, G_OE(s0)
    sw      zero, G_OUT(s0)
    li      t0, 0x3F
    sb      t0, G_IOSEL+0(s0)            # bits [7:0] = 0x3F -> pins 6, 7 to GPIO
    lwu     t1, G_IOSEL(s0)
    li      t2, 0x7F3F
    CHECK_EQ(t1, t2, 2)
    li      t0, 0x5F
    sb      t0, G_IOSEL+1(s0)            # bits [14:8] = 0x5F -> pin 13 to GPIO
    lwu     t1, G_IOSEL(s0)
    li      t2, 0x5F3F
    CHECK_EQ(t1, t2, 3)
    li      t0, 0x7FFF
    sw      t0, G_IOSEL(s0)              # restore
    PASS
