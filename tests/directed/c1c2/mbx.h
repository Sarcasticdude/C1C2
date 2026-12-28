/* The mailbox as the application core sees it, and the commands of the test
 * service the secure core runs (verif/secure/fw/tests/mbxsvc). */
#ifndef MBX_H
#define MBX_H
#include <stdint.h>

#define MBX_BASE   0x20006000ul      /* crossbar: mailbox registers, 32-bit accesses */
#define SHARED     0x85000000ul      /* shared window, 16 MB, uncached */
#define PLIC_BASE  0x21000000ul
#define MBX_IRQ    9                 /* PLIC source: response ready */

#define R32(a)     (*(volatile uint32_t *)(a))
#define R8(a)      (*(volatile uint8_t  *)(a))

enum { MBX_CSR_NS = 0x00, MBX_CMD = 0x04, MBX_PARAM_ADDR = 0x08, MBX_PARAM_LEN = 0x0C,
       MBX_TX_ADDR = 0x10, MBX_TX_LEN = 0x14, MBX_RX_ADDR = 0x18, MBX_RX_LEN = 0x1C,
       MBX_ARG0 = 0x20, MBX_ARG1 = 0x24, MBX_ARG2 = 0x28, MBX_CSR_S = 0x30,
       MBX_OUTPUT_LEN = 0x34, MBX_RV = 0x38, MBX_VIOL_CNT = 0x3C };
enum { CSR_NS_VALID = 1, CSR_NS_READY = 2, CSR_NS_ABORT = 4, CSR_NS_RESP_ACK = 8 };
enum { CMD_SEAL = 1, CMD_OPEN = 2, CMD_COPY = 3, CMD_PROBE = 6, CMD_END = 0xFF };

struct mbx_resp { uint32_t csr_s, rv, out, arg0, arg1, arg2; int irq_seen; };

static inline int plic_pending(int src) { return (R32(PLIC_BASE + 0x1000) >> src) & 1; }

/* one request; returns 0, or -1 if the mailbox was not idle or no answer came */
static int mbx_request(uint32_t cmd, uint32_t pa, uint32_t pl, uint32_t ta, uint32_t tl,
                       uint32_t ra, uint32_t rl, struct mbx_resp *r)
{
    if (R32(MBX_BASE + MBX_CSR_NS) != CSR_NS_READY) return -1;
    R32(MBX_BASE + MBX_CMD) = cmd;
    R32(MBX_BASE + MBX_PARAM_ADDR) = pa; R32(MBX_BASE + MBX_PARAM_LEN) = pl;
    R32(MBX_BASE + MBX_TX_ADDR) = ta;    R32(MBX_BASE + MBX_TX_LEN) = tl;
    R32(MBX_BASE + MBX_RX_ADDR) = ra;    R32(MBX_BASE + MBX_RX_LEN) = rl;
    R32(MBX_BASE + MBX_CSR_NS) = CSR_NS_VALID;
    uint32_t n = 0;
    while ((r->csr_s = R32(MBX_BASE + MBX_CSR_S)) == 0)
        if (++n > 2000000u) return -1;
    r->irq_seen = plic_pending(MBX_IRQ);
    r->rv   = R32(MBX_BASE + MBX_RV);   r->out  = R32(MBX_BASE + MBX_OUTPUT_LEN);
    r->arg0 = R32(MBX_BASE + MBX_ARG0); r->arg1 = R32(MBX_BASE + MBX_ARG1);
    r->arg2 = R32(MBX_BASE + MBX_ARG2);
    R32(MBX_BASE + MBX_CSR_NS) = CSR_NS_RESP_ACK;
    return 0;
}
#endif
