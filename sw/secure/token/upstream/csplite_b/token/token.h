/* token.h - the PKCS#11 v3.2 token on the CSP-lite secure core (mbx_v2.h).
 *
 * token_dispatch() is transport-independent: on the SoC, token_main.c fills
 * a request from the mailbox registers (all pointers into NS memory, already
 * range-checked by the hardware sanitizer); on the host, the app's client
 * calls it directly (test/host builds of Phase B). */
#ifndef TOKEN_H
#define TOKEN_H
#include <stdint.h>
#include "mbx_v2.h"

typedef struct {
    uint32_t cmd;
    const volatile uint8_t *param; uint32_t param_len;
    const volatile uint8_t *tx;    uint32_t tx_len;
    volatile uint8_t       *rx;    uint32_t rx_len;
} token_req_t;

typedef struct {
    uint32_t rv;          /* CK_RV */
    uint32_t out_len;
    uint32_t arg[3];
} token_resp_t;

/* one-time start-up: DRBG (Zkr), device identity from xi, object table */
void token_init(void);
uint32_t token_status(void);
void token_dispatch(const token_req_t *q, token_resp_t *r);

#endif
