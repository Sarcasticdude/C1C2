/* G2b: interrupt on an INPUT pin, as the OpenCores GPIO spec rev 1.1 defines it ("General-Purpose
 * I/O as Input in Interrupt Mode": RGPIO_OE bit cleared, interrupt enabled). The TB toggles
 * pin 20 (+gpio_toggle_bit=20). gpio_top (in-house) latches interrupts only for OE = 1 pins
 * (rgpio_is |= rgpio_oe & rgpio_ie & edge), so this is EXPECTED TO FAIL until that is decided:
 * finding F7, waived in regress.py. */
#include "apb_common.h"
TEST_START
    li      s0, GPIO
    li      t0, ~(1 << 20)
    sw      t0, G_OE(s0)                 # pin 20 = input
    li      t0, -1
    sw      t0, G_IS(s0)                 # clear status (in-house: write 1 clears)
    li      t0, (1 << 20)
    sw      t0, G_IE(s0)
    li      t6, 20000
1:  lwu     t1, G_IS(s0)
    li      t2, (1 << 20)
    and     t1, t1, t2
    bnez    t1, 2f
    addi    t6, t6, -1
    bnez    t6, 1b
    FAIL(2)                              # no interrupt status for the input pin
2:  sw      zero, G_IE(s0)
    li      t0, -1
    sw      t0, G_OE(s0)
    PASS
