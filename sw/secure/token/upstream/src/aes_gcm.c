#include "aes_gcm.h"
#include "aes_rvk32.h"
#include "rng.h"            /* secure_zero */

#ifdef CX_GHASH_CLMUL
/* GHASH with carry-less multiplication (Zbkc) - constant time, no table.
 *
 * GCM numbers bits from the MSB of byte 0 (b0 = coefficient of x^0). brev8
 * (Zbkb) reverses the bits of every byte, so after brev8 of a little-endian
 * word, bit i of word j is coefficient x^(32j+i): plain polynomial order, and
 * clmul/clmulh compute ordinary products. Multiply: 128x128 Karatsuba over
 * 64-bit halves, each 64x64 again Karatsuba over 32-bit words (9 clmul +
 * 9 clmulh). Reduce mod x^128 + x^7 + x^2 + x + 1. */
#if defined(__riscv) && !defined(CX_HOST_TEST)
static inline uint32_t clmul(uint32_t a, uint32_t b)
{ uint32_t r; __asm__ ("clmul %0, %1, %2" : "=r"(r) : "r"(a), "r"(b)); return r; }
static inline uint32_t clmulh(uint32_t a, uint32_t b)
{ uint32_t r; __asm__ ("clmulh %0, %1, %2" : "=r"(r) : "r"(a), "r"(b)); return r; }
static inline uint32_t brev8(uint32_t a)
{ uint32_t r; __asm__ ("brev8 %0, %1" : "=r"(r) : "r"(a)); return r; }
#else
static uint32_t clmul(uint32_t a, uint32_t b)
{ uint32_t r = 0; for (int i = 0; i < 32; i++) r ^= ((b >> i) & 1) ? a << i : 0; return r; }
static uint32_t clmulh(uint32_t a, uint32_t b)
{ uint32_t r = 0; for (int i = 1; i < 32; i++) r ^= ((b >> i) & 1) ? a >> (32 - i) : 0; return r; }
static uint32_t brev8(uint32_t a)
{
    a = ((a >> 1) & 0x55555555u) | ((a & 0x55555555u) << 1);
    a = ((a >> 2) & 0x33333333u) | ((a & 0x33333333u) << 2);
    return ((a >> 4) & 0x0F0F0F0Fu) | ((a & 0x0F0F0F0Fu) << 4);
}
#endif

static uint32_t ld32le(const uint8_t *p)
{ return (uint32_t)p[0] | (uint32_t)p[1] << 8 | (uint32_t)p[2] << 16 | (uint32_t)p[3] << 24; }
static void st32le(uint8_t *p, uint32_t v)
{ p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); p[2] = (uint8_t)(v >> 16); p[3] = (uint8_t)(v >> 24); }
static void st64be(uint8_t *p, uint64_t v)
{
    for (int i = 7; i >= 0; i--) { p[i] = (uint8_t)v; v >>= 8; }
}

/* r[0..3] = (a1:a0) * (b1:b0), 64x64 -> 128 */
static void mul64(uint32_t r[4], uint32_t a0, uint32_t a1, uint32_t b0, uint32_t b1)
{
    uint32_t l = clmul(a0, b0), lh = clmulh(a0, b0);
    uint32_t h = clmul(a1, b1), hh = clmulh(a1, b1);
    uint32_t m = clmul(a0 ^ a1, b0 ^ b1) ^ l ^ h;
    uint32_t mh = clmulh(a0 ^ a1, b0 ^ b1) ^ lh ^ hh;
    r[0] = l; r[1] = lh ^ m; r[2] = h ^ mh; r[3] = hh;
}

