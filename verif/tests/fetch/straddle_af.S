# Directed (DEFECT_LOG F7): a 32-bit instruction whose first half is the last halfword of DRAM
# (0x87FF_FFFE) and whose second half (0x8800_0000) is outside every executable region. The fetch of
# the second half raises an instruction access fault. Privileged spec: mepc = the instruction start;
# a nonzero mtval must be the address of the portion that faulted (0x8800_0000). The handler reads
# mcause/mepc/mtval into a0/a1/a2, so lock-step against Spike compares them.
  .section .text.init, "ax"; .globl _start
_start:
  .option norvc
  la   t0, trap; csrw mtvec, t0
  li   t1, 0x87FFFFFE
  li   t2, 0x0013                 # low half of a 32-bit instruction (bits 1:0 = 11)
  sh   t2, 0(t1)
  fence.i
  jalr x0, 0(t1)                  # execute it: second half is fetched from 0x8800_0000
1: j 1b
  .balign 4
trap:
  csrr a0, mcause
  csrr a1, mepc
  csrr a2, mtval
  la   t0, done; csrw mtvec, t0   # end the test the way the harness expects: an ecall
  ecall
  .balign 4
done: li t1, 1; la t2, tohost; sd t1, 0(t2)
3: j 3b
  .section .tohost, "aw", @progbits
  .balign 64; .globl tohost; tohost: .dword 0; .globl fromhost; fromhost: .dword 0
