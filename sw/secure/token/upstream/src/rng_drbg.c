/* rng_drbg.c - rng.h on CSP-lite: CTR_DRBG (AES-256, df) seeded from the Zkr
 * TRNG (seed CSR). Replaces the SHAKE pool of rng.c on the secure core.
 *
 *   rng_init()       512 bits of Zkr entropy + 128-bit Zkr nonce, personalised
 *                    with the board id and the cycle counter -> instantiate
 *   randombytes()    reseed with 256 fresh Zkr bits (+ timing jitter as
 *                    additional input), then generate: every Kyber/DRBG
 *                    request gets new hardware entropy
 *   rng_add_entropy  reseed with fresh Zkr bits + the caller's bytes (PC
 *                    entropy) as additional input
 * Fail-closed: if the TRNG reports DEAD or never leaves BIST/WAIT, nothing
 * is generated; cx_rng_fatal() reports and the core stops.
 * Entropy amounts assume >= 0.5 bit of min-entropy per seed bit until an
 * SP 800-90B assessment of the KU5P/A7 source exists (src/soc/trng/README).
 *
 * CX_INSECURE_LAB_RNG (build option, never for a demo): if the TRNG never
 * leaves BIST (the csp-lite-mbx@188bec5 conditioner reset glitch on FPGA,
 * axku5_csplite/README.md) the DRBG is seeded from cycle-counter jitter
 * instead, so protocol/KAT tests can run on that silicon. Keys from such a
 * build are NOT secure; the platform prints a warning at every seeding. */
#include "rng.h"
#include "drbg.h"
#include "trng_zkr.h"

#ifndef BOARD_ID
#define BOARD_ID 0
#endif
#define ZKR_POLL_BUDGET 4000000u     /* ~0.1-0.3 s at 50 MHz, then give up */

static drbg_t   drbg;
static uint32_t jit[8];
static uint32_t jit_n;

void secure_zero(void *p, size_t n)
{
    volatile uint8_t *v = (volatile uint8_t *)p;
#ifdef CX_FAST_WIPE     /* CX_C1C2: word stores. The byte loop costs 11 cycles a byte on the C1 v2 core
                           (two taken branches a byte): 45,378 cycles to wipe one 4 KB record, VC707 */
    while (n && ((uintptr_t)v & 3u)) { *v++ = 0; n--; }
    volatile uint32_t *w = (volatile uint32_t *)(uintptr_t)v;
    for (; n >= 16; n -= 16, w += 4) { w[0] = 0; w[1] = 0; w[2] = 0; w[3] = 0; }
    for (; n >= 4; n -= 4) *w++ = 0;
    v = (volatile uint8_t *)w;
#endif
    while (n--) *v++ = 0;
}

__attribute__((weak)) void cx_rng_fatal(int why)
{
    (void)why;
    for (;;) {}
}

#ifdef CX_INSECURE_LAB_RNG
__attribute__((weak)) void cx_rng_insecure_warning(void) {}
static uint32_t lab_jitter(void);
#endif

static void zkr_or_die(uint8_t *out, size_t n)
{
#ifdef CX_INSECURE_LAB_RNG
    static uint8_t lab_latched;                 /* after one timeout, stop burning the poll budget */
    int r = lab_latched ? ZKR_TIMEOUT : zkr_read(out, n, ZKR_POLL_BUDGET);
    if (r == ZKR_TIMEOUT) {                     /* DEAD still fails closed */
        lab_latched = 1;
        cx_rng_insecure_warning();
        for (size_t i = 0; i < n; i++) out[i] = (uint8_t)lab_jitter();
        return;
    }
#else
    int r = zkr_read(out, n, ZKR_POLL_BUDGET);
#endif
    if (r != ZKR_OK) {
        secure_zero(out, n);
        drbg_uninstantiate(&drbg);
        cx_rng_fatal(r);
        for (;;) {}
    }
}

static inline uint32_t cycles(void)
{
#if defined(__riscv) && !defined(CX_HOST_TEST)
    uint32_t c;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(c));
    return c;
#else
    return jit_n;
#endif
}

#ifdef CX_INSECURE_LAB_RNG
static uint32_t lab_jitter(void)
{
    uint32_t x = cycles();
    for (volatile int i = 0; i < (int)(x & 15); i++) { }
    return x ^ (cycles() << 7) ^ jit[jit_n & 7];
}
#endif

int rng_init(void)
{
    uint8_t ent[64], nonce[16];
    uint32_t c = cycles();
    uint8_t perso[12] = { 'C', 'X', '-', 'V', '5', '-', 'D', (uint8_t)BOARD_ID,
                          (uint8_t)c, (uint8_t)(c >> 8), (uint8_t)(c >> 16), (uint8_t)(c >> 24) };
    zkr_or_die(ent, sizeof ent);
    zkr_or_die(nonce, sizeof nonce);
    drbg_instantiate(&drbg, ent, sizeof ent, nonce, sizeof nonce, perso, sizeof perso);
    secure_zero(ent, sizeof ent);
    secure_zero(nonce, sizeof nonce);
    return 0;
}

void rng_stir(uint32_t x)
{
    uint32_t i = jit_n++ & 7;
    uint32_t v = jit[i];
    jit[i] = ((v << 7) | (v >> 25)) ^ x ^ (jit_n * 0x9E3779B9u);
}

void rng_add_entropy(const uint8_t *in, size_t len)
{
    uint8_t ent[32];
    if (!drbg.instantiated) rng_init();
    zkr_or_die(ent, sizeof ent);
    drbg_reseed(&drbg, ent, sizeof ent, in, len);
    secure_zero(ent, sizeof ent);
}

void randombytes(uint8_t *out, size_t outlen)
{
    uint8_t ent[32];
    if (!drbg.instantiated) rng_init();
    zkr_or_die(ent, sizeof ent);
    jit[0] ^= cycles();
    drbg_reseed(&drbg, ent, sizeof ent, (const uint8_t *)jit, sizeof jit);
    secure_zero(ent, sizeof ent);
    while (outlen) {
        size_t k = outlen < DRBG_MAX_REQUEST ? outlen : DRBG_MAX_REQUEST;
        if (drbg_generate(&drbg, out, k, 0, 0)) cx_rng_fatal(-3);
        out += k; outlen -= k;
    }
}
