/* T9 apb_decode_map -- one access to every crossbar slave and every APB slot after the
 * AddrMap renumbering: DRAM, boot ROM (read, no fault), CLINT mtime (advances) and
 * mtimecmp (64-bit RW), PLIC priority, and each peripheral. */
#include "apb_common.h"
TEST_START
    li      t0, 0x80100000          # DRAM
    li      t1, 0x0123456789ABCDEF
    sd      t1, 0(t0)
    ld      t2, 0(t0)
    CHECK_EQ(t2, t1, 2)
    li      t0, 0xFFFFF000          # boot ROM: must not fault
    lw      t2, 0(t0)
    li      t0, CLINT + 0xBFF8      # mtime advances
    ld      t1, 0(t0)
    li      t3, 200
1:  addi    t3, t3, -1
    bnez    t3, 1b
    ld      t2, 0(t0)
    bgeu    t1, t2, fail_mtime
    li      t0, CLINT + 0x4000      # mtimecmp, 64-bit
    li      t1, 0x00000007FFFFFFF0
    sd      t1, 0(t0)
    ld      t2, 0(t0)
    CHECK_EQ(t2, t1, 4)
    li      t1, -1
    sd      t1, 0(t0)
    li      t0, PLIC_PRIO(2)        # PLIC
    li      t1, 5
    sw      t1, 0(t0)
    lwu     t2, 0(t0)
    CHECK_EQ(t2, t1, 5)
    sw      zero, 0(t0)
    /* one register per APB slot */
    la      s0, slots
    li      s1, 6
2:  ld      a0, 0(s0)
    beqz    a0, 3f
    andi    t1, a0, 0x7F
    ori     t1, t1, 0x80
    sw      t1, 0(a0)
    lwu     t2, 0(a0)
    andi    t2, t2, 0xFF            # UART1/SPI2 replicate the byte until Phase 3
    CHECK_EQ(t2, t1, 6)
    addi    s0, s0, 8
    j       2b
3:  PASS
fail_mtime: FAIL(3)
    .data
    .balign 8
slots:
    .dword UART1 + U_SCR, UART2 + U_SCR, GPIO + G_OUT, SPIF + S_SPER, SPI2 + S_SPER
    .dword I2C + I_PRERLO, PTC + P_LRC, 0
