/* mldsa44.h - the ML-DSA-44 (FIPS 204) interface used by the Demo V5
 * firmware. Self-contained (no params.h), so it can be included next to the
 * Kyber headers, which define the same CRYPTO_* names with other values. */
#ifndef MLDSA44_H
#define MLDSA44_H
#include <stddef.h>
#include <stdint.h>

#define MLDSA44_PUBLICKEYBYTES 1312
#define MLDSA44_SECRETKEYBYTES 2560
#define MLDSA44_SIGBYTES       2420
#define MLDSA44_SEEDBYTES      32     /* xi: everything is derived from it */
#define MLDSA44_RNDBYTES       32

/* KeyGen_internal from xi (FIPS 204 Alg. 6) */
int crypto_sign_keypair_seed(uint8_t *pk, uint8_t *sk, const uint8_t seed[MLDSA44_SEEDBYTES]);
/* KeyGen with xi from randombytes() */
int crypto_sign_keypair(uint8_t *pk, uint8_t *sk);
/* ML-DSA.Sign, pure, ctx up to 255 B; rnd NULL = randombytes() (hedged),
 * all-zero rnd = deterministic. 0 = ok */
int crypto_sign_signature_ctx_rnd(uint8_t *sig, size_t *siglen, const uint8_t *m, size_t mlen,
                                  const uint8_t *ctx, size_t ctxlen, const uint8_t *rnd, const uint8_t *sk);
int crypto_sign_signature_ctx(uint8_t *sig, size_t *siglen, const uint8_t *m, size_t mlen,
                              const uint8_t *ctx, size_t ctxlen, const uint8_t *sk);
/* ML-DSA.Verify, pure. 0 = valid, -1 = invalid */
int crypto_sign_verify_ctx(const uint8_t *sig, size_t siglen, const uint8_t *m, size_t mlen,
                           const uint8_t *ctx, size_t ctxlen, const uint8_t *pk);
#endif
