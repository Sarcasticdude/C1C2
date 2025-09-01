.globl uartInit
.globl uartGetByte
.globl uartSendByte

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
    call uartInit
    li s2, DMEM_BASE
    # Receive 48 words (4 plaintext + 44 round keys)
    li s0, 0
    li s1, 48
receive_loop:
    
    # Store word in memory
    call uartGetWord
    slli t0, s0, 2
    add t0, t0, s2
    sw a0, 0(t0)
    
    addi s0, s0, 1
    blt s0, s1, receive_loop





    # XOR operation (Initial AddRoundKey Round 0)
    li s0, DMEM_BASE
    # Load plaintext (words 0-3)
    lw a0, 0(s2)
    lw a1, 4(s2)
    lw a2, 8(s2)
    lw a3, 12(s2)
    
    # Load Round 0 key (words 4-7)
    lw t2, 16(s2)
    lw t3, 20(s2)
    lw t4, 24(s2)
    lw t5, 28(s2)
    
    # # XOR and store back
    xor a0, a0, t2
    xor a1, a1, t3
    xor a2, a2, t4
    xor a3, a3, t5

    sw a0, 0(s2)
    sw a1, 4(s2)
    sw a2, 8(s2)
    sw a3, 12(s2)

    # --- Main Rounds (Rounds 1 to 9) ---
    li s0, 1             # round counter starts at 1
    li s1, DMEM_BASE +32 # s1 points to Round 1 key (address32)
    li s2, DMEM_BASE

main_rounds_loop:
    # Load current state from DMEM_BASE
    lw a0, 0(s2)
    lw a1, 4(s2)
    lw a2, 8(s2)
    lw a3, 12(s2)

    # Load round key from s1
    lw t2, 0(s1)
    lw t3, 4(s1)
    lw t4, 8(s1)
    lw t5, 12(s1)

    # Process each column with aes32esmi
    aes32esmi t2, a0, t2, 0
    aes32esmi t2, a1, t2, 1
    aes32esmi t2, a2, t2, 2
    aes32esmi t2, a3, t2, 3

    aes32esmi t3, a0, t3, 0
    aes32esmi t3, a1, t3, 1
    aes32esmi t3, a2, t3, 2
    aes32esmi t3, a3, t3, 3

    aes32esmi t4, a0, t4, 0
    aes32esmi t4, a1, t4, 1
    aes32esmi t4, a2, t4, 2
    aes32esmi t4, a3, t4, 3

    aes32esmi t5, a0, t5, 0
    aes32esmi t5, a1, t5, 1
    aes32esmi t5, a2, t5, 2
    aes32esmi t5, a3, t5, 3

    # Store new state back to DMEM_BASE
    sw t2, 0(s2)
    sw t3, 4(s2)
    sw t4, 8(s2)
    sw t5, 12(s2)

    # Increment round counter and key pointer
    addi s0, s0, 1
    addi s1, s1, 16

    # Check if we've done 9 rounds (rounds 1-9)
    li t0, 10
    bne s0, t0, main_rounds_loop

    # --- Final Round (Round 10) ---
    # Load state
    lw a0, 0(s2)
    lw a1, 4(s2)
    lw a2, 8(s2)
    lw a3, 12(s2)

    # Load Round 10 key
    lw t2, 0(s1)
    lw t3, 4(s1)
    lw t4, 8(s1)
    lw t5, 12(s1)

    # Apply final round (aes32esi)
    aes32esi t2, a0, t2, 0
    aes32esi t3, a1, t3, 1
    aes32esi t4, a2, t4, 2
    aes32esi t5, a3, t5, 3

    # Store final ciphertext
    sw t2, 0(s2)
    sw t3, 4(s2)
    sw t4, 8(s2)
    sw t5, 12(s2)



    li s0, DMEM_BASE
    # Send the ciphertext via UART
    lw a0, 0(s0)
    call uartSendWord  # Send a0
    lw a0, 4(s0)
    call uartSendWord  # Send a0
    lw a0, 8(s0)
    call uartSendWord  # Send a0
    lw a0, 12(s0)
    call uartSendWord  # Send a0

exit:
    j exit



# -------------------------------------------------------------------
# Hardware interaction functions (unchanged)
# -------------------------------------------------------------------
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
    
    