/* SCC countermeasure fault injection (C1 v2 only; run with +INJ=<kind>).
 * The firmware enables NMI-on-fatal-alert, flags the testbench that it is
 * ready, and computes until the NMI arrives. The NMI handler checks that
 * secstat shows a fatal alert from exactly the expected source (written by
 * the testbench into result slot 11 as a secstat bit index) and that the
 * crash-dump CSRs captured the NMI.
 * info: 0 secstat, 1 mncause, 2 mnepc, 3 crash cause, 4 loop iterations */
#include "result.h"

#define READY 0xA1E70001u
static volatile uint32_t iters, sink;

void nmi_c(void) {
    uint32_t st, cause, epc, ccause;
    __asm__ volatile("csrr %0, 0x7C1" : "=r"(st));
    __asm__ volatile("csrr %0, 0x742" : "=r"(cause));
    __asm__ volatile("csrr %0, 0x741" : "=r"(epc));
    __asm__ volatile("csrr %0, 0x7C5" : "=r"(ccause));
    uint32_t want = __result_block[11];
    res_info(0, st); res_info(1, cause); res_info(2, epc); res_info(3, ccause);
    res_info(4, iters);
    check(1, st & 1u);                               /* fatal alert latched */
    check(2, want >= 8 && want <= 10);
    check(3, (st & 0x700u) == (1u << want));         /* exactly this source */
    check(4, cause == 0x80000001u);                  /* NMI cause: fatal alert */
    check(5, ccause == 0x80000001u);                 /* crash dump caught it */
    res_done();
}
/* NMI stub (ROM 0x100) saved t0 in mnscratch; this runs on the same stack */
__asm__(".globl nmi_entry\nnmi_entry:\n  la sp, __stack_top\n  call nmi_c\n1: j 1b\n");

int main(void) {
    res_init();
    __asm__ volatile("csrw 0x7C0, %0" :: "r"(1u << 5));   /* NMI on fatal alert */
    uint32_t st;
    __asm__ volatile("csrr %0, 0x7C1" : "=r"(st));
    check(10, st == 0);                                   /* no alert before injection */
    __result_block[10] = READY;
    uint32_t x = 1;
    for (iters = 0; iters < 20000; iters++) {
        x = x * 1103515245u + 12345u;
        sink = x ^ (x >> 7);
    }
    /* no injection (slot 11 still 0): the run must end without any alert */
    __asm__ volatile("csrr %0, 0x7C1" : "=r"(st));
    check(11, __result_block[11] == 0 && st == 0);
    res_done();
    return 0;
}
