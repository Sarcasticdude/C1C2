# minimal 1-round megapage TLBFlush bug-pattern test (bisect helper)
.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, mbuild
    csrw    mepc, t0
    li      gp, 0
    mret
mbuild:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0
    li      a0, 0x80021000
    li      a1, 0x80022000
    li      t1, 0x20008801
    li      a3, 0x80021ff0
    sd      t1, 0(a3)               # root[510] -> L1
    li      t1, 0x200000ef
    sd      t1, 0x000(a1)           # L1[0] code/data megapage
    li      t1, 0x209000ef
    sd      t1, 0x088(a1)           # L1[17] stack megapage (silicon leaf)
    fence
    sfence.vma
    li      t0, 0x8000000000080021
    csrw    satp, t0
    sfence.vma
    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, smode_entry
    li      t1, 0xffffffff80000000
    or      t0, t0, t1
    csrw    mepc, t0
    li      gp, 2
    mret
smode_entry:
    li      s1, 0xffffffff82203c00   # stack megapage VA
    li      a4, 0xffffffff82203c00   # a4 = mapped writable VA for the PTE-store
    # pre-seed the cookie via a translated store (cold walk #1)
    li      t0, 0x1122334455667788
    sd      t0, 0x28(s1)
    sfence.vma
    # THE BUG PATTERN: sd ; sfence.vma ; ld  (back-to-back)
    li      a2, 0x209000ef
    sd      a2, 0(a4)
    sfence.vma a5
    ld      s0, 0x28(s1)             # <-- the wedge load (stack megapage)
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
