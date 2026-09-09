.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   gp, 0
    csrr t1, 0xFC0        # read give-up detector; must NOT trap (legal), must read 0 (no give-up on clean boot)
    bnez t1, fail         # any give-up bit set on a clean sim boot = unexpected
    li   gp, 1            # readable + zero -> detector plumbing OK
    j    done
fail:
    li   gp, 0xBAD
    j    done
done:
    ecall
.align 2
mtvec_handler:
    li   gp, 0xDEAD      # trap (e.g. illegal CSR) = detector CSR not registered = FAIL
    j    done
