# ucdrop_gate.S — RED GATE for the UC/MMIO FSM's missing timeout (data_path.sv ~3930).
#
# The UC FSM's wait states (UC_AR_WAIT / UC_R_WAIT / UC_AW_WAIT / UC_W_WAIT / UC_B_WAIT) exit
# ONLY on their AXI handshake. There is no timeout, no retry, no give-up — unlike the CACHED
# path, which has L2ACK_WDOG / L2_OUTPORT_WDOG(63 retries) / SBEAT_RDWDOG / GIVEUP_FAULT_ALLPATHS.
# So one lost AXI R beat should park the FSM forever: uc_ack_q never pulses, the load never
# completes, and the ROB head wedges with NO fault — the exact silent-hang signature measured on
# silicon (classifier code 5).
#
# riscv-dv tests cannot exercise this: all their memory is cacheable DRAM, so `uncached_rd_req`
# never asserts and +define+UCDROP_INJECT is a silent no-op. This test drives real MMIO.
#
# PASS (no injection) = gp==1.  With +define+UCDROP_INJECT the run must HANG and the classifier
# must report code=5 with uc_state != UC_IDLE. If it does not, the missing timeout is NOT a
# sufficient cause and the hazard must not be promoted to root cause.

.equ UART_BASE, 0x20000000
.equ UART_LSR,  0x20000005          # ns16550a line-status register (uncached MMIO)

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      gp, 0
    li      s1, UART_LSR
    li      s2, 40                  # >8 MMIO reads so the injector (fires at 8) is reached

loop:
    lbu     t1, 0(s1)               # uncached MMIO read -> full UC FSM transaction
    addi    s2, s2, -1
    bnez    s2, loop

    li      gp, 1                   # PASS: every MMIO read completed
finish:
    ecall
    j       finish

.align 2
mtvec_handler:
    # With UC_WDOG the timed-out MMIO read raises a BUS ERROR (access fault) instead of hanging.
    # That is the POINT: a fault is recoverable. Skip the faulting load and continue, so the test
    # can still reach gp=1 -- proving the core survives a lost AXI beat rather than wedging.
    csrr    t6, mepc
    addi    t6, t6, 4
    csrw    mepc, t6
    li      t5, 1
    add     s3, s3, t5              # count the faults we absorbed
    mret
