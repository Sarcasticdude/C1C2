/* P1: PTC PWM on its pin (o_gpio[5], io_sel[5] = 1). PTC spec rev 0.2 "PWM Mode": output high
 * HRC clocks after the counter reset, low after LRC; continuous (SINGLE = 0), EN, OE. The TB's
 * pwm_mon (+pwm_hi=LRC-HRC +pwm_per=LRC, see regress.py) measures the pin.
 * RPTC_CTRL: EN 0, ECLK 1, NEC 2, OE 3, SINGLE 4, INTE 5, INT 6, CNTRRST 7. */
#include "apb_common.h"
TEST_START
    li      s0, PTC
    sw      zero, P_CTRL(s0)
    li      t0, HRC
    sw      t0, P_HRC(s0)
    li      t0, LRC
    sw      t0, P_LRC(s0)
    li      t0, 0x80                     # CNTRRST
    sw      t0, P_CTRL(s0)
    li      t0, 0x09                     # EN | OE, continuous
    sw      t0, P_CTRL(s0)
    li      t0, 20 * LRC                 # let several periods go by
1:  addi    t0, t0, -1
    bnez    t0, 1b
    sw      zero, P_CTRL(s0)
    PASS
