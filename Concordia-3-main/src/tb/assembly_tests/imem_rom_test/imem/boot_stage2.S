.section .text
.global main 
main:
    addi sp, sp, -4
    sw ra, 0(sp)


    call spiInit



    la t0, trap_handler
    csrrw t0, mtvec, t0


    li a0, 0x018000   # copy from flash address 0x018000
    li a1, 0x80040000 # to the data memory
    li a2, 0x2000     # 8k bytes
    call copy_flash_2_sram


    # lw ra, 0(sp)
    # addi sp, sp, 4
    # ret
    # # li t0, 0xfffff300 # the address of helper function in the bootrom 
    # # jr t0


    j . # this code would never execute :)


# ====================================================== # 
#                   Program Flash Block                  #
# ====================================================== #

# arguments 
# - a0 = flash base address of block
# - a1 = size in bytes of the block that is required to be programmed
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
    sw a1, 20(sp)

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

send_next_page:
    li s2, 256

verify_loop:
    beqz s1, verify_done
    beqz s2, send_next_page
    call spiSendGetData
    call uart_putc
    addi s1, s1, -1
    addi s2, s2, -1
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
#                         Delay (200ms)                  #
# ====================================================== #
tiny_delay:
    li t0, 100000
    j add_more_delay
delay:
    li t0, 9666667 # total 1666667*6 cycles = 10000000 cycles which is 20% of 1sec, so 0.2 sec
add_more_delay:    # 6 cycles every iteration
    addi t0, t0, -1
    bnez t0, add_more_delay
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


# ====================================================== # 
#              Copy Block from Flash to SRAM             #
# ====================================================== #

# arguments 
# - a0 = flash base address of block
# - a1 = sram base address where to copy the block
# - a2 = size of block in bytes
# returns
# - nothing
# destroyes
# - t0 
# - t1
# - t2

copy_flash_2_sram:

    # not saving anything in the stack, becuase it will be modified by the new application
    mv s3, ra
    mv s0, a0
    mv s1, a1
    mv s2, a2

    call spiCSDown
    li a0, 0x03             # Read command
    call spiSendGetData
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData

copy_another_byte_from_flash:
    beqz s2, copy_from_flash_done
    # call spiSendGetData
    li a0, -1
    sb a0, 0(s1)
    addi s2, s2, -1
    addi s1, s1, 1
    j copy_another_byte_from_flash


copy_from_flash_done:
    call spiCSUp

    mv ra, s3
    ret




# ====================================================== # 
#                    Check Magic Number                  #
# ====================================================== #

# arguments 
# - a0 = flash address where magic number is stored (lower 24bit)

# returns
# - a0 = the byte in flash at input address
# destroyes
# - t0 
# - t1
# - t2

flashread:
    addi sp, sp, -12 # creating space for three words ra, s0, s1
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)


    mv s0, a0
    mv s1, a1


    call spiCSDown
    li a0, 0x03             # Read command
    call spiSendGetData
    srli  a0, s0, 16; call spiSendGetData
    srli  a0, s0,  8; call spiSendGetData
    srli  a0, s0,  0; call spiSendGetData

again:
    call spiSendGetData
    mv s0, a0 
    call delay
    call spiSendGetData
    slli a0, a0, 8
    or   s0, s0,a0
    call delay
    call spiSendGetData
    slli a0, a0, 16
    or   s0, s0,a0
    call delay
    call spiSendGetData
    slli a0, a0, 24
    or   s0, s0,a0
    call delay

    mv a0, s0
    call delay
    addi s1, a1, -4
    bgt s1, x0, again
    call spiCSUp # end the read command

    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    addi sp, sp, 12 # relaasing space for three words ra, s0, s1

    ret










trap_handler:
    li a0, 0xdeadbeef
    call trap_handler


