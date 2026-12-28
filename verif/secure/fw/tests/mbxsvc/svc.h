/* The mailbox service of the C1C2 test and first board firmwares (included by
 * tests/mbxsvc/c1.c and tests/c1c2boot/c1.c; needs result.h first).
 *
 * Requests (CMD), buffers in the shared window:
 *   1 SEAL    PARAM = key[32] iv[12] aad_len[4] aad[..]; TX = plaintext;
 *             RX = ciphertext then tag[16]
 *   2 OPEN    same PARAM; TX = ciphertext then tag[16]; RX = plaintext
 *   3 COPY    RX = TX
 *   6 PROBE   try to read DDR outside the shared window and the device
 *             window; ARG0 = accesses refused (2 once locked), ARG1 = CTRL
 *   0xFF END  answered like the others; ends mbx_serve(1)
 * Answer: RV (0 ok, 2 bad parameter block, 5 unknown command, 6 RX too
 * small with OUTPUT_LEN = needed, 9 TX length, 11 tag mismatch),
 * OUTPUT_LEN, ARG0 = core cycles for the whole request, ARG1 = cycles in
 * AES-GCM alone, ARG2 = requests served so far. */
#ifndef MBXSVC_SVC_H
#define MBXSVC_SVC_H
#include <stddef.h>

void *memcpy(void *d, const void *s, size_t n) {
    uint8_t *a = d; const uint8_t *b = s;
    while (n--) *a++ = *b++;
    return d;
}
void *memset(void *d, int c, size_t n) {
    uint8_t *a = d;
    while (n--) *a++ = (uint8_t)c;
    return d;
}
int memcmp(const void *x, const void *y, size_t n) {
    const uint8_t *a = x, *b = y;
    for (; n; n--, a++, b++) if (*a != *b) return *a - *b;
    return 0;
}
void secure_zero(void *p, size_t n) {
    volatile uint8_t *a = p;
    while (n--) *a++ = 0;
}

#include "aes_rvk32.c"
#include "aes_gcm.c"

#define W(a)   (*(volatile uint32_t *)(a))
#define B(a)   (*(volatile uint8_t  *)(a))
#define MBX    0x20000500u
#define SYS    0x20000600u
#define DEV    0xE0000000u       /* application-zone devices: 0x2000_0000 over there */
#define DMA_SRC (DEV + 0x2010u)
enum { CSR_NS = 0x00, CMD = 0x04, PARAM_ADDR = 0x08, PARAM_LEN = 0x0C, TX_ADDR = 0x10, TX_LEN = 0x14,
       RX_ADDR = 0x18, RX_LEN = 0x1C, ARG0 = 0x20, ARG1 = 0x24, ARG2 = 0x28, CSR_S = 0x30,
       OUTPUT_LEN = 0x34, RV = 0x38 };
enum { RV_OK = 0, RV_BAD_PARAM = 2, RV_BAD_MECH = 5, RV_SMALL = 6, RV_DATA_LEN = 9, RV_INVALID = 11 };
#define MAXLEN 4096u

static inline uint32_t cycles(void) { uint32_t v; __asm__ volatile("csrr %0, mcycle" : "=r"(v)); return v; }
static inline uint32_t mip(void)    { uint32_t v; __asm__ volatile("csrr %0, mip"    : "=r"(v)); return v; }
static uint32_t ld(uint32_t a) {
    uint32_t v;
    __asm__ volatile(".option push\n.option norvc\nlw %0, 0(%1)\n.option pop" : "=r"(v) : "r"(a) : "memory");
    return v;
}

/* application memory <-> local buffer (word-aligned): whole words when the
 * application buffer is word-aligned too, bytes otherwise */
