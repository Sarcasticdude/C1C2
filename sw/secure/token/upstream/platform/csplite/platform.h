/* platform.h - CSP-lite secure-core helpers shared by the demo and the tests.
 *   - text output on UART1 (console / PC link) for self-tests and fatal traps
 *   - cycle counter (mcycle, 50 MHz on the boards)
 *   - result block at the top of S DMEM, read by the VCS bench */
#ifndef CSPLITE_PLATFORM_H
#define CSPLITE_PLATFORM_H
#include <stdint.h>

#define RES_PASS 0x600D600Du
#define RES_FAIL 0x0BAD0BADu

extern volatile uint32_t __result_block[];  /* [0] verdict [1] checks [2] fails [3] first fail id [4..] info */
extern uint32_t __stack_floor[], _stack_top[];

void     cx_puts(const char *s);             /* UART1 */
void     cx_puthex(uint32_t v, int digits);
void     cx_putdec(uint32_t v);
void     cx_puthexbuf(const uint8_t *p, uint32_t n);

static inline uint32_t cx_cycles(void)
{
    uint32_t c;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(c));
    return c;
}
/* bytes of stack never written since reset (start_s.S paints it) */
uint32_t cx_stack_unused(void);
/* per-operation stack measurement: paint the free stack below the caller,
 * run the operation, then read how deep it went (bytes below the paint mark) */
void     cx_stack_paint(void);
uint32_t cx_stack_peak(void);

#endif
