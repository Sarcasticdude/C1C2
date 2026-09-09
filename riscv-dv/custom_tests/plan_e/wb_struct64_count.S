# wb_struct64_count — directed repro #2: refcount lives INSIDE a struct, the
# low 32 bits is the count, and the WHOLE 64-bit doubleword is read/written with
# ld/sd (the exact 64-bit L2 return path that the silicon high-word-drop and the
# LDRET_ACKLATCH fix are about). amo_evict_interleave's 64-bit counter used
# amoadd.d (AMO path); this uses PLAIN ld/sd RMW under the SAME eviction pressure
# so it exercises the normal 64-bit load-return word-stitch on a refill-hit.
#
# Struct layout at CW_ADDR (8 bytes, one doubleword inside a 32B line):
#   [31:0]  = count      (incremented by 1 each iter)
#   [63:32] = sentinel   (0xA5A5A5A5, must survive — high word integrity check)
#
# Each iter: ld the doubleword, add 1 to the LOW word only (preserving the high
# sentinel), evict/refill the line via same-set evictor sweep, sd it back.
# If the load-return drops/zeroes the high word, the sentinel corrupts -> gp=3.
# If the low-word count diverges -> gp=2.
#
# PASS gp=1: low32 == N AND high32 == 0xA5A5A5A5.

.section .text
.globl _start
.equ N,        24
.equ CW_ADDR,  0x80100000
.equ EVICT0,   0x80110000
.equ ESTRIDE,  0x1000
.equ KEV,      6
.equ SENT,     0xA5A5A5A5

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s2, CW_ADDR
    # init struct: high = sentinel, low = 0  ->  doubleword = SENT<<32 | 0
    li      s6, SENT
    slli    s6, s6, 32             # s6 = 0xA5A5A5A5_00000000
    sd      s6, 0(s2)
    li      s4, N
    li      s5, 0

    li      s7, 0xFFFFFFFF         # low-word mask
    li      s8, SENT
    slli    s8, s8, 32             # expected high in place

loop:
    ld      t0, 0(s2)              # read whole doubleword
    # increment ONLY the low 32 bits, preserve high
    and     t3, t0, s7             # t3 = low
    addi    t3, t3, 1
    and     t3, t3, s7             # keep 32-bit
    and     t4, t0, s7             # (reuse) clear low of original
    xor     t5, t0, t4             # t5 = high bits only (t0 with low zeroed)
    or      t0, t5, t3             # recombine high|lowcount

    # evict/refill the line
    li      a4, EVICT0
    li      a5, ESTRIDE
    li      a6, KEV
ev_loop:
    sd      s5, 0(a4)
    add     a4, a4, a5
    addi    a6, a6, -1
    bnez    a6, ev_loop

    sd      t0, 0(s2)              # write back

    addi    s5, s5, 1
    bne     s5, s4, loop

    # verify
    ld      t1, 0(s2)
    and     t2, t1, s7             # low
    li      t3, N
    bne     t2, t3, fail_low
    # high
    li      t4, 0xFFFFFFFF
    slli    t4, t4, 32             # high mask
    and     t5, t1, t4
    bne     t5, s8, fail_high

    li      gp, 1
    j       done
fail_low:
    li      gp, 2
    mv      t6, t1                 # capture corrupt value
    j       done
fail_high:
    li      gp, 3
    mv      t6, t1
    j       done
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
