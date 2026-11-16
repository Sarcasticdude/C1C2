// nictest.c -- bring-up tool for c2_eth_nic on Concordia-2 (Nexys Video), via /dev/mem.
//
//   nictest id                 NIC ID + STATUS + counters
//   nictest phy                scan MDIO for the PHY, print ID / BMSR / link / speed
//   nictest lb [n]             PHY loopback test: n frames (default 64) out and back, byte-checked
//   nictest tx [n]             send n broadcast test frames (ethertype 0x88B5) to the cable
//   nictest rx [seconds]       print every frame received for a while (default 10 s)
//   nictest ping <ip> [myip]   ARP-resolve a host on the cable, then ICMP echo it (default myip 192.168.1.50)
//   nictest bus [secs]         bus occupancy each second (perf-counter bitstreams)
//   nictest duplex [secs] [dst-mac] [check 1|0]
//                              line-rate full-duplex test: 256-slot TX ring kept full of 1514-byte frames
//                              (to dst-mac, default broadcast), every RX slot recycled unread, every 256th
//                              received frame from c2_blast.py byte-checked; Mb/s + drops once a second
//
// Rings: RX 16 x 2 KB at 0x84000000, TX 16 x 2 KB at 0x84100000 (the uncached NIC window).
// Integer-only (C2 is RV64IMAC: no FPU). Build with the same toolchain as the rootfs, static.
// No libc: mini.h has the syscalls, printf and string helpers (see the build line there).
#include "mini.h"

#define NIC_PHYS   0x20004000UL
#define BUF_PHYS   0x84000000UL
#define BUF_SIZE   0x00200000UL
#define RX_OFF     0x000000UL
#define TX_OFF     0x100000UL
#define LOG2N      4
#define NSLOT      (1u << LOG2N)
#define MASK       (NSLOT - 1)

enum { ID = 0x000, CTRL = 0x004, STATUS = 0x008, IRQ_EN = 0x010, IRQ_ST = 0x014,
       RX_BASE = 0x020, RX_LOG2N = 0x024, RX_HEAD = 0x028, RX_TAIL = 0x02C,
       TX_BASE = 0x030, TX_LOG2N = 0x034, TX_HEAD = 0x038, TX_TAIL = 0x03C,
       C_RXF = 0x040, C_DROPF = 0x044, C_DROPO = 0x048, C_BAD = 0x04C, C_TXF = 0x050, C_AXIERR = 0x054,
       MDIO = 0x060, PHY_CTRL = 0x064, MAC_CFG = 0x068, RX_LEN = 0x800, TX_LEN = 0xC00,
       P_CYC = 0x070, P_NIC_R = 0x074, P_NIC_W = 0x078, P_NIC_AW = 0x07C, P_NIC_WW = 0x080,
       P_DDR_R = 0x084, P_DDR_W = 0x088, P_DDR_ARW = 0x08C, P_DDR_WW = 0x090 };

static volatile uint32_t *nic;
static volatile uint8_t  *buf;
static unsigned sw_rx, sw_tx;
static const uint8_t my_mac[6] = {0x02, 0xC2, 0x00, 0x00, 0x00, 0x01};

static inline uint32_t rd(unsigned o)              { return nic[o / 4]; }
static inline void     wr(unsigned o, uint32_t v)  { nic[o / 4] = v; }


// Uncached window: copy with 32-bit accesses only.
static void buf_write(unsigned off, const uint8_t *src, unsigned len) {
    uint8_t tmp[2048] = {0};
    memcpy(tmp, src, len);
    for (unsigned i = 0; i < (len + 3) / 4; i++) {
        uint32_t w; memcpy(&w, tmp + 4 * i, 4);
        ((volatile uint32_t *)(buf + off))[i] = w;
    }
}
static void buf_read(unsigned off, uint8_t *dst, unsigned len) {
    for (unsigned i = 0; i < (len + 3) / 4; i++) {
        uint32_t w = ((volatile uint32_t *)(buf + off))[i];
        memcpy(dst + 4 * i, &w, 4);
    }
}

