# Exception test: Load access fault (mcause = 5)
# Attempts to load from an unmapped physical address (0x40000000).
# PMA checker should fire PMALoadAccessFaultM -> mcause=5.
# Handler verifies mcause=5, skips instruction, mrets.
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
    # Test 1: load word from unmapped address 0x40000000
    li   t0, 0x40000000
    lw   t1, 0(t0)         # TRAP: load access fault (cause 5)
    li   t2, 1             # canary: returned from handler

    # Test 2: load doubleword from another unmapped address
    li   t0, 0x50000000
    ld   t3, 0(t0)         # TRAP: load access fault (cause 5)
    li   t4, 2

    # Test 3: load byte from unmapped
    li   t0, 0x60000000
    lb   t5, 0(t0)         # TRAP: load access fault (cause 5)
    li   t6, 3

    ecall

.align 4
mtvec_handler:
    csrr s0, mcause
    li   s1, 5
    beq  s0, s1, load_access_fault_handler
    li   s1, 11
    beq  s0, s1, ecall_handler
    # Unexpected cause — store mcause to fault_log and halt
    la   s1, fault_log
    sd   s0, 0(s1)
    j    halt

load_access_fault_handler:
    # Skip the faulting load instruction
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
tohost:    .dword 0
fromhost:  .dword 0
.align 3
fault_log: .dword 0
