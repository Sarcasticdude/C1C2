/* T11 apb_irq -- every APB peripheral raises its interrupt and the PLIC claim/complete
 * path works end to end after the bus change. Needs TB stimulus:
 *   +i2c_pullup +gpio_toggle_bit=20
 * For each source: priority 1, enable only it on context 0 (M), threshold 0; make the
 * peripheral raise its irq; wait for mip.MEIP; claim must return the source id; clear
 * the peripheral; complete; MEIP must drop. Interrupts stay globally disabled (polling).
 * gp = 0x10*src + step on failure. */
#include "apb_common.h"

#define WAIT_MEIP(set, step)                \
    li      t5, 200000;                     \
1:  addi    t5, t5, -1;                     \
    beqz    t5, 2f;                         \
    csrr    t6, mip;                        \
    srli    t6, t6, 11;                     \
    andi    t6, t6, 1;                      \
    li      t4, set;                        \
    bne     t6, t4, 1b;                     \
    j       3f;                             \
2:  slli    gp, s1, 4;                      \
    addi    gp, gp, step;                   \
    ecall;                                  \
3:

TEST_START
    li      t0, PLIC_THR0
    sw      zero, 0(t0)
    /* ---------------- PTC ---------------- */
    li      s1, SRC_PTC
    jal     ra, plic_arm
    li      s0, PTC
    sw      zero, P_CTRL(s0)
    sw      zero, P_CNTR(s0)
    li      t0, 40
    sw      t0, P_LRC(s0)
    li      t0, 0x21                # EN | INTE
    sw      t0, P_CTRL(s0)
    WAIT_MEIP(1, 1)
    jal     ra, plic_claim
    sw      zero, P_CTRL(s0)        # clears INT
    jal     ra, plic_done
    /* ---------------- I2C ---------------- */
    li      s1, SRC_I2C
    jal     ra, plic_arm
    li      s0, I2C
    li      t0, 4
    sw      t0, I_PRERLO(s0)
    sw      zero, I_PRERHI(s0)
    li      t0, 0xC0                # EN | IEN
    sw      t0, I_CTR(s0)
    li      t0, 0xA0
    sw      t0, I_TXR(s0)
    li      t0, 0x90                # STA | WR
    sw      t0, I_CR(s0)
    WAIT_MEIP(1, 1)
    jal     ra, plic_claim
    li      t0, 0x41                # STO | IACK; the STOP sets IF again when it is done
    sw      t0, I_CR(s0)
    li      t5, 100000
4:  addi    t5, t5, -1
    beqz    t5, i2c_stuck
    lwu     t0, I_SR(s0)
    andi    t0, t0, 0x02            # TIP
    bnez    t0, 4b
    li      t0, 0x80                # EN, IEN off
    sw      t0, I_CTR(s0)
    li      t0, 0x01                # IACK
    sw      t0, I_CR(s0)
    jal     ra, plic_done
    sw      zero, I_CTR(s0)
    /* ---------------- GPIO (pin 20 toggled by the TB) ---------------- */
    li      s1, SRC_GPIO
    jal     ra, plic_arm
    li      s0, GPIO
    li      t0, -1
    sw      t0, G_IS(s0)            # clear stale status
    li      t0, (1 << 20)
    sw      t0, G_IE(s0)
    WAIT_MEIP(1, 1)
    jal     ra, plic_claim
    sw      zero, G_IE(s0)
    li      t0, -1
    sw      t0, G_IS(s0)
    jal     ra, plic_done
    /* ---------------- SPI-flash and SPI2 ---------------- */
    li      s1, SRC_SPIF
    li      s0, SPIF
    jal     ra, spi_irq
    li      s1, SRC_SPI2
    li      s0, SPI2
    jal     ra, spi_irq
    /* ---------------- UART1 and UART2 (loopback, RX data available) ---------------- */
    li      s1, SRC_UART1
    li      s0, UART1
    jal     ra, uart_irq
    li      s1, SRC_UART2
    li      s0, UART2
    jal     ra, uart_irq
    PASS
i2c_stuck: FAIL(0x2E)

/* simple_spi at s0, source s1: SPIE|SPE, send one byte, SPIF raises inta */
spi_irq:
    mv      s7, ra
    jal     ra, plic_arm
    sw      zero, S_SPER(s0)
    li      t0, 0xC0
    sw      t0, S_SPSR(s0)
    li      t0, 0xD0                # SPIE | SPE | MSTR
    sw      t0, S_SPCR(s0)
    li      t0, 0x5A
    sw      t0, S_SPDR(s0)
    WAIT_MEIP(1, 1)
    jal     ra, plic_claim
    lwu     t0, S_SPDR(s0)          # pop the RX byte
    li      t0, 0x80
    sw      t0, S_SPSR(s0)          # clear SPIF
    sw      zero, S_SPCR(s0)
    jal     ra, plic_done
    mv      ra, s7
    ret

/* 16550 at s0, source s1: loopback, IER.RDA, send one byte */
uart_irq:
    mv      s7, ra
    jal     ra, plic_arm
    li      t0, 0x83
    sw      t0, U_LCR(s0)
    li      t0, 1
    sw      t0, U_DLL(s0)
    sw      zero, U_DLM(s0)
    li      t0, 0x03
    sw      t0, U_LCR(s0)
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    li      t0, 0x10
    sw      t0, U_MCR(s0)
    li      t0, 3000                # RX pin may idle low (UART2): let a partial frame end
7:  addi    t0, t0, -1
    bnez    t0, 7b
    li      t0, 0x07
    sw      t0, U_FCR(s0)           # reset RX FIFO
    li      t0, 0x01
    sw      t0, U_IER(s0)
    li      t0, 0x6B
    sw      t0, U_THR(s0)
    WAIT_MEIP(1, 1)
    jal     ra, plic_claim
    lwu     t0, U_RBR(s0)
    andi    t0, t0, 0xFF            # RBR is 8 bits
    li      t1, 0x6B
    beq     t0, t1, 5f
    slli    gp, s1, 4
    addi    gp, gp, 5
    ecall
5:  sw      zero, U_IER(s0)
    sw      zero, U_MCR(s0)
    jal     ra, plic_done
    mv      ra, s7
    ret

/* priority[s1] = 1, enable only s1 on context 0 */
plic_arm:
    slli    t0, s1, 2
    li      t1, PLIC
    add     t0, t0, t1
    li      t1, 1
    sw      t1, 0(t0)
    li      t1, 1
    sll     t1, t1, s1
    li      t0, PLIC_EN0
    sw      t1, 0(t0)
    ret
/* claim must return s1 */
plic_claim:
    li      t0, PLIC_CLAIM0
    lwu     t1, 0(t0)
    beq     t1, s1, 6f
    slli    gp, s1, 4
    addi    gp, gp, 2
    ecall
6:  ret
/* complete s1, then MEIP must drop; disable the source */
plic_done:
    mv      s6, ra
    li      t0, PLIC_CLAIM0
    sw      s1, 0(t0)
    WAIT_MEIP(0, 3)
    li      t0, PLIC_EN0
    sw      zero, 0(t0)
    mv      ra, s6
    ret
