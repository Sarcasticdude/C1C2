/* m3_token: the PKCS#11 token on the secure core (sw/secure/token), used from
 * the application core through the client library and the mailbox.
 *
 * This is the token's own test from CSP-lite Demo V5, unchanged
 * (upstream/test/p11/p11_test.c, 37 checks): device identity, random,
 * ML-KEM-1024 key pair / encapsulate / decapsulate, HKDF, AES-256-GCM messages
 * with the token's nonce counter, ML-DSA-44 sign / verify, HMAC, key-usage
 * policy and session isolation. Here it is a 64-bit program and every buffer
 * goes through the shared window (the CX_C1C2 transport of p11_client.c).
 * s4 = failed checks, s5 = number of the first failed check. */
#include <stdint.h>
#include <stddef.h>
#include "platform.h"

void *memcpy(void *d, const void *s, size_t n) { uint8_t *a = d; const uint8_t *b = s; while (n--) *a++ = *b++; return d; }
void *memset(void *d, int c, size_t n) { uint8_t *a = d; while (n--) *a++ = (uint8_t)c; return d; }
int memcmp(const void *x, const void *y, size_t n)
{
    const uint8_t *a = x, *b = y;
    for (; n; n--, a++, b++) if (*a != *b) return *a - *b;
    return 0;
}

#define C2_MBX     0x20006000ul          /* mailbox registers on the application side */
#define C2_SHARED  0x85000000ul          /* shared window */
#define R8(a)      (*(volatile uint8_t *)(a))

volatile uint32_t __result_block[64];
uint64_t failmap;

void cx_puts(const char *s) { for (; *s; s++) R8(0x20000000ul) = (uint8_t)*s; }
void cx_puthex(uint32_t v, int digits)
{
    for (int i = digits - 1; i >= 0; i--) R8(0x20000000ul) = (uint8_t)"0123456789abcdef"[(v >> (4 * i)) & 15];
}
void cx_putdec(uint32_t v)
{
    char b[11];
    int i = 10;
    b[i] = 0;
    do { b[--i] = (char)('0' + v % 10); v /= 10; } while (v);
    cx_puts(&b[i]);
}

#include "p11_client.c"
#define main p11_test_main
#include "p11_test.c"
#undef main

int main(void)
{
    cx_mbx_regs = (volatile uint32_t *)C2_MBX;
    cx_mbx_shared = (volatile uint8_t *)C2_SHARED;
    cx_mbx_shared_phys = (uint32_t)C2_SHARED;
    int fails = p11_test_main();
    failmap = __result_block[3];
    return fails || __result_block[1] != 37;
}
