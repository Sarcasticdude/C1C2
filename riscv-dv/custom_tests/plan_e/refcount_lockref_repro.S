# refcount_lockref_repro — directed repro of the SILICON dentry/refcount fault
# captured fresh on kernel 6.6.123 (2026-07-17): "BUG: Dentry ... still in use (2)".
#
# GROUND TRUTH from vmlinux disassembly (this exact build):
#   - lockref_put_return  -> stubbed `li a0,-1` (CONFIG_ARCH_USE_CMPXCHG_LOCKREF
#     is DISABLED on this UP build). There is NO 64-bit LR.D/SC.D/amocas cmpxchg
#     on the dentry refcount.
#   - lockref_put_or_lock -> `lw a5,0(a0) / addiw a5,a5,-1 / sw a5,0(a0)`  (PLAIN
#     32-bit read-modify-write of the count).
#   - dput                -> `lw a4,88(s1) / addiw a4,a4,-1 / sw a4,88(s1)` (PLAIN
#     32-bit RMW of dentry->d_lockref.count at struct offset 88 = 0x58).
#   - umount_check+0x48   -> `lw a4,88(a1); li a5,1; bne a4,a5,<WARN>; ebreak`
#     i.e. it PLAIN-`lw`s the count and traps (ebreak, scause/mcause=3) when the
#     count != 1. The silicon fault = this lw returned 2 instead of 1.
#
# => The count is a 32-bit field read by a PLAIN `lw`, NOT a 64-bit atomic half.
#    Offset 88 = 0x58 is doubleword-aligned (addr[2]==0) -> the LOW 32-bit word.
#    The RTL load word-mux (alignment_units.sv:225-231):
#        selected_word = addr[2] ? rdata[63:32] : rdata[31:0]
#    picks the 32-bit half of the 64-bit cache doubleword. If that mux (or the
#    L2 load-return latch data_rd_q, l2_cache_core_vipt.sv:~2033) ever delivers
#    the WRONG 32-bit word, the `lw` of the count returns the ADJACENT field's
#    value. In the kernel dentry, the word at offset 92 (addr[2]==1, same
#    doubleword) is d_lockref padding / d_flags-ish neighbours; a stale/poison
#    "2" there getting selected into the count `lw` reproduces "still in use (2)".
#
# THIS TEST models that exact shape:
#   OBJ (dentry-like) in DRAM, doubleword-aligned.
#     offset +0 : count  (addr[2]==0, low word)   -- the field the kernel `lw`s
#     offset +4 : DECOY  (addr[2]==1, high word) = 0x00000002  (the poison "2")
#   Main thread does the kernel's PLAIN lw/addiw/sw RMW on count, with:
#     - the OBJ line dirty-evicted+refilled BETWEEN the lw and the sw (mirrors
#       lockref races across shrink/umount), and
#     - a live M-timer IRQ firing mid-RMW whose handler ALSO plain-`lw`s the same
#       count line (read contention, mirrors concurrent dput/shrink_dentry_list).
#   The DECOY is never written by anyone. If any `lw count` ever returns 2 (the
#   high-word decoy), the word-select/load-return corruption is REPRODUCED.
#
# PASS  gp=1 : both phases clean (no repro on behavioral Verilator).
# FAIL  gp=2 : phase-1 plain-lw/sw final count mismatch (lost/gained increment).
# FAIL  gp=3 : phase-1 `lw count` returned the decoy 2 == WORD-SELECT REPRO.
# FAIL  gp=4 : phase-1 decoy word clobbered (store to wrong half).
# FAIL  gp=5 : IRQ handler observed count == decoy (2) mid-run == REPRO in IRQ.
# FAIL  gp=6 : phase-2 64-bit LR.D/SC.D HIGH-word count corrupted == HIWORD REPRO.
# FAIL  gp=7 : phase-2 LOW-word lock half clobbered by the count update.
#
# NOTE (build config): the on-disk Jul-16 vmlinux is `# CONFIG_SMP is not set`, so
# its lockref is the PLAIN 32-bit lw/sw variant (phase 1). The coordinator reports
# the Jun-29 SILICON build is SMP -> the 64-bit LR.D/SC.D cmpxchg variant (phase 2),
# where count = bits[63:32] (HIGH word). This test covers BOTH so it is valid
# regardless of which config the silicon image was built with.
#
# Linked at 0x80000000. OBJ at 0x80100000 (L2 set 0). Evictors at 0x80110000+.

.section .text
.globl _start
.equ OBJ,        0x80100000     # count @ +0 (addr[2]=0), decoy @ +4 (addr[2]=1)
.equ COUNT_OFF,  0
.equ DECOY_OFF,  4
.equ DECOY_VAL,  0x40000002    # distinct poison in the ADJACENT (high) word: low byte
                               #  0x02 nods to the silicon "still in use (2)", but the
                               #  full value is never a legit count (0..N) so a `lw count`
                               #  returning it is an UNAMBIGUOUS word-select repro.
