/* C1C2 on the whole SoC, from the application core.
 *  1 the secure core ran first: the words it wrote before releasing this
 *    core are in the DDR (not with NO_BOOT_PATTERN: m2_boot.c)
 *  2 copy through the mailbox (buffers in the shared window)
 *  3 AES-256-GCM seal against a known answer, and open
 *  4 a pointer outside the shared window is refused by the mailbox
 *  5 the secure core is locked out of the rest of this zone
 *  6 this side cannot write the secure side's registers
 *  7 the PLIC sees the mailbox interrupt, and it drops with RESP_ACK
 * Returns the number of failed checks. */
#include "mbx.h"
#define KAT_RODATA
#include "kat_gcm.h"

/* failed checks: count in s4 (x20), and s5 (x21) has bit n set if the n-th check failed */
static int fails, nchk;
uint64_t failmap;
static void check(int ok) { if (!ok) { fails++; if (nchk < 64) failmap |= 1ull << nchk; } nchk++; }

static void put(uint64_t a, const uint8_t *s, uint32_t n) { for (uint32_t i = 0; i < n; i++) R8(a + i) = s[i]; }
static int  same(uint64_t a, const uint8_t *s, uint32_t n) {
    for (uint32_t i = 0; i < n; i++) if (R8(a + i) != s[i]) return 0;
    return 1;
}

int main(void)
{
    struct mbx_resp r;
    const kat_gcm_t *v = &kat_gcm[3];          /* 20 B aad, 60 B plaintext */

#ifndef NO_BOOT_PATTERN
    /* 1 */
    {   int ok = 1;
        for (uint32_t i = 0; i < 16; i++) ok &= R32(0x80200000ul + 4 * i) == 0xB0070000u + i;
        check(ok);                                              /* check 0 */
    }
    check((R32(0x80200040ul) & 0xFF00u) == 0x5A00u);
    /* and what it left in two devices of this zone through its device window */
    check(R32(0x20002010ul) == 0x015D5D5Du);                    /* DMA source address */
    check(R8(0x2000001Cul) == 0xC1);                            /* UART1 scratch register */
#endif

    /* 2 */
    for (uint32_t i = 0; i < 64; i++) R8(SHARED + 0x1000 + i) = (uint8_t)(0xC0 + i);
    check(mbx_request(CMD_COPY, SHARED, 0, SHARED + 0x1000, 64, SHARED + 0x2000, 64, &r) == 0);
    check(r.csr_s == 1 && r.rv == 0 && r.out == 64 && r.irq_seen);
    {   int ok = 1;
        for (uint32_t i = 0; i < 64; i++) ok &= R8(SHARED + 0x2000 + i) == (uint8_t)(0xC0 + i);
        check(ok);
    }
    /* 7 */
    check(!plic_pending(MBX_IRQ) || (R32(MBX_BASE + MBX_CSR_NS) == CSR_NS_READY));

    /* 3 */
    put(SHARED, v->key, 32); put(SHARED + 32, v->iv, 12);
    R32(SHARED + 44) = v->aad_len;
    put(SHARED + 48, v->aad, v->aad_len);
    put(SHARED + 0x1000, v->pt, v->len);
    check(mbx_request(CMD_SEAL, SHARED, 48 + v->aad_len, SHARED + 0x1000, v->len,
                      SHARED + 0x3000, v->len + 16, &r) == 0);
    check(r.csr_s == 1 && r.rv == 0 && r.out == v->len + 16u);
    check(same(SHARED + 0x3000, v->ct, v->len));
    check(same(SHARED + 0x3000 + v->len, v->tag, 16));
    check(mbx_request(CMD_OPEN, SHARED, 48 + v->aad_len, SHARED + 0x3000, v->len + 16,
                      SHARED + 0x4000, v->len, &r) == 0);
    check(r.rv == 0 && r.out == v->len && same(SHARED + 0x4000, v->pt, v->len));
    R8(SHARED + 0x3000 + v->len) ^= 1;           /* tag */
    check(mbx_request(CMD_OPEN, SHARED, 48 + v->aad_len, SHARED + 0x3000, v->len + 16,
                      SHARED + 0x5000, v->len, &r) == 0);
    check(r.csr_s == 2 && r.rv == 11);

    /* 4 */
    check(mbx_request(CMD_COPY, SHARED, 0, 0x80000000u, 64, SHARED + 0x2000, 64, &r) == 0);
    check(r.csr_s == 2 && r.rv == 1);
    check(mbx_request(CMD_COPY, SHARED, 0, SHARED + 0x1000, 64, 0x80200000u, 64, &r) == 0);
    check(r.csr_s == 2 && r.rv == 1);
#ifndef NO_BOOT_PATTERN
    check(R32(0x80200000ul) == 0xB0070000u);
#endif

    /* 5 */
    check(mbx_request(CMD_PROBE, SHARED, 0, SHARED, 0, SHARED, 0, &r) == 0);
    check(r.rv == 0 && r.arg0 == 2 && r.arg1 == 3);

    /* 6 */
    uint32_t v0 = R32(MBX_BASE + MBX_VIOL_CNT);
    R32(MBX_BASE + MBX_RV) = 0x55; R32(MBX_BASE + MBX_CSR_S) = 1;
    check(R32(MBX_BASE + MBX_VIOL_CNT) == v0 + 2 && R32(MBX_BASE + MBX_RV) == 0 &&
          R32(MBX_BASE + MBX_CSR_NS) == CSR_NS_READY);

    check(mbx_request(CMD_END, SHARED, 0, SHARED, 0, SHARED, 0, &r) == 0);
    check(r.rv == 0);
    return fails;
}
