# C1C2 directed tests on the application core: M-mode, satp = Bare, C code.
# Result as for the other directed tests: ecall with a0 = 0x600D600D and
# s4 (x20) = number of failed checks.
    .section .text.init
    .globl _start
_start:
    la   sp, __stack_top
    la   t0, trap
    csrw mtvec, t0
    la   t0, __bss_start
    la   t1, __bss_end
1:  bgeu t0, t1, 2f
    sd   zero, 0(t0)
    addi t0, t0, 8
    j    1b
2:  call main
    mv   s4, a0
    la   t0, failmap
    ld   s5, 0(t0)
    li   a0, 0x600D600D
    beqz s4, 3f
    li   a0, 0xBAD
3:  ecall
4:  j    4b

# any trap is a failure: report it with s4 = 0x1000 + mcause
    .balign 4
trap:
    csrr s4, mcause
    addi s4, s4, 0x7FF
    addi s4, s4, 0x7FF
    addi s4, s4, 2
    li   a0, 0xBAD
    ecall
5:  j    5b
