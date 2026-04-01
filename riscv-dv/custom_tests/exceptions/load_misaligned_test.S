# Exception test: Load address misaligned (mcause = 4)
# Triggers unaligned lw/ld loads. Handler verifies mcause=4, skips instruction, mrets.
# Ends with ecall (mcause=11) to terminate simulation.
.globl _start
.section .text
.option norvc

_start:
    # Hart 0 only
    csrr t0, mhartid
    li   t1, 0
    bne  t0, t1, halt

    # Setup mtvec (direct mode, cause 4 handler)
    la   t0, mtvec_handler
    csrw mtvec, t0

    # mstatus: MPP=11 (M-mode), MPIE=0
    li   t0, 0x1800
    csrw mstatus, t0

    # Disable interrupts
    csrw mie, zero

    # mepc -> main
    la   t0, main
    csrw mepc, t0
    mret

main:
    la   t0, data_buf        # t0 = 8-byte-aligned data buf

    # Test 1: unaligned lw (offset +1 from aligned base)
    addi t1, t0, 1
    lw   t2, 0(t1)           # TRAP: load misaligned (cause 4)
    # Handler mrets here: continue with t3 = "pass" canary
    li   t3, 1

    # Test 2: unaligned lw (offset +2)
    addi t1, t0, 2
    lw   t4, 0(t1)           # TRAP: load misaligned (cause 4)
    li   t5, 2

    # Test 3: unaligned ld (offset +4, only 4-byte aligned but ld needs 8)
    addi t1, t0, 4
    ld   t6, 0(t1)           # TRAP: load misaligned (cause 4)
    li   a0, 3

    # Test 4: unaligned lh (offset +1)
    addi t1, t0, 1
    lh   a1, 0(t1)           # TRAP: load misaligned (cause 4)
    li   a2, 4

    # Done: terminate via ecall (mcause=11)
    ecall

# -----------------------------------------------------------------------
# Trap vector (direct mode)
# -----------------------------------------------------------------------
.align 4
mtvec_handler:
    csrr s0, mcause
    # Check for load misaligned (cause 4)
    li   s1, 4
    beq  s0, s1, load_misaligned_handler
    # Check for ecall from M-mode (cause 11) — terminate
    li   s1, 11
    beq  s0, s1, ecall_handler
    # Unexpected exception — halt
    j    halt

load_misaligned_handler:
    # Skip the faulting instruction (all 32-bit, so +4)
    csrr s0, mepc
    addi s0, s0, 4
    csrw mepc, s0
    mret

ecall_handler:
    # Write 1 to tohost to signal simulation end
    la   s0, tohost
    li   s1, 1
    sd   s1, 0(s0)
    j    halt

halt:
    j    halt

# -----------------------------------------------------------------------
# Data
# -----------------------------------------------------------------------
.section .data
.align 6
tohost:   .dword 0
fromhost: .dword 0
.align 3
data_buf: .dword 0xDEADBEEFCAFEBABE, 0x0102030405060708
