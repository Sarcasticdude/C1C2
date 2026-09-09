# smode_uncached_mmio_test.S
#
# Reproduces the silicon-only wedge: an S-mode, MMU-translated, UNCACHED MMIO
# access to the ns16550a UART (PA 0x20000000). Mirrors the kernel earlycon
# fixmap write (parse_early_param -> serial8250_early_out -> sw to a device VA).
#
# Strategy:
#  Phase 1 (M-mode, physical): write+read UART scratch reg -> proves M-mode
#          physical uncached MMIO works (OpenSBI's path). gp checkpoint = 1.
#  Phase 2: set up Sv39 with TWO identity-mapped 1 GB megapages:
#          VPN[2]=2 -> VA 0x80000000..0xBFFFFFFF (code + data + stack)
#          VPN[2]=0 -> VA 0x00000000..0x3FFFFFFF (covers UART @0x20000000)
#          Then mret into S-mode.
#  Phase 3 (S-mode, translated): do the SAME uncached MMIO store+load to the
#          translated VA 0x20000000. This is the access that wedges on silicon.
#          If it completes -> gp=1 PASS. If it hangs -> no ecall, TB times out.
#
# UART scratch register (SCR) is at offset 0x1C (addr[2]=1). It is a plain R/W
# byte register with no side effects, ideal for store/readback verification.
#
# pass:  gp = 1 (S-mode store+load round-trip matched)
# fail:  gp = 2 (M-mode phys MMIO round-trip mismatched)
#        gp = 3 (S-mode mret never landed / instr fetch fault)
#        gp = 4 (S-mode translated MMIO round-trip mismatched)
#        gp = 7 (unexpected M-mode trap; mcause in t6)
# HANG:  no ecall reached -> the wedge reproduced (the silicon symptom)

.equ UART_BASE, 0x20000000
.equ UART_SCR,  0x1C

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
    # ---------------- Phase 1: M-mode physical uncached MMIO --------------
    li      t0, UART_BASE
    li      t1, 0x5A
    sb      t1, UART_SCR(t0)        # uncached store, physical, addr[2]=1
    fence
    lbu     t2, UART_SCR(t0)        # uncached load, physical
    andi    t2, t2, 0xFF
    li      gp, 2
    bne     t2, t1, fail_done       # M-mode phys MMIO must round-trip

    # ---------------- PMP: allow S-mode full access ----------------------
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT, RWX, all of memory
    csrw    pmpcfg0, t0

    # ---------------- Sv39 root PT at 0x80008000 -------------------------
    # PTE flags 0xCF = V|R|W|X|A|D (U=0,G=0). Megapage (PPN[1:0]=0).
    # Entry value = (PPN << 10) | 0xCF, PPN = PA >> 12.
    # VPN[2]=2 -> PA 0x80000000 : PPN=0x80000 -> 0x200000CF (code/data/stack)
    # VPN[2]=0 -> PA 0x00000000 : PPN=0x00000 -> 0x000000CF (covers UART)
    li      t0, 0x80008000
    li      t1, 0x200000CF
    sd      t1, 16(t0)              # root[2] (16 = 2*8)
    li      t1, 0x000000CF
    sd      t1, 0(t0)               # root[0]

    # ---------------- satp = MODE=8 (Sv39), ASID=0, PPN=PT>>12 -----------
    li      t0, 0x8000000000080008
    csrw    satp, t0
    sfence.vma

    # ---------------- mret to S-mode at VA == PA -------------------------
    li      t0, 0x800              # mstatus.MPP = 01 (S-mode)
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    li      gp, 3                  # marker: if S never lands, gp stays 3
    mret

# ====================================================================
# S-mode payload — satp=Sv39 active, identity-mapped via the two megapages.
# The UART access here is MMU-TRANSLATED + UNCACHED == the silicon wedge case.
# ====================================================================
smode_payload:
    # The UART VA 0x20000000 falls in the VPN[2]=0 megapage. The DTLB will
    # miss, the HPTW walks root[0] (megapage leaf), fills the DTLB, the access
    # replays, hits, decodes PA 0x20000000 as UART (uncached), and the UC FSM
    # fires the AXI store. On silicon this is where the core wedges.
    li      t0, UART_BASE
    li      t1, 0xA5
    sb      t1, UART_SCR(t0)        # S-mode translated uncached store
    fence
    lbu     t2, UART_SCR(t0)        # S-mode translated uncached load
    andi    t2, t2, 0xFF
    li      gp, 4
    bne     t2, t1, fail_done

    # A second store to a DIFFERENT offset (addr[2]=0, THR/RBR=0x00) to make
    # sure back-to-back translated uncached MMIO also progresses.
    li      t1, 0x37
    sb      t1, 0(t0)               # write THR (addr[2]=0)
    fence

    li      gp, 1                   # PASS
    ecall

fail_done:
    ecall

# ====================================================================
# M-mode trap handler. Expected exit is S-mode ecall (cause=9). Keep gp
# when it is already 1; otherwise mark an unexpected trap.
# ====================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, mtvec_spin      # already PASS -> let TB drain
    li      t5, 9                   # S-mode ecall is the expected exit
    beq     t6, t5, mtvec_spin
    li      t5, 8                   # U/S ecall variants
    beq     t6, t5, mtvec_spin
    li      gp, 7                   # unexpected M-trap; cause in t6
mtvec_spin:
    j       mtvec_spin
