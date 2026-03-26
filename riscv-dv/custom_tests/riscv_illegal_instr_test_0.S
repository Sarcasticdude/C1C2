.include "user_define.h"
.globl _start
.section .text
.option norvc
_start:
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x28, h0_start
jalr x0, x28, 0
h0_start:
                  li x11, 0x40001105
                  csrw 0x301, x11
kernel_sp:
                  la x6, kernel_stack_end

trap_vec_init:
                  la x11, mtvec_handler
                  ori x11, x11, 0
                  csrw 0x305, x11 # MTVEC (direct mode)

mepc_setup:
                  la x11, init
                  csrw 0x341, x11

init_machine_mode:
                  li x11, 0x1800
                  csrw 0x300, x11 # MSTATUS
                  li x11, 0x0
                  csrw 0x304, x11 # MIE
                  mret
init:
                  li x0, 0x0
                  li x1, 0x12345678
                  li x2, 0x5
                  li x3, 0xABCDEF01
                  li x4, 0x87654321
                  li x5, 0xd
                  li x7, 0xfcb5276d
                  li x8, 0xe540fec1
                  li x9, 0x80000000
                  li x10, 0x35674aae
                  li x11, 0x0
                  li x12, 0xbe731627
                  li x13, 0x8
                  li x14, 0xf09210d1
                  li x15, 0xe
                  li x16, 0x80000000
                  li x17, 0x73ceec1c
                  li x18, 0x29223fdc
                  li x19, 0x80000000
                  li x20, 0x80000000
                  li x21, 0x9
                  li x22, 0x7
                  li x23, 0x7
                  li x24, 0xaca64d6f
                  li x25, 0x80000000
                  li x26, 0x8
                  li x27, 0x3e8819c6
                  li x28, 0xff7358be
                  li x29, 0x80000000
                  li x30, 0x0
                  la x31, user_stack_end

# ==============================================================================
# Main test: illegal instructions mixed with arithmetic
# ==============================================================================
main:
                  # Block 1: arithmetic then illegal instruction
                  add   x10, x1, x2
                  sub   x11, x3, x4
                  xor   x12, x5, x7
                  .word 0x0000006B      # illegal: opcode 1101011 (unassigned, 32-bit)
                  # After handler returns, continue
                  add   x13, x10, x11
                  sll   x14, x12, x2
                  or    x15, x13, x14
                  .word 0xFFFF002B      # illegal: opcode 0101011 (custom-1, 32-bit)
                  # Block 2: more arithmetic + illegal
                  and   x16, x10, x12
                  srl   x17, x15, x2
                  sra   x18, x11, x3
                  addi  x19, x10, 100
                  .word 0x0000004B      # illegal: opcode 1001011 (custom-2, 32-bit)
                  # Block 3: word operations + illegal
                  addw  x20, x1, x2
                  subw  x21, x3, x4
                  sllw  x22, x5, x2
                  .word 0x0000006B      # illegal: opcode 1101011 (unassigned, 32-bit)
                  # Block 4: multiply + illegal
                  mul   x23, x1, x2
                  mulh  x24, x3, x4
                  .word 0xFFFFFFFF      # illegal instruction
                  # Block 5: more mixed
                  add   x25, x23, x24
                  xori  x26, x25, 0x55
                  ori   x27, x26, 0xAA
                  andi  x28, x27, 0xFF
                  .word 0x0000006B      # illegal: opcode 1101011 (unassigned, 32-bit)
                  # Block 6: loads and stores + illegal
                  la    x10, data_start
                  sd    x1, 0(x10)
                  ld    x11, 0(x10)
                  sd    x3, 8(x10)
                  ld    x12, 8(x10)
                  .word 0xFFFFFFFF      # illegal instruction
                  # Block 7: final arithmetic to verify state
                  add   x13, x11, x12
                  sub   x14, x11, x12
                  xor   x15, x13, x14

                  # end test
                  ecall