// ---------------------------------------------------------------- MDIO (clause 22, bit-banged)
// MDIO register: bit0 mdc, bit1 o, bit2 oe, bit3 i (synchronised). Same sequence as Linux mdio-bitbang.
static void mdio_set(int mdc, int o, int oe) { wr(MDIO, (oe << 2) | (o << 1) | mdc); (void)rd(MDIO); }
static void mdio_out(int b) { mdio_set(0, b, 1); mdio_set(1, b, 1); mdio_set(0, b, 1); }
static int  mdio_in(void)   { mdio_set(1, 1, 0); mdio_set(0, 1, 0); return (rd(MDIO) >> 3) & 1; }
static void mdio_cmd(int op, int phy, int reg) {
    for (int i = 0; i < 32; i++) mdio_out(1);
    mdio_out(0); mdio_out(1);
    mdio_out((op >> 1) & 1); mdio_out(op & 1);
    for (int i = 4; i >= 0; i--) mdio_out((phy >> i) & 1);
    for (int i = 4; i >= 0; i--) mdio_out((reg >> i) & 1);
}
static int mdio_read(int phy, int reg) {
    mdio_cmd(2, phy, reg);
    mdio_set(0, 1, 0);
    if (mdio_in() != 0) { for (int i = 0; i < 32; i++) mdio_in(); return -1; }   // nobody drove TA low
    int v = 0;
    for (int i = 0; i < 16; i++) v = (v << 1) | mdio_in();
    mdio_in();
    return v;
}
static void mdio_write(int phy, int reg, int val) {
    mdio_cmd(1, phy, reg);
    mdio_out(1); mdio_out(0);
    for (int i = 15; i >= 0; i--) mdio_out((val >> i) & 1);
    mdio_set(0, 1, 0);
}
static int find_phy(void) {
    for (int a = 0; a < 32; a++) {
        int id1 = mdio_read(a, 2);
        if (id1 > 0 && id1 != 0xFFFF) return a;
    }
    return -1;
}

// ---------------------------------------------------------------- rings
static void nic_init(void) {
    wr(CTRL, 0);
    wr(RX_LOG2N, LOG2N); wr(TX_LOG2N, LOG2N);
    wr(RX_BASE, BUF_PHYS + RX_OFF); wr(TX_BASE, BUF_PHYS + TX_OFF);
    wr(MAC_CFG, (1u << 9) | (1u << 8) | 12);          // MAC rx_en | tx_en, IFG 12
    wr(CTRL, 4);                                      // soft reset: indices to 0
    wr(CTRL, 3);                                      // rx_en | tx_en
    wr(IRQ_ST, 0xF);
    sw_rx = sw_tx = 0;
}

static int tx_frame(const uint8_t *f, unsigned len) {
    uint64_t t0 = now_us();
    while (((sw_tx + 1) & MASK) == rd(TX_HEAD))
        if (now_us() - t0 > 100000) { fprintf(stderr, "TX ring stuck (head %u tail %u)\n", rd(TX_HEAD), sw_tx); return -1; }
    buf_write(TX_OFF + sw_tx * 2048, f, len);
    wr(TX_LEN + 4 * sw_tx, len);
    sw_tx = (sw_tx + 1) & MASK;
    wr(TX_TAIL, sw_tx);
    return 0;
}

// Returns length of the next received frame (copied to f), 0 if none within timeout_us.
static int rx_frame(uint8_t *f, unsigned timeout_us) {
    uint64_t t0 = now_us();
    while (rd(RX_HEAD) == sw_rx)
        if (now_us() - t0 > timeout_us) return 0;
    uint32_t l = rd(RX_LEN + 4 * sw_rx);
    unsigned len = l & 0xFFFF;
    if (len > 2048) len = 2048;
    buf_read(RX_OFF + sw_rx * 2048, f, len);
    sw_rx = (sw_rx + 1) & MASK;
    wr(RX_TAIL, sw_rx);
    return (l & 0x10000) ? -(int)len : (int)len;
}

