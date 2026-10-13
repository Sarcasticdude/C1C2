# Debug halt/resume while long-latency instructions are in flight (final fetch review, Opus item 2).
# Divides, multiplies and memory ops with younger independent ALU ops that complete while the divide
# runs. Without halts this is an ordinary directed test; under verif/debug/tb_halt_top.sv (random
# halt/resume) the Spike lock-step shows whether any instruction is lost or duplicated across a halt.
  .section .text.init
  .option norvc
  .globl _start
_start:
  li   s0, 1500          # iterations
  li   s1, 0x12345
  li   s2, 7
  la   s3, buf
  li   s4, 0; li s5, 0; li s6, 0; li s7, 0; li a0, 0; li a1, 0; li a2, 0
loop:
  div  t0, s1, s2        # long latency
  addi a0, a0, 1         # younger, independent: complete while the divide runs
  addi a1, a1, 3
  xori a2, a2, 0x55
  addi t1, t0, 3         # dependent on the divide
  add  s4, s4, t1
  rem  t2, s1, s2
  xor  s5, s5, t2
  mul  t3, s1, s2
  add  s6, s6, t3
  sd   s4, 0(s3)
  ld   t4, 0(s3)
  add  s7, s7, t4
  addi s1, s1, 977
  andi s2, s2, 63
  addi s2, s2, 3
  addi s0, s0, -1
  bnez s0, loop
  la   t0, done; csrw mtvec, t0   # end the test the way the harness expects: an ecall
  ecall
  .balign 4
done: li t1, 1; la t2, tohost; sd t1, 0(t2)
1: j 1b
  .data
  .balign 8
buf: .dword 0
  .section .tohost, "aw", @progbits
  .balign 64; .globl tohost; tohost: .dword 0; .globl fromhost; fromhost: .dword 0
