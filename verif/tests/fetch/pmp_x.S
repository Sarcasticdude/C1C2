# PMP execute-deny on fetch with the real I-MMU (final review, Opus 5c), in Spike lock-step.
# Region R = [0x80004000, 0x80005000): locked NAPOT entry, R|W, no X (applies in M-mode because of L).
# Case 1: jump into R. Case 2: jump to a 32-bit instruction at 0x80003FFE whose upper half is in R
# (mtval = 0x80004000, F7). Case 3: run sequentially (RVC + 32-bit) into the same straddle.
# The handler reads mcause/mepc/mtval into registers (compared by the lock-step) and resumes at s1.
  .section .text.init, "ax"
  .globl _start
  .option norvc
_start:
  la   t0, trap; csrw mtvec, t0
  li   t0, (0x80004000 >> 2) | 0x1FF; csrw pmpaddr0, t0
  li   t0, 0x9B; csrw pmpcfg0, t0          # L | NAPOT | W | R
  la   s1, c1; li t1, 0x80004100; jalr x0, 0(t1)
c1:
  la   s1, c2; li t1, 0x80003FFE; jalr x0, 0(t1)
c2:
  la   s1, c3; li t1, 0x80003FF0; jalr x0, 0(t1)
c3:
  la   t0, done; csrw mtvec, t0            # end the test the way the harness expects: an ecall
  ecall
  .balign 4
trap:
  csrr a0, mcause; csrr a1, mepc; csrr a2, mtval
  jalr x0, 0(s1)
  .balign 4
done: li t1, 1; la t2, tohost; sd t1, 0(t2)
1: j 1b
  .org 0x3FF0
  addi x0, x0, 0; addi x0, x0, 0; addi x0, x0, 0
  .half 0x0001                              # c.nop at 0x80003FFC
  .half 0x0013                              # addi x0,x0,0 at 0x80003FFE, upper half in R
  .half 0x0000
  .org 0x4100
  addi x0, x0, 0
  .org 0x5000
  .section .tohost, "aw", @progbits
  .balign 64; .globl tohost; tohost: .dword 0; .globl fromhost; fromhost: .dword 0
