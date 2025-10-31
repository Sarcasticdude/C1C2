.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x11, h0_start
jalr x0, x11, 0
h0_start:
                  li x10, 0x8000000000001105
                  csrw 0x301, x10
kernel_sp:        
                  la x7, kernel_stack_end

trap_vec_init:    
                  la x10, mtvec_handler
                  ori x10, x10, 1
                  csrw 0x305, x10 # MTVEC

mepc_setup:       
                  la x10, init
                  csrw 0x341, x10

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x10, 0x1800
                  csrw 0x300, x10 # MSTATUS
                  li x10, 0x0
                  csrw 0x304, x10 # MIE
                  mret
init:             
                  li x0, 0xcdddfa4e
                  li x1, 0xfcd3001c
                  li x2, 0xf794ca88
                  li x3, 0x80000000
                  li x4, 0x4
                  li x5, 0x80000000
                  li x6, 0x0
                  li x8, 0xfc9ed0a6
                  li x9, 0xf190506c
                  li x10, 0x80000000
                  li x11, 0x80000000
                  li x12, 0x80000000
                  li x13, 0x80000000
                  li x14, 0x0
                  li x15, 0x4
                  li x16, 0x0
                  li x17, 0xfc00cf40
                  li x18, 0xf66f7156
                  li x19, 0x80000000
                  li x20, 0x80000000
                  li x21, 0x4a0438a4
                  li x22, 0xfaf299df
                  li x23, 0xb
                  li x24, 0xa3249564
                  li x25, 0x0
                  li x26, 0x80000000
                  li x27, 0x80000000
                  li x28, 0x4
                  li x29, 0x7877a6f0
                  li x30, 0x19e55103
                  la x31, user_stack_end
main:           

# --- Test 1: Positive * Positive ---
    # Load 5 into t0
    li t0, 5
    # Load 6 into t1
    li t1, 6
    # Multiply: t2 = 5 * 6 = 30
    mul t2, t0, t1

    # --- Test 2: Negative * Positive ---
    # Load -5 into t0
    li t0, -5
    # Load 6 into t1 (already 6, but good practice to be explicit)
    li t1, 6
    # Multiply: t3 = -5 * 6 = -30
    mul t3, t0, t1

    # --- Test 3: Negative * Negative ---
    # Load -5 into t0
    li t0, -5
    # Load -6 into t1
    li t1, -6
    # Multiply: t4 = -5 * -6 = 30
    mul t4, t0, t1

    # --- Test 4: Value * Zero ---
    # Load 123 into t0
    li t0, 123
    # Load 0 into t1
    li t1, 0
    # Multiply: t5 = 123 * 0 = 0
    mul t5, t0, t1

    # --- Test 5: Large-ish numbers (still fits in 64 bits) ---
    # Load 40000 into t0
    li t0, 40000
    # Load 50000 into t1
    li t1, 50000
    # Multiply: t2 = 40000 * 50000 = 2,000,000,000
    mul t2, t0, t1

test_done:        
                  li gp, 1
                  ecall
write_tohost:     
                  sw gp, tohost, t5

_exit:            
                  j write_tohost

instr_end:        
                  nop

.section .data
.align 6; .global tohost; tohost: .dword 0;
.align 6; .global fromhost; fromhost: .dword 0;
.section .user_stack,"aw",@progbits;
.align 2
user_stack_start:
.rept 999
.8byte 0x0
.endr
user_stack_end:
.8byte 0x0
.align 2
kernel_instr_start:
.text
mmode_intr_vector_1:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_2:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_3:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_4:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_5:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_6:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_7:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_8:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_9:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_10:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_11:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_12:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_13:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_14:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_15:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

.align           5
mtvec_handler:    
                  .option norvc;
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
                  .option rvc;

