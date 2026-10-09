/* TX FIFO overflow (+uart_ext_loop=<n>: TX pin wired to RX pin). The program writes 20
 * characters back to back at a slow baud, so the 16-deep TX FIFO overflows. The OpenCores spec
 * does not define TX overflow; the NS16550A it claims compatibility with drops the NEW
 * character. So the line must carry the first 17 written (1 in the shift register + 16 in the
 * FIFO) IN ORDER, never a later character in place of an earlier one.
 * Checked through the pin loopback: RBR must return 0x60.. in order for at least 16 characters,
 * and no character may come back that was not among the first 17 written. */
#include "apb_common.h"
TEST_START
    li      s0, UBASE
    li      t0, 0x83
    sw      t0, U_LCR(s0)
    sw      zero, U_DLM(s0)
    li      t0, 8                    # slow: DL = 8
    sw      t0, U_DLL(s0)
    li      t0, 0x03
    sw      t0, U_LCR(s0)
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    sw      zero, U_IER(s0)
    li      t1, 0x60
    li      t2, 20
1:  sw      t1, U_THR(s0)            # no THRE wait: overflow on purpose
    addi    t1, t1, 1
    addi    t2, t2, -1
    bnez    t2, 1b
    li      s1, 0x60                 # expected next character
    li      s3, 0                    # received count
2:  csrr    t6, mcycle               # wait for a character, or give up after ~15 character
    li      t5, 20000                # times (one char at DL=8 = 1280 UART clocks = core clocks)
    add     t6, t6, t5
3:  lwu     t0, U_LSR(s0)
    andi    t0, t0, 1
    bnez    t0, 4f
    csrr    t5, mcycle
    bltu    t5, t6, 3b
    j       5f
4:  lwu     t1, U_RBR(s0)
    CHECK_EQ(t1, s1, 2)              # in order, nothing substituted
    addi    s1, s1, 1
    addi    s3, s3, 1
    li      t0, 17
    bgtu    s3, t0, 9f               # more than 17 came back
    j       2b
5:  li      t0, 16
    bltu    s3, t0, 8f               # fewer than 16 came back
    PASS
8:  FAIL(3)
9:  FAIL(4)
