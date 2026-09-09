# sv39 misaligned-trap mtval test (mirrors kernel->OpenSBI path).
# Two megapages: VA 0x80000000 (identity, for code) and VA 0x40000000 -> PA 0x80000000
# (data window at a NON-DRAM VA so the VA-based pmachecker marks it non-cacheable =>
# zicclsm_suppress=0 => misaligned access TRAPS, exactly like a high kernel VA).
# In S-mode do a misaligned LOAD then STORE at VA 0x40000006/0x40000004.
# Trap to M-mode handler: assert mcause (4 load /6 store) AND mtval == the misaligned VA.
# gp=1 => BOTH correct(mtval faithful in sv39); gp=3 => mtval WRONG; x29=actual mtval.
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   a1, 0x80100000          # root table
    # root[2] (VA 0x80000000) -> L1_code @ 0x80101000
    li   t1, 0x80101000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0x1
    sd   t1, 16(a1)
    # root[1] (VA 0x40000000) -> L1_data @ 0x80102000
    li   t1, 0x80102000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0x1
    sd   t1, 8(a1)
    # L1_code[0] = megapage PA 0x80000000 RWX (identity for code)
    li   a2, 0x80101000
    li   t1, 0x80000000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0xCF
    sd   t1, 0(a2)
    # L1_data[0] = megapage PA 0x80000000 RWX (VA 0x40000000 -> PA 0x80000000)
    li   a3, 0x80102000
    li   t1, 0x80000000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0xCF
    sd   t1, 0(a3)
    fence
    sfence.vma
    li   t0, 0x8000000000080100  # satp: sv39, root PPN=0x80100
    csrw satp, t0
    sfence.vma
    li   t0, 0x800               # mstatus MPP=S
    csrw mstatus, t0
    la   t0, smode_entry
    csrw mepc, t0
    li   s3, 0                   # verified-trap counter
    mret
smode_entry:
    # subtest 1: misaligned LOAD at VA 0x40000006 (mapped, non-cacheable VA-view)
    li   s0, 4
    li   s1, 0x40000006
    li   t1, 0x40000006
    lw   t2, 0(t1)
    # subtest 2: misaligned STORE at VA 0x40000004
    li   s0, 6
    li   s1, 0x40000004
    li   t1, 0x40000004
    li   t2, 0x1234
    sd   t2, 0(t1)
    # both done
    li   t5, 2
    beq  s3, t5, pass
    li   gp, 5
1:  j 1b
pass:
    li   gp, 1
2:  j 2b
.align 2
mtvec_handler:
    csrr t3, mcause
    csrr t4, mtval
    mv   x28, t3
    mv   x29, t4                 # expose actual mtval
    bne  t3, s0, badc
    bne  t4, s1, badv
    addi s3, s3, 1
    csrr t5, mepc
    addi t5, t5, 4              # lw/sd here are 4-byte
    csrw mepc, t5
    mret
badc:
    li   gp, 2
3:  j 3b
badv:
    li   gp, 3                   # mtval WRONG in sv39
4:  j 4b
