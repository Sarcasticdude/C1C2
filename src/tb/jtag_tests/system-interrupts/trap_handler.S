# trap_handler.S — Full Trap + Interrupt Handler for SoC Verification

.section .text
.globl trap_handler
.globl timer_interrupt_handler
.globl external_interrupt_handler
.globl ecall_handler
.globl restore_context
.global plic_init
.globl setup_gpio_interrupts

# PLIC base (assumed based on common implementations)
#define PLIC_BASE 0x21000000
#define PLIC_ENABLE_BASE (PLIC_BASE + 0x2000)
#define PLIC_PRIORITY_BASE PLIC_BASE
#define PLIC_THRESHOLD (PLIC_BASE + 0x200000)
#define PLIC_CLAIM_COMPLETE (PLIC_BASE + 0x200004)

# mtimecmp
.set MTIMECMP_LO, 0x20000c00
.set MTIMECMP_HI, 0x20000c04
.set MTIME_INCREMENT, 5000  # 10ms if 50MHz clock

# GPIO LED base (assumed)
.set GPIO_BASE, 0x20000100

.align 2
plic_init:

    # Enable sources 1 to 7 in priority order
    li t0, PLIC_PRIORITY_BASE

    # Priority: 7 = UART2, 6 = UART1, ... 1 = PTC
    li t1, 7
    sw t1, 28(t0)   # irq 7 (UART2)
    li t1, 6
    sw t1, 24(t0)   # irq 6 (UART1)
    li t1, 5
    sw t1, 20(t0)   # irq 5 (SPI_FLASH)
    li t1, 4
    sw t1, 16(t0)   # irq 4 (SPI2)
    li t1, 3
    sw t1, 12(t0)   # irq 3 (GPIO)
    li t1, 2
    sw t1, 8(t0)    # irq 2 (I2C)
    li t1, 1
    sw t1, 4(t0)    # irq 1 (PTC)

    # Enable all 7 interrupts for hart 0
    li t0, PLIC_ENABLE_BASE
    li t1, 0x08       # 0b11111110 — enables IRQ 1 to 7 (bit positions)
    sw t1, 0(t0)

    # Set threshold to 0 (allow all priority levels)
    li t0, PLIC_THRESHOLD
    sw x0, 0(t0)
    ret

.align 2
setup_gpio_interrupts:
    li t0, GPIO_BASE
    li t1, -2
    sw t1, 16(t0) # enable interrupt for all the pins, other than last pin
    ret    

.align 2
restore_context:
    lw x1,   0(sp)
    lw x2,   4(sp)
    lw x3,   8(sp)
    lw x4,  12(sp)
    lw x5,  16(sp)
    lw x6,  20(sp)
    lw x7,  24(sp)
    lw x8,  28(sp)
    lw x9,  32(sp)
    lw x10, 36(sp)
    lw x11, 40(sp)
    lw x12, 44(sp)
    lw x13, 48(sp)
    lw x14, 52(sp)
    lw x15, 56(sp)
    lw x16, 60(sp)
    lw x17, 64(sp)
    lw x18, 68(sp)
    lw x19, 72(sp)
    lw x20, 76(sp)
    lw x21, 80(sp)
    lw x22, 84(sp)
    lw x23, 88(sp)
    lw x24, 92(sp)
    lw x25, 96(sp)
    lw x26, 100(sp)
    lw x27, 104(sp)
    lw x28, 108(sp)
    lw x29, 112(sp)
    lw x30, 116(sp)
    lw x31, 120(sp)
    addi sp, sp, 124
    mret

.align 2
trap_handler:
    # Save context
    addi sp, sp, -124
    sw x2,   4(sp)
    sw x1,   0(sp)
    sw x3,   8(sp)
    sw x4,  12(sp)
    sw x5,  16(sp)
    sw x6,  20(sp)
    sw x7,  24(sp)
    sw x8,  28(sp)
    sw x9,  32(sp)
    sw x10, 36(sp)
    sw x11, 40(sp)
    sw x12, 44(sp)
    sw x13, 48(sp)
    sw x14, 52(sp)
    sw x15, 56(sp)
    sw x16, 60(sp)
    sw x17, 64(sp)
    sw x18, 68(sp)
    sw x19, 72(sp)
    sw x20, 76(sp)
    sw x21, 80(sp)
    sw x22, 84(sp)
    sw x23, 88(sp)
    sw x24, 92(sp)
    sw x25, 96(sp)
    sw x26, 100(sp)
    sw x27, 104(sp)
    sw x28, 108(sp)
    sw x29, 112(sp)
    sw x30, 116(sp)
    sw x31, 120(sp)

    # Read mcause
    csrr a0, mcause
    blt a0, x0, handle_interrupt

    # Not an interrupt (exception)
    li t1, 11
    beq a0, t0, ecall_handler
    j restore_context


handle_interrupt:
    # a0 already holds mcause
    slli a0, a0, 1
    srli a0, a0, 1
    li t1, 7          # Machine timer interrupt
    beq a0, t1, timer_interrupt_handler

    li t1, 11         # Machine external interrupt
    beq a0, t1, external_interrupt_handler

    j restore_context

# ecall handler — increment mepc and return
ecall_handler:
    csrr t0, mepc
    addi t0, t0, 4
    csrw mepc, t0
    j restore_context

# timer interrupt handler — increment mtimecmp
# used for periodic interrupt-based delay or scheduling
# (this example simply schedules the next interrupt)
timer_interrupt_handler:
    li t0, MTIMECMP_LO         # t0 = mtimelo address
    lw t1, 0(t0)               # t1 = mtimelo current value
    li t2, MTIME_INCREMENT     # t2 = increment
    add t3, t1, t2             # t3 = t1 + increment

    sw t3, 0(t0)               # update mtimelo

    # Check if overflow occurred: if t3 < t1, then overflow
    bltu t3, t1, inc_mtimehi
    j shift_leds

inc_mtimehi:
    li t0, MTIMECMP_HI
    lw t1, 0(t0)
    addi t1, t1, 1
    sw t1, 0(t0)

shift_leds:
    # shift leds 
    li t0, GPIO_BASE
    lw a0, 4(t0)
    slli a0, a0, 1
    beqz a0, load_minus_one
    sw a0, 4(t0)
    j restore_context
load_minus_one:
    li a0, -1
    sw a0, 4(t0)
    j restore_context


# --- External interrupt handler to be called from trap ---
.globl external_interrupt_handler
external_interrupt_handler:
    li t0, PLIC_CLAIM_COMPLETE
    lw t1, 0(t0)         # Read claimed interrupt ID

    li t2, 3             # Assume GPIO is ID 3
    bne t1, t2, plic_halt_forever

    # Blink LEDs for GPIO interrupt
    li t3, 0xAA
    li a0, GPIO_BASE
    sw t3, 0(a0)
    li t5, 1000      # Delay
add_more_delay:
    addi t5, t5, -1
    bnez t5, add_more_delay

    li t3, 0x00
    sw t3, 0(a0)
    li t5, 1000      # Delay
add_more_delay2:
    addi t5, t5, -1
    bnez t5, add_more_delay2

    # Complete the interrupt
    li t0, PLIC_CLAIM_COMPLETE
    sw t1, 0(a0)
    ret

plic_halt_forever:
3:
    j 3b