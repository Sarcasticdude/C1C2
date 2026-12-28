/* p11rand - random bytes from the token's generator on the secure core (TRNG-seeded DRBG).
 *   p11rand [bytes, default 32]        prints them in hex
 *   p11rand loop <requests> [bytes]    that many C_GenerateRandom calls; prints the time and
 *                                      whether any two answers were the same. Two of these at
 *                                      once exercise the driver's turn-taking (the token has
 *                                      two sessions). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "c1p11.h"

volatile uint32_t __result_block[64];

int main(int argc, char **argv)
{
    int loop = argc > 2 && !strcmp(argv[1], "loop");
    unsigned n = loop ? (unsigned)atoi(argv[2]) : 1, len = (unsigned)atoi(loop ? (argc > 3 ? argv[3] : "64") : (argc > 1 ? argv[1] : "32"));
    static uint8_t a[1024], b[1024];
    CK_SESSION_HANDLE h;
    CK_RV rv;
    if (len < 1 || len > sizeof a) len = 32;
    if (c1p11_open()) { perror("c1p11_open"); return 2; }
    if ((rv = C_Initialize(0)) || (rv = C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &h))) {
        fprintf(stderr, "p11rand: no session, CK_RV 0x%lx\n", (unsigned long)rv);
        C_Finalize(0);
        return 1;
    }
    struct timespec t0, t1;
    unsigned same = 0, bad = 0;
    clock_gettime(CLOCK_MONOTONIC, &t0);
    for (unsigned i = 0; i < n; i++) {
        if ((rv = C_GenerateRandom(h, a, len))) { bad++; continue; }
        if (i && !memcmp(a, b, len)) same++;
        memcpy(b, a, len);
    }
    clock_gettime(CLOCK_MONOTONIC, &t1);
    C_Finalize(0);
    if (!loop) {
        if (bad) { fprintf(stderr, "p11rand: C_GenerateRandom -> 0x%lx\n", (unsigned long)rv); return 1; }
        for (unsigned i = 0; i < len; i++) printf("%02x", a[i]);
        printf("\n");
        return 0;
    }
    double ms = (t1.tv_sec - t0.tv_sec) * 1e3 + (t1.tv_nsec - t0.tv_nsec) / 1e6;
    printf("p11rand: %u requests of %u bytes in %.0f ms (%.2f ms each), %u failed, %u repeated answers: %s\n",
           n, len, ms, ms / n, bad, same, bad || same ? "FAIL" : "ok");
    return bad || same ? 1 : 0;
}
