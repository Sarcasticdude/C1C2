/* Result block shared with tb_c1.sv (top 256 B of DMEM). */
#ifndef RESULT_H
#define RESULT_H
#include <stdint.h>

#define RES_PASS 0x600D600Du
#define RES_FAIL 0x0BAD0BADu

extern volatile uint32_t __result_block[];
extern volatile uint32_t trap_mcause, trap_mtval, trap_count;

static inline void res_init(void) {
    for (int i = 0; i < 64; i++) __result_block[i] = 0;
}
/* Record one check; id identifies the first failure in the testbench log. */
static inline void check(uint32_t id, int ok) {
    __result_block[1]++;
    if (!ok) {
        if (__result_block[2] == 0) __result_block[3] = id;
        __result_block[2]++;
    }
}
static inline void res_info(int slot, uint32_t v) { __result_block[4 + slot] = v; }
static inline void res_done(void) {
    __result_block[0] = __result_block[2] ? RES_FAIL : RES_PASS;
    for (;;) {}
}
#endif
