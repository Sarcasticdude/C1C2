/* p11test - the token's own PKCS#11 test (32 checks) from Linux on the C1C2
 * application core. Exit status 0 = all passed. Needs root (/dev/mem). */
#include <stdio.h>
#include "c1p11.h"
#include "platform.h"

volatile uint32_t __result_block[64];

#define main p11_test_main
#include "p11_test.c"
#undef main

int main(void)
{
    if (c1p11_open()) { perror("c1p11_open (/dev/mem)"); return 2; }
    int fails = p11_test_main();
    C_Finalize(0);                      /* the test leaves its session open; the token has two slots */
    printf("%u checks, %u failed\n", (unsigned)__result_block[1], (unsigned)__result_block[2]);
    return fails || __result_block[1] != 32;
}
