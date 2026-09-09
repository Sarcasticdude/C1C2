# fence.i functional test: write instructions with the D-side, fence.i, then EXECUTE them.
# Without a working fence.i (D$ drain + I$ invalidate) the fetch returns stale memory and
# the called stub does not set a0, so the test writes the FAIL marker.
    .section .text
    .globl _start
_start:
    li   sp, 0x86000000
    li   t0, 0x80001000            # scratch code page (cacheable DRAM, clear of this code)
    li   t1, 0x5A500513            # addi a0, x0, 0x5A5
    sw   t1, 0(t0)
    li   t2, 0x00008067            # ret (jalr x0, ra, 0)
    sw   t2, 4(t0)
    fence.i                        # <-- the instruction under test
    li   a0, 0
    jalr ra, t0, 0                 # execute the freshly written code
    li   t3, 0x5A5
    bne  a0, t3, fail
    li   s0, 0xC0DE                # PASS marker in x8
    j    done
fail:
    li   s0, 0xBAD1                # FAIL marker in x8
done:
    ebreak
1:  j 1b
