# hptw_megapage_tlbflush_test.S
# ============================================================================
# >=200-instruction self-checking directed test for the silicon HPTW TLBFlush
# livelock fix (data_path.sv:590-595, the self-clearing sfencevma_seen_q
# one-shot that keeps TLBFlush from staying HIGH across a stalled
# sd -> sfence.vma -> ld so the HPTW's DTLB LEAF write installs Valid=1).
#
# Root cause (silicon, Linux __set_fixmap, 2026-06-14):
#   sd  a2,0(a4)        # write a fixmap PTE  (the page-table store)
#   sfence.vma a5       # full TLB flush
#   ld  s0,8(sp)        # load from a megapage-mapped, just-flushed VA
# The ld misses the (flushed) DTLB -> HPTW walks the stack 2 MB megapage.
# Because the sfence is still resident in MEM during the multi-cycle stall,
# the OLD TLBFlush = sfencevmaM & ~Exec_to_mem_prev stayed HIGH and forced the
# DTLB LEAF write's valid bit to ~TLBFlush=0 (tlbcamline.sv:105) -> re-miss ->
# livelock. FIXED RTL: ld retires, test reaches gp=1. BUGGY RTL: livelock /
# timeout (gp never becomes 1).
#
# This test reproduces that BUG PATTERN repeatedly (>=200 retired instrs) using
# an Sv39 page table that MIRRORS the silicon one:
#   * Sv39, root pointer PTE of the 0x...001 form -> level1 table of 2 MB
#     megapage leaves of the silicon 0x...0ef encoding (V|R|W|X|A|D|G).
#   * Kernel-high-half VAs (0xffffffff8.......) with the SAME VPN structure:
#     root PTE[510] -> level1[0] = code/data megapage, level1[17] = stack
#     megapage carrying the EXACT silicon leaf PTE 0x209000ef (PPN 0x82400).
#   * Also a level0 (4 KB) table so the same pattern is exercised across both
#     megapage AND 4 KB leaves.
#
# Page table (built at runtime in M-mode, in DRAM the HPTW can walk):
#   ROOT @ PA 0x80021000  (satp PPN = 0x80021)
#   L1   @ PA 0x80022000
#   L0   @ PA 0x80023000
#
#   root[510] @0x80021ff0 = 0x20008801   pointer -> L1   (V=1, RWX=0; 0x...001)
#   L1[0]     @0x80022000 = 0x200000ef    2 MB megapage -> PA 0x80000000
#                                         (maps CODE 0x80000000 + DATA/PTs
#                                          0x80020000.. ; I-fetch + PT walks)
#   L1[1]     @0x80022008 = 0x200800ef    2 MB megapage -> PA 0x80200000
#                                         (== EXACT silicon code-leaf value)
#   L1[2]     @0x80022010 = 0x201000ef    2 MB megapage -> PA 0x80400000
#   L1[6]     @0x80022030 = 0x20008c01    pointer -> L0  (0x...001 form)
#   L1[17]    @0x80022088 = 0x209000ef    2 MB megapage -> PA 0x82400000
#                                         (== EXACT silicon STACK-leaf value)
#   L1[18]    @0x80022090 = 0x209800ef    2 MB megapage -> PA 0x82600000
#   L0[0]     @0x80023000 = 0x203000ef    4 KB leaf -> PA 0x80c00000
#   L0[1]     @0x80023008 = 0x203004ef    4 KB leaf -> PA 0x80c01000
#   L0[2]     @0x80023010 = 0x203008ef    4 KB leaf -> PA 0x80c02000
#
# VA layout (Sv39, all sign-extended high-half, vpn2 = 510 or 6-in-L0):
#   code  VA 0xffffffff80000000  (vpn2=510 vpn1=0 ) -> PA 0x80000000
#   stack VA 0xffffffff82200000  (vpn2=510 vpn1=17) -> PA 0x82400000  <-- BUG
#   scr1  VA 0xffffffff80200000  (vpn2=510 vpn1=1 ) -> PA 0x80200000
#   scr2  VA 0xffffffff80400000  (vpn2=510 vpn1=2 ) -> PA 0x80400000
#   scr18 VA 0xffffffff82400000  (vpn2=510 vpn1=18) -> PA 0x82600000
#   4k0   VA 0xffffffff80c00000  (vpn2=510 vpn1=6  vpn0=0) -> PA 0x80c00000
#   4k1   VA 0xffffffff80c01000  (.. vpn0=1) -> PA 0x80c01000
#   4k2   VA 0xffffffff80c02000  (.. vpn0=2) -> PA 0x80c02000
#
# The test runs at PA == link addr (0x80000000) until satp is on; then mrets
# into S-mode at the SAME physical code but reached through the high-half VA
# (VA 0xffffffff80000000 -> PA 0x80000000 via L1[0]). Every S-mode access is
# translated through the HPTW/TLB.
#
# Self-check: each megapage/4KB-leaf round (sd PTE-scratch; sfence; ld from the
# just-flushed megapage VA) stores a known cookie, flushes, then loads it back
# through a fresh HPTW walk and compares. Any mismatch OR a livelock (load
# never retires) leaves gp != 1. Reaching the end with all checks good -> gp=1.
#
# Instruction count: > 200 retired (see banner count in the run log; the
# unrolled bug-pattern rounds + arithmetic filler are sized to clear 200).
#
# Result: gp (x3) = 1 PASS.
#   gp=2  S-mode never entered (mret/HPTW i-fetch fault)
#   gp=3  a megapage load-back mismatch
#   gp=4  unexpected M-mode trap (cause in t6)
#   gp=5  a 4 KB-leaf load-back mismatch
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=11 (M)
    csrw    mstatus, t0
    la      t0, mbuild
    csrw    mepc, t0
    li      gp, 0
    mret

