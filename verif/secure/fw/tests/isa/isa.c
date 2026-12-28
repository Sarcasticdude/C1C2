/* Directed ISA test for the enhanced C1 core.
 * Check ids: 1xx SHA-256, 2xx SHA-512 (RV32), 3xx AES32, 4xx Kyber ops,
 * 5xx Dilithium ops, 6xx counters, 7xx Zkr seed (the core has the TRNG).
 * Info slots: 0 Kyber checksum, 1 Dilithium checksum, 2 first seed word,
 * 3 polls until first ES16, 4 minstret delta, 5 seed words collected. */
#include "result.h"

/* ---- helpers ------------------------------------------------------------ */
static uint32_t lcg_state = 0x12345678u;
static uint32_t rnd(void) { lcg_state = lcg_state * 1664525u + 1013904223u; return lcg_state; }
static inline uint32_t ror32(uint32_t x, int n) { return (x >> n) | (x << (32 - n)); }
static inline uint64_t ror64(uint64_t x, int n) { return (x >> n) | (x << (64 - n)); }

#define R2(op, a, b) ({ uint32_t _r; __asm__ volatile(op " %0,%1,%2" : "=r"(_r) : "r"(a), "r"(b)); _r; })
#define R1(op, a)    ({ uint32_t _r; __asm__ volatile(op " %0,%1" : "=r"(_r) : "r"(a)); _r; })

/* ---- 1xx SHA-256 (Zknh) -------------------------------------------------- */
static void test_sha256(void) {
    for (int i = 0; i < 32; i++) {
        uint32_t x = rnd();
        check(101, R1("sha256sig0", x) == (ror32(x, 7) ^ ror32(x, 18) ^ (x >> 3)));
        check(102, R1("sha256sig1", x) == (ror32(x, 17) ^ ror32(x, 19) ^ (x >> 10)));
        check(103, R1("sha256sum0", x) == (ror32(x, 2) ^ ror32(x, 13) ^ ror32(x, 22)));
        check(104, R1("sha256sum1", x) == (ror32(x, 6) ^ ror32(x, 11) ^ ror32(x, 25)));
    }
}

/* ---- 2xx SHA-512 RV32 ops vs 64-bit reference ---------------------------- */
static void test_sha512(void) {
    for (int i = 0; i < 32; i++) {
        uint32_t lo = rnd(), hi = rnd();
        uint64_t x = ((uint64_t)hi << 32) | lo, r;
        r = ror64(x, 1) ^ ror64(x, 8) ^ (x >> 7);                     /* sigma0 */
        check(201, R2("sha512sig0l", lo, hi) == (uint32_t)r);
        check(202, R2("sha512sig0h", hi, lo) == (uint32_t)(r >> 32));
        r = ror64(x, 19) ^ ror64(x, 61) ^ (x >> 6);                   /* sigma1 */
        check(203, R2("sha512sig1l", lo, hi) == (uint32_t)r);
        check(204, R2("sha512sig1h", hi, lo) == (uint32_t)(r >> 32));
        r = ror64(x, 28) ^ ror64(x, 34) ^ ror64(x, 39);               /* Sum0 */
        check(205, R2("sha512sum0r", lo, hi) == (uint32_t)r);
        check(206, R2("sha512sum0r", hi, lo) == (uint32_t)(r >> 32));
        r = ror64(x, 14) ^ ror64(x, 18) ^ ror64(x, 41);               /* Sum1 */
        check(207, R2("sha512sum1r", lo, hi) == (uint32_t)r);
        check(208, R2("sha512sum1r", hi, lo) == (uint32_t)(r >> 32));
    }
}

/* ---- 3xx AES32 (Zkne) smoke: S(0) = 0x63 --------------------------------- */
static void test_aes(void) {
    uint32_t z = 0, r;
    __asm__ volatile("aes32esi %0,%1,%2,0" : "=r"(r) : "r"(z), "r"(z));
    check(301, r == 0x00000063u);
    __asm__ volatile("aes32esmi %0,%1,%2,0" : "=r"(r) : "r"(z), "r"(z));
    check(302, r == 0xA56363C6u);
}