/* y = y * H mod (x^128 + x^7 + x^2 + x + 1) */
static void gmul(const cx_gcm_t *g, uint32_t y[4])
{
    const uint32_t *h = g->H;
    uint32_t L[4], Hi[4], M[4], r[8];
    mul64(L, y[0], y[1], h[0], h[1]);
    mul64(Hi, y[2], y[3], h[2], h[3]);
    mul64(M, y[0] ^ y[2], y[1] ^ y[3], h[0] ^ h[2], h[1] ^ h[3]);
    for (int i = 0; i < 4; i++) M[i] ^= L[i] ^ Hi[i];
    r[0] = L[0];         r[1] = L[1];
    r[2] = L[2] ^ M[0];  r[3] = L[3] ^ M[1];
    r[4] = Hi[0] ^ M[2]; r[5] = Hi[1] ^ M[3];
    r[6] = Hi[2];        r[7] = Hi[3];
    /* fold T = r[4..7] (x^128..x^255): x^128 = x^7 + x^2 + x + 1. The bits
     * shifted past x^255 (ov, at most x^128..x^134) are folded once more. */
    uint32_t ov = (r[7] >> 31) ^ (r[7] >> 30) ^ (r[7] >> 25);
    uint32_t prev = 0;
    for (int i = 0; i < 4; i++) {
        uint32_t t = r[4 + i];
        y[i] = r[i] ^ t ^ (t << 1 | prev >> 31) ^ (t << 2 | prev >> 30) ^ (t << 7 | prev >> 25);
        prev = t;
    }
    y[0] ^= ov ^ (ov << 1) ^ (ov << 2) ^ (ov << 7);
}

void cx_gcm_init(cx_gcm_t *g, const uint8_t key[32])
{
    uint8_t h[16] = { 0 };
    aes256_enc_key_rvk32(g->rk, key);
    aes256_enc_ecb_rvk32(h, h, g->rk);           /* H = E_K(0^128) */
    for (int i = 0; i < 4; i++) g->H[i] = brev8(ld32le(h + 4 * i));
    secure_zero(h, sizeof h);
}

void cx_gcm_wipe(cx_gcm_t *g) { secure_zero(g, sizeof *g); }

static void ghash_update(const cx_gcm_t *g, uint32_t y[4], const uint8_t *p, size_t n)
{
    uint8_t blk[16];
    while (n) {
        const uint8_t *b = p;
        size_t k = n < 16 ? n : 16;
        if (k < 16) {
            for (size_t i = 0; i < 16; i++) blk[i] = i < k ? p[i] : 0;
            b = blk;
        }
        for (int i = 0; i < 4; i++) y[i] ^= brev8(ld32le(b + 4 * i));
        gmul(g, y);
        p += k; n -= k;
    }
}

static void ghash_final(uint32_t y[4], uint8_t out[16])
{
    for (int i = 0; i < 4; i++) st32le(out + 4 * i, brev8(y[i]));
}
#else
static uint64_t ld64be(const uint8_t *p)
{
    uint64_t v = 0;
    for (int i = 0; i < 8; i++) v = (v << 8) | p[i];
    return v;
}
static void st64be(uint8_t *p, uint64_t v)
{
    for (int i = 7; i >= 0; i--) { p[i] = (uint8_t)v; v >>= 8; }
}

void cx_gcm_init(cx_gcm_t *g, const uint8_t key[32])
{
    uint8_t h[16] = { 0 };
    uint64_t vh, vl;
    int i, j;

    aes256_enc_key_rvk32(g->rk, key);
    aes256_enc_ecb_rvk32(h, h, g->rk);           /* H = E_K(0^128) */
    vh = ld64be(h);
    vl = ld64be(h + 8);

    g->HL[8] = vl; g->HH[8] = vh;
    g->HL[0] = 0;  g->HH[0] = 0;
    for (i = 4; i > 0; i >>= 1) {
        uint32_t T = (uint32_t)(vl & 1) * 0xE1000000u;
        vl = (vh << 63) | (vl >> 1);
        vh = (vh >> 1) ^ ((uint64_t)T << 32);
        g->HL[i] = vl; g->HH[i] = vh;
    }
    for (i = 2; i <= 8; i *= 2) {
        vh = g->HH[i]; vl = g->HL[i];
        for (j = 1; j < i; j++) {
            g->HH[i + j] = vh ^ g->HH[j];
            g->HL[i + j] = vl ^ g->HL[j];
        }
    }
    secure_zero(h, sizeof h);
}

void cx_gcm_wipe(cx_gcm_t *g) { secure_zero(g, sizeof *g); }

static const uint16_t last4[16] = {
    0x0000, 0x1c20, 0x3840, 0x2460, 0x7080, 0x6ca0, 0x48c0, 0x54e0,
    0xe100, 0xfd20, 0xd940, 0xc560, 0x9180, 0x8da0, 0xa9c0, 0xb5e0
};

