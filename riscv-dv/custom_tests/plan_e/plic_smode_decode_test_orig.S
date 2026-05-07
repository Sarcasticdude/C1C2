# Original plic_smode_decode_test pattern that hung before the load_unit
# selective flush fix — interleaved li/sw with later forward branches into
# fail labels. Tests the same address-decode property as the simplified
# version, with the harder code shape.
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
    li      t0, 0x21200000          # PLIC ctx 0 (M) threshold
    li      t1, 0x21201000          # PLIC ctx 1 (S) threshold

    # Step 1: write distinct values
    li      t2, 0x4
    sw      t2, 0(t0)
    li      t3, 0x2
    sw      t3, 0(t1)

    # Step 2: read back
    lwu     a0, 0(t0)
    lwu     a1, 0(t1)
    li      t4, 0x4
    bne     a0, t4, fail_m_readback
    li      t4, 0x2
    bne     a1, t4, fail_s_readback

    # Step 3: change S only
    li      t2, 0x6
    sw      t2, 0(t1)
    lwu     a0, 0(t0)
    lwu     a1, 0(t1)
    li      t4, 0x4
    bne     a0, t4, fail_m_aliased
    li      t4, 0x6
    bne     a1, t4, fail_s_update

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
