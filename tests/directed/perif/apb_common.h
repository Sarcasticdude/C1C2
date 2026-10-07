/* Shared harness for the apb_*.S peripheral tests (APB plan §8.3, T1-T11).
 *
 * Pass: gp == 1 at ecall. Fail: gp = the failing check's id (>= 2) at ecall.
 * Every test runs in M-mode from reset, uncompressed (fault skipping adds 4).
 *
 * Expected faults: set s11 = 1 before the access; the handler stores mcause in
 * s10 and mtval in s9, clears s11 and resumes after the faulting instruction.
 * Any trap while s11 == 0 ends the test with gp = 0xBAD, s10 = mcause.
 */
    .option norvc

#define UART1   0x20000000
#define UART2   0x20000080
#define GPIO    0x20000100
#define SPIF    0x20000200
#define SPI2    0x20000280
#define I2C     0x20000300
#define PTC     0x20000400
#define CLINT   0x20010000
#define PLIC    0x21000000

/* 16550, reg-shift 2 */
#define U_THR   0x00
#define U_RBR   0x00
#define U_DLL   0x00
#define U_IER   0x04
#define U_DLM   0x04
#define U_FCR   0x08
#define U_IIR   0x08
#define U_LCR   0x0C
#define U_MCR   0x10
#define U_LSR   0x14
#define U_MSR   0x18
#define U_SCR   0x1C
/* gpio_top */
#define G_IN    0x00
#define G_OUT   0x04
#define G_OE    0x08
#define G_IOSEL 0x0C            /* pin mux: do not touch */
#define G_IE    0x10
#define G_IS    0x14            /* write 1 to clear */
/* simple_spi */
#define S_SPCR  0x00
#define S_SPSR  0x04
#define S_SPDR  0x08
#define S_SPER  0x0C
/* i2c_master_top */
#define I_PRERLO 0x00
#define I_PRERHI 0x04
#define I_CTR    0x08
#define I_TXR    0x0C
#define I_CR     0x10
#define I_SR     0x10
/* ptc_top */
#define P_CNTR  0x00
#define P_HRC   0x04
#define P_LRC   0x08
#define P_CTRL  0x0C
/* PLIC (context 0 = M) and its source ids: int_sources = {uart2, uart1, spif, spi2, gpio, i2c, ptc} */
#define PLIC_PRIO(n)   (PLIC + 4 * (n))
#define PLIC_PEND      (PLIC + 0x1000)
#define PLIC_EN0       (PLIC + 0x2000)
#define PLIC_THR0      (PLIC + 0x200000)
#define PLIC_CLAIM0    (PLIC + 0x200004)
#define SRC_PTC   1
#define SRC_I2C   2
#define SRC_GPIO  3
#define SRC_SPI2  4
#define SRC_SPIF  5
#define SRC_UART1 6
#define SRC_UART2 7

#define PASS        li gp, 1; ecall
#define FAIL(id)    li gp, id; ecall
/* branch to a fail stub when a != b */
#define CHECK_EQ(a, b, id)  bne a, b, 9001f; j 9002f; 9001: FAIL(id); 9002:

#define TEST_START                  \
    .section .text;                 \
    .globl _start;                  \
_start:                             \
    la      t0, trap_handler;       \
    csrw    mtvec, t0;              \
    li      s11, 0;                 \
    li      gp, 0;                  \
    j       main;                   \
    .align 2;                       \
trap_handler:                       \
    csrr    s10, mcause;            \
    csrr    s9, mtval;              \
    beqz    s11, 8001f;             \
    li      s11, 0;                 \
    csrr    s8, mepc;               \
    addi    s8, s8, 4;              \
    csrw    mepc, s8;               \
    mret;                           \
8001:                               \
    li      gp, 0xBAD;              \
    ecall;                          \
main:
