# vm_adv_kilo_multiwalk.S
# ============================================================================
# ADVANCED sv39 directed test — WALK-HEAVY 4 KiB (kilo) page coverage.
#
# Builds a full 512-entry L0 (level-0) table under ONE L1 entry, mapping 512
# DISTINCT 4 KiB pages (VA 0x40000000 .. 0x401FF000 -> PA 0x84000000 ..
# 0x841FF000). Code/page-tables/stack are covered by an identity 1 GiB
# gigapage at root[2] (VA==PA in the 0x8xxxxxxx range).
#
# Two passes under sv39:
#   WRITE pass — store a distinct 64-bit value with NONZERO UPPER 32 bits into
#                every one of the 512 pages (value_i = 0xDEAD000i_BEEF000i).
#   sfence.vma — flush the whole DTLB so the read pass MUST re-walk each page
#                (512 entries never fit the TLB -> cold HPTW walk every read).
#   READ pass  — reload every page and check BOTH the high word (0xDEAD000i)
#                and the low word (0xBEEF000i).
#
# This stresses: HPTW L0 indexing (all 512 VPN0 values), TLB fill/evict under
# pressure, and the 64-bit load-return upper-word integrity (the silicon
# hiword-drop class). A dropped/zeroed high word is caught EXPLICITLY and
# reported as a REPRODUCTION (gp=0x5D) rather than a generic mismatch.
#
# gp (x3) result:
#   gp=1     PASS — all 512 pages round-tripped, high+low words intact.
#   gp=0x5D  LOUD REPRO — a reloaded high word came back ZERO (silicon hiword
#            drop signature) when a nonzero 0xDEAD000i was expected.
#   gp=3     other data mismatch (high word wrong-but-nonzero, or low word).
#   gp=2     S-mode never entered (mret / i-fetch walk fault).
#   gp=4     unexpected M-mode trap (cause in t6).
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 0
    mret

# ----------------------------------------------------------------------------
# M-mode: open PMP, build the Sv39 tables, program satp, mret -> S-mode.
# ----------------------------------------------------------------------------
main:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT, RWX over all memory
    csrw    pmpcfg0, t0

    li      s0, 0x80100000          # ROOT table PA
    li      s1, 0x80101000          # L1   table PA
    li      s2, 0x80102000          # L0   table PA (512 entries)

    # root[2] = identity 1 GiB gigapage -> PA 0x80000000 (code/PT/stack)
    li      t0, 0x200000CF          # (0x80000<<10)|0xCF
    sd      t0, 16(s0)              # root[2] (VPN2=2)
    # root[1] = pointer -> L1
    li      t0, 0x20040401          # (0x80101<<10)|1
    sd      t0, 8(s0)              # root[1] (VPN2=1)
    # L1[0] = pointer -> L0
    li      t0, 0x20040801          # (0x80102<<10)|1
    sd      t0, 0(s1)              # L1[0]  (VPN1=0)

    # Build L0[0..511]: entry i = ((0x84000+i)<<10)|0xCF  -> PA 0x84000000+i*4K
    li      t1, 0                   # i
    li      t2, 512
    li      t3, 0x84000            # base PPN
    mv      t4, s2                  # &L0[0]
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
    li      t0, 0x8000000000080100  # satp: MODE=8, PPN=ROOT>>12=0x80100
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800               # mstatus.MPP=01 (S)
    csrw    mstatus, t0
    la      t0, smode_entry
    csrw    mepc, t0
    li      gp, 2                   # marker: stays 2 if S-mode never reached
    mret

# ============================================================================
# S-mode payload (VA==PA via the identity gigapage). Every VA-0x4xxxxxxx access
# is translated through the L0 walk.
# ============================================================================
smode_entry:
    li      s3, 0x40000000          # VA base of the 512-page test region
    li      s5, 512

    # ---------------- WRITE pass ----------------
    li      s4, 0                   # i
wpass:
    slli    t0, s4, 12
    add     t0, t0, s3              # VA_i = 0x40000000 + i*0x1000
    li      t1, 0xDEAD0000
    or      t1, t1, s4              # hi = 0xDEAD000i
    slli    t1, t1, 32
    li      t2, 0xBEEF0000
    or      t2, t2, s4              # lo = 0xBEEF000i
    or      t1, t1, t2              # value_i = 0xDEAD000i_BEEF000i
    sd      t1, 0(t0)
    addi    s4, s4, 1
    blt     s4, s5, wpass

    sfence.vma                      # flush DTLB: read pass re-walks every page

    # ---------------- READ / VERIFY pass ----------------
    li      s4, 0
rpass:
    slli    t0, s4, 12
    add     t0, t0, s3
    ld      t3, 0(t0)               # 64-bit reload (walk cold)
    li      t1, 0xDEAD0000
    or      t1, t1, s4              # expected hi
    srli    t4, t3, 32              # loaded hi
    bne     t4, t1, chk_hi
    li      t2, 0xBEEF0000
    or      t2, t2, s4              # expected lo
    slli    t5, t3, 32
    srli    t5, t5, 32              # loaded lo (zero-extended)
    bne     t5, t2, fail_val
    addi    s4, s4, 1
    blt     s4, s5, rpass

    li      gp, 1                   # PASS
    ecall

chk_hi:
    beqz    t4, repro_hi            # high word came back ZERO -> silicon repro
    li      gp, 3                   # nonzero-but-wrong high word
    ecall
repro_hi:
    li      gp, 0x5D                # LOUD hiword-drop reproduction
    ecall
fail_val:
    li      gp, 3
    ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, spin
    li      t5, 3
    beq     gp, t5, spin
    li      t5, 0x5D
    beq     gp, t5, spin
    li      gp, 4
spin:
    j       spin
