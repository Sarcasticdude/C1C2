# cdc_hiword_lean — lean, DEFINITELY-COMPLETING real-MIG + Y2 axi_cdc upper-word
# tear hunter. Same eviction/refill stress as cdc_hiword_evict but the inner
# dword loop is mul-free (all shift/xor/add) so wall time is dominated by real
# DRAM traffic, not integer compute -> completes and yields a final verdict.
#
# 4 sets x 3 aliasing lines (stride 0x1000 -> same L2 set, 2-way, 3rd write evicts
# 1st -> writeback) x 4 dwords/line (all 4 beats). value carries distinct high+low
# words per (line,dword,k). Full 64-bit scoreboard on every readback.
# Report via +repro_os: PASS t6=0x600d600d; MISMATCH t6=0xbad0bad0 (t5=obs,t4=exp,
# t3=addr); M-except t6=0xdeadbeef (t3=mcause,t4=mtval,t5=mepc).

.equ REGION_BASE, 0x80100000
.equ KITERS,      6

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    li   s0, REGION_BASE
    # GOLDEN (64b) in s2 (only used once per line to spread seed)
    li   s2, 0x9E3779B9
    slli s2, s2, 32
    li   t0, 0x7F4A7C15
    add  s2, s2, t0

    li   s7, 0                  # k
k_loop:
    # kk = (k<<40) ^ k  -> perturbs BOTH words per pass
    slli s3, s7, 40
    xor  s3, s3, s7            # s3 = kk

    # ================= WRITE phase =================
    li   s8, 0                  # set (0..3)
w_set:
    slli s4, s8, 15           # set*0x8000
    add  s4, s0, s4           # set_base
    li   s9, 0                  # alias (0..2)
w_alias:
    slli s5, s9, 12           # alias*0x1000
    add  s5, s4, s5           # line_base (in s5)
    # seed = (set*3 + alias) * GOLDEN   (1 mul per line, hoisted)
    slli t1, s8, 1
    add  t1, t1, s8           # set*3
    add  t1, t1, s9           # linid
    mul  s6, t1, s2           # seed (s6)
    li   s10, 0                 # dword (0..3)
w_dw:
    slli t2, s10, 3           # dword*8
    add  a1, s5, t2           # addr
    xor  a2, s6, s3           # seed ^ kk
    xor  a2, a2, t2           # ^ (dword<<3)  -> value (distinct per dword)
    sd   a2, 0(a1)
    addi s10, s10, 1
    li   t0, 4
    blt  s10, t0, w_dw
    addi s9, s9, 1
    li   t0, 3
    blt  s9, t0, w_alias
    addi s8, s8, 1
    li   t0, 4
    blt  s8, t0, w_set

    fence

    # ================= READ-VERIFY phase =================
    li   s8, 0
r_set:
    slli s4, s8, 15
    add  s4, s0, s4
    li   s9, 0
r_alias:
    slli s5, s9, 12
    add  s5, s4, s5
    slli t1, s8, 1
    add  t1, t1, s8
    add  t1, t1, s9
    mul  s6, t1, s2
    li   s10, 0
r_dw:
    slli t2, s10, 3
    add  a1, s5, t2
    xor  a2, s6, s3
    xor  a2, a2, t2           # expected value -> a2
    ld   t5, 0(a1)           # observed -> t5 (x30)
    bne  t5, a2, mismatch
    addi s10, s10, 1
    li   t0, 4
    blt  s10, t0, r_dw
    addi s9, s9, 1
    li   t0, 3
    blt  s9, t0, r_alias
    addi s8, s8, 1
    li   t0, 4
    blt  s8, t0, r_set

    addi s7, s7, 1
    li   t0, KITERS
    blt  s7, t0, k_loop

    li   gp, 1
    li   t6, 0x600d600d
    j    spin
mismatch:
    mv   t4, a2                 # x29 = expected
    mv   t3, a1                 # x28 = failing addr
    li   gp, 0
    li   t6, 0xbad0bad0
spin:
    j    spin
.align 2
mtvec_handler:
    csrr t3, mcause
    csrr t4, mtval
    csrr t5, mepc
    li   t6, 0xdeadbeef
    j    mtvec_handler
