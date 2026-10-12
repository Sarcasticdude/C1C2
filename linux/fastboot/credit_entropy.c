/* credit_entropy: initialise the kernel RNG at boot, for a board with no hardware RNG where
 * udev otherwise blocks ~256 s waiting for "crng init done" (Linux credits interrupt entropy at
 * 1 bit/s). Mixes 64 FIXED bytes into the pool and credits 512 bits via RNDADDENTROPY.
 * NOT SECURE: every boot gets the same "random" state. Use only on a lab board.
 * Freestanding (no libc): openat + ioctl + exit as raw RISC-V syscalls.
 * Build: riscv64-unknown-linux-gnu-gcc -O2 -march=rv64imac -mabi=lp64 -static -nostdlib
 *        -ffreestanding -fno-stack-protector -e _start -o credit_entropy credit_entropy.c */
#define SYS_openat     56
#define SYS_ioctl      29
#define SYS_exit       93
#define AT_FDCWD      -100
#define O_WRONLY       1
#define RNDADDENTROPY  0x40085203   /* _IOW('R', 0x03, int[2]) */

static struct { int entropy_count; int buf_size; unsigned char buf[64]; } ent;

static long sys3(long n, long a, long b, long c)
{
    register long a7 __asm__("a7") = n;
    register long a0 __asm__("a0") = a;
    register long a1 __asm__("a1") = b;
    register long a2 __asm__("a2") = c;
    __asm__ volatile ("ecall" : "+r"(a0) : "r"(a7), "r"(a1), "r"(a2) : "memory");
    return a0;
}

void _start(void)
{
    for (int i = 0; i < 64; i++)
        ent.buf[i] = (unsigned char)(i * 151 + 29);
    ent.buf_size = 64;
    ent.entropy_count = 512;                       /* bits credited (= 64 bytes * 8) */
    long fd = sys3(SYS_openat, AT_FDCWD, (long)"/dev/urandom", O_WRONLY);
    long rc = (fd >= 0) ? sys3(SYS_ioctl, fd, RNDADDENTROPY, (long)&ent) : fd;
    sys3(SYS_exit, rc == 0 ? 0 : 1, 0, 0);
    for (;;) ;
}
