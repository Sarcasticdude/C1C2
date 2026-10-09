# L8: store queue (LSUDQ). Stores are queued with address/strobe/data and retire from the ROB
# only after their D$ ack; loads and stores share one in-order queue. M-mode, satp=Bare.
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches, s2 (x18) = exceptions taken (must be 1)
#include "common.h"
.macro CHECK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    li   s5, BUF
    sd   zero, 0(s5)
    sd   zero, 8(s5)
    # 1. sub-dword stores merged into one dword, back to back, then read back
    li   t0, 0x11
    sb   t0, 0(s5)
    li   t0, 0x2233
    sh   t0, 2(s5)
    li   t0, 0x44
    sb   t0, 1(s5)
    li   t0, 0x55667788
    sw   t0, 4(s5)
    ld   a0, 0(s5)
    CHECK a0, 0x5566778822334411
    lbu  a1, 1(s5)
    CHECK a1, 0x44
    lhu  a2, 2(s5)
    CHECK a2, 0x2233
    # 2. RAW: load right after a store to the same address
    li   t0, 0xCAFEF00D12345678
    sd   t0, 8(s5)
    ld   a0, 8(s5)
    CHECK a0, 0xCAFEF00D12345678
    # 3. WAR: an older load must see the old value
    ld   a0, 8(s5)
    li   t1, 0x0BADBEEF
    sd   t1, 8(s5)
    CHECK a0, 0xCAFEF00D12345678
    ld   a1, 8(s5)
    CHECK a1, 0x0BADBEEF
    # 4. WAW: the younger store wins
    li   t0, 0x111
    li   t1, 0x222
    sd   t0, 16(s5)
    sd   t1, 16(s5)
    ld   a0, 16(s5)
    CHECK a0, 0x222
    # 5. store data straight from the ALU and from a load
    li   t0, 40
    addi t0, t0, 2
    sd   t0, 24(s5)
    ld   t1, 24(s5)
    sd   t1, 32(s5)
    addi t2, t1, 1
    sd   t2, 40(s5)
    ld   a0, 32(s5)
    ld   a1, 40(s5)
    CHECK a0, 42
    CHECK a1, 43
    # 6. 16-store burst (queue full most of the time), then read back
    li   t0, 0x1000
    sd   t0, 64(s5)
    addi t0, t0, 1
    sd   t0, 72(s5)
    addi t0, t0, 1
    sd   t0, 80(s5)
    addi t0, t0, 1
    sd   t0, 88(s5)
    addi t0, t0, 1
    sd   t0, 96(s5)
    addi t0, t0, 1
    sd   t0, 104(s5)
    addi t0, t0, 1
    sd   t0, 112(s5)
    addi t0, t0, 1
    sd   t0, 120(s5)
    ld   a0, 64(s5)
    ld   a1, 88(s5)
    ld   a2, 120(s5)
    CHECK a0, 0x1000
    CHECK a1, 0x1003
    CHECK a2, 0x1007
    # 7. miss stores: one D$ set, evictions while the queue drains
    li   s6, MISSBUF
    li   t6, 4096
    mv   t1, s6
    li   t0, 0x700
    sd   t0, 0(t1)
    add  t1, t1, t6
    addi t0, t0, 1
    sd   t0, 0(t1)
    add  t1, t1, t6
    addi t0, t0, 1
    sd   t0, 0(t1)
    add  t1, t1, t6
    addi t0, t0, 1
    sd   t0, 0(t1)
    add  t1, t1, t6
    addi t0, t0, 1
    sd   t0, 0(t1)
    ld   a0, 0(s6)
    add  t1, s6, t6
    add  t1, t1, t6
    ld   a1, 0(t1)
    CHECK a0, 0x700
    CHECK a1, 0x702
    # 8. self-modifying code: store `li a5, 0x55` (addi x15,x0,0x55 = 0x05500793) and run it
    la   t1, smc_slot
    li   t0, 0x05500793
    sw   t0, 0(t1)
    .word 0x0000100f             # fence.i (no Zifencei in -march)
    li   a5, 0
    jal  ra, smc_slot
    CHECK a5, 0x55
    # 9. MMIO store/load behind queued stores
    sd   zero, 48(s5)
    sd   zero, 56(s5)
    li   t1, CLINT_MTIMECMP
    li   t0, 0x123456789A
    sd   t0, 0(t1)
    ld   a0, 0(t1)
    CHECK a0, 0x123456789A
    li   t0, -1
    sd   t0, 0(t1)
    # 10. AMO behind queued stores
    li   t0, 5
    sd   t0, 128(s5)
    addi t1, s5, 128
    li   t2, 3
    amoadd.d a0, t2, (t1)
    ld   a1, 128(s5)
    CHECK a0, 5
    CHECK a1, 8
    # 11. exception behind queued stores: the older stores must be in memory when the handler
    #     runs, the younger store must not be
    li   t0, 0xA1
    li   t1, 0xB2
    li   t2, 0xC3
    sd   zero, 136(s5)
    sd   zero, 144(s5)
    sd   zero, 152(s5)
    sd   t0, 136(s5)
    sd   t1, 144(s5)
exc:ld   a0, 1(s5)              # misaligned -> load address misaligned (4)
    sd   t2, 152(s5)            # younger: must not be visible in the handler
    ld   a1, 152(s5)
    CHECK a1, 0xC3
    CHECK s2, 1
    PASS_EXIT

    .balign 4
smc_slot:
    nop                         # replaced at run time by `li a5, 0x55`
    ret

    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 4
    beq  t3, t4, 1f
    li   a0, 0xBAD7
    ecall
1:  addi s2, s2, 1
    ld   t3, 136(s5)
    li   t4, 0xA1
    beq  t3, t4, 2f
    addi s4, s4, 1
2:  ld   t3, 144(s5)
    li   t4, 0xB2
    beq  t3, t4, 3f
    addi s4, s4, 1
3:  ld   t3, 152(s5)
    beqz t3, 4f
    addi s4, s4, 1
4:  csrr t3, mepc
    la   t4, exc
    beq  t3, t4, 5f
    addi s4, s4, 1
5:  addi t3, t3, 4
    csrw mepc, t3
    mret
