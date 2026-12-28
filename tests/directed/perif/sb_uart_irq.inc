/* U5: receive interrupts end to end (UART16550 spec §4.3 IIR, §4.4 FCR trigger levels), 8E1.
 * IIR codes (bits 7:6 = 11): none 0xC1, RLS 0xC6, RDA 0xC4, CTI 0xCC.
 * For trigger T in {1, 4, 8, 14} (FCR[7:6] = 0..3), IER = RDA:
 *   chunk A = T-1 bytes: RDA must NOT fire; after 4 character times the timeout fires (0xCC)
 *   chunk B = T bytes  : RDA fires (0xC4)
 * then IER = RDA|RLS, trigger 1, one byte with a parity error: RLS first (0xC6); after the LSR
 * read, RDA (0xC4).
 * Every interrupt is also checked through the PLIC: mip.MEIP rises, claim = this UART's
 * source id, after draining + complete MEIP falls. Interrupts stay globally disabled.
 * gp = 0x100*step + check on failure (step = position in the sequence). */
#include "apb_common.h"
#include "sb_intent.h"
#define UMASK 0xFF
    .macro BYTES n, first
    .set sbv, \first
    .rept \n
    .byte sbv
    .set sbv, sbv + 1
    .endr
    .endm
    .macro INJ n, code
    .byte \code | 0x80
    .rept \n - 1
    .byte 0
    .endr
    .endm
    SB_BEGIN 1
    SB_STREAM 0, SBU, SB_RX, 0x1B, 1, 4, 1
    SB_DATA 0
    BYTES 1, 0x20                    /* T=1  B */
    BYTES 3, 0x21                    /* T=4  A */
    BYTES 4, 0x24                    /* T=4  B */
    BYTES 7, 0x28                    /* T=8  A */
    BYTES 8, 0x2F                    /* T=8  B */
    BYTES 13, 0x37                   /* T=14 A */
    BYTES 14, 0x44                   /* T=14 B */
    BYTES 1, 0x52                    /* RLS: parity error */
    SB_DATA_END 0
    SB_INJ 0
    INJ 1, 0
    INJ 3, 0
    INJ 4, 0
    INJ 7, 0
    INJ 8, 0
    INJ 13, 0
    INJ 14, 0
    INJ 1, 1
    SB_INJ_END 0
    SB_END
TEST_START
    li      s0, UBASE
    li      t0, 0x80 | 0x1B
    sw      t0, U_LCR(s0)
    sw      zero, U_DLM(s0)
    li      t0, 4
    sw      t0, U_DLL(s0)
    li      t0, 0x1B
    sw      t0, U_LCR(s0)
    /* PLIC: this source, priority 1, context 0 threshold 0 */
    li      t0, PLIC_PRIO(USRC)
    li      t1, 1
    sw      t1, 0(t0)
    li      t0, PLIC_EN0
    li      t1, (1 << USRC)
    sw      t1, 0(t0)
    li      t0, PLIC_THR0
    sw      zero, 0(t0)
    li      s5, 0x100                # step id
    /* (trigger code, chunk A size, chunk B size) */
    la      s6, plan
    li      s7, 4
1:  lbu     t0, 0(s6)                # FCR trigger code
    slli    t0, t0, 6
    ori     t0, t0, 0x07
    sw      t0, U_FCR(s0)
    li      t0, 0x01
    sw      t0, U_IER(s0)
    lbu     s8, 1(s6)                # A
    beqz    s8, 2f
    li      a2, 0xCC
    mv      a3, s8
    jal     ra, chunk
2:  addi    s5, s5, 0x100
    li      a2, 0xC4
    lbu     a3, 2(s6)                # B
    jal     ra, chunk
    addi    s5, s5, 0x100
    addi    s6, s6, 3
    addi    s7, s7, -1
    bnez    s7, 1b
    /* RLS */
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    li      t0, 0x05
    sw      t0, U_IER(s0)
    jal     ra, sb_go
    jal     ra, wait_iir_not_c1
    li      t2, 0xC6
    CHECK_EQ(a0, t2, 0xA01)
    jal     ra, claim
    lwu     t0, U_LSR(s0)
    andi    t0, t0, 0x04
    bnez    t0, 3f
    FAIL(0xA02)                      # PE not set
3:  lwu     t0, U_IIR(s0)
    andi    t0, t0, 0xFF
    li      t2, 0xC4
    CHECK_EQ(t0, t2, 0xA03)
    lwu     t0, U_RBR(s0)
    lwu     t0, U_IIR(s0)
    andi    t0, t0, 0xFF
    li      t2, 0xC1
    CHECK_EQ(t0, t2, 0xA04)
    jal     ra, complete
    PASS

/* chunk: go; first interrupt must be IIR a2; PLIC claim; drain exactly a3 bytes; IIR 0xC1;
 * complete; MEIP falls. */
chunk:
    mv      s9, ra
    jal     ra, sb_go
    jal     ra, wait_iir_not_c1
    beq     a0, a2, 1f
    addi    gp, s5, 1                # wrong interrupt (e.g. RDA before the trigger level)
    mv      s4, a0
    ecall
1:  jal     ra, claim
    li      t3, 0
2:  lwu     t0, U_LSR(s0)
    andi    t0, t0, 1
    beqz    t0, 3f
    lwu     t0, U_RBR(s0)
    addi    t3, t3, 1
    j       2b
3:  beq     t3, a3, 4f
    addi    gp, s5, 2                # wrong number of bytes in the FIFO
    mv      s4, t3
    ecall
4:  lwu     t0, U_IIR(s0)
    andi    t0, t0, 0xFF
    li      t2, 0xC1
    beq     t0, t2, 5f
    addi    gp, s5, 3
    mv      s4, t0
    ecall
5:  jal     ra, complete
    mv      ra, s9
    ret

wait_iir_not_c1:                     /* a0 = first IIR value != 0xC1 */
    li      t6, 400000
1:  lwu     a0, U_IIR(s0)
    andi    a0, a0, 0xFF
    li      t5, 0xC1
    bne     a0, t5, 2f
    addi    t6, t6, -1
    bnez    t6, 1b
    addi    gp, s5, 4                # no interrupt at all
    ecall
2:  ret

claim:                               /* MEIP must be set; claim must return USRC */
    li      t6, 100000
1:  csrr    t5, mip
    srli    t5, t5, 11
    andi    t5, t5, 1
    bnez    t5, 2f
    addi    t6, t6, -1
    bnez    t6, 1b
    addi    gp, s5, 5
    ecall
2:  li      t5, PLIC_CLAIM0
    lwu     t4, 0(t5)
    li      t5, USRC
    beq     t4, t5, 3f
    addi    gp, s5, 6
    mv      s4, t4
    ecall
3:  ret

complete:                            /* complete USRC; MEIP must fall */
    li      t5, PLIC_CLAIM0
    li      t4, USRC
    sw      t4, 0(t5)
    li      t6, 100000
1:  csrr    t5, mip
    srli    t5, t5, 11
    andi    t5, t5, 1
    beqz    t5, 2f
    addi    t6, t6, -1
    bnez    t6, 1b
    addi    gp, s5, 7
    ecall
2:  ret

    .data
plan:
    .byte 0, 0, 1                    /* T=1 : no chunk A */
    .byte 1, 3, 4                    /* T=4 */
    .byte 2, 7, 8                    /* T=8 */
    .byte 3, 13, 14                  /* T=14 */
    .text
#include "sb_uart.inc"
