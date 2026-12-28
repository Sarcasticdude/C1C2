#ifndef RANDOMBYTES_H
#define RANDOMBYTES_H

#include <stddef.h>
#include <stdint.h>

// Fills 'out' with 'outlen' pseudo-random bytes
void randombytes(uint8_t *out, size_t outlen);

#endif // RANDOMBYTES_H