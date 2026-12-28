/* aes_gcm.h - AES-256-GCM (NIST SP 800-38D) on top of the Zkne AES core.
 *
 * Replaces AES-256-ECB for the FPGA1 -> FPGA2 data link:
 *   - CTR mode: no padding, identical plaintext blocks no longer give
 *     identical ciphertext blocks (ECB leaks image structure - see the
 *     "ECB penguin")
 *   - GHASH tag: any modified/injected/replayed byte is detected, and
 *     FPGA2 checks the tag BEFORE it decrypts or forwards anything.
 * GHASH: with CX_GHASH_CLMUL (CSP-lite: Zbkc clmul/clmulh + Zbkb brev8) a
 * Karatsuba carry-less multiply, constant time and table-free. Otherwise the
 * 4-bit (Shoup) table method: 256 B table per key (the old SoC has no data
 * cache, so the look-ups take constant time there).
 * Only AES *encryption* is used (CTR), so FPGA2 no longer needs AES-dec.
 */
#ifndef AES_GCM_H
#define AES_GCM_H
#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint32_t rk[60];        /* AES-256 encryption round keys */
#ifdef CX_GHASH_CLMUL
    uint32_t H[4];          /* hash key, bit-reflected words (see aes_gcm.c) */
#else
    uint64_t HL[16], HH[16];/* GHASH multiplication table    */
#endif
} cx_gcm_t;

void cx_gcm_init(cx_gcm_t *g, const uint8_t key[32]);
void cx_gcm_wipe(cx_gcm_t *g);

/* in-place encrypt buf[0..len) and write the 16-byte tag */
void cx_gcm_seal(const cx_gcm_t *g, const uint8_t iv[12],
                 const uint8_t *aad, size_t aad_len,
                 uint8_t *buf, size_t len, uint8_t tag[16]);

/* verify tag first; only if valid, decrypt in place. 0 = ok, -1 = forged */
int  cx_gcm_open(const cx_gcm_t *g, const uint8_t iv[12],
                 const uint8_t *aad, size_t aad_len,
                 uint8_t *buf, size_t len, const uint8_t tag[16]);
#endif
