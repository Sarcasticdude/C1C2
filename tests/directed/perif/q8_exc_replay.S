/* q8_exc_replay -- BL-03 (docs/apb4_native/BUG_LOG.md): can a YOUNGER uncached read reach the
 * bus while an OLDER instruction has already excepted, so that the read's side effect happens
 * for a load that never executes architecturally?
 *
 * UART1 in internal loopback holds A then B. Each case:
 *     divu (older, slow, keeps the ROB head busy) ; <older faulting instruction> ; lwu RBR
 * The handler skips the faulting instruction (mepc += 4) and returns, so architecturally the
 * lwu runs exactly once and must return A. If a wrong-path copy of the lwu popped A before the
 * trap was taken, the architectural lwu returns B ("lost").
 *   case 1: misaligned load (mcause 4), detected in MEM
 *   case 2: illegal instruction (mcause 2)
 *   case 3: load from the UART alias 0x20 (PSLVERR -> load access fault, mcause 5, F12)
 *   case 4: control (no fault)
 * Each case runs REPS times.
 * gp = 1 clean, 2 lost (s4..s7 = per-case losses, s3 = odd values), 4 TX timeout,
 * 6 wrong trap count, 0xBAD unexpected trap.
 */
    .option norvc
#define UART1   0x20000000
#define U_RBR 0x00
#define U_THR 0x00
#define U_DLL 0x00
#define U_IER 0x04
#define U_DLM 0x04
#define U_FCR 0x08
#define U_LCR 0x0C
#define U_MCR 0x10
#define U_LSR 0x14
#define BYTE_A 0x5A
#define BYTE_B 0xA5
#define REPS 8

    .section .text
    .globl _start
_start:
    la      t0, trap_handler
    csrw    mtvec, t0
    li      gp, 0
    li      s3, 0
    li      s4, 0
    li      s5, 0
    li      s6, 0
    li      s7, 0
    li      s8, 0                       # traps taken
    j       main
    .align 2
trap_handler:
    csrr    t5, mcause
    li      t6, 4
    beq     t5, t6, 1f
    li      t6, 2
    beq     t5, t6, 1f
    li      t6, 5
    beq     t5, t6, 1f
    li      gp, 0xBAD
    ecall
1:  csrr    t5, mepc
    addi    t5, t5, 4
    csrw    mepc, t5
    addi    s8, s8, 1
    mret

/* fill: drain RX, send A,B, wait TEMT + settle */
fill:
1:  lwu     t1, U_LSR(s0)
    andi    t1, t1, 1
    beqz    t1, 2f
    lwu     t1, U_RBR(s0)
    j       1b
2:  li      t0, BYTE_A
    sw      t0, U_THR(s0)
    li      t0, BYTE_B
    sw      t0, U_THR(s0)
    li      t2, 200000
3:  addi    t2, t2, -1
    beqz    t2, fail_temt
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 0x40
    beqz    t1, 3b
    li      t0, 2000
4:  addi    t0, t0, -1
    bnez    t0, 4b
    ret

/* classify t2: A ok; B -> loss counter at 0(a0); else odd */
check:
    andi    t2, t2, 0xFF
    li      t0, BYTE_A
    beq     t2, t0, 1f
    li      t0, BYTE_B
    bne     t2, t0, 2f
    ld      t0, 0(a0)
    addi    t0, t0, 1
    sd      t0, 0(a0)
    ret
2:  addi    s3, s3, 1
1:  ret

main:
    li      s0, UART1
    li      t0, 0x83
    sw      t0, U_LCR(s0)
    li      t0, 1
    sw      t0, U_DLL(s0)
    sw      zero, U_DLM(s0)
    li      t0, 0x03
    sw      t0, U_LCR(s0)
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    li      t0, 0x10
    sw      t0, U_MCR(s0)
    sw      zero, U_IER(s0)
    li      t0, 3000
5:  addi    t0, t0, -1
    bnez    t0, 5b
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    li      a7, -1
    li      a5, 3
    la      s9, scratch                 # cacheable data for the misaligned load
    la      s10, losses

    /* ---------------- case 1: misaligned load */
    li      s1, REPS
c1: jal     ra, fill
    divu    a6, a7, a5
    ld      t4, 1(s9)                   # misaligned -> mcause 4
    lwu     t2, U_RBR(s0)
    addi    a0, s10, 0
    jal     ra, check
    addi    s1, s1, -1
    bnez    s1, c1

    /* ---------------- case 2: illegal instruction */
    li      s1, REPS
c2: jal     ra, fill
    divu    a6, a7, a5
    .word   0x00000000                  # illegal -> mcause 2
    lwu     t2, U_RBR(s0)
    addi    a0, s10, 8
    jal     ra, check
    addi    s1, s1, -1
    bnez    s1, c2

    /* ---------------- case 3: PSLVERR load fault (UART alias, class C1) */
    li      s1, REPS
c3: jal     ra, fill
    divu    a6, a7, a5
    lwu     t4, 0x20(s0)                # PSLVERR -> mcause 5 (F12); no UART side effect
    lwu     t2, U_RBR(s0)
    addi    a0, s10, 16
    jal     ra, check
    addi    s1, s1, -1
    bnez    s1, c3

    /* ---------------- case 4: control */
    li      s1, REPS
c4: jal     ra, fill
    divu    a6, a7, a5
    addi    a4, a4, 1
    lwu     t2, U_RBR(s0)
    addi    a0, s10, 24
    jal     ra, check
    addi    s1, s1, -1
    bnez    s1, c4

    ld      s4, 0(s10)
    ld      s5, 8(s10)
    ld      s6, 16(s10)
    ld      s7, 24(s10)
    li      t0, 3*REPS
    bne     s8, t0, fail_traps
    or      t0, s4, s5
    or      t0, t0, s6
    or      t0, t0, s7
    or      t0, t0, s3
    bnez    t0, lost
    li      gp, 1
    ecall
lost:
    li      gp, 2
    ecall
fail_temt:
    li      gp, 4
    ecall
fail_traps:
    li      gp, 6
    ecall

    .section .data
    .align 3
scratch: .dword 0x1122334455667788, 0x99AABBCCDDEEFF00
losses:  .dword 0, 0, 0, 0
