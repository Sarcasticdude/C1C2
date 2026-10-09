/* G3: io_sel hands pin 6 between UART2 TX (bit 6 = 1) and GPIO (bit 6 = 0) and back; the other
 * pins keep their owner. gpio_pin_chk checks every GPIO-owned pin all along. */
#include "apb_common.h"
TEST_START
    li      s0, GPIO
    li      t0, -1
    sw      t0, G_OE(s0)
    sw      zero, G_OUT(s0)              # pin 6 low when GPIO owns it (UART TX idles high)
    li      s1, 6
1:  li      t0, 0x7FFF & ~(1 << 6)
    sw      t0, G_IOSEL(s0)              # GPIO owns pin 6
    li      t0, 100
2:  addi    t0, t0, -1
    bnez    t0, 2b
    li      t0, 0x7FFF
    sw      t0, G_IOSEL(s0)              # back to UART2
    li      t0, 100
3:  addi    t0, t0, -1
    bnez    t0, 3b
    addi    s1, s1, -1
    bnez    s1, 1b
    lwu     t1, G_IOSEL(s0)
    li      t2, 0x7FFF
    CHECK_EQ(t1, t2, 2)
    PASS
