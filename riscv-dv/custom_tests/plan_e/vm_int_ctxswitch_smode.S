# vm_int_ctxswitch_smode.S
# ============================================================================
# INTEGRATION sv39 test — TWO S-mode tasks, timer-driven CONTEXT SWITCH with
# per-task page tables. Recreates the core of a preemptive kernel: a CLINT
# timer IRQ (mtimecmp) traps to an M-mode scheduler that saves/restores the
# full GPR set + mepc and switches satp (+sfence.vma) between two tasks, then
# mrets back. Each task has its OWN page table mapping the SAME VA
# (0x40000000) to a DIFFERENT physical page — so a leaked/stale translation is
# caught as a cookie mismatch (isolation check). Each task also holds a
# kernel-style 64-bit pointer (high word 0xffffffff) that it reloads and
# dereferences every loop; the pointer must survive all the context switches.
#
# Task A: VA 0x40000000 -> PA 0x84000000, pointer 0xffffffffC4001000.
# Task B: VA 0x40000000 -> PA 0x85000000, pointer 0xffffffffC5001000.
# Both share code/MMIO/high-half gigapages. gp (x3) is EXCLUDED from the
# context save/restore so it is a global pass/fail flag.
#
# gp (x3):
#   gp=1     PASS — 16 context switches, both tasks progressed, isolation held,
#            every pointer/deref/cookie intact.
#   gp=0x5D  LOUD REPRO — a task's reloaded pointer high word came back ZERO.
#   gp=3     a task saw a wrong cookie/pointer/payload (isolation or data bug).
#   gp=6     scheduler finished but a task never progressed.
#   gp=4     unexpected M trap.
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

    # ---- build rootA @ 0x80100000 (task A) ----
    li      s0, 0x80100000
    li      s1, 0x80101000          # L1A
    li      t0, 0x000000CF
    sd      t0, 0(s0)               # root[0] MMIO giga
    li      t0, 0x20040401          # root[1] -> L1A
    sd      t0, 8(s0)
    li      t0, 0x200000CF
    sd      t0, 16(s0)              # root[2] code giga
    li      t1, 0xFF8
    add     t1, s0, t1
    li      t0, 0x200000CF
    sd      t0, 0(t1)               # root[511] high-half giga
    li      t0, 0x210000CF          # L1A[0] megapage -> PA 0x84000000
    sd      t0, 0(s1)

    # ---- build rootB @ 0x80110000 (task B) ----
    li      s0, 0x80110000
    li      s1, 0x80111000          # L1B
    li      t0, 0x000000CF
    sd      t0, 0(s0)
    li      t0, 0x20044401          # root[1] -> L1B (0x80111<<10)|1
    sd      t0, 8(s0)
    li      t0, 0x200000CF
    sd      t0, 16(s0)
    li      t1, 0xFF8
    add     t1, s0, t1
    li      t0, 0x200000CF
    sd      t0, 0(t1)
    li      t0, 0x214000CF          # L1B[0] megapage -> PA 0x85000000
    sd      t0, 0(s1)

    # ---- init task B saved context: mepc = taskB_entry (regs default 0) ----
    li      t0, 0x86001000          # SAVE_B base
    la      t1, taskB_entry
    sd      t1, 0(t0)               # SAVE_B[0] = mepc

    # ---- mscratch = SAVE_A (current task) ----
    li      t0, 0x86000000
    csrw    mscratch, t0

    # ---- arm first timer tick ----
    li      t0, 0x2001BFF8
    lwu     t1, 0(t0)
    addi    t1, t1, 768
    li      t0, 0x20014004
    sw      x0, 0(t0)
    li      t0, 0x20014000
    sw      t1, 0(t0)
    li      t0, 0x80                # mie.MTIE (bit 7)
    csrw    mie, t0

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satpA
    csrw    satp, t0
    sfence.vma

    li      t0, 0x802               # MPP=01(S), SIE=1 (M-timer still fires in S)
    csrw    mstatus, t0
    la      t0, taskA_entry
    csrw    mepc, t0
    li      gp, 2
    mret

