/* hal_uart.c - SoC UART driver (see hal_uart.h). Not built for host tests. */
#include "hal_uart.h"

#define UART1_BASE 0x20000000u
#define UART2_BASE 0x20000080u

#define REG_RBR_THR 0x00
#define REG_BRDL    0x00
#define REG_IER     0x04
#define REG_FCR     0x08
#define REG_LCR     0x0C
#define REG_LSR     0x14

#define LSR_DR      0x01
#define LSR_THRE    0x20

/* divisor latch: baud = Fclk / (16 * BRDL). Default 1 (= what uart.S used).
 * BRDL_PC / BRDL_PEER set the two ports separately (e.g. a slow USB-UART to
 * the PC and the full rate on the board-to-board link). */
#ifndef BRDL
#define BRDL 1
#endif
#ifndef BRDL_PC
#define BRDL_PC BRDL
#endif
#ifndef BRDL_PEER
#define BRDL_PEER BRDL
#endif

#define R8(base, off) (*(volatile uint8_t *)((base) + (off)))

uint32_t hal_last_wait;

static inline uint32_t base_of(int port) { return port == 2 ? UART2_BASE : UART1_BASE; }

void hal_uart_init(int port)
{
    uint32_t b = base_of(port);
    R8(b, REG_LCR) = 0x80;            /* DLAB = 1                        */
    R8(b, REG_BRDL) = (uint8_t)(port == 2 ? BRDL_PEER : BRDL_PC);
    R8(b, REG_LCR) = 0x03;            /* DLAB = 0, 8 data, 1 stop, no par */
    R8(b, REG_FCR) = 0x87;            /* FIFO on, clear RX/TX, trig 8    */
    R8(b, REG_IER) = 0x00;            /* polled, no interrupts           */
}

void hal_uart_putc(int port, uint8_t c)
{
    uint32_t b = base_of(port);
    while (!(R8(b, REG_LSR) & LSR_THRE)) { }
    R8(b, REG_RBR_THR) = c;
}

int hal_uart_rx_ready(int port)
{
    return (R8(base_of(port), REG_LSR) & LSR_DR) != 0;
}

int hal_uart_getc(int port, uint8_t *c, uint32_t timeout)
{
    uint32_t b = base_of(port);
    uint32_t n = 0;
    while (!(R8(b, REG_LSR) & LSR_DR)) {
        ++n;
        if (timeout && n >= timeout) { hal_last_wait = n; return -1; }
    }
    hal_last_wait = n;
    *c = R8(b, REG_RBR_THR);
    return 0;
}
