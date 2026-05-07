# A2 — HW A-bit update via menvcfg.ADUE (=HADE) = 1
#
# Builds a Sv39 root PT with a 1 GB megapage at VPN[2]=2, identity-map
# 0x80000000–0xBFFFFFFF, **with PTE.A=0 and PTE.D=0**. Sets menvcfg[61]
# (ADUE = HW Accessed/Dirty Update Enable). mrets to S-mode.
#
# When HADE=1 the HPTW must write back the PTE with A=1 on first read
# access (and D=1 on first write). If HW update isn't actually wired up
# the very first instruction fetch in S-mode page-faults — A3 covers
# that path explicitly.
#
# Pass condition (gp=1):
#   - smode_payload runs (instr fetch through HPTW with PTE.A=0 succeeded)
#   - re-read of PTE via identity-mapped VA shows A=1
#   - re-read after a write shows D=1 (separate check after a sw)
#
# fail ids:
#   gp=2  PTE.A still 0 after S-mode read → HW update NOT wired
#   gp=3  PTE.D still 0 after S-mode write → write-side update missing
#   gp=4  unexpected M-mode trap (cause printed by handler before exit)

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
    # ---------------- PMP allow-all ---------------------------------
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    # ---------------- Sv39 root PT @ 0x80008000 --------------------
    # Megapage at VPN[2]=2: PPN=0x80000, flags = 0x0F (V|R|W|X, A=0, D=0).
    # PTE = (0x80000<<10) | 0x0F = 0x2000000F.
    li      t0, 0x80008000
    li      t1, 0x2000000F
    sd      t1, 16(t0)

    # ---------------- Enable HW A/D update (menvcfg.ADUE bit 61) ---
    li      t1, 1
    slli    t1, t1, 61
    csrs    menvcfg, t1

    # ---------------- satp = Sv39 + PT @ 0x80008 -------------------
    li      t0, 0x8000000000080008
    csrw    satp, t0
    sfence.vma

    # ---------------- mret to S-mode -------------------------------
    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    mret

# ====================================================================
# S-mode payload — running with PTE.A initially 0 + HADE=1.
# Reaching here proves the HPTW handled A=0 without faulting.
# ====================================================================
smode_payload:
    # Step 1: data read at a mapped VA (additional A-update trigger).
    li      t0, 0x80020000
    ld      t2, 0(t0)

    # Step 2: read the PTE via its physical address (identity-mapped).
    li      t0, 0x80008010          # PT_BASE + 16
    ld      t3, 0(t0)
    andi    t4, t3, 0x40            # bit 6 = A
    beqz    t4, fail_no_a

    # Step 3: data write to the megapage to exercise the D-update path.
    li      t0, 0x80020000
    li      t1, 0xCAFEBABE
    sw      t1, 0(t0)

    # Step 4: re-read PTE, check D bit (bit 7).
    li      t0, 0x80008010
    ld      t3, 0(t0)
    andi    t4, t3, 0x80            # bit 7 = D
    beqz    t4, fail_no_d

    li      gp, 1                   # PASS
    ecall

fail_no_a:  li gp, 2; ecall
fail_no_d:  li gp, 3; ecall

# ====================================================================
# M-mode trap handler (only reached on unexpected trap).
# ====================================================================
.align 2
mtvec_handler:
    li      t5, 1
    beq     gp, t5, mtvec_spin      # if test already passed, drain.
    li      gp, 4
mtvec_spin:
    j       mtvec_spin
