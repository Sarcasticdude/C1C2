.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x20000000
    li   t1, 0x42
    sw   t1, 0x1C(t0)
    fence
    li   a0, 80
1:  addi a0, a0, -1
    bnez a0, 1b
    lwu  t2, 0x1C(t0)
    li   gp, 1
    bne  t2, t1, fail
    j    done
fail:
    li   gp, 0
done:
    ecall
.align 2
mtvec_handler: j mtvec_handler
