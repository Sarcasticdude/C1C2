/* hal_uart.h - polled UART driver for the two 16550-style UARTs of the SoC.
 *
 *   port 1 (CX_PORT_PC)   : UART1 @ 0x2000_0000  -> the local PC
 *   port 2 (CX_PORT_PEER) : UART2 @ 0x2000_0080  -> the other FPGA
 *
 * Same register programming as the original uart.S / uart2.S (8N1, FIFO on,
 * divisor latch = BRDL), but written in C so that receive can time out and
 * can be polled on both ports - neither was possible with the asm drivers.
 */
#ifndef HAL_UART_H
#define HAL_UART_H
#include <stdint.h>

#define CX_PORT_PC    1
#define CX_PORT_PEER  2

/* Core clock, only used to turn milliseconds into poll-loop iterations.
 * Rough is fine: timeouts just need to be "long enough". */
#ifndef CPU_HZ
#define CPU_HZ 50000000u
#endif
#define HAL_POLL_CYCLES 10u   /* approx. cycles per iteration of the poll loop */
#define HAL_MS(ms) ((uint32_t)(ms) * (CPU_HZ / 1000u / HAL_POLL_CYCLES))

void     hal_uart_init(int port);
void     hal_uart_putc(int port, uint8_t b);
/* returns 0 and stores the byte, or -1 after `timeout` poll iterations.
 * timeout == 0 waits forever. */
int      hal_uart_getc(int port, uint8_t *b, uint32_t timeout);
int      hal_uart_rx_ready(int port);
/* number of poll iterations spent before the last byte arrived (entropy) */
extern uint32_t hal_last_wait;

#endif
