/* c1mbx -- talk to the C1C2 secure zone from Linux user space, through /dev/mem.
 *
 * For board bring-up, before there is a kernel driver: it maps the mailbox's
 * application-side registers (0x2000_6000) and the start of the shared window
 * (0x8500_0000, uncached, reserved no-map in the device tree) and makes the
 * requests the secure core's first firmware serves
 * (verif/secure/fw/tests/mbxsvc/svc.h). It polls; the interrupt (PLIC source 9)
 * is not used.
 *
 *   c1mbx info               mailbox registers as they are
 *   c1mbx probe              ask the secure core to touch this zone outside the
 *                            window: 2 refusals and CTRL = 3 are expected
 *   c1mbx copy [len]         copy len bytes through the secure core, compare
 *   c1mbx kat                AES-256-GCM known answer: seal, open, tampered tag
 *   c1mbx bench [len] [n]    seal n records of len bytes (default 4096, 64);
 *                            prints kB/s and the secure core's cycle counts
 *
 * Exit status 0 = everything it checked was right. Needs root (/dev/mem). */
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define KAT_RODATA
#include "kat_gcm.h"

#define MBX_PHYS     0x20006000ul
#define SHARED_PHYS  0x85000000ul
#define SHARED_MAP   0x00100000ul        /* the first 1 MB of the 16 MB window */
#define MAXLEN       4096u               /* the firmware's record limit */

enum { CSR_NS = 0x00, CMD = 0x04, PARAM_ADDR = 0x08, PARAM_LEN = 0x0C, TX_ADDR = 0x10, TX_LEN = 0x14,
       RX_ADDR = 0x18, RX_LEN = 0x1C, ARG0 = 0x20, ARG1 = 0x24, ARG2 = 0x28, CSR_S = 0x30,
       OUTPUT_LEN = 0x34, RV = 0x38, VIOL_CNT = 0x3C };
enum { NS_VALID = 1, NS_READY = 2, NS_ABORT = 4, NS_RESP_ACK = 8 };
enum { C_SEAL = 1, C_OPEN = 2, C_COPY = 3, C_PROBE = 6 };

/* offsets of the buffers this tool uses inside the shared window */
#define O_PARAM  0x0000u
#define O_TX     0x4000u
#define O_RX     0x8000u
#define O_RX2    0xC000u

static volatile uint32_t *mbx;
static volatile uint8_t  *sh;
struct resp { uint32_t csr_s, rv, out, arg0, arg1, arg2; };

static uint32_t rd(unsigned off) { return mbx[off / 4]; }
static void wr(unsigned off, uint32_t v) { mbx[off / 4] = v; }
static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + t.tv_nsec * 1e-9; }
static void put(unsigned off, const void *s, size_t n) { const uint8_t *p = s; for (size_t i = 0; i < n; i++) sh[off + i] = p[i]; }
static int  same(unsigned off, const void *s, size_t n) { const uint8_t *p = s; for (size_t i = 0; i < n; i++) if (sh[off + i] != p[i]) return 0; return 1; }

static int request(uint32_t cmd, uint32_t po, uint32_t pl, uint32_t to, uint32_t tl,
                   uint32_t ro, uint32_t rl, struct resp *r)
{
    if (rd(CSR_NS) != NS_READY) { fprintf(stderr, "mailbox not idle: CSR_NS = 0x%x\n", rd(CSR_NS)); return -1; }
    wr(CMD, cmd);
    wr(PARAM_ADDR, SHARED_PHYS + po); wr(PARAM_LEN, pl);
    wr(TX_ADDR, SHARED_PHYS + to);    wr(TX_LEN, tl);
    wr(RX_ADDR, SHARED_PHYS + ro);    wr(RX_LEN, rl);
    wr(CSR_NS, NS_VALID);
    double t0 = now();
    while ((r->csr_s = rd(CSR_S)) == 0)
        if (now() - t0 > 5.0) { fprintf(stderr, "no answer in 5 s (CSR_NS = 0x%x); aborting the request\n", rd(CSR_NS));
                                wr(CSR_NS, NS_ABORT); return -1; }
    r->rv = rd(RV); r->out = rd(OUTPUT_LEN); r->arg0 = rd(ARG0); r->arg1 = rd(ARG1); r->arg2 = rd(ARG2);
    wr(CSR_NS, NS_RESP_ACK);
    return 0;
}

static int fails;
static void check(int ok, const char *what) { printf("  %-58s %s\n", what, ok ? "ok" : "FAILED"); fails += !ok; }

static void cmd_info(void)
{
    static const char *n[] = { "CSR_NS", "CMD", "PARAM_ADDR", "PARAM_LEN", "TX_ADDR", "TX_LEN", "RX_ADDR", "RX_LEN",
                               "ARG0", "ARG1", "ARG2", "(2C)", "CSR_S", "OUTPUT_LEN", "RV", "VIOL_CNT" };
    for (unsigned i = 0; i < 16; i++) printf("  %02x %-10s %08x\n", 4 * i, n[i], rd(4 * i));
}

static void cmd_probe(void)
{
    struct resp r;
    if (request(C_PROBE, O_PARAM, 0, O_TX, 0, O_RX, 0, &r)) { fails++; return; }
    printf("  refused accesses %u, secure CTRL 0x%x, requests served %u\n", r.arg0, r.arg1, r.arg2);
    check(r.csr_s == 1 && r.rv == 0, "probe answered");
    check(r.arg0 == 2, "DDR outside the window and the device window both refused");
    check(r.arg1 == 3, "CTRL = APP_LOCK | C2_RELEASE");
}

