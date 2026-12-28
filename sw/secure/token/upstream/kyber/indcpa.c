/* indcpa.c - ML-KEM (FIPS 203) K-PKE, stack-streamed.
 *
 * Same arithmetic, in the same order, as the pq-crystals reference this file
 * replaces (V4: pq-crystals `standard` + ChipXPRT NTT custom instructions),
 * so all outputs are bit-identical (ACVP ML-KEM vectors in test/kat), but no
 * K x K matrix, no unpacked key vectors and no ciphertext copy are kept:
 *  - A / A^T is generated one polynomial at a time (one SHAKE128 block buffer)
 *    and consumed immediately (row_acc),
 *  - s and t are unpacked from the packed keys one polynomial at a time,
 *  - u is compressed straight into the ciphertext row by row,
 *  - indcpa_enc_cmp() re-encrypts and compares against the received
 *    ciphertext as it goes (FO re-encryption in decaps, no 1568 B buffer).
 * Measured on the footprint study (rv32imc, PQClean base): decaps stack
 * 20.8 KB -> 5.8 KB, +3 % instructions. Ported from
 * third_party/mlkem1024_stream to the pq-crystals names of this tree. */
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "params.h"
#include "indcpa.h"
#include "polyvec.h"
#include "poly.h"
#include "ntt.h"
#include "symmetric.h"

/* wipe that the compiler cannot drop as a dead store */
static void wipe(void *p, size_t n)
{
  volatile uint8_t *v = (volatile uint8_t *)p;
  while(n--) *v++ = 0;
}

/* rejection sampling of uniform 12-bit values mod q (FIPS 203 Alg. 7) */
static unsigned int rej_uniform(int16_t *r, unsigned int len, const uint8_t *buf, unsigned int buflen)
{
  unsigned int ctr = 0, pos = 0;
  uint16_t val0, val1;
  while(ctr < len && pos + 3 <= buflen) {
    val0 = ((buf[pos+0] >> 0) | ((uint16_t)buf[pos+1] << 8)) & 0xFFF;
    val1 = ((buf[pos+1] >> 4) | ((uint16_t)buf[pos+2] << 4)) & 0xFFF;
    pos += 3;
    if(val0 < KYBER_Q)
      r[ctr++] = val0;
    if(ctr < len && val1 < KYBER_Q)
      r[ctr++] = val1;
  }
  return ctr;
}

/* r (+)= a o b in the NTT domain (poly_basemul_montgomery, accumulating) */
static void basemul_acc(poly *r, const poly *a, const poly *b, int first)
{
  int16_t t[2];
  for(unsigned int i = 0; i < KYBER_N/4; i++) {
    for(unsigned int h = 0; h < 2; h++) {
      int16_t z = h ? -zetas[64+i] : zetas[64+i];
      basemul(t, &a->coeffs[4*i+2*h], &b->coeffs[4*i+2*h], z);
      if(first) {
        r->coeffs[4*i+2*h] = t[0];
        r->coeffs[4*i+2*h+1] = t[1];
      } else {
        r->coeffs[4*i+2*h] = (int16_t)(r->coeffs[4*i+2*h] + t[0]);
        r->coeffs[4*i+2*h+1] = (int16_t)(r->coeffs[4*i+2*h+1] + t[1]);
      }
    }
  }
}

/* A[i][j] (transposed = 0) or A^T[i][j] (transposed = 1), as gen_matrix did */
static void gen_entry(poly *a, const uint8_t seed[KYBER_SYMBYTES], unsigned int i, unsigned int j, int transposed)
{
  uint8_t buf[XOF_BLOCKBYTES];
  xof_state state;
  unsigned int ctr = 0;
  if(transposed)
    xof_absorb(&state, seed, (uint8_t)i, (uint8_t)j);
  else
    xof_absorb(&state, seed, (uint8_t)j, (uint8_t)i);
  while(ctr < KYBER_N) {
    xof_squeezeblocks(buf, 1, &state);
    ctr += rej_uniform(a->coeffs + ctr, KYBER_N - ctr, buf, XOF_BLOCKBYTES);
  }
}

/* r = sum_j A[i][j] o v_j, then reduce (polyvec_basemul_acc_montgomery);
 * v_j comes from a callback: RAM-resident or unpacked on demand */
typedef void (*getv_fn)(poly *out, unsigned int j, const void *ctx);
static void row_acc(poly *r, const uint8_t seed[KYBER_SYMBYTES], unsigned int i, int transposed,
                    getv_fn getv, const void *ctx)
{
  poly a, v;
  for(unsigned int j = 0; j < KYBER_K; j++) {
    gen_entry(&a, seed, i, j, transposed);
    getv(&v, j, ctx);
    basemul_acc(r, &a, &v, j == 0);
  }
  poly_reduce(r);
}
static void get_packed(poly *out, unsigned int j, const void *ctx)
{
  poly_frombytes(out, (const uint8_t *)ctx + j*KYBER_POLYBYTES);
}
static void get_ram(poly *out, unsigned int j, const void *ctx)
{
  *out = ((const polyvec *)ctx)->vec[j];
}

