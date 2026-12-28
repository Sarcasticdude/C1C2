/* cx_link_tcp.c - the frame layer of cx_link.h on a TCP connection to the peer board.
 * Frame as in cx_proto.h: AA 55 type flags seq(2) len(2) payload crc(2), little endian.
 * TCP delivers whole and in order, so the handshake's resend logic never fires; the CRC is
 * kept so that the frames are the ones the UART boards exchange. */
#include <errno.h>
#include <poll.h>
#include <unistd.h>
#include <sys/socket.h>
#include "cx_link.h"

int cx_peer_fd = -1;

uint16_t cx_crc16(uint16_t crc, const uint8_t *p, uint32_t n)
{
    while (n--) {
        crc ^= (uint16_t)(*p++ << 8);
        for (int i = 0; i < 8; i++) crc = (uint16_t)((crc & 0x8000) ? (crc << 1) ^ 0x1021 : crc << 1);
    }
    return crc;
}

static int put(const uint8_t *p, size_t n)
{
    while (n) {
        ssize_t k = send(cx_peer_fd, p, n, MSG_NOSIGNAL);
        if (k <= 0) { if (k < 0 && errno == EINTR) continue; return -1; }
        p += k; n -= (size_t)k;
    }
    return 0;
}

/* n bytes, each wait at most ms (0 = for ever). 0 = all there */
static int get(uint8_t *p, size_t n, int ms)
{
    while (n) {
        struct pollfd f = { cx_peer_fd, POLLIN, 0 };
        int r = poll(&f, 1, ms ? ms : -1);
        if (r < 0 && errno == EINTR) continue;
        if (r <= 0) return -1;
        ssize_t k = recv(cx_peer_fd, p, n, 0);
        if (k <= 0) { if (k < 0 && errno == EINTR) continue; return -1; }
        p += k; n -= (size_t)k;
    }
    return 0;
}

void cx_send(int port, uint8_t type, uint8_t flags, uint16_t seq, const uint8_t *payload, uint16_t len)
{
    uint8_t h[CX_HDR_LEN] = { CX_SYNC0, CX_SYNC1, type, flags, (uint8_t)seq, (uint8_t)(seq >> 8),
                              (uint8_t)len, (uint8_t)(len >> 8) }, c[2];
    (void)port;
    uint16_t crc = cx_crc16(0xFFFF, h + 2, CX_HDR_LEN - 2);
    crc = cx_crc16(crc, payload, len);
    c[0] = (uint8_t)crc; c[1] = (uint8_t)(crc >> 8);
    if (put(h, sizeof h) || (len && put(payload, len))) return;
    put(c, 2);
}

int cx_recv(int port, cx_hdr_t *h, uint8_t *buf, uint16_t cap, uint32_t first_timeout)
{
    uint8_t x[CX_HDR_LEN], c[2], drop[256];
    (void)port;
    h->type = 0; h->flags = 0; h->seq = 0; h->len = 0;
    /* the caller's timeout is in the UART code's poll iterations (HAL_MS): back to milliseconds */
    uint32_t ms = first_timeout / HAL_MS(1);
    if (first_timeout && !ms) ms = 1;
    if (get(x, 1, (int)ms) || get(x + 1, CX_HDR_LEN - 1, 5000)) return CX_RX_TIMEOUT;
    if (x[0] != CX_SYNC0 || x[1] != CX_SYNC1) return CX_RX_CRC;
    h->type = x[2]; h->flags = x[3];
    h->seq = (uint16_t)(x[4] | x[5] << 8);
    h->len = (uint16_t)(x[6] | x[7] << 8);
    if (h->len > cap) {
        for (unsigned left = h->len + 2u; left; ) {
            unsigned k = left < sizeof drop ? left : sizeof drop;
            if (get(drop, k, 5000)) return CX_RX_TIMEOUT;
            left -= k;
        }
        return CX_RX_TOOBIG;
    }
    if ((h->len && get(buf, h->len, 5000)) || get(c, 2, 5000)) return CX_RX_TIMEOUT;
    uint16_t crc = cx_crc16(0xFFFF, x + 2, CX_HDR_LEN - 2);
    crc = cx_crc16(crc, buf, h->len);
    return crc == (uint16_t)(c[0] | c[1] << 8) ? CX_OK : CX_RX_CRC;
}

int cx_wait_any(void) { return CX_PORT_PEER; }
