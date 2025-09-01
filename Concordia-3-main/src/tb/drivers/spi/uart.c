#include "uart.h"

#define UART_BASE      0x20000000UL

#define REG_RBR        (*(volatile uint8_t *)(UART_BASE + 0x00)) // Receiver buffer (read)
#define REG_THR        (*(volatile uint8_t *)(UART_BASE + 0x00)) // Transmit register (write)
#define REG_IER        (*(volatile uint8_t *)(UART_BASE + 0x04))
#define REG_FCR        (*(volatile uint8_t *)(UART_BASE + 0x08))
#define REG_LCR        (*(volatile uint8_t *)(UART_BASE + 0x0C))
#define REG_LSR        (*(volatile uint8_t *)(UART_BASE + 0x14))

#define LSR_THRE       0x20
#define LSR_DATA_READY 0x01
#define LCR_DLAB       0x80
#define LCR_8N1        0x03
#define FCR_CONF       (0x01 | 0x02 | 0x04 | 0x80)  // FIFO | RXCLR | TXCLR | MODE0

void uart_init(void) {
    // Enable access to baud rate divisor
    REG_LCR = LCR_DLAB;
    REG_THR = 27;  // Baud rate divisor low byte (BRDL) for 115200 @ 50 MHz
    REG_LCR = LCR_8N1;  // 8-bit, no parity, 1 stop bit (DLAB cleared)

    // Enable FIFO, clear TX and RX FIFOs
    REG_FCR = FCR_CONF;

    // Disable interrupts
    REG_IER = 0x00;
}

void uart_putc(uint8_t c) {
    REG_THR = c;
    while (!(REG_LSR & LSR_THRE));
}

uint8_t uart_getc(void) {
    while (!(REG_LSR & LSR_DATA_READY));
    return REG_RBR;
}

void uart_write(const uint8_t *buf, int len) {
    for (int i = 0; i < len; ++i) {
        uart_putc(buf[i]);
    }
}

void uart_read(uint8_t *buf, int len) {
    for (int i = 0; i < len; ++i) {
        buf[i] = uart_getc();
    }
}
