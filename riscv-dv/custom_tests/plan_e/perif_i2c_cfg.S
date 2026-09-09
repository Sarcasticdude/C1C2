# perif_i2c_cfg.S — OpenCores I2C master config-register R/W read-back check.
#
# I2C base 0x20000300 (DTS: opencores,i2c-ocores, PLIC source 2).
#
# Register-stride note (verified against RTL, NOT the DTS reg-shift alone):
#   src/soc/soc_top.sv:1762 wires  i2c_master_inst.wb_adr_i = wb_m2s_i2c_adr[4:2]
#   i.e. a 3-bit register index taken from byte-address bits [4:2]. Registers
#   are therefore 4-byte spaced (the DTS sets reg-shift=2 to match). All
#   accesses MUST be 32-bit `sw` / `lwu` at 4-byte-aligned offsets.
#
#   i2c_master_top register map (wb_adr_i index -> byte offset, 8-bit datapath):
#     index 000 -> 0x00  PRERlo  (R/W, prescale low  byte; reset 0xFF)
#     index 001 -> 0x04  PRERhi  (R/W, prescale high byte; reset 0xFF)
#     index 010 -> 0x08  CTR     (R/W, control; bit7=EN, bit6=IEN; reset 0x00)
#     index 011 -> 0x0C  TXR(w)/RXR(r)
#     index 100 -> 0x10  CR(w)/SR(r)
#
# The I2C datapath is 8-bit (wb_dat_i[7:0]); a 32-bit `sw` lands only its low
# byte, and a `lwu` returns wb_dat_o zero-extended, so each read-back is masked
# with andi 0xFF before comparing.
#
# Test: write PRERlo + PRERhi (a prescale value), read them back and verify
# (plain R/W config regs); write CTR enable bit, read CTR back and verify. We
# never write CR (offset 0x10) so no I2C bus command is ever issued — enabling
# the core is benign for this register-level check.
#
# PASS (gp=1) iff PRERlo, PRERhi and CTR all read back exactly what was written,
# WITHOUT any trap. Any mismatch branches to `done` early, leaving gp=0 (FAIL).
# Any trap lands in mtvec_handler (infinite loop) = FAIL.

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
    li      s0, 0x20000300          # I2C base

    # ---- (1) PRERlo @ 0x00 : write prescale low byte, read back.
    li      t1, 0x47
    sw      t1, 0x00(s0)            # PRERlo <- 0x47
    lwu     t2, 0x00(s0)            # read PRERlo
    andi    t2, t2, 0xFF           # 8-bit register, low byte only
    bne     t1, t2, done           # mismatch -> FAIL (gp stays 0)

    # ---- (2) PRERhi @ 0x04 : write prescale high byte, read back.
    li      t3, 0x12
    sw      t3, 0x04(s0)            # PRERhi <- 0x12
    lwu     t4, 0x04(s0)            # read PRERhi
    andi    t4, t4, 0xFF
    bne     t3, t4, done           # mismatch -> FAIL

    # ---- (3) CTR @ 0x08 : set EN (bit7), read back.
    li      t5, 0x80               # CTR.EN = 1
    sw      t5, 0x08(s0)           # CTR <- 0x80
    lwu     t6, 0x08(s0)           # read CTR
    andi    t6, t6, 0xFF
    bne     t5, t6, done           # mismatch -> FAIL

    # ---- (4) re-read PRERlo to confirm it was not disturbed by later writes.
    li      a0, 0x47
    lwu     a1, 0x00(s0)
    andi    a1, a1, 0xFF
    bne     a0, a1, done           # mismatch -> FAIL

    li      gp, 1                   # PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
