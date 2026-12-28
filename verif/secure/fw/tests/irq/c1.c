/* Interrupts: machine timer, machine external (the mailbox request line,
 * driven by the testbench), direct and vectored mtvec, masking, and
 * interrupts landing on a stream of divides (results must stay exact).
 * The secure zone has no PLIC: the mailbox lines go straight to MEIP.
 * Result slot 10 asks the testbench for the line: 0xE1E10001 raise it,
 * 0xE1E10002 drop it.
 * info: 0 timer irq count, 1 external irq count, 2 unused, 3 mepc of the
 *       first timer irq, 4 divides checked, 5 vectored-mode irq count */
#include "result.h"

#define CLINT(o) (*(volatile uint32_t *)(0x20000C00u + (o)))   /* 0 cmp lo, 4 cmp hi, 8 time lo, c time hi */
#define EXT_RAISE 0xE1E10001u
#define EXT_DROP  0xE1E10002u

volatile uint32_t n_timer, n_ext, claim_id, first_mepc, n_vec, last_cause, n_exc;

static inline void timer_off(void) { CLINT(4) = 0xFFFFFFFFu; CLINT(0) = 0xFFFFFFFFu; }
static inline void timer_in(uint32_t dt) {
    uint32_t now = CLINT(8);
    CLINT(4) = 0xFFFFFFFFu; CLINT(0) = now + dt; CLINT(4) = CLINT(12);
}

/* C part of the handler: called with mcause, returns nothing */
void irq_c(uint32_t cause, uint32_t epc) {
    last_cause = cause;
    if (cause == 0x80000007u) {
        if (n_timer == 0) first_mepc = epc;
        n_timer++;
        timer_off();
    } else if (cause == 0x8000000Bu) {
        __result_block[10] = EXT_DROP;  /* the testbench drops the line */
        for (volatile int k = 0; k < 8; k++) {}
        n_ext++;
    } else {
        n_exc++;
    }
}

/* Direct-mode entry: save caller-saved regs, call irq_c, mret. Exceptions
 * skip a 4-byte instruction (none are expected here). */
__asm__(
    ".balign 4\n"
    "irq_entry:\n"
    "  addi sp, sp, -64\n"
    "  sw ra,0(sp); sw t0,4(sp); sw t1,8(sp); sw t2,12(sp); sw a0,16(sp); sw a1,20(sp)\n"
    "  sw a2,24(sp); sw a3,28(sp); sw a4,32(sp); sw a5,36(sp); sw a6,40(sp); sw a7,44(sp)\n"
    "  sw t3,48(sp); sw t4,52(sp); sw t5,56(sp); sw t6,60(sp)\n"
    "  csrr a0, mcause\n"
    "  csrr a1, mepc\n"
    "  bltz a0, 1f\n"
    "  addi t0, a1, 4\n"
    "  csrw mepc, t0\n"
    "1: call irq_c\n"
    "  lw ra,0(sp); lw t0,4(sp); lw t1,8(sp); lw t2,12(sp); lw a0,16(sp); lw a1,20(sp)\n"
    "  lw a2,24(sp); lw a3,28(sp); lw a4,32(sp); lw a5,36(sp); lw a6,40(sp); lw a7,44(sp)\n"
    "  lw t3,48(sp); lw t4,52(sp); lw t5,56(sp); lw t6,60(sp)\n"
    "  addi sp, sp, 64\n"
    "  mret\n"
    /* vectored table: entry 7 (timer) counts in n_vec, others go to irq_entry */
    ".balign 64\n"
    "vec_table:\n"
    "  j irq_entry\n  j irq_entry\n  j irq_entry\n  j irq_entry\n"
    "  j irq_entry\n  j irq_entry\n  j irq_entry\n  j vec_timer\n"
    "  j irq_entry\n  j irq_entry\n  j irq_entry\n  j irq_entry\n"
    "vec_timer:\n"
    "  addi sp, sp, -16\n  sw t0, 0(sp)\n  sw t1, 4(sp)\n"
    "  la t0, n_vec\n  lw t1, 0(t0)\n  addi t1, t1, 1\n  sw t1, 0(t0)\n"
    "  li t0, 0x20000C00\n  li t1, -1\n  sw t1, 4(t0)\n  sw t1, 0(t0)\n"
    "  lw t0, 0(sp)\n  lw t1, 4(sp)\n  addi sp, sp, 16\n  mret\n");
