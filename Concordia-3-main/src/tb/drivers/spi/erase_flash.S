.section .text
.globl main
main:
    la sp, _stack_top             # Setup stack pointer
    call uart_init                # Initialize UART
    call uart_getc
    call uart_putc


    # --- Set GPIO pins 8–11 to SPI mode ---
    # GPIO_SEL register at 0x2000010C
    li t0, 0x2000010C
    li t1, 0b0000111100000000    # Set bits 8–11 to 1 (SPI)
    sw t1, 0(t0)


    # --- SPI Init and Flash Power-Up ---
    call spiInit
    call spiCSDown
    li a0, 0xAB                   # RES (power-up)
    call spiSendGetData
    call spiCSUp

    # --- Write Enable ---
    call spiCSDown
    li a0, 0x06                   # Write Enable
    call spiSendGetData
    call spiCSUp



    # --- Sector Erase @ 0x00010000 ---
    call spiCSDown
    li a0, 0xD8                   # Sector Erase
    call spiSendGetData
    li s4, 0x000000
    srli  a0, s4, 16; call spiSendGetData
    srli  a0, s4,  8; call spiSendGetData
    srli  a0, s4,  0; call spiSendGetData
    call spiCSUp

    # --- Check Protection Bits ---
    call spiCSDown
    li a0, 0x05                   # Read Status
    call spiSendGetData
    call spiSendGetData
    li t1, 0x20000100
    sb a0, 4(t1)
    call spiCSUp


wait_erase:
    call spiCSDown
    li a0, 0x05                   # Read Status
    call spiSendGetData
    call spiSendGetData
    mv s1, a0
    call spiCSUp
    andi s1, s1, 0x01
    bnez s1, wait_erase
   


    # --- Send the whole flash 
    li s3, 1024*1024*16
    li s4, 0 

    call spiCSDown
    li a0, 0x03                   # Read
    call spiSendGetData

    srli  a0, s4, 16; call spiSendGetData
    srli  a0, s4,  8; call spiSendGetData
    srli  a0, s4,  0; call spiSendGetData


verify_loop:
    beqz s3, verify_done
    call spiSendGetData
    call uart_putc
    addi s3, s3, -1
    j verify_loop
verify_done:
    call spiCSUp

    # --- Blink LED ---
    li s1, 0
blink_loop:
    li t0, 0xFFFF
    li t1, 0x20000100
    sw t0, 4(t1)
    call delay
    li t0, 0x0000
    sw t0, 4(t1)
    call delay
    addi s1, s1, 1
    li t3, 10
    blt s1, t3, blink_loop

    # --- Jump to Instruction Memory ---
    li t0, 0x80000000
    jr t0

end:
    j end

# --- Delay Function ---
delay:
    li t0, 1000000
1:
    addi t0, t0, -1
    bnez t0, 1b
    ret
