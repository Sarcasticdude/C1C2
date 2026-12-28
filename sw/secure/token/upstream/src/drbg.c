/* drbg.c - SP 800-90A CTR_DRBG (AES-256, derivation function), see drbg.h.
 * Section numbers refer to SP 800-90A Rev.1. */
#include <string.h>
#include "drbg.h"
#include "aes_rvk32.h"
#include "rng.h"            /* secure_zero */

/* x = AES-256(key, x) for each 16-byte block; key schedule per call */
static void aes_blocks(const uint8_t key[32], uint8_t *x, size_t nblk)
{
    uint32_t rk[60];
    aes256_enc_key_rvk32(rk, key);
    for (size_t i = 0; i < nblk; i++) aes256_enc_ecb_rvk32(x + 16 * i, x + 16 * i, rk);
    secure_zero(rk, sizeof rk);
}

static void inc128(uint8_t v[16])
{
    for (int i = 15; i >= 0; i--)
        if (++v[i]) break;
}

/* 10.3.2 Block_Cipher_df(input_string = in[0] || in[1] || in[2], 384 bits).
 * S = L || N || input || 0x80 || 0-pad; BCC = CBC-MAC with chaining value
 * starting at 0, over IV_i || S for i = 0, 1, 2. The input is streamed, so
 * no copy of S is needed. */
static void block_cipher_df(const drbg_buf_t in[3], uint8_t out[DRBG_SEEDLEN])
{
    static const uint8_t df_key[32] = {
        0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f,
        0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f};
    uint32_t rk[60];
    uint8_t temp[DRBG_SEEDLEN];
    uint32_t L = 0;
    for (int s = 0; s < 3; s++) L += (uint32_t)in[s].n;
    const uint32_t N = DRBG_SEEDLEN;

    aes256_enc_key_rvk32(rk, df_key);
    for (uint32_t i = 0; i < DRBG_SEEDLEN / 16; i++) {
        uint8_t chain[16] = { 0 }, blk[16];
        size_t fill = 0;
        /* IV_i = i || 0^96 is the first block */
        memset(blk, 0, 16);
        blk[0] = (uint8_t)(i >> 24); blk[1] = (uint8_t)(i >> 16); blk[2] = (uint8_t)(i >> 8); blk[3] = (uint8_t)i;
        for (int j = 0; j < 16; j++) chain[j] ^= blk[j];
        aes256_enc_ecb_rvk32(chain, chain, rk);
        /* then S, byte by byte */
        uint8_t hdr[8] = { (uint8_t)(L >> 24), (uint8_t)(L >> 16), (uint8_t)(L >> 8), (uint8_t)L,
                           (uint8_t)(N >> 24), (uint8_t)(N >> 16), (uint8_t)(N >> 8), (uint8_t)N };
        const drbg_buf_t seg[5] = { { hdr, 8 }, in[0], in[1], in[2], { (const uint8_t *)"\x80", 1 } };
        for (int s = 0; s < 5; s++)
            for (size_t k = 0; k < seg[s].n; k++) {
                chain[fill++] ^= seg[s].p[k];
                if (fill == 16) { aes256_enc_ecb_rvk32(chain, chain, rk); fill = 0; }
            }
        if (fill) aes256_enc_ecb_rvk32(chain, chain, rk);   /* zero padding */
        memcpy(temp + 16 * i, chain, 16);
        secure_zero(chain, sizeof chain);
    }
    /* K = leftmost 256 bits of temp, X = next 128; out = E(K,X) chained */
    aes256_enc_key_rvk32(rk, temp);
    uint8_t x[16];
    memcpy(x, temp + 32, 16);
    for (int i = 0; i < DRBG_SEEDLEN / 16; i++) {
        aes256_enc_ecb_rvk32(x, x, rk);
        memcpy(out + 16 * i, x, 16);
    }
    secure_zero(rk, sizeof rk);
    secure_zero(temp, sizeof temp);
    secure_zero(x, sizeof x);
}

/* 10.2.1.2 CTR_DRBG_Update */
static void drbg_update(drbg_t *d, const uint8_t provided[DRBG_SEEDLEN])
{
    uint8_t temp[DRBG_SEEDLEN];
    for (int i = 0; i < DRBG_SEEDLEN / 16; i++) {
        inc128(d->v);
        memcpy(temp + 16 * i, d->v, 16);
    }
    aes_blocks(d->key, temp, DRBG_SEEDLEN / 16);
    for (int i = 0; i < DRBG_SEEDLEN; i++) temp[i] ^= provided[i];
    memcpy(d->key, temp, 32);
    memcpy(d->v, temp + 32, 16);
    secure_zero(temp, sizeof temp);
}

/* 10.2.1.3.2 */
void drbg_instantiate(drbg_t *d, const uint8_t *entropy, size_t elen,
                      const uint8_t *nonce, size_t nlen,
                      const uint8_t *perso, size_t plen)
{
    const drbg_buf_t in[3] = { { entropy, elen }, { nonce, nlen }, { perso, plen } };
    uint8_t seed[DRBG_SEEDLEN];
    block_cipher_df(in, seed);
    memset(d->key, 0, sizeof d->key);
    memset(d->v, 0, sizeof d->v);
    drbg_update(d, seed);
    d->reseed_counter = 1;
    d->instantiated = 1;
    secure_zero(seed, sizeof seed);
}

/* 10.2.1.4.2 */
void drbg_reseed(drbg_t *d, const uint8_t *entropy, size_t elen,
                 const uint8_t *addin, size_t alen)
{
    const drbg_buf_t in[3] = { { entropy, elen }, { addin, alen }, { 0, 0 } };
    uint8_t seed[DRBG_SEEDLEN];
    block_cipher_df(in, seed);
    drbg_update(d, seed);
    d->reseed_counter = 1;
    secure_zero(seed, sizeof seed);
}

/* 10.2.1.5.2 */
int drbg_generate(drbg_t *d, uint8_t *out, size_t outlen,
                  const uint8_t *addin, size_t alen)
{
    uint8_t a[DRBG_SEEDLEN] = { 0 }, blk[16];
    uint32_t rk[60];
    if (!d->instantiated || outlen > DRBG_MAX_REQUEST) return -1;
    if (alen) {
        const drbg_buf_t in[3] = { { addin, alen }, { 0, 0 }, { 0, 0 } };
        block_cipher_df(in, a);
        drbg_update(d, a);
    }
    aes256_enc_key_rvk32(rk, d->key);
    while (outlen) {
        size_t k = outlen < 16 ? outlen : 16;
        inc128(d->v);
        aes256_enc_ecb_rvk32(blk, d->v, rk);
        memcpy(out, blk, k);
        out += k; outlen -= k;
    }
    drbg_update(d, a);
    d->reseed_counter++;
    secure_zero(rk, sizeof rk);
    secure_zero(blk, sizeof blk);
    secure_zero(a, sizeof a);
    return 0;
}

void drbg_uninstantiate(drbg_t *d) { secure_zero(d, sizeof *d); }
