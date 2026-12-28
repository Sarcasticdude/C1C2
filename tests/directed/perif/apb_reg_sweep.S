/* T1 apb_reg_sweep -- walking-1, walking-0, 0x55../0xAA.. and 0 through one RW
 * register of every peripheral (every APB slot, plus the PLIC), compared under the
 * register's width mask. gp = 1 pass; gp = 0x100 + 16*reg + pattern on a mismatch. */
#include "apb_common.h"
TEST_START
    la      s0, regs
    li      s1, 0                   # register index
next_reg:
    ld      a0, 0(s0)               # address
    beqz    a0, all_done
    ld      a1, 8(s0)               # width mask
    # walking one / walking zero over the mask
    li      t3, 1
walk:
    and     t4, t3, a1
    beqz    t4, walk_next
    mv      a2, t4
    jal     ra, wr_rd
    not     a2, t4
    and     a2, a2, a1
    jal     ra, wr_rd
walk_next:
    slli    t3, t3, 1
    bnez    t3, walk_check
    j       fixed
walk_check:
    li      t5, 0xFFFFFFFF
    bleu    t3, t5, walk
fixed:
    li      a2, 0x55555555
    and     a2, a2, a1
    jal     ra, wr_rd
    li      a2, 0xAAAAAAAA
    and     a2, a2, a1
    jal     ra, wr_rd
    li      a2, 0
    jal     ra, wr_rd
    addi    s0, s0, 16
    addi    s1, s1, 1
    j       next_reg
all_done:
    PASS

/* write a2 to (a0), read back, compare under mask a1 */
wr_rd:
    sw      a2, 0(a0)
    lwu     t6, 0(a0)
    and     t6, t6, a1
    beq     t6, a2, 1f
    slli    gp, s1, 4
    addi    gp, gp, 0x100
    ecall
1:  ret

    .data
    .balign 8
regs:
    .dword UART1 + U_SCR,   0xFF
    .dword UART2 + U_SCR,   0xFF
    .dword GPIO + G_OUT,    0xFFFFFFFF
    .dword SPIF + S_SPER,   0xFF
    .dword SPI2 + S_SPER,   0xFF
    .dword I2C + I_PRERLO,  0xFF
    .dword I2C + I_PRERHI,  0xFF
    .dword PTC + P_HRC,     0xFFFFFFFF
    .dword PTC + P_LRC,     0xFFFFFFFF
    .dword PLIC_PRIO(1),    0x7
    .dword 0, 0
