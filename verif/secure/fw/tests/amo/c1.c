/* AMO / LR / SC: every AMO funct5 with rs2 produced by the instruction just
 * before (forwarded into MEM), the old value used immediately after, and
 * LR/SC success and failure. Reference results computed in C.
 * info: 0 number of AMO cases */
#include "result.h"

static volatile uint32_t cell;

#define AMO(op, mem, v) ({ uint32_t _o, _t;                                  \
    __asm__ volatile(".option push\n.option arch,+a\n"                       \
        "addi %1, %3, 0\n"            /* rs2 produced right before */         \
        #op ".w %0, %1, (%2)\n"                                               \
        "addi %0, %0, 0\n"            /* rd consumed right after   */         \
        ".option pop\n"                                                       \
        : "=&r"(_o), "=&r"(_t) : "r"(mem), "r"(v) : "memory"); _o; })

static uint32_t ref(int k, uint32_t a, uint32_t b) {
    switch (k) {
    case 0: return a + b;   case 1: return b;       case 2: return a ^ b;
    case 3: return a & b;   case 4: return a | b;
    case 5: return (int32_t)a < (int32_t)b ? a : b;
    case 6: return (int32_t)a > (int32_t)b ? a : b;
    case 7: return a < b ? a : b;  default: return a > b ? a : b;
    }
}

int main(void) {
    res_init();
    static const uint32_t A[] = {0, 1, 0x7FFFFFFFu, 0x80000000u, 0xFFFFFFFFu, 0x12345678u};
    static const uint32_t B[] = {5, 0xFFFFFFFEu, 0x80000001u, 0x7FFFFFFFu, 0xA5A5A5A5u, 0};
    uint32_t id = 0, n = 0;
    for (int k = 0; k < 9; k++)
        for (int i = 0; i < 6; i++) {
            uint32_t a = A[i], b = B[(i + k) % 6], o = 0;
            cell = a;
            switch (k) {
            case 0: o = AMO(amoadd, &cell, b);  break; case 1: o = AMO(amoswap, &cell, b); break;
            case 2: o = AMO(amoxor, &cell, b);  break; case 3: o = AMO(amoand, &cell, b);  break;
            case 4: o = AMO(amoor, &cell, b);   break; case 5: o = AMO(amomin, &cell, b);  break;
            case 6: o = AMO(amomax, &cell, b);  break; case 7: o = AMO(amominu, &cell, b); break;
            default: o = AMO(amomaxu, &cell, b); break;
            }
            check(++id, o == a);
            check(++id, cell == ref(k, a, b));
            n++;
        }
    /* LR/SC: success writes and returns 0; a second SC without LR fails. */
    uint32_t v, sc1, sc2;
    cell = 0x1111u;
    __asm__ volatile(".option push\n.option arch,+a\n"
        "lr.w %0, (%3)\n addi %0, %0, 1\n sc.w %1, %0, (%3)\n"
        "sc.w %2, %0, (%3)\n.option pop\n"
        : "=&r"(v), "=&r"(sc1), "=&r"(sc2) : "r"(&cell) : "memory");
    check(++id, v == 0x1112u);
    check(++id, sc1 == 0);
    check(++id, sc2 != 0);
    check(++id, cell == 0x1112u);
    res_info(0, n);
    res_done();
    return 0;
}
