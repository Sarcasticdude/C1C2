#include "aes_rvk32.h"
#include <stdint.h>

#define DMEM_BASE 0x80040000
#define WRITE_WORD(offset, val) (*((volatile uint32_t *)(DMEM_BASE + (offset))) = (val))

int main() {
    // FIPS-197 AES-128 test vector
    uint8_t pt[16] = {
        0x00, 0x11, 0x22, 0x33,
        0x44, 0x55, 0x66, 0x77,
        0x88, 0x99, 0xAA, 0xBB,
        0xCC, 0xDD, 0xEE, 0xFF
    };
    uint8_t key[16] = {
        0x00, 0x01, 0x02, 0x03,
        0x04, 0x05, 0x06, 0x07,
        0x08, 0x09, 0x0A, 0x0B,
        0x0C, 0x0D, 0x0E, 0x0F
    };
    uint8_t expected_ct[16] = {
        0x69, 0xC4, 0xE0, 0xD8,
        0x6A, 0x7B, 0x04, 0x30,
        0xD8, 0xCD, 0xB7, 0x80,
        0x70, 0xB4, 0xC5, 0x5A
    };

    uint8_t ct[16];
    uint8_t dec[16];
    uint32_t rk_enc[AES128_RK_WORDS];
    uint32_t rk_dec[AES128_RK_WORDS];
    int pass = 1;

    aes128_enc_key_rvk32(rk_enc, key);
    aes128_enc_ecb_rvk32(ct, pt, rk_enc);

    aes128_dec_key_rvk32(rk_dec, key);
    aes128_dec_ecb_rvk32(dec, ct, rk_dec);

    for (int i = 0; i < 4; i++) {
        WRITE_WORD(0x00 + i * 4, ((uint32_t *)pt)[i]);           // plaintext
        WRITE_WORD(0x10 + i * 4, ((uint32_t *)ct)[i]);           // ciphertext
        WRITE_WORD(0x20 + i * 4, ((uint32_t *)expected_ct)[i]);  // expected ciphertext
        WRITE_WORD(0x30 + i * 4, ((uint32_t *)dec)[i]);          // decrypted plaintext
    }

    for (int i = 0; i < 16; i++) {
        if (ct[i] != expected_ct[i] || dec[i] != pt[i])
            pass = 0;
    }

    WRITE_WORD(0x40, pass);  // 1 = PASS, 0 = FAIL
    return 0;
}
