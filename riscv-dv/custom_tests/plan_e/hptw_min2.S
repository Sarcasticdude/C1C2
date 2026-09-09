# minimal bug-pattern test with PRELOADED page tables (no runtime PT stores)
.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0
    li      a1, 0x80022000           # build PT at runtime (was preloaded; self-contained)
    li      t1, 0x20008801 ; li a3, 0x80021ff0 ; sd t1, 0(a3)   # root[510] -> L1
    li      t1, 0x200000ef ; sd t1, 0x000(a1)   # L1[0]  code/data
    li      t1, 0x200800ef ; sd t1, 0x008(a1)   # L1[1]  scratch (0x80200000)
    li      t1, 0x201000ef ; sd t1, 0x010(a1)   # L1[2]  (0x80400000)
    li      t1, 0x209000ef ; sd t1, 0x088(a1)   # L1[17] stack (0x82400000)
    li      t1, 0x209800ef ; sd t1, 0x090(a1)   # L1[18] (0x82600000)
    fence ; sfence.vma
    li      t0, 0x8000000000080021    # satp Sv39 PPN=0x80021 (PT preloaded in DDR)
    csrw    satp, t0
    sfence.vma
    li      t0, 0x800                 # MPP=S
    csrw    mstatus, t0
    la      t0, smode_entry
    li      t1, 0xffffffff80000000
    or      t0, t0, t1
    csrw    mepc, t0
    li      gp, 2
    mret
smode_entry:
    li      s1, 0xffffffff82203c00    # stack megapage VA
    li      a4, 0xffffffff80200000    # PTE-scratch in a DIFFERENT megapage (L1[1], like silicon)
    li      a5, 0xffffffffc0000000    # sfence operand (a real VA, like silicon)
    li      t0, 0x1122334455667788
    sd      t0, 0x28(s1)              # seed the cookie (cold walk fills DTLB)
    sfence.vma
    # BUG PATTERN: sd ; sfence.vma ; ld back-to-back
    li      a2, 0x209000ef
    sd      a2, 0(a4)
    sfence.vma a5
    ld      s0, 0x28(s1)              # wedge load (stack megapage, just flushed)
    li      t0, 0x1122334455667788
    bne     s0, t0, fail
    li      gp, 1
    ecall
fail:
    li      gp, 3
    ecall
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, mspin
    li      t5, 3
    beq     gp, t5, mspin
    li      gp, 4
mspin:
    j       mspin
