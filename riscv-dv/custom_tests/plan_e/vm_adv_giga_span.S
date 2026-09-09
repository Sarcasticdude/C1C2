# vm_adv_giga_span.S
# ============================================================================
# ADVANCED sv39 directed test — 1 GiB GIGAPAGE leaf at level 2.
#
# root[2] is a 1 GiB gigapage leaf (walk terminates at level 2) mapping
# VA 0x80000000..0xBFFFFFFF -> PA identity. The test writes/reads NONZERO-upper
# -word cookies at LOW, MID and HIGH offsets inside the gigapage (all within the
# 128 MiB of backed DRAM) and confirms PA==VA by cross-reading one location
# through a SECOND, independent translation:
#
#   A 2 MiB megapage at root[1]->L1[0] maps VA 0x40000000 -> PA 0x84000000.
#   A cookie written at gigapage VA 0x84000000 is then read back through
#   megapage VA 0x40000000. Equality PROVES gigapage VA 0x84000000 physically
#   resolves to PA 0x84000000 (i.e. the gigapage really is identity).
#
# gp (x3):
#   gp=1     PASS — all gigapage offsets round-tripped and the cross-map read
#            confirmed PA==VA, high words intact.
#   gp=0x5D  hiword-drop repro (a load's high word came back zero).
#   gp=3     a gigapage offset round-trip mismatch.
#   gp=5     cross-map PA mismatch (gigapage VA did NOT resolve to expected PA).
#   gp=2     S-mode never entered.  gp=4  unexpected M trap.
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
    li      s1, 0x80101000          # L1 (for the cross-check megapage)

    # root[2] = 1 GiB gigapage identity -> PA 0x80000000
    li      t0, 0x200000CF
    sd      t0, 16(s0)
    # root[1] = ptr -> L1 (cross-check region)
    li      t0, 0x20040401          # (0x80101<<10)|1
    sd      t0, 8(s0)
    # L1[0] = 2 MiB megapage -> PA 0x84000000  (VA 0x40000000)
    li      t0, 0x210000CF          # (0x84000<<10)|0xCF
    sd      t0, 0(s1)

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
    # Three offsets inside the gigapage, all inside backed DRAM, clear of
    # code (0x80000000) and page tables (0x80100000):
    li      s3, 0x80200000          # LOW  offset
    li      s4, 0x84000000          # MID  offset (also the cross-check PA)
    li      s5, 0x87000000          # HIGH offset

    li      s6, 0x11110000AAAA0001  # cookie LOW  (nonzero hi)
    li      s7, 0x22220000BBBB0002  # cookie MID  (nonzero hi)
    li      s8, 0x33330000CCCC0003  # cookie HIGH (nonzero hi)

    # ---- LOW ----
    sd      s6, 0(s3)
    ld      t0, 0(s3)
    srli    t1, t0, 32
    beqz    t1, repro_hi
    bne     t0, s6, fail3
    # a strided access deeper into the same gigapage (VA 0x80200000+0x40000)
    li      t2, 0x80240000
    li      t3, 0x44440000DDDD0004
    sd      t3, 0(t2)
    ld      t4, 0(t2)
    bne     t4, t3, fail3

    # ---- MID ----
    sd      s7, 0(s4)
    ld      t0, 0(s4)
    srli    t1, t0, 32
    beqz    t1, repro_hi
    bne     t0, s7, fail3

    # ---- HIGH ----
    sd      s8, 0(s5)
    ld      t0, 0(s5)
    srli    t1, t0, 32
    beqz    t1, repro_hi
    bne     t0, s8, fail3

    # ---- Cross-map PA==VA proof: read gigapage VA 0x84000000's cookie (s7)
    #      through the megapage VA 0x40000000 (independent translation) ----
    sfence.vma                      # force fresh walks on both mappings
    li      t5, 0x40000000
    ld      t0, 0(t5)
    srli    t1, t0, 32
    beqz    t1, repro_hi
    bne     t0, s7, fail_xmap       # must equal the MID cookie -> PA==VA proven

    # ---- reverse: write via megapage VA, read via gigapage VA ----
    li      t6, 0x6666000077770005   # nonzero hi
    sd      t6, 8(t5)               # megapage VA 0x40000008 -> PA 0x84000008
    ld      t0, 8(s4)               # gigapage VA 0x84000008 -> same PA
    bne     t0, t6, fail_xmap

    li      gp, 1
    ecall

repro_hi:  li gp, 0x5D; ecall
fail3:     li gp, 3   ; ecall
fail_xmap: li gp, 5   ; ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, spin
    li      t5, 0x5D
    beq     gp, t5, spin
    li      t5, 3
    beq     gp, t5, spin
    li      t5, 5
    beq     gp, t5, spin
    li      gp, 4
spin:
    j       spin
