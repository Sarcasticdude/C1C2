// c2perf.c -- minimal TCP throughput tool for the C2 board (no libc; same build as nictest).
//
//   c2perf -s [port]                         receive: accept one connection, count bytes until it
//                                            closes, Mb/s every second and in total (default port 5001)
//   c2perf -c <ip> [port] [secs] [block]     send zeros for secs (default 10) in block-byte writes
//                                            (default 65536), Mb/s every second and in total
//   c2perf -m                                core speeds: cached / DRAM copy, checksum-like read,
//                                            syscall cost, in MB/s and cycles (50 MHz assumed)
//
// Pairs with plain nc on the PC/VM:
//   board -> VM:  VM  `nc -l 5001 > /dev/null`         board `c2perf -c 192.168.77.10 5001 10`
//   VM -> board:  board `c2perf -s 5001`                VM  `dd if=/dev/zero bs=64k count=400 | nc -N 192.168.77.50 5001`
// Rates are TCP payload (goodput). Integer maths only (rv64imac, no FPU).
#include "mini.h"

#if defined(__riscv)
enum { SYS_read = 63, SYS_close = 57, SYS_socket = 198, SYS_bind = 200, SYS_listen = 201,
       SYS_accept = 202, SYS_connect = 203, SYS_setsockopt = 208, SYS_shutdown = 210 };
#else
enum { SYS_read = 0, SYS_close = 3, SYS_socket = 41, SYS_bind = 49, SYS_listen = 50,
       SYS_accept = 43, SYS_connect = 42, SYS_setsockopt = 54, SYS_shutdown = 48 };
#endif
#define AF_INET 2
#define SOCK_STREAM 1
#define SOL_SOCKET 1
#define SO_REUSEADDR 2

struct sockaddr_in4 { uint16_t family; uint16_t port; uint8_t addr[4]; uint8_t zero[8]; };

static uint8_t buf[65536];

static uint16_t be16(unsigned v) { return (uint16_t)(((v & 0xFF) << 8) | ((v >> 8) & 0xFF)); }

static int parse_ip(const char *s, uint8_t *a) {
    for (int i = 0; i < 4; i++) {
        int v = 0, n = 0;
        while (*s >= '0' && *s <= '9') { v = v * 10 + (*s++ - '0'); n++; }
        if (!n || v > 255) return -1;
        a[i] = (uint8_t)v;
        if (i < 3) { if (*s != '.') return -1; s++; }
    }
    return *s ? -1 : 0;
}

// "x.y" Mb/s from bytes over microseconds
static void rate(uint64_t bytes, uint64_t us, char *out) {
    uint64_t t = us ? bytes * 80u / us : 0;          // tenths of Mb/s
    char d[24]; int k = 0, p = 0;
    uint64_t w = t / 10; do { d[k++] = '0' + w % 10; w /= 10; } while (w);
    while (k) out[p++] = d[--k];
    out[p++] = '.'; out[p++] = '0' + t % 10; out[p] = 0;
}

// ---------------------------------------------------------------- -m: basic core speeds
static uint8_t big[4u << 20];                        // 4 MB: well past the 16 KB D$
static uint64_t sink;
#if defined(__riscv)
enum { SYS_getppid = 173 };
#else
enum { SYS_getppid = 110 };
#endif

static void copy64(void *d, const void *s, size_t n) {   // 8-byte word copy, aligned
    uint64_t *a = d; const uint64_t *b = s;
    for (n /= 8; n; n--) *a++ = *b++;
}
static uint64_t sum32(const void *s, size_t n) {        // like a checksum: 32-bit loads, 64-bit add
    const uint32_t *p = s; uint64_t acc = 0;
    for (n /= 4; n; n--) acc += *p++;
    return acc;
}
// MB/s and cycles/byte at 50 MHz, from bytes and microseconds
static void label(const char *w) { printf("  %s", w); for (int k = (int)strlen(w); k < 38; k++) printf(" "); }
static void speed(const char *what, uint64_t bytes, uint64_t us) {
    uint64_t kbps = us ? bytes * 1000u / us : 0;             // kB/s
    uint64_t cpb100 = bytes ? us * 50u * 100u / bytes : 0;   // cycles/byte x100 at 50 MHz
    label(what);
    printf("%6llu.%llu MB/s   %4llu.%02llu cycles/byte\n",
           (unsigned long long)(kbps / 1000), (unsigned long long)(kbps % 1000 / 100),
           (unsigned long long)(cpb100 / 100), (unsigned long long)(cpb100 % 100));
}
static int do_mem(void) {
    printf("c2perf -m: basic speeds (cycles assume a 50 MHz core)\n");
    uint64_t t, n;
    // cached: 4 KB to 4 KB, both inside the 16 KB D$
    for (unsigned i = 0; i < 8192; i++) big[i] = (uint8_t)i;
    t = now_us(); for (n = 0; n < 4000; n++) copy64(big + 4096, big, 4096);
    speed("copy 4 KB, cache-resident (8 B words)", 4000ull * 4096, now_us() - t);
    t = now_us(); for (n = 0; n < 1000; n++) memcpy(big + 4096, big, 4096);
    speed("copy 4 KB, cache-resident (bytes)", 1000ull * 4096, now_us() - t);
    // DRAM: 2 MB to 2 MB
    t = now_us(); for (n = 0; n < 8; n++) copy64(big + (2u << 20), big, 2u << 20);
    speed("copy 2 MB, DRAM (8 B words)", 8ull << 21, now_us() - t);
    // checksum-like read
    t = now_us(); for (n = 0; n < 4000; n++) sink += sum32(big, 4096);
    speed("sum32 4 KB, cache-resident", 4000ull * 4096, now_us() - t);
    t = now_us(); for (n = 0; n < 8; n++) sink += sum32(big, 4u << 20);
    speed("sum32 4 MB, DRAM", 8ull << 22, now_us() - t);
    // system call round trip
    t = now_us(); for (n = 0; n < 20000; n++) sc6(SYS_getppid, 0, 0, 0, 0, 0, 0);
    uint64_t us = now_us() - t;
    label("syscall (getppid) round trip");
    printf("%6llu cycles per call\n", (unsigned long long)(us * 50u / 20000u));
    return (int)(sink & 0);
}

