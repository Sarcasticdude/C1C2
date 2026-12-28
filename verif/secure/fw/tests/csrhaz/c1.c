#include "haz.c"
/* Zkr seed: back-to-back reads must each pop their own entropy word. */
static uint32_t seed_read(void) { uint32_t v; __asm__ volatile("csrrw %0, seed, x0" : "=r"(v)); return v; }
int main(void) {
    res_init();
    csr_hazards();
    check(20, trap_count == 0);
    uint32_t dup = 0, bad = 0, pairs = 0, x, y;
    for (int i = 0; i < 64; ++i) {
        /* wait until ES16, then two adjacent reads */
        while ((seed_read() >> 30) != 2u) {}
        __asm__ volatile(".option push\n.option norvc\n"
                         "csrrw %0, seed, x0\ncsrrw %1, seed, x0\n.option pop"
                         : "=&r"(x), "=&r"(y));
        if ((x >> 30) == 2u && (y >> 30) == 2u) {
            pairs++;
            if ((x & 0xffffu) == (y & 0xffffu)) dup++;
        }
        if ((x >> 30) == 3u || (y >> 30) == 3u) bad++;
    }
    check(21, dup == 0);
    check(22, bad == 0);
    check(23, pairs >= 16);
    res_info(1, pairs);
    res_info(0, dup);
    res_done();
    return 0;
}
