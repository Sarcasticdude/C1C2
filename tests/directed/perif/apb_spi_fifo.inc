/* T7 body: simple_spi at SPI_BASE. Push 3 bytes into the TX FIFO (depth 4), wait for
 * them to shift out, then the RX FIFO must hold exactly 3 bytes: not empty before the
 * 3rd read, empty after it, and no write collision. */
#include "apb_common.h"
TEST_START
    li      s0, SPI_BASE
    sw      zero, S_SPER(s0)
    li      t0, 0x50                # SPE, master, fastest clock
    sw      t0, S_SPCR(s0)
    li      t0, 0xC0
    sw      t0, S_SPSR(s0)          # clear SPIF/WCOL
    /* drain RX */
1:  lwu     t1, S_SPSR(s0)
    andi    t1, t1, 1               # RFEMPTY
    bnez    t1, 2f
    lwu     t1, S_SPDR(s0)
    j       1b
2:
    li      t0, 0xA1
    sw      t0, S_SPDR(s0)
    li      t0, 0xB2
    sw      t0, S_SPDR(s0)
    li      t0, 0xC3
    sw      t0, S_SPDR(s0)
    li      s2, 100000
3:  addi    s2, s2, -1
    beqz    s2, fail_wf
    lwu     t1, S_SPSR(s0)
    andi    t1, t1, 4               # WFEMPTY
    beqz    t1, 3b
    li      t0, 500
4:  addi    t0, t0, -1
    bnez    t0, 4b
    lwu     t1, S_SPSR(s0)
    andi    t2, t1, 0x40            # WCOL: a TX FIFO overflow = duplicate push
    bnez    t2, fail_wcol
    lwu     t1, S_SPDR(s0)
    lwu     t1, S_SPDR(s0)
    lwu     t1, S_SPSR(s0)
    andi    t1, t1, 1
    bnez    t1, fail_short          # empty after 2 reads: a byte was lost / double-popped
    lwu     t1, S_SPDR(s0)
    lwu     t1, S_SPSR(s0)
    andi    t1, t1, 1
    beqz    t1, fail_long           # not empty after 3 reads: extra byte (duplicate push)
    li      t0, 0x80
    sw      t0, S_SPSR(s0)
    sw      zero, S_SPCR(s0)
    PASS
fail_wf:    FAIL(2)
fail_wcol:  FAIL(3)
fail_short: FAIL(4)
fail_long:  FAIL(5)
