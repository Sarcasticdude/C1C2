/* c1p11_linux.c - the Linux end of the CX_C1C2 transport of p11_client.c. */
#include <fcntl.h>
#include <stdint.h>
#include <sys/mman.h>
#include <unistd.h>
#include "c1p11.h"

#define MBX_PHYS     0x20006000ul
#define SHARED_PHYS  0x85000000ul
#define SHARED_MAP   0x8000ul            /* p11_client.c uses the first five pages (BNC_RX + BNC_MAX) */

extern volatile uint32_t *cx_mbx_regs;
extern volatile uint8_t  *cx_mbx_shared;
extern uint32_t           cx_mbx_shared_phys;

static int fd = -1;

int c1p11_open(void)
{
    if (cx_mbx_regs) return 0;
    fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) return -1;
    void *m = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, MBX_PHYS);
    void *s = mmap(NULL, SHARED_MAP, PROT_READ | PROT_WRITE, MAP_SHARED, fd, SHARED_PHYS);
    if (m == MAP_FAILED || s == MAP_FAILED) {
        if (m != MAP_FAILED) munmap(m, 4096);
        if (s != MAP_FAILED) munmap(s, SHARED_MAP);
        close(fd); fd = -1;
        return -1;
    }
    cx_mbx_shared = s;
    cx_mbx_shared_phys = (uint32_t)SHARED_PHYS;
    cx_mbx_regs = m;
    return 0;
}

void c1p11_close(void)
{
    if (!cx_mbx_regs) return;
    munmap((void *)cx_mbx_regs, 4096);
    munmap((void *)cx_mbx_shared, SHARED_MAP);
    close(fd);
    cx_mbx_regs = 0; cx_mbx_shared = 0; fd = -1;
}
