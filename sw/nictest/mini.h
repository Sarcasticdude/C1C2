// mini.h -- just enough of a C runtime for nictest, with no libc: raw Linux syscalls, a small
// printf (%d %u %x %s %c with 0/width and l/ll), string helpers. Lets nictest link with a
// toolchain whose only glibc is lp64d (C2 is rv64imac/lp64: no FPU), and keeps it ~20 KB.
//   riscv64:  gcc -march=rv64imac_zicsr_zifencei -mabi=lp64 -O2 -static -nostdlib -ffreestanding
//             -fno-builtin -fno-tree-loop-distribute-patterns -mno-relax -o nictest nictest.c
#pragma once
typedef unsigned char      uint8_t;
typedef unsigned short     uint16_t;
typedef unsigned int       uint32_t;
typedef unsigned long long uint64_t;
typedef long               ssize_t;
typedef unsigned long      size_t;
typedef __builtin_va_list  va_list;
#define va_start(a, b) __builtin_va_start(a, b)
#define va_arg(a, t)   __builtin_va_arg(a, t)
#define va_end(a)      __builtin_va_end(a)
#define NULL ((void *)0)

#if defined(__riscv)
enum { SYS_openat = 56, SYS_write = 64, SYS_exit = 93, SYS_nanosleep = 101,
       SYS_clock_gettime = 113, SYS_mmap = 222 };
static long sc6(long n, long a, long b, long c, long d, long e, long f) {
    register long a0 __asm__("a0") = a, a1 __asm__("a1") = b, a2 __asm__("a2") = c;
    register long a3 __asm__("a3") = d, a4 __asm__("a4") = e, a5 __asm__("a5") = f;
    register long a7 __asm__("a7") = n;
    __asm__ volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a3), "r"(a4), "r"(a5), "r"(a7) : "memory");
    return a0;
}
__asm__(".text\n.global _start\n_start:\n  mv a0, sp\n  andi sp, sp, -16\n  call cstart\n");
#elif defined(__x86_64__)          /* host build, only to check the code compiles and links */
enum { SYS_openat = 257, SYS_write = 1, SYS_exit = 60, SYS_nanosleep = 35,
       SYS_clock_gettime = 228, SYS_mmap = 9 };
static long sc6(long n, long a, long b, long c, long d, long e, long f) {
    long r;
    register long r10 __asm__("r10") = d, r8 __asm__("r8") = e, r9 __asm__("r9") = f;
    __asm__ volatile("syscall" : "=a"(r) : "a"(n), "D"(a), "S"(b), "d"(c), "r"(r10), "r"(r8), "r"(r9)
                     : "rcx", "r11", "memory");
    return r;
}
__asm__(".text\n.global _start\n_start:\n  mov %rsp, %rdi\n  and $-16, %rsp\n  call cstart\n");
#else
#error "mini.h: riscv64 or x86_64 only"
#endif

#define O_RDWR   2
#define O_SYNC   04010000
#define PROT_READ  1
#define PROT_WRITE 2
#define MAP_SHARED 1
#define MAP_FAILED ((void *)-1)
#define AT_FDCWD (-100)

static int errno;
static long chk(long r) { if (r < 0 && r > -4096) { errno = (int)-r; return -1; } return r; }
static int   open(const char *p, int fl)  { return (int)chk(sc6(SYS_openat, AT_FDCWD, (long)p, fl, 0, 0, 0)); }
static void *mmap(void *a, size_t l, int pr, int fl, int fd, long off) {
    long r = sc6(SYS_mmap, (long)a, (long)l, pr, fl, fd, off);
    if (r < 0 && r > -4096) { errno = (int)-r; return MAP_FAILED; }
    return (void *)r;
}
static void exit_(int c) { sc6(SYS_exit, c, 0, 0, 0, 0, 0); for (;;) {} }
struct ts { long s, ns; };
static void usleep(unsigned us) { struct ts t = { us / 1000000, (long)(us % 1000000) * 1000 }; sc6(SYS_nanosleep, (long)&t, 0, 0, 0, 0, 0); }
static uint64_t now_us(void) { struct ts t; sc6(SYS_clock_gettime, 1 /*MONOTONIC*/, (long)&t, 0, 0, 0, 0);
                               return (uint64_t)t.s * 1000000u + (uint64_t)t.ns / 1000u; }

void *memcpy(void *d, const void *s, size_t n) { uint8_t *a = d; const uint8_t *b = s; while (n--) *a++ = *b++; return d; }
void *memset(void *d, int c, size_t n) { uint8_t *a = d; while (n--) *a++ = (uint8_t)c; return d; }
int   memcmp(const void *x, const void *y, size_t n) {
    const uint8_t *a = x, *b = y;
    for (; n; n--, a++, b++)
        if (*a != *b) return *a - *b;
    return 0;
}
static size_t strlen(const char *s) { size_t n = 0; while (s[n]) n++; return n; }
static int strcmp(const char *a, const char *b) { while (*a && *a == *b) a++, b++; return (uint8_t)*a - (uint8_t)*b; }
static int atoi(const char *s) { int v = 0; while (*s >= '0' && *s <= '9') v = v * 10 + (*s++ - '0'); return v; }

// ---- printf
static char  obuf[512];
static int   olen;
static void  oflush(void) { if (olen) sc6(SYS_write, 1, (long)obuf, olen, 0, 0, 0); olen = 0; }
static void  oput(char c) { if (olen == (int)sizeof obuf) oflush(); obuf[olen++] = c; }
static void  onum(uint64_t v, int base, int width, char pad, int neg) {
    char t[24]; int n = 0;
    do { t[n++] = "0123456789abcdef"[v % base]; v /= base; } while (v);
    if (neg) t[n++] = '-';
    while (n < width) t[n++] = pad;
    while (n) oput(t[--n]);
}
static int printf(const char *f, ...) {
    va_list ap; va_start(ap, f);
    for (; *f; f++) {
        if (*f != '%') { oput(*f); continue; }
        f++;
        char pad = ' '; int width = 0, lng = 0;
        if (*f == '0') { pad = '0'; f++; }
        while (*f >= '0' && *f <= '9') width = width * 10 + (*f++ - '0');
        while (*f == 'l') { lng++; f++; }
        switch (*f) {
        case 'd': { long long v = lng ? va_arg(ap, long long) : va_arg(ap, int);
                    onum(v < 0 ? -(uint64_t)v : (uint64_t)v, 10, width, pad, v < 0); break; }
        case 'u': onum(lng ? va_arg(ap, unsigned long long) : va_arg(ap, unsigned), 10, width, pad, 0); break;
        case 'x': onum(lng ? va_arg(ap, unsigned long long) : va_arg(ap, unsigned), 16, width, pad, 0); break;
        case 's': {
            const char *s = va_arg(ap, const char *);
            int l = (int)strlen(s);
            while (l++ < width) oput(' ');
            while (*s) oput(*s++);
            break;
        }
        case 'c': oput((char)va_arg(ap, int)); break;
        case '%': oput('%'); break;
        default:  oput('%'); oput(*f); break;
        }
    }
    va_end(ap);
    oflush();
    return 0;
}
#define fprintf(stream, ...) printf(__VA_ARGS__)

int main(int argc, char **argv);
void cstart(long *sp) { exit_(main((int)sp[0], (char **)(sp + 1))); }
