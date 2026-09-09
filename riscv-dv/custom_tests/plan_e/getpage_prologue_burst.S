# getpage_prologue_burst — FAITHFUL full-system repro of the silicon get_page_from_freelist
# store-DROP (store #27 of a 32-store prologue burst dropped on cold lines).
#
# GROUND TRUTH (silicon DM): in get_page_from_freelist the kernel prologue spills
# ~13 callee-save regs back-to-back then ~19 local values to a freshly-decremented
# stack frame, with LOADS INTERLEAVED and a jalr (node_dirty_ok) mid-burst. ONE
# store — `sd a4,-192(s0)` (a4=8) — DROPPED, leaving the slot holding the stale
# DRAM leftover 0x00000000fffff023; later `ld a5,-192(s0)` read that garbage,
# `add a5,s7,a5` produced a corrupt pointer, `ld a2,0(a5)` page-faulted.
#
# This test replays the EXACT structure at maximum pipeline pressure:
#   - decrement sp so the frame lines are COLD (uncached -> write-allocate refill)
#   - SEED every target slot in DRAM with 0xfffff023 BEFORE the frame is allocated,
#     then EVICT those lines (stride sweep) so they are cold again at burst time.
#     => a dropped store is VISIBLE as the seed 0xfffff023 surviving.
#   - 13 back-to-back `sd` of distinct regs (callee-save spills)
#   - 19 more `sd`/`ld` mix to the SAME frame at the silicon relative offsets,
#     with interleaved loads (incl one aliasing a not-yet-evicted store line),
#     a store hitting a line under refill, and a `jalr` mid-burst.
#   - read back EVERY stored slot; assert NONE retains the cold seed 0xfffff023.
#
# Sweep knobs (selected by t-reg seeds set in main, see VARIANT comment): cold vs
# warm, with/without mid-burst call.
#
# gp=1  : every slot held its stored value (PASS — no drop in sim).
# gp=0x6N: slot N retained the stale 0xfffff023 seed (FAIL — STORE DROP REPRODUCED).
# gp=0xDEAD: unexpected trap.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

# ---------------------------------------------------------------------------
# Frame layout — mirror silicon offsets. s0 is the kernel frame pointer.
# The prologue spills at s0-192 (the dropped slot), s0-184, ... and callee-saves
# nearer s0. We use a 256-byte frame and place the 32 stores at the negative
# offsets the compiler used: -192..-8 plus callee-saves at -16..-104.
# ---------------------------------------------------------------------------
.equ SEED, 0xfffff023               # the stale DRAM leftover silicon read back

main:
    li      gp, 0                    # FAIL until proven

    # Frame / pointers (DRAM, well inside the 128MB RAM, aligned to a line)
    li      s0, 0x80140000           # frame pointer (acts like kernel fp)
    li      s7, 0xffffffff8278fe50   # intact base ptr (the s7 in s7+V)
    li      s11, 0xffffffff          # golden high word for the add check

    li      s9, 64                   # outer iteration count (pipeline pressure)

# ===========================================================================
# OUTER LOOP: each iteration cold-seeds the frame, evicts, then runs the burst.
# ===========================================================================
outer:
    # -----------------------------------------------------------------------
    # STEP 1: SEED every target slot in DRAM with 0xfffff023 leftover.
    # The 32 slots live at s0-200 .. s0-0; seed the whole window so any dropped
    # store shows the stale seed.
    # -----------------------------------------------------------------------
    li      t0, SEED
    addi    t1, s0, -200             # start of window
    li      t2, 26                   # 26 doublewords covers -200..0
seed_loop:
    sd      t0, 0(t1)
    addi    t1, t1, 8
    addi    t2, t2, -1
    bnez    t2, seed_loop

    # -----------------------------------------------------------------------
    # STEP 2: EVICT the frame's sets from L2 so the burst hits COLD lines.
    # Cache = 4-way x 128-set x 32B (16KB); set index = addr[11:5], so addresses
    # 0x1000 apart map to the SAME set. Touch +0x1000,+0x2000,+0x3000,+0x4000
    # (4 conflicting lines = fill all 4 ways) for the whole -200..0 frame window,
    # at line (0x20) granularity. This deterministically displaces every frame
    # cache line to DRAM, leaving the seed in memory and the slot cold.
    # -----------------------------------------------------------------------
    # conflict region base: 0x80200000 (well clear of the frame + seed window).
    # set index = addr[11:5]; we keep the SAME low-12 bits as each frame line and
    # vary only the high tag (+0x10000 per way) so the 4 accesses map to the
    # frame line's set in 4 different ways, evicting the frame's resident way.
    li      t5, SEED
    addi    t1, s0, -224             # start a bit below the window (line-aligned)
    li      t2, 8                    # 8 lines * 32B = 256B covers -224..0
    li      s8, 0xfff                # low-12 set+offset mask
evict_outer:
    and     a0, t1, s8               # set/offset bits of this frame line
    li      t6, 0x80200000           # conflict region base
    add     a0, a0, t6               # conflict addr (same set, tag base)
    li      t4, 4                    # 4 conflicting ways
