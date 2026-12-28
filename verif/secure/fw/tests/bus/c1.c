/* Secure-zone AXI4-Lite bus: decode, byte lanes, error responses, the
 * guard on the application zone before and after APP_LOCK, system control.
 *
 * The testbench puts a RAM in the shared window (0x8500_0000, with wait
 * states) and one where the device window's 0xE000_3000 must arrive, and
 * answers SLVERR everywhere else on that port and on the mailbox port.
 * info: 0 trap count, 1 last mcause, 2 last mtval, 3 mtime delta */
#include "result.h"

#define W(a)   (*(volatile uint32_t *)(a))
#define H(a)   (*(volatile uint16_t *)(a))
#define B(a)   (*(volatile uint8_t  *)(a))
#define RAM    0x85000000u
#define UART   0x20000000u
#define TIMER  0x20000C00u
#define MBX    0x20000500u
#define SYS    0x20000600u       /* 0 CTRL, 4 GUARD_CNT, 8 GUARD_ADDR */
#define DEV    0xE0003000u       /* application-zone device window */
#define C2_RELEASE 1u
#define APP_LOCK   2u
#define C2_DEBUG   4u

/* a load / store that is expected to fault: 4-byte instruction, skipped by trap_entry */
static uint32_t ld(uint32_t a) {
    uint32_t v;
    __asm__ volatile(".option push\n.option norvc\nlw %0, 0(%1)\n.option pop" : "=r"(v) : "r"(a) : "memory");
    return v;
}
static void st(uint32_t a, uint32_t v) {
    __asm__ volatile(".option push\n.option norvc\nsw %1, 0(%0)\n.option pop" :: "r"(a), "r"(v) : "memory");
}
static void stb(uint32_t a, uint32_t v) {
    __asm__ volatile(".option push\n.option norvc\nsb %1, 0(%0)\n.option pop" :: "r"(a), "r"(v) : "memory");
}
static int faulted(uint32_t n0, uint32_t cause, uint32_t addr) {
    return trap_count == n0 + 1 && trap_mcause == cause && trap_mtval == addr;
}

