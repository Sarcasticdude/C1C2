/* winbench - cost of the application core's accesses to the shared window (0x8500_0000, the
 * DDR range both zones see and this core does not cache), for one 4 KB record each way.
 * Needs root (/dev/mem). */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <fcntl.h>
#include <time.h>
#include <sys/mman.h>

static uint64_t us(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (uint64_t)t.tv_sec * 1000000u + t.tv_nsec / 1000u; }
static uint8_t loc[4096];

int main(void)
{
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("/dev/mem"); return 2; }
    volatile uint8_t *w = mmap(NULL, 0x8000, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0x85000000ul);
    if (w == MAP_FAILED) { perror("mmap"); return 2; }
    w += 0x6000;                                   /* clear of the client's buffers */
    const int R = 50;
    uint64_t t, a32w, a32r, a64w, a64r, mc;
    for (int i = 0; i < 4096; i++) loc[i] = (uint8_t)(i * 5 + 3);
    t = us(); for (int r = 0; r < R; r++) for (int i = 0; i < 4096; i += 4) { uint32_t v; memcpy(&v, loc + i, 4); *(volatile uint32_t *)(w + i) = v; } a32w = us() - t;
    t = us(); for (int r = 0; r < R; r++) for (int i = 0; i < 4096; i += 4) { uint32_t v = *(volatile uint32_t *)(w + i); memcpy(loc + i, &v, 4); } a32r = us() - t;
    t = us(); for (int r = 0; r < R; r++) for (int i = 0; i < 4096; i += 8) { uint64_t v; memcpy(&v, loc + i, 8); *(volatile uint64_t *)(w + i) = v; } a64w = us() - t;
    t = us(); for (int r = 0; r < R; r++) for (int i = 0; i < 4096; i += 8) { uint64_t v = *(volatile uint64_t *)(w + i); memcpy(loc + i, &v, 8); } a64r = us() - t;
    /* ordinary memory, through a pointer the compiler cannot see through; second figure with
     * both buffers at odd addresses */
    static uint8_t l2[4096 + 8], l3[4096 + 8];
    void *(*volatile cp)(void *, const void *, size_t) = memcpy;
    unsigned sum = 0;
    uint64_t mu;
    memset(l3, 0x5a, sizeof l3);
    t = us(); for (int r = 0; r < R * 20; r++) { cp(l2, loc, 4096); sum += l2[r & 4095]; } mc = us() - t;
    t = us(); for (int r = 0; r < R * 20; r++) { cp(l2 + 1, l3 + 3, 4096); sum += l2[1 + (r & 4095)]; } mu = us() - t;
    printf("4 KB to the window:   32-bit %llu us, 64-bit %llu us\n", (unsigned long long)(a32w / R), (unsigned long long)(a64w / R));
    printf("4 KB from the window: 32-bit %llu us, 64-bit %llu us\n", (unsigned long long)(a32r / R), (unsigned long long)(a64r / R));
    printf("4 KB in ordinary memory (memcpy): %llu us aligned, %llu us unaligned (sum %u)\n",
           (unsigned long long)(mc / (R * 20)), (unsigned long long)(mu / (R * 20)), sum);
    /* what a data-cache miss costs: one access per 32-byte line over 1 MB (the cache is 16 KB),
     * reading (clean lines are replaced) and then writing (every miss also writes a line back) */
    static uint8_t big[1 << 20];
    memset(big, 1, sizeof big);
    volatile uint8_t *b = big;
    unsigned acc = 0;
    uint64_t tr, tw, tp;
    t = us(); for (int r = 0; r < 4; r++) for (unsigned i = 0; i < sizeof big; i += 32) acc += b[i]; tr = us() - t;
    t = us(); for (int r = 0; r < 4; r++) for (unsigned i = 0; i < sizeof big; i += 32) b[i] = (uint8_t)r; tw = us() - t;
    t = us(); for (int r = 0; r < 4; r++) for (unsigned i = 0; i < sizeof big; i += 4096) acc += b[i]; tp = us() - t;
    unsigned lines = 4 * (sizeof big / 32);
    printf("data cache miss: read %llu ns a line, write %llu ns a line (20 ns = 1 cycle); one access a page %llu ns (%u)\n",
           (unsigned long long)(tr * 1000 / lines), (unsigned long long)(tw * 1000 / lines),
           (unsigned long long)(tp * 1000 / (4 * (sizeof big / 4096))), acc);
    return 0;
}
