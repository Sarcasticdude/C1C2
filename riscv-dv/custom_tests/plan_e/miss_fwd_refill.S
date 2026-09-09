# miss_fwd_refill.S — directed test for the miss+partial-store-forward+refill MERGE
# (lsu.sv:547-554  st_fwd_bsel_o[b] ? st_fwd_data_o : mem_rdata_mem_i).
#
# Each iteration:
#   1. sd SENTINEL to BASE (known 64-bit memory content).
#   2. Evict BASE's L2 line (6 aliasing lines, stride 0x1000, 4-way -> guaranteed miss).
#   3. Partial in-flight store to HALF of BASE (uncommitted -> forwards), then
#      immediately ld the full 64-bit word -> partial forward (from store queue) +
#      refill (for the other half) + MERGE.
#   Alternates: even i => store LOWER 4 bytes  (upper 4 come from refill)
#               odd  i => store UPPER 4 bytes  (lower 4 come from refill)
#   Both halves of the 64-bit word are exercised as forward-sourced AND refill-sourced.
#
# A PASS (gp=1, errcount=0) means the merged doubleword equals expected for every
# iteration: forwarded bytes AND refilled bytes combined correctly. Run across a
# refill-LATENCY sweep (SLOWDDR_RLAT) to expose any cross-cycle merge tear.
#
# Result regs (read from TB reg dump):
#   gp  (x3)  = 1 PASS / 0 FAIL
#   s2  (x18) = error count
#   s4  (x20) = last mismatching loaded value
#   s5  (x21) = last expected value

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800            # MPP=M
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    li   s0, 0x80040000                 # BASE (cacheable DDR scratch, 8B aligned)
    li   s1, 128                        # iterations
    li   s2, 0                          # error counter
    li   s3, 0                          # iteration index i
    li   s4, 0                          # last bad loaded
    li   s5, 0                          # last expected
    li   s6, 0xAAAAAAAABBBBBBBB         # SENTINEL (upper=0xAAAAAAAA lower=0xBBBBBBBB)

loop:
    sd   s6, 0(s0)                      # memory := SENTINEL
    fence rw, rw

    # evict BASE's line: 6 aliasing lines (same set index, differing tag)
    li   t1, 0x1000
    add  t2, s0, t1
    ld   t3, 0(t2)
    add  t2, t2, t1
    ld   t3, 0(t2)
    add  t2, t2, t1
    ld   t3, 0(t2)
    add  t2, t2, t1
    ld   t3, 0(t2)
    add  t2, t2, t1
    ld   t3, 0(t2)
    add  t2, t2, t1
    ld   t3, 0(t2)
    fence rw, rw

    andi t4, s3, 1
    bnez t4, upper_case

lower_case:
    # newlow = 0xC0DE0000 | i ; store LOWER 4 bytes (offset 0)
    li   t5, 0xC0DE0000
    or   t5, t5, s3
    sw   t5, 0(s0)                      # in-flight partial store (lower half)
    ld   t6, 0(s0)                      # forward lower + refill upper -> MERGE
    li   a0, 0xFFFFFFFF00000000
    and  a1, s6, a0                     # SENTINEL upper (from refill)
    slli a2, t5, 32
    srli a2, a2, 32                     # newlow zero-extended (from forward)
    or   a3, a1, a2                     # expected = {SENTINEL_hi, newlow}
    j    check

upper_case:
    # newhigh = 0xE5CA0000 | i ; store UPPER 4 bytes (offset 4)
    li   t5, 0xE5CA0000
    or   t5, t5, s3
    sw   t5, 4(s0)                      # in-flight partial store (upper half)
    ld   t6, 0(s0)                      # forward upper + refill lower -> MERGE
    slli a1, t5, 32                     # newhigh -> upper (from forward)
    li   a0, 0xFFFFFFFF
    and  a2, s6, a0                     # SENTINEL lower (from refill)
    or   a3, a1, a2                     # expected = {newhigh, SENTINEL_lo}

check:
    beq  t6, a3, next
    addi s2, s2, 1                      # mismatch
    mv   s4, t6
    mv   s5, a3

next:
    addi s3, s3, 1
    blt  s3, s1, loop

done:
    beqz s2, pass
    li   gp, 0
    j    finish
pass:
    li   gp, 1
finish:
    mv   t3, s4
    mv   t4, s2
    mv   t5, s5
    ecall

.align 2
mtvec_handler:
    j    mtvec_handler
