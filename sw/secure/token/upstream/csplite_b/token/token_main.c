/* token_main.c - the secure core of CSP-lite Phase B: start the token, then
 * serve mailbox requests forever (polled; the trap handler stays trivial, so
 * all crypto runs on the full main stack). */
#include "token.h"
#include "mbx_v2.h"

static inline volatile uint32_t *reg(uint32_t off) { return (volatile uint32_t *)(uintptr_t)(MBX_BASE + off); }

int main(void)
{
    token_init();
    for (;;) {
        uint32_t ns = *reg(MBX_CSR_NS);
        /* a request is ours when VALID (or ABORT) is set and no response is posted */
        if (!(ns & (MBX_NS_VALID | MBX_NS_ABORT)) || (*reg(MBX_CSR_S) & (MBX_S_DONE | MBX_S_ERROR)))
            continue;
        token_resp_t r;
        if (ns & MBX_NS_ABORT) {
            r.rv = 0x00000050u;                         /* CKR_FUNCTION_CANCELED: no work done */
            r.out_len = 0; r.arg[0] = r.arg[1] = r.arg[2] = 0;
        } else {
            token_req_t q = {
                *reg(MBX_CMD),
                (const volatile uint8_t *)(uintptr_t)*reg(MBX_PARAM_ADDR), *reg(MBX_PARAM_LEN),
                (const volatile uint8_t *)(uintptr_t)*reg(MBX_TX_ADDR), *reg(MBX_TX_LEN),
                (volatile uint8_t *)(uintptr_t)*reg(MBX_RX_ADDR), *reg(MBX_RX_LEN)
            };
            token_dispatch(&q, &r);
        }
        __asm__ volatile ("" ::: "memory");                /* outputs visible before DONE */
        *reg(MBX_OUTPUT_LEN) = r.out_len;
        *reg(MBX_RV) = r.rv;
        *reg(MBX_ARG0) = r.arg[0];
        *reg(MBX_ARG1) = r.arg[1];
        *reg(MBX_ARG2) = r.arg[2];
        *reg(MBX_CSR_S) = r.rv ? (MBX_S_DONE | MBX_S_ERROR) : MBX_S_DONE;
    }
}