static void counters(void) {
    printf("  rx_frames %u  drop_full %u  drop_fifo %u  rx_bad %u  tx_frames %u  axi_err %u\n",
           rd(C_RXF), rd(C_DROPF), rd(C_DROPO), rd(C_BAD), rd(C_TXF), rd(C_AXIERR));
}

static void mac_str(char *s, const uint8_t *m) {
    for (int i = 0; i < 6; i++) { s[3 * i] = "0123456789abcdef"[m[i] >> 4]; s[3 * i + 1] = "0123456789abcdef"[m[i] & 15];
                                  s[3 * i + 2] = i < 5 ? ':' : 0; }
}

// ---------------------------------------------------------------- commands
static int cmd_id(void) {
    uint32_t id = rd(ID), st = rd(STATUS);
    printf("NIC ID 0x%08x (%s)\n", id, id == 0xC2E70001 ? "ok" : "WRONG -- expect 0xC2E70001");
    printf("STATUS 0x%08x: rx_run %u tx_run %u axi_err_seen %u speed %u (2=1G 1=100M 0=10M)\n",
           st, st & 1, (st >> 1) & 1, (st >> 2) & 1, (st >> 4) & 3);
    printf("RX head %u tail %u   TX head %u tail %u   IRQ_ST 0x%x\n",
           rd(RX_HEAD), rd(RX_TAIL), rd(TX_HEAD), rd(TX_TAIL), rd(IRQ_ST));
    counters();
    return id == 0xC2E70001 ? 0 : 1;
}

static int cmd_phy(void) {
    int a = find_phy();
    if (a < 0) { printf("no PHY answered on MDIO (addresses 0..31)\n"); return 1; }
    int id1 = mdio_read(a, 2), id2 = mdio_read(a, 3);
    printf("PHY at address %d: ID %04x:%04x %s\n", a, id1, id2,
           (id1 == 0x001C && (id2 & 0xFFF0) == 0xC910) ? "(Realtek RTL8211E)" : "");
    int bmcr = mdio_read(a, 0), bmsr = mdio_read(a, 1);
    bmsr = mdio_read(a, 1);                                   // link bit latches low: read twice
    int physr = mdio_read(a, 17);                             // RTL8211E PHY-specific status
    static const char *spd[] = {"10M", "100M", "1000M", "?"};
    printf("BMCR %04x  BMSR %04x  link %s  autoneg %s\n", bmcr, bmsr,
           (bmsr & 4) ? "UP" : "down", (bmsr & 0x20) ? "complete" : "not complete");
    if (physr >= 0)
        printf("PHYSR %04x: %s, %s duplex, link %s\n", physr, spd[(physr >> 14) & 3],
               (physr & 0x2000) ? "full" : "half", (physr & 0x400) ? "up" : "down");
    printf("MAC sees speed %u (2=1G)\n", (rd(STATUS) >> 4) & 3);
    return 0;
}

static void make_test(uint8_t *f, unsigned len, unsigned seq) {
    memset(f, 0xFF, 6); memcpy(f + 6, my_mac, 6);
    f[12] = 0x88; f[13] = 0xB5;
    f[14] = seq >> 8; f[15] = seq;
    for (unsigned i = 16; i < len; i++) f[i] = (uint8_t)(seq * 7 + i * 13);
    if (len > 40) {                                           // "C2 NIC test #<seq>" in the payload
        static const char t[] = "C2 NIC test #";
        unsigned p = 16; for (unsigned i = 0; t[i]; i++) f[p++] = t[i];
        char d[8]; int n = 0; unsigned v = seq; do { d[n++] = '0' + v % 10; v /= 10; } while (v);
        while (n) f[p++] = d[--n];
        f[p] = 0;
    }
}

