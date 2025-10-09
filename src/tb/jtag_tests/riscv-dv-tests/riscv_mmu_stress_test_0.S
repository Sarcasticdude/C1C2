# .include "user_define.h"
.globl _start
.section .text
_start:           
                #   .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x20, h0_start
jalr x0, x20, 0
h0_start:
                  li x2, 0x40001105
                  csrw 0x301, x2
kernel_sp:        
                  la x18, kernel_stack_end

trap_vec_init:    
                  la x2, mtvec_handler
                  ori x2, x2, 0
                  csrw 0x305, x2 # MTVEC

mepc_setup:       
                  la x2, init
                  csrw 0x341, x2

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x2, 0x1800
                  csrw 0x300, x2 # MSTATUS
                  li x2, 0x0
                  csrw 0x304, x2 # MIE
                  mret
init:             
                  li x0, 0x80000000
                  li x1, 0x2d39d943
                  li x2, 0x0
                  li x3, 0x0
                  li x4, 0x363b3bb7
                  li x5, 0x0
                  li x6, 0xfdc7890e
                  li x7, 0xbf307d3c
                  li x8, 0x0
                  li x9, 0x0
                  li x10, 0xe
                  li x11, 0x0
                  li x12, 0x9
                  li x13, 0x80000000
                  li x14, 0x2450b399
                  li x15, 0x89456d82
                  li x16, 0x1
                  li x17, 0x96afac86
                  li x19, 0x9ae7acf5
                  li x20, 0x2a8d81ab
                  li x21, 0xfca4b087
                  li x23, 0x22750f06
                  li x24, 0x0
                  li x25, 0x80000000
                  li x26, 0xf
                  li x27, 0x80000000
                  li x28, 0x80000000
                  li x29, 0xfd446ef8
                  li x30, 0x0
                  li x31, 0x4bde38fd
                  la x22, user_stack_end
