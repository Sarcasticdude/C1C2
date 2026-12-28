/* T8 apb_hole_fault -- a load or store to an unmapped address inside the 4 KB APB
 * window gets PSLVERR -> SLVERR -> an access fault (mcause 5 / 7); no hang, and the
 * bus still works afterwards. (On the Wishbone path these addresses hung.) */
#include "apb_common.h"
TEST_START
    la      s5, holes
next:
    ld      s0, 0(s5)
    beqz    s0, done
    li      s11, 1
    lw      t0, 0(s0)
    bnez    s11, fail_noload        # handler clears s11 when the fault arrives
    li      t1, 5
    CHECK_EQ(s10, t1, 3)
    li      s11, 1
    sw      s0, 0(s0)
    fence
    bnez    s11, fail_nostore
    li      t1, 7
    CHECK_EQ(s10, t1, 5)
    /* the bus still answers */
    li      t2, UART2 + U_SCR
    andi    t3, s0, 0xFF
    sw      t3, 0(t2)
    lwu     t4, 0(t2)
    CHECK_EQ(t4, t3, 6)
    addi    s5, s5, 8
    j       next
done:
    PASS
fail_noload:  FAIL(2)
fail_nostore: FAIL(4)
    .data
    .balign 8
holes:
    .dword 0x20000500, 0x20000600, 0x20000FF8, 0x20000A04, 0
