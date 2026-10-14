# B2: predictor stress with a self-checked result. (1) Recursion of depth 12 (> the 8-entry RAS),
# 50 times: f(n) = n + f(n-1), f(0) = 0 -> 78. (2) An indirect-call table whose target changes on
# every call (BTB retraining), with 32-bit jalr and c.jalr / c.jr. (3) Branches whose direction
# alternates (period 2) and follows a period-3 pattern (BHT).
# Result: a0 = PASS_MAGIC, s4 (x20) = failures
#include "common.h"
    .section .text.init
    .globl _start
_start:
    li   s4, 0
    li   sp, 0x80030000
    # ---- (1) deep recursion ----
    li   s8, 50
r1: li   a0, 12
    call rec
    li   t0, 78
    beq  a0, t0, 1f
    addi s4, s4, 1
1:  addi s8, s8, -1
    bnez s8, r1
    # ---- (2) indirect calls: target = tab[i % 3], 200 calls ----
    li   s8, 0
    li   s9, 0
    la   s10, tab
r2: li   t0, 3
    remu t1, s8, t0
    slli t1, t1, 3
    add  t1, t1, s10
    ld   t1, 0(t1)
    andi t0, s8, 1
    beqz t0, 2f
    jalr ra, 0(t1)                   # 32-bit indirect call
    j    3f
2:
    .option push
    .option rvc
    c.jalr t1                        # compressed indirect call
    .option pop
3:  addi s8, s8, 1
    li   t0, 200
    bltu s8, t0, r2
    li   t0, 998                     # 67*3 + 67*5 + 66*7
    beq  s9, t0, 4f
    addi s4, s4, 1
4:  # ---- (3) branch patterns over 300 iterations ----
    li   s8, 0
    li   s9, 0                       # period 2: +1 odd, +2 even
    li   s11, 0                      # period 3: +4 when i % 3 == 0
r3: andi t0, s8, 1
    bnez t0, 5f
    addi s9, s9, 2
    j    6f
5:  addi s9, s9, 1
6:  li   t0, 3
    remu t1, s8, t0
    bnez t1, 7f
    addi s11, s11, 4
7:  addi s8, s8, 1
    li   t0, 300
    bltu s8, t0, r3
    li   t0, 450                     # 150*1 + 150*2
    beq  s9, t0, 8f
    addi s4, s4, 1
8:  li   t0, 400                     # 100 * 4
    beq  s11, t0, 9f
    addi s4, s4, 1
9:  PASS_EXIT

rec:
    addi sp, sp, -16
    sd   ra, 8(sp)
    sd   a0, 0(sp)
    beqz a0, 1f
    addi a0, a0, -1
    call rec
    ld   t0, 0(sp)
    add  a0, a0, t0
1:  ld   ra, 8(sp)
    addi sp, sp, 16
    ret

fa: addi s9, s9, 3
    ret
fb: addi s9, s9, 5
    .option push
    .option rvc
    c.jr ra
    .option pop
fc: addi s9, s9, 7
    ret

    .section .data
    .align 3
tab: .dword fa, fb, fc
