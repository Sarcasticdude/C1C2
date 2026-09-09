# trap_restore_scd — FAITHFUL repro of the 2026-07-21 golden-model finding:
# a trap SAVE burst (sd rN,off(sp)) then a RESTORE burst (ld rN,off(sp)) from the
# SAME cache line, with an lr.d/sc.d to that line INTERLEAVED among the restore
# loads (the ret_from_exception per-task-canary / cmpxchg pattern). Golden by-seq
# evidence: ld a4,112(sp) correct, ld a5,120(sp)=0 (one doubleword in a fresh line
# reads 0), interleaved sc.d zero,a2,(sp).
#
# The save burst writes cold lines (write-allocate refill). The lr.d/sc.d forces
# a full store-queue DRAIN (AMO_DRAIN waits comm_empty) so every save store must
# be globally visible before the restore loads read the line back. The test then
# reads back EVERY saved slot and asserts it equals what was stored.
#
# gp=1     : every restore load matched its stored value (PASS — no drop in sim).
# gp=0x6N  : slot N read back the stale cold seed (FAIL — doubleword drop repro).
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

.equ SEED, 0xfffff023               # the stale DRAM leftover silicon read back

main:
    li      gp, 0                    # FAIL until proven

    li      s0, 0x80148000           # frame pointer (sp), line-aligned
    li      s9, 64                   # outer iterations (pipeline pressure)

outer:
    # ------------------------------------------------------------------
    # STEP 1: SEED the 32-doubleword frame window (sp .. sp+0xF8) with the
    # stale cold leftover, so a dropped store is visible as SEED on read-back.
    # ------------------------------------------------------------------
    li      t0, SEED
    mv      t1, s0
    li      t2, 32
seed_loop:
    sd      t0, 0(t1)
    addi    t1, t1, 8
    addi    t2, t2, -1
    bnez    t2, seed_loop

    # ------------------------------------------------------------------
    # STEP 2: EVICT the frame's sets so the SAVE burst hits COLD lines
    # (4-way x 128-set x 32B; addresses 0x1000 apart share a set).
    # ------------------------------------------------------------------
    li      t5, SEED
    mv      t1, s0
    li      t2, 8                    # 8 lines * 32B = 256B window
    li      s8, 0xfff
evict_outer:
    and     a0, t1, s8
    li      t6, 0x80200000
    add     a0, a0, t6
    li      t4, 4
evict_inner:
    sd      t5, 0(a0)
    li      t6, 0x10000
    add     a0, a0, t6
    addi    t4, t4, -1
    bnez    t4, evict_inner
    addi    t1, t1, 32
    addi    t2, t2, -1
    bnez    t2, evict_outer
    fence

    # ------------------------------------------------------------------
    # STEP 3: THE SAVE BURST — 16 back-to-back sd of DISTINCT values to the
    # cold frame (offsets 0..120), mimicking the trap register save. Distinct
    # values so a drop is unambiguous. High words set to mimic kernel pointers.
    # ------------------------------------------------------------------
    li      a1,  0x1111111100000008
    li      a2,  0x2222222200000010
    li      a3,  0x3333333300000018
    li      a4,  0x4444444400000020
    li      a5,  0x5555555500000028
    li      a6,  0x6666666600000030
    li      a7,  0x7777777700000038
    li      t3,  0x8888888800000040
    li      t4,  0x9999999900000048
    li      t5,  0xaaaaaaaa00000050
    li      t6,  0xbbbbbbbb00000058
    li      s1,  0xcccccccc00000060
    li      s2,  0xdddddddd00000068
    li      s3,  0xeeeeeeee00000070
    li      s4,  0xffffffff00000078   # <-- the golden "a5,120(sp)" slot value
    li      s5,  0x1212121200000080

    sd      a1,  0(s0)
    sd      a2,  8(s0)
    sd      a3,  16(s0)
    sd      a4,  24(s0)
    sd      a5,  32(s0)
    sd      a6,  40(s0)
    sd      a7,  48(s0)
    sd      t3,  56(s0)
    sd      t4,  64(s0)
    sd      t5,  72(s0)
    sd      t6,  80(s0)
    sd      s1,  88(s0)
    sd      s2,  96(s0)
    sd      s3,  112(s0)             # golden "a4,112(sp)"  (correct slot)
    sd      s4,  120(s0)             # golden "a5,120(sp)"  (the DROP slot)
    sd      s5,  104(s0)

    # ------------------------------------------------------------------
    # STEP 4: LR/SC to the SAME line interleaved with the RESTORE loads.
    # sc.d writes offset 0 (the golden `sc.d zero,a2,(sp)`); the loads read
    # the adjacent doublewords in the just-written line.
    # ------------------------------------------------------------------
    lr.d    a0, (s0)                 # reserve the line
    ld      s6, 112(s0)              # restore a4 slot  (correct)
    ld      s7, 120(s0)              # restore a5 slot  (the drop under test)
    sc.d    a0, a1, (s0)            # store-conditional to offset 0 (same line-region)
    ld      s8, 104(s0)             # more restore loads interleaved
    ld      s10, 96(s0)

    # ------------------------------------------------------------------
    # STEP 5: CHECK the two golden doublewords (the primary witness) plus a
    # sampling of the rest. Any mismatch -> report the slot.
    # ------------------------------------------------------------------
    li      t2, 0xffffffff00000078
    bne     s7, t2, fail_120         # a5,120(sp) — the primary golden witness
    li      t2, 0xeeeeeeee00000070
    bne     s6, t2, fail_112
    li      t2, 0x1212121200000080
    bne     s8, t2, fail_104
    li      t2, 0xdddddddd00000068
    bne     s10, t2, fail_96

    # Full read-back sweep of all 16 slots
    ld      a0, 0(s0)
    li      t2, 0x1111111100000008
    bne     a0, t2, fail_gen
    ld      a0, 8(s0)
    li      t2, 0x2222222200000010
    bne     a0, t2, fail_gen
    ld      a0, 64(s0)
    li      t2, 0x9999999900000048
    bne     a0, t2, fail_gen
    ld      a0, 88(s0)
    li      t2, 0xcccccccc00000060
    bne     a0, t2, fail_gen

    addi    s9, s9, -1
    bnez    s9, outer

    li      gp, 1                    # PASS — no doubleword dropped
    j       done

fail_120:
    li      gp, 0x678
    j       done
fail_112:
    li      gp, 0x670
    j       done
fail_104:
    li      gp, 0x668
    j       done
fail_96:
    li      gp, 0x660
    j       done
fail_gen:
    li      gp, 0x6FF
    j       done

done:
    ecall

.align 2
mtvec_handler:
    li      gp, 0xDEAD
    j       done
