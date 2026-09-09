# cdc_hiword_rmw — max-concurrency variant of cdc_hiword_evict.
# NO draining fence between write and read: interleaved read-modify-write keeps
# the axi_cdc AR/R (refill) and AW/W/B (writeback) FIFOs simultaneously occupied,
# and the real MIG servicing overlapping read+write to aliasing lines. This is the
# harshest test for a torn/stale UPPER word arriving on an in-flight read beat.
#
# Each outer pass: for every (set, alias-line, dword) READ the current value,
# VERIFY it equals the value written last pass, then WRITE the next pass's value.
# The third alias write evicts the first line's just-written data (2-way LRU) so
# the NEXT pass's read of that line forces a refill that races this pass's still
# draining writeback. Scoreboard all 64 bits every read.
#
# Report (via +repro_os): PASS t6=0x600d600d; MISMATCH t6=0xbad0bad0
# (t5=observed, t4=expected, t3=addr); M-except t6=0xdeadbeef (t3=mcause,t4=mtval,t5=mepc)

.equ REGION_BASE, 0x80100000
.equ SET_STRIDE,  0x8000
.equ ALIAS_STRIDE,0x1000
.equ NSETS,       4
.equ NALIAS,      3
.equ NDW,         4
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

.macro GEN_VALUE
    li   a4, 0x9E3779B9
    slli a4, a4, 32
    li   a5, 0x7F4A7C15
    add  a4, a4, a5
    mul  a2, a3, a4
    li   a6, 0xA5A5A5A5
    slli a5, a6, 32
    or   a6, a6, a5
    xor  a2, a2, a6
.endm

# idx from (k=s7,set=s8,alias=s9,dw=s10)
.macro CALC_IDX
    li   a3, NSETS
    mul  a3, s7, a3
    add  a3, a3, s8
    li   t0, NALIAS
    mul  a3, a3, t0
    add  a3, a3, s9
    li   t0, NDW
    mul  a3, a3, t0
    add  a3, a3, s10
.endm

.macro CALC_ADDR
    li   a1, REGION_BASE
    li   t0, SET_STRIDE
    mul  t1, s8, t0
    add  a1, a1, t1
    li   t0, ALIAS_STRIDE
    mul  t1, s9, t0
    add  a1, a1, t1
    slli t1, s10, 3
    add  a1, a1, t1
.endm

main:
    # ---- prime pass (k=0): write initial values, no verify ----
    li   s7, 0
    li   s8, 0
pw_set:
    li   s9, 0
pw_alias:
    li   s10, 0
pw_dw:
    CALC_IDX
    GEN_VALUE
    CALC_ADDR
    sd   a2, 0(a1)
    addi s10, s10, 1
    li   t0, NDW
    blt  s10, t0, pw_dw
    addi s9, s9, 1
    li   t0, NALIAS
    blt  s9, t0, pw_alias
    addi s8, s8, 1
    li   t0, NSETS
    blt  s8, t0, pw_set

    # ---- interleaved RMW passes k=1..KITERS-1: read(verify prev) + write(next) ----
    li   s7, 1
rmw_k:
    li   s8, 0
rmw_set:
    li   s9, 0
rmw_alias:
    li   s10, 0
rmw_dw:
    # expected = value(prev idx with k-1)
    addi s7, s7, -1            # temporarily k-1
    CALC_IDX
    addi s7, s7, 1            # restore k
    GEN_VALUE                 # a2 = expected (prev)
    CALC_ADDR                # a1 = addr
    ld   t5, 0(a1)          # observed
    bne  t5, a2, mismatch
    # write next value for this pass
    CALC_IDX                 # idx with current k
    GEN_VALUE                # a2 = new value
    sd   a2, 0(a1)          # no fence: races refills/writebacks
    addi s10, s10, 1
    li   t0, NDW
    blt  s10, t0, rmw_dw
    addi s9, s9, 1
    li   t0, NALIAS
    blt  s9, t0, rmw_alias
    addi s8, s8, 1
    li   t0, NSETS
    blt  s8, t0, rmw_set
    addi s7, s7, 1
    li   t0, KITERS
    blt  s7, t0, rmw_k

    # final verify pass: read back last-written values
    li   s7, KITERS
    addi s7, s7, -1           # last k written
    li   s8, 0
fv_set:
    li   s9, 0
fv_alias:
    li   s10, 0
fv_dw:
    CALC_IDX
    GEN_VALUE
    CALC_ADDR
    ld   t5, 0(a1)
    bne  t5, a2, mismatch
    addi s10, s10, 1
    li   t0, NDW
    blt  s10, t0, fv_dw
    addi s9, s9, 1
    li   t0, NALIAS
    blt  s9, t0, fv_alias
    addi s8, s8, 1
    li   t0, NSETS
    blt  s8, t0, fv_set

    li   gp, 1
    li   t6, 0x600d600d
    j    spin
mismatch:
    mv   t4, a2
    mv   t3, a1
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
