# CDC/MEMFIFO refill RED gate (M-mode). Working set = 128 KB (>> L1/L2), so loads MISS
# to DRAM and refill data crosses the axi_cdc MEMFIFO (mig_clk->core_clk 8:1). Values are
# kernel-pointer-shaped (nonzero high word 0xFFFFFFFF) so a high-word read-out tear on the
# refill is DETECTABLE. Verifies every load over several passes.
#   gp=1 : every load correct across all passes (CDC/MEMFIFO refill path CLEAN)
#   gp=5 : a load returned a wrong value (refill tear reproduced); t6=index, a3=got
#   gp=4 : a trap fired
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   gp, 0xBAD
    la   a0, dregion
    li   a1, 16384           # 16384 dwords = 128 KB working set (>> cache)
    # fill: mem[i] = 0xFFFFFFFF_00000000 | i
    li   t1, 0
1:  slli t2, t1, 3
    add  t3, a0, t2
    li   t4, -1
    slli t4, t4, 32
    or   t4, t4, t1
    sd   t4, 0(t3)
    addi t1, t1, 1
    blt  t1, a1, 1b
    fence
    li   s1, 6               # verify passes
2:  li   t1, 0
3:  slli t2, t1, 3
    add  t3, a0, t2
    ld   t4, 0(t3)           # load under test (misses -> refill via CDC MEMFIFO)
    li   t5, -1
    slli t5, t5, 32
    or   t5, t5, t1          # expected 0xFFFFFFFF_<i>
    bne  t4, t5, mism
    addi t1, t1, 1
    blt  t1, a1, 3b
    addi s1, s1, -1
    bnez s1, 2b
    li   gp, 1
    ecall
mism:
    mv   a3, t4              # got value
    mv   t6, t1              # index
    li   gp, 5
    ecall
    .align 2
mtvec_handler:
    li   gp, 4
    ecall
.section .data
.align 12
dregion:
    .zero 131072
