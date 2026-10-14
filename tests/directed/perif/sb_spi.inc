/* SPI scoreboard tests (S1-S3), Simple SPI datasheet rev 0.1. The including .S defines:
 *   SBP (SB_SPIF / SB_SPI2), SBASE, SMODE ({CPOL,CPHA}), SCODE ({ESPR,SPR}, 4 bits),
 *   SDIV (SCK period in clocks from the as-built table, docs/PERIPHERAL_AS_BUILT.md; 0 = not checked), NB (bytes),
 *   KIND: 0 TX (MOSI checked), 1 RX (TB model returns the INTENT bytes on MISO, program sends
 *   0xFF dummies, spec §4.2.2), 2 LOOP (MISO = MOSI; 4-byte FIFO bursts, spec §3.4)
 * Registers: SPCR 0x00 (SPIE SPE - MSTR CPOL CPHA SPR), SPSR 0x04 (SPIF WCOL - - WFFULL WFEMPTY
 * RFFULL RFEMPTY), SPDR 0x08, SPER 0x0C (ICNT - ESPR), SS 0x10 (RTL extension, not in spec). */
#include "apb_common.h"
#include "sb_intent.h"
    .macro PATTERN n
    .set sbr, 0x1D2B3C4D
    .rept \n
    .set sbr, (sbr * 1103515245 + 12345) & 0x7FFFFFFF
    .byte (sbr >> 16) & 0xFF
    .endr
    .endm
#if KIND == 0
    SB_BEGIN 1
    SB_STREAM 0, SBP, SB_TX, SMODE, 0, SDIV
    SB_DATA 0
    PATTERN NB
    SB_DATA_END 0
#elif KIND == 1
    SB_BEGIN 2
    SB_STREAM 0, SBP, SB_TX, SMODE, 0, SDIV
    SB_STREAM 1, SBP, SB_RX, SMODE, 0, SDIV
    SB_DATA 0
    .rept NB
    .byte 0xFF
    .endr
    SB_DATA_END 0
    SB_DATA 1
    PATTERN NB
    SB_DATA_END 1
#else
    SB_BEGIN 2
    SB_STREAM 0, SBP, SB_TX, SMODE, 0, SDIV
    SB_STREAM 1, SBP, SB_RX, SMODE, 0x40, SDIV
    SB_DATA 0
    PATTERN NB
    SB_DATA_END 0
    SB_DATA 1
    PATTERN NB
    SB_DATA_END 1
#endif
    SB_END
TEST_START
    li      s0, SBASE
    sw      zero, S_SPCR(s0)                 # SPE=0: both FIFOs reset (spec §3.4)
    li      t0, (SCODE >> 2) & 3
    sw      t0, S_SPER(s0)                   # ICNT 00, ESPR
    li      t0, 0x50 | ((SMODE & 3) << 2) | (SCODE & 3)   # SPE | MSTR | CPOL CPHA | SPR
    sw      t0, S_SPCR(s0)
    /* Select the slave only AFTER SPE=1: with SPE=0 simple_spi drives SCK low whatever CPOL is,
     * so enabling it with CPOL=1 makes a 0->1 SCK transition (observation F4). */
    li      t0, 1
    sw      t0, 0x10(s0)                     # SS0 asserted (RTL extension)
    li      t0, 0xC0
    sw      t0, S_SPSR(s0)                   # clear SPIF / WCOL
    la      s1, sb_d0
    la      s2, sb_e0
#if KIND == 2
    la      s3, sb_d1
1:  bgeu    s1, s2, 9f
    li      s4, 0                            # burst of up to 4 bytes (FIFO depth)
2:  bgeu    s1, s2, 3f
    li      t0, 4
    bgeu    s4, t0, 3f
    lbu     t1, 0(s1)
    sw      t1, S_SPDR(s0)
    addi    s1, s1, 1
    addi    s4, s4, 1
    j       2b
3:  mv      s5, s4                           # read the burst back once all of it has arrived
4:  beqz    s5, 1b
    jal     ra, wait_rx
    lwu     t1, S_SPDR(s0)
    lbu     t2, 0(s3)
    CHECK_EQ(t1, t2, 3)
    addi    s3, s3, 1
    addi    s5, s5, -1
    j       4b
#else
#if KIND == 1
    la      s3, sb_d1
#endif
1:  bgeu    s1, s2, 9f
    lbu     t1, 0(s1)
    sw      t1, S_SPDR(s0)
    jal     ra, wait_rx                      # one byte in, one byte out (keeps RX aligned)
    lwu     t1, S_SPDR(s0)
#if KIND == 1
    lbu     t2, 0(s3)
    CHECK_EQ(t1, t2, 3)
    addi    s3, s3, 1
#endif
    addi    s1, s1, 1
    j       1b
#endif
9:  lwu     t0, S_SPSR(s0)
    andi    t0, t0, 0x40
    beqz    t0, 8f
    FAIL(4)                                  # WCOL: a write hit a full FIFO
8:  sw      zero, 0x10(s0)
    sw      zero, S_SPCR(s0)
    PASS

/* wait until the RX FIFO is not empty (SPSR.RFEMPTY = 0), bounded by mcycle */
wait_rx:
    csrr    t6, mcycle
    li      t5, 2000000
    add     t6, t6, t5
1:  lwu     t0, S_SPSR(s0)
    andi    t0, t0, 1
    beqz    t0, 2f
    csrr    t5, mcycle
    bltu    t5, t6, 1b
    FAIL(2)
2:  ret