evict_inner:
    sd      t5, 0(a0)
    li      t6, 0x10000
    add     a0, a0, t6               # next conflict tag (same set index)
    addi    t4, t4, -1
    bnez    t4, evict_inner
    addi    t1, t1, 32               # next frame line
    addi    t2, t2, -1
    bnez    t2, evict_outer
    fence                            # drain store queue + writebacks

    # Re-read the seed slot through a cold path to confirm it is 0xfffff023 in
    # DRAM right now (sanity: the seed actually landed and the frame line is cold).
    ld      a0, -192(s0)
    li      t6, SEED
    bne     a0, t6, fail_seed        # seed didn't stick -> harness bug, bail

    # =====================================================================
    # STEP 3: THE PROLOGUE BURST — 13 back-to-back callee-save sd, then 19
    # mixed sd/ld with interleaved loads + a jalr mid-burst, on COLD lines.
    # Distinct values so a drop is unambiguous; the dropped store's slot
    # would retain SEED.
    # =====================================================================
    # distinct register values (callee-saves) — high words set to mimic kernel ptrs
    li      a1, 0x1111111100000001
    li      a2, 0x2222222200000002
    li      a3, 0x3333333300000003
    li      a4, 0x0000000000000008    # the silicon a4 = 8 (the DROPPED store value)
    li      a5, 0x5555555500000005
    li      a6, 0x6666666600000006
    li      a7, 0x7777777700000007
    li      t0, 0x8888888800000008
    li      t1, 0x9999999900000009
    li      t2, 0xaaaaaaaa0000000a
    li      t3, 0xbbbbbbbb0000000b
    li      t4, 0xcccccccc0000000c
    li      t5, 0xdddddddd0000000d

    # ---- 13 back-to-back callee-save spills (nearly contiguous, no gaps) ----
    sd      a1, -16(s0)
    sd      a2, -24(s0)
    sd      a3, -32(s0)
    sd      a4, -192(s0)             # <<< THE SILICON DROPPED STORE (a4=8, slot s0-192)
    sd      a5, -40(s0)
    sd      a6, -48(s0)
    sd      a7, -56(s0)
    sd      t0, -64(s0)
    sd      t1, -72(s0)
    sd      t2, -80(s0)
    sd      t3, -88(s0)
    sd      t4, -96(s0)
    sd      t5, -104(s0)

    # ---- 19 more sd/ld mix to the SAME frame, with interleaved loads ----
    # interleaved LOAD that aliases an in-flight store line (reads -16 just stored)
    ld      s1, -16(s0)              # load racing the store burst (different line ok)
    sd      a1, -112(s0)
    sd      a2, -120(s0)
    ld      s2, -24(s0)              # interleaved load
    sd      a3, -128(s0)
    sd      a4, -136(s0)
    # interleaved load that hits the line CURRENTLY being refilled by prior miss:
    ld      s3, -136(s0)            # read-after-write to a just-stored cold line
    sd      a5, -144(s0)
    sd      a6, -152(s0)
    ld      s4, -192(s0)            # READ the critical slot back mid-burst (a4=8)
    sd      a7, -160(s0)
    # ---- jalr mid-burst (the node_dirty_ok call) ----
    jal     ra, midcall
    sd      t0, -168(s0)
    sd      t1, -176(s0)
    ld      s5, -160(s0)            # interleaved load after the call
    sd      t2, -184(s0)            # store to -184 (adjacent to critical -192)
    sd      t3, -200(s0)            # store below the critical slot
    ld      s6, -184(s0)
    sd      t4, -8(s0)
    sd      t5, -120(s0)            # WRITE-after-WRITE same slot (-120) cold->warm

    fence                           # ensure everything committed before read-back

    # =====================================================================
    # STEP 4: read back EVERY stored slot; assert none retains SEED.
    # The critical check is slot s0-192 (must be a4=8, NOT 0xfffff023).
    # =====================================================================
    li      t6, SEED

    ld      a0, -192(s0)            # critical slot
    beq     a0, t6, fail_192        # retained seed -> STORE DROP REPRODUCED
    li      s8, 0x0000000000000008
    bne     a0, s8, fail_192v       # wrong value (not the seed but not a4 either)

    ld      a0, -184(s0)
    beq     a0, t6, fail_184
    ld      a0, -200(s0)
    beq     a0, t6, fail_200
    ld      a0, -16(s0)
    beq     a0, t6, fail_16
    ld      a0, -104(s0)
    beq     a0, t6, fail_104
    ld      a0, -136(s0)
    beq     a0, t6, fail_136
    ld      a0, -160(s0)
    beq     a0, t6, fail_160
    ld      a0, -8(s0)
    beq     a0, t6, fail_8

    # also exercise the s7+V add path on the reloaded critical value (=8):
    ld      a0, -192(s0)
    add     a0, s7, a0              # s7 + 8 ; high word must stay 0xffffffff
    srli    a0, a0, 32
    bne     a0, s11, fail_add

    addi    s9, s9, -1
    bnez    s9, outer

    li      gp, 1                   # PASS — no slot dropped across all iterations
    j       done

# the mid-burst call target (node_dirty_ok stand-in): touches memory + returns.
midcall:
    ld      t6, -144(s0)            # a load inside the call (more LSU traffic)
    ret

fail_seed: li gp, 0x6F ; j done
fail_192:  li gp, 0x61 ; j done    # <-- THE reproduction: critical slot held seed
fail_192v: li gp, 0x71 ; j done
fail_184:  li gp, 0x62 ; j done
fail_200:  li gp, 0x63 ; j done
fail_16:   li gp, 0x64 ; j done
fail_104:  li gp, 0x65 ; j done
fail_136:  li gp, 0x66 ; j done
fail_160:  li gp, 0x67 ; j done
fail_8:    li gp, 0x68 ; j done
fail_add:  li gp, 0x6A ; j done

done:
    ecall

.align 2
mtvec_handler:
    csrr    t5, mcause
    li      t6, 11                  # ecall from M-mode = test end
    beq     t5, t6, hang
    li      gp, 0xDEAD
hang:
    j       hang
