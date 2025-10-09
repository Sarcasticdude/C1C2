.section .text
.globl main

.equ MAGIC_NUM,  0xc1c1c1c1
main:

    la sp, _stack_top

    li x3,  -1
    li x4,  -1
    li x5,  -1
    li x6,  -1
    li x7,  -1
    li x8,  -1
    li x9,  -1
    li x10, -1
    li x11, -1
    li x12, -1
    li x13, -1
    li x14, -1
    li x15, -1
    li x16, -1
    li x17, -1
    li x18, -1
    li x19, -1
    li x20, -1
    li x21, -1
    li x22, -1
    li x23, -1
    li x24, -1
    li x25, -1
    li x26, -1
    li x27, -1
    li x28, -1
    li x29, -1
    li x30, -1
    li x31, -1


    li a0, 0x80001000  # some upper part of the imem
    li a1, 0x7000
fill_next_location:
    beqz a1, filling_done
    li a2, -1
    sb a2, 0(a0)
    addi a0, a0, 1
    addi a1, a1, -1
    j fill_next_location

filling_done:
    li a0, 0x80000000
    la ra, boot_app_from_flash
    jr a0


.section .rom_helpers, "ax"
.globl boot_app_from_flash
boot_app_from_flash:

    call shift_imem

    li t0, 0x80000000 # jump to start of sram (application)
    jr t0

    j .                # should never reach here 




.section .text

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

shift_imem:

    addi sp, sp, -16 # creating space for four words ra, s0, s1, s2
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)

    mv s0, a0
    mv s1, a1
    mv s2, a2


    li a0, 0x80000000
    li a1, 0x08000 
    addi a1, a1, -1
    lbu s2, 0(a0)
    li t0, 0x00000013
    sb t0,  0(a0)
    addi a0, a0, 1
shift_next_byte:
    beqz a1, shift_done
    lbu a2, 0(a0)
    sb  s2, 0(a0)
    mv  s2, a2
    addi a0, a0, 1
    addi a1, a1, -1
    j shift_next_byte

shift_done:



    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    addi sp, sp, 16 # releasing space for four words ra, s0, s1, s2

    ret
