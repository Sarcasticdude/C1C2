# vm_adv_mega_split.S
# ============================================================================
# ADVANCED sv39 directed test — MEGAPAGE vs 4 KiB re-map, stale-TLB detection.
#
# Same VA window (0x40000000) is FIRST mapped as a 2 MiB megapage (L1 leaf) to
# PA_A=0x84000000, exercised, then RE-MAPPED to a 4 KiB leaf table pointing at a
# DIFFERENT PA_B=0x86000000, with an sfence.vma in between. The test proves the
# core does NOT keep using the stale megapage translation after the flush.
#
# Physical layout (code/PT via identity gigapage at root[2]):
#   PA_A = 0x84000000  megapage-backed store target (phase 1)
#   PA_B = 0x86000000  4 KiB-leaf-backed store target (phase 2)
#   PA_B is PRE-SEEDED with a sentinel via the identity gigapage so that after
#   the remap a read of VA 0x40000000 MUST return the sentinel (new translation)
#   and MUST NOT return cookieA (which would mean a stale megapage TLB entry).
#
# All cookies have NONZERO upper 32 bits (hiword-drop detection).
#
# gp (x3):
#   gp=1     PASS — megapage worked, remap took effect, no stale translation,
#            old PA untouched, all high words intact.
#   gp=5     STALE TRANSLATION REPRO — VA still read cookieA after remap+sfence.
#   gp=0x5D  hiword-drop repro (a load's high word came back zero).
#   gp=3     phase-1 megapage round-trip mismatch.
#   gp=6     phase-2 4 KiB round-trip mismatch (or post-remap read != sentinel).
#   gp=7     PA_A got clobbered by the phase-2 write (aliasing bug).
#   gp=2     S-mode never entered.  gp=4  unexpected M trap.
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 0
    mret

main:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    li      s0, 0x80100000          # ROOT
    li      s1, 0x80101000          # L1
    li      s2, 0x80103000          # L0 (built now, installed in phase 2)

    # root[2] = identity gigapage (code/PT)
    li      t0, 0x200000CF
    sd      t0, 16(s0)
    # root[1] = ptr -> L1
    li      t0, 0x20040401          # (0x80101<<10)|1
    sd      t0, 8(s0)
    # L1[0] = 2 MiB megapage -> PA_A 0x84000000   (phase-1 mapping)
    li      t0, 0x210000CF          # (0x84000<<10)|0xCF
    sd      t0, 0(s1)
    # Pre-build L0 (used in phase 2): L0[0]->PA_B 0x86000000, L0[1]->0x86001000
    li      t0, 0x218000CF          # (0x86000<<10)|0xCF
    sd      t0, 0(s2)
    li      t0, 0x218004CF          # (0x86001<<10)|0xCF
    sd      t0, 8(s2)

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satp MODE=8 PPN=0x80100
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, smode_entry
    csrw    mepc, t0
    li      gp, 2
    mret

smode_entry:
    li      s3, 0x40000000          # the VA window under test
    li      s4, 0x84000000          # PA_A via identity gigapage
    li      s5, 0x86000000          # PA_B via identity gigapage
    li      s6, 0x80101000          # &L1[0] (identity) — for the remap

    # ---- Pre-seed PA_B (via identity) with a distinct sentinel ----
    li      s7, 0x5555AAAA00000001  # sentinelB (nonzero hi)
    sd      s7, 0(s5)

    # ---- Phase 1: megapage active. Write cookieA through VA window. ----
    li      s8, 0xAAAA0000BBBB0002  # cookieA (nonzero hi)
    sd      s8, 0(s3)
    ld      t0, 0(s3)
    srli    t1, t0, 32
    beqz    t1, repro_hi            # high word dropped?
    bne     t0, s8, fail3
    # confirm it physically landed at PA_A
    ld      t0, 0(s4)
    bne     t0, s8, fail3

    # ---- Re-map VA window: L1[0] megapage -> pointer to L0 (4 KiB leaves) ----
    li      t0, 0x20040C01          # (0x80103<<10)|1  ptr -> L0
    sd      t0, 0(s6)
    sfence.vma                      # THE flush: stale megapage entry must die

    # ---- Phase 2: read VA window. Must see sentinelB, NOT cookieA. ----
    ld      t0, 0(s3)
    beq     t0, s8, fail_stale      # still cookieA -> STALE megapage translation
    bne     t0, s7, fail6           # must be the sentinel from PA_B

    # write cookieB through the (now 4 KiB) VA window
    li      s9, 0xCAFE0000F00D0003  # cookieB (nonzero hi)
    sd      s9, 0(s3)
    ld      t0, 0(s3)
    srli    t1, t0, 32
    beqz    t1, repro_hi
    bne     t0, s9, fail6

    # PA_A must be UNTOUCHED by the phase-2 write (no aliasing to old PA)
    ld      t0, 0(s4)
    bne     t0, s8, fail7
    # PA_B must now hold cookieB
    ld      t0, 0(s5)
    bne     t0, s9, fail6

    # Second 4 KiB page (L0[1], VA +0x1000 -> PA_B+0x1000) round-trip
    li      t2, 0x40001000
    li      s10, 0x1234000056780004  # nonzero hi
    sd      s10, 0(t2)
    ld      t0, 0(t2)
    srli    t1, t0, 32
    beqz    t1, repro_hi
    bne     t0, s10, fail6

    li      gp, 1
    ecall

fail_stale: li gp, 5  ; ecall
repro_hi:   li gp, 0x5D; ecall
fail3:      li gp, 3  ; ecall
fail6:      li gp, 6  ; ecall
fail7:      li gp, 7  ; ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, spin
    li      t5, 5
    beq     gp, t5, spin
    li      t5, 0x5D
    beq     gp, t5, spin
    li      t5, 3
    beq     gp, t5, spin
    li      t5, 6
    beq     gp, t5, spin
    li      t5, 7
    beq     gp, t5, spin
    li      gp, 4
spin:
    j       spin
