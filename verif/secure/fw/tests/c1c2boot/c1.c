/* First board firmware of the C1C2 secure zone. It stands in for the two
 * stage secure boot until that exists: nothing is verified here.
 *
 *   1 banner on the secure zone's own UART (115200 baud with UART_DIV = 27
 *     at 50 MHz; the default of 1 is for simulation)
 *   2 TRNG: 8 words from the Zkr seed CSR; all must come back valid
 *   3 APP_LOCK and C2_RELEASE: the application core starts its own boot
 *     (boot ROM, SD card, OpenSBI, Linux) and this core keeps only the
 *     shared window
 *   4 the mailbox service of tests/mbxsvc/svc.h, for ever
 *
 * Built with -DC2_DEBUG=1 it also sets C2_DEBUG_EN first, so the application
 * core's debug module (JTAG halt, reset) works; without it those requests
 * are blocked in hardware for good, which is the default.
 *
 * If the TRNG is dead the application core is still released (so the board
 * is not a brick while this is being brought up) and the banner says so; the
 * real boot flow must stop instead.
 * info: 0 TRNG words valid, 1 CTRL after release */
#include "result.h"
#include "svc.h"

#define UART         0x20000000u
#define UREG(n)      (*(volatile uint32_t *)(UART + 4u * (n)))
#define LSR_THRE     (1u << 5)
#ifndef UART_DIV
#define UART_DIV     1
#endif
#ifndef C2_DEBUG
#define C2_DEBUG     0
#endif

static void uart_init(void)
{
    UREG(3) = 0x83;           /* LCR: DLAB = 1, 8N1 */
    UREG(1) = 0;              /* DLM */
    UREG(0) = UART_DIV;       /* DLL */
    UREG(3) = 0x03;           /* LCR: DLAB = 0 */
    UREG(2) = 0x07;           /* FCR: FIFOs on and cleared */
}
static void uart_putc(char c) { while (!(UREG(5) & LSR_THRE)) {} UREG(0) = (uint8_t)c; }
static void uart_puts(const char *s) { while (*s) uart_putc(*s++); }
static void uart_hex(uint32_t v)
{
    for (int i = 28; i >= 0; i -= 4) { int d = (v >> i) & 0xf; uart_putc(d < 10 ? '0' + d : 'a' + d - 10); }
}

static uint32_t read_seed(void)
{
    uint32_t s, polls = 0;
    do {
        __asm__ volatile ("csrrw %0, 0x015, x0" : "=r"(s));
    } while ((s >> 30) != 2u && (s >> 30) != 3u && ++polls < 200000u);   /* ES16 or DEAD */
    return s;
}

int main(void)
{
    res_init();
    uart_init();
    uart_puts("\r\nC1C2 secure zone\r\n");

    uint32_t valid = 0;
    for (int i = 0; i < 8; i++) valid += (read_seed() >> 30) == 2u;
    uart_puts(valid == 8 ? "trng ok\r\n" : "trng FAILED\r\n");
    res_info(0, valid);

#if C2_DEBUG
    W(SYS) = 4u;                            /* C2_DEBUG_EN: only possible before the lock */
    uart_puts("application core debug ENABLED\r\n");
#endif
    W(SYS) = 2u | 1u;                       /* APP_LOCK | C2_RELEASE */
    res_info(1, W(SYS));
    uart_puts("application core released, ctrl ");
    uart_hex(W(SYS));
    uart_puts("\r\nmailbox service\r\n");

    mbx_serve(0);
    return 0;
}