# ==============================================================================
# Trap handlers (riscv-dv compatible format, 64-bit)
# ==============================================================================
.align 4
mtvec_handler:
                  j mmode_exception_handler
                  j mmode_intr_vector_1
                  j mmode_intr_vector_2
                  j mmode_intr_vector_3
                  j mmode_intr_vector_4
                  j mmode_intr_vector_5
                  j mmode_intr_vector_6
                  j mmode_intr_vector_7
                  j mmode_intr_vector_8
                  j mmode_intr_vector_9
                  j mmode_intr_vector_10
                  j mmode_intr_vector_11
                  j mmode_intr_vector_12
                  j mmode_intr_vector_13
                  j mmode_intr_vector_14
                  j mmode_intr_vector_15

mmode_exception_handler:
                  addi x6, x6, -8
                  sd  x31, (x6)
                  add x31, x6, zero
                  addi x31, x31, -256
                  sd  x1, 8(x31)
                  sd  x2, 16(x31)
                  sd  x3, 24(x31)
                  sd  x4, 32(x31)
                  sd  x5, 40(x31)
                  sd  x6, 48(x31)
                  sd  x7, 56(x31)
                  sd  x8, 64(x31)
                  sd  x9, 72(x31)
                  sd  x10, 80(x31)
                  sd  x11, 88(x31)
                  sd  x12, 96(x31)
                  sd  x13, 104(x31)
                  sd  x14, 112(x31)
                  sd  x15, 120(x31)
                  sd  x16, 128(x31)
                  sd  x17, 136(x31)
                  sd  x18, 144(x31)
                  sd  x19, 152(x31)
                  sd  x20, 160(x31)
                  sd  x21, 168(x31)
                  sd  x22, 176(x31)
                  sd  x23, 184(x31)
                  sd  x24, 192(x31)
                  sd  x25, 200(x31)
                  sd  x26, 208(x31)
                  sd  x27, 216(x31)
                  sd  x28, 224(x31)
                  sd  x29, 232(x31)
                  sd  x30, 240(x31)
                  sd  x31, 248(x31)
                  add x6, x31, zero
                  csrr x11, 0x341 # MEPC
                  csrr x11, 0x342 # MCAUSE
                  li x5, 0x3 # BREAKPOINT
                  beq x11, x5, ebreak_handler
                  li x5, 0x8 # ECALL_UMODE
                  beq x11, x5, ecall_handler
                  li x5, 0x9 # ECALL_SMODE
                  beq x11, x5, ecall_handler
                  li x5, 0xb # ECALL_MMODE
                  beq x11, x5, ecall_handler
                  li x5, 0x2 # ILLEGAL_INSTRUCTION
                  beq x11, x5, illegal_instr_handler
                  csrr x5, 0x343 # MTVAL
                  1: la x28, test_done
                  jalr x1, x28, 0

ecall_handler:
                  la x11, _start
                  sd x0, 0(x11)
                  sd x1, 8(x11)
                  sd x2, 16(x11)
                  sd x3, 24(x11)
                  sd x4, 32(x11)
                  sd x5, 40(x11)
                  sd x6, 48(x11)
                  sd x7, 56(x11)
                  sd x8, 64(x11)
                  sd x9, 72(x11)
                  sd x10, 80(x11)
                  sd x11, 88(x11)
                  sd x12, 96(x11)
                  sd x13, 104(x11)
                  sd x14, 112(x11)
                  sd x15, 120(x11)
                  sd x16, 128(x11)
                  sd x17, 136(x11)
                  sd x18, 144(x11)
                  sd x19, 152(x11)
                  sd x20, 160(x11)
                  sd x21, 168(x11)
                  sd x22, 176(x11)
                  sd x23, 184(x11)
                  sd x24, 192(x11)
                  sd x25, 200(x11)
                  sd x26, 208(x11)
                  sd x27, 216(x11)
                  sd x28, 224(x11)
                  sd x29, 232(x11)
                  sd x30, 240(x11)
                  sd x31, 248(x11)
                  la x28, write_tohost
                  jalr x0, x28, 0

