# amow_hiword_addr2.S — directed reproduction of the amoadd.w addr[2]==1 bug.
#
# HYPOTHESIS (2026-06-28): amo_unit.sv extracts the AMO .w operand as
# rdata_i[31:0] UNCONDITIONALLY, ignoring addr[2]. The raw, un-aligned cache
# doubleword reaches amo_unit (amo_rdata_latched <= mem_rdata_mem_cache =
# dcache_rdata_raw). Normal loads pass through load_aligner which DOES mux
# addr[2] (rdata[63:32] vs rdata[31:0]). So a 32-bit AMO to an address whose
# bit[2]==1 (a 4-byte atomic_t/refcount_t at struct offset +4) reads the WRONG
# word -> wrong old value returned AND wrong value written back. Deterministic;
# matches the cgroup_init refcount corruption; invisible to Renode + riscv-dv
# (no .w AMO landed at addr[2]==1).
#
# Memory layout (little-endian): sd V to DBLW =>
#   word @ DBLW+0 (addr[2]==0) = V[31:0]
#   word @ DBLW+4 (addr[2]==1) = V[63:32]
#
# Pass:  gp=1  (addr[2]==1 AMO correct: right old value, right writeback, low word intact)
# Fail:  gp=2  old value wrong  => AMO read the LOW word (addr[2] ignored)  [THE BUG]
#        gp=3  high-word writeback wrong
#        gp=4  low word got clobbered
#        gp=5  addr[2]==0 control AMO failed (different problem)

.section .text
.globl _start
.equ DBLW,       0x80030000      # 8-byte aligned base
.equ STACK_TOP,  0x80080000

_start:
    li      sp, STACK_TOP
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s0, DBLW

    # ---- Seed the doubleword: high word = 0x10000000, low word = 0x00000001 ----
    li      t0, 0x10000000
    slli    t0, t0, 32             # t0 = 0x1000000000000000
    ori     t0, t0, 0x1            # t0 = 0x1000000000000001
    sd      t0, 0(s0)              # word@+0 = 0x00000001, word@+4 = 0x10000000
    fence

    # ============================================================
    # TEST 1 — amoadd.w at addr[2]==1  (DBLW+4, the upper word)
    # ============================================================
    li      a0, DBLW
    addi    a0, a0, 4              # a0 = DBLW+4  (addr[2]==1)
    li      a1, 5                  # addend
    amoadd.w a2, a1, (a0)          # a2 = OLD value (sign-extended)

    # Expect (correct HW): a2 == 0x0000000010000000
    li      t1, 0x10000000
    bne     a2, t1, fail_oldval    # if a2 != 0x10000000 -> read wrong word -> THE BUG

    # Expect: word@DBLW+4 == 0x10000005
    lwu     t2, 4(s0)
    li      t1, 0x10000005
    bne     t2, t1, fail_hiwb

    # Expect: word@DBLW+0 still == 0x00000001 (untouched)
    lwu     t3, 0(s0)
    li      t1, 0x00000001
    bne     t3, t1, fail_loclob

    # ============================================================
    # TEST 2 — control: amoadd.w at addr[2]==0  (DBLW+0, lower word)
    # ============================================================
    li      t0, 0x10000000
    slli    t0, t0, 32
    ori     t0, t0, 0x1
    sd      t0, 0(s0)              # re-seed
    fence
    li      a0, DBLW              # addr[2]==0
    li      a1, 7
    amoadd.w a2, a1, (a0)         # a2 = OLD = 0x00000001
    li      t1, 0x1
    bne     a2, t1, fail_ctrl
    lwu     t2, 0(s0)
    li      t1, 0x8               # 1 + 7
    bne     t2, t1, fail_ctrl

    li      gp, 1                 # ALL PASS
    j       done

fail_oldval:
    li      gp, 2
    j       done
fail_hiwb:
    li      gp, 3
    j       done
fail_loclob:
    li      gp, 4
    j       done
fail_ctrl:
    li      gp, 5
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
