/* Mailbox service for the test of the whole C1C2 block (verif/c1c2): the
 * secure core boots, ends the boot phase, then serves requests the
 * testbench makes as the application core would.
 *
 * Boot phase (before APP_LOCK): write a pattern into application DDR
 * outside the shared window and into a device register (the DMA's source
 * address, which only holds a value), read both back, send one character
 * to the application zone's UART and leave a value in its scratch register
 * (a byte-wide device: the low address bits matter), then set APP_LOCK and
 * C2_RELEASE.
 *
 * Then the service of svc.h, until the END command.
 * info: 0 requests served, 1 traps, 2 CTRL after boot, 3 last command */
#include "result.h"
#include "svc.h"

int main(void)
{
    res_init();

    /* ---- boot phase */
    for (uint32_t i = 0; i < 16; i++) W(0x80200000u + 4 * i) = 0xB0070000u + i;
    B(0x80200041u) = 0x5A;
    uint32_t bad = 0;
    for (uint32_t i = 0; i < 16; i++) bad += W(0x80200000u + 4 * i) != 0xB0070000u + i;
    check(1, bad == 0 && (W(0x80200040u) & 0x0000FF00u) == 0x00005A00u);
    W(DMA_SRC) = 0x015D5D5Du;
    check(2, W(DMA_SRC) == 0x015D5D5Du);
    B(DEV) = '!';
    B(DEV + 0x1Cu) = 0xC1;                  /* UART1 scratch register (16550 register 7) */
    check(5, (W(DEV + 0x1Cu) & 0xFFu) == 0xC1u);
    check(3, trap_count == 0);
    W(SYS) = 2u | 1u;                       /* APP_LOCK | C2_RELEASE */
    check(4, W(SYS) == 3u);
    res_info(2, W(SYS));

    /* ---- service */
    uint32_t served = mbx_serve(1);
    res_info(3, svc_last_cmd);
    res_info(0, served); res_info(1, trap_count);
    res_done();
    return 0;
}
