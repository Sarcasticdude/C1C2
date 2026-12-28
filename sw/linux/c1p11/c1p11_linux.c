/* c1p11_linux.c - the Linux end of the CX_C1C2 transport of p11_client.c.
 * Through the c1mbx driver (/dev/c1mbx) when it is loaded: requests sleep until the mailbox's
 * interrupt, and several programs can use the token. Otherwise through /dev/mem, polling,
 * one program at a time. */
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdlib.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <unistd.h>
#include "c1p11.h"
#include "../c1mbx_ko/c1mbx_ioctl.h"

#define MBX_PHYS     0x20006000ul
#define SHARED_PHYS  0x85000000ul
#define SHARED_MAP   0x8000ul            /* p11_client.c uses the first five pages (BNC_RX + BNC_MAX) */

extern volatile uint32_t *cx_mbx_regs;
extern volatile uint8_t  *cx_mbx_shared;
extern uint32_t           cx_mbx_shared_phys;
extern uint32_t         (*cx_mbx_xfer)(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                                       void *rx, uint32_t rxlen, void *rx2, uint32_t rx2len, uint32_t resp[5]);

static int fd = -1, drv = -1;
uint32_t c1p11_idle_wait_us;

/* one request through the driver */
static uint32_t drv_xfer(uint32_t cmd, const void *param, uint32_t plen, const void *tx, uint32_t txlen,
                         void *rx, uint32_t rxlen, void *rx2, uint32_t rx2len, uint32_t resp[5])
{
    struct c1mbx_call c = { .cmd = cmd, .plen = plen, .txlen = txlen, .rxlen = rxlen, .rx2len = rx2len,
                            .param = (uintptr_t)param, .tx = (uintptr_t)tx, .rx = (uintptr_t)rx, .rx2 = (uintptr_t)rx2 };
    if (!cx_mbx_idle) {
        if (ioctl(drv, C1MBX_CALL, &c)) {
            if (errno != EINTR) return 0xFFFFFFFFu;
            c.timeout_us = C1MBX_FOREVER;               /* a signal: the request is still ours to take */
            while (ioctl(drv, C1MBX_COLLECT, &c)) if (errno != EINTR) return 0xFFFFFFFFu;
        }
    } else {
        while (ioctl(drv, C1MBX_SUBMIT, &c)) if (errno != EINTR) return 0xFFFFFFFFu;
        for (;;) {
            cx_mbx_idle();
            c.timeout_us = c1p11_idle_wait_us;
            if (!ioctl(drv, C1MBX_COLLECT, &c)) break;
            if (errno != EAGAIN && errno != EINTR) return 0xFFFFFFFFu;
        }
    }
    resp[0] = c.rv; resp[1] = c.out_len; resp[2] = c.arg[0]; resp[3] = c.arg[1]; resp[4] = c.arg[2];
    return c.status;
}

int c1p11_fd(void) { return drv; }

int c1p11_open(void)
{
    if (cx_mbx_regs || drv >= 0) return 0;
    if (!getenv("C1P11_DEVMEM")) {
        drv = open("/dev/c1mbx", O_RDWR | O_CLOEXEC);
        if (drv >= 0) { cx_mbx_xfer = drv_xfer; return 0; }
    }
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
    if (drv >= 0) { close(drv); drv = -1; cx_mbx_xfer = 0; return; }
    if (!cx_mbx_regs) return;
    munmap((void *)cx_mbx_regs, 4096);
    munmap((void *)cx_mbx_shared, SHARED_MAP);
    close(fd);
    cx_mbx_regs = 0; cx_mbx_shared = 0; fd = -1;
}
