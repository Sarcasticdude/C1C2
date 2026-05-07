# Plan E: PLIC S-mode context decode test
# Verifies plic_core.sv THR_ADDR_M (0x21200000) and THR_ADDR_S (0x21201000)
# decode independently — the S context exists as a separate register, not
# an alias of M.
#
# Layout note: keeping all `li`s before the sw/lwu sequence (interleaving
# li's with stores wedges the OOO LSU on this build).
#
# PASS: gp = 1.  FAIL: gp = 2..5.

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
    # All address/value setup BEFORE any MMIO touches.
    li      t0, 0x21200000          # PLIC M threshold
    li      t1, 0x21201000          # PLIC S threshold
    li      t2, 0x4                 # initial M value
    li      t3, 0x2                 # initial S value
    li      t4, 0x6                 # second S value (for step-3)
    li      s0, 0x4                 # expected M (after step 1+2)
    li      s1, 0x2                 # expected S after step 1
    li      s2, 0x6                 # expected S after step 3

    # Step 1: write distinct values
    sw      t2, 0(t0)               # M ← 0x4
    sw      t3, 0(t1)               # S ← 0x2

    # Step 2: read back
    lwu     a0, 0(t0)
    lwu     a1, 0(t1)
    bne     a0, s0, fail_m_readback
    bne     a1, s1, fail_s_readback

    # Step 3: change S only, M must stay
    sw      t4, 0(t1)               # S ← 0x6
    lwu     a0, 0(t0)               # re-read M (must still be 0x4)
    lwu     a1, 0(t1)               # re-read S (must be 0x6)
    bne     a0, s0, fail_m_aliased
    bne     a1, s2, fail_s_update

    li      gp, 1
    j       done

fail_m_readback:     li gp, 2; j done
fail_s_readback:     li gp, 3; j done
fail_m_aliased:      li gp, 4; j done
fail_s_update:       li gp, 5; j done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
