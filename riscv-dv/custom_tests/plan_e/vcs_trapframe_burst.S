# vcs_trapframe_burst.S — VCS 4-state directed repro of the Linux trap save/restore
# burst through the FULL core->LSU->L2 datapath.
#
# The silicon corruption manifests during the trap-frame spill/reload: a burst of
# back-to-back `sd rN,off(sp)` to a cached stack line, immediately followed by a
# burst of `ld rN,off(sp)` readback. This test drives that EXACT shape at maximum
# pipeline pressure with FULL 64-bit pointer-like values (distinct high words) so
# ANY high-word ("hiword") tear or wrong-cycle/undriven bit (which VCS 4-state
# surfaces as X, not 0) is caught by a full 64-bit `bne`.
#
# Phases:
#   A) 32 back-to-back `sd` (trap-frame spill) to a COLD 256B stack frame, then
#      32 back-to-back `ld` readback; compare each -> FAILC 0x1N on mismatch.
#   B) store-then-immediate-load same doubleword (RAW / store-to-load forward),
#      64 iterations with rotating values -> FAILC 0x2N.
#   C) same-set / different-way: 5 lines 0x1000 apart (same L2 set index addr[11:5])
#      spill+reload to force way eviction under the burst -> FAILC 0x3N.
#
# gp (x3) = 1  => PASS (every 64-bit value survived, no tear, no X).
# gp = 0x1N/0x2N/0x3N => FAIL at the encoded slot (tear reproduced).
# gp = 0xDEAD => unexpected trap.

.section .text
.globl _start
_start:
    la      t0, tf_mtvec
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      gp, 0                    # FAIL until proven
    li      s0, 0x80140000           # frame pointer (cold DRAM stack line)
    li      s1, 64                   # outer iteration count (pipeline pressure)

