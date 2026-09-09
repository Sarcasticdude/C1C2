# dram_rw_pattern — write/verify a 2-phase pattern over 32 doublewords at 0x80100000.
# Phase 1: incrementing (addr_index), verify all 32.
# Phase 2: bitwise complement of each value, overwrite SAME locations, verify all 32.
# Exercises write-after-write + read-after-write correctness through the cache.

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

main:
    # ---- TEST BODY ----
    # t0 = DRAM base, s2 = count (32), each doubleword is 8 bytes.
    li      t0, 0x80100000          # base of DDR test region

    # ---- Phase 1: write incrementing pattern value=index ----
    li      t1, 0                   # index i = 0
p1_write:
    li      t2, 32
    bge     t1, t2, p1_verify       # done writing 32 dwords
    slli    t3, t1, 3               # byte offset = i * 8
    add     t4, t0, t3              # addr = base + offset
    sd      t1, 0(t4)               # store value = i
    addi    t1, t1, 1
    j       p1_write

    # ---- Phase 1: verify all 32 read back as index ----
p1_verify:
    li      t1, 0                   # index i = 0
p1_check:
    li      t2, 32
    bge     t1, t2, p2_write        # all 32 verified, go to phase 2
    slli    t3, t1, 3               # byte offset = i * 8
    add     t4, t0, t3              # addr = base + offset
    ld      t5, 0(t4)               # got
    bne     t1, t5, done            # expected (i) != got -> FAIL (gp stays 0)
    addi    t1, t1, 1
    j       p1_check

    # ---- Phase 2: overwrite each location with bitwise complement (~i) ----
p2_write:
    li      t1, 0                   # index i = 0
p2_w_loop:
    li      t2, 32
    bge     t1, t2, p2_verify       # done writing 32 dwords
    slli    t3, t1, 3               # byte offset = i * 8
    add     t4, t0, t3              # addr = base + offset
    not     t6, t1                  # value = ~i (64-bit complement)
    sd      t6, 0(t4)               # overwrite SAME location
    addi    t1, t1, 1
    j       p2_w_loop

    # ---- Phase 2: verify all 32 read back as ~index ----
p2_verify:
    li      t1, 0                   # index i = 0
p2_check:
    li      t2, 32
    bge     t1, t2, all_done        # all 32 verified -> PASS
    slli    t3, t1, 3               # byte offset = i * 8
    add     t4, t0, t3              # addr = base + offset
    ld      t5, 0(t4)               # got
    not     t6, t1                  # expected = ~i
    bne     t6, t5, done            # expected (~i) != got -> FAIL (gp stays 0)
    addi    t1, t1, 1
    j       p2_check

all_done:
    li      gp, 1                   # PASS: all writes/reads correct through cache
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
