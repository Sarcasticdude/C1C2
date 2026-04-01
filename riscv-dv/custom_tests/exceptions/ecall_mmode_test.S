# Exception test: Environment call from M-mode (mcause = 11)
# Verifies ecall from M-mode generates mcause=11, handler runs, simulation ends cleanly.
.globl _start
.section .text
.option norvc

_start:
    csrr t0, mhartid
    li   t1, 0
    bne  t0, t1, halt

    la   t0, mtvec_handler
    csrw mtvec, t0

    li   t0, 0x1800
    csrw mstatus, t0
    csrw mie, zero

    la   t0, main
    csrw mepc, t0
    mret

main:
    # Do some arithmetic to verify core is functional
    li   a0, 100
    li   a1, 200
    add  a2, a0, a1        # a2 = 300
    li   a3, 50
    sub  a4, a2, a3        # a4 = 250

    # First ecall - should trap to handler (mcause=11)
    # Handler will skip and return (for first call)
    ecall                  # TRAP: mcause=11

    # After return from first ecall, do more work
    addi a5, a4, 1         # a5 = 251

    # Second ecall - terminates simulation
    ecall                  # TRAP: mcause=11

.align 4
mtvec_handler:
    csrr s0, mcause
    li   s1, 11
    beq  s0, s1, ecall_handler
    j    halt

ecall_handler:
    # Count ecalls using a memory counter
    la   s0, ecall_count
    lw   s1, 0(s0)
    addi s1, s1, 1
    sw   s1, 0(s0)

    # If this is the 2nd ecall, terminate
    li   s2, 2
    beq  s1, s2, terminate

    # First ecall: skip instruction and return
    csrr s0, mepc
    addi s0, s0, 4
    csrw mepc, s0
    mret

terminate:
    la   s0, tohost
    li   s1, 1
    sd   s1, 0(s0)
    j    halt

halt:
    j    halt

.section .data
.align 6
tohost:      .dword 0
fromhost:    .dword 0
.align 2
ecall_count: .word 0