static int cmd_lb(int n) {
    int a = find_phy();
    if (a < 0) { printf("no PHY on MDIO\n"); return 1; }
    int bmcr0 = mdio_read(a, 0);
    mdio_write(a, 0, 0x4140);                                 // loopback, 1000 Mb/s, full duplex, AN off
    usleep(200000);
    nic_init();
    uint32_t r0 = rd(C_RXF), t0c = rd(C_TXF);
    int bad = 0, got = 0;
    uint8_t f[2048], g[2048];
    for (int s = 0; s < n; s++) {
        unsigned len = 60 + (unsigned)((s * 397) % 1455);     // 60..1514
        make_test(f, len, s);
        if (tx_frame(f, len)) { bad++; break; }
        int l = rx_frame(g, 200000);
        if (l == 0) { printf("  frame %d (len %u): nothing came back\n", s, len); bad++; continue; }
        got++;
        if (l < 0) { printf("  frame %d: RX tuser (bad frame) set\n", s); bad++; continue; }
        if ((unsigned)l != len || memcmp(f, g, len)) {
            unsigned i = 0; while (i < len && i < (unsigned)l && f[i] == g[i]) i++;
            printf("  frame %d: sent %u bytes, got %d, first difference at byte %u\n", s, len, l, i);
            bad++;
        }
    }
    mdio_write(a, 0, bmcr0 | 0x0200);                         // restore + restart autoneg
    printf("loopback: %d sent, %d received, %d bad;  NIC counted rx +%u tx +%u\n",
           n, got, bad, rd(C_RXF) - r0, rd(C_TXF) - t0c);
    counters();
    printf("%s\n", bad ? "LOOPBACK FAILED" : "LOOPBACK PASSED");
    return bad != 0;
}

static int cmd_tx(int n) {
    nic_init();
    uint8_t f[2048];
    for (int s = 0; s < n; s++) { make_test(f, 64, s); if (tx_frame(f, 64)) return 1; }
    usleep(100000);
    printf("sent %d broadcast frames, ethertype 0x88b5, from 02:c2:00:00:00:01\n", n);
    printf("on the PC:  sudo tcpdump -i <iface> -e ether proto 0x88b5\n");
    counters();
    return 0;
}

static int cmd_rx(int secs) {
    nic_init();
    uint8_t f[2048];
    uint64_t end = now_us() + (uint64_t)secs * 1000000u;
    int n = 0;
    while (now_us() < end) {
        int l = rx_frame(f, 100000);
        if (!l) continue;
        char d[20], s[20];
        mac_str(d, f); mac_str(s, f + 6);
        printf("%4d: %s -> %s type %02x%02x len %d%s\n", ++n, s, d, f[12], f[13], l < 0 ? -l : l, l < 0 ? " BAD" : "");
    }
    printf("%d frames in %d s\n", n, secs);
    counters();
    return 0;
}

static uint16_t csum(const uint8_t *p, int n) {
    uint32_t s = 0;
    for (int i = 0; i + 1 < n; i += 2) s += (p[i] << 8) | p[i + 1];
    if (n & 1) s += p[n - 1] << 8;
    while (s >> 16) s = (s & 0xFFFF) + (s >> 16);
    return ~s;
}
static int parse_ip(const char *s, uint8_t *ip) {
    for (int i = 0; i < 4; i++) {
        if (*s < '0' || *s > '9') return -1;
        unsigned v = 0; while (*s >= '0' && *s <= '9') v = v * 10 + (*s++ - '0');
        if (v > 255 || (i < 3 && *s++ != '.')) return -1;
        ip[i] = (uint8_t)v;
    }
    return *s ? -1 : 0;
}

