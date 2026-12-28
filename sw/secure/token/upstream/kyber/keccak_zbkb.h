#ifndef KECCAK_ZBKB_H
#define KECCAK_ZBKB_H
#include <stdint.h>
/* Keccak-f[1600] on the standard uint64_t[25] state (RV32 Zbkb, bit-interleaved) */
void keccakf1600_zbkb(uint64_t st[25]);
#endif
