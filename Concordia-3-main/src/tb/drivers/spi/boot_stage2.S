.section .text
.globl main
main:
    la sp, _stack_top
    call spiInit

    # ----------- Load IMEM (32KB) -----------
    li s0, 0x80000000       # IMEM base
    li s1, 0x00000400       # Flash offset
    li s2, 32768            # 32 KB = 32768 bytes

    call spiCSDown
    li a0, 0x03             # Read command
    call spiSendGetData
    li a0, 0x00; call spiSendGetData  # Address MSB
    li a0, 0x04; call spiSendGetData  # MID
    li a0, 0x00; call spiSendGetData  # LSB

imem_loop:
    beqz s2, load_dmem
    call spiSendGetData
    sb a0, 0(s0)
    addi s0, s0, 1
    addi s2, s2, -1
    j imem_loop

load_dmem:
    call spiCSUp

    # ----------- Load DMEM (8KB) ------------
    li s0, 0x80040000       # DMEM base
    li s1, 0x00008400       # Flash offset
    li s2, 8192             # 8 KB = 8192 bytes

    call spiCSDown
    li a0, 0x03
    call spiSendGetData
    li a0, 0x00; call spiSendGetData
    li a0, 0x84; call spiSendGetData
    li a0, 0x00; call spiSendGetData

dmem_loop:
    beqz s2, jump_app
    call spiSendGetData
    sb a0, 0(s0)
    addi s0, s0, 1
    addi s2, s2, -1
    j dmem_loop

jump_app:
    call spiCSUp
    li t0, 0x80000000
    jr t0