static int cmd_ping(const char *dst_s, const char *my_s) {
    uint8_t dip[4], mip[4], hmac[6], f[2048], g[2048];
    if (parse_ip(dst_s, dip) || parse_ip(my_s, mip)) { printf("bad IP\n"); return 1; }
    nic_init();
    // ARP request
    memset(f, 0, 60); memset(f, 0xFF, 6); memcpy(f + 6, my_mac, 6); f[12] = 0x08; f[13] = 0x06;
    uint8_t *a = f + 14;
    a[1] = 1; a[2] = 0x08; a[4] = 6; a[5] = 4; a[7] = 1;
    memcpy(a + 8, my_mac, 6); memcpy(a + 14, mip, 4); memcpy(a + 24, dip, 4);
    int found = 0;
    for (int tries = 0; tries < 3 && !found; tries++) {
        tx_frame(f, 60);
        uint64_t end = now_us() + 1000000;
        while (now_us() < end && !found) {
            int l = rx_frame(g, 100000);
            if (l > 41 && g[12] == 0x08 && g[13] == 0x06 && g[21] == 2 && !memcmp(g + 28, dip, 4)) {
                memcpy(hmac, g + 22, 6); found = 1;
            }
        }
    }
    if (!found) { printf("no ARP reply from %s (is the PC's address on this subnet?)\n", dst_s); counters(); return 1; }
    char ms[20]; mac_str(ms, hmac);
    printf("ARP: %s is at %s\n", dst_s, ms);
    int ok = 0;
    for (int s = 1; s <= 5; s++) {
        unsigned plen = 56, ilen = 8 + plen, tot = 20 + ilen;
        memset(f, 0, 14 + tot);
        memcpy(f, hmac, 6); memcpy(f + 6, my_mac, 6); f[12] = 0x08; f[13] = 0x00;
        uint8_t *ip = f + 14, *ic = ip + 20;
        ip[0] = 0x45; ip[2] = tot >> 8; ip[3] = tot; ip[4] = 0xC2; ip[5] = s; ip[8] = 64; ip[9] = 1;
        memcpy(ip + 12, mip, 4); memcpy(ip + 16, dip, 4);
        uint16_t c = csum(ip, 20); ip[10] = c >> 8; ip[11] = c;
        ic[0] = 8; ic[4] = 0xC2; ic[5] = 0x07; ic[6] = 0; ic[7] = s;
        for (unsigned i = 0; i < plen; i++) ic[8 + i] = (uint8_t)i;
        c = csum(ic, ilen); ic[2] = c >> 8; ic[3] = c;
        uint64_t t0 = now_us();
        tx_frame(f, 14 + tot);
        int got = 0;
        while (now_us() - t0 < 1000000 && !got) {
            int l = rx_frame(g, 100000);
            if (l > 42 && g[12] == 0x08 && g[13] == 0x00 && g[23] == 1 && g[34] == 0 && g[38] == 0xC2 && g[41] == s)
                got = 1;
        }
        uint64_t dt = now_us() - t0;
        if (got) { ok++; printf("reply from %s: icmp_seq=%d time=%llu.%03llu ms\n", dst_s, s,
                                (uint64_t)(dt / 1000), (uint64_t)(dt % 1000)); }
        else       printf("icmp_seq=%d: no reply\n", s);
        usleep(200000);
    }
    printf("%d/5 replies\n", ok);
    counters();
    return ok ? 0 : 1;
}


