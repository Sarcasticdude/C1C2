
.text

main:
    li t0, 0x20000100
    li a0, 0
    sw a0, 8(t0)
    li a0, 0x0f00
    # li t0, 0x20000100
    sw a0, 12(t0)



    call spiInit
    call spiCSDown
    li a0, 0xAB             # Read command
    call spiSendGetData

    call spiSendGetData
    call spiSendGetData
    call spiSendGetData
again:

    # li a0, 0xff
    # call delay
    call spiSendGetData
    li t0, 0x20000100
    sw a0, 4(t0)

    # call delay
    j again


blinky:
    # call spiCSDown
    li a0, 0
    li t0, 0x20000100
    sw a0, 4(t0)
    call delay
    # call spiCSUp
    li a0, -1
    li t0, 0x20000100
    sw a0, 4(t0)
    call delay
    j blinky



    call spiCSDown
    li a0, 0xAB                  # Write Enable
    call spiSendGetData
    call spiCSUp


    li s0, 0

erase_flash:

    call spiCSDown
    li a0, 0x06                   # Write Enable
    call spiSendGetData
    call spiCSUp


    call spiCSDown

    # erase command
    li a0, 0xd8                  
    call spiSendGetData

    # address 24bit
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData
    call spiCSUp

    call wait_busy

    li s0, 0
flash_read:
    call spiCSDown
    li a0, 0xAB             # Read command
    call spiSendGetData

    # address 24 bit
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData

read_next_byte:
    call spiSendGetData
    call delay
    # li a0, -1
    # call delay
    j read_next_byte




# prog_flash_boot_loader:
#     li a0, 0
#     li a1, 0x400
#     call prog_flash





    j .





# ====================================================== # 
#                   Program Flash Block                  #
# ====================================================== #

# arguments 
# - a0 = flash base address of block
# returns
# - nothing
# destroyes
# - t0 
# - t1
# - t2

prog_flash:

    addi sp, sp, -24 
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw a0, 16(sp)

    mv s0, a0
    mv s1, a1

erase_flash_block:

    call spiCSDown
    li a0, 0x06                   # Write Enable
    call spiSendGetData
    call spiCSUp


    call spiCSDown

    # erase command
    li a0, 0xd8                  
    call spiSendGetData

    # address 24bit
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData
    call spiCSUp


    call wait_busy


handshake:
    call uart_getc # get one byte
    call uart_putc # echo back that byte

    # --- Receive payload length (2 bytes, LSB first) ---
    call uart_getc       # Get low byte; result in a0
    andi s1, a0, 0xFF
    call uart_getc       # Get high byte; result in a0
    andi a0, a0, 0xFF
    slli a0, a0, 8         # Shift high byte left by 8 bits
    or   s1, s1, a0        # Combine into a 16‐bit length in t0


    sw s1, 20(sp)           # store this size in tha stack, will be needed 



    beqz s0, send_zero
    li a0, 1
    j skip_zero
send_zero:
    li a0, 0
skip_zero:
    call uart_putc


    addi s1, s1, 4

program_next_page:
    call spiCSUp    
    call wait_busy

    # SET WRITE ENABLE
    call spiCSDown
    li a0, 0x06                   
    call spiSendGetData
    call spiCSUp

    # PAGE PROGRAM 
    call spiCSDown
    li a0, 0x02                   
    call spiSendGetData

    # ADDRESS 24bit
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData

    # CHECK IF IT'S LAST FOUR BYTES
    li t0, 4
    bgt s1, t0, skip_magic_word
    li a0, 0xc1 # the magic word 
    call spiSendGetData
    li a0, 0xc1 # the magic word 
    call spiSendGetData
    li a0, 0xc1 # the magic word 
    call spiSendGetData
    li a0, 0xc1 # the magic word
    call spiSendGetData
    li s6, 0xc1
    j page_prog_done

skip_magic_word:
    li s2, 256
    addi s0, s0, 256 
page_program:
    beqz s1, page_prog_done
    beqz s2, program_next_page
    call uart_getc
    call spiSendGetData
    addi s1, s1, -1
    addi s2, s2, -1
    j page_program
page_prog_done:
    call spiCSUp

    call wait_busy

# ECHO BACK FOR VERIFICATION 
    lw s0, 16(sp) # restore the base address of flash
    lw s1, 20(sp) # restore the number of bytes


    call spiCSDown
    li a0, 0x03             # Read command
    call spiSendGetData

    # address 24 bit
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData

verify_loop:
    beqz s1, verify_done
    call spiSendGetData
    call uart_putc
    addi s1, s1, -1
    j verify_loop
verify_done:
    call spiCSUp



    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    addi sp, sp, 24 # releasing space for three words ra, s0, s1

    ret







# ====================================================== # 
#                          Wait Busy                     #
# ====================================================== #

# arguments 
# - NOTHIN
# returns
# - NOTHING
# destroyes
# - t0 
# - t1
# - t2

# Waits until the flash get's from from current operation

wait_busy:
    add sp, sp, -4
    sw ra, 0(sp)

    call spiCSDown
    li a0, 0x05                   # Read Status
    call spiSendGetData
wait_busy_:
    call spiSendGetData
    andi a0, a0, 1
    bnez a0, wait_busy_
    call spiCSUp

    lw ra, 0(sp)
    add sp, sp, 4
    ret






delay:
    li t0, 0x1000000
add_more_delay:
    mv a0, s0
    addi t0, t0, -1
    bnez t0, add_more_delay
    ret