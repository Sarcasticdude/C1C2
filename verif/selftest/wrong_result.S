# negative control: ends with the riscv-tests FAIL convention (gp != 1) -> must be FAIL
  .section .text.init; .globl _start
_start: la t0, trap; csrw mtvec, t0; li gp, 3; li a7, 93; ecall
1:      j 1b
trap:   j trap
