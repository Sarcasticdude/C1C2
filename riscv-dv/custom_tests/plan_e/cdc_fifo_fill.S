# cdc_fifo_fill — saturate the axi_cdc gray-FIFOs (depth 2**LogDepth=16) by issuing
# the tightest possible back-to-back DRAM line-fills and writebacks, then verify.
#
# Mechanism to FILL the FIFOs: the core is at core_clk (ui_clk/4) and DRAM is at
# ui_clk. The src(core)->dst(mig) AW/W/AR FIFOs fill when the core pushes faster
# than mig drains — but mig is FASTER here, so to build occupancy we rely on the
# behavioral DRAM's multi-cycle CAS + the L2 issuing 4-beat bursts. The B/R
# response FIFOs (mig push -> core pop) are the ones that build occupancy: mig
# returns beats fast, core pops slow (4x slower) -> R FIFO can fill toward full.
# That exercises the FULL flag (src_ready / not-full) on the mig side and the
# pessimistic pointer-sync full/empty detection — the classic CDC corner.
#
# Pattern: walk a 32 KB region (1024 lines) so EVERY access misses -> a fresh
# AR/R line-fill per dword group, with the previous line's eviction writeback
# (AW/W/B) still in flight. Two interleaved cursors (low + high half of the
# region) so two independent line streams are outstanding at once, maximizing
# concurrent FIFO occupancy. Store unique 64-bit tags, read back, verify exact.

.equ  BASE,    0x80100000
.equ  HALF,    0x80104000          # +16 KB (second cursor)
.equ  NLINES,  512                 # per cursor; 512*32B = 16 KB each, 32 KB total
.equ  DPL,     4                   # dwords per 32-byte line

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # ---- WRITE: two interleaved cursors, tag = address itself (unique per dword) ----
    li      s0, BASE
    li      s1, HALF
    li      s2, NLINES
    li      t6, 0                   # line counter
w_loop:
    # cursor A: write 4 dwords of this line, tag = addr
    slli    t0, t6, 5               # line*32
    add     a0, s0, t0              # A line base
    add     a1, s1, t0              # B line base
    # dword 0..3 for A
    sd      a0, 0(a0)
    addi    t1, a0, 8
    sd      t1, 8(a0)
    addi    t1, a0, 16
    sd      t1, 16(a0)
    addi    t1, a0, 24
    sd      t1, 24(a0)
    # dword 0..3 for B (interleaved -> two outstanding line streams)
    sd      a1, 0(a1)
    addi    t1, a1, 8
    sd      t1, 8(a1)
    addi    t1, a1, 16
    sd      t1, 16(a1)
    addi    t1, a1, 24
    sd      t1, 24(a1)
    addi    t6, t6, 1
    blt     t6, s2, w_loop

    # ---- VERIFY: each dword must read back == its own address (tag) ----
    li      t6, 0
v_loop:
    slli    t0, t6, 5
    add     a0, s0, t0
    add     a1, s1, t0
    # A
    ld      t5, 0(a0)
    bne     t5, a0, fail
    addi    t1, a0, 8
    ld      t5, 8(a0)
    bne     t5, t1, fail
    addi    t1, a0, 16
    ld      t5, 16(a0)
    bne     t5, t1, fail
    addi    t1, a0, 24
    ld      t5, 24(a0)
    bne     t5, t1, fail
    # B
    ld      t5, 0(a1)
    bne     t5, a1, fail
    addi    t1, a1, 8
    ld      t5, 8(a1)
    bne     t5, t1, fail
    addi    t1, a1, 16
    ld      t5, 16(a1)
    bne     t5, t1, fail
    addi    t1, a1, 24
    ld      t5, 24(a1)
    bne     t5, t1, fail
    addi    t6, t6, 1
    blt     t6, s2, v_loop

    li      gp, 1
    j       done
fail:
    li      gp, 0
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
