.section .text
.globl main
main:
    la sp, _stack_top           # Setup stack pointer

    # --- Set GPIO pins 8–11 to SPI mode ---
    # GPIO_SEL register at 0x2000010C
    li t0, 0x2000010C
    li t1, 0b0000111100000000    # Set bits 8–11 to 1 (SPI)
    sw t1, 0(t0)

    # --- Initialize SPI ---
    call spiInit

    # --- Power up flash (RES command 0xAB) ---
    call spiCSDown
    li a0, 0xAB
    call spiSendGetData
    call spiCSUp

    # --- Start reading Stage 2 from flash offset 0x000000 ---
    li s0, 0x80000000       # Destination IMEM base
    li s1, 1024*32             # 32 KB stage 2 size

    call spiCSDown
    li a0, 0x03             # Read command
    call spiSendGetData
    li a0, 0x00; call spiSendGetData    # Address MSB
    li a0, 0x00; call spiSendGetData    # Address MID
    li a0, 0x00; call spiSendGetData    # Address LSB

copy_loop:
    beqz s1, done
    call spiSendGetData
    sb a0, 0(s0)
    addi s0, s0, 1
    addi s1, s1, -1
    j copy_loop

done:
    call spiCSUp

    # --- Jump to stage 2 bootloader at IMEM base ---
    li t0, 0x80000000
    jr t0



.section .text
.globl boot_app_from_flash
boot_app_from_flash:

    # -- Setup --
    li s0, 0x010000         # Flash offset for IMEM
    li s1, 0x80000000       # IMEM base
    li s2, 32 * 1024        # IMEM size

    call spiCSDown
    li a0, 0x03             # Read command
    call spiSendGetData
    srli a0, s0, 16; call spiSendGetData
    srli a0, s0, 8;  call spiSendGetData
    srli a0, s0, 0;  call spiSendGetData

copy_imem_loop:
    beqz s2, dmem_copy_start
    call spiSendGetData
    sb a0, 0(s1)
    addi s1, s1, 1
    addi s2, s2, -1
    j copy_imem_loop

dmem_copy_start:
    call spiCSUp
    li s0, 0x010000 + 32 * 1024    # Flash offset for DMEM
    li s1, 0x80040000              # DMEM base
    li s2, 8 * 1024                # DMEM size

    call spiCSDown
    li a0, 0x03
    call spiSendGetData
    srli a0, s0, 16; call spiSendGetData
    srli a0, s0, 8;  call spiSendGetData
    srli a0, s0, 0;  call spiSendGetData

copy_dmem_loop:
    beqz s2, verify_imem
    call spiSendGetData
    sb a0, 0(s1)
    addi s1, s1, 1
    addi s2, s2, -1
    j copy_dmem_loop

verify_imem:
    call spiCSUp
    li s0, 0x010000
    li s1, 0x80000000
    li s2, 32 * 1024

    call spiCSDown
    li a0, 0x03
    call spiSendGetData
    srli a0, s0, 16; call spiSendGetData
    srli a0, s0, 8;  call spiSendGetData
    srli a0, s0, 0;  call spiSendGetData

verify_imem_loop:
    beqz s2, verify_dmem
    call spiSendGetData
    lbu t0, 0(s1)
    bne t0, a0, halt
    addi s1, s1, 1
    addi s2, s2, -1
    j verify_imem_loop

verify_dmem:
    call spiCSUp
    li s0, 0x010000 + 32 * 1024
    li s1, 0x80040000
    li s2, 8 * 1024

    call spiCSDown
    li a0, 0x03
    call spiSendGetData
    srli a0, s0, 16; call spiSendGetData
    srli a0, s0, 8;  call spiSendGetData
    srli a0, s0, 0;  call spiSendGetData

verify_dmem_loop:
    beqz s2, jump_to_app
    call spiSendGetData
    lbu t0, 0(s1)
    bne t0, a0, halt
    addi s1, s1, 1
    addi s2, s2, -1
    j verify_dmem_loop

jump_to_app:
    call spiCSUp
    li t0, 0x80000000
    jr t0

halt:
    j halt
