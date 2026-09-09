# rmw_irq_ctl(non-atomic control).S — FAITHFUL sim reproduction of the silicon refcap_irq
# amo(a) failure (got != 0 under live M-timer IRQ).
#
# This MIRRORS the silicon test exactly and DELIBERATELY removes the two masks
# that made the older irq_during_amo_test.S unable to catch the bug:
#   (1) The trap handler does NOT override mepc — it resumes the TRUE interrupted
#       PC (exactly like the kernel timer IRQ and the silicon refcap harness).
#       The old test forced mepc=post_irq_resume, sidestepping the cinst_pc=0
#       mid-AMO trap-take corner its own comment admits it observed.
#   (2) Main does +COUNT then -COUNT and checks the counter is EXACTLY 0. It does
#       NOT re-read the counter to recompute "remaining" iterations, so a torn
#       AMO is NOT self-repaired — it shows up as counter != 0.
#
# The handler preserves all temporaries it uses (t0-t4) and never touches the
# live loop registers (s0=addr, s1=addend, s2=count). s3 = handler-fire count.
#
# Pass: gp=1 (counter == 0 AND handler fired).
# Fail: gp=2 counter != 0  => AMO STREAM TORN (the silicon bug reproduced).
#       gp=3 handler never fired (IRQ density too low — increase COUNT / lower DELTA).
#       gp=4 unexpected mcause in handler.
#       gp=7 MTIP didn't clear during setup.

.section .text
.globl _start
.equ COUNT,        2000
.equ COUNTER_ADDR, 0x80030000
.equ STACK_TOP,    0x80080000
.equ MTIMECMP,     0x20014000
.equ MTIME,        0x2001BFF8
.equ MTIME_DELTA,  900                 # short & odd: IRQs land at varied phases mid-stream

_start:
    li      sp, STACK_TOP
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800                 # MPP=M
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    csrci   mstatus, 0x8               # MIE off during setup
    li      s3, 0                      # handler-fire count

    li      t0, COUNTER_ADDR
    sw      x0, 0(t0)                  # counter = 0

    li      t0, (1 << 7)              # MTIE
    csrw    mie, t0

    # Park MTIMECMP = -1 so MTIP=0 before enabling MIE.
    li      t0, MTIMECMP
    li      t1, -1
    sw      t1, 0(t0)
    sw      t1, 4(t0)

    li      t5, 1000
mtip_clear_spin:
    addi    t5, t5, -1
    beqz    t5, fail_mtip
    csrr    t3, mip
    andi    t4, t3, (1 << 7)
    bnez    t4, mtip_clear_spin

    # Arm: MTIMECMP = mtime + DELTA.
    li      t0, MTIMECMP
    sw      x0, 4(t0)
    li      t2, MTIME
    lwu     t3, 0(t2)
    addi    t3, t3, MTIME_DELTA
    sw      t3, 0(t0)

    csrsi   mstatus, 0x8               # MIE on

    # ---- +1 stream (COUNT times) ----
    li      s0, COUNTER_ADDR
    li      s1, 1
    li      s2, COUNT
up_loop:
    lw      t6, 0(s0)
    add     t6, t6, s1
    sw      t6, 0(s0)
    addi    s2, s2, -1
    bnez    s2, up_loop

    # ---- -1 stream (COUNT times) ----
    li      s1, -1
    li      s2, COUNT
dn_loop:
    lw      t6, 0(s0)
    add     t6, t6, s1
    sw      t6, 0(s0)
    addi    s2, s2, -1
    bnez    s2, dn_loop

    csrci   mstatus, 0x8               # MIE off
    fence
    lw      t3, 0(s0)                  # net result; MUST be 0
    bnez    t3, fail_torn
    beqz    s3, fail_no_handler        # confirm IRQs actually fired
    li      gp, 1
    ecall

fail_torn:        li gp, 2; ecall      # t3 holds the torn value
fail_no_handler:  li gp, 3; ecall
fail_mtip:        li gp, 7; ecall

# =====================================================================
# M-mode trap handler — re-arms the timer and RESUMES THE TRUE mepc.
# Saves/restores t0-t4; never touches s0/s1/s2 (the live AMO stream regs).
# =====================================================================
.align 2
mtvec_handler:
    addi    sp, sp, -64
    sd      t0, 0(sp)
    sd      t1, 8(sp)
    sd      t2, 16(sp)
    sd      t3, 24(sp)
    sd      t4, 32(sp)

    csrr    t0, mcause
    li      t1, 0x8000000000000007     # M-timer
    bne     t0, t1, fail_cause_h

    # Clear MTIP (park), then re-arm = mtime + DELTA.
    li      t2, MTIMECMP
    li      t3, -1
    sw      t3, 0(t2)
    sw      t3, 4(t2)
    sw      x0, 4(t2)
    li      t3, MTIME
    lwu     t4, 0(t3)
    addi    t4, t4, MTIME_DELTA
    sw      t4, 0(t2)

    addi    s3, s3, 1                  # handler-fire count (persists across mret)

    ld      t0, 0(sp)
    ld      t1, 8(sp)
    ld      t2, 16(sp)
    ld      t3, 24(sp)
    ld      t4, 32(sp)
    addi    sp, sp, 64
    mret                               # <-- resumes the TRUE interrupted PC (no override)

fail_cause_h:     li gp, 4; ecall