# ----------------------------------------------------------------------------
# M-mode: PMP open, build the Sv39 page table in DRAM, program satp, mret -> S
# ----------------------------------------------------------------------------
mbuild:
    # PMP: NAPOT over all memory, RWX, so S-mode can touch everything.
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # A=NAPOT, X|W|R
    csrw    pmpcfg0, t0

    # ----- ROOT table @ 0x80021000 : pointer PTE[510] -> L1 -----
    li      a0, 0x80021000          # ROOT base PA
    li      a1, 0x80022000          # L1 base PA
    li      a2, 0x80023000          # L0 base PA

    li      t1, 0x20008801          # root[510] = ptr->L1  (0x...001 form)
    li      a3, 0x80021ff0          # &root[510] = ROOT + 510*8
    sd      t1, 0(a3)               # root[510]

    # ----- L1 megapage leaves (exact silicon 0x...0ef encoding) -----
    li      t1, 0x200000ef          # L1[0]  -> PA 0x80000000  (code/data/PTs)
    sd      t1, 0x000(a1)
    li      t1, 0x200800ef          # L1[1]  -> PA 0x80200000  (== silicon code leaf)
    sd      t1, 0x008(a1)
    li      t1, 0x201000ef          # L1[2]  -> PA 0x80400000
    sd      t1, 0x010(a1)
    li      t1, 0x20008c01          # L1[6]  -> ptr to L0  (0x...001 form)
    sd      t1, 0x030(a1)
    li      t1, 0x209000ef          # L1[17] -> PA 0x82400000  (== silicon STACK leaf)
    sd      t1, 0x088(a1)
    li      t1, 0x209800ef          # L1[18] -> PA 0x82600000
    sd      t1, 0x090(a1)

    # ----- L0 4 KB leaves under VA 0x...80c00000 -----
    li      t1, 0x203000ef          # L0[0] -> PA 0x80c00000
    sd      t1, 0x000(a2)
    li      t1, 0x203004ef          # L0[1] -> PA 0x80c01000
    sd      t1, 0x008(a2)
    li      t1, 0x203008ef          # L0[2] -> PA 0x80c02000
    sd      t1, 0x010(a2)

    # Make the page-table writes visible to the HPTW walker.
    fence
    sfence.vma

    # ----- satp = Sv39 (MODE=8), ASID=0, PPN = ROOT>>12 = 0x80021 -----
    li      t0, 0x8000000000080021
    csrw    satp, t0
    sfence.vma

    # ----- mret into S-mode at the high-half VA of smode_entry -----
    # smode_entry is linked at PA 0x800000xx; its high-half VA is
    # 0xffffffff800000xx (same low bits, mapped by L1[0]).
    li      t0, 0x800               # mstatus.MPP = 01 (S)
    csrw    mstatus, t0
    la      t0, smode_entry         # PA of smode_entry
    li      t1, 0xffffffff80000000  # high-half VA base for the code megapage
    or      t0, t0, t1              # -> high-half VA of smode_entry
    csrw    mepc, t0
    li      gp, 2                   # marker: if we trap before S, gp stays 2
    mret