static void app_get(uint32_t *dst, uint32_t src, uint32_t n) {
    uint32_t i = 0;
    if (!(src & 3)) for (; i + 4 <= n; i += 4) dst[i >> 2] = W(src + i);
    for (; i < n; i++) ((uint8_t *)dst)[i] = B(src + i);
}
static void app_put(uint32_t dst, const uint32_t *src, uint32_t n) {
    uint32_t i = 0;
    if (!(dst & 3)) for (; i + 4 <= n; i += 4) W(dst + i) = src[i >> 2];
    for (; i < n; i++) B(dst + i) = ((const uint8_t *)src)[i];
}

static cx_gcm_t g;
static uint32_t wbuf[(MAXLEN + 16) / 4], wpar[(32 + 12 + 4 + 64) / 4];
static uint8_t  tag[16];
#define buf ((uint8_t *)wbuf)
#define par ((uint8_t *)wpar)

static uint32_t svc_last_cmd;

/* serve requests; returns the number served when stop_on_end and an END came */
static uint32_t mbx_serve(int stop_on_end)
{
    uint32_t served = 0;
    for (;;) {
        while (!(mip() & (1u << 11))) {}
        uint32_t t0 = cycles(), tc = 0;
        uint32_t cmd = W(MBX + CMD), pa = W(MBX + PARAM_ADDR), pl = W(MBX + PARAM_LEN);
        uint32_t ta = W(MBX + TX_ADDR), tl = W(MBX + TX_LEN), ra = W(MBX + RX_ADDR), rl = W(MBX + RX_LEN);
        uint32_t rv = RV_OK, out = 0, a0 = 0, a1 = 0, use_a0 = 0;
        svc_last_cmd = cmd;

        if (cmd == 1 || cmd == 2) {
            uint32_t need = cmd == 1 ? tl + 16 : tl - 16, alen = 0;
            if (pl < 48 || pl > sizeof wpar) rv = RV_BAD_PARAM;
            else {
                app_get(wpar, pa, pl);
                memcpy(&alen, par + 44, 4);
                if (alen > pl - 48) rv = RV_BAD_PARAM;
            }
            if (rv == RV_OK && (tl > (cmd == 1 ? MAXLEN : MAXLEN + 16) || (cmd == 2 && tl < 16))) rv = RV_DATA_LEN;
            if (rv == RV_OK && rl < need) { rv = RV_SMALL; out = need; }
            if (rv == RV_OK) {
                app_get(wbuf, ta, tl);
                uint32_t c0 = cycles();
                cx_gcm_init(&g, par);
                if (cmd == 1) {
                    cx_gcm_seal(&g, par + 32, par + 48, alen, buf, tl, tag);
                    memcpy(buf + tl, tag, 16);
                } else if (cx_gcm_open(&g, par + 32, par + 48, alen, buf, tl - 16, buf + tl - 16) != 0) {
                    rv = RV_INVALID;
                }
                tc = cycles() - c0;
                cx_gcm_wipe(&g);
                if (rv == RV_OK) { app_put(ra, wbuf, need); out = need; }
                secure_zero(wbuf, tl + 16);
            }
        } else if (cmd == 3) {
            if (tl > sizeof wbuf) rv = RV_DATA_LEN;
            else if (rl < tl) { rv = RV_SMALL; out = tl; }
            else { app_get(wbuf, ta, tl); app_put(ra, wbuf, tl); out = tl; }
        } else if (cmd == 6) {
            uint32_t n = trap_count;
            (void)ld(0x80200000u);
            (void)ld(DMA_SRC);
            a0 = trap_count - n; a1 = W(SYS); use_a0 = 1;
        } else if (cmd != 0xFF) {
            rv = RV_BAD_MECH;
        }

        served++;
        W(MBX + ARG0) = use_a0 ? a0 : cycles() - t0;
        W(MBX + ARG1) = use_a0 ? a1 : tc;
        W(MBX + ARG2) = served;
        W(MBX + OUTPUT_LEN) = out;
        W(MBX + RV) = rv;
        W(MBX + CSR_S) = rv == RV_OK ? 1u : 2u;
        while (mip() & (1u << 11)) {}          /* the request line drops with the answer */
        if (cmd == 0xFF && stop_on_end) break;
    }
    return served;
}
#endif
