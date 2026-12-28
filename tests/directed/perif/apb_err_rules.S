/* T14 apb_err_rules -- every peripheral's PSLVERR rule (apb_err_pkg.sv,
 * docs/apb4_native/PHASE0_PREP_PLAN.md §4.2) in ENFORCE mode (CX_APB_ERR_MODE = 2):
 * an illegal access gives a load / store access fault (mcause 5 / 7), a legal access does not.
 * Table rows: address, op (0 lw, 1 sw, 2 sb), expect (1 = illegal).
 * Illegal LOADS must take a load access fault. Illegal STORES are blocked by the slot port and
 * get SLVERR on the bus, but the core cannot report them precisely (uncached stores reach the
 * bus only after commit, F12), so an illegal store must complete WITHOUT a trap; where the
 * register is observable the T16 rows below check that it did not change. gp = 1 pass; 0x100 + row on a missing fault,
 * 0x200 + row on a wrong mcause; an unexpected trap ends with gp = 0xBAD (harness). */
#include "apb_common.h"
#define ROW(a, op, exp)  .dword a; .dword op; .dword exp
TEST_START
    la      s5, rows
    li      s4, 0                   # row index
next:
    ld      s0, 0(s5)
    beqz    s0, done
    ld      s1, 8(s5)               # op
    ld      s2, 16(s5)              # expect fault
    mv      s11, s2                 # arm the harness only when a fault is expected
    li      t0, 0x5A
    beqz    s1, do_lw
    li      t1, 1
    beq     s1, t1, do_sw
do_sb:
    sb      t0, 0(s0)
    fence
    li      t3, 7
    j       check
do_sw:
    sw      t0, 0(s0)
    fence
    li      t3, 7
    j       check
do_lw:
    lwu     t2, 0(s0)
    li      t3, 5
check:
    beqz    s2, row_ok              # legal row: reaching here without a trap is the pass
    li      t4, 5
    bne     t3, t4, st_row          # illegal store: no trap expected (s11 must still be 1)
    bnez    s11, no_fault           # illegal load: handler clears s11 when the fault arrives
    bne     s10, t3, bad_cause
    j       row_ok
st_row:
    beqz    s11, bad_cause          # a store trapped: not expected
    li      s11, 0
row_ok:
    addi    s5, s5, 24
    addi    s4, s4, 1
    j       next
done:
    /* observable: the PTC C4 byte write is blocked (LRC unchanged); a PLIC byte write lands */
    li      t0, PTC + 0x08
    li      t1, 0x12345678
    sw      t1, 0(t0)
    li      t2, 0xAB
    sb      t2, 0(t0)               # C4: blocked
    fence
    lwu     t3, 0(t0)
    bne     t3, t1, blocked_fail
    li      t0, PLIC + 0x000004         # PLIC byte write is legal and lands
    li      t1, 3
    sw      t1, 0(t0)
    li      t2, 5
    sb      t2, 0(t0)
    fence
    lwu     t3, 0(t0)
    bne     t3, t2, blocked_fail
    sw      zero, 0(t0)
    PASS
blocked_fail:
    FAIL(0x300)
no_fault:
    addi    gp, s4, 0x100
    ecall
bad_cause:
    addi    gp, s4, 0x200
    ecall

    .data
    .balign 8
rows:
    /* UART1 */
    ROW(UART1 + 0x1C, 0, 0)         /* SCR read: legal        */
    ROW(UART1 + 0x1C, 1, 0)         /* SCR write: legal       */
    ROW(UART1 + 0x14, 0, 0)         /* LSR read: legal        */
    ROW(UART1 + 0x14, 1, 1)         /* LSR write: C2          */
    ROW(UART1 + 0x18, 1, 1)         /* MSR write: C2          */
    ROW(UART1 + 0x40, 0, 1)         /* alias: C1              */
    /* UART2 */
    ROW(UART2 + 0x20, 0, 1)         /* alias: C1              */
    ROW(UART2 + 0x1C, 2, 0)         /* SCR byte write: legal  */
    /* GPIO */
    ROW(GPIO + 0x00, 0, 0)          /* IN read: legal         */
    ROW(GPIO + 0x00, 1, 1)          /* IN write: C2           */
    ROW(GPIO + 0x14, 0, 0)          /* IS read: legal         */
    ROW(GPIO + 0x18, 0, 1)          /* IO_SEL readback: C1    */
    ROW(GPIO + 0x1C, 0, 1)          /* C1                     */
    ROW(GPIO + 0x20, 0, 1)          /* alias: C1              */
    /* SPI-flash */
    ROW(SPIF + 0x10, 0, 0)          /* SS: legal              */
    ROW(SPIF + 0x14, 0, 1)          /* C1                     */
    ROW(SPIF + 0x40, 0, 1)          /* alias: C1              */
    /* SPI2 */
    ROW(SPI2 + 0x10, 0, 0)          /* SS: legal              */
    ROW(SPI2 + 0x18, 0, 1)          /* C1                     */
    ROW(SPI2 + 0x20, 1, 1)          /* burst window write: C2 */
    /* I2C */
    ROW(I2C + 0x08, 0, 0)           /* CTR: legal             */
    ROW(I2C + 0x14, 0, 1)           /* TXR readback: C1       */
    ROW(I2C + 0x1C, 0, 1)           /* C1                     */
    ROW(I2C + 0x40, 0, 1)           /* alias: C1              */
    /* PTC */
    ROW(PTC + 0x0C, 0, 0)           /* CTRL: legal            */
    ROW(PTC + 0x10, 0, 1)           /* CNTR alias: C1         */
    ROW(PTC + 0x08, 2, 1)           /* byte write LRC: C4     */
    /* PLIC */
    ROW(PLIC + 0x000004, 0, 0)      /* priority[1]: legal     */
    ROW(PLIC + 0x001000, 0, 0)      /* pending: legal         */
    ROW(PLIC + 0x002000, 0, 0)      /* enable ctx0: legal     */
    ROW(PLIC + 0x200000, 0, 0)      /* threshold ctx0: legal  */
    ROW(PLIC + 0x000000, 0, 1)      /* priority[0]: C1        */
    ROW(PLIC + 0x000020, 0, 1)      /* C1                     */
    ROW(PLIC + 0x001000, 1, 1)      /* pending write: C2      */
    ROW(PLIC + 0x001004, 0, 1)      /* C1                     */
    ROW(PLIC + 0x003000, 0, 1)      /* C1                     */
    ROW(PLIC + 0x202000, 0, 1)      /* context 2: C1          */
    ROW(PLIC + 0x000004, 2, 0)      /* byte write priority: legal (byte lanes) */
    .dword 0
