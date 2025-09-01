    .globl uartInit
    .globl uartGetByte
    .globl uartGetWord
    .globl uartSendByte
    .globl uartSendWord

    .data
    #define GPIO_BASE 0x20000100
    #define DMEM_BASE 0
    #define UART_BASE 0x20000000

    .equ REG_BRDL,     0x00
    .equ REG_IER,      0x04
    .equ REG_FCR,      0x08
    .equ REG_LCR,      0x0c
    .equ REG_LSR,      0x14
    .equ LCR_CS8,      0x03
    .equ LCR_1_STB,    0x00
    .equ LCR_PDIS,     0x00
    .equ LSR_THRE,     0x20
    .equ FCR_FIFO,     0x01
    .equ FCR_RCVRCLR,  0x02
    .equ FCR_XMITCLR,  0x04
    .equ FCR_MODE0,    0x00
    .equ FCR_FIFO_8,   0x80

    .text

main:
    #— UART init
    call    uartInit

    #— Receive 88 words into DMEM[0..351]
    li      s2, DMEM_BASE    # base pointer
    li      s0, 0            # word counter
    li      s1, 88           # total words to receive
recv_loop:
    call    uartGetWord
    slli    t0, s0, 2
    add     t0, t0, s2
    sw      a0, 0(t0)
    addi    s0, s0, 1
    blt     s0, s1, recv_loop


addi s3, x0, 0        
addi s4, x0, 4        
addi s7, x0, 0     
blocks_loop_decrypt:
    # --- Initial word (Round 0) ---
    lw t1, 0(s3)
    lw t4, 4(s3)
    lw t5, 8(s3)
    lw t6, 12(s3)

    addi s5, x0, 224 
    lw t2, 0(s5)
    lw t3, 4(s5)
    lw a0, 8(s5)
    lw a1, 12(s5)

    xor t1, t1, t2
    xor t4, t4, t3
    xor t5, t5, a0
    xor t6, t6, a1

    sw t1, 64(s7)
    sw t4, 68(s7)
    sw t5, 72(s7)
    sw t6, 76(s7)
    
    # --- Main Rounds Loop (Rounds 1 to 9) ---
    addi s0, x0, 1
    addi s1, x0, 0
    
    main_rounds_loop_decrypt:
    lw t1, 64(s7)
    lw t4, 68(s7)
    lw t5, 72(s7)
    lw t6, 76(s7)
    
    lw t2, 240(s1)
    lw t3, 244(s1)
    lw a0, 248(s1)
    lw a1, 252(s1)

    aes32dsmi t2, t1, t2, 0
    aes32dsmi t2, t4, t2, 1
    aes32dsmi t2, t5, t2, 2
    aes32dsmi t2, t6, t2, 3

    aes32dsmi t3, t1, t3, 0
    aes32dsmi t3, t4, t3, 1
    aes32dsmi t3, t5, t3, 2
    aes32dsmi t3, t6, t3, 3

    aes32dsmi a0, t1, a0, 0
    aes32dsmi a0, t4, a0, 1
    aes32dsmi a0, t5, a0, 2
    aes32dsmi a0, t6, a0, 3

    aes32dsmi a1, t1, a1, 0
    aes32dsmi a1, t4, a1, 1
    aes32dsmi a1, t5, a1, 2
    aes32dsmi a1, t6, a1, 3

    sw t2, 64(s7)
    sw t3, 68(s7)
    sw a0, 72(s7)
    sw a1, 76(s7)

    addi s0, s0, 1
    addi s1, s1, 16

    li t0, 10
    bne s0, t0, main_rounds_loop_decrypt

    # --- Final Round (Round 10) ---
    lw t1, 64(s7)
    lw t4, 68(s7)
    lw t5, 72(s7)
    lw t6, 76(s7)
    
    lw t2, 240(s1)
    lw t3, 244(s1)
    lw a0, 248(s1)
    lw a1, 252(s1)

    aes32dsi t2, t1, t2, 0
    aes32dsi t3, t4, t3, 1
    aes32dsi a0, t5, a0, 2
    aes32dsi a1, t6, a1, 3

    # Store final plaintext at address starting from 460
    sw t2, 64(s7)
    sw t3, 68(s7)
    sw a0, 72(s7)
    sw a1, 76(s7)

    # Move to next block
    addi s3, s3, 16    # ciphertext pointer
    addi s7, s7, 16    # plaintext storage pointer

    # Decrement block counter
    addi s4, s4, -1
    bnez s4, blocks_loop_decrypt

    #— Send back the first 16 words (4 blocks) as plaintext
    li      s2, DMEM_BASE
    li      s0, 88
send_loop:
    lw      a0, 0(s2)
    call    uartSendWord
    addi    s2, s2, 4
    addi    s0, s0, -1
    bnez    s0, send_loop

exit:
    j exit




    
    
ledWrite:
    li t1, GPIO_BASE
    sw t0, 4(t1)
    ret

delay:
    li t0, 1000000
delay_loop:
    addi t0, t0, -1
    bnez t0, delay_loop
    ret

uartInit:
    li t0, UART_BASE
    li t1, 0x80
    sb t1, REG_LCR(t0)
    li t1, 27
    sb t1, REG_BRDL(t0)
    ori t1, x0, LCR_CS8
    ori t1, t1, LCR_1_STB
    ori t1, t1, LCR_PDIS
    sb t1, REG_LCR(t0)
    ori t1, x0, FCR_FIFO
    ori t1, t1, FCR_MODE0
    ori t1, t1, FCR_FIFO_8
    ori t1, t1, FCR_RCVRCLR
    ori t1, t1, FCR_XMITCLR
    sb t1, REG_FCR(t0)
    sb zero, REG_IER(t0)
    ret

uartSendByte:
    li t1, UART_BASE
wait_tx:
    lbu t0, REG_LSR(t1)
    andi t0, t0, LSR_THRE
    beqz t0, wait_tx
    sb a0, 0(t1)
    ret

uartGetByte:
    li t1, UART_BASE
wait_rx:
    lbu t0, REG_LSR(t1)
    andi t0, t0, 1
    beqz t0, wait_rx
    lbu a0, 0(t1)
    ret

uartGetWord:
    addi sp, sp, -8
    sw ra, 4(sp)
    call uartGetByte
    sw a0, 0(sp)
    call uartGetByte 
    slli a0, a0, 8
    lw a1, 0(sp)
    or a0, a1, a0
    sw a0, 0(sp)
    call uartGetByte 
    slli a0, a0, 16
    lw a1, 0(sp)
    or a0, a1, a0
    sw a0, 0(sp)
    call uartGetByte 
    slli a0, a0, 24
    lw a1, 0(sp)
    or a0, a1, a0
    lw   ra, 4(sp)
    addi sp, sp, 8
    ret

uartSendWord:
    addi sp, sp, -8
    sw a0, 0(sp)
    sw ra, 4(sp)
    call uartSendByte
    lw a0, 0(sp)
    srli a0, a0, 8
    call uartSendByte
    lw a0, 0(sp)
    srli a0, a0, 16
    call uartSendByte
    lw a0, 0(sp)
    srli a0, a0, 24
    call uartSendByte
    lw ra, 4(sp)
    addi sp, sp, 8
    ret
    
    