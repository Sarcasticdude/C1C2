/* Doubled memories: run code above the old 32 KB IMEM limit and walk the
 * whole DMEM (except the stack/result region) with two patterns.
 * info: 0 address of far_func, 1 words tested, 2 IMEM pad checksum */
#include "result.h"

extern uint32_t __bss_end[], __stack_top[];

/* 40 KB of constant data in IMEM; far_func goes in .far_text, which the
 * linker script places last, so it lands above IMEM base + 32 KB. */
__attribute__((section(".text.a_pad"), used))
static const uint32_t pad[10240] = { [0] = 0xA5A5A5A5u, [10239] = 0x5A5A5A5Au };

__attribute__((section(".far_text"), noinline))
static uint32_t far_func(uint32_t x) { return x * 2654435761u + pad[0] + pad[10239]; }

int main(void) {
    res_init();
    uintptr_t fa = (uintptr_t)&far_func;
    res_info(0, fa);
    check(1, (fa & 0xFFFFu) >= 0x8000u);          /* really above old limit */
    check(2, far_func(1) == 2654435761u + 0xFFFFFFFFu);
    /* DMEM walk: from end of .bss to 4 KB below the stack top */
    volatile uint32_t *p = (volatile uint32_t *)__bss_end;
    volatile uint32_t *e = (volatile uint32_t *)((uintptr_t)__stack_top - 4096);
    uint32_t n = 0;
    for (volatile uint32_t *q = p; q < e; q++, n++) *q = (uint32_t)(uintptr_t)q ^ 0xC3C3C3C3u;
    int bad = 0;
    for (volatile uint32_t *q = p; q < e; q++) bad += *q != ((uint32_t)(uintptr_t)q ^ 0xC3C3C3C3u);
    check(3, bad == 0);
    for (volatile uint32_t *q = p; q < e; q++) *q = ~(uint32_t)(uintptr_t)q;
    bad = 0;
    for (volatile uint32_t *q = p; q < e; q++) bad += *q != ~(uint32_t)(uintptr_t)q;
    check(4, bad == 0);
    res_info(1, n);
    check(5, n > 6000);                           /* > 24 KB walked: beyond old 16 KB */
    res_done();
    return 0;
}
