# exc_fault_matrix.S
# ============================================================================
# System-level vector for the 2026-06-15 exception fixes (MMU access-fault gate
# + data load/store page-fault wiring). Verifies the EXACT mcause for every
# DATA fault class, with page-fault vs access-fault distinguished correctly.
#
# LOAD sub-tests resume (mepc+=4) and run back to back; the final STORE sub-test
# ends on its fault (no resume) — store faults currently report mepc/mtval one
# instruction late (a separate, documented OOO store-exception-timing bug), so
# we check only the store CLASSIFICATION here, not its mepc/mtval.
#
#   T1 load  from invalid PTE         -> 13 (load page fault)
#   T2 load  from execute-only leaf   -> 13 (load page fault, R=0, MXR=0)
#   T3 load  from VALID leaf -> PA outside DRAM -> 5 (load ACCESS fault, PMA)
#                                        (regression: real access faults must
#                                         STILL fire; the gate must not eat them)
#   T4 store to invalid PTE           -> 15 (store/amo page fault)  [ends here]
#
# Page table (built in M-mode): ROOT @0x80021000 (satp PPN=0x80021), L1 @0x80022000
#   root[510] @0x80021ff0 = 0x20008801  ptr -> L1  (high-half 0xffffffff8.. gig)
#   L1[0]  @0x80022000 = 0x200000ef  megapage -> PA 0x80000000  (code/data/PTs)
#   L1[5]  @0x80022028 = 0           INVALID                    (T1, T4)
#   L1[6]  @0x80022030 = 0x201800c9  execute-only -> PA 0x80600000 (T2)
#   L1[8]  @0x80022040 = 0x040000ef  RWX -> PA 0x10000000 (outside DRAM) (T3)
#   VAs (vpn1 selects slot): T1/T4 0x..80a00000(5) T2 0x..80c00000(6) T3 0x..81000000(8)
#
#   gp=1 all correct ; gp=10+idx on a mismatch (cause in t6)
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    li      gp, 0
    la      t0, mbuild
    csrw    mepc, t0
    mret

mbuild:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    li      a1, 0x80022000
    li      t1, 0x20008801          # root[510] -> L1
    li      a3, 0x80021ff0
    sd      t1, 0(a3)
    li      t1, 0x200000ef          # L1[0] code/data megapage
    sd      t1, 0x000(a1)
    sd      zero, 0x028(a1)         # L1[5] INVALID (T1/T4)
    li      t1, 0x201800c9          # L1[6] execute-only (V|X|A|D) -> PA 0x80600000 (T2)
    sd      t1, 0x030(a1)
    li      t1, 0x040000ef          # L1[8] RWX -> PA 0x10000000 outside DRAM (T3)
    sd      t1, 0x040(a1)
    fence
    sfence.vma

    li      t0, 0x8000000000080021  # satp Sv39 PPN=0x80021
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800               # MPP=S
    csrw    mstatus, t0
    la      t0, smode_entry
    li      t1, 0xffffffff80000000
    or      t0, t0, t1
    csrw    mepc, t0
    li      gp, 2
    mret

smode_entry:
    li      s11, 1                  # T1 load invalid PTE -> 13
    li      t0, 0xffffffff80a00000
    ld      t1, 0(t0)

    li      s11, 2                  # T2 load execute-only -> 13
    li      t0, 0xffffffff80c00000
    ld      t1, 0(t0)

    li      s11, 3                  # T3 load valid -> bad PA -> 5
    li      t0, 0xffffffff81000000
    ld      t1, 0(t0)

    li      s11, 4                  # T4 store invalid PTE -> 15 (ends in handler)
    li      t0, 0xffffffff80a00000
    sd      x0, 0(t0)

    li      gp, 9                   # should never get here (T4 must trap)
    ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t4, 4
    beq     s11, t4, chk_store      # T4 store: check + end
    # loads: expected = 5 if s11==3 else 13
    li      t5, 13
    li      t4, 3
    bne     s11, t4, chk_load
    li      t5, 5
chk_load:
    bne     t6, t5, hfail
    csrr    t0, mepc
    addi    t0, t0, 4
    csrw    mepc, t0
    mret
chk_store:
    li      t5, 15
    bne     t6, t5, hfail
    li      gp, 1                   # all four classifications correct
    ecall
hfail:
    addi    gp, s11, 10             # gp = 10 + failing index, cause in t6
    ecall
