/* Fetch-stall redirect test.
 *
 * A data load from IMEM (single port) stalls instruction fetch without
 * stalling the pipeline. Any taken branch, jump, trap or mret resolved during
 * such a stall must still redirect fetch (fix 45f62b0). The branchy workload
 * below mixes in loads from a constant table: once from a DMEM copy
 * (reference, no fetch stalls) and then repeatedly from the IMEM original;
 * all runs must agree and no unexpected trap may occur. */
#include "result.h"

/* .rodata is linked into IMEM: loads from it stall fetch. */
static const uint32_t rom_tab[64] = {
    0x9e3779b9u, 0x7f4a7c15u, 0xf39cc060u, 0x5ced1b4bu, 0x85ebca6bu, 0xc2b2ae35u, 0x27d4eb2fu, 0x165667b1u,
    0xd3a2646cu, 0xfd7046c5u, 0xb55a4f09u, 0x8f1bbcdcu, 0xca62c1d6u, 0x6a09e667u, 0xbb67ae85u, 0x3c6ef372u,
    0xa54ff53au, 0x510e527fu, 0x9b05688cu, 0x1f83d9abu, 0x5be0cd19u, 0x428a2f98u, 0x71374491u, 0xb5c0fbcfu,
    0xe9b5dba5u, 0x3956c25bu, 0x59f111f1u, 0x923f82a4u, 0xab1c5ed5u, 0xd807aa98u, 0x12835b01u, 0x243185beu,
    0x550c7dc3u, 0x72be5d74u, 0x80deb1feu, 0x9bdc06a7u, 0xc19bf174u, 0xe49b69c1u, 0xefbe4786u, 0x0fc19dc6u,
    0x240ca1ccu, 0x2de92c6fu, 0x4a7484aau, 0x5cb0a9dcu, 0x76f988dau, 0x983e5152u, 0xa831c66du, 0xb00327c8u,
    0xbf597fc7u, 0xc6e00bf3u, 0xd5a79147u, 0x06ca6351u, 0x14292967u, 0x27b70a85u, 0x2e1b2138u, 0x4d2c6dfcu,
    0x53380d13u, 0x650a7354u, 0x766a0abbu, 0x81c2c92eu, 0x92722c85u, 0xa2bfe8a1u, 0xa81a664bu, 0xc24b8b70u };
static uint32_t ram_tab[64];
static const volatile uint32_t *tab;
static uint32_t hits;

static uint32_t __attribute__((noinline)) f_a(uint32_t x) { return x * 3u + 1u; }
static uint32_t __attribute__((noinline)) f_b(uint32_t x) { return (x >> 1) ^ 0x9e37u; }
static uint32_t (*const tbl[2])(uint32_t) = { f_a, f_b };

static uint32_t ref_log[400], cur_log[400], cyc_log[400];
static uint32_t *log_acc;

static uint32_t __attribute__((noinline)) workload(uint32_t seed)
{
    uint32_t x = seed, acc = 0;
    for (int i = 0; i < 400; i++) {
        x = x * 1103515245u + 12345u;
        acc += tab[(x >> 11) & 63u];             /* IMEM load: fetch stall */
        hits++;
        if (x & 0x100u) acc += f_a(x);           /* data-dependent branch + call */
        else            acc ^= f_b(acc);
        switch ((x >> 20) & 3u) {                /* jump table / jalr */
        case 0: acc += 7; break;
        case 1: acc = (acc << 3) | (acc >> 29); break;
        case 2: acc -= x; break;
        default: acc = tbl[(x >> 9) & 1](acc); break;
        }
        if ((int32_t)acc < 0) { log_acc[i] = acc; continue; } /* short fwd branch */
        acc += (uint32_t)i;
        log_acc[i] = acc;
        __asm__ volatile ("csrr %0, mcycle" : "=r"(cyc_log[i]));
    }
    return acc;
}

int main(void)
{
    res_init();
    for (int i = 0; i < 64; i++) ram_tab[i] = rom_tab[i];
    tab = ram_tab;                               /* reference: DMEM table */
    log_acc = ref_log;
    uint32_t ref = workload(0x1234u);
    tab = rom_tab;                               /* IMEM table from here on */
    log_acc = cur_log;
    hits = 0;
    uint32_t bad = 0;
    for (int r = 0; r < 40; r++)
        if (workload(0x1234u) != ref) {
            if (bad++ == 0)   /* first divergence: iteration + its cycle stamp */
                for (int i = 0; i < 400; i++)
                    if (cur_log[i] != ref_log[i]) {
                        res_info(3, (uint32_t)i);
                        res_info(4, i ? cyc_log[i - 1] : 0);
                        res_info(5, cyc_log[i]);
                        break;
                    }
        }
    check(1, bad == 0);
    check(2, trap_count == 0);
    res_info(0, ref);
    res_info(1, bad);
    res_info(2, hits);
    check(3, ((uintptr_t)rom_tab & ~(IMEM_SIZE - 1u)) == IMEM_BASE);   /* table really in IMEM */
    res_done();
    return 0;
}
