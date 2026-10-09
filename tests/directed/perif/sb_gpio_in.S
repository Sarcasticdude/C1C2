/* G2: pins 16..23 driven by RGPIO_OUT come back on pins 24..31 (+gpio_loop) and are read in
 * RGPIO_IN. All 256 values. The program checks every read; gpio_pin_chk checks the pins. */
#include "apb_common.h"
TEST_START
    li      s0, GPIO
    li      t0, 0x00FFFFFF               # pins 24..31 inputs, the rest outputs
    sw      t0, G_OE(s0)
    li      s1, 0
1:  slli    t1, s1, 16
    sw      t1, G_OUT(s0)
    li      t0, 8                        # > the two-flop synchroniser
2:  addi    t0, t0, -1
    bnez    t0, 2b
    lwu     t1, G_IN(s0)
    srli    t1, t1, 24
    CHECK_EQ(t1, s1, 2)
    addi    s1, s1, 1
    li      t0, 256
    bne     s1, t0, 1b
    li      t0, -1
    sw      t0, G_OE(s0)
    PASS
