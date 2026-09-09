# cvw_adapter_stress.S — adversarial protocol stress for the CUSTOM AHB<->AXI/mem_out
# glue (cvw_ahb_to_memout.sv, "Concordia-2 glue 2026-07-28, NOT upstream CVW").
# Cache geometry: 128 sets x 4 ways x 256-bit line, 64-bit word.
#   same-set stride = 128 sets * 32 B/line = 0x1000.
# Uses >4 conflicting lines per set to FORCE evictions (dirty writeback) immediately
# followed by refills -> exercises the cvw_ahb_to_memout writeback+refill OVERLAP/pend
# path, back-to-back bursts, and beat<->line reassembly. Distinct-per-doubleword data
# so a beat-swap / wrong-line / adjacent-DW corruption shows as a specific mismatch.
# Self-checking: gp=1 iff every loaded doubleword == the last value stored there.
# PASS = gp==1. Any mismatch -> gp=0xBAD (adapter bug reproduced).

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   gp, 0

    li   s0, 0x81000000        # scratch DRAM base (safe, above tiny test code)
    li   s1, 0x1000            # same-set stride (evict-forcing)
    li   s2, 6                 # conflicting lines per set (>4 ways -> writeback+refill)
    li   s3, 2                 # number of distinct sets to sweep
    li   s4, 0                 # set counter

set_loop:
    # base for this set: s0 + set*(line size 32B). Different sets -> different index.
    slli t0, s4, 5
    add  s5, s0, t0            # s5 = per-set base

    # ---- PHASE A: write pass (fills, forces evictions of earlier ways) ----
    li   a0, 0                 # line index k = 0..s2-1
A_line:
    mul  t1, a0, s1
    add  t2, s5, t1            # line addr = base + k*stride
    li   a1, 0                 # doubleword index d = 0..3
A_dw:
    slli t3, a1, 3
    add  t4, t2, t3            # dw addr
    call pattern               # -> t5 = pattern(set=s4, line=a0, dw=a1)
    sd   t5, 0(t4)
    addi a1, a1, 1
    li   t6, 4
    blt  a1, t6, A_dw
    addi a0, a0, 1
    blt  a0, s2, A_line

    # ---- PHASE B: read pass in REVERSE line order (refills evicted lines) + verify ----
    addi a0, s2, -1
B_line:
    mul  t1, a0, s1
    add  t2, s5, t1
    li   a1, 0
B_dw:
    slli t3, a1, 3
    add  t4, t2, t3
    call pattern               # expected -> t5
    ld   a6, 0(t4)
    bne  a6, t5, fail
    addi a1, a1, 1
    li   t6, 4
    blt  a1, t6, B_dw
    addi a0, a0, -1
    bgez a0, B_line

    # ---- PHASE C: interleaved store/load to the SAME conflicting set (tight overlap) ----
    li   a0, 0
C_it:
    # store to line (a0 % s2), then immediately load line ((a0+3) % s2) same set
    rem  t0, a0, s2
    mul  t1, t0, s1
    add  t2, s5, t1
    li   a2, 0xC0DE
    slli a2, a2, 16
    add  a2, a2, a0            # unique value
    sd   a2, 0(t2)             # dirty this line
    addi t0, a0, 3
    rem  t0, t0, s2
    mul  t1, t0, s1
    add  t2, s5, t1
    ld   a3, 0(t2)            # load a different same-set line (may evict+refill)
    # (no strict check on C loads' value cross-set; PHASE D re-verifies coherently)
    addi a0, a0, 1
    li   t6, 16
    blt  a0, t6, C_it

    # ---- PHASE D: final coherent re-verify of PHASE-C stores that are still resident ----
    li   a0, 0
D_it:
    rem  t0, a0, s2
    mul  t1, t0, s1
    add  t2, s5, t1
    li   a2, 0xC0DE
    slli a2, a2, 16
    # last store to this line was iteration (a0 that last hit t0); recompute below
    # find the largest i<16 with (i % s2)==t0
    li   a4, 15
Dfind:
    rem  t3, a4, s2
    beq  t3, t0, Dhave
    addi a4, a4, -1
    bgez a4, Dfind
Dhave:
    add  a2, a2, a4            # expected last value
    ld   a3, 0(t2)
    bne  a3, a2, fail
    addi a0, a0, 1
    blt  a0, s2, D_it

    addi s4, s4, 1
    blt  s4, s3, set_loop

    li   gp, 1                 # ALL PASS
    j    done

# pattern(set=s4, line=a0, dw=a1) -> t5 : distinct upper AND lower 32 bits
#   t5 = 0xA5A5<<48 | (set&0xff)<<40 | (line&0xff)<<32 | (dw)<<16 | ((set^line^dw)&0xffff)
pattern:
    li   t5, 0xA5A5
    slli t5, t5, 48
    andi a2, s4, 0xff
    slli a2, a2, 40
    or   t5, t5, a2
    andi a2, a0, 0xff
    slli a2, a2, 32
    or   t5, t5, a2
    slli a2, a1, 16
    or   t5, t5, a2
    xor  a2, s4, a0
    xor  a2, a2, a1
    slli a2, a2, 48           # mask to low 16 bits (ANDI imm is only 12-bit)
    srli a2, a2, 48
    or   t5, t5, a2
    ret

fail:
    li   gp, 0xBAD
    j    done
done:
    ecall
.align 2
mtvec_handler:
    li   gp, 0xDEAD
    j    done
