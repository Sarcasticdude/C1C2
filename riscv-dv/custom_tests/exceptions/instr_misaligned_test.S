# Exception test: Instruction address misaligned (mcause = 0)
# Triggers a jalr to a non-4-byte-aligned address (RVC disabled).
# Handler verifies mcause=0, skips to correct next PC, mrets.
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
    # Save the "resume after misaligned jump" address in s2
    la   s2, after_jmp1

    # Test 1: jump to address +2 (2-byte aligned but not 4-byte)
    la   t0, target_misaligned_1
    jalr x0, t0, 0         # TRAP: instr misaligned (cause 0)
    # Handler will set mepc = s2 (after_jmp1) and mret

after_jmp1:
    li   t3, 1             # canary: we returned correctly

    # Test 2: jump using offset to land on +2
    la   s2, after_jmp2
    la   t0, aligned_label
    jalr x0, t0, 2         # TRAP: instr misaligned (cause 0)

after_jmp2:
    li   t4, 2             # canary

    # Done
    ecall

# A target address that is 4-byte aligned; used with +2 offset
.align 2
aligned_label:
    nop

# A label at +2 offset from a 4-byte boundary (achieved via .byte padding)
.align 2
.byte 0, 0
target_misaligned_1:       # This lands at 4N+2 — not 4-byte aligned

.align 4
mtvec_handler:
    csrr s0, mcause
    li   s1, 0
    beq  s0, s1, instr_misalign_handler
    li   s1, 11
    beq  s0, s1, ecall_handler
    j    halt

instr_misalign_handler:
    # s2 holds the correct resume address set by main before each jalr
    csrw mepc, s2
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
