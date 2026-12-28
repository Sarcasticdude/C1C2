/* PC-hosted build only (the token runs inside the relay process): the token's random
 * numbers come from the operating system (upstream tools/randombytes_host.c). */
#include <stddef.h>
#include <stdint.h>
int  rng_init(void) { return 0; }
void rng_stir(uint32_t sample) { (void)sample; }
void rng_add_entropy(const uint8_t *in, size_t len) { (void)in; (void)len; }
void secure_zero(void *p, size_t n) { volatile uint8_t *v = p; while (n--) *v++ = 0; }
