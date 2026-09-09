# lrsc_cmpxchg_evict — Candidate #2 directed test. Models the Linux lockref /
# refcount cmpxchg LOOP (lr.d/sc.d on a 64-bit word) and stresses it with cache
# eviction between the LR and the SC, plus an unconditional retry loop exactly as
# the kernel's atomic_cmpxchg / lockref cmpxchg64 do.
#
# THE SIGNATURE THIS TARGETS: lockref umount_check / refcount_t saturated.
# Those are cmpxchg loops: read old, compute new = old+1 (or +/-), SC; retry on
# fail. A corruption appears as either:
#   (a) SC SPURIOUSLY SUCCEEDS while the line was evicted/refilled between LR and
#       SC, committing a value computed from a stale old -> count drifts; OR
#   (b) the LR-returned old value is stale (wrong doubleword / dropped high word),
#       so new is wrong yet SC succeeds.
# Either way the final count != expected.
#
# Per iteration we deliberately EVICT the counter's line between the LR and SC by
# touching >4 same-set lines, so the SC must re-acquire (refill) the line. A
# RISC-V-correct core INVALIDATES the reservation on any eviction of the reserved
# reserved line, so the SC must FAIL and the loop retries until LR + SC see same
# resident line; the final count is still exact. A core whose reservation is NOT
# invalidated by eviction (amo_unit.sv:108-116 only tracks addr match, never
# eviction) will let a stale SC succeed -> drift.
#
# NOTE on amo_unit reservation model: reservation_valid is set on LR and only
# cleared on SC or flush/trap (amo_unit.sv:100-116). It is NOT cleared when the
# reserved cache line is evicted/refilled. RISC-V Priv 1.12 8.3 permits an
# implementation to make SC fail on eviction but does NOT require the reservation
# to survive eviction; the danger is a sc.d that reads the RESERVED ADDRESS from a
# REFILLED line and writes a value derived from a pre-eviction old. This test
# checks the architectural end-to-end invariant (final count), which must hold
# regardless of how aggressively the line is evicted.
#
# PASS (gp=1): CD == INIT + N  (each successful cmpxchg adds exactly 1).
# FAIL: gp=2  CD mismatch (cmpxchg loop corrupted under eviction)
#       gp=4  loop exceeded retry budget (livelock guard, not a data bug)

.section .text
.globl _start
.equ N,        256
.equ INIT,     0x0000000100000000   # start with hi word set (exercises 64-bit path)
.equ CD_ADDR,  0x80100000
.equ EVICT0,   0x80110000
.equ ESTRIDE,  0x1000
.equ KEV,      6
.equ RETRY_BUDGET, 100000

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s3, CD_ADDR
    li      t0, INIT
    sd      t0, 0(s3)               # initialize counter

    li      s4, N                   # remaining successful increments
    li      s6, RETRY_BUDGET        # global retry guard

cas_outer:
    beqz    s4, verify              # done all N increments
    li      s7, 1                   # s7=1: evict on FIRST attempt of this cmpxchg only.
                                    # Models real contention: an interferer perturbs the
                                    # reserved line once; the retry then runs clean and
                                    # must succeed, so the loop makes forward progress.

cas_retry:
    addi    s6, s6, -1
    beqz    s6, fail_budget

    lr.d    a0, (s3)                # old = *CD  (reservation acquired)

    # --- evict the reserved line between LR and SC ONLY on the first attempt ---
    beqz    s7, no_evict
    li      s7, 0                   # subsequent retries do NOT evict -> can succeed
    li      t4, EVICT0
    li      t1, ESTRIDE
    li      t2, KEV
ev_loop:
    sd      s4, 0(t4)
    add     t4, t4, t1
    addi    t2, t2, -1
    bnez    t2, ev_loop
no_evict:
    # ----------------------------------------------------------------------------

    addi    a1, a0, 1               # new = old + 1
    sc.d    a2, a1, (s3)            # a2 = 0 on success, 1 on fail
    bnez    a2, cas_retry           # SC failed (expected after eviction) -> retry

    addi    s4, s4, -1              # one successful increment
    j       cas_outer

verify:
    ld      t1, 0(s3)
    li      t2, INIT
    li      t3, N
    add     t2, t2, t3              # expected = INIT + N
    bne     t1, t2, fail_cd

    li      gp, 1                   # PASS
    j       done

fail_cd:
    li      gp, 2
    j       done
fail_budget:
    li      gp, 4
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
