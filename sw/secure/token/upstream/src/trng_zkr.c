#include "trng_zkr.h"

zkr_stats_t zkr_stats;

static inline uint32_t seed_poll(void)
{
#if defined(__riscv) && !defined(CX_HOST_TEST)
    uint32_t v;
    __asm__ volatile ("csrrw %0, 0x015, x0" : "=r"(v));
    return v;
#else
    /* host builds: deterministic stand-in, ES16 every time */
    static uint32_t x = 0x12345678u;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    return 0x80000000u | (x & 0xFFFFu);
#endif
}

int zkr_read(uint8_t *out, size_t n, uint32_t max_polls)
{
    uint32_t polls = 0;
    size_t i = 0;
    while (i < n) {
        uint32_t s = seed_poll();
        zkr_stats.polls++;
        switch (s >> 30) {
        case 2:                                   /* ES16 */
            zkr_stats.es16++;
            out[i++] = (uint8_t)s;
            if (i < n) out[i++] = (uint8_t)(s >> 8);
            polls = 0;
            continue;
        case 3:
            zkr_stats.dead++;
            return ZKR_DEAD;
        case 0:
            zkr_stats.bist++;
            break;
        default:
            zkr_stats.wait++;
            break;
        }
        if (max_polls && ++polls >= max_polls) return ZKR_TIMEOUT;
    }
    return ZKR_OK;
}