# ============================================================================
# Task A — private PA 0x84000000 via VA 0x40000000.
# ============================================================================
taskA_entry:
    li      s0, 0x40000000          # private data VA
    li      s1, 0xAAAA0000BBBB0001  # task A cookie (nonzero hi)
    sd      s1, 0(s0)
    li      s4, 0xF00DFACE0000000A  # A payload (nonzero hi)
    li      s5, 0x40001000          # payload VA (PA 0x84001000)
    sd      s4, 0(s5)
    li      s2, 0xffffffffC4001000  # A pointer (-> PA 0x84001000)
    sd      s2, 8(s0)
    li      s6, 0x40002000          # progress counter VA (PA 0x84002000)
    li      s7, 0
taskA_loop:
    ld      t0, 0(s0)               # reload cookie (isolation check)
    bne     t0, s1, task_fail
    srli    t1, t0, 32
    beqz    t1, task_repro
    ld      t2, 8(s0)               # reload pointer
    srli    t1, t2, 32
    beqz    t1, task_repro          # pointer hi dropped -> REPRO
    bne     t2, s2, task_fail
    ld      t3, 0(t2)               # deref -> A payload
    bne     t3, s4, task_fail
    addi    s7, s7, 1
    sd      s7, 0(s6)               # publish progress
    j       taskA_loop

# ============================================================================
# Task B — private PA 0x85000000 via VA 0x40000000 (same VA, different PA).
# ============================================================================
taskB_entry:
    li      s0, 0x40000000
    li      s1, 0xCCCC0000DDDD0002  # task B cookie (nonzero hi)
    sd      s1, 0(s0)
    li      s4, 0xF00DFACE0000000B  # B payload (nonzero hi)
    li      s5, 0x40001000          # payload VA (PA 0x85001000)
    sd      s4, 0(s5)
    li      s2, 0xffffffffC5001000  # B pointer (-> PA 0x85001000)
    sd      s2, 8(s0)
    li      s6, 0x40002000          # progress VA (PA 0x85002000)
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
    addi    s7, s7, 1
    sd      s7, 0(s6)
    j       taskB_loop

task_fail:  li gp, 3   ; ecall
task_repro: li gp, 0x5D; ecall

# ============================================================================
# M-mode timer scheduler — full GPR (x1,x2,x4..x31) + mepc save/restore,
# satp switch, timer re-arm. gp (x3) is intentionally NOT saved/restored.
# ============================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 0x8000000000000007  # M-timer interrupt
    beq     t6, t5, mtimer
    li      t5, 11
    beq     t6, t5, sched_end_spin  # ecall from M (test end)
    li      t5, 9
    beq     t6, t5, sched_end_spin  # ecall from S (test end)
    li      gp, 4
    j       sched_end_spin

mtimer:
    csrrw   x1, mscratch, x1        # x1 = cur save base; mscratch = task x1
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
    csrr    x2, mscratch            # task's original x1
    sd      x2, 8(x1)
    csrr    x2, mepc
    sd      x2, 0(x1)

    # ---- re-arm timer ----
    li      x2, 0x2001BFF8
    lwu     x4, 0(x2)
    addi    x4, x4, 768
    li      x2, 0x20014004
    sw      x0, 0(x2)
    li      x2, 0x20014000
    sw      x4, 0(x2)

    # ---- bump switch count; finish after N ----
    li      x2, 0x86002000          # SWITCHCNT
    lwu     x4, 0(x2)
    addi    x4, x4, 1
    sw      x4, 0(x2)
    li      x5, 16
    bge     x4, x5, finish_sched

    # ---- toggle current task ----
    li      x2, 0x86003000          # CURTASK
    lwu     x4, 0(x2)
    xori    x4, x4, 1
    sw      x4, 0(x2)
    bnez    x4, restore_B
    li      x1, 0x86000000          # SAVE_A
    li      x2, 0x8000000000080100  # satpA
    j       do_restore
restore_B:
    li      x1, 0x86001000          # SAVE_B
    li      x2, 0x8000000000080110  # satpB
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
    ld      x1, 8(x1)               # x1 last
    mret

finish_sched:
    li      x1, 0x84002000          # task A progress (physical)
    lwu     x2, 0(x1)
    beqz    x2, sched_fail
    li      x1, 0x85002000          # task B progress (physical)
    lwu     x2, 0(x1)
    beqz    x2, sched_fail
    li      gp, 1
    ecall
sched_fail:
    li      gp, 6
    ecall
sched_end_spin:
    j       sched_end_spin
