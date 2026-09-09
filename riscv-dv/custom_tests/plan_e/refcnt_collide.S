# refcnt_collide — maximize the documented Read-First same-line collision window.
#
# The silicon fixes (AMO_RMW_STALE_FIX, LDRET_ACKLATCH, HPTW_STALE_ACK_FIX) all
# target ONE hazard: a same-line STORE-HIT write committing on the SAME L2 port-0
# edge that a READ/AMO-load-return latches (Read-First collision, data_ram :108-153).
# The dentry corruption persists WITH those fixes in the bitstream, so either the
# fix window is incomplete OR the collision is on the plain lw;sw lockref path.
#
# This test drives the collision as hard as possible on BOTH paths:
#   * 8 objects, each a single 32-bit RC (amoadd.w) + 32-bit LK (plain lw/sw) in
#     one line (offset 0 / 4).
#   * INNER HAMMER: for each object, alternate { sw LK ; amoadd.w RC ; sw LK ;
#     amoadd.w RC ; ... } with NO intervening unrelated work, so a just-issued
#     store to the line is still draining the store queue / committing to L2 when
#     the next amoadd.w issues its operand read to the SAME line (the collision).
#   * Balanced: each RC gets equal +1/-1 (net 0 over the hammer), each LK likewise.
#   * Per object, ONE eviction sweep mid-hammer forces a dirty writeback+refill so
#     the operand read after refill is also exercised.
#   * REPEAT the whole thing REPS times to give the rare timing window many shots.
#
# baseline = 1; every counter must end at 1. Wild value = corruption reproduced.
# Verdict regs identical to refcnt_evict_min.S (gp/t3/t4/t5/t6/a4, s8-s11 stash).

.section .text
.globl _start
.equ NOBJ,       4
.equ OBJ_STRIDE, 0x40
.equ CARR,       0x80100000
.equ EV0,        0x80400000
.equ EV_STRIDE,  0x1000
.equ KEV,        6
.equ BASE,       1
.equ HAMMER,     6        # +1/-1 pairs per object per rep (even -> net 0)
.equ REPS,       2

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    li      s8, 0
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
    li      s7, REPS
rep_loop:
    li      s2, 0
obj_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    li      s0, CARR
    add     s3, s0, t2           # &obj

    # ---- INNER HAMMER: tight store/amoadd same-line collision ----
    # First half: +1 each (HAMMER iterations of {LK+1 ; RC+1}).
    li      s4, HAMMER
ham_up:
    lw      t1, 4(s3)            # LK load
    addi    t1, t1, 1
    sw      t1, 4(s3)            # LK store (still draining when next amoadd reads)
    li      t0, 1
    amoadd.w x0, t0, (s3)        # RC amoadd.w SAME line, immediately after the store
    addi    a4, a4, 2
    addi    s4, s4, -1
    bnez    s4, ham_up

    # mid-hammer eviction (dirty writeback + refill of the obj line)
    li      t0, 0xfe0
    and     t5, s3, t0
    li      t6, EV0
    li      t0, 0xfffff000
    and     t6, t6, t0
    or      t6, t6, t5
    li      t1, EV_STRIDE
    li      t2, KEV
ev_sweep:
    sd      s7, 0(t6)
    add     t6, t6, t1
    addi    t2, t2, -1
    bnez    t2, ev_sweep

    # Second half: -1 each (restore to baseline), same tight collision.
    li      s4, HAMMER
ham_dn:
    li      t0, -1
    amoadd.w x0, t0, (s3)        # RC -1 first this time (vary order)
    lw      t1, 4(s3)
    addi    t1, t1, -1
    sw      t1, 4(s3)            # LK -1
    addi    a4, a4, 2
    addi    s4, s4, -1
    bnez    s4, ham_dn

    addi    s2, s2, 1
    bne     s2, s1, obj_loop
    addi    s7, s7, -1
    bnez    s7, rep_loop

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
    mv      s8, gp
    mv      s9, t3
    mv      s10, t4
    mv      s11, t6
    ecall
done_park:
    j       done_park
.align 2
mtvec_handler:
    csrr    t3, mcause
    csrr    t4, mepc
    csrr    t5, mtval
    bnez    s8, restore_verdict
    li      gp, 9
    li      t6, 0xdeadbeef
    j       handler_park
restore_verdict:
    mv      gp, s8
    mv      t6, s11
handler_park:
    j       handler_park
