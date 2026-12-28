/* T5 + T6 body: UART at UART_BASE in internal loopback (MCR.LOOP), FIFOs on.
 * Push N bytes into THR, wait for TEMT, then pop RBR while LSR.DR: exactly the same N
 * bytes, in order. A duplicated THR push shows as an extra byte, a duplicated RBR pop
 * as a missing one. */
#include "apb_common.h"
#define N 10
TEST_START
    li      s0, UART_BASE
    li      t0, 0x83
    sw      t0, U_LCR(s0)           # DLAB
    li      t0, 1
    sw      t0, U_DLL(s0)           # fastest divisor
    sw      zero, U_DLM(s0)
    li      t0, 0x03
    sw      t0, U_LCR(s0)           # 8N1
    li      t0, 0x07
    sw      t0, U_FCR(s0)           # FIFO on, reset RX/TX
    li      t0, 0x10
    sw      t0, U_MCR(s0)           # loopback
    sw      zero, U_IER(s0)
    /* the RX pin may have been low (TB idles UART2 RX at 0 = break): let a partial
     * frame finish, then reset the RX FIFO */
    li      t0, 3000
5:  addi    t0, t0, -1
    bnez    t0, 5b
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    /* drain anything stale */
1:  lwu     t1, U_LSR(s0)
    andi    t1, t1, 1
    beqz    t1, 2f
    lwu     t1, U_RBR(s0)
    j       1b
2:
    li      s1, 0                   # bytes sent
send:
    addi    t0, s1, 0x41
    sw      t0, U_THR(s0)
    addi    s1, s1, 1
    li      t1, N
    bne     s1, t1, send
    /* wait for TEMT, bounded */
    li      s2, 200000
3:  addi    s2, s2, -1
    beqz    s2, fail_temt
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 0x40
    beqz    t1, 3b
    li      t0, 2000                # let the last frame finish arriving
4:  addi    t0, t0, -1
    bnez    t0, 4b
    li      s1, 0                   # bytes received
recv:
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 1
    beqz    t1, recv_done
    lwu     t2, U_RBR(s0)
    andi    t2, t2, 0xFF            # RBR is 8 bits
    addi    t3, s1, 0x41
    CHECK_EQ(t2, t3, 3)             # order / value
    addi    s1, s1, 1
    li      t1, N + 4
    bgeu    s1, t1, fail_count
    j       recv
recv_done:
    li      t1, N
    bne     s1, t1, fail_count
    sw      zero, U_MCR(s0)
    PASS
fail_temt:  FAIL(2)
fail_count: FAIL(4)
