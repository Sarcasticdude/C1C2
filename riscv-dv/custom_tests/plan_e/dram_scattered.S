# dram_scattered — 16 unique 64-bit stores to 16 scattered DRAM addresses
# (0x80100000 + i*0x2000, i=0..15), each in a distinct cache line/page,
# forcing 16 independent cold-miss line fills. Then read each back + verify.
# value(i) = 0xA5A50000 + (i<<8) + i. PASS iff all 16 readbacks match.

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
    # ---- STORE PHASE ----
    # t0 = base address, advances by 0x2000 each iter
    # t1 = loop index i (0..15)
    # t2 = stride (0x2000)
    # t3 = base value (0xA5A50000)
    # a0 = per-iter value
    li      t0, 0x80100000
    li      t1, 0
    li      t2, 0x2000
    li      t3, 0xA5A50000
    li      s2, 16                   # loop bound (do NOT use gp as scratch)

store_loop:
    bge     t1, s2, verify_phase     # i >= 16 -> done storing
    # value = 0xA5A50000 + (i<<8) + i
    slli    a0, t1, 8                # i << 8
    add     a0, a0, t1               # + i
    add     a0, a0, t3               # + 0xA5A50000
    sd      a0, 0(t0)                # scattered store
    add     t0, t0, t2               # next scattered address
    addi    t1, t1, 1                # i++
    j       store_loop

verify_phase:
    # ---- VERIFY PHASE ----
    # Recompute each expected value, load back, compare.
    li      t0, 0x80100000           # reset base address
    li      t1, 0                    # reset index
    # t2 (stride), t3 (base value), s2 (bound) still valid

verify_loop:
    bge     t1, s2, all_pass         # i >= 16 -> every check passed
    # expected = 0xA5A50000 + (i<<8) + i
    slli    a1, t1, 8                # i << 8
    add     a1, a1, t1               # + i
    add     a1, a1, t3               # + 0xA5A50000  (a1 = expected)
    ld      a2, 0(t0)                # got
    bne     a1, a2, done             # mismatch -> FAIL (gp != 1 path below)
    add     t0, t0, t2               # next scattered address
    addi    t1, t1, 1                # i++
    j       verify_loop

all_pass:
    li      gp, 1                    # PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