/* K-PKE.KeyGen (FIPS 203 Alg. 13): s and t are packed as they are produced */
void indcpa_keypair_derand(uint8_t pk[KYBER_INDCPA_PUBLICKEYBYTES],
                           uint8_t sk[KYBER_INDCPA_SECRETKEYBYTES],
                           const uint8_t coins[KYBER_SYMBYTES])
{
  unsigned int i;
  uint8_t buf[2*KYBER_SYMBYTES];
  const uint8_t *publicseed = buf;
  const uint8_t *noiseseed = buf + KYBER_SYMBYTES;
  poly t, e;

  memcpy(buf, coins, KYBER_SYMBYTES);
  buf[KYBER_SYMBYTES] = KYBER_K;
  hash_g(buf, buf, KYBER_SYMBYTES+1);

  for(i = 0; i < KYBER_K; i++) {
    poly_getnoise_eta1(&t, noiseseed, (uint8_t)i);
    poly_ntt(&t);
    poly_tobytes(sk + i*KYBER_POLYBYTES, &t);
  }
  for(i = 0; i < KYBER_K; i++) {
    row_acc(&t, publicseed, i, 0, get_packed, sk);
    poly_tomont(&t);
    poly_getnoise_eta1(&e, noiseseed, (uint8_t)(KYBER_K + i));
    poly_ntt(&e);
    poly_add(&t, &t, &e);
    poly_reduce(&t);
    poly_tobytes(pk + i*KYBER_POLYBYTES, &t);
  }
  memcpy(pk + KYBER_POLYVECBYTES, publicseed, KYBER_SYMBYTES);
  wipe(buf, sizeof buf);
  wipe(&t, sizeof t);
  wipe(&e, sizeof e);
}

#if (KYBER_POLYVECCOMPRESSEDBYTES != (KYBER_K * 352))
#error "streamed indcpa.c implements the 11-bit (ML-KEM-1024) u compression only"
#endif
static void poly_compress11(uint8_t r[352], const poly *a)
{
  unsigned int j, k;
  uint64_t d0;
  uint16_t t[8];
  for(j = 0; j < KYBER_N/8; j++) {
    for(k = 0; k < 8; k++) {
      t[k] = a->coeffs[8*j+k];
      t[k] += ((int16_t)t[k] >> 15) & KYBER_Q;
      d0 = t[k];
      d0 <<= 11;
      d0 += 1664;
      d0 *= 645084;
      d0 >>= 31;
      t[k] = d0 & 0x7ff;
    }
    r[ 0] = (uint8_t)(t[0] >>  0);
    r[ 1] = (uint8_t)((t[0] >>  8) | (t[1] << 3));
    r[ 2] = (uint8_t)((t[1] >>  5) | (t[2] << 6));
    r[ 3] = (uint8_t)(t[2] >>  2);
    r[ 4] = (uint8_t)((t[2] >> 10) | (t[3] << 1));
    r[ 5] = (uint8_t)((t[3] >>  7) | (t[4] << 4));
    r[ 6] = (uint8_t)((t[4] >>  4) | (t[5] << 7));
    r[ 7] = (uint8_t)(t[5] >>  1);
    r[ 8] = (uint8_t)((t[5] >>  9) | (t[6] << 2));
    r[ 9] = (uint8_t)((t[6] >>  6) | (t[7] << 5));
    r[10] = (uint8_t)(t[7] >>  3);
    r += 11;
  }
}
static void poly_decompress11(poly *r, const uint8_t a[352])
{
  unsigned int j, k;
  uint16_t t[8];
  for(j = 0; j < KYBER_N/8; j++) {
    t[0] = (a[0] >> 0) | ((uint16_t)a[ 1] << 8);
    t[1] = (a[1] >> 3) | ((uint16_t)a[ 2] << 5);
    t[2] = (a[2] >> 6) | ((uint16_t)a[ 3] << 2) | ((uint16_t)a[4] << 10);
    t[3] = (a[4] >> 1) | ((uint16_t)a[ 5] << 7);
    t[4] = (a[5] >> 4) | ((uint16_t)a[ 6] << 4);
    t[5] = (a[6] >> 7) | ((uint16_t)a[ 7] << 1) | ((uint16_t)a[8] << 9);
    t[6] = (a[8] >> 2) | ((uint16_t)a[ 9] << 6);
    t[7] = (a[9] >> 5) | ((uint16_t)a[10] << 3);
    a += 11;
    for(k = 0; k < 8; k++)
      r->coeffs[8*j+k] = ((uint32_t)(t[k] & 0x7FF)*KYBER_Q + 1024) >> 11;
  }
}

