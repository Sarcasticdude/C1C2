/* trng_zkr.h - RISC-V Zkr entropy source (`seed` CSR 0x015, CSP-lite secure
 * core only). Behind it: ring-oscillator TRNG, SP 800-90B-style startup and
 * continuous health tests, SHA-256 conditioner (Concordia-1 src/soc/trng).
 *
 * OPST in seed[31:30]: 00 BIST (startup test / alarm), 01 WAIT (healthy, no
 * word ready), 10 ES16 (seed[15:0] valid, consumed by this read), 11 DEAD
 * (sticky fault). Only a write-form access (csrrw rd, seed, x0) is legal. */
#ifndef TRNG_ZKR_H
#define TRNG_ZKR_H
#include <stddef.h>
#include <stdint.h>

#define ZKR_OK       0
#define ZKR_DEAD    -1   /* health-test failure: never use this source again */
#define ZKR_TIMEOUT -2   /* still in BIST/WAIT after the poll budget */

typedef struct {
    uint32_t polls, bist, wait, es16, dead;
} zkr_stats_t;

extern zkr_stats_t zkr_stats;

/* fill out[0..n) with ES16 words, 2 bytes each; max_polls 0 = no limit */
int zkr_read(uint8_t *out, size_t n, uint32_t max_polls);

#endif
