/* rng_app.c - rng.h on the Phase B application core. The app core has no
 * TRNG and holds no keys: randomness comes from the token (C_GenerateRandom,
 * via cx3k_random), so the RNG entry points used by the shared protocol code
 * are no-ops here and secure_zero is a plain volatile wipe. */
#include "rng.h"

int  rng_init(void) { return 0; }
void rng_stir(uint32_t sample) { (void)sample; }
void rng_add_entropy(const uint8_t *in, size_t len) { (void)in; (void)len; }
void randombytes(uint8_t *out, size_t outlen) { (void)out; (void)outlen; for (;;) {} }   /* never used here */

void secure_zero(void *p, size_t n)
{
    volatile uint8_t *v = (volatile uint8_t *)p;
    while (n--) *v++ = 0;
}
