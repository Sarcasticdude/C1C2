# stld_roundtrip.S — RED-GATE CANDIDATE for the store->load round-trip defect (2026-08-07)
#
# WHY THIS TEST EXISTS
# The silicon failure reduces to ONE unexplained step (see the rmqueue_bulk disassembly):
#     sd a5,-136(s0)   stores 0        (proven 129/129 on silicon)
#     ld a5,-136(s0)   returns a SAVED RETURN ADDRESS   <- stale frame data
# i.e. a load does not observe the most recent store to the same address. That is an
# ARCHITECTURAL invariant violation, not a design-specific guess.
#
# WHY 70/70 CANNOT CATCH IT
# The riscv-dv suite compares against Spike, so it WOULD flag a wrong load value — but the
# arithmetic/loop/amo tests barely exercise store->load to the SAME address with real memory
# traffic in between. The gap is COVERAGE, not checking. This test closes that gap.
#
# THE SHAPE IT REPRODUCES (from the real code): a store to a stack-like slot, then ~90
# instructions of unrelated memory traffic (enough to drain the store queue and evict the
# cache line) and then a load of that slot. Repeated over many slots and iterations.
# NOTE: gcc runs cpp on .S files, so a comment must never begin with a cpp directive word
# (a line starting "# line)" is parsed as #line and fails to assemble).
#
# SELF-CHECKING (Plan E convention): gp=1 PASS, gp=0 FAIL. No Spike needed.
# On failure t3 holds the slot address, t4 the expected value, t5 what was actually read.

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800              # MPP=M
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    li   gp, 1                   # assume PASS; any mismatch clears it
    la   s0, scratch_end         # s0 plays the role of the frame pointer
    la   s1, traffic             # unrelated memory region to churn
    li   s2, 64                  # outer iterations

outer:
    li   s3, 0                   # slot index

slot_loop:
    # ---- compute a stack-like slot address:  s0 - (136 + 8*slot) ----
    slli t0, s3, 3
    addi t0, t0, 136
    sub  t3, s0, t0              # t3 = slot address

    # ---- the STORE (mirrors `sd a5,-136(s0)`) ----
    slli t4, s3, 8
    add  t4, t4, s2              # a distinctive, slot-dependent sentinel
    sd   t4, 0(t3)

    # ---- ~90 instructions of unrelated memory traffic ----
    # Purpose: drain the store queue and push the line out, so the later load must get its
    # value from the memory system rather than from a still-resident forward source.
    li   t1, 0
churn:
    slli t2, t1, 5               # stride 32B so successive touches hit different lines
    add  t2, s1, t2
    ld   t6, 0(t2)
    addi t6, t6, 1
    sd   t6, 0(t2)
    ld   t6, 8(t2)
    addi t6, t6, 1
    sd   t6, 8(t2)
    addi t1, t1, 1
    li   t2, 12
    blt  t1, t2, churn

    # ---- the LOAD (mirrors `ld a5,-136(s0)`) ----
    ld   t5, 0(t3)

    # ---- CHECK: the load MUST observe the store ----
    beq  t5, t4, slot_ok
    li   gp, 0                   # FAIL — t3/t4/t5 hold addr/expected/actual
    j    done
slot_ok:
    addi s3, s3, 1
    li   t0, 24
    blt  s3, t0, slot_loop

    addi s2, s2, -1
    bnez s2, outer

done:
    ecall

.align 2
mtvec_handler:
    li   gp, 0                   # any trap in this test is a failure
    ecall
    j    mtvec_handler

.section .data
.align 6
traffic:
    .fill 1024, 8, 0x1111111111111111
.align 6
scratch:
    .fill 512, 8, 0xdeadbeefdeadbeef   # pre-poisoned: a stale read is VISIBLE, not zero
scratch_end:
    .fill 64, 8, 0
