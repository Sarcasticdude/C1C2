.global main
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
    li s0, DMEM_BASE
    # Receive 48 words (4 plaintext + 44 round keys)
    li s0, 0
    li s1, 4
receive_loop:
    
    call uartGetByte
    call uartSendByte

    li a0, 'K'
    call uartSendByte


    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    call uartSendByte
    
    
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
    
    