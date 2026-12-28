/* cx_link.h - framing layer of protocol v2 (see cx_proto.h) */
#ifndef CX_LINK_H
#define CX_LINK_H
#include <stdint.h>
#include "cx_proto.h"
#include "hal_uart.h"

/* Inter-byte timeout inside one frame: bytes of a frame arrive back to back,
 * so a gap this long means the frame was cut -> drop it and resync. */
#define CX_BYTE_TIMEOUT   HAL_MS(50)

uint16_t cx_crc16(uint16_t crc, const uint8_t *p, uint32_t n);

/* Send one frame. CRC is computed while the UART shifts bytes out. */
void cx_send(int port, uint8_t type, uint8_t flags, uint16_t seq,
             const uint8_t *payload, uint16_t len);

/* Receive one frame into `buf` (capacity `cap`).
 *  first_timeout: poll iterations to wait for the first byte (0 = forever).
 * Returns CX_OK, CX_RX_TIMEOUT, CX_RX_CRC or CX_RX_TOOBIG. On CRC/TOOBIG the
 * header in *h is still filled in (best effort) so the caller can NACK.     */
int cx_recv(int port, cx_hdr_t *h, uint8_t *buf, uint16_t cap, uint32_t first_timeout);

/* Wait until a byte is pending on port 1 or 2. Returns the port number.
 * Feeds the waiting time into the RNG as jitter. */
int cx_wait_any(void);

#endif