static void cmd_copy(unsigned len)
{
    struct resp r;
    uint8_t *b = malloc(len);
    for (unsigned i = 0; i < len; i++) b[i] = (uint8_t)(i * 7 + 3);
    put(O_TX, b, len);
    for (unsigned i = 0; i < len; i++) sh[O_RX + i] = 0;
    if (request(C_COPY, O_PARAM, 0, O_TX, len, O_RX, len, &r)) { fails++; return; }
    check(r.csr_s == 1 && r.rv == 0 && r.out == len, "copy answered");
    check(same(O_RX, b, len), "data came back unchanged");
    free(b);
}

static unsigned set_param(const uint8_t *key, const uint8_t *iv, const uint8_t *aad, uint32_t alen)
{
    put(O_PARAM, key, 32); put(O_PARAM + 32, iv, 12); put(O_PARAM + 44, &alen, 4);
    if (alen) put(O_PARAM + 48, aad, alen);
    return 48 + alen;
}

static void cmd_kat(void)
{
    const kat_gcm_t *v = &kat_gcm[3];
    struct resp r;
    unsigned pl = set_param(v->key, v->iv, v->aad, v->aad_len);
    put(O_TX, v->pt, v->len);
    if (request(C_SEAL, O_PARAM, pl, O_TX, v->len, O_RX, v->len + 16, &r)) { fails++; return; }
    check(r.csr_s == 1 && r.rv == 0 && r.out == v->len + 16u, "seal answered");
    check(same(O_RX, v->ct, v->len), "ciphertext = known answer");
    check(same(O_RX + v->len, v->tag, 16), "tag = known answer");
    if (request(C_OPEN, O_PARAM, pl, O_RX, v->len + 16, O_RX2, v->len, &r)) { fails++; return; }
    check(r.rv == 0 && r.out == v->len && same(O_RX2, v->pt, v->len), "open gives the plaintext back");
    sh[O_RX + v->len] ^= 1;
    if (request(C_OPEN, O_PARAM, pl, O_RX, v->len + 16, O_RX2, v->len, &r)) { fails++; return; }
    check(r.csr_s == 2 && r.rv == 11, "a changed tag is rejected");
}

static void cmd_bench(unsigned len, unsigned n)
{
    static const uint8_t key[32] = { 1, 2, 3, 4, 5, 6, 7, 8 }, iv[12] = { 9 };
    struct resp r;
    uint64_t cyc = 0, gcm = 0;
    if (len == 0 || len > MAXLEN) { fprintf(stderr, "len 1..%u\n", MAXLEN); fails++; return; }
    unsigned pl = set_param(key, iv, NULL, 0);
    for (unsigned i = 0; i < len; i++) sh[O_TX + i] = (uint8_t)i;
    double t0 = now();
    for (unsigned k = 0; k < n; k++) {
        if (request(C_SEAL, O_PARAM, pl, O_TX, len, O_RX, len + 16, &r) || r.rv) { fails++; return; }
        cyc += r.arg0; gcm += r.arg1;
    }
    double dt = now() - t0;
    printf("  %u records of %u bytes in %.3f s: %.0f kB/s (%.2f Mbit/s)\n", n, len, dt,
           n * (double)len / dt / 1000.0, n * (double)len * 8 / dt / 1e6);
    printf("  secure core per record: %llu cycles, %llu of them in AES-GCM (%.1f cycles/byte)\n",
           (unsigned long long)(cyc / n), (unsigned long long)(gcm / n), gcm / (double)n / len);
    /* the last record once more, opened */
    if (request(C_OPEN, O_PARAM, pl, O_RX, len + 16, O_RX2, len, &r)) { fails++; return; }
    int ok = r.rv == 0 && r.out == len;
    for (unsigned i = 0; ok && i < len; i++) ok = sh[O_RX2 + i] == (uint8_t)i;
    check(ok, "the last record opens to the plaintext");
}

int main(int argc, char **argv)
{
    const char *c = argc > 1 ? argv[1] : "";
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("/dev/mem"); return 2; }
    void *m = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, MBX_PHYS);
    void *s = mmap(NULL, SHARED_MAP, PROT_READ | PROT_WRITE, MAP_SHARED, fd, SHARED_PHYS);
    if (m == MAP_FAILED || s == MAP_FAILED) { perror("mmap"); return 2; }
    mbx = m; sh = s;

    if      (!strcmp(c, "info"))  cmd_info();
    else if (!strcmp(c, "probe")) cmd_probe();
    else if (!strcmp(c, "copy"))  cmd_copy(argc > 2 ? strtoul(argv[2], 0, 0) : 1024);
    else if (!strcmp(c, "kat"))   cmd_kat();
    else if (!strcmp(c, "bench")) cmd_bench(argc > 2 ? strtoul(argv[2], 0, 0) : 4096, argc > 3 ? strtoul(argv[3], 0, 0) : 64);
    else { fprintf(stderr, "usage: c1mbx info | probe | copy [len] | kat | bench [len] [n]\n"); return 2; }
    if (fails) printf("%d check(s) FAILED\n", fails);
    return fails ? 1 : 0;
}
