/* P0-8 prot_umode_check -- PPROT end to end (docs/apb4_native/PHASE0_PREP_PLAN.md §5.2).
 * Needs a simulator built with +define+CX_APB_PROT_CHECK (class C7: PPROT[0] = 0 -> PSLVERR).
 * Not in the perif suite (make -C tests/directed/perif prot).
 *   M-mode lwu UART1 SCR: no fault.   S-mode: no fault.   U-mode: load access fault (5).
 * PMP entry 0 grants RWX on all memory so the U/S accesses pass the PMP check.
 * gp = 1 pass; 2 = M faulted, 3 = S faulted, 4 = U did not fault, 5 = wrong cause. */
    .option norvc
#define UART1 0x20000000
    .section .text
    .globl _start
_start:
    la      t0, handler
    csrw    mtvec, t0
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT, RWX
    csrw    pmpcfg0, t0
    li      s0, UART1
    li      gp, 0
    li      s3, 0                   # fault count
    li      s4, 0                   # last mcause
    /* M-mode */
    lwu     t1, 0x1C(s0)
    bnez    s3, fail_m
    /* S-mode */
    li      t0, (3 << 11)
    csrc    mstatus, t0
    li      t0, (1 << 11)           # MPP = S
    csrs    mstatus, t0
    la      t0, in_s
    csrw    mepc, t0
    mret
in_s:
    lwu     t1, 0x1C(s0)
    .word   0                       # illegal instruction: back to M (the TB ends on any ecall)
after_s:
    bnez    s3, fail_s
    /* U-mode */
    li      t0, (3 << 11)
    csrc    mstatus, t0             # MPP = U
    la      t0, in_u
    csrw    mepc, t0
    mret
in_u:
    lwu     t1, 0x1C(s0)            # expected: load access fault, handler skips it
    .word   0                       # illegal instruction: back to M
after_u:
    beqz    s3, fail_u
    li      t0, 5
    bne     s4, t0, fail_cause
    li      gp, 1
    ecall
fail_m:     li gp, 2
            ecall
fail_s:     li gp, 3
            ecall
fail_u:     li gp, 4
            ecall
fail_cause: li gp, 5
            ecall

    .align 2
handler:
    csrr    t5, mcause
    li      t6, 2                   # illegal instruction = 'return to M' marker
    beq     t5, t6, to_m
    addi    s3, s3, 1               # any other trap: count it and skip the instruction
    mv      s4, t5
    csrr    t6, mepc
    addi    t6, t6, 4
    csrw    mepc, t6
    mret
to_m:
    li      t0, (3 << 11)
    csrs    mstatus, t0             # MPP = M
    csrr    t0, mepc
    addi    t0, t0, 4               # resume after the marker, now in M-mode
    csrw    mepc, t0
    mret
