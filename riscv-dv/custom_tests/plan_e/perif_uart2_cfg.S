# perif_uart_cfg.S — UART2 config + scratch-reg R/W + TX exercise.
#
# Mirrors perif_uart_tx_test.S (which already works). Key register-stride note:
#   The Concordia uart_top is wired with wb_adr_i = wb_m2s_uart1_adr[4:2]
#   (soc_top.sv), i.e. a 3-bit register index from byte bits [4:2]. Registers
#   are therefore 4-byte spaced (reg-shift=2). All accesses must be 32-bit
#   `sw` / `lwu` at 4-byte aligned offsets. ns16550a register map:
#     THR/DLL=0x0, IER/DLM=0x4, IIR/FCR=0x8, LCR=0xC, MCR=0x10,
#     LSR=0x14, SCR=0x1C.
#
# PASS (gp=1) iff: SCR scratch readback matched 0x5A, all 4 bytes pushed
# through THR (each gated on LSR.THRE), and LSR.TEMT seen — all WITHOUT any
# trap. Any mismatch / poll timeout branches to `done` early, leaving gp=0
# (FAIL). Any trap lands in mtvec_handler (infinite loop) = FAIL.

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
    li      s0, 0x20000080          # UART2 base

    # ---- (1) SCR scratch register R/W proves the bus.
    li      t1, 0x5A
    sw      t1, 0x1C(s0)            # SCR <- 0x5A
    lwu     t2, 0x1C(s0)            # read SCR back
    andi    t2, t2, 0xFF           # low byte only
    bne     t1, t2, done           # mismatch -> FAIL (gp stays 0)

    # ---- (2) program baud divisor: DLAB=1, divisor=11, then 8N1.
    li      t0, 0x83
    sw      t0, 0xC(s0)            # LCR <- 0x83 (DLAB=1, 8N1)
    li      t0, 11
    sw      t0, 0x0(s0)           # DLL <- 11
    li      t0, 0x00
    sw      t0, 0x4(s0)           # DLM <- 0
    li      t0, 0x03
    sw      t0, 0xC(s0)           # LCR <- 0x03 (DLAB=0, 8N1)

    # ---- (3) push 4 bytes through THR, polling LSR.THRE (bit5) each time.
    la      s1, msg_buf            # source pointer
    li      s2, 4                  # 4 bytes left
tx_loop:
    beqz    s2, tx_done
    li      s3, 100000            # bounded poll budget for THRE
poll_thre:
    beqz    s3, done             # timed out -> FAIL
    addi    s3, s3, -1
    lwu     t0, 0x14(s0)         # LSR
    andi    t0, t0, 0x20         # THRE (bit5)
    beqz    t0, poll_thre
    lbu     t0, 0(s1)            # next byte
    sw      t0, 0x0(s0)          # THR (low byte of sw is what UART takes)
    addi    s1, s1, 1
    addi    s2, s2, -1
    j       tx_loop

tx_done:
    # ---- (4) wait for LSR.TEMT (bit6): last byte fully shifted out.
    li      s4, 100000           # bounded poll budget for TEMT
poll_temt:
    beqz    s4, done            # timed out -> FAIL
    addi    s4, s4, -1
    lwu     t0, 0x14(s0)
    andi    t0, t0, 0x40        # TEMT (bit6)
    beqz    t0, poll_temt

    # Slack so the TB monitor catches the trailing stop bit.
    li      t0, 200
slack:
    addi    t0, t0, -1
    bnez    t0, slack

    li      gp, 1                # PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler

.section .data
.balign 1
msg_buf:
    .byte 'T', 'S', 'T', '!'
