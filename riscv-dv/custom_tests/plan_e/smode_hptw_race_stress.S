# smode_hptw_race_stress.S
#
# HEISENBUG STRESS reproduction of the silicon Linux-boot freeze:
#   first access to a FRESH sv39 page -> DTLB miss -> HPTW walk -> the memory
#   access never returns its ack -> core frozen forever.
#
# Per agent memory the trigger is a TIMING RACE: a CACHED store whose slow
# CDC/MIG-LITE writeback has not yet acked masks the SUBSEQUENT HPTW walk's
# own ack (or the uncached-MMIO fire). A single shot does not hit the window;
# we must sweep the store->walk phase against the variable CDC+MIG latency.
#
# Strategy: set up Sv39 with identity megapages (VPN[2]=2 -> PA 0x80000000,
# VPN[2]=0 -> covers UART @0x20000000). In S-mode, run a LOOP that on each
# iteration:
#   (1) does a CACHED store to a fresh DRAM line (forces a slow CDC writeback),
#   (2) sfence.vma (invalidate DTLB so the next access RE-WALKS the HPTW),
#   (3) issues a NUMBER OF NOPs = (iter & 7) so the store->walk gap sweeps the
#       full CDC/MIG-LITE latency phase, then
#   (4) does the wedge-prone access: alternately a CACHED fresh-page load
#       (trace_init case) and an UNCACHED MMIO read to the UART (PLIC case).
# Many iterations (256) x 8 phase offsets x 2 access types = wide race coverage.
#
# Each fresh cached touch uses a DIFFERENT DRAM line (stride 0x40) so the DTLB
# fill / L2 refill genuinely re-walks + re-fills (no warm hit short-circuit).
#
# pass:  gp = 1   (all iterations retired -> no wedge in sim)
# fail:  gp = 4   (a readback mismatched -> functional bug, not just a hang)
#        gp = 3   (S-mode mret never landed)
#        gp = 7   (unexpected M-trap; mcause in t6)
# HANG:  no ecall -> the HPTW/UCFSM wedge reproduced (the silicon symptom).
#        The TRACE_RTL HPTW/UCFSM "*** WEDGE ***" line names the stuck access.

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
    # PMP: allow S-mode everything
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    # Sv39 root PT @0x80008000.
    # VPN[2]=2 -> PA 0x80000000 : 0x200000CF (code/data/stack)  -> root[2] @ off16
    # VPN[2]=0 -> PA 0x00000000 : 0x000000CF (covers UART)      -> root[0] @ off0
    li      t0, 0x80008000
    li      t1, 0x200000CF
    sd      t1, 16(t0)
    li      t1, 0x000000CF
    sd      t1, 0(t0)

    li      t0, 0x8000000000080008  # satp MODE=8 PPN=0x80008
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800               # MPP=01 (S)
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    li      gp, 3
    mret

# ====================================================================
# S-mode stress loop. satp=Sv39 active, identity-mapped.
#   s2 = iteration counter (0..255)
#   s3 = fresh cached scratch base (DRAM, advances by 0x40 each iter)
#   s4 = UART VA base
# ====================================================================
smode_payload:
    li      sp, 0x80021000          # stack inside the identity megapage
    li      s2, 0                    # iter = 0
    li      s3, 0x80030000          # fresh cached scratch region base
    li      s4, UART_BASE
    li      s5, 256                  # iteration count

stress_loop:
    # (1) CACHED store to a fresh DRAM line (slow CDC writeback in flight).
    #     unique line = base + (iter * 0x40); kept inside the megapage.
    slli    t1, s2, 6              # stride 0x40 * iter
    add     s6, s3, t1             # s6 = this iteration's fresh line addr
    li      t2, 0xA5A5A5A5
    sd      t2, 0(s6)              # cached store -> writeback through CDC/MIG

    # (2) sfence.vma : invalidate DTLB so the next access re-walks the HPTW
    sfence.vma

    # (3) phase sweep: a counted NOP-equivalent loop of length (iter & 7) so the
    #     store->walk gap slides across the CDC/MIG-LITE latency window. Use a
    #     register countdown (each iter = ~2 cycles) — robust, no computed jump.
    andi    t3, s2, 7
phase_delay:
    beqz    t3, phase_done
    addi    t3, t3, -1
    j       phase_delay
phase_done:

    # (4) the wedge-prone access. Alternate by iter&1.
    andi    t3, s2, 1
    bnez    t3, do_mmio

do_cached:
    # CACHED fresh-page load (trace_init case). Read back what we stored.
    ld      t2, 0(s6)
    li      t3, 0xA5A5A5A5
    bne     t2, t3, fail_mismatch
    j       iter_next

do_mmio:
    # UNCACHED MMIO round-trip to UART SCR (PLIC/earlycon case): store then load.
    li      t2, 0x5A
    sb      t2, UART_SCR(s4)       # S-mode translated uncached store
    fence
    lbu     t3, UART_SCR(s4)       # S-mode translated uncached load
    andi    t3, t3, 0xFF
    li      t2, 0x5A
    bne     t3, t2, fail_mismatch

iter_next:
    addi    s2, s2, 1
    blt     s2, s5, stress_loop

    li      gp, 1                  # PASS: every iteration retired, no wedge
    ecall

fail_mismatch:
    li      gp, 4
    ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, mtvec_spin
    li      t5, 9
    beq     t6, t5, mtvec_spin
    li      t5, 8
    beq     t6, t5, mtvec_spin
    li      gp, 7
mtvec_spin:
    j       mtvec_spin
