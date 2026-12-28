#include "platform.h"
#include "hal_uart.h"

void cx_puts(const char *s)
{
    for (; *s; s++) {
        if (*s == '\n') hal_uart_putc(CX_PORT_PC, '\r');
        hal_uart_putc(CX_PORT_PC, (uint8_t)*s);
    }
}

void cx_puthex(uint32_t v, int digits)
{
    for (int i = digits - 1; i >= 0; i--)
        hal_uart_putc(CX_PORT_PC, (uint8_t)"0123456789abcdef"[(v >> (4 * i)) & 15]);
}

void cx_putdec(uint32_t v)
{
    char b[11];
    int i = 10;
    b[i] = 0;
    do { b[--i] = (char)('0' + v % 10); v /= 10; } while (v);
    cx_puts(&b[i]);
}

void cx_puthexbuf(const uint8_t *p, uint32_t n)
{
    while (n--) cx_puthex(*p++, 2);
}

uint32_t cx_stack_unused(void)
{
    const uint32_t *w = (const uint32_t *)__stack_floor;
    while (w < (const uint32_t *)_stack_top && *w == 0x5AFE5AFEu) w++;
    return (uint32_t)((uintptr_t)w - (uintptr_t)__stack_floor);
}

static uint32_t *paint_top;

void __attribute__((noinline)) cx_stack_paint(void)
{
    uint32_t *sp;
    __asm__ volatile ("mv %0, sp" : "=r"(sp));
    paint_top = sp - 64;                         /* leave this frame alone */
    for (uint32_t *w = (uint32_t *)__stack_floor; w < paint_top; w++) *w = 0x5AFE5AFEu;
}

uint32_t cx_stack_peak(void)
{
    const uint32_t *w = (const uint32_t *)__stack_floor;
    while (w < paint_top && *w == 0x5AFE5AFEu) w++;
    return (uint32_t)((uintptr_t)paint_top - (uintptr_t)w);
}

/* called by start_s.S on any trap; the UART may not be initialised yet */
void cx_fatal_trap(void)
{
    hal_uart_init(CX_PORT_PC);
    cx_puts("\n*** TRAP mcause=");
    cx_puthex(__result_block[60], 8);
    cx_puts(" mepc=");
    cx_puthex(__result_block[61], 8);
    cx_puts(" mtval=");
    cx_puthex(__result_block[62], 8);
    cx_puts("\n");
}

/* rng_drbg.c: the TRNG failed (DEAD / no entropy). Never generate keys
 * without entropy: report and stop. */
void cx_rng_fatal(int why)
{
    __result_block[63] = 0xDEAD0000u | (uint16_t)why;
    __result_block[0] = RES_FAIL;
    cx_puts("\n*** TRNG FAILURE (");
    cx_puts(why == -1 ? "DEAD" : why == -2 ? "timeout" : "drbg");
    cx_puts("): halted, no keys generated\n");
    for (;;) {}
}

#ifdef CX_INSECURE_LAB_RNG
/* rng_drbg.c fell back to jitter seeding: say so every time */
void cx_rng_insecure_warning(void)
{
    static uint32_t n;
    if (n++ < 4 || (n & 1023) == 0)
        cx_puts("\n!!! INSECURE LAB RNG: TRNG gave no entropy, DRBG seeded from jitter - test build only !!!\n");
}
#endif
