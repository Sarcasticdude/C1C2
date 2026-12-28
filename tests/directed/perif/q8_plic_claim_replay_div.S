/* DIV variant of q8_plic_claim_replay.S: a divu sits right before the load under test, so the load can
 * reach the bus while an older instruction is still uncommitted. Same result codes. */
/* Q8-T2 q8_plic_claim_replay -- the PLIC version of q8_uart_irq_replay.S
 * (docs/apb4_native/Q8_SPECULATIVE_MMIO.md). UART1 RX data available raises PLIC source 6
 * (core MEIE off, so the core never takes it). Each iteration: msip, k-iteration delay,
 * ONE read of the context-0 claim register, then complete. Correct: the claim returns 6.
 * Bug: a squashed claim read already claimed source 6 on the bus, so the replay returns 0.
 * gp = 1 clean, 2 = a claim was lost (bug reproduced), 3 = unexpected id, 4/5 = setup error.
 * s6 = lost claims, s5 = first k, s4 = interrupts taken.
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
#define PLIC    0x21000000
#define SRC_UART1 6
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
    li      t0, 1
    sw      t0, U_IER(s0)               # UART1 RDA interrupt -> PLIC source 6 (core MEIE stays off)
    li      t1, PLIC
    li      t0, 1
    sw      t0, 4*SRC_UART1(t1)         # priority 1
    li      t2, 0x200000
    add     t2, t1, t2
    sw      zero, 0(t2)                 # threshold 0
    li      t2, 0x2000
    add     t2, t1, t2
    li      t0, 1 << SRC_UART1
    sw      t0, 0(t2)                   # enable source 6, context 0
    li      t0, 8                       # MIE.MSIE only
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
    li      s2, PLIC + 0x200004         # claim address (s2: the handler does not touch it)
    mv      t4, s1
7:  beqz    t4, 8f
    addi    t4, t4, -1
    j       7b
8:  divu    a6, a7, a5                  # older long-latency op
    lwu     t2, 0(s2)                   # the claim under test
    li      t0, 100000                  # wait (MIE still on) until the interrupt was taken
9:  bnez    s7, 10f
    addi    t0, t0, -1
    bnez    t0, 9b
    j       fail_noirq
10: csrci   mstatus, 8                  # MIE off
    add     s4, s4, s7
    li      t6, PLIC + 0x200004
    li      t0, SRC_UART1
    beq     t2, t0, 11f
    bnez    t2, odd
    addi    s6, s6, 1                   # claim returned 0: the claim was consumed by a squashed read
    bgez    s5, 12f
    mv      s5, s1
12: sw      t0, 0(t6)                   # complete source 6 anyway so the next iteration can claim
    j       next
11: sw      t2, 0(t6)                   # complete
    j       next
odd:
    addi    s3, s3, 1
    sw      t2, 0(t6)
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
