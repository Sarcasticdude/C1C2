/* drbg.h - NIST SP 800-90A Rev.1 CTR_DRBG, AES-256, with derivation function,
 * no prediction resistance (reseeding is the caller's choice).
 * The AES block cipher is the Zkne code (aes_rvk32.c). */
#ifndef DRBG_H
#define DRBG_H
#include <stddef.h>
#include <stdint.h>

#define DRBG_SEEDLEN 48           /* 384 bits = keylen + blocklen */
#define DRBG_MAX_REQUEST 65536u   /* bytes per generate call (90A: <= 2^19 bits) */

typedef struct {
    uint8_t  key[32];
    uint8_t  v[16];
    uint32_t reseed_counter;
    uint32_t instantiated;
} drbg_t;

/* one input string made of up to 3 pieces (entropy || nonce || perso, ...) */
typedef struct { const uint8_t *p; size_t n; } drbg_buf_t;

void drbg_instantiate(drbg_t *d, const uint8_t *entropy, size_t elen,
                      const uint8_t *nonce, size_t nlen,
                      const uint8_t *perso, size_t plen);
void drbg_reseed(drbg_t *d, const uint8_t *entropy, size_t elen,
                 const uint8_t *addin, size_t alen);
/* 0 = ok, -1 = not instantiated / request too large */
int  drbg_generate(drbg_t *d, uint8_t *out, size_t outlen,
                   const uint8_t *addin, size_t alen);
void drbg_uninstantiate(drbg_t *d);

#endif