// ---------------------------------------------------------------- bus occupancy (perf counters)
// Nine free-running counters (bitstreams built with nv_patch_eth_perf.py). One sample = all nine;
// a rate = difference of two samples. Percent of cycles, one decimal, integer maths.
#define NPERF 9
typedef struct { uint32_t v[NPERF]; } perf_t;
static int perf_ok = -1;                       // -1 unknown, 0 absent, 1 present
static void perf_read(perf_t *p) { for (int i = 0; i < NPERF; i++) p->v[i] = rd(P_CYC + 4 * i); }
static int perf_present(void) {
    if (perf_ok < 0) { uint32_t a = rd(P_CYC); usleep(1000); perf_ok = rd(P_CYC) != a; }
    return perf_ok;
}
static void pct(uint32_t n, uint32_t cyc, char *o) {          // "xx.x"
    uint32_t t = cyc ? (uint32_t)((uint64_t)n * 1000u / cyc) : 0;   // tenths of a percent
    char d[8]; int k = 0; uint32_t w = t / 10;
    do { d[k++] = '0' + w % 10; w /= 10; } while (w);
    int q = 0; while (k) o[q++] = d[--k];
    o[q++] = '.'; o[q++] = '0' + t % 10; o[q] = 0;
}
static const char *PERF_HDR = "   NIC R%   NIC W%  NICwait%   DDR R%   DDR W%  DDRwait%";
static void perf_line(const perf_t *a, const perf_t *b) {
    uint32_t c = b->v[0] - a->v[0];
    char s[8][12];
    pct(b->v[1] - a->v[1], c, s[0]); pct(b->v[2] - a->v[2], c, s[1]);
    pct((b->v[3] - a->v[3]) + (b->v[4] - a->v[4]), c, s[2]);
    pct(b->v[5] - a->v[5], c, s[3]); pct(b->v[6] - a->v[6], c, s[4]);
    pct((b->v[7] - a->v[7]) + (b->v[8] - a->v[8]), c, s[5]);
    printf("   %6s   %6s    %6s   %6s   %6s    %6s", s[0], s[1], s[2], s[3], s[4], s[5]);
}
static int cmd_bus(int secs) {
    if (!perf_present()) { printf("no perf counters in this bitstream (PERF_CYCLES does not count)\n"); return 1; }
    printf("bus occupancy, 64-bit @ core clock; %% of cycles (100 %% of one channel = 3.2 Gb/s at 50 MHz)\n");
    printf(" sec%s\n", PERF_HDR);
    perf_t a, b; perf_read(&a);
    for (int t = 1; t <= secs; t++) { usleep(1000000); perf_read(&b); printf("%4d", t); perf_line(&a, &b); printf("\n"); a = b; }
    return 0;
}

// ---------------------------------------------------------------- duplex (line-rate test)
// The CPU stays out of the data path: TX slots are written ONCE, then only TX_TAIL moves; RX slots are
// handed back by moving RX_TAIL, unread except for a spot check. A 1514-byte frame is 12.3 us on the
// wire and a 256-slot ring is 3 ms deep, so the polling loop has ample time at 50 MHz.
#define DUP_L2   8u
#define DUP_N    (1u << DUP_L2)
#define DUP_M    (DUP_N - 1u)
#define FLEN     1514u
#define BLAST_TYPE0 0x88
#define BLAST_TYPE1 0xB6                                      // c2_blast.py frames (0x88B6)

static int parse_mac(const char *s, uint8_t *m) {
    for (int i = 0; i < 6; i++) {
        unsigned v = 0;
        for (int k = 0; k < 2; k++) {
            char c = *s++;
            v <<= 4;
            if (c >= '0' && c <= '9') v |= c - '0';
            else if (c >= 'a' && c <= 'f') v |= c - 'a' + 10;
            else if (c >= 'A' && c <= 'F') v |= c - 'A' + 10;
            else return -1;
        }
        m[i] = (uint8_t)v;
        if (i < 5 && *s != ':' && *s != '-') return -1;
        if (i < 5) s++;
    }
    return *s ? -1 : 0;
}

// Mb/s for n frames of FLEN bytes in us microseconds, as "x.y" (integer maths).
static void mbps(uint64_t n, uint64_t us, char *out) {
    uint64_t t = us ? n * FLEN * 80u / us : 0;               // tenths of Mb/s
    char d[24]; int k = 0;
    uint64_t w = t / 10; do { d[k++] = '0' + w % 10; w /= 10; } while (w);
    int p = 0; while (k) out[p++] = d[--k];
    out[p++] = '.'; out[p++] = '0' + t % 10; out[p] = 0;
}

