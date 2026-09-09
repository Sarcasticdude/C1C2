# vm_int_ctxswitch_mmode.S
# ============================================================================
# INTEGRATION sv39 test — TWO tasks switched by a CLINT MSIP software IPI
# (cooperative yield) through an M-mode scheduler. Companion to
# vm_int_ctxswitch_smode.S, but the switch trigger is a software IPI (each task
# writes CLINT MSIP to yield) instead of a preemptive timer, and each task
# carries a per-context register sentinel that the full GPR save/restore must
# preserve byte-for-byte across every switch.
#
# Each task has its OWN page table (same VA 0x40000000 -> different PA) and a
# kernel-style 64-bit pointer (high word 0xffffffff). Across every yield the
# scheduler saves/restores x1,x2,x4..x31 + mepc and switches satp; gp (x3) is
# the global pass/fail flag (excluded from save/restore).
#
# gp (x3):
#   gp=1     PASS — >=16 yields, both tasks progressed, isolation held,
#            register sentinels + pointers intact across every switch.
#   gp=0x5D  LOUD REPRO — a reloaded pointer high word came back ZERO.
#   gp=3     wrong cookie/pointer/payload (isolation/data bug).
#   gp=7     a per-task register SENTINEL was corrupted across a switch
#            (context save/restore integrity failure).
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

    # ---- rootA @ 0x80100000 ----
    li      s0, 0x80100000
    li      s1, 0x80101000
    li      t0, 0x000000CF
    sd      t0, 0(s0)
    li      t0, 0x20040401
    sd      t0, 8(s0)
    li      t0, 0x200000CF
    sd      t0, 16(s0)
    li      t1, 0xFF8
    add     t1, s0, t1
    li      t0, 0x200000CF
    sd      t0, 0(t1)
    li      t0, 0x210000CF          # L1A[0] -> PA 0x84000000
    sd      t0, 0(s1)

    # ---- rootB @ 0x80110000 ----
    li      s0, 0x80110000
    li      s1, 0x80111000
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
    li      t0, 0x214000CF          # L1B[0] -> PA 0x85000000
    sd      t0, 0(s1)

    # ---- init task B context: mepc = taskB_entry ----
    li      t0, 0x86001000
    la      t1, taskB_entry
    sd      t1, 0(t0)

    li      t0, 0x86000000          # mscratch = SAVE_A
    csrw    mscratch, t0

    li      t0, 8                   # mie.MSIE (bit 3)
    csrw    mie, t0

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satpA
    csrw    satp, t0
    sfence.vma

    li      t0, 0x802               # MPP=01(S), SIE=1 (M-soft still fires in S)
    csrw    mstatus, t0
    la      t0, taskA_entry
    csrw    mepc, t0
    li      gp, 2
    mret

# ============================================================================
# Task A
# ============================================================================
taskA_entry:
    li      s0, 0x40000000
    li      s1, 0xAAAA0000BBBB0001  # cookie
    sd      s1, 0(s0)
    li      s4, 0xF00DFACE0000000A  # payload
    li      s5, 0x40001000
    sd      s4, 0(s5)
    li      s2, 0xffffffffC4001000  # pointer
    sd      s2, 8(s0)
    li      s6, 0x40002000          # progress VA (PA 0x84002000)
    li      s8, 0x123456780000000A  # per-context register SENTINEL
    li      s7, 0
taskA_loop:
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
    li      t4, 0x123456780000000A  # sentinel must survive the switches
    bne     s8, t4, task_sentinel
    addi    s7, s7, 1
    sd      s7, 0(s6)
    li      t5, 0x20010000          # yield: write CLINT MSIP -> M-soft IPI
    li      t6, 1
    sw      t6, 0(t5)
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
    li      s6, 0x40002000          # progress VA (PA 0x85002000)
    li      s8, 0x123456780000000B  # SENTINEL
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
    li      t4, 0x123456780000000B
    bne     s8, t4, task_sentinel
    addi    s7, s7, 1
    sd      s7, 0(s6)
    li      t5, 0x20010000
    li      t6, 1
    sw      t6, 0(t5)
    j       taskB_loop

task_fail:     li gp, 3   ; ecall
task_repro:    li gp, 0x5D; ecall
task_sentinel: li gp, 7   ; ecall

# ============================================================================
# M-mode scheduler on M-soft IPI. Clears MSIP, saves/restores full GPR set +
# mepc, switches satp.
# ============================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 0x8000000000000003  # M-soft interrupt
    beq     t6, t5, m_soft
    li      t5, 11
    beq     t6, t5, sched_end_spin
    li      t5, 9
    beq     t6, t5, sched_end_spin
    li      gp, 4
    j       sched_end_spin

m_soft:
    # clear MSIP first so it does not re-fire
    li      x1, 0x20010000
    sw      x0, 0(x1)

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
    csrr    x2, mscratch
    sd      x2, 8(x1)
    csrr    x2, mepc
    sd      x2, 0(x1)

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
