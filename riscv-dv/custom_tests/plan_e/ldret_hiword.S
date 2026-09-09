# ldret_hiword — directed reproduction of the silicon load-return high-word drop.
#
# Silicon ground truth (the LDRET_ACKLATCH target): a normal cached `ld` that
# HITS L2 in a single cycle returns the correct LOW 32 bits but loses the HIGH
# 32 bits' sign-extension on back-to-back single-cycle hits, e.g.
#   memory holds 0xffffffff82853af7  ->  GPR gets 0x0000000082853af7.
# Cause: inport_data_rd_o is a pure combinational BRAM-read + 4:1 way + 4:1 word
# mux cone sampled on the SAME ack-cycle posedge (Common Issue #6). On silicon
# the high-word bits are still settling at the capture edge (perturbed by the
# NEXT request's address already on the data-RAM read port). Behavioral /
# zero-delay sim cannot model the mid-cycle settling, so this is expected to
# PASS both with and without LDRET_ACKLATCH in Verilator (documented in report).
#
# The test pre-fills a region with 8 doublewords that share the same L2 SET
# (addresses 0x8010_0000, 0x8010_0008, ... within one 32-byte line plus a few
# adjacent lines that index the same set), each high word carrying sign bits
# (0xffffffff........), then does a TIGHT back-to-back ld loop (no gap) reading
# them and AND-checks that every high word == 0xffffffff (i.e. not zeroed).
# PASS (gp=1) only if all high words survive.
#
#   s0 = base 0x80100000
#   gp = result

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
    li      s0, 0x80100000          # base
    li      gp, 0                   # FAIL until proven

    # ---- write 8 doublewords, each = 0xffffffff_xxxxxxxx (sign bits set hi) ----
    li      t1, 0xffffffff82853af7
    sd      t1, 0(s0)
    li      t1, 0xffffffff91c40b13
    sd      t1, 8(s0)
    li      t1, 0xffffffff7e0055aa
    sd      t1, 16(s0)
    li      t1, 0xffffffffa5a5dead
    sd      t1, 24(s0)
    li      t1, 0xffffffff12345678
    sd      t1, 32(s0)
    li      t1, 0xffffffff8000000f
    sd      t1, 40(s0)
    li      t1, 0xffffffffcafebabe
    sd      t1, 48(s0)
    li      t1, 0xfffffffffeedface
    sd      t1, 56(s0)

    # ---- flush these out of L2 then back in is unnecessary in Bare mode; the
    # sd above already allocated the lines (write-allocate). Do a fence to drain
    # the store queue so the subsequent loads are clean cache HITS.
    fence

    # ---- warm: one read pass so the lines are definitely resident (in case a
    # writeback/refill is mid-flight on the first read pass).
    ld      a0, 0(s0)
    ld      a1, 8(s0)
    ld      a2, 16(s0)
    ld      a3, 24(s0)
    ld      a4, 32(s0)
    ld      a5, 40(s0)
    ld      a6, 48(s0)
    ld      a7, 56(s0)

    # ---- DECISIVE: tight back-to-back ld stream (no intervening ALU/branch on
    # the loaded regs), exactly the silicon-failing pattern. Each ld is a single
    # cycle L2 hit; the next ld's address is on the data-RAM read port while the
    # previous ld's high word is still mux-settling.
    ld      a0, 0(s0)
    ld      a1, 8(s0)
    ld      a2, 16(s0)
    ld      a3, 24(s0)
    ld      a4, 32(s0)
    ld      a5, 40(s0)
    ld      a6, 48(s0)
    ld      a7, 56(s0)

    # ---- check each high word == 0xffffffff. srli by 32 isolates the high word.
    li      s1, 0xffffffff
    srli    t1, a0, 32
    bne     t1, s1, fail
    srli    t1, a1, 32
    bne     t1, s1, fail
    srli    t1, a2, 32
    bne     t1, s1, fail
    srli    t1, a3, 32
    bne     t1, s1, fail
    srli    t1, a4, 32
    bne     t1, s1, fail
    srli    t1, a5, 32
    bne     t1, s1, fail
    srli    t1, a6, 32
    bne     t1, s1, fail
    srli    t1, a7, 32
    bne     t1, s1, fail

    # ---- also check a few exact low words to confirm data integrity ----
    li      t2, 0x82853af7
    slli    t2, t2, 32
    srli    t2, t2, 32          # t2 = 0x0000000082853af7 (zero-extended low)
    slli    t1, a0, 32
    srli    t1, t1, 32          # t1 = low word of a0, zero-extended
    bne     t1, t2, fail

    li      gp, 1               # PASS

fail:
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
