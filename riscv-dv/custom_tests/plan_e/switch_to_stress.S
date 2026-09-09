# switch_to / context-restore RED gate (M-mode). Mimics the silicon fault shape: a burst
# of dependent loads (restore ra + callee-saved from a "task context"), then an indirect
# jr ra on the just-loaded ra. Targets whether CVW_DATA_DOREG +1 read latency mistimes the
# ROB load-result latch -> a load returns the wrong value / ra dropped.
# Mapping: sN <- ctx[N+1] = 0xFFFFFFFF_0000000(N+1)  (N=0..9);  ra <- ctx[0] = &land.
#   gp=1 : all loads correct, jr ra landed every iter (CLEAN)
#   gp=5 : a loaded value was WRONG (silent load drop reproduced); t6 = (regidx<<32)|gotlow
#   gp=4 : jr ra faulted = ra dropped -> jumped to garbage (the silicon signature)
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
    la   s11, ctx
    la   t0, land
    sd   t0, 0(s11)           # ctx[0] = &land
    li   t1, 1
1:  li   t2, -1
    slli t2, t2, 32
    or   t2, t2, t1           # ctx[i] = 0xFFFFFFFF_0000000<i>
    slli t3, t1, 3
    add  t3, s11, t3
    sd   t2, 0(t3)
    addi t1, t1, 1
    li   t4, 14
    blt  t1, t4, 1b
    fence
    li   s10, 4000
loop:
    ld   s0, 8(s11)          # ctx[1]
    ld   s1, 16(s11)         # ctx[2]
    ld   s2, 24(s11)         # ctx[3]
    ld   s3, 32(s11)         # ctx[4]
    ld   s4, 40(s11)         # ctx[5]
    ld   s5, 48(s11)         # ctx[6]
    ld   s6, 56(s11)         # ctx[7]
    ld   s7, 64(s11)         # ctx[8]
    ld   s8, 72(s11)         # ctx[9]
    ld   s9, 80(s11)         # ctx[10]
    ld   ra, 0(s11)          # ctx[0] = &land, loaded LAST -> tight load-use
    jr   ra                  # indirect jump on just-loaded ra
land:
    # check each sN == 0xFFFFFFFF_0000000(N+1); on mismatch t6=(idx<<32)|low, gp=5
    li   t4, -1
    slli t4, t4, 32          # t4 = 0xFFFFFFFF_00000000 base
    ori  t5, t4, 1
    bne  s0, t5, m0
    ori  t5, t4, 2
    bne  s1, t5, m1
    ori  t5, t4, 3
    bne  s2, t5, m2
    ori  t5, t4, 4
    bne  s3, t5, m3
    ori  t5, t4, 5
    bne  s4, t5, m4
    ori  t5, t4, 6
    bne  s5, t5, m5
    ori  t5, t4, 7
    bne  s6, t5, m6
    ori  t5, t4, 8
    bne  s7, t5, m7
    ori  t5, t4, 9
    bne  s8, t5, m8
    ori  t5, t4, 10
    bne  s9, t5, m9
    addi s10, s10, -1
    bnez s10, loop
    li   gp, 1
    ecall
m0: li t6, 0; j fail
m1: li t6, 1; j fail
m2: li t6, 2; j fail
m3: li t6, 3; j fail
m4: li t6, 4; j fail
m5: li t6, 5; j fail
m6: li t6, 6; j fail
m7: li t6, 7; j fail
m8: li t6, 8; j fail
m9: li t6, 9; j fail
fail:
    slli t6, t6, 32          # t6 high = failing register index
    li   gp, 5
    ecall
    .align 2
mtvec_handler:
    li   gp, 4               # jr ra faulted = ra dropped
    ecall
.section .data
.align 12
ctx:
    .zero 256
