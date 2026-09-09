# hptw_invalid_pte_fault.S
# ============================================================================
# Directed reproduction test for the silicon get_page_from_freelist fault
# (2026-06-15). A load whose Sv39 walk reaches a VALID level-2 (root) PTE that
# points to a level-1 table whose selected entry is INVALID (V=0) MUST raise a
# LOAD PAGE FAULT (mcause = 13), per the RISC-V privileged spec (a PTE with
# V=0 is a page fault). On silicon the same situation reported a LOAD ACCESS
# FAULT (mcause = 5), which is NOT delegated by OpenSBI's medeleg (bit 5 = 0)
# and therefore wedged in M-mode instead of producing a kernel oops.
#
# This mirrors the observed silicon page table:
#   satp -> root PT ; root[vpn2] VALID non-leaf -> L1 PT ; L1[vpn1] = 0 INVALID
#
# Page table (built at runtime in M-mode, in DRAM the HPTW can walk):
#   ROOT @ PA 0x80021000  (satp PPN = 0x80021)
#   L1   @ PA 0x80022000
#   root[510] @0x80021ff0 = 0x20008801   ptr -> L1   (V=1, RWX=0; non-leaf)
#   L1[0]     @0x80022000 = 0x200000ef    2 MB megapage -> PA 0x80000000
#                                         (maps CODE 0x80000000 + DATA/PTs so
#                                          S-mode I-fetch + the HPTW walk work)
#   L1[5]     @0x80022028 = 0             INVALID  <-- the test target
#
# VA layout (Sv39, sign-extended high-half):
#   code VA 0xffffffff80000000 (vpn2=510 vpn1=0) -> PA 0x80000000  (mapped)
#   TEST VA 0xffffffff80a00000 (vpn2=510 vpn1=5) -> root[510] valid -> L1[5]=0
#                                                    -> EXPECT load page fault
#
# Result: gp (x3)
#   gp=1  mcause == 13 (load page fault)   -> SoC CORRECT (spec-compliant)
#   gp=5  mcause == 5  (load access fault) -> SILICON BUG REPRODUCED
#   gp=6  some other mcause (value in t6)
#   gp=7  the load returned with no fault  -> unexpected
#   gp=2  trapped before reaching S-mode   -> page-table/PMP setup error
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP = M
    csrw    mstatus, t0
    li      t4, 0                   # trap-handler done-flag (must be 0 pre-trap)
    li      gp, 0
    la      t0, mbuild
    csrw    mepc, t0
    mret

# ----------------------------------------------------------------------------
# M-mode: open PMP, build the Sv39 page table, program satp, mret -> S-mode.
# ----------------------------------------------------------------------------
mbuild:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # A=NAPOT, X|W|R over all memory
    csrw    pmpcfg0, t0

    li      a1, 0x80022000          # L1 base PA
    li      t1, 0x20008801          # root[510] = ptr -> L1 (non-leaf)
    li      a3, 0x80021ff0          # &root[510]
    sd      t1, 0(a3)
    li      t1, 0x200000ef          # L1[0] = 2 MB megapage -> PA 0x80000000
    sd      t1, 0x000(a1)
    sd      zero, 0x028(a1)         # L1[5] = INVALID (explicit 0 over any X)

    fence
    sfence.vma

    li      t0, 0x8000000000080021  # satp = Sv39, ASID=0, PPN=0x80021
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800               # MPP = S
    csrw    mstatus, t0
    la      t0, smode_entry
    li      t1, 0xffffffff80000000  # high-half VA base of the code megapage
    or      t0, t0, t1
    csrw    mepc, t0
    li      gp, 2                   # if we trap before S, gp stays 2
    mret

# ----------------------------------------------------------------------------
# S-mode payload: a single load through the VALID-L2 -> INVALID-L1 walk.
# ----------------------------------------------------------------------------
smode_entry:
    li      t0, 0xffffffff80a00000  # vpn2=510 (valid) -> vpn1=5 (L1[5]=0 invalid)
    ld      t1, 0(t0)               # EXPECT: load page fault, mcause = 13
    li      gp, 7                   # only reached if the load did NOT fault
    ecall

# ----------------------------------------------------------------------------
# M-mode trap handler: classify the fault cause once, then ecall to end.
# ----------------------------------------------------------------------------
.align 2
mtvec_handler:
    bnez    t4, end_ecall           # 2nd entry (our own ecall) -> just end
    li      t4, 1
    csrr    t6, mcause              # latch cause for the reg dump
    li      t5, 13
    beq     t6, t5, set_pass
    li      t5, 5
    beq     t6, t5, set_bug
    li      gp, 6                   # some other cause (in t6)
    j       end_ecall
set_pass:
    li      gp, 1                   # CORRECT: load page fault (13)
    j       end_ecall
set_bug:
    li      gp, 5                   # BUG REPRODUCED: load access fault (5)
    j       end_ecall
end_ecall:
    ecall
