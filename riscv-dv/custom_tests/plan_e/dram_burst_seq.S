# dram_burst_seq — sequential 64-doubleword DRAM burst fill + read-back verify.
# Stores 64 incrementing 64-bit values (value i = 0x1000 + i*8) to consecutive
# doublewords at 0x80100000..0x80100200, spanning multiple 32-byte cache lines to
# force burst line-fills + write-backs, then reads them all back IN ORDER and
# verifies. PASS (gp=1) iff every read-back matches; any mismatch -> j done (gp=0);
# any trap -> mtvec_handler infinite loop (FAIL).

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
    # ---- STORE PHASE: 64 doublewords, value i = 0x1000 + i*8 ----
    li      t0, 0x80100000          # base address
    li      t1, 0x1000              # running store value (starts at 0x1000)
    li      t2, 64                  # remaining count
    mv      t3, t0                  # write cursor
store_loop:
    sd      t1, 0(t3)               # store 64-bit value
    addi    t3, t3, 8               # next doubleword
    addi    t1, t1, 8               # value += 8
    addi    t2, t2, -1
    bnez    t2, store_loop

    # ---- VERIFY PHASE: read all 64 back IN ORDER, compare to expected ----
    li      t1, 0x1000              # expected value (starts at 0x1000)
    li      t2, 64                  # remaining count
    mv      t3, t0                  # read cursor (reset to base)
verify_loop:
    ld      t4, 0(t3)               # load back stored value
    bne     t1, t4, done            # mismatch -> FAIL (gp stays 0)
    addi    t3, t3, 8               # next doubleword
    addi    t1, t1, 8               # expected += 8
    addi    t2, t2, -1
    bnez    t2, verify_loop

    li      gp, 1                   # all 64 matched -> PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
