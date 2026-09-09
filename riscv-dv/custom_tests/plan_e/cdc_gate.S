# cdc_gate.S — config-exact real-MIG + Y2 axi_cdc (8:1) UPPER-WORD-tear GATE.
#
# ECALL-TERMINATED (so tb_mig_top dumps the register file the instant the test
# finishes, no 2M-cycle sim_timeout wait). Runs the SAME eviction/refill+CDC
# concurrency stress as cdc_hiword_lean, PLUS an interleaved store-vs-refill
# collision loop, and full 64-bit scoreboards every readback with KNOWN
# non-zero-high-word patterns so a torn/zeroed upper word is unambiguous.
#
# 4 sets (32KB stride -> distinct DRAM bank/row) x 3 aliasing lines (stride
# 0x1000 -> same L2 set, 2-way, 3rd write evicts 1st -> WRITEBACK) x 4 dwords
# (all 4 beats). value = (seed ^ kk ^ (dword<<3)); seed = linid*GOLDEN; the
# golden-ratio multiply makes BOTH 32-bit words non-zero and unique per write.
#
# Result registers (read from the tb reg dump):
#   gp  (x3)  = 1 PASS / 0 FAIL
#   s2  (x18) = total 64-bit checks performed  (proves the stimulus EXECUTED)
#   t6  (x31) = 0x600d600d PASS / 0xbad0bad0 MISMATCH / 0xdeadbeef unexpected-exc
#   t5  (x30) = observed (torn) value on first mismatch
#   t4  (x29) = expected value on first mismatch
#   t3  (x28) = failing address (mismatch) or mcause (exception)

.equ REGION_BASE, 0x80100000
.equ SET_STRIDE,  0x8000        # 32KB
.equ ALIAS_STRIDE,0x1000
.equ KITERS,      3

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800             # MPP=M
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    li   s0, REGION_BASE
    li   s2, 0                  # check counter (x18)
    li   gp, 0
    li   t6, 0                  # sentinel
    # GOLDEN (64b) in s1
    li   s1, 0x9E3779B9
    slli s1, s1, 32
    li   t0, 0x7F4A7C15
    add  s1, s1, t0

    li   s7, 0                  # k
k_loop:
    slli s3, s7, 40
    xor  s3, s3, s7            # kk = (k<<40) ^ k  -> perturbs BOTH words

    # ================= WRITE phase (forces evictions -> writebacks) ==========
    li   s8, 0
w_set:
    slli s4, s8, 15
    add  s4, s0, s4
    li   s9, 0
w_alias:
    slli s5, s9, 12
    add  s5, s4, s5           # line_base
    slli t1, s8, 1
    add  t1, t1, s8
    add  t1, t1, s9           # linid = set*3 + alias
    mul  s6, t1, s1           # seed
    li   s10, 0
w_dw:
    slli t2, s10, 3
    add  a1, s5, t2
    xor  a2, s6, s3
    xor  a2, a2, t2           # value (distinct per dword, hi word non-zero)
    sd   a2, 0(a1)
    addi s10, s10, 1
    li   t0, 4
    blt  s10, t0, w_dw
    addi s9, s9, 1
    li   t0, 3
    blt  s9, t0, w_alias
    addi s8, s8, 1
    li   t0, 4
    blt  s8, t0, w_set

    fence rw, rw

    # ============ INTERLEAVED store-vs-refill COLLISION loop =================
    # For each set: read alias0 dword0 (refill of a possibly-evicted line) WHILE
    # issuing a fresh store to alias2 of the SAME set (in-flight writeback). The
    # store and the refill of the same L2 set collide in the outport/CDC.
    li   s8, 0
c_set:
    slli s4, s8, 15
    add  s4, s0, s4
    # store to alias2 (index-conflicting) — kept in flight
    li   t1, 2
    slli t1, t1, 12
    add  t1, s4, t1          # alias2 base
    slli s11,s8, 1
    add  s11,s11,s8
    addi s11,s11,2           # linid(set,alias2)
    mul  a0, s11, s1
    xor  a0, a0, s3          # store value
    sd   a0, 0(t1)
    # immediately read alias0 dword0 (refill collides with the above writeback)
    slli t2, s8, 1
    add  t2, t2, s8          # linid(set,alias0)
    mul  a4, t2, s1
    xor  a2, a4, s3          # expected alias0 dw0 -> a2 (mismatch convention)
    mv   a1, s4             # addr -> a1
    ld   t5, 0(s4)
    addi s2, s2, 1
    bne  t5, a2, mismatch
    # also verify the just-stored alias2 dw0 reads back intact
    mv   a2, a0             # expected = stored value
    mv   a1, t1            # addr
    ld   t5, 0(t1)
    addi s2, s2, 1
    bne  t5, a2, mismatch
    addi s8, s8, 1
    li   t0, 4
    blt  s8, t0, c_set

    fence rw, rw

    # ================= READ-VERIFY phase (refills) ===========================
    li   s8, 0
r_set:
    slli s4, s8, 15
    add  s4, s0, s4
    li   s9, 0
r_alias:
    slli s5, s9, 12
    add  s5, s4, s5
    slli t1, s8, 1
    add  t1, t1, s8
    add  t1, t1, s9
    mul  s6, t1, s1
    li   s10, 0
r_dw:
    slli t2, s10, 3
    add  a1, s5, t2
    xor  a2, s6, s3
    xor  a2, a2, t2           # expected
    ld   t5, 0(a1)           # observed
    addi s2, s2, 1
    bne  t5, a2, mismatch
    addi s10, s10, 1
    li   t0, 4
    blt  s10, t0, r_dw
    addi s9, s9, 1
    li   t0, 3
    blt  s9, t0, r_alias
    addi s8, s8, 1
    li   t0, 4
    blt  s8, t0, r_set

    addi s7, s7, 1
    li   t0, KITERS
    blt  s7, t0, k_loop

    # ---- all checks passed ----
    li   gp, 1
    li   t6, 0x600d600d
    j    finish

mismatch:
    mv   t3, a1                # failing addr  (best-effort; a1 holds current addr)
    mv   t4, a2                # NOTE: for collision-loop paths a4/a0 are exp
    mv   t5, t5                # observed already in t5
    li   gp, 0
    li   t6, 0xbad0bad0
    j    finish

finish:
    ecall                      # -> tb detects ecall_mem, drains, dumps reg file

.align 2
mtvec_handler:
    csrr t3, mcause
    csrr t4, mtval
    csrr t5, mepc
    li   t6, 0xdeadbeef
    ecall                      # dump on unexpected exception too (tb sees ecall_mem)
