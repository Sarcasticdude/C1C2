/* TRNG test: reads 16 words from the Zkr seed CSR (0x015), prints them on
 * UART1 and checks that at least 8 of the 16 entropy words are distinct.
 *
 * seed CSR read value: {OPST[31:30], 14'b0, entropy[15:0]}
 *   OPST: 00 BIST, 01 WAIT, 10 ES16 (entropy valid), 11 DEAD
 * A word is popped only by the write form (csrrw rd, seed, x0).
 *
 * UART1 16550 at 0x2000_0000 (registers 4 bytes apart). Divisor 1: 3.125
 * Mbaud at 50 MHz, so the simulation stays short (tb_c1 decodes it). */
#include "result.h"

#define UART1        0x20000000u
#define REG(n)       (*(volatile uint32_t *)(UART1 + 4u * (n)))
#define UART_THR     REG(0)
#define UART_DLL     REG(0)
#define UART_DLM     REG(1)
#define UART_FCR     REG(2)
#define UART_LCR     REG(3)
#define UART_LSR     REG(5)
#define LSR_THRE     (1u << 5)
#define N_SAMPLES    16
#ifndef UART_DIV
#define UART_DIV     1        /* board build: 54 = 115200 baud at 100 MHz */
#endif

static void uart_init(void)
{
    UART_LCR = 0x83;          /* DLAB = 1, 8N1 */
    UART_DLM = 0;
    UART_DLL = UART_DIV;
    UART_LCR = 0x03;          /* DLAB = 0, 8N1 */
    UART_FCR = 0x07;          /* FIFOs on and cleared */
}
static void uart_putc(char c) { while (!(UART_LSR & LSR_THRE)) {} UART_THR = (uint8_t)c; }
static void uart_puts(const char *s) { while (*s) uart_putc(*s++); }
static void uart_hex(uint32_t v, int digits)
{
    for (int i = (digits - 1) * 4; i >= 0; i -= 4) {
        int d = (v >> i) & 0xf;
        uart_putc(d < 10 ? '0' + d : 'a' + d - 10);
    }
}
static void uart_dec(uint32_t v) { if (v >= 10) uart_dec(v / 10); uart_putc('0' + (char)(v % 10)); }

static uint32_t read_seed(uint32_t *polls)
{
    uint32_t s;
    do {
        __asm__ volatile ("csrrw %0, 0x015, x0" : "=r"(s));
        ++*polls;
    } while ((s >> 30) != 2u && (s >> 30) != 3u && *polls < 50000u);   /* ES16 or DEAD */
    return s;
}

int main(void)
{
    uint32_t samples[N_SAMPLES], distinct = 0, polls = 0, dead = 0;

    res_init();
    uart_init();
    uart_puts("C1-TRNG seed test\r\n");

    for (int i = 0; i < N_SAMPLES; i++) {
        samples[i] = read_seed(&polls);
        dead += (samples[i] >> 30) == 3u;
        uart_puts("seed["); uart_dec((uint32_t)i); uart_puts("] = ");
        uart_hex(samples[i], 8); uart_puts("  entropy = "); uart_hex(samples[i] & 0xffffu, 4);
        uart_puts("\r\n");
    }
    for (int i = 0; i < N_SAMPLES; i++) {
        int seen = 0;
        for (int j = 0; j < i; j++)
            if ((samples[j] & 0xffffu) == (samples[i] & 0xffffu)) { seen = 1; break; }
        if (!seen) distinct++;
    }
    uart_puts("distinct entropy words: "); uart_dec(distinct);
    uart_puts(distinct >= 8 && !dead ? "  PASS\r\n" : "  FAIL\r\n");

    check(1, dead == 0);
    for (int i = 0; i < N_SAMPLES; i++) check(10 + i, (samples[i] >> 30) == 2u);
    check(2, distinct >= 8);
    res_info(0, samples[0]);
    res_info(1, distinct);
    res_info(2, polls);
    res_done();
    return 0;
}
