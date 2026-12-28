/* apb_spi_irq_glitch -- BL-06 (docs/apb4_native/BUG_FIX_PLAN.md §4).
 * simple_spi computed inta_o <= spif & spie. An SPCR write that sets SPIE while clearing SPE,
 * with SPIF = 1, made inta_o high for one clock (SPIF clears one clock after SPE drops). The
 * PLIC gateway latches any pulse, so the PLIC showed the SPI pending with nothing in SPSR.
 * Per SPI: one byte with SPIE = 0 until SPIF = 1; check PLIC pending is clear; write
 * SPCR = SPIE | MSTR (SPE = 0); wait; the SPI's pending bit must stay 0.
 *   SPI-flash 0x20000200 = PLIC source 5, SPI2 0x20000280 = PLIC source 4.
 * gp = 1 pass; 2/3 SPI-flash (SPIF timeout / glitch latched); 4/5 the same for SPI2;
 *      6 pending set before the SPCR write.
 */
    .option norvc
#define PLIC_PEND 0x21001000
#define S_SPCR 0x00
#define S_SPSR 0x04
#define S_SPDR 0x08
#define S_SPER 0x0C

    .section .text
    .globl _start
_start:
    li      gp, 0
    li      s1, PLIC_PEND

    li      a0, 0x20000200
    li      a1, 1 << 5
    li      a2, 2
    jal     ra, one
    li      a0, 0x20000280
    li      a1, 1 << 4
    li      a2, 4
    jal     ra, one
    li      gp, 1
    ecall

/* a0 = SPI base, a1 = PLIC pending bit, a2 = first error code */
one:
    sw      zero, S_SPER(a0)            # icnt = 0: SPIF after every byte, fastest divider
    li      t0, 0x50                    # SPE | MSTR, SPIE = 0, divider /2
    sw      t0, S_SPCR(a0)
    li      t0, 0xFF
    sw      t0, S_SPDR(a0)
    li      t2, 100000
1:  addi    t2, t2, -1
    beqz    t2, err0
    lwu     t1, S_SPSR(a0)
    andi    t1, t1, 0x80
    beqz    t1, 1b                      # SPIF = 1
    lwu     t1, S_SPDR(a0)              # drop the received byte
    li      t0, 200
2:  addi    t0, t0, -1
    bnez    t0, 2b
    lwu     t1, 0(s1)
    and     t1, t1, a1
    bnez    t1, err_pre
    li      t0, 0x90                    # SPIE | MSTR, SPE = 0
    sw      t0, S_SPCR(a0)
    li      t0, 200
3:  addi    t0, t0, -1
    bnez    t0, 3b
    lwu     t1, 0(s1)
    and     t1, t1, a1
    bnez    t1, err1
    sw      zero, S_SPCR(a0)
    ret
err0:
    mv      gp, a2
    ecall
err1:
    addi    gp, a2, 1
    ecall
err_pre:
    li      gp, 6
    ecall
