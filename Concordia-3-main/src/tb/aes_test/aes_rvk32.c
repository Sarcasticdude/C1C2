#include "aes_rvk32.h"
#include "aes_inline.h"
#include <stdint.h>


// Converts 4 bytes into little-endian 32-bit word
static inline uint32_t get32u_le(const uint8_t *b) {
    return ((uint32_t)b[0])       |
           ((uint32_t)b[1] << 8)  |
           ((uint32_t)b[2] << 16) |
           ((uint32_t)b[3] << 24);
}

// Writes 32-bit word into 4 bytes (little-endian)
static inline void put32u_le(uint8_t *b, uint32_t v) {
    b[0] = v;
    b[1] = (v >> 8 );
    b[2] = (v >> 16);
    b[3] = (v >> 24);
}

void aes128_enc_key_rvk32(uint32_t rk[44], const uint8_t key[16]) {
    const uint8_t rcon[] = {
        0x01, 0x02, 0x04, 0x08,
        0x10, 0x20, 0x40, 0x80,
        0x1B, 0x36
    };
    uint32_t t0, t1, t2, t3, tr;
    const uint32_t *rke = &rk[44 - 4];
    const uint8_t *rc = rcon;

    t0 = get32u_le(key);
    t1 = get32u_le(key + 4);
    t2 = get32u_le(key + 8);
    t3 = get32u_le(key + 12);

    while (1) {
        rk[0] = t0;
        rk[1] = t1;
        rk[2] = t2;
        rk[3] = t3;

        if (rk == rke)
            return;
        rk += 4;

        t0 ^= *rc++;
        tr = (t3 >> 8) | (t3 << 24);
        t0 = aes32esi(t0, tr, 0);
        t0 = aes32esi(t0, tr, 1);
        t0 = aes32esi(t0, tr, 2);
        t0 = aes32esi(t0, tr, 3);
        t1 ^= t0;
        t2 ^= t1;
        t3 ^= t2;
    }
}

void aes128_enc_ecb_rvk32(uint8_t ct[16], const uint8_t pt[16], const uint32_t rk[44]) {
    uint32_t t0, t1, t2, t3;
    t0 = get32u_le(pt)     ^ rk[0];
    t1 = get32u_le(pt + 4) ^ rk[1];
    t2 = get32u_le(pt + 8) ^ rk[2];
    t3 = get32u_le(pt + 12)^ rk[3];

    for (int r = 1; r < 10; r++) {
        uint32_t s0 = aes32esmi(0, t0, 0);
        s0 = aes32esmi(s0, t1, 1);
        s0 = aes32esmi(s0, t2, 2);
        s0 = aes32esmi(s0, t3, 3);
        uint32_t s1 = aes32esmi(0, t1, 0);
        s1 = aes32esmi(s1, t2, 1);
        s1 = aes32esmi(s1, t3, 2);
        s1 = aes32esmi(s1, t0, 3);
        uint32_t s2 = aes32esmi(0, t2, 0);
        s2 = aes32esmi(s2, t3, 1);
        s2 = aes32esmi(s2, t0, 2);
        s2 = aes32esmi(s2, t1, 3);
        uint32_t s3 = aes32esmi(0, t3, 0);
        s3 = aes32esmi(s3, t0, 1);
        s3 = aes32esmi(s3, t1, 2);
        s3 = aes32esmi(s3, t2, 3);
        t0 = s0 ^ rk[r*4 + 0];
        t1 = s1 ^ rk[r*4 + 1];
        t2 = s2 ^ rk[r*4 + 2];
        t3 = s3 ^ rk[r*4 + 3];
    }

    t0 = aes32esi(t0, t1, 0);
    t0 = aes32esi(t0, t2, 1);
    t0 = aes32esi(t0, t3, 2);
    t0 = aes32esi(t0, t0, 3);
    t0 ^= rk[40];
    t1 = aes32esi(t1, t2, 0);
    t1 = aes32esi(t1, t3, 1);
    t1 = aes32esi(t1, t0, 2);
    t1 = aes32esi(t1, t1, 3);
    t1 ^= rk[41];
    t2 = aes32esi(t2, t3, 0);
    t2 = aes32esi(t2, t0, 1);
    t2 = aes32esi(t2, t1, 2);
    t2 = aes32esi(t2, t2, 3);
    t2 ^= rk[42];
    t3 = aes32esi(t3, t0, 0);
    t3 = aes32esi(t3, t1, 1);
    t3 = aes32esi(t3, t2, 2);
    t3 = aes32esi(t3, t3, 3);
    t3 ^= rk[43];

    put32u_le(ct,      t0);
    put32u_le(ct + 4,  t1);
    put32u_le(ct + 8,  t2);
    put32u_le(ct + 12, t3);
}
