# vm_int_full_storm.S
# ============================================================================
# INTEGRATION sv39 test — THE KITCHEN SINK. Recreates the interacting
# conditions of a real Linux boot in one directed test, to maximize the chance
# of deterministically reproducing the silicon pointer/high-word corruption:
#
#   * sv39 with MIXED page sizes live at once: 1 GiB gigapages (code, MMIO,
#     high-half), 2 MiB megapage (per-task private data), 4 KiB leaf page.
#   * TWO S-mode tasks with SEPARATE page tables (same VA 0x40000000 -> two
#     different PAs => isolation), preemptively CONTEXT-SWITCHED by a CLINT
#     timer IRQ through an M-mode scheduler (full GPR + mepc save/restore,
#     satp swap).
#   * A PLIC EXTERNAL peripheral IRQ (injected) fires mid-churn and is handled
#     by the same M scheduler, interleaved with the timer switches.
#   * Each task performs a real PERIPHERAL MMIO access (UART scratch register
#     round-trip) through the translated MMIO gigapage.
#   * Every task loop reloads + dereferences a kernel-style 64-bit pointer
#     (high word 0xffffffff) and re-checks nonzero-upper-word cookies/4K data.
#
# gp (x3) — global (excluded from context save/restore):
#   gp=1     PASS — all of the above survived the full storm.
#   gp=0x5D  LOUD REPRO — a reloaded pointer high word came back ZERO (silicon
#            NULL-deref signature) under the combined churn.
#   gp=3     cookie/pointer/payload/4K mismatch (isolation or data corruption).
#   gp=8     UART scratch peripheral round-trip failed.
#   gp=9     the injected external IRQ never landed (tune +plic_inject_at).
#   gp=6     scheduler finished but a task never progressed.
#   gp=4     unexpected M trap.
#
# REQUIRES: +plic_inject_source=1 +plic_inject_at=2000 (forwarded through
# run_test_verilator.sh).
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

    # ---- rootA @ 0x80100000 ----
    li      s0, 0x80100000
    li      s1, 0x80101000          # L1A
    li      s2, 0x80102000          # L0A (4 KiB)
    li      t0, 0x000000CF
    sd      t0, 0(s0)               # root[0] MMIO giga
    li      t0, 0x20040401
    sd      t0, 8(s0)               # root[1] -> L1A
    li      t0, 0x200000CF
    sd      t0, 16(s0)              # root[2] code giga
    li      t1, 0xFF8
    add     t1, s0, t1
    li      t0, 0x200000CF
    sd      t0, 0(t1)               # root[511] high-half giga
    li      t0, 0x210000CF          # L1A[0] megapage -> PA 0x84000000
    sd      t0, 0(s1)
    li      t0, 0x20040801          # L1A[1] -> L0A (0x80102<<10)|1
    sd      t0, 8(s1)
    li      t0, 0x210400CF          # L0A[0] 4 KiB -> PA 0x84100000
    sd      t0, 0(s2)

    # ---- rootB @ 0x80110000 ----
    li      s0, 0x80110000
    li      s1, 0x80111000          # L1B
    li      s2, 0x80112000          # L0B
    li      t0, 0x000000CF
    sd      t0, 0(s0)
    li      t0, 0x20044401
    sd      t0, 8(s0)
    li      t0, 0x200000CF
    sd      t0, 16(s0)
    li      t1, 0xFF8
    add     t1, s0, t1
    li      t0, 0x200000CF
    sd      t0, 0(t1)
    li      t0, 0x214000CF          # L1B[0] megapage -> PA 0x85000000
    sd      t0, 0(s1)
    li      t0, 0x20044801          # L1B[1] -> L0B
    sd      t0, 8(s1)
    li      t0, 0x214400CF          # L0B[0] 4 KiB -> PA 0x85100000
    sd      t0, 0(s2)

    # ---- init task B context ----
    li      t0, 0x86001000
    la      t1, taskB_entry
    sd      t1, 0(t0)
    li      t0, 0x86000000
    csrw    mscratch, t0

    # ---- PLIC M-context (ctx 0) setup ----
    li      t0, 0x21000004          # priority[1]
    li      t1, 1
    sw      t1, 0(t0)
    li      t0, 0x21002000          # enable[ctx0]
    li      t1, 2
    sw      t1, 0(t0)
    li      t0, 0x21200000          # threshold[ctx0]
    sw      x0, 0(t0)

    # ---- arm first timer tick ----
    li      t0, 0x2001BFF8
    lwu     t1, 0(t0)
    addi    t1, t1, 768
    li      t0, 0x20014004
    sw      x0, 0(t0)
    li      t0, 0x20014000
    sw      t1, 0(t0)
    li      t0, 0x880               # mie: MTIE(bit7) + MEIE(bit11)
    csrw    mie, t0

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satpA
    csrw    satp, t0
    sfence.vma

    li      t0, 0x802
    csrw    mstatus, t0
    la      t0, taskA_entry
    csrw    mepc, t0
    li      gp, 2
    mret

