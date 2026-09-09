# plic_en_read_repro_test.S
#
# DIRECTED reproduction of the silicon init_IRQ wedge: a CORE load of the PLIC
# context-1 (S-mode) interrupt-enable register at PA 0x21002080 — the FIRST-ever
# PLIC access reached on silicon, where the core takes scause=5 (load access
# fault, stval=0x21002080) because the wishbone bus access to the PLIC never
# completes / never acks (DM abstract read of the same PA also hung).
#
# KEY: PLIC base 0x21000000 has address bit24 = 1, whereas the WORKING console
# UART at 0x20000000 has bit24 = 0. This test exercises BOTH so the simulator
# acts as the control:
#   Phase 1 (M-mode, physical): load PLIC enable reg 0x21002080  (bit24=1)
#   Phase 2 (M-mode, physical): load UART 0x20000000 control     (bit24=0, KNOWN-GOOD)
#   Phase 3 (M-mode, physical): load PLIC priority 0x21000004    (bit24=1)
#   Phase 4 (S-mode, Sv39 translated, uncached): SAME load of 0x21002080
#           — this is the exact kernel earlycon/ioremap'd access on silicon.
#
# If any PLIC LOAD never acks -> the core wedges -> no ecall -> TB times out =
# the silicon symptom reproduced in sim (RTL routing/ack bug).
# If all loads ack and we ecall with gp=1 -> the PLIC bus path is CLEAN in RTL
# and the silicon wedge is silicon-specific (timing / UC-FSM uncached-load).
#
# PASS:  gp = 1   (all four phases completed, loads acked)
# FAIL:  gp = 3   (S-mode mret never landed)
#        gp = 7   (unexpected M-mode trap; mcause in t6, stval in t5)
# HANG:  no ecall -> a PLIC load failed to ack (the silicon wedge)

.equ PLIC_BASE,   0x21000000
.equ PLIC_PRIO1,  0x0004        # source-1 priority
.equ PLIC_CTX1_EN,0x2080        # context-1 (S-mode) enable, source 0..31 word
.equ UART_BASE,   0x20000000

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=11 (M)
    csrw    mstatus, t0
    la      t0, mmain
    csrw    mepc, t0
    mret

mmain:
    # ---------------- Phase 1: M-mode physical PLIC enable LOAD (bit24=1) --
    li      t0, PLIC_BASE
    li      t1, PLIC_CTX1_EN
    add     t1, t0, t1             # 0x21002080
    lwu     a0, 0(t1)              # <-- the exact silicon-wedging access
    # (value is whatever PLIC returns at reset; we only care it ACKS)

    # ---------------- Phase 2: M-mode physical UART LOAD (bit24=0, control) -
    li      t2, UART_BASE
    lwu     a1, 0(t2)              # known-good MMIO load (bit24=0)

    # ---------------- Phase 3: M-mode physical PLIC priority LOAD ----------
    li      t3, PLIC_PRIO1
    add     t3, t0, t3            # 0x21000004
    lwu     a2, 0(t3)

    # ---------------- PMP: allow S-mode full access ----------------------
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F               # NAPOT, RWX, all of memory
    csrw    pmpcfg0, t0

    # ---------------- Sv39 root PT at 0x80008000 -------------------------
    # Megapage PTEs, flags 0xCF = V|R|W|X|A|D.
    # VPN[2]=2 -> PA 0x80000000 (code/data/stack): 0x200000CF
    # VPN[2]=0 -> PA 0x00000000 (covers UART 0x20000000 AND PLIC 0x21000000):
    #             0x000000CF  (1 GB megapage spans 0x00000000..0x3FFFFFFF)
    li      t0, 0x80008000
    li      t1, 0x200000CF
    sd      t1, 16(t0)             # root[2]
    li      t1, 0x000000CF
    sd      t1, 0(t0)              # root[0]

    # ---------------- satp = Sv39, PPN = PT>>12 --------------------------
    li      t0, 0x8000000000080008
    csrw    satp, t0
    sfence.vma

    # ---------------- mret to S-mode -------------------------------------
    li      t0, 0x800              # mstatus.MPP = 01 (S-mode)
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    li      gp, 3                  # marker if S never lands
    mret

# ====================================================================
# S-mode payload — Sv39 active. The PLIC load here is MMU-TRANSLATED +
# UNCACHED == the exact silicon kernel access (DTLB miss -> HPTW walk
# root[0] megapage -> fill -> replay -> decode PA 0x21002080 as PLIC ->
# UC FSM fires the AXI read). On silicon this is where the core wedges.
# ====================================================================
smode_payload:
    li      t0, PLIC_BASE
    li      t1, PLIC_CTX1_EN
    add     t1, t0, t1            # VA == PA 0x21002080
    lwu     a3, 0(t1)            # S-mode translated uncached PLIC enable LOAD
    fence

    # second PLIC load at a different offset (priority) to exercise back-to-back
    li      t3, PLIC_PRIO1
    add     t3, t0, t3
    lwu     a4, 0(t3)
    fence

    li      gp, 1                 # PASS — all PLIC loads acked
    ecall

# ====================================================================
# M-mode trap handler. Expected exit = S-mode ecall (cause=9). Capture
# mcause/stval so a *fault* (vs hang) is distinguishable in the log.
# ====================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    csrr    t5, mtval
    li      s11, 1
    beq     gp, s11, mtvec_spin    # already PASS -> let TB drain
    li      s11, 9                 # S-mode ecall = expected exit
    beq     t6, s11, mtvec_spin
    li      s11, 8
    beq     t6, s11, mtvec_spin
    li      gp, 7                  # unexpected trap; cause=t6, tval=t5
mtvec_spin:
    j       mtvec_spin