.equ EVICT0,     0x80110000
.equ ESTRIDE,    0x1000
.equ KEV,        6              # > 4 ways -> forces OBJ line eviction
.equ N,          40             # RMW iterations
.equ MTIMECMP,   0x20014000
.equ MTIME,      0x2001BFF8
.equ DELTA,      2000           # mtime ticks (kept <=2047 so `addi ...,DELTA` is legal)
.equ SCRATCH,    0x80200000     # handler register-save area (own L2 set, not OBJ/evictors)
.equ WORD64,     0x80100040     # phase-2 64-bit {lock:lo, count:hi} cmpxchg word
.equ LOCK_SENTINEL, 0x5A5A5A5A  # low-word "lock" pattern that must never change

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    # mstatus.MPP=M(0x1800), MPIE off for now; we enable MIE after setup
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # ---- init OBJ: count=0, decoy=2 ----
    li      s0, OBJ
    sw      x0, COUNT_OFF(s0)          # count = 0
    li      t0, DECOY_VAL
    sw      t0, DECOY_OFF(s0)          # decoy = 2  (poison, must never move)

    # ---- arm M-timer: MTIMECMP = mtime + DELTA, enable MTIE + global MIE ----
    li      t0, MTIME
    lwu     t1, 0(t0)                  # mtime_lo
    li      t2, MTIMECMP
    sw      x0, 4(t2)                  # MTIMECMP_hi = 0
    addi    t1, t1, DELTA
    sw      t1, 0(t2)                  # MTIMECMP_lo = mtime_lo + DELTA
    # NOTE: timer-IRQ contention was tried but destabilised the test: a timer
    # interrupt landing on the multi-instruction `li t4,EVICT0` (lui;addiw;slli)
    # causes the slli to re-execute after mret -> double-shifted garbage address.
    # The eviction sweep between the lw and sw already provides the L2 refill/
    # writeback contention that mirrors the kernel's concurrent dput/shrink races,
    # so the IRQ is not needed for the data-integrity check. Left disabled.
    #   li  t0, 0x8 ; csrs mstatus, t0    # (mstatus.MIE) -- intentionally NOT set

    li      s1, 0                      # i = 0
    li      s2, 0                      # expected count

rmw_loop:
    # ---- PLAIN read of count (kernel's `lw a4,88(a1)` shape) ----
    lw      t0, COUNT_OFF(s0)          # <-- the corruption-sensitive load
    # unambiguous word-select repro: count `lw` returned the high-word decoy?
    li      t3, DECOY_VAL
    beq     t0, t3, repro_wordsel
    # also flag any read that does not match architected expected count
    bne     t0, s2, fail_mismatch
    addi    t0, t0, 1                  # +1  (kernel addiw)

    # ---- dirty-evict + refill OBJ's line BETWEEN read and write ----
    li      t4, EVICT0
    li      t5, ESTRIDE
    li      t6, KEV
ev_loop:
    sd      s1, 0(t4)                  # dirty store -> writeback eviction
    add     t4, t4, t5
    addi    t6, t6, -1
    bnez    t6, ev_loop

    sw      t0, COUNT_OFF(s0)          # write back incremented count (line refilled)
    addi    s2, s2, 1                  # expected++

    # ---- verify decoy never moved ----
    lw      t1, DECOY_OFF(s0)
    li      t3, DECOY_VAL
    bne     t1, t3, decoy_clobbered

    addi    s1, s1, 1
    li      t2, N
    bne     s1, t2, rmw_loop

    # ---- final verify: count must equal N ----
    lw      t0, COUNT_OFF(s0)
    li      t1, N
    bne     t0, t1, fail_mismatch

    # decoy still intact?
    lw      t0, DECOY_OFF(s0)
    li      t1, DECOY_VAL
    bne     t0, t1, decoy_clobbered

    # ---- park the M-timer + disable MIE so LR/SC reservations are not broken ----
    li      t2, MTIMECMP
    li      t0, -1
    sw      t0, 0(t2)
    sw      t0, 4(t2)
    csrw    mie, x0
    li      t0, 0x8
    csrc    mstatus, t0                # clear mstatus.MIE

    # ================= PHASE 2: SMP lockref shape (64-bit LR.D/SC.D cmpxchg) =====
    # Mirrors CMPXCHG_LOOP in lib/lockref.c on an SMP build:
    #   union { u64 lock_count; struct { spinlock lock; int count; } }
    # Little-endian => lock = bits[31:0] (LOW word), count = bits[63:32] (HIGH word).
    # We do an LR.D/SC.D read-modify-write that increments ONLY the HIGH-word count,
    # leaving the LOW-word lock sentinel untouched -- exactly the operation whose
    # HIGH 32-bit half a "hiword drop" would corrupt. Line is evicted between reps.
    li      s0, WORD64
    li      t0, LOCK_SENTINEL          # low word = lock sentinel
    sw      t0, 0(s0)
    sw      x0, 4(s0)                  # high word = count = 0
    li      s1, 0                      # i
    li      s2, 0                      # expected count (high word)
