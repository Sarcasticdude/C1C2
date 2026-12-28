/* Debug module end-to-end (C1 v2, run with +JTAGTEST): firmware spins with
 * s1 = 0x5A5A1234 until s2 becomes 0xC0FFEE01. The testbench, over JTAG,
 * halts the core, reads dpc / s1 / mscratch / a memory word, writes s2 and
 * the memory word, single-steps, and resumes. Result slot 15 = 0x600D when
 * all debugger-side checks passed.
 * info: 0 s2 seen, 1 mailbox, 2 spins */
#include "result.h"

volatile uint32_t mailbox = 0x11223344u;

int main(void) {
    res_init();
    __result_block[14] = (uint32_t)(uintptr_t)&mailbox;
    __asm__ volatile("csrw mscratch, %0" :: "r"(0x0BADF00Du));
    uint32_t s2v, spins;
    __asm__ volatile(
        "li   s1, 0x5A5A1234\n"
        "li   s2, 0\n"
        "la   t0, 1f\n"
        "sw   t0, 48(%[rb])\n"            /* slot 12: loop start */
        "la   t0, 2f\n"
        "sw   t0, 52(%[rb])\n"            /* slot 13: loop end */
        "li   t0, 0xDB600001\n"
        "sw   t0, 40(%[rb])\n"            /* slot 10: ready */
        "li   t1, 0\n"
        "li   t2, 0xC0FFEE01\n"
        "li   t3, 3000000\n"
        "1:   addi t1, t1, 1\n"
        "     beq  s2, t2, 2f\n"
        "     bne  t1, t3, 1b\n"
        "2:   mv   %[o], s2\n"
        "     mv   %[n], t1\n"
        : [o] "=r"(s2v), [n] "=r"(spins)
        : [rb] "r"(__result_block)
        : "s1", "s2", "t0", "t1", "t2", "t3", "memory");
    res_info(0, s2v); res_info(1, mailbox); res_info(2, spins);
    check(1, s2v == 0xC0FFEE01u);
    check(2, mailbox == 0x55667788u);
    check(3, __result_block[15] == 0x600Du);
    res_done();
    return 0;
}
