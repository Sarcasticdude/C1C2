#ifndef REDUCE_H
#define REDUCE_H

#include <stdint.h>
#include "params.h"

#define MONT -4186625 // 2^32 % Q
#define QINV 58728449 // q^(-1) mod 2^32

#define montgomery_reduce DILITHIUM_NAMESPACE(montgomery_reduce)
/*************************************************
* Name:        montgomery_reduce
*
* Description: For finite field element a with -2^{31}Q <= a <= Q*2^31,
*              compute r \equiv a*2^{-32} (mod Q) such that -Q < r < Q.
*
* Arguments:   - int64_t: finite field element a
*
* Returns r.
**************************************************/
static inline int32_t montgomery_reduce(int64_t a) {
  int32_t t;

  t = (int64_t)(int32_t)a*QINV;
  t = (a - (int64_t)t*Q) >> 32;
  return t;
}

/*************************************************
* Name:        reduce32
*
* Description: For finite field element a with a <= 2^{31} - 2^{22} - 1,
*              compute r \equiv a (mod Q) such that -6283009 <= r <= 6283007.
*
* Arguments:   - int32_t: finite field element a
*
* Returns r.
**************************************************/
static inline int32_t reduce32(int32_t a) {
#if defined(CX_DILITHIUM_ISE) && defined(__riscv) && !defined(CX_HOST_TEST)
  int32_t r;   /* Concordia-1 redc32_d (custom-0 funct7 0x04): exactly this function */
  __asm__ (".insn r 0x0B, 0, 0x04, %0, %1, x0" : "=r"(r) : "r"(a));
  return r;
#else
  int32_t t;

  t = (a + (1 << 22)) >> 23;
  t = a - t*Q;
  return t;
#endif
}

/* montgomery_reduce((int64_t)a * b). On CSP-lite one fqmul_d instruction
 * (custom-0 funct7 0x02, bit-exact with the C; 2 cycles). */
static inline int32_t mont_mul(int32_t a, int32_t b) {
#if defined(CX_DILITHIUM_ISE) && defined(__riscv) && !defined(CX_HOST_TEST)
  int32_t r;
  __asm__ (".insn r 0x0B, 0, 0x02, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b));
  return r;
#else
  return montgomery_reduce((int64_t)a * b);
#endif
}

/*************************************************
* Name:        caddq
*
* Description: Add Q if input coefficient is negative.
*
* Arguments:   - int32_t: finite field element a
*
* Returns r.
**************************************************/
static int32_t caddq(int32_t a) {
  a += (a >> 31) & Q;
  return a;
}

/*************************************************
* Name:        freeze
*
* Description: For finite field element a, compute standard
*              representative r = a mod^+ Q.
*
* Arguments:   - int32_t: finite field element a
*
* Returns r.
**************************************************/
static int32_t freeze(int32_t a) {
  a = reduce32(a);
  a = caddq(a);
  return a;
}



#endif
