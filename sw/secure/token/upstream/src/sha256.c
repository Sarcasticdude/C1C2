#include <string.h>
#include "sha256.h"

static void wipe(void *p, size_t n)
{
    volatile uint8_t *v = (volatile uint8_t *)p;
    while (n--) *v++ = 0;
}

#if defined(__riscv) && !defined(CX_HOST_TEST) && defined(CX_CSPLITE)
/* Zknh scalar SHA-256 functions, one instruction each */
static inline uint32_t S0(uint32_t x) { uint32_t r; __asm__ ("sha256sum0 %0, %1" : "=r"(r) : "r"(x)); return r; }
static inline uint32_t S1(uint32_t x) { uint32_t r; __asm__ ("sha256sum1 %0, %1" : "=r"(r) : "r"(x)); return r; }
static inline uint32_t s0(uint32_t x) { uint32_t r; __asm__ ("sha256sig0 %0, %1" : "=r"(r) : "r"(x)); return r; }
static inline uint32_t s1(uint32_t x) { uint32_t r; __asm__ ("sha256sig1 %0, %1" : "=r"(r) : "r"(x)); return r; }
#else
#define ROR(x, n) (((x) >> (n)) | ((x) << (32 - (n))))
static inline uint32_t S0(uint32_t x) { return ROR(x, 2) ^ ROR(x, 13) ^ ROR(x, 22); }
static inline uint32_t S1(uint32_t x) { return ROR(x, 6) ^ ROR(x, 11) ^ ROR(x, 25); }
static inline uint32_t s0(uint32_t x) { return ROR(x, 7) ^ ROR(x, 18) ^ (x >> 3); }
static inline uint32_t s1(uint32_t x) { return ROR(x, 17) ^ ROR(x, 19) ^ (x >> 10); }
#endif

static const uint32_t K256[64] = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2};

static void compress(uint32_t h[8], const uint8_t *p)
{
    uint32_t w[16], a = h[0], b = h[1], c = h[2], d = h[3], e = h[4], f = h[5], g = h[6], k = h[7];
    for (int i = 0; i < 16; i++)
        w[i] = (uint32_t)p[4 * i] << 24 | (uint32_t)p[4 * i + 1] << 16 | (uint32_t)p[4 * i + 2] << 8 | p[4 * i + 3];
    for (int i = 0; i < 64; i++) {
        uint32_t wi;
        if (i < 16) {
            wi = w[i];
        } else {
            wi = s1(w[(i - 2) & 15]) + w[(i - 7) & 15] + s0(w[(i - 15) & 15]) + w[i & 15];
            w[i & 15] = wi;
        }
        uint32_t t1 = k + S1(e) + ((e & f) ^ (~e & g)) + K256[i] + wi;
        uint32_t t2 = S0(a) + ((a & b) ^ (a & c) ^ (b & c));
        k = g; g = f; f = e; e = d + t1; d = c; c = b; b = a; a = t1 + t2;
    }
    h[0] += a; h[1] += b; h[2] += c; h[3] += d; h[4] += e; h[5] += f; h[6] += g; h[7] += k;
    wipe(w, sizeof w);
}

void sha256_init(sha256_t *s)
{
    static const uint32_t iv[8] = {0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
                                   0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19};
    memcpy(s->h, iv, sizeof iv);
    s->n = 0;
}

void sha256_update(sha256_t *s, const void *in, size_t n)
{
    const uint8_t *p = in;
    size_t fill = (size_t)(s->n & 63);
    s->n += n;
    if (fill) {
        size_t k = 64 - fill < n ? 64 - fill : n;
        memcpy(s->buf + fill, p, k);
        p += k; n -= k; fill += k;
        if (fill < 64) return;
        compress(s->h, s->buf);
    }
    for (; n >= 64; p += 64, n -= 64) compress(s->h, p);
    memcpy(s->buf, p, n);
}

void sha256_final(sha256_t *s, uint8_t out[SHA256_LEN])
{
    uint64_t bits = s->n * 8;
    size_t fill = (size_t)(s->n & 63);
    s->buf[fill++] = 0x80;
    if (fill > 56) {
        memset(s->buf + fill, 0, 64 - fill);
        compress(s->h, s->buf);
        fill = 0;
    }
    memset(s->buf + fill, 0, 56 - fill);
    for (int i = 0; i < 8; i++) s->buf[56 + i] = (uint8_t)(bits >> (56 - 8 * i));
    compress(s->h, s->buf);
    for (int i = 0; i < 8; i++) {
        out[4 * i] = (uint8_t)(s->h[i] >> 24); out[4 * i + 1] = (uint8_t)(s->h[i] >> 16);
        out[4 * i + 2] = (uint8_t)(s->h[i] >> 8); out[4 * i + 3] = (uint8_t)s->h[i];
    }
    wipe(s, sizeof *s);
}

void sha256(uint8_t out[SHA256_LEN], const void *p, size_t n)
{
    sha256_t s;
    sha256_init(&s);
    sha256_update(&s, p, n);
    sha256_final(&s, out);
}

void hmac256_init(hmac256_t *h, const uint8_t *key, size_t klen)
{
    uint8_t k[64] = {0};
    if (klen > 64) sha256(k, key, klen);
    else memcpy(k, key, klen);
    for (int i = 0; i < 64; i++) k[i] ^= 0x36;
    sha256_init(&h->in);
    sha256_update(&h->in, k, 64);
    for (int i = 0; i < 64; i++) k[i] ^= 0x36 ^ 0x5c;
    sha256_init(&h->out);
    sha256_update(&h->out, k, 64);
    wipe(k, sizeof k);
}

void hmac256_update(hmac256_t *h, const void *p, size_t n) { sha256_update(&h->in, p, n); }

void hmac256_final(hmac256_t *h, uint8_t out[SHA256_LEN])
{
    uint8_t ih[SHA256_LEN];
    sha256_final(&h->in, ih);
    sha256_update(&h->out, ih, sizeof ih);
    sha256_final(&h->out, out);
    wipe(ih, sizeof ih);
}

void hmac256(uint8_t out[SHA256_LEN], const uint8_t *key, size_t klen, const void *p, size_t n)
{
    hmac256_t h;
    hmac256_init(&h, key, klen);
    hmac256_update(&h, p, n);
    hmac256_final(&h, out);
}

void hkdf256_extract(uint8_t prk[SHA256_LEN], const uint8_t *salt, size_t slen, const uint8_t *ikm, size_t ilen)
{
    static const uint8_t zero[SHA256_LEN];
    if (!salt || !slen) { salt = zero; slen = sizeof zero; }   /* RFC 5869 2.2 */
    hmac256(prk, salt, slen, ikm, ilen);
}

void hkdf256_expand(uint8_t *out, size_t olen, const uint8_t prk[SHA256_LEN], const uint8_t *info, size_t ilen)
{
    uint8_t t[SHA256_LEN];
    uint8_t ctr = 1;
    size_t tlen = 0;
    while (olen) {
        hmac256_t h;
        hmac256_init(&h, prk, SHA256_LEN);
        hmac256_update(&h, t, tlen);
        hmac256_update(&h, info, ilen);
        hmac256_update(&h, &ctr, 1);
        hmac256_final(&h, t);
        tlen = SHA256_LEN;
        size_t k = olen < SHA256_LEN ? olen : SHA256_LEN;
        memcpy(out, t, k);
        out += k; olen -= k; ctr++;
    }
    wipe(t, sizeof t);
}
