/* Bus-error test: repeated loads from an unmapped address must each raise
 * exactly one load access fault (mcause 5), and the error must not leak into
 * the next, legal bus transaction (wb_mux fix 41f2549): every fault is
 * followed at once by a DMEM store/load that must complete normally. */
#include "result.h"
#define N 3000
static volatile uint32_t buf[256];

int main(void)
{
    res_init();
    uint32_t bad = 0;
    for (int i = 0; i < N; i++) {
        __asm__ volatile (".option push\n.option norvc\nlw t0, 0(%0)\n.option pop"
                          :: "r"(0x30000000u + (uint32_t)(i & 0xff) * 4u) : "t0", "memory");
        buf[i & 255] = (uint32_t)i;                  /* legal access right after */
        bad += buf[i & 255] != (uint32_t)i;
    }
    check(1, trap_count == N);
    check(2, trap_mcause == 5u && trap_mtval >= 0x30000000u);
    check(3, bad == 0);
    res_info(0, trap_count);
    res_info(1, bad);
    res_done();
    return 0;
}
