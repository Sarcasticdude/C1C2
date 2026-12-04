/* apb_i2c_ndmreset -- BL-02 (docs/apb4_native/BUG_FIX_PLAN.md §5). Run with +ndm_pulse_i2c.
 * The program sets the I2C prescaler PRER = 0x1234 (core disabled) and spins. The TB sees
 * PRER = 0x1234, pulses dbg_ndmreset (the debug module's "reset the system") and checks PRER
 * right after the release, before the core can write it again: it must be back at its reset
 * value 0xFFFF, like every other peripheral. Verdict: "[SB] NDMRST ... PASS/FAIL" (TB).
 * The reset restarts the program; the TB pulses only once, so the second pass ends with gp = 1.
 * gp = 1 done; 2 PRER read-back wrong (before any reset).
 */
    .option norvc
#define I2C     0x20000300
#define I_PRERLO 0x00
#define I_PRERHI 0x04
#define I_CTR    0x08

    .section .text
    .globl _start
_start:
    li      gp, 0
    li      s0, I2C
    sw      zero, I_CTR(s0)             # EN = 0 while programming the prescaler
    li      t0, 0x34
    sw      t0, I_PRERLO(s0)
    li      t0, 0x12
    sw      t0, I_PRERHI(s0)
    lwu     t1, I_PRERLO(s0)
    lwu     t2, I_PRERHI(s0)
    slli    t2, t2, 8
    or      t1, t1, t2
    li      t0, 0x1234
    li      gp, 2
    bne     t1, t0, done
    li      t0, 20000                   # the TB pulses ndmreset during this wait (first pass)
1:  addi    t0, t0, -1
    bnez    t0, 1b
    li      gp, 1
done:
    ecall
