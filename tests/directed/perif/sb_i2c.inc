/* I1-I4: I2C master (i2c_master_top) against two TB slaves, I2C-Master core spec rev 0.8:
 *   PRER = clk/(5*SCL) - 1 (§3.2.1); CTR.EN (§3.2.2); TXR (§3.2.3); CR STA STO RD WR ACK IACK
 *   (§3.2.5); SR RxACK Busy AL TIP IF (§3.2.6).
 * I1  write pointer 0x10 + 16 bytes to the EEPROM model (0x50); pointer 2 + 4 bytes to the
 *     OpenCores model (0x10); every byte must be ACKed (SR.RxACK = 0)
 * I3  address 0x22 (nobody): NACK (SR.RxACK = 1); after STOP the bus is released (SR.Busy = 0)
 * I2  random read of both back (Sr between pointer and address, master NACKs the last byte)
 * I4  the scoreboard checks the SCL period: PRER = 4 -> 5 * (4 + 1) = 25 clocks
 * Built twice: sb_i2c (EEPROM model only: I1, I3, I2) and sb_i2c_ocref (OCREF=1, +i2c_ocref:
 * the OpenCores model alone on the bus: I1, I2). The scoreboard checks every byte both ways. */
#include "apb_common.h"
#include "sb_intent.h"
#define PRER 4
#ifndef OCREF
#define OCREF 0
#endif
    .macro EEDATA
    .byte 0x00, 0xFF, 0x55, 0xAA, 0x01, 0x80, 0x7E, 0x81, 0x3C, 0xC3, 0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC
    .endm
    .macro OCDATA
    .byte 0xDE, 0xAD, 0xBE, 0xEF
    .endm
    SB_BEGIN 2
    SB_STREAM 0, SB_I2C, SB_TX, 0, 0, 5 * (PRER + 1)
    SB_STREAM 1, SB_I2C, SB_RX, 0, 0, 5 * (PRER + 1)
    SB_DATA 0
#if OCREF
    .byte 0x20, 0x02
    OCDATA
    .byte 0x20, 0x02, 0x21
#else
    .byte 0xA0, 0x10
    EEDATA
    .byte 0x44
    .byte 0xA0, 0x10, 0xA1
#endif
    SB_DATA_END 0
    SB_DATA 1
#if OCREF
    OCDATA
#else
    EEDATA
#endif
    SB_DATA_END 1
    SB_END
    .data
ee: EEDATA
oc: OCDATA
    .text
TEST_START
    li      s0, I2C
    sw      zero, I_CTR(s0)
    li      t0, PRER
    sw      t0, I_PRERLO(s0)
    sw      zero, I_PRERHI(s0)
    li      t0, 0x80                         # EN
    sw      t0, I_CTR(s0)
#if !OCREF
    /* I1: EEPROM write */
    li      a0, 0xA0; li a1, 0x90; jal ra, wr_byte_ack      # STA|WR
    li      a0, 0x10; li a1, 0x10; jal ra, wr_byte_ack      # WR
    la      s1, ee
    li      s2, 16
1:  lbu     a0, 0(s1)
    li      a1, 0x10
    li      t0, 1
    bne     s2, t0, 2f
    li      a1, 0x50                         # last byte: WR|STO
2:  jal     ra, wr_byte_ack
    addi    s1, s1, 1
    addi    s2, s2, -1
    bnez    s2, 1b
#else
    /* I1: OpenCores model write */
    li      a0, 0x20; li a1, 0x90; jal ra, wr_byte_ack
    li      a0, 0x02; li a1, 0x10; jal ra, wr_byte_ack
    la      s1, oc
    li      s2, 4
3:  lbu     a0, 0(s1)
    li      a1, 0x10
    li      t0, 1
    bne     s2, t0, 4f
    li      a1, 0x50
4:  jal     ra, wr_byte_ack
    addi    s1, s1, 1
    addi    s2, s2, -1
    bnez    s2, 3b
#endif
#if !OCREF
    /* I3: nobody at 0x22 -> NACK, then STOP releases the bus */
    li      t0, 0x44
    sw      t0, I_TXR(s0)
    li      t0, 0x90                         # STA|WR
    sw      t0, I_CR(s0)
    jal     ra, wait_tip
    andi    t1, a0, 0x80
    bnez    t1, 5f
    FAIL(0x30)                               # someone ACKed 0x22
5:  li      t0, 0x40                         # STO
    sw      t0, I_CR(s0)
    jal     ra, wait_tip
    li      t6, 100000
6:  lwu     t0, I_SR(s0)
    andi    t0, t0, 0x40                     # Busy
    beqz    t0, 7f
    addi    t6, t6, -1
    bnez    t6, 6b
    FAIL(0x31)                               # bus still busy after STOP
7:  /* I2: random read */
    li      a0, 0xA0; li a1, 0x90; jal ra, wr_byte_ack
    li      a0, 0x10; li a1, 0x10; jal ra, wr_byte_ack
    li      a0, 0xA1; li a1, 0x90; jal ra, wr_byte_ack     # Sr + address/read
    la      s1, ee
    li      s2, 16
    jal     ra, rd_cmp
#else
    li      a0, 0x20; li a1, 0x90; jal ra, wr_byte_ack
    li      a0, 0x02; li a1, 0x10; jal ra, wr_byte_ack
    li      a0, 0x21; li a1, 0x90; jal ra, wr_byte_ack
    la      s1, oc
    li      s2, 4
    jal     ra, rd_cmp
#endif
    sw      zero, I_CTR(s0)
    PASS

/* TXR = a0, CR = a1, wait for the transfer, require ACK. s5 counts bytes for the fail id. */
wr_byte_ack:
    mv      s7, ra
    sw      a0, I_TXR(s0)
    sw      a1, I_CR(s0)
    jal     ra, wait_tip
    andi    t1, a0, 0x80
    beqz    t1, 1f
    addi    gp, s5, 0x100                    # NACK on master byte #s5
    ecall
1:  addi    s5, s5, 1
    mv      ra, s7
    ret
/* read s2 bytes, compare with the table at s1; ACK all but the last, last = NACK + STOP */
rd_cmp:
    mv      s7, ra
1:  li      t0, 0x20                         # RD
    li      t1, 1
    bne     s2, t1, 2f
    li      t0, 0x68                         # RD | ACK(=NACK) | STO
2:  sw      t0, I_CR(s0)
    jal     ra, wait_tip
    lwu     t1, I_TXR(s0)                    # RXR shares the TXR offset
    lbu     t2, 0(s1)
    beq     t1, t2, 3f
    li      gp, 0x200
    mv      s4, t1
    ecall
3:  addi    s1, s1, 1
    addi    s2, s2, -1
    bnez    s2, 1b
    mv      ra, s7
    ret
/* wait until SR.TIP = 0; returns SR in a0 */
wait_tip:
    li      t6, 400000
1:  lwu     a0, I_SR(s0)
    andi    t5, a0, 0x02
    beqz    t5, 2f
    addi    t6, t6, -1
    bnez    t6, 1b
    li      gp, 0x300
    ecall
2:  ret
