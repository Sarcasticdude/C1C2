/* T13 apb_gpio_is_parked_plic -- second, independent check of B1 / F10: the parked offset
 * comes from a different slave and from a WRITE whose data is zero. The last APB access is a
 * write of 0 to PLIC priority[5] (0x2100_0014: PADDR[4:2] = 5 = GPIO IS). With PWDATA = 0 the
 * old decode cleared nothing but also latched nothing, so edges on pin 20 were still lost.
 * Needs +gpio_toggle_bit=20. gp = 1 pass, 2 = edges lost (B1 present). */
#include "apb_common.h"
#define WAIT_LOOPS 4000
TEST_START
    li      s0, GPIO
    li      t0, (1 << 20)
    sw      t0, G_IE(s0)
    li      t0, -1
    sw      t0, G_IS(s0)
    li      t1, PLIC_PRIO(5)
    sw      zero, 0(t1)                 # last APB access: write 0 at offset ...14
    li      t0, WAIT_LOOPS
1:  addi    t0, t0, -1
    bnez    t0, 1b
    lwu     t1, G_IS(s0)
    li      t2, (1 << 20)
    and     t1, t1, t2
    sw      zero, G_IE(s0)
    li      t0, -1
    sw      t0, G_IS(s0)
    beqz    t1, 2f
    PASS
2:  FAIL(2)
