# csr_rw_test.S — VCS 4-state test for the silicon csrw-no-op bug.
# Writes+reads several CSRs, then triggers an exception and RE-tests csrw
# (directly exercises the exception_inflight sticky-latch suspect).
# Result in gp: 1=ALL PASS; 0xBAD1=basic csrw failed; 0xBAD2=csrw failed AFTER
# exception (=> exception_inflight stuck => the silicon bug reproduced in sim).

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    csrr t1, mtvec
    bne  t0, t1, fail_basic       # mtvec write didn't land

    # --- basic csrw/csrr of scratch CSRs ---
    li   t2, 0x55aa55aa
    csrw mscratch, t2
    csrr t3, mscratch
    bne  t2, t3, fail_basic

    li   t2, 0x12340000
    csrw mscratch, t2             # second write (overwrite)
    csrr t3, mscratch
    bne  t2, t3, fail_basic

    li   t4, 0x80001000
    csrw mepc, t4                 # mepc is M-RW
    csrr t5, mepc
    bne  t4, t5, fail_basic

    # --- trigger a COMMITTED exception via ILLEGAL instr (not ecall, which ends the TB) ---
    li   s1, 0xCAFE0001           # marker: pre-trap
    .word 0x00000000              # illegal instruction -> mtvec_handler (mcause=2), mret
post_exc:
    # --- csrw AFTER the committed exception: does it still write? ---
    li   t2, 0x33cc33cc
    csrw mscratch, t2
    csrr t3, mscratch
    bne  t2, t3, fail_post_exc    # csrw dead after exception => exception_inflight stuck

    li   gp, 1                    # ALL PASS
    ecall                         # final ecall = TB test-end (dumps regs incl gp)
    j    done
fail_basic:
    li   gp, 0xBAD1
    j    done
fail_post_exc:
    li   gp, 0xBAD2
    j    done
done:
    nop
    j    done

.align 2
mtvec_handler:
    # ecall: mepc points at the ecall; advance by 4 and return to post_exc path
    csrr t0, mepc
    addi t0, t0, 4
    csrw mepc, t0
    mret
