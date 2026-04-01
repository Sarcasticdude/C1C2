# Exception test: Store/AMO address misaligned (mcause = 6)
# Triggers unaligned sw/sd stores. Handler verifies mcause=6, skips instruction, mrets.
# Ends with ecall (mcause=11) to terminate simulation.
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
    la   t0, data_buf

    # Test 1: unaligned sw (offset +1)
    addi t1, t0, 1
    sw   t2, 0(t1)           # TRAP: store misaligned (cause 6)
    li   t3, 1

    # Test 2: unaligned sw (offset +2)
    addi t1, t0, 2
    sw   t4, 0(t1)           # TRAP: store misaligned (cause 6)
    li   t5, 2

    # Test 3: unaligned sd (offset +4, 4-byte aligned but sd needs 8)
    addi t1, t0, 4
    sd   t6, 0(t1)           # TRAP: store misaligned (cause 6)
    li   a0, 3

    # Test 4: unaligned sh (offset +1)
    addi t1, t0, 1
    sh   a1, 0(t1)           # TRAP: store misaligned (cause 6)
    li   a2, 4

    ecall

.align 4
mtvec_handler:
    csrr s0, mcause
    li   s1, 6
    beq  s0, s1, store_misaligned_handler
    li   s1, 11
    beq  s0, s1, ecall_handler
    j    halt

store_misaligned_handler:
    csrr s0, mepc
    addi s0, s0, 4
    csrw mepc, s0
    mret

ecall_handler:
    la   s0, tohost
    li   s1, 1
    sd   s1, 0(s0)
    j    halt

halt:
    j    halt

.section .data
.align 6
tohost:   .dword 0
fromhost: .dword 0
.align 3
data_buf: .dword 0, 0, 0, 0
