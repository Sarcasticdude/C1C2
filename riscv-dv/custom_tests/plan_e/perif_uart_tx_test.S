# perif_uart_tx_test.S — minimal UART1 TX exercise.
#
# IMPORTANT register-stride note:
#   The Concordia uart_top is wired with wb_adr_i = wb_m2s_uart1_adr[4:2]
#   (soc_top.sv:1378), i.e. a 3-bit register index pulled from byte bits
#   [4:2] of the system address. Registers are therefore 4-byte spaced, not
#   1-byte spaced as the bare ns16550a spec / DTS reg-shift=0 implies. All
#   accesses must be 32-bit `sw` / `lwu` at 4-byte aligned offsets so the
#   LSU's replicated data lands on wb_dat[7:0] (which is what the UART
#   actually reads — soc_top.sv:1379 takes wb_m2s_uart1_dat[7:0]).
#
# Sequence:
#   1) LCR.DLAB = 1 + 8N1 word length (LCR at offset 0xC = reg 3).
#   2) DLL=0x10, DLM=0 (offsets 0x0, 0x4 = regs 0, 1).
#   3) LCR.DLAB = 0, keep 8N1.
#   4) Push 3 bytes ('Y','2','!') into THR (offset 0x0) polling LSR.THRE
#      (offset 0x14 = reg 5, bit 5) between each byte.
#   5) Wait for LSR.TEMT (bit 6), burn slack, set gp=1, ecall.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s0, 0x20000000          # UART1 base

    # ---- 1) LCR <- 0x83 (DLAB=1, 8N1)
    li      t0, 0x83
    sw      t0, 0xC(s0)

    # ---- 2) divisor 0x0010 (DLL=0x10, DLM=0x00)
    li      t0, 0x10
    sw      t0, 0x0(s0)             # DLL
    li      t0, 0x00
    sw      t0, 0x4(s0)             # DLM

    # ---- 3) LCR <- 0x03 (DLAB=0, 8N1)
    li      t0, 0x03
    sw      t0, 0xC(s0)

    # ---- 4) push 3 bytes through THR
    la      s1, msg_buf             # source pointer
    li      s2, 3                   # 3 bytes left
tx_loop:
    beqz    s2, tx_done
poll_thre:
    lwu     t0, 0x14(s0)            # LSR
    andi    t0, t0, 0x20            # THRE
    beqz    t0, poll_thre
    lbu     t0, 0(s1)               # next byte from buffer
    sw      t0, 0x0(s0)             # THR (low byte of sw is what UART takes)
    addi    s1, s1, 1
    addi    s2, s2, -1
    j       tx_loop

tx_done:
    # ---- 5) wait for TEMT so the last byte has fully shifted out
poll_temt:
    lwu     t0, 0x14(s0)
    andi    t0, t0, 0x40
    beqz    t0, poll_temt

    # Slack so the TB monitor catches the trailing stop bit.
    li      t0, 200
slack:
    addi    t0, t0, -1
    bnez    t0, slack

    li      gp, 1                   # PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler

.section .data
.balign 1
msg_buf:
    .byte 'Y', '2', '!'
