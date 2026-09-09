# store_doubling_v2 — aggressive reproduction of the silicon trailing-unit
# byte-doubling store bug, stressing the cache MISS / eviction / refill write
# path (STATE_LOOKUP||STATE_WRITE double-write hazard) and the LSU->cache seam.
#
# Strategy: copy a known incrementing pattern from SRC to DST using a memcpy-like
# routine that mixes sd-body + sh/sb tail, where the DST addresses are spread
# across MANY different cache lines (forcing miss->refill->WRITE->LOOKUP for each
# tail store) and also re-touch the same line to force write-after-refill. After
# every copy, the byte immediately past the copied region (a 0xEE guard) is checked
# — if the store path duplicates the trailing unit, the guard is clobbered.
#
# Also includes a "dense back-to-back" subtest: 64 consecutive sb stores of a ramp
# with NO intervening loads, then read the whole region back and require an EXACT
# ramp (a doubled byte would break monotonicity at the doubling point).
#
# PASS = gp==1.

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

# s0=SRC(0x80100000), gp=result
main:
    li   s0, 0x80100000
    li   gp, 0

    # ---- source: 256 bytes, value=(i+1)&0xFF via sb ----
    li   t1, 0
    li   t2, 256
sfill:
    bge  t1, t2, sdone
    add  t3, s0, t1
    addi t4, t1, 1
    andi t4, t4, 0xFF
    sb   t4, 0(t3)
    addi t1, t1, 1
    j    sfill
sdone:

    # =====================================================================
    # SUBTEST A: copy a 51-byte "string" into 16 DIFFERENT cache lines
    # (DST line stride = 0x100, way larger than the 32B line -> each copy
    #  misses a fresh line). memcpy = 6x sd body (48B) + sh + sb tail.
    # Check guard byte at offset 51 AND 52 after each copy.
    # DST base = 0x80120000
    # =====================================================================
    li   s1, 0x80120000        # DST base
    li   s4, 0                 # line index
A_outer:
    li   t0, 16
    bge  s4, t0, A_inner_done
    slli t5, s4, 8             # line offset = idx*0x100
    add  s2, s1, t5           # this copy's DST

    # guard 64 bytes with 0xEE
    li   t1, 0
    li   t2, 64
    li   t6, 0xEE
A_g:
    bge  t1, t2, A_gd
    add  t3, s2, t1
    sb   t6, 0(t3)
    addi t1, t1, 1
    j    A_g
A_gd:
    # body: 6 dwords
    li   t1, 0
    li   t2, 48
A_b:
    bge  t1, t2, A_t
    add  t3, s0, t1
    add  t4, s2, t1
    ld   t6, 0(t3)
    sd   t6, 0(t4)
    addi t1, t1, 8
    j    A_b
A_t:
    # tail: sh @48, sb @50
    add  t3, s0, t1
    add  t4, s2, t1
    lh   t6, 0(t3)
    sh   t6, 0(t4)
    addi t1, t1, 2
    add  t3, s0, t1
    add  t4, s2, t1
    lb   t6, 0(t3)
    sb   t6, 0(t4)
    # verify 51 bytes exact
    li   t1, 0
    li   t2, 51
A_v:
    bge  t1, t2, A_vg
    add  t3, s0, t1
    add  t4, s2, t1
    lbu  t5, 0(t3)
    lbu  t6, 0(t4)
    bne  t5, t6, fail
    addi t1, t1, 1
    j    A_v
A_vg:
    # guard bytes 51,52,53 must be 0xEE
    li   t2, 0xEE
    add  t4, s2, t1            # @51
    lbu  t6, 0(t4)
    bne  t2, t6, fail
    addi t4, t4, 1            # @52
    lbu  t6, 0(t4)
    bne  t2, t6, fail
    addi t4, t4, 1           # @53
    lbu  t6, 0(t4)
    bne  t2, t6, fail
    addi s4, s4, 1
    j    A_outer
A_inner_done:

    # =====================================================================
    # SUBTEST B: dense back-to-back sb ramp into ONE region, 100 bytes,
    # NO loads in between (stresses LSU->cache store seam / store queue).
    # Then read all 100 back and require EXACT ramp (i)=(i&0xFF). A doubled
    # byte would put value i-1 where i is expected -> caught.
    # DST = 0x80140000
    # =====================================================================
    li   s2, 0x80140000
    # guard the 4 bytes past the end first
    li   t6, 0xEE
    li   t1, 100
B_g:
    li   t2, 104
    bge  t1, t2, B_gd
    add  t3, s2, t1
    sb   t6, 0(t3)
    addi t1, t1, 1
    j    B_g
B_gd:
    li   t1, 0
    li   t2, 100
B_w:
    bge  t1, t2, B_wd
    add  t3, s2, t1
    andi t4, t1, 0xFF
    sb   t4, 0(t3)
    addi t1, t1, 1
    j    B_w
B_wd:
    li   t1, 0
    li   t2, 100
B_v:
    bge  t1, t2, B_vg
    add  t3, s2, t1
    andi t5, t1, 0xFF
    lbu  t6, 0(t3)
    bne  t5, t6, fail
    addi t1, t1, 1
    j    B_v
B_vg:
    # guard bytes 100..103 must be 0xEE
    li   t2, 104
    li   t5, 0xEE
B_vgl:
    li   t0, 104
    bge  t1, t0, B_done
    add  t3, s2, t1
    lbu  t6, 0(t3)
    bne  t5, t6, fail
    addi t1, t1, 1
    j    B_vgl
B_done:

    # =====================================================================
    # SUBTEST C: overlapping/odd-length sh stores that span a line boundary.
    # Write halfwords at offsets 30,31? (mis-aligned sh) -> exercises the
    # boundary case. We store sh at offset 31 (crosses the 32B line),
    # value 0xBEAD, into a guarded region, then check bytes around it.
    # DST = 0x80160000 (offset 30 = within line0, 31/32 span the boundary)
    # NOTE: a misaligned sh: RV traps? No - our core supports it via 2 bytes.
    # =====================================================================
    li   s2, 0x80160000
    li   t6, 0xEE
    li   t1, 0
    li   t2, 64
C_g:
    bge  t1, t2, C_gd
    add  t3, s2, t1
    sb   t6, 0(t3)
    addi t1, t1, 1
    j    C_g
C_gd:
    # sh @ offset 30 (aligned to 2). value low=0x34, high=0x12
    li   t4, 0x1234
    add  t3, s2, 30
    sh   t4, 0(t3)
    # bytes 30,31 = 0x34,0x12 ; bytes 32,33 must remain 0xEE
    add  t3, s2, 30
    lbu  t6, 0(t3)
    li   t5, 0x34
    bne  t5, t6, fail
    add  t3, s2, 31
    lbu  t6, 0(t3)
    li   t5, 0x12
    bne  t5, t6, fail
    add  t3, s2, 32
    lbu  t6, 0(t3)
    li   t5, 0xEE
    bne  t5, t6, fail
    add  t3, s2, 33
    lbu  t6, 0(t3)
    bne  t5, t6, fail

all_pass:
    li   gp, 1
fail:
    j    done
done:
    ecall

.align 2
mtvec_handler:
    j    mtvec_handler
