/* cx3_hs.h - CX-SC v3 handshake over the board-to-board UART (cxsc3.h,
 * cx3_proto.c; key operations behind cx3_keys.h).
 *
 * Buffers are owned by the caller so fpga1/fpga2 can alias them with the
 * data-stage buffers:
 *   big   >= 1602 B  ServerHello body (responder), then the peer's public key
 *   hs    >= 2560 B  handshake message bodies, own pk / signature
 *   frame >= 1040 B  one fragment record (1024 + tag)
 *   aux   >= 1040 B  link ACK/NACK, or the peer's next frame (implicit ACK)
 * On success the records use the application traffic keys (cx3k_seal/open)
 * and sid holds the session id; every buffer used on the way is wiped. */
#ifndef CX3_HS_H
#define CX3_HS_H
#include <stdint.h>
#include "cxsc3.h"

#define CX3_BIG_LEN   CX3_HELLO_LEN
#ifdef CX3_IDENTITY_CERT
#define CX3_HS_LEN    3840            /* a CX-Cert message (3795 B) */
#else
#define CX3_HS_LEN    2560
#endif
#define CX3_FRAME_LEN (CX3_FRAG + 16)

#ifndef T_HS_MS
#define T_HS_MS 60000u      /* one handshake flight incl. the peer's ML-DSA signing tail */
#endif

typedef struct {
    uint8_t *big, *hs, *frame, *aux;
} cx3_bufs_t;

#define CX3_FRAG_TRIES 8     /* resends of one handshake fragment (noise) */

/* results: 0 = channel up; -code = we sent alert `code`; -(0x100|code) =
 * the peer sent alert `code`; CX3_E_* = link problem (timeout / CRC) */
#define CX3_E_TIMEOUT  (-1)
#define CX3_E_LINK     (-2)     /* CRC error / unexpected frame during the handshake */
#define CX3_E_PEER_ALERT (-3)   /* internal: an alert arrived while waiting for an ACK */

/* initiator: sends M1 and runs the handshake to completion */
int cx3_handshake_initiator(const cx3_bufs_t *b, uint8_t sid[8]);
/* responder: called with the first ClientHello fragment already received
 * (header first_hdr, payload in b->frame) */
int cx3_handshake_responder(const cx3_bufs_t *b, const void *first_hdr, uint8_t sid[8]);

/* send an alert: as a record if traffic keys exist, else in the clear */
void cx3_send_alert(uint8_t code);

/* cycle counts of the last handshake (for the reports) */
typedef struct {
    uint32_t kem, sign, verify, total, keygen_dsa;
} cx3_prof_t;
extern cx3_prof_t cx3_prof;

#endif
