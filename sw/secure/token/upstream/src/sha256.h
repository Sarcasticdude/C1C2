/* sha256.h - SHA-256 (FIPS 180-4), HMAC-SHA-256 (FIPS 198-1) and HKDF
 * (RFC 5869 / SP 800-56C Rev.2 two-step KDF). On CSP-lite the compression
 * function uses the Zknh instructions sha256sum0/1, sha256sig0/1. */
#ifndef SHA256_H
#define SHA256_H
#include <stddef.h>
#include <stdint.h>

#define SHA256_LEN 32

typedef struct {
    uint32_t h[8];
    uint64_t n;            /* bytes absorbed */
    uint8_t  buf[64];
} sha256_t;

void sha256_init(sha256_t *s);
void sha256_update(sha256_t *s, const void *p, size_t n);
void sha256_final(sha256_t *s, uint8_t out[SHA256_LEN]);   /* s stays usable only after init */
void sha256(uint8_t out[SHA256_LEN], const void *p, size_t n);

typedef struct { sha256_t in, out; } hmac256_t;
void hmac256_init(hmac256_t *h, const uint8_t *key, size_t klen);
void hmac256_update(hmac256_t *h, const void *p, size_t n);
void hmac256_final(hmac256_t *h, uint8_t out[SHA256_LEN]);
void hmac256(uint8_t out[SHA256_LEN], const uint8_t *key, size_t klen, const void *p, size_t n);

/* HKDF-Extract(salt, ikm) -> prk; HKDF-Expand(prk, info, L <= 255*32) */
void hkdf256_extract(uint8_t prk[SHA256_LEN], const uint8_t *salt, size_t slen, const uint8_t *ikm, size_t ilen);
void hkdf256_expand(uint8_t *out, size_t olen, const uint8_t prk[SHA256_LEN], const uint8_t *info, size_t ilen);

#endif
