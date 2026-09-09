# store_doubling_test — reproduce the silicon "trailing-unit byte doubling" store bug.
#
# Silicon ground truth: kernel printk stores into __log_buf come out with the
# LAST 2 BYTES of each stored string/value DUPLICATED:
#   "My Custom RV64IMAC SoC" -> "...SoCoC"   (trailing "oC" doubled)
#   "...2026"                -> "...202626"  (trailing "26" doubled)
# Every 64-bit hex value printed has its last byte doubled.
# Renode boots the SAME kernel with NO doubling -> silicon-only candidate.
#
# This test stresses the store DATA path the way memcpy/__memcpy does:
#   - a dword (sd) copy loop for the aligned body
#   - a sub-word TAIL handled by sw / sh / sb (the "last unit" of the copy)
# then reads every destination byte back and checks:
#   (a) exact match to the source pattern (no corruption anywhere)
#   (b) specifically that the byte(s) PAST the intended end were NOT overwritten
#       with a duplicate of the trailing unit (the silicon signature).
#
# Layout in DRAM (0x80100000):
#   SRC region : 0x80100000  (pattern 0x01,0x02,...,sequential)
#   DST region : 0x80101000  (pre-filled with 0xEE guard bytes, then copied into)
# PASS (gp=1) only if every copy width produces an exact copy AND the guard byte
# immediately after the copied region is still 0xEE (i.e. nothing got doubled past
# the end).

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

# -----------------------------------------------------------------------------
# Registers (callee-clobbered, M-mode test, no ABI):
#   s0 = SRC base   0x80100000
#   s1 = DST base   0x80101000
#   gp = result (must end == 1)
# -----------------------------------------------------------------------------
main:
    li      s0, 0x80100000          # SRC
    li      s1, 0x80101000          # DST
    li      gp, 0                   # assume FAIL until all subtests pass

    # ---- Build a known source pattern: 64 bytes, value = (index+1)&0xFF ----
    # Use sb so the source itself is byte-exact (also a first sb exercise).
    li      t1, 0                   # i
    li      t2, 64
src_fill:
    bge     t1, t2, src_done
    add     t3, s0, t1
    addi    t4, t1, 1               # value = i+1
    andi    t4, t4, 0xFF
    sb      t4, 0(t3)
    addi    t1, t1, 1
    j       src_fill
src_done:

    # =====================================================================
    # SUBTEST 1: dword (sd) copy loop of 6 dwords (48 bytes) + a 3-byte tail
    #   (mimics memcpy of a 51-byte string: aligned body via sd, tail via
    #    sh + sb -> the "last 2 bytes" are the sh tail; this is exactly the
    #    pattern that would double "oC" / "26").
    # Pre-fill 64 bytes of DST with 0xEE guard.
    # =====================================================================
    li      t1, 0
    li      t2, 64
    li      t5, 0xEE
dst_guard:
    bge     t1, t2, guard_done
    add     t3, s1, t1
    sb      t5, 0(t3)
    addi    t1, t1, 1
    j       dst_guard
guard_done:

    # ---- aligned body: copy 6 dwords (48 bytes) with sd ----
    li      t1, 0                   # byte offset
    li      t2, 48
sd_body:
    bge     t1, t2, sd_tail
    add     t3, s0, t1              # src addr
    add     t4, s1, t1             # dst addr
    ld      t6, 0(t3)
    sd      t6, 0(t4)
    addi    t1, t1, 8
    j       sd_body
sd_tail:
    # ---- tail: bytes 48,49 via sh (the "last 2 bytes"), byte 50 via sb ----
    add     t3, s0, t1             # src @48
    add     t4, s1, t1            # dst @48
    lh      t6, 0(t3)
    sh      t6, 0(t4)             # store last halfword (the doubling-prone unit)
    addi    t1, t1, 2             # offset 50
    add     t3, s0, t1
    add     t4, s1, t1
    lb      t6, 0(t3)
    sb      t6, 0(t4)             # final byte
    # copied region = bytes [0,51) ; guard at offset 51 must still be 0xEE.

    # ---- verify all 51 copied bytes exact ----
    li      t1, 0
    li      t2, 51
