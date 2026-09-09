# wb_b2b_hiword — directed repro #4: the KNOWN prior suspect — the L2 load-return
# high-word-not-latched-on-ack, where back-to-back single-cycle L2 HITS stitch a
# 64-bit value from two cycles and the high word can zero/corrupt.
#
# This does NOT evict. It first warms a line so the 64-bit values are L2-resident,
# then issues a tight stream of back-to-back ld of 64-bit values each with a
# NON-ZERO HIGH WORD (sign-extended-looking 0xFFFFFFFF_xxxxxxxx, the exact silicon
# signature 0xffffffff8278ee73 -> 0x000000008278ee73), checking after EACH load
# that the high word is intact. Back-to-back means: next ld's address drives the
# data-RAM addr0_i while the current ld's mux cone is being captured — the precise
# condition LDRET_ACKLATCH / L2RD_SETTLE_STALL target.
#
# 8 doublewords in two adjacent 32B lines (set 0 and set 1), preloaded with
# 0xFFFFFFFF_(BASE+offset). The loop loads them in sequence (b2b), and on each
# load verifies high32 == 0xFFFFFFFF. Any zeroed/corrupt high word -> gp=2 with
# the offending index in t5 and bad value in t6.
#
# PASS gp=1: all NITER*8 loads returned correct high word AND correct low word.

.section .text
.globl _start
.equ NITER,    16
.equ BASE,     0x80100000

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s2, BASE
    li      s3, 0xFFFFFFFF
    slli    s3, s3, 32             # high-word pattern in place: 0xFFFFFFFF_00000000

    # preload 8 doublewords: dw[k] = 0xFFFFFFFF_<lowk>, lowk = 0x8278ee00+k
    li      t3, 0x8278ee00
    li      t4, 0                  # k
pl:
    slli    t1, t4, 3              # k*8
    add     t1, s2, t1
    or      t2, s3, t3             # 0xFFFFFFFF_<low>
    sd      t2, 0(t1)
    addi    t3, t3, 1
    addi    t4, t4, 1
    li      t5, 8
    bne     t4, t5, pl

    # fence to make sure stores are visible (drain store queue into L2)
    fence

    li      s4, NITER
    li      s5, 0                  # iter

    li      s6, 0x8278ee00         # expected low base
    li      s7, 0xFFFFFFFF
    slli    s7, s7, 32             # high mask

iter:
    li      t4, 0                  # k = 0
    li      t3, 0x8278ee00         # expected low
inner:
    slli    t0, t4, 3
    add     t0, s2, t0
    ld      t1, 0(t0)              # back-to-back 64-bit L2-hit load
    # check high word
    and     t2, t1, s7
    bne     t2, s3, fail_hi
    # check low word
    and     t2, t1, s7             # reuse: clear, want low
    xor     t2, t1, t2             # t2 = low bits of t1
    bne     t2, t3, fail_lo
    addi    t3, t3, 1
    addi    t4, t4, 1
    li      t5, 8
    bne     t4, t5, inner

    addi    s5, s5, 1
    bne     s5, s4, iter

    li      gp, 1
    j       done
fail_hi:
    li      gp, 2
    mv      t5, t4                 # index
    mv      t6, t1                 # corrupt value
    j       done
fail_lo:
    li      gp, 3
    mv      t5, t4
    mv      t6, t1
    j       done
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
