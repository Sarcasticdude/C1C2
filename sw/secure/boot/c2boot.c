/* c2boot.c - see c2boot.h */
#include <string.h>
#include "c2boot.h"
#include "c1sd.h"
#include "cx_boot.h"
#include "sha256.h"
#include "platform.h"

#define DDR_BASE     0x80000000u
#define DDR_END      0xA0000000u         /* what the secure core's window covers */
#define SHARED_BASE  0x85000000u         /* mailbox buffers; also this loader's staging */
#define SHARED_END   0x86000000u
#define STAGE        0x85F00000u
#define MF_BLOCKS    8u
#define HS_LEN       (CXB_HDR_LEN + CXB_SIG_LEN)

static void ddr_get(void *dst, uint32_t src, uint32_t n)        /* n a multiple of 4 */
{
    uint32_t *d = dst;
    for (uint32_t i = 0; i < n; i += 4) *d++ = *(volatile uint32_t *)(src + i);
}

static int fail(const char *what, uint32_t n)
{
    cx_puts("  application image REFUSED: "); cx_puts(what);
    cx_puts(" "); cx_putdec(n); cx_puts("\n");
    return -1;
}

int c2_boot(const uint8_t pk[1312], uint32_t min_secver)
{
    c2mf_t mf;
    uint32_t buf[128];
    int rc = c1sd_init();
    if (rc) return fail("SD card does not answer, step", (uint32_t)-rc);
    rc = c1sd_read(STAGE, C2MF_LBA, MF_BLOCKS);
    if (rc) return fail("SD read error", (uint32_t)-rc);

    /* the manifest is verified where it lies; DDR cannot change under us */
    rc = cx_boot_verify((const uint8_t *)STAGE, (const uint8_t *)(STAGE + HS_LEN),
                        MF_BLOCKS * 512u - HS_LEN, CXB_TYPE_C2_MANIFEST, min_secver, pk);
    if (rc) return fail(rc == CXB_E_SIGNATURE ? "manifest signature" : rc == CXB_E_DIGEST ? "manifest digest" :
                        rc == CXB_E_ROLLBACK ? "manifest security version too old" :
                        rc == CXB_E_KEY ? "manifest signed with another key" : "no manifest at block", C2MF_LBA);
    cxb_header_t h;
    ddr_get(&h, STAGE, sizeof h);
    memset(&mf, 0, sizeof mf);
    if (h.payload_len < 16u + sizeof(c2mf_entry_t) || h.payload_len > sizeof mf || (h.payload_len & 3u))
        return fail("manifest length", h.payload_len);
    ddr_get(&mf, STAGE + HS_LEN, h.payload_len);
    if (mf.magic != C2MF_MAGIC || mf.count == 0 || mf.count > C2MF_MAX ||
        h.payload_len != 16u + mf.count * sizeof(c2mf_entry_t))
        return fail("manifest layout, count", mf.count);
    if (mf.entry != C2_ENTRY || mf.dtb != C2_DTB_ADDR) return fail("manifest made for another entry point", 0);
    cx_puts("  manifest verified: version "); cx_putdec(h.security_version);
    cx_puts(", "); cx_putdec(mf.count); cx_puts(" images\n");

    for (uint32_t i = 0; i < mf.count; i++) {
        const c2mf_entry_t *e = &mf.e[i];
        uint32_t nblk = (e->len + 511u) / 512u, end = e->load_addr + nblk * 512u;
        if (e->len == 0 || (e->load_addr & 511u) || e->load_addr < DDR_BASE || end > DDR_END || end < e->load_addr ||
            (e->load_addr < SHARED_END && end > SHARED_BASE) || e->lba + nblk < e->lba)
            return fail("address range of image", i);
        cx_puts("  image "); cx_putdec(i); cx_puts(": "); cx_putdec(e->len); cx_puts(" bytes to ");
        cx_puthex(e->load_addr, 8); cx_puts(" ");
        rc = c1sd_read(e->load_addr, e->lba, nblk);
        if (rc) { cx_puts("\n"); return fail("SD read error", (uint32_t)-rc); }
        for (uint32_t a = e->load_addr + e->len; a < end; a++) *(volatile uint8_t *)a = 0;

        sha256_t s;
        uint8_t dg[32], diff = 0;
        sha256_init(&s);
        for (uint32_t off = 0; off < e->len; off += sizeof buf) {
            uint32_t n = e->len - off < sizeof buf ? e->len - off : sizeof buf;
            ddr_get(buf, e->load_addr + off, (n + 3u) & ~3u);
            sha256_update(&s, buf, n);
        }
        sha256_final(&s, dg);
        for (unsigned k = 0; k < 32; k++) diff |= dg[k] ^ e->sha256[k];
        if (diff) { cx_puts("\n"); return fail("SHA-256 mismatch, image", i); }
        cx_puts("ok\n");
    }
    return 0;
}