# ============================================================================
# Task A
# ============================================================================
taskA_entry:
    li      s0, 0x40000000          # mega data VA
    li      s1, 0xAAAA0000BBBB0001  # cookie
    sd      s1, 0(s0)
    li      s4, 0xF00DFACE0000000A  # payload
    li      s5, 0x40001000
    sd      s4, 0(s5)
    li      s2, 0xffffffffC4001000  # pointer
    sd      s2, 8(s0)
    li      s6, 0x40002000          # progress VA (PA 0x84002000)
    li      s9, 0x40200000          # 4 KiB page VA (PA 0x84100000)
    li      s10, 0x44440000AAAA000A # 4 KiB data (nonzero hi)
    sd      s10, 0(s9)
    li      s8, 0x5A                # UART scratch byte for A
    li      s7, 0
taskA_loop:
    ld      t0, 0(s0)               # cookie / isolation
    bne     t0, s1, task_fail
    srli    t1, t0, 32
    beqz    t1, task_repro
    ld      t2, 8(s0)               # pointer
    srli    t1, t2, 32
    beqz    t1, task_repro
    bne     t2, s2, task_fail
    ld      t3, 0(t2)               # deref
    bne     t3, s4, task_fail
    ld      t0, 0(s9)               # 4 KiB page data
    bne     t0, s10, task_fail
    srli    t1, t0, 32
    beqz    t1, task_repro
    li      t4, 0x20000000          # UART THR — peripheral MMIO write through sv39
    sb      s8, 0(t4)               # transmit a byte (exercises the peripheral bus under VM)
    addi    s7, s7, 1
    sd      s7, 0(s6)
    j       taskA_loop

# ============================================================================
# Task B
# ============================================================================
taskB_entry:
    li      s0, 0x40000000
    li      s1, 0xCCCC0000DDDD0002
    sd      s1, 0(s0)
    li      s4, 0xF00DFACE0000000B
    li      s5, 0x40001000
    sd      s4, 0(s5)
    li      s2, 0xffffffffC5001000
    sd      s2, 8(s0)
    li      s6, 0x40002000          # PA 0x85002000
    li      s9, 0x40200000          # PA 0x85100000
    li      s10, 0x55550000BBBB000B
    sd      s10, 0(s9)
    li      s8, 0xA5                # UART scratch byte for B
    li      s7, 0
taskB_loop:
    ld      t0, 0(s0)
    bne     t0, s1, task_fail
    srli    t1, t0, 32
    beqz    t1, task_repro
    ld      t2, 8(s0)
    srli    t1, t2, 32
    beqz    t1, task_repro
    bne     t2, s2, task_fail
    ld      t3, 0(t2)
    bne     t3, s4, task_fail
    ld      t0, 0(s9)
    bne     t0, s10, task_fail
    srli    t1, t0, 32
    beqz    t1, task_repro
    li      t4, 0x20000000          # UART THR — peripheral MMIO write through sv39
    sb      s8, 0(t4)               # transmit a byte (exercises the peripheral bus under VM)
    addi    s7, s7, 1
    sd      s7, 0(s6)
    j       taskB_loop

task_fail:  li gp, 3   ; ecall
task_repro: li gp, 0x5D; ecall
task_perif: li gp, 8   ; ecall

# ============================================================================
# M-mode scheduler — dispatches timer (context switch) and external (PLIC).
# ============================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 0x8000000000000007  # M-timer
    beq     t6, t5, mtimer
    li      t5, 0x800000000000000B  # M-external
    beq     t6, t5, m_ext
    li      t5, 11
    beq     t6, t5, sched_end_spin
    li      t5, 9
    beq     t6, t5, sched_end_spin
    li      gp, 4
    j       sched_end_spin