# ============================================================================
# S-mode payload — runs at VA 0xffffffff800000xx, satp Sv39 active.
# Every fetch/load/store now goes through the HPTW + TLB.
# ============================================================================
smode_entry:
    # Set up a stack pointer in the STACK megapage (VA 0x...82200000, the exact
    # silicon stack megapage backed by PTE 0x209000ef). Put sp near the top of
    # the 2 MB region so [sp+8] stays inside it.
    li      sp, 0xffffffff823f0000  # in L1[17] megapage (VA 0x...822xxxxx)

    # Useful VA bases (kept in callee-saved regs so the loop body is short).
    # s1 is pre-biased so the +0x28 offset reaches the stack cookie at
    # VA 0x...82203c00+0x28 = 0x...82203c28 (the silicon [sp+8]-style slot),
    # keeping all load/store immediates inside the signed-12-bit range.
    li      s1, 0xffffffff82203c00  # STACK megapage cookie base (L1[17])
    li      s2, 0xffffffff80200000  # scratch megapage VA base   (L1[1])
    li      s3, 0xffffffff80400000  # scratch megapage VA base   (L1[2])
    li      s4, 0xffffffff82400000  # scratch megapage VA base   (L1[18])
    li      s5, 0xffffffff80c00000  # 4 KB leaf 0 VA base        (L0[0])
    li      s6, 0xffffffff80c01000  # 4 KB leaf 1 VA base        (L0[1])
    li      s7, 0xffffffff80c02000  # 4 KB leaf 2 VA base        (L0[2])

    # a4 plays the silicon role of "the PTE/scratch address the sd writes" — a
    # mapped, writable location whose store keeps a sfence resident in MEM while
    # the following ld walks. We point it at the scratch megapage.
    mv      a4, s2

    li      t6, 0                   # running mismatch flag (0 = all good)
    li      s11, 0                  # round accumulator (arith filler)

    # ------------------------------------------------------------------
    # ROUND macro-style unroll. Each round performs the EXACT bug pattern:
    #     sd   <cookie>, 0(a4)      # store -> keeps pipeline busy
    #     sfence.vma <reg>          # FULL TLB flush (resident in MEM)
    #     ld   <dst>, off(<base>)   # load from a flushed megapage VA ->
    #                               # DTLB miss -> HPTW walk -> DTLB fill
    # back-to-back so the sfence is in MEM concurrently with the load's walk
    # (the exact silicon stall condition). Then verify the loaded cookie.
    # Interleaved arithmetic/branches keep it a realistic >=200-insn stream.
    # ------------------------------------------------------------------

    # ---- Pre-seed the megapage targets with known cookies (these stores also
    #      fault if any leaf PTE is wrong, catching a bad page table early). ----
    li      t0, 0x1122334455667788
    sd      t0, 0x28(s1)            # stack megapage cookie (VA 0x...82203c28)
    li      t0, 0xA5A5A5A5DEADBEEF
    sd      t0, 0x10(s2)            # scratch megapage 1
    li      t0, 0xCAFEF00DBAADF00D
    sd      t0, 0x20(s3)            # scratch megapage 2
    li      t0, 0x0F1E2D3C4B5A6978
    sd      t0, 0x40(s4)            # scratch megapage (L1[18])
    li      t0, 0x1111222233334444
    sd      t0, 0x100(s5)           # 4 KB leaf 0
    li      t0, 0x5555666677778888
    sd      t0, 0x100(s6)           # 4 KB leaf 1 (VA +0x1000)
    li      t0, 0x99990000AAAABBBB
    sd      t0, 0x100(s7)           # 4 KB leaf 2 (VA +0x2000)
    sfence.vma                      # flush so every following ld re-walks

    # =================== bug-pattern rounds (megapages) ===================
    # Round 1 — stack megapage (the EXACT silicon wedge leaf 0x209000ef)
    li      a2, 0x209000ef          # a2 holds the silicon stack leaf value
    sd      a2, 0(a4)               # sd  -> scratch (store resident in MEM)
    sfence.vma a5                   # sfence.vma (full flush) in MEM
    ld      s0, 0x28(s1)          # ld from the just-flushed STACK megapage VA
    li      t0, 0x1122334455667788
    bne     s0, t0, fail_mega       # gp=3 on mismatch / never reached on livelock
    add     s11, s11, s0            # arith filler
    xor     s11, s11, a2
    addi    s11, s11, 0x11

    # Round 2 — scratch megapage 1 (L1[1] = silicon code leaf value 0x200800ef)
    li      a2, 0x200800ef
    sd      a2, 8(a4)
    sfence.vma a5
    ld      s0, 0x10(s2)
    li      t0, 0xA5A5A5A5DEADBEEF
    bne     s0, t0, fail_mega
    slli    s11, s11, 1
    add     s11, s11, s0
    addi    s11, s11, -3

    # Round 3 — scratch megapage 2 (L1[2])
    li      a2, 0x201000ef
    sd      a2, 16(a4)
    sfence.vma a5
    ld      s0, 0x20(s3)
    li      t0, 0xCAFEF00DBAADF00D
    bne     s0, t0, fail_mega
    add     s11, s11, s3
    xor     s11, s11, s0
    andi    s11, s11, -1

    # Round 4 — scratch megapage (L1[18])
    li      a2, 0x209800ef
    sd      a2, 24(a4)
    sfence.vma a5
    ld      s0, 0x40(s4)
    li      t0, 0x0F1E2D3C4B5A6978
    bne     s0, t0, fail_mega
    sub     s11, s11, s0
    addi    s11, s11, 7
    or      s11, s11, a2

    # Round 5 — stack megapage AGAIN (re-walk after re-flush, like the kernel's
    # repeated __set_fixmap). This is the highest-fidelity repeat of the wedge.
    li      a2, 0x209000ef
    sd      a2, 0(a4)
    sfence.vma a5
    ld      s0, 0x28(s1)
    li      t0, 0x1122334455667788
    bne     s0, t0, fail_mega
    add     s11, s11, s0
    slli    s11, s11, 2
    addi    s11, s11, 1

    # Round 6 — scratch megapage 1 again, different offset within the megapage
    li      a2, 0x200800ef
    li      t1, 0xFEEDFACE0BADF00D
    sd      t1, 0x80(s2)            # write a fresh cookie inside the megapage
    sfence.vma a5
    ld      s0, 0x80(s2)            # re-walk, read it back
    bne     s0, t1, fail_mega
    add     s11, s11, s0
    xori    s11, s11, 0x55

    # =================== bug-pattern rounds (4 KB leaves) ===================
    # Round 7 — 4 KB leaf 0 (L0[0])
    li      a2, 0x203000ef
    sd      a2, 0(a4)
    sfence.vma a5
    ld      s0, 0x100(s5)
    li      t0, 0x1111222233334444
    bne     s0, t0, fail_4k        # gp=5 on 4 KB mismatch
    add     s11, s11, s0
    addi    s11, s11, 2

    # Round 8 — 4 KB leaf 1 (L0[1], VA +0x1000) — crosses a 4 KB page boundary
    li      a2, 0x203004ef
    sd      a2, 8(a4)
    sfence.vma a5
    ld      s0, 0x100(s6)
    li      t0, 0x5555666677778888
    bne     s0, t0, fail_4k
    xor     s11, s11, s0
    addi    s11, s11, 4

    # Round 9 — 4 KB leaf 2 (L0[2], VA +0x2000)
    li      a2, 0x203008ef
    sd      a2, 16(a4)
    sfence.vma a5
    ld      s0, 0x100(s7)
    li      t0, 0x99990000AAAABBBB
    bne     s0, t0, fail_4k
    add     s11, s11, s0
    slli    s11, s11, 1

    # Round 10 — interleave a 4 KB leaf write+flush+read with arithmetic between
    li      t1, 0x0123456789ABCDEF
    sd      t1, 0x140(s5)
    sfence.vma a5
    ld      s0, 0x140(s5)
    bne     s0, t1, fail_4k
    add     s11, s11, s0
    addi    s11, s11, -9

    # =================== loop a final batch of bug-pattern rounds ===========
    # A counted loop that repeats the megapage sd/sfence/ld pattern N times so
    # the retired-instruction stream comfortably exceeds 200 and the wedge is
    # re-exercised under a back-edge branch (cold TLB each iteration).
    li      t4, 12                  # loop count
    li      t5, 0                   # iteration index
    li      t3, 0xD00DFEED0BADCAFE  # rolling cookie
