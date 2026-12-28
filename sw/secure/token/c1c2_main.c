/* c1c2_main.c - the PKCS#11 token as the C1C2 secure zone's firmware.
 *
 * Boot order: console, token start-up (DRBG from the TRNG through the Zkr seed
 * CSR, device identity; a dead TRNG stops here, so the application core is
 * never released without entropy), then APP_LOCK | C2_RELEASE: from that write
 * on this core reaches only the shared window of the application zone, and
 * Concordia-2 leaves reset. After that it serves mailbox requests for ever, as
 * upstream's token_main.c does (polled; all crypto on the main stack).
 *
 * The mailbox checks the three buffer addresses of a request against the
 * shared window in hardware and answers a bad one itself (RV = 1, ERROR), so
 * every pointer that arrives here lies in 0x8500_0000 .. 0x85FF_FFFF.
 *
 * -DC2_DEBUG=1 also sets C2_DEBUG_EN before the lock (application core JTAG
 * debug usable); the default leaves it blocked for good.
 *
 * -DCX_FSBL: this image is the FSBL of the two-stage secure boot. The boot ROM
 * (sw/secure/boot) has verified it; before the release it loads and verifies
 * the application core's images from the SD card (c2boot.h). If that fails the
 * application core stays in reset and this core stops. */
#include "token.h"
#include "mbx_v2.h"
#include "platform.h"
#include "hal_uart.h"

#define SYSCTRL        (*(volatile uint32_t *)0x20000600u)
#define SYS_C2_RELEASE 1u
#define SYS_APP_LOCK   2u
#define SYS_C2_DEBUG   4u
#ifndef C2_DEBUG
#define C2_DEBUG 0
#endif
#ifdef CX_FSBL
#include "c2boot.h"
#include "cx_boot_pk.h"
#ifndef C2_MIN_SECVER
#define C2_MIN_SECVER 1u
#endif
#endif

static inline volatile uint32_t *reg(uint32_t off) { return (volatile uint32_t *)(uintptr_t)(MBX_BASE + off); }

#ifdef CX_DDR_BENCH
/* Diagnostic build: what one access of the secure core to the application zone's DDR costs,
 * printed at start. 1024 word reads, 1024 word writes, and the same in this core's own memory. */
static inline uint32_t mcycle(void) { uint32_t v; __asm__ volatile("csrr %0, mcycle" : "=r"(v)); return v; }
static uint32_t bench_loc[256];
static void ddr_bench(void)
{
    volatile uint32_t *w = (volatile uint32_t *)0x85006000u;
    volatile uint32_t *l = bench_loc;
    uint32_t t, acc = 0;
    t = mcycle(); for (int i = 0; i < 1024; i++) w[i] = (uint32_t)i * 0x01010101u; t = mcycle() - t;
    cx_puts("ddr bench: 1024 word writes "); cx_puthex(t, 8);
    t = mcycle(); for (int i = 0; i < 1024; i++) acc += w[i]; t = mcycle() - t;
    cx_puts(" cycles, 1024 word reads "); cx_puthex(t, 8);
    cx_puts(" cycles, sum "); cx_puthex(acc, 8);
    t = mcycle(); for (int i = 0; i < 1024; i++) l[i & 255] = (uint32_t)i; t = mcycle() - t;
    cx_puts("\nddr bench: own memory, 1024 writes "); cx_puthex(t, 8);
    t = mcycle(); for (int i = 0; i < 1024; i++) acc += l[i & 255]; t = mcycle() - t;
    cx_puts(" cycles, 1024 reads "); cx_puthex(t, 8);
    cx_puts(" cycles\n");
    extern void token_bench(uint32_t t[4]);
    uint32_t tb[4];
    token_bench(tb);
    cx_puts("ddr bench: 4 KB record: in "); cx_puthex(tb[0], 8);
    cx_puts(", seal "); cx_puthex(tb[1], 8);
    cx_puts(", out "); cx_puthex(tb[2], 8);
    cx_puts(", wipe "); cx_puthex(tb[3], 8);
    cx_puts(" cycles\n");
}
#endif

int main(void)
{
    hal_uart_init(CX_PORT_PC);
    #ifdef CX_FSBL
    cx_puts("C1C2 FSBL: PKCS#11 token and application core loader\n");
#else
    cx_puts("C1C2 secure zone: PKCS#11 token\n");
#endif
    token_init();
    cx_puts("token ready, status ");
    cx_puthex(token_status(), 8);
    cx_puts("\n");
#ifdef CX_DDR_BENCH
    ddr_bench();
#endif
#ifdef CX_FSBL
    cx_puts("second stage: application core images from the SD card\n");
    if (c2_boot(cx_boot_pk, C2_MIN_SECVER)) {
        cx_puts("secure boot FAILED: application core stays in reset\n");
        for (;;) { }
    }
#endif
#if C2_DEBUG
    SYSCTRL = SYS_C2_DEBUG;
    cx_puts("application core debug ENABLED\n");
#endif
    SYSCTRL = SYS_APP_LOCK | SYS_C2_RELEASE;
    cx_puts("application core released, ctrl ");
    cx_puthex(SYSCTRL, 8);
    cx_puts("\n");

    for (;;) {
        uint32_t ns = *reg(MBX_CSR_NS);
        /* a request is ours when VALID (or ABORT) is set and no response is posted */
        if (!(ns & (MBX_NS_VALID | MBX_NS_ABORT)) || (*reg(MBX_CSR_S) & (MBX_S_DONE | MBX_S_ERROR)))
            continue;
        token_resp_t r;
        if (ns & MBX_NS_ABORT) {
            r.rv = 0x00000050u;                         /* CKR_FUNCTION_CANCELED: no work done */
            r.out_len = 0; r.arg[0] = r.arg[1] = r.arg[2] = 0;
        } else {
            token_req_t q = {
                *reg(MBX_CMD),
                (const volatile uint8_t *)(uintptr_t)*reg(MBX_PARAM_ADDR), *reg(MBX_PARAM_LEN),
                (const volatile uint8_t *)(uintptr_t)*reg(MBX_TX_ADDR), *reg(MBX_TX_LEN),
                (volatile uint8_t *)(uintptr_t)*reg(MBX_RX_ADDR), *reg(MBX_RX_LEN)
            };
            token_dispatch(&q, &r);
        }
        __asm__ volatile ("" ::: "memory");                /* outputs visible before DONE */
        *reg(MBX_OUTPUT_LEN) = r.out_len;
        *reg(MBX_RV) = r.rv;
        *reg(MBX_ARG0) = r.arg[0];
        *reg(MBX_ARG1) = r.arg[1];
        *reg(MBX_ARG2) = r.arg[2];
        *reg(MBX_CSR_S) = r.rv ? (MBX_S_DONE | MBX_S_ERROR) : MBX_S_DONE;
    }
}
