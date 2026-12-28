/* AES-256-GCM on the secure core, as the token firmware does it (aes32*
 * round instructions, GHASH with clmul/clmulh): known answers, then the
 * cycle cost that sets the secure zone's bulk-encryption rate.
 *
 * aes_gcm.c, aes_rvk32.c, aes_inline.h and kat_gcm.h are unchanged copies
 * from Sarcasticdude/Secure_Boot, branch demo-v5 (26031ae), firmware/src and
 * firmware/test/kat.
 * info: 0 cycles to seal 1024 B, 1 cycles to open 1024 B, 2 cycles for
 *       cx_gcm_init, 3 cycles to seal 64 B, 4 cycles to seal 4096 B,
 *       5 instructions retired sealing 1024 B */
#include "result.h"
#include <stddef.h>

void *memcpy(void *d, const void *s, size_t n) {
    uint8_t *a = d; const uint8_t *b = s;
    while (n--) *a++ = *b++;
    return d;
}
void *memset(void *d, int c, size_t n) {
    uint8_t *a = d;
    while (n--) *a++ = (uint8_t)c;
    return d;
}
int memcmp(const void *x, const void *y, size_t n) {
    const uint8_t *a = x, *b = y;
    for (; n; n--, a++, b++) if (*a != *b) return *a - *b;
    return 0;
}
void secure_zero(void *p, size_t n) {
    volatile uint8_t *a = p;
    while (n--) *a++ = 0;
}

#define KAT_RODATA
#include "aes_rvk32.c"
#include "aes_gcm.c"
#include "kat_gcm.h"

static inline uint32_t cycles(void)  { uint32_t v; __asm__ volatile("csrr %0, mcycle"   : "=r"(v)); return v; }
static inline uint32_t retired(void) { uint32_t v; __asm__ volatile("csrr %0, minstret" : "=r"(v)); return v; }

static cx_gcm_t g;
static uint8_t  buf[4096], tag[16];

int main(void)
{
    res_init();

    /* known answers: seal gives the reference ciphertext and tag, open
     * returns the plaintext, a flipped ciphertext or tag bit is rejected */
    for (unsigned i = 0; i < sizeof kat_gcm / sizeof kat_gcm[0]; i++) {
        const kat_gcm_t *v = &kat_gcm[i];
        cx_gcm_init(&g, v->key);
        memcpy(buf, v->pt, v->len);
        cx_gcm_seal(&g, v->iv, v->aad, v->aad_len, buf, v->len, tag);
        check(100 + i, memcmp(buf, v->ct, v->len) == 0 && memcmp(tag, v->tag, 16) == 0);
        check(200 + i, cx_gcm_open(&g, v->iv, v->aad, v->aad_len, buf, v->len, tag) == 0 &&
                       memcmp(buf, v->pt, v->len) == 0);
        memcpy(buf, v->ct, v->len);
        tag[i & 15] ^= 0x10;
        check(300 + i, cx_gcm_open(&g, v->iv, v->aad, v->aad_len, buf, v->len, tag) != 0);
        if (v->len) {
            memcpy(buf, v->ct, v->len);
            buf[v->len - 1] ^= 1;
            check(400 + i, cx_gcm_open(&g, v->iv, v->aad, v->aad_len, buf, v->len, v->tag) != 0);
        }
    }

    /* cost */
    static const uint8_t iv[12] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12};
    static const uint8_t aad[6] = {0xC1, 0xC2, 0, 0, 0, 1};
    uint32_t t, n;
    t = cycles(); cx_gcm_init(&g, kat_gcm[3].key); res_info(2, cycles() - t);
    for (unsigned i = 0; i < sizeof buf; i++) buf[i] = (uint8_t)(i * 7 + 1);
    t = cycles(); n = retired();
    cx_gcm_seal(&g, iv, aad, sizeof aad, buf, 1024, tag);
    res_info(5, retired() - n); res_info(0, cycles() - t);
    t = cycles();
    int ok = cx_gcm_open(&g, iv, aad, sizeof aad, buf, 1024, tag) == 0;
    res_info(1, cycles() - t);
    check(500, ok && buf[0] == 1 && buf[1023] == (uint8_t)(1023 * 7 + 1));
    t = cycles(); cx_gcm_seal(&g, iv, aad, sizeof aad, buf, 64, tag);   res_info(3, cycles() - t);
    t = cycles(); cx_gcm_seal(&g, iv, aad, sizeof aad, buf, 4096, tag); res_info(4, cycles() - t);
    check(501, cx_gcm_open(&g, iv, aad, sizeof aad, buf, 4096, tag) == 0);

    res_done();
    return 0;
}