mmode_exception_handler:
                  addi x7, x7, -4
                  sd  x31, (x7)
                  add x31, x7, zero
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
                  add x7, x31, zero
                  csrr x10, 0x341 # MEPC
                  csrr x10, 0x342 # MCAUSE
                  li x22, 0x3 # BREAKPOINT
                  beq x10, x22, ebreak_handler
                  li x22, 0x8 # ECALL_UMODE
                  beq x10, x22, ecall_handler
                  li x22, 0x9 # ECALL_SMODE
                  beq x10, x22, ecall_handler
                  li x22, 0xb # ECALL_MMODE
                  beq x10, x22, ecall_handler
                  li x22, 0x1
                  beq x10, x22, instr_fault_handler
                  li x22, 0x5
                  beq x10, x22, load_fault_handler
                  li x22, 0x7
                  beq x10, x22, store_fault_handler
                  li x22, 0xc
                  beq x10, x22, pt_fault_handler
                  li x22, 0xd
                  beq x10, x22, pt_fault_handler
                  li x22, 0xf
                  beq x10, x22, pt_fault_handler
                  li x22, 0x2 # ILLEGAL_INSTRUCTION
                  beq x10, x22, illegal_instr_handler
                  csrr x22, 0x343 # MTVAL
                  1: la x11, test_done
                  jalr x1, x11, 0

ecall_handler:    
                  la x10, _start
                  sd x0, 0(x10)
                  sd x1, 8(x10)
                  sd x2, 16(x10)
                  sd x3, 24(x10)
                  sd x4, 32(x10)
                  sd x5, 40(x10)
                  sd x6, 48(x10)
                  sd x7, 56(x10)
                  sd x8, 64(x10)
                  sd x9, 72(x10)
                  sd x10, 80(x10)
                  sd x11, 88(x10)
                  sd x12, 96(x10)
                  sd x13, 104(x10)
                  sd x14, 112(x10)
                  sd x15, 120(x10)
                  sd x16, 128(x10)
                  sd x17, 136(x10)
                  sd x18, 144(x10)
                  sd x19, 152(x10)
                  sd x20, 160(x10)
                  sd x21, 168(x10)
                  sd x22, 176(x10)
                  sd x23, 184(x10)
                  sd x24, 192(x10)
                  sd x25, 200(x10)
                  sd x26, 208(x10)
                  sd x27, 216(x10)
                  sd x28, 224(x10)
                  sd x29, 232(x10)
                  sd x30, 240(x10)
                  sd x31, 248(x10)
                  la x11, write_tohost
                  jalr x0, x11, 0

instr_fault_handler:
                  add x31, x7, zero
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
                  add x7, x31, zero
                  ld  x31, (x7)
                  addi x7, x7, 4
                  mret

load_fault_handler:
                  add x31, x7, zero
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
                  add x7, x31, zero
                  ld  x31, (x7)
                  addi x7, x7, 4
                  mret

store_fault_handler:
                  add x31, x7, zero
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
                  add x7, x31, zero
                  ld  x31, (x7)
                  addi x7, x7, 4
                  mret

ebreak_handler:   
                  csrr  x10, 0x341
                  addi  x10, x10, 4
                  csrw  0x341, x10
                  add x31, x7, zero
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
                  add x7, x31, zero
                  ld  x31, (x7)
                  addi x7, x7, 4
                  mret

illegal_instr_handler:
                  csrr  x10, 0x341
                  addi  x10, x10, 4
                  csrw  0x341, x10
                  add x31, x7, zero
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
                  add x7, x31, zero
                  ld  x31, (x7)
                  addi x7, x7, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x10, 0x300 # MSTATUS;
                  csrr  x10, 0x304 # MIE;
                  csrr  x10, 0x344 # MIP;
                  csrrc x10, 0x344, x10 # MIP;
                  add x31, x7, zero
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
                  add x7, x31, zero
                  ld  x31, (x7)
                  addi x7, x7, 4
                  mret;

kernel_instr_end: nop
.section .kernel_stack,"aw",@progbits;
.align 2
kernel_stack_start:
.rept 15
.8byte 0x0
.endr
kernel_stack_end:
.8byte 0x0
