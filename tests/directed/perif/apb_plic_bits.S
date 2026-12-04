/* apb_plic_bits -- PLIC read-back bit positions (BL-04 guard, docs/apb4_native/BUG_FIX_PLAN.md §3).
 * Pending and enable words: bit k = source k, bit 0 (source 0) and bits above source 7 read 0.
 *   1. enable M  <- 0xFFFFFFFF  -> reads 0x000000FE
 *   2. enable S  <- 0xFFFFFFFF  -> reads 0x000000FE, then 0
 *   3. UART1 RX data available (loopback byte, IER.RDA) raises source 6 only:
 *      pending reads exactly 0x40; claim returns 6; after the claim pending reads 0
 * gp = 1 pass; 2..7 = the failing check; 8 = UART timeout.
 */
    .option norvc
#define UART1   0x20000000
#define PLIC    0x21000000
#define U_RBR 0x00
#define U_THR 0x00
#define U_DLL 0x00
#define U_IER 0x04
#define U_DLM 0x04
#define U_FCR 0x08
#define U_LCR 0x0C
#define U_MCR 0x10
#define U_LSR 0x14
#define SRC_UART1 6

    .section .text
    .globl _start
_start:
    li      gp, 0
    li      s0, UART1
    li      s1, PLIC
    li      s2, PLIC + 0x2000           # enable M
    li      s3, PLIC + 0x2080           # enable S
    li      s4, PLIC + 0x1000           # pending
    li      s5, PLIC + 0x200004         # claim M

    /* 1, 2: enable read-back */
    li      t0, -1
    sw      t0, 0(s2)
    lwu     t1, 0(s2)
    li      t2, 0xFE
    li      gp, 2
    bne     t1, t2, fail
    sw      t0, 0(s3)
    lwu     t1, 0(s3)
    li      gp, 3
    bne     t1, t2, fail
    sw      zero, 0(s3)
    lwu     t1, 0(s3)
    li      gp, 4
    bnez    t1, fail

    /* 3: only source 6 pending */
    sw      zero, 0(s2)                 # nothing enabled while setting up
    li      t0, 1
    sw      t0, 4*SRC_UART1(s1)         # priority 1
    li      t0, PLIC + 0x200000
    sw      zero, 0(t0)                 # threshold 0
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
    li      t0, 1
    sw      t0, U_IER(s0)               # RDA interrupt
    li      t0, 0x5A
    sw      t0, U_THR(s0)
    li      t2, 200000
1:  addi    t2, t2, -1
    beqz    t2, fail_uart
    lwu     t1, U_LSR(s0)
    andi    t1, t1, 1
    beqz    t1, 1b                      # byte received
    li      t0, 200
2:  addi    t0, t0, -1
    bnez    t0, 2b                      # let the gateway pass it on
    lwu     t1, 0(s4)
    li      t2, 1 << SRC_UART1
    li      gp, 5
    bne     t1, t2, fail
    li      t0, 1 << SRC_UART1
    sw      t0, 0(s2)                   # enable source 6 for the claim
    lwu     t1, 0(s5)
    li      gp, 6
    li      t2, SRC_UART1
    bne     t1, t2, fail
    lwu     t1, 0(s4)
    li      gp, 7
    bnez    t1, fail
    lwu     t1, U_RBR(s0)               # drop the byte, then complete
    sw      zero, U_IER(s0)
    li      t0, SRC_UART1
    sw      t0, 0(s5)
    li      gp, 1
    ecall
fail_uart:
    li      gp, 8
fail:
    ecall
