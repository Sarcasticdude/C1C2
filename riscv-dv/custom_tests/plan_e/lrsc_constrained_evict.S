# lrsc_constrained_evict — ARCHITECTURALLY-CONSTRAINED LR/SC (no mem access
# between lr.d and sc.d, as RISC-V requires and as Linux cmpxchg/lockref emit),
# but with heavy same-set store traffic in the loop body BEFORE the LR so the
# reserved line is under constant eviction pressure between iterations. This is
# the faithful model of the kernel pattern. SC must make forward progress.
.section .text
.globl _start
.equ N, 128
.equ CD_ADDR, 0x80100000
.equ EVICT0, 0x80110000
.equ ESTRIDE, 0x1000
.equ KEV, 6
.equ BUDGET, 2000000
_start:
    la t0, mtvec_handler
    csrw mtvec, t0
    li t0, 0x1800
    csrw mstatus, t0
    la t0, main
    csrw mepc, t0
    mret
main:
    li s3, CD_ADDR
    sd x0, 0(s3)
    li s4, N
    li s6, BUDGET
outer:
    beqz s4, verify
    # store traffic BEFORE the LR (constrained: nothing between LR and SC)
    li t4, EVICT0
    li t1, ESTRIDE
    li t2, KEV
ev:
    sd s4, 0(t4)
    add t4, t4, t1
    addi t2, t2, -1
    bnez t2, ev
retry:
    addi s6, s6, -1
    beqz s6, fail_b
    lr.d a0, (s3)
    addi a1, a0, 1
    sc.d a2, a1, (s3)      # CONSTRAINED: only the addi between lr and sc
    bnez a2, retry
    addi s4, s4, -1
    j outer
verify:
    ld t1, 0(s3)
    li t2, N
    bne t1, t2, fail_c
    li gp, 1
    j done
fail_c:
    li gp, 2
    j done
fail_b:
    li gp, 4
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
