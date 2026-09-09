# getpage_hiword — directed reproduction of the silicon get_page_from_freelist
# 64-bit high-word DROP (this session, 2026-06-19).
#
# SILICON GROUND TRUTH (JTAG DM read of a stuck Linux kernel):
#   In get_page_from_freelist the kernel computes  a5 = s7 + V  then  ld a2,0(a5).
#   - s7  = 0xffffffff_8278fe50  (a normal kernel ptr, HIGH WORD INTACT)
#   - V   came from a spilled value memory[s0-192] that SHOULD be a
#     sign-extended negative 0xffffffff_fffff023 (or a small value), but silicon
#     read it back as 0x00000000_fffff023 — the UPPER 32 BITS DROPPED 0xffffffff->0.
#   - faulting a5 = stval = 0x00000000_8278ee73  (high word dropped on the add
#     because one operand lost its sign-extension).
#   - The drop is ISOLATED to ONE 64-bit word; dozens of other 0xffffffff-high
#     pointers in the same stack frame are intact. DRAM code byte-identical to
#     vmlinux. Reproduces across an FPGA chip swap => deterministic RTL/design,
#     not a PVT defect. NOT fixed by STDATFW/STFWD/STFWD_STALL/LDALIGN/L2RD fixes.
#
# This test mimics the EXACT pattern at maximum pipeline pressure:
#   1. produce a sign-extended NEGATIVE value 0xffffffff_fffff023 several ways
#      (addiw, lw of a stored word, slli/srai), i.e. a single high-fanout
#      sign-bit replicate net == 1.
#   2. spill it to the stack with `sd` (store-data path), immediately reload
#      with a full 64-bit `ld` (load-return path), back-to-back AND with nop gaps.
#   3. add the reloaded value to a base pointer whose high word is 0xffffffff
#      (the s7 + V add) and CHECK the 64-bit add result high word == 0xffffffff.
#   4. ALSO check the value sitting IN MEMORY (where silicon saw 0x00000000fffff023)
#      via lwu of the high word.
#   5. loop many iterations to maximize the chance of catching a marginal drop.
#
# gp result:
#   gp=1     : all high words survived (PASS — functional RTL correct).
#   gp=0x2.. : a specific sub-case dropped a high word (FAIL — functional repro!).
#             low nibble encodes which check (see fail_* labels).

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      sp, 0x80120000          # stack base (DRAM)
    li      s0, 0x80110000          # frame base (acts like the kernel fp)
    li      s7, 0xffffffff8278fe50  # the intact base pointer (high word set)
    li      s11, 0xffffffff         # golden high word
    li      gp, 0                   # FAIL until proven

    # golden full value produced by sign-extending 0xfffff023:
    #   0xfffff023 has bit31=1  -> sign-extends to 0xffffffff_fffff023
    li      s10, 0xfffffffffffff023 # golden 64-bit V

    li      s9, 1024                # iteration count
    li      s8, 0                   # store of a known word for the lw path

    # Pre-store a word 0xfffff023 in DRAM that we will `lw` (sign-extending) to
    # reproduce the "V came from a sign-extending load" producer flavor.
    li      t0, 0xfffff023
    sw      t0, 256(s0)             # [s0+256] = 0xfffff023 (low word only)

loop:
    # ================================================================
    # PRODUCER A: addiw giving 0xffffffff_fffff023, back-to-back sd/ld
    #   0xfffff023 = 0x00000000 + 0xfffff023 ; build via:
    #   li t0,0xfffff000 ; addiw t0,t0,0x23 -> 0xfffff023 sign-ext = 0xffffffff_fffff023
    # ================================================================
    li      t0, 0xfffff000
    addiw   t0, t0, 0x23            # *w sign-extend: t0 = 0xffffffff_fffff023
    sd      t0, -192(s0)            # spill (exact silicon offset s0-192), back-to-back
    ld      t1, -192(s0)            # reload full 64-bit, back-to-back
    # check reloaded high word
    srli    t2, t1, 32
    bne     t2, s11, fail_A_ld
    # the s7 + V add (a5 = s7 + V); high word must stay 0xffffffff
    add     t3, s7, t1
    srli    t2, t3, 32
    bne     t2, s11, fail_A_add
    # check the value AS IT SITS IN MEMORY (silicon saw 0x00000000 here)
    lwu     t4, -188(s0)            # high word of the spilled dword (offset+4)
    bne     t4, s11, fail_A_mem

    # ================================================================
    # PRODUCER B: lw sign-extending load -> spill -> reload -> add
    # ================================================================
    lw      t0, 256(s0)            # t0 = sign-ext(0xfffff023) = 0xffffffff_fffff023
    sd      t0, -184(s0)           # spill back-to-back
    ld      t1, -184(s0)           # reload back-to-back
    srli    t2, t1, 32
    bne     t2, s11, fail_B_ld
    add     t3, s7, t1
    srli    t2, t3, 32
    bne     t2, s11, fail_B_add

    # ================================================================
    # PRODUCER C: slli+srai arithmetic-shift sign-extend -> spill -> reload
    # ================================================================
    li      t0, 0xfffff023
    slli    t0, t0, 32
    srai    t0, t0, 32             # t0 = 0xffffffff_fffff023 (arith shift)
    sd      t0, -176(s0)
    ld      t1, -176(s0)
    srli    t2, t1, 32
    bne     t2, s11, fail_C_ld
    add     t3, s7, t1
    srli    t2, t3, 32
    bne     t2, s11, fail_C_add

    # ================================================================
    # PRODUCER D: full li (no sign-extend replicate net) — CONTROL.
    #   If even THIS drops, it's a generic 64-bit store/load path bug.
    # ================================================================
    mv      t0, s10                # t0 = golden 0xffffffff_fffff023 (full reg copy)
    sd      t0, -168(s0)
    ld      t1, -168(s0)
    bne     t1, s10, fail_D_ld
    add     t3, s7, t1
    srli    t2, t3, 32
    bne     t2, s11, fail_D_add

    # ================================================================
    # PRODUCER E: addiw producer with a NOP GAP before the sd (silicon
    #   said the gap variant is CORRECT — so this should always pass; if it
    #   FAILS too, the gap theory is wrong).
    # ================================================================
    li      t0, 0xfffff000
    addiw   t0, t0, 0x23
    nop
    nop
    nop
    nop
    sd      t0, -160(s0)
    ld      t1, -160(s0)
    srli    t2, t1, 32
    bne     t2, s11, fail_E_ld

    addi    s9, s9, -1
    bnez    s9, loop

    li      gp, 1                   # PASS — every high word survived
    j       done

fail_A_ld:   li gp, 0x21 ; j done
fail_A_add:  li gp, 0x22 ; j done
fail_A_mem:  li gp, 0x23 ; j done
fail_B_ld:   li gp, 0x2B ; j done
fail_B_add:  li gp, 0x2C ; j done
fail_C_ld:   li gp, 0x31 ; j done
fail_C_add:  li gp, 0x32 ; j done
fail_D_ld:   li gp, 0x41 ; j done
fail_D_add:  li gp, 0x42 ; j done
fail_E_ld:   li gp, 0x51 ; j done

done:
    ecall

.align 2
mtvec_handler:
    csrr    t5, mcause
    li      t6, 11                  # ecall from M-mode = test-end, leave gp
    beq     t5, t6, hang
    li      gp, 0xDEAD              # any other trap = unexpected fail
hang:
    j       hang
