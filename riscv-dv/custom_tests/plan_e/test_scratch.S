# Plan E: mscratch + sscratch round-trip — RISC-V Priv 1.12 §3.1.12 / §4.1.2
# Trivial RW CSRs; this test guards against accidental tying or width loss.
# PASS: gp = 1.  FAIL: gp = 2..7.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 7                 # sentinel: trap → gp=7
    mret

main:
    # 1) mscratch — read initial (any value), write 0xdeadbeefcafe1234, read back
    li      t0, 0xdeadbeefcafe1234
    csrw    mscratch, t0
    csrr    t1, mscratch
    bne     t0, t1, fail_mscratch_rw

    # 2) mscratch — write zero, verify
    li      t0, 0
    csrw    mscratch, t0
    csrr    t1, mscratch
    bnez    t1, fail_mscratch_clr

    # 3) sscratch — same pattern
    li      t0, 0x1234567890abcdef
    csrw    sscratch, t0
    csrr    t1, sscratch
    bne     t0, t1, fail_sscratch_rw

    li      t0, 0
    csrw    sscratch, t0
    csrr    t1, sscratch
    bnez    t1, fail_sscratch_clr

    # 4) mscratch and sscratch are distinct (writing one must not change the other)
    li      t0, 0xaaaaaaaaaaaaaaaa
    csrw    mscratch, t0
    li      t0, 0x5555555555555555
    csrw    sscratch, t0
    csrr    t1, mscratch
    li      t2, 0xaaaaaaaaaaaaaaaa
    bne     t1, t2, fail_distinct

    li      gp, 1
    j       done

fail_mscratch_rw:  li gp, 2; j done
fail_mscratch_clr: li gp, 3; j done
fail_sscratch_rw:  li gp, 4; j done
fail_sscratch_clr: li gp, 5; j done
fail_distinct:     li gp, 6; j done
# gp=7 reserved for trap

done:
    ecall

.align 2
mtvec_handler:
    j       done2
done2:
    ecall