/* ---- 4xx Kyber ops (opcode 0x0B, funct7 0x0F/0x07/0x00) ------------------ */
#define KQ 3329
static inline uint32_t k_fqmul(uint32_t a, uint32_t b) {
    uint32_t r; __asm__ volatile(".insn r 0x0B, 0x0, 0x0F, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b)); return r; }
static inline uint32_t k_barrett(uint32_t a) {
    uint32_t r; __asm__ volatile(".insn r 0x0B, 0x0, 0x07, %0, %1, x0" : "=r"(r) : "r"(a)); return r; }
static inline uint32_t k_butterfly(uint32_t a, uint32_t t) {
    uint32_t r; __asm__ volatile(".insn r 0x0B, 0x0, 0x00, %0, %1, %2" : "=r"(r) : "r"(a), "r"(t)); return r; }
static int cong_q(int32_t a, int32_t b) { int32_t d = (a - b) % KQ; return d == 0; }
static void test_kyber(void) {
    uint32_t sum = 0;
    for (int i = 0; i < 32; i++) {
        int16_t a = (int16_t)(rnd() % (2 * KQ)) - KQ, b = (int16_t)(rnd() % (2 * KQ)) - KQ;
        /* fqmul: a*b*2^-16 mod q */
        int32_t hw = (int16_t)k_fqmul((uint16_t)a, (uint16_t)b);
        int32_t p = (int32_t)a * b;
        int16_t m = (int16_t)((int16_t)p * (int16_t)(-3327));
        int32_t ref = (int16_t)((p - (int32_t)m * KQ) >> 16);
        check(401, cong_q(hw, ref));
        /* barrett: a mod q */
        int16_t c = (int16_t)rnd();
        int32_t hb = (int16_t)k_barrett((uint16_t)c);
        check(402, cong_q(hb, c));
        /* butterfly: hi = a - t, lo = a + t (mod q) */
        uint32_t bf = k_butterfly((uint16_t)a, (uint16_t)b);
        check(403, cong_q((int16_t)(bf & 0xFFFF), a + b));
        check(404, cong_q((int16_t)(bf >> 16), a - b));
        sum = sum * 31u + (uint32_t)hw + (uint32_t)hb * 7u + bf;
    }
    res_info(0, sum);
}

/* ---- 5xx Dilithium ops (funct7 0x02 fqmul_d, 0x04 redc32_d) -------------- */
#define DQ 8380417
static inline int32_t d_fqmul(int32_t a, int32_t b) {
    int32_t r; __asm__ volatile(".insn r 0x0B, 0x0, 0x02, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b)); return r; }
static inline int32_t d_redc32(int32_t a) {
    int32_t r; __asm__ volatile(".insn r 0x0B, 0x0, 0x04, %0, %1, x0" : "=r"(r) : "r"(a)); return r; }
static void test_dilithium(void) {
    uint32_t sum = 0;
    for (int i = 0; i < 48; i++) {
        int32_t a = (int32_t)(rnd() % (2u * DQ)) - DQ, b = (int32_t)(rnd() % (2u * DQ)) - DQ;
        int64_t p = (int64_t)a * b;
        int32_t t = (int32_t)((uint32_t)(p & 0xFFFFFFFF) * 58728449u);
        int32_t ref = (int32_t)((p - (int64_t)t * DQ) >> 32);
        int32_t hw = d_fqmul(a, b);
        check(501, hw == ref);
        int32_t c = (int32_t)rnd() >> 1;                 /* reduce32 domain */
        if (c > 2147483647 - (1 << 22)) c -= 1 << 23;
        int32_t tr = (int32_t)((uint32_t)c + (1u << 22)) >> 23;
        check(502, d_redc32(c) == c - tr * DQ);
        sum = sum * 31u + (uint32_t)hw + (uint32_t)d_redc32(c);
    }
    res_info(1, sum);
}

/* ---- 6xx counters --------------------------------------------------------- */
static void test_counters(void) {
    uint32_t c0, c1, i0, i1, u0, ui;
    __asm__ volatile("csrr %0, mcycle" : "=r"(c0));
    for (volatile int i = 0; i < 10; i++) {}
    __asm__ volatile("csrr %0, mcycle" : "=r"(c1));
    check(601, c1 > c0 && c1 - c0 > 20);
    __asm__ volatile("csrr %0, cycle" : "=r"(u0));
    check(602, u0 > c1);
    /* exact retire count over a straight-line block of 20 4-byte nops */
    __asm__ volatile(
        ".option push\n.option norvc\n"
        "csrr %0, minstret\n"
        ".rept 20\naddi x0, x0, 0\n.endr\n"
        "csrr %1, minstret\n"
        ".option pop\n" : "=&r"(i0), "=&r"(i1));
    res_info(4, i1 - i0);
    check(603, i1 - i0 == 21);
    __asm__ volatile("csrr %0, instret" : "=r"(ui));
    check(604, ui > i1);
    /* writable: mcycleh write/read back (upper half does not move in this
     * window). One instruction between write and read: C1 has a pre-existing
     * CSR read-after-write hazard on back-to-back csrw/csrr (see csrhaz). */
    uint32_t h;
    __asm__ volatile("csrw mcycleh, %1\nnop\ncsrr %0, mcycleh" : "=r"(h) : "r"(0x1234u));
    check(605, h == 0x1234u);
    __asm__ volatile("csrw mcycleh, zero");
}

/* ---- 7xx Zkr seed --------------------------------------------------------- */
static inline uint32_t seed_rw(void) {
    uint32_t v; __asm__ volatile("csrrw %0, 0x015, x0" : "=r"(v)); return v; }
static void test_seed(void) {
    uint32_t tc = trap_count, v;
    /* the read-only form must trap as an illegal instruction */
    __asm__ volatile(".option push\n.option norvc\ncsrrs %0, 0x015, x0\n.option pop" : "=r"(v));
    check(701, trap_count == tc + 1 && trap_mcause == 2);
    /* wait for the first ES16 word (startup test + conditioner KAT first) */
    uint32_t polls = 0, w;
    do { w = seed_rw(); polls++; } while ((w >> 30) != 2 && (w >> 30) != 3 && polls < 50000);
    res_info(2, w);
    res_info(3, polls);
    check(702, (w >> 30) == 2);
    check(703, (w & 0x3FFF0000u) == 0);
    /* collect words; back-to-back csrrw pairs must never repeat a word */
    uint16_t words[64];
    int n = 0, guard = 0;
    while (n < 64 && guard++ < 50000) {
        uint32_t a, b;
        __asm__ volatile(".option push\n.option norvc\n"
                         "csrrw %0, 0x015, x0\ncsrrw %1, 0x015, x0\n"
                         ".option pop" : "=&r"(a), "=&r"(b));
        if ((a >> 30) == 3 || (b >> 30) == 3) { check(704, 0); break; }
        if ((a >> 30) == 2 && (b >> 30) == 2) check(705, (a & 0xFFFF) != (b & 0xFFFF));
        if ((a >> 30) == 2 && n < 64) words[n++] = (uint16_t)a;
        if ((b >> 30) == 2 && n < 64) words[n++] = (uint16_t)b;
        if ((a >> 30) != 2) check(706, (a & 0xFFFF) == 0);
    }
    res_info(5, n);
    check(707, n == 64);
    int dup = 0;
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++) dup += words[i] == words[j];
    check(708, dup <= 1);   /* 64 random 16-bit words: P(>=2 collisions) ~ 0.0006 */
}

int main(void) {
    res_init();
    test_sha256();
    test_aes();
    test_kyber();
    test_dilithium();
    test_sha512();
    test_counters();
    test_seed();
    res_done();
    return 0;
}