/* x = x * H in GF(2^128) */
static void gmul(const cx_gcm_t *g, uint8_t x[16])
{
    uint8_t lo = x[15] & 0x0F, hi, rem;
    uint64_t zh = g->HH[lo], zl = g->HL[lo];
    for (int i = 15; i >= 0; i--) {
        lo = x[i] & 0x0F;
        hi = (x[i] >> 4) & 0x0F;
        if (i != 15) {
            rem = (uint8_t)(zl & 0x0F);
            zl = (zh << 60) | (zl >> 4);
            zh = (zh >> 4) ^ ((uint64_t)last4[rem] << 48);
            zh ^= g->HH[lo]; zl ^= g->HL[lo];
        }
        rem = (uint8_t)(zl & 0x0F);
        zl = (zh << 60) | (zl >> 4);
        zh = (zh >> 4) ^ ((uint64_t)last4[rem] << 48);
        zh ^= g->HH[hi]; zl ^= g->HL[hi];
    }
    st64be(x, zh);
    st64be(x + 8, zl);
}

static void ghash_update(const cx_gcm_t *g, uint8_t y[16], const uint8_t *p, size_t n)
{
    while (n) {
        size_t k = n < 16 ? n : 16;
        for (size_t i = 0; i < k; i++) y[i] ^= p[i];
        gmul(g, y);
        p += k; n -= k;
    }
}

static void ghash_final(uint8_t y[16], uint8_t out[16])
{
    for (int i = 0; i < 16; i++) out[i] = y[i];
}
#endif

static void ctr_xor(const cx_gcm_t *g, const uint8_t iv[12], uint8_t *buf, size_t len)
{
    uint8_t cb[16], ks[16];
    uint32_t c = 2;                                /* counter 1 is for the tag */
    for (int i = 0; i < 12; i++) cb[i] = iv[i];
    while (len) {
        cb[12] = (uint8_t)(c >> 24); cb[13] = (uint8_t)(c >> 16);
        cb[14] = (uint8_t)(c >> 8);  cb[15] = (uint8_t)c;
        aes256_enc_ecb_rvk32(ks, cb, g->rk);
        size_t k = len < 16 ? len : 16;
        for (size_t i = 0; i < k; i++) buf[i] ^= ks[i];
        buf += k; len -= k; c++;
    }
    secure_zero(ks, sizeof ks);
}

static void compute_tag(const cx_gcm_t *g, const uint8_t iv[12],
                        const uint8_t *aad, size_t aad_len,
                        const uint8_t *ct, size_t len, uint8_t tag[16])
{
#ifdef CX_GHASH_CLMUL
    uint32_t y[4] = { 0 };
#else
    uint8_t y[16] = { 0 };
#endif
    uint8_t lens[16], j0[16], s[16];
    ghash_update(g, y, aad, aad_len);
    ghash_update(g, y, ct, len);
    st64be(lens, (uint64_t)aad_len * 8);
    st64be(lens + 8, (uint64_t)len * 8);
    ghash_update(g, y, lens, 16);
    for (int i = 0; i < 12; i++) j0[i] = iv[i];
    j0[12] = 0; j0[13] = 0; j0[14] = 0; j0[15] = 1;
    aes256_enc_ecb_rvk32(j0, j0, g->rk);
    ghash_final(y, s);
    for (int i = 0; i < 16; i++) tag[i] = s[i] ^ j0[i];
}

void cx_gcm_seal(const cx_gcm_t *g, const uint8_t iv[12],
                 const uint8_t *aad, size_t aad_len,
                 uint8_t *buf, size_t len, uint8_t tag[16])
{
    ctr_xor(g, iv, buf, len);
    compute_tag(g, iv, aad, aad_len, buf, len, tag);
}

int cx_gcm_open(const cx_gcm_t *g, const uint8_t iv[12],
                const uint8_t *aad, size_t aad_len,
                uint8_t *buf, size_t len, const uint8_t tag[16])
{
    uint8_t t[16], diff = 0;
    compute_tag(g, iv, aad, aad_len, buf, len, t);
    for (int i = 0; i < 16; i++) diff |= (uint8_t)(t[i] ^ tag[i]);  /* constant time */
    secure_zero(t, sizeof t);
    if (diff) return -1;              /* never release unauthenticated plaintext */
    ctr_xor(g, iv, buf, len);
    return 0;
}
