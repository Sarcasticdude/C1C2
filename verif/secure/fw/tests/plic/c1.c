/* PLIC register map (base 0x2100_0000, 8 sources, 1 context): priority,
 * pending, enable, threshold, claim read back; unmapped/other-context
 * addresses read 0. info: 0 enable readback, 1 threshold readback */
#include "result.h"
#define PLIC(off) (*(volatile uint32_t *)(0x21000000u + (off)))

int main(void) {
    res_init();
    uint32_t id = 0;
    for (uint32_t s = 1; s <= 8; s++) PLIC(4 * s) = s + 3;
    for (uint32_t s = 1; s <= 8; s++) check(++id, PLIC(4 * s) == ((s + 3) & 0xF));
    PLIC(0) = 7;  PLIC(4 * 9) = 7;                 /* source 0 / 9 do not exist */
    check(++id, PLIC(0) == 0);
    check(++id, PLIC(4 * 9) == 0);
    check(++id, PLIC(0x1000) == 0);                /* nothing pending (all IRQs idle) */
    PLIC(0x2000) = 0xFFFFFFFFu;
    uint32_t en = PLIC(0x2000);
    check(++id, en == 0x1FEu);                     /* sources 8..1 */
    check(++id, PLIC(0x2080) == 0);                /* context 1 not present */
    check(++id, PLIC(0x2004) == 0);                /* inside enable stride */
    PLIC(0x200000) = 0x5u;
    uint32_t th = PLIC(0x200000);
    check(++id, th == 5);
    check(++id, PLIC(0x201000) == 0);              /* context 1 threshold */
    check(++id, PLIC(0x200004) == 0);              /* claim: nothing pending */
    check(++id, PLIC(0x200008) == 0);
    PLIC(0x2000) = 0;
    check(++id, PLIC(0x2000) == 0);
    res_info(0, en); res_info(1, th);
    res_done();
    return 0;
}
