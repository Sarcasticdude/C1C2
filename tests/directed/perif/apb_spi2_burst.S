/* SPI2 burst window (apb_spi_burst.sv, stage 1's SPI_BURST_REG at SPI2+0x20):
 * one ld clocks 8 bytes through simple_spi and returns them (MISO idles 0 here, no
 * SD model, so every byte is 0x00); the RX FIFO is empty afterwards; a store to the
 * window is swallowed (SPCR unchanged); normal byte transfers still work. */
#include "apb_common.h"
TEST_START
    li      s0, SPI2
    sw      zero, S_SPER(s0)
    li      t0, 0x50                # SPE | MSTR, fastest clock
    sw      t0, S_SPCR(s0)
    li      t0, 3
    ld      t1, 0x20(s0)            # burst: 8 bytes
    li      t2, 0
    CHECK_EQ(t1, t2, 2)
    ld      t1, 0x20(s0)            # again, back to back
    CHECK_EQ(t1, t2, 3)
    lwu     t1, S_SPSR(s0)
    andi    t1, t1, 1               # RFEMPTY must be set: the burst popped all 8
    li      t2, 1
    CHECK_EQ(t1, t2, 4)
    li      t0, 0xC3
    sd      t0, 0x20(s0)            # swallowed
    lwu     t1, S_SPCR(s0)
    li      t2, 0x50
    CHECK_EQ(t1, t2, 5)
    li      t0, 0xA5                # one normal byte still works
    sw      t0, S_SPDR(s0)
1:  lwu     t1, S_SPSR(s0)
    andi    t1, t1, 1
    bnez    t1, 1b
    lwu     t1, S_SPDR(s0)
    lwu     t1, S_SPSR(s0)
    andi    t1, t1, 1
    li      t2, 1
    CHECK_EQ(t1, t2, 6)
    sw      zero, S_SPCR(s0)
    PASS
