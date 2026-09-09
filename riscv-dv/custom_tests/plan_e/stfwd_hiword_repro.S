# stfwd_hiword_repro — directed test of the STORE-AGU / LSU FORWARD path for
# high-word (bits[63:32]) integrity, as distinct from the plain load-return
# path (already covered by ldret_hiword.S, which proves the LOAD side clean).
#
# Prior investigation (agent memory note "hiword-loss-is-produce-side",
# 2026-06-28 silicon): the dentry refcount corruption's disassembly pinpoint
# was __memset's `sd a1,24(t0)` — regfile t0 (the store's ADDRESS base) was
# architecturally CORRECT but badaddr observed on silicon implied the high
# word was dropped on "the store-AGU FORWARD of a load-return value, not the
# commit". That is: a 64-bit value with a nonzero high word, freshly produced
# by a load, is FORWARDED (0-cycle gap, no intervening independent instr)
# into a subsequent store/ALU op, and the high 32 bits are suspected to drop
# somewhere in that forward path (as opposed to the load's own return path,
# which ldret_hiword.S already proves clean).
#
# This is DELIBERATELY a different hazard class than the already-fixed
# STFWD_STALL define (data_path.sv, ~line 1553): that fix targets a *w
# ALU-producer (sext.w/addiw/addw/sllw) forwarded into a store's DATA
# operand. Here the PRODUCER is a LOAD (full 64-bit LSU completion, not an
# EXE-stage ALU op), and we additionally stress the store's ADDRESS-BASE
# forward path (not just data), which STFWD_STALL does not gate at all
# (stfwd_wsd_hazard only fires on rs2/store-data, and only when
# is_word_exe). If the load-producer forward has its own uncovered gap,
# this test is expected to catch it independently of STFWD_STALL/
# STDATFWFIX/LDRET_ACKLATCH.
#
# Three sub-hazards, all with ZERO intervening instructions between the
# producing `ld` and the consuming op:
#   PART A — STORE-DATA forward:    ld rX, ...(src)  ;  sd rX, ...(dst)
#   PART B — STORE/LOAD-ADDRESS fwd: ld rX, ...(ptrtab) ; {sw,lw} ..., 4(rX)
#                                     (offset +4 off a 16B-aligned pointer
#                                      forces addr[2]==1 on the access, i.e.
#                                      the HIGH word of the target doubleword
#                                      — same mux class as the AMO addr[2]
#                                      bug, but exercised via the ordinary
#                                      LSU path with a freshly-forwarded
#                                      pointer instead of a settled one)
#   PART C — ALU-operand forward:   ld rX ; add rY, rX, k ; sd rY, ...(dst)
#                                     (two back-to-back forward hops: load
#                                      result into ALU import, then ALU
#                                      result into the very next store)
#
# Every stored/reloaded value's HIGH word is self-checked against the known
# source. PASS only if all three parts are clean.
#
#   gp=1 : PASS — all three forward classes clean.
#   gp=2 : PART A FAIL — store-DATA forward dropped/corrupted a high word.
#   gp=3 : PART B FAIL — store/load-ADDRESS forward mis-based the access
#          (pointer high word lost -> wrong effective address, or the
#          addr[2]==1 half was not what was actually written/read).
#   gp=4 : PART C FAIL — ALU-operand forward (load->add->store, two hops)
#          dropped/corrupted a high word.
#   gp=9 : trapped (unexpected exception/interrupt) — likely PART B computed
#          a wildly wrong address (e.g. pointer high word zeroed) that
#          faulted instead of merely mismatching.
#
# Linked at 0x80000000 (see link.ld). Data regions below RAM base, distinct,
# non-overlapping, generous slack between them.

.section .text
.globl _start
.equ BASE,       0x80100000     # 8 source canary doublewords, nonzero hi words
.equ DST_A,      0x80101000     # PART A store-data-forward destinations
.equ PTRTAB,     0x80102000     # PART B: table of pointers into DST_B
.equ DST_B,      0x80103000     # PART B: address-forward store/load targets
.equ DST_C,      0x80101800     # PART C: ALU-operand-forward destinations
.equ STACK_TOP,  0x80080000

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # mstatus.MPP = M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      sp, STACK_TOP
    li      gp, 0                   # FAIL until proven

    # ---- write 8 source canary doublewords, each with a distinct nonzero
    # high word (mix of all-ones-sign-extended and arbitrary patterns, so a
    # mux that just returns a fixed/zero value is also caught) ----
    li      s0, BASE
    li      t1, 0xdeadbeef00000002
    sd      t1, 0(s0)
    li      t1, 0xcafebabe00000003
    sd      t1, 8(s0)
    li      t1, 0xa5a5a5a500000004
    sd      t1, 16(s0)
    li      t1, 0x12345678deadc0de
    sd      t1, 24(s0)
    li      t1, 0xfeedface0badf00d
    sd      t1, 32(s0)
    li      t1, 0x8000000f00000006
    sd      t1, 40(s0)
    li      t1, 0x0000000200000007
    sd      t1, 48(s0)
    li      t1, 0xffffffff00000008
    sd      t1, 56(s0)
    fence

    # =================================================================
    # PART A — STORE-DATA FORWARD: ld immediately followed by sd of the
    # SAME register, zero intervening instructions.
    # =================================================================
    li      s1, DST_A
    ld      a0, 0(s0)
    sd      a0, 0(s1)
    ld      a1, 8(s0)
    sd      a1, 8(s1)
    ld      a2, 16(s0)
    sd      a2, 16(s1)
    ld      a3, 24(s0)
    sd      a3, 24(s1)
    ld      a4, 32(s0)
    sd      a4, 32(s1)
    ld      a5, 40(s0)
    sd      a5, 40(s1)
    ld      a6, 48(s0)
    sd      a6, 48(s1)
    ld      a7, 56(s0)
    sd      a7, 56(s1)
    fence

    li      t2, 0
