#ifndef SMALLNTT_H
#define SMALLNTT_H
#include <stdint.h>
#include "params.h"
/* PORT: pqm4 computes c*s1 / c*s2 with a 16-bit NTT mod 769 in M4 asm.
 * Portable replacement: keep the "NTT domain" = normal domain (no-op transforms)
 * and do an exact sparse negacyclic schoolbook in small_basemul (c has TAU=39
 * nonzero +-1 coefficients, s in [-ETA,ETA], so |c*s| <= 78 fits int16). The
 * product is accumulated in the a-buffer (c is first compacted into a 39-entry
 * list) so the in-place aliasing of r and b used by poly_small_basemul_invntt
 * stays legal and no extra 512 B buffer is needed. */
#define small_ntt(a) ((void)(a))
#define small_invntt_tomont(a) ((void)(a))
#define small_basemul_c DILITHIUM_NAMESPACE(small_basemul_c)
void small_basemul_c(int16_t *r, int16_t *a, const int16_t *b);
#define small_basemul(r, a, b) small_basemul_c(r, (int16_t *)(a), b)
#endif
