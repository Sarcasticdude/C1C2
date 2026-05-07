# Original clint_mtime_test pattern that hung before the load_unit selective
# flush fix. Has a backward `bne main` retry that the BPU predicts taken,
# pulling speculative MMIO loads from the loop body into the load_queue.
# When the bne resolves not-taken, the speculative ld_q entries used to
# persist (only last_pop_* was reset on flush_i), wedging the LSU on the
# next real load.
# PASS: gp = 1.  FAIL: gp = 2..3.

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
    li      t0, 0x2001BFF8          # MTIME lo
    li      t1, 0x2001BFFC          # MTIME hi
    # First read: hi-lo-hi pattern with carry-detect retry
    lwu     t3, 0(t1)               # hi1
    lwu     t2, 0(t0)               # lo
    lwu     t4, 0(t1)               # hi2
    bne     t3, t4, main            # backward branch — BPU likely predicts taken
    slli    t3, t3, 32
    or      a0, t3, t2              # a0 = mtime_first (hi:lo)

    # Short delay
    nop; nop; nop; nop; nop; nop; nop; nop
    nop; nop; nop; nop; nop; nop; nop; nop

    # Second read with same retry pattern
2:
    lwu     t3, 0(t1)
    lwu     t2, 0(t0)
    lwu     t4, 0(t1)
    bne     t3, t4, 2b
    slli    t3, t3, 32
    or      a1, t3, t2              # a1 = mtime_second

    bgeu    a0, a1, fail_not_monotonic
    beqz    a1, fail_zero
    li      gp, 1
    j       done

fail_not_monotonic:  li gp, 2; j done
fail_zero:           li gp, 3; j done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