static int do_recv(unsigned port) {
    int one = 1;
    int ls = (int)chk(sc6(SYS_socket, AF_INET, SOCK_STREAM, 0, 0, 0, 0));
    if (ls < 0) { printf("socket: errno %d\n", errno); return 1; }
    sc6(SYS_setsockopt, ls, SOL_SOCKET, SO_REUSEADDR, (long)&one, sizeof one, 0);
    struct sockaddr_in4 sa = { AF_INET, be16(port), {0, 0, 0, 0}, {0} };
    if (chk(sc6(SYS_bind, ls, (long)&sa, sizeof sa, 0, 0, 0)) < 0) { printf("bind: errno %d\n", errno); return 1; }
    if (chk(sc6(SYS_listen, ls, 1, 0, 0, 0, 0)) < 0) { printf("listen: errno %d\n", errno); return 1; }
    printf("c2perf: listening on port %u\n", port);
    int fd = (int)chk(sc6(SYS_accept, ls, 0, 0, 0, 0, 0));
    if (fd < 0) { printf("accept: errno %d\n", errno); return 1; }

    uint64_t t0 = 0, tl = 0, total = 0, last = 0;
    int sec = 0;
    char r[24];
    for (;;) {
        long n = sc6(SYS_read, fd, (long)buf, sizeof buf, 0, 0, 0);
        if (n <= 0) break;
        uint64_t t = now_us();
        if (!t0) t0 = tl = t;                        // clock starts at the first data
        total += (uint64_t)n;
        if (t - tl >= 1000000u) {
            rate(total - last, t - tl, r);
            printf("%3d  %8s Mb/s\n", ++sec, r);
            last = total; tl = t;
        }
    }
    uint64_t dt = now_us() - t0;
    rate(total, dt, r);
    printf("received %llu bytes in %llu ms: %s Mb/s\n", (unsigned long long)total,
           (unsigned long long)(dt / 1000), r);
    sc6(SYS_close, fd, 0, 0, 0, 0, 0);
    sc6(SYS_close, ls, 0, 0, 0, 0, 0);
    return 0;
}

static int do_send(const char *ip, unsigned port, int secs, unsigned blk) {
    struct sockaddr_in4 sa = { AF_INET, be16(port), {0}, {0} };
    if (parse_ip(ip, sa.addr)) { printf("bad IP %s\n", ip); return 1; }
    if (blk == 0 || blk > sizeof buf) blk = sizeof buf;
    int fd = (int)chk(sc6(SYS_socket, AF_INET, SOCK_STREAM, 0, 0, 0, 0));
    if (fd < 0) { printf("socket: errno %d\n", errno); return 1; }
    if (chk(sc6(SYS_connect, fd, (long)&sa, sizeof sa, 0, 0, 0)) < 0) {
        printf("connect %s:%u: errno %d\n", ip, port, errno); return 1;
    }
    printf("c2perf: sending to %s:%u for %d s, %u-byte writes\n", ip, port, secs, blk);
    uint64_t t0 = now_us(), tl = t0, tend = t0 + (uint64_t)secs * 1000000u, total = 0, last = 0;
    int sec = 0;
    char r[24];
    for (;;) {
        long n = sc6(SYS_write, fd, (long)buf, blk, 0, 0, 0);
        if (n <= 0) { printf("write: %ld\n", n); break; }
        total += (uint64_t)n;
        uint64_t t = now_us();
        if (t - tl >= 1000000u) {
            rate(total - last, t - tl, r);
            printf("%3d  %8s Mb/s\n", ++sec, r);
            last = total; tl = t;
        }
        if (t >= tend) break;
    }
    sc6(SYS_shutdown, fd, 1 /*SHUT_WR*/, 0, 0, 0, 0);
    while (sc6(SYS_read, fd, (long)buf, sizeof buf, 0, 0, 0) > 0) {}   // wait for the peer to close
    uint64_t dt = now_us() - t0;
    rate(total, dt, r);
    printf("sent %llu bytes in %llu ms: %s Mb/s\n", (unsigned long long)total,
           (unsigned long long)(dt / 1000), r);
    sc6(SYS_close, fd, 0, 0, 0, 0, 0);
    return 0;
}

int main(int argc, char **argv) {
    if (argc >= 2 && !strcmp(argv[1], "-m"))
        return do_mem();
    if (argc >= 2 && !strcmp(argv[1], "-s"))
        return do_recv(argc > 2 ? (unsigned)atoi(argv[2]) : 5001);
    if (argc >= 3 && !strcmp(argv[1], "-c"))
        return do_send(argv[2], argc > 3 ? (unsigned)atoi(argv[3]) : 5001,
                       argc > 4 ? atoi(argv[4]) : 10, argc > 5 ? (unsigned)atoi(argv[5]) : 65536);
    printf("usage: c2perf -s [port]   |   c2perf -c <ip> [port] [secs] [block]   |   c2perf -m\n");
    return 2;
}
