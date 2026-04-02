.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x19, h0_start
jalr x0, x19, 0
h0_start:
                  li x17, 0x8000000000001100
                  csrw 0x301, x17
kernel_sp:        
                  la x29, kernel_stack_end

trap_vec_init:    
                  la x17, mtvec_handler
                  ori x17, x17, 1
                  csrw 0x305, x17 # MTVEC

mepc_setup:       
                  la x17, init
                  csrw 0x341, x17

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x17, 0x1800
                  csrw 0x300, x17 # MSTATUS
                  li x17, 0x0
                  csrw 0x304, x17 # MIE
                  mret
init:             
                  li x0, 0x0
                  li x1, 0x5
                  li x2, 0x0
                  li x3, 0xfd7b77b3
                  li x4, 0x5fcaa80a
                  li x5, 0x0
                  li x7, 0x80000000
                  li x8, 0xafe6f507
                  li x9, 0x0
                  li x10, 0xff15a94d
                  li x11, 0x0
                  li x12, 0xe
                  li x13, 0x0
                  li x14, 0x80000000
                  li x15, 0x80000000
                  li x16, 0x2
                  li x17, 0xfdd64a3e
                  li x18, 0x2
                  li x19, 0x0
                  li x20, 0x4
                  li x21, 0x9
                  li x22, 0x0
                  li x23, 0x80000000
                  li x24, 0x0
                  li x25, 0x213aa457
                  li x26, 0xc
                  li x27, 0x2a5c6b20
                  li x28, 0x28fcdf4
                  li x30, 0xf
                  li x31, 0x416f4fdf
                  la x6, user_stack_end
main:             remuw        tp, a1, s10
                  sltu         t3, a4, s6
                  mul          zero, ra, s9
                  andi         t3, sp, -635
                  slt          a1, gp, t2
                  mulhu        s7, s2, s4
                  divuw        s4, gp, zero
                  la           a0, sub_1
                  divw         a3, t0, s0
                  addi         a0, a0, 720
                  divuw        a5, zero, s3
                  bge          t1, gp, main_j2 #branch to jump instr
                  remw         gp, a7, t5
main_j2:          jalr         s8, a0, -720 #jump main -> sub_1
                  la           a6, region_0+581 #start load_store_instr_stream_1
                  la           a3, region_0+617 #start load_store_instr_stream_3
                  lbu          s8, -33(a3)
                  lhu          t3, 3(a6)
                  la           a2, region_0+84 #start load_store_instr_stream_0
                  lhu          t0, 13(a6)
                  lbu          s8, -2(a6)
                  la           s1, region_0+740 #start load_store_instr_stream_4
                  sb           t2, 101(a2)
                  lbu          s9, -44(a3)
                  la           t5, region_0+813 #start load_store_instr_stream_2
                  sh           t1, -1(a6)
                  lw           a7, -13(t5)
                  lb           s0, 6(a6)
                  lbu          s8, 11(s1)
                  lbu          tp, 30(a3)
                  sb           zero, 232(a2)
                  sh           t5, -15(t5)
                  lbu          a0, 2(s1)
                  lb           t0, 3(a3)
                  sb           t0, -8(s1)
                  lbu          zero, 4(a6)
                  lbu          s6, 4(a3)
                  sw           t0, 19(a3)
                  sh           s8, 0(s1)
                  lbu          s0, 21(a3)
                  sb           s1, 4(a3)
                  sb           tp, -2(t5)
                  sb           t0, -1(s1)
                  lbu          s2, -13(s1)
                  sb           s5, 16(t5)
                  lhu          sp, 3(a3)
                  lb           t2, 15(s1) #end load_store_instr_stream_4
                  lbu          t2, 133(a2)
                  sh           gp, 1(t5)
                  ld           a1, 132(a2)
                  lwu          sp, -13(t5) #end load_store_instr_stream_2
                  lb           s10, -13(a6) #end load_store_instr_stream_1
                  lhu          a7, 61(a3) #end load_store_instr_stream_3
                  lbu          s8, 180(a2) #end load_store_instr_stream_0
                  la           tp, region_1+1284 #start riscv_load_store_rand_instr_stream_0
                  divuw        a6, s9, ra
                  lbu          a0, 235(tp)
                  sb           a1, -224(tp)
                  slliw        a1, a2, 10
                  lb           s11, 135(tp)
                  srl          s11, t6, s0
                  auipc        zero, 244942
                  sra          t6, s7, a1
                  lwu          a4, 116(tp)
                  sll          s6, t0, s4
                  div          s4, t5, s3
                  or           gp, a7, s0
                  lbu          a6, 203(tp)
                  lb           a0, -127(tp)
                  lbu          a6, 192(tp)
                  sllw         s1, a5, t1
                  xori         s4, s2, 665
                  mulh         s5, t5, s0
                  lb           s8, 201(tp)
                  sllw         a7, t4, s11
                  lbu          a0, -59(tp)
                  srl          s4, s1, s9
                  mulhsu       s1, a3, a6
                  lbu          s1, 255(tp)
                  remuw        a7, s8, s1
                  addi         t6, t3, -538
                  sh           s0, -170(tp)
                  slti         a4, s6, 1629
                  auipc        s2, 935981
                  lbu          s11, 19(tp)
                  sb           a7, 21(tp)
                  lbu          t2, -119(tp)
                  lh           s9, 130(tp)
                  lbu          s4, -105(tp)
                  lh           a6, -50(tp)
                  sll          zero, s5, s11
                  div          a2, tp, a6
                  lb           a5, 29(tp) #end riscv_load_store_rand_instr_stream_0
                  la           t3, region_0+180 #start riscv_load_store_hazard_instr_stream_1
                  subw         tp, a4, s1
                  sw           s8, -4(t3)
                  slt          a1, s9, s0
                  mulw         s9, a3, s2
                  lh           s9, 28(t3)
                  ld           s10, 28(t3)
                  sd           t2, 28(t3)
                  sraw         t5, a3, gp
                  lbu          s6, 21(t3)
                  sb           zero, 21(t3)
                  sb           t2, 21(t3)
                  srl          gp, s3, sp
                  sb           t2, -37(t3)
                  lhu          s6, 54(t3)
                  xori         a4, t0, -1759
                  sh           s2, -20(t3)
                  sb           t2, -11(t3)
                  lhu          a1, -48(t3)
                  sb           t2, -53(t3)
                  lhu          a3, 0(t3)
                  sw           a1, 0(t3) #end riscv_load_store_hazard_instr_stream_1
                  la           t3, region_1+197 #start riscv_load_store_hazard_instr_stream_0
                  sh           a5, 217(t3)
                  sb           t3, -164(t3)
                  lb           a4, 50(t3)
                  sb           s5, 187(t3)
                  mulw         t0, s8, a0
                  sb           a7, 2(t3)
                  sd           a7, 147(t3)
                  sh           a6, 147(t3)
                  sb           s2, 146(t3)
                  sb           s0, 146(t3)
                  and          ra, s6, tp
                  lb           gp, -87(t3)
                  lb           s6, 69(t3)
                  sb           gp, 192(t3)
                  sllw         a3, s3, a7
                  lb           ra, 74(t3) #end riscv_load_store_hazard_instr_stream_0
                  la           a6, region_1+1331 #start riscv_load_store_rand_instr_stream_1
                  srliw        s10, sp, 0
                  sw           t2, -63(a6)
                  lb           a7, 54(a6)
                  sb           ra, -56(a6)
                  sb           a7, -40(a6)
                  lbu          a4, -46(a6)
                  xori         s1, t4, -353
                  lbu          t6, -52(a6)
                  andi         a2, s5, 770
                  remuw        a3, s8, t0
                  sh           s0, -59(a6)
                  sb           gp, 52(a6)
                  ori          a3, a5, 1945
                  lb           a3, -46(a6)
                  lh           s8, 1(a6)
                  sb           t1, 33(a6)
                  sraiw        s7, a5, 17
                  xori         t5, ra, 886
                  sb           sp, 17(a6)
                  lb           a4, -49(a6)
                  sb           a1, -56(a6)
                  subw         a4, a0, a4
                  sb           s8, -17(a6)
                  lb           gp, -18(a6)
                  sraw         a1, s1, ra
                  lw           a4, 57(a6)
                  lh           s5, 35(a6)
                  lb           s11, 14(a6)
                  remu         t5, t0, s1
                  lh           s6, -39(a6)
                  lbu          ra, -46(a6) #end riscv_load_store_rand_instr_stream_1
                  remu         s8, ra, a4
                  addi         s6, t4, 1096
                  rem          a4, a4, sp
                  mulhu        s2, gp, a4
                  srl          a0, s11, s9
                  srai         a5, a2, 22
                  mul          a6, s4, s3
                  or           a4, tp, s5
                  ori          t0, t0, -1883
                  and          s5, s6, s7
                  add          zero, s6, t4
                  addw         t0, a4, sp
                  andi         t3, a1, 403
                  mulhsu       t0, s8, a1
                  srlw         s11, s0, s11
                  divuw        ra, t4, s7
                  slli         s8, gp, 36
                  srli         s7, t0, 43
                  andi         s5, s9, -1295
                  auipc        t0, 1799
                  srli         a0, zero, 39
                  mul          s0, t4, t6
                  slti         tp, tp, 1684
                  srli         t0, t3, 62
                  addw         s2, a4, s11
                  slli         s5, a4, 11
                  beq          a6, s10, 33f
                  remw         s11, t6, a7
                  srli         zero, t2, 28
                  sra          a4, t5, t6
                  xori         a7, s10, 1618
                  add          gp, t4, tp
                  xori         s5, t5, -25
33:               mulh         t2, gp, s5
                  slli         s6, a1, 46
                  addiw        s2, t1, -1922
                  mulhu        t6, s9, sp
                  mulhsu       s11, s4, a1
                  srli         t2, s6, 30
                  rem          tp, a5, s0
                  bge          t3, s10, 53f
                  ori          s4, ra, -760
                  sraiw        s8, s10, 21
                  rem          tp, a2, t3
                  mulhsu       s4, a0, sp
                  srlw         s5, a0, ra
                  remu         a7, a1, s7
                  ori          s6, a4, 1537
                  nop
                  divuw        s7, t6, s9
                  sllw         s7, t3, sp
                  mulh         t0, t3, s1
                  bgeu         tp, sp, 62f
53:               divw         a6, a0, t4
                  sllw         gp, s5, a2
                  mulw         t6, s9, s9
                  srli         ra, t1, 5
                  mulhu        sp, s3, tp
                  sll          a1, s11, s9
                  ori          s1, tp, -1351
                  slti         s5, s0, -1010
                  lui          ra, 938976
                  sraiw        a2, s5, 7
                  la           a1, sub_1
                  addi         a1, a1, -329
                  lui          ra, 642846
                  mul          s8, t1, a2
main_j1:          jalr         s8, a1, 330 #jump main -> sub_1
                  srlw         t6, s4, a6
                  remw         s10, t0, zero
62:               srlw         tp, t1, s9
                  blt          a2, a1, 67f
                  auipc        a7, 448444
                  remuw        a0, s4, t2
                  addi         a7, t0, -710
67:               sra          s8, t4, t6
                  xor          t3, t3, s4
                  subw         a7, s11, gp
                  auipc        t2, 93319
                  srlw         s6, s10, zero
                  rem          a4, t4, a6
                  divu         t3, s0, a0
                  sub          a7, s10, a4
                  mul          s9, t2, a2
                  sra          s1, s11, a0
                  slli         t5, t3, 28
                  auipc        tp, 920220
                  beq          s8, a0, 82f
                  lui          a3, 784636
                  xori         s7, sp, 1251
82:               remuw        a5, ra, t3
                  bne          tp, s7, 94f
                  divu         t3, s8, a7
                  ori          s10, t2, 37
                  blt          s10, s6, 92f
                  remuw        s0, zero, t1
                  add          s0, s8, a3
                  srai         tp, a3, 45
                  sraw         s4, t4, s3
                  srlw         t0, s2, s5
92:               xor          a0, t5, t0
                  subw         t3, t0, t0
94:               divu         s5, s3, s0
                  beq          a7, a3, 100f
                  sll          s4, s9, t6
                  remw         s11, t6, s0
                  andi         sp, a5, -1381
                  srai         s0, s5, 36
100:              mulhsu       ra, a7, tp
                  nop
                  srliw        t6, a0, 21
                  xori         a2, tp, 1570
                  or           s5, t5, a6
                  sltiu        sp, gp, -567
                  slli         s5, t4, 38
                  mulh         a1, s10, t2
                  mulw         s9, s0, zero
                  la x19, test_done
                  jalr x0, x19, 0
test_done:        
                  li gp, 1
                  ecall
sub_3:            remuw        t6, s9, s1
                  blt          a5, a0, sub_3_stack_p
                  mulw         s6, s11, t3
