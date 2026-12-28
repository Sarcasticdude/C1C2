/* Stand-in for the token firmware's rng.h: aes_gcm.c only needs secure_zero. */
#ifndef RNG_H
#define RNG_H
#include <stddef.h>
void secure_zero(void *p, size_t n);
#endif
