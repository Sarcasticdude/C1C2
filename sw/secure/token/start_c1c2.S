/* C1C2 secure core start-up: upstream/platform/csplite/start_s.S plus the NMI vector.
 *   .boot (S boot ROM @0x0): jump to IMEM.
 *   _start: stack, trap vector, zero .bss, paint the stack (high-water mark
 *           for the KAT reports), call main.
 *   trap: any trap is fatal here (no interrupts are enabled). The cause is
 *         written to the result block (words 60..63) and, when the UART is
 *         up, printed by cx_fatal_trap(); then the core parks. */
    .section .boot, "ax", @progbits
    .globl _boot
_boot:
    la   t0, _start
    jr   t0

/* C1 v2 NMI vector (core parameter NMI_VEC = 0x100). The C1C2 secure zone ties
 * the NMI off; if one ever comes it is treated like any other trap. */
    .org 0x100
_nmi_vec:
    la   t0, cx_trap_entry
    jr   t0

    .section .cx_entry, "ax", @progbits      /* not a .text.* name: no C function can collide */
    .globl _start
_start:
    la   sp, _stack_top
    la   t0, cx_trap_entry
    csrw mtvec, t0
    /* initialised data: copy from its load address when that differs (the
     * app image carries it in IMEM so one signed segment holds everything) */
    la   t0, __data_lma
    la   t1, __data_vma
    la   t2, __data_vend
    beq  t0, t1, 7f
6:  bgeu t1, t2, 7f
    lw   t3, 0(t0)
    sw   t3, 0(t1)
    addi t0, t0, 4
    addi t1, t1, 4
    j    6b
7:  la   t0, __bss_start
    la   t1, __bss_end
1:  bgeu t0, t1, 2f
    sw   zero, 0(t0)
    addi t0, t0, 4
    j    1b
2:  li   t2, 0x5AFE5AFE         /* stack paint */
3:  bgeu t0, sp, 4f
    sw   t2, 0(t0)
    addi t0, t0, 4
    j    3b
4:  call main
5:  j    5b

    .text
    .balign 4
    .globl cx_trap_entry
cx_trap_entry:
    la   t0, __result_block
    csrr t1, mcause
    sw   t1, 240(t0)
    csrr t1, mepc
    sw   t1, 244(t0)
    csrr t1, mtval
    sw   t1, 248(t0)
    li   t1, 0x0BAD0BAD
    sw   t1, 0(t0)              /* verdict = FAIL for the bench */
    la   sp, _stack_top
    call cx_fatal_trap          /* weak; prints if the platform can */
6:  j    6b
