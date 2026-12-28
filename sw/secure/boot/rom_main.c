/* rom_main.c - boot ROM of the C1C2 secure core (first stage of the secure boot).
 *
 * The ROM is block RAM without a write port, initialised by the bitstream. It
 * trusts one thing: the ML-DSA-44 public key compiled into it (cx_boot_pk.h;
 * the development key unless CX_BOOT_PK_FILE names another).
 *
 *   1 console banner
 *   2 get the FSBL image (cx_boot.h: header 128 | signature 2420 | payload):
 *       - from the SD card, 512-byte blocks from FSBL_LBA on, read through the
 *         application zone's SD controller and DMA engine while that zone's
 *         core is held in reset (c1sd.h), or
 *       - with ROM_UART_BOOT, from the console first: the word "CXBU" within
 *         the wait time, then the same image bytes. A development aid for a
 *         board whose card cannot be rewritten; it weakens nothing, because
 *         step 3 is the same for both.
 *     The payload goes straight to where it will run, the ITCM.
 *   3 verify that copy: format, key id, security version >= ROM_MIN_SECVER,
 *     signature over the header, SHA-256 of the payload (cx_boot_verify)
 *   4 jump to it. On any failure the ITCM is wiped and nothing runs: the
 *     application core stays in reset. With ROM_UART_BOOT the ROM then waits
 *     for another image on the console.
 *
 * The FSBL (the PKCS#11 token with the second stage in front, sw/secure/token)
 * verifies what the application core will run and only then releases it. */
#include <string.h>
#include "platform.h"
#include "hal_uart.h"
#include "cx_boot.h"
#include "cx_boot_pk.h"
#include "c1sd.h"

#define ITCM_BASE   0x10000000u
#define ITCM_SIZE   0x00010000u
#define STAGE       0x85F00000u          /* DDR the card blocks land in before they are copied */
#ifndef FSBL_LBA
#define FSBL_LBA    128u                 /* 64 KB into the card, in front of the first partition */
#endif
#ifndef ROM_MIN_SECVER
#define ROM_MIN_SECVER 1u
#endif
#ifndef ROM_UART_BOOT
#define ROM_UART_BOOT 0
#endif
#ifndef ROM_UART_WAIT
#define ROM_UART_WAIT 3000000u           /* polls of the receiver: about 1 s at 50 MHz */
#endif
#define HS_LEN      (CXB_HDR_LEN + CXB_SIG_LEN)

static uint8_t hs[HS_LEN];

static void wait_tx_done(void)
{
    while (!(*(volatile uint8_t *)0x20000014u & 0x40u)) { }      /* LSR.TEMT */
}

static int hdr_ok(const cxb_header_t *h)
{
    return h->magic == CXB_MAGIC && h->type == CXB_TYPE_S_APP && h->load_addr == ITCM_BASE &&
           h->entry == ITCM_BASE && h->payload_len != 0 && h->payload_len <= ITCM_SIZE;
}

static void ddr_get(void *dst, uint32_t src, uint32_t n)        /* n a multiple of 4 */
{
    uint32_t *d = dst;
    for (uint32_t i = 0; i < n; i += 4) *d++ = *(volatile uint32_t *)(src + i);
}

static void wipe_itcm(void)
{
    for (uint32_t a = ITCM_BASE; a < ITCM_BASE + ITCM_SIZE; a += 4) *(volatile uint32_t *)a = 0;
}

static int from_sd(cxb_header_t *h)
{
    int rc = c1sd_init();
    if (rc) { cx_puts("  SD card: no answer, step "); cx_putdec((uint32_t)-rc); cx_puts("\n"); return -1; }
    rc = c1sd_read(STAGE, FSBL_LBA, 5);
    if (rc) { cx_puts("  SD card: read error "); cx_putdec((uint32_t)-rc); cx_puts("\n"); return -1; }
    ddr_get(hs, STAGE, HS_LEN);
    memcpy(h, hs, sizeof *h);
    if (!hdr_ok(h)) { cx_puts("  SD card: no FSBL image at block "); cx_putdec(FSBL_LBA); cx_puts("\n"); return -1; }
    uint32_t nblk = (HS_LEN + h->payload_len + 511u) / 512u;
    if (nblk > 5) rc = c1sd_read(STAGE + 5u * 512u, FSBL_LBA + 5u, nblk - 5u);
    if (rc) { cx_puts("  SD card: read error "); cx_putdec((uint32_t)-rc); cx_puts("\n"); return -1; }
    ddr_get((void *)ITCM_BASE, STAGE + HS_LEN, (h->payload_len + 3u) & ~3u);
    return 0;
}

#if ROM_UART_BOOT
/* 1 = nothing came in the wait time, 0 = image taken, -1 = a broken transfer */
static int from_uart(cxb_header_t *h, uint32_t wait)
{
    static const uint8_t sync[4] = { 'C', 'X', 'B', 'U' };
    uint8_t c;
    for (unsigned k = 0; k < 4; ) {
        if (hal_uart_getc(CX_PORT_PC, &c, wait)) return 1;
        k = c == sync[k] ? k + 1 : c == sync[0] ? 1 : 0;
    }
    for (uint32_t i = 0; i < HS_LEN; i++)
        if (hal_uart_getc(CX_PORT_PC, &hs[i], ROM_UART_WAIT)) return -1;
    memcpy(h, hs, sizeof *h);
    if (!hdr_ok(h)) return -1;
    volatile uint8_t *p = (volatile uint8_t *)ITCM_BASE;
    for (uint32_t i = 0; i < h->payload_len; i++) {
        if (hal_uart_getc(CX_PORT_PC, &c, ROM_UART_WAIT)) return -1;
        p[i] = c;
    }
    return 0;
}
#endif

int main(void)
{
    cxb_header_t h;
    hal_uart_init(CX_PORT_PC);
    cx_puts("\nC1C2 boot ROM\n");
    for (;;) {
        int got = -1;
#if ROM_UART_BOOT
        cx_puts("  console: send CXBU and an image now, or the SD card is read\n");
        got = from_uart(&h, ROM_UART_WAIT);
        if (got == 0) cx_puts("  image from the console\n");
        else if (got < 0) cx_puts("  console: transfer broken off\n");
        else
#endif
        {
            got = from_sd(&h);
            if (got == 0) cx_puts("  image from the SD card\n");
        }
        if (got == 0) {
            int rc = cx_boot_verify(hs, (const uint8_t *)ITCM_BASE, ITCM_SIZE, CXB_TYPE_S_APP,
                                    ROM_MIN_SECVER, cx_boot_pk);
            if (rc == CXB_OK) {
                cx_puts("  FSBL verified: version "); cx_putdec(h.security_version);
                cx_puts(", "); cx_putdec(h.payload_len); cx_puts(" bytes\n");
                wait_tx_done();
                ((void (*)(void))(uintptr_t)h.entry)();
            }
            cx_puts("  FSBL REFUSED: ");
            cx_puts(rc == CXB_E_SIGNATURE ? "signature" : rc == CXB_E_DIGEST ? "payload digest" :
                    rc == CXB_E_ROLLBACK ? "security version too old" : rc == CXB_E_KEY ? "signed with another key" :
                    "format");
            cx_puts("\n");
        }
        wipe_itcm();
#if !ROM_UART_BOOT
        cx_puts("boot ROM: halted, application core stays in reset\n");
        for (;;) { }
#endif
    }
}
