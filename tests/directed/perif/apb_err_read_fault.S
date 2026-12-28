/* T15 apb_err_read_fault -- a load that gets PSLVERR must take a load access fault
 * (mcause 5) with mtval = the load address (finding B6 / F12: the uncached path captured the
 * AXI error in uc_error_q but never raised it). Needs CX_APB_ERR_MODE = 2 (enforce).
 * Two illegal reads (UART1 alias +0x40, GPIO +0x18) and one legal read in between.
 * gp = 1 pass, 2 = no fault, 3 = wrong mcause, 4 = wrong mtval. */
#include "apb_common.h"
TEST_START
    li      s0, UART1 + 0x40
    li      s11, 1
    lwu     t0, 0(s0)
    bnez    s11, nf
    li      t1, 5
    bne     s10, t1, bc
    bne     s9, s0, bt
    li      t2, UART1 + U_SCR       # the bus still works
    lwu     t0, 0(t2)
    li      s0, GPIO + 0x18
    li      s11, 1
    lwu     t0, 0(s0)
    bnez    s11, nf
    li      t1, 5
    bne     s10, t1, bc
    bne     s9, s0, bt
    PASS
nf: FAIL(2)
bc: FAIL(3)
bt: FAIL(4)
