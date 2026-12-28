/* aes_soft.c - portable AES-256 encryption with the same API as aes_rvk32.c.
 * HOST TESTS ONLY (the FPGA build uses the Zkne instructions). */
#include <stdint.h>
#include "aes_rvk32.h"

static uint8_t sbox[256];
static void init_sbox(void)
{
    if (sbox[0]) return;
    uint8_t p = 1, q = 1;
    do {
        p = p ^ (uint8_t)(p << 1) ^ (p & 0x80 ? 0x1B : 0);
        q ^= q << 1; q ^= q << 2; q ^= q << 4; if (q & 0x80) q ^= 0x09;
        uint8_t x = q ^ (uint8_t)((q << 1) | (q >> 7)) ^ (uint8_t)((q << 2) | (q >> 6))
                      ^ (uint8_t)((q << 3) | (q >> 5)) ^ (uint8_t)((q << 4) | (q >> 4));
        sbox[p] = x ^ 0x63;
    } while (p != 1);
    sbox[0] = 0x63;
}
static uint8_t xt(uint8_t a) { return (uint8_t)((a << 1) ^ (a & 0x80 ? 0x1B : 0)); }

/* round keys stored as 240 bytes inside rk[60] */
void aes256_enc_key_rvk32(uint32_t rk[60], const uint8_t key[32])
{
    init_sbox();
    uint8_t *w = (uint8_t *)rk, rc = 1;
    for (int i = 0; i < 32; i++) w[i] = key[i];
    for (int i = 8; i < 60; i++) {
        uint8_t t[4] = { w[4*i-4], w[4*i-3], w[4*i-2], w[4*i-1] };
        if (i % 8 == 0) {
            uint8_t u = t[0];
            t[0] = sbox[t[1]] ^ rc; t[1] = sbox[t[2]]; t[2] = sbox[t[3]]; t[3] = sbox[u];
            rc = xt(rc);
        } else if (i % 8 == 4) {
            for (int k = 0; k < 4; k++) t[k] = sbox[t[k]];
        }
        for (int k = 0; k < 4; k++) w[4*i+k] = w[4*(i-8)+k] ^ t[k];
    }
}

void aes256_enc_ecb_rvk32(uint8_t ct[16], const uint8_t pt[16], const uint32_t rk[60])
{
    const uint8_t *w = (const uint8_t *)rk;
    uint8_t s[16], t[16];
    for (int i = 0; i < 16; i++) s[i] = pt[i] ^ w[i];
    for (int r = 1; r <= 14; r++) {
        for (int i = 0; i < 16; i++) t[i] = sbox[s[(i + 4 * (i % 4)) % 16]];  /* sub+shift */
        if (r != 14)
            for (int c = 0; c < 4; c++) {
                uint8_t *a = &t[4*c], a0 = a[0], a1 = a[1], a2 = a[2], a3 = a[3], x = a0^a1^a2^a3;
                a[0] ^= x ^ xt(a0 ^ a1); a[1] ^= x ^ xt(a1 ^ a2);
                a[2] ^= x ^ xt(a2 ^ a3); a[3] ^= x ^ xt(a3 ^ a0);
            }
        for (int i = 0; i < 16; i++) s[i] = t[i] ^ w[16 * r + i];
    }
    for (int i = 0; i < 16; i++) ct[i] = s[i];
}
