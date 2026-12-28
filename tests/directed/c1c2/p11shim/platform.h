/* platform.h as the token's own test (sw/secure/token/upstream/test/p11/p11_test.c)
 * expects it, for the Concordia-2 application core, bare metal, in simulation:
 * text goes to UART1's transmit register (the test bench prints it), time is mcycle. */
#ifndef P11SHIM_PLATFORM_H
#define P11SHIM_PLATFORM_H
#include <stdint.h>
#define RES_PASS 0x600D600Du
#define RES_FAIL 0x0BAD0BADu
extern volatile uint32_t __result_block[64];
void cx_puts(const char *s);
void cx_puthex(uint32_t v, int digits);
void cx_putdec(uint32_t v);
static inline uint32_t cx_cycles(void)
{
    uint64_t c;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(c));
    return (uint32_t)c;
}
#endif
