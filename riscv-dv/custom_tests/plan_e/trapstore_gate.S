# trapstore_gate.S — RED GATE for the `lsu_rob_stall` / comm_q-drain-stall hang candidate.
#
# SILICON CONTEXT (dump ctw_dump_p2_0804_1115): the core stops retiring three stores into the
# RISC-V trap-entry register-save burst, at `sd t0,40(sp)` (handle_exception+0x24). That burst is
# ~30 back-to-back stores against a comm_q of STORE_QUEUE_DEPTH=8.
#
# THE CHAIN UNDER TEST:
#   store_unit.sv:311  st_rob_stall_o = commit_valid_i && comm_full
#   lsu.sv:394         .st_rob_stall_o(lsu_rob_stall_o)
#   rob.sv:228         commit = ... && ~lsu_rob_stall      <-- gates EVERY commit
# If the committed-store queue fills and the drain stalls, ALL commits stop: silent freeze, no
# fault. This test recreates the exact shape the regression never produces — a trap flush
# immediately followed by a long back-to-back store burst — and repeats it many times.
#
# PASS = gp == 1 (all iterations retired).  FAIL = hang/timeout = the freeze reproduced in sim.
#
# Measured beforehand: across all 70 riscv-dv tests the witnesses report
#   [COMMQ] st_fwd_hit max_consecutive<=1  zero_bsel_forward_events=0
#   [LDORPHAN] set_events=0
# i.e. the regression never exercises this class at all.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      gp, 0
    la      s1, scratch             # store target (kernel-stack analogue)
    li      s2, 256                 # iterations

outer:
    .option push
    .option norvc                   # force a 4-byte ebreak so the mepc+4 skip is correct
    ebreak                          # take a trap -> flush, then the handler bursts stores
    .option pop
    addi    s2, s2, -1
    bnez    s2, outer

    li      gp, 1                   # PASS: every trap+burst retired
    j       finish

# ---- trap handler: mimic the kernel trap-entry register-save burst ----
.align 2
mtvec_handler:
    csrr    t6, mepc
    addi    t6, t6, 4               # skip the ecall
    csrw    mepc, t6

    # ~32 back-to-back stores: saturates an 8-deep committed-store queue several times over
    sd      ra,   0(s1)
    sd      sp,   8(s1)
    sd      gp,  16(s1)
    sd      tp,  24(s1)
    sd      t0,  32(s1)
    sd      t1,  40(s1)
    sd      t2,  48(s1)
    sd      s0,  56(s1)
    sd      s1,  64(s1)
    sd      a0,  72(s1)
    sd      a1,  80(s1)
    sd      a2,  88(s1)
    sd      a3,  96(s1)
    sd      a4, 104(s1)
    sd      a5, 112(s1)
    sd      a6, 120(s1)
    sd      a7, 128(s1)
    sd      s2, 136(s1)
    sd      s3, 144(s1)
    sd      s4, 152(s1)
    sd      s5, 160(s1)
    sd      s6, 168(s1)
    sd      s7, 176(s1)
    sd      s8, 184(s1)
    sd      s9, 192(s1)
    sd      s10,200(s1)
    sd      s11,208(s1)
    sd      t3, 216(s1)
    sd      t4, 224(s1)
    sd      t5, 232(s1)
    sd      t6, 240(s1)
    sd      ra, 248(s1)

    # interleave a load from a just-stored address (store-to-load forwarding, as the real
    # trap entry does with `ld sp,16(tp)` right after `sd sp,16(tp)`)
    ld      t3, 8(s1)
    ld      t4, 16(s1)

    mret

finish:
    ecall                           # gp already set; test-end
    j       finish

.section .data
.align 6
scratch:
    .fill 512, 8, 0
