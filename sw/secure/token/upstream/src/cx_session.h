/* cx_session.h - per-session secure channel state shared by FPGA1 / FPGA2 */
#ifndef CX_SESSION_H
#define CX_SESSION_H
#include <stdint.h>
#include "aes_gcm.h"
#include "cx_proto.h"

#ifndef RETRY_LIMIT
#define RETRY_LIMIT 3
#endif

/* timeouts (milliseconds, converted to poll iterations by HAL_MS) */
#define T_CTRL_MS   1000u    /* simple ACK round trip                       */
#define T_DATA_MS   3000u    /* FPGA2 verify+decrypt+forward one chunk      */
#define T_KEX_MS   20000u    /* Kyber keygen / encaps / decaps on the peer  */

typedef struct {
    cx_gcm_t gcm;
    uint8_t  nonce_pfx[4];
    uint8_t  sid[CX_SID_LEN];  /* public key-confirmation value */
    uint8_t  active;
} cx_session_t;

/* key schedule: SHAKE256("CX-SC-v2" || ss) -> key(32) | nonce prefix(4) | sid(8) */
void cx_session_derive(cx_session_t *s, const uint8_t ss[32]);
void cx_session_wipe(cx_session_t *s);
void cx_make_iv(const cx_session_t *s, uint16_t seq, uint8_t iv[12]);
/* AAD = version | flags | seq(2) | plaintext length(2) */
void cx_make_aad(uint8_t aad[6], uint8_t flags, uint16_t seq, uint16_t ptlen);

/* error frame helper: payload = [code, fatal] */
void cx_send_error(int port, uint8_t code, uint8_t fatal);
#endif
