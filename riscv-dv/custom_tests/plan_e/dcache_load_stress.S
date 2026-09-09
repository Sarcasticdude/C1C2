# D-cache read-out DISCRIMINATOR (M-mode). Stores a known pattern, then loads it
# back in a cross-line-jumping order (forces D$ read-ADDRESS transitions so the D$
# silmodel injection fires). Each load is compared to its known value.
#   gp=1 : every load correct (D$ read-out clean)
#   gp=5 : a load returned the WRONG value (D$ read-out tear reproduced == the
#          LOAD-origin kernfs a0=0 class)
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
    la   a0, dregion          # base of 4KB data region
    # fill 256 doublewords with KERNEL-POINTER-SHAPED values: mem[i] has a NONZERO
    # HIGH word (0xFFFFFFFF) so the [63:32] read-out skew (which zeroes the high word)
    # is DETECTABLE. mem[i] = 0xFFFFFFFF_00000000 | i.
    li   t1, 0
1:  slli t2, t1, 3
    add  t3, a0, t2
    li   t4, -1               # 0xFFFFFFFFFFFFFFFF
    slli t4, t4, 32           # 0xFFFFFFFF_00000000
    or   t4, t4, t1           # high=0xFFFFFFFF, low=i
    sd   t4, 0(t3)
    addi t1, t1, 1
    li   t5, 256
    blt  t1, t5, 1b
    fence
    # load-heavy pass: idx = (i*17) & 255 -> jumps ~136 bytes each step = different
    # cache line each load -> D$ read-address transitions.
    li   s0, 0                # mismatch count
    li   s2, 30              # passes
2:  li   t1, 0
3:  li   t6, 17
    mul  t2, t1, t6
    andi t2, t2, 255         # slot index
    slli t3, t2, 3
    add  t3, a0, t3
    ld   t4, 0(t3)           # THE load under test (D$ read-out)
    li   t5, -1
    slli t5, t5, 32
    or   t5, t5, t2          # expected = 0xFFFFFFFF_0000000<idx>
    beq  t4, t5, 4f
    addi s0, s0, 1           # mismatch = D$ tear (high word zeroed)
4:  addi t1, t1, 1
    li   t6, 256
    blt  t1, t6, 3b
    addi s2, s2, -1
    bnez s2, 2b
    bnez s0, fail
    li   gp, 1               # all loads correct
    ecall
fail:
    li   gp, 5               # a load returned wrong value (tear)
    ecall
    .align 2
mtvec_handler:
    li   gp, 4
    ecall
.section .data
.align 12
dregion:
    .zero 4096
