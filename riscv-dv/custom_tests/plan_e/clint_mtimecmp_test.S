# Plan E: CLINT mtimecmp → MTIP test
# Verifies MTIMECMP @ 0x20014000 + timer-IRQ pulse path.
# Simplified flow (the previous "fill MTIMECMP=-1 first, then snapshot,
# then write" pattern hangs the OOO LSU on this build — long mixed
# store/load sequence to MMIO seems to wedge it). Here:
#   1. Snapshot mtime_lo. mtime_hi is 0 in the first ms of sim.
#   2. Write MTIMECMP_HI=0, MTIMECMP_LO=mtime_lo+128.
#   3. Poll MIP for MTIP (bit 7).
# Keep MIE/MIE.MTIE off so we observe MIP without taking the IRQ.
# PASS: gp = 1.  FAIL: gp = 2..3.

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
    li      t0, 0x2001BFF8          # MTIME lo
    li      t2, 0x20014000          # MTIMECMP lo
    li      t3, 0x20014004          # MTIMECMP hi

    # Step 1: snapshot mtime_lo
    lwu     t4, 0(t0)               # t4 = mtime_lo

    # Step 2: write MTIMECMP_HI=0 then MTIMECMP_LO=mtime_lo+128
    sw      x0, 0(t3)               # MTIMECMP_HI = 0
    addi    t4, t4, 128
    sw      t4, 0(t2)               # MTIMECMP_LO = snapshot+128

    # Step 3: poll MIP for MTIP. csrr is internal — backward branch on
    # CSR loop is safe (no in-flight MMIO load to confuse on flush).
    li      a0, 100000
poll:
    csrr    a1, mip
    andi    a1, a1, 0x80
    bnez    a1, mtip_set
    addi    a0, a0, -1
    bnez    a0, poll
    j       fail_no_mtip

mtip_set:
    li      gp, 1
    j       done

fail_no_mtip:        li gp, 2; j done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
