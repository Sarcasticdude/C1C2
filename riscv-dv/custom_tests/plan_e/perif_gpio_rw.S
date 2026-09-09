# perif_gpio_rw — GPIO OUT register read/write/read-back check.
# GPIO base 0x20000100. RGPIO_OUT=+0x04, RGPIO_OE=+0x08 (per gpio-concordia.c
# and src/soc/uncore/gpio/gpio_top.sv; reg select = wb_adr_i[4:2]).
# Set OE=all-outputs, write 0xA5A5 to OUT, read back & verify; then 0x5A5A.
# PASS (gp=1) iff both read-backs match without trapping.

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
    li      t0, 0x20000100          # GPIO base
    li      t1, 0x04                # RGPIO_OUT offset
    li      t2, 0x08                # RGPIO_OE offset
    add     t3, t0, t1              # &RGPIO_OUT
    add     t4, t0, t2              # &RGPIO_OE

    # Drive all 32 pins as outputs: OE = 0xFFFFFFFF
    li      t5, 0xFFFFFFFF
    sw      t5, 0(t4)               # write RGPIO_OE

    # ---- pattern 1: 0xA5A5 ----
    li      a0, 0xA5A5
    sw      a0, 0(t3)               # write RGPIO_OUT
    lwu     a1, 0(t3)               # read  RGPIO_OUT
    bne     a0, a1, done            # mismatch -> FAIL (gp stays 0)

    # ---- pattern 2: 0x5A5A ----
    li      a2, 0x5A5A
    sw      a2, 0(t3)               # write RGPIO_OUT
    lwu     a3, 0(t3)               # read  RGPIO_OUT
    bne     a2, a3, done            # mismatch -> FAIL (gp stays 0)

    li      gp, 1                   # PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
