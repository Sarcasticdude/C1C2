# Shared definitions for the lsulq (load request queue) directed tests. M-mode, satp=Bare,
# so every cacheable load is queue-eligible. Result: a0 = PASS_MAGIC, s4 (x20) = mismatches.
.equ CLINT_MTIMECMP, 0x20014000
.equ CLINT_MTIME,    0x2001BFF8
.equ BUF,            0x80010000      # 64 x 8 B data slots (D$ hits after the fill)
.equ MISSBUF,        0x80100000      # slots at a 4096 B stride: same D$ set -> misses
.equ PASS_MAGIC,     0x600D600D

# value stored in slot i of a buffer = SEED ^ (i * 0x0101010101010101)
.equ SEED,           0x5A5A0000C3C3F00F

# FILL base, stride, n : slot i <- SEED ^ (i * K). Clobbers t0-t3.
.macro FILL base, stride, n
    li   t0, 0
    li   t1, \base
    li   t2, SEED
    li   t3, 0x0101010101010101
1:  mul  t4, t0, t3
    xor  t4, t4, t2
    sd   t4, 0(t1)
    addi t0, t0, 1
    li   t4, \stride
    add  t1, t1, t4
    li   t4, \n
    bltu t0, t4, 1b
.endm

# EXPECT reg, i : s4 += (reg != SEED ^ (i*K)). Clobbers t5, t6.
.macro EXPECT reg, i
    li   t5, (\i) * 0x0101010101010101
    li   t6, SEED
    xor  t5, t5, t6
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm

.macro PASS_EXIT
    li   a0, PASS_MAGIC
    bnez s4, 1f
    ecall
1:  li   a0, 0xBAD
    ecall
.endm