loop_rounds:
    add     t3, t3, t5              # mutate cookie per iteration
    sd      t3, 0x28(s1)            # write into the STACK megapage
    sd      a2, 0(a4)               # the "PTE store" that keeps MEM busy
    sfence.vma a5                   # full flush (resident in MEM)
    ld      s0, 0x28(s1)            # re-walk the stack megapage, read back
    bne     s0, t3, fail_mega
    add     s11, s11, s0            # arith filler
    xor     s11, s11, t5
    addi    t5, t5, 1
    blt     t5, t4, loop_rounds     # back-edge: cold-walk each iteration

    # =================== final sanity: cross-leaf sweep ====================
    # One more pass touching every leaf type after a global flush, checking the
    # last-written cookies survive the HPTW re-fill.
    sfence.vma
    ld      s0, 0x28(s1)            # stack megapage: still maps & reads back
    ld      s8, 0x100(s5)           # 4 KB leaf 0 -> must still read its cookie
    li      t0, 0x1111222233334444
    bne     s8, t0, fail_4k
    ld      s9, 0x80(s2)            # scratch megapage cookie from round 6
    li      t0, 0xFEEDFACE0BADF00D
    bne     s9, t0, fail_mega

    # All checks passed and the wedge load retired every time -> PASS.
    li      gp, 1
    ecall

fail_mega:
    li      gp, 3
    ecall

fail_4k:
    li      gp, 5
    ecall

# ============================================================================
# M-mode trap handler. The expected exit is the S-mode ecall (cause=9). Any
# other trap with gp != 1 is unexpected -> gp=4, cause in t6.
# ============================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    csrr    s10, minstret          # record retired-instruction count (x26) so the
                                   # end-of-test register dump proves >= 200 retired
    li      t5, 1
    beq     gp, t5, mtvec_spin     # already PASS: spin so TB sees `trap`
    # If gp is a deliberate fail marker (3 or 5), keep it; otherwise mark 4.
    li      t5, 3
    beq     gp, t5, mtvec_spin
    li      t5, 5
    beq     gp, t5, mtvec_spin
    li      gp, 4
mtvec_spin:
    j       mtvec_spin