/* K-PKE.Encrypt (FIPS 203 Alg. 14). out != NULL: write the ciphertext.
 * out == NULL: compare with cref instead; returns 0 iff equal (data-
 * independent: every byte is compared). */
static uint8_t enc_core(uint8_t *out, const uint8_t *cref,
                        const uint8_t m[KYBER_INDCPA_MSGBYTES],
                        const uint8_t pk[KYBER_INDCPA_PUBLICKEYBYTES],
                        const uint8_t coins[KYBER_SYMBYTES])
{
  unsigned int i, k;
  const uint8_t *seed = pk + KYBER_POLYVECBYTES;
  polyvec sp;                      /* r in the NTT domain, reused by all K rows and v */
  poly acc, e;
  uint8_t cbuf[KYBER_POLYVECCOMPRESSEDBYTES/KYBER_K];
  uint8_t diff = 0;

  for(i = 0; i < KYBER_K; i++)
    poly_getnoise_eta1(&sp.vec[i], coins, (uint8_t)i);
  for(i = 0; i < KYBER_K; i++)
    poly_ntt(&sp.vec[i]);

  for(i = 0; i < KYBER_K; i++) {   /* u_i = A^T_i . r + e1_i */
    row_acc(&acc, seed, i, 1, get_ram, &sp);
    poly_invntt_tomont(&acc);
    poly_getnoise_eta2(&e, coins, (uint8_t)(KYBER_K + i));
    poly_add(&acc, &acc, &e);
    poly_reduce(&acc);
    uint8_t *dst = out ? out + i*sizeof cbuf : cbuf;
    poly_compress11(dst, &acc);
    if(!out)
      for(k = 0; k < sizeof cbuf; k++)
        diff |= cbuf[k] ^ cref[i*sizeof cbuf + k];
  }
  {                                /* v = t . r + e2 + Decompress_1(m) */
    poly t;
    for(i = 0; i < KYBER_K; i++) {
      poly_frombytes(&t, pk + i*KYBER_POLYBYTES);
      basemul_acc(&acc, &t, &sp.vec[i], i == 0);
    }
    poly_reduce(&acc);
  }
  poly_invntt_tomont(&acc);
  poly_getnoise_eta2(&e, coins, (uint8_t)(2*KYBER_K));
  poly_add(&acc, &acc, &e);
  poly_frommsg(&e, m);
  poly_add(&acc, &acc, &e);
  poly_reduce(&acc);
  {
    uint8_t vb[KYBER_POLYCOMPRESSEDBYTES];
    uint8_t *dst = out ? out + KYBER_POLYVECCOMPRESSEDBYTES : vb;
    poly_compress(dst, &acc);
    if(!out)
      for(k = 0; k < KYBER_POLYCOMPRESSEDBYTES; k++)
        diff |= vb[k] ^ cref[KYBER_POLYVECCOMPRESSEDBYTES + k];
  }
  wipe(&sp, sizeof sp);       /* r and e are secret */
  wipe(&e, sizeof e);
  return diff;
}

void indcpa_enc(uint8_t c[KYBER_INDCPA_BYTES],
                const uint8_t m[KYBER_INDCPA_MSGBYTES],
                const uint8_t pk[KYBER_INDCPA_PUBLICKEYBYTES],
                const uint8_t coins[KYBER_SYMBYTES])
{
  (void)enc_core(c, NULL, m, pk, coins);
}

int indcpa_enc_cmp(const uint8_t c[KYBER_INDCPA_BYTES],
                   const uint8_t m[KYBER_INDCPA_MSGBYTES],
                   const uint8_t pk[KYBER_INDCPA_PUBLICKEYBYTES],
                   const uint8_t coins[KYBER_SYMBYTES])
{
  uint8_t d = enc_core(NULL, c, m, pk, coins);
  return (int)((-(uint32_t)d) >> 31);
}

/* K-PKE.Decrypt (FIPS 203 Alg. 15): u and s one polynomial at a time */
void indcpa_dec(uint8_t m[KYBER_INDCPA_MSGBYTES],
                const uint8_t c[KYBER_INDCPA_BYTES],
                const uint8_t sk[KYBER_INDCPA_SECRETKEYBYTES])
{
  poly mp, b, s;
  for(unsigned int j = 0; j < KYBER_K; j++) {
    poly_decompress11(&b, c + j*(KYBER_POLYVECCOMPRESSEDBYTES/KYBER_K));
    poly_ntt(&b);
    poly_frombytes(&s, sk + j*KYBER_POLYBYTES);
    basemul_acc(&mp, &s, &b, j == 0);
  }
  poly_reduce(&mp);
  poly_invntt_tomont(&mp);
  poly_decompress(&b, c + KYBER_POLYVECCOMPRESSEDBYTES);
  poly_sub(&mp, &b, &mp);
  poly_reduce(&mp);
  poly_tomsg(m, &mp);
  wipe(&s, sizeof s);
  wipe(&mp, sizeof mp);
}