partA_check:
    slli    t3, t2, 3
    add     t4, s0, t3
    ld      t5, 0(t4)               # expected (re-read untouched source)
    add     t4, s1, t3
    ld      t6, 0(t4)               # actual (forwarded-store result)
    srli    t5, t5, 32
    srli    t6, t6, 32
    bne     t5, t6, fail_A_high
    addi    t2, t2, 1
    li      t3, 8
    bne     t2, t3, partA_check

    # =================================================================
    # PART B — STORE/LOAD-ADDRESS FORWARD: load a pointer, then use it
    # IMMEDIATELY (0-cycle gap) as the base register of a store, then
    # again immediately as the base of a load, with a +4 offset off a
    # 16B-aligned pointer so the effective access always has addr[2]==1
    # (the high word of the target doubleword).
    # =================================================================
    li      t0, PTRTAB
    li      t1, DST_B
    sd      t1, 0(t0)               # ptr[0] = DST_B
    addi    t1, t1, 16
    sd      t1, 8(t0)               # ptr[1] = DST_B+16
    addi    t1, t1, 16
    sd      t1, 16(t0)              # ptr[2] = DST_B+32
    addi    t1, t1, 16
    sd      t1, 24(t0)              # ptr[3] = DST_B+48
    fence

    # clear the DST_B region (8 doublewords) so a stale value can't mask a
    # failed / mis-addressed store
    li      t0, DST_B
    li      t1, 8
clrB:
    sd      x0, 0(t0)
    addi    t0, t0, 8
    addi    t1, t1, -1
    bnez    t1, clrB

    li      t0, PTRTAB
    li      t2, 0x30000001          # MSB clear -> sign/zero-extension-safe canary

    ld      a0, 0(t0)               # STORE-ADDRESS forward, 0-cycle gap
    sw      t2, 4(a0)
    ld      a1, 0(t0)               # LOAD-ADDRESS forward, 0-cycle gap
    lw      a2, 4(a1)
    bne     a2, t2, fail_B_addrfwd

    ld      a0, 8(t0)
    sw      t2, 4(a0)
    ld      a1, 8(t0)
    lw      a2, 4(a1)
    bne     a2, t2, fail_B_addrfwd

    ld      a0, 16(t0)
    sw      t2, 4(a0)
    ld      a1, 16(t0)
    lw      a2, 4(a1)
    bne     a2, t2, fail_B_addrfwd

    ld      a0, 24(t0)
    sw      t2, 4(a0)
    ld      a1, 24(t0)
    lw      a2, 4(a1)
    bne     a2, t2, fail_B_addrfwd

    # =================================================================
    # PART C — ALU-OPERAND FORWARD: ld -> add -> sd, two back-to-back
    # forward hops, zero intervening instructions at either hop.
    # =================================================================
    li      s2, BASE
    li      s3, DST_C
    li      t4, 0x10

    ld      a0, 0(s2)
    add     a1, a0, t4
    sd      a1, 0(s3)
    ld      a0, 8(s2)
    add     a1, a0, t4
    sd      a1, 8(s3)
    ld      a0, 16(s2)
    add     a1, a0, t4
    sd      a1, 16(s3)
    ld      a0, 24(s2)
    add     a1, a0, t4
    sd      a1, 24(s3)
    fence

    li      t2, 0
partC_check:
    slli    t3, t2, 3
    add     t5, s2, t3
    ld      t6, 0(t5)               # source value
    add     t5, s3, t3
    ld      t0, 0(t5)               # add-forwarded stored value
    sub     t0, t0, t4              # undo the +0x10
    bne     t0, t6, fail_C_alufwd
    addi    t2, t2, 1
    li      t3, 4
    bne     t2, t3, partC_check

    # =================================================================
    # ALL CLEAN
    # =================================================================
    li      gp, 1
    j       done

fail_A_high:
    li      gp, 2
    j       done
fail_B_addrfwd:
    li      gp, 3
    j       done
fail_C_alufwd:
    li      gp, 4
    j       done

done:
    ecall

.align 2
mtvec_handler:
    li      gp, 9
trap_park:
    j       trap_park
