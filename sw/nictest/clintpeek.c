// clintpeek.c -- read the C2 CLINT while Linux runs: is mtimecmp what Linux asked for?
//
//   clintpeek [n] [gap_us]      n samples (default 20), gap_us apart (default 1000)
//
// CLINT at 0x20010000 (clint_wb.sv): MTIMECMP +0x4000/+0x4004, MTIME +0xBFF8/+0xBFFC.
// Linux arms the next tick every 4 ms (HZ=250) = 66,667 ticks at 16.67 MHz, so a healthy
// system shows cmp - mtime between 0 and ~67k, and cmp changing every 4 ms.
// Read-only. If it dies with SIGSEGV/SIGBUS, OpenSBI's PMP denies S/U access to the CLINT.
// Build: same line as nictest (see mini.h), output clintpeek.
#include "mini.h"

#define CLINT_PHYS 0x20010000UL

static inline uint64_t rdtime(void) { uint64_t t; __asm__ volatile ("rdtime %0" : "=r"(t)); return t; }

int main(int argc, char **argv) {
    int n = argc > 1 ? atoi(argv[1]) : 20;
    int gap = argc > 2 ? atoi(argv[2]) : 1000;
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { printf("open /dev/mem: errno %d\n", errno); return 1; }
    volatile uint8_t *c = mmap(0, 0x10000, PROT_READ | PROT_WRITE, MAP_SHARED, fd, CLINT_PHYS);
    if (c == MAP_FAILED) { printf("mmap 0x%x: errno %d\n", (unsigned)CLINT_PHYS, errno); return 1; }

    printf("  #  mtime(64)          mtimecmp(64)       cmp_lo32  cmp_hi32   cmp-mtime   rdtime-mtime\n");
    uint64_t lastcmp = 0; int changes = 0;
    for (int i = 0; i < n; i++) {
        uint64_t rt  = rdtime();
        uint64_t mt  = *(volatile uint64_t *)(c + 0xBFF8);
        uint64_t cmp = *(volatile uint64_t *)(c + 0x4000);
        uint32_t clo = *(volatile uint32_t *)(c + 0x4000);
        uint32_t chi = *(volatile uint32_t *)(c + 0x4004);
        uint32_t mhi = *(volatile uint32_t *)(c + 0xBFFC);
        if (i && cmp != lastcmp) changes++;
        lastcmp = cmp;
        printf("%3d  %016llx   %016llx   %08x  %08x  %10lld  %10lld%s\n", i,
               (unsigned long long)mt, (unsigned long long)cmp, clo, chi,
               (long long)(cmp - mt), (long long)(rt - mt),
               mhi != (uint32_t)(mt >> 32) ? "  (mtime_hi via +0xBFFC differs!)" : "");
        if (gap) usleep(gap);
    }
    printf("mtimecmp changed %d times in %d samples (%d us apart)\n", changes, n, gap);
    return 0;
}