# ---- PLIC external: one-shot (mask MEIE), best-effort claim/complete, flag ----
m_ext:
    li      t5, 0x800
    csrc    mie, t5                 # mask MEIE -> one-shot
    li      t5, 0x21200004
    lw      t4, 0(t5)               # claim (side effect)
    sw      t4, 0(t5)               # complete best-effort
    li      t5, 0x86004000          # ext-handled flag (physical)
    li      t6, 1
    sd      t6, 0(t5)
    mret

# ---- Timer: context switch ----
mtimer:
    csrrw   x1, mscratch, x1
    sd      x2, 16(x1)
    sd      x4, 32(x1)
    sd      x5, 40(x1)
    sd      x6, 48(x1)
    sd      x7, 56(x1)
    sd      x8, 64(x1)
    sd      x9, 72(x1)
    sd      x10, 80(x1)
    sd      x11, 88(x1)
    sd      x12, 96(x1)
    sd      x13, 104(x1)
    sd      x14, 112(x1)
    sd      x15, 120(x1)
    sd      x16, 128(x1)
    sd      x17, 136(x1)
    sd      x18, 144(x1)
    sd      x19, 152(x1)
    sd      x20, 160(x1)
    sd      x21, 168(x1)
    sd      x22, 176(x1)
    sd      x23, 184(x1)
    sd      x24, 192(x1)
    sd      x25, 200(x1)
    sd      x26, 208(x1)
    sd      x27, 216(x1)
    sd      x28, 224(x1)
    sd      x29, 232(x1)
    sd      x30, 240(x1)
    sd      x31, 248(x1)
    csrr    x2, mscratch
    sd      x2, 8(x1)
    csrr    x2, mepc
    sd      x2, 0(x1)

    li      x2, 0x2001BFF8          # re-arm timer
    lwu     x4, 0(x2)
    addi    x4, x4, 768
    li      x2, 0x20014004
    sw      x0, 0(x2)
    li      x2, 0x20014000
    sw      x4, 0(x2)

    li      x2, 0x86002000          # SWITCHCNT
    lwu     x4, 0(x2)
    addi    x4, x4, 1
    sw      x4, 0(x2)
    li      x5, 16
    bge     x4, x5, finish_sched

    li      x2, 0x86003000          # CURTASK
    lwu     x4, 0(x2)
    xori    x4, x4, 1
    sw      x4, 0(x2)
    bnez    x4, restore_B
    li      x1, 0x86000000
    li      x2, 0x8000000000080100
    j       do_restore
restore_B:
    li      x1, 0x86001000
    li      x2, 0x8000000000080110
do_restore:
    csrw    satp, x2
    sfence.vma
    csrw    mscratch, x1
    ld      x2, 0(x1)
    csrw    mepc, x2
    ld      x2, 16(x1)
    ld      x4, 32(x1)
    ld      x5, 40(x1)
    ld      x6, 48(x1)
    ld      x7, 56(x1)
    ld      x8, 64(x1)
    ld      x9, 72(x1)
    ld      x10, 80(x1)
    ld      x11, 88(x1)
    ld      x12, 96(x1)
    ld      x13, 104(x1)
    ld      x14, 112(x1)
    ld      x15, 120(x1)
    ld      x16, 128(x1)
    ld      x17, 136(x1)
    ld      x18, 144(x1)
    ld      x19, 152(x1)
    ld      x20, 160(x1)
    ld      x21, 168(x1)
    ld      x22, 176(x1)
    ld      x23, 184(x1)
    ld      x24, 192(x1)
    ld      x25, 200(x1)
    ld      x26, 208(x1)
    ld      x27, 216(x1)
    ld      x28, 224(x1)
    ld      x29, 232(x1)
    ld      x30, 240(x1)
    ld      x31, 248(x1)
    ld      x1, 8(x1)
    mret

finish_sched:
    li      x1, 0x84002000          # task A progressed?
    lwu     x2, 0(x1)
    beqz    x2, sched_fail
    li      x1, 0x85002000          # task B progressed?
    lwu     x2, 0(x1)
    beqz    x2, sched_fail
    li      x1, 0x86004000          # external IRQ handled?
    lwu     x2, 0(x1)
    beqz    x2, sched_noirq
    li      gp, 1
    ecall
sched_fail:  li gp, 6; ecall
sched_noirq: li gp, 9; ecall
sched_end_spin:
    j       sched_end_spin
