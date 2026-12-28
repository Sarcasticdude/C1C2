/* randombytes() for the host tools (ML-DSA keygen wrapper references it) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <stddef.h>
void randombytes(uint8_t *out, size_t n)
{
    FILE *f = fopen("/dev/urandom", "rb");
    if (!f || fread(out, 1, n, f) != n) abort();
    fclose(f);
}
