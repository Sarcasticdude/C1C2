/* System control, the orders that are refused: C2_RELEASE without APP_LOCK,
 * C2_DEBUG_EN after APP_LOCK. (tests/bus takes the other path.) The
 * testbench stops the run if the application core is ever released without
 * the lock or an access outside the shared window goes out after it.
 * info: 0 final CTRL, 1 GUARD_CNT, 2 GUARD_ADDR */
#include "result.h"

#define W(a)   (*(volatile uint32_t *)(a))
#define RAM    0x85000000u
#define SYS    0x20000600u
#define C2_RELEASE 1u
#define APP_LOCK   2u
#define C2_DEBUG   4u

static uint32_t ld(uint32_t a) {
    uint32_t v;
    __asm__ volatile(".option push\n.option norvc\nlw %0, 0(%1)\n.option pop" : "=r"(v) : "r"(a) : "memory");
    return v;
}

static void st(uint32_t a, uint32_t v) {
    __asm__ volatile(".option push\n.option norvc\nsw %1, 0(%0)\n.option pop" :: "r"(a), "r"(v) : "memory");
}

int main(void)
{
    res_init();
    uint32_t n;

    check(1, W(SYS) == 0);
    st(0x80001000u, 1);                       /* DDR outside the shared window: allowed now */
    check(2, trap_count == 1 && trap_mcause == 7);   /* (the testbench has no RAM there: SLVERR) */
    check(3, W(SYS + 4) == 0);                /* ... which is not a refusal by the guard */

    for (int i = 0; i < 5; i++) W(SYS) = C2_RELEASE;
    check(4, W(SYS) == 0);
    W(SYS) = APP_LOCK;
    check(5, W(SYS) == APP_LOCK);
    W(SYS) = C2_DEBUG;
    check(6, W(SYS) == APP_LOCK);
    W(SYS) = C2_DEBUG | C2_RELEASE;
    check(7, W(SYS) == (APP_LOCK | C2_RELEASE));

    W(RAM + 8) = 0x600DF00Du;
    check(8, W(RAM + 8) == 0x600DF00Du);
    n = trap_count; (void)ld(0x80001000u);
    check(9, trap_count == n + 1 && trap_mcause == 5 && trap_mtval == 0x80001000u);
    check(10, W(SYS + 4) == 1 && W(SYS + 8) == 0x80001000u);
    for (int i = 0; i < 300; i++) (void)ld(0x90000000u + 4 * i);
    check(11, W(SYS + 4) == 255);

    res_info(0, W(SYS)); res_info(1, W(SYS + 4)); res_info(2, W(SYS + 8));
    res_done();
    return 0;
}
