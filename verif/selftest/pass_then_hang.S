# negative control: sets the riscv-tests pass registers, then never reaches an ecall -> must be TIMEOUT
  .section .text.init; .globl _start
_start: li gp, 1; li a7, 93
1:      j 1b