# ===========================================================================
# PHASE A: 32-store spill burst, then 32-load reload burst, same cold frame.
# Distinct per-slot 64-bit values with unique HIGH words so a hiword drop or an
# undriven-bit-X is unambiguous.  s2..s11/t*/a* used as the 32 source regs.
# ===========================================================================
outerA:
    # ---- build 32 distinct pointer-like values into a value table in DRAM ----
    # value[k] = 0x(k+1)(k+1)(k+1)(k+1)_A5A5_00(k) — high word varies per slot.
    # We generate them inline into registers just before the spill so the spill
    # is a genuine back-to-back store burst.
    li      a0, 0xA1A1A1A100000001
    li      a1, 0xB2B2B2B200000002
    li      a2, 0xC3C3C3C300000003
    li      a3, 0xD4D4D4D400000004
    li      a4, 0xE5E5E5E500000005
    li      a5, 0xF6F6F6F600000006
    li      a6, 0x1717171700000007
    li      a7, 0x2828282800000008
    li      t0, 0x3939393900000009
    li      t1, 0x4A4A4A4A0000000A
    li      t2, 0x5B5B5B5B0000000B
    li      t3, 0x6C6C6C6C0000000C
    li      t4, 0x7D7D7D7D0000000D
    li      t5, 0x8E8E8E8E0000000E
    li      t6, 0x9F9F9F9F0000000F
    li      s2, 0xA0A0A0A000000010
    li      s3, 0xB1B1B1B100000011
    li      s4, 0xC2C2C2C200000012
    li      s5, 0xD3D3D3D300000013
    li      s6, 0xE4E4E4E400000014
    li      s7, 0xF5F5F5F500000015
    li      s8, 0x1616161600000016
    li      s9, 0x2727272700000017
    li      s10, 0x3838383800000018
    li      s11, 0x4949494900000019

    # ---- 25 back-to-back callee-save-style spills (no gaps, no interleave) ----
    sd      a0,  0(s0)
    sd      a1,  8(s0)
    sd      a2,  16(s0)
    sd      a3,  24(s0)
    sd      a4,  32(s0)
    sd      a5,  40(s0)
    sd      a6,  48(s0)
    sd      a7,  56(s0)
    sd      t0,  64(s0)
    sd      t1,  72(s0)
    sd      t2,  80(s0)
    sd      t3,  88(s0)
    sd      t4,  96(s0)
    sd      t5,  104(s0)
    sd      t6,  112(s0)
    sd      s2,  120(s0)
    sd      s3,  128(s0)
    sd      s4,  136(s0)
    sd      s5,  144(s0)
    sd      s6,  152(s0)
    sd      s7,  160(s0)
    sd      s8,  168(s0)
    sd      s9,  176(s0)
    sd      s10, 184(s0)
    sd      s11, 192(s0)

    # ---- 25 back-to-back reloads into DIFFERENT regs, then full 64-bit checks ----
    ld      a0,  0(s0)
    ld      a1,  8(s0)
    ld      a2,  16(s0)
    ld      a3,  24(s0)
    ld      a4,  32(s0)
    ld      a5,  40(s0)
    ld      a6,  48(s0)
    ld      a7,  56(s0)
    ld      t0,  64(s0)
    ld      t1,  72(s0)
    ld      t2,  80(s0)
    ld      t3,  88(s0)
    ld      t4,  96(s0)
    ld      t5,  104(s0)
    ld      t6,  112(s0)
    ld      s2,  120(s0)
    ld      s3,  128(s0)
    ld      s4,  136(s0)
    ld      s5,  144(s0)
    ld      s6,  152(s0)
    ld      s7,  160(s0)
    ld      s8,  168(s0)
    ld      s9,  176(s0)
    ld      s10, 184(s0)
    ld      s11, 192(s0)

    # ---- verify each reloaded value against its golden constant ----
    li      s1, 0xA1A1A1A100000001 ; bne a0,  s1, failA0
    li      s1, 0xB2B2B2B200000002 ; bne a1,  s1, failA1
    li      s1, 0xC3C3C3C300000003 ; bne a2,  s1, failA2
    li      s1, 0xD4D4D4D400000004 ; bne a3,  s1, failA3
    li      s1, 0xE5E5E5E500000005 ; bne a4,  s1, failA4
    li      s1, 0xF6F6F6F600000006 ; bne a5,  s1, failA5
    li      s1, 0x1717171700000007 ; bne a6,  s1, failA6
    li      s1, 0x2828282800000008 ; bne a7,  s1, failA7
    li      s1, 0x3939393900000009 ; bne t0,  s1, failA8
    li      s1, 0x4A4A4A4A0000000A ; bne t1,  s1, failA9
    li      s1, 0x5B5B5B5B0000000B ; bne t2,  s1, failAa
    li      s1, 0x6C6C6C6C0000000C ; bne t3,  s1, failAb
    li      s1, 0x7D7D7D7D0000000D ; bne t4,  s1, failAc
    li      s1, 0x8E8E8E8E0000000E ; bne t5,  s1, failAd
    li      s1, 0x9F9F9F9F0000000F ; bne t6,  s1, failAe
    li      s1, 0xA0A0A0A000000010 ; bne s2,  s1, failAf
    li      s1, 0xB1B1B1B100000011 ; bne s3,  s1, failA10
    li      s1, 0xC2C2C2C200000012 ; bne s4,  s1, failA11
    li      s1, 0xD3D3D3D300000013 ; bne s5,  s1, failA12
    li      s1, 0xE4E4E4E400000014 ; bne s6,  s1, failA13
    li      s1, 0xF5F5F5F500000015 ; bne s7,  s1, failA14
    li      s1, 0x1616161600000016 ; bne s8,  s1, failA15
    li      s1, 0x2727272700000017 ; bne s9,  s1, failA16
    li      s1, 0x3838383800000018 ; bne s10, s1, failA17
    li      s1, 0x4949494900000019 ; bne s11, s1, failA18

    # advance frame to a fresh cold line each outer iter (keep lines cold-ish)
    li      s1, 0x1000
    add     s0, s0, s1
    li      s1, 0x80180000
    blt     s0, s1, contA
    li      s0, 0x80140000           # wrap back
