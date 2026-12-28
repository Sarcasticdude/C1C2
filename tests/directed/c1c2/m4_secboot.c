/* m4_secboot: the program the two-stage secure boot hands the application core.
 *
 * It is not preloaded: the bench puts secboot_decoy.bin at the reset address
 * (a program that fails at once), and this one is on the simulated SD card.
 * It only runs if the secure core's boot ROM verified the FSBL, the FSBL
 * verified the manifest and this image, copied it over the decoy and released
 * the application core (verif/c1c2/run_soc.sh, firmware "secboot").
 *
 * Checks: the second image of the manifest is at its load address, and the
 * token in the FSBL answers (C_Initialize, a session, two different random
 * blocks). s5 = which step failed. */
#include <stdint.h>
#include <stddef.h>
#include "platform.h"

void *memcpy(void *d, const void *s, size_t n) { uint8_t *a = d; const uint8_t *b = s; while (n--) *a++ = *b++; return d; }
void *memset(void *d, int c, size_t n) { uint8_t *a = d; while (n--) *a++ = (uint8_t)c; return d; }
int memcmp(const void *x, const void *y, size_t n)
{
    const uint8_t *a = x, *b = y;
    for (; n; n--, a++, b++) if (*a != *b) return *a - *b;
    return 0;
}

#define C2_MBX     0x20006000ul
#define C2_SHARED  0x85000000ul
#define SECOND     0x87F00000ul          /* where a device tree would go */
#define R8(a)      (*(volatile uint8_t *)(a))

uint64_t failmap;
void cx_puts(const char *s) { for (; *s; s++) R8(0x20000000ul) = (uint8_t)*s; }
void cx_puthex(uint32_t v, int digits)
{
    for (int i = digits - 1; i >= 0; i--) R8(0x20000000ul) = (uint8_t)"0123456789abcdef"[(v >> (4 * i)) & 15];
}
void cx_putdec(uint32_t v) { cx_puthex(v, 8); }

#include "p11_client.c"

int main(void)
{
    CK_SESSION_HANDLE h;
    uint8_t a[32], b[32];
    cx_mbx_regs = (volatile uint32_t *)C2_MBX;
    cx_mbx_shared = (volatile uint8_t *)C2_SHARED;
    cx_mbx_shared_phys = (uint32_t)C2_SHARED;
    cx_puts("m4_secboot: running\n");

    /* the second image: 700 bytes i*7+3, and the rest of its last block zeroed by the loader */
    for (unsigned i = 0; i < 700; i++) if (R8(SECOND + i) != (uint8_t)(i * 7 + 3)) { failmap = 1; return 1; }
    for (unsigned i = 700; i < 1024; i++) if (R8(SECOND + i) != 0) { failmap = 2; return 1; }

    memset(a, 0, sizeof a); memset(b, 0, sizeof b);
    if (C_Initialize(0) != CKR_OK) { failmap = 3; return 1; }
    if (C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &h) != CKR_OK) { failmap = 4; return 1; }
    if (C_GenerateRandom(h, a, sizeof a) != CKR_OK || C_GenerateRandom(h, b, sizeof b) != CKR_OK) { failmap = 5; return 1; }
    if (!memcmp(a, b, sizeof a)) { failmap = 6; return 1; }
    if (C_CloseSession(h) != CKR_OK) { failmap = 7; return 1; }
    cx_puts("m4_secboot: token answers\n");
    return 0;
}
