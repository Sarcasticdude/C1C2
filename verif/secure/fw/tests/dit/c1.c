/* SCC-CM-06 data-independent timing (C1 v2): the same code, two secrets.
 * With cpuctrl.DIT=1 the cycle count must be identical; with DIT=0 the
 * secret-dependent branches make it differ (shows the test is sensitive).
 * Divides are constant-time in both modes.
 * info: 0/1 cycles DIT=0 (secret A/B), 2/3 cycles DIT=1, 4/5 div cycles */
#include "result.h"

static inline uint32_t cyc(void) { uint32_t c; __asm__ volatile("csrr %0, mcycle" : "=r"(c)); return c; }

__attribute__((noinline)) static uint32_t kernel(uint32_t secret) {
    uint32_t acc = 0;
    for (int i = 0; i < 32; i++) {
        __asm__ volatile(
            /* secret-dependent branch, both paths the same length (constant-
             * time code keeps instruction counts equal; DIT makes the branch
             * itself cost the same taken or not) */
            "andi t0, %1, 1\n"
            "beqz t0, 1f\n"
            "addi %0, %0, 3\n"
            "j 2f\n"
            "1: addi %0, %0, 5\n"
            "j 2f\n"
            "2:\n"
            "srli %1, %1, 1\n"
            : "+r"(acc), "+r"(secret) :: "t0");
    }
    return acc;
}

__attribute__((noinline)) static uint32_t time_kernel(uint32_t s) {
    uint32_t t0 = cyc();
    (void)kernel(s);
    return cyc() - t0;
}
__attribute__((noinline)) static uint32_t time_div(uint32_t a, uint32_t b) {
    uint32_t q, t0 = cyc();
    __asm__ volatile("divu %0, %1, %2" : "=r"(q) : "r"(a), "r"(b));
    __asm__ volatile("" :: "r"(q));
    return cyc() - t0;
}

int main(void) {
    res_init();
    const uint32_t A = 0x00000000u, B = 0xA5C3F00Fu;
    (void)time_kernel(A);                       /* warm up */
    uint32_t a0 = time_kernel(A), b0 = time_kernel(B);
    __asm__ volatile("csrsi 0x7C0, 1");         /* DIT on */
    (void)time_kernel(A);
    uint32_t a1 = time_kernel(A), b1 = time_kernel(B);
    uint32_t d0 = time_div(7, 0xFFFFFFFFu), d1 = time_div(0xFFFFFFFFu, 1);
    __asm__ volatile("csrci 0x7C0, 1");
    res_info(0, a0); res_info(1, b0); res_info(2, a1); res_info(3, b1);
    res_info(4, d0); res_info(5, d1);
    check(1, a0 != b0);          /* DIT off: timing leaks the secret */
    check(2, a1 == b1);          /* DIT on: it does not */
    check(3, d0 == d1);          /* divide is constant time */
    res_done();
    return 0;
}
