# cdc_rfifo_drain — drive the axi_cdc R-response FIFO (mig->core, push-fast/pop-slow)
# toward FULL and verify no beat is dropped/duplicated under sustained occupancy.
#
# Setup: pre-write a 32 KB region with a per-dword checksum-able pattern, then do a
# LONG uninterrupted read sweep (no intervening writes) so the L2 issues continuous
# 4-beat AR/R line-fills. mig returns R beats at ui_clk while the core consumes at
# core_clk = ui_clk/4 -> the R gray-FIFO (depth 16) builds occupancy toward full,
# repeatedly hitting the not-empty/not-full pointer-sync boundary. Sum all values
# read and compare to the closed-form expected sum: a single dropped/duplicated/
# corrupted R beat changes the running XOR-accumulator -> gp stays 0.
#
# Verify via a 64-bit XOR accumulator (catches any single-beat value error AND any
# duplicate/drop that perturbs the multiset) plus an exact per-dword compare on a
# second pass.

.equ  BASE,    0x80100000
.equ  NDW,     4096               # 4096 dwords = 32 KB (1024 lines)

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
    li      s0, BASE
    li      s1, NDW
    # ---- pre-write: value(i) = (i<<17) ^ (i+0x1234) so high+low words both vary ----
    li      a3, 0
pw:
    slli    a4, a3, 17
    li      a6, 0x1234
    add     a5, a3, a6
    xor     a2, a4, a5
    slli    t3, a3, 3
    add     t4, s0, t3
    sd      a2, 0(t4)
    addi    a3, a3, 1
    blt     a3, s1, pw

    # ---- READ SWEEP 1: XOR-accumulate everything (R-FIFO sustained fill) ----
    li      s2, 0                   # acc = 0
    li      a3, 0
    mv      t4, s0
rs1:
    ld      t5, 0(t4)
    xor     s2, s2, t5
    addi    t4, t4, 8
    addi    a3, a3, 1
    blt     a3, s1, rs1

    # expected XOR-acc computed inline the same way -> compare
    li      s3, 0
    li      a3, 0
ev:
    slli    a4, a3, 17
    li      a6, 0x1234
    add     a5, a3, a6
    xor     a2, a4, a5
    xor     s3, s3, a2
    addi    a3, a3, 1
    blt     a3, s1, ev
    bne     s2, s3, fail            # XOR mismatch -> some beat dropped/dup/corrupted

    # ---- READ SWEEP 2: exact per-dword compare (pinpoints any single bad beat) ----
    li      a3, 0
    mv      t4, s0
rs2:
    slli    a4, a3, 17
    li      a6, 0x1234
    add     a5, a3, a6
    xor     a2, a4, a5             # expected value(i)
    ld      t5, 0(t4)
    bne     t5, a2, fail
    addi    t4, t4, 8
    addi    a3, a3, 1
    blt     a3, s1, rs2

    li      gp, 1
    j       done
fail:
    li      gp, 0
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
