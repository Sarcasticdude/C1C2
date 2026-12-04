/* T12 apb_gpio_is_parked -- GPIO interrupt status must latch edges no matter which APB offset
 * the bus last accessed (finding B1 / F10, docs/apb4_native/PHASE0_PREP_PLAN.md §5.4).
 * PADDR, PWDATA and PSTRB stay at their last values between transfers and reach every slave.
 * gpio_top decoded its IS write-1-to-clear from the address alone, so after any access at
 * offset 0x14 (UART LSR polling, a GPIO IS read) IS stopped latching edges.
 * Needs +gpio_toggle_bit=20 (pin 20 toggles every 1000 clocks; OE resets to all-ones).
 *   case 1 (control): last APB access = UART1 SCR (+0x1C), wait, read IS: bit 20 set.
 *   case 2 (B1):      last APB access = UART1 LSR (+0x14), wait, read IS: bit 20 set.
 * gp = 1 pass, 2 = case 2 lost the edges (B1 present), 3 = control failed. */
#include "apb_common.h"
#define WAIT_LOOPS 4000                 /* > 4 toggles of pin 20, no APB access in between */
TEST_START
    li      s0, GPIO
    li      s1, UART1
    li      t0, (1 << 20)
    sw      t0, G_IE(s0)
    /* ---- case 1: park at +0x1C */
    li      t0, -1
    sw      t0, G_IS(s0)                # clear all status
    lwu     t1, U_SCR(s1)               # last APB access: offset 0x1C
    li      t0, WAIT_LOOPS
1:  addi    t0, t0, -1
    bnez    t0, 1b
    lwu     t1, G_IS(s0)
    li      t2, (1 << 20)
    and     t1, t1, t2
    beqz    t1, ctl_fail
    /* ---- case 2: park at +0x14 */
    li      t0, -1
    sw      t0, G_IS(s0)
    lwu     t1, U_LSR(s1)               # last APB access: offset 0x14
    li      t0, WAIT_LOOPS
2:  addi    t0, t0, -1
    bnez    t0, 2b
    lwu     t1, G_IS(s0)
    li      t2, (1 << 20)
    and     t1, t1, t2
    beqz    t1, b1_fail
    sw      zero, G_IE(s0)
    li      t0, -1
    sw      t0, G_IS(s0)
    PASS
b1_fail:
    sw      zero, G_IE(s0)
    FAIL(2)
ctl_fail:
    sw      zero, G_IE(s0)
    FAIL(3)
