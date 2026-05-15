# perif_gpio_test.S — enable GPIO output drivers and write a known pattern.
#
# Sequence:
#   1. Write RGPIO_OE  = 0x0000FFFF so the low 16 GPIOs are driven (the
#      board has 16 LEDs wired to o_gpio[15:0]). Reset value is 0 (all
#      inputs), so without this step nothing is observable.
#   2. Write RGPIO_OUT = 0xA5A5_5A5A as a recognizable pattern.
#   3. Read RGPIO_OUT back and check it equals what we wrote. If not,
#      gp stays 0 — fail.
#   4. Toggle pattern to 0x5A5A_A5A5 to give the TB monitor an edge.
#   5. gp=1, ecall.
#
# Register map (OpenCores gpio_top, GPIO_WB_BYTES4 + GPIO_FULL_DECODE):
#   0x20000100  RGPIO_IN  (R only — current pad-input values)
#   0x20000104  RGPIO_OUT (R/W — output latch)
#   0x20000108  RGPIO_OE  (R/W — 1 = drive pad, 0 = high-Z input)
#
# TB under +define+PERIF_TEST monitors changes on DUT.o_gpio[15:0] and
# DUT.en_gpio so we can confirm both the data and the OE land at the pads.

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
    li      s0, 0x20000100          # GPIO base

    # ---- 1) enable output on low 16 pins
    li      t0, 0x0000FFFF
    sw      t0, 8(s0)               # RGPIO_OE

    # ---- 2) write pattern 1: 0xA5A5_5A5A
    li      s1, 0xA5A55A5A
    sw      s1, 4(s0)               # RGPIO_OUT

    # Tiny wait so the registered output flop settles
    li      t0, 16
    1: addi t0, t0, -1
       bnez t0, 1b

    # ---- 3) read back RGPIO_OUT and compare
    lwu     t1, 4(s0)
    bne     s1, t1, fail            # If readback mismatch → gp stays 0

    # ---- 4) toggle to pattern 2: 0x5A5A_A5A5
    li      s1, 0x5A5AA5A5
    sw      s1, 4(s0)

    li      t0, 16
    2: addi t0, t0, -1
       bnez t0, 2b

    lwu     t1, 4(s0)
    bne     s1, t1, fail

    li      gp, 1                   # PASS
    j       done

fail:
    li      gp, 0
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
