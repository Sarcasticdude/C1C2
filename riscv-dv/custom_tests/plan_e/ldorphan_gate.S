# ldorphan_gate.S — RED GATE for the `load_orphaned_q` / load-completion-delivery hang.
#
# WHY THIS TEST EXISTS: measured 2026-08-04, the entire 70-test riscv-dv regression NEVER once
# sets `ld_flushed_now` ([LDORPHAN] set_events=0 across all 70) and never drops a completion at
# the rob.sv:329 guard. So the regression is BLIND to this bug class — which is how a
# load-completion hang survived a permanently-green gate. This test deliberately creates the
# missing condition.
#
# MECHANISM: `ld_flushed_now = rob_flush_i & load_in_progress & (ld_age > flush_age)` — a flush
# must land while a multi-cycle load is IN FLIGHT and that load must be YOUNGER than the flush
# point. A mispredicted branch with loads in its shadow produces exactly that: the shadow loads
# issue speculatively (younger than the branch), then the branch resolves and flushes them.
#
# PASS  = gp == 1  (the loads AFTER the flush still complete).
# FAIL  = hang/timeout (a stuck `load_orphaned_q` suppresses every later load completion, so
#         `li gp,1` is never reached) — the exact silicon signature.
#
# Each iteration uses a COLD cache line (stride 64B, 128 lines) so the shadow load is a real
# multi-cycle miss rather than an L1 hit, maximising the in-flight window.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      gp, 0

    la      s0, dataA           # base of the cold-miss region
    la      s1, dataB           # base of the post-flush region
    li      s2, 128             # iterations (one fresh 64B line each)

loop:
    li      a0, 0               # a0 == 0  =>  beqz is TAKEN
    # ---- mispredicted branch: the two loads below are in the shadow (younger) ----
    beqz    a0, target
    ld      t1, 0(s0)           # speculative in-flight load -> orphaned by the flush
    ld      t2, 8(s0)
    ld      t3, 16(s0)
target:
    # ---- these MUST still complete; if completion delivery is wedged, we hang here ----
    ld      t4, 0(s1)
    ld      t5, 8(s1)
    ld      t6, 16(s1)
    add     t4, t4, t5          # consume, so the loads cannot be optimised away

    addi    s0, s0, 64          # next cold line
    addi    s1, s1, 64
    addi    s2, s2, -1
    bnez    s2, loop

    li      gp, 1               # PASS — every post-flush load completed
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler       # any unexpected trap parks here -> gp stays 0 -> FAIL

.section .data
.align 6
dataA:
    .fill 1024, 8, 0x1111111111111111
.align 6
dataB:
    .fill 1024, 8, 0x2222222222222222
