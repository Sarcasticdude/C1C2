#ifndef UART_H
#define UART_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

void uart_init(void);
void uart_putc(uint8_t c);
uint8_t uart_getc(void);
void uart_write(const uint8_t *buf, int len);
void uart_read(uint8_t *buf, int len);

#ifdef __cplusplus
}
#endif

#endif
