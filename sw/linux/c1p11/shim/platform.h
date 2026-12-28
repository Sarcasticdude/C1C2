/* platform.h for the token's own test (upstream/test/p11/p11_test.c) as a Linux
 * program: text to stdout; "cycles" are elapsed time in 50 MHz clock periods
 * (20 ns), so the figures compare with the bare-metal runs. */
#ifndef C1P11_SHIM_PLATFORM_H
#define C1P11_SHIM_PLATFORM_H
#include <stdint.h>
#include <stdio.h>
#include <time.h>
#define RES_PASS 0x600D600Du
#define RES_FAIL 0x0BAD0BADu
extern volatile uint32_t __result_block[64];
static inline void cx_puts(const char *s) { fputs(s, stdout); fflush(stdout); }
static inline void cx_puthex(uint32_t v, int digits) { printf("%0*x", digits, v); }
static inline void cx_putdec(uint32_t v) { printf("%u", v); }
static inline uint32_t cx_cycles(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (uint32_t)(((uint64_t)t.tv_sec * 1000000000ull + (uint64_t)t.tv_nsec) / 20u);
}
#endif
