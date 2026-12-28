/* Q8-T1 q8_uart_csr_replay -- deterministic version of the Q8 question
 * (docs/apb4_native/Q8_SPECULATIVE_MMIO.md). UART1 in internal loopback holds A then B.
 *
 *   case 1 (interrupt): msip is made PENDING with mstatus.MIE = 0. Then
 *        divu  (older, slow) ; csrsi mstatus,MIE ; lwu RBR
 *      The load can reach the bus while divu is still uncommitted. When csrsi commits the
 *      pending interrupt is taken with mepc = the load, so the load is flushed and re-executed.
 *   case 2 (CSR write, no interrupt):
 *        divu ; csrw mscratch ; lwu RBR
 *      Shows whether a CSR write alone squashes and replays a younger load already on the bus.
 *   case 3 (control): divu ; addi ; lwu RBR
 * Each case runs 8 times. Correct: the load returns A every time.
 * gp = 1 clean; otherwise gp = 0x100 | (case-1 losses) | (case-2 losses) << 4 | (case-3) << 8 >> ...
 *   s4 = case-1 losses, s5 = case-2 losses, s6 = case-3 losses, s3 = odd values.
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
    li      t6, 0x8000000000000003
    bne     t5, t6, bad_trap
    li      t6, CLINT
    sw      zero, 0(t6)
1:  lw      t5, 0(t6)
    bnez    t5, 1b
    csrci   mstatus, 8                  # keep interrupts off after the handler...
    li      t5, 0x80                    # ...also in the restored state (MPIE = 0)
    csrc    mstatus, t5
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
    li      t0, 8
    csrw    mie, t0                     # MSIE
    li      a7, -1
    li      a5, 3

    /* ---------------- case 1: interrupt enabled by csrsi behind a slow divu */
    li      s1, REPS
c1: jal     ra, fill
    li      t3, CLINT
    li      t0, 1
    sw      t0, 0(t3)                   # msip = 1, MIE still 0
6:  csrr    t0, mip
    andi    t0, t0, 8
    beqz    t0, 6b                      # wait until it is pending
    divu    a6, a7, a5
    csrsi   mstatus, 8
    lwu     t2, U_RBR(s0)
    csrci   mstatus, 8
    andi    t2, t2, 0xFF
    li      t0, BYTE_A
    beq     t2, t0, 7f
    li      t0, BYTE_B
    bne     t2, t0, odd1
    addi    s4, s4, 1
    j       7f
odd1: addi  s3, s3, 1
7:  lw      t0, 0(t3)                   # msip must have been taken and cleared
    bnez    t0, fail_noirq
    addi    s1, s1, -1
    bnez    s1, c1

    /* ---------------- case 2: plain CSR write behind a slow divu */
    li      s1, REPS
c2: jal     ra, fill
    divu    a6, a7, a5
    csrw    mscratch, s1
    lwu     t2, U_RBR(s0)
    andi    t2, t2, 0xFF
    li      t0, BYTE_A
    beq     t2, t0, 8f
    li      t0, BYTE_B
    bne     t2, t0, odd2
    addi    s5, s5, 1
    j       8f
odd2: addi  s3, s3, 1
8:  addi    s1, s1, -1
    bnez    s1, c2

    /* ---------------- case 3: control */
    li      s1, REPS
c3: jal     ra, fill
    divu    a6, a7, a5
    addi    a4, a4, 1
    lwu     t2, U_RBR(s0)
    andi    t2, t2, 0xFF
    li      t0, BYTE_A
    beq     t2, t0, 9f
    li      t0, BYTE_B
    bne     t2, t0, odd3
    addi    s6, s6, 1
    j       9f
odd3: addi  s3, s3, 1
9:  addi    s1, s1, -1
    bnez    s1, c3

    or      t0, s4, s5
    or      t0, t0, s6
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
fail_noirq:
    li      gp, 5
    ecall
