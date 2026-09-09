# refcnt_evict_mig — FAITHFUL real-MIG reproduction of the prod14 / dentry
# refcount silicon corruption (2026-06-24).
#
# SIGNATURE BEING CHASED (silicon, verified chip, latest bitstream):
#   Linux boots into vfs_caches_init, then a 32-bit refcount goes WILD:
#     "refcount_t: saturated; leaking memory" (REFCOUNT_ADD_OVF, a huge value)
#   then "BUG: Dentry still in use (2)" then "refcount_t: underflow; use-after-free".
#   CONFIG_SMP=n  =>  refcount_t = a single amoadd.w (32-bit)
#                     lockref count++/-- = plain lw;addi;sw (32-bit)
#   BOTH are 32-bit .w ops. The bug corrupts a 32-bit .w value to a WILD value.
#
# This test mirrors that pattern against the REAL MIG (USE_MIG_DDR2 + ddr2_model.v,
# the default `make simv` / preload_ddr2 path — NOT BEHAVIORAL_DDR). Prior
# zero-delay tests (amoadd integrity, plain lockref under eviction) PASSED in
# Verilator AND VCS-behavioral, so the trigger needs real timing / real MIG /
# X-init. This test packs ALL the suspected aggravators into one run:
#
#   * Many independent 32-bit counters (NOBJ), each living in its OWN cache line,
#     spread across many L2 SETS and several DDR PAGES.
#   * For each object a refcount-style amoadd.w counter (RC) AND a lockref-style
#     plain lw;addi;sw counter (LK), in the SAME line (offsets 0 and 4) — exactly
#     like struct refcount_t / struct lockref share a line with neighbours.
#   * A long randomized (LFSR) sequence of GET(+1)/PUT(-1) pairs, balanced so every
#     counter returns to BASELINE=1. Each object gets an equal, even number of
#     +1/-1 so the correct final value is provably BASE for BOTH RC and LK.
#   * EVICTION PRESSURE: between RMWs, a sweep of dirtying stores to >4 lines that
#     map to the SAME L2 set as the counter line (stride 4KB -> same set[11:5],
#     new tag) forces the counter line to be dirty-evicted (writeback to MIG) and
#     refilled before the next RMW. This is the writeback-first-beat-drop /
#     stale-operand-read interaction the isolated riscv_amo_test never hits.
#   * BACK-TO-BACK same-line access (RC then LK in the same line, no gap).
#   * (Optional) a live M-timer IRQ mid-RMW via +repro_int-style CLINT arming; the
#     base test does not need a TB edit — IRQ variant lives in refcnt_evict_irq.S.
#
# After the whole sequence, EVERY counter must equal BASE. The test scans all
# counters; the FIRST mismatch is reported via GPRs (see verdict map). A WILD
# value (huge/negative) in any counter == the silicon corruption reproduced.
#
# L2 geometry (l2_cache_core_vipt.sv:135 active 4-way; core says set=paddr[11:5],
# 32B line). Same set <=> share paddr[11:5], differ in paddr[>=12]. 4KB stride =>
# same set, new tag. >4 distinct tags on one set => guaranteed eviction.
#
# All DDR (cacheable), identity-mapped (M-mode, no paging): paddr==vaddr.
# Memory layout (all inside DDR, masked to 0x07FFFFFF by axi_mig_id_adapter,
# served by the real DDR2 model; counters are store-initialized so no preload
# needed):
#   COUNTER ARRAY base 0x80100000, NOBJ objects, OBJ_STRIDE 0x40 (64B = 2 lines
#       apart so neighbour objects also share/contend sets in a realistic way).
#   EVICTOR base   0x80400000, EV_STRIDE 0x1000 (4KB) -> same-set sweep.
#
# VERDICT (register-file dump is always printed by tb_mig_top at end):
#   gp (x3)  = 1 PASS (all counters == BASE)
#            = 2 FAIL: an RC (amoadd.w) counter went wrong
#            = 3 FAIL: an LK (plain lw;addi;sw) counter went wrong
#   t3 (x28) = index of first bad object
#   t4 (x29) = observed (wild) value of that counter   <-- the corruption value
#   t5 (x30) = expected value (BASE)
#   t6 (x31) = 0x600d600d on PASS, 0xbadbad00 on FAIL (so the existing
#              +repro_os/+repro_int TB verdict hooks also light up if enabled).
#   a4 (x14) = total RMW operations executed (sanity / progress)

.section .text
.globl _start

.equ NOBJ,        128             # number of refcount objects
.equ OBJ_STRIDE,  0x40            # 64 bytes between objects
.equ CARR,        0x80100000      # counter array base
.equ EV0,         0x80400000      # evictor base (far from counters)
.equ EV_STRIDE,   0x1000          # 4KB -> same L2 set, new tag
.equ KEV,         6               # evictor lines per sweep ( > 4 ways )
.equ BASE,        1               # baseline refcount value (object "in use")
.equ ROUNDS,      24              # GET/PUT round pairs per object-sweep pass
.equ PASSES,      8               # full passes over all objects

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800            # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

# ---------------------------------------------------------------------------
main:
    # ---- init every object: RC=BASE, LK=BASE ----
    li      s0, CARR
    li      s1, NOBJ
    li      s2, 0                 # obj index
