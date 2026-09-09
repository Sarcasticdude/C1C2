# perif_spi_tx_test.S — minimal SPI2 byte transmit.
#
# IMPORTANT register-stride note: same as UART — simple_spi adr_i is wired
# from wb_m2s_spi_flash_adr[4:2] (soc_top.sv:1317). Registers are 4-byte
# spaced: SPCR=0x00, SPSR=0x04, Data=0x08, SPER=0x0C, SS=0x10.
#
# Sequence:
#   1) Slowest prescaler: SPER=0x03, SPCR=0x03 (SPE=0, SPR=11) so SCK is
#      slow and the TB monitor catches every edge.
#   2) Drive slave-select 0x01 (assert SS[0] low when transfer starts).
#   3) Enable SPI: SPCR = 0x43 (SPE=1, SPR=11).
#   4) Push test byte 0xA5 into Data FIFO.
#   5) Poll SPSR.SPIF (bit 7) until transfer complete.
#   6) Drain RX FIFO once.
#   7) Slack, gp=1, ecall.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s0, 0x20000280          # SPI2 base

    # ---- 1) SPER = 0 (fast prescaler — espr LUT entry 0 → /2 divider).
    li      t0, 0x00
    sw      t0, 0xC(s0)             # SPER

    # ---- 2) slave-select 0x01
    li      t0, 0x01
    sw      t0, 0x10(s0)            # SS reg

    # ---- 3) enable SPI in a single write: SPE=1, master, SPR=0
    li      t0, 0x40
    sw      t0, 0x0(s0)             # SPCR

    # ---- 4) push the test byte 0xA5 into TX FIFO
    li      t0, 0xA5
    sw      t0, 0x8(s0)             # Data FIFO

    # ---- 5) poll SPSR.SPIF
poll_spif:
    lwu     t0, 0x4(s0)
    andi    t0, t0, 0x80
    beqz    t0, poll_spif

    # ---- 6) drain RX
    lwu     t0, 0x8(s0)

    # Slack so the monitor catches SCK fall + SS deassert.
    li      t0, 200
slack:
    addi    t0, t0, -1
    bnez    t0, slack

    li      gp, 1                   # PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
