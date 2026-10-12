# L12: read-after-write through the COMMITTED store queue (LSUDQ_CQ), any LSU build.
# A store retires as soon as it is the ROB head and is written later; a younger load that
# overlaps it must wait for that write (no stale D$ data). Every pattern runs with 0..24 nops
# between the store and the load, so the load meets the store speculative, committed but not
# yet written, being written, or written. Sizes/offsets: dword, byte into dword, half/word
# reads of a byte write, word/half writes, 8 byte stores read as one dword, a different dword
# of the same line (no dependency), and the same patterns on lines that miss and evict dirty
# lines (one D$ set).
# Result: a0 = PASS_MAGIC, s4 (x20) = mismatches
#include "common.h"
.equ SLOT,   0x80040000            # one 64 B line per gap value
.equ CONFL,  0x80200000            # stride 4096: one D$ set (4 ways) -> misses + evictions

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

.macro RAWSET base, n
    li   s5, \base
    li   t0, 0x1122334455667788
    sd   t0, 0(s5)
    GAP  \n
    ld   a0, 0(s5)
    CHK  a0, 0x1122334455667788
    li   t0, 0xA5
    sb   t0, 3(s5)
    GAP  \n
    ld   a0, 0(s5)
    CHK  a0, 0x11223344A5667788
    lhu  a1, 2(s5)
    CHK  a1, 0xA566
    lb   a2, 3(s5)
    CHK  a2, 0xFFFFFFFFFFFFFFA5
    li   t0, 0xDEADBEEF
    sw   t0, 4(s5)
    GAP  \n
    ld   a0, 0(s5)
    CHK  a0, 0xDEADBEEFA5667788
    lw   a3, 4(s5)
    CHK  a3, 0xFFFFFFFFDEADBEEF
    li   t0, 0x1234
    sh   t0, 6(s5)
    GAP  \n
    lwu  a4, 4(s5)
    CHK  a4, 0x1234BEEF
    li   t0, 0x10
    sb   t0, 8(s5)
    addi t0, t0, 1
    sb   t0, 9(s5)
    addi t0, t0, 1
    sb   t0, 10(s5)
    addi t0, t0, 1
    sb   t0, 11(s5)
    addi t0, t0, 1
    sb   t0, 12(s5)
    addi t0, t0, 1
    sb   t0, 13(s5)
    addi t0, t0, 1
    sb   t0, 14(s5)
    addi t0, t0, 1
    sb   t0, 15(s5)
    GAP  \n
    ld   a5, 8(s5)
    CHK  a5, 0x1716151413121110
    li   t0, 0x5555
    sd   t0, 16(s5)
    ld   a6, 8(s5)                 # other dword of the line: no dependency
    CHK  a6, 0x1716151413121110
    ld   a7, 16(s5)
    CHK  a7, 0x5555
    li   t0, 0x66
    sd   t0, 24(s5)
    li   t0, 0x77
    sd   t0, 24(s5)                # two committed stores to one dword: the younger wins
    GAP  \n
    ld   a7, 24(s5)
    CHK  a7, 0x77
.endm

# Six lines of one D$ set: stores evict dirty lines while the loads read them back.
.macro MISSSET n
    li   s5, CONFL
    li   s6, 4096
    li   t0, 0x100 + \n
    mv   t1, s5
    .rept 6
    sd   t0, 0(t1)
    addi t0, t0, 1
    add  t1, t1, s6
    .endr
    GAP  \n
    li   t0, 0x100 + \n
    mv   t1, s5
    .rept 6
    ld   t2, 0(t1)
    beq  t2, t0, 2f
    addi s4, s4, 1
2:  addi t0, t0, 1
    add  t1, t1, s6
    .endr
    li   t0, 0xBEEF00 + \n         # store + immediate load of a line that is being evicted
    sd   t0, 8(s5)
    ld   t2, 8(s5)
    beq  t2, t0, 3f
    addi s4, s4, 1
3:
.endm

    .section .text.init
    .globl _start
_start:
    li   s4, 0
    .irp n, 0, 1, 2, 3, 4, 6, 8, 12, 16, 24
    RAWSET SLOT + \n * 64, \n
    .endr
    .irp n, 0, 1, 2, 4, 8, 16
    MISSSET \n
    .endr
    PASS_EXIT
