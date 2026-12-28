/* PORT: portable C for the pqm4 m4fstack assembly routines (ntt.S comes from pq-crystals ref ntt.c). */
#include <stdint.h>
#include "params.h"
#include "reduce.h"
#include "pointwise_mont.h"
#include "vector.h"
#include "smallntt.h"

void asm_pointwise_montgomery(int32_t c[N], const int32_t a[N], const int32_t b[N]) {
  for (unsigned i = 0; i < N; i++) c[i] = mont_mul(a[i], b[i]);
}
void asm_pointwise_acc_montgomery(int32_t c[N], const int32_t a[N], const int32_t b[N]) {
  for (unsigned i = 0; i < N; i++) c[i] += mont_mul(a[i], b[i]);
}
void asm_reduce32(int32_t a[N]) { for (unsigned i = 0; i < N; i++) a[i] = reduce32(a[i]); }
void asm_caddq(int32_t a[N]) { for (unsigned i = 0; i < N; i++) a[i] = caddq(a[i]); }
void asm_freeze(int32_t a[N]) { for (unsigned i = 0; i < N; i++) a[i] = freeze(a[i]); }
unsigned int asm_rej_uniform(int32_t *a, unsigned int len, const unsigned char *buf, unsigned int buflen) {
  unsigned int ctr = 0, pos = 0;
  uint32_t t;
  while (ctr < len && pos + 3 <= buflen) {
    t = buf[pos++];
    t |= (uint32_t)buf[pos++] << 8;
    t |= (uint32_t)buf[pos++] << 16;
    t &= 0x7FFFFF;
    if (t < Q) a[ctr++] = t;
  }
  return ctr;
}
void small_basemul_c(int16_t *r, int16_t *a, const int16_t *b) {
  uint8_t pos[64];
  int8_t sgn[64];
  unsigned cnt = 0, i, j;
  for (i = 0; i < N && cnt < 64; i++)
    if (a[i]) { pos[cnt] = (uint8_t)i; sgn[cnt] = (int8_t)a[i]; cnt++; }
  for (i = 0; i < N; i++) a[i] = 0;               /* a becomes the accumulator */
  for (i = 0; i < cnt; i++) {
    unsigned p = pos[i];
    int s = sgn[i];
    for (j = 0; j < N - p; j++) a[p + j] += (int16_t)(s * b[j]);
    for (; j < N; j++) a[p + j - N] -= (int16_t)(s * b[j]);
  }
  for (i = 0; i < N; i++) r[i] = a[i];             /* r may alias b: b is no longer read */
}
