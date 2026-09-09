# store_pf_check.S
# ============================================================================
# Verifies the 2026-06-15 store-exception fix: a store to an invalid PTE must
# raise STORE PAGE FAULT (mcause 15) with mepc == the store's PC and mtval ==
# the store's virtual address (NOT the next instruction's, the prior bug).
#
#   gp=1  mcause==15 AND mepc==store PC AND mtval==store VA   -> FIXED
#   gp=2  mcause != 15
#   gp=3  mepc  != store PC          (the old one-instruction-late bug)
#   gp=4  mtval != store VA
#   gp=8  store did not fault at all
#
# Page table: ROOT @0x80021000 (satp PPN=0x80021), L1 @0x80022000
#   root[510]=ptr->L1 ; L1[0]=code/data megapage ; L1[5]=INVALID (store target)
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
    sd      zero, 0x028(a1)         # L1[5] INVALID
    fence
    sfence.vma
    li      t0, 0x8000000000080021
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
    la      s2, store_insn          # s2 = expected store PC (high-half VA)
    li      t4, 0xffffffff80000000
    or      s2, s2, t4
    li      s3, 0xffffffff80a00000  # s3 = expected store VA (mtval)
    li      t0, 0xffffffff80a00000
store_insn:
    sd      x0, 0(t0)               # store to invalid PTE -> store page fault 15
    li      gp, 8                   # reached only if NO fault (bug)
    ecall
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 15
    bne     t6, t5, fail_cause
    csrr    t1, mepc
    bne     t1, s2, fail_mepc
    csrr    t1, mtval
    bne     t1, s3, fail_mtval
    li      gp, 1
    ecall
fail_cause:  li gp, 2 ; ecall
fail_mepc:   li gp, 3 ; ecall
fail_mtval:  li gp, 4 ; ecall
