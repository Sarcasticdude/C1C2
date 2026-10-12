# L16: a cacheable store followed by an access that does NOT go through the queues (LSUDQ_CQ):
# a CSR, an MMIO store/load (blocking path), an AMO, LR/SC and FENCE, each on the same DRAM
# address the store wrote (where meaningful), with 0..3 nops in between; then the same with
# the store buffer full in front.
# No jump/branch between LR and SC (that case livelocks without LSUDQ_AMOQ, see L11).
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches
#include "common.h"
.equ DATA, 0x80090000

.macro CHK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm
.macro GAP n
    .rept \n
    nop
    .endr
.endm

.macro ORDSET n
    li   s5, DATA + \n * 128
    # CSR right behind a store
    li   t0, 0x7700 + \n
    sd   t0, 0(s5)
    GAP  \n
    csrw mscratch, t0
    csrr t1, mscratch
    ld   t2, 0(s5)
    CHK  t1, 0x7700 + \n
    CHK  t2, 0x7700 + \n
    # MMIO store + load (mtimecmp; interrupts are off) right behind a DRAM store
    li   t0, 0x1200 + \n
    sd   t0, 8(s5)
    GAP  \n
    li   t1, CLINT_MTIMECMP
    li   t2, 0x55AA0000 + \n
    sd   t2, 0(t1)
    ld   t3, 0(t1)
    CHK  t3, 0x55AA0000 + \n
    ld   t3, 8(s5)
    CHK  t3, 0x1200 + \n
    # AMO on the address a store just wrote
    li   t0, 5
    sd   t0, 16(s5)
    GAP  \n
    li   t1, 3
    addi a2, s5, 16
    amoadd.d a0, t1, (a2)
    CHK  a0, 5
    ld   a1, 16(s5)
    CHK  a1, 8
    li   t0, 0x11
    sw   t0, 24(s5)
    GAP  \n
    li   t1, 0x22
    addi a2, s5, 24
    amoswap.w a0, t1, (a2)
    CHK  a0, 0x11
    lw   a1, 24(s5)
    CHK  a1, 0x22
    li   t0, 0x0F0
    sb   t0, 33(s5)                # byte inside the word an amoor.w covers
    GAP  \n
    li   t1, 0x1
    addi a2, s5, 32
    amoor.w a0, t1, (a2)
    li   t5, 0xF000
    and  a0, a0, t5
    CHK  a0, 0xF000
    lwu  a1, 32(s5)
    li   t5, 0xF001
    and  a1, a1, t5
    CHK  a1, 0xF001
    # LR/SC on the address a store just wrote
    li   t0, 7
    sd   t0, 40(s5)
    GAP  \n
    addi a2, s5, 40
    li   t1, 9
    lr.d a0, (a2)
    sc.d a3, t1, (a2)
    CHK  a0, 7
    CHK  a3, 0
    ld   a1, 40(s5)
    CHK  a1, 9
    # FENCE between a store and a load of it
    li   t0, 0x99
    sd   t0, 48(s5)
    fence rw, rw
    ld   t1, 48(s5)
    CHK  t1, 0x99
.endm

    .section .text.init
    .globl _start
_start:
    li   s4, 0
    .irp n, 0, 1, 2, 3
    ORDSET \n
    .endr
    # store buffer full in front of an AMO and an MMIO load
    li   s5, DATA + 0x800
    li   t0, 1
    sd   t0, 0(s5)
    sd   t0, 8(s5)
    sd   t0, 16(s5)
    sd   t0, 24(s5)
    sd   t0, 32(s5)
    sd   t0, 40(s5)
    sd   t0, 48(s5)
    sd   t0, 56(s5)
    li   t1, 4
    amoadd.d a0, t1, (s5)
    CHK  a0, 1
    li   t1, CLINT_MTIME
    ld   t2, 0(t1)                 # MMIO load behind 7 committed stores
    ld   a1, 56(s5)
    CHK  a1, 1
    ld   a1, 0(s5)
    CHK  a1, 5
    PASS_EXIT
