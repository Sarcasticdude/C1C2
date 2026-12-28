/* T16 apb_uart_b2b -- UART back-to-back register access (APB4_NATIVE_PLAN.md §6.2, step U-5).
 * UART1 in internal loopback. The tightest case for a zero-wait front end is RBR read followed
 * at once by another RBR read (the pop of the first lands one clock later):
 *   1. 8 bytes queued, then 8 lwu RBR in consecutive instructions: values in order, none lost or
 *      repeated; LSR.DR = 0 afterwards.
 *   2. 2 bytes queued: RBR, LSR, RBR, LSR back to back: DR = 1 after the first pop, 0 after the second.
 * gp = 1 pass; 2..9 byte 1..8 wrong; 10 DR after case 1; 11/12 DR in case 2; 13 TEMT timeout. */
#include "apb_common.h"
TEST_START
    li      s0, UART1
    li      t0, 0x83
    sw      t0, U_LCR(s0)
    li      t0, 1
    sw      t0, U_DLL(s0)
    sw      zero, U_DLM(s0)
    li      t0, 0x03
    sw      t0, U_LCR(s0)
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    li      t0, 0x10
    sw      t0, U_MCR(s0)
    sw      zero, U_IER(s0)
    li      t0, 3000
1:  addi    t0, t0, -1
    bnez    t0, 1b
    li      t0, 0x07
    sw      t0, U_FCR(s0)
2:  lwu     t1, U_LSR(s0)                # drain
    andi    t1, t1, 1
    beqz    t1, 3f
    lwu     t1, U_RBR(s0)
    j       2b
3:  li      s1, 0
4:  addi    t0, s1, 0x41
    sw      t0, U_THR(s0)
    addi    s1, s1, 1
    li      t1, 8
    bne     s1, t1, 4b
    jal     ra, wait_rx
    /* case 1: eight back-to-back pops */
    lwu     a0, U_RBR(s0)
    lwu     a1, U_RBR(s0)
    lwu     a2, U_RBR(s0)
    lwu     a3, U_RBR(s0)
    lwu     a4, U_RBR(s0)
    lwu     a5, U_RBR(s0)
    lwu     a6, U_RBR(s0)
    lwu     a7, U_RBR(s0)
    li      t0, 0x41
    CHECK_EQ(a0, t0, 2)
    addi    t0, t0, 1
    CHECK_EQ(a1, t0, 3)
    addi    t0, t0, 1
    CHECK_EQ(a2, t0, 4)
    addi    t0, t0, 1
    CHECK_EQ(a3, t0, 5)
    addi    t0, t0, 1
    CHECK_EQ(a4, t0, 6)
    addi    t0, t0, 1
    CHECK_EQ(a5, t0, 7)
    addi    t0, t0, 1
    CHECK_EQ(a6, t0, 8)
    addi    t0, t0, 1
    CHECK_EQ(a7, t0, 9)
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 1
    CHECK_EQ(t1, zero, 10)
    /* case 2: RBR, LSR, RBR, LSR */
    li      t0, 0x61
    sw      t0, U_THR(s0)
    li      t0, 0x62
    sw      t0, U_THR(s0)
    jal     ra, wait_rx
    lwu     a0, U_RBR(s0)
    lwu     a1, U_LSR(s0)
    lwu     a2, U_RBR(s0)
    lwu     a3, U_LSR(s0)
    andi    a1, a1, 1
    andi    a3, a3, 1
    li      t0, 1
    CHECK_EQ(a1, t0, 11)
    CHECK_EQ(a3, zero, 12)
    li      t0, 0x61
    CHECK_EQ(a0, t0, 2)
    li      t0, 0x62
    CHECK_EQ(a2, t0, 3)
    PASS
wait_rx:                                 # wait TEMT, then let the last frame arrive
    li      t2, 200000
5:  addi    t2, t2, -1
    beqz    t2, 6f
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 0x40
    beqz    t1, 5b
    li      t0, 2000
7:  addi    t0, t0, -1
    bnez    t0, 7b
    ret
6:  FAIL(13)
