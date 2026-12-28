// #ifndef AES_RVK32_H
// #define AES_RVK32_H

// #include <stdint.h>

// void aes128_enc_key_rvk32(uint32_t rk[44], const uint8_t key[16]);
// void aes128_enc_ecb_rvk32(uint8_t ct[16], const uint8_t pt[16], const uint32_t rk[44]);

// #endif // AES_RVK32_H



#ifndef AES_RVK32_H
#define AES_RVK32_H

#include <stdint.h>
#include <stddef.h>

// AES round count for each key size
#define AES128_ROUNDS     10
#define AES192_ROUNDS     12
#define AES256_ROUNDS     14

// Total round key words for each key size
#define AES128_RK_WORDS   44
#define AES192_RK_WORDS   52
#define AES256_RK_WORDS   60

// AES-128 key schedule
void aes128_enc_key_rvk32(uint32_t rk[44], const uint8_t key[16]);
void aes128_dec_key_rvk32(uint32_t rk[44], const uint8_t key[16]);

// AES-192 key schedule
void aes192_enc_key_rvk32(uint32_t rk[52], const uint8_t key[24]);
void aes192_dec_key_rvk32(uint32_t rk[52], const uint8_t key[24]);

// AES-256 key schedule
void aes256_enc_key_rvk32(uint32_t rk[60], const uint8_t key[32]);
void aes256_dec_key_rvk32(uint32_t rk[60], const uint8_t key[32]);

// AES ECB encryption
void aes128_enc_ecb_rvk32(uint8_t ct[16], const uint8_t pt[16], const uint32_t rk[44]);
void aes192_enc_ecb_rvk32(uint8_t ct[16], const uint8_t pt[16], const uint32_t rk[52]);
void aes256_enc_ecb_rvk32(uint8_t ct[16], const uint8_t pt[16], const uint32_t rk[60]);

// AES ECB decryption
void aes128_dec_ecb_rvk32(uint8_t pt[16], const uint8_t ct[16], const uint32_t rk[44]);
void aes192_dec_ecb_rvk32(uint8_t pt[16], const uint8_t ct[16], const uint32_t rk[52]);
void aes256_dec_ecb_rvk32(uint8_t pt[16], const uint8_t ct[16], const uint32_t rk[60]);

// Helper: inverse MixColumns (used in dec key schedule)
void rvk32_dec_invmc(uint32_t *v, size_t len);

#endif // AES_RVK32_H
