.section .text
.globl main
main:

    la sp, _stack_top       # Load actual top of stack from linker symbol
    call uart_init          # Initialize UART

    li a0, 8
    call gpioSelectNON_GPIO
    li a0, 9
    call gpioSelectNON_GPIO
    li a0, 10
    call gpioSelectNON_GPIO
    li a0, 11
    call gpioSelectNON_GPIO

    
    # power up flash
    ##################################
    call spiInit
    call spiCSDown # Quick Enable Sensor
    li a0,0xAB  // power up (RES)
    call spiSendGetData
    call spiCSUp   # Quick Enable Sensor'


    # --- Step: Write Enable before Erase ---
    call spiCSDown
    li a0, 0x06              # Write Enable
    call spiSendGetData
    call spiCSUp

    # --- Step: Sector Erase (0x20) ---
    call spiCSDown
    li a0, 0x20              # 4KB Sector Erase command
    call spiSendGetData

    # Address to erase: 0x00010000
    li a0, 0x00; call spiSendGetData
    li a0, 0x01; call spiSendGetData
    li a0, 0x00; call spiSendGetData
    call spiCSUp

    # --- Step: Wait until erase complete ---
    wait_erase:
        call spiCSDown
        li a0, 0x05
        call spiSendGetData
        call spiSendGetData
        mv s1, a0
        call spiCSUp
        andi s1, s1, 0x01
        bnez s1, wait_erase



    # --- Handshake: wait for a byte and echo it ---
handshake:
    call uart_getc       # Wait for a handshake character (result in a0)
    call uart_putc      # Echo it back

    # --- Receive payload length (2 bytes, LSB first) ---
    call uart_getc       # Get low byte; result in a0
    andi s0, a0, 0xFF
    call uart_getc       # Get high byte; result in a0
    andi a0, a0, 0xFF
    slli a0, a0, 8         # Shift high byte left by 8 bits
    or   s0, s0, a0        # Combine into a 16‐bit length in t0
    
    # --- Load Payload ---




    mv s3, s0              # s3 = number of bytes to load
load_loop:
    beqz s3, load_done     # If s3 == 0, finished loading
    call uart_getc       # Receive one byte (result in a0)
    call spiSendGetData
    addi s3, s3, -1        # Decrement counter
    j load_loop
load_done:

    


    # ----------------------------------------------------
    # Step 3: Wait until not busy
    wait_busy:
        call spiCSDown
        li a0, 0x05              # Read Status Register
        call spiSendGetData
        call spiSendGetData     # status -> a0
        mv s1, a0
        call spiCSUp
        andi s1, s1, 0x01
        bnez s1, wait_busy




    # --- Echo Back Loaded Payload for Verification ---
    call spiCSDown
    li a0, 0x03              # Read command
    call spiSendGetData

    # Address
    li a0, 0x00; call spiSendGetData
    li a0, 0x01; call spiSendGetData
    li a0, 0x00; call spiSendGetData

    mv s3, s0              # Reset s3 = payload length
echo_loop:
    beqz s3, echo_done
    call spiSendGetData
    call uart_putc      # Send it back via UART
    addi s3, s3, -1        # Decrement counter
    j echo_loop
echo_done:

    # --- Blink LED to Indicate Programming Complete ---
    li s1, 0              # Use s1 as blink counter (initialize to 0)
blink_loop:
    li t0, 0xFFFF         # LED ON value (e.g. all LEDs on)
    li t1, 0x20000100
    sw t0, 4(t1)
    call delay
    li t0, 0x0000         # LED OFF value
    li t1, 0x20000100
    sw t0, 4(t1)
    call delay
    addi s1, s1, 1
    li t3, 10             # Blink 10 times (adjust as needed)
    blt s1, t3, blink_loop

    # --- Jump to Instruction Memory Base (start the loaded program) ---
    li t0, 0x80000000
    jr t0

end:
    j end


# -------------------------------------------------------------------
# delay: A simple delay loop (adjust count as needed)
# -------------------------------------------------------------------
delay:
    li t0, 1000000       # Delay count; adjust for your system speed
delay_loop:
    addi t0, t0, -1
    bnez t0, delay_loop
    ret