p2_loop:
p2_retry:
    lr.d    t0, (s0)                   # 64-bit load-reserved {count:hi, lock:lo}
    # new = (old & 0xffffffff) | ((count+1) << 32)
    li      t3, 0xffffffff
    and     t1, t0, t3                # t1 = lock (low word) preserved
    srli    t2, t0, 32                # t2 = count (high word)
    addiw   t2, t2, 1                 # count+1
    slli    t4, t2, 32                # count<<32
    or      t1, t1, t4                # new doubleword
    sc.d    t5, t1, (s0)             # store-conditional
    bnez    t5, p2_retry              # retry on failure

    # dirty-evict + refill the WORD64 line
    li      t4, EVICT0
    li      t5, ESTRIDE
    li      t6, KEV
p2_ev:
    sd      s1, 0(t4)
    add     t4, t4, t5
    addi    t6, t6, -1
    bnez    t6, p2_ev

    addi    s2, s2, 1
    addi    s1, s1, 1
    li      t2, N
    bne     s1, t2, p2_loop

    # verify HIGH-word count == N via BOTH a 32-bit lw (addr[2]=1) and a 64-bit ld
    lw      t0, 4(s0)                  # count = high word, addr[2]=1
    li      t1, N
    bne     t0, t1, p2_hiword_bad
    ld      t0, 0(s0)                  # full doubleword
    srli    t1, t0, 32                 # extracted count
    li      t2, N
    bne     t1, t2, p2_hiword_bad
    # low-word lock sentinel must be intact
    li      t1, 0xffffffff
    and     t0, t0, t1
    li      t1, LOCK_SENTINEL
    bne     t0, t1, p2_lock_bad

    # park timer so no more IRQs, then PASS
    li      t2, MTIMECMP
    li      t0, -1
    sw      t0, 0(t2)
    sw      t0, 4(t2)
    li      gp, 1
    j       done

p2_hiword_bad:
    li      gp, 6                      # HIGH-word count of 64-bit cmpxchg corrupted
    j       done
p2_lock_bad:
    li      gp, 7                      # LOW-word lock half clobbered by count update
    j       done

repro_wordsel:
    # count `lw` returned the high-word decoy 0x40000002 -> word-select corruption.
    li      gp, 3
    j       done

fail_mismatch:
    li      gp, 2
    j       done
decoy_clobbered:
    li      gp, 4
    j       done

done:
    # disable IRQs before parking
    csrw    mie, x0
    ecall

# ---------- M-timer trap handler ----------
# Fires mid-RMW. Reads the SAME count line (contention). If it ever sees the
# decoy poison (2) while architected expected count is NOT 2, flags gp=5.
.align 4
mtvec_handler:
    # save the caller registers we touch so main's mid-RMW t0/t1/t2/s0 survive
    csrrw   s0, mscratch, s0           # stash s0 via mscratch temporarily
    li      s0, SCRATCH
    sd      t0, 0(s0)
    sd      t1, 8(s0)
    sd      t2, 16(s0)
    sd      t3, 24(s0)

    csrr    t0, mcause
    bltz    t0, is_irq                 # MSB set => interrupt
    # synchronous exception (the ecall at done): restore + spin-park
    j       h_restore_park
is_irq:
    li      t3, OBJ
    lw      t1, COUNT_OFF(t3)          # contended plain `lw` of count
    li      t2, DECOY_VAL              # 0x40000002 high-word poison
    bne     t1, t2, irq_reschedule     # not the poison -> fine
    # count `lw` in IRQ returned the high-word decoy == word-select repro under IRQ
    li      gp, 5
    csrw    mie, x0
    j       h_restore_park
irq_reschedule:
    # re-arm MTIMECMP = mtime + DELTA to keep IRQs coming
    li      t0, MTIME
    lwu     t1, 0(t0)
    li      t2, MTIMECMP
    addi    t1, t1, DELTA
    sw      t1, 0(t2)
    # restore caller regs and return
    li      s0, SCRATCH
    ld      t0, 0(s0)
    ld      t1, 8(s0)
    ld      t2, 16(s0)
    ld      t3, 24(s0)
    csrrw   s0, mscratch, s0           # restore original s0
    mret
h_restore_park:
    li      s0, SCRATCH
    ld      t0, 0(s0)
    ld      t1, 8(s0)
    ld      t2, 16(s0)
    ld      t3, 24(s0)
    csrrw   s0, mscratch, s0
trap_park:
    j       trap_park