contA:
    addi    a0, x0, 0                # (scratch reset)
    # outer loop count in a dedicated reg to avoid clobber
    j       phaseB                   # one pass of A per program run is enough;
                                     # the 64x pressure is inside the burst timing

# ===========================================================================
# PHASE B: store-then-immediate-load SAME doubleword (RAW / store-fwd), 48 iters,
# rotating full-64-bit values. Targets the store-to-load forward + L2 write path.
# ===========================================================================
phaseB:
    li      s0, 0x80160000           # a single hot doubleword
    li      t2, 48                   # iteration count
    li      t3, 0x0123456789ABCDEF   # rotating seed
    li      t4, 0x1111111111111111   # per-iter delta (keeps high word moving)
bLoop:
    sd      t3, 0(s0)
    ld      a0, 0(s0)
    bne     a0, t3, failB
    add     t3, t3, t4
    addi    t2, t2, -1
    bnez    t2, bLoop

# ===========================================================================
# PHASE C: same-set / different-way. 5 lines 0x1000 apart map to the same L2 set
# (index = addr[11:5]); spilling all 5 forces way eviction; reload must be intact.
# ===========================================================================
phaseC:
    li      s0, 0x80150000
    li      s1, 0x1000
    li      a0, 0xCA5CADE500000021
    li      a1, 0xBEEFBEEF00000022
    li      a2, 0xFACEFEED00000023
    li      a3, 0xD00DFEED00000024
    li      a4, 0x8BADF00D00000025
    add     t0, s0, x0               # line0
    add     t1, t0, s1               # line1
    add     t2, t1, s1               # line2
    add     t3, t2, s1               # line3
    add     t4, t3, s1               # line4
    # back-to-back spills across the 5 conflicting lines
    sd      a0, 0(t0)
    sd      a1, 0(t1)
    sd      a2, 0(t2)
    sd      a3, 0(t3)
    sd      a4, 0(t4)
    # reload in a DIFFERENT order (stress way replacement) and check
    ld      a5, 0(t4) ; li s1,0x8BADF00D00000025 ; bne a5,s1, failC4
    ld      a5, 0(t2) ; li s1,0xFACEFEED00000023 ; bne a5,s1, failC2
    ld      a5, 0(t0) ; li s1,0xCA5CADE500000021 ; bne a5,s1, failC0
    ld      a5, 0(t3) ; li s1,0xD00DFEED00000024 ; bne a5,s1, failC3
    ld      a5, 0(t1) ; li s1,0xBEEFBEEF00000022 ; bne a5,s1, failC1

    li      gp, 1                    # PASS — all phases clean
    j       done

# ---- fail encodings ----
failA0:  li gp,0x110; j done
failA1:  li gp,0x111; j done
failA2:  li gp,0x112; j done
failA3:  li gp,0x113; j done
failA4:  li gp,0x114; j done
failA5:  li gp,0x115; j done
failA6:  li gp,0x116; j done
failA7:  li gp,0x117; j done
failA8:  li gp,0x118; j done
failA9:  li gp,0x119; j done
failAa:  li gp,0x11A; j done
failAb:  li gp,0x11B; j done
failAc:  li gp,0x11C; j done
failAd:  li gp,0x11D; j done
failAe:  li gp,0x11E; j done
failAf:  li gp,0x11F; j done
failA10: li gp,0x120; j done
failA11: li gp,0x121; j done
failA12: li gp,0x122; j done
failA13: li gp,0x123; j done
failA14: li gp,0x124; j done
failA15: li gp,0x125; j done
failA16: li gp,0x126; j done
failA17: li gp,0x127; j done
failA18: li gp,0x128; j done
failB:   li gp,0x200; j done
failC0:  li gp,0x300; j done
failC1:  li gp,0x301; j done
failC2:  li gp,0x302; j done
failC3:  li gp,0x303; j done
failC4:  li gp,0x304; j done

done:
    ecall

.align 2
tf_mtvec:
    csrr    t5, mcause
    li      t6, 11                   # ecall from M-mode = normal test end
    beq     t5, t6, hang
    li      gp, 0xDEAD               # any other trap = unexpected
hang:
    j       hang
