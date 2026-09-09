# sv39 spanning-fetch repro at icache index matching silicon (line offset 0xa80, same [11:6] as 0x80bbea80).
# Spanning slliw planted at 0x80000a82 (word 0x80000a80/0x80000a84), executed under sv39.
#   gp=1 fetch correct (a4=0xBABE0000) ; gp=5 ILLEGAL (REPRODUCED) ; gp=2 wrongval ; gp=4 other-trap
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    # sv39 identity map 0x80000000..0x88000000
    li   a1, 0x80100000        # root PT (above our code/data)
    li   a2, 0x80101000        # L1 PT
    li   t1, 0x80101000
    srli t1, t1, 12
    slli t1, t1, 10
    ori  t1, t1, 0x1
    sd   t1, 16(a1)            # root[2]
    li   t2, 0
    li   t3, 0x80000000
1:
    srli t4, t3, 12
    slli t4, t4, 10
    ori  t4, t4, 0xCF
    slli t5, t2, 3
    add  t5, a2, t5
    sd   t4, 0(t5)
    addi t2, t2, 1
    li   t6, 0x200000
    add  t3, t3, t6
    li   t6, 64
    bne  t2, t6, 1b
    # plant spanning bytes at 0x80000a80 (index 0x2a, matches silicon line)
    li   t0, 0x80000a80
    li   t1, 0x171b0001
    sw   t1, 0(t0)
    li   t1, 0x80820107       # [a4,a5]=0x0107 slliw-hi ; [a6,a7]=0x8082 c.jr ra
    sw   t1, 4(t0)
    fence
    fence.i
    # enable sv39, S-mode
    li   t0, 0x8000000000080100   # satp MODE=8, PPN=0x80100
    csrw satp, t0
    sfence.vma
    li   t0, 0x00000800
    csrw mstatus, t0
    la   t0, smode
    csrw mepc, t0
    mret
smode:
    li   gp, 0xBAD
    li   a4, 0x0000babe
    la   ra, report
    li   t0, 0x80000a80
    jr   t0
report:
    li   t3, 0xbabe0000
    bne  a4, t3, rwrong
    li   gp, 1
    j    done
rwrong:
    li   gp, 2
    j    done
.align 2
mtvec_handler:
    csrr t5, mcause
    li   t3, 2
    bne  t5, t3, mother
    li   gp, 5
    j    done
mother:
    li   gp, 4
    j    done
done:
    ecall
