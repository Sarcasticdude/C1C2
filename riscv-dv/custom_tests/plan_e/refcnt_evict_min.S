# refcnt_evict_min — MINIMAL real-MIG reproduction of the prod14/dentry refcount
# corruption. Same mechanism as refcnt_evict_mig.S but sized to actually FINISH
# at real-MIG VCS speed (~3.5 cyc/s): a handful of objects, a few rounds, but
# EVERY RMW is bracketed by a dirty-evict sweep that forces the counter line
# through a real-MIG writeback + refill. The corruption is reported deterministic
# on silicon, so one evict-refill per RMW is the trigger we need to exercise.
#
# Per object, per round:   GET(+1 amoadd.w ; +1 plain lw/addi/sw)
#                          EVICT SWEEP (KEV same-set dirty stores -> MIG writeback)
#                          PUT(-1 amoadd.w ; -1 plain lw/addi/sw)
# Net per round = 0, so every counter ends at BASE. Any WILD value = the bug.
#
# Geometry: 4-way, 128 sets, 32B line, set=paddr[11:5]. Evictor base aligned to
# the object's set; KEV=6 (>4 ways) at 4KB stride guarantees eviction+writeback.
#
# Verdict (TB always dumps reg file):
#   gp=1 PASS (all counters==BASE) ; gp=2 RC(amoadd.w) bad ; gp=3 LK(plain sw) bad
#   t3=bad obj index ; t4=observed wild value ; t5=BASE ; t6=0x600d600d/0xbadbad00
#   a4=total RMW ops.

.section .text
.globl _start

.equ NOBJ,        4
.equ OBJ_STRIDE,  0x40
.equ CARR,        0x80100000
.equ EV0,         0x80400000
.equ EV_STRIDE,   0x1000
.equ KEV,         6
.equ BASE,        1
.equ ROUNDS,      3

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    li      s8, 0                # verdict sentinel (0 = no verdict yet)
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s0, CARR
    li      s1, NOBJ
    li      s2, 0
init_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    add     t3, s0, t2
    li      t4, BASE
    sw      t4, 0(t3)
    sw      t4, 4(t3)
    addi    s2, s2, 1
    bne     s2, s1, init_loop

    li      a4, 0
    li      s2, 0                 # obj index
obj_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    li      s0, CARR
    add     s3, s0, t2           # s3 = &obj

    li      s4, ROUNDS
round_loop:
    # GET (+1 amoadd.w, +1 plain) back-to-back same line
    li      t0, 1
    amoadd.w x0, t0, (s3)        # RC += 1
    lw      t1, 4(s3)
    addi    t1, t1, 1
    sw      t1, 4(s3)            # LK += 1
    addi    a4, a4, 2

    # EVICT SWEEP: dirty KEV same-set lines (4KB apart) -> writeback to real MIG
    li      t0, 0xfe0
    and     t5, s3, t0           # obj line set bits [11:5]
    li      t6, EV0
    li      t0, 0xfffff000
    and     t6, t6, t0
    or      t6, t6, t5           # evictor base in obj's set
    li      t1, EV_STRIDE
    li      t2, KEV
ev_sweep:
    sd      s4, 0(t6)
    add     t6, t6, t1
    addi    t2, t2, -1
    bnez    t2, ev_sweep

    # PUT (-1 amoadd.w, -1 plain) — must REFILL obj line from MIG first
    li      t0, -1
    amoadd.w x0, t0, (s3)        # RC -= 1
    lw      t1, 4(s3)
    addi    t1, t1, -1
    sw      t1, 4(s3)            # LK -= 1
    addi    a4, a4, 2

    addi    s4, s4, -1
    bnez    s4, round_loop

    addi    s2, s2, 1
    bne     s2, s1, obj_loop

    # ===== VERIFY =====
    li      s0, CARR
    li      s2, 0
verify_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    add     s3, s0, t2
    lw      t1, 0(s3)
    li      t2, BASE
    bne     t1, t2, fail_rc
    lw      t1, 4(s3)
    li      t2, BASE
    bne     t1, t2, fail_lk
    addi    s2, s2, 1
    bne     s2, s1, verify_loop

    li      gp, 1
    li      t6, 0x600d600d
    j       done
fail_rc:
    li      gp, 2
    mv      t3, s2
    lw      t4, 0(s3)
    li      t5, BASE
    li      t6, 0xbadbad00
    j       done
fail_lk:
    li      gp, 3
    mv      t3, s2
    lw      t4, 4(s3)
    li      t5, BASE
    li      t6, 0xbadbad00
    j       done
done:
    # Park here forever WITHOUT an ecall so the verdict GPRs (gp,t3,t4,t5,t6,a4)
    # survive for the TB register-file dump. The TB's test-end path keys on
    # ecall_mem, so issue ONE ecall first to signal end, but stash the verdict in
    # callee-saved s-regs that the handler must not touch, then spin.
    mv      s8, gp               # s8 = verdict code (1/2/3)
    mv      s9, t3               # s9 = bad index
    mv      s10, t4              # s10 = observed value
    mv      s11, t6              # s11 = marker
    ecall                        # signal test end to TB (will trap to handler)
done_park:
    j       done_park
.align 2
mtvec_handler:
    # Restore the verdict GPRs from the s-regs (the done-path stashed them) so the
    # final reg dump shows the REAL result, not handler scratch. On a genuine
    # unexpected fault (taken from somewhere other than done), s8 is 0 (never set)
    # -> report mcause/mepc/mtval with gp=9 marker instead.
    csrr    t3, mcause
    csrr    t4, mepc
    csrr    t5, mtval
    bnez    s8, restore_verdict   # done-path reached: s8 = verdict (1/2/3, nonzero)
    li      gp, 9                 # genuine unexpected trap
    li      t6, 0xdeadbeef
    j       handler_park
restore_verdict:
    mv      gp, s8
    mv      t6, s11
handler_park:
    j       handler_park
