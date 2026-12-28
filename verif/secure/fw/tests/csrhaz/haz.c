/* CSR read-after-write regression (built by c1.c).
 * Every CSR write must be visible to the very next instruction, whether that
 * instruction reads the CSR explicitly (csrr), implicitly (mret reads mepc,
 * a trap reads mtvec) or through an alias (cycle reads mcycle).
 * C1 used to commit CSR writes one stage late, failing all of these. */
#include "result.h"

static volatile uint32_t landed;

static void csr_hazards(void)
{
    uint32_t a, b, c, d, e;

    __asm__ volatile(".option push\n.option norvc\n"
                     "csrw mscratch, %2\ncsrr %0, mscratch\n"
                     "csrw mscratch, %3\nnop\ncsrr %1, mscratch\n"
                     ".option pop" : "=&r"(a), "=&r"(b) : "r"(0x1111u), "r"(0x2222u));
    check(1, a == 0x1111u);
    check(2, b == 0x2222u);
    __asm__ volatile(".option push\n.option norvc\n"
                     "csrw mcycleh, %2\ncsrr %0, mcycleh\n"
                     "csrw mcycleh, %3\nnop\ncsrr %1, mcycleh\n"
                     ".option pop" : "=&r"(c), "=&r"(d) : "r"(0x3333u), "r"(0x4444u));
    check(3, c == 0x3333u);
    check(4, d == 0x4444u);
    /* set/clear forms */
    __asm__ volatile("csrw mscratch, zero\ncsrs mscratch, %1\ncsrr %0, mscratch"
                     : "=r"(e) : "r"(0x50u));
    check(5, e == 0x50u);
    __asm__ volatile("csrc mscratch, %1\ncsrr %0, mscratch" : "=r"(e) : "r"(0x10u));
    check(6, e == 0x40u);
    /* alias: mcycle write, then cycle read on the next instruction */
    __asm__ volatile("csrw mcycleh, zero\ncsrw mcycle, %1\ncsrr %0, cycle"
                     : "=r"(e) : "r"(0x10000000u));
    check(7, e >= 0x10000000u && e < 0x10000010u);

    /* csrw mepc; mret: must return to the freshly written mepc */
    landed = 0;
    __asm__ volatile(".option push\n.option norvc\n"
                     "la t0, 1f\n"
                     "li t1, 0x1800\ncsrs mstatus, t1\n"   /* MPP = M */
                     "csrw mepc, t0\nmret\n"
                     "j 2f\n"                                /* stale mepc lands here */
                     "1: li t1, 1\nsw t1, %0\n"
                     "2:\n.option pop" : "=m"(landed) :: "t0", "t1", "memory");
    check(8, landed == 1);

    /* csrw mtvec; ecall: the trap must use the freshly written mtvec */
    uint32_t old_tvec;
    landed = 0;
    __asm__ volatile(".option push\n.option norvc\n"
                     "csrr %1, mtvec\n"
                     "la t0, 3f\n"
                     "csrw mtvec, t0\necall\n"
                     "j 4f\n"
                     ".balign 4\n"
                     "3: li t1, 2\nsw t1, %0\n"
                     "csrr t1, mepc\naddi t1, t1, 4\ncsrw mepc, t1\nmret\n"
                     "4: csrw mtvec, %1\n.option pop"
                     : "=m"(landed), "=&r"(old_tvec) :: "t0", "t1", "memory");
    check(9, landed == 2);
}
