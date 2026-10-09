/* sb_uart.inc -- shared code for the sb_u* UART scoreboard tests.
 * The including .S defines: UBASE (UART1/UART2 base), ULCR, UDL.
 * Register use follows the UART16550 core spec rev 0.6:
 *   §5.1 init: LCR.DLAB=1, DL MSB then LSB (§4.9: "write the MSB first and the LSB last"),
 *        LCR.DLAB=0, FCR, IER
 *   §4.7 LSR: bit0 DR, bit1 OE, bit2 PE, bit3 FE, bit4 BI, bit5 TX FIFO empty, bit6 TEMT
 */
/* UMASK (word-length mask) is defined by each test body, before its first use */

/* uart_init: s0 = base. FIFOs cleared, trigger level 1, interrupts off, no loopback. */
uart_init:
    li      t0, 0x80 | ULCR
    sw      t0, U_LCR(s0)
    li      t0, (UDL >> 8) & 0xFF
    sw      t0, U_DLM(s0)
    li      t0, UDL & 0xFF
    sw      t0, U_DLL(s0)
    li      t0, ULCR
    sw      t0, U_LCR(s0)
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    sw      zero, U_IER(s0)
    sw      zero, U_MCR(s0)
    ret

/* wait_lsr_set: wait until (LSR & a1) != 0, bounded; returns LSR in a0; FAIL(0x50) on timeout */
wait_lsr_set:
    li      t6, 400000
1:  lwu     a0, U_LSR(s0)
    and     t5, a0, a1
    bnez    t5, 2f
    addi    t6, t6, -1
    bnez    t6, 1b
    FAIL(0x50)
2:  ret

/* go: tell the TB RX driver to send the next chunk (write 0xA5 to SCR) */
sb_go:
    li      t0, 0xA5
    sw      t0, U_SCR(s0)
    ret

/* delay: a0 iterations */
delay:
1:  addi    a0, a0, -1
    bnez    a0, 1b
    ret
