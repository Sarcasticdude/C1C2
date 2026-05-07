# A6 — mret to S-mode + Sv39 page walk smoke test
#
# Mirrors the OpenSBI fw_jump motion: M-mode sets up a Sv39 page table,
# enables PMP, programs satp, then mrets into S-mode. From S-mode we do a
# load/store through the translated VA to confirm the HPTW + TLB + L2
# cache path all carry through. Identity-mapped 1 GB megapage at level 2
# (VPN[2]=2 covers VA 0x80000000–0xBFFFFFFF -> PA same).
#
# Pass condition: gp = 1 set in S-mode just before final ecall.
# fail ids:
#   gp=2  mret didn't reach smode_payload (S-mode never entered, or
#         page walk fault on instr fetch)
#   gp=3  load-store round-trip mismatched
#   gp=4  unexpected M-mode trap (mcause printed by M handler before exit)

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=11 (M)
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # ---------------- PMP: allow S-mode full access -----------------
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT, RWX
    csrw    pmpcfg0, t0

    # ---------------- Sv39 root PT at 0x80008000 ---------------------
    # Map 1 GB megapage: VA 0x80000000–0xBFFFFFFF -> PA 0x80000000–0xBFFFFFFF
    # VPN[2] = (0x80000000 >> 30) & 0x1FF = 2; entry offset = 16 bytes.
    # PTE encoding:
    #   PPN[26b at bits 53:28, megapage so PPN[1:0]=0] = 0x80000
    #   flags = 0xCF (V|R|W|X|A|D, U=0, G=0)
    #   value = (0x80000 << 10) | 0xCF = 0x200000CF
    li      t0, 0x80008000
    li      t1, 0x200000CF
    sd      t1, 16(t0)

    # ---------------- satp = MODE=8, ASID=0, PPN=PT>>12 --------------
    li      t0, 0x8000000000080008
    csrw    satp, t0
    sfence.vma

    # ---------------- mret to S-mode at VA == PA --------------------
    # mstatus.MPP = 01 (return to S-mode)
    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0

    # marker so an unexpected M-trap pre-mret is distinguishable
    li      gp, 5
    mret

# ====================================================================
# S-mode payload — running with satp=Sv39 active, identity-mapped
# ====================================================================
smode_payload:
    # If we got here, instruction fetch through HPTW + TLB worked.
    # Now exercise data load/store through translation.
    li      t0, 0x80020000          # .data area, mapped by the same PTE
    li      t1, 0xDEADBEEF12345678
    sd      t1, 0(t0)
    ld      t2, 0(t0)
    bne     t1, t2, fail_walk

    # Try a wider stride within the megapage to catch TLB-vs-walker mismatches
    li      t0, 0x80030000
    li      t1, 0xC0FFEE
    sw      t1, 0(t0)
    lw      t3, 0(t0)
    bne     t1, t3, fail_walk

    li      gp, 1                   # PASS
    ecall                           # S-mode ecall (cause=9). medeleg[9]=0
                                    # so trap goes to M-mode; TB exits on
                                    # ecall_mem regardless of mode.

fail_walk:
    li      gp, 3
    ecall

# ====================================================================
# M-mode trap handler
# Reaches here on mcause=9 (S-mode ecall) — that's the expected exit.
# Anything else (cause != 9 with gp != 1) means an unexpected M-trap;
# leave gp at 4 + mark which cause via t6 for post-mortem.
# ====================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    # If gp is already 1 the test "passed" — don't overwrite. Spin so
    # the TB's drain_grace fork sees `trap` and finishes.
    li      t5, 1
    beq     gp, t5, mtvec_spin
    # Otherwise capture the cause for debug, set fail marker.
    li      gp, 4
mtvec_spin:
    j       mtvec_spin