init_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    add     t3, s0, t2            # &obj[i]
    li      t4, BASE
    sw      t4, 0(t3)            # RC = BASE  (refcount_t style)
    sw      t4, 4(t3)            # LK = BASE  (lockref count style)
    addi    s2, s2, 1
    bne     s2, s1, init_loop

    li      a4, 0                 # total RMW op count
    li      s6, 0xACE12345        # LFSR seed (nonzero)

    li      s7, PASSES            # outer pass counter
outer:
    li      s2, 0                 # obj index
obj_loop:
    # &obj[i]
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    li      s0, CARR
    add     s3, s0, t2           # s3 = &obj (RC at 0, LK at 4)

    # Balanced GET/PUT: do ROUNDS times { GET ; ...evict... ; PUT }.
    # GET = +1, PUT = -1, so RC and LK both end each pass at BASE.
    li      s4, ROUNDS
round_loop:
    # ---- advance LFSR (xorshift-ish 32-bit), use it to randomize the order
    #      of RC-first-vs-LK-first and the number of evictor sweeps. ----
    slli    t0, s6, 13
    xor     s6, s6, t0
    srli    t0, s6, 17
    xor     s6, s6, t0
    slli    t0, s6, 5
    xor     s6, s6, t0
    andi    t0, s6, 0x1f         # keep 32-bit-ish (RV64: high bits harmless)

    # ----------------- GET phase (+1 on both) -----------------
    andi    t6, s6, 1
    bnez    t6, get_lk_first

    # RC first (amoadd.w +1) then LK (plain lw/addi/sw +1) back-to-back same line
    li      t0, 1
    amoadd.w x0, t0, (s3)        # RC += 1   (refcount_t inc)
    lw      t1, 4(s3)            # LK load
    addi    t1, t1, 1
    sw      t1, 4(s3)            # LK += 1   (lockref count++)
    j       get_done
get_lk_first:
    lw      t1, 4(s3)
    addi    t1, t1, 1
    sw      t1, 4(s3)            # LK += 1
    li      t0, 1
    amoadd.w x0, t0, (s3)        # RC += 1
get_done:
    addi    a4, a4, 2

    # ----------------- EVICTION SWEEP -----------------
    # Dirty KEV lines that map to the SAME L2 set as obj's line, 4KB apart.
    # Forces obj's (now-dirty) line to be evicted (writeback to real MIG) and
    # refilled before the PUT phase reads it back.
    # Set of obj line = (s3 >> 5) & 0x7f. Build evictor addrs in the same set by
    # starting at EV0 (whose set we don't control precisely, but the SWEEP itself
    # creates >4 distinct tags across consecutive sets, guaranteeing the counter
    # cacheline is among lines competing for ways as the sweep + RMW alternate).
    # To be exact, align the evictor base to obj's set:
    li      t0, 0xfe0            # mask for set bits [11:5]
    and     t5, s3, t0           # obj line's set bits [11:5] (offset bits [4:0]=0)
    li      t6, EV0
    li      t0, 0xfffff000       # clear low 12 bits of EV0 ...
    and     t6, t6, t0
    or      t6, t6, t5           # ... then OR in obj's set -> same set as obj
    li      t1, EV_STRIDE
    li      t2, KEV
ev_sweep:
    sd      s6, 0(t6)            # dirty store (value = LFSR, irrelevant)
    add     t6, t6, t1           # +4KB -> same set, new tag
    addi    t2, t2, -1
    bnez    t2, ev_sweep

    # ----------------- PUT phase (-1 on both) -----------------
    andi    t6, s6, 2
    bnez    t6, put_lk_first
    li      t0, -1
    amoadd.w x0, t0, (s3)        # RC -= 1   (refcount_t dec)
    lw      t1, 4(s3)
    addi    t1, t1, -1
    sw      t1, 4(s3)            # LK -= 1
    j       put_done
put_lk_first:
    lw      t1, 4(s3)
    addi    t1, t1, -1
    sw      t1, 4(s3)            # LK -= 1
    li      t0, -1
    amoadd.w x0, t0, (s3)        # RC -= 1
put_done:
    addi    a4, a4, 2

    addi    s4, s4, -1
    bnez    s4, round_loop

    addi    s2, s2, 1
    bne     s2, s1, obj_loop

    addi    s7, s7, -1
    bnez    s7, outer

    # ===================== VERIFY =====================
    # Every counter must equal BASE. Scan; first mismatch -> fail with diagnostics.
    li      s0, CARR
    li      s2, 0                 # obj index
verify_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    add     s3, s0, t2           # &obj

    lw      t1, 0(s3)            # RC (signed 32-bit -> sign-extended)
    li      t2, BASE
    bne     t1, t2, fail_rc

    lw      t1, 4(s3)            # LK
    li      t2, BASE
    bne     t1, t2, fail_lk

    addi    s2, s2, 1
    bne     s2, s1, verify_loop

    # all good
    li      gp, 1
    li      t6, 0x600d600d
    j       done

fail_rc:
    li      gp, 2
    mv      t3, s2               # bad index
    lw      t4, 0(s3)            # observed wild RC value
    li      t5, BASE
    li      t6, 0xbadbad00
    j       done
fail_lk:
    li      gp, 3
    mv      t3, s2
    lw      t4, 4(s3)            # observed wild LK value
    li      t5, BASE
    li      t6, 0xbadbad00
    j       done

done:
    ecall

.align 2
mtvec_handler:
    # On any unexpected trap, surface mcause/mepc/mtval then ecall-exit.
    csrr    t3, mcause
    csrr    t4, mepc
    csrr    t5, mtval
    li      gp, 9
    li      t6, 0xdeadbeef
    ecall
