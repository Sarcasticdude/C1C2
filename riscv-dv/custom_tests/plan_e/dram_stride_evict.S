# dram_stride_evict — write 64 cache-line-strided DRAM words, then read back.
# Stride 0x800 over a 32KB span forces eviction/writeback of earlier L1 lines;
# the read-back pass proves writeback kept the data correct.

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
    # Pass 1: store value (0xE00000 + i) to 0x80100000 + i*0x800, i=0..63
    li      t0, 0x80100000          # base address
    li      t1, 0x800               # stride
    li      t2, 0                    # i = 0
    li      t3, 64                   # loop bound
    li      t4, 0x00E00000           # value base

store_loop:
    mul     t5, t2, t1              # t5 = i * stride
    add     t5, t0, t5              # t5 = base + i*stride
    add     t6, t4, t2             # t6 = 0xE00000 + i  (expected value)
    sd      t6, 0(t5)               # store unique 64-bit value
    addi    t2, t2, 1               # i++
    bne     t2, t3, store_loop      # loop while i != 64

    # Pass 2: read each back and verify it matches (0xE00000 + i)
    li      t2, 0                    # i = 0

verify_loop:
    mul     t5, t2, t1              # t5 = i * stride
    add     t5, t0, t5              # t5 = base + i*stride
    add     t6, t4, t2             # t6 = expected = 0xE00000 + i
    ld      a0, 0(t5)               # got = mem[base + i*stride]
    bne     t6, a0, done            # mismatch -> FAIL (gp stays 0)
    addi    t2, t2, 1               # i++
    bne     t2, t3, verify_loop     # loop while i != 64

    li      gp, 1                   # all 64 verified -> PASS
done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
