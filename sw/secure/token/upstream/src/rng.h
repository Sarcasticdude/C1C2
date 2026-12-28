/* rng.h - DRBG for Kyber key generation / encapsulation.
 *
 * Replaces the old randombytes() that returned a constant 0x43 (which made
 * every session derive the SAME AES key). Design:
 *   - 32-byte pool, updated with SHAKE256 (already linked for Kyber)
 *   - entropy in: (a) timing jitter = how many poll iterations each frame /
 *     idle period took to arrive (free, needs no extra hardware), and
 *     (b) 32 random bytes from the attached PC (PC1 in START, PC2 in
 *     HOST_ENTROPY), produced by the PC's OS CSPRNG
 *   - output: SHAKE256(pool || jitter || counter); pool is ratcheted after
 *     every output (forward secrecy: a later dump of RAM does not reveal
 *     earlier session keys).
 * If the bitstream ever gets a hardware TRNG (Zkr `seed` CSR), feed it in
 * through rng_add_entropy().
 */
#ifndef RNG_H
#define RNG_H
#include <stddef.h>
#include <stdint.h>

/* CSP-lite (rng_drbg.c): instantiate the CTR_DRBG from the Zkr TRNG; never
 * returns on a TRNG failure. V4 (rng.c): no-op. Call once at start-up. */
int  rng_init(void);
void rng_stir(uint32_t sample);                        /* cheap, call often */
void rng_add_entropy(const uint8_t *in, size_t len);   /* fold into pool    */
void randombytes(uint8_t *out, size_t outlen);         /* used by Kyber     */
void secure_zero(void *p, size_t n);                   /* not optimised out */

#endif