extern char irq_entry[], vec_table[];

static void enable(uint32_t mie_bits) {
    __asm__ volatile("csrw mie, %0" :: "r"(mie_bits));
    __asm__ volatile("csrsi mstatus, 8");
}
static void disable_all(void) {
    __asm__ volatile("csrci mstatus, 8");
    __asm__ volatile("csrw mie, zero");
}

int main(void) {
    res_init();
    timer_off();
    __asm__ volatile("csrw mtvec, %0" :: "r"(irq_entry));

    /* 1: masked timer must not fire (MIE=0 with MTIE=1, then MTIE=0 with MIE=1) */
    timer_in(50);
    __asm__ volatile("csrw mie, %0" :: "r"(1u << 7));
    for (volatile int i = 0; i < 100; i++) {}
    check(1, n_timer == 0);
    __asm__ volatile("csrw mie, zero; csrsi mstatus, 8");
    for (volatile int i = 0; i < 100; i++) {}
    check(2, n_timer == 0);
    uint32_t mip; __asm__ volatile("csrr %0, mip" : "=r"(mip));
    check(3, (mip >> 7) & 1);          /* pending, just not taken */
    disable_all();

    /* 2: timer fires once, mepc points into the spin loop */
    timer_in(100);
    enable(1u << 7);
    for (int g = 0; g < 2000 && n_timer == 0; g++) __asm__ volatile("nop");
    disable_all();
    check(4, n_timer == 1);
    check(5, last_cause == 0x80000007u);
    check(6, first_mepc >= IMEM_BASE && first_mepc < IMEM_BASE + IMEM_SIZE);

    /* 3: external interrupt from the mailbox request line */
    __result_block[10] = EXT_RAISE;
    for (volatile int i = 0; i < 20; i++) {}
    __asm__ volatile("csrr %0, mip" : "=r"(mip));
    check(8, (mip >> 11) & 1);         /* pending while masked */
    enable(1u << 11);
    for (int g = 0; g < 2000 && n_ext == 0; g++) __asm__ volatile("nop");
    disable_all();
    check(7, n_ext == 1);
    __asm__ volatile("csrr %0, mip" : "=r"(mip));
    check(9, ((mip >> 11) & 1) == 0);  /* line dropped by the handler */

    /* 4: timer interrupts landing on a stream of divides */
    uint32_t bad = 0, nd = 0, x = 0x12345679u;
    for (int round = 0; round < 6; round++) {
        timer_in(37 + 11 * round);
        enable(1u << 7);
        for (int k = 0; k < 40; k++) {
            x = x * 1103515245u + 12345u;
            uint32_t a = x, b = (x >> 7) | 1u, q, r, sq, sr;
            /* real div/rem instructions (the compiler would fold the checks) */
            __asm__ volatile("divu %0,%2,%3\n remu %1,%2,%3" : "=&r"(q), "=&r"(r) : "r"(a), "r"(b));
            __asm__ volatile("div %0,%2,%3\n rem %1,%2,%3" : "=&r"(sq), "=&r"(sr) : "r"(a), "r"(b));
            if (q * b + r != a || r >= b) bad++;
            if ((int32_t)sq * (int32_t)b + (int32_t)sr != (int32_t)a) bad++;
            nd++;
        }
        disable_all();
    }
    check(10, bad == 0);
    check(11, n_timer >= 1 + 6);

    /* 5: vectored mode: timer goes to vec_table + 4*7 */
    __asm__ volatile("csrw mtvec, %0" :: "r"((uint32_t)vec_table | 1u));
    timer_in(60);
    enable(1u << 7);
    for (int g = 0; g < 2000 && n_vec == 0; g++) __asm__ volatile("nop");
    disable_all();
    __asm__ volatile("csrw mtvec, %0" :: "r"(irq_entry));
    check(12, n_vec == 1);
    check(13, n_exc == 0);

    res_info(0, n_timer); res_info(1, n_ext); res_info(2, claim_id);
    res_info(3, first_mepc); res_info(4, nd); res_info(5, n_vec);
    res_done();
    return 0;
}
