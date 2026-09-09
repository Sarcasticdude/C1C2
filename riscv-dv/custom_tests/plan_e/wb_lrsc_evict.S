# wb_lrsc_evict — directed repro #4: lr.w/sc.w RMW loop on a 32-bit counter under
# eviction. refcount_t / atomic_t in Linux are implemented with LR/SC on RISC-V
# (the amoadd path is only one form; cmpxchg/refcount use lr.w + sc.w retry).
# amo_evict_interleave used amoadd.w only — it never exercised the LR/SC
# reservation under a line eviction between the LR and the SC.
#
# Per iter: lr.w the counter; add 1; evictor sweep (dirties+evicts the reserved
# cache row); sc.w; if SC fails (reservation lost by eviction, which is ALLOWED),
# retry the whole lr/sc. Count the SUCCESSFUL increments; final must equal N.
#
# This checks two things:
#   (1) correctness of the guarded value (no lost/duplicated increment), and
#   (2) that SC failure/success is reported correctly under eviction (a wrongly-
#       successful SC after the line moved, or a wrongly-returned stale lr value,
#       would corrupt the count).
#
# PASS gp=1: counter == N. gp=2: mismatch (corrupt count in t1).
# Also exports the SC-retry count in t5 for visibility.

.section .text
.globl _start
.equ N,        24
.equ CW_ADDR,  0x80100000
.equ EVICT0,   0x80110000
.equ ESTRIDE,  0x1000
.equ KEV,      6

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s2, CW_ADDR
    sw      x0, 0(s2)
    li      s4, N
    li      s5, 0                  # successful increments
    li      t5, 0                  # retry counter (visibility)

outer:
retry:
    lr.w    t0, (s2)               # load-reserved current count
    addi    t1, t0, 1              # new = count+1

    # evict/refill the reserved line BETWEEN lr and sc
    li      a4, EVICT0
    li      a5, ESTRIDE
    li      a6, KEV
ev_loop:
    sd      s5, 0(a4)
    add     a4, a4, a5
    addi    a6, a6, -1
    bnez    a6, ev_loop

    sc.w    t2, t1, (s2)           # t2=0 success, !=0 fail
    beqz    t2, sc_ok
    addi    t5, t5, 1              # count a retry
    j       retry
sc_ok:
    addi    s5, s5, 1
    bne     s5, s4, outer

    # verify the architectural counter equals number of successful SCs (= N)
    lw      t1, 0(s2)
    li      t2, N
    bne     t1, t2, fail_cw

    li      gp, 1
    j       done
fail_cw:
    li      gp, 2
    j       done
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