static int cmd_duplex(int secs, const char *dst_s, int check) {
    uint8_t dst[6], f[FLEN];
    memset(dst, 0xFF, 6);
    if (dst_s && parse_mac(dst_s, dst)) { printf("bad MAC %s (use aa:bb:cc:dd:ee:ff)\n", dst_s); return 1; }

    wr(CTRL, 0);
    wr(RX_LOG2N, DUP_L2); wr(TX_LOG2N, DUP_L2);
    wr(RX_BASE, BUF_PHYS + RX_OFF); wr(TX_BASE, BUF_PHYS + TX_OFF);
    wr(MAC_CFG, (1u << 9) | (1u << 8) | 12);
    wr(CTRL, 4);                                              // soft reset: indices 0
    memcpy(f, dst, 6); memcpy(f + 6, my_mac, 6); f[12] = 0x88; f[13] = 0xB5;
    for (unsigned i = 14; i < FLEN; i++) f[i] = (uint8_t)(i * 13);
    for (unsigned s = 0; s < DUP_N; s++) {                    // fill every TX slot once
        f[14] = s >> 8; f[15] = s;
        buf_write(TX_OFF + s * 2048, f, FLEN);
        wr(TX_LEN + 4 * s, FLEN);
    }
    uint32_t tx0 = rd(C_TXF), rx0 = rd(C_RXF), df0 = rd(C_DROPF), do0 = rd(C_DROPO), bad0 = rd(C_BAD), ax0 = rd(C_AXIERR);
    uint32_t txl = tx0, rxl = rx0, dfl = df0, dol = do0;
    unsigned rx_tail = 0, loops = 0, checked = 0, chk_bad = 0, other = 0;
    char a[24], b[24];
    printf("duplex: %d s, 256-slot rings, %u-byte frames to %02x:%02x:%02x:%02x:%02x:%02x\n",
           secs, FLEN, dst[0], dst[1], dst[2], dst[3], dst[4], dst[5]);
    int hp = perf_present();
    perf_t pa, pb, p0;
    if (hp) { perf_read(&pa); p0 = pa; }
    printf(" sec   TX Mb/s   RX Mb/s   drop_full  drop_fifo%s\n", hp ? PERF_HDR : "   (line-rate ceiling for 1514 B: 984.4)");
    wr(CTRL, 3);                                              // go: rx_en | tx_en
    uint64_t t0 = now_us(), tl = t0, tend = t0 + (uint64_t)secs * 1000000u;
    int sec = 0;
    for (;;) {
        wr(TX_TAIL, (rd(TX_HEAD) + DUP_M) & DUP_M);           // keep 255 frames queued
        unsigned rh = rd(RX_HEAD);
        if (rh != rx_tail) {
            if (check && (++loops & 4095u) == 0) {             // cheap spot check of the newest slot:
                unsigned s = (rh + DUP_M) & DUP_M;            // header + last 32 bytes, 12 uncached loads,
                unsigned len = rd(RX_LEN + 4 * s) & 0xFFFF;   // so the loop never stalls long enough to
                uint8_t g[32];                                // starve either ring (a full 1514-byte read
                buf_read(RX_OFF + s * 2048, g, 20);           // took ms under DMA load and caused drop_full)
                if (g[12] == BLAST_TYPE0 && g[13] == BLAST_TYPE1 && len == FLEN) {
                    uint32_t seq = ((uint32_t)g[14] << 24) | ((uint32_t)g[15] << 16) | ((uint32_t)g[16] << 8) | g[17];
                    int ok = !memcmp(g, my_mac, 6) && g[18] == (uint8_t)(seq + 18) && g[19] == (uint8_t)(seq + 19);
                    buf_read(RX_OFF + s * 2048 + FLEN - 34, g, 32);   // 4-byte aligned tail: bytes 1480..1511
                    for (unsigned i = 0; ok && i < 32; i++) ok = g[i] == (uint8_t)(seq + FLEN - 34 + i);
                    checked++; if (!ok) chk_bad++;
                } else other++;
            }
            rx_tail = rh;
            wr(RX_TAIL, rh);
        }
        if ((loops++ & 63u) != 0) continue;
        uint64_t t = now_us();
        if (t - tl >= 1000000u || t >= tend) {
            uint32_t txc = rd(C_TXF), rxc = rd(C_RXF), dfc = rd(C_DROPF), doc = rd(C_DROPO);
            mbps(txc - txl, t - tl, a); mbps(rxc - rxl, t - tl, b);
            printf("%4d  %8s  %8s   %9u  %9u", ++sec, a, b, dfc - dfl, doc - dol);
            if (hp) { perf_read(&pb); perf_line(&pa, &pb); pa = pb; }
            printf("\n");
            txl = txc; rxl = rxc; dfl = dfc; dol = doc; tl = t;
            if (t >= tend) break;
        }
    }
    wr(CTRL, 0);                                              // stop both engines
    uint64_t dt = now_us() - t0;
    uint32_t txn = rd(C_TXF) - tx0, rxn = rd(C_RXF) - rx0;
    mbps(txn, dt, a); mbps(rxn, dt, b);
    printf("total: TX %u frames (%s Mb/s)  RX %u frames (%s Mb/s)  over %llu ms\n",
           txn, a, rxn, b, dt / 1000);
    if (hp) { perf_read(&pb); printf("       whole run, bus:   %s\n                       ", PERF_HDR); perf_line(&p0, &pb); printf("\n"); }
    printf("       drop_full +%u  drop_fifo +%u  rx_bad +%u  axi_err +%u\n",
           rd(C_DROPF) - df0, rd(C_DROPO) - do0, rd(C_BAD) - bad0, rd(C_AXIERR) - ax0);
    if (check) printf("       spot checks (header + last 32 B): %u c2_blast frames, %u bad; %u other frames seen\n",
                      checked, chk_bad, other);
    else       printf("       spot checks off\n");
    int pass = (rd(C_DROPF) - df0) == 0 && (rd(C_DROPO) - do0) == 0 && (rd(C_BAD) - bad0) == 0 &&
               (rd(C_AXIERR) - ax0) == 0 && chk_bad == 0;
    printf("%s\n", pass ? "DUPLEX CLEAN (no drops, no errors)" : "DUPLEX: see drops / errors above");
    return !pass;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "usage: %s id | phy | lb [n] | tx [n] | rx [secs] | ping <ip> [myip] | duplex [secs] [dst-mac] [check] | bus [secs]\n", argv[0]);
        return 2;
    }
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { printf("open /dev/mem: errno %d\n", errno); return 1; }
    nic = mmap(0, 0x1000, PROT_READ | PROT_WRITE, MAP_SHARED, fd, NIC_PHYS);
    if (nic == MAP_FAILED) { printf("mmap NIC registers 0x20004000: errno %d\n", errno); return 1; }
    const char *c = argv[1];
    if (strcmp(c, "id") && strcmp(c, "phy")) {
        buf = mmap(0, BUF_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, BUF_PHYS);
        if (buf == MAP_FAILED) {
            printf("mmap 0x84000000: errno %d -- is the window reserved no-map in the DTB, "
                   "and CONFIG_STRICT_DEVMEM off / CONFIG_IO_STRICT_DEVMEM off?\n", errno);
            return 1;
        }
    }
    if (!strcmp(c, "id"))   return cmd_id();
    if (!strcmp(c, "phy"))  return cmd_phy();
    if (!strcmp(c, "lb"))   return cmd_lb(argc > 2 ? atoi(argv[2]) : 64);
    if (!strcmp(c, "tx"))   return cmd_tx(argc > 2 ? atoi(argv[2]) : 10);
    if (!strcmp(c, "rx"))   return cmd_rx(argc > 2 ? atoi(argv[2]) : 10);
    if (!strcmp(c, "ping") && argc > 2) return cmd_ping(argv[2], argc > 3 ? argv[3] : "192.168.1.50");
    if (!strcmp(c, "bus"))    return cmd_bus(argc > 2 ? atoi(argv[2]) : 10);
    if (!strcmp(c, "duplex")) return cmd_duplex(argc > 2 ? atoi(argv[2]) : 10, argc > 3 ? argv[3] : NULL,
                                                argc > 4 ? atoi(argv[4]) : 1);
    fprintf(stderr, "unknown command\n");
    return 2;
}
