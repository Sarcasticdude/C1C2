/* Boot-ROM stub (placed at 0x0) and firmware entry for the C1 core. */
    .section .boot, "ax", @progbits
    .globl _boot
_boot:
    la   sp, __stack_top
    la   t0, _start
    jr   t0

/* C1 v2 NMI vector (core parameter NMI_VEC = 0x100): to nmi_entry, t0 is
 * saved in mnscratch. Unused by the C1 core. */
    .org 0x100
_nmi_vec:
    csrw 0x740, t0
    la   t0, nmi_entry
    jr   t0

    .section .text.start, "ax", @progbits
    .globl _start
_start:
    la   sp, __stack_top
    la   t0, trap_entry
    csrw mtvec, t0
    la   t0, __bss_start
    la   t1, __bss_end
1:  bgeu t0, t1, 2f
    sw   zero, 0(t0)
    addi t0, t0, 4
    j    1b
2:  call main
3:  j    3b

/* Synchronous-exception handler for directed tests: records mcause/mtval,
 * counts the trap and skips the 4-byte faulting instruction. */
    .text
    .balign 4
    .globl trap_entry
trap_entry:
    addi sp, sp, -16
    sw   t0, 0(sp)
    sw   t1, 4(sp)
    csrr t0, mcause
    la   t1, trap_mcause
    sw   t0, 0(t1)
    csrr t0, mtval
    la   t1, trap_mtval
    sw   t0, 0(t1)
    la   t1, trap_count
    lw   t0, 0(t1)
    addi t0, t0, 1
    sw   t0, 0(t1)
    csrr t0, mepc
    addi t0, t0, 4
    csrw mepc, t0
    lw   t0, 0(sp)
    lw   t1, 4(sp)
    addi sp, sp, 16
    mret

/* default NMI handler: tests that expect an NMI provide their own */
    .weak nmi_entry
nmi_entry:
    j    nmi_entry

    .bss
    .balign 4
    .globl trap_mcause, trap_mtval, trap_count
trap_mcause: .word 0
trap_mtval:  .word 0
trap_count:  .word 0
