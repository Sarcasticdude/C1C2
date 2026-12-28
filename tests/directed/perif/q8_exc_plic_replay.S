/* q8_exc_plic_replay -- BL-03, second test (PLIC claim). Like q8_plic_csr_replay.S, but the
 * older instruction is an EXCEPTION instead of an interrupt window:
 *     divu ; .word 0 (illegal, mcause 2) ; lwu CLAIM
 * The handler skips the illegal instruction. Architecturally the claim runs once and must
 * return source 6. Bug: a wrong-path copy of the claim read already claimed it, so the
 * architectural claim returns 0 (and the source stays claimed until completed).
 * gp = 1 clean, 2 = claim lost (s4 = count of REPS=8), 4 setup error, 6 trap count wrong.
 */
    .option norvc
#define UART1   0x20000000
#define CLINT   0x20010000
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
#define PLIC 0x21000000
#define SRC_UART1 6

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
    j       main
    .align 2
trap_handler:
    csrr    t5, mcause
    li      t6, 2
    bne     t5, t6, bad_trap
    csrr    t5, mepc
    addi    t5, t5, 4
    csrw    mepc, t5
    addi    s5, s5, 1
    mret
bad_trap:
    li      gp, 0xBAD
    ecall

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

/* check t2 against A; a0 = loss counter address delta via s-register selector in a1 */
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
    li      t0, 1
    sw      t0, U_IER(s0)               # UART1 RDA -> PLIC source 6 (MEIE off: never taken)
    li      t1, PLIC
    li      t0, 1
    sw      t0, 4*SRC_UART1(t1)         # priority 1
    li      t2, 0x200000
    add     t2, t1, t2
    sw      zero, 0(t2)                 # threshold 0
    li      t2, 0x2000
    add     t2, t1, t2
    li      t0, 1 << SRC_UART1
    sw      t0, 0(t2)                   # enable
    li      s2, PLIC + 0x200004

    /* ---------------- case 1: interrupt enabled by csrsi behind a slow divu */
    li      s1, REPS
c1: jal     ra, fill
    divu    a6, a7, a5
    .word   0x00000000                  # illegal -> mcause 2, skipped by the handler
    lwu     t2, 0(s2)                   # claim
    li      t0, SRC_UART1
    beq     t2, t0, 71f
    bnez    t2, odd1
    addi    s4, s4, 1                   # claim lost
    sw      t0, 0(s2)                   # complete source 6 anyway
    j       7f
71: sw      t2, 0(s2)                   # complete
    j       7f
odd1: addi  s3, s3, 1
    sw      t2, 0(s2)
7:  addi    s1, s1, -1
    bnez    s1, c1

    li      t0, REPS
    bne     s5, t0, fail_traps
    or      t0, s4, s3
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