int main(void)
{
    res_init();
    uint32_t n;

    /* 1: application-memory window, word / half / byte lanes */
    for (uint32_t i = 0; i < 64; i++) W(RAM + 4 * i) = 0xC1C20000u + i * 0x01010101u;
    uint32_t bad = 0;
    for (uint32_t i = 0; i < 64; i++) bad += W(RAM + 4 * i) != 0xC1C20000u + i * 0x01010101u;
    check(1, bad == 0);
    W(RAM + 0x100) = 0x11223344u;
    B(RAM + 0x101) = 0xAA;
    check(2, W(RAM + 0x100) == 0x1122AA44u);
    H(RAM + 0x102) = 0xBEEF;
    check(3, W(RAM + 0x100) == 0xBEEFAA44u);
    check(4, B(RAM + 0x100) == 0x44 && B(RAM + 0x103) == 0xBE && H(RAM + 0x100) == 0xAA44);
    B(RAM + 0x103) = 0x5C; B(RAM + 0x100) = 0x01; B(RAM + 0x102) = 0x7E;
    check(5, W(RAM + 0x100) == 0x5C7EAA01u);
    check(6, (int8_t)B(RAM + 0x101) == (int8_t)0xAA && *(volatile int16_t *)(RAM + 0x100) == (int16_t)0xAA01);
    check(7, trap_count == 0);

    /* 2: slave error on the application-memory port -> access fault, and the
     *    next legal transaction is clean */
    n = trap_count; (void)ld(0x86000000u);        check(10, faulted(n, 5, 0x86000000u));
    n = trap_count; st(0x86000010u, 1);           check(11, faulted(n, 7, 0x86000010u));
    n = trap_count; stb(0x9FFFFFFFu, 1);          check(12, faulted(n, 7, 0x9FFFFFFFu));
    check(13, W(RAM + 0x100) == 0x5C7EAA01u);

    /* 3: address in the peripheral window that no port decodes (DECERR) */
    n = trap_count; (void)ld(0x20004000u);        check(20, faulted(n, 5, 0x20004000u));
    n = trap_count; st(0x21FFFFFCu, 0);           check(21, faulted(n, 7, 0x21FFFFFCu));
    /* 4: address outside every window (the core's own access fault) */
    n = trap_count; (void)ld(0x30000000u);        check(22, faulted(n, 5, 0x30000000u));
    n = trap_count; st(0x60000000u, 0);           check(23, faulted(n, 7, 0x60000000u));
    check(24, W(SYS + 4) == 0);                   /* none of those is the guard's */
    /* 5: the mailbox port answers with an error in this bench */
    n = trap_count; (void)ld(MBX);                check(25, faulted(n, 5, MBX));
    n = trap_count; st(MBX + 4, 0);               check(26, faulted(n, 7, MBX + 4));

    /* 6: timer registers */
    uint32_t t0 = W(TIMER + 8), t1 = W(TIMER + 8);
    check(30, t1 > t0 && W(TIMER + 0xC) == 0);
    check(31, W(TIMER + 0) == 0xFFFFFFFFu && W(TIMER + 4) == 0xFFFFFFFFu);
    W(TIMER + 0) = 0x12345678u;
    W(TIMER + 4) = 0x7FFFFFFFu;
    check(32, W(TIMER + 0) == 0x12345678u && W(TIMER + 4) == 0x7FFFFFFFu);
    n = trap_count; stb(TIMER + 0, 0);            check(33, faulted(n, 7, TIMER + 0));   /* word writes only */
    n = trap_count; (void)ld(TIMER + 0x10);       check(34, faulted(n, 5, TIMER + 0x10));
    check(35, W(TIMER + 0) == 0x12345678u);
    W(TIMER + 4) = 0xFFFFFFFFu; W(TIMER + 0) = 0xFFFFFFFFu;

    /* 7: UART registers (4 bytes apart), scratch register and divisor latch */
    W(UART + 4 * 3) = 0x83;                       /* LCR: DLAB */
    W(UART + 4 * 1) = 0;  W(UART + 4 * 0) = 1;    /* divisor 1 */
    check(40, (W(UART + 4 * 0) & 0xFF) == 1 && (W(UART + 4 * 3) & 0xFF) == 0x83);
    W(UART + 4 * 3) = 0x03;
    W(UART + 4 * 2) = 0x07;
    W(UART + 4 * 7) = 0xA5;                       /* scratch */
    check(41, (W(UART + 4 * 7) & 0xFF) == 0xA5 && (W(UART + 4 * 3) & 0xFF) == 0x03);
    check(42, (W(UART + 4 * 5) & 0x60) == 0x60);  /* LSR: transmitter empty */
    n = trap_count; (void)ld(UART + 0x20);        check(43, faulted(n, 5, UART + 0x20));
    static const char msg[] = "secure bus ok\n";
    for (const char *p = msg; *p; p++) {
        while (!(W(UART + 4 * 5) & 0x20)) {}
        W(UART + 4 * 0) = (uint8_t)*p;
    }
    while ((W(UART + 4 * 5) & 0x40) == 0) {}      /* wait until the shifter is empty */

    /* 8: application zone before the lock: all of the DDR and the device
     *    window, nothing else; the device window arrives at 0x2000_3000 */
    W(DEV + 0x10) = 0xD0D0CAFEu;
    B(DEV + 0x11) = 0x5A;
    check(50, W(DEV + 0x10) == 0xD0D05AFEu && W(RAM + 0x10) != 0xD0D05AFEu);
    uint32_t g = W(SYS + 4);
    check(51, g == 0);
    n = trap_count; (void)ld(0xA0000000u);        check(52, faulted(n, 5, 0xA0000000u));   /* past the DDR */
    n = trap_count; st(0xE0010000u, 0);           check(53, faulted(n, 7, 0xE0010000u));   /* past the devices */
    n = trap_count; (void)ld(0xDFFFFFFCu);        check(54, faulted(n, 5, 0xDFFFFFFCu));
    n = trap_count; st(0xFFFFFFFCu, 0);           check(55, faulted(n, 7, 0xFFFFFFFCu));
    check(56, W(SYS + 4) == 4 && W(SYS + 8) == 0xFFFFFFFCu);

    /* 9: system control */
    check(60, W(SYS) == 0);
    n = trap_count; stb(SYS, C2_DEBUG);           check(61, faulted(n, 7, SYS) && W(SYS) == 0);   /* word writes only */
    n = trap_count; st(SYS + 4, 0);               check(62, faulted(n, 7, SYS + 4));             /* read-only */
    n = trap_count; (void)ld(SYS + 0xC);          check(63, faulted(n, 5, SYS + 0xC));
    W(SYS) = C2_RELEASE;                          check(64, W(SYS) == 0);              /* not without the lock */
    W(SYS) = C2_DEBUG;                            check(65, W(SYS) == C2_DEBUG);
    W(SYS) = APP_LOCK | C2_RELEASE;               check(66, W(SYS) == (C2_DEBUG | APP_LOCK | C2_RELEASE));
    W(SYS) = 0;                                   check(67, W(SYS) == 7);              /* bits only set */

    /* 10: after the lock: the shared window only */
    check(70, W(RAM + 0x100) == 0x5C7EAA01u);
    W(0x85FFFFFCu) = 0x1234ABCDu;                 check(71, W(0x85FFFFFCu) == 0x1234ABCDu);
    n = trap_count; (void)ld(0x84FFFFFCu);        check(72, faulted(n, 5, 0x84FFFFFCu));
    n = trap_count; st(0x86000000u, 1);           check(73, faulted(n, 7, 0x86000000u));
    n = trap_count; (void)ld(0x80000000u);        check(74, faulted(n, 5, 0x80000000u));
    n = trap_count; (void)ld(0x80200000u);        check(75, faulted(n, 5, 0x80200000u));
    n = trap_count; st(DEV + 0x10, 0);            check(76, faulted(n, 7, DEV + 0x10));
    n = trap_count; stb(0x84FFFFFFu, 0);          check(77, faulted(n, 7, 0x84FFFFFFu));
    check(78, W(SYS + 4) == 4 + 6 && W(SYS + 8) == 0x84FFFFFFu);
    check(79, W(UART + 4 * 7) == 0xA5 && W(TIMER + 8) > t1);   /* own devices unaffected */

    res_info(0, trap_count); res_info(1, trap_mcause); res_info(2, trap_mtval); res_info(3, t1 - t0);
    res_done();
    return 0;
}