v1_loop:
    bge     t1, t2, v1_guard
    add     t3, s0, t1
    add     t4, s1, t1
    lbu     t5, 0(t3)            # expected
    lbu     t6, 0(t4)            # got
    bne     t5, t6, fail
    addi    t1, t1, 1
    j       v1_loop
v1_guard:
    # ---- the decisive check: byte at offset 51 must still be guard 0xEE.
    # If the store path duplicated the last unit, offset 51 (and maybe 52)
    # would hold a copy of the trailing data instead of 0xEE.
    add     t4, s1, t1           # offset 51
    lbu     t6, 0(t4)
    li      t5, 0xEE
    bne     t5, t6, fail
    # also check offset 52 is guard (in case a whole halfword doubled)
    addi    t4, t4, 1
    lbu     t6, 0(t4)
    bne     t5, t6, fail

    # =====================================================================
    # SUBTEST 2: pure sb copy loop (byte memcpy) of 13 bytes, then guard.
    #   Mimics the byte-granular __memcpy slow path. Last unit = single byte.
    # DST2 = DST + 128
    # =====================================================================
    li      s2, 0x80101080         # DST2
    # guard 32 bytes
    li      t1, 0
    li      t2, 32
    li      t5, 0xEE
g2:
    bge     t1, t2, g2done
    add     t3, s2, t1
    sb      t5, 0(t3)
    addi    t1, t1, 1
    j       g2
g2done:
    # copy 13 bytes via sb
    li      t1, 0
    li      t2, 13
c2:
    bge     t1, t2, c2done
    add     t3, s0, t1
    add     t4, s2, t1
    lbu     t6, 0(t3)
    sb      t6, 0(t4)
    addi    t1, t1, 1
    j       c2
c2done:
    # verify 13 bytes
    li      t1, 0
    li      t2, 13
v2:
    bge     t1, t2, v2g
    add     t3, s0, t1
    add     t4, s2, t1
    lbu     t5, 0(t3)
    lbu     t6, 0(t4)
    bne     t5, t6, fail
    addi    t1, t1, 1
    j       v2
v2g:
    # guard byte at offset 13 must be 0xEE (no last-byte doubling)
    add     t4, s2, t1
    lbu     t6, 0(t4)
    li      t5, 0xEE
    bne     t5, t6, fail

    # =====================================================================
    # SUBTEST 3: sw copy loop (word memcpy) of 3 words (12 bytes) + guard.
    #   Last unit = a 32-bit word.  DST3 = DST + 256.
    # =====================================================================
    li      s3, 0x80101100
    li      t1, 0
    li      t2, 32
    li      t5, 0xEE
g3:
    bge     t1, t2, g3done
    add     t3, s3, t1
    sb      t5, 0(t3)
    addi    t1, t1, 1
    j       g3
g3done:
    li      t1, 0
    li      t2, 12
c3:
    bge     t1, t2, c3done
    add     t3, s0, t1
    add     t4, s3, t1
    lw      t6, 0(t3)
    sw      t6, 0(t4)
    addi    t1, t1, 4
    j       c3
c3done:
    li      t1, 0
    li      t2, 12
v3:
    bge     t1, t2, v3g
    add     t3, s0, t1
    add     t4, s3, t1
    lbu     t5, 0(t3)
    lbu     t6, 0(t4)
    bne     t5, t6, fail
    addi    t1, t1, 1
    j       v3
v3g:
    # guard bytes at offset 12,13,14,15 must all be 0xEE (no word doubling)
    li      t1, 12
    li      t2, 16
    li      t5, 0xEE
v3gl:
    bge     t1, t2, all_pass
    add     t4, s3, t1
    lbu     t6, 0(t4)
    bne     t5, t6, fail
    addi    t1, t1, 1
    j       v3gl

all_pass:
    li      gp, 1                  # PASS
fail:
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
