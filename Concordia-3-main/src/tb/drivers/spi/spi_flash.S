.equ SPCR,      0x80001040
.equ SPSR,      0x80001048
.equ SPDR,      0x80001050
.equ SPER,      0x80001058
.equ SPCS,      0x80001060

.equ SegEn_ADDR, 0x80001020
.equ SegDig_ADDR, 0x80001024

# ----------------------------
# SPI Core Initialization
# ----------------------------
spiInit:
    li t1, SPCR
    li t0, 0x53
    sb t0, 0(t1)

    li t1, SPER
    li t0, 0x02
    sb t0, 0(t1)

    ret

# ----------------------------
# Chip Select control
# ----------------------------
spiCSDown: li a0, 0xFF; j spiCS
spiCSUp:   li a0, 0x00; j spiCS

spiCS:
    li t0, SPCS
    sb a0, 0(t0)
    ret

# ----------------------------
# SPI Send and Receive
# ----------------------------
spiSendGetData:
    li t1, SPSR
    lb t0, 0(t1)
    ori t0, t0, 0x80
    sb t0, 0(t1)

    li t0, SPDR
    sb a0, 0(t0)

wait_spi:
    li t1, SPSR
    lb t0, 0(t1)
    andi t0, t0, 0x80
    beqz t0, wait_spi

    li t0, SPDR
    lb a1, 0(t0)
    ret

# ----------------------------
# Flash: Read Status Register
# Return: a1 = status byte
# ----------------------------
spi_flash_read_status:
    call spiCSDown
    li a0, 0x05
    call spiSendGetData
    call spiSendGetData  # a1 = status
    call spiCSUp
    ret

# ----------------------------
# Flash: Wait Until Not Busy
# ----------------------------
spi_flash_wait_busy:
wait_busy:
    call spi_flash_read_status
    andi t0, a1, 0x01  # check BUSY bit
    bnez t0, wait_busy
    ret

# ----------------------------
# Flash: Write Enable
# ----------------------------
spi_flash_write_enable:
    call spiCSDown
    li a0, 0x06
    call spiSendGetData
    call spiCSUp
    ret

# ----------------------------
# Flash: Power Up (0xAB)
# ----------------------------
spi_flash_powerup:
    call spiCSDown
    li a0, 0xAB
    call spiSendGetData
    call spiCSUp
    ret

# ----------------------------
# Flash: Page Program
# Address in a2 (24-bit), writes 16 bytes of 0xFF
# ----------------------------
spi_flash_program_page:
    call spi_flash_write_enable
    call spiCSDown

    li a0, 0x02
    call spiSendGetData

    slli t0, a2, 8      # shift left 8 to align upper 24 bits
    srli t1, t0, 16     # addr[23:16]
    mv a0, t1
    call spiSendGetData
    srli t1, t0, 8      # addr[15:8]
    mv a0, t1
    call spiSendGetData
    mv a0, a2           # addr[7:0]
    call spiSendGetData

    # Send 16 bytes of 0xFF
    li t2, 16
    li a0, 0xFF
send_loop:
    call spiSendGetData
    addi t2, t2, -1
    bnez t2, send_loop

    call spiCSUp
    call spi_flash_wait_busy
    ret

# ----------------------------
# Flash: Read 4 bytes
# Input: address in a2
# Output: bytes printed to a1 each time (reuse)
# ----------------------------
spi_flash_read_4:
    call spiCSDown
    li a0, 0x03
    call spiSendGetData

    slli t0, a2, 8
    srli t1, t0, 16
    mv a0, t1
    call spiSendGetData
    srli t1, t0, 8
    mv a0, t1
    call spiSendGetData
    mv a0, a2
    call spiSendGetData

    call spiSendGetData
    call spiSendGetData
    call spiSendGetData
    call spiSendGetData

    call spiCSUp
    ret

# ----------------------------
# Write to 7-segment display
# Input: s1 (32-bit data)
# ----------------------------
write_seven_seg:
    li t1, SegDig_ADDR
    sw s1, 0(t1)
    ret

# ----------------------------
# MAIN
# ----------------------------
main:
    li t1, SegEn_ADDR
    li t2, 0x00
    sb t2, 0(t1)

    call spiInit
    call spi_flash_powerup

    # Write 16 bytes to addr 0x000000
    li a2, 0x000000
    call spi_flash_program_page

    # Read 4 bytes back from same address
    li a2, 0x000000
    call spi_flash_read_4

    # Show last read byte (a1) on 7Seg
    mv s1, a1
    call write_seven_seg

loop_forever:
    j loop_forever
