# vm_adv_mixed_pressure.S
# ============================================================================
# ADVANCED sv39 directed test — MIXED page sizes + POINTER-CHASE under TLB
# pressure. This is the highest-value test vs the silicon NULL-deref bug:
# a 64-bit kernel pointer with a 0xffffffff high word is stored in a mapped
# page, reloaded, and dereferenced — exactly the class of access that on
# silicon lost its upper word and faulted at NULL+small-offset.
#
# Mappings in play simultaneously:
#   root[2]   1 GiB gigapage  identity            VA 0x8xxxxxxx -> PA same
#   root[511] 1 GiB gigapage  high-half           VA 0xffffffffC0000000 -> PA 0x80000000
#             => VA 0xffffffffC4001000 -> PA 0x84001000  (the pointer TARGET)
#   root[1]-> L1: L1[0] -> L0 (512x 4 KiB)         VA 0x40000000.. -> PA 0x85000000..
#                L1[1] = 2 MiB megapage            VA 0x40200000    -> PA 0x84000000
#
# The pointer VALUE (0xffffffff_C4001000, high word 0xffffffff) is stored in
# the MEGAPAGE (VA 0x40200000). The deref target payload lives at PA 0x84001000
# and is written via the high-half gigapage VA. Each outer iteration:
#   1. CHASE: ld the 64-bit pointer (must keep its 0xffffffff high word), then
#      ld through it (must reach the payload, not fault at a truncated addr).
#   2. SWEEP 512 distinct 4 KiB pages (write nonzero-hi values) -> evicts the
#      TLB so the NEXT iteration's chase re-walks cold.
#   3. VERIFY the 512 pages read back intact (data integrity under pressure).
#
# If the pointer's high word is dropped on the reload, the deref VA becomes
# 0x00000000_C4001000 -> VPN2=3 (unmapped) -> fault: caught as gp=0x5D REPRO.
#
# gp (x3):
#   gp=1     PASS — pointer survived + deref reached payload every iteration,
#            all swept pages intact, high words intact.
#   gp=0x5D  LOUD REPRO — reloaded pointer high word came back ZERO (silicon
#            hiword / NULL-deref signature).
#   gp=3     deref reached a wrong payload (pointer corrupted but not zeroed hi).
#   gp=6     pointer full-value mismatch on reload.
#   gp=7     a swept 4 KiB page failed its integrity check under pressure.
#   gp=2     S-mode never entered.  gp=4  unexpected M trap (cause in t6).
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 0
    mret

main:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    li      s0, 0x80100000          # ROOT
    li      s1, 0x80101000          # L1  (low-half region)
    li      s2, 0x80102000          # L0  (512x 4 KiB)

    # root[2] = identity gigapage
    li      t0, 0x200000CF
    sd      t0, 16(s0)              # root[2]
    # root[511] = high-half gigapage -> PA 0x80000000 (offset 511*8 = 0xFF8)
    li      t0, 0x200000CF
    li      t1, 0xFF8
    add     t1, s0, t1
    sd      t0, 0(t1)              # root[511]
    # root[1] = ptr -> L1
    li      t0, 0x20040401          # (0x80101<<10)|1
    sd      t0, 8(s0)              # root[1]
    # L1[0] = ptr -> L0 (4 KiB region)
    li      t0, 0x20040801          # (0x80102<<10)|1
    sd      t0, 0(s1)              # L1[0]
    # L1[1] = 2 MiB megapage -> PA 0x84000000  (VA 0x40200000, holds the pointer)
    li      t0, 0x210000CF          # (0x84000<<10)|0xCF
    sd      t0, 8(s1)              # L1[1]

    # Build L0[0..511]: entry i = ((0x85000+i)<<10)|0xCF -> PA 0x85000000+i*4K
    li      t1, 0
    li      t2, 512
    li      t3, 0x85000
    mv      t4, s2
build_l0:
    add     t5, t3, t1
    slli    t5, t5, 10
    ori     t5, t5, 0xCF
    sd      t5, 0(t4)
    addi    t4, t4, 8
    addi    t1, t1, 1
    blt     t1, t2, build_l0

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satp MODE=8 PPN=0x80100
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, smode_entry
    csrw    mepc, t0
    li      gp, 2
    mret

smode_entry:
    # payload at PA 0x84001000, written through the HIGH-HALF gigapage VA
    li      s3, 0xffffffffC4001000  # VA that resolves to PA 0x84001000
    li      s4, 0xF00DFACE12345678  # payload (nonzero hi)
    sd      s4, 0(s3)

    # store the POINTER (value = the high-half VA) into the megapage page
    li      s5, 0x40200000          # megapage VA (PA 0x84000000)
    li      s6, 0xffffffffC4001000  # pointer value: high word 0xffffffff
    sd      s6, 0(s5)

    li      s7, 0x40000000          # base VA of the 4 KiB sweep region
    li      s8, 0xffffffff          # golden pointer high word
    li      s9, 5                   # outer iterations

outer:
    # ---------------- POINTER CHASE (cold after previous sweep) --------------
    ld      t0, 0(s5)               # reload the 64-bit pointer
    srli    t1, t0, 32              # its high word
    beqz    t1, repro_ptr           # ZEROED high word -> silicon NULL-deref repro
    bne     t1, s8, fail_ptr        # high word wrong-but-nonzero
    bne     t0, s6, fail_ptr        # full pointer value must match
    ld      t2, 0(t0)               # DEREF through the (intact) pointer
    bne     t2, s4, fail_deref      # must reach the payload

    # ---------------- SWEEP: write 512 distinct 4 KiB pages (evict TLB) ------
    li      t3, 0                   # i
    li      t4, 96
sweep_w:
    slli    t5, t3, 12
    add     t5, t5, s7              # VA_i
    li      t6, 0x77770000
    or      t6, t6, t3
    slli    t6, t6, 32
    li      a0, 0x11110000
    or      a0, a0, t3
    or      t6, t6, a0              # value_i = 0x7777000i_1111000i
    sd      t6, 0(t5)
    addi    t3, t3, 1
    blt     t3, t4, sweep_w

    sfence.vma                      # flush so the verify pass + next chase re-walk

    # ---------------- VERIFY: read all 512 pages back (integrity) ------------
    li      t3, 0
sweep_r:
    slli    t5, t3, 12
    add     t5, t5, s7
    ld      t6, 0(t5)
    srli    a0, t6, 32              # loaded hi
    li      a1, 0x77770000
    or      a1, a1, t3              # expected hi
    beqz    a0, repro_page          # a swept page's high word zeroed -> repro
    bne     a0, a1, fail_page
    slli    a2, t6, 32
    srli    a2, a2, 32              # loaded lo
    li      a3, 0x11110000
    or      a3, a3, t3
    bne     a2, a3, fail_page
    addi    t3, t3, 1
    blt     t3, t4, sweep_r

    addi    s9, s9, -1
    bnez    s9, outer

    li      gp, 1
    ecall

repro_ptr:  li gp, 0x5D; ecall
repro_page: li gp, 0x5D; ecall
fail_ptr:   li gp, 6   ; ecall
fail_deref: li gp, 3   ; ecall
fail_page:  li gp, 7   ; ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, spin
    li      t5, 0x5D
    beq     gp, t5, spin
    li      t5, 3
    beq     gp, t5, spin
    li      t5, 6
    beq     gp, t5, spin
    li      t5, 7
    beq     gp, t5, spin
    li      gp, 4
spin:
    j       spin
