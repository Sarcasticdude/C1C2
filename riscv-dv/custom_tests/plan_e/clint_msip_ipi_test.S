# A5 — CLINT MSIP (M-mode software interrupt) test
#
# Writes 1 to MSIP @ 0x20010000, enables M-soft IRQ, takes the trap, verifies
# mcause = 0x8000..0003 (M-soft), then clears MSIP by writing 0 and verifies
# mip.MSIP drops. Exercises:
#   - CLINT MSIP register (clint_wb.sv MSIP @ 0x20010000)
#   - irq_m_soft path through csr_file (mip[3])
#   - mie.MSIE / mstatus.MIE → trap delivery
#   - software-controlled IPI clear
#
# Pass: gp=1 set inside mtvec_handler after a clean claim/clear cycle.
# fail ids:
#   gp=2  trap fired but mcause wasn't 0x8000..0003
#   gp=3  mip.MSIP didn't clear after writing 0 to MSIP MMIO
#   gp=4  no trap fired within bound (MSIP write or IRQ delivery broken)

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    # mstatus = 0x1888: MPP=11, MPIE=1, MIE=1.  MPIE=1 is the load-bearing
    # bit — after `mret` the hw does MIE <- MPIE, so we need MPIE high or
    # M-mode IRQs are disabled in main and the test never sees the trap.
    li      t0, 0x1888
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # Enable M-soft interrupt (mie.MSIE = bit 3)
    li      t0, (1 << 3)
    csrw    mie, t0

    # Trigger via MMIO write to MSIP @ 0x20010000.
    # MSIP is a 32-bit register; bit 0 enables. Write 1.
    li      t0, 0x20010000
    li      t1, 1
    sw      t1, 0(t0)

    # Wait for trap. mtvec_handler should fire and set gp=1 then ecall.
    li      a0, 100000
spin:
    addi    a0, a0, -1
    bnez    a0, spin
    # If we got here, no trap fired in 100k iters — fail.
    li      gp, 4
    ecall

# ====================================================================
# M-mode trap handler — expected on M-soft IPI.
# ====================================================================
.align 2
mtvec_handler:
    csrr    t0, mcause
    li      t1, 0x8000000000000003   # interrupt | code 3 (M-soft)
    bne     t0, t1, fail_mcause

    # Clear MSIP by writing 0 to it.
    li      t2, 0x20010000
    sw      x0, 0(t2)

    # Give CLINT/CSR a few cycles to propagate the clear.
    nop; nop; nop; nop; nop; nop; nop; nop

    # Verify mip.MSIP (bit 3) has dropped.
    csrr    t3, mip
    andi    t4, t3, (1 << 3)
    bnez    t4, fail_msip_stuck

    li      gp, 1
    ecall

fail_mcause:      li gp, 2; ecall
fail_msip_stuck:  li gp, 3; ecall
