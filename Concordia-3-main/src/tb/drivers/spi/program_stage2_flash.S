.section .text
.globl main
main:
    la sp, _stack_top             # Setup stack pointer
    call uart_init                # Initialize UART
    call uart_getc
    call uart_putc


    # Enable SPI pins (8-11)
    li a0, 8;  call gpioSelectNON_GPIO
    li a0, 9;  call gpioSelectNON_GPIO
    li a0, 10; call gpioSelectNON_GPIO
    li a0, 11; call gpioSelectNON_GPIO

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
    li a0, 0xd8                   # Sector Erase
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

    # --- Handshake ---
handshake:
    # --- Receive Payload Length 2 bytes (LSB first) ---
    call uart_getc
    andi s0, a0, 0xFF
    call uart_getc
    andi a0, a0, 0xFF
    slli a0, a0, 8
    or s0, s0, a0                # s0 = payload length

    # # --- Receive Payload Base Address 3 bytes (LSB first) ---
    # call uart_getc
    # andi s1, a0, 0xFF
    # call uart_getc
    # andi a0, a0, 0xFF
    # slli a0, a0, 8
    # or s1, s1, a0                
    # call uart_getc
    # andi a0, a0, 0xFF
    # slli a0, a0, 16
    # or s1, s1, a0                 # s1 = payload base address

    
    
    
    mv s3, s0 
    mv s4, s1               
    li s4, 0x000000
    # --- Write Enable ---
program_next_page:
    call spiCSUp

    # --- Wait until flash is not busy ---
wait_busy_0:
    call spiCSDown
    li a0, 0x05
    call spiSendGetData
    call spiSendGetData
    mv s2, a0
    call spiCSUp
    andi s2, s2, 0x01
    bnez s2, wait_busy_0

    call spiCSDown
    li a0, 0x06                   # Write Enable
    call spiSendGetData
    call spiCSUp

    # --- Write to Flash @ 0x00010000 ---
    call spiCSDown
    li a0, 0x02                   # Page Program
    call spiSendGetData

    srli  a0, s4, 16; call spiSendGetData
    srli  a0, s4,  8; call spiSendGetData
    srli  a0, s4,  0; call spiSendGetData


    addi s4, s4, 256
    li s5, 256
prog_loop:
    beqz s3, prog_done
    beqz s5, program_next_page
    call uart_getc
    call spiSendGetData
    addi s3, s3, -1
    addi s5, s5, -1
    j prog_loop
prog_done:
    call spiCSUp

    # --- Wait until flash is not busy ---
wait_busy:
    call spiCSDown
    li a0, 0x05
    call spiSendGetData
    call spiSendGetData
    mv s2, a0
    call spiCSUp
    andi s2, s2, 0x01
    bnez s2, wait_busy





    # --- Echo Back Payload for Verification ---
    mv s3, s0 
    mv s4, s1  

    call spiCSDown
    li a0, 0x03                   # Read
    call spiSendGetData

    li s4, 0x000000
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
