/* apb_err_cap -- BL-01 error-capture registers (docs/apb4_native/BUG_FIX_PLAN.md §6, option B1;
 * src/soc/apb/apb_err_cap.sv). ERRCAP = APB slot 8, 0x2000_0700:
 *   0x00 STATUS [0] VALID [1] OVERFLOW (W1C)   0x04 ADDR   0x08 INFO
 *   INFO = {SLOT[19:16], PSTRB[15:12], PPROT[10:8], CLASS[6:4], WRITE[0]}
 *   CLASS 1 C1, 2 C2, 3 DECERR, 4 C4, 5 DEV, 7 C7; SLOT 0xF = decoder hole.
 * Illegal stores take no trap (posted, F12); this block is how software sees them.
 *   2-4   clean after clear
 *   5-7   store C2 (UART1 LSR): VALID, ADDR, INFO (write, C2, PPROT 001, PSTRB F, slot 0)
 *   8-9   second error (PTC byte write, C4) only sets OVERFLOW, ADDR/INFO keep the first
 *   10-12 W1C VALID clears VALID/ADDR/INFO but not OVERFLOW; W1C OVERFLOW clears it
 *   13-15 store to a hole (0x2000_0600): the core's PMA faults it precisely (mcause 7) before
 *         the bus, so nothing is captured. DECERR / DEV are covered by tests/unit/apb (tb_apb_err_cap)
 *   16-18 load C1 (UART1 alias): access fault as before (F12), captured as a read
 *   19-21 own slot: write to ADDR is C2 (slot 8), a read of 0x0C is C1 (fault) -> OVERFLOW
 *   22    legal accesses leave it clean
 * gp = 1 pass, else the failing check id.
 */
#include "apb_common.h"
#define ERRCAP 0x20000700
#define EXPECT(off, val, id)  lwu t1, off(s0); li t2, val; CHECK_EQ(t1, t2, id)
#define CLEAR                 li t0, 3; sw t0, 0(s0); fence

TEST_START
    li      s0, ERRCAP
    CLEAR
    EXPECT(0x00, 0, 2)
    EXPECT(0x04, 0, 3)
    EXPECT(0x08, 0, 4)

    li      t0, UART1 + U_LSR
    sw      zero, 0(t0)                 # C2, no trap
    fence
    EXPECT(0x00, 1, 5)
    EXPECT(0x04, UART1 + U_LSR, 6)
    EXPECT(0x08, 0x0000F121, 7)

    li      t0, PTC + P_LRC
    sb      zero, 0(t0)                 # C4 while VALID
    fence
    EXPECT(0x00, 3, 8)
    EXPECT(0x08, 0x0000F121, 9)

    li      t0, 1
    sw      t0, 0(s0)                   # W1C VALID only
    fence
    EXPECT(0x00, 2, 10)
    EXPECT(0x04, 0, 11)
    li      t0, 2
    sw      t0, 0(s0)                   # W1C OVERFLOW
    fence
    EXPECT(0x00, 0, 12)

    li      t0, 0x20000600              # hole: PMA store access fault, never on the bus
    li      s11, 1
    sw      zero, 0(t0)
    beqz    s11, 1f
    FAIL(13)
1:  li      t2, 7
    CHECK_EQ(s10, t2, 14)
    fence
    EXPECT(0x00, 0, 15)

    li      t0, UART1 + 0x40            # alias: C1 load fault
    li      s11, 1
    lwu     t1, 0(t0)
    li      t2, 1
    beqz    s11, 1f
    FAIL(16)                            # no fault taken
1:  li      t2, 5
    CHECK_EQ(s10, t2, 17)
    EXPECT(0x08, 0x00000110, 18)        # read, C1, PPROT 001, PSTRB 0, slot 0
    CLEAR

    li      t0, 0x1234
    sw      t0, 4(s0)                   # write to ADDR: C2 on its own slot
    fence
    EXPECT(0x08, 0x0008F121, 19)
    EXPECT(0x04, ERRCAP + 0x04, 20)
    li      s11, 1
    lwu     t1, 0x0C(s0)                # C1 load fault on its own slot -> OVERFLOW
    EXPECT(0x00, 3, 21)
    CLEAR

    li      t0, UART1 + U_SCR           # legal traffic
    li      t1, 0xA5
    sw      t1, 0(t0)
    lwu     t1, 0(t0)
    li      t0, PLIC_PRIO(1)
    lwu     t1, 0(t0)
    fence
    EXPECT(0x00, 0, 22)
    PASS