main:             la           s3, region_0+819 #start riscv_load_store_rand_instr_stream_0
                  c.or         s1, s0
                  sb           s8, -40(s3)
                  sw           t6, -11(s3)
                  mulhsu       a2, s10, s6
                  lbu          a7, 28(s3)
                  lh           t5, 5(s3)
                  c.srai       a1, 3
                  lh           s1, 55(s3)
                  c.add        s8, t6
                  mulhu        t4, ra, a2
                  sb           t5, -7(s3)
                  sb           gp, 6(s3)
                  c.addi16sp   sp, 336
                  c.and        a0, a3
                  lb           a0, 51(s3)
                  lhu          a7, 39(s3)
                  lhu          s1, 39(s3)
                  lbu          s0, 52(s3)
                  sb           s2, 50(s3)
                  c.add        t0, s3
                  c.andi       a4, 25
                  lbu          t0, -16(s3)
                  sb           s11, -61(s3)
                  sw           t0, 13(s3)
                  lbu          sp, 56(s3)
                  lb           t5, -61(s3)
                  lbu          sp, 42(s3)
                  sltiu        a1, s0, -954
                  mulhu        t3, a6, s4
                  c.andi       a3, -1
                  sb           t3, 57(s3)
                  lbu          zero, -25(s3)
                  sw           s6, 5(s3)
                  lw           tp, 45(s3)
                  sb           s1, 22(s3) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_0+1730 #start riscv_load_store_hazard_instr_stream_0
                  lb           s3, -1421(sp)
                  lbu          t5, -1421(sp)
                  srl          gp, t2, a2
                  sb           t6, -1421(sp)
                  mulhsu       s7, s0, t3
                  sltiu        a7, s4, -992
                  sb           a1, -1421(sp)
                  c.and        s0, s0
                  lbu          s0, -1421(sp)
                  sb           t0, -1421(sp)
                  lb           zero, -1421(sp)
                  lbu          t5, -1019(sp)
                  sb           ra, -1019(sp)
                  lb           ra, -1549(sp)
                  sb           sp, -1549(sp)
                  lbu          a7, -1549(sp)
                  lb           t4, -1131(sp)
                  lb           a2, -1131(sp)
                  sb           a2, -1131(sp)
                  c.li         t3, 28
                  mulhsu       t4, a4, t3
                  lbu          s8, -1131(sp)
                  sb           a5, -1131(sp)
                  sb           t6, -1131(sp)
                  sh           t1, -1414(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           ra, region_0+946 #start load_store_instr_stream_2
                  la           t2, region_0+953 #start load_store_instr_stream_0
                  la           t1, region_0+345 #start load_store_instr_stream_1
                  lb           a7, 4(t2)
                  lh           t3, 118(ra)
                  lb           s1, -58(t1)
                  lb           t6, 107(ra)
                  lbu          t3, 2(t2)
                  lbu          sp, 16(t1)
                  lbu          tp, 0(t2)
                  lb           s7, 12(t1)
                  sb           tp, 20(t1)
                  lhu          s10, 3(t2)
                  lb           s11, -170(ra)
                  lhu          a0, -64(ra)
                  sh           a5, -7(t2)
                  lb           tp, 16(t2)
                  lhu          t5, -3(t2)
                  lb           s7, 64(t1)
                  lb           t0, 240(ra) #end load_store_instr_stream_2
                  lbu          s11, 37(t1) #end load_store_instr_stream_1
                  lb           t4, 4(t2) #end load_store_instr_stream_0
                  c.nop
                  lui          t0, 149138
                  auipc        s8, 462750
                  c.xor        a2, a1
                  xor          s7, s9, s8
                  c.addi       a2, 8
                  c.add        gp, s9
                  addi         a3, a4, 287
                  bgeu         t4, s5, 15f
                  lui          a2, 1039056
                  sub          a1, t4, t1
                  add          s7, a7, s6
                  c.li         a4, 13
                  la           s9, sub_1
                  xori         zero, a0, 1971
                  addi         t0, s6, -697
                  c.addi       tp, -1
                  remu         ra, s4, s8
                  addi         s9, s9, 17
                  c.nop
main_j1:          jalr         ra, s9, -16 #jump main -> sub_1
                  c.xor        s1, a5
                  c.srai       a3, 16
                  c.lui        t5, 3
                  rem          t1, a0, a4
                  c.andi       s1, -1
15:               c.sub        a0, s0
                  la x20, test_done
                  jalr x0, x20, 0
test_done:        
                  li gp, 1
                  ecall
sub_1:            c.addi4spn   a0, sp, 848
                  c.slli       a6, 6
                  c.bnez       a0, sub_1_stack_p
                  sub          s5, a2, t6
sub_1_stack_p:    addi         s6, s6, -52
                  c.addi       t6, 14
                  addi         t4, t1, 1471
                  sw           ra, 4(s6)
                  mulhu        t4, s5, s6
                  sll          s9, tp, ra
                  nop
                  c.srli       a5, 9
                  la           s3, region_1+1497 #start riscv_load_store_rand_instr_stream_11
                  sra          t6, a7, a5
                  lb           a7, 354(s3)
                  c.xor        a2, a4
                  remu         sp, s2, a0
                  sh           s11, -1039(s3)
                  divu         tp, a5, a0
                  or           s0, sp, t1
                  lbu          s11, -516(s3)
                  c.or         s1, a3
                  sra          ra, t0, s0
                  lb           s8, -730(s3)
                  or           a2, tp, s2
                  or           ra, a1, s11
                  sb           t2, -896(s3)
                  add          a7, s9, t2
                  slt          s9, a0, ra
                  c.sub        a4, a1
                  lw           gp, -1337(s3)
                  c.slli       t5, 7
                  c.addi4spn   a5, sp, 832
                  lbu          t5, -10(s3)
                  c.lui        t3, 27
                  lbu          s10, -840(s3)
                  sll          t3, t2, zero
                  sltiu        t6, t2, -1461
                  lb           s8, -1424(s3)
                  lbu          a3, -426(s3)
                  div          a0, t3, s0
                  lh           t2, -493(s3)
                  lbu          a3, -1115(s3)
                  andi         t5, s11, 1209
                  lbu          a6, -735(s3)
                  xori         a6, t6, 1898
                  lbu          s11, -286(s3)
                  sltiu        t1, s2, -668
                  lbu          zero, -994(s3)
                  srai         a0, a5, 17
                  lbu          a3, 55(s3)
                  sb           gp, 496(s3)
                  lbu          s8, -1446(s3)
                  sb           t4, 314(s3)
                  srl          t5, t0, a5
                  sw           tp, -1097(s3)
                  lbu          a2, -243(s3)
                  sb           s5, 30(s3)
                  lh           s7, -1387(s3)
                  div          s11, sp, s2
                  c.addi       tp, -1
                  lbu          s5, -1396(s3) #end riscv_load_store_rand_instr_stream_11
                  la           t2, region_0+232 #start load_store_instr_stream_0
                  la           t4, region_0+6 #start load_store_instr_stream_1
                  lb           t3, 27(t2)
                  lbu          a2, -1(t4)
                  lb           s3, 213(t2)
                  lb           t3, 13(t4)
                  lh           ra, 0(t4)
                  lb           s11, 9(t4)
                  sb           s2, -170(t2)
                  lbu          a3, 233(t2)
                  lw           a6, 6(t4) #end load_store_instr_stream_1
                  sh           zero, 86(t2) #end load_store_instr_stream_0
                  la           t5, region_1+1558 #start load_store_instr_stream_2
                  la           t6, region_1+1557 #start load_store_instr_stream_1
                  la           s5, region_1+329 #start load_store_instr_stream_3
                  sb           a3, -1333(t5)
                  la           a3, region_1+1652 #start load_store_instr_stream_0
                  lhu          t4, 49(t6)
                  sb           s6, 7(a3)
                  lb           t3, 68(t5)
                  lbu          a6, 16(s5)
                  lb           gp, -1432(t5)
                  sb           a6, 12(t6)
                  lh           gp, -11(s5)
                  sb           a6, 15(a3)
                  lbu          t1, 11(a3)
                  sb           zero, 0(s5)
                  sb           s4, -10(s5)
                  sw           s5, -41(t6)
                  lhu          t2, 57(t6)
                  sb           s2, 15(s5)
                  sh           t4, 33(t6)
                  lbu          t4, -15(a3)
                  sb           a5, 20(t6)
                  sw           t5, -38(t5)
                  lb           t4, -12(a3)
                  lbu          t4, -735(t5)
                  lb           a6, -1445(t5)
                  lbu          t1, -1166(t5)
                  lb           s9, 32(t6)
                  sb           a1, -1(a3)
                  lw           sp, 15(s5)
                  lhu          tp, -33(t6)
                  sb           s5, 0(s5)
                  sb           t0, 48(t6)
                  lbu          t3, 32(t6) #end load_store_instr_stream_1
                  lb           gp, 11(s5) #end load_store_instr_stream_3
                  lbu          s3, -809(t5) #end load_store_instr_stream_2
                  lbu          a2, -15(a3) #end load_store_instr_stream_0
                  la           s7, region_1+1275 #start riscv_load_store_rand_instr_stream_6
                  sb           t1, -16(s7)
                  sb           a4, -11(s7)
                  xori         s10, a6, -268
                  lh           s0, 11(s7)
                  remu         zero, s4, a6
                  sb           gp, 10(s7)
                  c.or         a0, a2
                  lbu          a4, -12(s7)
                  lh           t3, 11(s7)
                  c.and        a3, a5
                  sw           t4, 13(s7)
                  slt          a2, zero, t2
                  lbu          t1, -9(s7)
                  c.mv         a3, t1
                  ori          s0, a6, -1787
                  addi         a0, s9, -1595
                  c.or         a5, a1
                  lb           s11, -8(s7)
                  sb           s9, 6(s7)
                  mul          t4, a4, t0
                  lbu          t1, 7(s7)
                  lw           s11, -15(s7)
                  divu         sp, s4, s0
                  div          a2, s0, s6
                  sra          t3, s5, a3
                  divu         s11, ra, t2
                  lbu          tp, -13(s7)
                  c.addi16sp   sp, -16
                  lh           ra, 3(s7)
                  c.addi16sp   sp, -16
                  c.addi       sp, -1
                  lb           a2, 16(s7)
                  xor          s3, a7, a5
                  div          ra, a3, ra
                  rem          a7, t1, s3
                  lb           a7, -8(s7) #end riscv_load_store_rand_instr_stream_6
                  la           a7, region_1+1635 #start riscv_load_store_hazard_instr_stream_10
                  c.add        s7, a5
                  sb           s0, 12(a7)
                  lb           s1, -2(a7)
                  lb           a0, 12(a7)
                  xori         t6, a1, -963
                  nop
                  sll          s10, s9, s2
                  c.add        a5, s1
                  lbu          a3, 12(a7)
                  or           s7, s7, s0
                  sb           a0, 4(a7)
                  lw           tp, 9(a7)
                  lh           s8, 7(a7)
                  lb           s5, -8(a7)
                  lh           t3, -9(a7)
                  sh           a4, -9(a7)
                  lb           s10, -9(a7)
                  sb           a3, -2(a7)
                  lbu          t2, -2(a7)
                  lbu          s9, 7(a7)
                  sw           t5, -7(a7)
                  lb           a2, 2(a7)
                  lbu          a5, -5(a7)
                  sb           t0, -16(a7)
                  srai         s1, sp, 29
                  sb           sp, 8(a7) #end riscv_load_store_hazard_instr_stream_10
                  la           a6, region_0+886 #start riscv_load_store_hazard_instr_stream_18
                  c.add        a1, t4
                  lhu          a4, -2(a6)
                  sb           a3, -5(a6)
                  lbu          s11, 5(a6)
                  lbu          s7, -13(a6)
                  sb           gp, -11(a6)
                  lbu          ra, -8(a6)
                  lb           tp, -11(a6)
                  lb           t2, -11(a6)
                  sb           a6, -11(a6)
                  c.srli       a2, 10
                  lb           s10, -11(a6)
                  c.and        a5, a5
                  sb           t5, -11(a6)
                  lbu          s10, 9(a6)
                  c.addi4spn   a2, sp, 736
                  sh           t4, -8(a6)
                  lbu          tp, -8(a6)
                  sltiu        t6, s4, -1345
                  sb           s4, -7(a6)
                  mul          zero, zero, s5
                  sw           s8, 2(a6) #end riscv_load_store_hazard_instr_stream_18
                  la           s3, region_0+876 #start riscv_load_store_rand_instr_stream_2
                  srli         t3, a6, 31
                  sh           s11, 106(s3)
                  lb           t2, 181(s3)
                  sw           a1, 216(s3)
                  lb           t5, 14(s3)
                  lhu          a5, -166(s3)
                  sw           s8, -148(s3)
                  xori         t0, a4, 255
                  lb           s5, 73(s3)
                  c.add        tp, gp
                  c.li         t6, 20
                  c.mv         ra, t0
                  c.li         gp, -1
                  sll          a3, s4, sp
                  lb           s8, -104(s3)
                  remu         t0, t2, s6
                  sh           s7, 178(s3)
                  add          s7, a1, t3
                  sb           tp, -154(s3)
                  c.or         a2, a5
                  addi         t2, s9, -1761
                  c.sub        a2, a3
                  lb           s10, 23(s3)
                  lb           s5, 165(s3)
                  sra          sp, s9, s11
                  c.and        a4, a0
                  lbu          s0, 51(s3)
                  auipc        s11, 360422
                  c.andi       s0, -1
                  remu         a4, a4, a6
                  sb           a7, 42(s3)
                  and          t3, a1, s5
                  lbu          gp, -215(s3)
                  nop
                  auipc        ra, 768400
                  c.addi16sp   sp, -16
                  remu         t1, t2, s7
                  lb           ra, 201(s3)
                  sra          a3, s3, gp
                  lb           sp, 147(s3)
                  c.addi4spn   s0, sp, 416
                  lh           s5, 92(s3)
                  lhu          t5, -130(s3) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+1643 #start riscv_load_store_rand_instr_stream_10
                  divu         s3, ra, t4
                  lhu          t6, -49(sp)
                  c.srai       a4, 21
                  c.slli       a6, 4
                  sw           t3, 45(sp)
                  remu         t6, ra, a2
                  lbu          s3, -41(sp)
                  sb           t1, 32(sp)
                  lb           t1, -38(sp)
                  sltu         t1, s11, ra
                  sb           s0, 3(sp)
                  c.and        a0, a2
                  or           t4, a3, sp
                  srai         s1, tp, 21
                  lbu          a3, -22(sp)
                  sltiu        a4, zero, 644
                  mulhu        a0, s11, s4
                  sub          a2, s6, a1
                  c.xor        s1, s0
                  c.lui        t4, 28
                  mulhu        s9, sp, s11
                  srl          zero, gp, zero
                  srli         a3, a6, 18
                  lhu          tp, -9(sp)
                  lbu          s1, -32(sp)
                  sltiu        t4, tp, 1856
                  lh           s7, 61(sp)
                  xor          s1, s11, s11
                  sb           s6, 32(sp)
                  srli         s9, a7, 14
                  c.xor        a3, a1
                  mulhsu       a1, s10, a0
                  srl          a2, a3, a0
                  c.mv         a6, s6
                  slt          zero, s2, t4
                  addi         tp, s9, -214
                  sh           a7, 29(sp)
                  lb           a1, 52(sp) #end riscv_load_store_rand_instr_stream_10
                  la           t3, region_1+1970 #start riscv_load_store_hazard_instr_stream_2
                  lw           a1, -246(t3)
                  sb           zero, -139(t3)
                  auipc        tp, 789161
                  lb           s0, -139(t3)
                  lhu          s1, -130(t3)
                  srai         a3, gp, 28
                  lb           a6, -193(t3)
                  lhu          s11, -64(t3)
                  lh           s10, -64(t3)
                  c.srai       a1, 19
                  nop
                  mulhsu       t6, s6, s6
                  sh           s0, -64(t3)
                  sll          a0, a5, s3
                  lhu          zero, -64(t3)
                  add          a7, s4, t3
                  lb           s1, -64(t3)
                  lb           s5, -45(t3)
                  sb           s8, -45(t3) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_0+1636 #start riscv_load_store_rand_instr_stream_18
                  c.li         s11, -1
                  lb           a7, 25(sp)
                  mulh         tp, s9, a0
                  lbu          s9, -7(sp)
                  mul          zero, t1, t4
                  c.mv         gp, a2
                  remu         s1, gp, s8
                  mulh         t5, t0, s10
                  lhu          t3, -28(sp)
                  sb           s2, -57(sp)
                  slli         s1, a7, 2
                  and          t2, t5, s5
                  sb           s7, 10(sp)
                  c.lwsp       t1, 36(sp)
                  divu         ra, a1, a0
                  c.xor        s0, a1
                  mul          a3, s2, t4
                  sltu         a5, t5, t0
                  c.addi       a5, 16
                  c.and        a3, a3
                  sb           t0, 53(sp)
                  sh           sp, -52(sp)
                  sll          a2, t4, s6
                  c.lwsp       t5, 12(sp)
                  lb           a7, 15(sp)
                  c.nop
                  lb           a3, 27(sp)
                  slti         a1, s8, -305
                  sw           a1, -24(sp) #end riscv_load_store_rand_instr_stream_18
                  la           s11, region_1+156 #start riscv_load_store_rand_instr_stream_20
                  lbu          a3, 402(s11)
                  sw           a7, 724(s11)
                  auipc        a1, 938843
                  rem          a0, t2, a3
                  sb           s1, -69(s11)
                  lbu          s7, 842(s11)
                  lb           ra, 1841(s11)
                  sra          a1, s5, a6
                  c.andi       a3, -1
                  lh           ra, 44(s11)
                  c.or         a3, s1
                  lbu          zero, 1558(s11)
                  sra          s1, s6, t6
                  lhu          t4, 730(s11)
                  c.addi16sp   sp, 96
                  c.add        s5, s1
                  c.sub        a3, s0
                  lb           a3, 1389(s11)
                  srli         a1, t0, 12
                  slti         a3, sp, -747
                  srl          sp, s1, t2
                  lbu          a2, 786(s11)
                  c.addi       s7, -1
                  c.sub        s0, a0
                  lh           sp, 708(s11)
                  c.li         a2, 12
                  lbu          sp, 545(s11)
                  sub          s1, s8, s0
                  lbu          s0, 149(s11)
                  sltiu        t6, t3, 1409
                  ori          t4, a4, -278
                  lbu          a5, 613(s11)
                  c.slli       s1, 3
                  sb           t5, -100(s11)
                  lbu          s9, 215(s11)
                  lhu          tp, -58(s11)
                  srai         s5, a5, 19
                  lhu          a6, 1262(s11)
                  sltiu        s7, s3, -794
                  lb           t0, 638(s11)
                  sll          t6, s9, a0
                  lb           s9, 827(s11)
                  srai         a2, a7, 19
                  lb           a5, 1598(s11)
                  sb           s0, 99(s11)
                  lb           t0, 318(s11)
                  lw           s9, 540(s11)
                  sb           a7, 1739(s11)
                  sra          sp, s2, s10
                  c.srai       a4, 6
                  divu         a4, zero, a3
                  c.nop
                  lb           ra, 228(s11)
                  lb           s8, 613(s11) #end riscv_load_store_rand_instr_stream_20
                  la           sp, region_1+599 #start riscv_load_store_hazard_instr_stream_11
                  lbu          s8, -2(sp)
                  sb           a7, 12(sp)
                  sb           sp, 12(sp)
                  c.srli       a4, 13
                  lbu          a7, -14(sp)
                  lbu          s3, -4(sp)
                  slli         s3, s11, 27
                  lbu          tp, -4(sp)
                  sb           t0, -4(sp)
                  sb           t4, -4(sp)
                  c.add        s8, a4
                  lb           s9, -4(sp)
                  lbu          t6, -4(sp) #end riscv_load_store_hazard_instr_stream_11
                  la           a5, region_1+351 #start riscv_load_store_hazard_instr_stream_8
                  lbu          s7, 2(a5)
                  lb           s1, 2(a5)
                  sh           t2, 5(a5)
                  sb           s5, 5(a5)
                  lbu          t1, 5(a5)
                  lb           s9, 5(a5)
                  c.sub        a1, a5
                  sh           t2, 5(a5)
                  sh           t6, -1(a5)
                  lhu          ra, -1(a5)
                  lb           gp, -1(a5)
                  c.sub        a3, a0
                  c.lui        t4, 17
                  lb           zero, -1(a5)
                  lui          t3, 563977
                  lhu          s1, -1(a5)
                  xori         zero, t3, 1259
                  lb           s10, -1(a5)
                  sltiu        sp, a5, 525
                  sh           zero, -9(a5) #end riscv_load_store_hazard_instr_stream_8
                  la           t5, region_0+1107 #start riscv_load_store_hazard_instr_stream_1
                  c.addi4spn   s0, sp, 528
                  c.lui        a4, 20
                  lb           s8, -322(t5)
                  sb           a2, -322(t5)
                  sb           t5, -322(t5)
                  lbu          a3, -322(t5)
                  lb           t2, -322(t5)
                  lb           s10, -322(t5)
                  lh           gp, -697(t5)
                  lhu          s8, -697(t5)
                  c.xor        a3, a5
                  lh           s11, -697(t5)
                  or           zero, ra, t4
                  nop
                  sb           t1, -697(t5)
                  sb           s1, -697(t5)
                  lh           sp, -697(t5)
                  sb           t1, -697(t5)
                  lh           t1, -697(t5)
                  sh           a2, -697(t5)
                  lb           a7, -698(t5)
                  lb           a4, -107(t5)
                  sb           zero, -107(t5) #end riscv_load_store_hazard_instr_stream_1
                  la           t4, region_0+455 #start riscv_load_store_hazard_instr_stream_9
                  lh           t5, -209(t4)
                  lhu          a0, -209(t4)
                  sh           gp, -93(t4)
                  lbu          a6, -93(t4)
                  sb           s1, 255(t4)
                  c.sub        a2, a5
                  c.add        a1, t1
                  sb           ra, 255(t4)
                  lb           t3, -178(t4)
                  lh           zero, 1(t4)
                  lui          s11, 584355
                  lb           zero, 54(t4)
                  xor          a3, a7, s4
                  sltiu        t2, t6, -1490
                  srli         sp, a5, 30
                  lbu          t6, 115(t4)
                  lb           s11, -198(t4) #end riscv_load_store_hazard_instr_stream_9
                  la           s9, region_1+1350 #start riscv_load_store_rand_instr_stream_9
                  sltiu        s7, t5, 1018
                  lhu          a2, -116(s9)
                  c.and        s0, a4
                  nop
                  ori          a1, s6, -1035
                  c.andi       a3, -1
                  sb           s0, 7(s9)
                  sw           t5, -62(s9)
                  nop
                  srai         sp, a2, 7
                  rem          s8, s6, a4
                  sh           t0, 144(s9)
                  lui          gp, 217934
                  lbu          zero, -187(s9)
                  mulhu        a4, t1, s4
                  andi         t4, t3, -248
                  lb           t6, 18(s9)
                  c.li         s1, 13
                  sub          s0, s8, sp
                  lb           t2, 241(s9)
                  c.lui        s10, 10
                  lb           s7, 137(s9)
                  c.lui        a3, 16
                  lbu          a4, -241(s9)
                  lbu          s7, 149(s9)
                  addi         a0, s11, -1013
                  sb           ra, 145(s9)
                  sll          s0, s1, s2
                  sh           s9, -48(s9)
                  divu         s8, t2, a7
                  sb           t4, -55(s9)
                  addi         s5, sp, -1232
                  lh           s11, 134(s9)
                  lb           gp, 221(s9)
                  addi         a2, a7, 1943
                  addi         a4, s2, 1594
                  sh           a0, -206(s9)
                  sb           t2, -112(s9)
                  c.li         a4, 7
                  lb           sp, -149(s9)
                  sw           t0, -30(s9)
                  sb           s9, 175(s9)
                  lw           s8, -226(s9) #end riscv_load_store_rand_instr_stream_9
                  la           s1, region_1+1397 #start riscv_load_store_rand_instr_stream_5
                  lbu          zero, -624(s1)
                  rem          a3, t0, a3
                  sh           s7, 431(s1)
                  c.mv         t6, t2
                  lb           a6, 579(s1)
                  div          a3, s2, t6
                  lb           a3, -937(s1)
                  lh           zero, -759(s1)
                  sh           s9, -927(s1)
                  sh           s10, 343(s1)
                  rem          t1, sp, s6
                  c.nop
                  c.srai       a1, 4
                  mul          s10, t5, a5
                  sll          a1, a1, t6
                  lbu          s9, -976(s1)
                  sw           t3, -81(s1)
                  div          t1, s7, t5
                  lb           sp, 76(s1)
                  lh           t6, -975(s1)
                  lb           a1, -278(s1)
                  xori         a7, sp, -319
                  lbu          a7, 266(s1) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_0+812 #start riscv_load_store_hazard_instr_stream_16
                  lb           t2, -7(sp)
                  lb           gp, -7(sp)
                  sltiu        s0, a4, -1454
                  lbu          a1, -7(sp)
                  sb           s7, -7(sp)
                  sb           s8, -7(sp)
                  lb           t2, -7(sp)
                  sb           s1, -7(sp)
                  lb           ra, -7(sp)
                  lb           t3, -7(sp)
                  lbu          s7, -7(sp)
                  lbu          t4, -7(sp)
                  sb           s2, -7(sp)
                  sb           zero, -7(sp)
                  lbu          t4, -7(sp)
                  lb           t6, -7(sp)
                  slli         tp, a3, 25
                  lb           t1, -7(sp)
                  lb           s8, -7(sp)
                  lbu          t2, -7(sp)
                  lb           t3, -7(sp) #end riscv_load_store_hazard_instr_stream_16
                  la           t4, region_1+998 #start riscv_load_store_hazard_instr_stream_5
                  sb           s6, -57(t4)
                  lbu          tp, -57(t4)
                  sb           a7, -57(t4)
                  lbu          a3, -1(t4)
                  lbu          a0, -1(t4)
                  lb           a6, 181(t4)
                  sb           s9, 181(t4)
                  lb           s1, 181(t4)
                  lb           a5, 181(t4)
                  xor          s8, a1, s2
                  sh           t5, 140(t4)
                  sb           s1, 140(t4)
                  c.lui        t0, 15
                  lb           s3, 140(t4)
                  sh           s10, -88(t4)
                  lhu          a5, -88(t4)
                  lbu          s8, -121(t4)
                  c.mv         gp, s10
                  lb           a4, 175(t4)
                  lbu          sp, 175(t4)
                  lbu          zero, 156(t4)
                  sb           zero, 82(t4)
                  lbu          tp, 242(t4) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_0+487 #start riscv_load_store_rand_instr_stream_4
                  lbu          zero, 1245(sp)
                  sb           s1, 134(sp)
                  divu         a4, s0, a1
                  lhu          zero, 1387(sp)
                  lhu          zero, 1495(sp)
                  sb           s6, 398(sp)
                  c.andi       s0, 10
                  c.add        s11, t3
                  c.add        t6, s11
                  sb           tp, 1249(sp)
                  and          a7, tp, ra
                  sb           s11, 876(sp)
                  sb           a2, 202(sp)
                  div          tp, s7, s2
                  sw           sp, 701(sp)
                  lbu          s10, -152(sp)
                  c.or         a5, a5
                  sltiu        t0, s0, 2004
                  sw           s2, -319(sp)
                  lhu          ra, -27(sp)
                  rem          a2, s3, s6
                  lw           ra, 257(sp)
                  lbu          a1, 928(sp)
                  lh           s7, 719(sp)
                  c.sub        a3, a0
                  lb           t6, 162(sp)
                  sb           t2, 351(sp)
                  lb           a0, 625(sp)
                  sb           a1, 970(sp)
                  slt          ra, t3, s10
                  c.slli       a4, 13
                  sb           a1, 594(sp)
                  lhu          s9, 15(sp)
                  c.xor        a3, a5
                  and          s5, s1, t6
                  sb           t4, 1176(sp)
                  lb           a0, 526(sp) #end riscv_load_store_rand_instr_stream_4
                  la           s8, region_1+534 #start riscv_load_store_hazard_instr_stream_0
                  lbu          s0, -11(s8)
                  lb           t6, -11(s8)
                  sh           a0, 0(s8)
                  sb           s7, -15(s8)
                  sb           t4, -15(s8)
                  lhu          a0, 0(s8)
                  lb           zero, 0(s8)
                  lhu          t4, 0(s8)
                  srl          a3, s0, s4
                  lbu          s3, 0(s8)
                  lhu          t1, 0(s8)
                  lhu          s11, 0(s8)
                  sh           s9, 0(s8)
                  lhu          t5, 0(s8)
                  sh           t6, 0(s8)
                  lh           s10, 0(s8)
                  sb           tp, 0(s8)
                  lh           s3, 0(s8)
                  addi         s3, a4, -1330
                  or           s5, s10, a5
                  sh           ra, 0(s8)
                  sb           a2, 0(s8)
                  sh           t5, 0(s8) #end riscv_load_store_hazard_instr_stream_0
                  la           a6, region_1+1877 #start load_store_instr_stream_1
                  la           a2, region_1+1912 #start load_store_instr_stream_4
                  la           s11, region_1+609 #start load_store_instr_stream_2
                  la           t2, region_1+111 #start load_store_instr_stream_3
                  la           s1, region_1+1109 #start load_store_instr_stream_0
                  lbu          t5, -90(s11)
                  lhu          tp, 3(t2)
                  lbu          s8, 6(t2)
                  sb           t5, 12(s1)
                  sb           a1, 55(a2)
                  lhu          a4, -3(s1)
                  lb           t4, -12(a6)
                  lbu          a7, -46(a2)
                  lh           a0, -147(s11)
                  sb           s4, 14(t2)
                  lhu          t4, 13(s1)
                  lb           s9, 207(s11)
                  lb           tp, -14(t2)
                  c.sw         a4, 48(a2)
                  sb           tp, -105(s11)
                  lbu          s5, -119(a6)
                  lbu          s0, -4(s1)
                  lbu          s9, 196(s11)
                  lbu          t4, -18(a2)
                  sb           s7, 136(s11)
                  sb           a2, 12(t2)
                  sb           t2, 4(s1)
                  sb           t5, 0(t2)
                  lb           s9, 12(t2)
                  sb           s2, -332(a6)
                  lb           t0, 44(a2)
                  lb           s3, 12(t2)
                  sb           s1, 50(s11)
                  lb           a5, 10(s1)
                  lb           s10, -40(a2)
                  lbu          s9, -11(t2)
                  lb           s5, 7(a2)
                  sb           t2, -1772(a6)
                  lb           t1, -220(s11) #end load_store_instr_stream_2
                  lb           t0, -5(s1)
                  sb           a0, 7(t2) #end load_store_instr_stream_3
                  lb           a1, -1284(a6) #end load_store_instr_stream_1
                  lw           t6, 20(a2) #end load_store_instr_stream_4
                  lbu          tp, -2(s1) #end load_store_instr_stream_0
                  la           t6, region_1+1516 #start riscv_load_store_hazard_instr_stream_13
                  sh           t1, -1498(t6)
                  lb           a0, 157(t6)
                  lbu          t1, 157(t6)
                  xor          a5, sp, s4
                  lb           a6, -425(t6)
                  sw           a4, -808(t6)
                  lb           s1, -808(t6)
                  lbu          s3, -808(t6)
                  lbu          s9, 382(t6)
                  lb           t4, -1195(t6)
                  lbu          t3, -1195(t6)
                  lb           ra, -1195(t6)
                  sb           zero, -1195(t6)
                  lb           a2, -1195(t6)
                  sb           zero, -1195(t6)
                  lb           a4, -1195(t6)
                  lbu          gp, 441(t6)
                  andi         t3, s4, 780
                  lbu          t5, 441(t6)
                  lb           a6, 441(t6)
                  c.slli       s5, 22
                  sb           a2, 441(t6)
                  lb           s7, -499(t6) #end riscv_load_store_hazard_instr_stream_13
                  la           a6, region_0+1299 #start riscv_load_store_hazard_instr_stream_15
                  lb           a1, 36(a6)
                  lb           s5, 36(a6)
                  sb           sp, 36(a6)
                  sb           t2, 36(a6)
                  addi         t3, s6, -1780
                  lh           s8, -255(a6)
                  lb           s5, -107(a6)
                  lb           s8, -84(a6)
                  srli         t2, zero, 20
                  sra          sp, a2, a6
                  lbu          gp, -84(a6)
                  lbu          a2, -84(a6)
                  lb           a1, 74(a6)
                  lb           s8, 74(a6)
                  c.or         s1, a2
                  c.srli       s0, 27
                  lbu          t1, -152(a6)
                  sb           s10, -152(a6)
                  lb           a2, -152(a6)
                  lbu          s8, -152(a6)
                  sb           t5, -152(a6)
                  lbu          gp, -152(a6) #end riscv_load_store_hazard_instr_stream_15
                  la           sp, region_0+984 #start riscv_load_store_rand_instr_stream_0
                  and          zero, s9, a0
                  lbu          t5, -3(sp)
                  lbu          s7, 13(sp)
                  c.slli       a2, 29
                  c.mv         a4, a1
                  lbu          t5, 6(sp)
                  lbu          s8, -3(sp)
                  c.and        s1, a1
                  lbu          t3, 5(sp)
                  slli         a0, ra, 19
                  sb           a6, 10(sp)
                  sub          ra, s9, t5
                  lui          a7, 1003716
                  c.lui        s3, 3
                  lhu          t4, -10(sp)
                  c.addi       s11, 19
                  sb           t2, 13(sp)
                  sh           t3, -4(sp)
                  divu         s10, s0, a0
                  sb           t0, -9(sp)
                  c.addi       s1, -1
                  c.xor        a4, a0
                  c.add        s11, s10
                  c.swsp       ra, 0(sp)
                  and          a7, t5, s9
                  c.add        s11, t2
                  lb           t2, -13(sp)
                  c.li         s11, 10
                  c.mv         s9, s4
                  xor          s8, s5, a2
                  c.srai       a4, 10
                  c.xor        a4, a2
                  lb           s8, -9(sp)
                  c.mv         a5, s10
                  c.lwsp       s0, 0(sp)
                  mulhsu       s1, s3, s5
                  slli         s11, s0, 4
                  div          a2, s8, s7
                  lh           a2, -2(sp) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_1+513 #start riscv_load_store_rand_instr_stream_7
                  sh           t5, 5(sp)
                  lbu          t6, -16(sp)
                  nop
                  lbu          t1, -12(sp)
                  andi         s8, s11, -495
                  sw           t6, -1(sp)
                  c.mv         a6, t6
                  add          t3, a3, a6
                  lb           t0, 16(sp)
                  lbu          tp, -4(sp)
                  lbu          a5, -6(sp)
                  sh           t5, -11(sp)
                  sb           a0, -10(sp)
                  c.add        a7, a1
                  lbu          gp, 4(sp)
                  sltu         t5, a4, s4
                  c.lui        s7, 7
                  sll          a0, s3, a6
                  lh           gp, -15(sp)
                  sw           zero, -1(sp)
                  mulhu        s3, s7, t1
                  lbu          zero, -8(sp)
                  c.lui        t5, 24
                  sb           s9, 14(sp)
                  lbu          a7, -8(sp)
                  sb           a1, 16(sp)
                  mul          t4, s5, t3
                  c.xor        s1, a0
                  lh           a2, 1(sp)
                  sb           s9, -14(sp)
                  mulh         a2, s8, a3
                  or           s0, a5, s2
                  sltu         gp, t4, s6
                  div          s9, t5, t3
                  sh           t1, 11(sp)
                  lbu          t6, 4(sp)
                  sb           s10, 12(sp)
                  sb           sp, -12(sp)
                  sh           a4, -13(sp)
                  lh           s3, -9(sp)
                  lb           s0, -14(sp)
                  c.lui        t0, 14
                  sb           a7, -6(sp)
                  sra          t3, t5, s4
                  sb           ra, -16(sp)
                  lbu          s11, -10(sp)
                  sh           zero, -9(sp) #end riscv_load_store_rand_instr_stream_7
                  la           a5, region_0+1503 #start riscv_load_store_rand_instr_stream_12
                  sb           ra, 149(a5)
                  sb           tp, 232(a5)
                  lbu          s3, -204(a5)
                  sub          s10, t6, t4
                  lb           t3, 193(a5)
                  lui          t6, 291630
                  c.slli       a7, 23
                  sb           a5, 208(a5)
                  sb           s8, 247(a5)
                  lb           s3, 126(a5)
                  sltiu        s3, s8, -1775
                  lbu          t1, -98(a5)
                  lb           s10, 242(a5)
                  sb           s0, -59(a5)
                  lhu          s11, 59(a5)
                  xor          a6, t2, a0
                  sb           s11, 97(a5)
                  sb           t0, 169(a5)
                  srl          s9, s2, zero
                  c.addi4spn   a2, sp, 784
                  lui          sp, 849542
                  sltu         t0, sp, sp
                  lh           t0, 9(a5)
                  lbu          a7, 218(a5)
                  or           s8, s3, t4
                  lw           s11, -231(a5)
                  srli         s8, tp, 15
                  mulh         ra, a5, s11
                  sb           a6, -135(a5) #end riscv_load_store_rand_instr_stream_12
                  la           t1, region_0+53 #start riscv_load_store_hazard_instr_stream_17
                  lb           s9, 1944(t1)
                  and          a6, t3, s1
                  lbu          t5, 1944(t1)
                  sb           a0, 1944(t1)
                  sb           a5, 1944(t1)
                  lbu          s7, 1944(t1)
                  lb           s7, 1944(t1)
                  lb           s9, 174(t1)
                  sb           a7, 174(t1)
                  sb           gp, 174(t1)
                  sb           t0, 1314(t1) #end riscv_load_store_hazard_instr_stream_17
                  la           sp, region_1+1130 #start riscv_load_store_rand_instr_stream_3
                  sb           s0, -53(sp)
                  lbu          s8, -9(sp)
                  and          s5, gp, s11
                  sb           a5, -17(sp)
                  srai         t6, s9, 2
                  c.mv         a2, t5
                  c.andi       s0, -1
                  sh           s4, -48(sp)
                  remu         t3, s0, gp
                  lbu          a0, -15(sp)
                  sra          a2, a7, t5
                  mulhu        s9, t6, a7
                  lb           s10, 53(sp)
                  div          a7, a7, t6
                  c.srli       a3, 26
                  srl          s8, t0, s3
                  slli         tp, sp, 7
                  c.andi       s0, 24
                  div          t4, t1, t6
                  sb           t3, 52(sp)
                  lhu          t3, -24(sp)
                  c.mv         s0, a3
                  c.xor        s1, a4
                  lb           a6, 23(sp)
                  c.add        a5, s3
                  lw           a2, -30(sp)
                  lb           t1, 3(sp)
                  lbu          s0, -53(sp)
                  lh           a6, -20(sp)
                  mul          a4, s6, a0
                  sub          a3, t4, t5
                  lb           a4, -23(sp)
                  lbu          t2, -47(sp)
                  lbu          t6, -57(sp)
                  sb           s5, -27(sp)
                  slti         t4, s0, 1483
                  lh           ra, 10(sp)
                  mulh         s9, s6, s1
                  add          a1, t2, a1
                  lb           a6, 49(sp)
                  sb           s8, -19(sp)
                  addi         s8, a0, 1627
                  auipc        t2, 492594
                  lbu          t1, 10(sp) #end riscv_load_store_rand_instr_stream_3
                  la           a5, region_0+1064 #start riscv_load_store_hazard_instr_stream_6
                  lh           s1, -44(a5)
                  lh           s1, 148(a5)
                  lbu          t3, 153(a5)
                  lbu          s1, 45(a5)
                  sb           a4, 187(a5)
                  sw           s1, -164(a5)
                  c.srai       s0, 3
                  sb           a7, 45(a5)
                  lh           t6, 68(a5)
                  lb           s11, 128(a5)
                  sw           s5, 96(a5)
                  rem          a1, s7, a1
                  sb           s5, -89(a5)
                  lbu          a7, -251(a5)
                  lhu          a0, -148(a5)
                  sra          t3, t5, s0
                  lbu          zero, -182(a5) #end riscv_load_store_hazard_instr_stream_6
                  la           t2, region_1+1214 #start riscv_load_store_rand_instr_stream_13
                  lb           t3, 7(t2)
                  xori         s1, a7, 2019
                  lh           a0, -4(t2)
                  c.sub        a0, a0
                  c.srli       a2, 11
                  andi         s3, s1, 480
                  sll          a3, s6, a6
                  slti         a5, s5, -376
                  sh           ra, 6(t2)
                  sb           s1, 10(t2)
                  sra          s11, s0, a3
                  sltu         a7, t3, s1
                  ori          t4, s1, -370
                  srli         t5, a2, 22
                  lbu          t4, -9(t2)
                  lhu          tp, 2(t2)
                  c.add        a0, t2
                  sll          a6, s3, t3
                  lb           a3, -7(t2)
                  sh           t1, 8(t2)
                  div          t3, a0, a0
                  sh           a2, -4(t2)
                  sb           s4, 15(t2)
                  sh           t2, -12(t2)
                  sb           s5, 13(t2)
                  mulh         zero, t5, a0
                  lbu          zero, 11(t2)
                  andi         ra, a5, 732
                  mulhsu       ra, t5, zero
                  sb           s10, 7(t2)
                  xori         t5, t6, 1539
                  slt          s11, a3, s8
                  lbu          s5, 12(t2)
                  lbu          t6, -7(t2)
                  c.slli       t3, 5
                  lb           a3, 3(t2)
                  or           t1, s3, s8
                  lbu          t1, 13(t2)
                  lw           a0, 6(t2)
                  c.addi       t3, -1
                  lw           s7, -10(t2)
                  lh           s1, -12(t2) #end riscv_load_store_rand_instr_stream_13
                  la           ra, region_0+838 #start riscv_load_store_rand_instr_stream_19
                  c.add        a4, gp
                  sltu         sp, s2, a6
                  ori          zero, s8, 1972
                  mulh         t0, s1, a0
                  sb           t4, 4(ra)
                  lhu          t3, -52(ra)
                  c.addi16sp   sp, -16
                  sb           t0, 27(ra)
                  c.and        a2, a3
                  lb           s8, -44(ra)
                  sb           a6, 6(ra)
                  add          a4, t2, s4
                  lbu          s3, 39(ra)
                  lbu          a7, -30(ra)
                  lbu          s11, -41(ra)
                  remu         zero, s3, s10
                  mul          a1, zero, s2
                  lbu          t0, 52(ra)
                  addi         sp, s11, -1594
                  srl          gp, gp, t6
                  c.or         s0, a3
                  c.slli       a5, 1
                  lb           s7, -15(ra) #end riscv_load_store_rand_instr_stream_19
                  la           a0, region_0+471 #start riscv_load_store_rand_instr_stream_17
                  andi         a6, a3, -1275
                  sw           gp, 9(a0)
                  or           s3, s5, ra
                  sb           s2, -14(a0)
                  sb           s3, -14(a0)
                  lbu          sp, -13(a0)
                  or           s1, a7, s3
                  lh           a1, -1(a0)
                  sb           s2, 12(a0)
                  lui          s0, 3480
                  c.nop
                  c.li         s1, 24
                  sb           a3, -4(a0)
                  sw           a2, 9(a0)
                  remu         gp, sp, s9
                  sll          t3, sp, s7
                  sh           a6, -5(a0)
                  sll          s0, s7, gp
                  lb           a5, -16(a0)
                  lbu          s7, 16(a0)
                  sb           s5, -2(a0)
                  c.nop
                  c.srai       a4, 20
                  lb           a1, 6(a0)
                  rem          t5, a7, t0
                  srai         ra, ra, 0
                  sw           s7, -11(a0)
                  lbu          a5, 8(a0)
                  srl          a1, t0, s9
                  sra          ra, a7, t4
                  sb           a7, 10(a0)
                  lb           sp, 14(a0)
                  sb           s7, -9(a0)
                  mulhsu       s11, t6, a1
                  add          s1, ra, t0
                  addi         t6, a2, 277
                  andi         s0, t1, 924
                  c.add        t6, a3
                  sb           s9, -10(a0)
                  sb           s7, -14(a0)
                  lb           sp, 12(a0)
                  lbu          ra, 2(a0) #end riscv_load_store_rand_instr_stream_17
                  la           a6, region_1+145 #start riscv_load_store_hazard_instr_stream_12
                  lbu          t6, -50(a6)
                  lbu          s7, 31(a6)
                  lbu          t3, 8(a6)
                  mulhsu       t1, a1, t2
                  c.or         a0, s0
                  lh           t6, 33(a6)
                  lhu          ra, 9(a6)
                  sw           a5, -49(a6)
                  sb           t0, -60(a6)
                  srl          sp, sp, s6
                  lbu          a5, -17(a6)
                  lbu          ra, -17(a6)
                  lh           a0, -17(a6)
                  lhu          s3, -17(a6)
                  sw           t0, 15(a6)
                  sub          t4, a4, ra
                  andi         s10, sp, -27
                  lhu          s8, 15(a6)
                  sb           a0, 12(a6) #end riscv_load_store_hazard_instr_stream_12
                  la           s5, region_1+47 #start riscv_load_store_rand_instr_stream_16
                  lhu          s11, -21(s5)
                  lbu          ra, 46(s5)
                  sb           s6, -18(s5)
                  xor          sp, a4, tp
                  srai         a2, a5, 29
                  sh           a2, -35(s5)
                  or           gp, s1, t5
                  lbu          tp, 14(s5)
                  sb           s10, -12(s5)
                  srli         t3, s2, 13
                  sb           a4, 28(s5)
                  sltiu        a0, sp, -2022
                  sb           a3, 10(s5)
                  addi         s8, a6, -1532
                  lbu          zero, 18(s5)
                  c.slli       a0, 9
                  lb           s3, 64(s5)
                  lbu          sp, 58(s5)
                  slt          s0, t0, s11
                  sb           s6, 13(s5)
                  lb           tp, 16(s5)
                  mul          a7, ra, s6
                  sb           t4, -26(s5)
                  c.srai       a2, 1
                  slti         sp, s3, 1038
                  c.sub        a1, a5
                  c.li         a2, 29
                  sh           t6, 43(s5)
                  sltiu        ra, t6, -1711
                  slti         t6, s3, -561
                  c.addi4spn   s0, sp, 592
                  c.mv         s8, s4
                  lh           tp, 11(s5)
                  rem          s10, sp, a2
                  xor          t0, a4, s7
                  add          s8, t5, zero
                  sh           s6, -41(s5)
                  andi         s9, s3, 44
                  sb           s9, -16(s5)
                  c.addi16sp   sp, -16
                  sb           t4, 49(s5)
                  lbu          s7, 45(s5)
                  c.nop
                  sltiu        t4, a1, 1381
                  sh           s3, 13(s5)
                  add          s0, a1, a0
                  lbu          s10, 51(s5)
                  sw           gp, 13(s5) #end riscv_load_store_rand_instr_stream_16
                  la           t2, region_1+1334 #start riscv_load_store_rand_instr_stream_8
                  c.srli       a2, 24
                  c.sub        a2, a2
                  sh           sp, 10(t2)
                  srli         t0, a3, 8
                  c.addi       a7, 1
                  ori          s5, gp, -556
                  c.andi       a4, 4
                  c.nop
                  lbu          a2, 29(t2)
                  c.or         a4, a5
                  lb           a5, 43(t2)
                  sltu         a1, s6, s6
                  mul          gp, a6, gp
                  xori         gp, s8, 191
                  sub          ra, s9, s1
                  andi         a0, ra, -1636
                  or           s3, s7, s2
                  lbu          ra, 13(t2)
                  sb           t6, -39(t2)
                  mulhu        t4, t0, t0
                  lbu          a2, 35(t2)
                  add          a1, a0, t5
                  c.and        a2, a3
                  lbu          s8, 56(t2)
                  lhu          gp, -42(t2)
                  sb           s10, 56(t2)
                  nop
                  sb           t0, 23(t2)
                  lbu          ra, -7(t2)
                  lbu          s7, -55(t2)
                  andi         s9, s1, 1266
                  c.andi       a1, -1
                  c.and        a4, a0
                  addi         t3, s1, -994
                  c.mv         a5, a2
                  lhu          a0, 60(t2) #end riscv_load_store_rand_instr_stream_8
                  la           sp, region_0+46 #start riscv_load_store_hazard_instr_stream_19
                  sb           a3, 795(sp)
                  c.srli       a1, 30
                  srl          a5, tp, s8
                  lb           a4, 795(sp)
                  lh           tp, 916(sp)
                  lhu          a6, 916(sp)
                  sb           gp, 916(sp)
                  lh           a1, 916(sp)
                  lbu          zero, 227(sp)
                  lbu          zero, 227(sp)
                  lb           s8, 227(sp)
                  sb           s1, 227(sp)
                  lbu          s0, 227(sp)
                  sb           s10, 227(sp)
                  lb           t4, 227(sp)
                  c.sub        a1, s0
                  lui          a3, 527624
                  lb           a0, 227(sp)
                  lh           gp, 1630(sp) #end riscv_load_store_hazard_instr_stream_19
                  la           sp, region_1+1322 #start riscv_load_store_rand_instr_stream_15
                  lb           s1, 104(sp)
                  lb           tp, 149(sp)
                  srl          t3, a1, t4
                  lui          t4, 158881
                  lbu          a5, 229(sp)
                  lb           t2, 38(sp)
                  sltu         a6, t2, t2
                  slli         t6, zero, 8
                  c.mv         a5, s2
                  c.add        s0, a2
                  c.mv         s8, tp
                  lhu          s10, -22(sp)
                  srl          s8, s8, s11
                  c.add        s10, t2
                  lb           a6, 53(sp)
                  sltiu        a1, t3, -600
                  add          s5, s0, t5
                  c.lui        s3, 23
                  lb           t2, 93(sp)
                  c.srai       a0, 27
                  lh           t5, 168(sp)
                  lbu          t4, 255(sp)
                  sh           s10, -170(sp)
                  sb           a1, 119(sp)
                  sb           s10, 209(sp) #end riscv_load_store_rand_instr_stream_15
                  la           a4, region_0+1010 #start riscv_load_store_hazard_instr_stream_14
                  lbu          t1, -11(a4)
                  lb           s0, -11(a4)
                  lhu          s7, 2(a4)
                  lhu          tp, 0(a4)
                  sb           s0, -7(a4)
                  lbu          a7, -4(a4)
                  sh           a1, -4(a4)
                  sh           s5, 16(a4)
                  rem          t2, a2, a3
                  sh           tp, -16(a4)
                  c.addi4spn   a0, sp, 272
                  sltiu        s9, a6, 63
                  lb           t1, -16(a4)
                  lbu          zero, 5(a4)
                  divu         s3, a1, s6
                  sb           a4, 5(a4)
                  sb           a1, -5(a4)
                  lbu          s8, 5(a4)
                  sb           gp, 6(a4)
                  c.li         a6, -1
                  lbu          t6, 6(a4)
                  lb           s5, -3(a4)
                  lb           t5, 11(a4)
                  lbu          ra, 11(a4) #end riscv_load_store_hazard_instr_stream_14
                  la           a0, region_0+1171 #start riscv_load_store_rand_instr_stream_14
                  sb           a1, -38(a0)
                  c.nop
                  c.nop
                  sb           gp, -62(a0)
                  lbu          a2, 41(a0)
                  xori         s9, s5, -510
                  sb           s9, 14(a0)
                  xor          a1, s6, t0
                  lbu          t3, 62(a0)
                  slli         s8, t2, 5
                  c.addi4spn   a5, sp, 320
                  lhu          s5, 13(a0)
                  lbu          a4, 16(a0)
                  mulhu        t2, ra, s2
                  sb           a7, -56(a0)
                  mulhsu       gp, s10, a6
                  sb           a5, -48(a0)
                  srai         a5, s2, 6
                  div          t6, t1, gp
                  sb           s3, 39(a0)
                  rem          sp, gp, s2
                  sb           a4, 18(a0)
                  sb           s2, -21(a0)
                  slli         t2, t1, 12
                  c.or         s1, a1
                  lbu          s5, 60(a0)
                  divu         t6, a6, s4
                  sb           a7, -38(a0)
                  andi         t4, s8, 899
                  xori         t1, s11, 1394
                  c.slli       a5, 30
                  lhu          t0, -25(a0)
                  lb           a1, 24(a0)
                  c.add        s10, s2
                  c.lui        t1, 6
                  c.andi       a5, 12
                  lhu          s3, 35(a0)
                  c.lui        t2, 19
                  or           t1, s0, s1
                  lbu          s10, -2(a0)
                  lb           a4, 61(a0)
                  nop
                  sb           s6, 44(a0) #end riscv_load_store_rand_instr_stream_14
                  la           a4, region_0+1323 #start load_store_instr_stream_0
                  la           s7, region_0+1664 #start load_store_instr_stream_2
                  sb           s3, -3(a4)
                  la           t4, region_0+169 #start load_store_instr_stream_3
                  lhu          a5, 256(s7)
                  lb           a5, -2(a4)
                  sb           s3, 253(s7)
                  lbu          t6, 214(s7)
                  lhu          tp, 145(t4)
                  la           s8, region_0+136 #start load_store_instr_stream_4
                  la           t0, region_0+626 #start load_store_instr_stream_1
                  lhu          a1, -112(t0)
                  lh           ra, -9(a4)
                  lbu          a6, 29(s8)
                  lb           a1, 65(s8)
                  sh           t0, 135(t4)
                  lbu          zero, -184(s7)
                  lb           t3, 16(a4)
                  lbu          a3, 14(t0)
                  lb           s10, 0(a4)
                  lhu          s3, -42(t0)
                  lhu          t5, -162(t0)
                  lb           ra, 38(t4)
                  lbu          a5, -50(s8)
                  lb           s9, 169(s8)
                  lb           t1, 0(a4)
                  lhu          sp, 126(t0) #end load_store_instr_stream_1
                  lbu          t2, 57(s8)
                  lbu          a7, -6(s7)
                  sb           a1, 36(t4)
                  lb           tp, 2(a4)
                  lb           s5, 7(a4)
                  lb           ra, 79(s8)
                  lb           s11, -58(t4) #end load_store_instr_stream_3
                  lb           s9, 39(s8)
                  lb           ra, 6(a4)
                  sb           t5, -17(s8) #end load_store_instr_stream_4
                  sw           s11, -208(s7)
                  lbu          t2, 174(s7) #end load_store_instr_stream_2
                  sb           a3, -2(a4) #end load_store_instr_stream_0
                  la           sp, region_1+1508 #start riscv_load_store_hazard_instr_stream_4
                  lbu          a5, -40(sp)
                  addi         t2, t2, -76
                  sh           ra, 26(sp)
                  sb           t4, -5(sp)
                  lhu          t5, 6(sp)
                  sb           s6, 10(sp)
                  lbu          s0, -62(sp)
                  lh           t3, 54(sp)
                  sh           gp, 54(sp)
                  sb           s9, -11(sp)
                  c.lwsp       a7, 36(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_0+108 #start riscv_load_store_hazard_instr_stream_20
                  mulh         tp, s2, t1
                  lh           a7, 1604(sp)
                  sh           a7, 1604(sp)
                  sh           s9, 1604(sp)
                  c.andi       a0, -1
                  srli         a0, sp, 24
                  sh           t0, 1604(sp)
                  lh           t3, 1604(sp)
                  lb           a5, 1604(sp)
                  lh           s1, 1604(sp)
                  sb           gp, 1604(sp)
                  c.addi       ra, 4
                  slti         s3, a6, -1242
                  lh           t4, 1604(sp)
                  lb           t4, 1604(sp)
                  lhu          s7, 1604(sp)
                  lw           t0, 1604(sp)
                  lhu          a0, 1604(sp)
                  sw           a1, 1604(sp)
                  lh           a0, 1604(sp)
                  lhu          t1, 1604(sp) #end riscv_load_store_hazard_instr_stream_20
                  la           a7, region_0+1771 #start riscv_load_store_rand_instr_stream_1
                  lbu          t5, -10(a7)
                  c.li         a0, -1
                  lb           tp, -60(a7)
                  srli         ra, tp, 28
                  sb           t6, -46(a7)
                  mul          s11, s0, s10
                  c.mv         t4, s0
                  lbu          s8, 7(a7)
                  addi         zero, t5, 379
                  slli         a1, sp, 10
                  c.slli       t2, 12
                  lbu          s7, -19(a7)
                  sll          a1, a0, t6
                  divu         a3, t3, a6
                  srai         a5, t4, 13
                  sh           a4, -31(a7)
                  srl          s11, s10, s1
                  lbu          gp, -64(a7)
                  sh           t1, 31(a7)
                  lb           sp, -64(a7)
                  c.srli       a3, 3
                  lbu          s5, -26(a7)
                  lbu          s1, -44(a7)
                  lbu          s8, -28(a7)
                  c.li         s10, 1
                  lbu          s10, -8(a7)
                  sub          s5, s0, a3
                  lhu          a5, 49(a7)
                  sb           zero, 34(a7)
                  lbu          a4, -53(a7)
                  xori         a0, t5, -813
                  sh           s11, -47(a7)
                  lbu          a6, -30(a7)
                  sb           s1, -14(a7)
                  c.xor        a5, a3
                  srl          s11, a1, s6
                  lb           a1, 5(a7) #end riscv_load_store_rand_instr_stream_1
                  c.mv         a2, t0
                  beq          a1, s11, 5f
                  nop
                  bge          zero, sp, 21f
                  blt          zero, a5, 12f
5:                xori         s11, t3, -717
                  add          sp, a0, s10
                  slli         t5, sp, 1
                  remu         sp, t0, a3
                  divu         ra, t5, t2
                  xor          a2, sp, gp
                  remu         t0, t4, s5
12:               remu         ra, a3, s3
                  bne          zero, s4, 16f
                  c.slli       s0, 14
                  sra          t6, s7, t3
16:               c.lui        ra, 8
                  c.beqz       a2, 22f
                  srli         ra, gp, 3
                  sltiu        t3, t6, -1314
                  c.lui        s5, 2
21:               c.srli       a3, 15
22:               bgeu         zero, sp, 41f
                  rem          a3, s6, a2
                  lui          t3, 687413
                  c.and        s0, a3
                  mulh         a4, t2, t6
                  add          t6, t1, zero
                  c.addi       t4, -1
                  beq          a6, ra, 42f
                  sltiu        s1, s9, -1964
                  beq          s7, a1, 37f
                  sltu         s11, t6, t6
                  c.andi       a2, 5
                  divu         a6, t6, a5
                  mulhu        t4, t5, t1
                  bge          a7, gp, 44f
37:               c.mv         s8, s4
                  c.beqz       a2, 40f
                  c.or         a1, s0
40:               beq          s10, a0, 57f
41:               slt          tp, zero, s0
42:               slti         t3, s2, -199
                  nop
44:               c.and        a0, a5
                  sltu         sp, s6, a6
                  and          t5, t1, s0
                  bgeu         a3, t0, 56f
                  c.bnez       s0, 49f
49:               sub          s9, a5, a4
                  andi         s3, gp, -618
                  la           sp, region_1+926 #start riscv_load_store_hazard_instr_stream_7
                  sltu         s9, s2, zero
                  sb           zero, 51(sp)
                  lb           tp, 51(sp)
                  lb           ra, 51(sp)
                  sb           t4, 51(sp)
                  lb           t3, 51(sp)
                  sltiu        s5, s6, 1447
                  sb           a3, 51(sp)
                  c.add        t2, s4
                  mulhu        a0, a2, s6
                  lbu          t1, 51(sp)
                  lbu          s0, 51(sp)
                  lbu          t0, 51(sp)
                  lb           s10, 51(sp) #end riscv_load_store_hazard_instr_stream_7
                  or           a7, s5, t1
                  bltu         a5, t1, 64f
                  bne          t6, s3, 65f
                  sltiu        a7, t2, 1316
                  c.or         a3, a4
56:               bne          a2, s2, 75f
57:               srl          t5, t6, sp
                  mulhsu       s0, s7, s4
                  c.li         tp, 21
                  divu         s1, t4, s8
                  nop
                  mulhu        s9, s3, s9
                  c.slli       t3, 16
64:               or           s8, s7, a6
65:               bge          t3, t4, 75f
                  c.li         tp, -1
                  mulhu        t3, a0, a5
                  bltu         s3, sp, 74f
                  andi         s8, s8, -300
                  addi         gp, s3, 1154
                  bltu         a6, s0, 79f
                  xor          s11, a7, a1
                  nop
74:               or           a2, a4, s6
75:               add          a7, a3, s4
                  c.bnez       a3, 81f
                  bge          a4, s1, 80f
                  mulhu        t3, s7, s9
79:               bge          s5, a6, 98f
80:               andi         a6, a4, -724
81:               addi         s10, tp, -1117
                  c.addi       s1, -1
                  sra          zero, s6, t1
                  rem          a6, s6, a7
                  blt          t2, s9, 103f
                  c.add        a6, gp
                  c.addi4spn   s0, sp, 176
                  sub          t5, tp, tp
                  c.srli       a5, 9
                  sltu         t6, t0, a6
                  c.li         s0, 22
                  srli         gp, t4, 17
                  c.and        s0, a3
                  srai         s8, a0, 2
                  div          s8, s1, t6
                  slt          a0, a2, a0
                  beq          s6, s6, 98f
98:               bgeu         s0, s0, 109f
                  remu         t2, s8, s9
                  slt          s5, t3, s5
                  mulh         t2, s0, sp
                  bne          s8, t5, 111f
103:              c.mv         t3, a3
                  remu         ra, t5, gp
                  slli         s9, tp, 15
                  slti         gp, a6, 1141
                  mulh         zero, a7, s0
                  c.li         s11, -1
109:              c.srli       s1, 1
                  bge          s5, s5, 116f
111:              c.add        t4, t0
                  or           a3, s2, t0
                  c.andi       a3, 28
                  c.nop
                  slli         a7, t5, 18
116:              bltu         a4, zero, 121f
                  add          s5, tp, a5
                  or           a7, s6, s5
                  c.srli       a3, 25
                  srai         s5, s11, 26
121:              lui          zero, 1002523
                  add          s0, s6, a0
                  sll          a2, s11, s1
                  c.lui        a4, 6
                  c.mv         a7, s11
                  mulhu        a7, a5, s10
                  nop
                  divu         t1, zero, t2
                  rem          a4, a1, t0
                  c.nop
                  xori         a0, s4, 2040
                  c.andi       a1, -1
                  addi         sp, s1, -735
                  c.bnez       a2, 141f
                  sra          s0, a7, t5
                  auipc        t1, 730499
                  c.beqz       s1, 150f
                  divu         s8, sp, s8
                  nop
                  rem          s5, t2, s0
                  nop
                  c.or         a4, s0
                  nop
                  c.addi4spn   a5, sp, 752
sub_1_j2:         jal          ra, sub_2 #jump sub_1 -> sub_2
                  bge          t6, sp, 144f
                  c.add        ra, s8
                  c.add        s11, sp
141:              c.lui        s7, 1
                  nop
                  sra          tp, t3, s7
144:              or           t0, t1, ra
                  c.bnez       s0, 154f
                  c.addi16sp   sp, 464
                  c.addi16sp   sp, 176
                  c.or         a1, a4
                  c.beqz       a5, 167f
150:              c.slli       sp, 4
                  c.li         s1, 6
                  c.addi16sp   sp, 480
                  mul          a6, s5, s9
154:              c.sub        a4, s0
                  c.beqz       a2, 160f
                  divu         a4, s2, sp
                  nop
                  c.beqz       a1, 166f
                  c.xor        a4, s0
160:              bltu         sp, s5, 173f
                  rem          t5, s2, s0
                  add          ra, s0, t6
                  bgeu         t1, s5, 182f
                  mulhsu       s0, a0, t6
                  lui          tp, 822901
166:              c.nop
167:              mul          s8, zero, a4
                  c.xor        a5, a2
                  mulhu        a3, a5, s3
                  c.and        s0, a0
                  rem          t2, t1, ra
                  sll          a7, a4, s4
173:              auipc        t2, 504016
                  divu         gp, t2, a3
                  mulhsu       a3, gp, sp
                  srl          s11, ra, s3
                  mulhu        a3, s8, s8
                  sltu         s11, s6, s5
                  slti         a2, tp, -956
                  c.beqz       a0, 187f
                  mulh         ra, s5, t3
182:              mulhu        a5, s7, t1
                  andi         a5, gp, -91
                  rem          a0, s6, s9
                  and          s5, tp, a4
                  c.and        a0, a2
187:              bgeu         a6, t0, 192f
                  c.addi16sp   sp, -16
                  c.mv         t4, a2
                  lui          s7, 905554
                  mulhsu       sp, a2, s7
192:              lui          a4, 1043758
                  c.bnez       a0, 205f
                  ori          t4, s3, -1670
                  addi         s10, s7, -1948
                  sll          s11, t2, t2
                  c.xor        a4, a5
                  srli         tp, s8, 28
                  xori         a5, s6, -1821
                  c.beqz       s1, 205f
                  mul          s5, ra, a7
                  c.andi       a2, 18
                  c.li         t5, -1
                  lui          a4, 845681
205:              and          a4, t6, tp
                  slt          a4, a3, t1
                  sltu         s0, s1, t1
                  ori          s8, t6, -1532
                  c.andi       s0, 12
                  mulhsu       a7, s5, s1
                  slli         gp, sp, 4
                  blt          tp, a6, 215f
                  andi         t1, s6, 1772
                  rem          s9, a7, a0
215:              c.bnez       a4, 226f
                  srai         a6, s11, 16
                  c.or         s1, s0
                  rem          a4, s1, a5
                  bgeu         t1, a7, 227f
                  sltiu        s11, s6, -648
                  and          a1, s3, t3
                  c.add        s3, s0
                  srli         t4, s10, 1
                  mulh         t1, a2, sp
                  c.addi       t3, 22
226:              bge          s7, s7, 236f
227:              mul          a1, t0, t0
                  mul          s5, a0, a4
                  bltu         s1, a1, 241f
                  beq          s7, t3, 243f
                  rem          a1, s4, t1
                  mulhsu       t0, t3, t5
                  mulhsu       s7, t5, s2
                  sltiu        t5, s5, -480
                  c.xor        a3, s0
236:              sltu         s0, a6, s10
                  bne          a7, t2, 239f
                  c.sub        s0, s0
239:              c.mv         gp, t5
                  bge          sp, s2, 241f
241:              c.or         s0, a5
                  srl          t1, s1, t3
243:              c.andi       a3, -1
                  blt          s6, t0, 263f
                  ori          s10, s8, 172
                  beq          s4, a0, 264f
                  nop
                  divu         s8, t0, s10
                  beq          a0, sp, 252f
                  mulhsu       s7, zero, a7
                  remu         s5, t5, s8
252:              lui          s1, 421935
                  c.addi4spn   a3, sp, 864
                  and          gp, ra, a1
                  bltu         s8, t5, 259f
                  c.add        t0, s3
                  mulhu        s3, s7, t2
                  ori          a5, gp, 1842
259:              andi         t2, a4, 588
                  mulhu        s10, a5, s9
                  bltu         a5, a4, 269f
                  la           t2, region_1+754 #start riscv_load_store_hazard_instr_stream_3
                  divu         a3, a7, s6
                  lbu          s7, -212(t2)
                  lh           s3, -212(t2)
                  sh           s6, -212(t2)
                  mulhsu       a5, s3, a0
                  sb           t2, -212(t2)
                  and          s0, s10, s10
                  lhu          t4, -212(t2)
                  lh           s8, -212(t2)
                  lbu          t5, -212(t2)
                  lh           a2, -212(t2)
                  c.add        a0, s0
                  lh           tp, -212(t2)
                  lbu          t1, -212(t2)
                  sh           t6, -212(t2)
                  sb           t1, -212(t2)
                  lb           t1, 168(t2)
                  lhu          t3, 168(t2)
                  sh           s0, 168(t2)
                  lhu          tp, 168(t2)
                  lbu          s10, 168(t2)
                  sh           s0, 168(t2)
                  sh           a7, 168(t2)
                  lbu          t4, 168(t2) #end riscv_load_store_hazard_instr_stream_3
                  c.beqz       a0, 268f
263:              slt          t6, a4, t2
264:              c.andi       a1, 9
                  slti         a3, sp, 849
                  bltu         s11, a5, 267f
267:              addi         ra, s11, 1215
268:              c.addi16sp   sp, -16
269:              or           t2, s0, t6
                  c.srli       a5, 31
                  div          a3, sp, t1
                  bltu         s7, ra, 289f
                  c.add        s9, t4
                  c.addi4spn   s1, sp, 592
                  c.sub        a5, a4
                  div          ra, t4, gp
                  nop
                  andi         a0, sp, -1930
                  c.li         a7, 1
                  srl          a0, t0, s0
                  mul          a7, gp, ra
                  sltiu        t3, a2, 742
                  c.andi       a1, -1
                  c.li         s8, -1
                  bge          a4, gp, 294f
                  c.mv         s5, a6
                  sltiu        a5, a7, 509
                  c.xor        s1, s0
289:              divu         t4, t3, s8
                  sll          t6, t5, sp
                  la           t6, region_1+590 #start load_store_instr_stream_3
                  la           s11, region_1+715 #start load_store_instr_stream_0
                  la           s3, region_1+1553 #start load_store_instr_stream_2
                  lb           sp, -40(s3)
                  lh           t4, 879(s11)
                  lhu          t4, 831(s11)
                  la           s7, region_1+375 #start load_store_instr_stream_1
                  lbu          a6, -232(t6)
                  lb           a1, 50(s3)
                  sb           t5, -13(t6)
                  lb           t0, -119(t6)
                  lb           t2, -64(s3)
                  sh           t1, -150(t6)
                  sb           s3, 49(s11)
                  sh           s9, 7(s3)
                  sb           s0, 7(s7)
                  sb           t2, 20(s3)
                  lbu          tp, 4(s7)
                  lbu          t4, 933(s11)
                  lb           a7, 60(t6)
                  lb           a3, 0(s7)
                  sb           tp, 680(s11)
                  lbu          a2, -12(s3)
                  sb           a7, 11(s7)
                  sw           a6, 11(s3)
                  lh           t0, 198(t6)
                  lb           s0, 8(s7)
                  lh           s1, -72(t6)
                  lhu          s5, -11(s3)
                  sh           t5, -5(s7)
                  sb           t3, -416(s11)
                  lhu          a6, 3(s7)
                  lbu          ra, -143(t6)
                  sb           s1, -11(s7)
                  lh           tp, -137(s11)
                  lbu          s5, 60(s3) #end load_store_instr_stream_2
                  lh           a0, 84(t6) #end load_store_instr_stream_3
                  sh           a5, -11(s7) #end load_store_instr_stream_1
                  lhu          a7, -353(s11) #end load_store_instr_stream_0
                  c.beqz       s0, 297f
                  ori          s9, s5, -259
                  c.or         a5, s1
294:              srai         s3, s8, 21
                  bge          s4, t3, 314f
                  blt          t2, a5, 299f
297:              div          a1, zero, t2
                  c.slli       t2, 20
299:              nop
                  addi         gp, s5, -811
                  addi         s7, zero, -1332
                  mul          s7, s8, t5
                  c.nop
                  srli         t0, a6, 7
                  bge          s7, a4, 317f
                  bne          t1, t5, 307f
307:              c.sub        a0, s0
                  slli         s8, a1, 31
                  sll          t2, t5, a3
                  c.xor        a0, s0
                  c.mv         s8, t4
                  lui          s5, 547635
                  divu         s0, s6, a1
314:              mulh         tp, a5, gp
                  rem          a2, s7, s3
                  bgeu         ra, a4, 325f
317:              xori         a3, a3, 370
                  bgeu         t4, tp, 323f
                  c.slli       a0, 19
                  sltiu        t4, t5, 887
                  sltu         t0, t5, a5
                  xor          s8, a7, t6
323:              slli         a5, s2, 1
                  c.bnez       s1, 329f
325:              xori         s7, s5, 332
                  c.and        a2, a1
                  slti         a2, s9, -308
                  srl          tp, zero, t1
329:              c.addi16sp   sp, 80
                  sra          s7, a5, t5
                  srl          s3, a4, s4
                  blt          t6, a1, 343f
                  xori         t1, s8, -1978
                  bge          s10, a3, 352f
                  c.andi       a4, -1
                  divu         t3, a1, s1
                  slli         a3, t6, 2
                  c.addi16sp   sp, 224
                  div          a5, s6, a5
                  c.andi       a5, 16
                  c.addi       s7, -1
                  and          s8, s4, t5
343:              mul          s0, a0, t5
                  c.addi4spn   s0, sp, 992
                  c.lui        s8, 4
                  sltiu        t2, sp, 647
                  sll          s3, ra, s0
                  mulh         s10, a6, s11
                  c.li         s9, -1
                  bne          s9, s10, 369f
                  bltu         s7, t3, 359f
352:              c.mv         tp, s3
                  lui          t4, 930510
                  mulhsu       s11, s5, s7
                  mulhu        s8, s10, s8
                  c.srai       a5, 4
                  c.xor        a4, a5
                  blt          ra, s9, 362f
359:              remu         sp, zero, gp
                  c.xor        a5, s0
                  slli         s10, tp, 20
362:              blt          t2, gp, 374f
                  c.nop
                  c.addi16sp   sp, 288
                  c.xor        a2, a0
                  c.lui        s8, 16
                  srai         s5, s2, 8
                  and          s8, tp, t5
369:              c.srli       a0, 21
                  sub          s9, zero, t5
                  rem          a4, s1, a6
                  bgeu         t3, t1, 377f
                  c.sub        a5, s0
374:              add          zero, s1, t0
                  c.xor        a5, a3
                  c.li         s3, -1
377:              c.bnez       a4, 390f
                  divu         sp, tp, s10
                  c.addi       s1, -1
                  sra          t0, s7, s3
                  srai         t2, a1, 19
                  mulhsu       sp, s3, s0
                  c.beqz       s0, 393f
                  ori          s10, a5, 826
                  slt          s7, zero, t5
                  or           s9, s4, s7
                  c.srai       s1, 3
                  c.and        a3, a3
                  c.lui        s10, 12
390:              c.beqz       s1, 409f
                  nop
                  c.xor        a5, s0
393:              slti         s8, a2, 2016
                  c.or         a2, s0
                  and          a1, s6, t2
                  c.addi       s3, 31
                  ori          a1, gp, 1922
                  c.srli       a1, 9
                  ori          t6, s3, 359
                  c.or         s1, a2
                  mul          a7, a4, s6
                  sltu         a1, a3, s5
                  c.addi16sp   sp, 48
sub_1_j3:         jal          ra, sub_3 #jump sub_1 -> sub_3
                  xor          a1, a3, t6
                  c.add        t1, s10
                  c.srli       a2, 7
                  addi         tp, tp, 929
                  slli         t1, a5, 11
                  srl          a7, t1, a5
                  sltiu        a1, tp, 1436
                  sra          s5, a5, s0
                  c.li         s9, 6
                  c.sub        a2, s0
                  c.bnez       a0, 426f
409:              bgeu         s6, zero, 411f
                  xor          zero, a7, s0
411:              c.srai       a0, 16
                  c.addi16sp   sp, 96
                  or           a4, s9, a5
                  divu         s3, t3, t1
                  div          t0, t0, s1
                  slli         gp, s7, 20
                  mulhu        a1, sp, zero
                  c.srai       s0, 1
                  c.slli       a5, 26
                  divu         t4, t6, t2
                  or           sp, tp, zero
                  c.addi4spn   s1, sp, 432
                  c.slli       t0, 23
                  sra          s7, s11, t2
                  xor          s11, s0, s5
426:              slli         s3, s6, 16
                  blt          s2, a0, 433f
                  c.add        tp, t2
                  c.srli       a3, 21
                  sra          t0, s7, a5
                  c.li         s8, 23
                  div          a7, s4, a1
433:              c.or         a1, a2
                  addi         s11, a7, -1976
                  c.srli       a3, 6
                  c.addi16sp   sp, -16
                  bge          tp, s9, 450f
                  ori          t3, t4, 105
                  bgeu         a3, a0, 445f
                  beq          a3, s8, 448f
                  div          t2, t0, s0
                  slli         t3, tp, 7
                  c.addi4spn   a4, sp, 880
                  c.or         s1, s0
445:              bne          s2, t5, 451f
                  beq          a7, s1, 465f
                  sra          t3, a5, t2
448:              sub          sp, s1, t6
                  mulhu        t5, a2, ra
450:              mul          tp, a3, t2
451:              bltu         s6, a1, 459f
                  beq          s2, ra, 461f
                  c.or         a2, s1
                  srli         s11, s4, 31
                  bgeu         s0, a0, 472f
                  mulh         a3, zero, s11
                  c.slli       a6, 19
                  c.nop
459:              c.xor        a5, s1
                  c.andi       a0, -1
461:              slt          s9, t5, s2
                  slli         t1, s1, 19
                  div          t1, s6, a7
                  bge          s7, t0, 471f
465:              c.srai       a0, 28
                  c.addi4spn   a1, sp, 784
                  c.addi4spn   a1, sp, 288
                  slli         s5, gp, 10
                  slt          a4, s3, s9
                  sub          s7, zero, s3
471:              c.or         a3, a5
472:              addi         sp, t3, -1225
                  beq          s11, t5, 474f
474:              xori         s3, t0, 1361
                  div          a2, a7, s3
                  add          tp, a6, s10
                  slt          t3, zero, s4
                  c.mv         t4, s0
                  mulhsu       zero, a0, s3
                  c.bnez       a0, 483f
                  addi         zero, t5, -1895
                  blt          s7, a3, 483f
483:              auipc        t4, 189593
                  lui          a5, 809975
                  c.nop
                  nop
                  bge          t5, s0, 492f
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, -16
                  c.addi       s7, 10
                  lui          a2, 348165
492:              mulh         a4, s1, s9
                  addi         s1, s5, 1901
                  c.bnez       a2, 500f
                  c.andi       a5, -1
                  sra          a7, s3, t4
                  beq          a6, ra, 500f
                  c.bnez       a3, 507f
                  c.xor        a3, a1
500:              c.nop
                  bltu         t6, ra, 505f
                  div          t2, t4, s6
                  andi         t0, a3, 257
                  andi         t1, a5, 960
505:              c.srai       a1, 2
                  mulhsu       s8, s5, t3
507:              slli         gp, a1, 12
                  sra          s11, a3, a3
                  c.addi       t5, -1
                  c.bnez       a0, 513f
                  c.nop
                  srl          s3, s4, s7
513:              bltu         t5, a2, 526f
                  c.mv         s10, t0
                  c.srai       a2, 22
                  addi         a2, s4, 1027
                  c.srli       a0, 23
                  slli         s9, t4, 30
                  c.beqz       a4, 530f
                  c.xor        a2, s1
                  beq          t2, a7, 530f
                  sll          zero, s4, s8
                  ori          s3, s4, -609
                  blt          a6, s7, 530f
                  ori          s3, zero, 1182
526:              remu         a4, t3, a2
                  lui          a7, 805333
                  c.sub        s1, a2
                  c.bnez       s0, 530f
530:              c.nop
                  c.addi       gp, -1
                  lw           ra, 4(s6)
                  and          a4, s10, a0
                  c.srai       a2, 17
                  addi         s6, s6, 52
                  c.addi4spn   a2, sp, 976
                  mul          zero, s3, gp
                  mulhsu       t2, s8, s6
                  srai         gp, tp, 18
                  remu         s8, a1, a1
                  xori         t2, t1, 1241
2002:             addi x14, x1, 1
2002:             c.jalr x14
sub_4:            lui          s10, 839572
                  addi         s6, s6, -16
                  srli         a1, s3, 0
                  div          s11, tp, sp
                  sw           ra, 4(s6)
                  xor          s11, s6, s11
                  auipc        t3, 640722
                  sltiu        s8, a3, 827
                  bge          t4, s7, sub_4_j6 #branch to jump instr
                  lui          a2, 1042896
                  mulhu        t3, s3, s3
                  rem          s10, t5, s8
                  mulhsu       s10, zero, s11
                  sltu         a6, a0, s2
                  div          t5, s0, t5
                  c.slli       sp, 1
sub_4_j6:         jal          ra, sub_5 #jump sub_4 -> sub_5
                  sra          s7, s4, t4
                  c.lui        s10, 10
                  sltu         s8, a0, s11
                  mulhsu       t5, a1, a7
                  c.lui        s7, 7
                  c.andi       s1, -1
                  c.andi       s1, -1
                  bltu         s9, s11, 10f
                  c.andi       a0, -1
                  c.sub        s0, s0
10:               c.srai       a4, 26
                  c.srai       a3, 2
                  slti         a7, sp, 1129
                  c.srli       a5, 2
                  lui          s3, 666984
                  xor          zero, s4, s9
                  lw           ra, 4(s6)
                  c.nop
                  addi         s6, s6, 16
                  andi         s5, a6, 189
                  c.srli       a2, 8
                  c.srli       a5, 1
39:               addi x15, x1, 0
39:               c.jalr x15
sub_5:            c.srai       a2, 6
                  srai         a7, s7, 23
                  c.lui        t2, 2
                  c.srli       s1, 28
                  blt          s4, t0, sub_5_stack_p
                  c.srai       s1, 10
                  auipc        t5, 407140
sub_5_stack_p:    addi         s6, s6, -48
                  slli         a5, ra, 26
                  sw           ra, 4(s6)
                  c.slli       s0, 19
                  la           s8, region_0+1451 #start riscv_load_store_hazard_instr_stream_0
                  lh           t3, -13(s8)
                  sll          s1, a6, s7
                  sh           s5, -13(s8)
                  srli         s7, s0, 14
                  sh           s1, -13(s8)
                  lb           t4, 12(s8)
                  sb           s0, 12(s8)
                  c.and        a2, a0
                  c.addi       a5, -1
                  lbu          t4, -16(s8)
                  lb           zero, -12(s8)
                  lb           a4, 4(s8)
                  c.mv         a5, t4
                  lb           t1, 4(s8)
                  sb           t6, 4(s8)
                  srl          s7, t6, s10
                  sb           s9, 4(s8)
                  lbu          t3, 10(s8)
                  lb           t5, 10(s8)
                  lb           a3, 12(s8)
                  lbu          s3, 12(s8)
                  sltiu        t1, s4, 1435
                  lbu          a6, 13(s8)
                  lb           s0, 12(s8)
                  sb           s10, -16(s8)
                  sb           t5, -16(s8)
                  sw           t2, 9(s8) #end riscv_load_store_hazard_instr_stream_0
                  la           t2, region_1+1219 #start riscv_load_store_hazard_instr_stream_4
                  sub          t6, t6, t4
                  lh           t5, 11(t2)
                  xori         t3, s8, -2012
                  divu         ra, s9, t3
                  lb           gp, 11(t2)
                  c.slli       t1, 4
                  mul          s9, s0, gp
                  lb           s1, -5(t2)
                  lbu          zero, -5(t2)
                  sw           t3, -15(t2)
                  lhu          s11, -15(t2)
                  lbu          a5, -2(t2)
                  sb           a0, 1(t2)
                  lh           a0, 11(t2)
                  div          s8, t1, s0
                  lbu          s10, 11(t2)
                  lb           s1, 11(t2)
                  lh           s5, 11(t2) #end riscv_load_store_hazard_instr_stream_4
                  la           a6, region_0+1814 #start riscv_load_store_hazard_instr_stream_3
                  lhu          a7, 40(a6)
                  mul          s7, t5, t6
                  sh           gp, 40(a6)
                  lbu          t4, 147(a6)
                  sb           a5, -79(a6)
                  lbu          t6, 31(a6)
                  lb           gp, 31(a6)
                  c.add        t6, t5
                  lb           t3, -253(a6)
                  c.add        s9, s11
                  sb           a0, -253(a6)
                  sb           s11, -253(a6)
                  sb           s10, -253(a6)
                  c.nop
                  lbu          s5, 115(a6)
                  lbu          a4, 115(a6)
                  sb           a4, 115(a6)
                  lb           tp, 115(a6)
                  lbu          s9, 115(a6)
                  lbu          a2, -133(a6)
                  sb           a2, -231(a6) #end riscv_load_store_hazard_instr_stream_3
                  la           sp, region_1+939 #start riscv_load_store_rand_instr_stream_17
                  c.lui        s8, 22
                  c.srli       a1, 12
                  c.nop
                  sh           t4, 3(sp)
                  lbu          a3, 9(sp)
                  c.sub        a5, a2
                  andi         s11, t6, 292
                  lh           s11, 1(sp)
                  auipc        s1, 514736
                  srl          t4, t0, a0
                  lhu          t3, 1(sp)
                  c.or         a1, a0
                  lbu          a5, 8(sp)
                  c.nop
                  sll          a6, sp, a4
                  remu         s10, s7, sp
                  sb           tp, 11(sp)
                  lb           s1, 2(sp)
                  lh           a3, -3(sp)
                  sb           a3, 12(sp)
                  c.li         a1, -1
                  lbu          s0, 0(sp)
                  lh           t6, -15(sp)
                  lbu          a1, -1(sp)
                  c.lui        tp, 4
                  c.xor        a3, a3
                  sb           a5, 12(sp)
                  lb           t1, 0(sp)
                  slli         t6, t2, 13
                  lbu          s1, 2(sp)
                  lw           t4, -15(sp)
                  c.sub        a0, s0
                  sll          a4, s9, s8
                  sll          s1, s6, zero
                  sltiu        s5, tp, -288
                  srl          t4, a6, t6
                  c.sub        a0, a4
                  lbu          ra, -2(sp) #end riscv_load_store_rand_instr_stream_17
                  la           sp, region_1+397 #start riscv_load_store_rand_instr_stream_13
                  addi         s5, a4, 1680
                  sb           a0, 54(sp)
                  sh           s0, -63(sp)
                  srl          a4, t1, s7
                  lbu          zero, 18(sp)
                  lb           a6, -24(sp)
                  c.xor        s0, a2
                  lb           a3, 47(sp)
                  div          tp, s11, s10
                  mul          tp, s3, t0
                  lbu          tp, 43(sp)
                  rem          zero, a6, s1
                  xori         s9, t1, 1910
                  lh           s3, 53(sp)
                  lbu          s11, -48(sp)
                  xori         ra, s3, 1635
                  sh           s4, 23(sp)
                  sb           a1, -64(sp)
                  slti         s7, a1, -1171
                  lui          a7, 15911
                  lb           t0, -21(sp)
                  c.srai       s0, 29
                  ori          zero, sp, -1063
                  nop
                  sltiu        s1, gp, 1150
                  c.srli       s1, 11
                  lh           t2, -25(sp)
                  c.srai       s1, 11
                  srli         s10, t3, 15
                  lb           s0, 6(sp)
                  c.and        s1, a0
                  slti         s8, t2, -1845
                  mulhsu       t6, t3, t0
                  lw           a2, 11(sp)
                  slt          s1, t2, sp
                  and          s1, gp, t0
                  nop
                  lhu          a6, 11(sp)
                  nop
                  c.andi       a1, 28
                  sw           s10, -9(sp)
                  sh           s11, 39(sp)
                  lb           a4, -4(sp) #end riscv_load_store_rand_instr_stream_13
                  la           a7, region_1+931 #start riscv_load_store_hazard_instr_stream_8
                  divu         t3, t1, s5
                  lbu          a3, -18(a7)
                  lb           t6, -18(a7)
                  sb           a5, -18(a7)
                  c.addi4spn   s1, sp, 48
                  sb           s0, -18(a7)
                  sb           sp, 64(a7)
                  lbu          t5, 64(a7)
                  c.addi4spn   a5, sp, 368
                  sb           s0, 64(a7)
                  lbu          t1, 64(a7)
                  lbu          a5, 64(a7)
                  lb           t5, 64(a7)
                  sb           s9, 64(a7)
                  sb           a2, 64(a7) #end riscv_load_store_hazard_instr_stream_8
                  la           t6, region_0+213 #start riscv_load_store_rand_instr_stream_19
                  nop
                  sub          t2, ra, s4
                  lb           a1, 58(t6)
                  auipc        t4, 649786
                  lb           s3, -197(t6)
                  lbu          s11, 8(t6)
                  lui          s9, 178328
                  c.lui        a7, 21
                  lui          s3, 9017
                  c.and        a1, s1
                  sra          s7, t1, a2
                  sh           tp, -87(t6)
                  c.addi16sp   sp, -16
                  lb           a7, 127(t6)
                  rem          ra, ra, sp
                  lb           a5, 177(t6)
                  lbu          sp, -56(t6)
                  mulh         a4, s8, zero
                  c.add        t4, a0
                  c.or         a3, a2
                  srai         s1, a3, 22
                  c.nop
                  sltu         a4, s5, s10
                  c.xor        a2, a0
                  slti         s10, s10, -240
                  lh           zero, 103(t6)
                  slli         s7, t3, 3
                  sb           s5, 18(t6)
                  xori         s8, s11, 1818
                  mulh         s3, zero, t1
                  c.li         s7, -1
                  lh           a4, 129(t6)
                  div          gp, t4, t4
                  div          s11, sp, a4
                  sb           a1, 32(t6) #end riscv_load_store_rand_instr_stream_19
                  la           sp, region_0+162 #start riscv_load_store_hazard_instr_stream_10
                  sb           a4, 11(sp)
                  lbu          a7, 0(sp)
                  lb           s10, -11(sp)
                  sb           s0, -11(sp)
                  rem          a7, ra, t5
                  lb           a1, -11(sp)
                  sb           s4, 9(sp)
                  c.nop
                  sh           t6, 0(sp)
                  sb           zero, 13(sp)
                  lbu          a5, 15(sp)
                  lb           a1, 10(sp)
                  lhu          a2, -6(sp)
                  divu         s7, t2, tp
                  lb           t3, 8(sp)
                  lb           s0, -4(sp)
                  lbu          s8, 7(sp)
                  lh           t2, -4(sp)
                  lh           s7, -4(sp)
                  sltu         s0, a7, a3
                  sb           a3, -13(sp) #end riscv_load_store_hazard_instr_stream_10
                  la           a6, region_0+1789 #start load_store_instr_stream_0
                  la           s8, region_0+37 #start load_store_instr_stream_1
                  lb           a4, 9(s8)
                  la           s1, region_0+515 #start load_store_instr_stream_2
                  lb           a0, -204(s1)
                  lb           a1, -62(s1)
                  lhu          s10, -239(a6)
                  lb           a3, 5(s8)
                  sb           s6, 98(a6)
                  sb           s1, -10(s8)
                  lhu          t1, -237(a6)
                  lb           sp, 13(s8)
                  sb           s2, 12(s8)
                  lbu          sp, -214(a6)
                  sh           a7, -147(s1)
                  lhu          a7, -163(a6)
                  lb           s0, -14(s8)
                  lh           a4, 95(s1)
                  sb           a4, -108(a6)
                  lbu          s10, -4(s8)
                  sb           t1, -204(a6)
                  lb           sp, 220(s1)
                  lb           s0, 0(s8)
                  sb           a7, -150(a6)
                  lb           t5, -130(s1)
                  sb           t0, 12(s8)
                  sb           s2, 209(s1) #end load_store_instr_stream_2
                  sb           a0, -4(s8) #end load_store_instr_stream_1
                  lb           s5, -16(a6) #end load_store_instr_stream_0
                  la           s8, region_0+1303 #start riscv_load_store_rand_instr_stream_5
                  sh           t6, -3(s8)
                  lb           a4, -9(s8)
                  c.or         a5, a2
                  sw           s0, 13(s8)
                  lbu          t1, 2(s8)
                  lbu          gp, 14(s8)
                  sh           t6, 15(s8)
                  lbu          t5, 10(s8)
                  lbu          a7, 12(s8)
                  add          ra, t2, a1
                  lbu          t6, 8(s8)
                  mulhsu       s0, s7, t5
                  sb           ra, 16(s8)
                  sll          a7, a0, s4
                  c.and        a1, s1
                  lbu          a6, 9(s8)
                  lbu          s0, -1(s8)
                  lhu          sp, -1(s8)
                  mul          t6, t4, s9
                  c.mv         a1, t3
                  sb           s4, -5(s8)
                  sb           t0, 16(s8)
                  lbu          t0, 5(s8)
                  lbu          t1, -6(s8)
                  or           a3, s4, t4
                  mulh         a2, s7, t2
                  lbu          s0, 9(s8)
                  sb           a3, -10(s8)
                  or           t0, s4, a0
                  sb           t6, -4(s8)
                  lb           s7, -9(s8)
                  srli         a5, t1, 30
                  c.sub        s0, a0
                  lui          ra, 42755
                  xori         s9, s6, 1370
                  mulhsu       t3, s6, t1
                  c.add        t1, s5
                  c.addi16sp   sp, 480
                  c.lui        s3, 4
                  sra          a7, t4, s7
                  xor          s10, s6, a2
                  lh           t2, 15(s8)
                  c.and        a1, a1
                  sb           s10, 10(s8)
                  rem          a5, s6, a7
                  lh           zero, -13(s8)
                  c.srli       a4, 12
                  andi         s1, a7, -83
                  c.sub        a0, a3
                  lb           sp, 7(s8)
                  lbu          t6, 9(s8) #end riscv_load_store_rand_instr_stream_5
                  la           s3, region_0+1717 #start riscv_load_store_rand_instr_stream_20
                  div          sp, t6, s2
                  sb           s6, 18(s3)
                  lb           sp, 30(s3)
                  lbu          sp, 46(s3)
                  lb           s9, 58(s3)
                  c.andi       s0, 30
                  lh           s8, 19(s3)
                  mulhsu       t1, ra, s2
                  sb           t1, -26(s3)
                  c.sub        s0, a1
                  divu         a4, ra, a7
                  c.li         s7, -1
                  slt          s8, a1, a0
                  lw           t6, -9(s3)
                  c.li         s7, 22
                  srai         s11, t0, 18
                  sb           s6, 60(s3)
                  c.srli       a0, 1
                  c.addi       a4, 22
                  srai         a1, sp, 3
                  srl          sp, s3, s9
                  lh           t3, -45(s3)
                  lhu          s1, 41(s3)
                  c.srli       a2, 3
                  xor          a7, a5, t2
                  srli         s7, tp, 12
                  lhu          a2, -55(s3)
                  sub          a6, s5, t3
                  andi         a2, s9, -273
                  lw           tp, 11(s3)
                  addi         s10, s9, -1077
                  lh           ra, -61(s3)
                  c.slli       s10, 2
                  lh           a5, -61(s3)
                  sw           s4, -9(s3)
                  remu         t4, s7, a0
                  sb           s10, -59(s3)
                  c.srai       a0, 27
                  lbu          s11, -51(s3)
                  lb           a2, 44(s3)
                  lb           s10, 46(s3)
                  c.and        a4, a0
                  sb           t3, 45(s3)
                  lb           t4, -47(s3)
                  lbu          t4, -56(s3) #end riscv_load_store_rand_instr_stream_20
                  la           sp, region_0+1275 #start riscv_load_store_rand_instr_stream_22
                  nop
                  c.mv         s11, s6
                  lbu          s7, -1162(sp)
                  mulh         t0, a7, t2
                  sra          ra, ra, a7
                  remu         a6, s11, t2
                  sb           s2, -734(sp)
                  sltiu        a2, s4, 1924
                  lbu          a6, 479(sp)
                  lb           a4, -651(sp)
                  lh           t5, 87(sp)
                  slli         s9, s7, 20
                  sb           s3, 646(sp)
                  add          t1, t2, a2
                  auipc        t3, 454854
                  c.sub        a4, s0
                  divu         s10, tp, t4
                  sltiu        ra, zero, 1793
                  lhu          t1, 251(sp)
                  or           s9, s5, gp
                  sb           tp, 667(sp)
                  lbu          t3, 286(sp)
                  add          zero, sp, s4
                  sra          s10, s9, s4
                  sb           a2, -978(sp)
                  mul          gp, t6, a2
                  add          gp, a0, s11
                  sh           t4, -705(sp)
                  srl          s0, s10, a4
                  c.andi       s0, 1
                  c.slli       ra, 19
                  c.or         a4, a4
                  sra          s8, tp, s1
                  srai         zero, a6, 21
                  lh           s5, -373(sp)
                  c.srai       a1, 13
                  c.andi       a2, -1
                  lh           t6, 633(sp)
                  lbu          a6, -690(sp)
                  addi         a4, s3, -1843
                  sub          a2, s9, s7
                  lbu          t6, -124(sp)
                  lbu          s8, -450(sp)
                  lh           s3, 551(sp)
                  lh           a4, 711(sp) #end riscv_load_store_rand_instr_stream_22
                  la           a6, region_0+110 #start load_store_instr_stream_0
                  la           a0, region_0+1654 #start load_store_instr_stream_3
                  la           gp, region_0+1752 #start load_store_instr_stream_2
                  lbu          t1, 43(a6)
                  sb           a5, 39(gp)
                  la           a2, region_0+32 #start load_store_instr_stream_1
                  lb           a5, -167(a0)
                  sb           t2, -15(a2)
                  sb           t0, -47(gp)
                  sw           tp, 8(a2)
                  lh           t1, 62(a6)
                  sh           zero, -20(a2)
                  sh           t0, -16(gp)
                  lb           t6, -375(a0)
                  lbu          s3, -229(a0)
                  sb           a1, 27(a6)
                  lhu          s11, 60(gp)
                  sb           ra, 16(a2)
                  sb           s1, -26(a2)
                  lbu          t4, -47(a6)
                  lb           s11, 20(a2)
                  sb           s6, 53(a6)
                  sb           a1, 3(a6)
                  lw           s7, -56(gp)
                  sh           a3, -200(a0)
                  lbu          t2, -45(a6)
                  lb           t4, -599(a0) #end load_store_instr_stream_3
                  lb           t0, -1(a2) #end load_store_instr_stream_1
                  lh           s1, 26(gp)
                  lh           a7, 32(a6)
                  sh           s7, -12(gp) #end load_store_instr_stream_2
                  lbu          t0, 15(a6) #end load_store_instr_stream_0
                  la           a3, region_0+350 #start riscv_load_store_rand_instr_stream_11
                  add          t2, a4, s1
                  slt          t2, s9, t2
                  lb           s5, 1001(a3)
                  sll          s11, a1, a2
                  sll          s1, s7, s6
                  addi         a7, t2, 1281
                  c.lui        s11, 20
                  c.lui        t2, 12
                  c.addi       s7, -1
                  lb           t2, 401(a3)
                  or           a2, s4, s0
                  lh           ra, 700(a3)
                  c.lui        s7, 11
                  lbu          sp, 459(a3)
                  srli         sp, t6, 16
                  sltiu        s9, s0, -819
                  sb           t2, -318(a3)
                  slti         gp, s4, 1384
                  nop
                  lbu          ra, 381(a3)
                  sb           t4, -236(a3)
                  xori         s11, s3, 531
                  c.srai       s1, 14
                  c.addi       s3, 3
                  lbu          t3, 1374(a3)
                  divu         a4, s5, t5
                  xori         s0, a2, -1631
                  c.mv         t3, t0
                  remu         gp, s3, s8
                  sub          s7, a5, sp
                  sh           s5, 1238(a3)
                  andi         t5, t4, 881
                  sb           a2, 1379(a3)
                  lw           a4, 142(a3) #end riscv_load_store_rand_instr_stream_11
                  la           t4, region_1+1851 #start riscv_load_store_hazard_instr_stream_1
                  srl          s0, t3, s11
                  lbu          a4, -69(t4)
                  lb           a1, -212(t4)
                  lb           a6, -212(t4)
                  lb           s11, -212(t4)
                  mulh         zero, t0, a2
                  lb           sp, -212(t4)
                  sh           s3, 79(t4)
                  sh           s9, 79(t4)
                  lbu          tp, 79(t4)
                  lh           a5, -237(t4)
                  lb           s1, -237(t4) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+1995 #start riscv_load_store_rand_instr_stream_18
                  c.srli       a5, 8
                  c.xor        a0, a0
                  lbu          t3, -1008(sp)
                  lb           t2, -888(sp)
                  mulhsu       s10, a0, s4
                  c.slli       a1, 11
                  lbu          s9, -1514(sp)
                  rem          a2, s4, s4
                  c.srli       a3, 21
                  sb           t0, -310(sp)
                  mulh         s11, ra, s5
                  c.li         s5, 22
                  mulhsu       t5, s6, a3
                  c.lui        a7, 14
                  c.xor        a4, a1
                  c.and        a4, a0
                  sh           t0, -957(sp)
                  xori         a7, s2, 1933
                  lbu          t5, -1450(sp)
                  remu         a5, s3, sp
                  slti         s7, s3, -1215
                  add          a1, s6, ra
                  mulh         a3, s2, s11
                  sh           s0, -595(sp)
                  mul          a0, a2, s2
                  c.slli       a2, 13
                  xori         t2, gp, 515
                  sb           s1, -628(sp)
                  remu         t5, a2, s5
                  sb           s6, -1094(sp)
                  c.li         a3, -1
                  lhu          a6, -81(sp)
                  c.slli       a2, 21
                  andi         zero, tp, -737
                  lb           a3, -1228(sp)
                  or           tp, s10, s4
                  lb           t3, -1888(sp)
                  sb           s5, -20(sp) #end riscv_load_store_rand_instr_stream_18
                  la           a1, region_1+290 #start riscv_load_store_rand_instr_stream_10
                  lb           zero, -27(a1)
                  sb           zero, -52(a1)
                  c.srli       s1, 31
                  sh           a2, -64(a1)
                  c.andi       s1, 10
                  lbu          tp, -37(a1)
                  sb           t5, 39(a1)
                  c.addi4spn   a5, sp, 16
                  mulh         gp, s7, s7
                  mul          s10, a2, s2
                  c.xor        a2, s0
                  lbu          gp, 10(a1)
                  xor          t2, s4, s1
                  and          t3, s0, t0
                  lbu          t2, 30(a1)
                  sb           s10, 48(a1)
                  lui          a6, 560591
                  lbu          a6, 18(a1)
                  sh           s9, 26(a1)
                  sb           s0, -33(a1)
                  c.lui        a2, 1
                  sh           gp, 26(a1)
                  sb           s6, 33(a1)
                  lbu          s3, -16(a1) #end riscv_load_store_rand_instr_stream_10
                  la           s8, region_1+1826 #start riscv_load_store_rand_instr_stream_2
                  lw           t4, 10(s8)
                  divu         s7, t5, a3
                  lbu          tp, -10(s8)
                  c.andi       s1, -1
                  slti         s11, a4, -1103
                  auipc        s9, 827795
                  c.addi       a3, 11
                  sb           s11, 1(s8)
                  or           s9, s5, a1
                  lbu          s9, 14(s8)
                  lb           t3, -15(s8)
                  lb           s1, -11(s8)
                  slt          t0, s6, s3
                  sb           s7, -4(s8)
                  sb           s11, -6(s8)
                  xori         s0, t4, 143
                  lb           t1, 0(s8)
                  lh           ra, 8(s8)
                  c.li         t0, -1
                  sb           s7, 11(s8)
                  lbu          t3, -15(s8)
                  sb           s2, -1(s8)
                  lb           s3, 4(s8)
                  auipc        t3, 881009
                  sh           a6, 4(s8)
                  sb           s8, -3(s8)
                  mulh         a5, s8, gp
                  lh           t6, -2(s8)
                  lhu          s0, 6(s8)
                  lhu          zero, -6(s8)
                  and          s7, s6, s9
                  slli         a4, gp, 11
                  sb           t6, 12(s8)
                  lhu          a4, -6(s8)
                  mulh         t2, s11, a6
                  lbu          a1, 7(s8)
                  ori          a3, s6, 829
                  lb           t5, 13(s8)
                  add          s7, s5, t0
                  lbu          zero, -12(s8)
                  sltiu        s11, s3, -455
                  sb           a5, 3(s8)
                  lbu          s11, -1(s8)
                  sltu         a2, s11, a3
                  andi         s7, s9, 1699
                  and          t6, t1, ra
                  c.addi       s11, -1
                  lb           a2, -7(s8) #end riscv_load_store_rand_instr_stream_2
                  la           t5, region_0+1269 #start riscv_load_store_hazard_instr_stream_2
                  sw           a4, 15(t5)
                  slli         a2, t0, 20
                  mulhu        t6, ra, zero
                  sh           t6, 15(t5)
                  srai         a0, ra, 30
                  lbu          t4, 15(t5)
                  lw           sp, 15(t5)
                  lb           a0, 47(t5)
                  lh           t3, 47(t5)
                  lb           t4, 47(t5)
                  sb           t5, 47(t5)
                  and          s3, t0, s11
                  lw           a7, 47(t5)
                  sb           s5, -42(t5) #end riscv_load_store_hazard_instr_stream_2
                  la           a6, region_1+224 #start riscv_load_store_rand_instr_stream_3
                  sb           a4, -9(a6)
                  lbu          s0, 9(a6)
                  lb           s3, -15(a6)
                  lbu          s7, 3(a6)
                  lhu          s3, 12(a6)
                  lb           t1, -2(a6)
                  lw           t1, -8(a6)
                  lb           a2, -1(a6)
                  mulh         s9, a2, t4
                  lb           a7, 1(a6)
                  sub          a1, t3, s5
                  lh           s8, -8(a6)
                  sw           t2, -8(a6)
                  sb           s3, 12(a6)
                  c.mv         a4, t5
                  sh           s2, 14(a6)
                  sb           a2, 5(a6)
                  lb           s10, 1(a6)
                  sltu         t2, t5, a0
                  lb           s1, 0(a6)
                  c.srai       a3, 18
                  mul          a2, a4, s6
                  sb           s4, 14(a6)
                  mulh         gp, sp, s6
                  c.srai       a1, 21
                  lhu          t4, -10(a6)
                  lb           a7, 5(a6)
                  sh           s10, -6(a6)
                  sb           a7, -9(a6)
                  c.and        a3, a1
                  lb           s8, 12(a6)
                  slt          s11, s0, s5
                  sb           s0, -9(a6)
                  lbu          s7, 6(a6)
                  sb           ra, 9(a6)
                  sh           a0, -14(a6)
                  sh           a1, -16(a6)
                  sb           s6, -5(a6)
                  lh           a2, 0(a6) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_0+881 #start riscv_load_store_rand_instr_stream_14
                  mul          gp, tp, t5
                  lbu          t6, -7(sp)
                  c.lui        a5, 11
                  c.andi       a0, 25
                  sw           t1, 23(sp)
                  lh           zero, -11(sp)
                  c.srli       a2, 12
                  sb           zero, -54(sp)
                  sb           t1, -56(sp)
                  and          ra, s7, s9
                  mul          a0, ra, a6
                  c.li         s9, 31
                  sb           a5, 55(sp)
                  add          a6, t4, s11
                  nop
                  slt          t2, a2, a2
                  sw           a5, 55(sp)
                  or           ra, t0, a7
                  c.and        a5, s0
                  slli         a5, t6, 30
                  and          t0, t1, t6
                  mulhu        a1, a5, a1
                  lbu          s3, 30(sp)
                  c.srli       a0, 24
                  c.slli       s5, 3
                  lb           s8, -48(sp)
                  lb           s1, 10(sp) #end riscv_load_store_rand_instr_stream_14
                  la           t2, region_1+153 #start riscv_load_store_hazard_instr_stream_17
                  lh           t3, 1585(t2)
                  c.addi       s11, -1
                  lb           sp, 1585(t2)
                  sh           zero, 1585(t2)
                  c.li         a5, -1
                  lbu          t1, 1585(t2)
                  c.and        a1, s1
                  sh           t0, 1585(t2)
                  c.add        a0, t0
                  lh           ra, 1585(t2)
                  lb           s0, 1585(t2)
                  lb           s8, 1585(t2)
                  lb           s7, 1585(t2)
                  lhu          t5, 1585(t2)
                  lb           t5, 1585(t2)
                  sb           s1, 1585(t2)
                  lbu          t3, 1585(t2)
                  lhu          zero, 1585(t2) #end riscv_load_store_hazard_instr_stream_17
                  la           s7, region_0+1195 #start riscv_load_store_hazard_instr_stream_9
                  lbu          a6, 15(s7)
                  lhu          a0, -45(s7)
                  lb           a5, -18(s7)
                  addi         t0, a7, -1980
                  lbu          a7, -18(s7)
                  sb           t0, -18(s7)
                  c.xor        a2, a3
                  lh           t3, 3(s7)
                  lbu          t5, 2(s7)
                  xor          a2, s5, ra
                  c.li         t4, 10
                  addi         a1, a5, 1242
                  lbu          s11, 2(s7)
                  lb           s0, -16(s7)
                  lb           s10, -8(s7)
                  lbu          zero, 46(s7)
                  sb           t0, 46(s7)
                  c.or         a0, a2
                  lbu          a2, 54(s7)
                  lb           s1, 54(s7)
                  sb           a6, -21(s7)
                  sb           tp, -21(s7)
                  lbu          s10, -55(s7) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_1+1614 #start riscv_load_store_hazard_instr_stream_11
                  lw           tp, -46(sp)
                  lhu          t5, -46(sp)
                  sw           a6, -46(sp)
                  srai         t2, t3, 5
                  sw           ra, -46(sp)
                  c.or         a5, a0
                  divu         s9, sp, zero
                  sw           s6, -46(sp)
                  lb           s0, 196(sp)
                  sb           t6, 196(sp)
                  sb           a0, 196(sp)
                  lh           s1, 196(sp)
                  remu         s5, s4, t6
                  lb           gp, 196(sp)
                  lw           a3, -1366(sp)
                  xor          s10, a3, a7
                  sb           t6, -1350(sp)
                  sw           a1, -1350(sp)
                  lh           s5, -1350(sp)
                  sb           gp, -1350(sp)
                  lhu          s0, -1350(sp)
                  lbu          s8, -1350(sp) #end riscv_load_store_hazard_instr_stream_11
                  la           t3, region_1+854 #start riscv_load_store_rand_instr_stream_21
                  sll          a6, s1, s6
                  lw           a3, -242(t3)
                  c.srai       a3, 2
                  srli         s11, t5, 14
                  lbu          t6, 100(t3)
                  lb           a4, -152(t3)
                  divu         s9, t2, a4
                  mul          s0, s1, s2
                  lb           a3, 221(t3)
                  sb           s8, 87(t3)
                  auipc        tp, 1006880
                  and          s0, t0, t6
                  nop
                  lbu          s1, -166(t3)
                  lbu          t2, -49(t3)
                  sb           a6, -168(t3)
                  c.srai       s0, 17
                  sra          s0, s11, a4
                  c.slli       s10, 10
                  srl          t0, a7, gp
                  lbu          gp, 235(t3)
                  addi         t2, a1, -318
                  lbu          s8, -251(t3)
                  xori         zero, s8, 1720
                  sb           a4, -233(t3)
                  sb           t4, -166(t3)
                  lb           t6, 13(t3)
                  lb           s10, 231(t3)
                  c.sub        a3, a4
                  andi         s7, s10, -133
                  sb           a1, -99(t3)
                  lh           s3, 178(t3)
                  lh           s5, -84(t3)
                  xori         t0, s6, -337
                  c.slli       a5, 26
                  lbu          s5, -125(t3)
                  c.add        a2, s7
                  nop
                  lbu          t6, -245(t3)
                  sh           s3, 236(t3)
                  and          s11, s5, s2
                  lb           s9, 250(t3)
                  sb           a2, 99(t3)
                  lbu          a5, 177(t3)
                  c.addi4spn   a0, sp, 864
                  lb           t0, 0(t3)
                  lb           zero, -78(t3)
                  sb           t6, 123(t3) #end riscv_load_store_rand_instr_stream_21
                  la           t5, region_1+1592 #start riscv_load_store_rand_instr_stream_7
                  lbu          s9, -15(t5)
                  c.addi4spn   a0, sp, 464
                  divu         s5, s3, a1
                  lbu          t0, -237(t5)
                  lh           s0, 136(t5)
                  c.srai       s0, 3
                  lh           a4, 248(t5)
                  auipc        zero, 1000116
                  lbu          t3, 125(t5)
                  c.or         a1, a5
                  sb           s2, 147(t5)
                  sb           s5, 150(t5)
                  lb           t0, -177(t5)
                  xori         s3, s2, -1986
                  srl          s7, a3, t6
                  xori         a2, s7, -1825
                  lb           a1, -113(t5)
                  lb           s3, -107(t5)
                  and          t4, t2, a5
                  c.andi       s0, -1
                  sw           sp, 12(t5)
                  sll          t4, s5, s6
                  addi         s0, s2, -718
                  lh           tp, -190(t5)
                  sb           a5, -111(t5)
                  lb           s1, -180(t5)
                  lh           s7, 8(t5)
                  xor          s9, a6, s0
                  lb           gp, 231(t5)
                  lbu          s0, -53(t5)
                  lb           s8, -67(t5)
                  lb           t0, 24(t5)
                  sub          t0, s4, s3
                  sb           ra, -247(t5)
                  sb           s6, 214(t5)
                  or           t1, a6, a4
                  lb           zero, 130(t5)
                  sb           t3, -77(t5)
                  lhu          a4, 50(t5)
                  c.addi       s1, 6
                  lb           t4, 103(t5)
                  c.addi16sp   sp, -16
                  lbu          t0, -120(t5)
                  lh           t4, 148(t5)
                  rem          ra, a3, a1
                  or           s10, t3, a0
                  lbu          tp, -209(t5) #end riscv_load_store_rand_instr_stream_7
                  la           s5, region_1+657 #start riscv_load_store_rand_instr_stream_16
                  ori          tp, s8, -284
                  addi         a2, s0, 82
                  lhu          t1, -3(s5)
                  sb           tp, -5(s5)
                  sra          a7, t1, s9
                  nop
                  mulhu        s11, s2, zero
                  c.or         s0, a5
                  nop
                  c.srli       s0, 6
                  sb           a2, 5(s5)
                  lbu          a5, -12(s5)
                  lh           s3, 13(s5)
                  c.addi16sp   sp, -16
                  lbu          s11, -2(s5)
                  c.xor        s1, a1
                  srli         a0, t0, 31
                  lb           gp, 1(s5)
                  slli         a6, t4, 26
                  rem          t0, a5, s9
                  addi         a7, a3, -756
                  sll          gp, a1, a6
                  c.xor        a4, s0
                  sltiu        t4, a7, -903
                  lb           tp, 10(s5)
                  c.sub        s0, a1
                  and          a0, s6, sp
                  c.andi       a0, -1
                  xor          s1, s3, s4
                  c.add        t2, s11
                  lbu          a7, 8(s5)
                  mulhsu       t5, t6, s11
                  sb           s1, -1(s5)
                  sb           a6, 4(s5)
                  c.li         s1, 30
                  sll          a0, tp, s7
                  lw           s8, -13(s5)
                  c.mv         s7, s0
                  andi         gp, t4, -737
                  or           a4, gp, tp
                  lhu          s11, 13(s5) #end riscv_load_store_rand_instr_stream_16
                  la           sp, region_1+947 #start riscv_load_store_hazard_instr_stream_18
                  lb           zero, 25(sp)
                  lbu          a4, -12(sp)
                  lbu          s11, 140(sp)
                  add          s7, s3, sp
                  sb           ra, 140(sp)
                  lbu          ra, 140(sp)
                  sb           ra, 140(sp)
                  sh           s1, 9(sp)
                  mulhu        ra, t3, a5
                  sb           ra, -252(sp)
                  lbu          ra, 213(sp)
                  lb           t1, 224(sp)
                  sh           t3, 241(sp)
                  c.srli       a3, 14
                  sb           t1, 241(sp) #end riscv_load_store_hazard_instr_stream_18
                  la           t0, region_1+1460 #start riscv_load_store_hazard_instr_stream_22
                  c.nop
                  sb           s3, 10(t0)
                  divu         s7, t2, s0
                  lhu          s3, 10(t0)
                  c.lui        t6, 9
                  lh           a0, 10(t0)
                  lbu          s1, -1(t0)
                  lhu          a3, 16(t0)
                  sb           a5, 16(t0)
                  srai         s10, t5, 3
                  sb           t2, -11(t0)
                  c.and        s0, a4
                  sb           s4, -11(t0)
                  lbu          s7, -11(t0)
                  lbu          s5, -3(t0)
                  srl          s0, a0, t3
                  sw           a3, 4(t0) #end riscv_load_store_hazard_instr_stream_22
                  la           sp, region_0+1111 #start riscv_load_store_rand_instr_stream_6
                  xori         a2, zero, 322
                  slt          t0, zero, s1
                  c.mv         a0, a5
                  mulh         a2, tp, zero
                  sb           s6, 74(sp)
                  lbu          t2, -68(sp)
                  c.nop
                  lbu          tp, -118(sp)
                  lbu          a5, 152(sp)
                  lhu          t0, -35(sp)
                  sh           t2, 51(sp)
                  c.andi       s0, 19
                  c.slli       a4, 11
                  andi         t4, t4, 1836
                  sb           s5, -122(sp)
                  lb           a0, -189(sp)
                  c.xor        s1, a4
                  andi         a6, t5, -7
                  xor          a4, s10, a0
                  lb           t3, 122(sp)
                  and          zero, ra, ra
                  lbu          ra, 237(sp)
                  sltu         tp, s11, t0
                  lh           a2, -179(sp)
                  sltu         s5, ra, s6
                  c.srli       a4, 20
                  lbu          t2, -50(sp)
                  lbu          t4, -148(sp)
                  c.mv         a2, t2
                  addi         zero, zero, -1586
                  lhu          s3, 101(sp)
                  slli         zero, s8, 31
                  lhu          t4, 173(sp)
                  c.xor        a0, a2
                  sh           a7, -201(sp)
                  lbu          a7, 84(sp)
                  addi         s7, s1, 1098
                  c.srli       a4, 17
                  c.srli       s0, 20
                  c.nop
                  lb           a4, -86(sp)
                  lbu          s7, -98(sp)
                  and          tp, sp, s1
                  lbu          s9, 190(sp) #end riscv_load_store_rand_instr_stream_6
                  la           a5, region_0+112 #start riscv_load_store_hazard_instr_stream_7
                  sb           s3, -30(a5)
                  lbu          t0, -30(a5)
                  lh           t0, -30(a5)
                  lh           t1, 18(a5)
                  lhu          t6, 18(a5)
                  lb           s5, 18(a5)
                  lui          t1, 946293
                  lb           t4, 18(a5)
                  sh           t1, 30(a5)
                  lhu          s1, 30(a5)
                  remu         a0, ra, s6
                  c.add        t2, a1
                  sb           s4, 30(a5)
                  srli         a6, t3, 27
                  auipc        t3, 994337
                  lbu          a4, 30(a5) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_1+682 #start riscv_load_store_rand_instr_stream_12
                  srl          t3, a6, s2
                  lbu          tp, -82(sp)
                  mul          s0, t6, t2
                  div          s11, ra, s7
                  c.slli       tp, 24
                  lh           a5, 32(sp)
                  lbu          a6, 199(sp)
                  lh           t3, -200(sp)
                  rem          s3, a4, a0
                  c.and        a5, s1
                  lbu          a5, -247(sp)
                  mul          t4, a0, t0
                  ori          s3, s9, -63
                  lb           a2, 49(sp)
                  mulh         s9, a2, tp
                  lh           s7, 188(sp)
                  sb           t5, 250(sp)
                  lb           s11, 67(sp)
                  c.add        t2, s9
                  sb           tp, -78(sp)
                  sltu         t3, a4, t0
                  slti         s7, t3, -1624
                  divu         t6, a3, gp
                  c.or         a3, a5
                  c.srai       a1, 26
                  add          s11, s10, s1
                  remu         ra, t4, s8
                  sltiu        s7, t6, 1387
                  lb           t1, 237(sp)
                  sll          zero, s5, t3
                  sub          s8, s10, a7
                  sltiu        t3, t1, -467
                  rem          s0, s6, s5
                  sh           ra, -214(sp)
                  xori         s3, gp, -1561
                  rem          t1, a7, s11
                  srai         t5, ra, 4
                  lb           s9, -97(sp)
                  lbu          t4, -215(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_1+1803 #start riscv_load_store_rand_instr_stream_4
                  c.and        a3, a2
                  c.lui        gp, 1
                  c.add        a3, t3
                  div          s11, t3, a1
                  slt          s10, s6, s11
                  lh           a0, 13(sp)
                  sra          a1, s8, s7
                  lh           s5, -27(sp)
                  lb           s3, 46(sp)
                  lb           a4, -172(sp)
                  c.add        tp, s11
                  srai         a5, s2, 21
                  srai         a0, a4, 8
                  c.xor        s0, a3
                  or           s8, s2, a5
                  remu         t2, s7, a4
                  lb           s0, -78(sp)
                  c.xor        a2, a1
                  sb           t6, -154(sp)
                  xori         a7, s11, -721
                  lbu          t3, -83(sp)
                  sh           s9, -179(sp)
                  mul          s0, s6, t4
                  sb           tp, -154(sp)
                  lhu          t1, -103(sp)
                  auipc        t3, 807997
                  andi         s0, t3, -1042
                  sh           a1, 187(sp)
                  remu         s8, t2, t4
                  and          gp, s11, a1
                  auipc        ra, 369579
                  lbu          s9, 140(sp) #end riscv_load_store_rand_instr_stream_4
                  la           t3, region_1+1337 #start riscv_load_store_rand_instr_stream_15
                  c.nop
                  c.srai       s1, 5
                  lbu          t4, 600(t3)
                  lbu          a7, -1294(t3)
                  sh           s4, -827(t3)
                  c.srli       a2, 30
                  slt          a7, s2, s9
                  c.li         gp, -1
                  c.srli       a1, 29
                  slli         a0, t2, 16
                  and          s8, sp, s11
                  rem          s0, t4, a5
                  c.slli       t1, 2
                  auipc        a6, 100221
                  sh           a0, 297(t3)
                  add          t1, s0, sp
                  lw           s10, -305(t3)
                  ori          a7, t3, -1395
                  lh           a0, -287(t3)
                  c.sub        a3, a1
                  c.lui        s1, 12
                  sb           zero, 6(t3)
                  sw           tp, 191(t3)
                  addi         s9, s9, 477
                  divu         a3, t5, gp
                  c.lui        s3, 28
                  sb           a3, 509(t3)
                  sb           a4, 121(t3)
                  c.andi       a1, 29
                  xori         t6, s11, 813
                  lhu          tp, -205(t3)
                  srai         s10, s8, 31
                  c.or         a0, a2
                  srl          tp, t3, a6
                  div          tp, a5, t0
                  addi         a0, s11, 65
                  remu         s8, s6, s6
                  div          ra, a0, s0
                  lb           a6, 592(t3)
                  mul          t6, t6, s2
                  sb           s10, 280(t3)
                  slli         sp, a4, 5
                  sltiu        t4, t4, -833
                  lb           t0, -1132(t3)
                  lbu          tp, -850(t3) #end riscv_load_store_rand_instr_stream_15
                  la           a4, region_0+316 #start riscv_load_store_rand_instr_stream_1
                  lb           s7, 359(a4)
                  lb           s10, -83(a4)
                  lbu          a6, 1583(a4)
                  nop
                  div          a1, a2, a7
                  sh           s10, 1546(a4)
                  slti         s1, a4, 1726
                  c.addi16sp   sp, -16
                  sb           t5, 1241(a4)
                  lhu          s11, 202(a4)
                  lbu          s8, 143(a4)
                  c.addi4spn   a5, sp, 192
                  remu         s10, s9, t3
                  auipc        t4, 832138
                  sll          a2, a3, t1
                  srli         a2, s5, 31
                  mulh         s8, s6, s0
                  sb           t6, 1112(a4)
                  sra          s11, a1, s9
                  div          s8, a7, s6
                  ori          s0, ra, -62
                  c.xor        a3, s0
                  c.slli       s11, 2
                  lb           t1, 263(a4)
                  lb           s1, 1508(a4)
                  lh           a2, 660(a4)
                  lhu          zero, -282(a4)
                  c.addi16sp   sp, -16
                  lb           tp, 455(a4)
                  andi         s8, sp, -318
                  lbu          s7, 1481(a4)
                  mulhu        s3, a2, a2
                  sb           t6, 901(a4)
                  lbu          t6, 1496(a4)
                  sb           s3, 85(a4)
                  lhu          a2, 1520(a4)
                  c.sub        a1, a5
                  c.addi       t4, 31
                  add          tp, a0, tp
                  lbu          t3, 45(a4)
                  lb           s3, 252(a4)
                  c.sub        a5, a1
                  sb           s11, 855(a4)
                  lbu          a5, 1373(a4)
                  slli         ra, s1, 7
                  mulh         a3, s7, a7
                  sra          a7, s9, s2
                  sltu         zero, a5, tp
                  sb           s11, 59(a4)
                  c.add        t4, s0
                  lb           s10, 592(a4)
                  lbu          s5, 1011(a4)
                  sb           ra, 889(a4)
                  auipc        s3, 778660
                  mul          s9, t6, s8
                  sb           s9, 1476(a4) #end riscv_load_store_rand_instr_stream_1
                  la           s7, region_1+884 #start load_store_instr_stream_1
                  lbu          sp, -59(s7)
                  la           gp, region_1+1773 #start load_store_instr_stream_0
                  la           a2, region_1+1831 #start load_store_instr_stream_2
                  lb           s1, -2(gp)
                  lb           s3, -221(s7)
                  sb           tp, -62(a2)
                  lbu          sp, -4(gp)
                  lb           zero, -49(s7)
                  lbu          a5, 10(gp)
                  lbu          s11, 24(a2)
                  lbu          a1, 5(gp)
                  sb           s1, -61(s7)
                  lbu          t5, 11(a2)
                  lbu          s5, -22(a2)
                  lbu          s9, -1(gp)
                  lb           s9, 2(gp)
                  lb           s5, 14(gp)
                  lbu          s5, 8(gp)
                  lhu          s10, -138(s7)
                  sb           s8, 14(gp)
                  sh           gp, -166(s7) #end load_store_instr_stream_1
                  lbu          t1, -58(a2) #end load_store_instr_stream_2
                  sb           s2, -8(gp) #end load_store_instr_stream_0
                  la           t6, region_0+1949 #start load_store_instr_stream_1
                  la           s10, region_0+469 #start load_store_instr_stream_0
                  sb           s6, 970(s10)
                  lb           t0, 2(t6)
                  lbu          a1, 9(t6)
                  lb           t4, 1473(s10)
                  sb           s7, 834(s10)
                  lbu          s11, 1354(s10)
                  lb           a4, 9(t6)
                  sb           s2, -15(t6)
                  lbu          s7, 586(s10)
                  lbu          tp, 12(t6)
                  lbu          a2, 585(s10)
                  lbu          a1, 15(t6) #end load_store_instr_stream_1
                  lh           t3, 1421(s10)
                  sw           sp, -77(s10)
                  lbu          s5, 1044(s10) #end load_store_instr_stream_0
                  la           s9, region_1+374 #start riscv_load_store_hazard_instr_stream_15
                  lbu          a3, -1(s9)
                  lb           a3, -1(s9)
                  lb           a5, 7(s9)
                  lhu          s1, 8(s9)
                  lb           t5, -2(s9)
                  sb           sp, -2(s9)
                  lb           zero, -9(s9)
                  lb           s8, 5(s9)
                  c.li         s1, -1
                  c.and        a0, a4
                  lhu          s7, 0(s9)
                  add          t0, a2, s8
                  lbu          t0, -7(s9)
                  lb           t1, 11(s9)
                  sb           s6, 2(s9)
                  sh           a3, -4(s9)
                  sb           s4, 4(s9)
                  lb           a0, -10(s9)
                  sb           s1, 4(s9)
                  srai         s10, s6, 1
                  lbu          t0, 4(s9)
                  c.addi4spn   a1, sp, 192
                  lhu          a0, 2(s9) #end riscv_load_store_hazard_instr_stream_15
                  la           ra, region_1+810 #start riscv_load_store_rand_instr_stream_9
                  sb           a4, -247(ra)
                  divu         s7, a3, s0
                  lbu          t1, -92(ra)
                  lbu          s11, 107(ra)
                  lbu          s7, 52(ra)
                  remu         s10, sp, a6
                  divu         s10, t5, tp
                  c.srai       a1, 30
                  sb           t6, -174(ra)
                  lhu          a4, 104(ra)
                  c.addi       a2, 16
                  mulhu        a4, a0, tp
                  lb           t6, 149(ra)
                  sltiu        a3, s11, 232
                  rem          t4, a5, t5
                  lb           a4, -195(ra)
                  sll          s9, a6, a2
                  sh           s0, -84(ra)
                  c.srai       s1, 30
                  sh           s4, 190(ra)
                  c.srai       a5, 21
                  slt          t1, t3, s11
                  lb           s0, -67(ra)
                  lb           s1, -236(ra)
                  lbu          zero, -139(ra)
                  c.li         sp, 10
                  divu         a0, a1, s9
                  lb           t1, 41(ra)
                  sh           t0, 180(ra)
                  c.mv         a6, t5
                  andi         s9, a6, -1336
                  lhu          s10, -250(ra)
                  c.li         a3, 11
                  lbu          a1, -135(ra)
                  lui          a5, 732388
                  lb           s9, 139(ra)
                  sb           a2, -41(ra)
                  lbu          t6, 124(ra)
                  srl          tp, s5, ra
                  lb           a6, -107(ra)
                  c.srai       s1, 23
                  nop
                  lhu          t1, 134(ra)
                  and          a3, s8, a6
                  c.srai       a0, 16
                  lbu          zero, 247(ra)
                  lb           s5, -242(ra)
                  lb           a7, -79(ra)
                  sb           a3, -109(ra)
                  lh           s8, 172(ra)
                  lbu          t6, 118(ra) #end riscv_load_store_rand_instr_stream_9
                  la           sp, region_1+1762 #start riscv_load_store_hazard_instr_stream_21
                  sb           zero, -193(sp)
                  sltu         gp, s3, s6
                  sb           s5, -193(sp)
                  sb           t2, -193(sp)
                  sb           ra, -193(sp)
                  sb           a0, -193(sp)
                  lb           t0, -193(sp)
                  lbu          s10, -193(sp)
                  lui          t6, 513020
                  lbu          zero, -193(sp)
                  lbu          zero, -193(sp)
                  lb           a4, -193(sp)
                  lb           s0, -193(sp)
                  c.slli       t2, 3
                  lb           t0, -193(sp)
                  sb           s6, -193(sp)
                  div          s7, zero, gp
                  srai         s3, a1, 3
                  lbu          s1, -193(sp)
                  sb           s2, -193(sp)
                  lb           a3, 187(sp) #end riscv_load_store_hazard_instr_stream_21
                  la           t6, region_1+189 #start riscv_load_store_hazard_instr_stream_6
                  c.srai       s1, 6
                  sb           s1, 22(t6)
                  lb           t2, 54(t6)
                  lbu          s11, 54(t6)
                  lhu          a1, -53(t6)
                  lbu          gp, -8(t6)
                  sb           a2, -8(t6)
                  lbu          sp, -8(t6)
                  lb           a5, -8(t6)
                  lb           t2, -8(t6)
                  sb           sp, -8(t6)
                  c.srai       a4, 24
                  lbu          a7, -8(t6)
                  sb           s11, -8(t6) #end riscv_load_store_hazard_instr_stream_6
                  la           a0, region_1+1373 #start riscv_load_store_hazard_instr_stream_5
                  lbu          ra, -14(a0)
                  lb           s7, -14(a0)
                  lb           s10, -14(a0)
                  lb           tp, -14(a0)
                  lbu          a4, -14(a0)
                  lb           a1, -14(a0)
                  lbu          t3, -14(a0)
                  sb           t4, -14(a0)
                  lbu          s9, -14(a0)
                  c.and        s0, a2
                  lb           ra, -14(a0)
                  mulhu        t5, a2, a2
                  sb           s6, -14(a0)
                  sb           t5, 6(a0)
                  lbu          t6, 6(a0)
                  lbu          t2, 6(a0) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_0+1666 #start riscv_load_store_hazard_instr_stream_19
                  lb           a7, -560(sp)
                  lbu          s10, -560(sp)
                  lb           s1, -560(sp)
                  lb           t3, 105(sp)
                  lb           a0, -977(sp)
                  c.srli       a0, 28
                  sw           s3, -1282(sp)
                  add          gp, a0, a0
                  lhu          t0, -1282(sp)
                  sb           s5, -722(sp)
                  add          s1, s10, sp
                  sb           s7, -904(sp)
                  sh           a4, -904(sp)
                  lb           a0, -437(sp)
                  sh           a3, -372(sp)
                  sb           s2, 107(sp)
                  lui          t5, 789574
                  c.nop
                  lbu          s7, 107(sp)
                  lhu          zero, -1032(sp) #end riscv_load_store_hazard_instr_stream_19
                  la           t0, region_0+491 #start riscv_load_store_rand_instr_stream_0
                  sh           a4, -5(t0)
                  divu         a2, t6, t3
                  lb           s8, 13(t0)
                  auipc        a1, 693755
                  sh           a0, 15(t0)
                  sb           s2, -10(t0)
                  srli         a4, t4, 9
                  c.slli       gp, 27
                  c.xor        a3, s0
                  xori         a7, t6, -1250
                  c.or         a2, s1
                  lb           s0, 6(t0)
                  rem          a1, t1, s7
                  c.add        tp, t5
                  lhu          t5, 15(t0)
                  lb           t1, 1(t0)
                  c.mv         a1, t1
                  c.nop
                  sh           t2, 11(t0)
                  lh           s3, -7(t0)
                  remu         tp, a3, a6
                  auipc        zero, 830416
                  sb           t2, -2(t0)
                  c.srli       a1, 15
                  c.sub        a4, s0
                  sb           a6, -1(t0)
                  sb           a3, -2(t0)
                  lbu          t3, 1(t0)
                  c.srli       s1, 5
                  lb           a7, -12(t0)
                  sh           t4, 11(t0) #end riscv_load_store_rand_instr_stream_0
                  la           t3, region_1+976 #start riscv_load_store_hazard_instr_stream_20
                  c.slli       a6, 3
                  sh           t2, -20(t3)
                  sb           a0, -11(t3)
                  nop
                  sb           t3, -11(t3)
                  lb           a0, -11(t3)
                  sb           sp, -11(t3)
                  lb           gp, -11(t3)
                  lb           s3, -31(t3)
                  lw           ra, 44(t3)
                  lb           t5, -16(t3)
                  sb           t1, -63(t3)
                  xor          t6, s8, a3
                  sb           t1, 45(t3)
                  lb           a7, 45(t3)
                  lb           s9, 1(t3) #end riscv_load_store_hazard_instr_stream_20
                  la           s9, region_0+691 #start riscv_load_store_hazard_instr_stream_16
                  lw           s1, 25(s9)
                  lbu          t5, 25(s9)
                  lb           a4, 40(s9)
                  lb           t2, 40(s9)
                  lb           t5, 40(s9)
                  sb           a2, 40(s9)
                  sb           s0, 40(s9)
                  sb           s10, 40(s9)
                  sb           s11, 40(s9)
                  mulhu        a5, t5, a7
                  lb           t4, 40(s9)
                  slt          tp, t6, sp
                  lbu          a0, 40(s9)
                  sb           zero, -24(s9)
                  lbu          a3, -37(s9)
                  lh           tp, -37(s9)
                  lhu          sp, -37(s9)
                  sh           s0, -37(s9)
                  sh           s11, -37(s9)
                  sh           a2, 3(s9)
                  lh           s5, 3(s9) #end riscv_load_store_hazard_instr_stream_16
                  la           s8, region_0+1644 #start riscv_load_store_hazard_instr_stream_13
                  c.addi4spn   a1, sp, 224
                  sb           a5, -8(s8)
                  sub          t6, s8, s8
                  lh           a6, -8(s8)
                  lh           ra, -8(s8)
                  lb           a5, -8(s8)
                  c.or         s0, a2
                  sb           a6, -1(s8)
                  lbu          a6, -15(s8)
                  lbu          sp, -15(s8)
                  mulhu        s9, t2, s9
                  lbu          gp, -15(s8)
                  lb           s1, -15(s8)
                  sb           t6, -15(s8)
                  lb           a5, 15(s8)
                  lb           s3, 15(s8)
                  lbu          t0, -5(s8)
                  lb           a5, -3(s8)
                  lb           zero, -3(s8)
                  lb           s11, -3(s8)
                  slti         ra, a0, -69
                  sb           s7, 13(s8)
                  or           s3, s7, t0
                  sb           s9, 14(s8)
                  sh           tp, 14(s8) #end riscv_load_store_hazard_instr_stream_13
                  c.xor        s1, a2
                  slli         t5, t5, 6
                  c.addi16sp   sp, 400
                  lui          a2, 430025
                  slt          tp, s2, gp
                  c.and        s0, a0
                  xori         ra, a5, -141
                  c.xor        a0, a3
                  remu         zero, a5, a5
                  auipc        a3, 370692
                  divu         t3, a6, t3
                  c.beqz       a1, 24f
                  c.slli       t6, 14
                  mulh         s3, a0, s9
                  c.li         t3, -1
                  c.addi4spn   a1, sp, 624
                  sltu         a3, s7, s3
                  auipc        s0, 452045
                  beq          a0, t0, 30f
                  beq          s2, s2, 36f
                  lui          s5, 151689
                  and          t2, s4, a2
                  c.nop
                  andi         ra, t1, 1411
24:               c.li         a5, -1
                  beq          tp, s2, 40f
                  c.and        a0, s1
                  c.or         a3, s1
                  c.li         ra, -1
                  c.addi4spn   a1, sp, 736
30:               srli         t3, a4, 21
                  c.or         a2, s1
                  c.srli       s0, 12
                  c.addi16sp   sp, 464
                  rem          s7, t4, a6
                  c.xor        a3, a3
36:               c.and        a0, a3
                  c.srli       a1, 18
                  remu         s1, t0, s3
                  xor          a4, a0, s1
40:               slti         t2, t6, 759
                  c.sub        a5, a2
                  sra          s5, a6, s7
                  lui          t6, 444604
                  c.nop
                  or           t5, a5, s6
                  beq          t6, s3, 49f
                  blt          ra, t6, 59f
                  c.addi16sp   sp, 400
49:               c.lui        s9, 1
                  slti         a7, tp, 1772
                  srli         a7, s1, 12
                  c.xor        a1, a0
                  c.xor        a2, a5
                  c.mv         tp, s8
                  mulhsu       s5, s4, ra
                  c.or         a2, a5
                  slli         a5, tp, 14
                  la           t2, region_0+1161 #start riscv_load_store_rand_instr_stream_8
                  lbu          a2, 47(t2)
                  add          s7, zero, s0
                  lb           zero, 27(t2)
                  lb           a1, 64(t2)
                  lb           ra, 16(t2)
                  rem          s9, tp, t1
                  mulh         t6, s9, ra
                  lb           gp, 34(t2)
                  mulh         a3, a5, a5
                  c.addi16sp   sp, -16
                  and          t5, zero, a0
                  sll          a6, t5, t3
                  lb           s10, 0(t2)
                  sb           tp, 12(t2)
                  lw           s8, 19(t2)
                  c.andi       a4, -1
                  sb           s11, -28(t2)
                  lhu          s5, 9(t2)
                  lb           s5, 20(t2)
                  sb           s1, 42(t2)
                  lb           s1, -48(t2)
                  sb           a3, 16(t2)
                  nop
                  addi         a2, ra, -1891
                  sltiu        t1, t4, -791
                  mulhu        t4, s0, s2
                  sltiu        tp, s10, -1121
                  lh           a1, 49(t2)
                  lb           a0, 50(t2)
                  c.andi       s1, 17
                  lh           sp, 7(t2)
                  lhu          s11, -5(t2) #end riscv_load_store_rand_instr_stream_8
                  c.andi       a3, -1
59:               divu         s3, zero, a7
                  and          gp, t5, s8
                  slti         a5, s6, 1601
                  blt          a0, s0, 76f
                  andi         zero, s3, -710
                  srli         a0, a1, 3
                  c.and        a5, a1
                  ori          a2, s6, 1623
                  xori         s3, a5, 506
                  lui          a4, 269197
                  c.li         s1, -1
                  nop
                  bne          s1, s6, 87f
                  sll          t2, ra, s2
                  c.nop
                  c.mv         t4, t2
                  c.mv         a1, gp
76:               slti         a7, tp, 1289
                  mul          s11, s3, a0
                  c.li         a5, 18
                  c.beqz       a0, 89f
                  srai         ra, sp, 17
                  c.addi       s10, -1
                  c.addi       s10, 9
                  c.and        a2, a1
                  c.mv         a6, t2
                  sra          s11, sp, tp
                  ori          s0, zero, 1273
87:               div          a1, ra, s8
                  c.addi4spn   a3, sp, 848
89:               mulh         s3, a5, s4
                  sra          s10, a6, s10
                  blt          a5, zero, 100f
                  ori          a3, a7, 1936
                  divu         t1, a3, t3
                  srai         s11, a6, 26
                  c.addi4spn   a5, sp, 576
                  divu         s0, a2, sp
                  c.addi4spn   a4, sp, 832
                  remu         tp, t0, t4
                  c.srli       a1, 18
100:              c.addi       a4, 18
                  ori          tp, a1, 1772
                  and          t4, a4, t1
                  c.beqz       a3, 104f
104:              or           t0, s11, s0
                  mulh         s3, s10, a3
                  addi         s10, a2, -1702
                  and          t5, t3, zero
                  c.slli       s0, 30
                  srai         a0, sp, 21
                  xori         s5, s11, 1152
                  mulhsu       a5, a7, s8
                  c.slli       s5, 16
                  c.add        a5, sp
                  nop
                  ori          s7, s3, 829
                  c.addi4spn   a3, sp, 976
                  c.add        s3, t3
                  bge          a5, t1, 127f
                  c.lui        t4, 25
                  c.and        a0, a0
                  c.srai       s0, 9
                  mulhu        tp, s2, tp
                  xori         tp, t3, 458
                  and          a7, sp, s2
                  slti         s10, s9, -1931
                  c.add        t0, s5
127:              slli         zero, t0, 15
                  c.xor        s1, a1
                  mulhsu       s10, t5, t1
                  c.or         a2, a1
                  and          t3, s6, t6
                  blt          a0, gp, 139f
                  slti         s9, t2, 538
                  bltu         t1, s6, 150f
                  c.addi4spn   a4, sp, 96
                  c.addi4spn   a2, sp, 592
                  sltiu        s10, tp, 33
                  c.xor        s0, s0
139:              c.add        tp, s11
                  rem          s7, s4, t6
                  remu         s9, t0, a0
                  la           s1, region_1+1389 #start load_store_instr_stream_2
                  la           ra, region_1+794 #start load_store_instr_stream_3
                  lbu          a0, -418(ra)
                  la           sp, region_1+1534 #start load_store_instr_stream_1
                  lh           t0, -161(s1)
                  lh           gp, -222(ra)
                  la           t3, region_1+1182 #start load_store_instr_stream_0
                  sb           a1, -409(ra)
                  lbu          zero, 199(sp)
                  lbu          a7, -81(sp)
                  sb           s7, -846(t3)
                  lhu          a1, -680(t3)
                  sb           t0, -49(t3)
                  sb           s1, -219(t3)
                  lbu          s0, 726(t3)
                  lb           a5, -221(t3)
                  sb           zero, -977(t3)
                  sh           s6, 126(sp)
                  lbu          s10, 396(t3)
                  sb           t5, 1124(ra)
                  sb           s2, -180(sp)
                  lb           a1, -163(sp)
                  sb           s10, 141(sp)
                  sb           ra, -127(s1)
                  lbu          a6, 220(s1)
                  lb           s0, 136(t3)
                  sh           s7, -522(ra)
                  sb           a2, -252(s1)
                  lb           a0, -164(sp)
                  lbu          a7, 226(s1)
                  sh           s11, -184(sp)
                  sh           t6, -253(s1)
                  sb           t3, 147(sp)
                  lbu          a3, -101(sp) #end load_store_instr_stream_1
                  lb           a4, -136(s1) #end load_store_instr_stream_2
                  lbu          t5, 688(ra) #end load_store_instr_stream_3
                  lbu          t0, -443(t3) #end load_store_instr_stream_0
                  sra          a3, s7, s9
                  c.addi4spn   a5, sp, 224
                  or           a3, s11, a4
                  ori          t4, a1, -1047
                  c.xor        s1, s1
                  mulhu        s0, s9, sp
                  beq          t1, a0, 150f
                  c.beqz       a1, 159f
150:              c.bnez       s1, 169f
                  sltiu        a3, s0, 1680
                  or           t0, a1, s6
                  and          ra, a6, t0
                  nop
                  c.li         a7, -1
                  xor          gp, s0, s8
                  sra          s5, a6, t1
                  c.nop
159:              c.nop
                  bgeu         zero, a5, 180f
                  addi         a0, s2, -1393
                  bltu         a2, s0, 171f
                  c.slli       sp, 9
                  bltu         t1, tp, 177f
                  mulhu        t6, t6, s8
                  sltu         s3, s6, tp
                  c.xor        a0, a4
                  bge          a6, s10, 182f
169:              mulh         sp, t3, s10
                  c.andi       a1, -1
171:              add          s8, a3, a3
                  c.addi       t6, -1
                  mulhu        s3, sp, a3
                  c.addi16sp   sp, 112
                  bne          s8, s6, 181f
                  rem          s3, t4, s11
177:              c.lui        s8, 6
                  xori         a0, s0, -1330
                  andi         t1, a6, -1841
180:              c.li         s1, -1
181:              beq          a4, s10, 191f
182:              sub          s8, zero, t1
                  remu         s3, s10, s10
                  bne          s9, s3, 185f
185:              srai         t0, a0, 5
                  and          tp, s0, s7
                  c.li         s3, 2
                  c.mv         gp, a0
                  c.sub        a2, a4
                  nop
191:              c.addi4spn   s1, sp, 976
                  xor          t6, t2, a2
                  c.addi4spn   s0, sp, 80
                  c.bnez       a1, 209f
                  c.addi16sp   sp, -16
                  srli         a0, s9, 15
                  or           s10, a3, s9
                  srl          a1, a2, sp
                  bgeu         tp, s10, 205f
                  c.nop
                  bgeu         a5, s3, 211f
                  c.srai       a3, 10
                  c.bnez       s0, 210f
                  c.add        s5, s5
205:              srai         s7, a6, 11
                  c.li         a5, 10
                  c.sub        a4, s0
                  sub          t3, zero, a3
                  la           sp, region_0+1460 #start riscv_load_store_hazard_instr_stream_14
                  sb           tp, -588(sp)
                  srai         a1, t1, 8
                  sw           s1, -588(sp)
                  lbu          a3, -1357(sp)
                  and          s8, a0, ra
                  sb           s0, -1357(sp)
                  sb           tp, -1357(sp)
                  lb           a2, -1357(sp)
                  c.add        t1, s9
                  lb           t6, -1357(sp)
                  c.nop
                  lbu          s3, -1357(sp)
                  lb           s3, -1357(sp)
                  sb           a0, -1103(sp)
                  lbu          ra, -859(sp)
                  lbu          ra, -859(sp)
                  slt          t4, s2, t6
                  lb           s7, -859(sp)
                  lb           t6, 158(sp)
                  lb           a6, 158(sp) #end riscv_load_store_hazard_instr_stream_14
209:              add          t1, a1, t0
210:              srli         s9, zero, 13
211:              xori         a7, gp, -673
                  rem          t2, s10, a1
                  sub          t5, a2, a0
                  sltu         a2, ra, tp
                  auipc        t3, 384114
                  c.addi4spn   a3, sp, 112
                  c.slli       t6, 23
                  c.sub        a3, a3
                  divu         a5, a1, s11
                  srl          tp, a5, a6
                  slli         t5, ra, 29
                  c.li         t2, 7
                  srli         s8, s8, 10
                  c.addi       a5, -1
                  bltu         ra, t0, 237f
                  andi         t1, a2, 164
                  c.bnez       a5, 230f
                  c.srli       s1, 19
                  rem          a7, t1, a2
230:              addi         t0, s4, -1425
                  add          t4, s6, t0
                  c.lui        gp, 16
                  divu         t1, a7, ra
                  sltiu        a2, a7, -567
                  c.srai       a3, 13
                  ori          a1, ra, -1148
237:              slli         a3, s7, 13
                  sll          a5, a3, a7
                  c.srli       a2, 11
                  c.andi       a0, -1
                  or           s11, a6, a7
                  bne          s8, s3, 256f
                  bgeu         a5, a4, 255f
                  xor          zero, a1, tp
                  mulhu        s11, tp, s7
                  xor          s0, sp, gp
                  mul          zero, ra, s7
                  bltu         a0, s4, 250f
                  c.nop
250:              rem          a4, s4, s10
                  c.addi16sp   sp, -16
                  addi         a4, t2, -887
                  bgeu         t1, a0, 256f
                  bltu         t0, tp, 266f
255:              c.mv         t3, s1
256:              c.and        a2, s0
                  xori         s5, s8, -1617
                  c.beqz       a2, 268f
                  xor          t2, s6, s2
                  c.lui        t6, 11
                  sll          t0, s1, t3
                  bge          sp, a7, 271f
                  c.add        a3, s7
                  c.add        a5, tp
                  c.slli       a3, 19
266:              c.slli       s7, 4
                  ori          s11, a6, 1319
268:              c.beqz       a3, 278f
                  c.andi       a2, 22
                  blt          zero, a7, 280f
271:              c.lui        a3, 8
                  bne          s4, s0, 278f
                  c.addi4spn   a5, sp, 48
                  add          s1, s11, s4
                  or           s0, sp, a4
                  mulhsu       s5, t4, a5
                  srl          s10, zero, a1
278:              auipc        zero, 500498
                  auipc        a0, 294506
280:              c.addi4spn   a2, sp, 400
                  mulhu        a1, t0, gp
                  c.mv         t2, s1
                  c.addi16sp   sp, 320
                  andi         a4, zero, -1156
                  c.nop
                  sll          t5, a3, ra
                  srl          a6, t1, t4
                  bne          s1, t1, 303f
                  c.and        a5, a2
                  sub          tp, t3, t2
                  bge          t1, sp, 300f
                  bltu         a5, s9, 307f
                  slt          a5, t0, a4
                  sll          a4, s3, s10
                  c.mv         s0, a6
                  c.addi4spn   a3, sp, 112
                  nop
                  c.and        s1, a0
                  c.srli       a5, 8
300:              c.slli       a4, 3
                  c.addi       tp, 16
                  xor          t4, t5, t1
303:              sltu         s8, s6, sp
                  c.beqz       a4, 320f
                  andi         s10, a1, 1241
                  c.addi4spn   s1, sp, 16
307:              c.mv         t6, s0
                  ori          t1, zero, 1023
                  or           tp, t0, a5
                  c.li         t6, 2
                  mul          t1, a1, a7
                  mulhsu       s7, s2, gp
                  sll          tp, a3, s3
                  slli         a1, tp, 1
                  c.mv         a2, s4
                  rem          s10, a0, t0
                  sub          t1, a2, s4
                  nop
                  beq          a6, t5, 329f
320:              rem          a7, gp, t2
                  mulh         t3, s3, t6
                  sltiu        a1, sp, 711
                  divu         a5, t1, ra
                  sub          s11, t4, t1
                  rem          a4, s11, t4
                  c.sub        s0, a1
                  bltu         s2, s1, 341f
                  srai         zero, t5, 24
329:              auipc        t6, 966300
                  sll          s10, a2, s7
                  slt          s9, s8, a1
                  remu         t4, ra, s6
                  c.bnez       a5, 342f
                  srai         s10, s2, 14
                  lui          t1, 114132
                  sub          s7, t5, gp
                  sltu         a7, a5, a4
                  mul          a7, a6, ra
                  sub          zero, s9, a0
                  c.bnez       a0, 352f
341:              xori         a1, zero, 1535
342:              and          s5, ra, s3
                  c.addi16sp   sp, 128
                  beq          t6, t3, 357f
                  mulhsu       zero, a1, s6
                  la           tp, region_1+203 #start riscv_load_store_hazard_instr_stream_12
                  c.li         t5, -1
                  sw           t1, -11(tp)
                  lw           s7, -11(tp)
                  sb           t1, -11(tp)
                  and          zero, a0, ra
                  sw           a4, -11(tp)
                  lw           s0, -11(tp)
                  lhu          s8, -11(tp)
                  lbu          s11, -11(tp)
                  c.srai       a0, 12
                  sh           zero, -11(tp)
                  lbu          s7, -11(tp)
                  lb           t6, -11(tp)
                  c.srli       a1, 23
                  sb           tp, -11(tp)
                  sb           a3, -11(tp)
                  lbu          t0, -11(tp) #end riscv_load_store_hazard_instr_stream_12
                  add          s7, t4, s10
                  bne          tp, s8, 354f
                  bltu         s10, s3, 349f
349:              bltu         t6, tp, 356f
                  rem          s5, a4, ra
                  ori          s8, a5, 286
352:              divu         ra, t5, tp
                  and          gp, s8, a0
354:              sra          a4, s9, t3
                  srl          s5, t4, s10
356:              bge          a0, t1, 376f
357:              c.xor        s0, a2
                  lui          t4, 166972
                  sra          t4, zero, a7
                  c.or         a5, a2
                  divu         a0, a0, ra
                  remu         zero, t6, s1
                  c.srli       a1, 30
                  xori         s11, gp, 1138
                  andi         gp, t3, -548
                  nop
                  blt          t6, s8, 383f
                  c.lui        s11, 16
                  div          t2, t1, gp
                  addi         s3, s10, -381
                  sll          a5, s5, s5
                  c.andi       a5, 28
                  c.andi       s0, 11
                  nop
                  sub          t2, a3, s4
376:              andi         t4, s8, 358
                  c.xor        a1, a2
                  xor          zero, t5, a3
                  nop
                  or           s8, t3, gp
                  c.srli       s1, 9
                  c.lui        s8, 31
383:              c.li         s11, 17
                  srli         sp, t0, 21
                  c.slli       s10, 3
                  remu         a6, s5, a2
                  c.xor        s1, s1
                  c.lui        ra, 6
                  sub          s11, t0, s5
                  c.addi4spn   a4, sp, 368
                  bge          t2, a0, 394f
                  sltu         s1, t4, s2
                  xori         a1, a7, 1925
394:              c.addi16sp   sp, 176
                  mulh         t0, s11, a5
                  srli         zero, a7, 2
                  c.beqz       a5, 398f
398:              c.slli       gp, 9
                  c.andi       a0, -1
                  xor          t2, t4, gp
                  bgeu         s0, s9, 418f
                  c.bnez       a1, 421f
                  lui          t1, 608480
                  srai         t4, a4, 30
                  c.srli       a0, 20
                  srli         ra, tp, 27
                  c.srli       s0, 25
                  sub          a1, s0, a1
                  rem          t2, gp, s5
                  slli         t4, a6, 2
                  div          t0, t2, gp
                  c.mv         ra, s8
                  c.slli       ra, 24
                  c.addi16sp   sp, -16
                  or           s0, s11, sp
                  lui          tp, 240372
                  sub          a6, a6, s3
418:              c.or         a2, a5
                  mul          t5, gp, s7
                  c.addi16sp   sp, 432
421:              c.lui        t5, 6
                  bge          s6, s2, 435f
                  sra          tp, s8, a1
                  c.mv         s8, t4
                  c.bnez       s0, 431f
                  c.addi16sp   sp, 80
                  c.li         a7, 31
                  c.li         t2, -1
                  bge          a5, ra, 430f
430:              c.sub        a3, a1
431:              c.lui        s1, 2
                  c.add        a0, ra
                  mul          zero, a0, s5
                  c.bnez       a2, 436f
435:              ori          s11, s4, 1997
436:              slt          t3, t0, s3
                  auipc        t4, 232927
                  beq          ra, s9, 448f
                  xori         a3, gp, 202
                  sub          a4, s0, s7
                  c.bnez       a0, 448f
                  sra          s0, a5, t3
                  or           s0, s11, s9
                  bge          s2, a3, 459f
                  xor          t3, a1, ra
                  ori          a1, gp, 2010
                  srl          a3, a6, a7
448:              divu         s7, t4, t2
                  c.or         s1, a1
                  andi         t1, t3, -1932
                  c.addi16sp   sp, -16
                  and          s10, a0, t5
                  sra          s10, a0, t2
                  andi         a0, t3, 1033
                  c.bnez       a5, 467f
                  c.nop
                  srl          t1, sp, t3
                  c.andi       a5, -1
459:              c.srli       a4, 8
                  c.or         s0, a0
                  c.addi       s5, -1
                  addi         a0, s4, 1750
                  c.nop
                  or           a5, s4, zero
                  slti         a2, a2, -1294
                  mulh         a3, s1, sp
467:              lui          s3, 362225
                  c.li         a0, 10
                  add          s3, s9, zero
                  sra          a0, s11, s9
                  blt          s7, a1, 477f
                  blt          a5, a1, 492f
                  sltiu        a3, t4, -1704
                  sll          s1, s2, tp
                  slli         t2, t1, 11
                  andi         tp, a2, -1594
477:              c.addi       t3, -1
                  add          t4, a3, a7
                  sltiu        t2, a1, -1031
                  slt          s1, gp, s5
                  c.srli       a3, 21
                  lui          gp, 842351
                  c.srai       a2, 31
                  c.mv         ra, s9
                  c.addi16sp   sp, 464
                  blt          s10, t3, 500f
                  c.and        a4, s1
                  sll          t3, t6, s11
                  c.srai       a3, 14
                  bge          t4, a4, 505f
                  div          t1, a2, zero
492:              bge          t2, s1, 501f
                  rem          t6, gp, t1
                  and          s10, t1, a4
                  bgeu         s10, a1, 505f
                  c.slli       t3, 4
                  divu         t5, t6, s3
                  or           t1, a2, a7
                  mulhu        ra, s5, t4
500:              c.beqz       s1, 503f
501:              bltu         a1, s5, 508f
                  slti         s1, a3, 396
503:              c.andi       s0, 14
                  c.addi16sp   sp, 272
505:              bge          a1, s5, 514f
                  sra          s9, zero, t1
                  sra          tp, sp, ra
508:              c.xor        s1, a1
                  and          t1, tp, a6
                  sra          s11, zero, a2
                  and          a0, ra, s9
                  c.srli       a3, 20
                  auipc        zero, 716595
514:              slt          t4, t0, t1
                  addi         t4, s9, 1562
                  bge          a1, s1, 532f
                  beq          s6, s9, 533f
                  slti         a3, s8, -1178
                  srl          a4, t0, a5
                  srai         a2, t0, 16
                  nop
                  addi         a3, s6, -555
                  srli         sp, a5, 18
                  nop
                  and          s11, s10, a7
                  bne          s0, s6, 543f
                  sub          t3, t0, s8
                  mul          a7, s4, zero
                  c.or         a3, a3
                  mulhsu       s9, s10, t1
                  c.and        s1, s1
532:              andi         s8, a5, 388
533:              c.slli       s0, 21
                  c.nop
                  c.nop
                  bne          a5, sp, 549f
                  c.andi       s0, -1
                  blt          ra, s0, 547f
                  or           a1, t0, s8
                  mulhsu       a0, a1, s1
                  sra          s8, t4, t1
                  srai         ra, t6, 0
543:              divu         s11, s0, gp
                  c.lui        t1, 7
                  div          tp, t6, s7
                  slli         zero, sp, 18
547:              beq          sp, t5, 566f
                  sltiu        s3, t1, -659
549:              and          s9, s2, s1
                  divu         a4, tp, s7
                  mul          gp, ra, a7
                  c.srli       s1, 27
                  add          a5, tp, s0
                  div          t4, tp, s1
                  c.sub        a4, a1
                  bne          a6, s0, 559f
                  auipc        a1, 166191
                  c.nop
559:              bltu         a2, s9, 560f
560:              sra          t2, t0, a7
                  div          t1, t6, s8
                  nop
                  nop
                  sub          zero, a1, a1
                  srl          tp, ra, a6
566:              c.beqz       a2, 572f
                  sra          t0, s5, s8
                  c.li         t4, 23
                  c.xor        a4, s1
                  sra          s0, t0, s11
                  xor          s3, s4, zero
572:              c.sub        s1, a2
                  blt          a1, s8, 581f
                  and          s10, t5, a1
                  ori          sp, sp, -1216
                  xori         t5, sp, -212
                  or           t2, s6, a4
                  slli         t4, ra, 11
                  srai         s9, a0, 4
                  bgeu         t1, a2, 581f
581:              and          s10, ra, a6
                  lw           ra, 4(s6)
                  c.sub        a4, s1
                  srl          sp, a4, t0
                  slti         s10, sp, -1668
                  c.addi       s3, -1
                  addi         s6, s6, 48
                  xori         s8, s6, -639
2150:             addi x26, x1, 0
2150:             jalr x26, x26, 0
sub_2:            add          t0, s9, t5
                  addi         s6, s6, -20
                  remu         zero, a0, a4
                  remu         t1, a2, t0
                  c.addi       s5, -1
                  divu         sp, t1, s4
                  sw           ra, 4(s6)
                  rem          t4, t0, t3
                  la           s0, region_1+1111 #start riscv_load_store_hazard_instr_stream_15
                  lb           gp, -680(s0)
                  lbu          a3, -680(s0)
                  lb           a3, -680(s0)
                  lbu          t3, -680(s0)
                  auipc        s9, 214725
                  lb           s11, -680(s0)
                  lbu          ra, -424(s0)
                  lbu          zero, -780(s0)
                  lb           a0, -14(s0)
                  lb           a3, 576(s0)
                  sb           s6, 576(s0) #end riscv_load_store_hazard_instr_stream_15
                  la           sp, region_0+958 #start load_store_instr_stream_2
                  la           a7, region_0+1650 #start load_store_instr_stream_1
                  lb           zero, -458(a7)
                  la           tp, region_0+462 #start load_store_instr_stream_0
                  lbu          gp, -5(tp)
                  sb           a0, -1027(a7)
                  lb           s7, 13(tp)
                  lb           t1, -1570(a7)
                  sb           s1, -5(tp)
                  lbu          t3, -10(tp)
                  lw           s10, -190(sp)
                  lh           t2, 8(tp)
                  sb           s5, -1057(a7)
                  lw           a1, -494(sp)
                  sh           t6, -238(sp)
                  sw           s5, 6(tp)
                  sh           t3, -4(tp)
                  lh           s5, -66(sp)
                  sb           a0, 313(a7)
                  sb           t3, -463(sp)
                  lb           ra, -907(sp)
                  sb           t6, 289(sp) #end load_store_instr_stream_2
                  lbu          s11, -1289(a7) #end load_store_instr_stream_1
                  lh           t0, -2(tp)
                  sb           s9, 7(tp) #end load_store_instr_stream_0
                  la           sp, region_1+690 #start riscv_load_store_rand_instr_stream_7
                  sw           sp, 6(sp)
                  lb           a0, 16(sp)
                  lb           t0, -15(sp)
                  lbu          s10, 7(sp)
                  c.xor        a1, a4
                  lb           zero, 7(sp)
                  sb           a4, 0(sp)
                  c.slli       gp, 4
                  lb           a6, 9(sp)
                  sra          ra, t0, s4
                  ori          s0, a0, -564
                  sll          s5, s6, tp
                  lh           gp, 0(sp)
                  addi         t3, s10, -1920
                  lbu          zero, -11(sp)
                  lbu          gp, -4(sp)
                  lbu          t6, 7(sp)
                  slti         s7, gp, -880
                  lw           t5, -14(sp)
                  lbu          zero, -3(sp)
                  lbu          s5, 1(sp)
                  lw           gp, 6(sp)
                  c.lui        s9, 4
                  lb           t2, 9(sp)
                  sub          t1, s2, a7
                  sb           t3, 1(sp)
                  sb           a4, 5(sp)
                  sb           s6, 1(sp)
                  lbu          a5, -14(sp)
                  sll          s11, t1, s9
                  c.addi       ra, 30
                  sb           a5, 15(sp)
                  sh           ra, -16(sp) #end riscv_load_store_rand_instr_stream_7
                  la           s3, region_1+1018 #start riscv_load_store_rand_instr_stream_5
                  srli         s8, t0, 2
                  lhu          a1, -612(s3)
                  remu         a2, a4, s3
                  c.xor        a4, a1
                  sll          a5, ra, t4
                  lb           s5, 959(s3)
                  sb           a6, -598(s3)
                  sb           a7, 496(s3)
                  c.srai       a3, 1
                  sb           t3, -625(s3)
                  lbu          sp, -603(s3)
                  auipc        a7, 886223
                  c.add        t4, sp
                  lb           s5, 703(s3)
                  sh           s9, -262(s3)
                  rem          a3, sp, tp
                  lb           s8, -796(s3)
                  c.mv         s1, t2
                  mulh         a4, a0, t5
                  sh           t2, -72(s3)
                  lb           t4, 646(s3)
                  c.addi       t4, 5
                  rem          s5, ra, a2
                  lh           t4, 114(s3)
                  lhu          a0, -158(s3)
                  lb           t1, 240(s3)
                  lh           a1, 362(s3)
                  sb           a1, 70(s3)
                  lb           a0, -505(s3)
                  lb           a0, -677(s3)
                  lb           t1, -74(s3)
                  sb           t2, 21(s3)
                  sltu         zero, s9, s4
                  lb           t2, 231(s3)
                  lbu          a4, -589(s3)
                  lb           s10, -889(s3)
                  sra          t1, s4, a0
                  sh           t4, 968(s3)
                  lui          t6, 286279
                  mul          t0, gp, s1
                  sltu         a6, a0, s0
                  mulhsu       t3, t0, a6
                  sb           a5, 124(s3)
                  lb           s5, 981(s3)
                  sltiu        ra, a1, 331
                  sb           t2, 301(s3)
                  sb           t2, 271(s3) #end riscv_load_store_rand_instr_stream_5
                  la           t5, region_0+47 #start riscv_load_store_rand_instr_stream_4
                  c.mv         t4, s5
                  sh           a2, 49(t5)
                  sb           s5, 83(t5)
                  lb           a7, 199(t5)
                  sb           s9, 27(t5)
                  lbu          s1, 126(t5)
                  lbu          a1, 30(t5)
                  lbu          a7, 215(t5)
                  sb           a4, 180(t5)
                  sb           s9, 254(t5)
                  xor          gp, t0, t0
                  srl          a4, t3, t4
                  srli         t2, ra, 31
                  lb           t4, 137(t5)
                  lbu          a2, 24(t5)
                  rem          s0, s10, s11
                  lbu          ra, -28(t5)
                  ori          a7, ra, -1233
                  addi         a6, s9, -476
                  sb           s2, 210(t5)
                  or           t6, s10, s9
                  sb           s1, 138(t5)
                  slli         t1, t5, 23
                  lbu          sp, 234(t5)
                  sb           s3, 251(t5)
                  lb           t4, 22(t5)
                  sh           s3, 89(t5)
                  c.slli       t3, 10
                  sltu         t3, sp, s4
                  and          t6, a5, tp
                  lh           t3, 235(t5)
                  lh           tp, 133(t5)
                  nop
                  lhu          a6, 187(t5)
                  sb           gp, 134(t5)
                  lb           gp, 82(t5) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_0+1292 #start riscv_load_store_rand_instr_stream_2
                  lh           s11, -1110(sp)
                  xori         t4, a1, -1598
                  lh           s5, -762(sp)
                  sh           a2, -424(sp)
                  c.add        s11, ra
                  div          a1, a5, s7
                  nop
                  sh           a2, 222(sp)
                  lui          t1, 639102
                  slt          s7, sp, t1
                  c.xor        a5, a2
                  sb           s0, -237(sp)
                  sb           s1, 312(sp)
                  addi         t5, a4, 313
                  sltiu        a0, t4, -140
                  slli         s5, t1, 29
                  mulh         gp, t5, a1
                  srli         a5, s11, 25
                  sb           a2, 421(sp)
                  c.lwsp       a7, 52(sp)
                  lb           s11, -315(sp)
                  c.xor        a1, a3
                  lb           t0, -206(sp)
                  c.and        a5, a1
                  lui          zero, 1022997
                  lbu          t2, 121(sp)
                  lb           a4, -567(sp)
                  sb           t0, 233(sp)
                  ori          a5, s1, -612
                  sub          t1, zero, a2
                  c.and        a2, a1
                  lh           s5, -194(sp)
                  lbu          a1, -106(sp)
                  c.mv         t0, s11
                  c.li         a1, -1
                  srli         a3, s8, 28
                  lb           a6, 325(sp)
                  mulh         s5, t5, sp
                  mulhu        t6, t4, t6
                  sw           tp, 164(sp)
                  c.srli       a1, 10
                  sb           s9, -648(sp)
                  lb           s5, -924(sp)
                  lbu          s11, -891(sp)
                  sb           s9, -691(sp)
                  lbu          tp, 173(sp)
                  nop
                  lhu          t1, -1012(sp)
                  sltiu        ra, s7, 436
                  sb           t4, 128(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+1773 #start riscv_load_store_hazard_instr_stream_12
                  sb           a1, -333(sp)
                  lb           t3, -333(sp)
                  sh           s5, -333(sp)
                  lb           t4, -333(sp)
                  rem          t5, s5, t0
                  lb           s0, -333(sp)
                  lb           s9, -333(sp)
                  lw           a4, -333(sp)
                  lw           s5, -333(sp)
                  sb           t1, -333(sp)
                  lbu          a4, -333(sp)
                  lbu          s0, -333(sp)
                  lhu          s11, -333(sp)
                  lhu          s5, -333(sp)
                  lh           s5, -957(sp)
                  lh           a0, -957(sp)
                  lb           zero, -957(sp)
                  remu         a3, t4, s9
                  sw           a4, -957(sp)
                  sub          a2, zero, t4
                  lh           s7, -957(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           sp, region_1+1329 #start riscv_load_store_rand_instr_stream_11
                  lb           s1, 54(sp)
                  mul          t4, s11, ra
                  sltiu        a6, sp, -708
                  addi         gp, a6, -1170
                  lb           t1, 33(sp)
                  sltu         a6, s4, s2
                  rem          t1, t6, s7
                  ori          s1, t2, 1086
                  lhu          a7, -11(sp)
                  c.andi       s1, 19
                  c.mv         s3, s8
                  c.add        a7, s4
                  slli         tp, t3, 9
                  sltu         s7, a4, s5
                  sh           tp, -55(sp)
                  lw           a7, 47(sp)
                  xor          t4, a7, s7
                  lw           t3, 47(sp)
                  sh           s5, -51(sp)
                  c.and        a2, a0
                  lb           a0, 50(sp)
                  sb           a6, 60(sp)
                  mulhu        s8, gp, s6
                  lb           a5, -30(sp)
                  c.mv         gp, s11
                  sltu         a7, a3, s11
                  lh           a0, -33(sp)
                  lhu          t3, -57(sp)
                  lbu          t4, 14(sp)
                  lbu          a7, -19(sp)
                  sb           gp, -51(sp)
                  lb           tp, 36(sp)
                  c.andi       a4, 1
                  lb           t6, 47(sp)
                  lb           t3, 28(sp)
                  lbu          s9, 19(sp)
                  or           a7, t3, s9
                  remu         s8, s7, a4
                  slti         a5, t5, 1669
                  lw           a7, 63(sp)
                  ori          s11, a2, -459
                  sub          gp, t4, t0
                  mul          a0, a6, s3
                  sltu         s0, s6, s8
                  mulhsu       gp, s11, s4
                  c.lui        a7, 19
                  lb           t3, -2(sp) #end riscv_load_store_rand_instr_stream_11
                  la           sp, region_0+60 #start riscv_load_store_hazard_instr_stream_4
                  c.swsp       sp, 0(sp)
                  xori         t4, a3, 662
                  sh           a6, -14(sp)
                  c.swsp       a3, 12(sp)
                  c.swsp       a6, 0(sp)
                  c.lwsp       s11, 12(sp)
                  sb           t1, 11(sp)
                  sh           s2, 10(sp)
                  lb           a5, -10(sp)
                  lhu          t1, -10(sp)
                  sh           sp, -10(sp)
                  sb           s3, 6(sp)
                  lbu          a7, 9(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           a3, region_0+223 #start load_store_instr_stream_1
                  la           t3, region_0+621 #start load_store_instr_stream_2
                  lb           gp, -72(a3)
                  la           s0, region_0+1038 #start load_store_instr_stream_0
                  sb           t5, 748(t3)
                  sb           a2, 37(a3)
                  sb           s0, 813(t3)
                  lbu          sp, -9(s0)
                  lhu          tp, 41(a3)
                  lbu          a7, -13(s0)
                  lb           s7, 1163(t3)
                  sh           a7, 2(s0)
                  sb           s5, 72(t3)
                  lb           t5, 1084(t3)
                  sb           a5, -105(a3)
                  lh           s8, 285(t3)
                  sb           tp, -30(t3)
                  sb           sp, 13(s0)
                  lb           zero, -7(s0)
                  lbu          t1, -274(t3) #end load_store_instr_stream_2
                  sb           s5, 2(s0)
                  sb           gp, -9(s0)
                  sb           t5, 8(a3) #end load_store_instr_stream_1
                  lbu          a5, -7(s0) #end load_store_instr_stream_0
                  la           sp, region_1+787 #start riscv_load_store_rand_instr_stream_1
                  srai         s9, t5, 18
                  sb           a0, 9(sp)
                  lbu          ra, 12(sp)
                  sub          a7, zero, a5
                  sb           tp, -15(sp)
                  sltu         s3, s11, s2
                  lb           t1, 0(sp)
                  sb           s3, 7(sp)
                  mulhu        t5, s10, sp
                  c.srli       a4, 18
                  sb           s10, -3(sp)
                  lhu          s3, -7(sp)
                  sb           s9, 10(sp)
                  sb           a0, 4(sp)
                  c.and        s1, a3
                  sltiu        a1, t4, 1487
                  addi         s3, t2, 1977
                  lbu          gp, 8(sp)
                  srli         t2, s9, 31
                  srli         ra, s0, 7
                  div          s7, a1, a2
                  lbu          s8, -12(sp)
                  mulhsu       s1, s6, a1
                  c.mv         a7, gp
                  sra          s1, s4, gp
                  and          t4, a7, zero
                  sw           t1, -7(sp)
                  c.slli       a0, 12
                  c.lui        a5, 21
                  sb           s11, -7(sp)
                  sltiu        t5, a4, 1104
                  sll          a4, tp, s11
                  ori          t2, ra, -1926
                  sh           a6, -5(sp)
                  sub          ra, t0, s1
                  slli         t5, t1, 1
                  slti         a1, t4, -1789
                  xori         a1, t6, 125
                  lbu          a6, 12(sp)
                  sb           a1, -14(sp) #end riscv_load_store_rand_instr_stream_1
                  la           s11, region_1+185 #start riscv_load_store_hazard_instr_stream_3
                  lb           t3, 41(s11)
                  lhu          tp, -61(s11)
                  c.sub        a0, s0
                  sb           a1, -20(s11)
                  lb           a2, -35(s11)
                  sb           sp, -12(s11)
                  lb           sp, -29(s11)
                  lb           t0, -29(s11)
                  sw           t1, -21(s11)
                  sh           tp, -39(s11)
                  lbu          ra, -43(s11)
                  lhu          t6, -63(s11)
                  lb           t0, 30(s11)
                  sb           t0, 30(s11)
                  lbu          a7, 31(s11) #end riscv_load_store_hazard_instr_stream_3
                  la           sp, region_1+1544 #start riscv_load_store_hazard_instr_stream_2
                  lh           a6, -610(sp)
                  sh           s6, -610(sp)
                  sb           a2, -610(sp)
                  lbu          s0, -261(sp)
                  sb           t5, -261(sp)
                  lbu          s3, -261(sp)
                  srli         zero, s8, 28
                  lb           a5, -261(sp)
                  lbu          a3, -261(sp)
                  sb           zero, -261(sp)
                  lw           s9, -432(sp)
                  sra          s11, s1, t6
                  lbu          s10, -432(sp)
                  lhu          t1, -432(sp)
                  lh           t6, -432(sp)
                  lb           ra, -432(sp)
                  lb           s7, -432(sp)
                  sltu         a4, s5, s5
                  sw           s6, -432(sp)
                  lbu          t2, -432(sp)
                  sb           tp, 295(sp)
                  mulh         s7, s3, s6
                  lb           t2, 354(sp)
                  sh           t3, -738(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           a1, region_1+716 #start riscv_load_store_rand_instr_stream_12
                  rem          tp, gp, s5
                  and          s3, s3, t2
                  c.mv         t6, s8
                  lb           t3, 13(a1)
                  lbu          t6, 6(a1)
                  lbu          t0, -13(a1)
                  c.addi4spn   a3, sp, 992
                  sltiu        t0, t6, -625
                  or           a6, t6, s3
                  remu         gp, a3, t6
                  sb           a4, -6(a1)
                  c.li         s0, 25
                  div          t3, ra, a1
                  c.lw         a0, 0(a1)
                  add          t6, t6, a6
                  lhu          a7, -10(a1)
                  lui          a4, 487942
                  c.srai       s0, 26
                  sb           t3, -13(a1)
                  sb           zero, -15(a1)
                  c.lw         a3, 12(a1)
                  div          s10, s7, a4
                  sb           s7, 13(a1)
                  and          t4, s0, t3
                  lh           a6, -12(a1)
                  mulh         sp, t6, gp
                  sb           s5, -5(a1)
                  lbu          a6, -14(a1)
                  c.slli       a2, 21
                  sub          a3, s0, s7
                  lhu          a7, -6(a1) #end riscv_load_store_rand_instr_stream_12
                  la           s11, region_0+1564 #start riscv_load_store_rand_instr_stream_3
                  or           s3, t4, t4
                  ori          s1, s0, 1443
                  lbu          a3, -218(s11)
                  mulhsu       zero, a1, ra
                  sub          t3, s6, a0
                  and          a1, t2, s0
                  lhu          a4, 122(s11)
                  c.addi       t5, -1
                  lbu          ra, -67(s11)
                  lhu          zero, -172(s11)
                  lb           zero, -162(s11)
                  add          s7, a2, s3
                  sb           s7, 84(s11)
                  c.addi16sp   sp, 336
                  sh           a1, -62(s11)
                  c.xor        s1, a3
                  srl          zero, a4, sp
                  mulh         t4, t4, a7
                  sw           tp, 80(s11)
                  mulhsu       s10, a0, t3
                  c.mv         t1, t4
                  sb           tp, -15(s11)
                  lbu          t2, 145(s11)
                  lh           a3, -34(s11)
                  or           s9, a1, tp
                  c.addi16sp   sp, -16
                  sh           a0, -198(s11)
                  lh           a5, 60(s11)
                  sb           s1, -43(s11)
                  c.or         s0, s1
                  lb           s5, 109(s11)
                  sltiu        a7, t5, 154
                  sh           s5, -204(s11)
                  addi         t3, t6, 827
                  lb           tp, 139(s11)
                  lb           s7, 107(s11)
                  lb           s7, -36(s11)
                  c.srli       a4, 16
                  c.lui        t3, 20
                  lw           t2, 188(s11)
                  c.andi       a5, 29
                  lb           t0, 38(s11)
                  sb           tp, -27(s11) #end riscv_load_store_rand_instr_stream_3
                  la           t5, region_0+808 #start riscv_load_store_rand_instr_stream_14
                  c.lui        s5, 16
                  lh           a4, 438(t5)
                  mulh         a6, zero, s11
                  add          a5, sp, t2
                  sb           ra, -196(t5)
                  lb           a6, -453(t5)
                  sb           tp, 1055(t5)
                  and          a1, t2, t1
                  c.li         a1, 30
                  xor          s10, s4, s3
                  lb           zero, 1089(t5)
                  srli         s11, gp, 28
                  slli         t6, s10, 27
                  srl          s1, a3, t2
                  slt          gp, s3, s5
                  auipc        s10, 535567
                  sh           s1, -404(t5)
                  sb           a6, 838(t5)
                  rem          tp, a6, a2
                  c.xor        a3, s1
                  sb           s3, 644(t5)
                  lbu          t3, -35(t5)
                  c.addi4spn   s1, sp, 304
                  lbu          t4, 114(t5)
                  sb           t6, -14(t5)
                  c.srli       a1, 9
                  c.srli       a2, 13
                  c.addi4spn   a4, sp, 800
                  c.addi       a0, -1
                  srl          a3, s5, t6
                  srli         t3, gp, 5
                  lb           t6, 1016(t5)
                  lw           a0, -116(t5)
                  lhu          s8, 906(t5)
                  c.xor        a4, a2
                  c.nop
                  c.li         a7, 8
                  lb           gp, 371(t5)
                  lhu          a7, 294(t5)
                  sb           a3, -654(t5)
                  ori          s9, s8, -141
                  c.addi16sp   sp, -16
                  lbu          t1, 175(t5)
                  xor          s7, a4, a5
                  lb           a2, 511(t5)
                  c.addi       a7, 17
                  slli         s9, t5, 27
                  lb           a4, 290(t5) #end riscv_load_store_rand_instr_stream_14
                  la           s0, region_1+1280 #start riscv_load_store_hazard_instr_stream_11
                  lbu          s7, 1(s0)
                  lb           ra, -53(s0)
                  sb           t6, -51(s0)
                  lbu          s8, -51(s0)
                  lb           t0, 49(s0)
                  lb           t2, 49(s0)
                  sll          s11, t1, a1
                  lbu          sp, 49(s0)
                  c.lw         s1, 64(s0)
                  ori          s10, s8, -1101
                  lhu          t5, 64(s0)
                  sh           s4, 46(s0)
                  sb           t3, 46(s0)
                  lhu          a5, 46(s0)
                  lbu          s5, 34(s0)
                  c.srli       a4, 12
                  sb           s3, 34(s0)
                  lbu          a2, 34(s0)
                  mulhsu       t5, a2, gp
                  rem          a7, sp, s9
                  lhu          tp, 34(s0) #end riscv_load_store_hazard_instr_stream_11
                  la           t5, region_1+924 #start riscv_load_store_rand_instr_stream_10
                  c.slli       s5, 18
                  or           t2, t0, t1
                  c.nop
                  sub          s7, sp, t5
                  sll          a7, s6, s9
                  mulh         gp, s7, s4
                  remu         t0, s4, s10
                  sw           sp, -780(t5)
                  div          s5, s5, t5
                  c.mv         s7, a7
                  mulh         a0, s1, s5
                  addi         a2, t6, 2033
                  sra          t4, a5, s7
                  sb           gp, -427(t5)
                  lhu          a7, -878(t5)
                  c.lui        a7, 21
                  slti         s7, s10, 1695
                  sw           s1, -844(t5)
                  sb           s7, -730(t5)
                  addi         s8, s9, 1943
                  srai         zero, a1, 16
                  xor          a6, ra, a2
                  slti         s8, t6, 710
                  sra          t4, a2, t3
                  sb           ra, -310(t5)
                  and          a5, s5, gp
                  lbu          s11, -739(t5)
                  mulh         a1, s11, tp
                  sb           s7, 33(t5)
                  c.lui        a5, 4
                  lw           s0, 1056(t5)
                  lb           a1, -886(t5) #end riscv_load_store_rand_instr_stream_10
                  la           a5, region_0+219 #start riscv_load_store_hazard_instr_stream_8
                  lhu          a4, -41(a5)
                  sb           a4, 56(a5)
                  lh           a2, 33(a5)
                  sh           ra, 33(a5)
                  lbu          s3, 64(a5)
                  lbu          a4, 64(a5)
                  sb           t3, -54(a5)
                  sb           t4, 19(a5)
                  c.sub        s1, a5
                  lbu          a1, 19(a5)
                  lb           s5, 19(a5)
                  lbu          a3, 19(a5)
                  sb           a7, 19(a5)
                  sh           zero, 19(a5) #end riscv_load_store_hazard_instr_stream_8
                  la           t6, region_1+655 #start riscv_load_store_rand_instr_stream_8
                  lb           s7, 702(t6)
                  lui          t4, 719564
                  nop
                  slt          a1, zero, t0
                  sw           s10, 837(t6)
                  c.sub        s0, a3
                  c.and        s1, a3
                  c.mv         gp, t4
                  lhu          a5, 1099(t6)
                  lui          sp, 83022
                  sb           t3, 106(t6)
                  lb           t4, 1144(t6)
                  slti         s3, a6, -628
                  ori          s11, s5, -1826
                  lui          s3, 880864
                  sb           t0, -113(t6)
                  lb           s5, -227(t6)
                  sll          ra, ra, s1
                  srl          s9, s11, s8
                  sh           s1, 759(t6)
                  sltiu        s7, t2, -855
                  sw           s5, 1169(t6)
                  lhu          s9, 1071(t6)
                  slti         t5, tp, 357
                  lb           s3, -296(t6)
                  c.addi16sp   sp, -16
                  sh           zero, 197(t6)
                  nop
                  sll          t2, s3, s11
                  c.addi16sp   sp, 64
                  lh           t1, -423(t6)
                  add          s11, a5, s5
                  lhu          t1, -525(t6)
                  sb           t4, 78(t6)
                  lbu          a6, 481(t6)
                  lbu          a2, 2(t6)
                  sub          s10, s1, s4
                  c.addi16sp   sp, 256
                  auipc        zero, 674466
                  lb           s5, 906(t6)
                  lbu          a7, -381(t6)
                  sll          s1, s0, gp
                  or           s10, ra, sp
                  c.or         s1, a0
                  c.xor        a1, s0
                  sll          s0, s11, t3
                  sltu         a7, tp, s8
                  sb           t2, 807(t6)
                  lb           t2, 1340(t6) #end riscv_load_store_rand_instr_stream_8
                  la           t0, region_0+475 #start load_store_instr_stream_1
                  la           t5, region_0+1159 #start load_store_instr_stream_0
                  sb           a2, -176(t0)
                  lbu          gp, -236(t0)
                  lb           s0, -250(t5)
                  lh           a2, -255(t0)
                  sb           ra, 100(t0)
                  sb           s3, -231(t0)
                  lbu          s10, -78(t5)
                  sb           s5, -168(t0)
                  lhu          s9, 103(t0)
                  lhu          a0, -193(t5)
                  lb           s5, -13(t0)
                  lb           zero, 207(t0)
                  sb           s5, -24(t5)
                  lb           s10, -94(t0) #end load_store_instr_stream_1
                  lb           zero, -80(t5) #end load_store_instr_stream_0
                  la           t0, region_0+879 #start riscv_load_store_hazard_instr_stream_1
                  andi         s8, t6, -1738
                  sb           a6, 148(t0)
                  lbu          zero, 148(t0)
                  c.or         s0, s0
                  lbu          s9, -226(t0)
                  lb           s5, -226(t0)
                  lb           s9, -226(t0)
                  c.sub        a5, a0
                  sb           sp, -226(t0)
                  sb           s10, -226(t0)
                  sb           s4, -226(t0)
                  lb           ra, -226(t0)
                  sb           zero, -226(t0)
                  lbu          a3, -226(t0)
                  lbu          s8, -226(t0)
                  lbu          t3, -226(t0)
                  sb           s6, -226(t0)
                  lbu          tp, -226(t0)
                  lbu          a4, 216(t0)
                  sb           t4, 220(t0)
                  sb           gp, 220(t0) #end riscv_load_store_hazard_instr_stream_1
                  la           s7, region_1+458 #start riscv_load_store_hazard_instr_stream_13
                  lb           s0, 197(s7)
                  sb           s2, 847(s7)
                  lb           a7, 847(s7)
                  lb           s0, 847(s7)
                  sw           zero, 342(s7)
                  nop
                  andi         s5, sp, 710
                  lw           s11, 342(s7)
                  sb           sp, 342(s7)
                  lb           s3, 342(s7)
                  sltu         a6, a2, a6
                  sb           gp, 999(s7)
                  xor          tp, a1, t4
                  mul          a3, t5, s7
                  slli         t1, s5, 5
                  sb           s3, 999(s7)
                  lb           a6, 999(s7)
                  lbu          s0, 999(s7)
                  lh           s8, 318(s7)
                  sb           sp, 318(s7)
                  lb           ra, 247(s7) #end riscv_load_store_hazard_instr_stream_13
                  la           a0, region_0+614 #start riscv_load_store_rand_instr_stream_13
                  nop
                  andi         s3, s2, 1820
                  or           zero, a6, s7
                  lb           t1, 9(a0)
                  c.addi4spn   a4, sp, 736
                  slti         zero, s2, -66
                  sb           a5, -1(a0)
                  sh           s9, -2(a0)
                  lbu          s7, 16(a0)
                  rem          s9, a2, s1
                  sltiu        gp, a0, -1893
                  nop
                  c.srai       s1, 11
                  mulhu        a4, t0, s5
                  c.xor        a2, a1
                  c.addi4spn   s1, sp, 608
                  sra          s5, t2, s5
                  lb           a7, -8(a0)
                  mulh         zero, s0, t1
                  auipc        s3, 244892
                  mulh         a6, s4, a6
                  lbu          s3, 1(a0)
                  lb           a4, -2(a0)
                  rem          a4, t6, t0
                  lh           t4, 14(a0)
                  sb           a3, -7(a0)
                  addi         a3, t1, 288
                  sh           t4, -8(a0)
                  mulh         a1, a7, s0
                  auipc        s8, 312236
                  sb           a2, 14(a0)
                  slt          s5, t1, s4
                  c.addi       sp, 27
                  srai         s7, a3, 10
                  sb           t0, 1(a0)
                  sra          t6, s2, s5
                  lh           s10, -6(a0)
                  divu         s8, a4, s3
                  lw           gp, 10(a0)
                  c.or         s1, a1
                  sll          s9, a3, s9
                  c.xor        a4, a3
                  sh           s9, 10(a0) #end riscv_load_store_rand_instr_stream_13
                  la           tp, region_1+715 #start riscv_load_store_hazard_instr_stream_6
                  lb           s3, -451(tp)
                  lhu          t4, -451(tp)
                  lw           s0, -451(tp)
                  sw           zero, -451(tp)
                  lw           t4, -451(tp)
                  lw           t5, -451(tp)
                  lh           s1, -451(tp)
                  lbu          a4, -451(tp)
                  lh           a2, -451(tp)
                  sb           a4, -451(tp)
                  lb           t1, 434(tp)
                  lbu          t1, 434(tp)
                  sb           t5, 434(tp)
                  srai         a1, ra, 31
                  lbu          gp, 434(tp)
                  lbu          ra, 354(tp)
                  lb           t2, 354(tp) #end riscv_load_store_hazard_instr_stream_6
                  la           a4, region_1+184 #start riscv_load_store_rand_instr_stream_0
                  slli         s1, t6, 17
                  sb           gp, 56(a4)
                  lbu          t6, -45(a4)
                  lbu          s0, 39(a4)
                  srai         ra, a4, 28
                  divu         zero, t5, s11
                  rem          a7, gp, tp
                  xor          sp, zero, sp
                  c.lui        s9, 20
                  c.and        a5, s1
                  xor          a3, s9, zero
                  srai         t1, a4, 25
                  c.and        s1, a1
                  lbu          s11, 49(a4)
                  sw           t5, 52(a4)
                  lb           s9, 29(a4)
                  sb           s2, 34(a4)
                  lbu          s11, -9(a4)
                  c.mv         t2, t0
                  lb           s9, 54(a4)
                  c.or         a0, s0
                  sh           s0, -42(a4)
                  lbu          a6, -23(a4)
                  lb           a3, 52(a4)
                  xor          s8, t0, s3
                  c.addi16sp   sp, 336
                  sb           a5, -41(a4)
                  lb           a6, 52(a4)
                  c.add        s10, a7
                  lh           s7, 12(a4)
                  sb           s3, -5(a4)
                  sw           a2, 52(a4)
                  lhu          a0, -20(a4)
                  sw           s8, -16(a4)
                  lbu          s7, 7(a4)
                  sb           s9, -63(a4) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_1+1262 #start riscv_load_store_rand_instr_stream_6
                  lb           s8, 7(sp)
                  lb           tp, -23(sp)
                  sh           t4, 2(sp)
                  lb           a2, 17(sp)
                  sra          gp, s5, a5
                  divu         s1, a7, t0
                  lbu          s8, -44(sp)
                  slti         t0, s11, 968
                  srl          s5, a3, a3
                  lhu          a5, 4(sp)
                  sb           t6, -23(sp)
                  lh           s0, 40(sp)
                  ori          a0, t0, -676
                  lbu          s5, 23(sp)
                  sll          t2, a5, t2
                  sub          s7, a4, a6
                  sh           t0, -48(sp)
                  lb           tp, 3(sp)
                  c.andi       a0, 7
                  lbu          s11, -33(sp)
                  lbu          tp, 10(sp)
                  sw           a1, -10(sp)
                  c.nop
                  sb           s2, -61(sp)
                  addi         t6, s7, 100
                  c.li         a1, 9
                  c.li         a7, 12
                  lw           s11, -10(sp)
                  sb           s2, -40(sp)
                  slti         t1, a5, -1388
                  srli         t5, t3, 4
                  slti         s1, a7, -1454
                  mulh         a2, a3, s11
                  sb           gp, -33(sp)
                  lbu          s5, 13(sp)
                  and          a4, a3, s8
                  sb           s8, -20(sp)
                  sb           ra, -51(sp)
                  sb           s7, 63(sp)
                  lbu          s10, 44(sp)
                  mul          s1, t4, t6
                  auipc        s11, 255294
                  mul          s7, a3, s9
                  sll          s0, t0, a0
                  lb           t6, 1(sp)
                  lbu          a7, 56(sp)
                  sb           a3, 28(sp)
                  c.srli       a2, 5
                  lbu          a1, 15(sp) #end riscv_load_store_rand_instr_stream_6
                  la           sp, region_0+790 #start riscv_load_store_rand_instr_stream_15
                  lh           t2, 14(sp)
                  lh           s1, 10(sp)
                  sb           a3, -13(sp)
                  c.srli       s0, 20
                  sb           s1, 9(sp)
                  lbu          tp, -7(sp)
                  c.li         a5, -1
                  lbu          s1, -5(sp)
                  sltu         s1, a4, a3
                  c.sub        a5, a3
                  c.nop
                  lh           ra, 16(sp)
                  sh           a7, 10(sp)
                  xor          a4, s2, t3
                  lbu          a6, 0(sp)
                  c.or         a5, s1
                  sb           a0, -11(sp)
                  c.mv         t1, t3
                  lb           zero, 0(sp)
                  lbu          a1, 10(sp)
                  c.or         a2, a0
                  ori          a5, t5, 1834
                  sb           s1, 12(sp)
                  c.add        a2, a1
                  srl          gp, gp, t2
                  lh           gp, 8(sp)
                  c.xor        a5, s1
                  sb           s7, 0(sp)
                  c.addi       s0, 12
                  lbu          t6, 1(sp)
                  sw           s4, 6(sp)
                  sh           t3, 8(sp)
                  c.slli       s1, 30
                  sub          s11, t5, t3
                  sra          a1, s3, s3
                  lw           a6, 10(sp)
                  mul          t4, s2, s10
                  slti         s3, s1, 652
                  sb           t0, -7(sp)
                  lb           a0, -11(sp)
                  div          s9, t6, s0
                  sb           a6, -13(sp)
                  lhu          tp, 0(sp)
                  sb           tp, 5(sp)
                  sb           s5, -1(sp)
                  ori          gp, a6, 440
                  lbu          ra, 3(sp)
                  sb           s0, -13(sp)
                  c.addi       s0, 26
                  mul          s11, gp, s3
                  mulh         t4, a1, a3
                  lb           t5, 8(sp)
                  lbu          zero, -15(sp)
                  c.xor        a2, a2
                  lb           a3, -5(sp) #end riscv_load_store_rand_instr_stream_15
                  la           s8, region_1+1393 #start riscv_load_store_hazard_instr_stream_0
                  lb           a4, 282(s8)
                  sw           s7, -1045(s8)
                  nop
                  lbu          s1, 79(s8)
                  lbu          t4, -1034(s8)
                  lbu          s9, -1034(s8)
                  lb           a1, 449(s8)
                  sb           gp, -52(s8)
                  lb           s0, -862(s8)
                  sltu         a1, a4, a1
                  sb           t0, -862(s8)
                  lbu          t1, 508(s8)
                  lhu          a6, 137(s8)
                  lb           a1, -554(s8)
                  lbu          a3, 269(s8)
                  lui          s0, 855740
                  sb           a1, 269(s8)
                  lh           t4, -167(s8)
                  srli         a6, s8, 21
                  c.srai       a0, 1
                  mulhu        t1, s5, a2
                  lb           t6, -42(s8) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+1963 #start riscv_load_store_rand_instr_stream_9
                  sb           tp, -38(sp)
                  lb           t1, 35(sp)
                  c.li         t3, -1
                  sb           s0, 28(sp)
                  sb           tp, -31(sp)
                  lb           a2, 20(sp)
                  sb           s2, -16(sp)
                  mulhsu       ra, ra, s10
                  lhu          t2, -9(sp)
                  lbu          s1, -38(sp)
                  rem          a5, s8, s1
                  sh           t6, -37(sp)
                  lui          s7, 646267
                  lbu          a4, -19(sp)
                  sb           s4, -56(sp)
                  lw           a6, 13(sp)
                  srai         a3, a0, 11
                  lbu          s5, 25(sp)
                  lb           a2, -44(sp)
                  c.xor        a5, a2
                  sb           s4, -54(sp)
                  c.lui        s0, 19
                  c.sub        a1, s1
                  lb           t0, -28(sp)
                  lb           s8, 6(sp)
                  c.add        t2, a1
                  lb           t2, 35(sp)
                  c.srai       a0, 11
                  mulhu        s3, s2, t2
                  and          s7, sp, s6
                  slli         a7, t5, 25
                  sb           a4, 30(sp)
                  c.srli       a0, 20
                  slt          s7, a0, t0
                  lhu          a0, -61(sp)
                  c.nop
                  c.xor        a2, a0
                  slti         t1, a6, 1631
                  slti         t6, a5, 1112
                  lbu          s10, 20(sp)
                  lb           zero, -58(sp) #end riscv_load_store_rand_instr_stream_9
                  la           a4, region_1+514 #start load_store_instr_stream_2
                  lb           a1, 47(a4)
                  la           t1, region_1+1882 #start load_store_instr_stream_1
                  sh           t1, -4(t1)
                  la           s10, region_1+1634 #start load_store_instr_stream_0
                  lh           t6, -62(t1)
                  sb           s7, -5(s10)
                  sb           a3, 63(a4)
                  lbu          t0, -43(s10)
                  lb           s0, 28(s10)
                  sb           t3, 8(a4)
                  lbu          s3, -19(a4)
                  sb           zero, 38(t1)
                  sh           s2, -24(a4)
                  sb           ra, -46(s10)
                  lb           sp, 33(a4)
                  lhu          gp, -76(t1)
                  lb           a7, 8(s10)
                  lhu          s0, -30(t1)
                  lb           a3, -13(t1)
                  sb           s10, -93(t1)
                  lbu          s3, 63(s10)
                  lbu          ra, -43(t1)
                  lb           s9, 11(t1)
                  sh           s3, -68(t1) #end load_store_instr_stream_1
                  lb           t5, 45(a4) #end load_store_instr_stream_2
                  sh           a0, -22(s10)
                  lb           s1, -25(s10) #end load_store_instr_stream_0
                  la           t6, region_1+584 #start riscv_load_store_hazard_instr_stream_5
                  sb           tp, 57(t6)
                  sw           s6, -48(t6)
                  lb           gp, -55(t6)
                  sub          a2, t3, t6
                  sb           t0, -55(t6)
                  remu         s3, t2, a2
                  lh           s8, 2(t6)
                  lb           s5, 2(t6)
                  lb           a1, -57(t6)
                  lbu          a1, 43(t6)
                  lhu          a4, 36(t6)
                  lb           t1, -12(t6)
                  c.addi       s8, 18
                  sb           t5, -58(t6)
                  lb           s8, -38(t6)
                  lb           a3, -38(t6)
                  lh           a2, -38(t6)
                  sb           sp, -64(t6)
                  lb           s7, -15(t6) #end riscv_load_store_hazard_instr_stream_5
                  la           tp, region_0+561 #start riscv_load_store_hazard_instr_stream_9
                  sb           t4, 683(tp)
                  lbu          t0, 1048(tp)
                  sb           sp, 1048(tp)
                  lb           a7, 1048(tp)
                  lb           t3, 797(tp)
                  lh           zero, 693(tp)
                  lh           t6, 693(tp)
                  lbu          a0, 693(tp)
                  lbu          a2, 1245(tp)
                  lbu          s1, 1245(tp)
                  lhu          s10, 1245(tp)
                  lhu          a0, 1245(tp)
                  ori          a7, s10, -124
                  lbu          s8, 1245(tp)
                  slt          t6, a4, s1
                  c.xor        a5, a2
                  and          s10, s7, a2
                  sb           t5, -201(tp)
                  lb           a3, -79(tp)
                  lbu          t5, 124(tp)
                  xori         s9, a3, -898
                  lbu          s0, 1186(tp)
                  sb           a2, 1186(tp) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_0+313 #start riscv_load_store_hazard_instr_stream_7
                  lh           s0, -115(sp)
                  sh           t0, -115(sp)
                  lbu          a4, -115(sp)
                  lb           a6, -115(sp)
                  lbu          t5, -115(sp)
                  sb           t0, -130(sp)
                  sub          gp, a4, a1
                  lb           t2, -130(sp)
                  sb           s8, -130(sp)
                  lb           t6, -130(sp)
                  lbu          s11, -130(sp)
                  slti         t4, a0, -1079
                  c.li         s9, 17
                  c.sub        a3, a0
                  lbu          a4, -130(sp)
                  lb           s1, -130(sp)
                  lb           s1, -130(sp)
                  lb           a7, -130(sp)
                  sb           t2, -130(sp)
                  lb           a6, -130(sp)
                  and          gp, a6, t3
                  lbu          s10, -130(sp)
                  mulhsu       s8, s11, a5
                  lbu          s5, -130(sp)
                  lb           a5, -130(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_1+1548 #start riscv_load_store_hazard_instr_stream_14
                  lh           a3, -46(sp)
                  lb           s9, -19(sp)
                  lbu          s11, -61(sp)
                  c.lwsp       ra, 8(sp)
                  lb           s0, -55(sp)
                  lb           a4, 11(sp)
                  lbu          s9, 11(sp)
                  lb           gp, 11(sp)
                  c.xor        a3, a3
                  rem          s1, a2, zero
                  sb           a1, 11(sp)
                  lbu          a2, 11(sp)
                  sb           a4, 11(sp) #end riscv_load_store_hazard_instr_stream_14
                  c.and        a2, a5
                  slli         s11, s2, 9
                  ori          a2, s10, 304
                  mulh         a2, s6, a6
                  srli         a0, a5, 10
                  lui          t2, 116361
                  and          s0, a2, s3
                  c.li         sp, -1
                  sub          zero, tp, s3
                  xor          t1, t1, sp
                  c.srli       a4, 24
                  beq          t4, s2, 24f
                  remu         a5, t1, s1
                  c.bnez       a4, 22f
                  c.srai       s0, 21
                  xor          s7, s5, tp
                  c.andi       a5, 1
                  sll          gp, s6, a6
                  ori          t1, s3, 1313
                  c.beqz       a0, 30f
                  ori          t3, s5, -901
                  beq          a5, s8, 29f
22:               blt          s0, a3, 37f
                  andi         tp, tp, 1450
24:               mulh         s1, tp, s5
                  and          a7, s4, a4
                  beq          s10, t2, 37f
                  mulhsu       a1, s3, t6
                  c.srli       s1, 1
29:               bne          s11, s3, 39f
30:               c.addi16sp   sp, 368
                  c.addi       s0, 17
                  and          s7, a5, a5
                  addi         t1, a3, -1866
                  c.xor        a1, a3
                  divu         gp, s9, t4
                  c.or         s1, a2
37:               c.or         s1, a3
                  c.srai       s0, 21
39:               bne          zero, t2, 43f
                  blt          t3, a1, 53f
                  slti         zero, t0, 919
                  c.srai       a1, 6
43:               sltiu        s0, t4, -1053
                  remu         sp, a1, s8
                  c.slli       ra, 2
                  c.and        s1, a1
                  c.or         a5, a4
                  xor          t3, gp, s9
                  c.addi4spn   a0, sp, 640
                  c.xor        a3, a4
                  c.xor        a4, a0
                  xor          tp, t6, s7
53:               divu         s8, a3, t4
                  slli         ra, t1, 24
                  beq          tp, a5, 61f
                  c.lui        a2, 31
                  c.li         t3, 6
                  addi         zero, a7, 1254
                  c.beqz       a5, 74f
                  xor          ra, a6, a5
61:               c.addi       s10, -1
                  c.slli       s9, 30
                  sltu         a3, s1, t4
                  c.addi4spn   s0, sp, 816
                  mulhsu       t2, s6, a7
                  c.srli       a1, 24
                  c.nop
                  c.andi       s0, 22
                  c.andi       a5, 9
                  blt          sp, a1, 79f
                  lui          gp, 92621
                  beq          s6, t6, 81f
                  srli         t6, gp, 13
74:               mulhsu       s11, a5, t0
                  sltiu        a7, s1, 1672
                  c.sub        s1, s0
                  c.addi       s10, -1
                  addi         s0, s6, -1830
79:               xor          gp, sp, s5
                  sra          a1, t2, t4
81:               c.bnez       a3, 89f
                  c.mv         a5, a4
                  and          sp, s3, s8
                  c.addi4spn   a0, sp, 336
                  c.addi16sp   sp, -16
                  c.srai       a4, 5
                  c.addi       t4, 7
                  mulh         t5, s2, a4
89:               mulhu        a7, t6, t6
                  c.li         t6, 16
                  c.beqz       a0, 105f
                  ori          s9, t5, -353
                  xori         tp, s8, -808
                  mul          s1, a5, s9
                  c.or         s0, s0
                  c.xor        a5, a5
                  sltiu        t6, a6, -1905
                  c.and        a3, a0
                  c.beqz       a1, 113f
                  sll          t3, a2, sp
                  divu         tp, t2, s0
                  sll          ra, t0, tp
                  sra          s5, t3, s5
                  lui          t2, 562810
105:              slli         t0, a2, 28
                  xor          a3, gp, s4
                  mulh         a3, a0, s3
                  divu         a5, t6, s10
                  remu         tp, s0, gp
                  c.addi16sp   sp, 192
                  srli         gp, s2, 31
                  bne          t1, a4, 125f
113:              c.addi       t2, 5
                  xori         s1, s9, -653
                  sub          tp, s1, t5
                  slt          ra, zero, a0
                  bge          s11, s5, 135f
                  bge          s3, s11, 138f
                  mulhu        t6, a3, s0
                  remu         s8, tp, s9
                  slti         s8, a6, -1980
                  xori         a7, s8, 1184
                  sltiu        gp, s11, -346
                  c.bnez       a3, 126f
125:              auipc        t4, 899660
126:              c.beqz       a1, 132f
                  lui          a7, 880926
                  mulhu        t4, a6, t0
                  bgeu         s10, a4, 145f
                  ori          a0, t3, -1448
                  c.or         a4, s0
132:              c.addi       t0, 21
                  divu         a2, a1, a0
                  c.andi       a2, 8
135:              bne          s8, sp, 140f
                  ori          zero, s9, -1876
                  andi         t5, s4, -159
138:              or           t4, t5, s9
                  c.srai       a5, 27
140:              lui          s0, 555962
                  or           zero, t1, s5
                  c.addi       t3, 1
                  c.addi       t1, -1
                  div          sp, t3, s9
145:              auipc        t6, 980721
                  c.srli       s1, 12
                  sll          zero, t0, t5
                  slli         t1, s9, 1
                  bge          t3, t5, 158f
                  c.beqz       s1, 165f
                  sra          t0, s1, s2
                  xor          a2, s5, a4
                  sub          s8, s10, a4
                  beq          t3, sp, 157f
                  srl          a2, t1, a7
                  c.lui        t6, 10
157:              mulh         a2, a3, t4
158:              c.slli       sp, 29
                  xor          s10, ra, s11
                  c.lui        t1, 9
                  c.beqz       s1, 169f
                  addi         a0, a5, -2045
                  c.lui        a4, 13
                  c.bnez       a1, 179f
165:              srli         t2, t0, 31
                  c.addi       t5, -1
                  bne          s7, a5, 170f
                  c.sub        a4, a0
169:              remu         gp, s8, zero
170:              add          s9, s8, s3
                  sub          zero, s6, a4
                  mulh         t1, t6, ra
                  bne          s10, s11, 191f
                  sltu         a7, s8, a2
                  sll          a5, s11, s2
                  bge          a3, t1, 182f
                  srli         gp, a0, 29
                  bgeu         a3, s10, 191f
179:              add          a1, t5, a2
                  c.nop
                  mulhu        a1, t2, s1
182:              bge          a3, a3, 187f
                  div          s10, t6, s5
                  c.xor        s1, s1
                  and          s0, a4, t2
                  bgeu         a2, s5, 194f
187:              sltu         s0, t3, t6
                  slti         s5, tp, 1341
                  sra          s9, a5, sp
                  c.srli       a4, 4
191:              sub          a2, s10, s0
                  sltiu        s10, s0, 1823
                  sub          a3, s11, a4
194:              lui          a5, 966885
                  lui          s3, 638761
                  bltu         t6, t1, 206f
                  lui          t3, 866389
                  slli         s5, t5, 8
                  sra          s9, s4, t6
                  c.addi4spn   a3, sp, 416
                  sltu         gp, s7, t0
                  c.add        s5, t1
                  and          a7, s5, s5
                  or           s9, zero, s6
                  sra          zero, a0, s7
206:              slt          a7, ra, a7
                  c.srli       a2, 17
                  c.mv         ra, a7
                  or           a4, ra, t4
                  xori         t6, s8, -294
                  mulhsu       t5, s8, t2
                  bne          a2, s6, 227f
                  srli         t6, s9, 15
                  rem          zero, sp, a3
                  mulh         a6, t3, s2
                  rem          zero, zero, s1
                  beq          a2, a0, 232f
                  sltu         a2, s8, s1
                  c.addi       a5, -1
                  srl          t5, s9, s4
                  srli         s1, t2, 22
                  slli         t0, s6, 24
                  bltu         a5, t5, 232f
                  bgeu         s7, ra, 242f
                  sll          a3, ra, s6
                  c.mv         ra, gp
227:              slt          a0, a6, gp
                  c.or         s0, a4
                  xori         sp, t4, 294
                  srai         t3, s8, 19
                  c.beqz       s1, 233f
232:              srai         a2, s4, 18
233:              c.srli       a5, 14
                  c.or         a5, a0
                  c.addi       t4, -1
                  c.srli       a3, 31
                  sll          s1, s10, ra
                  mul          a2, a6, gp
                  bne          a1, a4, 255f
                  slti         a6, t3, -292
                  srli         a7, s4, 4
242:              mulh         gp, t2, s8
                  c.andi       s1, 26
                  srli         s8, t6, 25
                  c.bnez       a3, 253f
                  sltu         t5, ra, t3
                  blt          t2, s9, 255f
                  srli         tp, s8, 0
                  c.or         s0, s0
                  nop
                  blt          s8, gp, 266f
                  c.xor        a4, a3
253:              srai         tp, a1, 25
                  c.srai       a1, 17
255:              c.bnez       a4, 264f
                  xori         s11, a7, -702
                  andi         s7, t5, -1914
                  or           a0, s4, t5
                  sub          a4, s2, a2
                  nop
                  c.bnez       a0, 275f
                  sra          t4, a7, t6
                  sra          ra, a0, s3
264:              sub          t4, s10, t1
                  remu         a4, a3, s6
266:              mulhsu       tp, t0, t6
                  mulhu        ra, a3, a4
                  c.addi4spn   a4, sp, 608
                  srai         a7, ra, 22
                  sub          a7, a6, t1
                  c.srli       s1, 24
                  c.or         a3, s0
                  and          t4, s3, zero
                  andi         a0, s3, 719
275:              c.xor        a0, a1
                  c.srli       a1, 1
                  bgeu         t5, zero, 295f
                  c.lui        gp, 15
                  divu         t4, tp, s5
                  bne          a0, a1, 289f
                  c.or         a4, a3
                  or           s9, t2, s9
                  c.add        s5, t0
                  c.xor        a2, a3
                  lui          t1, 222123
                  c.sub        a1, s0
                  beq          t6, t2, 296f
                  c.add        s0, a4
289:              slli         s7, s10, 0
                  srl          s1, t1, s5
                  c.addi       a4, -1
                  c.addi4spn   a3, sp, 912
                  slt          s1, a2, sp
                  c.xor        s1, a0
295:              c.bnez       a5, 306f
296:              and          s10, a0, a2
                  bltu         zero, s4, 300f
                  sra          t6, s3, s0
                  c.mv         ra, a1
300:              c.nop
                  c.add        a1, s9
                  srli         s10, ra, 18
                  c.addi16sp   sp, -16
                  c.or         a0, a0
                  c.or         a4, a2
306:              bltu         a2, a6, 321f
                  c.srli       a0, 31
                  srli         a4, t4, 24
                  c.srli       a1, 23
                  c.nop
                  c.slli       t2, 31
                  c.addi4spn   s1, sp, 896
                  mulhsu       s10, s2, gp
                  c.srai       a1, 23
                  c.addi16sp   sp, -16
                  c.li         a7, 31
                  c.andi       s1, 20
                  addi         s0, s5, -1502
                  nop
                  la           t2, region_1+910 #start riscv_load_store_hazard_instr_stream_10
                  lb           s8, 5(t2)
                  lb           s8, -43(t2)
                  srai         a2, gp, 12
                  lhu          a1, -38(t2)
                  lb           s7, 5(t2)
                  lh           t3, 56(t2)
                  lb           s11, 52(t2)
                  c.li         s1, -1
                  sltu         tp, s10, t4
                  sb           s11, 57(t2)
                  c.addi4spn   a2, sp, 368
                  lb           tp, 57(t2)
                  sb           s2, 30(t2)
                  lhu          s5, 30(t2)
                  c.andi       s0, -1
                  lb           ra, -45(t2)
                  lb           a5, -45(t2)
                  sb           zero, 59(t2)
                  lbu          s9, 59(t2) #end riscv_load_store_hazard_instr_stream_10
                  c.srai       a4, 27
321:              slli         a2, t1, 27
                  srl          s7, t2, a7
                  nop
                  rem          s7, t3, zero
                  bltu         t2, s5, 328f
                  sub          a3, ra, s1
                  mul          t0, s3, s2
328:              slti         a3, s5, -1232
                  ori          tp, s6, 2038
                  c.bnez       a2, 334f
                  add          a2, ra, tp
                  srai         a1, a2, 7
                  c.addi       s8, 15
334:              mulhu        s3, a5, s7
                  srl          s8, s7, a5
                  mul          a2, t4, a7
                  rem          tp, s0, s2
                  srl          a5, s10, a3
                  slli         zero, s0, 21
                  blt          t4, zero, 360f
                  auipc        a6, 633441
                  bltu         s2, s9, 348f
                  bne          t3, a6, 356f
                  addi         tp, t5, -1398
                  c.addi       s11, -1
                  lui          s9, 477093
                  sub          ra, tp, t0
348:              bge          a7, s1, 361f
                  add          t6, ra, a2
                  mulhsu       a1, t4, t4
                  addi         s9, ra, -1105
                  bgeu         s4, s8, 366f
                  c.and        s1, a5
                  xori         t0, s4, 14
                  c.srli       a3, 6
356:              bltu         a3, t1, 367f
                  xor          a1, s10, a1
                  c.addi       t5, -1
                  mulhu        a6, s2, s6
360:              div          t4, s9, t4
361:              rem          t4, sp, s9
                  and          t1, ra, s3
                  c.slli       s9, 24
                  c.bnez       a4, 374f
                  add          a0, a7, s3
366:              c.add        t3, s9
367:              c.slli       a3, 18
                  c.or         s1, s1
                  sltiu        zero, s3, 1085
                  c.and        a5, a2
                  srli         ra, a2, 2
                  lui          s5, 782458
                  mulhsu       t3, t0, tp
374:              slti         a3, t1, -505
                  sub          s5, s10, t4
                  srl          s1, a7, s11
                  sra          s5, a4, s2
                  bge          zero, s6, 393f
                  addi         t0, t2, -1866
                  sll          s11, a1, t6
                  c.andi       a5, 7
                  c.add        s3, tp
                  mul          ra, a3, s10
                  c.srai       s0, 15
                  addi         a1, t4, -998
                  rem          ra, a4, a5
                  srli         t4, s8, 31
                  c.sub        a1, a4
                  and          tp, s10, s6
                  slti         sp, a1, 1587
                  lui          a4, 939787
                  sltu         a7, s4, t5
393:              c.addi4spn   s0, sp, 704
                  slt          gp, a3, tp
                  c.slli       s10, 30
                  xor          zero, a5, t6
                  c.sub        a3, a2
                  remu         a3, a0, gp
                  srli         t5, t0, 26
                  slti         sp, a5, 619
                  c.addi16sp   sp, -16
                  add          tp, t6, a7
                  sltu         t1, t2, gp
                  ori          s5, s9, -190
                  lw           ra, 4(s6)
                  xor          gp, s2, a3
                  addi         s6, s6, 20
                  xor          t1, a1, t2
                  and          a5, s10, s6
                  divu         s5, s5, t0
                  rem          a1, t0, s10
                  sra          tp, a3, t1
1526:             addi x21, x1, 0
1526:             jalr x21, x21, 0
sub_3:            addi         s6, s6, -40
                  mulh         t6, s4, s8
                  auipc        s8, 74188
                  sw           ra, 4(s6)
                  slti         a3, sp, 700
                  mul          t5, s8, t5
                  mulhsu       s5, sp, s3
                  bge          s9, gp, sub_3_j4 #branch to jump instr
                  lui          t2, 1003978
                  or           s7, s1, t1
                  sub          s11, t6, ra
                  div          a6, sp, a5
                  mulh         s9, s7, t4
                  c.add        a5, s6
sub_3_j4:         jal          ra, sub_4 #jump sub_3 -> sub_4
                  la           sp, region_1+712 #start riscv_load_store_hazard_instr_stream_13
                  lbu          a0, -134(sp)
                  lb           t6, 1244(sp)
                  sb           t3, -659(sp)
                  sh           s3, 424(sp)
                  lh           a0, 424(sp)
                  sb           s6, -192(sp)
                  xori         s1, t0, 1238
                  sh           s11, 504(sp)
                  lbu          a6, 989(sp)
                  sh           a1, -418(sp)
                  lbu          t3, 1165(sp)
                  sll          s9, s11, s4
                  and          s9, t0, s11
                  lb           t6, -671(sp)
                  sb           s8, 836(sp)
                  lbu          t1, -227(sp)
                  divu         s5, tp, s2
                  lbu          t0, 675(sp)
                  lb           s5, 439(sp) #end riscv_load_store_hazard_instr_stream_13
                  la           s8, region_0+1959 #start riscv_load_store_hazard_instr_stream_1
                  lb           zero, -1834(s8)
                  sb           s3, -1144(s8)
                  andi         tp, s11, -578
                  lbu          t1, -1066(s8)
                  c.srai       s0, 28
                  sb           a4, -1945(s8)
                  sb           s0, -167(s8)
                  sh           a6, -1137(s8)
                  sb           a0, -196(s8)
                  lbu          a2, -196(s8)
                  lb           s3, -745(s8)
                  sb           t6, -745(s8)
                  lbu          a0, -745(s8)
                  lbu          t2, -1895(s8)
                  sh           s1, -1895(s8)
                  lbu          t6, -1895(s8)
                  auipc        a4, 460722
                  lhu          a7, -751(s8)
                  or           s0, t5, ra
                  lb           s5, -1079(s8) #end riscv_load_store_hazard_instr_stream_1
                  la           gp, region_1+805 #start riscv_load_store_rand_instr_stream_13
                  c.srai       a0, 24
                  lbu          s9, -164(gp)
                  sw           a2, 219(gp)
                  lb           s5, 160(gp)
                  slt          t6, t2, a1
                  sh           s9, 229(gp)
                  sb           t2, -97(gp)
                  c.nop
                  sw           a6, -117(gp)
                  lbu          a3, 225(gp)
                  lbu          zero, -108(gp)
                  sb           a5, 246(gp)
                  c.srli       a3, 29
                  lbu          a4, 225(gp)
                  addi         s5, tp, 1918
                  lhu          s3, -91(gp)
                  c.li         t2, -1
                  c.or         a5, a4
                  sltu         a1, t2, s5
                  srli         ra, s6, 28
                  c.addi16sp   sp, 32
                  c.srai       a4, 12
                  slt          t6, s6, a1
                  sb           t3, -212(gp)
                  remu         t0, s0, s11
                  lhu          s7, 45(gp)
                  c.sub        a4, a0
                  sb           s6, 233(gp)
                  c.lui        t6, 13
                  sh           t5, 189(gp)
                  lb           t6, 22(gp)
                  lb           a5, 248(gp)
                  lb           tp, -34(gp) #end riscv_load_store_rand_instr_stream_13
                  la           sp, region_0+841 #start riscv_load_store_hazard_instr_stream_2
                  lb           s3, 64(sp)
                  lbu          s8, 64(sp)
                  or           s0, s0, sp
                  c.lui        gp, 26
                  lb           a7, 64(sp)
                  lb           s1, 64(sp)
                  lb           a6, 64(sp)
                  lbu          s0, 64(sp)
                  c.srai       s1, 19
                  sub          t1, s1, a1
                  srli         s1, t3, 14
                  lw           a1, -1(sp)
                  sh           s7, -1(sp)
                  sb           s8, -1(sp)
                  lbu          tp, -3(sp)
                  lb           s0, -3(sp)
                  lhu          s8, -3(sp)
                  lb           tp, -3(sp)
                  sb           s10, -3(sp)
                  lb           t5, -3(sp)
                  c.sub        a4, a5
                  sh           s2, -3(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           t0, region_0+1316 #start riscv_load_store_hazard_instr_stream_14
                  sh           a5, -278(t0)
                  sh           t1, -278(t0)
                  sb           s10, -261(t0)
                  sb           zero, 269(t0)
                  lb           a6, 269(t0)
                  lbu          t5, -1146(t0)
                  lb           a7, -1146(t0)
                  lhu          ra, -868(t0)
                  sb           s7, -767(t0)
                  lh           zero, 570(t0)
                  lhu          a7, -456(t0)
                  sltu         a3, a0, a1
                  lb           a2, -456(t0)
                  sltiu        a3, s11, 754
                  lhu          t4, -76(t0)
                  c.li         a2, -1
                  lbu          gp, 345(t0)
                  sh           a1, -634(t0)
                  srli         s11, s8, 3
                  lb           t1, 261(t0)
                  lb           ra, 261(t0)
                  lbu          s7, -512(t0)
                  lb           t2, 110(t0)
                  sb           s7, 110(t0) #end riscv_load_store_hazard_instr_stream_14
                  la           t6, region_1+1579 #start riscv_load_store_hazard_instr_stream_9
                  slti         s1, ra, 1213
                  lh           s11, 15(t6)
                  lbu          a5, -10(t6)
                  sb           t4, -10(t6)
                  sb           a4, -10(t6)
                  sb           zero, 16(t6)
                  lbu          s7, 16(t6)
                  c.and        a2, s0
                  lb           s5, 16(t6)
                  lbu          a5, 16(t6)
                  lb           ra, 16(t6)
                  c.li         a6, 27
                  sll          s7, a6, t4
                  c.and        a4, a3
                  lb           a3, 16(t6)
                  lbu          a1, 16(t6)
                  lb           a4, 16(t6)
                  lbu          a2, 16(t6)
                  lb           s9, 16(t6)
                  c.addi16sp   sp, -16
                  lb           s10, 16(t6)
                  lbu          a0, 16(t6)
                  lb           s11, 16(t6)
                  auipc        s3, 514787
                  sb           s5, 16(t6) #end riscv_load_store_hazard_instr_stream_9
                  la           t3, region_0+1313 #start riscv_load_store_hazard_instr_stream_12
                  sb           t2, -6(t3)
                  lb           t5, 16(t3)
                  lb           ra, 16(t3)
                  auipc        s10, 964246
                  lb           t2, 16(t3)
                  lbu          t5, 16(t3)
                  c.slli       sp, 1
                  lbu          s9, 16(t3)
                  lbu          s5, 16(t3)
                  lbu          a1, -4(t3)
                  sb           a6, -10(t3)
                  lw           t2, 7(t3)
                  lw           a5, 7(t3)
                  lb           t2, 16(t3)
                  sb           s3, 2(t3)
                  lb           a4, 2(t3)
                  lbu          sp, 2(t3)
                  lbu          s5, 16(t3)
                  sb           a6, -4(t3)
                  sb           s0, -4(t3)
                  sub          a1, a2, a3
                  lhu          s8, 1(t3) #end riscv_load_store_hazard_instr_stream_12
                  la           s10, region_0+1910 #start riscv_load_store_rand_instr_stream_14
                  srl          a1, s1, s3
                  lbu          s7, -171(s10)
                  lw           s8, -1154(s10)
                  xor          a6, t2, s0
                  c.xor        a5, a1
                  ori          s3, s11, 1756
                  rem          a7, t4, s0
                  sra          gp, s5, s3
                  mulhsu       a5, s4, s4
                  c.srai       a1, 8
                  sb           s9, -464(s10)
                  mul          s3, t5, ra
                  sh           s6, -246(s10)
                  slti         s11, a0, 1584
                  sh           t4, -288(s10)
                  c.mv         a5, t4
                  c.add        s11, t2
                  nop
                  lbu          a7, -756(s10)
                  rem          a6, a7, sp
                  lhu          t6, -86(s10)
                  mulhu        zero, s2, a5
                  xor          s9, s4, gp
                  c.andi       s1, 4
                  lb           s9, -473(s10)
                  lb           a6, -27(s10)
                  sb           t3, -1505(s10)
                  mulh         a4, tp, a2
                  slt          a6, s9, s8
                  c.addi4spn   a2, sp, 784
                  c.srai       a1, 14
                  lbu          zero, -468(s10)
                  slti         t4, t6, -1601
                  lb           gp, -1205(s10)
                  lhu          tp, -138(s10)
                  lhu          tp, -1026(s10)
                  slli         zero, t5, 26
                  c.addi16sp   sp, -16
                  sb           s11, -1433(s10)
                  c.lui        s3, 26
                  lb           a6, -1400(s10)
                  lb           s9, -996(s10)
                  lbu          zero, 57(s10)
                  lbu          tp, -929(s10) #end riscv_load_store_rand_instr_stream_14
                  la           sp, region_0+163 #start riscv_load_store_rand_instr_stream_16
                  sb           s0, 66(sp)
                  sb           s6, 219(sp)
                  lb           s9, -138(sp)
                  sb           t5, 198(sp)
                  c.srai       a3, 15
                  sh           s11, -13(sp)
                  sltu         t2, a4, t2
                  lb           t2, -70(sp)
                  c.srai       s1, 24
                  lhu          ra, 145(sp)
                  sh           t2, 255(sp)
                  sra          s3, a2, s3
                  lb           a3, -29(sp)
                  lbu          s0, -47(sp)
                  ori          a2, s0, -785
                  lbu          t4, 118(sp)
                  sb           t6, -29(sp)
                  lb           s8, 70(sp)
                  lb           s8, 124(sp)
                  sh           s3, 223(sp)
                  mulh         a1, s9, t3
                  mulhsu       s3, a6, a7
                  lb           t0, 37(sp)
                  c.srai       a4, 18
                  sh           sp, 113(sp)
                  mulh         gp, s0, s6
                  lbu          a6, 82(sp)
                  lb           s7, -84(sp)
                  addi         t4, s2, -1405
                  addi         s8, a6, 1382
                  srli         s3, t0, 2
                  xori         a1, t6, -1569
                  lbu          ra, -54(sp)
                  lb           a0, 100(sp) #end riscv_load_store_rand_instr_stream_16
                  la           s3, region_0+1078 #start riscv_load_store_hazard_instr_stream_17
                  lb           tp, 15(s3)
                  lw           zero, -14(s3)
                  sh           sp, 14(s3)
                  sb           a6, -15(s3)
                  lb           t4, -15(s3)
                  c.lui        gp, 29
                  lb           t0, -15(s3)
                  sb           t6, -15(s3)
                  lbu          a1, -15(s3)
                  c.addi       t3, -1
                  lui          a1, 447026
                  sb           sp, 14(s3)
                  lbu          s0, 14(s3)
                  lhu          a1, 6(s3)
                  lbu          s8, 15(s3)
                  sb           a4, -10(s3)
                  lhu          t3, -10(s3)
                  sb           s2, -10(s3)
                  lb           zero, -3(s3)
                  lbu          s7, -3(s3)
                  lb           s0, -3(s3)
                  lb           s8, -3(s3)
                  lb           s9, -5(s3) #end riscv_load_store_hazard_instr_stream_17
                  la           s0, region_0+1427 #start riscv_load_store_rand_instr_stream_6
                  lh           t6, -57(s0)
                  lbu          t3, -45(s0)
                  c.andi       a1, -1
                  c.nop
                  sh           s11, -53(s0)
                  sh           t1, -43(s0)
                  lh           t1, -29(s0)
                  mulh         t2, s10, a6
                  sh           zero, -59(s0)
                  c.xor        a3, a5
                  c.xor        a4, a2
                  lb           a3, 2(s0)
                  sb           a6, -60(s0)
                  sub          t1, a6, t0
                  c.addi       gp, 25
                  srl          s7, a7, s7
                  rem          t1, a7, s8
                  mulhsu       t1, a3, s2
                  lbu          s8, -32(s0)
                  c.sub        a0, a0
                  sb           tp, 46(s0)
                  sb           gp, -51(s0)
                  slti         a1, s6, -1412
                  lb           a1, -42(s0)
                  c.andi       a5, 28
                  sh           a3, 63(s0)
                  lb           t2, 2(s0)
                  ori          sp, s4, -1209
                  slti         a3, s1, 1255
                  lbu          t6, -41(s0)
                  lh           s1, 53(s0)
                  sb           t5, -62(s0)
                  sb           s5, 30(s0)
                  lb           s10, -54(s0)
                  c.xor        a1, a2
                  c.slli       t1, 16
                  srli         t2, s8, 15
                  sb           s1, -34(s0)
                  c.nop
                  sb           t6, -44(s0)
                  sra          zero, a3, s11
                  lb           s1, -16(s0)
                  sra          s10, s10, t5
                  lhu          t4, 31(s0)
                  lbu          t3, 30(s0)
                  sltu         s8, a1, s2
                  lb           t5, -58(s0)
                  lhu          t0, 49(s0)
                  mulhsu       s5, s8, a4
                  c.srai       a3, 12
                  c.addi16sp   sp, -16
                  lb           t0, 40(s0)
                  auipc        s8, 769565
                  lb           t5, -19(s0)
                  slli         t3, t1, 10
                  lbu          s8, -29(s0) #end riscv_load_store_rand_instr_stream_6
                  la           sp, region_1+582 #start riscv_load_store_hazard_instr_stream_6
                  sh           a2, -48(sp)
                  div          a0, a6, t0
                  c.or         a2, a5
                  lbu          t5, -48(sp)
                  auipc        a3, 973297
                  lbu          t6, 64(sp)
                  lh           s1, 64(sp)
                  lbu          a3, -169(sp)
                  sb           a1, -169(sp)
                  lbu          t0, -169(sp)
                  lbu          s11, -169(sp)
                  sb           s5, -169(sp)
                  lbu          t3, -169(sp)
                  sb           s6, -169(sp)
                  sb           zero, -66(sp)
                  lh           tp, -66(sp)
                  lw           a4, -66(sp)
                  lb           s7, -66(sp)
                  lh           a1, -66(sp)
                  lbu          ra, -66(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           t4, region_0+59 #start riscv_load_store_rand_instr_stream_15
                  srl          a6, a7, s10
                  div          zero, a5, s1
                  lbu          t5, -8(t4)
                  or           t2, s4, s3
                  c.nop
                  lhu          a5, 13(t4)
                  mulhsu       s10, zero, a5
                  lb           a0, -8(t4)
                  sb           gp, -12(t4)
                  lh           sp, -7(t4)
                  ori          t3, t4, 1544
                  lb           sp, 0(t4)
                  c.add        t0, a3
                  lb           t2, 12(t4)
                  lbu          gp, -12(t4)
                  lhu          t6, 7(t4)
                  andi         t0, s1, 1820
                  lb           gp, -14(t4)
                  xor          s5, a2, a6
                  sb           a1, -11(t4)
                  lbu          s5, 2(t4)
                  lw           s3, 13(t4)
                  lbu          t6, -6(t4)
                  div          ra, s0, gp
                  lhu          s1, -15(t4)
                  div          s10, t1, ra
                  lb           s9, -2(t4)
                  lbu          s9, 3(t4)
                  lui          s3, 765454
                  sb           s3, -4(t4)
                  sw           a6, 13(t4)
                  lui          s7, 989838
                  lb           s3, 15(t4)
                  lb           s7, -1(t4)
                  sub          s10, a1, s1
                  lbu          s7, -16(t4)
                  sb           gp, 8(t4)
                  lbu          a2, 10(t4)
                  sb           t5, 6(t4) #end riscv_load_store_rand_instr_stream_15
                  la           tp, region_0+1815 #start riscv_load_store_rand_instr_stream_10
                  and          s5, ra, t0
                  sb           t2, -62(tp)
                  srai         t2, t5, 29
                  slti         a6, s2, 1011
                  lb           s0, 32(tp)
                  lbu          a6, -30(tp)
                  sh           s1, -25(tp)
                  c.addi       s9, -1
                  lb           t5, 12(tp)
                  divu         t2, a6, t5
                  sb           a0, -19(tp)
                  lbu          t3, -50(tp)
                  lb           a5, 8(tp)
                  c.mv         s5, s11
                  divu         a0, s2, zero
                  lhu          s1, 9(tp)
                  lbu          s1, -37(tp)
                  c.or         a5, a0
                  srl          t0, s1, s6
                  sb           t2, 42(tp)
                  lhu          s7, 5(tp)
                  sb           s6, 36(tp)
                  sb           a7, 10(tp)
                  lbu          s0, -23(tp)
                  add          t2, t2, t4
                  addi         a2, t1, -1085
                  c.sub        a4, s1
                  addi         t4, s1, 118
                  srl          s1, s1, gp
                  ori          sp, s2, 262
                  mulh         t0, a0, s4
                  remu         gp, t1, s1
                  or           a3, s2, a1
                  lui          a1, 82662
                  srai         s10, a0, 25
                  c.sub        a1, a2
                  mulhu        s3, s9, s6
                  lbu          s8, 32(tp)
                  lb           s5, 62(tp)
                  srai         t3, s10, 31
                  lhu          t4, -15(tp) #end riscv_load_store_rand_instr_stream_10
                  la           sp, region_1+1871 #start riscv_load_store_hazard_instr_stream_15
                  sb           a1, 16(sp)
                  sb           t3, 16(sp)
                  lb           s9, 0(sp)
                  lbu          t2, -16(sp)
                  sb           a1, -16(sp)
                  sh           t1, 5(sp)
                  lbu          a3, -8(sp)
                  sb           ra, -8(sp)
                  sb           s0, -7(sp)
                  sb           a6, 0(sp)
                  auipc        t3, 216326
                  lbu          s10, -12(sp)
                  lbu          t1, -2(sp)
                  lh           s0, -5(sp)
                  lbu          gp, -16(sp)
                  sb           t6, -16(sp)
                  lb           a7, 11(sp)
                  lh           t6, 11(sp)
                  lhu          t6, -9(sp)
                  sb           a5, -9(sp)
                  lb           gp, -9(sp) #end riscv_load_store_hazard_instr_stream_15
                  la           s8, region_0+963 #start riscv_load_store_rand_instr_stream_1
                  c.srai       a1, 13
                  lbu          a7, 386(s8)
                  srl          ra, s8, s3
                  sub          tp, t3, s11
                  lbu          t0, -480(s8)
                  lh           s3, -805(s8)
                  sll          a1, s4, t0
                  c.srai       s1, 9
                  addi         tp, s3, 1317
                  sll          a4, t5, a7
                  sb           ra, 636(s8)
                  auipc        s10, 782739
                  c.addi4spn   a0, sp, 272
                  lbu          tp, -30(s8)
                  or           s3, tp, a7
                  sll          s11, s3, a2
                  c.li         a3, 2
                  lhu          zero, -229(s8)
                  lh           tp, 429(s8)
                  sll          a5, t2, t0
                  sh           gp, 859(s8)
                  and          t3, s0, s5
                  lb           t2, 250(s8)
                  sltiu        t0, a6, -577
                  sb           s0, 969(s8)
                  ori          a7, s8, 899
                  c.nop
                  mulhu        a1, t5, ra
                  rem          a6, s10, s8
                  mulhu        a0, t6, t5
                  lbu          t6, -800(s8) #end riscv_load_store_rand_instr_stream_1
                  la           ra, region_0+644 #start load_store_instr_stream_1
                  la           s1, region_0+1681 #start load_store_instr_stream_0
                  lh           zero, -823(s1)
                  la           t2, region_0+1975 #start load_store_instr_stream_2
                  sb           a5, 293(s1)
                  lw           s9, 8(ra)
                  la           a3, region_0+1040 #start load_store_instr_stream_3
                  lbu          a1, -1847(t2)
                  lhu          tp, 4(a3)
                  lhu          a4, -207(s1)
                  c.lw         a4, 8(a3)
                  lb           s9, -1548(t2)
                  sb           a6, -52(ra)
                  lb           s3, 7(a3)
                  lh           a1, 18(ra)
                  lw           a5, -55(t2)
                  lb           t4, -1104(t2)
                  lb           a7, 12(ra)
                  lhu          s10, -44(ra)
                  sb           s7, -26(s1)
                  lbu          s9, -19(ra)
                  sh           t2, -4(a3)
                  lhu          t5, -1529(s1)
                  sb           a7, 297(s1)
                  lbu          t5, -268(t2)
                  lbu          s7, -7(a3)
                  lb           zero, -7(ra)
                  lb           sp, -478(t2)
                  sb           t2, -480(s1)
                  lhu          a4, -1683(t2)
                  sb           a0, -55(ra)
                  lh           t1, -1067(t2)
                  lbu          t6, 30(ra) #end load_store_instr_stream_1
                  sb           tp, -173(s1)
                  lbu          a1, -1053(t2) #end load_store_instr_stream_2
                  lhu          t0, 4(a3) #end load_store_instr_stream_3
                  lb           s0, -1636(s1) #end load_store_instr_stream_0
                  la           s8, region_1+1532 #start riscv_load_store_rand_instr_stream_12
                  lb           s10, -483(s8)
                  sb           a2, -793(s8)
                  lh           t3, -322(s8)
                  sb           s3, -1208(s8)
                  or           s11, s7, s1
                  remu         t3, s9, a6
                  sb           t6, 243(s8)
                  c.srai       a4, 19
                  nop
                  div          s0, t3, s6
                  or           tp, a5, zero
                  sb           s9, -922(s8)
                  sh           a3, -68(s8)
                  lbu          s10, -643(s8)
                  lbu          s5, -741(s8)
                  sra          s7, s3, s10
                  lh           s7, -1440(s8)
                  c.xor        a5, s0
                  c.addi       s1, -1
                  lbu          s0, -518(s8)
                  lhu          a3, -762(s8)
                  sh           a4, -732(s8)
                  sb           s3, -164(s8)
                  sll          t5, t0, s0
                  c.li         a6, 28
                  sw           zero, -1436(s8)
                  lb           s11, -1203(s8)
                  mulh         s5, a4, t1
                  c.add        a3, s10
                  remu         t1, s4, a0
                  lbu          s7, -839(s8)
                  sh           sp, -1282(s8)
                  sh           s9, 94(s8)
                  lh           s10, -1288(s8)
                  addi         zero, gp, 225
                  srl          zero, s3, zero
                  lbu          s10, -169(s8)
                  lbu          a7, -1209(s8)
                  sb           a2, -1122(s8)
                  mulhu        a4, s1, t0
                  sh           t0, -682(s8)
                  lbu          a5, -234(s8)
                  rem          t1, a7, tp
                  lb           t0, -840(s8)
                  c.xor        s0, a2
                  lbu          a7, 140(s8)
                  lb           a2, 189(s8)
                  lb           t2, -792(s8)
                  lb           t4, -1381(s8) #end riscv_load_store_rand_instr_stream_12
                  la           t4, region_1+1901 #start riscv_load_store_rand_instr_stream_9
                  c.mv         t6, a6
                  sb           s3, -48(t4)
                  lbu          s7, -27(t4)
                  lw           a3, 27(t4)
                  sltu         a1, s1, a2
                  ori          s7, sp, -1429
                  c.li         s5, -1
                  c.slli       s10, 28
                  sb           s8, 57(t4)
                  rem          s5, t6, s4
                  rem          sp, s11, a0
                  add          ra, s6, a4
                  c.srai       a3, 6
                  nop
                  remu         s9, s8, s10
                  add          t0, s10, s1
                  c.addi4spn   s1, sp, 400
                  c.li         tp, 31
                  auipc        s1, 902949
                  c.addi4spn   a2, sp, 224
                  lb           a3, -1(t4)
                  c.slli       sp, 23
                  sh           a6, -51(t4)
                  and          s11, a2, a4
                  mulhu        t0, gp, tp
                  sltu         s8, t2, ra
                  c.sub        a0, a5
                  sltu         s5, a2, a3
                  c.li         s10, 8
                  lb           a7, -8(t4)
                  lb           zero, -31(t4)
                  sub          t0, a7, s5
                  addi         t0, s5, 819
                  sb           zero, -11(t4)
                  lbu          t6, -16(t4)
                  lb           t5, -34(t4) #end riscv_load_store_rand_instr_stream_9
                  la           sp, region_0+1143 #start riscv_load_store_rand_instr_stream_17
                  sb           s11, 63(sp)
                  lb           s1, -138(sp)
                  lui          s0, 913524
                  lbu          s9, -76(sp)
                  addi         s0, a3, -904
                  c.nop
                  srai         ra, a7, 14
                  remu         s7, s10, t1
                  lhu          a7, -213(sp)
                  lb           s1, 172(sp)
                  c.slli       t2, 8
                  lb           s10, -125(sp)
                  sb           s10, -70(sp)
                  lbu          a5, -210(sp)
                  sb           a3, 54(sp)
                  c.andi       s1, -1
                  sw           t6, 45(sp)
                  sb           s8, -86(sp)
                  ori          gp, tp, -445
                  c.sub        a1, a0
                  sb           a7, 138(sp)
                  lb           t4, -236(sp)
                  mul          gp, s5, sp
                  c.xor        a5, a5
                  c.andi       s0, -1
                  c.xor        a1, s1
                  auipc        t6, 396759
                  lw           tp, 53(sp) #end riscv_load_store_rand_instr_stream_17
                  la           s3, region_0+465 #start riscv_load_store_hazard_instr_stream_7
                  lbu          s10, -366(s3)
                  srl          zero, t0, s8
                  sb           a0, -366(s3)
                  sb           s8, -366(s3)
                  lbu          s0, -366(s3)
                  lb           ra, -366(s3)
                  slli         a1, s3, 24
                  lhu          s10, 1337(s3)
                  sra          a5, s8, t4
                  lbu          sp, 1337(s3)
                  lb           a5, -78(s3)
                  lh           a4, -403(s3)
                  lb           gp, 953(s3)
                  lh           a0, 953(s3)
                  lb           sp, 953(s3)
                  c.andi       a5, 2
                  lh           s10, 953(s3)
                  slti         t0, gp, 475
                  lbu          a1, -186(s3)
                  sb           t6, -186(s3)
                  lb           zero, -186(s3)
                  sb           s3, -186(s3)
                  sb           s2, -186(s3) #end riscv_load_store_hazard_instr_stream_7
                  la           s0, region_0+497 #start riscv_load_store_hazard_instr_stream_11
                  lb           a1, -3(s0)
                  div          s8, sp, s8
                  lbu          a3, -3(s0)
                  lbu          s7, -32(s0)
                  lb           s5, 34(s0)
                  lhu          s8, 55(s0)
                  lb           t6, 55(s0)
                  lb           ra, 56(s0)
                  sltiu        a0, a3, -1926
                  lbu          t4, -60(s0)
                  sb           t0, 5(s0)
                  lb           t1, 12(s0)
                  sb           t3, 3(s0)
                  lb           ra, 32(s0)
                  lb           ra, 32(s0)
                  c.add        a6, s1
                  lb           a7, 11(s0)
                  lbu          s1, 21(s0) #end riscv_load_store_hazard_instr_stream_11
                  la           sp, region_1+1084 #start riscv_load_store_rand_instr_stream_3
                  c.swsp       s7, 56(sp)
                  lbu          t5, 63(sp)
                  lbu          s5, 57(sp)
                  div          s9, tp, tp
                  slli         s8, s11, 27
                  lb           t0, -45(sp)
                  c.add        t4, a2
                  sw           s4, -36(sp)
                  lbu          a7, -21(sp)
                  c.lui        a0, 13
                  c.slli       a5, 3
                  rem          s11, zero, a3
                  c.add        s5, ra
                  mulhu        tp, a5, s1
                  sb           s3, -41(sp)
                  c.addi       s11, 5
                  mul          tp, s3, s5
                  sra          s1, gp, t1
                  c.sub        a0, a0
                  nop
                  slli         s3, a5, 19
                  remu         t0, t0, s7
                  mulhu        s10, a3, s8
                  sb           s8, 51(sp)
                  auipc        t5, 957420
                  lh           a2, -12(sp)
                  c.xor        s1, a1
                  slti         s0, s10, 1023
                  lui          t6, 331570
                  or           t5, zero, s7
                  sb           t2, 15(sp) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+1628 #start riscv_load_store_hazard_instr_stream_8
                  c.sub        a5, a4
                  sb           s11, 51(sp)
                  lb           s5, 58(sp)
                  sb           tp, 58(sp)
                  lbu          a3, 2(sp)
                  mul          s5, s1, s6
                  sw           t0, -56(sp)
                  lbu          t0, -33(sp)
                  lb           t6, -33(sp)
                  slli         s1, a7, 28
                  lb           a1, -33(sp)
                  lb           s8, -33(sp)
                  lh           t3, 22(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           s1, region_1+734 #start riscv_load_store_hazard_instr_stream_0
                  sw           t5, 6(s1)
                  sw           a3, 6(s1)
                  c.srli       a5, 18
                  lb           s7, 3(s1)
                  addi         s0, ra, -659
                  lb           t1, 3(s1)
                  remu         t1, a7, a0
                  c.lui        t4, 16
                  divu         t6, t5, a0
                  lbu          t3, 3(s1)
                  lbu          s3, 3(s1)
                  lbu          a4, 13(s1)
                  lb           s5, 13(s1)
                  lb           s5, 13(s1)
                  lb           a0, 13(s1) #end riscv_load_store_hazard_instr_stream_0
                  la           s3, region_0+94 #start riscv_load_store_hazard_instr_stream_5
                  div          s11, a3, a3
                  c.srai       s1, 27
                  ori          a4, a5, 578
                  lbu          s11, -21(s3)
                  andi         a3, s11, -1125
                  lb           a5, 17(s3)
                  lbu          s11, -7(s3)
                  lbu          a3, -7(s3)
                  lbu          a5, 55(s3)
                  sb           a1, 55(s3)
                  lb           t5, 55(s3)
                  lui          a4, 264993
                  c.lui        s5, 5
                  lb           a7, 55(s3)
                  lbu          s0, 64(s3)
                  lb           a5, 64(s3)
                  lbu          t0, 64(s3)
                  sb           zero, 64(s3)
                  lb           s11, 64(s3)
                  sh           s1, 64(s3)
                  sltiu        a7, s8, 1578
                  lbu          a4, 64(s3)
                  lbu          t3, 64(s3)
                  lhu          a2, 64(s3)
                  lhu          a4, -40(s3) #end riscv_load_store_hazard_instr_stream_5
                  la           a5, region_0+887 #start riscv_load_store_rand_instr_stream_11
                  lbu          s5, -142(a5)
                  lbu          tp, 146(a5)
                  auipc        tp, 112666
                  lb           t3, 192(a5)
                  sb           t4, -246(a5)
                  slli         s1, s11, 25
                  sltu         t3, s0, s10
                  slt          a2, zero, a6
                  srl          t4, s0, s7
                  sub          s3, tp, a0
                  divu         s0, ra, a7
                  lb           s1, 188(a5)
                  and          a7, t3, a3
                  sll          t4, s1, t4
                  slt          t5, t4, a3
                  lbu          s7, -145(a5)
                  lb           t1, 176(a5)
                  lb           a2, -90(a5)
                  lb           s1, 48(a5)
                  c.srli       s1, 13
                  lbu          zero, 218(a5)
                  sltu         s7, zero, t1
                  lw           s11, 181(a5)
                  lbu          tp, 22(a5)
                  slti         zero, a1, 35
                  sll          t3, s11, s7
                  auipc        a0, 345623
                  sb           t0, 112(a5)
                  lb           s10, 60(a5)
                  lb           s7, -111(a5)
                  lb           t5, 49(a5)
                  sb           zero, 92(a5)
                  sltu         sp, s7, s7
                  div          a0, s0, s10
                  c.li         s1, -1
                  lbu          zero, 30(a5) #end riscv_load_store_rand_instr_stream_11
                  la           sp, region_0+1738 #start riscv_load_store_hazard_instr_stream_16
                  sb           t6, 27(sp)
                  sb           ra, 27(sp)
                  addi         t3, tp, 1611
                  xori         t6, s6, -212
                  sb           sp, 27(sp)
                  lb           a1, 27(sp)
                  sh           t6, -38(sp)
                  sh           s9, -38(sp)
                  lbu          s1, 9(sp)
                  lbu          t2, 17(sp)
                  c.xor        a1, a3
                  lbu          a2, 17(sp)
                  c.addi       t3, -1
                  lbu          s7, 17(sp)
                  lbu          t2, 17(sp) #end riscv_load_store_hazard_instr_stream_16
                  la           tp, region_0+937 #start riscv_load_store_rand_instr_stream_7
                  c.addi4spn   a4, sp, 640
                  lb           s5, 986(tp)
                  c.add        a2, t0
                  nop
                  c.andi       a3, 15
                  lb           zero, -366(tp)
                  lb           s9, -602(tp)
                  c.addi       s5, 7
                  addi         s8, s6, -1724
                  lh           zero, -319(tp)
                  lbu          t1, -902(tp)
                  nop
                  lb           t4, 766(tp)
                  sra          s10, gp, s8
                  lbu          a1, -294(tp)
                  lbu          a0, 409(tp)
                  lbu          ra, -836(tp)
                  lb           t6, 1053(tp)
                  sb           s2, 972(tp)
                  lb           s1, 1045(tp)
                  lb           a5, 27(tp)
                  mulhu        t3, t3, ra
                  c.or         s1, a3
                  sb           a5, -595(tp)
                  lhu          t0, 721(tp)
                  c.add        s10, sp
                  mul          a0, t5, t5
                  sb           t0, 667(tp)
                  srai         a6, t1, 10
                  lbu          s10, 181(tp)
                  lb           t3, 684(tp)
                  lh           t3, 961(tp)
                  lb           t1, 370(tp) #end riscv_load_store_rand_instr_stream_7
                  la           sp, region_0+497 #start riscv_load_store_rand_instr_stream_8
                  sh           s1, -15(sp)
                  lb           s8, 52(sp)
                  lhu          t3, 15(sp)
                  lb           s10, -4(sp)
                  sltu         a2, s2, s6
                  lb           a5, 10(sp)
                  slt          zero, ra, t1
                  lbu          tp, 31(sp)
                  c.andi       a4, 16
                  lbu          tp, -4(sp)
                  lb           t4, -46(sp)
                  sb           t5, 52(sp)
                  c.addi       s9, -1
                  lb           s0, -32(sp)
                  lb           a2, 33(sp)
                  sb           s11, -23(sp)
                  lb           a2, -50(sp)
                  lbu          t3, 46(sp)
                  lbu          s9, -26(sp)
                  or           ra, a2, a3
                  lb           a5, 43(sp)
                  mulhu        a1, s10, t5
                  ori          ra, t4, -277
                  srl          ra, a5, s7
                  lbu          a5, -28(sp)
                  sh           a5, 55(sp)
                  or           s7, a2, tp
                  andi         s3, a2, -1602
                  lw           a5, 31(sp)
                  lw           t0, -49(sp)
                  mulhu        a4, s8, t3
                  lh           s7, -43(sp)
                  lbu          s7, 58(sp)
                  lbu          t1, -54(sp)
                  sb           s8, -34(sp) #end riscv_load_store_rand_instr_stream_8
                  la           s5, region_0+280 #start riscv_load_store_hazard_instr_stream_10
                  sb           t6, 629(s5)
                  sb           s11, 629(s5)
                  sb           s3, 629(s5)
                  sb           s3, 629(s5)
                  lbu          s11, 1345(s5)
                  lbu          s9, 1345(s5)
                  lb           s1, 86(s5)
                  lb           t4, 118(s5)
                  c.srai       a1, 10
                  lb           sp, 533(s5)
                  lbu          a0, 533(s5)
                  lui          s7, 717574
                  mulhsu       a3, s7, t0
                  lbu          s9, 1233(s5)
                  lbu          s11, 1233(s5)
                  lbu          a4, 1233(s5)
                  lb           ra, 1233(s5)
                  mulhsu       ra, t5, s11
                  lbu          s7, 1233(s5) #end riscv_load_store_hazard_instr_stream_10
                  la           tp, region_1+1600 #start riscv_load_store_hazard_instr_stream_3
                  auipc        t0, 587932
                  lb           s9, -2(tp)
                  lhu          t6, -2(tp)
                  slti         s9, tp, 847
                  sb           a2, -2(tp)
                  lbu          t3, 8(tp)
                  c.nop
                  sw           s9, 8(tp)
                  c.add        s9, t0
                  lb           s9, 8(tp)
                  lui          t3, 483789
                  lbu          s11, 8(tp)
                  lbu          a4, 13(tp)
                  lbu          a5, 13(tp)
                  lb           s1, 13(tp)
                  sb           sp, 13(tp) #end riscv_load_store_hazard_instr_stream_3
                  la           s7, region_0+513 #start load_store_instr_stream_0
                  la           t6, region_0+1172 #start load_store_instr_stream_2
                  lb           a7, 134(t6)
                  la           s10, region_0+1033 #start load_store_instr_stream_1
                  lb           s8, 8(s7)
                  lbu          s11, -10(s10)
                  sh           t6, -248(t6)
                  lbu          a0, -45(s10)
                  lb           gp, 54(t6)
                  lb           a2, -10(s7)
                  lb           a0, -35(s10)
                  sw           a5, -148(t6)
                  lb           tp, 64(s10)
                  lh           t5, 3(s7)
                  sb           t1, 151(t6)
                  sb           a3, -16(s10)
                  sb           zero, -8(s7)
                  lbu          sp, -3(s7)
                  lb           a0, 93(t6)
                  lb           a4, -81(t6)
                  lbu          t1, -55(s10)
                  lbu          s11, -48(t6)
                  sb           s1, 46(s10)
                  sb           a2, -121(t6)
                  sb           a5, -3(s7)
                  lh           a1, 63(s10) #end load_store_instr_stream_1
                  sb           s10, -81(t6) #end load_store_instr_stream_2
                  sb           ra, 11(s7) #end load_store_instr_stream_0
                  la           tp, region_0+1226 #start riscv_load_store_rand_instr_stream_4
                  sh           t6, -758(tp)
                  lb           s8, -981(tp)
                  lh           a2, 724(tp)
                  sh           s6, -228(tp)
                  mulhu        t5, t6, s3
                  lb           s11, 424(tp)
                  lhu          t2, -1020(tp)
                  lbu          t4, 144(tp)
                  ori          s3, ra, -885
                  or           t2, a1, t3
                  lh           a2, -678(tp)
                  mulhu        t5, gp, s11
                  c.mv         a7, s1
                  lh           a1, -30(tp)
                  lh           a2, -400(tp)
                  lb           s11, -423(tp)
                  lbu          s0, -991(tp)
                  lb           t6, -146(tp)
                  sub          s7, sp, s9
                  sh           t1, 690(tp)
                  sub          a2, a1, s8
                  sb           s6, -952(tp)
                  divu         t5, s9, a4
                  c.xor        s1, a4
                  c.andi       a5, 4
                  lbu          s9, 176(tp) #end riscv_load_store_rand_instr_stream_4
                  la           s10, region_1+1980 #start load_store_instr_stream_0
                  la           a5, region_1+384 #start load_store_instr_stream_4
                  la           a4, region_1+107 #start load_store_instr_stream_1
                  la           s7, region_1+424 #start load_store_instr_stream_3
                  sh           t3, -218(a5)
                  sb           t3, 12(a4)
                  lb           t2, 15(s7)
                  lw           tp, -1760(s10)
                  lhu          tp, -1800(s10)
                  lb           a0, 106(a4)
                  lbu          s1, 17(a5)
                  la           s8, region_1+993 #start load_store_instr_stream_2
                  sb           t1, 15(s7)
                  lb           a2, -382(s8)
                  lbu          a2, 15(s7)
                  lb           s3, 222(a4)
                  sb           ra, 11(s7)
                  lhu          s5, 867(s8)
                  lbu          t6, -515(s8)
                  lhu          a2, 115(a4)
                  lhu          a0, -1704(s10)
                  sb           a6, -1955(s10)
                  sb           a5, 587(s8)
                  sh           t6, 191(a4)
                  lbu          s0, -911(s10)
                  lb           t3, 38(a5)
                  lbu          gp, -9(s7)
                  lb           t3, -123(a5)
                  lbu          s9, 242(a4)
                  lb           sp, -1843(s10)
                  sb           t0, -5(s7)
                  lb           a2, 292(s8)
                  lh           t1, 945(s8)
                  lb           a6, -1373(s10)
                  sb           t6, -13(s10)
                  sb           a3, -5(s7)
                  lbu          ra, -13(s7) #end load_store_instr_stream_3
                  lbu          t3, -81(a5)
                  lbu          ra, 642(s8) #end load_store_instr_stream_2
                  sb           t3, -94(a5) #end load_store_instr_stream_4
                  sb           t3, 162(a4) #end load_store_instr_stream_1
                  lbu          t2, -541(s10) #end load_store_instr_stream_0
                  la           sp, region_1+611 #start riscv_load_store_rand_instr_stream_2
                  c.add        s8, a5
                  lbu          gp, -157(sp)
                  c.or         a4, s0
                  sb           s1, -229(sp)
                  lb           zero, 99(sp)
                  lbu          a3, -253(sp)
                  nop
                  sb           a0, 134(sp)
                  mul          gp, s2, tp
                  addi         t5, s5, 788
                  lb           s11, 185(sp)
                  lbu          s8, -118(sp)
                  c.srli       a1, 31
                  lbu          s8, -177(sp)
                  rem          zero, s4, s10
                  add          t2, s0, s6
                  lb           s1, 69(sp)
                  c.srli       a4, 24
                  c.mv         s8, t4
                  nop
                  c.addi       tp, -1
                  sltiu        a5, a3, 255
                  c.and        a4, a4
                  lh           zero, -155(sp)
                  sb           t6, -60(sp)
                  sh           t5, -131(sp)
                  lbu          t3, 250(sp)
                  lhu          t0, 145(sp)
                  sub          s1, s11, t2
                  lbu          ra, -41(sp)
                  mul          t2, s3, tp
                  c.mv         t2, s2
                  sb           a1, -237(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t5, region_1+1020 #start riscv_load_store_rand_instr_stream_5
                  lb           zero, -7(t5)
                  lui          a3, 670
                  or           gp, t6, s9
                  sltu         a1, a0, a2
                  sh           s3, -8(t5)
                  lb           sp, 13(t5)
                  slli         s11, s3, 9
                  sb           a5, 10(t5)
                  lbu          t3, -1(t5)
                  sb           t3, 15(t5)
                  lb           a0, 15(t5)
                  lb           tp, 8(t5)
                  sb           a2, -9(t5)
                  mulhsu       a1, s6, a4
                  lui          s0, 706722
                  lb           a7, 10(t5)
                  lbu          s8, 13(t5)
                  mulhu        a2, a1, s2
                  c.addi16sp   sp, 336
                  c.addi4spn   a3, sp, 560
                  sll          a5, a0, t5
                  andi         tp, a5, 1488
                  lb           t2, -14(t5)
                  lbu          gp, -7(t5)
                  sb           s2, 15(t5)
                  lbu          a3, 5(t5)
                  div          s1, tp, t0
                  sb           s0, 9(t5)
                  lbu          a6, -7(t5)
                  sltiu        t2, s4, -625
                  c.mv         a7, t5
                  sltiu        s0, a3, -1959
                  sb           a0, -7(t5) #end riscv_load_store_rand_instr_stream_5
                  la           t1, region_1+1940 #start riscv_load_store_rand_instr_stream_0
                  c.sub        s0, a0
                  c.andi       a1, -1
                  lbu          gp, -13(t1)
                  c.and        a3, a2
                  sb           t3, 14(t1)
                  divu         t4, a3, t6
                  xor          a1, t1, ra
                  srl          gp, tp, a3
                  lbu          t6, -8(t1)
                  lb           s10, -11(t1)
                  ori          a7, t3, -993
                  c.sub        a5, a4
                  lbu          sp, -14(t1)
                  lbu          s5, 12(t1)
                  c.andi       a0, 25
                  lbu          s7, -15(t1)
                  ori          a3, a0, -162
                  c.srai       s0, 3
                  c.srli       s1, 7
                  sb           tp, -12(t1)
                  or           a3, s3, sp
                  sh           a2, 4(t1)
                  sb           s8, -9(t1)
                  sra          gp, sp, s8
                  or           a6, s3, s1
                  srli         t6, a4, 6
                  xor          t6, a3, ra
                  sw           sp, -16(t1)
                  sb           s0, 13(t1)
                  xori         zero, s4, -703
                  c.andi       a1, 13
                  sb           tp, -8(t1)
                  c.mv         s8, t6
                  sb           ra, 2(t1)
                  remu         a6, a0, gp
                  slti         s11, s6, 1105
                  lbu          s8, -5(t1)
                  andi         s11, s9, -543
                  srl          s3, s1, a7
                  lbu          a5, -16(t1)
                  sh           s7, -12(t1)
                  lbu          a5, -5(t1) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_0+842 #start riscv_load_store_hazard_instr_stream_4
                  lh           s5, -12(sp)
                  sb           a2, 10(sp)
                  sb           a4, 5(sp)
                  sh           zero, 16(sp)
                  lw           s8, -14(sp)
                  mulh         s0, t5, a0
                  lb           a4, 13(sp)
                  lbu          a2, 13(sp)
                  lb           a4, 1(sp)
                  lb           t3, -1(sp)
                  lb           s1, -3(sp)
                  lb           s8, -14(sp)
                  lh           a1, -6(sp)
                  lbu          a2, 1(sp)
                  lb           t0, 1(sp)
                  lh           a3, 6(sp)
                  lw           t3, 6(sp)
                  lhu          a2, -12(sp)
                  lh           s10, -6(sp)
                  lb           a2, -13(sp)
                  sb           zero, -13(sp) #end riscv_load_store_hazard_instr_stream_4
                  nop
                  xori         a1, gp, -1372
                  c.or         a2, a4
                  c.mv         s7, a0
                  c.addi       t0, -1
                  andi         s0, s10, -577
                  bge          a5, s10, 24f
                  c.xor        s1, a1
                  bltu         zero, a4, 9f
9:                slti         tp, t1, -1368
                  xor          s11, a3, t3
                  auipc        s5, 591796
                  andi         a0, ra, -936
                  c.xor        s1, s0
                  sub          s5, t1, a4
                  mul          s3, s10, s3
                  c.add        t5, t2
                  bge          ra, t5, 32f
                  remu         zero, s9, t4
                  c.and        a0, a0
                  c.andi       a0, 8
                  bne          t3, a6, 24f
                  nop
                  c.sub        a1, a5
24:               auipc        t4, 638350
                  c.addi       a5, 6
                  auipc        s0, 531642
                  bgeu         t0, s0, 29f
                  c.mv         a3, s5
29:               beq          s6, s8, 30f
30:               c.or         a5, a5
                  c.sub        a2, a5
32:               c.srai       s0, 29
                  addi         a7, t5, 17
                  beq          a2, s7, 45f
                  lui          a7, 1025631
                  addi         s10, a0, -1211
                  bgeu         ra, a0, 55f
                  divu         a0, t2, s11
                  c.lui        a6, 10
                  c.and        a3, s0
                  sra          t1, s8, a3
                  sltiu        s1, a6, -987
                  c.or         a2, a4
                  c.addi4spn   a5, sp, 96
45:               sub          s9, t0, a4
                  c.addi       t3, 4
                  bltu         s2, s3, 63f
                  or           s5, t2, tp
                  c.addi4spn   s0, sp, 48
                  add          a3, a7, a0
                  sra          a6, a2, a6
                  bgeu         s11, a3, 61f
                  srli         s10, t0, 1
                  bltu         a0, gp, 64f
55:               sra          t2, s6, t4
                  c.addi       a7, 5
                  sub          a5, t2, s5
                  mulhsu       s5, t2, s1
                  c.add        s9, s5
                  lui          s8, 1000585
61:               mulh         zero, zero, s1
                  ori          t6, t5, -1172
63:               c.li         s3, -1
64:               bge          t3, t3, 73f
                  div          t6, sp, s1
                  and          s8, s3, s4
                  beq          a6, t0, 87f
                  divu         sp, s1, a1
                  addi         zero, s0, 918
                  c.or         a2, a5
                  c.nop
                  slti         a3, a2, 1721
73:               srl          s5, t1, s0
                  rem          t6, a5, a2
                  sub          gp, t5, s2
                  c.or         a0, a0
                  remu         t3, s0, a0
                  slt          s5, s5, s2
                  mul          ra, a3, t1
                  bne          s2, gp, 83f
                  c.addi4spn   s1, sp, 688
                  c.xor        a5, s1
83:               c.addi16sp   sp, 16
                  bge          s0, a1, 97f
                  slli         t0, s2, 28
                  bge          t2, s7, 91f
87:               beq          s4, s5, 101f
                  rem          a3, a3, t2
                  c.bnez       a4, 95f
                  mulhu        t4, t1, a3
91:               c.xor        a4, s0
                  ori          tp, t4, -778
                  sll          s3, s2, a3
                  remu         s0, a1, a4
95:               slti         t5, a3, -1344
                  xor          a5, s6, s0
97:               auipc        sp, 435256
                  c.addi16sp   sp, 64
                  ori          s9, s6, 859
                  andi         a3, a7, -1124
101:              slti         t6, s0, -1016
                  mulh         t4, a3, t4
                  c.bnez       a3, 113f
                  remu         s9, s8, t2
                  srai         a1, t4, 14
                  c.or         a0, a0
                  c.sub        a1, s1
                  div          a7, s9, a0
                  srai         s5, s3, 1
                  bltu         a6, a7, 124f
                  c.or         a5, s1
                  or           s7, s1, s5
113:              bgeu         s2, s7, 132f
                  c.beqz       a2, 127f
                  c.lui        s0, 22
                  xori         t6, t3, -1688
                  bgeu         a4, gp, 122f
                  rem          a6, s8, a0
                  addi         zero, sp, -1257
                  c.srai       a1, 15
                  bgeu         s4, sp, 135f
122:              c.and        a3, a4
                  sltu         s8, s4, a7
124:              c.and        a2, a4
                  c.xor        s0, a4
                  divu         t5, t3, t4
127:              div          t1, a4, s6
                  c.or         a4, a5
                  sub          t2, a7, sp
                  or           s5, t6, s8
                  div          a7, tp, t6
132:              and          s1, t3, s3
                  c.or         a2, a1
                  c.andi       s1, 6
135:              slt          s8, s3, a4
                  addi         sp, s4, 204
                  rem          t4, a3, s8
                  auipc        a4, 538240
                  srl          s8, t1, t1
                  auipc        s1, 76764
                  div          a4, s5, zero
                  sll          tp, t4, a5
                  ori          s9, s7, -1988
                  c.or         a5, a3
                  srli         t6, t1, 26
                  c.bnez       a1, 154f
                  sltu         gp, s3, s9
                  c.addi4spn   a0, sp, 64
                  c.beqz       s1, 169f
                  div          gp, s10, a0
                  c.beqz       s1, 156f
                  srl          sp, zero, t3
                  slt          a7, a4, zero
154:              sll          s1, s5, t1
                  or           s11, s8, s5
156:              auipc        s3, 573514
                  c.nop
                  blt          t4, t0, 171f
                  divu         a3, a7, a2
                  sra          t4, s11, t2
                  slli         s8, s0, 30
                  auipc        t5, 271952
                  c.or         s1, a5
                  divu         s8, t3, t0
                  divu         a4, s9, t5
                  srli         t1, gp, 20
                  andi         a3, a2, 1406
                  auipc        gp, 207508
169:              rem          s1, t6, s8
                  c.slli       t0, 18
171:              or           t4, s11, t2
                  beq          t4, s3, 174f
                  c.beqz       s1, 182f
174:              bgeu         ra, t3, 182f
                  mulhu        t2, t0, s10
                  c.nop
                  divu         zero, s7, t4
                  bgeu         t6, s7, 184f
                  bltu         s1, tp, 182f
                  xori         s9, s2, -515
                  bltu         s2, t2, 191f
182:              xori         s10, s11, 337
                  sltu         t3, s3, sp
184:              bgeu         s9, t3, 189f
                  auipc        a0, 901288
                  la           s3, sub_4
                  rem          t4, t5, ra
                  addi         s3, s3, -947
                  c.slli       a2, 17
                  c.and        a3, s1
                  sra          sp, t3, t5
                  xor          s1, s6, t5
                  srli         s7, sp, 10
                  slti         t2, a4, 449
                  bge          s0, t5, sub_3_j5 #branch to jump instr
                  sub          t3, s2, t1
sub_3_j5:         jalr         ra, s3, 948 #jump sub_3 -> sub_4
                  c.or         a5, a4
                  c.or         s0, a1
                  mul          s3, s8, s3
189:              ori          a7, zero, 741
                  sltiu        t5, a6, 1605
191:              bne          t1, t4, 192f
192:              c.xor        s0, s1
                  bge          a6, a5, 203f
                  remu         a5, t2, s2
                  or           sp, s3, s8
                  nop
                  nop
                  c.addi       s3, 6
                  mul          gp, a5, s3
                  mul          zero, t5, a2
                  c.srai       a5, 16
                  sra          tp, ra, s9
203:              c.or         s1, a4
                  slti         t5, t5, -2011
                  bge          a7, t4, 218f
                  srli         a5, s10, 3
                  c.lui        t6, 30
                  c.sub        a5, s1
                  bgeu         t2, t4, 214f
                  srli         s11, s3, 9
                  bge          s8, s5, 225f
                  c.addi16sp   sp, -16
                  slli         s9, a5, 18
214:              srai         a0, s4, 17
                  c.li         gp, 30
                  c.xor        a0, a4
                  mul          t6, t6, a1
218:              ori          t6, a7, 1014
                  c.xor        a4, s0
                  srl          s5, s6, sp
                  c.add        t0, s7
                  addi         tp, a3, -1530
                  c.slli       t0, 11
                  c.addi       t1, 6
225:              c.srai       a0, 12
                  c.beqz       a4, 241f
                  c.slli       a3, 9
                  bge          a6, t3, 244f
                  or           ra, zero, a1
                  sltiu        ra, s5, -700
                  c.addi4spn   s0, sp, 560
                  c.beqz       s1, 245f
                  srai         tp, s5, 6
                  slt          a3, s2, t2
                  lui          s7, 46225
                  addi         tp, t2, 571
                  ori          s1, s1, -671
                  xori         gp, s5, 727
                  mulhsu       s11, t0, s4
                  srl          s5, a3, a4
241:              blt          s2, gp, 252f
                  sra          gp, s10, s5
                  sltu         t2, t6, t3
244:              c.addi16sp   sp, 256
245:              c.and        a3, s0
                  bne          s8, a6, 264f
                  c.bnez       a5, 256f
                  bltu         sp, s2, 261f
                  mulhsu       tp, s5, a6
                  add          s11, s7, s0
                  c.addi4spn   s1, sp, 1008
252:              c.add        t1, a3
                  bltu         s3, gp, 262f
                  srl          a0, zero, t4
                  c.andi       a0, -1
256:              bge          s10, a4, 276f
                  ori          a6, s7, 125
                  srl          zero, s1, a6
                  c.beqz       a0, 260f
260:              mulhsu       a4, s8, s6
261:              lui          a2, 477163
262:              andi         t0, a7, -803
                  srl          a5, s0, t3
264:              c.addi4spn   a5, sp, 640
                  remu         a3, a7, zero
                  xor          a3, t6, s7
                  addi         t6, s4, -1624
                  remu         a7, s10, t0
                  sra          t2, a2, s0
                  c.xor        a3, a4
                  mulhu        a3, t4, s0
                  rem          s9, gp, a3
                  c.andi       a3, 28
                  or           t3, s11, s10
                  and          a4, a4, a6
276:              divu         gp, a0, gp
                  c.li         s0, 19
                  c.andi       a1, -1
                  rem          s10, gp, s3
                  xori         s8, s6, -209
                  c.bnez       s1, 295f
                  c.or         a5, a3
                  bge          s1, t4, 285f
                  div          s9, s10, a1
285:              sub          a5, a2, t0
                  auipc        s1, 962072
                  sub          tp, a5, ra
                  c.andi       a5, -1
                  div          s10, s10, a4
                  c.or         a3, a4
                  slti         a0, s0, -198
                  c.add        s1, a2
                  addi         t3, s3, -1195
                  addi         s7, t0, -1528
295:              slt          a1, t3, a5
                  mul          s7, t5, a2
                  c.sub        a0, a1
                  bge          t5, zero, 312f
                  srl          ra, s0, s9
                  c.beqz       a1, 319f
                  auipc        t4, 1277
                  la           t4, region_0+1113 #start load_store_instr_stream_1
                  la           t6, region_0+1084 #start load_store_instr_stream_0
                  sw           t4, -37(t4)
                  la           s1, region_0+1352 #start load_store_instr_stream_2
                  sb           s0, -8(t6)
                  lw           a0, -53(t4)
                  lbu          tp, -7(t6)
                  sb           t5, 530(s1)
                  lb           s10, -206(t6)
                  lb           s10, -1317(s1)
                  sh           t0, -58(t6)
                  lh           s11, -9(t4)
                  lbu          gp, 59(t6)
                  lh           s9, 4(t6)
                  sb           s8, 243(s1)
                  sb           s9, -1(t4)
                  lb           s0, -1203(s1)
                  lbu          a1, 117(t6)
                  lb           s0, -1215(s1)
                  lhu          a6, 47(t4) #end load_store_instr_stream_1
                  lhu          a1, 20(t6)
                  sb           t4, -210(t6)
                  sb           a5, 601(s1)
                  lb           t0, -1137(s1) #end load_store_instr_stream_2
                  lh           a0, 216(t6) #end load_store_instr_stream_0
                  c.addi4spn   a1, sp, 160
                  mulhu        a4, ra, a2
                  add          a1, tp, a0
                  c.slli       s0, 26
                  c.beqz       a4, 324f
                  c.li         gp, -1
                  srl          a1, a0, a3
                  beq          s9, t1, 312f
                  beq          t1, ra, 312f
                  c.beqz       a1, 320f
312:              andi         gp, a1, -1250
                  or           s3, ra, t5
                  slt          t1, a4, a4
                  beq          s1, gp, 320f
                  remu         a4, a7, a7
                  sub          t3, s10, a5
                  c.addi16sp   sp, -16
319:              lui          t6, 632019
320:              sltu         gp, s6, a5
                  bltu         t5, s9, 341f
                  srli         a3, t4, 23
                  c.slli       gp, 19
324:              sra          s10, t0, zero
                  sub          a2, a2, s11
                  xori         a3, a3, 1975
                  beq          s7, s5, 345f
                  mulhsu       t6, s1, a4
                  c.li         a2, -1
                  c.beqz       a1, 336f
                  sra          sp, s1, s1
                  c.srli       a3, 6
                  sll          t6, s1, tp
                  and          t3, a7, s11
                  bgeu         s9, s1, 340f
336:              rem          s1, s0, t1
                  andi         ra, tp, -585
                  mulh         a3, s9, t0
                  ori          sp, t6, 1708
340:              c.addi16sp   sp, 288
341:              c.sub        a4, a2
                  c.addi4spn   s0, sp, 320
                  slti         a3, s10, -731
                  blt          t2, s2, 353f
345:              c.andi       a3, 26
                  c.add        s5, s5
                  mulhu        s1, t4, t2
                  c.li         a5, -1
                  nop
                  slt          t1, s1, s1
                  sltiu        a0, t2, 724
                  mulh         t4, t2, s11
353:              sub          a5, s9, gp
                  c.mv         s5, t2
                  slti         a0, s8, -234
                  srai         gp, s6, 11
                  c.or         a0, a0
                  mul          a2, s4, s8
                  div          tp, gp, zero
                  bgeu         s0, gp, 365f
                  c.beqz       a2, 381f
                  mulh         a6, t5, s1
                  auipc        s8, 504511
                  xori         s11, s6, -811
365:              c.xor        a1, a0
                  c.and        a1, a5
                  sltiu        gp, s10, 675
                  c.beqz       s1, 388f
                  remu         gp, s5, s7
                  nop
                  c.xor        a2, s0
                  add          t1, s7, a5
                  blt          tp, a5, 384f
                  bgeu         s3, a6, 383f
                  beq          a5, tp, 389f
                  nop
                  ori          t2, s4, -1472
                  slt          ra, s8, s10
                  c.addi4spn   a3, sp, 816
                  srli         t1, s2, 2
381:              c.slli       t6, 10
                  c.add        t3, s4
383:              c.or         s0, a4
384:              c.nop
                  slli         t6, a2, 28
                  bge          t4, s2, 396f
                  bltu         t3, t3, 389f
388:              addi         sp, gp, 2032
389:              c.nop
                  c.mv         a2, a0
                  rem          a1, s0, t5
                  c.slli       t2, 15
                  srli         a3, tp, 27
                  and          a6, s3, s2
                  srli         zero, t4, 28
396:              srl          a4, s5, t6
                  addi         a1, sp, -1375
                  c.addi4spn   a5, sp, 48
                  c.add        tp, t2
                  srai         a7, a5, 4
                  c.bnez       s1, 419f
                  mulh         t2, a1, s8
                  andi         ra, s0, 809
                  sltu         s11, a3, s5
                  add          a0, s6, gp
                  c.sub        a1, a4
                  add          a4, s4, sp
                  sltiu        t2, t1, -414
                  and          a0, s5, s7
                  c.li         s7, 12
                  srli         t5, a4, 0
                  andi         s8, s5, 1385
                  c.nop
                  or           a6, t5, s9
                  bltu         s11, s9, 429f
                  c.beqz       a5, 425f
                  c.srli       a5, 8
                  c.xor        a4, s1
419:              divu         sp, a5, s0
                  c.beqz       a5, 439f
                  c.xor        a4, a4
                  mulhu        a2, gp, a2
                  addi         a6, s0, 1496
                  div          zero, a1, a6
425:              c.slli       s8, 5
                  c.add        s1, s2
                  nop
                  c.addi4spn   a5, sp, 464
429:              c.li         a7, 26
                  slt          s9, s1, s3
                  c.and        a0, a3
                  sll          t0, a5, gp
                  lui          t3, 997115
                  bne          s3, s1, 435f
435:              srli         s7, a5, 17
                  divu         a5, s8, a1
                  c.or         s1, a2
                  addi         s3, s8, 991
439:              sltiu        gp, zero, -27
                  bgeu         t3, t2, 441f
441:              lui          a2, 498630
                  lui          t5, 752338
                  ori          tp, a2, -1809
                  c.slli       a5, 4
                  sub          a5, s11, tp
                  c.srai       s1, 19
                  bgeu         s1, t6, 450f
                  c.mv         t1, t0
                  rem          a1, a3, sp
450:              or           t4, s4, s6
                  c.xor        s1, a5
                  c.lui        s5, 29
                  andi         t4, s10, -737
                  c.beqz       a4, 455f
455:              sltu         a3, a3, s0
                  lw           ra, 4(s6)
                  slti         zero, s1, -1159
                  c.nop
                  add          a3, s9, a3
                  addi         s6, s6, 40
                  c.xor        a0, s0
                  srli         t0, s3, 13
                  mulhu        sp, s2, t5
                  xor          t6, tp, a3
                  auipc        s3, 752536
1682:             addi x23, x1, 1
1682:             jalr x23, x23, 0
write_tohost:     
                  sw gp, tohost, t5

_exit:            
                  j write_tohost

instr_end:        
                  nop

.section .data
.align 6; .global tohost; tohost: .dword 0;
.align 6; .global fromhost; fromhost: .dword 0;
.section .region_0,"aw",@progbits;
region_0:
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000
.section .region_1,"aw",@progbits;
region_1:
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000
.section .amo_0,"aw",@progbits;
amo_0:
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000
.section .user_stack,"aw",@progbits;
.align 2
user_stack_start:
.rept 999
.4byte 0x0
.endr
user_stack_end:
.4byte 0x0
.align 2
kernel_instr_start:
.text
.align           2
mtvec_handler:    
                  addi x18, x18, -4
                  sw  x22, (x18)
                  add x22, x18, zero
                  addi x22, x22, -128
                  sw  x1, 4(x22)
                  sw  x2, 8(x22)
                  sw  x3, 12(x22)
                  sw  x4, 16(x22)
                  sw  x5, 20(x22)
                  sw  x6, 24(x22)
                  sw  x7, 28(x22)
                  sw  x8, 32(x22)
                  sw  x9, 36(x22)
                  sw  x10, 40(x22)
                  sw  x11, 44(x22)
                  sw  x12, 48(x22)
                  sw  x13, 52(x22)
                  sw  x14, 56(x22)
                  sw  x15, 60(x22)
                  sw  x16, 64(x22)
                  sw  x17, 68(x22)
                  sw  x18, 72(x22)
                  sw  x19, 76(x22)
                  sw  x20, 80(x22)
                  sw  x21, 84(x22)
                  sw  x22, 88(x22)
                  sw  x23, 92(x22)
                  sw  x24, 96(x22)
                  sw  x25, 100(x22)
                  sw  x26, 104(x22)
                  sw  x27, 108(x22)
                  sw  x28, 112(x22)
                  sw  x29, 116(x22)
                  sw  x30, 120(x22)
                  sw  x31, 124(x22)
                  add x18, x22, zero
                  csrr x2, 0x300 # MSTATUS
                  csrr x2, 0x342 # MCAUSE
                  srli x2, x2, 31
                  bne x2, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x2, 0x341 # MEPC
                  csrr x2, 0x342 # MCAUSE
                  li x23, 0x3 # BREAKPOINT
                  beq x2, x23, ebreak_handler
                  li x23, 0x8 # ECALL_UMODE
                  beq x2, x23, ecall_handler
                  li x23, 0x9 # ECALL_SMODE
                  beq x2, x23, ecall_handler
                  li x23, 0xb # ECALL_MMODE
                  beq x2, x23, ecall_handler
                  li x23, 0x1
                  beq x2, x23, instr_fault_handler
                  li x23, 0x5
                  beq x2, x23, load_fault_handler
                  li x23, 0x7
                  beq x2, x23, store_fault_handler
                  li x23, 0xc
                  beq x2, x23, pt_fault_handler
                  li x23, 0xd
                  beq x2, x23, pt_fault_handler
                  li x23, 0xf
                  beq x2, x23, pt_fault_handler
                  li x23, 0x2 # ILLEGAL_INSTRUCTION
                  beq x2, x23, illegal_instr_handler
                  csrr x23, 0x343 # MTVAL
                  1: la x20, test_done
                  jalr x1, x20, 0

ecall_handler:    
                  la x2, _start
                  sw x0, 0(x2)
                  sw x1, 4(x2)
                  sw x2, 8(x2)
                  sw x3, 12(x2)
                  sw x4, 16(x2)
                  sw x5, 20(x2)
                  sw x6, 24(x2)
                  sw x7, 28(x2)
                  sw x8, 32(x2)
                  sw x9, 36(x2)
                  sw x10, 40(x2)
                  sw x11, 44(x2)
                  sw x12, 48(x2)
                  sw x13, 52(x2)
                  sw x14, 56(x2)
                  sw x15, 60(x2)
                  sw x16, 64(x2)
                  sw x17, 68(x2)
                  sw x18, 72(x2)
                  sw x19, 76(x2)
                  sw x20, 80(x2)
                  sw x21, 84(x2)
                  sw x22, 88(x2)
                  sw x23, 92(x2)
                  sw x24, 96(x2)
                  sw x25, 100(x2)
                  sw x26, 104(x2)
                  sw x27, 108(x2)
                  sw x28, 112(x2)
                  sw x29, 116(x2)
                  sw x30, 120(x2)
                  sw x31, 124(x2)
                  la x20, write_tohost
                  jalr x0, x20, 0

instr_fault_handler:
                  add x22, x18, zero
                  lw  x1, 4(x22)
                  lw  x2, 8(x22)
                  lw  x3, 12(x22)
                  lw  x4, 16(x22)
                  lw  x5, 20(x22)
                  lw  x6, 24(x22)
                  lw  x7, 28(x22)
                  lw  x8, 32(x22)
                  lw  x9, 36(x22)
                  lw  x10, 40(x22)
                  lw  x11, 44(x22)
                  lw  x12, 48(x22)
                  lw  x13, 52(x22)
                  lw  x14, 56(x22)
                  lw  x15, 60(x22)
                  lw  x16, 64(x22)
                  lw  x17, 68(x22)
                  lw  x18, 72(x22)
                  lw  x19, 76(x22)
                  lw  x20, 80(x22)
                  lw  x21, 84(x22)
                  lw  x22, 88(x22)
                  lw  x23, 92(x22)
                  lw  x24, 96(x22)
                  lw  x25, 100(x22)
                  lw  x26, 104(x22)
                  lw  x27, 108(x22)
                  lw  x28, 112(x22)
                  lw  x29, 116(x22)
                  lw  x30, 120(x22)
                  lw  x31, 124(x22)
                  addi x22, x22, 128
                  add x18, x22, zero
                  lw  x22, (x18)
                  addi x18, x18, 4
                  mret

load_fault_handler:
                  add x22, x18, zero
                  lw  x1, 4(x22)
                  lw  x2, 8(x22)
                  lw  x3, 12(x22)
                  lw  x4, 16(x22)
                  lw  x5, 20(x22)
                  lw  x6, 24(x22)
                  lw  x7, 28(x22)
                  lw  x8, 32(x22)
                  lw  x9, 36(x22)
                  lw  x10, 40(x22)
                  lw  x11, 44(x22)
                  lw  x12, 48(x22)
                  lw  x13, 52(x22)
                  lw  x14, 56(x22)
                  lw  x15, 60(x22)
                  lw  x16, 64(x22)
                  lw  x17, 68(x22)
                  lw  x18, 72(x22)
                  lw  x19, 76(x22)
                  lw  x20, 80(x22)
                  lw  x21, 84(x22)
                  lw  x22, 88(x22)
                  lw  x23, 92(x22)
                  lw  x24, 96(x22)
                  lw  x25, 100(x22)
                  lw  x26, 104(x22)
                  lw  x27, 108(x22)
                  lw  x28, 112(x22)
                  lw  x29, 116(x22)
                  lw  x30, 120(x22)
                  lw  x31, 124(x22)
                  addi x22, x22, 128
                  add x18, x22, zero
                  lw  x22, (x18)
                  addi x18, x18, 4
                  mret

store_fault_handler:
                  add x22, x18, zero
                  lw  x1, 4(x22)
                  lw  x2, 8(x22)
                  lw  x3, 12(x22)
                  lw  x4, 16(x22)
                  lw  x5, 20(x22)
                  lw  x6, 24(x22)
                  lw  x7, 28(x22)
                  lw  x8, 32(x22)
                  lw  x9, 36(x22)
                  lw  x10, 40(x22)
                  lw  x11, 44(x22)
                  lw  x12, 48(x22)
                  lw  x13, 52(x22)
                  lw  x14, 56(x22)
                  lw  x15, 60(x22)
                  lw  x16, 64(x22)
                  lw  x17, 68(x22)
                  lw  x18, 72(x22)
                  lw  x19, 76(x22)
                  lw  x20, 80(x22)
                  lw  x21, 84(x22)
                  lw  x22, 88(x22)
                  lw  x23, 92(x22)
                  lw  x24, 96(x22)
                  lw  x25, 100(x22)
                  lw  x26, 104(x22)
                  lw  x27, 108(x22)
                  lw  x28, 112(x22)
                  lw  x29, 116(x22)
                  lw  x30, 120(x22)
                  lw  x31, 124(x22)
                  addi x22, x22, 128
                  add x18, x22, zero
                  lw  x22, (x18)
                  addi x18, x18, 4
                  mret

ebreak_handler:   
                  csrr  x2, 0x341
                  addi  x2, x2, 4
                  csrw  0x341, x2
                  add x22, x18, zero
                  lw  x1, 4(x22)
                  lw  x2, 8(x22)
                  lw  x3, 12(x22)
                  lw  x4, 16(x22)
                  lw  x5, 20(x22)
                  lw  x6, 24(x22)
                  lw  x7, 28(x22)
                  lw  x8, 32(x22)
                  lw  x9, 36(x22)
                  lw  x10, 40(x22)
                  lw  x11, 44(x22)
                  lw  x12, 48(x22)
                  lw  x13, 52(x22)
                  lw  x14, 56(x22)
                  lw  x15, 60(x22)
                  lw  x16, 64(x22)
                  lw  x17, 68(x22)
                  lw  x18, 72(x22)
                  lw  x19, 76(x22)
                  lw  x20, 80(x22)
                  lw  x21, 84(x22)
                  lw  x22, 88(x22)
                  lw  x23, 92(x22)
                  lw  x24, 96(x22)
                  lw  x25, 100(x22)
                  lw  x26, 104(x22)
                  lw  x27, 108(x22)
                  lw  x28, 112(x22)
                  lw  x29, 116(x22)
                  lw  x30, 120(x22)
                  lw  x31, 124(x22)
                  addi x22, x22, 128
                  add x18, x22, zero
                  lw  x22, (x18)
                  addi x18, x18, 4
                  mret

illegal_instr_handler:
                  csrr  x2, 0x341
                  addi  x2, x2, 4
                  csrw  0x341, x2
                  add x22, x18, zero
                  lw  x1, 4(x22)
                  lw  x2, 8(x22)
                  lw  x3, 12(x22)
                  lw  x4, 16(x22)
                  lw  x5, 20(x22)
                  lw  x6, 24(x22)
                  lw  x7, 28(x22)
                  lw  x8, 32(x22)
                  lw  x9, 36(x22)
                  lw  x10, 40(x22)
                  lw  x11, 44(x22)
                  lw  x12, 48(x22)
                  lw  x13, 52(x22)
                  lw  x14, 56(x22)
                  lw  x15, 60(x22)
                  lw  x16, 64(x22)
                  lw  x17, 68(x22)
                  lw  x18, 72(x22)
                  lw  x19, 76(x22)
                  lw  x20, 80(x22)
                  lw  x21, 84(x22)
                  lw  x22, 88(x22)
                  lw  x23, 92(x22)
                  lw  x24, 96(x22)
                  lw  x25, 100(x22)
                  lw  x26, 104(x22)
                  lw  x27, 108(x22)
                  lw  x28, 112(x22)
                  lw  x29, 116(x22)
                  lw  x30, 120(x22)
                  lw  x31, 124(x22)
                  addi x22, x22, 128
                  add x18, x22, zero
                  lw  x22, (x18)
                  addi x18, x18, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x2, 0x300 # MSTATUS;
                  csrr  x2, 0x304 # MIE;
                  csrr  x2, 0x344 # MIP;
                  csrrc x2, 0x344, x2 # MIP;
                  add x22, x18, zero
                  lw  x1, 4(x22)
                  lw  x2, 8(x22)
                  lw  x3, 12(x22)
                  lw  x4, 16(x22)
                  lw  x5, 20(x22)
                  lw  x6, 24(x22)
                  lw  x7, 28(x22)
                  lw  x8, 32(x22)
                  lw  x9, 36(x22)
                  lw  x10, 40(x22)
                  lw  x11, 44(x22)
                  lw  x12, 48(x22)
                  lw  x13, 52(x22)
                  lw  x14, 56(x22)
                  lw  x15, 60(x22)
                  lw  x16, 64(x22)
                  lw  x17, 68(x22)
                  lw  x18, 72(x22)
                  lw  x19, 76(x22)
                  lw  x20, 80(x22)
                  lw  x21, 84(x22)
                  lw  x22, 88(x22)
                  lw  x23, 92(x22)
                  lw  x24, 96(x22)
                  lw  x25, 100(x22)
                  lw  x26, 104(x22)
                  lw  x27, 108(x22)
                  lw  x28, 112(x22)
                  lw  x29, 116(x22)
                  lw  x30, 120(x22)
                  lw  x31, 124(x22)
                  addi x22, x22, 128
                  add x18, x22, zero
                  lw  x22, (x18)
                  addi x18, x18, 4
                  mret;

kernel_instr_end: nop
.section .kernel_stack,"aw",@progbits;
.align 2
kernel_stack_start:
.rept 15
.4byte 0x0
.endr
kernel_stack_end:
.4byte 0x0
