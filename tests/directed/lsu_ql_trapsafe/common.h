# Shared definitions for the LSU_QL_TRAPSAFE directed tests (M-mode, bare metal).
.equ CLINT_MTIMECMP, 0x20014000
.equ CLINT_MTIME,    0x2001BFF8
.equ HOTBUF,         0x80010000      # 60 x 8B hot slots (D$ hits)
.equ MISSBUF,        0x80100000      # 16 slots at a 4096 B stride: same set of a 4 KB-way D$ -> misses/evictions
.equ PASS_MAGIC,     0x600D600D
.equ FAIL_EXC,       0xBADE0000

# 15 data registers: a0-a7, t0-t2, s8-s11; value(r) = (gen << 8) | r, gen<<8 lives in s7
.macro LOAD_DATA
    ori a0,  s7, 0
    ori a1,  s7, 1
    ori a2,  s7, 2
    ori a3,  s7, 3
    ori a4,  s7, 4
    ori a5,  s7, 5
    ori a6,  s7, 6
    ori a7,  s7, 7
    ori t0,  s7, 8
    ori t1,  s7, 9
    ori t2,  s7, 10
    ori s8,  s7, 11
    ori s9,  s7, 12
    ori s10, s7, 13
    ori s11, s7, 14
.endm

# verify n slots at base (stride bytes apart): slot i must equal s7 | (i % 15).
# mismatches -> s4 += 1, first bad address -> s0. Clobbers t0,t1,t2,a0,a1,a2,a3.
.macro VERIFY base_reg, stride, n
    li   t0, 0
    mv   t1, \base_reg
    li   t2, \n
    li   a2, 15
    li   a3, \stride
1:
    ld   a0, 0(t1)
    remu a1, t0, a2
    or   a1, a1, s7
    beq  a0, a1, 2f
    addi s4, s4, 1
    bnez s0, 2f
    mv   s0, t1
2:
    addi t0, t0, 1
    add  t1, t1, a3
    bltu t0, t2, 1b
.endm
