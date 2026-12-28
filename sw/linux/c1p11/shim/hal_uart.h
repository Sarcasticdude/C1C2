#ifndef C1P11_SHIM_HAL_UART_H
#define C1P11_SHIM_HAL_UART_H
#define CX_PORT_PC 1
static inline void hal_uart_init(int port) { (void)port; }
#endif