ebreak_handler:
                  csrr  x11, 0x341
                  addi  x11, x11, 4
                  csrw  0x341, x11
                  add x31, x6, zero
                  ld  x1, 8(x31)
                  ld  x2, 16(x31)
                  ld  x3, 24(x31)
                  ld  x4, 32(x31)
                  ld  x5, 40(x31)
                  ld  x6, 48(x31)
                  ld  x7, 56(x31)
                  ld  x8, 64(x31)
                  ld  x9, 72(x31)
                  ld  x10, 80(x31)
                  ld  x11, 88(x31)
                  ld  x12, 96(x31)
                  ld  x13, 104(x31)
                  ld  x14, 112(x31)
                  ld  x15, 120(x31)
                  ld  x16, 128(x31)
                  ld  x17, 136(x31)
                  ld  x18, 144(x31)
                  ld  x19, 152(x31)
                  ld  x20, 160(x31)
                  ld  x21, 168(x31)
                  ld  x22, 176(x31)
                  ld  x23, 184(x31)
                  ld  x24, 192(x31)
                  ld  x25, 200(x31)
                  ld  x26, 208(x31)
                  ld  x27, 216(x31)
                  ld  x28, 224(x31)
                  ld  x29, 232(x31)
                  ld  x30, 240(x31)
                  ld  x31, 248(x31)
                  addi x31, x31, 256
                  add x6, x31, zero
                  ld  x31, (x6)
                  addi x6, x6, 8
                  mret

illegal_instr_handler:
                  csrr  x11, 0x341
                  addi  x11, x11, 4
                  csrw  0x341, x11
                  add x31, x6, zero
                  ld  x1, 8(x31)
                  ld  x2, 16(x31)
                  ld  x3, 24(x31)
                  ld  x4, 32(x31)
                  ld  x5, 40(x31)
                  ld  x6, 48(x31)
                  ld  x7, 56(x31)
                  ld  x8, 64(x31)
                  ld  x9, 72(x31)
                  ld  x10, 80(x31)
                  ld  x11, 88(x31)
                  ld  x12, 96(x31)
                  ld  x13, 104(x31)
                  ld  x14, 112(x31)
                  ld  x15, 120(x31)
                  ld  x16, 128(x31)
                  ld  x17, 136(x31)
                  ld  x18, 144(x31)
                  ld  x19, 152(x31)
                  ld  x20, 160(x31)
                  ld  x21, 168(x31)
                  ld  x22, 176(x31)
                  ld  x23, 184(x31)
                  ld  x24, 192(x31)
                  ld  x25, 200(x31)
                  ld  x26, 208(x31)
                  ld  x27, 216(x31)
                  ld  x28, 224(x31)
                  ld  x29, 232(x31)
                  ld  x30, 240(x31)
                  ld  x31, 248(x31)
                  addi x31, x31, 256
                  add x6, x31, zero
                  ld  x31, (x6)
                  addi x6, x6, 8
                  mret

# Interrupt stubs
mmode_intr_vector_1:  j mmode_intr_vector_1
mmode_intr_vector_2:  j mmode_intr_vector_2
mmode_intr_vector_3:  j mmode_intr_vector_3
mmode_intr_vector_4:  j mmode_intr_vector_4
mmode_intr_vector_5:  j mmode_intr_vector_5
mmode_intr_vector_6:  j mmode_intr_vector_6
mmode_intr_vector_7:  j mmode_intr_vector_7
mmode_intr_vector_8:  j mmode_intr_vector_8
mmode_intr_vector_9:  j mmode_intr_vector_9
mmode_intr_vector_10: j mmode_intr_vector_10
mmode_intr_vector_11: j mmode_intr_vector_11
mmode_intr_vector_12: j mmode_intr_vector_12
mmode_intr_vector_13: j mmode_intr_vector_13
mmode_intr_vector_14: j mmode_intr_vector_14
mmode_intr_vector_15: j mmode_intr_vector_15

test_done:
                  li gp, 1
                  ecall

write_tohost:
                  la x11, tohost
                  li x10, 1
                  sd x10, 0(x11)
                  j write_tohost

.section .data
.align 6; .global tohost;   tohost:   .dword 0;
.align 6; .global fromhost; fromhost: .dword 0;
.align 4
data_start:       .dword 0, 0, 0, 0, 0, 0, 0, 0

.align 4
kernel_stack_start:
                  .rept 400
                  .8byte 0x0
                  .endr
kernel_stack_end:
                  .8byte 0x0
user_stack_start:
                  .rept 400
                  .8byte 0x0
                  .endr
user_stack_end:
                  .8byte 0x0
