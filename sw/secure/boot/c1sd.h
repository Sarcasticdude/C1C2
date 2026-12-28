/* c1sd - the SD card, read by the C1C2 secure core while the application core
 * is still in reset.
 *
 * The card sits on Concordia-2's native 4-bit controller (LiteSDCard behind
 * sdcard_wrap, 0x2000_3000 over there). The secure core reaches its registers
 * through the device window (0xE000_0000 = 0x2000_0000 of the application
 * zone) and never touches the data itself: the controller's receive FIFO hands
 * out 8 bytes per read, which a 32-bit core cannot take, so every block is
 * moved by the application zone's DMA engine (0x2000_2000) straight into DDR.
 * The caller then reads DDR.
 *
 * Usable only before APP_LOCK: after it the device window is closed. */
#ifndef C1SD_H
#define C1SD_H
#include <stdint.h>

/* 0, or a negative step number (-1 no answer to CMD8, -3 ACMD41 never ready,
 * -4 CMD2/3, -5 CMD7/ACMD6, -6 CMD16) */
int c1sd_init(void);

/* Read `count` 512-byte blocks from `lba` into DDR at `ddr_addr` (8-byte
 * aligned, an application-zone address). Tries up to 3 times.
 * 0, or negative: -1 command, -2 data ended early, -3 data CRC/timeout,
 * -4 DMA error, -6 stall. */
int c1sd_read(uint32_t ddr_addr, uint32_t lba, uint32_t count);
#endif
