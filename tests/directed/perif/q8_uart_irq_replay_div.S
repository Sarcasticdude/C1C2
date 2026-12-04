/* DIV variant of q8_uart_irq_replay.S: a divu sits right before the load under test, so the load can
 * reach the bus while an older instruction is still uncommitted. Same result codes. */
/* Q8-T3 q8_uart_irq_replay -- does an interrupt that flushes an in-flight MMIO load make the
 * load's side effect happen twice? (docs/apb4_native/Q8_SPECULATIVE_MMIO.md)
 *
 * UART1 in internal loopback holds exactly two bytes, A then B. A machine software interrupt
 * (CLINT msip) is raised, then after a delay of k loop iterations ONE `lwu RBR` is executed.
 * The handler clears msip and returns to mepc unchanged, so a load that the interrupt
 * flushed is executed again. Correct: the load returns A and B is still in the FIFO.
 * Bug: the flushed load already popped A on the bus, so the replay returns B.
 * k sweeps 0..K-1 so the interrupt lands at every point around the load.
 *
 * Result: gp = 1 if no iteration lost a byte, gp = 2 if any did (bug reproduced).
 *   s6 = iterations that lost a byte, s5 = first such k, s4 = iterations where the
 *   interrupt was taken, s3 = iterations where RBR returned something other than A or B.
 * Not part of the perif suite (name does not start with apb_ / sb_). Build:
 *   make -C tests/directed/perif q8
 */
    .option norvc
#define UART1   0x20000000
#define CLINT   0x20010000
#define U_RBR   0x00
#define U_THR   0x00
#define U_DLL   0x00
#define U_IER   0x04
#define U_DLM   0x04
#define U_FCR   0x08
#define U_LCR   0x0C
#define U_MCR   0x10
#define U_LSR   0x14
#define K       64
#define BYTE_A  0x5A
#define BYTE_B  0xA5

    .section .text
    .globl _start
_start:
    la      t0, trap_handler
    csrw    mtvec, t0
    li      gp, 0
    li      s3, 0
    li      s4, 0
    li      s5, -1
    li      s6, 0
    j       main

    .align 2
trap_handler:
    csrr    t5, mcause
    li      t6, 0x8000000000000003      # machine software interrupt
    bne     t5, t6, bad_trap
    li      t6, CLINT
    sw      zero, 0(t6)                 # clear msip
1:  lw      t5, 0(t6)                   # wait until it reads back 0
    bnez    t5, 1b
    li      s7, 1                       # interrupt taken in this iteration
    mret                                # mepc unchanged: a flushed load is re-executed
bad_trap:
    li      gp, 0xBAD
    ecall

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
    sw      t0, U_MCR(s0)               # internal loopback
    sw      zero, U_IER(s0)
    li      t0, 3000
2:  addi    t0, t0, -1
    bnez    t0, 2b
    li      t0, 0x07
    sw      t0, U_FCR(s0)
    li      t0, 8                       # MIE.MSIE
    csrw    mie, t0
    li      s1, 0                       # k
    li      a7, -1                      # dividend for the slowest divu
    li      a5, 3

iter:
    /* drain */
3:  lwu     t1, U_LSR(s0)
    andi    t1, t1, 1
    beqz    t1, 4f
    lwu     t1, U_RBR(s0)
    j       3b
4:  li      t0, BYTE_A
    sw      t0, U_THR(s0)
    li      t0, BYTE_B
    sw      t0, U_THR(s0)
    li      t2, 200000
5:  addi    t2, t2, -1
    beqz    t2, fail_temt
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 0x40                # TEMT
    beqz    t1, 5b
    li      t0, 2000
6:  addi    t0, t0, -1
    bnez    t0, 6b

    li      s7, 0
    li      t3, CLINT
    li      t0, 1
    csrsi   mstatus, 8                  # MIE on
    sw      t0, 0(t3)                   # raise msip
    mv      t4, s1
7:  beqz    t4, 8f
    addi    t4, t4, -1
    j       7b
8:  divu    a6, a7, a5                  # older long-latency op (a7/a5 set below)
    lwu     t2, U_RBR(s0)               # the load under test
    li      t0, 100000                  # wait (MIE still on) until the interrupt was taken
9:  bnez    s7, 10f
    addi    t0, t0, -1
    bnez    t0, 9b
    j       fail_noirq
10: csrci   mstatus, 8                  # MIE off
    add     s4, s4, s7
    andi    t2, t2, 0xFF
    li      t0, BYTE_A
    beq     t2, t0, next
    li      t0, BYTE_B
    bne     t2, t0, odd
    addi    s6, s6, 1                   # A was lost
    bgez    s5, next
    mv      s5, s1
    j       next
odd:
    addi    s3, s3, 1
next:
    addi    s1, s1, 1
    li      t0, K
    bne     s1, t0, iter

    bnez    s3, fail_odd
    bnez    s6, lost
    li      gp, 1
    ecall
lost:
    li      gp, 2
    ecall
fail_odd:
    li      gp, 3
    ecall
fail_temt:
    li      gp, 4
    ecall
fail_noirq:
    li      gp, 5
    ecall