sub_3_stack_p:    addi         t1, t1, -64
                  sub          s6, a1, a3
                  sllw         s0, ra, a5
                  sd           s8, 8(t1)
                  sltiu        zero, t6, 540
                  la           a5, region_0+846 #start load_store_instr_stream_2
                  la           t2, region_0+1213 #start load_store_instr_stream_1
                  la           a2, region_0+651 #start load_store_instr_stream_0
                  lb           s11, 64(t2)
                  sb           t0, 1205(a2)
                  sb           a2, -61(a5)
                  lb           s10, -55(t2)
                  sd           ra, 50(a5)
                  lh           t6, 30(a5)
                  lbu          a4, 1007(a2)
                  sb           sp, 55(t2)
                  sb           s6, 17(a5)
                  sh           s6, -60(a5) #end load_store_instr_stream_2
                  lhu          a3, 43(a2)
                  lhu          s10, 59(t2)
                  lb           ra, -50(t2)
                  sw           t4, -49(t2)
                  lbu          t6, 926(a2)
                  lw           gp, 733(a2)
                  sd           s6, 27(t2)
                  lbu          a1, 8(t2) #end load_store_instr_stream_1
                  sd           ra, 229(a2) #end load_store_instr_stream_0
                  la           gp, region_0+1994 #start riscv_load_store_rand_instr_stream_0
                  srlw         s6, s5, t3
                  srliw        t2, gp, 5
                  lb           s9, -11(gp)
                  sb           a7, 5(gp)
                  or           s2, t3, a4
                  auipc        a5, 811537
                  srl          sp, a0, t2
                  sb           gp, 1(gp)
                  lh           t5, -4(gp)
                  srlw         a3, t0, sp
                  lbu          s0, 5(gp)
                  lwu          a4, -10(gp)
                  sh           a6, 4(gp)
                  lb           s11, -3(gp)
                  sh           t5, -12(gp)
                  lb           a6, -5(gp)
                  mulh         s11, gp, t6
                  srlw         a3, a4, s2
                  mulh         a5, s8, a7
                  lb           a2, 0(gp)
                  addi         s6, s5, 1648
                  div          s7, a2, s5
                  addiw        zero, s2, 31
                  lbu          s9, 1(gp)
                  mul          tp, a7, t3
                  sb           s1, -13(gp)
                  sw           s10, -14(gp)
                  sd           s4, -2(gp)
                  sb           a0, -15(gp)
                  lb           t3, -11(gp)
                  slli         s7, a2, 55
                  divw         s5, t2, t5
                  srlw         s2, a4, s8
                  sb           a4, -12(gp)
                  sh           t6, -12(gp)
                  div          s9, a1, s3
                  divw         a3, tp, s3
                  sb           tp, -5(gp)
                  and          s7, gp, tp
                  sb           s1, 3(gp)
                  lbu          s10, -11(gp)
                  sraiw        s7, a0, 10
                  sb           a4, -8(gp)
                  lbu          a5, -8(gp) #end riscv_load_store_rand_instr_stream_0
                  la           a2, region_0+1572 #start riscv_load_store_hazard_instr_stream_2
                  divuw        sp, t2, s1
                  sb           t3, 117(a2)
                  sb           ra, 117(a2)
                  sb           a3, 117(a2)
                  lb           s0, 29(a2)
                  lb           a4, 8(a2)
                  lhu          s8, -44(a2)
                  lbu          t0, -253(a2)
                  lw           s6, -96(a2)
                  lb           t5, -167(a2)
                  addiw        gp, t1, -160
                  lbu          s11, -167(a2)
                  sh           t5, -78(a2)
                  lb           t3, -78(a2)
                  lb           a7, -51(a2)
                  sb           t3, 102(a2) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_0+1929 #start riscv_load_store_hazard_instr_stream_3
                  lhu          s8, 13(sp)
                  lwu          s11, -9(sp)
                  ori          a4, a4, 824
                  lbu          a2, 10(sp)
                  lbu          s8, 10(sp)
                  sb           s7, -10(sp)
                  sb           sp, 8(sp)
                  sb           s3, -8(sp)
                  lw           s10, 3(sp)
                  sh           a1, 3(sp)
                  addw         s0, zero, a2
                  lhu          ra, 3(sp)
                  lb           a4, -12(sp)
                  lb           tp, -9(sp)
                  subw         s4, zero, s8
                  or           a6, s9, a2
                  mulw         s1, a2, a7
                  lw           s4, 15(sp)
                  sh           a4, -13(sp)
                  sb           s11, -13(sp)
                  sb           tp, -16(sp)
                  remu         ra, a2, s11
                  lhu          tp, 11(sp)
                  lhu          tp, -11(sp)
                  remu         s7, a4, t5
                  lwu          a3, -9(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           a6, region_1+1649 #start riscv_load_store_hazard_instr_stream_0
                  sb           t1, -16(a6)
                  sb           s2, -16(a6)
                  xor          t5, s9, s7
                  lbu          a0, -3(a6)
                  sb           gp, -4(a6)
                  divw         s0, sp, t4
                  and          s11, s3, t4
                  sb           s3, -4(a6)
                  ld           tp, 7(a6)
                  lb           s6, 16(a6)
                  lb           a5, 7(a6)
                  lwu          t0, 7(a6)
                  lbu          s10, -2(a6)
                  and          s7, t1, a3
                  lbu          s0, 6(a6)
                  lb           s9, 6(a6)
                  sb           a0, 0(a6)
                  lbu          tp, 6(a6)
                  lbu          gp, 8(a6)
                  xori         gp, s7, 1004
                  sb           t0, 8(a6) #end riscv_load_store_hazard_instr_stream_0
                  la           a2, region_0+340 #start riscv_load_store_rand_instr_stream_3
                  subw         s9, s9, a3
                  srli         a5, t1, 20
                  divu         s5, s10, a2
                  lhu          t0, -178(a2)
                  remu         s1, t6, t1
                  srliw        a7, a1, 12
                  sh           s11, 616(a2)
                  lb           a4, 567(a2)
                  sw           tp, -316(a2)
                  slt          zero, t6, t5
                  divuw        s9, t4, t1
                  sb           t1, 283(a2)
                  addi         gp, gp, -829
                  sb           t2, 752(a2)
                  srliw        s1, a6, 27
                  lb           a3, 365(a2)
                  divu         zero, a0, s9
                  slt          gp, a4, sp
                  lhu          t6, 64(a2)
                  sb           t5, 921(a2)
                  lb           s6, 267(a2)
                  slli         ra, tp, 39
                  nop
                  lui          s7, 185312
                  remw         t2, t3, s3
                  sh           t4, 1260(a2)
                  srl          a4, s11, ra
                  lb           t0, -306(a2)
                  or           a6, ra, a5
                  slti         a1, a2, -53
                  lh           tp, 734(a2) #end riscv_load_store_rand_instr_stream_3
                  la           s11, region_0+810 #start riscv_load_store_rand_instr_stream_5
                  ori          t0, sp, 1960
                  add          t5, a5, t1
                  ori          zero, ra, -408
                  slti         t6, sp, 779
                  srai         sp, t4, 24
                  xori         ra, a1, -450
                  sb           s9, 245(s11)
                  slt          s1, s2, s3
                  divw         t5, a7, a3
                  mulhu        tp, a2, a5
                  slt          s0, s1, s3
                  addi         s2, s6, -1319
                  sb           s3, 1087(s11)
                  addi         t5, s6, -600
                  sh           s11, -692(s11)
                  lb           a4, -141(s11)
                  and          s2, ra, zero
                  rem          a0, a4, a5
                  srl          t3, t1, s10
                  addiw        s0, t5, 202
                  lb           s10, 736(s11)
                  lbu          s5, 837(s11)
                  addw         s5, t5, s7
                  sw           sp, 946(s11)
                  lh           s7, -392(s11)
                  subw         s7, ra, s7
                  addi         t2, s3, -236
                  sb           ra, 919(s11)
                  mulh         t5, s3, s1
                  sll          s5, s8, t3
                  lh           tp, -658(s11)
                  div          a6, gp, a5
                  lh           s9, -486(s11)
                  slt          sp, s3, gp
                  lb           s8, 11(s11)
                  sb           s0, 819(s11)
                  slli         a0, s0, 43
                  auipc        sp, 713487
                  lbu          s6, -248(s11)
                  divu         tp, s2, s10
                  lb           s4, -337(s11)
                  lhu          s0, 1060(s11)
                  lbu          s7, 29(s11)
                  or           t5, s10, a1
                  lw           s1, 586(s11)
                  auipc        tp, 217707
                  mulh         s5, s2, s1
                  lbu          s9, 12(s11)
                  sb           s0, 1044(s11) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_0+1284 #start riscv_load_store_hazard_instr_stream_4
                  sb           s10, 81(sp)
                  sb           ra, 77(sp)
                  sb           a2, 77(sp)
                  sb           s10, 77(sp)
                  sraiw        s8, s1, 29
                  lui          a1, 638775
                  lbu          a1, -101(sp)
                  add          tp, s1, gp
                  lbu          t2, -101(sp)
                  lb           s8, -47(sp)
                  addw         t6, s6, t3
                  lui          t0, 780480
                  sb           gp, -46(sp)
                  sb           sp, -46(sp)
                  sb           a5, -73(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           a0, region_1+182 #start riscv_load_store_hazard_instr_stream_5
                  sb           t3, -25(a0)
                  sltiu        a1, a4, -780
                  lb           s11, -25(a0)
                  sb           a6, -13(a0)
                  lbu          a4, -119(a0)
                  lbu          a7, 38(a0)
                  lh           ra, -92(a0)
                  lhu          s5, -24(a0)
                  lw           a4, 234(a0)
                  lh           s5, 244(a0)
                  addiw        a3, t3, 1496
                  lbu          s4, 244(a0)
                  lbu          s6, -175(a0)
                  lbu          s11, 81(a0)
                  remw         a3, s5, a4
                  sb           t4, 213(a0)
                  lhu          s2, 140(a0)
                  lh           s5, 104(a0)
                  lbu          a1, -37(a0)
                  lb           a3, -37(a0) #end riscv_load_store_hazard_instr_stream_5
                  la           s8, region_0+585 #start riscv_load_store_rand_instr_stream_1
                  srai         sp, t5, 39
                  slt          ra, a1, a1
                  sraw         s0, a6, s8
                  lh           s5, -569(s8)
                  lbu          t5, 449(s8)
                  sraiw        a6, s11, 19
                  lbu          a5, -359(s8)
                  slliw        s5, t1, 31
                  sb           tp, 672(s8)
                  sb           t6, -224(s8)
                  divuw        t2, a0, tp
                  sb           t6, 317(s8)
                  srl          s0, a1, sp
                  xori         gp, s9, -623
                  sltu         s5, ra, a4
                  sub          tp, a2, t3
                  lb           a0, 342(s8)
                  lhu          a2, 75(s8)
                  nop
                  sub          s10, s6, t5
                  mulhu        zero, a6, s0
                  srliw        tp, gp, 16
                  mulhsu       s5, s7, s3
                  lhu          s6, 967(s8)
                  remuw        a6, s3, t6
                  lb           a3, 754(s8)
                  sb           gp, 515(s8)
                  lh           t5, -545(s8)
                  lbu          t6, 1054(s8)
                  ori          tp, a1, 862
                  mul          zero, a6, t3
                  andi         t6, zero, 2024
                  lbu          t3, -175(s8)
                  lhu          s1, 421(s8)
                  sb           a0, 776(s8)
                  addi         a5, t6, 1203
                  mulh         a6, tp, s11
                  divw         s7, a1, sp
                  lhu          zero, 755(s8)
                  slt          zero, t0, a3
                  sb           t4, 814(s8)
                  lhu          a6, -77(s8)
                  lbu          a7, 548(s8)
                  div          s7, s11, a7
                  lbu          sp, -462(s8) #end riscv_load_store_rand_instr_stream_1
                  la           ra, region_0+108 #start load_store_instr_stream_0
                  la           t2, region_0+614 #start load_store_instr_stream_2
                  la           t0, region_0+1604 #start load_store_instr_stream_1
                  lb           a1, -5(ra)
                  lb           tp, 9(ra)
                  lh           s6, -2(ra)
                  la           s2, region_0+496 #start load_store_instr_stream_3
                  lbu          s8, 7(s2)
                  sb           t3, -637(t0)
                  sh           s0, -6(t2)
                  sb           t6, -877(t0)
                  lhu          gp, 6(t2)
                  sb           s7, -13(s2)
                  sb           s2, -1(ra)
                  lbu          a6, 10(ra)
                  lb           a1, -205(t0)
                  lb           sp, -14(s2)
                  lb           a5, 5(ra)
                  lbu          s6, -1(s2)
                  sb           a7, -15(t2)
                  lb           s11, -3(ra)
                  lbu          a3, -16(t2)
                  lbu          a4, -122(t0)
                  sh           s7, 6(s2)
                  sh           a0, -726(t0)
                  lb           s9, -11(t2)
                  lb           a1, 9(s2)
                  sb           s10, 5(ra)
                  sh           t0, 10(s2)
                  sb           s6, 7(t2)
                  lbu          a2, 16(t2)
                  sh           s4, 10(s2)
                  sh           zero, 32(t0)
                  lhu          s8, -2(ra)
                  lbu          s9, -7(t2)
                  lh           a7, -76(t0) #end load_store_instr_stream_1
                  lbu          s4, -4(s2) #end load_store_instr_stream_3
                  lbu          a7, -3(t2) #end load_store_instr_stream_2
                  lb           tp, -1(ra) #end load_store_instr_stream_0
                  la           s9, region_0+751 #start load_store_instr_stream_2
                  la           a2, region_0+1692 #start load_store_instr_stream_0
                  la           s0, region_0+1597 #start load_store_instr_stream_3
                  lhu          s2, 13(s9)
                  la           t2, region_0+247 #start load_store_instr_stream_4
                  sh           a0, -49(s0)
                  la           s11, region_0+989 #start load_store_instr_stream_1
                  sb           a4, 252(t2)
                  lbu          s1, 8(s9)
                  lb           sp, -30(s0)
                  lb           t6, -16(s11)
                  lbu          a4, 153(a2)
                  lbu          t6, 151(a2)
                  lhu          s5, -57(t2)
                  sb           a0, 15(s9)
                  sb           zero, 208(t2)
                  sw           s6, 3(s11)
                  lhu          ra, -11(s9)
                  lh           s8, -114(a2)
                  sb           a6, 13(s11)
                  lb           s1, -16(s11)
                  lbu          ra, 251(a2)
                  ld           s4, 9(s9)
                  sb           s7, -8(s11)
                  ld           zero, 11(s0)
                  lb           a7, -131(t2)
                  sh           s3, 1(s11)
                  lb           a1, 46(t2)
                  lh           s8, 13(s9)
                  lhu          s2, 9(s11)
                  lhu          sp, -51(s0)
                  lb           s10, -14(s11)
                  sb           s11, -182(t2) #end load_store_instr_stream_4
                  lbu          s6, -26(a2)
                  lh           t3, 192(a2)
                  lhu          a7, -15(s11) #end load_store_instr_stream_1
                  lb           sp, 10(s9) #end load_store_instr_stream_2
                  sb           zero, -16(a2)
                  lh           a1, 37(s0) #end load_store_instr_stream_3
                  sd           a0, -212(a2) #end load_store_instr_stream_0
                  la           sp, region_1+694 #start riscv_load_store_rand_instr_stream_2
                  addi         a4, t2, -1570
                  add          t0, a5, gp
                  sll          zero, s8, a3
                  lb           s5, -5(sp)
                  lbu          tp, 47(sp)
                  lbu          s4, 25(sp)
                  sb           t5, -53(sp)
                  lbu          t2, 56(sp)
                  lb           s0, -8(sp)
                  lbu          t6, 33(sp)
                  addi         zero, s1, -653
                  divuw        a4, s10, t0
                  sraiw        t3, s9, 17
                  srai         a7, s2, 11
                  lh           s6, 64(sp)
                  sraw         s4, t1, a4
                  lb           s1, 34(sp)
                  xori         s6, t5, 1159
                  lbu          a2, -22(sp)
                  lb           s5, 30(sp)
                  lbu          zero, -2(sp)
                  sub          s7, a1, s1
                  lbu          tp, 3(sp)
                  lb           s10, 55(sp)
                  lhu          s8, 18(sp)
                  sb           t4, -31(sp)
                  sb           sp, -54(sp)
                  lb           s2, -47(sp)
                  sub          t5, s11, t0
                  lb           tp, -48(sp)
                  lb           s7, -22(sp)
                  sb           s3, -53(sp)
                  sb           tp, 9(sp)
                  sra          a0, t3, s11
                  srl          a4, s9, s4
                  sb           zero, 29(sp)
                  lb           t0, 11(sp)
                  mulhu        a3, s9, t6
                  lh           gp, -2(sp)
                  srliw        a3, s3, 1
                  lbu          t6, 11(sp)
                  subw         a6, a0, t1
                  lw           a4, 22(sp)
                  remuw        s11, a0, t5
                  lbu          a1, 58(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t6, region_0+1383 #start riscv_load_store_rand_instr_stream_4
                  lb           s4, -27(t6)
                  lb           s6, -10(t6)
                  slti         a0, t4, 170
                  lbu          s11, -2(t6)
                  slli         a2, s9, 0
                  sh           s3, -63(t6)
                  lbu          a7, 39(t6)
                  addw         s10, a2, s0
                  sraiw        zero, a2, 2
                  sraiw        a6, zero, 16
                  lb           a4, -10(t6)
                  sb           t3, -44(t6)
                  sb           s8, 24(t6)
                  sra          a7, tp, s0
                  sb           t3, -35(t6)
                  lbu          s8, -32(t6)
                  rem          s4, a6, t3
                  slti         s9, s6, -946
                  lbu          a6, 61(t6)
                  lb           a1, -50(t6)
                  sb           sp, 28(t6)
                  sb           s2, 43(t6)
                  ld           s7, -55(t6)
                  srlw         ra, s3, s3
                  addiw        zero, a2, -366
                  lb           a2, 37(t6)
                  andi         a5, s5, 1517
                  lbu          a6, -61(t6)
                  lb           s1, 21(t6)
                  slt          sp, a4, a2
                  sb           a0, -2(t6)
                  lh           t3, -27(t6)
                  xor          a4, sp, a2
                  sh           s7, -15(t6)
                  lhu          s7, 3(t6)
                  lhu          t0, -17(t6) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_1+560 #start riscv_load_store_hazard_instr_stream_1
                  lwu          s0, -32(sp)
                  sb           tp, -32(sp)
                  slli         a4, a3, 42
                  remuw        a7, t2, gp
                  lb           s0, -32(sp)
                  sw           s7, -32(sp)
                  sd           t3, -32(sp)
                  sw           s4, -32(sp)
                  srli         t2, gp, 33
                  ld           a7, -32(sp)
                  sw           gp, -32(sp)
                  lhu          tp, -32(sp)
                  lwu          a0, -32(sp)
                  lhu          t2, -32(sp) #end riscv_load_store_hazard_instr_stream_1
                  bne          s4, a7, 11f
                  divw         s5, zero, sp
                  addw         a6, t0, tp
                  mulw         t2, ra, a4
                  sub          s2, t3, s8
                  srl          sp, a4, t6
                  mulhsu       a4, t3, s8
                  bge          t2, s8, 11f
                  slt          t5, s10, s1
                  auipc        s2, 730572
                  remu         t6, gp, a1
11:               and          zero, s11, s11
                  bge          a5, s8, 18f
                  bgeu         t2, s6, 33f
                  ori          ra, s1, 1699
                  auipc        s2, 908208
                  slt          s2, t0, t0
                  and          a6, t3, s0
18:               remw         s11, ra, s9
                  bltu         a7, t0, 22f
                  mulhu        s10, s4, zero
                  remuw        s5, a0, s1
22:               srliw        t3, a7, 15
                  xori         s9, s9, -1499
                  auipc        s10, 775310
                  sraiw        gp, s3, 29
                  slli         a6, a5, 33
                  slt          a0, s11, s4
                  srliw        ra, a3, 3
                  sllw         s11, a6, t4
                  sltu         zero, s2, tp
                  slt          a7, a1, s7
                  remw         t3, s6, s4
33:               srliw        tp, a7, 22
                  lui          a6, 580680
                  div          t6, t2, zero
                  sltiu        s9, s10, 421
                  sllw         gp, tp, a5
                  nop
                  sraiw        t3, s1, 10
                  slti         zero, tp, 1140
                  addi         t3, s6, 1697
                  xori         a1, sp, 747
                  lui          sp, 208242
                  div          s8, a0, tp
                  sll          a1, a7, a3
                  ori          s0, s9, 1892
                  slt          s5, s2, s3
                  addiw        sp, t0, 1732
                  sll          a5, a0, t0
                  addi         a2, a5, 1737
                  sub          t6, s1, s7
                  mulhsu       tp, t2, ra
                  srl          a5, sp, s4
                  andi         t3, a0, 1938
                  sltiu        tp, gp, -610
                  addiw        s1, sp, 1730
                  remw         a5, s0, a4
                  divuw        a2, t6, a5
                  and          t0, a7, zero
                  sraw         a2, s11, s2
                  sraw         a2, sp, s11
                  lui          s5, 963849
                  lui          a5, 781223
                  bltu         a3, a5, 69f
                  mulhsu       s6, s10, ra
                  divu         s11, s3, s1
                  sltiu        s4, t1, -882
                  srli         zero, a3, 17
69:               mulw         t5, s1, zero
                  bge          t4, s8, 75f
                  mulhu        ra, s5, a2
                  beq          s6, a5, 89f
                  and          a1, s5, zero
                  srai         s0, t3, 7
75:               srai         s2, s7, 50
                  ori          ra, s6, 1282
                  xori         tp, sp, 1858
                  addi         s5, s4, 884
                  ori          s4, t0, -1295
                  slt          s10, a0, t6
                  rem          gp, a4, a6
                  mul          s5, t6, s1
                  srl          a3, a7, a2
                  rem          s4, t3, ra
                  addiw        a2, t2, -2002
                  srl          t6, t2, s10
                  bne          t4, s2, 94f
                  divu         a7, s6, a3
89:               divu         zero, a6, s5
                  srai         t0, zero, 49
                  srl          a7, a1, s8
                  divuw        tp, s8, t4
                  remuw        s11, a4, a3
94:               remu         a2, s8, s9
                  addi         gp, t4, 1477
                  bne          a3, t5, 102f
                  divw         s9, a6, t5
                  remu         t0, s4, ra
                  slt          a6, s11, s11
                  sltiu        a1, s9, 1395
                  and          t2, gp, tp
102:              auipc        s10, 1036860
                  div          s6, s2, a7
                  slti         ra, tp, 1876
                  blt          gp, s11, 119f
                  mulhsu       s10, s6, a3
                  subw         a4, zero, sp
                  bne          a7, s6, 114f
                  beq          s5, s4, 126f
                  and          a1, a1, s7
                  srai         ra, a5, 32
                  beq          a4, t2, 115f
                  divw         a6, s5, s8
114:              slti         t2, a3, -545
115:              slliw        t3, t5, 7
                  xori         a2, a2, -1421
                  mulhsu       s5, sp, sp
                  sll          s0, s11, sp
119:              sraiw        sp, s3, 9
                  add          a6, tp, t4
                  srlw         t6, ra, gp
                  srli         zero, s3, 21
                  xori         t5, s9, -72
                  xori         a2, s8, 1845
                  sraiw        s10, a0, 2
126:              slli         a2, t2, 7
                  bltu         s1, a1, 145f
                  addiw        t5, s4, -1266
                  mulh         t0, a7, s9
                  addw         a1, a6, s11
                  addi         s11, a1, -1545
                  sra          s11, t3, t3
                  addiw        a0, a2, -29
                  mulhu        tp, sp, a0
                  bge          zero, a3, 143f
                  bne          s2, t4, 149f
                  sll          s7, s2, a4
                  srli         s6, s10, 34
                  sltu         a7, ra, s1
                  sraw         s7, s2, t6
                  subw         t0, a2, t4
                  mulhu        t0, t0, s8
143:              mul          s6, a1, a2
                  srlw         s10, s7, a4
145:              remu         a6, t5, s3
                  addw         a6, t5, a6
                  srlw         a4, s3, s10
                  div          a5, gp, a4
149:              slti         sp, a0, 1097
                  sraw         a6, a1, a3
                  divuw        a6, a1, t6
                  sraw         a2, s11, zero
                  add          s0, s7, a5
                  sltu         s2, s3, zero
                  mulw         gp, zero, t1
                  rem          t3, s4, s5
                  mulhu        a7, a4, a4
                  sub          sp, s4, a1
                  mulhu        t5, tp, s3
                  sra          ra, a1, s2
                  div          t5, s7, t5
                  addw         s5, gp, s10
                  xori         s10, s1, -581
                  sltu         a4, t5, a6
                  srlw         s6, s9, t1
                  slli         a1, ra, 57
                  remu         zero, tp, a1
                  srl          s4, a6, t0
                  andi         gp, s7, 1969
                  xor          a1, a2, s10
                  sll          s1, t6, a7
                  bltu         a7, ra, 190f
                  srl          s2, s2, t6
                  sltiu        gp, t1, -204
                  blt          a7, t4, 195f
                  andi         s8, s3, 1042
                  sltiu        s11, sp, -1291
                  sltiu        tp, t6, -738
                  addiw        gp, gp, -65
                  remw         s10, t2, s3
                  bgeu         a1, s5, 187f
                  blt          s1, a4, 188f
                  srliw        a7, t5, 10
                  andi         s10, t6, 1346
                  bge          s10, t2, 186f
186:              rem          s2, s8, t2
187:              srl          s1, t5, t2
188:              add          s8, a1, s3
                  subw         s4, s8, a4
190:              divu         a0, s6, s0
                  sraiw        a0, s8, 12
                  lui          t3, 444582
                  addiw        sp, s1, -1576
                  mul          s2, s2, tp
195:              rem          a0, s9, a3
                  slliw        s7, sp, 5
                  addi         s2, t0, -1530
                  mulhsu       s1, s1, s7
                  ori          a6, a2, -1510
                  sra          s4, s5, t5
                  divu         s4, a4, a1
                  remuw        zero, gp, s10
                  bge          s0, ra, 222f
                  slti         t5, s0, -829
                  addw         gp, s1, s10
                  auipc        s0, 426521
                  slti         s10, t5, -987
                  xori         gp, s8, -1048
                  divw         s5, s0, s7
                  remw         a1, a4, s6
                  bge          t4, s8, 224f
                  bne          t3, t2, 227f
                  slli         tp, t2, 59
                  and          a6, s7, a7
                  divuw        zero, s10, s3
                  srli         gp, a6, 32
                  srli         t5, t3, 12
                  srliw        s4, a2, 1
                  srai         s7, t0, 60
                  mulhsu       a4, s10, a1
                  addiw        a6, s3, -959
222:              slti         s11, a5, -1955
                  xor          a2, a4, t1
224:              addiw        s6, ra, 335
                  mulhu        gp, s7, t6
                  divw         s4, sp, a5
227:              mulw         t2, t0, a6
                  mulhu        a0, t2, a2
                  divw         t3, t3, t2
                  bltu         s5, t0, 243f
                  xori         a4, s11, -1942
                  ori          a1, a4, 1295
                  divu         a2, gp, t6
                  bgeu         a5, t0, 252f
                  sltu         t5, a3, s8
                  div          s0, s9, s11
                  sll          zero, t1, tp
                  addi         s11, s0, -1116
                  and          a7, s8, a6
                  xor          a7, t0, s3
                  mul          a6, s11, zero
                  lui          a3, 794252
243:              divu         t6, s11, t5
                  addw         s10, s9, t1
                  slliw        zero, a4, 31
                  divw         s2, s7, a6
                  divu         t0, a4, tp
                  mulw         s11, t3, s7
                  slliw        s8, a4, 16
                  divw         a7, tp, zero
                  sllw         s9, t0, t6
252:              add          a4, s7, t0
                  andi         a1, s9, -972
                  slti         s4, t2, -525
                  mulhu        s2, t4, t5
                  bgeu         s0, a1, 258f
                  mulhsu       t5, sp, a3
258:              xori         s8, t4, 1343
                  lui          t3, 254439
                  sltiu        a4, t3, -774
                  mulw         s4, s7, t1
                  xor          t0, ra, tp
                  auipc        zero, 102582
                  sltu         s10, a7, s3
                  addw         s8, s4, t1
                  xori         ra, s10, 1667
                  rem          s2, a4, a6
                  srli         s5, a1, 7
                  srl          a0, s2, s10
                  divu         s8, a0, t1
                  auipc        s4, 409004
                  rem          s2, a0, t4
                  bne          ra, a6, 281f
                  srliw        t0, s6, 15
                  sll          a1, a1, a2
                  mulw         s2, t2, s5
                  add          a1, s8, a5
                  mulhu        gp, a1, s4
                  divw         zero, s8, a5
                  ori          a4, t1, -1585
281:              sltiu        gp, s3, -1739
                  sraw         s5, a5, t5
                  sra          tp, zero, sp
                  andi         a4, s8, -810
                  srli         tp, a3, 31
                  srlw         t3, s3, gp
                  bgeu         t5, a3, 290f
                  andi         s4, a6, -1258
                  divuw        a3, s7, t0
290:              sltiu        a4, s5, -511
                  mulw         t3, t3, t5
                  or           t3, t0, s6
                  srli         s5, a2, 54
                  xor          a4, t5, t3
                  slliw        a6, a3, 29
                  slliw        s9, s11, 15
                  bltu         t2, s3, 298f
298:              remu         s6, s1, s5
                  divw         a7, tp, sp
                  sraiw        a1, a0, 5
                  mulh         a5, t3, s3
                  slli         sp, tp, 6
                  bgeu         a1, s1, 306f
                  remu         a0, gp, tp
                  beq          s2, t2, 310f
306:              sllw         t6, s9, s5
                  addiw        sp, s6, 181
                  slt          t6, s6, a7
                  add          s8, s5, t0
310:              sltiu        a3, s10, -228
                  addiw        s8, tp, 945
                  sllw         s5, t2, s11
                  ld           s8, 8(t1)
                  addi         t1, t1, 64
                  ori          a5, s7, -804
                  rem          gp, a3, s9
                  nop
801:              addi x27, x24, 0
801:              jalr x27, x27, 0
sub_1:            addi         t1, t1, -24
                  ori          sp, t5, -200
                  sd           s8, 8(t1)
                  div          ra, a2, a4
                  and          s1, gp, s9
                  srliw        s11, s1, 22
                  sltiu        a0, zero, 1129
                  mulhu        t6, t3, a7
                  xori         s1, t1, 196
                  rem          a3, tp, s4
                  andi         s8, s10, -113
sub_1_j3:         jal          s8, sub_3 #jump sub_1 -> sub_3
                  la           sp, region_1+1800 #start riscv_load_store_hazard_instr_stream_3
                  lb           s0, 3(sp)
                  sb           a3, 142(sp)
                  xori         a0, s6, -215
                  sltu         t3, a3, s3
                  mul          s10, t4, s1
                  lb           a0, -67(sp)
                  xori         s1, t5, 1108
                  lbu          s11, -67(sp)
                  lbu          s11, -67(sp)
                  lh           t5, 78(sp)
                  lbu          s8, 110(sp)
                  srl          t3, t4, a0
                  sh           gp, 110(sp)
                  lb           t3, 114(sp)
                  lh           t0, 114(sp)
                  sw           s6, -192(sp)
                  srl          s5, t0, a4
                  srlw         t5, tp, t6
                  lw           t0, -152(sp)
                  lbu          ra, -152(sp)
                  ld           gp, -152(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           a2, region_0+1810 #start riscv_load_store_hazard_instr_stream_5
                  sb           a4, -57(a2)
                  lb           zero, -57(a2)
                  lh           s2, -14(a2)
                  lw           s1, -14(a2)
                  lb           a7, -14(a2)
                  lbu          a1, -47(a2)
                  sb           t1, -59(a2)
                  lb           s8, -59(a2)
                  sh           s8, -56(a2)
                  lbu          s10, -56(a2)
                  lbu          t3, -50(a2)
                  sb           t6, 39(a2)
                  srai         s10, s10, 5
                  lb           s4, 39(a2)
                  lb           gp, -61(a2)
                  lbu          gp, -61(a2)
                  xor          tp, tp, s0
                  sb           s4, -61(a2)
                  sb           a6, -61(a2)
                  lbu          a3, -61(a2)
                  sb           zero, -61(a2)
                  sh           a0, 64(a2) #end riscv_load_store_hazard_instr_stream_5
                  la           a5, region_1+1271 #start load_store_instr_stream_3
                  la           a1, region_1+1739 #start load_store_instr_stream_1
                  lb           s8, 6(a1)
                  la           a4, region_1+1771 #start load_store_instr_stream_2
                  sb           a7, -13(a1)
                  lb           a7, -4(a5)
                  la           s5, region_1+1488 #start load_store_instr_stream_4
                  la           ra, region_1+287 #start load_store_instr_stream_0
                  sb           t1, -42(a5)
                  sw           zero, 44(s5)
                  sb           s6, 48(a5)
                  lbu          zero, -35(ra)
                  lb           t2, 48(ra)
                  lbu          t5, -200(a5)
                  lb           s7, -29(a5)
                  sb           gp, 43(ra)
                  lbu          a7, -14(s5)
                  sb           t1, -2(a1)
                  lhu          tp, 179(a5)
                  lb           t6, -4(ra)
                  lbu          s9, 10(a4)
                  lb           s8, 7(s5)
                  sb           s8, 232(a5)
                  lh           s6, -1(a1)
                  lb           s1, 51(ra)
                  sb           a2, -13(a4)
                  sb           s11, 58(ra)
                  lhu          tp, 7(a1)
                  sb           s3, 12(a1)
                  lb           s4, -26(s5)
                  sh           a7, 7(a4)
                  sb           s11, 28(ra)
                  lb           sp, -132(a5)
                  lb           a0, 25(s5)
                  lb           s6, -14(a4)
                  lbu          sp, 9(a1) #end load_store_instr_stream_1
                  sb           s11, 150(a5) #end load_store_instr_stream_3
                  lb           a7, -33(s5) #end load_store_instr_stream_4
                  sh           zero, -5(a4) #end load_store_instr_stream_2
                  lbu          s7, -52(ra) #end load_store_instr_stream_0
                  la           t0, region_0+813 #start riscv_load_store_rand_instr_stream_0
                  srli         s8, t0, 4
                  sw           s11, -81(t0)
                  sw           a1, -161(t0)
                  sb           s9, -60(t0)
                  sltiu        a5, s1, 1870
                  remw         t2, a0, s3
                  lb           s0, 220(t0)
                  lw           s1, -9(t0)
                  lbu          s7, -156(t0)
                  srai         s2, t1, 52
                  srliw        gp, t0, 30
                  sllw         t5, s5, t4
                  lbu          a2, 204(t0)
                  slli         sp, s11, 39
                  sb           t1, 223(t0)
                  mulhu        s10, t6, s0
                  or           s7, a4, a2
                  sltu         t5, t5, a2
                  div          t3, t4, s9
                  lbu          a0, 51(t0)
                  sh           t1, -93(t0)
                  or           s7, s5, a5
                  lh           ra, -195(t0)
                  remuw        a3, a3, gp
                  sw           t0, -141(t0)
                  sraiw        s11, t0, 26
                  sb           s1, -68(t0)
                  lb           t2, 206(t0)
                  slti         s5, s0, -1632
                  subw         s5, t5, t1
                  remu         a6, s10, a0
                  sb           s5, -103(t0)
                  sb           tp, 127(t0)
                  ori          s4, s2, -1530
                  mul          a0, t6, ra
                  divu         s5, s1, a2
                  auipc        ra, 742907
                  lb           s11, 241(t0)
                  sll          sp, t5, t4
                  sra          a7, a2, s8
                  sb           t5, 232(t0)
                  sb           a5, 245(t0)
                  auipc        s7, 242509
                  sb           s10, -172(t0)
                  lb           s4, 17(t0)
                  sb           s7, -138(t0) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_1+1420 #start riscv_load_store_hazard_instr_stream_6
                  lb           t2, -15(sp)
                  lh           a4, -6(sp)
                  sb           t5, -22(sp)
                  slliw        s1, s5, 15
                  srai         a1, t4, 5
                  sb           ra, 57(sp)
                  lbu          t3, -19(sp)
                  mulh         a7, tp, s10
                  lw           s4, 36(sp)
                  lbu          a1, 36(sp)
                  divu         a5, t2, t6
                  lb           t2, -37(sp)
                  sraiw        ra, sp, 29
                  lhu          s6, 22(sp)
                  sb           s11, -42(sp)
                  lb           a6, -42(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           t5, region_0+1166 #start riscv_load_store_hazard_instr_stream_0
                  lhu          a3, 30(t5)
                  sw           t1, 30(t5)
                  sh           a6, 30(t5)
                  sltu         ra, s6, s4
                  lbu          s9, 30(t5)
                  lbu          a6, -127(t5)
                  lbu          s2, -127(t5)
                  lb           s0, -127(t5)
                  lb           s2, -191(t5)
                  lbu          zero, -191(t5)
                  lbu          a5, -191(t5)
                  sb           s6, -191(t5) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_1+1208 #start riscv_load_store_rand_instr_stream_1
                  xor          a3, s0, t1
                  lbu          gp, 315(sp)
                  rem          ra, a5, t6
                  sra          t0, s4, s7
                  lh           s0, 468(sp)
                  lbu          t2, 303(sp)
                  slt          a7, s4, s11
                  slliw        t3, a5, 23
                  addw         s2, t6, tp
                  addiw        t3, t6, 291
                  lbu          a6, 701(sp)
                  lbu          s2, -435(sp)
                  lb           s1, -980(sp)
                  lb           zero, -964(sp)
                  divw         s6, a5, s6
                  sb           s10, -697(sp)
                  srlw         a7, tp, s0
                  sub          s11, a4, t2
                  lhu          ra, 702(sp)
                  andi         s9, a3, 1806
                  sllw         a6, a6, t3
                  slt          gp, a6, ra
                  lb           s11, -1018(sp)
                  xor          s5, sp, s1
                  remw         s2, s8, s8
                  sb           s3, 425(sp)
                  lbu          gp, 334(sp)
                  or           a1, a3, s3
                  sb           t4, 349(sp)
                  add          s2, t4, a1
                  slti         gp, t0, 785
                  lb           gp, -846(sp)
                  lbu          t2, -829(sp)
                  lbu          ra, -224(sp)
                  slti         s10, a0, -1175
                  sb           a3, -1053(sp)
                  sltu         a4, zero, sp
                  lbu          s4, -749(sp)
                  and          a7, t5, s9
                  lb           t2, -83(sp)
                  sllw         s11, ra, s4
                  slli         s1, t3, 53
                  lui          s1, 611278
                  sb           a5, -1127(sp)
                  sltiu        t5, s5, -1701
                  nop
                  lb           zero, -950(sp)
                  srl          s2, t1, s6
                  sub          t3, a6, a0
                  lui          a5, 28917
                  lb           s4, -717(sp)
                  and          a0, s3, s3
                  sb           s7, -1155(sp) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+768 #start riscv_load_store_rand_instr_stream_2
                  div          a0, t1, s2
                  sb           t2, -2(sp)
                  lhu          s4, 30(sp)
                  lbu          t6, -45(sp)
                  sll          a4, ra, a6
                  lbu          tp, 35(sp)
                  sh           s11, -42(sp)
                  slt          s4, t2, t5
                  rem          t6, gp, a5
                  auipc        s9, 914546
                  remu         a3, s8, s5
                  lb           s4, 21(sp)
                  addiw        s4, s3, 279
                  lhu          a2, -38(sp)
                  sllw         t2, t1, t2
                  slliw        a7, t1, 10
                  lh           s10, -34(sp)
                  rem          a3, a3, a5
                  addiw        s6, s4, 1613
                  remw         t0, a5, s1
                  slli         tp, s0, 52
                  lui          s6, 371714
                  lb           zero, -58(sp)
                  remuw        s9, ra, gp
                  sraw         a3, s9, t2
                  lw           s11, -20(sp)
                  lui          gp, 203184
                  lbu          ra, -7(sp)
                  lbu          s2, 38(sp)
                  lbu          t6, -3(sp)
                  slli         s4, s0, 33
                  remw         a5, s7, s11
                  addiw        s10, t1, -473
                  lhu          s2, -12(sp)
                  andi         t3, a7, 1780
                  remu         s10, s11, t5
                  lh           s10, -4(sp)
                  lbu          a3, 49(sp)
                  lb           a0, 53(sp)
                  mulhsu       t0, t1, a3
                  lhu          s6, 28(sp)
                  sltiu        t0, sp, -1494
                  sraw         s4, s11, ra
                  mulhu        t6, t0, s4
                  lbu          s10, 61(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_1+1797 #start riscv_load_store_rand_instr_stream_6
                  lui          t3, 949282
                  mulh         t5, gp, a7
                  lb           s6, -222(sp)
                  sh           s2, -51(sp)
                  sraiw        s0, gp, 9
                  sraw         a2, gp, s10
                  srlw         s5, a1, s10
                  lui          gp, 924781
                  sh           t4, 197(sp)
                  subw         a3, s3, a1
                  lbu          t6, -190(sp)
                  xori         t2, tp, -388
                  mulh         s7, t0, a4
                  lb           t5, -190(sp)
                  lui          a1, 155876
                  lbu          ra, 152(sp)
                  sb           s4, -248(sp)
                  lb           s11, -82(sp)
                  addi         gp, gp, 70
                  lhu          gp, 109(sp)
                  lb           a5, -116(sp)
                  rem          ra, s6, s11
                  remu         t3, t5, zero
                  lh           t6, -39(sp)
                  or           gp, a1, s6
                  subw         s7, gp, t3
                  sh           s6, 25(sp)
                  slli         t3, a5, 46
                  sb           a1, -242(sp)
                  mulh         zero, gp, a4
                  remw         a7, s3, t2
                  sd           s0, 91(sp)
                  mul          s2, a3, s10
                  mul          ra, s9, s3
                  lb           t6, 109(sp)
                  lbu          zero, -25(sp)
                  sllw         ra, s8, s9
                  sltiu        t5, tp, -545
                  sb           t5, -118(sp) #end riscv_load_store_rand_instr_stream_6
                  la           tp, region_1+618 #start riscv_load_store_hazard_instr_stream_1
                  add          s8, a7, t6
                  lbu          s0, 211(tp)
                  sb           a4, -243(tp)
                  lh           s8, 142(tp)
                  lb           ra, -105(tp)
                  lh           sp, 146(tp)
                  lb           s2, 146(tp)
                  remu         t0, a6, a6
                  lb           s6, 146(tp)
                  slli         s10, a1, 3
                  lbu          s4, -169(tp)
                  sb           zero, -161(tp)
                  sh           a7, -6(tp)
                  lb           a7, -6(tp)
                  srlw         s4, a0, ra
                  lbu          s0, -6(tp)
                  sb           a4, 211(tp)
                  lwu          t2, 238(tp)
                  lbu          a5, 188(tp)
                  lbu          s0, -154(tp)
                  or           gp, a6, gp
                  lhu          s8, -154(tp)
                  lbu          s0, 199(tp)
                  sd           s7, -154(tp) #end riscv_load_store_hazard_instr_stream_1
                  la           s8, region_1+1327 #start load_store_instr_stream_2
                  la           a2, region_1+146 #start load_store_instr_stream_1
                  sb           t4, -7(a2)
                  la           a5, region_1+916 #start load_store_instr_stream_3
                  lb           s6, -7(a5)
                  lhu          a7, 30(a2)
                  la           a4, region_1+794 #start load_store_instr_stream_0
                  lbu          s1, -128(s8)
                  sb           t4, -157(a4)
                  lb           s6, 39(a2)
                  la           a0, region_1+1514 #start load_store_instr_stream_4
                  lbu          s1, -254(s8)
                  lb           t6, 53(a4)
                  sb           t6, -9(a0)
                  sb           s9, -12(s8)
                  sh           t5, 8(a5)
                  lbu          s6, 198(s8)
                  lbu          s5, -3(a5)
                  lbu          sp, 11(a2)
                  sb           s6, -22(a2)
                  sw           a7, -95(s8)
                  lbu          tp, 141(a4)
                  lbu          gp, -10(a5)
                  sh           a3, 60(a0)
                  sb           zero, -45(a2)
                  lb           ra, -113(s8)
                  lhu          tp, -20(a0)
                  lhu          t3, -4(a4)
                  sw           s4, 62(a2)
                  lw           tp, -7(s8)
                  sb           zero, -15(a5) #end load_store_instr_stream_3
                  lh           s1, 22(a0)
                  lb           ra, 9(a2) #end load_store_instr_stream_1
                  lb           t3, -55(a0) #end load_store_instr_stream_4
                  lh           a7, 200(a4)
                  sh           s3, 55(s8) #end load_store_instr_stream_2
                  sb           s1, -21(a4) #end load_store_instr_stream_0
                  la           a1, region_0+1512 #start riscv_load_store_rand_instr_stream_5
                  lb           s0, -902(a1)
                  lb           t0, -233(a1)
                  sh           s10, -884(a1)
                  lbu          s1, -1127(a1)
                  sb           s7, -878(a1)
                  lb           s11, -331(a1)
                  sb           a5, -233(a1)
                  sraw         a7, a5, s8
                  div          s0, tp, sp
                  sraw         s7, zero, a7
                  sh           s11, -222(a1)
                  remw         t3, s9, t4
                  lbu          s11, 49(a1)
                  lb           s0, 437(a1)
                  lb           a0, -810(a1)
                  lbu          a4, -528(a1)
                  sb           sp, 407(a1)
                  sra          zero, s3, a4
                  lui          tp, 675602
                  lhu          t0, 42(a1)
                  remu         s5, s0, s4
                  divuw        a2, s4, s7
                  sb           gp, 483(a1)
                  lb           tp, -963(a1)
                  addi         s6, t6, 545
                  lwu          a4, -1328(a1)
                  lbu          a5, -1311(a1)
                  div          s6, zero, s8
                  lbu          sp, -651(a1)
                  lb           t3, -391(a1)
                  sh           s3, -1458(a1)
                  srai         t5, a3, 0
                  lb           s6, -1366(a1)
                  srlw         s8, s10, a5
                  addi         t5, zero, 538
                  addiw        gp, t4, -823
                  div          t3, s2, s3
                  lbu          a7, -209(a1)
                  lbu          a0, -1114(a1)
                  sd           ra, -544(a1) #end riscv_load_store_rand_instr_stream_5
                  la           a3, region_0+1860 #start riscv_load_store_rand_instr_stream_3
                  and          s6, s5, s5
                  lhu          a6, -16(a3)
                  addw         t5, zero, a4
                  lhu          s6, -16(a3)
                  sra          s2, s8, s3
                  addiw        s6, t3, -847
                  srai         s4, s10, 28
                  lb           ra, -10(a3)
                  subw         t3, ra, s3
                  sra          a1, s5, t6
                  sb           s1, -16(a3)
                  sb           s10, 3(a3)
                  addiw        a7, s4, 83
                  lb           a1, 13(a3)
                  mulhu        t5, s3, a0
                  sltu         s8, a2, t0
                  lhu          a2, 2(a3)
                  remuw        a2, tp, gp
                  sb           s8, -2(a3)
                  lbu          tp, -6(a3)
                  sltiu        t5, tp, -1618
                  lbu          s10, 7(a3)
                  sb           s10, 5(a3)
                  sra          t3, s8, s8
                  xor          sp, s9, s9
                  sraiw        s0, s6, 6
                  slti         tp, a0, -1968
                  srai         t6, zero, 12
                  addi         s1, t0, -1176
                  sub          s9, t4, s2
                  sraw         s1, s5, t4
                  lw           s2, 8(a3)
                  lbu          t0, -7(a3) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_0+51 #start riscv_load_store_hazard_instr_stream_4
                  remu         s8, zero, s1
                  andi         a6, s11, -393
                  lh           s11, 39(sp)
                  sb           s1, 52(sp)
                  lb           s1, 52(sp)
                  sw           t3, -23(sp)
                  lbu          a0, 6(sp)
                  sb           s11, 52(sp)
                  lbu          s10, -26(sp)
                  sb           s0, 2(sp)
                  lbu          a5, 10(sp)
                  ori          a2, s3, -1401
                  sb           s5, 10(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           ra, region_1+783 #start riscv_load_store_hazard_instr_stream_2
                  lbu          a0, 0(ra)
                  lh           sp, -13(ra)
                  sb           s8, 15(ra)
                  lhu          a3, 15(ra)
                  sb           ra, 2(ra)
                  lb           s0, 2(ra)
                  remuw        t6, a4, a2
                  lh           a2, -13(ra)
                  sub          t3, s3, s11
                  sb           s8, -16(ra)
                  lbu          s5, -12(ra)
                  lbu          s5, -12(ra)
                  lbu          s11, -12(ra)
                  slli         t5, a7, 27
                  lb           t0, -12(ra)
                  sb           t1, -12(ra)
                  or           s4, zero, tp
                  lw           s0, -3(ra)
                  lw           a1, -3(ra)
                  lh           s6, 11(ra)
                  lb           s8, 11(ra)
                  xori         s9, s2, -1812
                  srliw        tp, gp, 10
                  mulw         t6, a7, s0
                  lb           a7, 8(ra)
                  lbu          t2, 12(ra) #end riscv_load_store_hazard_instr_stream_2
                  la           s6, region_1+1968 #start load_store_instr_stream_1
                  lb           s8, 9(s6)
                  la           s11, region_1+1073 #start load_store_instr_stream_0
                  la           s5, region_1+614 #start load_store_instr_stream_2
                  lw           t5, 11(s11)
                  lhu          sp, -2(s6)
                  sb           s5, -13(s5)
                  lb           sp, 8(s11)
                  lb           s0, -10(s5)
                  lb           ra, -42(s11)
                  lb           s8, -7(s5)
                  ld           t2, -14(s5)
                  lbu          ra, -4(s6)
                  lh           a7, -13(s11)
                  lbu          a3, 2(s6)
                  lb           ra, 1(s6)
                  sb           a4, -15(s5)
                  sb           s3, -42(s11)
                  lw           a5, 6(s5) #end load_store_instr_stream_2
                  lwu          tp, -16(s6)
                  sb           a6, -48(s11)
                  sb           s6, 5(s6)
                  lbu          a4, -25(s11)
                  lbu          s1, 7(s6)
                  lbu          a5, -26(s11)
                  lbu          tp, 9(s6) #end load_store_instr_stream_1
                  sh           a6, 11(s11) #end load_store_instr_stream_0
                  la           sp, region_1+38 #start riscv_load_store_rand_instr_stream_4
                  lh           a6, 8(sp)
                  sra          s10, sp, t3
                  lh           s5, 6(sp)
                  srl          s4, t6, gp
                  lui          s5, 62627
                  lhu          ra, 10(sp)
                  lb           s11, -10(sp)
                  lb           s11, -10(sp)
                  lbu          a2, -7(sp)
                  addw         gp, s4, t0
                  sb           s1, -10(sp)
                  lbu          s6, 1(sp)
                  lbu          s0, 16(sp)
                  lb           s2, -5(sp)
                  lhu          a7, 4(sp)
                  sllw         s10, zero, s6
                  lbu          a4, -1(sp)
                  sb           s5, -5(sp)
                  sb           s7, 5(sp)
                  sb           t1, -7(sp)
                  lb           s2, 16(sp)
                  lb           s9, 1(sp)
                  sh           t3, -12(sp)
                  lh           a2, -2(sp)
                  sb           sp, 5(sp)
                  lbu          a4, 14(sp)
                  sb           sp, 5(sp)
                  lw           tp, -2(sp)
                  lb           a2, 8(sp)
                  remu         a7, s11, s2
                  lb           t3, 13(sp)
                  auipc        a6, 363353
                  remw         zero, t3, t0
                  sraiw        s10, t3, 28
                  lh           s8, 16(sp)
                  sb           a6, 14(sp)
                  mulhu        a1, t1, tp
                  sra          t3, a7, s10
                  lwu          t6, 10(sp)
                  addw         a6, a5, t4
                  mulh         zero, t1, sp
                  lh           tp, 8(sp) #end riscv_load_store_rand_instr_stream_4
                  bne          s7, t5, 4f
                  slliw        ra, s2, 25
                  nop
                  divu         a7, a4, s7
4:                bgeu         s6, s10, 19f
                  ori          s9, t3, -248
                  addw         t3, a5, s7
                  slli         s7, a7, 24
                  rem          a5, s4, a0
                  divu         s1, a4, a4
                  div          s11, t1, gp
                  sub          s4, s2, s8
                  slli         t6, gp, 19
                  addiw        a7, a6, -1700
                  rem          a5, s7, a0
                  mulhu        s9, gp, s10
                  add          s5, t3, s10
                  bltu         a3, a7, 23f
                  rem          a6, a4, t2
19:               srliw        ra, zero, 5
                  remw         s0, a6, t2
                  subw         s2, a1, s1
                  sraiw        s8, a0, 2
23:               remuw        zero, a7, a5
                  subw         s5, s3, t2
                  remuw        a0, s4, tp
                  mul          t3, s4, t4
                  bgeu         a2, t4, 41f
                  mul          s2, s10, s3
                  addw         zero, t1, a1
                  beq          s10, a6, 34f
                  andi         a6, s7, 1000
                  mulhu        s4, ra, s11
                  mulhsu       t3, a6, a3
34:               remu         s4, a6, t0
                  srli         a2, s8, 37
                  divu         a7, t3, a4
                  ori          gp, a2, -407
                  srl          a3, s1, a6
                  sra          s2, s3, t6
                  mulhsu       a2, t5, t6
41:               xori         a6, a2, -46
                  divw         a0, a2, s0
                  sraw         a6, t0, t4
                  remw         zero, s3, t4
                  bge          s11, s7, 64f
                  beq          ra, a7, 65f
                  srai         t0, t3, 2
                  srl          t3, a7, t0
                  srli         s5, tp, 36
                  auipc        s7, 1028866
                  sub          zero, a3, a1
                  rem          s4, t4, s3
                  bne          t6, s3, 70f
                  srli         a7, t2, 29
                  sra          t5, t1, t5
                  divu         s0, a6, s8
                  mulw         a6, a5, t2
                  mulhsu       ra, s11, s2
                  srlw         s9, a1, t1
                  divw         sp, t5, t1
                  remu         t2, t4, a6
                  divuw        a6, s10, s9
                  andi         t2, s11, 1183
64:               xori         a7, a7, -1731
65:               auipc        s9, 488748
                  addiw        a6, s6, 1402
                  ori          ra, a7, -945
                  srliw        s2, s8, 22
                  remu         s2, s11, t0
70:               ori          t5, s9, -717
                  divu         s7, s5, s9
                  bge          a1, s8, 82f
                  mulw         a2, t1, s9
                  rem          s0, tp, t3
                  remuw        s10, gp, zero
                  bne          t2, t1, 89f
                  srliw        zero, s0, 17
                  slti         s8, ra, 112
                  blt          s10, s10, 89f
                  addiw        a2, s6, 639
                  remuw        zero, t1, t1
82:               nop
                  divu         s0, a6, s5
                  add          t0, a0, zero
                  sllw         s7, s3, t5
                  divu         a3, t6, s11
                  sraw         tp, s0, s7
                  mulw         a7, s10, a5
89:               xor          gp, s8, zero
                  andi         a0, s2, -1969
                  srai         a2, t6, 15
                  or           s9, s4, t5
                  addw         t6, a6, t2
                  slliw        zero, tp, 20
                  sllw         a3, a2, zero
                  bne          t0, t0, 110f
                  xori         a1, a1, 316
                  addi         tp, s8, 1117
                  divw         s10, s11, s7
                  and          a0, a4, s7
                  beq          a5, s3, 104f
                  remu         zero, a6, t4
                  andi         s5, s8, 1493
104:              addi         t6, s0, -1488
                  ori          s4, s5, 1554
                  xori         t6, gp, -1223
                  srl          a6, zero, t1
                  bltu         gp, t4, sub_1_j4 #branch to jump instr
                  slti         s9, s6, 446
                  remw         a4, t1, a6
                  sra          tp, zero, a3
                  sraw         t6, s10, s0
                  auipc        t6, 746150
sub_1_j4:         jal          s8, sub_2 #jump sub_1 -> sub_2
                  and          s10, s3, s6
                  bgeu         s8, sp, 125f
                  addw         s5, s8, s5
110:              divuw        s6, s11, s11
                  divuw        s0, s9, s9
                  add          t3, a2, s10
                  mulw         a7, ra, t6
                  blt          s4, s11, 134f
                  sraiw        s8, sp, 18
                  bne          a6, a5, 119f
                  mulhsu       sp, zero, t3
                  slt          a5, s6, t0
119:              xor          s1, s5, ra
                  mulhu        s6, s9, t5
                  nop
                  slt          t6, a3, a3
                  addi         t6, a6, 659
                  bge          t1, t2, 126f
125:              sltiu        s10, s0, 204
126:              mulh         t5, s6, gp
                  sll          s8, s4, a2
                  bge          s4, ra, 132f
                  sltiu        a2, t1, -1267
                  lui          t6, 796140
                  sub          a4, s2, a7
132:              addi         s2, sp, 262
                  bge          s2, s10, 134f
134:              blt          t3, a6, 137f
                  div          t0, t0, t4
                  divw         t2, a4, s0
137:              sub          s6, s2, s2
                  srlw         a5, s0, t2
                  sraiw        a6, s6, 0
                  lui          a3, 842448
                  bgeu         s6, a2, 161f
                  slliw        s6, s2, 11
                  mulh         a4, s9, a1
                  ori          a1, t6, -894
                  auipc        sp, 153297
                  bge          s3, sp, 155f
                  mulhsu       ra, a6, tp
                  sraw         t5, gp, s5
                  remw         a7, zero, s0
                  sraw         s4, a1, ra
                  srliw        s0, a0, 1
                  and          s1, s6, zero
                  sltiu        a1, t1, 451
                  bge          a0, s2, 155f
155:              xori         s11, a1, -1366
                  bge          s11, t0, 166f
                  nop
                  lui          s7, 816938
                  addw         s6, a2, t1
                  or           t2, a6, a4
161:              sltiu        a7, s8, -1741
                  remw         t0, s1, s3
                  remu         s6, t2, tp
                  srai         a4, a6, 54
                  sraw         ra, a2, s5
166:              slliw        a7, a1, 8
                  slti         t3, a2, -712
                  nop
                  srliw        s0, gp, 19
                  slti         gp, a4, -1075
                  sra          zero, s5, tp
                  ori          tp, a4, -822
                  subw         s2, s6, s1
                  rem          a5, s10, a2
                  slti         s6, t3, 1450
                  sra          sp, t5, s3
                  lui          s0, 467777
                  and          a1, s11, s4
                  sra          s8, s4, a0
                  subw         a5, a7, s6
                  sub          a2, t1, sp
                  remu         gp, tp, t1
                  sllw         a5, s9, t4
                  sll          a3, a5, s3
                  srliw        ra, t6, 28
                  sraw         t5, t1, zero
                  lui          t0, 845225
                  addiw        s1, s5, 1238
                  xori         s0, t1, -1007
                  ori          a1, s6, 996
                  sraiw        gp, t2, 0
                  srl          s0, t5, s9
                  auipc        a4, 235748
                  srli         sp, a3, 50
                  lui          t5, 369403
                  or           zero, a4, a1
                  ori          s4, t4, 21
                  nop
                  divu         a1, s2, tp
                  srli         a0, t0, 16
                  sub          sp, s6, a4
                  mulhu        t3, sp, s2
                  add          s8, s5, s0
                  sltiu        a0, a1, -540
                  mulh         s2, a4, t3
                  slti         s0, t0, -1543
                  bgeu         gp, a2, 224f
                  remu         a3, a0, t5
                  mulhsu       s8, t6, s8
                  slli         s5, t3, 48
                  and          s2, a5, a4
                  bge          t6, t4, 231f
                  mulw         t6, s11, s3
                  divu         s1, t1, ra
                  sub          a2, s9, a7
                  bne          s3, a5, 234f
                  divu         t6, s10, s10
                  lui          sp, 550186
                  divuw        tp, t3, tp
                  divuw        a4, t6, a4
                  bne          s1, s9, 224f
                  srl          s4, t6, s8
                  xor          t3, a4, a7
224:              sraw         s10, a7, a6
                  remw         a5, t0, s1
                  sra          s8, s11, a6
                  lui          a0, 3779
                  slt          a1, s6, s9
                  and          s0, t2, sp
                  mul          t2, s7, s6
231:              mulw         a2, a5, sp
                  sraw         s7, t1, s2
                  bltu         s0, s2, 253f
234:              srai         a2, t4, 60
                  auipc        a4, 453703
                  rem          t6, tp, t5
                  subw         a3, a1, s4
                  andi         a5, a2, -834
                  sraiw        s0, sp, 22
                  subw         s1, a1, t2
                  bgeu         a0, s9, 246f
                  addw         a2, a4, ra
                  sra          s8, s10, s3
                  rem          t2, a3, ra
                  bge          s4, a7, 249f
246:              bge          t4, sp, 265f
                  srliw        s7, s3, 3
                  srai         s1, s3, 44
249:              sltiu        s0, s1, -410
                  remu         gp, a6, s4
                  mulhu        s10, t4, a1
                  remw         t6, a7, s7
253:              sub          a0, tp, a1
                  div          s4, s6, t5
                  ori          s1, t3, 1037
                  srl          a2, t4, a2
                  srai         ra, s4, 3
                  slliw        tp, tp, 31
                  mulhu        a2, tp, t4
                  divuw        s8, s3, s8
                  ori          s1, a1, -247
                  remuw        sp, a6, a6
                  sraw         s1, t0, s2
                  and          s0, s6, s9
265:              bne          a0, s4, 284f
                  slti         a2, s8, 1872
                  bltu         s11, s4, 276f
                  srai         ra, s11, 29
                  srlw         s11, s10, t3
                  blt          s10, s5, 289f
                  beq          t2, t5, 273f
                  sraiw        a6, s11, 10
273:              srl          a0, zero, s5
                  add          s4, a1, s2
                  bgeu         s10, sp, 276f
276:              slt          a6, s9, ra
                  la           t2, sub_3
                  auipc        s10, 508983
                  srlw         s4, s3, t2
                  slli         s9, s3, 42
                  divuw        gp, ra, a0
                  addi         t2, t2, -348
                  mulw         t5, t4, a7
                  blt          s0, s3, sub_1_j5 #branch to jump instr
                  remuw        s0, gp, s9
                  mulhsu       sp, a4, a3
sub_1_j5:         jalr         s8, t2, 349 #jump sub_1 -> sub_3
                  srl          s0, a2, t2
                  rem          a0, zero, s7
                  slli         zero, s6, 0
                  andi         s4, s11, 938
                  add          s4, gp, s9
                  xori         t5, zero, 586
                  xori         t5, s5, -1724
284:              mul          a2, t5, t4
                  slliw        s0, s4, 20
                  bne          t1, s7, 296f
                  srai         s5, t4, 17
                  remu         zero, a1, s3
289:              andi         a2, ra, -1657
                  andi         t5, a0, -628
                  sltiu        t6, t3, 981
                  slli         s2, s5, 61
                  sraiw        sp, a4, 1
                  srlw         a2, t1, a2
                  subw         a0, a4, s3
296:              slliw        s0, s8, 14
                  sltiu        zero, s0, -1397
                  auipc        sp, 51296
                  sra          t0, s9, t2
                  slli         a6, s0, 25
                  remuw        s11, t6, zero
                  subw         t3, t2, s2
                  mul          s0, t5, t1
                  sraw         s6, t6, t1
                  srai         a0, a1, 45
                  srliw        sp, s2, 22
                  rem          t6, s0, s9
                  remuw        s7, zero, zero
                  sub          s11, a7, s11
                  divuw        s11, s7, tp
                  sraiw        tp, a7, 29
                  bge          s2, tp, 322f
                  rem          s11, s6, t4
                  remu         gp, sp, gp
                  mulw         t3, a1, s1
                  blt          gp, s0, 333f
                  div          sp, t2, t1
                  sltiu        t5, a7, 1816
                  remu         s10, s5, sp
                  sraw         t2, tp, s10
                  divuw        tp, gp, s4
322:              and          t0, gp, a6
                  subw         s0, s11, a1
                  mulh         t0, s0, s0
                  addw         s8, a1, gp
                  subw         a6, a0, s3
                  or           s4, s6, tp
                  blt          t1, s9, 348f
                  bgeu         a3, s10, 333f
                  sltu         s10, s7, a7
                  mulw         s2, s8, t4
                  remu         sp, s1, sp
333:              and          s5, t4, s6
                  sraw         a4, t2, sp
                  addi         t3, a7, -1
                  divuw        s6, t5, s7
                  and          a3, a1, t3
                  divw         s2, a0, a7
                  bge          s5, gp, 359f
                  xori         t0, a7, -646
                  bgeu         a7, s8, 346f
                  bltu         a2, s4, 345f
                  sllw         t6, a3, ra
                  srli         a3, s6, 2
345:              srai         t5, s6, 40
346:              lui          s11, 943683
                  sltu         t0, s9, s8
348:              xori         t2, ra, 1802
                  srli         a2, sp, 44
                  andi         s1, a5, -374
                  mulhsu       a7, a2, t0
                  nop
                  sraiw        a5, s11, 6
                  addiw        s9, t3, 690
                  divuw        t6, a5, s6
                  addiw        a2, a4, 1506
                  slliw        t2, t2, 6
                  addw         t6, s5, s0
359:              srl          s11, tp, s11
                  sraw         tp, s1, s7
                  andi         s1, s8, 1160
                  beq          t3, t1, 375f
                  or           s6, t4, s0
                  slliw        a6, a1, 4
                  nop
                  slliw        a1, a3, 23
                  divuw        tp, a4, t1
                  slli         t0, gp, 63
                  remu         s5, s6, s10
                  auipc        tp, 484890
                  slt          s10, s0, s8
                  xori         s1, t4, -1428
                  addi         gp, t3, -434
                  addiw        sp, ra, 1494
375:              addw         t2, s3, tp
                  slli         t5, s6, 10
                  sra          s1, a0, t1
                  mulhu        s11, s9, s1
                  slliw        t5, s8, 16
                  srlw         a7, t4, t3
                  sub          zero, a3, s0
                  ld           s8, 8(t1)
                  or           s7, zero, t3
                  addi         t1, t1, 24
                  auipc        t0, 422198
                  srliw        t5, s0, 23
968:              addi x28, x24, 1
968:              jalr x28, x28, 0
sub_2:            addw         s1, ra, s0
                  div          s10, s5, a4
                  xori         s2, a3, 462
                  divu         tp, s2, s10
                  addi         t1, t1, -80
                  sltu         tp, s0, t3
                  sd           s8, 8(t1)
                  srli         a5, s0, 30
                  slliw        a6, t3, 14
                  divw         tp, a4, s11
                  add          gp, s3, a4
                  la           ra, region_0+1165 #start load_store_instr_stream_3
                  la           s7, region_0+1738 #start load_store_instr_stream_2
                  lhu          s0, 10(s7)
                  lbu          t6, 9(s7)
                  lb           s9, 376(ra)
                  la           s2, region_0+1579 #start load_store_instr_stream_0
                  lb           s6, 206(ra)
                  lb           s1, 13(s7)
                  sb           t1, 5(s7)
                  lb           a4, 564(ra)
                  la           a6, region_0+1634 #start load_store_instr_stream_1
                  lb           a4, -250(a6)
                  sb           a1, 469(ra)
                  lbu          t3, 20(s2)
                  sb           a5, -212(s2)
                  sw           zero, 50(a6)
                  lb           s10, -696(ra)
                  lhu          a5, 2(s7)
                  sb           t5, 134(s2)
                  sb           a3, -796(ra)
                  sb           gp, 48(s2)
                  lh           s0, 242(a6)
                  lb           a2, 93(s2)
                  lb           t5, 13(s7)
                  lbu          s4, -44(a6)
                  lhu          t6, -317(ra)
                  lbu          s4, -19(s2)
                  lb           t3, -3(s7) #end load_store_instr_stream_2
                  lhu          s9, -15(ra)
                  sd           t0, -925(ra)
                  sb           s1, -84(a6) #end load_store_instr_stream_1
                  lb           t3, -1067(ra) #end load_store_instr_stream_3
                  sb           t2, 247(s2) #end load_store_instr_stream_0
                  la           sp, region_1+838 #start riscv_load_store_hazard_instr_stream_1
                  sh           tp, -6(sp)
                  lwu          s8, -6(sp)
                  add          s7, t1, a6
                  lbu          s1, -5(sp)
                  lb           s2, 3(sp)
                  sll          a1, s8, a4
                  sh           s5, -4(sp)
                  lh           s2, -4(sp)
                  lb           a1, -4(sp)
                  lbu          t5, -7(sp)
                  sb           a5, 5(sp)
                  mulhsu       a2, s0, s1
                  lbu          zero, 12(sp)
                  sb           ra, 0(sp)
                  ori          s0, s9, -1568
                  lb           s2, 0(sp)
                  lb           s0, 3(sp)
                  lb           s9, -15(sp)
                  sltiu        gp, sp, -184
                  divuw        s11, s5, a4
                  lb           s11, 8(sp)
                  lb           tp, 13(sp)
                  sd           s9, 2(sp)
                  lwu          s7, 2(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+1066 #start riscv_load_store_hazard_instr_stream_3
                  lhu          gp, 44(sp)
                  nop
                  divu         a2, a4, a2
                  lh           a5, 44(sp)
                  addiw        s1, a4, -681
                  lb           zero, 44(sp)
                  sb           t3, 44(sp)
                  lh           s0, 44(sp)
                  sb           a0, 44(sp)
                  sb           s2, 44(sp)
                  lhu          s0, 44(sp)
                  lhu          s8, 44(sp)
                  sb           s5, 44(sp)
                  lbu          zero, 44(sp)
                  sb           s0, 44(sp)
                  sh           zero, 44(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           sp, region_1+931 #start riscv_load_store_rand_instr_stream_2
                  srlw         zero, a3, a3
                  divuw        zero, t4, a2
                  sltiu        ra, s1, -2021
                  subw         s11, t4, s3
                  lb           s2, -612(sp)
                  sltiu        s2, s2, 16
                  lb           s2, 804(sp)
                  lb           a1, 98(sp)
                  srli         t3, a2, 28
                  lbu          ra, -880(sp)
                  remu         s0, tp, zero
                  sltiu        a4, s8, -1680
                  divu         a1, a2, t1
                  mulw         a7, s3, a2
                  sb           s8, 494(sp)
                  lbu          gp, 152(sp)
                  lbu          a1, 976(sp)
                  srliw        s11, gp, 22
                  lhu          a5, -923(sp)
                  sb           a7, 934(sp)
                  lh           s7, -315(sp)
                  sh           a7, 517(sp)
                  sb           s4, -830(sp)
                  lb           s0, 1066(sp)
                  sraw         ra, s10, s0
                  lb           a5, 510(sp)
                  addi         a1, a6, -1382
                  sb           t6, 462(sp)
                  lbu          t3, -856(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+293 #start riscv_load_store_rand_instr_stream_0
                  sltiu        t6, t5, 1626
                  lhu          a0, 325(sp)
                  addw         s0, s0, s11
                  mulh         a4, s8, s8
                  sb           ra, 1522(sp)
                  lbu          s10, 1025(sp)
                  auipc        s9, 32206
                  and          a6, s1, t1
                  sb           s0, 1178(sp)
                  remu         t0, t6, a7
                  sraiw        t0, t1, 29
                  lbu          s9, -264(sp)
                  ori          a1, a0, 1909
                  add          zero, tp, gp
                  sb           a6, -258(sp)
                  divuw        a5, s3, t0
                  sb           gp, 351(sp)
                  lh           s5, 1285(sp)
                  sll          gp, t3, s0
                  sllw         s4, a4, s5
                  divu         zero, s10, t1
                  lb           a5, 917(sp)
                  sllw         a0, a4, a6
                  lui          a2, 1714
                  lb           s5, 324(sp)
                  slliw        s10, t1, 7
                  lui          s1, 94380
                  lbu          s8, 1418(sp)
                  lbu          a6, 145(sp)
                  lb           t2, -144(sp)
                  lb           a4, -20(sp)
                  lbu          gp, 524(sp)
                  lbu          t3, 737(sp)
                  lbu          a2, 1083(sp)
                  lbu          s7, 1700(sp)
                  mulhsu       t2, a3, s10
                  lui          s1, 691075
                  lbu          s7, 1136(sp)
                  sb           a4, 1416(sp)
                  lh           s7, -259(sp)
                  sb           s1, 696(sp)
                  lw           tp, -33(sp)
                  lbu          a7, 784(sp)
                  sb           s8, 901(sp)
                  lbu          t3, 118(sp)
                  nop
                  xor          a3, s1, t3
                  mulhu        a4, s1, a1
                  addi         ra, s10, -1974
                  sw           gp, 1231(sp)
                  lb           tp, 702(sp)
                  lbu          s5, 521(sp) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_1+1417 #start riscv_load_store_hazard_instr_stream_2
                  srliw        t6, a3, 20
                  lbu          s2, -4(sp)
                  lb           a5, 13(sp)
                  sb           t4, 13(sp)
                  lhu          s0, 13(sp)
                  divu         a1, gp, sp
                  lh           a4, 13(sp)
                  lhu          zero, 13(sp)
                  rem          a1, a2, sp
                  sb           s11, 13(sp)
                  sb           t0, 12(sp)
                  lb           a7, 12(sp)
                  sb           s6, 12(sp)
                  sb           s5, 12(sp)
                  lbu          a0, -4(sp)
                  lbu          a0, -4(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_1+1312 #start riscv_load_store_hazard_instr_stream_0
                  lb           tp, -10(sp)
                  lhu          a4, -10(sp)
                  mulhsu       s8, t5, s3
                  sh           t2, -10(sp)
                  sh           s3, -10(sp)
                  subw         s10, a3, sp
                  sh           s2, -16(sp)
                  lhu          tp, -16(sp)
                  lwu          a2, -16(sp)
                  lhu          s2, -16(sp)
                  sltu         s11, s5, s1
                  lbu          gp, -11(sp)
                  sra          a6, a3, s10
                  lb           s10, -15(sp)
                  lb           s10, -15(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           s10, region_1+1725 #start load_store_instr_stream_4
                  la           s2, region_1+1330 #start load_store_instr_stream_2
                  lbu          s7, 8(s10)
                  la           a7, region_1+1037 #start load_store_instr_stream_3
                  la           t2, region_1+897 #start load_store_instr_stream_1
                  lhu          t5, 6(s2)
                  sb           s1, -5(t2)
                  lbu          s4, -3(s2)
                  lbu          a1, -8(a7)
                  lb           s8, 15(s10)
                  sb           t0, -16(a7)
                  lbu          t3, 4(s10)
                  lb           s0, 6(s10)
                  lbu          s4, 781(t2)
                  sb           a0, -10(a7)
                  la           t6, region_1+1131 #start load_store_instr_stream_0
                  lbu          a0, 14(a7)
                  sb           s1, -7(a7)
                  lbu          t5, -4(s2)
                  lb           a6, 19(t6)
                  sb           s10, 12(s2)
                  sh           t5, 373(t2)
                  lbu          s7, -7(s10)
                  sw           t4, 1(t6)
                  lbu          a2, 8(a7)
                  lbu          s4, -16(s2)
                  sb           s0, 912(t2)
                  lbu          s0, 232(t2)
                  lbu          a6, 2(s10)
                  sw           a3, 7(a7)
                  lbu          s7, -64(t6)
                  sb           t3, 3(s2)
                  lbu          a3, -3(s2)
                  lbu          s9, -8(a7)
                  lbu          s5, 522(t2)
                  lhu          s1, 41(t6)
                  lhu          s9, -1(a7)
                  lbu          s6, -1(s2)
                  lbu          a4, -850(t2)
                  lbu          s5, -867(t2)
                  lh           gp, 19(t6)
                  lbu          s6, 6(s10) #end load_store_instr_stream_4
                  lbu          a3, 13(s2) #end load_store_instr_stream_2
                  lbu          gp, 526(t2) #end load_store_instr_stream_1
                  lbu          tp, 10(a7) #end load_store_instr_stream_3
                  sb           s3, -53(t6) #end load_store_instr_stream_0
                  la           sp, region_0+1813 #start riscv_load_store_rand_instr_stream_1
                  lb           s1, -1528(sp)
                  sh           a1, -863(sp)
                  sd           t5, -613(sp)
                  ld           t0, -1013(sp)
                  mulw         s10, s9, s9
                  slli         t2, s0, 36
                  srlw         a4, t2, s3
                  sb           t6, -322(sp)
                  sb           s9, -461(sp)
                  lb           t3, -259(sp)
                  lh           s10, -1407(sp)
                  srli         s2, s1, 23
                  lbu          s0, -1636(sp)
                  mulhsu       a3, s2, s8
                  sraw         s10, s6, sp
                  ori          s9, a7, 629
                  remw         s10, s8, s11
                  sraw         a6, s3, s2
                  mulhsu       s5, a3, t0
                  srlw         s1, a4, t0
                  ori          a2, s2, 484
                  slt          s10, s5, t1
                  ld           a4, -1149(sp)
                  lbu          tp, -128(sp)
                  slti         s11, s7, -240
                  lbu          s7, -888(sp)
                  divuw        a6, s7, s6
                  sw           ra, -1629(sp)
                  slti         a5, ra, -1042
                  srlw         a0, sp, s10
                  remuw        a7, s4, s7
                  lb           s0, 62(sp)
                  sub          zero, gp, tp
                  sra          s7, s5, t0
                  sb           a5, -1072(sp)
                  lbu          a0, -210(sp)
                  or           t2, zero, t3
                  lhu          t5, -1321(sp)
                  sh           a6, -1675(sp)
                  sd           s5, -1317(sp)
                  addi         gp, s7, -945
                  lb           s1, -569(sp) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+1085 #start riscv_load_store_rand_instr_stream_3
                  sh           s3, 23(sp)
                  sh           t1, 197(sp)
                  remu         t3, a4, a5
                  sb           gp, -140(sp)
                  sraw         a1, t2, s1
                  sb           t5, -175(sp)
                  mulh         s9, t6, s2
                  rem          gp, zero, t0
                  div          a4, s8, t0
                  divu         a7, s2, s3
                  addi         t6, a7, -546
                  auipc        a7, 826847
                  nop
                  add          a3, gp, s4
                  sb           a5, -136(sp)
                  srai         zero, t2, 31
                  sraiw        ra, a4, 23
                  sb           a7, 210(sp)
                  sra          s9, a0, s10
                  mulhu        a6, t6, s2
                  remw         a2, s7, t4
                  lb           t0, -198(sp)
                  remw         a0, t3, s1
                  sb           s4, -32(sp)
                  auipc        tp, 397312
                  sb           a7, 254(sp)
                  sra          a0, s11, a0
                  mulhsu       t5, a6, s8
                  sllw         ra, gp, t6
                  sltu         t6, s2, a1
                  lb           a2, 32(sp)
                  divuw        t6, a0, ra
                  or           s4, s0, t0
                  slliw        a0, t0, 5
                  sltiu        a0, a3, -1131
                  mulh         ra, zero, a7
                  mulhsu       a3, t5, t5
                  lb           s6, -139(sp)
                  lw           s8, -221(sp)
                  lb           s5, 206(sp) #end riscv_load_store_rand_instr_stream_3
                  srl          s1, s6, a2
                  sraiw        a0, s8, 24
                  slti         s10, gp, -1054
                  mulhu        a5, t0, s8
                  srliw        tp, a3, 21
                  ori          a7, s10, 598
                  slliw        t6, s4, 14
                  addi         gp, sp, -642
                  beq          s5, zero, 9f
9:                andi         s6, s8, 1146
                  slti         s9, s3, -1330
                  bne          s10, t0, 14f
                  sllw         t5, s1, s6
                  rem          s0, s8, s6
14:               divw         s0, a5, gp
                  slt          a6, a5, s7
                  or           a3, s8, a5
                  srliw        a6, a1, 25
                  or           s2, a5, gp
                  bltu         a4, s4, 31f
                  mul          s4, a4, s6
                  xor          gp, a0, t5
                  auipc        sp, 737214
                  or           s10, t0, s7
                  addw         t2, sp, a6
                  xor          t5, t3, t4
                  bge          s11, s2, 38f
                  nop
                  sll          s9, s8, ra
                  addi         t2, t1, 186
                  divuw        t2, zero, a6
31:               addw         gp, t2, s6
                  xor          s8, s2, a3
                  xor          a6, s11, s4
                  remuw        s7, t1, a7
                  mulw         a7, t4, a6
                  mulhu        t3, sp, s5
                  bne          s5, sp, 57f
38:               divuw        a3, t0, s4
                  lui          s5, 516985
                  bltu         a3, s5, 54f
                  nop
                  srliw        s1, a0, 14
                  slt          s0, s10, a7
                  divw         s7, a1, a7
                  andi         s10, a6, -1333
                  srl          a1, a6, ra
                  auipc        tp, 352629
                  xori         s9, a6, -1970
                  mulw         s10, sp, s9
                  mulhsu       s4, s7, s1
                  andi         a3, a0, 828
                  sllw         s4, t1, t6
                  rem          a2, a7, ra
54:               xor          s7, s5, s2
                  slliw        s11, s10, 6
                  sraw         sp, s7, a3
57:               slliw        s11, gp, 3
                  auipc        s11, 228767
                  nop
                  srlw         t5, gp, a1
                  srli         s7, s4, 58
                  andi         s6, t0, -552
                  subw         s8, s0, s7
                  srl          s6, s0, a7
                  auipc        t5, 267493
                  slt          t0, s1, s9
                  bne          s1, zero, 82f
                  srli         t5, t4, 0
                  xor          tp, s9, s4
                  divu         a1, a7, t4
                  bne          a3, t5, 91f
                  bge          s4, a5, 75f
                  nop
                  srl          t6, s5, a6
75:               add          a0, ra, s7
                  rem          s1, s8, s8
                  remw         sp, t0, a7
                  or           s7, s11, sp
                  div          t5, tp, sp
                  nop
                  mulhsu       s11, a3, a5
82:               divw         t3, s2, gp
                  srlw         a2, s0, a1
                  sltu         t2, s2, s1
                  bgeu         t2, sp, 105f
                  bge          t1, a0, 89f
                  addw         sp, s3, s10
                  blt          t6, gp, 98f
89:               bne          sp, a4, 108f
                  sltu         t5, t3, t2
91:               slt          s1, s8, t4
                  addiw        s10, a2, -1862
                  mulhu        t3, ra, a4
                  rem          s7, tp, t1
                  addw         s6, t5, s9
                  mulw         t3, a7, s3
                  addi         tp, a0, 566
98:               sub          s6, ra, a2
                  xor          s10, a1, ra
                  mul          s11, t3, tp
                  blt          s6, s1, 111f
                  bge          t6, a3, 110f
                  ori          a5, a3, -83
                  andi         s10, s1, 67
105:              sllw         s7, t3, s11
                  mul          a5, a5, s7
                  nop
108:              srlw         sp, s3, t0
                  srai         s9, s2, 37
110:              sllw         s10, s1, a7
111:              rem          s5, a1, s5
                  slli         a0, sp, 0
                  srliw        t3, s7, 30
                  sll          a5, gp, t3
                  mulw         tp, a3, s10
                  divw         zero, t3, s7
                  rem          t5, s6, a5
                  add          ra, s6, a0
                  divu         a6, t3, s10
                  divuw        t0, s6, s6
                  lui          s2, 531501
                  blt          s2, s8, 141f
                  sll          s7, s8, a1
                  slt          a6, s5, a5
                  xor          s4, s9, a5
                  xori         tp, s5, 96
                  lui          s11, 920334
                  xor          a4, t2, t2
                  addi         s11, s4, -1612
                  mulhsu       zero, t5, a1
                  divw         tp, s1, s0
                  sra          a1, zero, s7
                  srl          gp, a6, s3
                  nop
                  slliw        s4, s1, 15
                  srl          s5, ra, s0
                  srliw        s11, t1, 3
                  sltu         ra, s4, a0
                  slli         s9, s6, 57
                  slti         a3, a0, 389
141:              mulhu        s5, ra, s1
                  rem          t5, s10, a1
                  div          s0, ra, ra
                  lui          tp, 989138
                  blt          a7, zero, 155f
                  slliw        t6, s7, 19
                  add          a7, t0, s9
                  srai         s10, sp, 29
                  srl          s1, s10, s9
                  slt          s8, t5, a2
                  sub          t2, a2, t3
                  mulh         zero, s5, s10
                  mulw         zero, t2, ra
                  slt          t0, s10, s9
155:              srl          t2, s10, s8
                  slti         s6, a5, 1494
                  auipc        gp, 198428
                  addi         a2, s6, 87
                  bne          gp, a0, 166f
                  sllw         s5, s2, zero
                  xor          s9, t2, t6
                  bltu         sp, s1, 182f
                  srlw         a2, s3, s5
                  xori         s11, a3, -1049
                  slli         a6, s7, 46
166:              slti         a7, a6, -2018
                  subw         t2, s8, t5
                  sll          s8, s2, a2
                  divw         s11, s6, a1
                  addw         s7, s7, s7
                  nop
                  remw         s5, a1, s5
                  xori         a1, t5, 511
                  srli         t2, tp, 37
                  rem          a2, s4, s4
                  divu         t2, a0, t3
                  sll          a6, s1, s5
                  remw         zero, a6, a6
                  sll          s10, s10, a1
                  divu         a0, t1, s5
                  xori         a7, ra, 1509
182:              ori          t3, tp, -1050
                  srl          a7, a5, s9
                  sltu         ra, a0, t0
                  srlw         a5, s5, s10
                  sra          gp, s10, s6
                  lui          s11, 550510
                  srli         tp, s5, 12
                  remuw        s6, a5, s10
                  sub          a1, t1, t5
                  div          s8, s1, s3
                  divuw        t5, a7, a3
                  srlw         s1, a2, t2
                  srai         a0, s11, 27
                  xor          t2, a3, s4
                  sltiu        t2, ra, -120
                  addi         a7, a0, 131
                  sra          s10, gp, t5
                  addi         a2, sp, 659
                  srliw        t5, a1, 16
                  sltiu        tp, gp, 242
                  sll          a3, s7, a7
                  mulhsu       a0, s9, gp
                  ld           s8, 8(t1)
                  xori         s7, s7, -1003
                  addi         t1, t1, 80
                  sub          t0, s9, t4
                  div          s1, s3, a5
                  div          t5, s0, zero
                  or           a7, zero, s2
                  add          a2, a0, s6
                  nop
545:              addi x17, x24, 1
545:              jalr x17, x17, 0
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
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_2:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_3:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_4:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_5:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_6:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_7:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_8:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_9:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_10:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_11:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_12:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_13:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_14:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

mmode_intr_vector_15:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x19, test_done
                  jalr x0, x19, 0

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

mmode_exception_handler:
                  addi x29, x29, -4
                  sd  x6, (x29)
                  add x6, x29, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x29, x6, zero
                  csrr x17, 0x341 # MEPC
                  csrr x17, 0x342 # MCAUSE
                  li x28, 0x3 # BREAKPOINT
                  beq x17, x28, ebreak_handler
                  li x28, 0x8 # ECALL_UMODE
                  beq x17, x28, ecall_handler
                  li x28, 0x9 # ECALL_SMODE
                  beq x17, x28, ecall_handler
                  li x28, 0xb # ECALL_MMODE
                  beq x17, x28, ecall_handler
                  li x28, 0x1
                  beq x17, x28, instr_fault_handler
                  li x28, 0x5
                  beq x17, x28, load_fault_handler
                  li x28, 0x7
                  beq x17, x28, store_fault_handler
                  li x28, 0xc
                  beq x17, x28, pt_fault_handler
                  li x28, 0xd
                  beq x17, x28, pt_fault_handler
                  li x28, 0xf
                  beq x17, x28, pt_fault_handler
                  li x28, 0x2 # ILLEGAL_INSTRUCTION
                  beq x17, x28, illegal_instr_handler
                  csrr x28, 0x343 # MTVAL
                  1: la x19, test_done
                  jalr x1, x19, 0

ecall_handler:    
                  la x17, _start
                  sd x0, 0(x17)
                  sd x1, 8(x17)
                  sd x2, 16(x17)
                  sd x3, 24(x17)
                  sd x4, 32(x17)
                  sd x5, 40(x17)
                  sd x6, 48(x17)
                  sd x7, 56(x17)
                  sd x8, 64(x17)
                  sd x9, 72(x17)
                  sd x10, 80(x17)
                  sd x11, 88(x17)
                  sd x12, 96(x17)
                  sd x13, 104(x17)
                  sd x14, 112(x17)
                  sd x15, 120(x17)
                  sd x16, 128(x17)
                  sd x17, 136(x17)
                  sd x18, 144(x17)
                  sd x19, 152(x17)
                  sd x20, 160(x17)
                  sd x21, 168(x17)
                  sd x22, 176(x17)
                  sd x23, 184(x17)
                  sd x24, 192(x17)
                  sd x25, 200(x17)
                  sd x26, 208(x17)
                  sd x27, 216(x17)
                  sd x28, 224(x17)
                  sd x29, 232(x17)
                  sd x30, 240(x17)
                  sd x31, 248(x17)
                  la x19, write_tohost
                  jalr x0, x19, 0

instr_fault_handler:
                  add x6, x29, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x29, x6, zero
                  ld  x6, (x29)
                  addi x29, x29, 4
                  mret

load_fault_handler:
                  add x6, x29, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x29, x6, zero
                  ld  x6, (x29)
                  addi x29, x29, 4
                  mret

store_fault_handler:
                  add x6, x29, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x29, x6, zero
                  ld  x6, (x29)
                  addi x29, x29, 4
                  mret

ebreak_handler:   
                  csrr  x17, 0x341
                  addi  x17, x17, 4
                  csrw  0x341, x17
                  add x6, x29, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x29, x6, zero
                  ld  x6, (x29)
                  addi x29, x29, 4
                  mret

illegal_instr_handler:
                  csrr  x17, 0x341
                  addi  x17, x17, 4
                  csrw  0x341, x17
                  add x6, x29, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x29, x6, zero
                  ld  x6, (x29)
                  addi x29, x29, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x17, 0x300 # MSTATUS;
                  csrr  x17, 0x304 # MIE;
                  csrr  x17, 0x344 # MIP;
                  csrrc x17, 0x344, x17 # MIP;
                  add x6, x29, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x29, x6, zero
                  ld  x6, (x29)
                  addi x29, x29, 4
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
