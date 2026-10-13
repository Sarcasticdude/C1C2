# Directed: a store immediately followed by a load from the same address, in every 16/32-bit
# combination, issued back to back (the decoupled front end delivers one instruction per cycle; the
# original 2-cycle fetch never did). Counters are enabled so the PMU cycle dump can trace it.
# Pass: lock-step against Spike (verif/lockstep.sh).
  .section .text.init, "ax"; .globl _start
_start:
  .option norvc
  la   t0, trap; csrw mtvec, t0
  csrwi mcountinhibit, 1          # freeze, then release: arms the PMU cycle dump (data_path.sv)
  csrw mcountinhibit, zero
  la   a1, data
  li   a0, 0x1122334455667788
  li   s1, 8
  .option rvc
1:
  c.sd a0, 0(a1)
  c.ld a2, 0(a1)
  .option push; .option norvc
  sd   a0, 8(a1)
  ld   a3, 8(a1)
  .option pop
  c.sw a0, 16(a1)
  .option push; .option norvc; lw a4, 16(a1); .option pop
  .option push; .option norvc; sw a0, 24(a1); .option pop
  c.lw a5, 24(a1)
  c.addi a0, 1
  c.addi s1, -1
  c.bnez s1, 1b
  .option norvc
  ecall
2: j 2b
  .balign 4
trap: li t1, 1; la t2, tohost; sd t1, 0(t2)
3: j 3b
  .data
  .balign 64
data: .skip 64
  .section .tohost, "aw", @progbits
  .balign 64; .globl tohost; tohost: .dword 0; .globl fromhost; fromhost: .dword 0
