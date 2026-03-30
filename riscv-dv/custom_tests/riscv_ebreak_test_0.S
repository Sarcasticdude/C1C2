.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x2, h0_start
jalr x0, x2, 0
h0_start:
                  li x29, 0x8000000000001100
                  csrw 0x301, x29
kernel_sp:        
                  la x11, kernel_stack_end

trap_vec_init:    
                  la x29, mtvec_handler
                  ori x29, x29, 0
                  csrw 0x305, x29 # MTVEC

mepc_setup:       
                  la x29, init
                  csrw 0x341, x29

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x29, 0x1800
                  csrw 0x300, x29 # MSTATUS
                  li x29, 0x0
                  csrw 0x304, x29 # MIE
                  mret
init:             
                  li x0, 0x1
                  li x1, 0xc28b0ce8
                  li x2, 0x75b425c6
                  li x3, 0xfa528a71
                  li x4, 0xff768329
                  li x5, 0x80000000
                  li x6, 0x80000000
                  li x7, 0x5ce24784
                  li x8, 0xf3929b70
                  li x9, 0xfac80918
                  li x10, 0x9
                  li x12, 0x8f1892e7
                  li x13, 0x80000000
                  li x14, 0xfd395774
                  li x15, 0x9
                  li x16, 0xf9c10f32
                  li x17, 0x0
                  li x19, 0xfd5234b2
                  li x20, 0x80000000
                  li x21, 0x27dfcaf
                  li x22, 0x80000000
                  li x23, 0x0
                  li x24, 0xeab357e
                  li x25, 0x1
                  li x26, 0x7
                  li x27, 0x80000000
                  li x28, 0x3
                  li x29, 0x80000000
                  li x30, 0x80000000
                  li x31, 0x80000000
                  la x18, user_stack_end
main:             sllw         s10, a7, s2
                  sub          tp, s10, s10
                  ori          t5, s1, 1242
                  xori         s7, a3, 1790
                  csrrwi       ra, 0x340, 20
                  divw         s9, tp, t5
                  nop
                  la           t1, sub_1
                  addi         t1, t1, -967
                  auipc        t5, 450071
                  csrrwi       s6, 0x340, 17
                  bge          a0, s9, main_j2 #branch to jump instr
                  csrrc        s5, 0x340, zero
main_j2:          jalr         t4, t1, 967 #jump main -> sub_1
main_1:           jal          t4, 2f
0:                jal          ra, 4f
1:                jal          t0, 10f
2:                jal          t1, 6f
3:                jal          ra, 0b
4:                jal          ra, 11f
5:                jal          a0, 7f
6:                jal          ra, 9f
7:                jal          ra, 1b
8:                jal          s3, 5b
9:                jal          a2, 8b
10:               jal          a3, 3b
11:               divw         a4, s11, a4
                  la           a2, region_1+394 #start riscv_load_store_hazard_instr_stream_0
                  sh           a3, 32(a2)
                  lhu          t5, 32(a2)
                  mulw         t5, a5, s2
                  lbu          s11, 32(a2)
                  slti         t0, a3, -229
                  lb           s7, 32(a2)
                  lbu          a7, 32(a2)
                  sw           t2, -38(a2)
                  sb           t4, 37(a2)
                  lb           t0, 37(a2)
                  addiw        a4, s8, -905
                  sltiu        gp, s6, -1597
                  lbu          s10, 37(a2)
                  lbu          a4, 37(a2) #end riscv_load_store_hazard_instr_stream_0
                  la           t2, region_0+1898 #start riscv_load_store_rand_instr_stream_0
                  sh           t5, -128(t2)
                  csrrc        t1, 0x340, zero
                  and          zero, a2, s7
                  srliw        s4, t3, 17
                  sb           a3, -395(t2)
                  lb           a0, -1511(t2)
                  sh           s5, -1588(t2)
                  lbu          a6, -717(t2)
                  mul          s1, a1, sp
                  lwu          s4, -178(t2)
                  xori         s0, a6, 1572
                  remw         a3, a4, s1
                  srlw         t4, s1, ra
                  lb           zero, -1084(t2)
                  auipc        tp, 879045
                  lb           a7, -595(t2)
                  lb           t1, -1043(t2)
                  lb           t0, -1355(t2)
                  sb           a3, -578(t2)
                  sh           t4, -680(t2)
                  andi         t3, s8, -1254
                  mulh         t3, s11, gp
                  divu         tp, tp, s0
                  lb           s3, -201(t2)
                  lb           zero, -401(t2)
                  sh           a1, -1288(t2)
                  sd           s6, -162(t2)
                  .4byte 0x00100073 # ebreak
                  lbu          s0, -1493(t2)
                  lh           s11, -1336(t2)
                  lbu          t5, -1473(t2)
                  sb           s3, -27(t2)
                  lbu          a0, -1213(t2) #end riscv_load_store_rand_instr_stream_0
                  addi         a3, zero, 10 #init loop 0 counter
                  andi         gp, s10, 1245
                  srliw        gp, a6, 16
                  add          s1, s7, s7
                  add          a5, t3, t5
                  andi         t0, a2, -819
                  addiw        tp, s5, -1036
                  mulw         t1, s7, s2
                  sltiu        a5, a2, -170
                  addi         ra, zero, -2 #init loop 0 limit
                  csrrw        t2, 0x340, a5
                  divw         s10, gp, s10
                  slli         s0, t5, 60
                  csrrwi       s8, 0x340, 11
                  divu         s8, a3, a1
main_4_0_t:       remw         t0, t6, t3
                  rem          t4, a0, s7
                  addi         a3, a3, -6 #update loop 0 counter
                  div          t6, s2, s4
                  xori         s0, a2, -1520
                  slliw        s10, ra, 11
                  slti         zero, s6, -1180
                  srai         a4, s1, 56
                  slti         zero, s9, 478
                  .4byte 0x00100073 # ebreak
                  xori         a7, s6, 38
                  csrrwi       a7, 0x340, 24
                  beq          a3, ra, main_4_0_t #branch for loop 0
                  srlw         s0, s10, a2
                  la           a2, region_0+584 #start load_store_instr_stream_1
                  lb           s6, 172(a2)
                  sb           t6, 653(a2)
                  la           t0, region_1+856 #start load_store_instr_stream_0
                  lb           a0, 15(t0)
                  sb           tp, 15(t0)
                  sw           s10, -232(a2)
                  lbu          t5, 765(a2)
                  sh           sp, 6(t0)
                  lbu          s3, -295(a2)
                  lb           s7, -527(a2)
                  sh           s9, -324(a2)
                  sb           s11, -11(t0)
                  lbu          s5, 1263(a2)
                  sb           s1, 963(a2)
                  lb           s7, 50(a2) #end load_store_instr_stream_1
                  lbu          t3, -13(t0) #end load_store_instr_stream_0
                  la           s9, region_0+1215 #start load_store_instr_stream_0
                  lhu          s0, -57(s9)
                  la           a0, region_0+1598 #start load_store_instr_stream_1
                  sb           s6, -1(a0)
                  lbu          gp, 4(a0)
                  sb           a1, 43(s9)
                  lb           a4, 31(s9)
                  lb           s3, 19(s9)
                  lhu          t2, 21(s9)
                  sb           tp, 16(a0)
                  lb           tp, -12(s9)
                  sb           gp, 12(a0)
                  lb           s5, -48(s9)
                  sb           a0, -9(a0)
                  lbu          s11, -5(a0)
                  sb           s5, -58(s9)
                  lh           s10, 0(a0)
                  lbu          a5, 3(a0) #end load_store_instr_stream_1
                  sb           gp, 20(s9) #end load_store_instr_stream_0
                  la           t1, region_0+966 #start riscv_hazard_instr_stream_0
                  lb           a5, 901(t1)
                  sd           s1, -758(t1)
                  srai         s8, s1, 62
                  mulhsu       s1, t2, t2
                  sb           s1, -585(t1)
                  lb           t2, -490(t1)
                  lbu          s5, 358(t1)
                  sw           s8, -278(t1)
                  srliw        s4, s4, 10
                  add          s1, s5, s1
                  lbu          a5, 531(t1)
                  andi         s5, a5, 2021
                  lb           s1, 59(t1)
                  slti         a5, t2, -1766
                  mulhu        a5, t2, s4
                  sb           t2, -802(t1)
                  sh           s8, -56(t1)
                  lhu          t2, 124(t1)
                  lbu          t2, 365(t1)
                  slliw        t2, s8, 9
                  sb           s5, 182(t1)
                  lbu          s5, 399(t1)
                  sraw         s4, s8, s8
                  sb           s1, -965(t1)
                  lb           s5, 40(t1)
                  lh           s4, -506(t1)
                  csrrs        s1, 0x340, s5
                  sh           a5, 774(t1)
                  csrrsi       s8, 0x340, 9
                  lbu          s4, -611(t1)
                  lb           s4, -777(t1)
                  lbu          s4, 121(t1)
                  lbu          a5, -744(t1)
                  srai         s1, s8, 59
                  lw           a5, 342(t1)
                  sb           s4, 72(t1)
                  addiw        t2, s1, 892
                  csrrci       s1, 0x340, 0
                  sb           s4, -855(t1)
                  xor          s4, s1, t2
                  lbu          t2, -403(t1) #end riscv_hazard_instr_stream_0
                  srlw         s0, sp, t6
                  csrrc        gp, 0x340, a0
                  bge          a6, s0, 17f
                  and          gp, zero, s4
                  bge          a6, t6, 10f
                  srl          a2, ra, s3
                  andi         a0, a5, -1526
                  slt          s9, t1, s3
                  sll          a0, t4, s9
                  la           t5, sub_1
                  remu         s8, t4, sp
                  mulw         t3, t2, a3
                  add          t2, a4, t1
                  addi         t5, t5, -158
                  remu         a6, a2, gp
                  divu         s11, a6, t4
                  srliw        tp, a3, 14
                  addw         a4, gp, t2
main_j1:          jalr         t4, t5, 158 #jump main -> sub_1
                  srl          a5, t6, sp
                  csrrw        s4, 0x340, a1
                  bne          a3, a3, 17f
                  divw         s6, tp, s8
10:               .4byte 0x00100073 # ebreak
                  xor          t3, s1, tp
                  subw         a3, tp, tp
                  xori         s9, t0, -33
                  srai         s6, s2, 56
                  slti         zero, s3, 172
                  sraw         s8, a3, t3
17:               xor          a7, t3, t1
                  la x2, test_done
                  jalr x0, x2, 0
test_done:        
                  li gp, 1
                  ecall
sub_2:            bne          s6, s7, sub_2_stack_p
                  srl          ra, a5, t1
sub_2_stack_p:    addi         s2, s2, -24
                  sd           t4, 8(s2)
                  srliw        zero, sp, 6
                  lui          t0, 1019137
                  slti         a0, a7, 1833
                  la           s0, region_1+1374 #start riscv_load_store_hazard_instr_stream_0
                  lbu          t5, -1(s0)
                  lb           a6, -1(s0)
                  csrrwi       s9, 0x340, 2
                  csrrc        s5, 0x340, zero
                  lbu          s1, -1(s0)
                  auipc        a2, 1007720
                  lui          t3, 1024995
                  sw           s3, -10(s0)
                  lw           s4, -10(s0)
                  lwu          s9, 18(s0)
                  lw           a6, -38(s0)
                  lbu          tp, -60(s0)
                  sh           s11, -60(s0)
                  lb           a4, -61(s0)
                  lw           t2, -2(s0)
                  sllw         zero, tp, t1
                  lb           s4, -45(s0) #end riscv_load_store_hazard_instr_stream_0
                  la           a3, region_1+1416 #start riscv_hazard_instr_stream_11
                  xori         s3, a7, 507
                  mulhsu       s3, s9, s9
                  slliw        a5, s9, 27
                  sllw         s3, a7, a4
                  lbu          a4, -58(a3)
                  lbu          tp, 44(a3)
                  csrrsi       s9, 0x340, 25
                  sra          a4, tp, a4
                  lhu          a4, 60(a3)
                  lbu          a4, 15(a3)
                  addi         s3, tp, 281
                  lbu          a7, -17(a3)
                  srl          s9, a7, a7
                  lui          a5, 517233
                  lhu          tp, 58(a3)
                  lbu          a5, 11(a3)
                  sb           a4, 31(a3)
                  lbu          a5, -51(a3)
                  auipc        s3, 1038204
                  lb           tp, -5(a3)
                  lb           a7, -21(a3)
                  mulhsu       a5, a7, s3
                  sb           s9, 3(a3)
                  and          a4, s9, a5
                  csrrci       a4, 0x340, 0
                  fence
                  lh           s3, -56(a3)
                  lhu          a4, 58(a3)
                  sb           s3, 37(a3)
                  slti         a5, a5, 1897
                  lbu          tp, 38(a3)
                  sb           s9, 23(a3)
                  ori          a4, a7, -5
                  lb           a5, 9(a3)
                  divw         a5, a7, tp
                  lb           a7, -41(a3) #end riscv_hazard_instr_stream_11
                  la           s3, region_0+337 #start riscv_load_store_rand_instr_stream_0
                  sltiu        s1, a7, 1569
                  sraiw        t6, t3, 15
                  lui          t0, 1024707
                  sltiu        t5, s11, 40
                  andi         zero, s9, 1422
                  lb           t4, 4(s3)
                  remuw        a3, t6, a6
                  remu         a7, s7, a3
                  csrrsi       s11, 0x340, 16
                  sb           s0, 5(s3)
                  divw         ra, a2, sp
                  sub          tp, a6, s1
                  csrrwi       s1, 0x340, 18
                  xori         s9, a4, 1716
                  slt          s8, s9, t1
                  srlw         gp, s3, s6
                  remw         s6, a7, s4
                  sub          a5, s2, s10
                  sb           s10, -4(s3)
                  sb           s7, 1(s3)
                  ld           s8, -9(s3)
                  lbu          a6, 5(s3)
                  lh           s0, -5(s3)
                  lhu          s5, 9(s3)
                  csrrwi       tp, 0x340, 15
                  sb           s6, 0(s3)
                  lbu          s8, 14(s3)
                  lh           t5, 3(s3)
                  .4byte 0x00100073 # ebreak
                  csrrc        gp, 0x340, zero
                  ori          t2, s2, 528
                  remw         a0, a7, s9
                  csrrci       t4, 0x340, 15
                  sraiw        s10, gp, 15
                  lbu          s9, 6(s3)
                  divw         s1, t2, t4
                  sra          s9, gp, s10
                  sh           t5, -13(s3)
                  sb           s6, 5(s3)
                  slt          s7, s9, a0
                  lbu          s1, 2(s3)
                  lh           s5, -13(s3)
                  lbu          zero, -3(s3) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_1+295 #start load_store_instr_stream_2
                  la           gp, region_1+1176 #start load_store_instr_stream_1
                  la           ra, region_1+1797 #start load_store_instr_stream_0
                  lb           a3, -82(gp)
                  lbu          t5, -57(ra)
                  lbu          t3, -1099(gp)
                  sb           t2, 24(ra)
                  lbu          tp, -71(gp)
                  lbu          s9, 24(ra)
                  lhu          s7, -31(ra)
                  sb           s1, -59(s5)
                  lbu          s10, 713(gp)
                  sb           s4, 24(s5)
                  lwu          s11, 592(gp)
                  lbu          s4, 57(s5)
                  lbu          a6, 105(gp)
                  lw           t4, 5(s5)
                  lbu          s11, 16(ra)
                  lb           a5, -32(s5)
                  sb           s2, -241(gp)
                  sb           a5, -410(gp)
                  lh           a7, -45(s5)
                  sh           t4, 27(s5)
                  sh           s9, 356(gp) #end load_store_instr_stream_1
                  lb           t2, -6(s5) #end load_store_instr_stream_2
                  lb           t4, -30(ra)
                  sh           tp, -41(ra)
                  lbu          t5, -35(ra)
                  lbu          a6, 10(ra) #end load_store_instr_stream_0
                  la           a2, region_0+389 #start riscv_load_store_hazard_instr_stream_12
                  sb           a2, 15(a2)
                  lhu          a0, 15(a2)
                  sb           zero, 13(a2)
                  rem          t5, a1, s10
                  nop
                  lh           a5, 13(a2)
                  lb           s6, 6(a2)
                  lbu          ra, 6(a2)
                  sraw         s10, t1, s3
                  lbu          t0, -16(a2)
                  remuw        a0, t4, s0
                  csrrsi       t6, 0x340, 8
                  lw           s10, 7(a2)
                  lhu          s8, 7(a2)
                  lb           s4, 16(a2)
                  sb           s0, 14(a2)
                  sb           s11, 14(a2) #end riscv_load_store_hazard_instr_stream_12
                  la           ra, region_1+1910 #start riscv_load_store_rand_instr_stream_11
                  lbu          t3, 2(ra)
                  csrrs        t5, 0x340, zero
                  sw           a1, 14(ra)
                  rem          a3, s0, s0
                  nop
                  lb           a3, 13(ra)
                  slli         t6, a3, 35
                  mul          gp, a7, s2
                  lhu          a2, -16(ra)
                  csrrs        s5, 0x340, a6
                  sb           a0, 8(ra)
                  divw         zero, s0, sp
                  lb           t0, -8(ra)
                  slt          t2, s8, ra
                  lbu          s10, -7(ra)
                  fence.i
                  lb           s5, -1(ra)
                  lbu          gp, -6(ra)
                  slli         zero, t2, 58
                  srliw        a7, t1, 15
                  divw         s8, t1, a4
                  lbu          a0, 13(ra)
                  lb           t6, -7(ra)
                  csrrsi       s7, 0x340, 0
                  sraw         tp, s11, sp
                  lbu          a0, 7(ra)
                  sllw         t6, s11, a4
                  lh           s5, -10(ra)
                  lbu          s3, 9(ra)
                  lbu          a7, 1(ra)
                  lbu          a4, 2(ra)
                  sb           t3, 12(ra)
                  sb           t1, 9(ra) #end riscv_load_store_rand_instr_stream_11
                  la           s11, region_0+745 #start riscv_hazard_instr_stream_1
                  lb           a0, 162(s11)
                  csrrs        t0, 0x340, gp
                  lbu          a0, -3(s11)
                  srlw         a6, t2, a6
                  sb           a6, -220(s11)
                  lbu          a0, -86(s11)
                  sb           a0, -135(s11)
                  auipc        gp, 1046905
                  sb           t2, 36(s11)
                  sltu         a3, t2, t2
                  sb           a6, -186(s11)
                  remu         a6, a3, a3
                  sb           t0, -157(s11)
                  lb           t0, 160(s11)
                  lbu          t0, -174(s11)
                  lbu          gp, 197(s11)
                  csrrc        a3, 0x340, gp
                  sh           a6, 209(s11)
                  or           t2, a3, a0
                  sh           a0, 25(s11)
                  lbu          a3, 11(s11)
                  ori          a6, a0, 603
                  sb           a3, -20(s11)
                  div          t0, t2, a6
                  sllw         gp, a3, a6
                  sb           gp, 109(s11)
                  lbu          t0, -203(s11)
                  remw         a0, t0, a3
                  sb           gp, 14(s11)
                  lhu          a6, -117(s11)
                  csrrci       t0, 0x340, 12
                  lb           gp, 65(s11)
                  lb           gp, -234(s11)
                  lhu          t0, 13(s11)
                  srl          a0, a3, a0
                  sd           a6, -217(s11)
                  sb           a6, -74(s11)
                  sraw         a3, a6, gp
                  sltiu        a3, t2, -944
                  lb           a3, 172(s11)
                  sh           t2, 143(s11)
                  xor          t0, a0, gp
                  divuw        t2, t2, a0
                  sw           a0, 111(s11)
                  lbu          t2, -114(s11) #end riscv_hazard_instr_stream_1
                  la           a3, region_0+528 #start load_store_instr_stream_1
                  sb           s9, 7(a3)
                  lh           zero, -42(a3)
                  la           a7, region_1+1557 #start load_store_instr_stream_0
                  lb           s0, -58(a3)
                  lb           t4, -64(a7)
                  sh           s4, 3(a7)
                  lh           s6, -42(a3)
                  lbu          s5, -38(a3)
                  sb           tp, 18(a3)
                  sb           s3, -51(a7)
                  lbu          tp, -55(a3)
                  lb           t5, -13(a3)
                  lbu          t2, -32(a7)
                  lh           a2, 16(a3)
                  lwu          t0, 3(a7)
                  sh           a5, 46(a3) #end load_store_instr_stream_1
                  sb           t3, 46(a7)
                  lb           s11, 36(a7) #end load_store_instr_stream_0
                  la           tp, region_1+1866 #start riscv_load_store_rand_instr_stream_2
                  sltiu        s4, a2, -235
                  lui          s5, 648242
                  sw           s9, 22(tp)
                  fence.i
                  sb           s2, 113(tp)
                  lh           s11, 18(tp)
                  lh           t3, 26(tp)
                  sh           s3, 26(tp)
                  lb           a7, 111(tp)
                  lbu          s11, 86(tp)
                  lhu          a3, 78(tp)
                  lhu          t5, -78(tp)
                  srl          a3, a7, a6
                  sh           s4, 124(tp)
                  lbu          a5, -245(tp)
                  srliw        t3, a2, 20
                  sb           t2, -109(tp)
                  sh           a0, -204(tp)
                  ori          t2, s11, 798
                  and          a5, s9, ra
                  lbu          ra, 95(tp)
                  lbu          t4, 119(tp)
                  lbu          a0, -50(tp)
                  andi         ra, t6, -1452
                  lbu          a2, -64(tp)
                  csrrsi       t3, 0x340, 28
                  sb           s6, -55(tp)
                  lbu          s7, 123(tp)
                  mulh         s3, s5, s3
                  sh           gp, -54(tp)
                  and          a0, t0, s2
                  lbu          t1, 17(tp)
                  lh           s1, -164(tp)
                  sra          s6, s6, t3
                  sb           zero, -231(tp) #end riscv_load_store_rand_instr_stream_2
                  la           s5, region_0+1075 #start riscv_hazard_instr_stream_9
                  srli         a5, gp, 11
                  sll          s1, a3, gp
                  sb           gp, -834(s5)
                  xor          a3, a0, s6
                  lb           s1, 220(s5)
                  lw           gp, 753(s5)
                  nop
                  lbu          a5, 436(s5)
                  srai         s1, s6, 10
                  remw         gp, s6, a0
                  fence
                  sraw         a3, a5, gp
                  slliw        a5, a3, 12
                  andi         a0, a3, -1296
                  mulhsu       a5, a5, s1
                  or           s6, s1, a3
                  sw           gp, 65(s5)
                  addi         a3, a3, 90
                  sw           gp, -167(s5)
                  lh           gp, -561(s5)
                  sb           a3, 499(s5)
                  mulh         s6, s1, s6
                  and          a5, a5, s6
                  div          s6, a0, a3
                  slli         gp, a3, 37
                  divw         a0, a0, s1
                  andi         s6, a5, 475
                  lb           gp, 740(s5)
                  srai         a5, a0, 43
                  remu         s1, s1, gp
                  lbu          a0, 874(s5) #end riscv_hazard_instr_stream_9
                  la           t0, region_1+1931 #start riscv_load_store_hazard_instr_stream_10
                  lb           t6, -6(t0)
                  sb           a5, -6(t0)
                  lbu          s10, -6(t0)
                  lbu          s8, -6(t0)
                  and          s4, t3, a2
                  lbu          a2, 6(t0)
                  lb           a7, 6(t0)
                  lui          a6, 223931
                  sltu         t5, t5, s7
                  lbu          s0, 6(t0)
                  auipc        s0, 1032596
                  lbu          t2, 6(t0)
                  lbu          s0, 6(t0)
                  lbu          s11, 6(t0)
                  lbu          s3, 6(t0)
                  lbu          s3, 6(t0)
                  lb           s1, 6(t0)
                  sb           s3, 6(t0)
                  lb           s3, 6(t0)
                  lb           t4, 6(t0)
                  mulh         t5, t1, t0
                  divuw        t5, t2, t0
                  lb           t4, 6(t0)
                  lb           tp, 6(t0)
                  sb           s7, 6(t0) #end riscv_load_store_hazard_instr_stream_10
                  la           a4, region_0+1920 #start load_store_instr_stream_1
                  la           t5, region_1+769 #start load_store_instr_stream_0
                  sh           a6, -6(a4)
                  sw           s4, -4(a4)
                  sw           t0, 12(a4)
                  sb           a4, 264(t5)
                  lhu          s6, 14(a4)
                  sb           t5, -2(a4)
                  lh           s11, -233(t5)
                  sb           s8, -1(a4)
                  lhu          a5, -257(t5)
                  lb           t1, -200(t5)
                  sb           s2, 5(a4)
                  lbu          a2, 660(t5)
                  lhu          s10, -10(a4) #end load_store_instr_stream_1
                  sb           s5, 334(t5) #end load_store_instr_stream_0
                  la           tp, region_1+166 #start load_store_instr_stream_0
                  sb           s1, 1748(tp)
                  la           s3, region_0+149 #start load_store_instr_stream_1
                  lb           s5, -6(s3)
                  lhu          ra, -142(tp)
                  lbu          s6, -10(s3)
                  lh           zero, 7(s3)
                  lb           t0, 133(tp)
                  lbu          zero, 616(tp)
                  lb           t4, 12(s3)
                  sb           t0, 215(tp)
                  lbu          t0, 2(s3)
                  lbu          s8, 637(tp)
                  lw           zero, -1(s3)
                  lb           s4, -14(s3)
                  ld           t1, -5(s3) #end load_store_instr_stream_1
                  lb           a2, 1694(tp) #end load_store_instr_stream_0
                  la           t4, region_1+1593 #start load_store_instr_stream_1
                  la           s8, region_0+633 #start load_store_instr_stream_0
                  lw           s3, -5(s8)
                  sb           s8, -31(t4)
                  lhu          a5, -33(t4)
                  sd           a2, 15(s8)
                  lhu          s9, -19(t4)
                  lb           ra, -36(s8)
                  lb           a5, -54(s8)
                  sb           sp, -54(t4)
                  lb           t0, 25(s8)
                  sh           t5, 19(t4) #end load_store_instr_stream_1
                  sb           s8, 56(s8) #end load_store_instr_stream_0
                  la           a7, region_1+1678 #start riscv_hazard_instr_stream_10
                  lb           t0, 11(a7)
                  mulh         zero, zero, t0
                  sh           s0, 12(a7)
                  add          s4, t0, s0
                  lb           s4, 11(a7)
                  divw         t0, t3, s4
                  sllw         s9, zero, t3
                  divw         s0, t3, t0
                  sllw         s0, t3, t0
                  lhu          s9, 16(a7)
                  lwu          s9, 2(a7)
                  slliw        s4, s4, 30
                  div          t0, s4, zero
                  sllw         s9, t0, t3
                  addw         t3, s4, t3
                  divuw        t3, s9, s9
                  fence.i
                  mulhu        t3, t3, s9
                  rem          t0, t0, s4
                  sltiu        t3, s0, 1959
                  add          s4, t0, s9
                  mulw         s9, t0, s0
                  lbu          t0, -2(a7)
                  lbu          s4, -11(a7)
                  lb           s4, 7(a7)
                  lbu          s4, 13(a7)
                  and          s4, s0, t3
                  fence
                  slli         s0, t3, 28
                  sb           s4, -13(a7)
                  addw         s0, zero, s4
                  sw           t0, 14(a7)
                  remw         s9, s0, t3
                  sb           s9, -4(a7)
                  lbu          zero, 9(a7)
                  sb           t0, 13(a7)
                  mulhu        t3, s9, s4
                  sb           zero, 11(a7)
                  srliw        s9, t0, 2
                  andi         zero, t0, 490
                  subw         s4, s9, t3
                  lb           t0, -9(a7) #end riscv_hazard_instr_stream_10
                  la           a0, region_0+234 #start riscv_load_store_rand_instr_stream_12
                  add          s0, s5, a5
                  lbu          s8, -11(a0)
                  sd           ra, 6(a0)
                  sb           t2, -9(a0)
                  lh           a4, -6(a0)
                  sh           s11, -10(a0)
                  lb           s5, -3(a0)
                  remu         gp, t4, s5
                  csrrsi       t4, 0x340, 0
                  lbu          s6, -15(a0)
                  lb           a3, 1(a0)
                  lbu          tp, 4(a0)
                  lbu          s11, -1(a0)
                  lb           a3, -13(a0)
                  mulhu        s11, ra, s3
                  lw           gp, -6(a0)
                  addw         a2, t4, t1
                  sh           s7, 10(a0)
                  sll          ra, s1, zero
                  sltiu        s8, a7, 313
                  sb           a5, -8(a0)
                  remw         zero, t1, s10
                  lwu          s5, 6(a0)
                  sltiu        s6, a6, 1809
                  lb           s1, 3(a0)
                  sw           t4, -2(a0)
                  lb           s0, 1(a0)
                  srliw        s8, a4, 13
                  lb           s4, -15(a0)
                  sb           a2, -11(a0)
                  lb           tp, -5(a0)
                  lh           s5, -6(a0)
                  divw         s11, s1, zero
                  sb           s4, 3(a0)
                  sb           s1, -15(a0)
                  sb           s4, -5(a0)
                  lhu          s8, -16(a0)
                  lbu          a5, -3(a0) #end riscv_load_store_rand_instr_stream_12
                  la           a4, region_1+894 #start riscv_load_store_hazard_instr_stream_5
                  ld           t1, -30(a4)
                  sb           a6, -32(a4)
                  lh           s10, -32(a4)
                  lhu          s7, 60(a4)
                  sb           a2, -17(a4)
                  sb           a6, -32(a4)
                  lb           s5, 63(a4)
                  sb           a3, 63(a4)
                  divuw        a3, s3, s9
                  lbu          t3, 45(a4)
                  sb           t0, 6(a4)
                  lh           t4, 6(a4)
                  sb           t2, -60(a4)
                  lb           a7, -60(a4) #end riscv_load_store_hazard_instr_stream_5
                  la           t4, region_0+547 #start riscv_load_store_hazard_instr_stream_3
                  xor          s9, sp, a4
                  lh           a5, -245(t4)
                  sb           sp, 170(t4)
                  lbu          t6, 214(t4)
                  sb           sp, 214(t4)
                  sw           zero, -143(t4)
                  sw           s10, -143(t4)
                  lhu          t3, -11(t4)
                  lwu          t3, 197(t4)
                  sb           s10, 71(t4)
                  lb           s6, -6(t4)
                  lh           t2, 195(t4)
                  lbu          t2, 44(t4)
                  lbu          s5, 44(t4) #end riscv_load_store_hazard_instr_stream_3
                  la           ra, region_0+1213 #start riscv_load_store_hazard_instr_stream_1
                  lbu          t0, 376(ra)
                  lb           a7, 376(ra)
                  lbu          zero, 376(ra)
                  lbu          t5, 376(ra)
                  remw         s5, t3, s11
                  lui          s6, 969340
                  srliw        t4, t4, 26
                  sb           s9, 376(ra)
                  sb           a4, -462(ra)
                  sb           s3, -910(ra)
                  lbu          gp, -910(ra)
                  lui          zero, 257133
                  and          a7, s7, t2
                  ori          s8, a6, -970
                  lbu          t5, -910(ra)
                  lb           s8, -910(ra)
                  sb           s8, -910(ra)
                  lb           a6, -910(ra) #end riscv_load_store_hazard_instr_stream_1
                  addi         t6, zero, 8 #init loop 0 counter
                  fence
                  mulh         s0, s7, s4
                  addi         s11, zero, 8 #init loop 0 limit
sub_2_60_0_t:     addi         t1, t0, -578
                  .4byte 0x00100073 # ebreak
                  addi         t6, t6, -7 #update loop 0 counter
                  srliw        t4, s10, 22
                  csrrsi       s10, 0x340, 0
                  sllw         t5, s0, t6
                  csrrsi       t4, 0x340, 16
                  remu         s8, tp, s1
                  bgeu         t6, s11, sub_2_60_0_t #branch for loop 0
                  mulhsu       zero, t5, s3
                  addi         a2, zero, -6 #init loop 1 counter
                  divu         a4, t5, t2
                  sraiw        t2, s10, 14
                  addi         t5, zero, 17 #init loop 1 limit
                  sltu         s8, a5, t6
                  srlw         tp, s7, ra
sub_2_54_1_t:     and          t6, a6, t4
                  sub          t4, s2, s0
                  mulh         s9, a7, s0
                  remuw        t0, s6, s5
                  sll          t4, a5, t4
                  srlw         a4, t1, t5
                  fence.i
                  addi         a2, a2, 3 #update loop 1 counter
                  ori          a4, s11, 1643
                  addi         s0, zero, 3 #init loop 0 counter
                  xor          s11, gp, t2
                  srliw        zero, a5, 25
                  addi         s6, zero, -5 #init loop 0 limit
                  sra          s4, sp, t5
                  sltiu        s3, a6, -1729
sub_2_54_0_t:     div          t4, s9, a4
                  remuw        gp, t3, t4
                  addi         s0, s0, -8 #update loop 0 counter
                  beq          s0, s6, sub_2_54_0_t #branch for loop 0
                  csrrs        t2, 0x340, a3
                  blt          a2, t5, sub_2_54_1_t #branch for loop 1
                  sra          a6, gp, s0
                  la           t3, region_0+864 #start riscv_load_store_rand_instr_stream_4
                  lw           s9, 176(t3)
                  rem          a4, ra, zero
                  ori          s10, s4, 1652
                  sh           s10, -246(t3)
                  mulh         gp, a7, s6
                  lbu          s8, 205(t3)
                  csrrc        a3, 0x340, zero
                  lb           t6, 137(t3)
                  lh           s11, 248(t3)
                  sltiu        t1, zero, 1168
                  sb           a4, 99(t3)
                  lw           s8, -148(t3)
                  addi         s9, tp, -796
                  srli         s3, t0, 7
                  lw           t6, 236(t3)
                  lb           s6, 57(t3)
                  sh           s2, -6(t3)
                  lhu          ra, -78(t3)
                  sb           s2, -77(t3)
                  add          t0, t6, s5
                  lb           s10, 133(t3)
                  sb           s7, 247(t3)
                  csrrs        ra, 0x340, t2
                  addiw        a5, s1, 1380
                  lh           s10, 120(t3)
                  lb           s1, 69(t3)
                  ori          s5, s2, -1882
                  remu         a3, ra, s1
                  srliw        s7, s2, 18
                  csrrw        ra, 0x340, a2
                  lb           a6, -147(t3)
                  lbu          t1, 247(t3)
                  sltiu        a7, s3, 1167
                  remw         s4, t5, gp
                  slliw        s3, a2, 12
                  srlw         ra, a6, s10
                  andi         s0, s9, 181
                  sb           t1, -134(t3)
                  lh           s9, -44(t3)
                  divw         t1, s1, a5
                  mulh         s6, s11, s10
                  lhu          s3, 130(t3)
                  sb           t2, -124(t3)
                  sb           tp, 41(t3)
                  slti         t0, s6, -1176
                  sra          s11, a3, s10
                  lbu          zero, 36(t3)
                  sb           tp, -159(t3) #end riscv_load_store_rand_instr_stream_4
                  addi         a3, zero, 10 #init loop 0 counter
                  mul          s3, s1, t5
                  mulhu        t3, t2, a0
                  ori          t0, s1, 1106
                  csrrc        s6, 0x340, t0
                  mulh         s1, s1, s7
                  csrrc        s9, 0x340, a7
                  slt          s0, gp, a6
                  xori         a2, a1, 376
                  csrrci       a6, 0x340, 0
                  srai         s5, s1, 52
                  remw         a7, t0, zero
                  addi         t5, zero, 10 #init loop 0 limit
                  sraiw        s10, s4, 25
sub_2_53_0_t:     mulhu        s7, t1, a1
                  csrrw        t6, 0x340, a7
                  srl          ra, a5, zero
                  slti         s1, a6, 1105
                  addw         a2, a4, s7
                  slti         s3, s5, -1741
                  srl          t4, s1, tp
                  addi         a3, a3, -9 #update loop 0 counter
                  addi         s1, t2, 26
                  sllw         s1, sp, s7
                  sltiu        s11, ra, 119
                  bgeu         a3, t5, sub_2_53_0_t #branch for loop 0
                  csrrsi       s8, 0x340, 13
                  la           t4, region_1+1161 #start riscv_load_store_hazard_instr_stream_11
                  sb           a4, 82(t4)
                  srliw        t2, a7, 22
                  fence.i
                  lbu          s10, 82(t4)
                  ori          t2, a4, -1342
                  lh           s8, 165(t4)
                  sraiw        a4, a1, 11
                  sll          a2, t3, s1
                  mul          s5, t0, t4
                  lb           ra, 165(t4)
                  sh           tp, 165(t4)
                  lb           a5, 114(t4)
                  lb           t6, -144(t4)
                  sb           t1, -102(t4)
                  lb           a6, -102(t4)
                  lb           t0, -8(t4)
                  sw           t6, 247(t4)
                  lb           zero, 256(t4)
                  sb           a1, 256(t4)
                  ld           a2, -17(t4) #end riscv_load_store_hazard_instr_stream_11
                  la           t1, region_0+285 #start load_store_instr_stream_1
                  sb           s4, 250(t1)
                  la           s6, region_1+72 #start load_store_instr_stream_0
                  lb           t2, -96(t1)
                  ld           s11, -189(t1)
                  lbu          s8, -74(t1)
                  sb           t5, 52(s6)
                  sb           zero, 212(t1)
                  lbu          tp, -44(s6)
                  lb           a2, -49(t1)
                  sb           s9, 112(t1)
                  lhu          s9, 2(s6)
                  sw           t1, 60(s6)
                  lb           s3, 47(s6)
                  lb           tp, -144(t1) #end load_store_instr_stream_1
                  sb           s6, 45(s6)
                  lb           s4, 36(s6) #end load_store_instr_stream_0
                  la           s11, region_0+1245 #start load_store_instr_stream_0
                  la           gp, region_1+1000 #start load_store_instr_stream_1
                  lb           s7, 64(s11)
                  sb           s6, 58(gp)
                  sb           s10, -60(s11)
                  sb           gp, -53(gp)
                  sh           t3, 14(gp)
                  lh           zero, 6(gp)
                  sb           s2, 23(gp)
                  sw           tp, 19(s11)
                  lbu          a0, 28(gp)
                  lbu          a2, -42(gp)
                  lhu          zero, 45(s11)
                  lbu          s3, 34(s11)
                  lbu          a2, -9(s11)
                  lbu          a2, 54(gp)
                  sb           s6, 27(gp) #end load_store_instr_stream_1
                  lhu          t4, -29(s11) #end load_store_instr_stream_0
                  la           t1, region_0+573 #start riscv_hazard_instr_stream_5
                  lbu          gp, 12(t1)
                  csrrwi       t4, 0x340, 19
                  mul          t2, a0, s6
                  lb           a0, -8(t1)
                  sb           gp, 40(t1)
                  sb           t4, 57(t1)
                  lb           gp, 30(t1)
                  srlw         t4, t4, t3
                  mul          s6, a0, s6
                  and          t3, a0, t3
                  slli         t2, t2, 62
                  srli         s6, s6, 60
                  subw         gp, gp, s6
                  lb           t2, -38(t1)
                  sh           gp, 53(t1)
                  srliw        gp, gp, 0
                  lb           a0, 60(t1)
                  divu         s6, t3, t3
                  lbu          t2, 50(t1)
                  sb           t3, -33(t1)
                  div          t2, gp, s6
                  lb           gp, -24(t1)
                  sub          a0, t3, t4
                  lbu          s6, 8(t1)
                  srlw         t4, t2, t2
                  srai         t4, a0, 2
                  andi         a0, t3, 1156
                  nop
                  sb           a0, 49(t1)
                  xori         gp, s6, 1774
                  sb           t2, 37(t1)
                  lh           gp, 21(t1)
                  xor          t3, s6, t4
                  sh           t4, -39(t1)
                  subw         t2, t4, t2
                  lb           t3, -33(t1)
                  ld           t2, 11(t1)
                  srlw         t3, t3, a0
                  lh           t3, -55(t1)
                  andi         t3, t3, 1064
                  and          gp, t4, s6
                  mulh         t3, gp, a0
                  srai         s6, a0, 57
                  fence.i
                  sb           t2, -63(t1)
                  lhu          gp, -59(t1)
                  rem          gp, s6, t3
                  lbu          gp, 41(t1)
                  lh           t3, -3(t1)
                  lb           t2, 4(t1)
                  andi         t2, s6, -1581
                  addi         gp, t3, 551
                  add          a0, t4, gp
                  lbu          a0, 48(t1)
                  sh           t4, 61(t1) #end riscv_hazard_instr_stream_5
sub_2_13:         jal          t4, 7f
0:                jal          ra, 6f
1:                jal          ra, 8f
2:                jal          s0, 3f
3:                jal          ra, 9f
4:                jal          s0, 10f
5:                jal          ra, 2b
6:                jal          gp, 5b
7:                jal          t1, 1b
8:                jal          a5, 0b
9:                jal          ra, 4b
10:               mul          a0, s7, a5
                  la           s4, region_0+1124 #start riscv_load_store_hazard_instr_stream_6
                  sd           s7, -12(s4)
                  sd           s1, -12(s4)
                  lw           a0, -12(s4)
                  sllw         a0, t6, sp
                  lb           a7, -11(s4)
                  lh           t2, -12(s4)
                  sltu         a7, sp, t1
                  sd           a5, -12(s4)
                  sh           t4, -12(s4)
                  lbu          s10, -9(s4)
                  lb           ra, -9(s4)
                  lb           a7, -7(s4)
                  sh           a6, 10(s4)
                  sb           s6, 6(s4)
                  lwu          t3, 4(s4)
                  lh           s9, 0(s4)
                  lhu          t1, -14(s4) #end riscv_load_store_hazard_instr_stream_6
sub_2_24:         jal          t4, 3f
0:                jal          t1, 10f
1:                jal          ra, 14f
2:                jal          ra, 7f
3:                jal          ra, 12f
4:                jal          gp, 0b
5:                jal          t1, 4b
6:                jal          tp, 13f
7:                jal          ra, 16f
8:                jal          t1, 2b
9:                jal          t1, 15f
10:               jal          t1, 11f
11:               jal          ra, 1b
12:               jal          s1, 5b
13:               jal          ra, 8b
14:               jal          t1, 9b
15:               jal          t3, 6b
16:               remuw        s9, sp, t3
                  addi         t4, zero, -5 #init loop 1 counter
                  addi         a5, zero, -6 #init loop 1 limit
                  remw         s1, ra, s8
sub_2_57_1_t:     slt          s8, sp, gp
                  remu         s6, tp, s9
                  mulhu        t6, tp, t5
                  addi         t4, t4, -1 #update loop 1 counter
                  addi         tp, s5, -1853
                  rem          s8, zero, t0
                  addi         s10, zero, -8 #init loop 0 counter
                  csrrci       gp, 0x340, 23
                  csrrsi       s4, 0x340, 0
                  addi         a2, zero, -15 #init loop 0 limit
sub_2_57_0_t:     add          t6, a3, a2
                  addi         s10, s10, -10 #update loop 0 counter
                  rem          t5, s1, s5
                  subw         s9, a0, a3
                  slti         a6, t6, -632
                  bge          s10, a2, sub_2_57_0_t #branch for loop 0
                  xor          a6, a1, s11
                  srai         a4, zero, 28
                  and          s0, t0, t2
                  bne          t4, a5, sub_2_57_1_t #branch for loop 1
                  srli         ra, s8, 21
                  la           t1, region_1+675 #start load_store_instr_stream_1
                  sb           tp, 46(t1)
                  la           a0, region_1+357 #start load_store_instr_stream_2
                  lb           t4, 20(a0)
                  la           a3, region_1+464 #start load_store_instr_stream_0
                  sb           tp, 38(t1)
                  lbu          a4, -64(a0)
                  lb           a2, 14(a0)
                  sb           a2, -10(t1)
                  la           s4, region_1+401 #start load_store_instr_stream_3
                  sh           s5, -41(s4)
                  lb           t5, -23(a0)
                  sb           a4, -192(a3)
                  lb           a4, -48(t1)
                  sb           s3, 36(a0)
                  lb           s7, 12(a3)
                  sb           s0, 18(t1)
                  lb           gp, -145(a3)
                  lb           s1, 45(s4)
                  sd           s11, 27(a0)
                  sw           t5, 147(s4)
                  lhu          s7, -134(a3)
                  sb           t0, 112(s4)
                  lhu          a4, 63(t1)
                  sb           sp, 55(a0) #end load_store_instr_stream_2
                  lhu          s9, -55(s4)
                  lh           ra, -239(s4)
                  sb           a1, -126(s4) #end load_store_instr_stream_3
                  lhu          a6, 45(t1) #end load_store_instr_stream_1
                  lb           t3, 241(a3) #end load_store_instr_stream_0
                  la           t4, region_1+631 #start load_store_instr_stream_1
                  la           s5, region_0+1242 #start load_store_instr_stream_0
                  sb           a2, -2(t4)
                  sh           t2, 15(t4)
                  lh           t0, 2(s5)
                  lbu          t6, -4(s5)
                  sh           s5, 5(t4)
                  lbu          t1, -14(t4)
                  lbu          s10, -13(s5)
                  lwu          s11, -7(t4)
                  sb           tp, -6(s5)
                  ld           ra, -2(s5)
                  sb           s11, -8(t4)
                  lb           a2, -8(t4)
                  lh           a7, 10(s5)
                  lh           s0, 3(t4)
                  lhu          gp, 13(t4) #end load_store_instr_stream_1
                  sb           s0, -3(s5)
                  lh           a7, 8(s5) #end load_store_instr_stream_0
                  la           s9, region_1+196 #start riscv_load_store_rand_instr_stream_8
                  sb           s10, 1039(s9)
                  sh           a0, 1678(s9)
                  lbu          t1, 217(s9)
                  xori         t6, s9, -703
                  lb           gp, 1213(s9)
                  lbu          tp, 1002(s9)
                  srl          s7, s11, t3
                  lui          s0, 1031197
                  lb           s7, 202(s9)
                  sllw         s1, zero, s5
                  lb           a6, 1471(s9)
                  sll          gp, t5, a6
                  sh           s1, 1232(s9)
                  sw           s9, 1280(s9)
                  lbu          zero, 885(s9)
                  lbu          a6, 531(s9)
                  lbu          s0, 692(s9)
                  lbu          t3, 306(s9)
                  lbu          t0, -193(s9)
                  lhu          s10, -90(s9)
                  srlw         s0, t2, a2
                  andi         a0, a1, -1230
                  mulh         s1, s9, a2
                  lb           a6, 602(s9)
                  lbu          t3, 1020(s9)
                  lb           s6, 261(s9)
                  sh           tp, 1154(s9)
                  lbu          s5, 61(s9)
                  lhu          a6, 1386(s9)
                  slti         a6, t3, 356
                  csrrwi       s5, 0x340, 10
                  sh           s11, 1468(s9)
                  lb           ra, 864(s9)
                  sltiu        s8, a6, -1328
                  sb           ra, 53(s9)
                  sb           t4, 691(s9) #end riscv_load_store_rand_instr_stream_8
                  la           s7, region_1+1597 #start load_store_instr_stream_4
                  la           t5, region_1+674 #start load_store_instr_stream_1
                  la           ra, region_1+46 #start load_store_instr_stream_3
                  lbu          s11, -23(t5)
                  la           s1, region_1+911 #start load_store_instr_stream_2
                  lbu          s8, 6(s7)
                  lbu          s5, -7(ra)
                  sb           a7, -63(s1)
                  lb           t1, 17(ra)
                  la           a5, region_1+1958 #start load_store_instr_stream_0
                  lb           t4, 0(s7)
                  lh           t0, 52(ra)
                  lb           s5, -16(s7)
                  sb           s4, -193(t5)
                  sb           t5, -34(ra)
                  sb           s6, -199(a5)
                  lb           zero, -48(s1)
                  lbu          t1, -15(t5)
                  lw           t1, 154(t5)
                  lb           t2, -178(t5)
                  sb           s11, 44(s1)
                  lbu          a7, 38(s1)
                  lbu          s8, -7(a5)
                  lbu          s3, 56(s1)
                  lb           t3, -97(t5)
                  lb           s0, 49(ra)
                  lb           a2, -60(s1) #end load_store_instr_stream_2
                  lb           s4, -45(ra)
                  lbu          s11, -123(a5)
                  lb           a0, -40(ra) #end load_store_instr_stream_3
                  lbu          t3, -3(s7)
                  lh           a7, -186(t5)
                  sh           s8, -218(t5)
                  sb           t3, -1759(a5)
                  lbu          a2, -4(s7) #end load_store_instr_stream_4
                  lb           t0, -97(t5) #end load_store_instr_stream_1
                  lbu          a6, -87(a5) #end load_store_instr_stream_0
                  la           s5, region_1+904 #start riscv_hazard_instr_stream_7
                  sb           zero, -234(s5)
                  lbu          zero, 39(s5)
                  ld           t2, -16(s5)
                  sb           s9, 213(s5)
                  xor          t2, s9, s0
                  sw           zero, 136(s5)
                  srl          s9, a4, s0
                  slliw        a4, zero, 25
                  sb           zero, 163(s5)
                  and          t0, zero, s0
                  ld           s0, 240(s5)
                  lbu          t0, 22(s5)
                  divu         s0, zero, s9
                  lb           t2, 218(s5)
                  sltu         t2, a4, t0
                  csrrwi       zero, 0x340, 28
                  sb           s9, -121(s5)
                  lb           a4, -91(s5)
                  lw           t0, 156(s5)
                  ori          zero, t2, -1755
                  lb           zero, -70(s5)
                  lb           a4, 4(s5)
                  lbu          t2, -243(s5)
                  lbu          s0, 183(s5)
                  lb           s0, -31(s5)
                  srl          s9, t2, t0
                  srlw         s9, a4, zero
                  subw         s0, t2, t2
                  srlw         a4, zero, t2
                  lh           t0, 18(s5)
                  csrrw        s0, 0x340, zero
                  sb           a4, 164(s5)
                  srai         s9, t0, 22
                  sb           s9, -12(s5)
                  xor          t0, t2, a4
                  sh           a4, 94(s5)
                  lhu          s0, 166(s5)
                  lbu          zero, 133(s5)
                  slti         t2, s0, 1644
                  sb           a4, -155(s5)
                  lhu          s0, 174(s5)
                  sb           t2, -61(s5)
                  div          s0, zero, a4
                  sb           s0, 134(s5)
                  mul          t2, s0, a4
                  lh           s9, -170(s5)
                  csrrwi       s0, 0x340, 1
                  sh           zero, -20(s5)
                  remu         a4, s9, zero
                  sb           a4, 149(s5) #end riscv_hazard_instr_stream_7
                  la           s4, region_0+1040 #start load_store_instr_stream_1
                  lb           s10, 193(s4)
                  la           s11, region_1+463 #start load_store_instr_stream_0
                  sb           tp, -215(s4)
                  sw           s9, 140(s4)
                  lbu          t2, 233(s4)
                  lhu          zero, 11(s11)
                  lw           s8, -60(s4)
                  lbu          s8, 1(s4)
                  sh           s6, -1(s11)
                  lb           t4, -185(s4)
                  lb           t0, -98(s4)
                  lb           t6, 8(s11)
                  sh           ra, -13(s11)
                  sb           a3, -53(s4)
                  lbu          s10, -118(s4) #end load_store_instr_stream_1
                  lb           a3, -13(s11) #end load_store_instr_stream_0
                  la           s0, region_0+674 #start riscv_load_store_rand_instr_stream_7
                  lbu          s10, -161(s0)
                  sraiw        a0, t2, 9
                  and          t5, t4, a6
                  lb           a3, -129(s0)
                  xori         a4, sp, 1987
                  mulh         s6, a3, s2
                  lb           tp, -98(s0)
                  lb           a5, -57(s0)
                  srli         gp, s11, 40
                  lb           zero, -249(s0)
                  srlw         t1, s3, s8
                  sllw         zero, s11, a4
                  csrrwi       tp, 0x340, 5
                  lb           s7, 127(s0)
                  sra          s6, a5, s9
                  xori         t4, a4, 1231
                  lbu          s5, 219(s0)
                  fence.i
                  lbu          a6, 146(s0)
                  sh           a6, -110(s0)
                  lbu          t3, -101(s0)
                  csrrci       a2, 0x340, 27
                  lb           a7, 106(s0)
                  divuw        t2, tp, s5
                  or           s10, t2, t6
                  sllw         s5, s9, s11
                  lh           gp, -144(s0)
                  fence
                  slli         t2, sp, 4
                  slliw        a5, a3, 28
                  lbu          a5, -62(s0)
                  sb           s2, 43(s0)
                  divuw        a3, t5, s4
                  lbu          a7, -127(s0)
                  srlw         gp, a2, a1
                  lbu          s5, -132(s0)
                  ori          a0, tp, -890
                  sb           tp, -225(s0)
                  sraiw        a6, t0, 28
                  sraiw        s10, s9, 13
                  lw           t5, 162(s0)
                  remuw        a4, a1, s11
                  csrrw        s7, 0x340, tp
                  csrrc        s11, 0x340, a0
                  sraiw        a0, sp, 4
                  sh           s11, -224(s0)
                  sub          a2, t0, gp
                  nop
                  sll          t5, tp, gp
                  lbu          ra, -229(s0) #end riscv_load_store_rand_instr_stream_7
                  addi         a2, zero, -7 #init loop 0 counter
                  auipc        s6, 1042861
                  csrrs        s4, 0x340, a2
                  addi         t5, zero, -11 #init loop 0 limit
                  div          s9, a0, t6
sub_2_52_0_t:     divuw        s9, a0, s1
                  csrrsi       s0, 0x340, 0
                  slti         t6, a5, 1658
                  divuw        s0, s6, a4
                  srliw        s6, s4, 22
                  addi         a2, a2, -6 #update loop 0 counter
                  srl          t6, gp, tp
                  divuw        tp, a2, s5
                  lui          t0, 636761
                  divuw        s11, s7, s10
                  xor          t1, s7, t4
                  mulhu        tp, s3, s2
                  bge          a2, t5, sub_2_52_0_t #branch for loop 0
                  mulhu        s8, a1, tp
sub_2_15:         jal          t4, 13f
0:                jal          gp, 6f
1:                jal          tp, 4f
2:                jal          ra, 14f
3:                jal          a2, 11f
4:                jal          ra, 17f
5:                jal          ra, 1b
6:                jal          ra, 2b
7:                jal          ra, 9f
8:                jal          ra, 3b
9:                jal          ra, 15f
10:               jal          gp, 0b
11:               jal          ra, 16f
12:               jal          ra, 8b
13:               jal          t1, 12b
14:               jal          a2, 5b
15:               jal          ra, 10b
16:               jal          ra, 7b
17:               subw         s10, t2, s2
                  la           ra, region_1+342 #start riscv_hazard_instr_stream_3
                  sll          s0, s0, s7
                  slli         a0, a2, 59
                  fence
                  slt          a0, s4, s0
                  csrrs        s0, 0x340, t0
                  add          s0, a2, s4
                  lbu          s0, -233(ra)
                  sb           s7, 941(ra)
                  lbu          a0, 1464(ra)
                  mulhu        t0, a2, s0
                  mulhsu       s7, a2, t0
                  remu         s7, t0, a2
                  lh           t0, 68(ra)
                  lwu          a2, 1130(ra)
                  sb           s7, 483(ra)
                  lbu          s7, 947(ra)
                  srl          s4, t0, s7
                  lb           s4, 1030(ra)
                  add          s4, s7, a0
                  sb           s0, 1313(ra)
                  slti         s4, t0, 34
                  sub          s4, s0, t0
                  lhu          s0, 824(ra)
                  addw         s7, s4, a2
                  lb           a2, 935(ra)
                  fence
                  sraiw        s4, a0, 25
                  csrrci       s0, 0x340, 0
                  fence
                  csrrsi       s7, 0x340, 31
                  rem          t0, s4, s4
                  sb           a2, 1385(ra)
                  addiw        t0, a2, -592
                  lw           s4, 1278(ra)
                  sb           t0, 241(ra)
                  sb           t0, 606(ra)
                  lb           s0, -37(ra)
                  lb           a2, -105(ra)
                  lbu          s7, 423(ra)
                  fence
                  mulh         a2, a0, a2
                  sllw         a0, a2, s7
                  subw         s4, a2, s4
                  sb           s7, 189(ra)
                  csrrsi       s7, 0x340, 1
                  mulh         s7, s4, s7
                  csrrs        s4, 0x340, a0
                  sb           a0, 777(ra)
                  sb           a2, 649(ra) #end riscv_hazard_instr_stream_3
                  la           t5, region_1+1556 #start load_store_instr_stream_0
                  sb           s7, -38(t5)
                  sh           ra, -62(t5)
                  lb           s7, 24(t5)
                  lh           a0, -48(t5)
                  la           a2, region_0+1843 #start load_store_instr_stream_1
                  lb           t2, -35(t5)
                  sb           s5, -13(a2)
                  lb           s3, 21(t5)
                  sh           a2, 7(a2)
                  lb           t0, 8(t5)
                  sb           tp, 4(a2)
                  lbu          t2, 0(a2)
                  lbu          s0, 64(t5)
                  lbu          s1, -49(t5)
                  lbu          s1, -14(a2) #end load_store_instr_stream_1
                  lbu          s5, 5(t5) #end load_store_instr_stream_0
sub_2_18:         jal          t4, 4f
0:                jal          t1, 2f
1:                jal          t1, 5f
2:                jal          ra, 12f
3:                jal          ra, 7f
4:                jal          ra, 9f
5:                jal          t1, 10f
6:                jal          t1, 11f
7:                jal          ra, 8f
8:                jal          ra, 0b
9:                jal          ra, 1b
10:               jal          ra, 6b
11:               jal          ra, 3b
12:               jal          ra, 13f
13:               andi         a5, a5, -813
                  addi         a3, zero, -9 #init loop 1 counter
                  add          s9, t2, ra
                  srl          a5, tp, s7
                  ori          zero, s0, 50
                  addi         ra, zero, 4 #init loop 1 limit
                  srlw         t5, a2, s10
sub_2_59_1_t:     subw         a6, sp, t2
                  div          t3, t6, t0
                  csrrw        s8, 0x340, a2
                  addi         a3, a3, 3 #update loop 1 counter
                  addi         a4, zero, 8 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  csrrci       a7, 0x340, 0
                  srli         s0, a1, 1
                  divw         s9, t4, t6
                  addi         t2, zero, 6 #init loop 0 limit
                  slti         s9, s4, 2017
sub_2_59_0_t:     div          gp, gp, a4
                  addi         a4, a4, -3 #update loop 0 counter
                  mulhsu       a6, sp, ra
                  bgeu         a4, t2, sub_2_59_0_t #branch for loop 0
                  .4byte 0x00100073 # ebreak
                  addw         s0, s8, t2
                  remuw        t0, t1, a4
                  csrrw        zero, 0x340, tp
                  sllw         t5, t6, s9
                  sraiw        s1, a6, 20
                  srli         t5, s11, 7
                  mulw         s3, a1, s5
                  mulh         s11, ra, zero
                  srl          t4, t0, zero
                  or           s10, a1, ra
                  blt          a3, ra, sub_2_59_1_t #branch for loop 1
                  div          t4, gp, s3
                  la           s4, region_1+175 #start load_store_instr_stream_1
                  la           s3, region_0+382 #start load_store_instr_stream_0
                  sb           t1, -64(s4)
                  lb           a5, -251(s3)
                  lbu          s0, -33(s4)
                  lb           zero, 26(s4)
                  lh           s9, -46(s3)
                  lh           a6, -41(s4)
                  lb           ra, 140(s3)
                  lbu          a7, 84(s3)
                  lbu          t2, -13(s4)
                  lbu          t0, -33(s4)
                  lbu          s9, -48(s4)
                  lb           t0, -236(s3)
                  sb           s6, -129(s3)
                  lb           t5, 56(s4) #end load_store_instr_stream_1
                  lhu          s0, 224(s3)
                  lb           t5, 243(s3)
                  lw           s11, 162(s3) #end load_store_instr_stream_0
                  la           a0, region_1+1850 #start riscv_load_store_hazard_instr_stream_4
                  sb           a5, -19(a0)
                  sb           s4, -19(a0)
                  lb           t6, -19(a0)
                  lb           a6, -19(a0)
                  sb           s0, -31(a0)
                  divuw        a7, a7, s5
                  lb           t5, -31(a0)
                  lbu          s11, -15(a0)
                  lb           t1, -15(a0)
                  lb           ra, -15(a0)
                  lb           s11, -15(a0)
                  sub          s5, gp, s5
                  lbu          s5, -15(a0)
                  lbu          t0, -15(a0)
                  add          t6, s8, s2
                  lh           t0, -58(a0)
                  lb           ra, 35(a0)
                  lb           tp, 35(a0)
                  add          a6, sp, tp
                  lb           s4, 35(a0)
                  sb           ra, 35(a0)
                  slti         s1, t3, 230
                  sb           zero, 35(a0) #end riscv_load_store_hazard_instr_stream_4
                  la           t2, region_0+1391 #start riscv_hazard_instr_stream_0
                  lhu          a5, 23(t2)
                  mulh         t5, a5, t3
                  lh           s3, 5(t2)
                  srl          t5, t3, a7
                  lhu          s3, -33(t2)
                  lbu          t3, 63(t2)
                  lb           s3, 14(t2)
                  xori         a5, a5, 1923
                  nop
                  lb           t5, 62(t2)
                  and          a2, a7, t3
                  sh           a2, -27(t2)
                  sb           t3, 52(t2)
                  lbu          a5, -48(t2)
                  lb           t5, 8(t2)
                  srai         a2, t5, 55
                  lb           a2, 45(t2)
                  and          t5, a5, a2
                  lb           t3, 0(t2)
                  sb           s3, 56(t2)
                  sh           t3, 1(t2)
                  slti         a2, t5, -387
                  sb           a5, -19(t2)
                  csrrc        t3, 0x340, a7
                  sh           s3, -41(t2)
                  lb           a2, 18(t2)
                  mulw         a7, a7, t5
                  sub          a2, s3, a2
                  lb           a7, -38(t2)
                  lbu          s3, -25(t2)
                  sb           a2, 2(t2)
                  lb           a5, 2(t2)
                  sb           a2, 36(t2)
                  slti         t3, t3, 450
                  lbu          t5, -58(t2)
                  sllw         a2, s3, s3
                  lbu          a7, 28(t2) #end riscv_hazard_instr_stream_0
                  la           a3, region_1+1487 #start riscv_load_store_rand_instr_stream_9
                  fence.i
                  srli         a6, s7, 7
                  sw           t0, -215(a3)
                  lh           t3, 71(a3)
                  lhu          t3, 237(a3)
                  lbu          s1, -124(a3)
                  lb           s1, 202(a3)
                  sb           a3, 119(a3)
                  lb           s0, -46(a3)
                  lb           zero, -255(a3)
                  sh           zero, 35(a3)
                  mul          s6, a1, s8
                  remu         t1, zero, t0
                  xor          t3, a3, s7
                  lb           s5, 2(a3)
                  lb           s10, -38(a3)
                  lb           s9, -251(a3)
                  rem          ra, s10, s7
                  csrrwi       a5, 0x340, 17
                  sraw         t2, s4, zero
                  sh           a5, 225(a3)
                  sub          t2, a5, t1
                  or           s10, t6, s5
                  lwu          t2, 121(a3)
                  rem          a2, a7, s4
                  lbu          s11, 70(a3) #end riscv_load_store_rand_instr_stream_9
sub_2_20:         jal          t4, 13f
0:                jal          ra, 6f
1:                jal          gp, 19f
2:                jal          a6, 16f
3:                jal          t2, 0b
4:                jal          gp, 11f
5:                jal          t1, 7f
6:                jal          a0, 12f
7:                jal          s4, 22f
8:                jal          t1, 20f
9:                jal          s5, 14f
10:               jal          ra, 21f
11:               jal          ra, 17f
12:               jal          s3, 15f
13:               jal          t2, 3b
14:               jal          t1, 2b
15:               jal          ra, 8b
16:               jal          tp, 1b
17:               jal          tp, 5b
18:               jal          ra, 9b
19:               jal          ra, 10b
20:               jal          tp, 18b
21:               jal          a4, 4b
22:               xori         a5, s4, 119
                  la           s11, region_1+1250 #start riscv_load_store_rand_instr_stream_10
                  sh           a5, 46(s11)
                  lh           a7, 148(s11)
                  sw           a0, -46(s11)
                  csrrs        tp, 0x340, t0
                  lbu          a6, 104(s11)
                  lbu          s3, 197(s11)
                  remuw        zero, gp, t1
                  lbu          a4, -54(s11)
                  csrrs        t4, 0x340, s2
                  sb           s9, -131(s11)
                  lb           t0, 155(s11)
                  sb           s6, 147(s11)
                  sb           a0, -105(s11)
                  andi         a5, sp, 933
                  mulhsu       s6, a0, a5
                  remu         gp, t3, a0
                  sb           a5, -73(s11)
                  fence
                  fence
                  sb           a4, 238(s11)
                  sb           a3, -156(s11)
                  sb           s4, 163(s11)
                  sd           a4, 166(s11)
                  lb           a3, 23(s11)
                  csrrci       a0, 0x340, 0
                  lb           s9, -61(s11)
                  sb           s5, -152(s11)
                  sb           s11, 133(s11)
                  lbu          s4, -179(s11)
                  lb           s8, 33(s11)
                  srlw         s5, s1, a0
                  csrrci       tp, 0x340, 0
                  divuw        gp, sp, s9
                  csrrsi       s6, 0x340, 12
                  sb           a4, -203(s11)
                  sb           a5, -125(s11)
                  fence
                  sb           t2, -94(s11)
                  div          s8, a4, s1
                  lb           t1, -193(s11)
                  sb           a2, -87(s11)
                  srl          s3, s7, a3
                  csrrci       s5, 0x340, 0
                  remuw        a4, t3, s7
                  auipc        s0, 848258
                  sb           s6, 209(s11)
                  lh           s5, -104(s11)
                  lb           t2, -179(s11)
                  lhu          t0, 92(s11) #end riscv_load_store_rand_instr_stream_10
                  la           a6, region_1+1383 #start load_store_instr_stream_1
                  la           s11, region_1+1659 #start load_store_instr_stream_2
                  ld           ra, 241(a6)
                  la           s10, region_1+233 #start load_store_instr_stream_0
                  lb           t2, 213(s11)
                  lbu          gp, 40(s10)
                  lb           a5, -191(a6)
                  lh           t2, -21(a6)
                  sb           s8, -149(s11)
                  lbu          a0, 118(s11)
                  lhu          a7, 1587(s10)
                  lb           gp, 54(s10)
                  lbu          t5, 78(s11)
                  sb           sp, 1748(s10)
                  sb           a1, 1290(s10)
                  sb           t2, 144(a6)
                  sb           s2, -113(a6)
                  lw           t2, 67(s10)
                  lbu          tp, -114(s11)
                  ld           t6, 125(s11)
                  sb           ra, 62(a6)
                  sb           s6, -24(s11) #end load_store_instr_stream_2
                  lhu          s1, 31(a6) #end load_store_instr_stream_1
                  sb           s11, 336(s10)
                  sw           gp, 123(s10) #end load_store_instr_stream_0
                  la           s1, region_0+1655 #start load_store_instr_stream_2
                  la           ra, region_0+857 #start load_store_instr_stream_1
                  la           s9, region_0+1373 #start load_store_instr_stream_0
                  lbu          tp, 217(ra)
                  lb           a0, -4(s9)
                  ld           a7, 11(s9)
                  lwu          s8, -33(ra)
                  lbu          t0, -208(ra)
                  lb           zero, -234(s1)
                  sb           s6, -106(ra)
                  lbu          a0, -14(s1)
                  sb           a2, -14(s9)
                  lb           t4, 73(ra)
                  lhu          t6, -3(s9)
                  lw           tp, 173(s1)
                  lbu          zero, 12(s9)
                  lh           a2, -15(s9)
                  lb           s10, 61(s1)
                  lbu          zero, -36(s1)
                  sb           s7, -88(s1)
                  lw           t4, -5(s9)
                  lwu          t4, -95(s1) #end load_store_instr_stream_2
                  lh           s6, 117(ra) #end load_store_instr_stream_1
                  lbu          s0, -8(s9) #end load_store_instr_stream_0
                  la           s1, region_1+931 #start load_store_instr_stream_0
                  lbu          a4, -697(s1)
                  la           t6, region_1+1734 #start load_store_instr_stream_1
                  lbu          t0, -45(t6)
                  lbu          a7, -21(t6)
                  sb           s4, -694(s1)
                  lb           s3, 1(t6)
                  lb           a7, 598(s1)
                  lb           t4, -45(t6)
                  lb           a3, 270(s1)
                  sb           s8, 51(t6) #end load_store_instr_stream_1
                  lbu          t3, 754(s1)
                  lbu          t2, -388(s1) #end load_store_instr_stream_0
                  la           gp, region_0+528 #start riscv_load_store_hazard_instr_stream_9
                  add          a0, t3, s2
                  lb           t2, -19(gp)
                  sb           s5, 57(gp)
                  lbu          s4, 57(gp)
                  lhu          s4, -46(gp)
                  srliw        s9, s1, 0
                  lhu          t3, -46(gp)
                  sb           a3, -46(gp)
                  lb           t6, 50(gp)
                  sh           s3, -58(gp)
                  sh           ra, 52(gp)
                  lh           tp, -18(gp)
                  srliw        s6, s7, 6
                  sb           s11, -1(gp)
                  lbu          s3, -1(gp)
                  sb           a2, -1(gp)
                  lbu          t6, 46(gp)
                  lbu          t5, -23(gp)
                  lbu          s11, -23(gp)
                  lbu          t0, 14(gp)
                  sb           t4, 20(gp) #end riscv_load_store_hazard_instr_stream_9
                  la           gp, region_0+1518 #start load_store_instr_stream_4
                  la           s3, region_0+132 #start load_store_instr_stream_2
                  sh           a0, -6(s3)
                  la           t2, region_0+247 #start load_store_instr_stream_0
                  la           a5, region_0+739 #start load_store_instr_stream_3
                  lbu          s7, -237(t2)
                  lw           t4, 741(a5)
                  la           t1, region_0+406 #start load_store_instr_stream_1
                  sb           a7, 147(t1)
                  sw           a3, 138(gp)
                  lbu          a4, 12(s3)
                  lbu          t4, 583(a5)
                  lb           t6, -371(gp)
                  sb           s5, 52(t2)
                  sh           t3, -645(a5)
                  sb           a6, 72(t1)
                  sb           a5, 39(t2)
                  lw           s11, -12(s3)
                  lb           s5, -1223(gp)
                  lb           a2, -140(a5)
                  lw           s4, -12(s3)
                  lb           tp, -26(t1)
                  sb           a2, -422(a5)
                  sb           t2, 83(t1)
                  lbu          t6, 144(t2)
                  lb           a2, 103(t2)
                  lb           a7, -254(t1)
                  sb           a1, 976(a5)
                  sb           a3, 10(s3)
                  sb           t0, -227(t1)
                  sb           a7, 207(t2)
                  lbu          s9, 114(t1)
                  sb           s5, -7(s3) #end load_store_instr_stream_2
                  lb           a7, 27(t1) #end load_store_instr_stream_1
                  lb           s1, 415(gp)
                  lh           s1, 148(gp) #end load_store_instr_stream_4
                  lb           a3, -161(t2)
                  lb           t4, 922(a5) #end load_store_instr_stream_3
                  lh           t0, 163(t2)
                  lhu          a7, 183(t2) #end load_store_instr_stream_0
                  la           s4, region_0+1553 #start riscv_hazard_instr_stream_4
                  mul          t5, t6, s10
                  divw         a5, t2, t2
                  remu         a5, s10, s10
                  sb           t6, -236(s4)
                  csrrc        t4, 0x340, t2
                  sraw         t6, t6, t4
                  mulhsu       t2, a5, t5
                  slli         t2, a5, 16
                  lbu          t5, -112(s4)
                  sb           t2, -215(s4)
                  xor          t5, t2, t4
                  csrrsi       s10, 0x340, 0
                  sltu         s10, s10, t5
                  and          s10, t5, t5
                  lh           t2, -51(s4)
                  remuw        t6, a5, t4
                  lb           t2, 131(s4)
                  lbu          t6, -14(s4)
                  csrrci       s10, 0x340, 27
                  remw         t4, t2, t5
                  sh           a5, 65(s4)
                  addiw        a5, s10, -773
                  lbu          s10, -71(s4)
                  lbu          a5, 212(s4)
                  xori         t5, s10, 1101
                  lh           t6, -211(s4)
                  sb           t4, -238(s4)
                  lb           t2, -124(s4)
                  addiw        t4, s10, 1573
                  sb           t2, 193(s4)
                  lh           t2, 221(s4)
                  div          t6, t5, t2
                  srlw         t6, s10, t4
                  nop
                  div          t5, t5, a5
                  csrrw        t6, 0x340, s10
                  sb           s10, 188(s4)
                  sw           t4, 247(s4)
                  lb           t5, 213(s4)
                  sb           t6, 12(s4)
                  lh           t6, -43(s4)
                  div          a5, t6, t4
                  csrrw        a5, 0x340, s10
                  sh           a5, 187(s4)
                  lbu          t2, -246(s4)
                  srai         a5, t6, 35
                  addw         t5, t2, t4
                  rem          t5, t6, s10
                  sb           a5, 136(s4)
                  lb           t6, 88(s4)
                  sb           t2, -234(s4)
                  sb           a5, 167(s4) #end riscv_hazard_instr_stream_4
sub_2_21:         jal          t4, 5f
0:                jal          t1, 14f
1:                jal          ra, 6f
2:                jal          ra, 11f
3:                jal          gp, 7f
4:                jal          a7, 10f
5:                jal          t1, 4b
6:                jal          t1, 13f
7:                jal          t4, 1b
8:                jal          ra, 0b
9:                jal          ra, 8b
10:               jal          gp, 3b
11:               jal          ra, 12f
12:               jal          t5, 15f
13:               jal          ra, 9b
14:               jal          ra, 2b
15:               ori          a4, a0, 457
sub_2_16:         jal          t4, 3f
0:                jal          s3, 14f
1:                jal          t1, 18f
2:                jal          t0, 15f
3:                jal          ra, 17f
4:                jal          s11, 21f
5:                jal          t1, 16f
6:                jal          s6, 4b
7:                jal          ra, 6b
8:                jal          ra, 26f
9:                jal          ra, 10f
10:               jal          t1, 0b
11:               jal          t0, 9b
12:               jal          ra, 11b
13:               jal          t1, 28f
14:               jal          tp, 22f
15:               jal          ra, 20f
16:               jal          ra, 27f
17:               jal          ra, 1b
18:               jal          t1, 25f
19:               jal          s10, 5b
20:               jal          ra, 23f
21:               jal          t1, 19b
22:               jal          ra, 2b
23:               jal          ra, 29f
24:               jal          s6, 12b
25:               jal          ra, 13b
26:               jal          ra, 24b
27:               jal          ra, 8b
28:               jal          s9, 7b
29:               mulw         s3, zero, tp
sub_2_17:         jal          t4, 7f
0:                jal          ra, 1f
1:                jal          t1, 4f
2:                jal          ra, 10f
3:                jal          ra, 0b
4:                jal          ra, 2b
5:                jal          ra, 8f
6:                jal          ra, 9f
7:                jal          ra, 6b
8:                jal          ra, 3b
9:                jal          s3, 5b
10:               mulh         t0, t4, a4
                  la           s10, region_0+462 #start riscv_hazard_instr_stream_2
                  div          a0, s0, a2
                  slliw        a2, s0, 5
                  lb           t2, 33(s10)
                  sb           t2, 27(s10)
                  lh           s0, -64(s10)
                  sh           a0, 52(s10)
                  lbu          s11, 11(s10)
                  csrrsi       s3, 0x340, 16
                  xori         s3, a2, 181
                  sh           s11, 42(s10)
                  lb           s11, -11(s10)
                  lbu          a0, 17(s10)
                  lui          t2, 814302
                  lbu          s3, -38(s10)
                  sb           s11, -57(s10)
                  csrrw        s0, 0x340, s0
                  lhu          s11, 28(s10)
                  sb           s11, -28(s10)
                  lh           a2, -10(s10)
                  csrrc        a2, 0x340, s3
                  lbu          s3, 51(s10)
                  sb           s11, 0(s10)
                  sltu         t2, s3, s11
                  sb           t2, -13(s10)
                  fence
                  sb           s3, 39(s10)
                  slliw        a0, a0, 9
                  lbu          s0, -11(s10)
                  and          s3, s0, s11
                  lbu          a2, -3(s10) #end riscv_hazard_instr_stream_2
                  la           s4, region_1+1841 #start riscv_load_store_rand_instr_stream_6
                  lb           s3, -50(s4)
                  mulw         t2, s9, a3
                  lbu          s6, -34(s4)
                  remu         t6, a7, ra
                  lb           t3, 16(s4)
                  sb           t2, -22(s4)
                  lh           t6, -27(s4)
                  lbu          t0, -26(s4)
                  mulw         t3, sp, zero
                  lbu          a7, -20(s4)
                  sb           tp, 58(s4)
                  mulw         t4, a6, gp
                  lb           s7, -60(s4)
                  lhu          s5, -37(s4)
                  lhu          s5, -51(s4)
                  slli         t5, tp, 44
                  sh           a7, 39(s4)
                  lh           t3, -9(s4)
                  srl          a0, s7, s7
                  mul          s8, s1, sp
                  fence
                  sh           tp, 51(s4)
                  lbu          t6, 52(s4)
                  rem          s10, ra, t5
                  lbu          a7, -39(s4)
                  lbu          s6, 14(s4)
                  add          s6, s10, a0
                  divuw        a5, t4, a3
                  sh           a4, 17(s4)
                  nop
                  addiw        a4, s10, 1539
                  sb           t4, 56(s4)
                  lh           t0, 33(s4) #end riscv_load_store_rand_instr_stream_6
                  la           a2, region_1+558 #start riscv_load_store_hazard_instr_stream_7
                  csrrc        a5, 0x340, a3
                  sb           gp, 19(a2)
                  sb           s9, 19(a2)
                  lh           s9, 40(a2)
                  lbu          s7, 40(a2)
                  lb           s0, 40(a2)
                  sb           s2, 40(a2)
                  sb           s3, 40(a2)
                  lbu          gp, 38(a2)
                  lb           s10, 38(a2)
                  lh           a7, 38(a2)
                  csrrc        t0, 0x340, ra
                  sh           s1, 38(a2)
                  lw           t0, 38(a2)
                  lb           t3, 15(a2)
                  lbu          s0, 15(a2)
                  lbu          a6, 15(a2)
                  sb           sp, 15(a2)
                  lw           t2, -46(a2)
                  sw           a0, -46(a2)
                  lwu          s1, -46(a2) #end riscv_load_store_hazard_instr_stream_7
                  la           ra, region_1+1798 #start load_store_instr_stream_1
                  lh           s9, -14(ra)
                  la           a0, region_0+104 #start load_store_instr_stream_0
                  lb           s0, 1547(a0)
                  lhu          s6, -16(ra)
                  sw           t6, 940(a0)
                  lh           s1, 956(a0)
                  sh           sp, 8(ra)
                  lb           s8, 1383(a0)
                  lb           s3, 9(ra)
                  lh           s9, 498(a0)
                  lb           a7, -7(ra)
                  lb           t4, 12(ra)
                  lb           a4, 585(a0)
                  lbu          t6, -7(ra) #end load_store_instr_stream_1
                  lb           a2, 742(a0) #end load_store_instr_stream_0
                  la           s11, region_1+1619 #start load_store_instr_stream_1
                  sb           s7, -49(s11)
                  la           t5, region_1+634 #start load_store_instr_stream_0
                  lbu          s10, 63(s11)
                  lb           a5, -34(s11)
                  lbu          ra, -182(t5)
                  lwu          s4, -58(t5)
                  lb           s1, -55(s11)
                  lb           s6, 214(t5)
                  lbu          s9, -1(s11)
                  lb           s9, -172(t5)
                  sh           ra, -21(s11)
                  lb           a0, -32(t5)
                  lbu          a5, -36(s11)
                  lhu          t3, -164(t5)
                  lb           s8, -85(t5)
                  lbu          s5, -36(s11)
                  lhu          s7, 24(t5)
                  lhu          s3, -212(t5)
                  lbu          t1, -63(s11)
                  sb           t0, 21(s11) #end load_store_instr_stream_1
                  lw           t4, -14(t5) #end load_store_instr_stream_0
                  la           t3, region_0+1602 #start riscv_load_store_hazard_instr_stream_8
                  lbu          t2, -4(t3)
                  sh           a6, 140(t3)
                  lb           s9, 193(t3)
                  sw           a6, 114(t3)
                  lbu          t0, 114(t3)
                  sh           sp, 114(t3)
                  sh           s11, 148(t3)
                  lbu          s10, -83(t3)
                  sb           s11, -83(t3)
                  lb           gp, -56(t3)
                  lbu          s8, 39(t3)
                  lb           t6, 39(t3)
                  lbu          a4, 39(t3)
                  ori          t2, t0, -1124
                  lb           s5, 39(t3)
                  lb           a4, 24(t3)
                  lb           a2, -21(t3)
                  lbu          t2, -21(t3)
                  lhu          s4, 206(t3)
                  lb           s6, 67(t3)
                  sb           a1, -247(t3) #end riscv_load_store_hazard_instr_stream_8
                  la           a0, region_0+605 #start riscv_hazard_instr_stream_8
                  sltiu        s6, zero, -1059
                  sb           s0, 1160(a0)
                  add          s6, s0, t4
                  csrrsi       t4, 0x340, 1
                  lbu          a5, 932(a0)
                  csrrc        a5, 0x340, t4
                  lb           s0, 132(a0)
                  lh           t4, -443(a0)
                  lhu          a5, -411(a0)
                  slt          a5, s0, s6
                  ori          zero, t4, -1661
                  fence.i
                  sh           zero, -265(a0)
                  lw           a5, 31(a0)
                  and          t4, a5, s6
                  lb           zero, 175(a0)
                  remuw        s0, s0, s1
                  lb           zero, 1389(a0)
                  or           s0, a5, t4
                  lbu          s1, -126(a0)
                  lh           zero, -141(a0)
                  lbu          s1, -409(a0)
                  lw           a5, -489(a0) #end riscv_hazard_instr_stream_8
                  addi         a7, zero, -1 #init loop 0 counter
                  ori          s7, s4, -126
                  and          a4, t5, s4
                  csrrw        a6, 0x340, s8
                  divu         t5, t0, s3
                  csrrc        a0, 0x340, zero
                  addi         t2, zero, -9 #init loop 0 limit
sub_2_55_0_t:     addiw        t1, s2, 428
                  and          a2, a7, s6
                  addi         a7, a7, -8 #update loop 0 counter
                  lui          s7, 383172
                  bne          a7, t2, sub_2_55_0_t #branch for loop 0
                  sraiw        t1, a2, 6
                  la           t1, region_0+1127 #start riscv_load_store_rand_instr_stream_5
                  subw         s5, a0, s1
                  lbu          t5, -214(t1)
                  remuw        t4, sp, a1
                  remuw        tp, t0, t4
                  lb           gp, 155(t1)
                  lui          s0, 1012289
                  ori          gp, t0, 195
                  addw         a6, s6, s4
                  auipc        a6, 471150
                  fence
                  remuw        s6, s6, s8
                  sb           a4, -62(t1)
                  lb           tp, 10(t1)
                  csrrci       s1, 0x340, 0
                  mulhu        t5, a0, t2
                  .4byte 0x00100073 # ebreak
                  csrrs        s11, 0x340, zero
                  nop
                  sltu         a2, ra, s6
                  remu         a5, t5, s10
                  srai         s7, s8, 20
                  remw         a6, t4, t4
                  add          s8, s5, a3
                  csrrc        zero, 0x340, s6
                  srli         s1, gp, 54
                  remuw        s8, s3, a7
                  sw           t6, 101(t1)
                  sh           s9, -27(t1)
                  sll          s5, t4, t1
                  sb           zero, -50(t1)
                  srai         a4, t1, 44
                  lhu          s4, 155(t1)
                  lbu          a2, -59(t1)
                  sb           s3, -78(t1) #end riscv_load_store_rand_instr_stream_5
sub_2_23:         jal          t4, 26f
0:                jal          ra, 22f
1:                jal          a2, 9f
2:                jal          t1, 19f
3:                jal          ra, 27f
4:                jal          s0, 15f
5:                jal          ra, 1b
6:                jal          s4, 4b
7:                jal          t2, 8f
8:                jal          ra, 10f
9:                jal          t1, 17f
10:               jal          ra, 21f
11:               jal          ra, 16f
12:               jal          tp, 11b
13:               jal          t5, 14f
14:               jal          ra, 23f
15:               jal          a5, 20f
16:               jal          t2, 25f
17:               jal          ra, 6b
18:               jal          ra, 7b
19:               jal          t1, 24f
20:               jal          ra, 13b
21:               jal          ra, 2b
22:               jal          t3, 5b
23:               jal          t1, 3b
24:               jal          ra, 12b
25:               jal          ra, 0b
26:               jal          t0, 18b
27:               srlw         s9, t3, sp
                  la           a4, region_0+1546 #start load_store_instr_stream_1
                  lh           tp, 10(a4)
                  la           s6, region_1+696 #start load_store_instr_stream_0
                  lw           t1, -10(a4)
                  lb           s0, 191(s6)
                  sb           a5, -13(a4)
                  lb           s1, -190(s6)
                  lbu          s11, 16(a4)
                  lb           zero, -243(s6)
                  sb           t2, -1(a4)
                  sb           t1, -4(a4)
                  lbu          s11, 15(a4)
                  sb           t1, 246(s6)
                  lbu          t5, 3(a4)
                  lhu          ra, 0(a4)
                  lb           a7, 17(s6)
                  sh           s8, 182(s6)
                  sb           a2, -2(a4) #end load_store_instr_stream_1
                  lbu          s11, 91(s6) #end load_store_instr_stream_0
sub_2_25:         jal          t4, 13f
0:                jal          a7, 5f
1:                jal          a6, 0b
2:                jal          a2, 9f
3:                jal          ra, 16f
4:                jal          a4, 20f
5:                jal          t1, 17f
6:                jal          a7, 22f
7:                jal          a3, 15f
8:                jal          ra, 10f
9:                jal          t1, 8b
10:               jal          t1, 4b
11:               jal          ra, 12f
12:               jal          t1, 3b
13:               jal          t0, 11b
14:               jal          ra, 1b
15:               jal          ra, 19f
16:               jal          a5, 18f
17:               jal          ra, 2b
18:               jal          ra, 14b
19:               jal          t0, 21f
20:               jal          ra, 7b
21:               jal          tp, 6b
22:               xor          a6, sp, sp
                  la           s6, region_1+1934 #start riscv_hazard_instr_stream_12
                  csrrsi       a2, 0x340, 8
                  lb           s7, -1127(s6)
                  mulw         t0, t4, s7
                  remu         t0, s7, t0
                  lb           s9, -1910(s6)
                  lh           s7, -1598(s6)
                  lhu          a2, -632(s6)
                  slli         a2, s9, 45
                  sb           t4, -1845(s6)
                  lwu          ra, -1358(s6)
                  and          t0, s9, s9
                  lb           s9, -1911(s6)
                  lbu          t4, -891(s6)
                  mulhu        s7, t0, t0
                  sb           a2, -745(s6)
                  srlw         ra, a2, s7
                  lb           a2, -1426(s6)
                  sw           s7, -366(s6)
                  ld           s9, -310(s6)
                  lh           s9, -388(s6)
                  ori          ra, a2, 851
                  divw         t0, t0, t4
                  lbu          s9, -1307(s6)
                  xori         ra, t4, -1351
                  srai         s9, s9, 12
                  add          a2, t4, s9
                  srai         s9, s7, 10
                  lbu          ra, -199(s6)
                  sraiw        s9, a2, 0
                  sh           ra, -1352(s6)
                  lw           a2, -942(s6) #end riscv_hazard_instr_stream_12
sub_2_19:         jal          t4, 10f
0:                jal          ra, 4f
1:                jal          s8, 9f
2:                jal          ra, 1b
3:                jal          t5, 7f
4:                jal          ra, 5f
5:                jal          s6, 8f
6:                jal          ra, 3b
7:                jal          a4, 2b
8:                jal          t1, 6b
9:                jal          ra, 11f
10:               jal          gp, 0b
11:               mulhsu       a3, a6, s7
                  la           a2, region_0+888 #start riscv_load_store_rand_instr_stream_3
                  lhu          t0, 194(a2)
                  lb           s10, -137(a2)
                  lbu          s3, -95(a2)
                  subw         s0, sp, t2
                  sb           s7, 162(a2)
                  lbu          t1, -79(a2)
                  lbu          s3, 132(a2)
                  lb           zero, 50(a2)
                  lw           tp, 4(a2)
                  divuw        t5, s4, a1
                  ori          t4, t3, 216
                  slli         t3, a1, 34
                  mulhsu       s8, sp, t5
                  sb           s3, 237(a2)
                  sw           zero, -44(a2)
                  or           s3, s7, s1
                  lb           zero, 139(a2)
                  lb           s6, 51(a2)
                  rem          ra, tp, s8
                  remw         s0, s8, a4
                  lbu          a7, -120(a2)
                  lb           t0, -174(a2)
                  sltiu        t4, s5, 1291
                  sltiu        tp, t2, 1655
                  lb           s7, 81(a2)
                  lb           s11, -119(a2)
                  sb           t3, 143(a2)
                  lb           t4, -173(a2)
                  lbu          s7, 251(a2)
                  srlw         s10, s2, s0
                  lh           tp, 48(a2)
                  lbu          a4, -237(a2)
                  sw           a0, 148(a2)
                  mulh         a4, t5, t2
                  lhu          a5, 70(a2)
                  sh           t6, 106(a2)
                  csrrc        t3, 0x340, zero
                  srliw        s7, a0, 6
                  sb           s0, -169(a2) #end riscv_load_store_rand_instr_stream_3
sub_2_14:         jal          t4, 4f
0:                jal          t1, 3f
1:                jal          t1, 12f
2:                jal          t1, 7f
3:                jal          ra, 9f
4:                jal          t1, 1b
5:                jal          s3, 8f
6:                jal          ra, 10f
7:                jal          ra, 11f
8:                jal          s8, 15f
9:                jal          ra, 5b
10:               jal          t1, 0b
11:               jal          t1, 13f
12:               jal          ra, 2b
13:               jal          a6, 14f
14:               jal          t1, 6b
15:               sra          s5, a6, t5
                  la           tp, region_0+67 #start riscv_load_store_rand_instr_stream_1
                  lw           t4, 241(tp)
                  divu         t4, s6, s0
                  csrrci       s1, 0x340, 3
                  lbu          s1, -24(tp)
                  sh           s7, 103(tp)
                  sltu         s4, s2, s0
                  lbu          t2, 16(tp)
                  remu         a7, t0, t2
                  sd           zero, 173(tp)
                  slti         a3, t3, 2021
                  addi         t5, a7, 1840
                  slli         s8, s3, 29
                  lb           s7, 126(tp)
                  lb           t0, 28(tp)
                  lbu          t1, 72(tp)
                  xori         zero, zero, -67
                  lbu          gp, 80(tp)
                  sraw         t1, t4, zero
                  remuw        s5, s1, ra
                  mulhu        t6, s3, tp
                  lhu          t0, 251(tp)
                  sb           s1, 195(tp)
                  subw         s6, s9, s5
                  sh           sp, 197(tp)
                  divw         zero, s4, a0
                  csrrw        t1, 0x340, sp
                  lb           a2, -24(tp)
                  sb           a7, 59(tp)
                  mul          a7, a7, a2
                  mulh         s5, ra, s0
                  lb           s0, 19(tp)
                  lw           s5, 77(tp)
                  sw           zero, 97(tp)
                  lbu          t1, -34(tp) #end riscv_load_store_rand_instr_stream_1
                  slti         s0, a2, 1344
                  ori          t6, t2, 178
                  remw         s6, s2, a5
                  srli         s0, s4, 8
                  beq          a5, s1, 11f
                  slliw        t3, tp, 18
                  csrrs        ra, 0x340, zero
                  bltu         s10, a5, 23f
                  csrrsi       a2, 0x340, 13
                  sllw         t2, a6, a6
                  slli         s7, s8, 11
11:               bgeu         gp, ra, 14f
                  divu         s6, t0, zero
                  addiw        s8, s10, 61
14:               remuw        s0, t2, a2
                  nop
                  bltu         a7, a1, 18f
                  remuw        s6, s0, s9
18:               csrrw        s6, 0x340, a4
                  or           s3, a3, s9
                  slti         s4, s10, -1606
                  csrrsi       ra, 0x340, 0
                  csrrsi       a7, 0x340, 0
23:               remu         t1, s1, a6
                  srl          t4, s8, s0
                  sll          s10, s0, t6
                  .4byte 0x00100073 # ebreak
                  sllw         gp, a6, t2
                  csrrw        s10, 0x340, s8
                  beq          a0, t1, 38f
                  bltu         a7, a1, 49f
                  divuw        a5, t4, s5
                  xori         t1, s3, 465
                  rem          s8, sp, t3
                  sub          s10, t4, zero
                  csrrci       t4, 0x340, 0
                  addw         a3, a2, a5
                  sltiu        s7, ra, -610
38:               mul          s11, s6, a3
                  csrrw        s10, 0x340, s5
                  csrrsi       t0, 0x340, 0
                  csrrwi       s1, 0x340, 3
                  csrrs        tp, 0x340, zero
                  auipc        s4, 847461
                  slti         tp, a6, -1438
                  csrrc        t2, 0x340, zero
                  beq          s5, a6, 55f
                  div          t1, s0, gp
                  sraiw        t2, s7, 27
49:               sub          t6, s0, s4
                  xori         s10, s11, 1494
                  ori          gp, t2, -1776
                  div          a0, s10, s0
                  auipc        a2, 1026638
                  csrrc        a7, 0x340, zero
55:               sraw         a0, a4, ra
                  addw         a5, s0, t5
                  srl          t3, s3, s3
                  srli         a7, s10, 20
                  mul          s8, a6, s3
                  mulw         s4, sp, s5
                  beq          t3, s4, 77f
                  sub          s0, a7, s6
                  subw         s11, s1, t0
                  slt          s7, t1, s10
                  andi         s9, a3, -1174
                  srlw         tp, zero, a0
                  xori         s3, sp, -1198
                  sraiw        s5, zero, 23
                  .4byte 0x00100073 # ebreak
                  sllw         s0, s7, s0
                  addw         t4, t5, a2
                  sraw         s1, s7, ra
                  remuw        t1, t6, s9
                  sltiu        t6, gp, 1876
                  srlw         ra, s3, s0
                  mulhsu       t3, t6, a3
77:               nop
                  srliw        t6, t0, 26
                  sll          t0, a1, t4
                  fence
                  mulw         s5, s3, a1
                  srlw         a0, a1, s6
                  bge          t2, s10, 91f
                  auipc        t4, 981901
                  sra          s10, t4, s3
                  addi         s11, a1, 1544
                  blt          zero, t5, 105f
                  xori         a0, s1, -821
                  .4byte 0x00100073 # ebreak
                  div          a7, s1, ra
91:               rem          t0, a2, a3
                  sltiu        a4, s5, 192
                  xori         t4, a5, 831
                  rem          t1, t4, s6
                  fence.i
                  slli         s1, s3, 44
                  div          s1, a4, gp
                  or           zero, tp, a2
                  bge          a4, gp, 102f
                  add          a4, sp, a1
                  nop
102:              srli         s9, ra, 30
                  and          t3, a1, gp
                  add          t1, a4, s10
105:              sraw         t2, t5, a5
                  bgeu         t0, zero, 116f
                  sub          t6, a3, a7
                  addiw        s4, t3, 835
                  sraiw        s3, t1, 23
                  .4byte 0x00100073 # ebreak
                  sraw         gp, s9, zero
                  slliw        t5, s0, 12
                  blt          s0, zero, 126f
                  srl          a2, s7, zero
                  slt          gp, s8, a3
116:              srai         t3, t2, 44
                  mulhu        gp, a2, gp
                  csrrs        a3, 0x340, zero
                  sra          a0, s1, t1
                  mulhsu       a2, s7, a6
                  beq          gp, sp, 133f
                  mulw         a3, gp, s0
                  csrrs        s10, 0x340, zero
                  blt          t2, sp, 135f
                  remw         s9, s2, a6
126:              xori         s3, s3, -940
                  mulhu        t0, s8, a1
                  csrrc        s0, 0x340, zero
                  bgeu         t6, a6, 145f
                  fence
                  sra          t1, s9, s0
                  la           a4, region_1+541 #start riscv_load_store_hazard_instr_stream_2
                  lb           s7, 49(a4)
                  lb           s3, 201(a4)
                  lbu          a3, 201(a4)
                  lb           s4, 201(a4)
                  lhu          s6, 201(a4)
                  lbu          a6, 201(a4)
                  rem          t1, t1, s11
                  lh           a2, 201(a4)
                  sb           a4, 201(a4)
                  lbu          s1, 201(a4)
                  lhu          s10, 201(a4)
                  divu         s7, s8, s11
                  sh           tp, 201(a4)
                  lhu          t1, 201(a4)
                  sb           a6, 201(a4)
                  lhu          a2, 201(a4)
                  slli         t3, s1, 29
                  sh           s11, 201(a4)
                  sh           t2, 201(a4)
                  lhu          s5, 201(a4)
                  sb           s2, 201(a4)
                  sh           tp, 201(a4)
                  mulh         t5, sp, s1
                  lhu          tp, 201(a4) #end riscv_load_store_hazard_instr_stream_2
                  srlw         s11, s8, s11
133:              srliw        a6, zero, 11
                  fence
135:              sraw         s1, t1, t1
                  slt          a6, t4, s3
                  .4byte 0x00100073 # ebreak
                  slliw        a5, t2, 10
                  srli         ra, a0, 14
                  xor          s0, t5, s4
                  bne          t3, a5, 145f
                  nop
                  mulhsu       t1, s0, a0
                  remu         t3, tp, a2
145:              csrrwi       tp, 0x340, 15
                  csrrs        a6, 0x340, zero
                  csrrs        s1, 0x340, s6
                  csrrwi       t2, 0x340, 17
                  sll          gp, t2, a1
                  add          t1, s5, a0
                  mulhsu       s1, t2, t6
                  bltu         t4, s2, 170f
                  fence.i
                  nop
                  csrrw        s0, 0x340, t6
                  sra          a3, s10, s0
                  sraw         tp, s10, t4
                  slti         t1, ra, -1066
                  csrrsi       a7, 0x340, 31
                  nop
                  csrrci       a4, 0x340, 0
                  divuw        t5, s7, s11
                  ori          s11, s1, -152
                  sltu         a4, s8, s0
                  csrrsi       t6, 0x340, 0
                  mulhsu       ra, tp, gp
                  divuw        ra, a3, a2
                  sllw         s0, a7, t2
                  addw         s7, t1, a0
170:              mul          a0, sp, a6
                  bltu         t4, s2, 183f
                  fence.i
                  bgeu         tp, s0, 189f
                  xori         s4, a5, 1290
                  csrrw        a0, 0x340, a1
                  mulw         t2, t3, s5
                  slti         gp, ra, 1928
                  slt          zero, s1, tp
                  mulw         s11, zero, s11
                  slli         s0, s1, 8
                  divw         t1, t5, s0
                  mul          zero, s1, s0
183:              slli         t3, t0, 50
                  divw         a6, t6, gp
                  divw         s0, ra, t2
                  mulhu        zero, t5, a6
                  andi         tp, t5, 828
                  slliw        t0, s3, 7
189:              sll          s1, gp, t0
                  bge          s1, t0, 202f
                  srlw         s5, s6, s6
                  sraw         s1, t3, s1
                  csrrci       s5, 0x340, 0
                  divuw        t0, a1, t4
                  csrrw        s11, 0x340, t4
                  beq          s10, sp, 208f
                  xor          s9, zero, ra
                  csrrs        zero, 0x340, zero
                  mulh         a5, a6, a2
                  csrrc        tp, 0x340, s8
                  sra          t6, s10, a0
202:              sraw         s8, s8, gp
                  slti         s9, t4, -684
                  mul          t4, s10, s0
                  sll          a4, a4, s5
                  srli         s4, s11, 13
                  xori         a5, zero, 260
208:              addiw        s11, t2, -365
                  sra          s5, t3, t5
                  slli         a0, a0, 0
                  beq          s5, sp, 229f
                  remuw        s3, a5, a3
                  beq          t6, s6, 219f
                  divuw        s9, tp, t0
                  mul          t3, t3, a1
                  blt          t5, t4, 223f
                  sraiw        t2, t4, 30
                  bltu         t1, a4, 222f
219:              srli         t2, t5, 57
                  srai         s6, a6, 20
                  slliw        s6, a5, 24
222:              csrrsi       tp, 0x340, 1
223:              slt          s8, t2, a6
                  sub          s6, s0, s8
                  csrrw        t0, 0x340, s5
                  divu         s11, s1, sp
                  bge          a2, t3, 235f
                  slliw        a0, s2, 10
229:              .4byte 0x00100073 # ebreak
                  sltiu        s4, t4, -130
                  slt          t5, s11, t2
                  .4byte 0x00100073 # ebreak
                  andi         s7, t3, -429
                  sllw         gp, s2, t0
235:              fence.i
                  .4byte 0x00100073 # ebreak
                  rem          s0, t5, s7
                  beq          a5, a7, 251f
                  andi         s8, a1, -1040
                  mulw         t6, s7, s7
                  bge          t5, sp, 252f
                  srli         s3, s11, 35
                  andi         a6, a6, -58
                  bge          t4, t4, 248f
                  sraiw        s7, s3, 8
                  slt          zero, s4, s9
                  slti         s5, s4, -1254
248:              fence.i
                  bne          s1, a0, 267f
                  slliw        ra, t1, 11
251:              bgeu         a0, s1, 253f
252:              addw         zero, s2, ra
253:              mul          s7, sp, t3
                  mulhsu       t0, a4, t5
                  blt          a7, tp, 259f
                  bltu         t0, s11, 272f
                  srl          s1, gp, s2
                  slt          a7, a4, s3
259:              xor          s7, s1, zero
                  slliw        s10, a5, 29
                  nop
                  addiw        t3, a2, -48
                  blt          t5, s5, 270f
                  mulhsu       zero, t4, t2
                  divw         s5, s10, t1
                  xor          a6, t1, ra
267:              addw         s11, s11, s2
                  addw         t2, s6, t6
                  mulhu        s11, t0, a1
270:              subw         zero, t1, tp
                  add          a2, s1, a4
272:              sltu         s7, s1, t3
                  sub          s9, t0, t6
                  csrrci       a5, 0x340, 9
                  addi         ra, zero, 1499
                  slt          t5, s11, a4
                  sll          a4, a7, a1
                  srliw        s8, gp, 10
                  ori          t5, s1, -1873
                  csrrwi       s4, 0x340, 25
                  remu         t2, s10, s5
                  srli         s9, s1, 22
                  slli         a0, s6, 11
                  remw         a6, s0, s1
                  mulhsu       ra, a3, s8
                  csrrsi       t2, 0x340, 11
                  ori          t6, ra, 1066
                  mulhsu       a2, a5, s4
                  csrrsi       t5, 0x340, 16
                  .4byte 0x00100073 # ebreak
                  divu         t6, sp, a2
                  srlw         s8, a0, a0
                  mulhsu       s6, t6, s4
                  slli         t0, s3, 0
                  sllw         t2, s9, s11
                  csrrwi       t6, 0x340, 1
                  auipc        t3, 631935
                  bne          a1, t5, 311f
                  divu         ra, t2, ra
                  addw         s0, s9, t2
                  addiw        s7, t5, 240
                  divu         a2, a1, s6
                  divw         t4, t4, s11
                  fence.i
                  xor          t4, s1, s7
                  lui          t5, 1012632
                  csrrsi       s3, 0x340, 0
                  sll          s8, a1, t5
                  divw         s3, s3, a4
                  csrrc        tp, 0x340, s11
311:              and          t4, s1, gp
                  divw         s7, a3, t6
                  csrrs        a2, 0x340, zero
                  csrrsi       gp, 0x340, 0
                  fence.i
                  divu         s0, gp, s11
                  fence.i
                  xori         t5, t5, -1635
                  csrrc        zero, 0x340, zero
                  slli         a4, tp, 51
                  sltiu        a4, zero, 1856
                  bge          tp, a7, 332f
                  srliw        t2, a3, 10
                  csrrwi       zero, 0x340, 21
                  addi         t0, s10, -1654
                  csrrw        a0, 0x340, gp
                  srli         s0, s8, 58
                  .4byte 0x00100073 # ebreak
                  sraiw        t5, a2, 20
                  xor          a4, a0, s2
                  add          t3, a1, s8
332:              div          s5, t4, t0
                  or           zero, s0, s4
                  mulw         s9, a2, t5
                  remuw        s10, t6, t6
                  and          s0, s1, zero
                  bne          s11, s10, 350f
                  srliw        s6, t0, 31
                  addw         a4, s11, t3
                  csrrw        t6, 0x340, a4
                  fence.i
                  csrrci       a0, 0x340, 14
                  addi         a0, s4, -1628
                  csrrs        a5, 0x340, zero
                  divu         t5, t5, a1
                  slliw        t5, s10, 22
                  srai         t2, a0, 21
                  srliw        s3, s1, 1
                  csrrc        t1, 0x340, a7
350:              remu         a2, t4, s11
                  addi         t1, a1, -877
                  remu         t4, a1, s8
                  ori          s5, t0, 1734
                  addiw        s8, tp, -1191
                  bltu         a6, a1, 358f
                  csrrwi       s11, 0x340, 7
                  fence.i
358:              add          s1, s2, gp
                  fence
                  bne          t5, s11, 367f
                  addi         a7, s4, -1808
                  bge          s5, sp, 380f
                  sltu         zero, s7, a2
                  sub          s1, t4, t4
                  mulh         s6, sp, t4
                  sraw         s11, s9, t0
367:              add          s4, a2, t4
                  slti         zero, s10, -18
                  bltu         a6, s10, 381f
                  srai         t3, a1, 4
                  addiw        a5, a2, 291
                  csrrsi       s5, 0x340, 0
                  xori         a7, a7, -1371
                  srli         t1, s4, 56
                  srl          s8, zero, a3
                  srl          s0, a6, s3
                  remw         s4, a2, sp
                  div          s0, sp, s10
                  andi         tp, a4, -1528
380:              addi         t3, a4, -1904
381:              mulh         a4, t1, s8
                  sltiu        s4, s6, 453
                  bne          a0, s6, 401f
                  csrrwi       a0, 0x340, 10
                  srlw         t4, a3, a3
                  bge          ra, t4, 398f
                  sraw         s0, t5, a4
                  xori         s11, a6, 651
                  sra          s8, s3, a1
                  ori          a3, tp, -310
                  .4byte 0x00100073 # ebreak
                  csrrc        s3, 0x340, zero
                  sraw         a3, a3, t5
                  addw         t1, t0, a3
                  sltu         t5, s3, a1
                  sltu         zero, s4, ra
                  slti         s7, t6, -1907
398:              divu         t0, zero, s4
                  srliw        t3, a7, 6
                  mulw         tp, s7, t1
401:              sub          a6, tp, a3
                  ori          a0, s7, 839
                  xor          s5, t2, s10
                  mulh         t0, sp, a7
                  div          zero, gp, ra
                  auipc        s4, 1032085
                  slli         s11, tp, 10
                  lui          s10, 1047035
                  sra          s1, s5, t0
                  sll          a2, a6, s11
                  divu         t0, s1, a0
                  and          s8, s1, a2
                  slt          t6, s0, a6
                  rem          t0, a1, s0
                  srl          s1, t2, a2
                  sll          s10, s6, s6
                  sllw         s10, t6, s9
                  or           a2, t2, s5
                  srliw        s7, s7, 11
                  or           a4, ra, s0
                  addw         a2, sp, s10
                  or           t6, t0, tp
                  csrrc        tp, 0x340, a2
                  or           s9, t3, zero
                  csrrc        a4, 0x340, zero
                  fence.i
                  srl          a2, sp, s10
                  div          a7, s11, a7
                  remw         s0, s9, s10
                  and          s7, s3, t5
                  sub          s8, t0, s10
                  sltu         a0, t4, s8
                  sll          s9, a1, s4
                  addw         t0, s4, a2
                  sraiw        t2, s1, 19
                  bgeu         a7, tp, 439f
                  auipc        s8, 720232
                  addw         a0, ra, a0
439:              remu         gp, zero, s1
                  la           a5, region_0+1624 #start load_store_instr_stream_2
                  sb           a1, 15(a5)
                  la           t3, region_0+1419 #start load_store_instr_stream_0
                  la           s3, region_0+1299 #start load_store_instr_stream_1
                  lb           t1, -13(a5)
                  sb           a6, 7(a5)
                  lhu          s10, -7(s3)
                  lhu          a6, 63(t3)
                  sh           a5, 5(s3)
                  lbu          a0, 41(t3)
                  lb           gp, 8(a5)
                  lbu          s1, -11(s3)
                  lb           a2, -7(a5)
                  lbu          a2, -58(t3)
                  lhu          a4, -47(t3)
                  sb           t0, -16(s3)
                  lb           s5, 13(a5)
                  lb           s1, -13(a5)
                  lb           a0, -12(s3) #end load_store_instr_stream_1
                  lhu          s11, 10(a5)
                  sw           sp, 4(a5) #end load_store_instr_stream_2
                  lbu          s10, 57(t3) #end load_store_instr_stream_0
                  rem          t3, a5, s3
                  bgeu         s6, s1, 452f
                  addiw        t2, sp, 793
                  blt          s7, t3, 455f
                  remu         tp, t3, s2
                  remw         s4, s9, s8
                  srl          s8, s0, a2
                  addiw        t4, t2, 1869
                  sraiw        s6, a1, 3
                  srlw         s9, sp, a1
                  mulhu        s3, sp, s7
                  slliw        s0, a2, 30
452:              sraw         ra, s0, s11
                  addw         a3, s6, s4
                  srai         s8, s2, 45
455:              mul          s8, gp, s2
                  blt          a4, a7, 464f
                  srlw         t2, a5, a0
                  bgeu         a4, s6, 470f
                  srai         s3, s7, 56
                  sraw         s4, s6, t0
                  sraiw        t0, a2, 30
                  srlw         s9, s8, sp
                  srliw        a7, s10, 15
464:              bge          s9, a2, 475f
                  addi         s9, t3, 1673
                  mulw         s11, s1, s8
                  remuw        a0, tp, t3
                  remu         t2, s3, s1
                  sltu         t2, ra, s9
470:              bge          a3, s10, 479f
                  and          s6, a0, sp
                  beq          a3, s2, 476f
                  remuw        ra, tp, a7
                  divuw        s11, ra, sp
475:              sll          s11, s5, t4
476:              sra          a6, s4, s2
                  sraiw        t3, t2, 0
                  remuw        t4, a5, s7
479:              div          a3, t4, a7
                  ori          t5, t4, 1600
                  sltiu        a2, s9, 1836
                  slli         t1, s9, 41
                  csrrci       s4, 0x340, 21
                  csrrsi       t4, 0x340, 0
                  addw         a6, gp, zero
                  addiw        ra, tp, 676
                  sub          s10, s2, a0
                  sllw         a6, tp, s10
                  divu         t2, gp, s3
                  srai         t2, a4, 41
                  subw         s10, t4, a6
                  remu         t4, a3, s3
                  slti         a4, a0, 1126
                  sll          ra, ra, s11
                  bne          t2, t1, 504f
                  xor          s0, t3, a3
                  srli         s6, t4, 39
                  csrrc        s1, 0x340, s1
                  csrrsi       s10, 0x340, 0
                  add          a0, s7, t6
                  mul          a3, a7, sp
                  addiw        s6, a6, 870
                  csrrsi       t0, 0x340, 10
504:              lui          s4, 995650
                  sraw         gp, a6, s5
                  rem          s5, s11, a1
                  csrrc        a2, 0x340, a4
                  bne          s6, a5, 516f
                  addi         s0, s2, 730
                  div          s3, t5, s6
                  csrrsi       s6, 0x340, 0
                  slliw        a5, a4, 5
                  remu         s6, s7, sp
                  mul          t1, t3, t6
                  addiw        a0, a3, 1327
516:              nop
                  csrrci       t2, 0x340, 0
                  ori          tp, s10, -799
                  mulhu        s1, a7, s7
                  rem          a6, t5, s9
                  slliw        s6, s11, 13
                  sraiw        t6, tp, 19
                  or           t6, s6, s6
                  fence.i
                  bge          sp, a7, 544f
                  sltu         a7, a1, t0
                  csrrsi       t3, 0x340, 0
                  remu         s9, tp, gp
                  lui          t0, 1048447
                  sltiu        t5, a2, 1548
                  sll          s10, s9, a6
                  sltu         t0, s2, a7
                  csrrs        s8, 0x340, zero
                  addiw        ra, s6, 1330
                  csrrs        a5, 0x340, a0
                  csrrci       ra, 0x340, 14
                  sltu         gp, a2, a5
                  sraw         t2, s3, ra
                  remu         gp, s10, t0
                  .4byte 0x00100073 # ebreak
                  slt          t1, s9, t1
                  blt          sp, gp, 558f
                  sllw         tp, t0, zero
544:              fence.i
                  csrrc        s0, 0x340, zero
                  nop
                  mul          s1, a4, a7
                  sra          a2, a7, s6
                  beq          sp, a6, 565f
                  srl          a2, t3, gp
                  addi         t2, s3, 664
                  slt          s3, a3, sp
                  nop
                  srlw         tp, s7, zero
                  beq          s5, a6, 561f
                  sub          a2, t0, a7
                  csrrsi       s6, 0x340, 2
558:              srlw         t0, a4, zero
                  mulhsu       a3, t3, s10
                  subw         s8, a5, sp
561:              divu         s1, zero, a1
                  xori         t1, t4, 1370
                  div          a6, t5, a0
                  srai         a2, s11, 31
565:              nop
                  div          s4, a5, s0
                  fence.i
                  slt          s1, zero, s10
                  bgeu         a5, s3, 573f
                  or           t2, a0, s8
                  and          a0, s10, a5
                  xori         s10, a7, 1695
573:              sllw         t6, s10, t2
                  addw         s3, s11, s7
                  csrrs        s10, 0x340, t2
                  slti         a5, t6, 804
                  sltiu        t6, t6, -563
                  fence.i
                  csrrs        a6, 0x340, a6
                  csrrs        t6, 0x340, a5
                  sltiu        s10, s1, -931
                  addw         s6, t0, s0
                  subw         t1, tp, t1
                  csrrw        s4, 0x340, gp
                  csrrc        tp, 0x340, t1
                  .4byte 0x00100073 # ebreak
                  mulw         s3, t3, a3
                  blt          s10, a4, 604f
                  xor          s11, a3, t2
                  lui          a5, 996619
                  add          s7, s0, t1
                  srli         a4, a0, 40
                  sltu         s7, ra, s10
                  bgeu         t6, s2, 607f
                  slliw        s3, a2, 25
                  csrrsi       s8, 0x340, 15
                  csrrs        t0, 0x340, t0
                  or           a6, s0, t4
                  srl          s3, zero, a5
                  srliw        s0, t3, 12
                  bne          t2, t1, 604f
                  mulh         s5, t2, ra
                  andi         t3, s1, 282
604:              blt          a4, t1, 622f
                  mul          s0, s6, t1
                  rem          a4, t3, a7
607:              xori         a2, s5, 1813
                  csrrw        zero, 0x340, s0
                  blt          t0, gp, 612f
                  div          s7, t0, s11
                  .4byte 0x00100073 # ebreak
612:              sltu         t3, gp, a2
                  divu         a2, a5, s1
                  fence
                  srli         s7, a4, 40
                  remuw        t0, t2, s0
                  bgeu         a0, s0, 625f
                  subw         a2, s3, s2
                  sll          t1, t2, s2
                  slli         t4, s7, 35
                  csrrwi       a6, 0x340, 24
622:              srlw         s11, t6, s2
                  nop
                  or           tp, s8, sp
625:              addw         s10, s4, s2
                  sra          s9, s3, sp
                  slt          s4, t2, s9
                  mulhu        a0, s9, t1
                  srl          s7, a2, s10
                  mulhsu       a5, t3, s3
                  srlw         s11, a5, t1
                  slli         s11, a0, 18
                  mulhu        s4, t3, a3
                  blt          t5, t2, 638f
                  csrrs        gp, 0x340, s3
                  srl          a6, s8, s1
                  sraiw        a2, s7, 28
638:              xori         t4, s4, -286
                  sub          s11, s9, gp
                  xori         gp, s5, -1161
                  srai         s8, s11, 49
                  beq          a7, tp, 654f
                  or           s6, ra, a2
                  csrrci       s6, 0x340, 18
                  slliw        a7, tp, 12
                  rem          a5, a0, zero
                  srai         a5, s2, 38
                  sraw         zero, t5, ra
                  srai         t3, a1, 58
                  divw         s11, a5, t4
                  addw         s3, s2, a0
                  sraw         ra, t2, s2
                  lui          s7, 1047823
654:              sltu         a3, s8, gp
                  slli         a0, s1, 45
                  bltu         t2, s9, 663f
                  srlw         s0, tp, s2
                  remu         a3, a5, s7
                  sll          t3, s7, a4
                  sltu         a7, ra, sp
                  sll          t4, a4, a3
                  or           s8, a7, a0
663:              auipc        t2, 1008350
                  srlw         s1, s9, t3
                  sltiu        s8, a6, 1061
                  csrrwi       s3, 0x340, 12
                  div          s8, a4, s7
                  nop
                  srai         a3, a3, 40
                  ori          s9, s6, 938
                  bge          t3, a1, 675f
                  srai         t4, s0, 38
                  slti         t2, tp, 1011
                  andi         s7, s9, 392
675:              sub          t1, a2, a1
                  slt          tp, s0, s6
                  ori          s9, a1, 1558
                  divu         t1, s10, s7
                  mulhu        a2, zero, s6
                  xor          s5, a3, s0
                  mulw         a4, a1, s3
                  add          s9, s4, s11
                  div          s6, a6, a6
                  mulhu        ra, s5, s10
                  lui          a2, 964995
                  mulhsu       s6, a4, t1
                  remu         t2, t1, s0
                  bgeu         a6, s6, 692f
                  bge          gp, a0, 701f
                  or           s5, s5, a0
                  or           a3, a0, t4
692:              subw         tp, s11, s6
                  csrrwi       zero, 0x340, 14
                  bge          a7, a6, 696f
                  .4byte 0x00100073 # ebreak
696:              addi         s0, s10, 134
                  sll          s0, t0, a1
                  mul          t0, t3, t6
                  ori          t3, s1, 690
                  remuw        t4, tp, s2
701:              csrrsi       s1, 0x340, 0
                  mulhu        s9, s8, sp
                  addi         a7, a4, -1099
                  lui          tp, 740544
                  remuw        a6, s7, s11
                  xori         t0, zero, -724
                  nop
                  rem          t3, s9, ra
                  slli         zero, t3, 29
                  sllw         a7, t5, zero
                  remw         s0, s3, s5
                  lui          t5, 775109
                  mulhsu       a2, sp, s6
                  sllw         t0, s1, a1
                  sllw         t0, a1, a0
                  mulh         t6, a7, t5
                  or           s3, a7, zero
                  and          a3, s1, t0
                  srl          zero, a3, t0
                  slliw        ra, s10, 14
                  add          a7, a0, ra
                  remw         s9, s8, a4
                  sll          a4, a2, ra
                  srl          s10, a1, sp
                  srl          t4, a2, s7
                  addiw        s11, t5, -1314
                  beq          s9, sp, 743f
                  sll          zero, s0, ra
                  beq          s5, s9, 741f
                  addiw        a6, t2, -930
                  srliw        s6, s4, 25
                  or           a5, s0, t5
                  mul          t3, s0, t1
                  sll          s8, t2, t5
                  bge          s2, a0, 754f
                  nop
                  and          a5, s2, a4
                  mulh         s6, a1, t3
                  fence.i
                  .4byte 0x00100073 # ebreak
741:              xori         a3, a5, -811
                  slti         a2, t0, 1622
743:              beq          s1, a1, 749f
                  rem          s0, s6, a6
                  remuw        a4, a0, s9
                  csrrwi       tp, 0x340, 0
                  slt          a0, s7, t1
                  nop
749:              div          t5, s8, zero
                  andi         t6, t6, -1452
                  sllw         a7, t5, s8
                  sraiw        a3, t6, 20
                  srli         s0, a6, 60
754:              beq          a2, s3, 765f
                  slli         a2, a7, 11
                  srl          t1, a5, t6
                  ori          s5, a6, -1328
                  addiw        a2, s8, -1280
                  mulw         a5, t1, sp
                  sra          t3, sp, s6
                  sllw         a2, t1, a0
                  divu         s6, s0, s6
                  beq          tp, zero, 772f
                  xori         s1, s9, 265
765:              csrrwi       s9, 0x340, 0
                  csrrc        s10, 0x340, zero
                  srliw        s3, t3, 10
                  srl          s4, gp, a1
                  divu         tp, t3, s6
                  blt          s6, a0, 781f
                  csrrwi       t0, 0x340, 9
772:              div          s10, s3, t2
                  rem          s7, sp, t3
                  bltu         s8, t3, 783f
                  mulhu        tp, a5, s6
                  add          s11, a3, zero
                  div          t4, t4, a7
                  mulhu        t5, a3, a6
                  slliw        t3, s4, 7
                  mulw         t6, s0, t4
781:              mulh         s10, s9, s6
                  mul          s1, s11, s1
783:              addw         t6, t4, sp
                  bge          a5, s7, 797f
                  mulw         a7, a0, s10
                  csrrci       t3, 0x340, 29
                  slt          s11, a7, s8
                  mulhu        s6, a3, t6
                  csrrwi       s3, 0x340, 5
                  mul          t6, zero, s5
                  rem          s8, gp, s5
                  blt          a2, t4, 804f
                  auipc        s10, 914104
                  mulh         s8, s0, s8
                  mul          s11, a5, s8
                  or           s3, t4, zero
797:              mulhu        ra, s0, a4
                  slli         t3, a7, 20
                  sltu         zero, tp, tp
                  slt          s6, a7, gp
                  lui          a7, 675939
                  auipc        a5, 374508
                  xori         gp, s1, 180
804:              bltu         s2, t6, 820f
                  nop
                  and          s3, s6, s4
                  srl          s11, gp, a6
                  remuw        a3, s6, s6
                  mulh         gp, t4, a2
                  slti         s1, a2, 1165
                  rem          tp, s10, s8
                  sraiw        s11, s3, 25
                  div          t5, s10, a7
                  addw         s3, tp, s10
                  sltu         zero, t4, t4
                  or           a6, s5, t5
                  sll          zero, t3, s0
                  sltiu        a6, a6, 11
                  addi         t5, t0, -1288
820:              sra          s3, s7, a3
                  xori         s0, a6, -1773
                  addw         a4, s10, s7
                  remuw        a0, s4, t5
                  sltu         t2, s4, a4
                  mulhsu       a6, s0, ra
                  ori          s9, s4, -906
                  blt          a7, a6, 845f
                  beq          a6, t3, 838f
                  subw         s6, ra, a6
                  srli         s3, s4, 31
                  addw         s3, t4, t6
                  mulw         a6, ra, s5
                  .4byte 0x00100073 # ebreak
                  mulw         t4, ra, tp
                  subw         a4, t4, s6
                  sltiu        t4, ra, -1209
                  andi         gp, gp, 1204
838:              or           s5, s11, t0
                  or           t3, s0, s3
                  addi         s6, a0, 1379
                  rem          zero, a4, a4
                  lui          s3, 785909
                  blt          s4, s8, 859f
                  nop
845:              mul          s10, t0, t3
                  csrrsi       t2, 0x340, 0
                  csrrwi       zero, 0x340, 29
                  .4byte 0x00100073 # ebreak
                  fence.i
                  remw         a3, t1, ra
                  csrrw        a2, 0x340, a4
                  nop
                  sltiu        s3, t5, -819
                  subw         a6, a3, gp
                  csrrsi       s7, 0x340, 0
                  lui          s11, 833506
                  csrrs        a2, 0x340, zero
                  slli         t5, a4, 63
859:              srliw        a5, t3, 9
                  sltu         a2, a0, sp
                  sltu         t0, t5, a2
                  remw         a0, s9, a7
                  slti         t0, s2, -652
                  sll          t2, a3, a5
                  mulw         a2, s4, a2
                  slti         s9, s4, 1926
                  divu         ra, a1, a2
                  ori          a5, t3, -1563
                  fence
                  addi         t4, t0, 1501
                  sra          a4, t2, s11
                  sltu         s1, a4, s10
                  remu         a2, s2, ra
                  fence
                  bltu         t6, ra, 883f
                  sraiw        s5, t6, 18
                  divw         a5, s8, sp
                  srliw        t4, tp, 16
                  bgeu         s1, a1, 897f
                  bltu         a2, s2, 896f
                  sllw         s9, a4, s3
                  fence.i
883:              remw         ra, t2, zero
                  sll          s1, s5, zero
                  sraiw        t5, a5, 2
                  divuw        a3, s7, t0
                  sraw         t1, tp, t5
                  sllw         gp, ra, s2
                  mulw         s9, s0, s10
                  csrrwi       s8, 0x340, 0
                  sll          gp, t1, s4
                  beq          s5, s5, 899f
                  mulhu        s11, a3, t3
                  fence
                  div          s11, t1, s2
896:              blt          s6, t6, 908f
897:              fence.i
                  beq          a1, s1, 916f
899:              auipc        t0, 1004925
                  sraw         a0, zero, a6
                  srl          a5, gp, s2
                  srl          s5, sp, sp
                  csrrsi       s10, 0x340, 0
                  or           s10, s9, t1
                  add          a7, gp, a5
                  addi         s7, s3, 1731
                  fence
908:              srai         a6, gp, 14
                  bge          s5, t0, 913f
                  slti         s1, t0, 72
                  mulhu        ra, s1, s5
                  div          s4, tp, s8
913:              sltiu        tp, s3, 1199
                  nop
                  beq          t6, t1, 928f
916:              slliw        s7, a2, 10
                  mulhsu       t2, s3, t5
                  sraiw        s7, a1, 14
                  xori         s6, s7, -417
                  addiw        s10, s3, 1492
                  srlw         t5, t4, s0
                  la           s0, region_1+875 #start load_store_instr_stream_3
                  la           ra, region_1+584 #start load_store_instr_stream_4
                  la           t2, region_1+309 #start load_store_instr_stream_2
                  lw           s10, 1248(ra)
                  lbu          a4, 1123(ra)
                  lbu          t5, -2(t2)
                  lbu          gp, 1275(ra)
                  la           s7, region_1+205 #start load_store_instr_stream_1
                  lbu          s6, -440(ra)
                  la           s5, region_1+561 #start load_store_instr_stream_0
                  lbu          a7, -8(t2)
                  sb           gp, 555(s7)
                  sb           s0, 1132(ra)
                  lb           a5, 1(t2)
                  sb           a5, 52(s5)
                  lw           s3, -61(s5)
                  lbu          s4, 234(s0)
                  lb           a0, 12(t2)
                  lwu          s9, -83(s0)
                  lb           s3, -37(s5)
                  sh           a4, 1173(s7)
                  lh           s8, 59(s0)
                  sd           t2, 808(ra)
                  sb           a0, -14(t2)
                  lh           a0, 680(ra)
                  lhu          s9, -59(s5)
                  lb           tp, 198(s0)
                  lbu          zero, -6(t2)
                  lb           t5, 582(s7)
                  lh           a0, 11(t2)
                  lh           t0, -221(s0)
                  sb           s5, 638(ra)
                  lb           zero, 4(s5)
                  lbu          tp, 12(s0)
                  lbu          t4, 1546(s7)
                  sb           ra, 54(s0)
                  lb           s3, 24(s7)
                  lbu          a3, -7(t2)
                  lh           a6, -37(s0)
                  sb           t1, -11(s5)
                  sb           s8, 1137(s7)
                  sd           s6, -179(s0)
                  lbu          t6, -2(t2)
                  lbu          a4, -439(ra)
                  lbu          s10, 221(s7) #end load_store_instr_stream_1
                  sh           s7, -11(t2) #end load_store_instr_stream_2
                  lhu          gp, 588(ra) #end load_store_instr_stream_4
                  lb           gp, 207(s0) #end load_store_instr_stream_3
                  sb           s5, -30(s5) #end load_store_instr_stream_0
                  mulhsu       s11, t4, t0
                  sltu         s4, gp, t0
                  csrrci       tp, 0x340, 0
                  csrrw        t3, 0x340, ra
                  andi         s0, s1, 234
                  subw         ra, t5, t6
928:              subw         s3, s3, t2
                  bltu         s0, s6, 945f
                  mul          a2, a4, s6
                  csrrwi       a0, 0x340, 22
                  fence.i
                  nop
                  lui          s11, 1044940
                  remw         s8, s2, s1
                  nop
                  mulhsu       a3, s3, gp
                  csrrw        s9, 0x340, s0
                  csrrci       ra, 0x340, 1
                  beq          s7, t6, 946f
                  sllw         a0, t6, tp
                  bne          s4, t0, 950f
                  lui          s7, 189922
                  slt          s7, a2, s1
945:              sltiu        s11, s10, -1457
946:              or           zero, t5, a3
                  beq          a1, a0, 963f
                  ori          s10, s9, 477
                  addw         s11, t1, s9
950:              mulh         a3, a3, s9
                  divu         s1, t0, t5
                  srli         t2, s4, 37
                  .4byte 0x00100073 # ebreak
                  nop
                  or           s1, a2, s2
                  csrrw        t4, 0x340, t6
                  addw         s1, t5, tp
                  and          a3, s4, s10
                  slli         a3, a4, 8
                  csrrwi       a4, 0x340, 22
                  bne          a4, ra, 980f
                  .4byte 0x00100073 # ebreak
963:              sraw         s1, s0, sp
                  remu         a3, a3, tp
                  slti         s4, s1, 1931
                  sra          gp, t3, s1
                  mul          t1, t3, a3
                  bltu         t3, sp, 976f
                  csrrsi       a3, 0x340, 14
                  xor          a2, a1, t0
                  subw         s8, tp, t0
                  slti         s4, s6, 1045
                  remw         a5, a7, s6
                  divw         s8, s8, t2
                  mulw         s10, zero, a1
976:              and          ra, s3, s1
                  bgeu         a6, a4, 981f
                  .4byte 0x00100073 # ebreak
                  mulhsu       t2, s8, a1
980:              auipc        s10, 979925
981:              subw         a6, t4, s8
                  divuw        t5, t0, sp
                  srai         s6, s2, 23
                  bltu         s2, a7, 987f
                  auipc        a0, 498231
                  rem          s4, s6, s10
987:              nop
                  la           s9, region_1+305 #start load_store_instr_stream_3
                  la           a0, region_1+201 #start load_store_instr_stream_2
                  la           s5, region_1+1571 #start load_store_instr_stream_4
                  la           a7, region_1+769 #start load_store_instr_stream_0
                  sb           a6, -57(s5)
                  lb           tp, -33(a7)
                  lbu          s3, 552(s9)
                  lbu          s10, 33(a0)
                  lbu          a4, -64(s5)
                  la           a3, region_1+1850 #start load_store_instr_stream_1
                  lh           s8, 2(a3)
                  lh           t0, -79(a0)
                  lh           t1, 29(a7)
                  lhu          s8, -143(a0)
                  lb           a6, 363(s9)
                  lbu          t6, 15(s5)
                  ld           a2, 62(a3)
                  lh           s0, 285(s9)
                  lb           a2, 2(a3)
                  lb           s8, 30(a7)
                  sb           s7, 282(s9)
                  lb           s11, -23(a7)
                  sh           t4, -155(a0)
                  lb           s7, 63(a3)
                  sh           s9, 48(a3) #end load_store_instr_stream_1
                  lb           gp, -48(a0)
                  lw           s1, 131(a0) #end load_store_instr_stream_2
                  sh           s7, 677(s9) #end load_store_instr_stream_3
                  lh           t5, 17(s5)
                  lb           a6, 40(s5) #end load_store_instr_stream_4
                  sb           a1, -16(a7) #end load_store_instr_stream_0
                  and          s7, a4, s10
                  mulw         t5, t3, s7
                  auipc        tp, 980154
                  divuw        t5, s4, t4
                  and          gp, s6, sp
                  csrrw        zero, 0x340, s11
                  subw         t6, tp, ra
                  blt          t6, t0, 1013f
                  srli         t5, s5, 43
                  slti         a3, gp, -222
                  rem          t4, a2, t1
                  csrrci       t1, 0x340, 9
                  or           t3, a3, a2
                  div          a3, a7, t4
                  auipc        a0, 587924
                  mul          s1, t5, a4
                  sraw         s3, t4, s7
                  srl          t0, a5, tp
                  sll          a5, ra, t4
                  subw         t0, s8, t3
                  ori          s8, t2, -441
                  divu         t1, s10, s4
                  mul          a4, t5, s7
                  sltu         t1, s8, gp
                  fence
1013:             addw         a6, s3, tp
                  srai         a3, t4, 1
                  mulh         s3, a1, s7
                  addw         s11, a6, s10
                  mulw         t0, s7, t6
                  csrrw        t6, 0x340, t2
                  auipc        tp, 848053
                  sub          t6, t4, s10
                  srlw         t5, t1, s8
                  sub          s7, t5, s4
                  csrrsi       t2, 0x340, 31
                  srl          s4, tp, t0
                  ori          s4, tp, -519
                  csrrw        a3, 0x340, s0
                  divw         a3, a3, zero
                  andi         gp, s7, 343
                  addi         t6, s5, -1491
                  csrrs        t0, 0x340, a0
                  ori          t6, zero, 1303
                  csrrci       tp, 0x340, 0
                  divu         s11, t0, s5
                  sra          t2, t0, s6
                  srliw        a2, a3, 15
                  divuw        s0, t3, a1
                  fence.i
                  subw         s6, a2, a5
                  mulh         s5, s0, t1
                  csrrwi       a4, 0x340, 28
                  slt          a6, t1, a2
                  rem          s5, t6, s2
                  rem          s9, s8, s7
                  csrrwi       s9, 0x340, 1
                  csrrwi       zero, 0x340, 0
                  rem          t3, a0, t1
                  addi         s1, zero, -1 #init loop 0 counter
                  addi         a5, zero, -3 #init loop 0 limit
                  divuw        a3, s4, zero
sub_2_58_0_t:     nop
                  addi         s1, s1, -7 #update loop 0 counter
                  remw         s4, t3, tp
                  bge          s1, a5, sub_2_58_0_t #branch for loop 0
                  remuw        t1, a7, s10
                  andi         a7, a6, 599
                  xori         t6, s6, -1651
                  divu         t3, s6, zero
                  .4byte 0x00100073 # ebreak
                  csrrwi       ra, 0x340, 1
                  sraw         gp, s6, t6
                  sub          s1, t4, s0
                  blt          s3, t1, 1065f
                  mul          s10, t3, s6
                  sra          a3, t5, s11
                  slliw        a2, a4, 9
                  nop
                  mulhu        s3, s6, s1
                  bge          s10, s5, 1063f
                  slti         t1, s3, -1489
                  csrrw        a0, 0x340, sp
1063:             mulw         s11, s7, s4
                  divu         s9, sp, s1
1065:             sllw         ra, s5, t5
                  mulhsu       t6, t2, s1
                  slliw        t0, t3, 29
                  sllw         s4, a5, s3
                  addiw        s10, t5, -1206
                  csrrw        s3, 0x340, a2
                  add          a0, t2, t3
                  slti         a5, t3, 399
                  slli         s0, s3, 62
                  mul          t2, zero, s5
                  addi         a5, s4, -1160
                  add          a4, a6, t6
                  csrrwi       a4, 0x340, 7
                  div          s3, a3, s9
                  sltu         gp, s11, t1
                  fence.i
                  csrrsi       a2, 0x340, 0
                  sltu         s9, t5, tp
                  slti         t6, a4, 708
                  .4byte 0x00100073 # ebreak
                  and          s3, a1, t3
                  sraiw        tp, s8, 8
                  csrrci       a3, 0x340, 0
                  nop
                  srliw        s8, s11, 19
                  slli         a5, s8, 17
                  divuw        a2, s3, s2
                  srai         a3, t2, 28
                  srai         t0, a6, 51
                  sllw         a6, a6, s9
                  sltu         s5, t1, s9
                  xor          a2, a6, s0
                  addiw        s10, s8, -1865
                  bne          s11, gp, 1110f
                  remu         s7, s11, a4
                  mulw         s10, s0, t1
                  csrrsi       s11, 0x340, 0
                  blt          s9, s3, 1120f
                  subw         t3, a6, a4
                  auipc        s5, 1026197
                  sltiu        a4, a7, -1912
                  .4byte 0x00100073 # ebreak
                  bge          a2, ra, 1109f
                  addiw        a2, t2, 1089
1109:             mulhsu       s0, s1, s11
1110:             remw         s3, a6, s11
                  div          a2, s3, s8
                  sltu         zero, gp, gp
                  sraw         a3, s3, zero
                  csrrc        t1, 0x340, zero
                  sra          s4, s6, gp
                  ori          a4, t3, 52
                  addiw        s0, s9, 788
                  andi         t4, gp, -400
                  srl          a5, ra, a4
1120:             csrrs        t6, 0x340, zero
                  addiw        a6, gp, 1426
                  srliw        ra, ra, 16
                  csrrci       a7, 0x340, 20
                  sraiw        a6, s7, 28
                  xor          s9, a4, t1
                  sltiu        s9, a5, -746
                  srl          s10, t4, s8
                  slti         s10, s7, 819
                  mulhu        s1, a1, s4
                  srlw         s3, gp, ra
                  lui          a4, 882895
                  divw         t6, s7, t4
                  divu         s6, a4, s4
                  csrrw        ra, 0x340, s0
                  blt          s1, t3, 1144f
                  csrrc        a5, 0x340, a4
                  addi         s3, s8, 967
                  rem          ra, t0, tp
                  blt          a4, gp, 1155f
                  csrrwi       zero, 0x340, 21
                  addw         a0, sp, s7
                  sltiu        a3, t3, -1180
                  srli         a6, s4, 44
1144:             addiw        a6, s5, -1145
                  addiw        ra, s11, 582
                  fence.i
                  sltiu        tp, s2, 409
                  mulhu        s3, a1, a7
                  divuw        s4, s5, s2
                  addw         a2, s4, s7
                  mulw         a2, s7, s8
                  addw         a6, zero, s11
                  rem          a0, a4, a1
                  slliw        s6, s9, 11
1155:             divuw        s1, s5, s10
                  sra          t4, s5, s4
                  mul          s9, a6, s1
                  bgeu         s2, a4, 1168f
                  srli         a6, gp, 42
                  auipc        a5, 908201
                  srai         s11, a7, 23
                  slt          t6, gp, s9
                  csrrw        t3, 0x340, s0
                  addw         s0, s1, sp
                  xori         a4, sp, 1797
                  remu         a6, a5, s10
                  fence.i
1168:             div          t1, t5, s8
                  .4byte 0x00100073 # ebreak
                  mulh         a0, a7, a3
                  mulhu        ra, a2, a2
                  divw         gp, s10, a6
                  sltu         t2, s9, t6
                  addiw        gp, s11, -1622
                  or           t0, a7, s7
                  sltiu        tp, a3, -468
                  csrrwi       s7, 0x340, 4
                  bltu         s8, s1, 1185f
                  slti         s0, ra, -1606
                  csrrwi       s1, 0x340, 19
                  mulhsu       s10, s7, s2
                  csrrsi       s6, 0x340, 0
                  sraw         a0, a7, t2
                  bne          tp, s3, 1196f
1185:             sraw         t6, t6, t1
                  slti         s3, gp, -2035
                  addw         t4, a4, s6
                  slti         s10, s2, 1162
                  addiw        s9, s11, -1617
                  mulh         t0, s4, s10
                  ori          t6, tp, -304
                  srlw         t3, t4, a2
                  fence.i
                  remw         a7, s4, s10
                  remuw        s6, t0, a6
1196:             divuw        tp, s3, s4
                  rem          a0, tp, ra
                  mulw         s5, gp, s0
                  mulhsu       t4, t5, t1
                  ori          t4, s6, 1980
                  addiw        a7, s6, 141
                  xor          s11, t3, s5
                  sra          ra, a6, tp
                  bltu         s4, zero, 1217f
                  sll          t1, t3, a0
                  fence.i
                  beq          sp, s9, 1211f
                  csrrwi       s11, 0x340, 30
                  xor          s1, a4, ra
                  and          zero, s2, a7
1211:             bge          s9, t0, 1223f
                  addw         gp, zero, zero
                  fence
                  bge          a5, s1, 1223f
                  srliw        t2, s9, 25
                  xori         s11, zero, -849
1217:             mul          a4, t3, a1
                  sraiw        t2, a2, 29
                  fence.i
                  sltu         t3, a3, tp
                  blt          a7, t0, 1237f
                  sllw         tp, s10, gp
1223:             sll          s5, t2, s11
                  nop
                  sltu         a5, s10, s8
                  slt          s0, sp, s5
                  sub          s3, t5, s8
                  and          s8, s9, t3
                  sltiu        a5, s8, -416
                  sltu         s7, a7, a7
                  divw         ra, ra, a6
                  sub          a4, t5, s7
                  csrrc        a6, 0x340, a5
                  srl          t6, t3, t3
                  csrrc        s10, 0x340, a3
                  nop
1237:             sll          s6, s2, s7
                  csrrs        a6, 0x340, zero
                  addi         t2, s10, 868
                  csrrc        s5, 0x340, s10
                  divu         s0, t4, ra
                  rem          t1, a0, s11
                  slt          t3, t0, a3
                  sraw         zero, t4, s5
                  addw         s4, tp, ra
                  csrrw        t4, 0x340, a3
                  csrrci       s10, 0x340, 0
                  add          s11, s7, t6
                  csrrc        s3, 0x340, zero
                  slli         t2, gp, 62
                  remuw        a3, s3, t1
                  csrrci       t1, 0x340, 3
                  addiw        s9, tp, 203
                  mulw         s10, a2, s0
                  div          ra, a2, ra
                  remu         t3, sp, s7
                  srlw         s5, t1, s7
                  srai         a3, s5, 41
                  addi         t4, t4, -421
                  csrrsi       s10, 0x340, 0
                  bne          t6, t4, 1268f
                  or           s11, s6, tp
                  remu         s10, t2, s8
                  rem          a3, t2, zero
                  srlw         s0, s2, s7
                  srlw         s9, t4, tp
                  slt          s8, a0, a1
1268:             sltiu        a6, s6, 252
                  remu         t6, t0, t1
                  csrrci       s6, 0x340, 18
                  addiw        a6, t1, 992
                  addiw        s6, t2, -1243
                  mulhsu       s3, t1, a1
                  csrrw        a0, 0x340, a2
                  srlw         a4, s9, tp
                  subw         tp, a0, s2
                  sra          s5, t0, a4
                  slt          zero, t2, s8
                  sraw         tp, s5, t3
                  fence
                  addiw        ra, a1, -658
                  mul          s1, t4, a3
                  csrrc        t5, 0x340, t6
                  mul          a0, s4, s1
                  divu         t3, a1, a1
                  mulhu        s0, t2, s8
                  sraw         ra, t2, t3
                  nop
                  xori         gp, s2, 1620
                  auipc        t5, 1047495
                  divw         t3, a2, s5
                  csrrsi       a7, 0x340, 18
                  .4byte 0x00100073 # ebreak
                  xori         a3, t4, 182
                  auipc        s6, 517706
                  sraiw        gp, t1, 13
                  auipc        s10, 968996
                  slti         s6, a1, -781
                  addiw        s6, a4, 1913
                  nop
                  csrrci       s8, 0x340, 22
                  divw         t2, sp, t2
                  ori          t3, a3, -578
                  mulhsu       a7, t0, s8
                  sraiw        t3, t2, 3
                  .4byte 0x00100073 # ebreak
                  slliw        a5, ra, 8
                  csrrwi       a7, 0x340, 10
                  rem          a2, t6, a6
                  sraiw        a2, s7, 19
                  sllw         a3, t5, tp
                  sll          t1, s7, t6
                  bltu         t0, s9, 1324f
                  mulh         s1, gp, tp
                  fence
                  remw         s4, s4, s6
                  srl          s9, s11, a4
                  slt          s0, tp, t0
                  lui          s4, 982974
                  srl          a6, a6, ra
                  bge          s8, t2, 1339f
                  mulhu        s5, a6, sp
                  csrrs        s5, 0x340, a0
1324:             mulhsu       t4, t5, s9
                  mulw         tp, t1, s11
                  auipc        s8, 997553
                  rem          a4, zero, zero
                  ori          a7, t2, 562
                  slt          s11, s0, s9
                  srli         s5, t4, 3
                  la           gp, region_0+736 #start load_store_instr_stream_0
                  la           s3, region_0+1261 #start load_store_instr_stream_2
                  la           s10, region_0+1548 #start load_store_instr_stream_3
                  lh           s8, 118(s10)
                  la           s4, region_0+636 #start load_store_instr_stream_1
                  lbu          a7, 28(s4)
                  lhu          t3, 37(s3)
                  sb           s10, 31(gp)
                  sb           a1, -48(s3)
                  sh           t2, 11(s3)
                  sw           a7, 1104(gp)
                  sb           tp, 46(s3)
                  lbu          s8, -453(gp)
                  lb           s0, -27(gp)
                  lhu          a6, 44(s4)
                  sh           s4, -42(s4)
                  sh           a5, 55(s3)
                  sb           s1, -1423(s10)
                  sh           a3, 458(gp)
                  lbu          t2, -60(s3)
                  lbu          t0, 2(s4)
                  sb           a4, -1097(s10)
                  lbu          s8, -984(s10)
                  lbu          s5, -1015(s10)
                  lh           s5, 12(s4)
                  sb           t4, 36(s4)
                  lbu          ra, 64(s3) #end load_store_instr_stream_2
                  lhu          s7, 460(gp)
                  lb           a6, -30(s4)
                  lbu          a7, -799(s10)
                  lb           a0, -1529(s10)
                  lbu          a5, 171(s10) #end load_store_instr_stream_3
                  lhu          tp, 486(gp)
                  sb           t5, -24(s4) #end load_store_instr_stream_1
                  sb           a2, -65(gp) #end load_store_instr_stream_0
                  divuw        ra, a6, tp
                  xor          t1, s8, a4
                  blt          t1, s2, 1345f
                  xori         a7, a5, -1777
                  addw         s4, a5, t1
                  div          s5, a5, a6
                  csrrsi       s11, 0x340, 15
                  blt          s1, s1, 1342f
1339:             add          ra, t3, t0
                  addw         s3, t3, s8
                  bgeu         s9, t1, 1352f
1342:             csrrsi       s11, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
1345:             slt          s10, t3, s3
                  srai         zero, a6, 28
                  bne          t0, s2, 1359f
                  divuw        t5, s3, s2
                  mulhu        a0, a3, s3
                  bgeu         s10, a0, 1358f
                  srliw        t1, s6, 13
1352:             mulhsu       t0, s2, t6
                  bge          t6, a7, 1356f
                  xori         t0, s8, 979
                  subw         a2, s3, s11
1356:             divu         s0, t5, sp
                  divuw        s8, t3, s7
1358:             sraiw        s0, s4, 2
1359:             sll          s11, tp, t6
                  bne          s10, s8, 1369f
                  csrrc        t3, 0x340, zero
                  sltu         s6, a5, t6
                  srai         t4, s6, 30
                  blt          s8, s0, 1382f
                  mulhsu       a0, t5, s9
                  xori         s11, s11, 87
                  addi         a2, t3, -928
                  xor          t0, a7, t5
1369:             srai         s0, a0, 45
                  sra          t2, s3, t0
                  mulw         s0, s9, s5
                  csrrsi       a4, 0x340, 0
                  lui          zero, 899694
                  and          s11, t4, a7
                  xor          s6, s4, s5
                  fence
                  csrrc        t6, 0x340, tp
                  mulh         t2, a5, a2
                  fence
                  beq          a1, a5, 1392f
                  .4byte 0x00100073 # ebreak
1382:             divw         a4, s1, a2
                  bltu         t0, t4, 1402f
                  remu         a5, t5, a7
                  sltiu        s7, ra, -1190
                  slti         t4, t6, -724
                  srlw         s4, s4, a3
                  mulhu        zero, gp, s10
                  addiw        t6, sp, 163
                  or           s10, s9, t5
                  nop
1392:             fence.i
                  la           a2, region_1+1855 #start riscv_hazard_instr_stream_6
                  sb           s5, -572(a2)
                  csrrc        s11, 0x340, s5
                  lb           s1, -922(a2)
                  slt          s5, s5, s11
                  lbu          t4, -1342(a2)
                  lhu          s11, -1767(a2)
                  srlw         s1, s5, ra
                  lb           a0, -215(a2)
                  remuw        a0, t4, a0
                  lbu          s11, -34(a2)
                  lb           s5, -870(a2)
                  divu         s5, t4, s5
                  mulw         s11, s11, s1
                  sb           s5, -1344(a2)
                  sb           s5, -1071(a2)
                  sh           ra, -1591(a2)
                  addi         s1, s5, 1241
                  lwu          t4, 81(a2)
                  lbu          a0, -1550(a2)
                  lbu          ra, -728(a2)
                  remw         s5, s5, s11
                  lb           s11, -130(a2)
                  remu         a0, s11, s1
                  lbu          ra, -1592(a2)
                  sb           s1, -40(a2)
                  lbu          s1, -350(a2)
                  .4byte 0x00100073 # ebreak
                  sb           ra, -1452(a2)
                  addiw        s11, s1, -1975
                  subw         s5, a0, ra
                  lbu          s11, -1159(a2)
                  sb           t4, -312(a2)
                  csrrwi       t4, 0x340, 22
                  lb           ra, -642(a2)
                  srai         s1, a0, 28
                  sb           a0, -818(a2) #end riscv_hazard_instr_stream_6
                  lui          t6, 1044542
                  mul          s11, s11, a5
                  sltiu        t5, t3, -1883
                  mulhu        a3, a3, a5
                  slt          tp, a1, s5
                  divuw        t5, t5, t2
                  fence.i
                  bge          s9, s10, 1408f
                  slliw        a5, a4, 25
1402:             srli         s11, s3, 49
                  sll          s8, s10, t6
                  bne          s2, a3, 1416f
                  sllw         t1, tp, s2
                  sltu         a4, s5, s5
                  slli         s6, t1, 12
1408:             srl          a4, a4, a3
                  bne          s7, a2, 1419f
                  srlw         a5, a2, s5
                  beq          s11, s2, 1424f
                  srai         a3, a5, 11
                  srliw        a7, t2, 21
                  sltu         t3, a7, s11
                  sra          tp, t4, a6
1416:             xori         s11, t3, 815
                  slti         a3, t5, -108
                  xori         a5, s3, -2023
1419:             div          s8, a0, tp
                  addw         a5, t5, a3
                  fence
                  lui          a6, 1044174
                  fence.i
1424:             mulhu        s11, s6, t1
                  addiw        t6, tp, 220
                  bne          a1, gp, 1433f
                  sraw         t0, a1, t0
                  divw         t6, t3, s1
                  addi         a7, ra, -1634
                  fence.i
                  xori         t4, t1, -360
                  bgeu         t4, a3, 1434f
1433:             subw         tp, s7, t1
1434:             mul          t6, tp, s9
                  remw         gp, a1, s0
                  sll          s8, a6, sp
                  add          ra, s10, s4
                  mulhu        tp, s6, t5
                  addi         tp, s1, -2004
                  beq          sp, s5, 1456f
                  slli         s3, s11, 38
                  sll          t0, a3, s4
                  remu         t6, s7, a7
                  fence.i
                  slt          s8, a6, a0
                  srai         a5, s6, 60
                  auipc        tp, 1047687
                  rem          s6, gp, s1
                  and          t0, ra, s8
                  bgeu         t3, s6, 1466f
                  slt          s9, a2, a4
                  sraw         a0, a0, t1
                  srli         tp, a4, 44
                  beq          a7, a4, 1467f
                  andi         a2, s9, -1836
1456:             nop
                  slliw        a2, t2, 25
                  or           s4, a4, sp
                  addi         a5, zero, 1 #init loop 0 counter
                  srl          a6, s9, s1
                  addi         s9, zero, 0 #init loop 0 limit
                  sub          a2, ra, s11
                  divw         ra, s11, s5
                  remuw        s0, a6, a7
                  slt          s8, s2, s5
                  addw         s7, t2, t0
                  csrrw        s4, 0x340, s8
                  slti         s3, a7, -1941
                  sltiu        s7, t6, 1460
                  sraw         t0, a0, t4
sub_2_61_0_t:     divuw        s10, s10, a4
                  sltu         s1, s1, gp
                  addi         a5, a5, -9 #update loop 0 counter
                  srli         s1, s7, 52
                  add          t1, t2, t3
                  bge          a5, s9, sub_2_61_0_t #branch for loop 0
                  lui          a4, 682768
                  divu         s6, t0, s0
                  nop
                  csrrw        gp, 0x340, a6
                  csrrs        a7, 0x340, a5
                  mulhu        ra, a2, gp
                  sra          t1, ra, gp
                  nop
1466:             csrrci       t5, 0x340, 28
1467:             divw         s7, s6, a4
                  divw         s7, t6, s6
                  csrrw        zero, 0x340, t1
                  mulw         s5, s1, s7
                  csrrs        a2, 0x340, zero
                  subw         s4, s8, s9
                  sraw         s11, a0, s0
                  sltiu        s11, a6, -1714
                  sll          t0, s7, s0
                  divw         s4, a6, gp
                  csrrw        s6, 0x340, t3
                  csrrs        t6, 0x340, zero
                  sra          gp, s10, zero
                  bne          a0, a6, 1483f
                  addi         s6, ra, 1649
                  div          s3, s9, ra
1483:             csrrs        a7, 0x340, tp
                  sub          s6, s8, s8
                  nop
                  csrrs        s8, 0x340, zero
                  fence.i
                  divuw        s8, tp, a1
                  csrrc        a4, 0x340, a1
                  srli         s1, s11, 2
                  xor          s5, t6, a5
                  sll          a6, t5, s4
                  sraw         s8, t5, gp
                  mulhsu       s8, a5, a1
                  slli         t5, a2, 5
                  divuw        s0, s5, a1
                  divw         a6, t1, s4
                  bltu         s4, t1, 1507f
                  sll          s8, s7, a6
                  bltu         t0, s2, 1516f
                  csrrsi       a2, 0x340, 0
                  remw         a2, s4, a6
                  nop
                  sltiu        t3, a7, -347
                  lui          gp, 737361
                  sltu         s9, t0, s4
1507:             .4byte 0x00100073 # ebreak
                  ori          a3, t2, -1975
                  remuw        tp, zero, t0
                  addiw        s11, s4, 1763
                  csrrsi       s9, 0x340, 0
                  mulhu        gp, gp, s10
                  divuw        t5, s4, a5
                  sraw         a0, s8, s0
                  or           s8, t3, s3
1516:             add          a5, s3, zero
                  lui          a3, 769607
                  mulhu        t5, t4, s5
                  csrrwi       tp, 0x340, 18
                  addiw        s6, ra, -541
                  csrrw        s8, 0x340, s1
                  sub          t4, s7, a0
                  xor          a6, s0, ra
                  csrrci       a5, 0x340, 0
                  csrrci       tp, 0x340, 0
                  auipc        t2, 783832
                  bltu         a7, s4, 1538f
                  rem          a0, a6, s8
                  subw         a6, zero, s9
                  add          t6, s3, t1
                  fence
                  blt          tp, s1, 1539f
                  csrrsi       s3, 0x340, 25
                  lui          s4, 982466
                  sltiu        s6, s2, 1946
                  csrrsi       t1, 0x340, 0
                  subw         ra, s5, s4
1538:             bne          s4, s7, 1542f
1539:             csrrsi       s11, 0x340, 20
                  srliw        zero, s2, 7
                  srl          s9, t3, t4
1542:             sllw         t2, s2, s8
                  csrrwi       s3, 0x340, 9
                  bgeu         t4, s11, 1550f
                  sltiu        t4, ra, 7
                  blt          a2, s6, 1562f
                  sltu         t3, s1, s5
                  sraw         t4, a3, s6
                  srai         ra, a0, 54
1550:             srai         s10, a1, 44
                  sltu         s10, sp, t3
                  addi         a3, s11, 370
                  div          s1, s5, t6
                  sltu         s10, zero, s5
                  csrrci       zero, 0x340, 0
                  mulhsu       a5, s5, a2
                  andi         t2, s7, 883
                  sraw         t0, t3, s7
                  beq          zero, sp, 1563f
                  subw         s8, a3, t5
                  slli         a2, s8, 53
1562:             csrrsi       a3, 0x340, 0
1563:             mulw         t0, a4, s8
                  csrrwi       s10, 0x340, 20
                  sub          s8, s10, tp
                  csrrci       s3, 0x340, 16
                  remuw        a4, t0, ra
                  fence.i
                  srliw        t1, a4, 10
                  sll          s5, a1, gp
                  slliw        t1, s1, 27
                  div          s0, a5, t1
                  bltu         s4, s0, 1591f
                  slt          t1, t0, a1
                  csrrci       a6, 0x340, 10
                  div          a6, t6, t3
                  div          s7, s1, tp
                  mulhu        t2, ra, t4
                  srliw        a2, ra, 17
                  csrrc        ra, 0x340, zero
                  ori          t0, s6, -451
                  xor          a0, a3, ra
                  blt          s6, gp, 1596f
                  srlw         a6, a1, t3
                  auipc        s6, 964720
                  srliw        t1, s7, 6
                  csrrsi       s4, 0x340, 13
                  subw         s6, s7, gp
                  xor          s1, gp, s5
                  beq          s7, s9, 1602f
1591:             addw         tp, s0, gp
                  sltiu        a4, a0, 1892
                  remuw        s8, tp, s4
                  srlw         t0, t0, a6
                  slti         t6, a5, -1108
1596:             srli         s5, s0, 53
                  csrrwi       a3, 0x340, 15
                  srliw        t3, t3, 15
                  bltu         a6, tp, 1609f
                  csrrwi       s0, 0x340, 21
                  csrrc        s5, 0x340, s3
1602:             sra          s0, ra, t4
                  xori         s8, a4, 1156
                  csrrc        a2, 0x340, a0
                  xori         a4, t1, -229
                  slliw        s11, t1, 12
                  auipc        s7, 315534
                  bge          a1, a5, 1621f
1609:             add          s11, t3, ra
                  sub          a4, s1, s3
                  add          gp, s5, gp
                  srl          a7, s7, t1
                  srli         zero, t5, 30
                  sraw         s6, a4, s5
                  srai         s10, t4, 7
                  divw         t3, zero, s11
                  remu         a4, s10, a6
                  addiw        s10, t0, -1714
                  mulh         t2, s0, t0
                  csrrsi       t4, 0x340, 23
1621:             srai         t4, s10, 7
                  fence
                  csrrsi       s10, 0x340, 23
                  fence
                  csrrc        t5, 0x340, a6
                  srli         ra, s7, 18
                  sltu         t1, s9, gp
                  csrrsi       s4, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  sllw         s1, s1, t6
                  slli         a6, zero, 9
                  remu         a0, s0, t4
                  bgeu         a6, t1, 1645f
                  remu         a0, t5, gp
                  .4byte 0x00100073 # ebreak
                  addw         t3, sp, a0
                  auipc        s5, 776150
                  csrrwi       s10, 0x340, 26
                  divuw        s11, s4, a4
                  addw         t5, a1, a1
                  sra          t0, s7, t3
                  csrrs        t6, 0x340, s8
                  csrrc        s0, 0x340, zero
                  divw         a3, s9, tp
1645:             sltu         t2, a1, s3
                  .4byte 0x00100073 # ebreak
                  slti         s6, a3, -217
                  addi         t6, a4, 1264
                  add          s4, s0, a4
                  csrrc        s6, 0x340, t2
                  add          t2, a6, a2
                  srlw         t3, a6, s0
                  or           t1, a6, a6
                  mulhsu       t1, sp, s5
                  sub          a4, s5, a4
                  bltu         a0, a2, 1667f
                  add          s8, a0, s6
                  remw         a7, s4, s9
                  csrrc        t0, 0x340, zero
                  .4byte 0x00100073 # ebreak
                  nop
                  xori         a2, zero, 844
                  or           s3, sp, s6
                  sllw         t4, a3, a6
                  sllw         s0, t4, sp
                  xori         s9, a1, -1038
                  la           s11, region_0+871 #start load_store_instr_stream_1
                  la           t4, region_1+369 #start load_store_instr_stream_0
                  lbu          s3, 43(t4)
                  lb           a2, -12(s11)
                  lbu          a5, 46(t4)
                  lhu          t3, -33(t4)
                  lbu          a0, -8(s11)
                  lh           s6, -35(s11)
                  ld           a3, -7(s11)
                  lb           gp, -4(t4)
                  lb           s7, -6(s11)
                  lbu          s8, -20(s11) #end load_store_instr_stream_1
                  sb           s8, -6(t4)
                  sb           a4, -44(t4) #end load_store_instr_stream_0
1667:             srli         t5, ra, 39
                  addiw        a7, t0, -1232
                  bgeu         s7, s11, 1676f
                  mulh         a7, ra, a6
                  remu         t2, s3, s3
                  sraiw        t0, s0, 20
                  lui          t5, 373986
                  beq          s11, s1, 1678f
                  remu         t0, gp, ra
1676:             srai         a6, a3, 22
                  srli         a0, t2, 58
1678:             csrrci       s3, 0x340, 0
                  sub          t4, t1, zero
                  srai         s5, a6, 17
                  csrrc        s5, 0x340, zero
                  mulh         t3, a4, sp
                  bltu         s0, t5, 1686f
                  sltiu        s8, s7, -736
                  remu         tp, t6, s11
1686:             mul          t5, a5, t0
                  and          t2, sp, s4
                  csrrci       s5, 0x340, 0
                  bgeu         s10, s9, 1698f
                  mulh         a5, a0, a0
                  srlw         t2, tp, t6
                  mulhu        s7, s4, s2
                  addiw        a5, t4, 1924
                  divu         t1, a7, a0
                  sll          a3, a3, s7
                  add          zero, s6, s1
                  csrrwi       a3, 0x340, 28
1698:             srlw         s8, t2, s7
                  srliw        s3, t0, 14
                  csrrs        a0, 0x340, zero
                  sub          tp, a7, a3
                  srli         t5, gp, 56
                  ori          a2, a5, -215
                  and          t3, a7, t4
                  divu         a4, a5, gp
                  sub          a6, t6, s4
                  srl          s10, a2, ra
                  or           s11, s6, t5
                  remw         s1, s4, tp
                  xor          a0, t2, zero
                  sub          a6, s9, t0
                  bltu         t2, s2, 1731f
                  div          tp, a2, t0
                  or           t2, s1, a1
                  .4byte 0x00100073 # ebreak
                  csrrsi       s7, 0x340, 7
                  divw         a5, s5, s9
                  slliw        zero, a2, 16
                  csrrci       ra, 0x340, 0
                  csrrs        s11, 0x340, a6
                  lui          s4, 1047148
                  addiw        s8, t2, 994
                  sllw         s0, a0, a7
                  auipc        t2, 1042611
                  mulh         t4, a7, s8
                  addiw        a5, s11, 200
                  remuw        gp, t0, gp
                  addi         s11, a5, 933
                  bltu         a0, zero, 1745f
                  csrrwi       s8, 0x340, 10
1731:             sra          t4, a3, t5
                  .4byte 0x00100073 # ebreak
                  bltu         zero, t0, 1737f
                  auipc        gp, 915597
                  csrrs        s5, 0x340, t1
                  srli         a6, s3, 44
1737:             srl          s4, s6, t4
                  csrrw        s11, 0x340, s11
                  xor          t0, s4, s10
                  slli         zero, t1, 3
                  divw         s1, ra, a6
                  csrrci       a0, 0x340, 24
                  sllw         a6, a2, t4
                  bne          tp, t3, 1760f
1745:             sllw         a0, s4, a6
                  sllw         a3, t6, s7
                  ori          s7, s2, -1224
                  sllw         t5, s3, t2
                  csrrci       s9, 0x340, 0
                  auipc        gp, 1046414
                  ori          zero, s5, -986
                  remu         t6, a5, a1
                  mulw         s0, a3, a2
                  rem          s1, s8, t4
                  .4byte 0x00100073 # ebreak
                  mulhu        s4, a0, t6
                  blt          t4, a3, 1764f
                  slli         a6, t3, 45
                  bge          s2, t4, 1767f
1760:             .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  mulhsu       t6, a6, s2
                  remu         ra, t3, s6
1764:             csrrsi       s1, 0x340, 0
                  subw         a0, t0, t4
                  srliw        s8, a1, 26
1767:             mulhu        t6, t2, t3
                  csrrs        a3, 0x340, t6
                  div          a3, a2, t5
                  sltiu        a3, t0, -1301
                  slli         a7, s9, 34
                  addi         a2, s7, 1933
                  rem          a6, gp, a1
                  ori          t1, s0, -362
                  mulhsu       zero, s3, t4
                  slt          t3, t1, s9
                  mulhu        t2, a2, a3
                  srl          s5, a3, s3
                  srai         tp, s5, 60
                  remu         a2, gp, t1
                  remu         t2, a5, s9
                  nop
                  fence.i
                  sra          s8, zero, a7
                  add          s5, t0, s2
                  srliw        t0, t0, 14
                  sraw         s0, s11, a5
                  slti         s0, t0, -1699
                  csrrc        s8, 0x340, t0
                  xori         t5, s4, -788
                  remw         tp, s4, a2
                  sraw         zero, s6, a3
                  or           ra, ra, gp
                  sraiw        s6, t0, 19
                  csrrwi       a4, 0x340, 17
                  divuw        t2, s10, s4
                  sllw         tp, a6, gp
                  auipc        s11, 1046841
                  divu         a4, s8, s1
                  sltu         t1, t2, a5
                  addi         a4, t5, 497
                  mulhu        t3, s1, s0
                  mul          tp, t5, t5
                  csrrci       s1, 0x340, 0
                  bge          s10, t1, 1823f
                  nop
                  sub          t0, sp, a6
                  csrrsi       s3, 0x340, 4
                  remu         gp, s3, t2
                  sraiw        a5, t0, 17
                  xor          t3, s10, t0
                  csrrsi       gp, 0x340, 3
                  nop
                  csrrc        s7, 0x340, zero
                  srai         t0, sp, 55
                  lui          t2, 875330
                  csrrsi       t1, 0x340, 18
                  sra          zero, s1, s8
                  xor          s5, t3, zero
                  mulw         s8, tp, a3
                  and          s4, a0, s10
                  csrrs        a0, 0x340, a7
1823:             sub          a6, s6, tp
                  csrrw        s4, 0x340, a2
                  csrrc        t6, 0x340, zero
                  srli         s3, tp, 33
                  andi         ra, t6, -1751
                  srlw         t1, a4, a1
                  csrrci       s7, 0x340, 30
                  addw         s6, t2, s5
                  sltiu        s1, s8, -137
                  add          ra, t4, t6
                  remu         a2, a2, s4
                  csrrsi       a3, 0x340, 0
                  addw         s10, s6, t0
                  slt          s1, s4, s6
                  bne          s5, t3, 1855f
                  srlw         s4, s9, a6
                  .4byte 0x00100073 # ebreak
                  xor          t4, a2, s11
                  andi         t6, s4, -725
                  divu         s6, s3, a1
                  remuw        gp, s11, gp
                  divw         a3, a4, a5
                  sll          s7, s11, s9
                  div          gp, s2, sp
                  srli         s7, sp, 19
                  divu         t4, t1, s7
                  srli         s3, t4, 25
                  subw         s5, gp, s5
                  mulh         tp, s7, gp
                  rem          a4, a4, s0
                  beq          s9, t3, 1857f
                  remw         t5, t1, a7
1855:             .4byte 0x00100073 # ebreak
                  mulhsu       t1, ra, s6
1857:             bltu         s8, s5, 1875f
                  sll          t5, t5, a4
                  srli         tp, s1, 3
                  lui          s11, 1014621
                  bltu         a7, t0, 1872f
                  srai         a4, t3, 17
                  sraiw        a3, t4, 23
                  remw         s10, s8, t5
                  div          a6, t1, t6
                  fence.i
                  bgeu         zero, t0, 1883f
                  sll          t1, t3, a2
                  slti         t4, t6, -1684
                  fence
                  srliw        a4, t1, 21
1872:             addi         a5, s11, -615
                  beq          t1, tp, 1879f
                  sub          s0, t3, s5
1875:             remw         a2, s10, s10
                  nop
                  or           s7, ra, s11
                  csrrw        a6, 0x340, t0
1879:             and          a7, a7, s9
                  sraw         t6, tp, s0
                  sllw         a5, tp, sp
                  csrrsi       a4, 0x340, 0
1883:             nop
                  srlw         a2, s4, sp
                  csrrc        s5, 0x340, zero
                  divuw        s6, a6, s4
                  srli         a6, a0, 56
                  addw         s7, a0, a6
                  beq          t0, s8, 1898f
                  addiw        a3, a1, 623
                  sllw         s5, s1, gp
                  subw         a5, s6, a1
                  or           s0, s5, s11
                  srliw        s0, t5, 0
                  mulh         t4, s9, s3
                  slti         s3, ra, -1438
                  fence.i
1898:             beq          s1, t2, 1914f
                  mulh         t6, s10, tp
                  sraw         s11, s0, a5
                  .4byte 0x00100073 # ebreak
                  srliw        tp, a6, 29
                  mulhsu       s8, t5, gp
                  srlw         t0, s11, tp
                  sub          a4, t6, s8
                  divu         zero, s10, a7
                  sraw         s3, s5, s3
                  sll          s3, a7, s0
                  mulw         gp, gp, s9
                  slti         s8, ra, 737
                  slti         a7, a4, 761
                  mul          s5, t1, a0
                  csrrwi       a6, 0x340, 11
1914:             xor          s1, a7, sp
                  andi         s4, a3, 1648
                  subw         s3, gp, a7
                  and          s0, zero, t2
                  csrrs        a4, 0x340, zero
                  add          t4, a3, s11
                  srai         a7, s9, 22
                  addi         t6, tp, -1000
                  mul          s3, s1, s9
                  addiw        ra, t4, -1636
                  srlw         zero, s4, t2
                  rem          s6, t5, t0
                  xori         a7, s5, 234
                  remu         s7, a5, s7
                  sllw         a7, t5, s2
                  slli         t0, zero, 60
                  remw         s10, sp, a1
                  srliw        a3, s2, 4
                  subw         s5, a7, t1
                  slt          s0, t0, t6
                  sra          tp, t3, a4
                  srliw        gp, s8, 12
                  divu         s0, a0, s2
                  fence.i
                  mulhu        tp, a7, a7
                  addw         a6, s5, sp
                  sra          s6, sp, s4
                  beq          sp, a3, 1953f
                  slli         t0, t4, 52
                  csrrs        a6, 0x340, zero
                  ori          s4, s5, -412
                  bltu         s9, t0, 1948f
                  sub          a2, t3, a3
                  addiw        s7, zero, -992
1948:             bne          a2, s8, 1950f
                  sraw         s11, ra, a7
1950:             srli         s4, t0, 58
                  bgeu         sp, s10, 1959f
                  xori         s4, s4, -774
1953:             srli         t0, s10, 17
                  sll          t1, s9, s2
                  addi         t2, a5, 1111
                  beq          t3, a1, 1968f
                  csrrs        s6, 0x340, a7
                  xor          a3, a6, a0
1959:             sub          a0, s5, t2
                  addi         gp, s8, -201
                  addi         a4, s10, -195
                  divw         t5, a0, s11
                  beq          t3, t4, 1981f
                  sraw         a4, s7, t0
                  srai         a3, gp, 6
                  csrrc        s3, 0x340, s9
                  div          a7, a6, t4
1968:             bgeu         sp, ra, 1971f
                  addw         s7, t3, t1
                  lui          a7, 830863
1971:             andi         s8, s1, 184
                  lui          zero, 1043020
                  mulw         s5, a0, s4
                  bltu         a2, s8, 1983f
                  subw         t4, t2, zero
                  addw         t1, t4, t2
                  sraiw        a7, s4, 8
                  lui          a4, 904508
                  lui          t3, 1047255
                  csrrci       a4, 0x340, 0
1981:             addi         s0, t4, 1614
                  srliw        s1, t3, 24
1983:             mulh         a2, s1, t4
                  mulhsu       s10, a6, s8
                  fence
                  divu         s0, s4, s3
                  divu         a7, s3, s10
                  sllw         a5, a2, s10
                  csrrsi       a6, 0x340, 6
                  slti         s3, a0, -1614
                  fence
                  divuw        t5, t2, s9
                  div          tp, s9, t0
                  mulw         s4, t6, ra
                  csrrwi       t1, 0x340, 22
                  csrrwi       t1, 0x340, 5
                  blt          t1, tp, 2009f
                  sra          s8, t3, t3
                  csrrc        s1, 0x340, t2
                  slt          t6, s7, s3
                  srliw        a4, a5, 7
                  slli         s7, zero, 45
                  sll          t4, tp, s9
                  addw         s1, a3, s11
                  sraw         s0, s4, a6
                  srl          t0, gp, t0
                  add          t0, t4, a3
                  fence
2009:             csrrw        s10, 0x340, s7
                  subw         t0, a7, s4
                  la           s5, region_1+528 #start load_store_instr_stream_3
                  la           t0, region_1+1257 #start load_store_instr_stream_1
                  lbu          a4, -444(s5)
                  la           s6, region_1+1091 #start load_store_instr_stream_2
                  la           a3, region_1+587 #start load_store_instr_stream_0
                  sb           a2, -29(t0)
                  lb           t1, -50(t0)
                  sb           s3, 0(a3)
                  sb           zero, -40(t0)
                  lb           s8, 2(a3)
                  lb           s1, 681(s5)
                  lw           s8, 1(s6)
                  lhu          zero, -51(t0)
                  sb           s4, -10(a3)
                  sb           a4, -4(a3)
                  lb           tp, 417(s5)
                  sb           a6, -12(a3)
                  lb           s7, -2(s6)
                  lw           tp, -20(s5)
                  lbu          tp, -6(a3)
                  lbu          s3, -469(s5)
                  lh           t2, -59(t0)
                  lbu          t2, -4(s6)
                  sb           s1, -14(s6)
                  lb           tp, 3(s6)
                  lbu          t5, 59(t0)
                  lh           t3, 7(a3)
                  lh           t2, 3(s6)
                  sh           s8, -55(t0)
                  lb           tp, 2(s6)
                  lb           gp, 10(a3)
                  lb           s1, -24(t0)
                  lh           gp, 274(s5)
                  lbu          t2, 10(s6)
                  lbu          s9, -2(t0)
                  lb           a2, 901(s5) #end load_store_instr_stream_3
                  lh           a7, 9(s6) #end load_store_instr_stream_2
                  lh           ra, -45(t0) #end load_store_instr_stream_1
                  lbu          a0, 8(a3) #end load_store_instr_stream_0
                  srl          s11, t6, t6
                  remw         t1, a3, s4
                  slt          t6, t6, t6
                  xori         s1, s10, 1173
                  lui          s3, 1030623
                  blt          t6, t4, 2029f
                  slti         ra, t0, -856
                  xor          s3, a6, tp
                  csrrc        t3, 0x340, zero
                  or           a4, a1, s8
                  fence.i
                  and          zero, gp, gp
                  mul          s1, t4, a5
                  srl          t1, s10, t1
                  bgeu         a5, s6, 2035f
                  add          a3, s10, t1
                  srl          a6, s9, a6
                  fence
2029:             sra          tp, s11, s8
                  sra          t3, a1, sp
                  csrrc        s7, 0x340, zero
                  ori          a6, a1, 1263
                  remu         s9, a7, t1
                  mulhu        a7, t1, a5
2035:             addi         s1, s5, 296
                  fence.i
                  srlw         s7, s5, s0
                  srliw        t6, a3, 26
                  csrrc        s8, 0x340, s4
                  remuw        a2, s5, s5
                  sll          a6, sp, t4
                  bgeu         t3, a7, 2054f
                  srai         a0, a3, 28
                  auipc        a6, 753063
                  addi         zero, tp, -1101
                  or           gp, t2, t5
                  remu         s6, a4, s0
                  csrrci       a4, 0x340, 0
                  add          a3, t0, tp
                  sll          t3, t0, ra
                  bgeu         gp, s1, 2058f
                  srli         s9, s9, 29
                  auipc        a6, 1047270
2054:             andi         a5, s2, -301
                  .4byte 0x00100073 # ebreak
                  addiw        t2, t3, -395
                  auipc        a0, 1004880
2058:             srli         zero, s2, 42
                  mul          s9, sp, s8
                  csrrwi       t3, 0x340, 5
                  div          ra, t2, s4
                  csrrc        a7, 0x340, s10
                  csrrsi       zero, 0x340, 13
                  or           a6, a2, tp
                  addw         s11, a4, t1
                  bge          sp, t1, 2070f
                  remuw        a5, t1, t6
                  addiw        s7, t1, -1742
                  div          s3, t0, t0
2070:             fence
                  fence
                  remw         a7, s11, s8
                  mulhsu       t3, a5, s3
                  bgeu         gp, s3, 2083f
                  andi         t6, s5, 630
                  srl          t6, s11, a1
                  remu         s4, a6, t4
                  csrrsi       s6, 0x340, 18
                  sub          gp, t6, ra
                  subw         a2, t0, a6
                  mul          a6, s3, a7
                  sll          t2, t0, a1
2083:             divu         t3, t1, s11
                  fence
                  bgeu         a3, a7, 2096f
                  divw         s0, t1, gp
                  csrrs        t2, 0x340, t0
                  mulh         s4, ra, t0
                  subw         tp, t6, t2
                  addw         a0, sp, s1
                  sltu         a7, s10, s2
                  csrrwi       s4, 0x340, 19
                  csrrw        s6, 0x340, ra
                  or           s8, s9, s3
                  csrrc        s0, 0x340, zero
2096:             auipc        s3, 256714
                  and          s11, s0, s4
                  divuw        s4, s6, t6
                  auipc        gp, 717006
                  add          a3, s6, t6
                  div          t3, a3, zero
                  addw         t0, s1, a2
                  bge          gp, s2, 2109f
                  bltu         s6, t2, 2106f
                  mulhu        s7, t2, gp
2106:             addw         gp, t1, s10
                  slli         t5, t1, 55
                  slti         s5, a3, -1475
2109:             divu         s5, a4, t1
                  slli         ra, s2, 50
                  subw         t5, t2, s1
                  sltiu        t1, s2, -274
                  or           t3, t4, t4
                  beq          s9, a3, 2125f
                  slliw        s4, a1, 4
                  rem          a4, t4, s7
                  beq          a4, gp, 2121f
                  mulhu        gp, a0, s6
                  csrrw        s0, 0x340, s1
                  bge          s11, t3, 2139f
2121:             divuw        a0, a6, a4
                  sltiu        a2, t1, -1227
                  xor          t3, sp, t3
                  xor          t3, a0, s1
2125:             rem          s5, s3, gp
                  srlw         a5, t6, s8
                  divuw        t1, a1, t5
                  bge          tp, s6, 2140f
                  csrrci       s10, 0x340, 0
                  remw         t2, s1, a7
                  .4byte 0x00100073 # ebreak
                  blt          s11, zero, 2148f
                  nop
                  lui          t1, 718492
                  blt          s11, s3, 2151f
                  or           t0, gp, s10
                  divw         t0, s5, tp
                  slliw        t0, s4, 11
2139:             and          ra, t4, s1
2140:             and          s3, a4, a0
                  fence.i
                  csrrw        gp, 0x340, a6
                  add          gp, a1, sp
                  mulh         t0, zero, gp
                  rem          s11, s10, t6
                  remu         s0, ra, t4
                  divw         t1, s6, s9
2148:             sltu         gp, s10, zero
                  srli         a7, s0, 17
                  bltu         t6, s11, 2154f
2151:             csrrw        s0, 0x340, a2
                  bltu         s10, t3, 2165f
                  mul          a0, t6, s3
2154:             add          t1, s0, s8
                  addw         a6, a5, a6
                  sllw         a5, s9, s11
                  divw         a7, s11, gp
                  remuw        s3, t6, s9
                  slt          s6, a5, tp
                  beq          t5, s11, 2172f
                  sra          a4, s7, gp
                  sltiu        s5, s4, -1314
                  csrrw        t1, 0x340, t1
                  add          t5, t2, s0
2165:             divu         a3, s2, a6
                  remuw        a7, s0, s4
                  mulhsu       tp, zero, tp
                  slliw        t4, s0, 12
                  csrrs        a2, 0x340, s5
                  srl          s1, s5, s5
                  sraw         a6, s4, zero
2172:             csrrw        t5, 0x340, s3
                  addi         s3, a4, -1843
                  bne          zero, t1, 2182f
                  sltiu        gp, t2, 87
                  andi         a3, a0, 748
                  srlw         s4, t5, t1
                  andi         t5, ra, -6
                  mulh         s6, s7, t3
                  csrrwi       a5, 0x340, 16
                  rem          t4, a1, s11
2182:             .4byte 0x00100073 # ebreak
                  srliw        t4, t2, 19
                  mulh         t3, t1, a3
                  addw         zero, t0, s0
                  mulh         s8, s7, s10
                  ori          t0, t4, 731
                  beq          s10, ra, 2191f
                  xor          tp, a6, s1
                  addiw        a3, s0, -1673
2191:             mulhsu       s6, a5, s1
                  sra          a5, a0, a4
                  srli         s11, t0, 48
                  sltu         a6, gp, t0
                  nop
                  sra          s1, s11, s11
                  fence.i
                  srl          t4, t4, a6
                  bne          a5, t4, 2217f
                  xori         s6, a3, 1476
                  lui          s4, 1014213
                  slli         t1, s5, 37
                  blt          t2, t4, 2219f
                  slti         s9, t4, -1463
                  slti         s11, a6, -1100
                  csrrci       tp, 0x340, 24
                  csrrsi       s9, 0x340, 0
                  subw         a2, sp, s10
                  bne          a2, a7, 2217f
                  addi         s5, a1, 602
                  sraiw        t6, t3, 2
                  mul          s4, a3, s6
                  mulh         a4, s6, t4
                  div          s5, s11, ra
                  bgeu         a1, a1, 2222f
                  subw         a6, s7, ra
2217:             subw         gp, a6, a7
                  sll          gp, s1, s6
2219:             subw         a0, t3, t5
                  sub          t1, s2, s9
                  remu         s9, a2, s9
2222:             bne          s8, s2, 2238f
                  slli         t2, a5, 34
                  srlw         a5, s5, t5
                  sltu         t2, s10, tp
                  slt          a6, s3, s6
                  mul          a5, s3, s0
                  sll          ra, tp, t4
                  fence.i
                  csrrci       t3, 0x340, 0
                  mulh         a0, s2, s5
                  bge          s4, t1, 2250f
                  srl          t1, t0, s11
                  sub          t5, s1, s2
                  or           t6, s7, s11
                  .4byte 0x00100073 # ebreak
                  sraw         a7, s7, t4
2238:             sltiu        t3, a2, 1920
                  remuw        a6, s11, s10
                  remuw        a3, a2, sp
                  sraiw        t3, a7, 8
                  blt          t2, a7, 2249f
                  nop
                  srliw        a7, a4, 2
                  and          s5, s1, t0
                  mulh         s3, t3, t5
                  sraw         a5, t5, s11
                  srl          t0, zero, sp
2249:             divuw        a2, a1, s11
2250:             slliw        a7, t5, 5
                  bge          a0, s8, 2269f
                  div          s5, a5, a0
                  lui          t5, 647898
                  slt          s11, t6, s5
                  blt          a6, a0, 2261f
                  divu         s5, s10, a0
                  ori          s1, s10, 826
                  csrrsi       gp, 0x340, 0
                  bne          s1, s2, 2275f
                  csrrw        t2, 0x340, a1
2261:             sraiw        tp, zero, 17
                  divu         s10, s2, s8
                  slti         s1, a7, -569
                  srai         gp, t1, 37
                  mul          a4, a1, t0
                  subw         a2, t1, s9
                  xor          ra, s8, a4
                  csrrwi       s11, 0x340, 18
2269:             and          a5, s2, s0
                  add          s11, gp, t0
                  divu         tp, a1, a0
                  sraiw        t4, s4, 27
                  auipc        t6, 1046131
                  slti         t5, t0, -6
2275:             sltu         s11, a7, a6
                  beq          a4, s4, 2288f
                  addiw        s9, s7, -1830
                  addiw        s10, a7, 137
                  srl          a6, a4, t4
                  subw         tp, s7, t2
                  sub          s3, s0, s9
                  srl          a6, a1, a4
                  or           t4, sp, s7
                  addiw        a6, zero, -1335
                  remw         t1, t2, a6
                  divu         s3, s7, gp
                  srai         s8, t5, 28
2288:             lui          a2, 785962
                  srli         a5, s3, 59
                  srli         a7, a1, 44
                  xori         a6, t4, -1591
                  slliw        t1, a1, 22
                  slliw        s11, s8, 23
                  srli         s11, s8, 15
                  slt          s10, a2, s8
                  div          t3, a4, gp
                  add          s5, a3, sp
                  add          s1, s3, ra
                  mulw         a4, s9, a7
                  lui          s5, 507345
                  andi         t0, a1, -707
                  rem          a3, t2, s3
                  addw         s1, ra, s4
                  bltu         a0, s7, 2320f
                  slt          zero, t1, a6
                  mulhu        s6, t2, s11
                  auipc        s1, 500239
                  slt          a4, s0, a4
                  csrrw        gp, 0x340, t6
                  csrrwi       s3, 0x340, 10
                  mul          t0, t1, a4
                  divuw        t0, a6, s0
                  div          t0, a5, tp
                  .4byte 0x00100073 # ebreak
                  csrrwi       zero, 0x340, 19
                  .4byte 0x00100073 # ebreak
                  mul          a0, a4, sp
                  div          tp, ra, t1
                  mulhu        s3, gp, gp
2320:             mulhu        t0, tp, a4
                  or           t3, a7, t0
                  bge          s8, s3, 2333f
                  addiw        s5, t5, -1823
                  .4byte 0x00100073 # ebreak
                  sraiw        t0, s6, 11
                  sllw         s8, ra, sp
                  csrrc        a4, 0x340, zero
                  blt          s0, a6, 2332f
                  xor          ra, t5, t0
                  bge          a7, ra, 2342f
                  bltu         zero, t2, 2350f
2332:             remw         s10, s9, a1
2333:             bltu         a1, s1, 2337f
                  or           s1, ra, t3
                  addiw        ra, a0, -567
                  beq          s9, s5, 2348f
2337:             csrrci       t5, 0x340, 0
                  csrrs        tp, 0x340, zero
                  addi         t3, s10, -1406
                  csrrwi       a7, 0x340, 26
                  csrrci       ra, 0x340, 0
2342:             srli         t5, ra, 5
                  remu         a4, s1, s4
                  andi         s4, gp, 287
                  beq          s9, s10, 2363f
                  csrrc        s10, 0x340, zero
                  addw         t3, a0, t1
2348:             bltu         s6, a3, 2361f
                  bltu         s0, s4, 2352f
2350:             andi         t0, a6, 445
                  srlw         a5, s9, gp
2352:             add          s9, a2, s6
                  xor          ra, t3, t6
                  sll          s10, s11, t0
                  csrrs        s6, 0x340, zero
                  bltu         s2, s5, 2365f
                  lui          t0, 741695
                  srli         a0, gp, 2
                  add          gp, s6, gp
                  fence
2361:             and          s0, s4, s1
                  mulw         s3, a1, a7
2363:             srai         t3, sp, 49
                  xori         a7, s6, -1447
2365:             csrrci       s11, 0x340, 0
                  srai         a7, t4, 44
                  subw         a3, t4, t3
                  beq          tp, tp, 2375f
                  slt          s7, s4, t6
                  addi         t0, t0, 2017
                  bne          s4, gp, 2374f
                  mulh         s5, s11, s0
                  slt          a6, a0, a7
2374:             xori         ra, tp, -1884
2375:             bge          a2, s4, 2379f
                  addiw        s9, a6, 713
                  srliw        s5, s4, 30
                  auipc        t3, 977252
2379:             fence
                  fence.i
                  bgeu         s2, s11, 2393f
                  bge          s6, ra, 2390f
                  xori         t1, a3, 182
                  bne          t3, gp, 2395f
                  csrrw        t0, 0x340, t5
                  fence
                  addw         t3, a3, t3
                  ori          a0, s6, -441
                  remu         t0, t1, t0
2390:             sltu         a5, a4, s2
                  csrrsi       s7, 0x340, 5
                  blt          t0, s7, 2405f
2393:             andi         s6, s8, 1981
                  div          a4, sp, gp
2395:             csrrc        s8, 0x340, zero
                  bne          a1, ra, 2406f
                  slt          s7, s2, gp
                  divu         a5, t6, t2
                  divu         s7, a6, s10
                  div          t3, s5, sp
                  sll          s6, t2, sp
                  srlw         s9, a6, s0
                  mulw         a7, t5, s3
                  slliw        a3, t1, 2
2405:             csrrci       t1, 0x340, 14
2406:             mul          s4, s4, a2
                  andi         a5, t5, -1785
                  csrrc        a2, 0x340, a2
                  slliw        a7, t2, 30
                  csrrw        zero, 0x340, t4
                  sll          s5, ra, tp
                  add          a2, s7, s6
                  div          t4, sp, s1
                  slti         a3, a2, 278
                  slti         a7, s11, -895
                  srliw        t5, gp, 11
                  fence.i
                  csrrsi       t4, 0x340, 0
                  srl          s5, t0, s9
                  fence.i
                  csrrc        a3, 0x340, s5
                  mulh         zero, t6, s11
                  slt          s6, a4, a4
                  mul          s9, t4, t0
                  mul          a2, a3, a6
                  slliw        a0, a0, 5
                  sltiu        a0, a0, -539
                  slli         s9, tp, 4
                  slt          s0, s10, t3
                  srliw        t6, a5, 3
                  srl          t5, s1, a3
                  mulhu        a7, s11, ra
                  add          a7, zero, gp
                  srliw        a5, s2, 12
                  ori          t3, s3, 1397
                  addw         a5, s3, s5
                  sra          s6, a3, a7
                  slli         zero, s1, 15
                  csrrci       s11, 0x340, 0
                  fence
                  csrrwi       s11, 0x340, 28
                  addiw        t5, t6, -887
                  blt          s4, s3, 2459f
                  bgeu         a7, tp, 2453f
                  and          a7, s7, a3
                  sra          s6, s4, a5
                  bge          s2, a2, 2449f
                  andi         t5, a4, 1735
2449:             add          s7, s4, s3
                  blt          s9, s7, 2466f
                  addw         t3, s4, a1
                  blt          t4, s3, 2470f
2453:             bgeu         tp, a4, 2461f
                  divu         s10, a5, s11
                  slli         gp, t4, 0
                  srai         s5, s8, 48
                  xor          t0, s0, a5
                  slti         t6, a5, 1216
2459:             slliw        t3, tp, 25
                  remu         s10, gp, a1
2461:             andi         t6, a6, 1733
                  sll          a6, a6, a0
                  divuw        s9, s10, tp
                  bltu         a0, t2, 2476f
                  csrrw        s8, 0x340, gp
2466:             sll          gp, s6, t3
                  sraiw        a6, a2, 25
                  mulhu        t2, s9, s3
                  xori         a0, s10, -814
2470:             ori          s8, t0, 1384
                  sraiw        tp, t4, 13
                  ori          t3, s7, 514
                  sub          s11, t4, t1
                  srai         s5, s10, 38
                  sraw         s3, ra, s9
2476:             blt          s2, s1, 2486f
                  csrrw        tp, 0x340, a7
                  bge          t3, s11, 2487f
                  rem          s6, t5, a5
                  srl          s7, s2, a5
                  and          t1, ra, sp
                  .4byte 0x00100073 # ebreak
                  fence
                  xori         s7, t2, -1219
                  sraw         a2, a5, t4
2486:             csrrs        zero, 0x340, a1
2487:             divw         ra, a7, a7
                  bgeu         s11, t4, 2500f
                  sllw         a5, t5, zero
                  csrrs        zero, 0x340, zero
                  csrrs        ra, 0x340, s4
                  beq          t1, s0, 2510f
                  mul          a2, s0, s3
                  nop
                  and          a5, s9, a2
                  bge          t3, a1, 2514f
                  srai         t2, t3, 5
                  and          s5, t0, a0
                  mul          s4, s2, a4
2500:             addi         s0, t3, -1650
                  bne          a6, t2, 2503f
                  divuw        t6, zero, a2
2503:             nop
                  remu         tp, a5, t5
                  auipc        s10, 1047415
                  lui          gp, 1037008
                  srai         a0, zero, 44
                  sub          s1, t2, a2
                  csrrc        s1, 0x340, zero
2510:             csrrw        s11, 0x340, t1
                  divuw        a4, s3, t6
                  addiw        s7, a7, 1013
                  divu         a4, s7, t0
2514:             csrrci       t0, 0x340, 25
                  srlw         a3, s8, t0
                  addi         s9, a2, -1198
                  bltu         a2, tp, 2520f
                  remuw        ra, t3, a1
                  andi         s0, tp, -991
2520:             andi         s9, tp, 1016
                  bne          t5, t2, 2529f
                  csrrs        t4, 0x340, zero
                  divw         s9, s3, sp
                  fence
                  remw         s0, t6, t0
                  srai         a5, t1, 41
                  div          a3, s3, gp
                  addiw        s1, s1, -1359
2529:             srli         tp, s1, 20
                  mulw         s9, zero, gp
                  srlw         s8, s3, s10
                  sub          t1, zero, s9
                  srlw         t5, s6, s0
                  divw         a6, a0, s3
                  divw         a7, t2, a5
                  nop
                  srlw         t5, s6, s2
                  srli         a2, s7, 63
                  sra          t6, tp, s5
                  mul          s4, t6, tp
                  sltu         s5, s8, a7
                  csrrci       s8, 0x340, 0
                  sra          s8, a6, s7
                  remu         s3, s5, s1
                  srliw        s10, s10, 10
                  ori          s4, s3, 1057
                  srai         s1, zero, 26
                  csrrs        s7, 0x340, t2
                  lui          s3, 1048401
                  addi         t5, zero, -603
                  fence.i
                  fence
                  slti         t0, s6, 113
                  bgeu         s10, a6, 2565f
                  bne          a2, s2, 2559f
                  csrrc        a4, 0x340, zero
                  beq          gp, sp, 2560f
                  fence.i
2559:             xor          s7, s0, t5
2560:             srli         s11, s4, 36
                  div          t1, a7, a5
                  slliw        s3, ra, 21
                  mulhsu       tp, t0, s6
                  sltu         t4, s1, a2
2565:             csrrwi       s4, 0x340, 2
                  div          t6, a2, zero
                  srli         s1, s8, 1
                  csrrc        s1, 0x340, s8
                  slt          s4, t6, t4
                  divuw        s6, ra, ra
                  remu         a2, s10, s11
                  bge          t3, t5, 2588f
                  mulw         ra, a6, a7
                  csrrsi       s1, 0x340, 0
                  csrrs        t0, 0x340, t2
                  divu         a0, s0, s8
                  divw         a0, t0, s2
                  mul          t2, ra, t1
                  sraiw        tp, t2, 26
                  xor          a6, t5, a3
                  andi         a6, s1, -358
                  addi         s11, t6, 1871
                  srai         a2, s4, 33
                  slliw        s6, t4, 11
                  sll          gp, t2, t1
                  and          a6, s0, t3
                  sltiu        t5, a0, 1346
2588:             srli         t5, s8, 26
                  divuw        s10, s8, sp
                  csrrwi       t3, 0x340, 8
                  sltu         ra, sp, a5
                  sll          ra, tp, t3
                  divuw        s11, t5, a5
                  sllw         s8, t0, ra
                  csrrwi       a3, 0x340, 7
                  bge          a1, t1, 2609f
                  sub          t3, t3, t0
                  addi         s3, t4, -1696
                  fence.i
                  fence
                  bltu         t5, t2, 2614f
                  srlw         a0, s11, a0
                  addw         a4, s6, s1
                  csrrw        t5, 0x340, t3
                  slliw        t2, a3, 20
                  slli         t4, s8, 55
                  mulh         t3, a7, t0
                  mulw         s11, s11, s5
2609:             addi         ra, s3, 1516
                  slt          s10, s9, a5
                  addw         a5, s11, sp
                  bgeu         s1, a5, 2616f
                  div          a2, gp, tp
2614:             addiw        t4, t5, -1293
                  xor          a0, s7, t6
2616:             srai         t6, s7, 38
                  div          s11, t3, s6
                  sllw         s7, s10, t4
                  sllw         gp, s6, a6
                  ori          t6, t4, 787
                  slti         s6, a1, -1282
                  ori          a5, a6, 486
                  srli         t3, t3, 45
                  remuw        s5, t4, a7
                  mulhsu       s7, a6, s10
                  srlw         s1, s0, tp
                  bltu         t4, s10, 2643f
                  slliw        a7, t4, 10
                  mul          gp, t5, s7
                  div          a0, a7, t0
                  csrrwi       t3, 0x340, 19
                  csrrwi       a6, 0x340, 26
                  mul          s1, s6, ra
                  slli         t6, s5, 52
                  csrrci       t2, 0x340, 0
                  divuw        t4, s3, s5
                  divuw        s6, t2, s7
                  csrrc        t0, 0x340, s4
                  mulhsu       t6, a4, s8
                  csrrsi       a6, 0x340, 0
                  andi         ra, a2, -1886
                  nop
2643:             csrrc        tp, 0x340, a0
                  slt          t4, s5, t0
                  csrrs        tp, 0x340, a4
                  div          t1, t1, ra
                  xori         a0, s10, 1807
                  auipc        s1, 1046960
                  slli         s5, sp, 37
                  rem          t1, s0, s5
                  add          s9, s1, a7
                  blt          t1, s2, 2668f
                  srliw        s6, s0, 19
                  csrrci       zero, 0x340, 0
                  xor          tp, s9, a0
                  sltu         s5, a1, s8
                  mulh         a6, s1, a1
                  fence
                  slti         a2, t4, -1628
                  beq          s1, a1, 2668f
                  csrrci       tp, 0x340, 0
                  srli         t2, a5, 40
                  or           s11, s10, a2
                  slti         t6, s7, 1437
                  and          a7, gp, t4
                  srliw        a7, s9, 27
                  and          a2, s1, ra
2668:             sraiw        s6, s11, 21
                  auipc        a6, 1014457
                  add          a2, t4, s0
                  lui          s9, 1030336
                  sll          s11, t3, t3
                  addi         s1, t6, -1491
                  sub          a2, s11, a0
                  csrrci       a2, 0x340, 10
                  srliw        s7, a4, 15
                  srai         s8, a4, 11
                  sraw         zero, a4, a1
                  mul          a6, s1, s1
                  blt          s0, s3, 2687f
                  sraiw        t1, s4, 24
                  remu         a2, gp, s4
                  addiw        s9, a1, -826
                  sra          gp, s11, zero
                  or           s8, t2, a4
                  srliw        a0, ra, 14
2687:             addw         s5, t3, s3
                  csrrsi       a2, 0x340, 0
                  div          tp, s5, s7
                  srliw        s6, s2, 22
                  slliw        a7, a7, 4
                  csrrwi       a6, 0x340, 10
                  srl          s0, tp, t0
                  mulw         s7, s7, t1
                  sll          tp, a5, sp
                  sltu         a3, s0, zero
                  nop
                  mulw         gp, s11, a4
                  bge          s5, t6, 2710f
                  nop
                  csrrw        gp, 0x340, t1
                  and          s11, a6, a0
                  csrrwi       s10, 0x340, 21
                  sub          t4, a5, t0
                  remuw        t1, t6, a4
                  srlw         s5, tp, s9
                  csrrw        t0, 0x340, t4
                  lui          s3, 505164
                  remw         tp, a2, s7
2710:             csrrc        s10, 0x340, a4
                  srl          s8, t5, s8
                  bge          s2, a0, 2724f
                  mulhu        s11, t0, s7
                  bgeu         t3, t0, 2730f
                  auipc        ra, 573575
                  rem          a0, a5, t4
                  or           t3, s7, a6
                  mul          s4, t3, zero
                  mulh         t1, a0, ra
                  xori         s10, zero, 804
                  remu         t4, s6, s3
                  bgeu         t5, s9, 2731f
                  remw         ra, s10, a6
2724:             .4byte 0x00100073 # ebreak
                  srl          a2, gp, s9
                  srai         ra, a0, 59
                  rem          a4, a5, t1
                  or           s7, t2, a6
                  addi         s7, a2, -744
2730:             sra          a4, a4, a2
2731:             addiw        s4, zero, 314
                  csrrsi       t2, 0x340, 21
                  csrrwi       s9, 0x340, 17
                  mulh         s8, a7, sp
                  csrrs        t0, 0x340, zero
                  ori          a7, s11, -497
                  subw         s10, t4, s11
                  csrrw        s0, 0x340, t2
                  add          s10, a4, t1
                  csrrwi       s6, 0x340, 20
                  sub          t1, s4, sp
                  auipc        t1, 784070
                  rem          s10, ra, s6
                  divu         s6, t4, s0
                  nop
                  csrrci       s9, 0x340, 26
                  bge          zero, s9, 2766f
                  mul          s10, t0, t0
                  csrrw        s1, 0x340, t1
                  bgeu         a6, s10, 2757f
                  and          s0, tp, t4
                  bne          t3, s0, 2770f
                  slti         s3, a6, 381
                  srlw         s3, s6, a6
                  bge          a0, t6, 2759f
                  divu         s0, s7, s8
2757:             div          t0, s1, a0
                  lui          ra, 819096
2759:             sra          s6, a2, a1
                  blt          s3, gp, 2772f
                  andi         a3, tp, 162
                  nop
                  mulhu        s0, a2, s11
                  andi         a4, s9, -1135
                  slliw        s4, t2, 22
2766:             divuw        a7, zero, a3
                  lui          a5, 909404
                  xori         a3, s4, -124
                  addw         gp, s8, a5
2770:             or           s10, s8, ra
                  mul          a3, a1, tp
2772:             addi         ra, s10, 2046
                  sub          gp, t1, a0
                  slt          s11, a1, s8
                  subw         s5, s10, a5
sub_2_22:         jal          t4, 12f
0:                jal          t1, 3f
1:                jal          s6, 6f
2:                jal          t1, 5f
3:                jal          t1, 11f
4:                jal          ra, 9f
5:                jal          a2, 4b
6:                jal          ra, 0b
7:                jal          ra, 8f
8:                jal          tp, 1b
9:                jal          s3, 13f
10:               jal          t1, 7b
11:               jal          ra, 2b
12:               jal          gp, 10b
13:               csrrsi       s8, 0x340, 21
                  divu         s8, zero, s2
                  slliw        t1, a5, 17
                  nop
                  bne          s7, s3, 2785f
                  bltu         t0, s8, 2792f
                  remw         s4, a5, a1
                  xori         t0, sp, 443
                  rem          s7, a5, s1
                  andi         s6, t5, 1665
2785:             blt          t6, sp, 2797f
                  subw         s8, a7, a1
                  srliw        a6, t6, 3
                  srl          s1, s9, t3
                  slt          ra, a3, sp
                  srliw        a2, s6, 22
                  sltiu        a7, a2, -1927
2792:             blt          a6, t0, 2808f
                  nop
                  lui          a3, 358211
                  csrrwi       ra, 0x340, 22
                  .4byte 0x00100073 # ebreak
2797:             csrrs        s3, 0x340, s8
                  blt          s1, t0, 2801f
                  beq          s0, s4, 2818f
                  add          t3, t4, a7
2801:             sltu         a4, t6, t1
                  slliw        a4, tp, 15
                  srlw         t0, s3, s0
                  bgeu         a5, a1, 2811f
                  sraw         a4, ra, s3
                  sltu         s8, ra, a6
                  beq          t5, t5, 2811f
2808:             bgeu         a0, t0, 2824f
                  csrrci       s8, 0x340, 0
                  csrrwi       t5, 0x340, 22
2811:             auipc        a4, 964665
                  bne          a2, t6, 2828f
                  sltu         a4, a5, t6
                  add          gp, s7, t0
                  lui          s8, 644200
                  subw         s6, t1, ra
                  fence.i
2818:             sra          s9, a4, zero
                  csrrsi       t4, 0x340, 0
                  auipc        s10, 388616
                  blt          t5, sp, 2829f
                  slliw        a0, s1, 22
                  sra          t6, t3, s2
2824:             divw         s4, a2, zero
                  srli         s11, t6, 56
                  lui          a6, 981758
                  auipc        s8, 883636
2828:             sraw         s10, a1, a4
2829:             .4byte 0x00100073 # ebreak
                  csrrci       s3, 0x340, 2
                  slliw        s1, gp, 2
                  mulw         t5, s0, zero
                  srliw        s4, s10, 26
                  slliw        zero, s8, 23
                  srai         t6, a5, 24
                  addiw        s11, gp, 639
                  fence.i
                  remu         s11, t4, s9
                  add          t4, t4, a3
                  mulhsu       tp, a6, s10
                  fence.i
                  fence
                  remw         zero, s2, ra
                  csrrsi       s4, 0x340, 27
                  and          s7, s8, a4
                  addiw        a6, s7, -671
                  slli         s5, s6, 20
                  csrrci       t3, 0x340, 19
                  slt          s5, sp, gp
                  csrrsi       t5, 0x340, 0
                  xori         s4, s5, 997
                  sraw         a6, ra, t5
                  sltu         a6, t2, t0
                  bgeu         a4, gp, 2872f
                  mulw         zero, a7, a4
                  sll          t5, a6, s7
                  srl          a0, sp, gp
                  remu         s7, s10, s4
                  subw         a6, a4, tp
                  rem          zero, s9, s10
                  div          s5, t4, s8
                  sraiw        s4, s5, 3
                  lui          s9, 899216
                  sraiw        s10, s7, 9
                  csrrwi       t5, 0x340, 29
                  fence
                  csrrw        s5, 0x340, t6
                  csrrw        a4, 0x340, sp
                  add          t6, s2, t3
                  srlw         tp, s6, zero
                  divw         s11, s8, zero
2872:             slti         t5, s3, 929
                  srli         s4, a5, 34
                  mulhsu       s1, s6, tp
                  slli         t0, s6, 4
                  srliw        s3, t0, 4
                  slliw        t4, a2, 11
                  rem          t6, s6, a6
                  xori         t3, a4, -1591
                  srlw         s1, s10, zero
                  csrrs        s10, 0x340, zero
                  divu         s5, s3, a7
                  addw         s8, sp, s10
                  or           gp, s5, s10
                  mulhsu       t3, s5, s8
                  divw         zero, t5, sp
                  srliw        a2, s8, 21
                  slliw        t5, s11, 16
                  srl          a5, a2, a4
                  bgeu         t4, s8, 2908f
                  blt          s10, gp, 2904f
                  csrrwi       t3, 0x340, 27
                  auipc        a6, 966431
                  sraw         a2, zero, sp
                  blt          s1, s9, 2898f
                  fence.i
                  remu         t5, tp, a1
2898:             rem          a6, s9, sp
                  bgeu         a4, s9, 2901f
                  sra          a0, ra, a1
2901:             slt          tp, a6, t2
                  add          s4, gp, s0
                  csrrs        t3, 0x340, s11
2904:             mulh         a7, s7, a7
                  remuw        s8, t5, a0
                  csrrs        s6, 0x340, s1
                  mul          a7, s4, t1
2908:             and          a7, a5, t1
                  bltu         t4, t6, 2918f
                  sra          s5, s9, a0
                  divw         s0, tp, t5
                  mul          a2, a5, a5
                  csrrw        ra, 0x340, s7
                  addw         t2, s5, a6
                  remuw        t4, a0, s0
                  sll          a7, t0, t6
                  slti         a6, s3, 202
2918:             mulhsu       s10, sp, s1
                  div          zero, t2, gp
                  divw         s6, gp, t2
                  addiw        s7, s2, -617
                  csrrw        s1, 0x340, t1
                  sub          s6, s11, a4
                  addiw        a2, a5, 1442
                  add          s1, a3, s1
                  addi         s11, zero, 2 #init loop 0 counter
                  divw         s0, a2, s3
                  csrrw        ra, 0x340, a5
                  csrrc        ra, 0x340, a5
                  remuw        s6, a3, sp
                  auipc        a7, 490441
                  addi         a4, zero, 8 #init loop 0 limit
                  mulw         s8, s7, s2
                  and          a7, a3, s0
sub_2_56_0_t:     addi         a5, s8, -488
                  addi         s11, s11, 6 #update loop 0 counter
                  csrrci       a3, 0x340, 17
                  mul          tp, tp, s11
                  mul          a3, s8, t1
                  fence
                  div          s1, s9, s2
                  div          s10, a2, s7
                  srl          s5, a5, s8
                  xori         ra, s7, 1884
                  xori         s7, s3, 556
                  fence
                  beq          s11, a4, sub_2_56_0_t #branch for loop 0
                  mulhu        tp, s3, s7
                  sll          s8, a1, a0
                  slli         a6, s7, 34
                  csrrsi       t1, 0x340, 0
                  slli         t2, s4, 60
                  csrrc        s4, 0x340, sp
                  blt          a2, s0, 2943f
                  mulhu        t1, s10, gp
                  slt          t0, s4, t5
                  sltiu        t2, s11, 1723
                  sltu         s10, s2, a6
                  beq          s9, s8, 2946f
                  addiw        a2, a5, 766
                  and          t3, s0, a2
                  sraiw        a4, t1, 30
                  divuw        ra, a4, tp
                  xori         t5, s4, -641
                  srli         zero, s1, 27
2943:             sra          s10, t2, s3
                  subw         a0, s1, sp
                  auipc        a0, 1048357
2946:             fence.i
                  auipc        s11, 833526
                  divw         t4, t4, s0
                  divuw        a6, s11, s2
                  fence
                  slli         s10, s4, 61
                  csrrs        s9, 0x340, zero
                  srli         s5, a4, 51
                  div          t0, a0, s8
                  csrrci       t2, 0x340, 0
                  sra          gp, s0, s4
                  csrrsi       s9, 0x340, 0
                  csrrci       zero, 0x340, 0
                  remuw        s0, s11, a4
                  mul          t4, t3, t4
                  sub          ra, a6, a7
                  sltiu        a4, a1, -1637
                  remw         tp, t4, a7
                  sra          s8, s1, s0
                  add          a4, s6, s1
                  addi         gp, a5, 1893
                  beq          s9, s0, 2980f
                  divw         zero, a6, t1
                  slli         t1, s3, 29
                  divu         t3, s8, s0
                  srliw        a4, s10, 25
                  sub          t4, gp, s8
                  bgeu         s6, a5, 2984f
                  sllw         tp, s10, a0
                  remw         a4, a1, a0
                  bne          s7, gp, 2985f
                  remuw        a6, s9, t5
                  sll          gp, s9, t5
                  divw         s0, t4, s0
2980:             blt          s3, s8, 2984f
                  or           t2, s5, gp
                  slliw        ra, tp, 14
                  slliw        tp, s10, 8
2984:             and          s8, t6, a0
2985:             srlw         t5, a4, s8
                  fence.i
                  add          t2, s10, t4
                  srl          t2, sp, a4
                  divw         a7, s1, ra
                  remu         a7, a1, s8
                  nop
                  slti         t6, a6, -615
                  divuw        t6, s8, t6
                  rem          ra, gp, a6
                  fence
                  addiw        s9, s5, 1930
                  lui          a4, 901435
                  slti         t5, zero, -766
                  ori          a5, s11, -1043
                  bltu         s9, a0, 3008f
                  remw         t5, a4, s2
                  fence.i
                  bne          a5, a0, 3015f
                  mul          s4, a1, s4
                  remuw        t2, a0, t4
                  xor          t0, s1, s5
                  csrrci       a2, 0x340, 0
3008:             csrrci       t3, 0x340, 0
                  slti         a0, s7, 262
                  auipc        a7, 422506
                  divuw        s8, s6, a0
                  remu         a3, s0, t3
                  sraiw        a3, t2, 12
                  divu         s8, s4, t1
3015:             csrrw        t2, 0x340, tp
                  sraw         t4, tp, a2
                  or           a0, tp, s11
                  blt          t4, a2, 3034f
                  mulhu        t6, s4, ra
                  subw         s1, t4, t5
                  auipc        tp, 977245
                  csrrsi       a5, 0x340, 22
                  or           s5, a2, a4
                  mulhu        a3, a6, s2
                  divuw        t6, t3, s0
                  srliw        zero, zero, 10
                  bgeu         t4, a1, 3031f
                  bge          a2, t3, 3046f
                  blt          s7, gp, 3040f
                  div          a5, s5, a7
3031:             addiw        s8, a2, -120
                  .4byte 0x00100073 # ebreak
                  divu         ra, t3, s0
3034:             mul          s4, ra, a4
                  lui          s4, 477665
                  divw         a6, a4, s2
                  fence.i
                  mul          s3, s10, s0
                  remu         s3, s8, s10
3040:             sltiu        s8, a7, 1596
                  mul          s11, tp, gp
                  csrrwi       s3, 0x340, 3
                  and          a0, s9, ra
                  div          t5, ra, s6
                  fence.i
3046:             srliw        a2, s2, 25
                  fence
                  blt          t5, sp, 3055f
                  sub          s6, t2, zero
                  nop
                  csrrsi       a6, 0x340, 0
                  divu         t6, t4, s0
                  rem          s0, a7, s0
                  sltu         s10, a0, tp
3055:             mulw         a5, t0, t6
                  nop
                  divuw        t5, a7, s1
                  mulh         t4, ra, ra
                  addw         s5, sp, tp
                  remu         a6, s11, s9
                  slli         a7, a3, 15
                  csrrw        a6, 0x340, s8
                  sub          a0, s3, s11
                  div          a7, t3, s9
                  xori         a7, a1, -1378
                  bne          s1, a6, 3072f
                  bltu         s10, a4, 3083f
                  or           t5, a3, t0
                  add          a7, tp, a4
                  bge          t5, t0, 3088f
                  csrrc        a4, 0x340, zero
3072:             bge          gp, s8, 3082f
                  rem          t1, a1, s6
                  sltu         zero, a0, t0
                  mulhu        s10, s8, tp
                  csrrw        gp, 0x340, s5
                  slt          tp, s11, s10
                  xori         s5, sp, -1967
                  csrrci       s11, 0x340, 5
                  mulw         a0, a4, t0
                  addiw        s5, t0, 1908
3082:             sub          s5, a0, s9
3083:             sllw         a0, s10, s1
                  srl          a4, t2, a2
                  remw         s11, tp, a2
                  csrrci       s8, 0x340, 0
                  csrrs        s5, 0x340, t0
3088:             and          s11, a7, a5
                  addw         ra, a0, s8
                  addiw        t0, s4, -1948
                  ori          s4, s5, 57
                  sraiw        t6, s9, 19
                  slli         tp, s3, 20
                  sra          t3, s5, t2
                  remuw        t6, tp, a3
                  .4byte 0x00100073 # ebreak
                  subw         a0, s4, t3
                  srliw        zero, a0, 14
                  csrrs        t0, 0x340, t3
                  sltiu        s0, t2, -819
                  subw         s5, a7, a4
                  csrrsi       zero, 0x340, 0
                  nop
                  srliw        a3, s8, 14
                  sltiu        s4, t3, -497
                  auipc        a6, 915953
                  sltu         s1, s11, a4
                  slli         a3, sp, 43
                  ori          s7, tp, -1607
                  sltiu        s9, a1, -906
                  bge          t2, a4, 3130f
                  add          a0, a3, t6
                  add          a3, t5, sp
                  mulhsu       a5, s10, s4
                  slli         t0, gp, 55
                  addw         s0, a1, t1
                  remw         a6, a1, t2
                  sll          a6, sp, s2
                  remw         t2, zero, t0
                  auipc        s3, 1045770
                  andi         gp, a5, 1996
                  rem          s11, s3, a6
                  sllw         a0, sp, s9
                  addi         zero, t0, 948
                  mulhsu       a2, a1, a0
                  .4byte 0x00100073 # ebreak
                  remuw        a0, s11, a7
                  csrrsi       a5, 0x340, 15
                  slliw        s1, a6, 23
3130:             csrrwi       ra, 0x340, 2
                  srai         zero, s8, 1
                  xori         t2, s0, 394
                  divu         s3, t3, a6
                  bgeu         ra, sp, 3146f
                  srli         s0, s10, 43
                  divuw        s6, s6, tp
                  slti         gp, s10, 1596
                  addi         s4, s9, 2041
                  remw         s7, s1, s0
                  srliw        s8, a1, 22
                  xor          s7, s11, a1
                  blt          s5, t0, 3158f
                  fence.i
                  blt          s9, a5, 3160f
                  addiw        t1, s11, -841
3146:             addiw        a3, s3, 2012
                  csrrs        tp, 0x340, s3
                  csrrc        t6, 0x340, zero
                  fence.i
                  bltu         a5, s5, 3157f
                  fence
                  srlw         gp, t5, a4
                  addiw        gp, t1, -682
                  and          t6, a0, s2
                  slliw        a3, s7, 18
                  sltu         s5, a0, s1
3157:             div          a6, a1, a7
3158:             csrrc        tp, 0x340, s1
                  bltu         s2, a4, 3175f
3160:             slliw        a0, s5, 16
                  fence.i
                  lui          s0, 990575
                  mul          s9, sp, s5
                  nop
                  addiw        s9, t5, -678
                  slliw        gp, a7, 8
                  sltu         s1, s11, t3
                  bne          t0, s8, 3171f
                  slt          zero, s11, s1
                  csrrw        ra, 0x340, a7
3171:             auipc        s1, 981506
                  sltu         a2, sp, s4
                  andi         ra, s10, 783
                  divw         ra, sp, ra
3175:             srlw         s1, ra, a3
                  srli         t1, t3, 50
                  sraiw        a3, t1, 17
                  srli         t4, s8, 31
                  xori         s4, ra, -1254
                  divw         a3, t0, s8
                  sltu         s10, a6, a7
                  xori         s11, t4, -273
                  bltu         s0, s4, 3201f
                  remuw        a7, s4, t2
                  csrrwi       gp, 0x340, 12
                  bge          t2, t5, 3197f
                  subw         t5, s4, t6
                  bgeu         ra, t1, 3191f
                  fence.i
                  sltiu        zero, s11, -318
3191:             beq          t5, s6, 3193f
                  sraw         a7, s4, a4
3193:             sltiu        a6, a3, 1471
                  divu         ra, s5, a7
                  sltu         s1, a7, a2
                  xori         gp, t4, 644
3197:             mulw         a4, gp, t1
                  srl          ra, s5, ra
                  bge          t1, a4, 3208f
                  srai         t4, zero, 53
3201:             bgeu         zero, s0, 3212f
                  .4byte 0x00100073 # ebreak
                  fence.i
                  mulh         t2, t5, s9
                  ori          a2, zero, 2019
                  remw         t4, a1, gp
                  blt          a1, t1, 3219f
3208:             divuw        a4, s8, gp
                  remw         t1, a6, t1
                  .4byte 0x00100073 # ebreak
                  addw         a6, s3, s6
3212:             divu         a0, t4, s9
                  srlw         s10, s11, sp
                  andi         s7, s3, -1037
                  csrrwi       s4, 0x340, 22
                  srli         t1, t2, 15
                  bne          s3, s4, 3226f
                  srl          zero, t2, s10
3219:             addw         s8, t5, a6
                  slli         zero, gp, 5
                  mulhsu       a2, t6, a5
                  slli         zero, s10, 33
                  sraiw        a0, s3, 14
                  slli         t1, a2, 22
                  mul          a5, s3, s6
3226:             subw         s1, s8, zero
                  nop
                  div          t6, a5, s4
                  xor          s0, t5, s5
                  remuw        t2, s1, a7
                  sltiu        t6, s11, -921
                  csrrwi       s6, 0x340, 11
                  csrrsi       a3, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  andi         ra, ra, 1616
                  slt          a5, s4, a6
                  div          t3, t5, t0
                  divw         s10, s3, s8
                  xori         zero, t5, 1
                  addiw        a0, t6, 924
                  add          s8, s6, t4
                  sllw         s9, t2, t1
                  slti         t6, s0, 1080
                  sllw         s5, ra, t0
                  lui          s8, 454890
                  remw         zero, s4, ra
                  nop
                  nop
                  auipc        s7, 980524
                  mulhu        s8, a1, ra
                  sllw         gp, a5, t2
                  addi         s10, tp, 181
                  div          a0, s5, t5
                  sra          ra, t3, s9
                  slli         s7, t1, 44
                  xori         tp, t6, 1267
                  srlw         t4, a4, s2
                  fence
                  srl          s6, s3, s5
                  sra          s4, s10, s0
                  mulh         t6, t1, a2
                  sll          s8, a7, t0
                  slliw        t2, a1, 7
                  addi         s3, a6, 1007
                  srai         ra, s11, 5
                  mulhsu       s6, zero, zero
                  bgeu         s7, sp, 3279f
                  mul          ra, a1, t2
                  xori         s11, sp, 126
                  auipc        s7, 455031
                  remuw        s10, tp, a1
                  bltu         s1, s0, 3276f
                  srliw        s11, a5, 15
                  sraiw        s7, a0, 1
                  auipc        ra, 1033788
3276:             csrrw        ra, 0x340, s9
                  bltu         a6, s0, 3284f
                  srai         tp, a3, 15
3279:             fence
                  div          s6, tp, s5
                  .4byte 0x00100073 # ebreak
                  beq          s5, gp, 3294f
                  srlw         a7, a6, ra
3284:             blt          s6, s0, 3288f
                  bgeu         s11, s7, 3298f
                  or           zero, s6, s9
                  sraiw        s0, t2, 21
3288:             remu         s6, a0, ra
                  sltiu        s4, s11, 954
                  or           a6, t6, s0
                  sraw         t6, s6, a7
                  srli         zero, s3, 2
                  sllw         s7, t6, s1
3294:             blt          a5, s4, 3302f
                  csrrwi       a3, 0x340, 26
                  srlw         t0, s1, sp
                  slli         s8, s10, 50
3298:             rem          t4, s11, tp
                  csrrsi       t6, 0x340, 1
                  bne          a3, a3, 3313f
                  srliw        s9, ra, 0
3302:             mulw         a5, a3, t2
                  bge          zero, s4, 3307f
                  srlw         t1, a2, a5
                  and          s3, s0, sp
                  xor          zero, t2, s10
3307:             mulw         s5, t5, a7
                  slliw        s7, s6, 6
                  remw         t2, t5, t6
                  addw         t0, s9, tp
                  csrrw        a0, 0x340, a6
                  srl          t2, s7, t5
3313:             auipc        s11, 523537
                  .4byte 0x00100073 # ebreak
                  add          a0, s10, a4
                  sll          s5, a4, t1
                  csrrw        s0, 0x340, s0
                  csrrwi       t6, 0x340, 27
                  slliw        a3, a2, 27
                  div          ra, t1, a6
                  remw         a7, a4, s0
                  divuw        s3, a7, s9
                  blt          ra, gp, 3341f
                  or           t0, a3, t2
                  lui          t2, 354541
                  auipc        a5, 845288
                  fence.i
                  and          s1, s0, a7
                  remuw        a5, tp, s2
                  sltiu        a7, t6, -1876
                  slti         s10, a5, 1977
                  csrrsi       ra, 0x340, 29
                  sra          t5, s2, s7
                  xori         a3, a3, -1861
                  bge          s9, s10, 3343f
                  xori         s7, t1, -1823
                  div          gp, t5, t3
                  srl          a3, s1, s5
                  divu         s6, a1, zero
                  fence.i
3341:             sub          s1, s0, a2
                  andi         zero, t5, -1226
3343:             remu         a0, zero, s0
                  add          s9, s3, t1
                  .4byte 0x00100073 # ebreak
                  nop
                  sllw         t1, s9, a0
                  addi         a6, a1, -684
                  srl          t6, t1, t6
                  sra          s8, s3, t1
                  subw         t6, tp, s2
                  csrrsi       t2, 0x340, 0
                  csrrs        a3, 0x340, zero
                  srl          t4, s1, s9
                  bge          s2, t2, 3361f
                  mulhsu       a6, a7, ra
                  sraw         s8, a3, ra
                  bgeu         ra, a4, 3374f
                  slliw        a4, tp, 0
                  beq          t4, a3, 3369f
3361:             remu         s9, s10, s1
                  csrrwi       s1, 0x340, 8
                  sraiw        s4, t6, 17
                  sub          s3, a4, s11
                  divu         s7, s6, t2
                  ori          s11, s1, -1513
                  csrrci       gp, 0x340, 0
                  srli         s10, a1, 27
3369:             divu         s3, s3, t0
                  slli         s7, a4, 50
                  addiw        s1, t0, 1139
                  nop
                  and          s5, s4, tp
3374:             divu         s10, s4, s11
                  addiw        t0, s9, -1114
                  bne          a3, a6, 3388f
                  csrrci       t1, 0x340, 10
                  bltu         a6, tp, 3390f
                  csrrwi       s6, 0x340, 7
                  remuw        s1, s11, zero
                  nop
                  remw         t1, s1, s1
                  slliw        s6, s10, 6
                  sltu         s11, s6, t2
                  mulh         gp, t0, ra
                  sraiw        s0, s5, 20
                  rem          a2, ra, t6
3388:             fence
                  csrrsi       tp, 0x340, 9
3390:             lui          s3, 777807
                  csrrw        a3, 0x340, t3
                  xor          s6, t2, a1
                  fence
                  csrrwi       a3, 0x340, 27
                  mulh         tp, a5, sp
                  csrrc        t5, 0x340, zero
                  sll          zero, a1, s5
                  remw         a0, a0, s5
                  srlw         a7, t1, t0
                  lui          a0, 964448
                  addw         a3, a1, s2
                  csrrs        a2, 0x340, zero
                  ld           t4, 8(s2)
                  divu         a4, s8, s7
                  addi         s2, s2, 24
                  divu         ra, a2, t3
                  auipc        s0, 904705
5793:             addi x6, x29, 1
5793:             jalr x6, x6, 0
sub_5:            remw         t6, t0, s4
                  addi         s2, s2, -104
                  subw         a2, s1, s1
                  remu         s5, a4, zero
                  lui          s4, 685793
                  csrrs        s8, 0x340, t5
                  sd           t4, 8(s2)
                  nop
                  la           s9, region_1+1198 #start riscv_load_store_rand_instr_stream_0
                  lb           t3, -197(s9)
                  lbu          s7, 156(s9)
                  .4byte 0x00100073 # ebreak
                  lh           t6, -228(s9)
                  csrrc        a5, 0x340, zero
                  lhu          t2, -250(s9)
                  lb           t0, -249(s9)
                  div          a7, t5, t5
                  sb           t1, -125(s9)
                  lb           a3, -47(s9)
                  csrrs        s5, 0x340, gp
                  csrrci       s3, 0x340, 0
                  csrrw        s5, 0x340, t6
                  lb           a7, 197(s9)
                  lb           a6, -241(s9)
                  lbu          a0, 171(s9)
                  lbu          a5, 113(s9)
                  add          a4, s6, sp
                  slli         a4, s4, 42
                  slti         gp, t4, 181
                  xori         a7, a4, -1518
                  lhu          s7, -236(s9)
                  sd           gp, 90(s9)
                  fence
                  divw         t6, t0, s5
                  lbu          zero, -256(s9)
                  slliw        t1, zero, 11
                  rem          gp, t2, t6
                  lhu          gp, 16(s9)
                  lui          s4, 761094
                  ori          s5, a0, -1899
                  divuw        t2, s9, gp
                  andi         t5, s0, -1253
                  rem          t1, s3, t3
                  sb           s1, -13(s9)
                  lhu          s10, 26(s9)
                  slliw        t1, gp, 27
                  sltiu        a5, s1, 1490
                  sw           a6, -62(s9)
                  srli         a6, s11, 51
                  lbu          t4, 31(s9)
                  rem          ra, s10, s8
                  add          s5, s2, s11
                  addiw        a5, a3, -1651
                  sb           s8, -51(s9)
                  lbu          s5, 135(s9) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_0+1972 #start riscv_load_store_hazard_instr_stream_0
                  mulhu        t0, t0, t0
                  lbu          t2, -63(s5)
                  rem          a2, t5, s3
                  lbu          gp, -63(s5)
                  lbu          ra, -63(s5)
                  sb           a2, -63(s5)
                  lb           a7, -23(s5)
                  lbu          t2, -23(s5)
                  lb           t1, 14(s5)
                  srli         s7, s4, 19
                  sb           a1, 14(s5)
                  lhu          a6, 14(s5)
                  divw         t4, s8, s4
                  lb           gp, 14(s5)
                  lhu          zero, 14(s5)
                  lb           s0, 14(s5)
                  sb           s0, 14(s5)
                  slt          a3, a1, a7
                  sh           s10, 14(s5)
                  mulhsu       t1, s2, zero
                  lbu          a2, 14(s5) #end riscv_load_store_hazard_instr_stream_0
sub_5_3:          jal          t4, 7f
0:                jal          ra, 4f
1:                jal          ra, 2f
2:                jal          s10, 10f
3:                jal          ra, 5f
4:                jal          s8, 8f
5:                jal          ra, 0b
6:                jal          ra, 1b
7:                jal          ra, 3b
8:                jal          ra, 9f
9:                jal          tp, 6b
10:               csrrc        t3, 0x340, a1
                  la           a6, region_1+795 #start load_store_instr_stream_1
                  sb           s10, 30(a6)
                  la           s8, region_1+956 #start load_store_instr_stream_0
                  sb           sp, 44(a6)
                  sh           zero, 838(s8)
                  lbu          s9, -527(s8)
                  ld           s0, 428(s8)
                  sb           ra, 615(s8)
                  sb           t5, -6(a6)
                  lb           gp, 48(a6)
                  lwu          t5, -324(s8)
                  sh           s1, -258(s8)
                  lh           t4, -5(a6)
                  lb           zero, 30(a6) #end load_store_instr_stream_1
                  lbu          s3, -302(s8) #end load_store_instr_stream_0
                  la           a2, region_1+749 #start riscv_hazard_instr_stream_0
                  sraw         s1, a5, s1
                  lb           s8, -10(a2)
                  csrrwi       s1, 0x340, 3
                  sh           s1, -61(a2)
                  sll          s9, s9, s1
                  subw         s10, ra, ra
                  srai         a5, ra, 45
                  sb           s10, 25(a2)
                  sb           s10, -63(a2)
                  lb           s9, 36(a2)
                  ld           s10, -45(a2)
                  mulh         s8, ra, a5
                  lbu          s10, 63(a2)
                  lh           s10, 41(a2)
                  srlw         a5, s10, a5
                  addi         s1, s10, 1097
                  lh           ra, -19(a2)
                  sb           ra, 48(a2)
                  lb           s8, 6(a2)
                  sb           ra, -18(a2)
                  lh           s8, -31(a2)
                  lbu          s8, -8(a2)
                  lbu          s9, -52(a2)
                  sh           s9, 47(a2)
                  sb           s10, 28(a2)
                  mulhu        a5, s9, s1
                  lh           s9, 45(a2)
                  sb           a5, 9(a2)
                  sb           ra, 22(a2)
                  lw           s10, -37(a2)
                  lb           ra, -39(a2)
                  slli         s9, s9, 24
                  lh           s1, 63(a2)
                  lb           s8, -55(a2)
                  lb           ra, -14(a2)
                  lb           s1, 58(a2)
                  sb           a5, -42(a2) #end riscv_hazard_instr_stream_0
                  addi         t0, zero, 5 #init loop 0 counter
                  addiw        a6, a3, 1485
                  divuw        a0, zero, zero
                  mulhsu       s0, a5, t6
                  .4byte 0x00100073 # ebreak
                  sllw         s4, t2, s4
                  addiw        a2, t2, -793
                  sraw         ra, s11, s1
                  csrrsi       s9, 0x340, 0
                  mulh         zero, a6, t4
                  csrrw        t4, 0x340, t5
                  addi         t3, zero, -16 #init loop 0 limit
                  divw         s10, t2, s11
                  or           t5, t0, a5
                  auipc        zero, 523297
                  slt          s8, t6, s3
                  sllw         t4, s10, a1
                  add          s8, t5, s6
sub_5_8_0_t:      slti         a0, t5, 1314
                  mulhu        zero, s2, a1
                  addi         t0, t0, -3 #update loop 0 counter
                  sltu         a0, s0, a6
                  bge          t0, t3, sub_5_8_0_t #branch for loop 0
                  and          a3, t0, s4
                  la           s10, region_1+1289 #start load_store_instr_stream_1
                  sh           ra, 15(s10)
                  la           ra, region_1+1899 #start load_store_instr_stream_2
                  la           s8, region_1+1740 #start load_store_instr_stream_0
                  lbu          s3, -49(s10)
                  sb           tp, 58(s10)
                  la           a2, region_1+292 #start load_store_instr_stream_3
                  lb           a3, -195(s8)
                  sb           t1, -30(s8)
                  sb           s3, 214(s8)
                  lb           s4, -46(s8)
                  lb           s3, -640(ra)
                  sb           s10, -1882(ra)
                  lb           gp, 60(s10)
                  lbu          s9, 52(s10)
                  lb           s1, -54(s10)
                  lwu          a6, 23(s10)
                  lb           s5, 72(s8)
                  lbu          zero, -1094(ra)
                  lb           a4, 1167(a2)
                  lbu          gp, -1095(ra)
                  lbu          t1, 54(s10)
                  sb           a3, -1704(ra)
                  lb           s9, 1243(a2)
                  lb           t4, 949(a2)
                  lw           gp, 27(s10)
                  sb           s2, 1547(a2)
                  lbu          zero, -1650(ra) #end load_store_instr_stream_2
                  lb           t3, 145(a2) #end load_store_instr_stream_3
                  lbu          t3, -36(s10) #end load_store_instr_stream_1
                  lb           t0, 203(s8) #end load_store_instr_stream_0
                  la           a2, region_0+1435 #start load_store_instr_stream_1
                  lh           a5, -457(a2)
                  la           a3, region_1+61 #start load_store_instr_stream_0
                  lb           a6, -726(a2)
                  lb           t3, -140(a2)
                  lb           t0, 52(a3)
                  lh           a0, -473(a2)
                  lh           s7, -1153(a2)
                  lb           tp, -8(a3)
                  lbu          s6, -801(a2)
                  lb           a0, 215(a3)
                  lbu          s11, -2(a3)
                  sb           t6, -52(a3)
                  lbu          ra, -1266(a2)
                  lbu          a5, -1238(a2)
                  lbu          t1, 136(a3)
                  lbu          gp, -1148(a2) #end load_store_instr_stream_1
                  lb           a4, 216(a3) #end load_store_instr_stream_0
sub_5_2:          jal          t4, 8f
0:                jal          ra, 1f
1:                jal          ra, 3f
2:                jal          s1, 6f
3:                jal          ra, 5f
4:                jal          t1, 9f
5:                jal          a0, 2b
6:                jal          ra, 10f
7:                jal          t1, 4b
8:                jal          a6, 7b
9:                jal          t6, 0b
10:               jal          t1, 11f
11:               remuw        gp, s1, tp
                  la           s7, region_0+508 #start riscv_hazard_instr_stream_1
                  lbu          s10, -98(s7)
                  sb           t1, 825(s7)
                  srli         s11, a7, 2
                  divu         s10, s11, t5
                  csrrsi       s10, 0x340, 0
                  csrrw        s11, 0x340, s10
                  lb           s11, 1332(s7)
                  lb           s0, 1327(s7)
                  sb           s0, 1190(s7)
                  lb           t5, -123(s7)
                  lbu          s0, 1073(s7)
                  lbu          a7, 85(s7)
                  fence
                  sb           a7, -213(s7)
                  remw         t1, s11, s11
                  csrrci       t5, 0x340, 0
                  slti         t5, s0, -1490
                  lbu          s10, 847(s7)
                  lbu          t5, 291(s7)
                  lbu          a7, 1075(s7)
                  sb           s0, 78(s7)
                  sllw         s11, s11, t5
                  lb           t1, 389(s7)
                  addw         s11, s11, t5
                  lbu          s10, 997(s7)
                  lbu          t5, -204(s7)
                  srliw        s11, a7, 11
                  and          s0, s11, t1
                  lbu          a7, 367(s7)
                  csrrsi       s10, 0x340, 0
                  sb           t1, 132(s7)
                  sb           s11, -255(s7)
                  csrrwi       t1, 0x340, 21
                  sllw         t5, s0, t1
                  divw         t1, s0, s10
                  lwu          a7, 1476(s7)
                  add          s11, t5, t5
                  sh           t1, 700(s7)
                  xori         a7, s11, -535
                  sb           s0, 1487(s7)
                  sb           s10, 855(s7)
                  mulw         s11, t5, a7
                  rem          s10, t5, t5
                  lw           t1, -44(s7)
                  nop
                  slli         s10, s0, 29
                  lbu          s10, -23(s7)
                  lhu          s11, 946(s7) #end riscv_hazard_instr_stream_1
                  la           s11, region_1+681 #start riscv_load_store_rand_instr_stream_1
                  subw         t5, t1, a7
                  sraiw        zero, a6, 16
                  lbu          t0, 13(s11)
                  lbu          t6, 3(s11)
                  lui          a2, 1013687
                  and          t1, a3, t1
                  sh           zero, 9(s11)
                  mul          t5, a0, zero
                  lbu          s10, 14(s11)
                  sh           s8, 1(s11)
                  srli         t4, s6, 43
                  lbu          t6, 6(s11)
                  srliw        s6, s0, 17
                  sw           s11, 11(s11)
                  sb           t2, 2(s11)
                  lbu          s3, 6(s11)
                  div          s4, s6, a4
                  sra          s8, sp, gp
                  ori          t5, t4, 964
                  fence.i
                  sb           s2, 1(s11)
                  remuw        gp, t4, s10
                  and          s4, ra, s9
                  lbu          t4, 1(s11)
                  srli         ra, s5, 30
                  xor          s7, t1, t2
                  addi         s4, a3, -279
                  lh           s1, 1(s11)
                  .4byte 0x00100073 # ebreak
                  csrrsi       s5, 0x340, 0
                  sh           a6, 9(s11)
                  sltu         t5, a2, t5
                  sh           s11, 1(s11)
                  div          t2, tp, sp
                  lbu          s8, -12(s11)
                  sraw         a4, s0, a4
                  add          s3, s6, ra
                  sb           s1, -4(s11)
                  fence.i
                  lb           s0, 6(s11) #end riscv_load_store_rand_instr_stream_1
                  la           ra, region_1+1120 #start load_store_instr_stream_1
                  la           a6, region_0+1284 #start load_store_instr_stream_0
                  lb           a7, -17(ra)
                  lb           s7, -170(a6)
                  sb           a5, 53(ra)
                  lbu          s8, 147(a6)
                  lb           s3, 48(ra)
                  lhu          t0, 40(ra)
                  lbu          a5, 114(a6)
                  lb           s8, -58(ra)
                  sb           ra, 249(a6)
                  sh           s11, 46(ra)
                  sb           s3, 43(ra) #end load_store_instr_stream_1
                  sh           ra, 190(a6) #end load_store_instr_stream_0
                  la           gp, region_0+1324 #start riscv_load_store_hazard_instr_stream_1
                  lb           s8, 54(gp)
                  lbu          s4, -64(gp)
                  lbu          t6, -64(gp)
                  mulhsu       a5, a5, a0
                  sh           s3, -64(gp)
                  lb           s10, -49(gp)
                  csrrci       a3, 0x340, 0
                  lbu          a3, -32(gp)
                  sh           a6, -42(gp)
                  sb           s9, 31(gp)
                  sb           gp, 31(gp)
                  lh           zero, 4(gp)
                  divu         s8, s2, a3
                  sb           a6, 4(gp)
                  lhu          t2, 4(gp)
                  lbu          t0, 57(gp)
                  lh           s6, -54(gp) #end riscv_load_store_hazard_instr_stream_1
                  slli         a4, s8, 36
                  addi         zero, s9, 866
                  mulh         zero, a1, t6
                  slt          t5, s5, t3
                  srai         a5, s4, 56
                  sraiw        ra, t0, 7
                  mulhu        a2, a7, s1
                  nop
                  mulhu        zero, t4, a6
                  remuw        s10, a5, a0
                  xor          t3, s4, a5
                  slt          a6, sp, s11
                  blt          a4, sp, 28f
                  mulhsu       zero, a6, a7
                  csrrsi       a2, 0x340, 1
                  subw         s0, tp, sp
                  addw         t3, a2, s0
                  csrrsi       t5, 0x340, 11
                  srai         zero, t4, 57
                  addiw        a7, s8, 1983
                  slt          a2, ra, s2
                  srli         ra, gp, 25
                  subw         a7, s0, s9
                  mulhsu       a5, s11, s4
                  sltu         s1, a3, tp
                  sllw         zero, s6, s11
                  sllw         a0, s8, s6
                  rem          s10, s1, a6
28:               blt          a6, zero, 42f
                  sra          a0, s7, t5
                  mulhu        ra, gp, t3
                  rem          s0, s2, s10
                  sraiw        a7, a1, 9
                  csrrsi       s4, 0x340, 18
                  or           a2, s10, s9
                  remuw        s1, s2, a1
                  bne          ra, a1, 52f
                  csrrw        a2, 0x340, a5
                  divw         tp, s0, t0
                  remu         t3, s1, t5
                  sllw         t1, s0, s4
                  fence
42:               srl          s3, s1, s10
                  slti         t1, tp, 1889
                  divu         t1, a6, a2
                  srlw         s8, a1, t6
                  mul          s5, a4, s10
                  srli         a3, a4, 56
                  sltiu        t4, gp, -883
                  csrrw        s7, 0x340, s11
                  beq          t2, a7, 70f
                  subw         a3, t3, a0
52:               mulhu        s11, a0, a4
                  sub          s6, s0, s7
                  csrrc        s9, 0x340, zero
                  csrrci       s3, 0x340, 0
                  ori          t3, a4, 1024
                  slti         s8, tp, 1789
                  and          zero, ra, a0
                  beq          a2, t6, 78f
                  sraiw        s0, zero, 18
                  mulw         t0, t0, s3
                  sllw         s5, a4, t2
                  auipc        s6, 390520
                  sra          t5, t6, s6
                  divu         ra, a0, s1
                  sltu         a5, s6, a0
                  csrrs        s8, 0x340, a4
                  slti         a2, s4, -271
                  xor          t5, s11, t2
70:               csrrs        s4, 0x340, zero
                  or           a7, t2, s9
                  or           tp, t2, s8
                  fence
                  sltu         s5, t5, a1
                  mulw         t6, s4, t0
                  andi         a6, t3, 1837
                  lui          t5, 452478
78:               remuw        s3, t2, a0
                  blt          s11, s10, 93f
                  xori         s10, a0, -277
                  srl          s5, t2, ra
                  subw         a3, gp, t4
                  remuw        t1, sp, a7
                  rem          a6, a0, s2
                  addiw        ra, s10, 767
                  csrrc        s0, 0x340, zero
                  csrrc        a0, 0x340, zero
                  andi         a3, a6, 2014
                  andi         ra, t0, 1783
                  sllw         s7, s2, s5
                  srai         a5, s0, 43
                  lui          a4, 930028
93:               sltiu        s5, s4, 1103
                  csrrwi       a5, 0x340, 6
                  divuw        tp, a7, s8
                  divw         a2, s5, s7
                  auipc        a4, 736200
                  sltu         a2, a7, a5
                  remuw        t4, t0, t3
                  mulh         t6, s0, s8
                  divuw        s5, s1, a1
                  fence.i
                  xor          t2, s10, s7
                  remw         t3, s3, s3
                  csrrci       s7, 0x340, 25
                  xor          a6, t2, a4
                  mulh         s0, t1, a4
                  csrrs        s3, 0x340, zero
                  sub          t1, ra, s3
                  div          s7, a7, s9
                  srlw         a5, a6, s8
                  nop
                  divw         s10, zero, s3
                  addiw        s5, s2, -1557
                  csrrs        s1, 0x340, zero
                  slliw        ra, a1, 25
                  bltu         s9, s9, 131f
                  addi         s9, s4, 1463
                  rem          a6, a0, sp
                  srl          t0, s11, s3
                  beq          s5, s2, 138f
                  lui          t2, 460267
                  bgeu         a3, sp, 136f
                  csrrs        s8, 0x340, zero
                  divu         a5, t5, s1
                  rem          zero, zero, tp
                  sll          t4, t0, t4
                  subw         s6, s3, s4
                  lui          zero, 1014726
                  csrrci       a4, 0x340, 0
131:              mulw         zero, t4, s4
                  remw         t6, t3, s11
                  csrrw        s5, 0x340, s9
                  sll          a0, a6, t0
                  auipc        s0, 1047378
136:              bne          a5, s1, 141f
                  divuw        a3, t4, s10
138:              ori          s3, s4, -1722
                  lui          t5, 490783
                  remuw        s0, t1, t1
141:              csrrw        s6, 0x340, s7
                  bgeu         s9, t6, 144f
                  bge          s3, t1, 147f
144:              div          s7, t2, tp
                  add          zero, s2, gp
                  rem          s10, tp, t5
147:              sltiu        t3, s6, -486
                  ori          s10, s6, 1851
                  fence
                  addw         zero, s5, t6
                  slti         s10, s9, -384
                  csrrci       zero, 0x340, 22
                  lui          t5, 1047434
                  addw         s10, s8, a1
                  addiw        t1, s3, -1853
                  srl          t2, t0, t2
                  mul          s9, a5, s2
                  sll          s4, zero, s9
                  srl          a5, a1, a4
                  mulhsu       s8, t0, t2
                  xori         a0, s0, -1894
                  csrrci       t5, 0x340, 0
                  or           t3, s6, a4
                  mulw         t6, zero, s8
                  fence.i
                  sllw         s3, tp, s10
                  add          s4, s3, s4
                  bne          t4, s9, 179f
                  and          a0, a7, s0
                  xori         zero, a7, -1693
                  slt          tp, a3, a2
                  csrrwi       a4, 0x340, 29
                  remuw        s3, t2, t1
                  sub          a7, a1, zero
                  addi         s9, a2, -155
                  bne          t4, gp, 194f
                  sltu         s0, t1, s4
                  addi         s10, s11, 1983
179:              sllw         t5, a7, a3
                  and          zero, t4, a2
                  csrrw        t3, 0x340, a7
                  slliw        t3, a7, 6
                  csrrw        s5, 0x340, s5
                  slli         zero, a4, 23
                  add          t1, t2, t0
                  xor          gp, a3, s5
                  addi         a3, s7, -346
                  remw         s3, s1, t5
                  mulh         s3, s9, gp
                  lui          zero, 1044021
                  nop
                  divw         s7, a1, t5
                  blt          s1, a5, 205f
194:              ori          s7, s5, 407
                  csrrwi       s1, 0x340, 9
                  fence
                  srli         s10, a1, 10
                  and          s0, tp, gp
                  csrrs        t5, 0x340, zero
                  nop
                  bltu         t0, tp, 216f
                  divw         s4, s0, s2
                  rem          s10, s5, t5
                  auipc        a0, 783961
205:              bne          s7, a4, 216f
                  sub          t1, s10, a6
                  ori          zero, s10, 628
                  mulhu        s6, a2, s10
                  slt          gp, s11, a1
                  add          s6, a2, s8
                  fence.i
                  fence.i
                  bge          a4, s4, 232f
                  csrrci       a6, 0x340, 0
                  bgeu         s0, a7, 228f
216:              srlw         t0, s8, a6
                  fence.i
                  csrrwi       s1, 0x340, 22
                  srliw        t1, a7, 12
                  subw         t4, s4, s5
                  divuw        t3, a1, t3
                  sltiu        t6, a0, 519
                  slt          s7, t2, t5
                  sltiu        t4, s5, -786
                  bge          s11, s8, 233f
                  csrrw        s8, 0x340, s9
                  sll          a7, ra, t2
228:              sub          s7, t1, gp
                  xor          s5, s9, a6
                  fence
                  csrrci       s11, 0x340, 19
232:              csrrs        t1, 0x340, s9
233:              div          t6, s4, a6
                  blt          a1, t4, 235f
235:              beq          s10, t0, 248f
                  csrrwi       t4, 0x340, 8
                  ori          s7, a4, -150
                  csrrs        s11, 0x340, zero
                  srai         a4, t6, 40
                  mulhsu       ra, s9, gp
                  slli         s8, s6, 31
                  auipc        a0, 524169
                  divu         tp, a6, a6
                  addi         s9, s4, -191
                  srai         s3, a2, 28
                  sraiw        t4, s0, 9
                  csrrsi       t0, 0x340, 27
248:              andi         a2, a2, -1984
                  sltu         tp, s10, a1
                  slti         s6, a7, 1944
                  or           tp, s0, a0
                  sltiu        tp, a7, -1518
                  srlw         s8, s9, s0
                  rem          a5, sp, t1
                  slli         a6, s4, 18
                  csrrwi       t5, 0x340, 26
                  xori         s0, s11, -1739
                  xor          a4, a3, s10
                  auipc        ra, 391566
                  blt          t4, zero, 265f
                  slt          s0, s4, a6
                  mulh         tp, gp, t1
                  xori         zero, t1, 286
                  addiw        s7, s8, 249
265:              sraiw        s10, a4, 23
                  beq          s11, t1, 280f
                  sra          a2, a0, s5
                  bltu         t1, s11, 279f
                  slt          t2, gp, t6
                  nop
                  srl          a0, s7, s11
                  xori         a5, a3, 283
                  xori         s11, a6, -1942
                  fence
                  csrrwi       ra, 0x340, 1
                  remuw        gp, a5, a0
                  xori         s4, ra, 177
                  div          s3, a3, a1
279:              fence
280:              fence
                  bne          t1, a0, 295f
                  addw         s0, ra, tp
                  beq          s0, t0, 300f
                  xori         s1, a3, -2002
                  fence.i
                  mulhsu       s1, a2, ra
                  or           t2, t0, s6
                  divw         gp, t3, t1
                  slliw        a0, a7, 31
                  sraw         t1, s0, a3
                  addiw        a2, a6, 864
                  addw         a2, tp, a7
                  srliw        s6, t1, 30
                  slti         ra, a2, -1489
295:              bge          s1, t0, 304f
                  slli         ra, s10, 25
                  mulhsu       s11, t0, ra
                  slliw        a3, a4, 27
                  mulhu        a7, s1, sp
300:              remu         a2, s9, a3
                  slliw        a2, t6, 18
                  csrrwi       t2, 0x340, 15
                  slti         a6, t6, 1109
304:              xor          s0, s0, s3
                  nop
                  slli         a2, s6, 29
                  nop
                  subw         t6, t6, tp
                  bltu         s0, a7, 322f
                  slt          s10, s1, s6
                  .4byte 0x00100073 # ebreak
                  mul          t0, a7, t0
                  xor          s7, a7, a6
                  addi         t2, t2, -1571
                  sub          s0, a7, a2
                  srlw         s3, a1, t0
                  divuw        s8, s2, a6
                  srliw        s1, s1, 0
                  ori          ra, a6, 1291
                  slt          a4, a7, s1
                  bgeu         s2, a4, 331f
322:              csrrs        a0, 0x340, sp
                  csrrc        a3, 0x340, t4
                  ori          s5, a2, 369
                  divu         zero, s7, a2
                  rem          a4, a6, s11
                  addw         t6, s2, t1
                  addiw        t6, a4, -1320
                  divu         zero, sp, s5
                  remu         a3, a0, ra
331:              mulhsu       t4, a5, ra
                  auipc        t4, 1047229
                  slli         zero, a1, 6
                  srai         s5, s9, 47
                  ori          a3, a6, -1270
                  blt          t0, ra, 350f
                  remuw        a6, s8, t2
                  divw         t4, s2, s7
                  fence
                  addiw        a3, a7, 1496
                  fence
                  sllw         a6, s2, t0
                  mulhu        s7, a4, zero
                  sltiu        t2, a3, -1331
                  lui          a0, 1046704
                  auipc        s9, 348327
                  addw         a5, a2, a5
                  csrrs        a4, 0x340, zero
                  fence
350:              mulw         a2, zero, a6
                  addiw        t6, zero, 670
                  addi         t3, s11, 67
                  fence
                  sraw         ra, ra, a7
                  addi         gp, sp, -933
                  srl          zero, a1, ra
                  fence
                  mulhu        s1, s7, t2
                  remuw        s5, ra, s1
                  remuw        a3, t1, gp
                  divw         zero, s6, s3
                  srl          s11, s1, zero
                  or           t2, s2, s2
                  csrrw        a5, 0x340, s4
                  srliw        s5, t1, 10
                  srai         a3, a4, 60
                  divu         s0, s2, ra
                  remw         t3, a0, t5
                  sra          s9, t4, s9
                  bgeu         zero, t5, 383f
                  divu         a7, s4, s0
                  fence.i
                  divu         a5, tp, s1
                  nop
                  addi         tp, s0, -1253
                  srlw         s9, s9, a5
                  bltu         a6, ra, 391f
                  csrrw        a2, 0x340, s10
                  sra          s1, s4, t2
                  div          s11, t5, gp
                  ori          s9, s5, -404
                  sraiw        zero, ra, 7
383:              divuw        t4, t4, a4
                  auipc        ra, 1038015
                  sraiw        s5, s7, 25
                  xori         gp, tp, -1241
                  divuw        s0, a4, s1
                  bge          gp, t5, 402f
                  bge          t4, a1, 394f
                  srl          a2, t3, t2
391:              srlw         s5, s6, s2
                  fence
                  bgeu         s2, t5, 395f
394:              mulh         t6, s10, t1
395:              addiw        s1, s11, 817
                  .4byte 0x00100073 # ebreak
                  xor          tp, a7, gp
                  lui          s3, 1047101
                  divuw        a2, sp, s7
                  srli         gp, t4, 57
                  mulhsu       t2, sp, a3
402:              lui          s1, 684202
                  div          zero, s6, s11
                  mul          ra, s5, t5
                  mulhsu       s9, s2, s9
                  remw         s6, s3, s9
                  bne          s2, t6, 424f
                  addiw        s1, a2, -1541
                  addi         s0, a0, 1497
                  csrrw        s5, 0x340, tp
                  remuw        t4, t3, a5
                  srlw         s11, a3, t3
                  sraiw        s5, a4, 2
                  srl          a5, s0, a1
                  sraiw        t6, s4, 23
                  slliw        zero, a3, 13
                  rem          a2, a1, tp
                  divw         s4, t0, a1
                  csrrwi       s10, 0x340, 30
                  sra          s11, t5, s11
                  xor          a0, a6, ra
                  mulhsu       t6, a0, sp
                  sll          a0, s9, zero
424:              remw         s9, s0, t3
                  csrrs        s8, 0x340, sp
                  mulh         s6, a2, s8
                  xori         ra, a6, -1229
                  div          a3, s2, s9
                  srai         s3, t4, 63
                  mul          s10, t2, s11
                  sra          t3, gp, t5
                  slt          tp, tp, t0
                  addiw        t1, a6, -219
                  xor          s5, tp, t2
                  csrrw        t2, 0x340, a1
                  xori         a5, a7, 863
                  srai         a4, sp, 19
                  srl          a5, s1, tp
                  subw         tp, s2, a2
                  csrrc        a5, 0x340, zero
                  bge          s0, zero, 442f
442:              mul          s1, a3, a5
                  remw         a5, t4, s9
                  srlw         s7, s7, sp
                  sub          t0, t4, t1
                  srli         s3, s5, 38
                  divw         gp, s8, t6
                  addiw        s8, a7, 1343
                  sll          a7, zero, t1
                  srliw        ra, s2, 28
                  mul          tp, t1, zero
                  slliw        t4, s6, 13
                  divuw        a3, s7, s10
                  and          gp, s6, gp
                  beq          a1, t3, 474f
                  sltu         a4, sp, t0
                  csrrwi       t5, 0x340, 21
                  and          s11, a2, a7
                  beq          t4, a4, 475f
                  mulhu        t4, t6, tp
                  rem          t3, a2, t4
                  sllw         s4, t3, sp
                  csrrs        s11, 0x340, zero
                  lui          s3, 944108
                  bgeu         t6, s2, 470f
                  xor          a7, a1, s9
                  csrrw        a0, 0x340, a4
                  bgeu         s1, t6, 487f
                  nop
470:              srlw         a0, s11, t5
                  addiw        t2, ra, 1341
                  bgeu         s9, s9, 490f
                  divu         s9, a5, s5
474:              sll          t1, a1, t3
475:              add          s1, a6, s1
                  csrrsi       s3, 0x340, 0
                  slti         gp, t4, 973
                  fence
                  bgeu         s2, s0, 483f
                  slliw        t2, ra, 14
                  mulhu        ra, t0, a3
                  csrrsi       s3, 0x340, 12
483:              ori          tp, t0, -1167
                  mulhu        a3, s9, t0
                  slli         t4, t6, 15
                  andi         t0, t3, 567
487:              sra          a7, s9, t5
                  csrrsi       s0, 0x340, 0
                  nop
490:              sraiw        t3, tp, 22
                  bgeu         t6, s7, 501f
                  mulhsu       s3, a6, s8
                  sraw         a4, a0, s5
                  or           t1, a2, s2
                  fence
                  mul          s1, sp, t3
                  xor          s0, t6, a4
                  add          t4, s1, a6
                  rem          s7, s6, s0
                  nop
501:              addw         s0, s6, s8
                  add          gp, t0, gp
                  srl          s0, tp, ra
                  bgeu         s8, a0, 517f
                  csrrsi       a2, 0x340, 0
                  sraiw        a0, gp, 23
                  bge          a1, a4, 518f
                  mulw         s9, t2, a6
                  sraiw        tp, s3, 13
                  sub          s10, t0, a1
                  csrrwi       s4, 0x340, 4
                  fence.i
                  div          ra, s7, s7
                  slt          t4, s2, s2
                  .4byte 0x00100073 # ebreak
                  sub          t0, t6, a6
517:              sllw         s11, t6, s8
518:              bge          t1, s11, 529f
                  beq          t3, s8, 534f
                  bne          s10, t0, 532f
                  and          t1, a1, s7
                  slli         t0, a7, 3
                  srai         s7, zero, 25
                  csrrw        s7, 0x340, t4
                  bne          a1, s2, 545f
                  or           ra, tp, a1
                  and          zero, s9, gp
                  sub          s11, gp, s10
529:              mul          s7, s0, a6
                  nop
                  csrrwi       s1, 0x340, 18
532:              divw         s3, s11, ra
                  fence
534:              mulh         t2, s2, a7
                  csrrc        a7, 0x340, zero
                  .4byte 0x00100073 # ebreak
                  or           t1, a0, t3
                  remw         s11, s0, a4
                  fence
                  divu         s8, a0, a4
                  slli         gp, a5, 0
                  divuw        gp, sp, zero
                  sltiu        t0, t2, -1399
                  bltu         t0, a7, 558f
545:              remw         s1, a6, a5
                  addi         a2, s9, -579
                  slliw        t6, s1, 28
                  divw         a5, gp, s4
                  add          a5, s9, t1
                  addiw        s11, tp, -916
                  srlw         a7, t4, s2
                  divw         s3, a7, s6
                  csrrwi       s1, 0x340, 3
                  mul          s10, t4, t6
                  csrrsi       s5, 0x340, 0
                  addi         t2, s9, 1405
                  auipc        s6, 996940
558:              lui          s1, 1020484
                  slli         tp, s4, 9
                  xori         s6, s8, 62
                  divu         t3, s9, a3
                  csrrci       s0, 0x340, 23
                  sltiu        a2, s6, -470
                  divu         a0, t4, a6
                  sra          t4, ra, s1
                  beq          t0, a4, 580f
                  addi         t1, zero, 6 #init loop 1 counter
                  fence
                  addi         t0, zero, 0 #init loop 1 limit
sub_5_9_1_t:      sltiu        tp, s1, 542
                  addi         t1, t1, -6 #update loop 1 counter
                  addi         s9, zero, -9 #init loop 0 counter
                  csrrsi       s8, 0x340, 18
                  addi         a3, zero, 6 #init loop 0 limit
                  mulhu        zero, s1, t1
                  sraiw        tp, sp, 17
sub_5_9_0_t:      divuw        s5, t4, t4
                  addi         s9, s9, 6 #update loop 0 counter
                  addi         ra, t6, 483
                  bltu         s9, a3, sub_5_9_0_t #branch for loop 0
                  fence
                  and          t6, s3, a0
                  beq          t1, t0, sub_5_9_1_t #branch for loop 1
                  slliw        a4, a5, 26
                  slliw        a4, a1, 18
                  xori         t3, t3, 358
                  divw         a3, t2, a3
                  srai         a7, t3, 34
                  bgeu         s6, s3, 584f
                  subw         s5, s6, s7
                  beq          s0, s3, 590f
                  and          a5, s1, t5
                  srli         t2, s11, 59
                  divu         t4, a1, s7
                  bgeu         gp, a5, 588f
                  rem          s9, sp, s1
                  div          a0, gp, t6
580:              div          a4, a1, t0
                  sltu         t2, a2, sp
                  div          a0, s8, a3
                  fence.i
584:              sra          tp, a7, a7
                  addiw        s9, a3, 987
                  sltiu        s3, a2, -1041
                  remuw        t1, t1, sp
588:              bge          ra, s8, 596f
                  mulh         s8, s5, a7
590:              xori         a3, s4, 1294
                  slliw        s6, t2, 28
                  csrrci       s1, 0x340, 30
                  sltu         s10, t2, tp
                  csrrsi       s10, 0x340, 26
                  beq          s0, s3, 611f
596:              remw         s0, s8, a6
                  lui          s10, 769898
                  srliw        s5, gp, 4
                  fence.i
                  mulw         t3, a7, s9
                  divu         a5, s10, t6
                  divuw        a5, sp, gp
                  sraiw        s1, s0, 6
                  mul          s6, a6, t1
                  srai         t0, s3, 14
                  sllw         s10, t5, s2
                  nop
                  srli         tp, sp, 54
                  nop
                  auipc        s3, 1042340
611:              sltiu        a4, a4, -1011
                  mulhu        s1, a4, s1
                  sraw         a0, s3, tp
                  and          s11, a4, gp
                  .4byte 0x00100073 # ebreak
                  remuw        a6, s2, t1
                  blt          t0, s6, 630f
                  mulh         s11, t2, s5
                  mulh         s1, s1, t4
                  divuw        s4, a3, tp
                  addw         s6, a2, a2
                  csrrw        t3, 0x340, a1
                  csrrw        s9, 0x340, t0
                  andi         s9, s2, 1483
                  auipc        a2, 259928
                  div          a5, a1, a2
                  divu         t3, tp, a2
                  divuw        a5, t0, a7
                  remu         a7, t6, a7
630:              remu         s7, s4, t0
                  subw         s1, t4, s8
                  sra          a7, ra, a1
                  bgeu         t6, zero, 642f
                  srliw        a6, ra, 26
                  auipc        t1, 1047694
                  sllw         s8, a2, sp
                  sraw         t6, t0, ra
                  divw         s1, s4, a4
                  xor          s4, sp, a7
                  bge          a6, sp, 656f
                  bge          s2, s3, 652f
642:              mul          a4, a1, s6
                  csrrwi       a0, 0x340, 31
                  fence
                  bne          a7, tp, 653f
                  beq          s6, tp, 661f
                  mul          a4, t3, tp
                  beq          s3, s3, 666f
                  slti         t3, s5, 1345
                  add          s5, t5, a6
                  csrrc        s8, 0x340, zero
652:              addi         t6, a7, -1916
653:              sra          t1, s4, t2
                  mul          t6, gp, s4
                  addi         t1, a1, 597
656:              .4byte 0x00100073 # ebreak
                  remuw        s1, t3, s5
                  divu         a6, s4, a7
                  add          ra, sp, t0
                  sub          t0, t3, zero
661:              nop
                  csrrci       t6, 0x340, 20
                  sllw         s9, s1, t4
                  sllw         t6, t3, a5
                  div          s8, t1, zero
666:              addi         tp, t1, -1790
                  srai         gp, s7, 40
                  bge          sp, s7, 680f
                  bne          a3, s4, 680f
                  nop
                  subw         a3, a1, t2
                  addi         s0, t6, -1222
                  sltiu        t0, s11, -73
                  mulhsu       tp, s1, s9
                  srai         a5, s2, 24
                  lui          s6, 915497
                  sraw         a6, s1, a4
                  bltu         s9, tp, 679f
679:              ori          s11, t2, -1168
680:              add          s9, s5, t1
                  and          t6, t4, a7
                  sraw         s0, s8, s11
                  mulhu        t3, s3, s5
                  mulhsu       a3, ra, t0
                  srli         ra, t1, 6
                  add          a3, s10, t2
                  ld           t4, 8(s2)
                  add          ra, s8, t4
                  addi         s2, s2, 104
                  auipc        t1, 1044636
1059:             addi x19, x29, 0
1059:             jalr x19, x19, 0
sub_3:            xor          s1, tp, a2
                  srli         a2, tp, 10
                  xori         zero, a0, 1062
                  addi         s2, s2, -40
                  mulhsu       t2, t4, s9
                  slt          s11, s11, a3
                  sltiu        t6, s0, 333
                  sd           t4, 8(s2)
                  srlw         s10, a4, tp
                  csrrc        tp, 0x340, t4
                  addi         t6, zero, -9 #init loop 1 counter
                  rem          ra, a0, t0
                  div          s8, t2, s2
                  addi         s9, zero, 7 #init loop 1 limit
                  add          s11, ra, a2
                  srl          s1, sp, a5
                  rem          t1, a6, a6
sub_3_72_1_t:     mulw         t0, s8, a2
                  ori          gp, zero, -1191
                  csrrc        s6, 0x340, zero
                  sllw         s8, a3, a0
                  addi         t6, t6, 1 #update loop 1 counter
                  addi         s3, zero, 2 #init loop 0 counter
                  csrrw        s5, 0x340, a6
                  addi         s10, zero, 6 #init loop 0 limit
                  andi         s1, a2, -1485
                  rem          t3, s10, a3
sub_3_72_0_t:     div          s8, sp, zero
                  .4byte 0x00100073 # ebreak
                  remu         s1, s4, a1
                  or           a5, s11, a4
                  addi         s3, s3, 4 #update loop 0 counter
                  addw         s6, s3, a7
                  sll          t4, a4, t6
                  add          zero, s9, s2
                  andi         s5, s2, -470
                  slli         s0, s0, 32
                  mulhsu       t3, s1, t3
                  remw         s7, s5, a1
                  csrrs        t5, 0x340, tp
                  bne          s3, s10, sub_3_72_0_t #branch for loop 0
                  bltu         t6, s9, sub_3_72_1_t #branch for loop 1
                  div          t1, a6, a0
                  la           ra, region_0+1405 #start load_store_instr_stream_1
                  lbu          t6, 202(ra)
                  la           gp, region_0+988 #start load_store_instr_stream_0
                  lh           s10, 501(ra)
                  lb           a4, -83(ra)
                  lbu          t0, -210(ra)
                  sb           gp, -3(gp)
                  lbu          a6, -394(ra)
                  lbu          s3, -1216(ra)
                  lb           s7, 5(gp)
                  lh           s9, -10(gp)
                  lb           a4, 5(gp)
                  lb           s11, -14(gp)
                  sb           gp, 10(gp)
                  sb           a0, 210(ra)
                  sb           sp, 488(ra)
                  lh           t1, 10(gp)
                  sd           s6, -957(ra) #end load_store_instr_stream_1
                  sb           s5, 3(gp)
                  sh           s9, -10(gp)
                  sb           s6, -5(gp) #end load_store_instr_stream_0
                  la           a0, region_1+1329 #start riscv_load_store_rand_instr_stream_3
                  lbu          zero, 70(a0)
                  sb           gp, -54(a0)
                  .4byte 0x00100073 # ebreak
                  xor          t1, t0, sp
                  sraw         zero, t4, a5
                  divuw        s0, a2, a2
                  nop
                  lh           a2, 249(a0)
                  divu         s9, s10, s6
                  sh           a6, -67(a0)
                  lhu          s7, 227(a0)
                  lbu          s7, 71(a0)
                  slt          s9, s2, a1
                  slli         s6, s1, 1
                  sub          s3, s1, gp
                  sltiu        zero, t4, -420
                  remu         s6, t1, a1
                  srliw        s7, a2, 29
                  sb           a2, 100(a0)
                  fence.i
                  sh           s6, -197(a0)
                  srai         t1, a7, 39
                  lb           a5, -128(a0)
                  lb           t2, 150(a0)
                  csrrsi       t6, 0x340, 20
                  lb           a3, 197(a0)
                  divuw        t0, ra, s0
                  sraiw        s6, s5, 9
                  lbu          t4, -22(a0)
                  remw         s10, s6, t2
                  srl          s0, t0, a1
                  slt          a6, t0, t6
                  lh           t6, 33(a0) #end riscv_load_store_rand_instr_stream_3
                  la           t6, region_0+1803 #start riscv_hazard_instr_stream_12
                  sb           s11, 196(t6)
                  csrrsi       s1, 0x340, 0
                  lbu          s0, -1029(t6)
                  sb           s0, -947(t6)
                  lhu          zero, -1417(t6)
                  lhu          zero, -97(t6)
                  srlw         s8, zero, s1
                  xor          s1, s11, a0
                  lhu          a0, -1721(t6)
                  rem          s8, s1, s0
                  sll          s0, s0, zero
                  lhu          zero, -1249(t6)
                  lb           s8, -1028(t6)
                  add          s8, a0, a0
                  csrrc        zero, 0x340, zero
                  lhu          a0, -1093(t6)
                  divuw        s1, a0, a0
                  lbu          s11, -1168(t6)
                  lbu          s8, -287(t6)
                  andi         s0, zero, -73
                  csrrw        zero, 0x340, zero
                  csrrs        s0, 0x340, zero
                  sd           zero, -83(t6)
                  lb           zero, -1056(t6)
                  divu         zero, s0, s1
                  lbu          s8, -362(t6)
                  lhu          s11, -1491(t6)
                  and          s1, s11, s11
                  csrrsi       s1, 0x340, 22
                  mul          s8, s1, s11
                  csrrwi       s0, 0x340, 8
                  slt          zero, s11, s11
                  sb           s11, -1724(t6)
                  sub          zero, s8, s11
                  xori         s1, a0, 622
                  lbu          s1, -1112(t6)
                  nop
                  lbu          s8, -281(t6)
                  lb           s8, -640(t6)
                  slli         s11, s11, 19
                  sb           zero, -1592(t6)
                  and          s0, s1, zero
                  sra          s0, s11, s0
                  lh           zero, 65(t6)
                  csrrs        s11, 0x340, zero
                  auipc        s8, 1046253
                  and          s8, a0, s8
                  srliw        s1, s1, 13
                  lbu          a0, -1772(t6)
                  lb           s0, -1607(t6)
                  lbu          zero, -653(t6)
                  csrrs        s8, 0x340, s8
                  sb           s0, -1092(t6)
                  lbu          s11, 164(t6)
                  lbu          a0, -1073(t6)
                  sh           a0, -377(t6) #end riscv_hazard_instr_stream_12
                  la           s4, region_1+1804 #start riscv_load_store_hazard_instr_stream_16
                  lb           s11, -5(s4)
                  csrrwi       a6, 0x340, 12
                  lb           s9, 41(s4)
                  sb           s11, 55(s4)
                  sraiw        gp, s11, 20
                  sb           s11, 17(s4)
                  sh           s5, -42(s4)
                  lbu          ra, -42(s4)
                  sub          s5, a3, s8
                  sb           t6, 45(s4)
                  lw           t5, 20(s4)
                  sb           a2, 7(s4)
                  nop
                  sb           a6, 7(s4)
                  lbu          zero, -42(s4)
                  lh           s10, -42(s4)
                  lb           zero, -63(s4)
                  sb           sp, 5(s4)
                  and          s3, tp, a4
                  sb           sp, 9(s4)
                  sw           s0, 44(s4) #end riscv_load_store_hazard_instr_stream_16
sub_3_20:         jal          t4, 11f
0:                jal          ra, 13f
1:                jal          ra, 9f
2:                jal          ra, 3f
3:                jal          ra, 6f
4:                jal          s1, 10f
5:                jal          a2, 8f
6:                jal          a0, 5b
7:                jal          a0, 1b
8:                jal          ra, 0b
9:                jal          ra, 2b
10:               jal          s0, 12f
11:               jal          ra, 7b
12:               jal          t1, 14f
13:               jal          ra, 4b
14:               sraiw        s4, sp, 8
                  la           a0, region_1+901 #start load_store_instr_stream_1
                  la           gp, region_1+1836 #start load_store_instr_stream_0
                  sb           s7, -390(a0)
                  la           t1, region_1+1783 #start load_store_instr_stream_3
                  lbu          t6, -160(a0)
                  sb           s0, 1056(a0)
                  sh           tp, -31(t1)
                  la           a2, region_1+1685 #start load_store_instr_stream_4
                  sb           t0, -162(a2)
                  lb           s8, -1461(gp)
                  la           t5, region_1+382 #start load_store_instr_stream_2
                  lb           s1, -122(a0)
                  lb           s4, -756(a0)
                  lb           a3, 241(a2)
                  lbu          s11, 112(a2)
                  lbu          s4, -124(gp)
                  lbu          a4, -196(t5)
                  lb           s9, -1687(gp)
                  lbu          a6, 84(t5)
                  sb           tp, -13(t1)
                  lbu          t6, -12(t1)
                  sw           t4, -464(gp)
                  lb           s11, -62(t1)
                  sw           s3, 63(a0)
                  lbu          t3, 16(gp)
                  lb           s10, -16(a2)
                  sb           a4, -107(t5)
                  sb           t3, -108(a2)
                  sh           a1, 51(a0)
                  sb           a3, 149(t5)
                  sb           a4, -38(t1)
                  lhu          s1, 211(a2)
                  sb           t1, -798(gp)
                  sh           s7, 163(a2)
                  sh           s4, 79(a0)
                  lbu          s10, -939(gp)
                  lb           s1, 194(a2)
                  sb           s10, -810(a0)
                  lb           s6, 58(t1) #end load_store_instr_stream_3
                  lb           t0, 123(a2) #end load_store_instr_stream_4
                  lbu          s11, 141(t5) #end load_store_instr_stream_2
                  lh           s1, -169(a0) #end load_store_instr_stream_1
                  sh           a6, -974(gp) #end load_store_instr_stream_0
                  la           s10, region_1+465 #start load_store_instr_stream_0
                  la           s5, region_0+1515 #start load_store_instr_stream_1
                  lb           t5, -6(s5)
                  lbu          gp, 208(s10)
                  lbu          a5, 984(s10)
                  sb           zero, -320(s10)
                  ld           tp, -35(s5)
                  lb           t5, -20(s5)
                  sb           a3, 1376(s10)
                  lhu          gp, -161(s10)
                  lbu          s4, -16(s5)
                  sb           a4, 7(s5)
                  sb           t6, 1264(s10)
                  sb           s5, -23(s5)
                  sw           a7, 1455(s10)
                  sb           a4, -17(s5)
                  lbu          zero, 110(s10)
                  sh           a5, 1(s5) #end load_store_instr_stream_1
                  lbu          a2, -173(s10)
                  lbu          t4, 371(s10) #end load_store_instr_stream_0
                  la           ra, region_1+834 #start load_store_instr_stream_1
                  la           t6, region_1+677 #start load_store_instr_stream_2
                  lb           a0, 15(t6)
                  la           gp, region_1+975 #start load_store_instr_stream_0
                  la           s3, region_1+857 #start load_store_instr_stream_3
                  lbu          s9, -40(t6)
                  lbu          tp, -18(s3)
                  sb           s9, 757(ra)
                  lb           s8, -613(ra)
                  sb           tp, 54(s3)
                  sh           s4, -63(t6)
                  sh           ra, 811(gp)
                  lbu          t4, 124(gp)
                  sb           s10, -48(t6)
                  sb           s11, -629(ra)
                  lb           s11, -22(t6)
                  sh           s6, 57(gp)
                  lh           s5, 816(ra)
                  lb           t1, -28(s3)
                  sh           t4, -552(ra)
                  lbu          t2, 1103(ra)
                  lh           a5, -49(s3)
                  lb           a2, -534(gp)
                  sb           s6, 9(t6)
                  sb           a7, 33(s3)
                  sb           zero, -6(s3)
                  lb           s11, 244(gp)
                  lb           a0, 29(t6) #end load_store_instr_stream_2
                  lb           t0, -32(s3)
                  sb           t0, 44(s3)
                  lbu          a5, 898(gp)
                  lb           a4, -587(ra) #end load_store_instr_stream_1
                  lbu          t5, -54(s3) #end load_store_instr_stream_3
                  sb           s10, -80(gp) #end load_store_instr_stream_0
                  la           a6, region_0+379 #start riscv_load_store_hazard_instr_stream_14
                  sb           zero, -16(a6)
                  sb           s1, -16(a6)
                  subw         a3, t4, sp
                  sb           s3, 6(a6)
                  lhu          s0, 11(a6)
                  lhu          s0, 3(a6)
                  lbu          t0, -2(a6)
                  lhu          a7, 11(a6)
                  lbu          s9, 14(a6)
                  csrrsi       s8, 0x340, 0
                  lbu          s4, 14(a6)
                  sh           t5, 3(a6)
                  lb           a0, -12(a6)
                  lbu          a0, -7(a6)
                  lb           s0, -7(a6)
                  sb           s11, -11(a6)
                  srliw        a0, t1, 18
                  lb           a3, -16(a6) #end riscv_load_store_hazard_instr_stream_14
                  la           t0, region_0+1879 #start load_store_instr_stream_0
                  la           tp, region_1+1398 #start load_store_instr_stream_1
                  lh           s9, -8(tp)
                  lb           t5, 26(t0)
                  lw           s0, 2(tp)
                  sb           s7, -58(t0)
                  sw           s1, -10(tp)
                  lh           s6, 4(tp)
                  lhu          s5, -5(t0)
                  lbu          t5, 4(tp)
                  lh           s5, -14(tp)
                  sb           t0, -16(tp)
                  sb           s7, -5(t0)
                  lbu          a0, 16(tp)
                  lb           t4, 33(t0)
                  sh           a4, 0(tp)
                  lb           zero, 10(tp) #end load_store_instr_stream_1
                  sb           t5, -6(t0)
                  lb           t5, -34(t0) #end load_store_instr_stream_0
                  addi         t6, zero, -2 #init loop 0 counter
                  addi         t2, zero, -6 #init loop 0 limit
                  add          s5, t6, t3
sub_3_79_0_t:     xor          a6, s7, s8
                  addi         t6, t6, -7 #update loop 0 counter
                  bge          t6, t2, sub_3_79_0_t #branch for loop 0
                  andi         s7, t3, 1673
                  la           gp, region_0+1911 #start riscv_hazard_instr_stream_0
                  lbu          a0, 10(gp)
                  lbu          s1, -58(gp)
                  srai         a0, t2, 34
                  mulw         zero, t2, s8
                  sb           t2, 49(gp)
                  addw         t2, s8, t2
                  csrrc        s8, 0x340, s1
                  xori         ra, s8, 580
                  and          t2, s8, zero
                  mul          a0, t2, a0
                  lhu          s8, -55(gp)
                  lbu          s1, 0(gp)
                  csrrc        zero, 0x340, ra
                  lb           ra, -36(gp)
                  lbu          t2, -15(gp)
                  mulhu        zero, s1, ra
                  lb           a0, 62(gp)
                  sub          zero, s1, a0
                  fence
                  srlw         zero, zero, s1
                  nop
                  sb           zero, 8(gp)
                  slti         ra, zero, -1622
                  lb           s1, 14(gp)
                  srliw        s8, ra, 10
                  lbu          s8, -26(gp)
                  lhu          s1, -23(gp)
                  lb           t2, 26(gp) #end riscv_hazard_instr_stream_0
sub_3_17:         jal          t4, 12f
0:                jal          s11, 14f
1:                jal          t1, 4f
2:                jal          s10, 15f
3:                jal          ra, 1b
4:                jal          s8, 5f
5:                jal          tp, 24f
6:                jal          a6, 17f
7:                jal          ra, 16f
8:                jal          ra, 20f
9:                jal          ra, 7b
10:               jal          ra, 6b
11:               jal          t0, 18f
12:               jal          ra, 0b
13:               jal          ra, 10b
14:               jal          t1, 8b
15:               jal          s5, 13b
16:               jal          s4, 21f
17:               jal          t1, 9b
18:               jal          t1, 22f
19:               jal          ra, 3b
20:               jal          ra, 23f
21:               jal          ra, 11b
22:               jal          s5, 19b
23:               jal          a5, 2b
24:               addi         s3, t1, -868
sub_3_31:         jal          t4, 9f
0:                jal          ra, 20f
1:                jal          ra, 2f
2:                jal          ra, 23f
3:                jal          t1, 22f
4:                jal          ra, 17f
5:                jal          ra, 4b
6:                jal          t4, 8f
7:                jal          ra, 1b
8:                jal          t0, 3b
9:                jal          t1, 14f
10:               jal          ra, 18f
11:               jal          a2, 15f
12:               jal          tp, 16f
13:               jal          ra, 21f
14:               jal          ra, 6b
15:               jal          ra, 0b
16:               jal          ra, 11b
17:               jal          ra, 13b
18:               jal          ra, 5b
19:               jal          ra, 24f
20:               jal          t0, 7b
21:               jal          ra, 19b
22:               jal          t2, 12b
23:               jal          ra, 10b
24:               csrrci       gp, 0x340, 13
sub_3_19:         jal          t4, 7f
0:                jal          ra, 10f
1:                jal          t1, 8f
2:                jal          t1, 3f
3:                jal          t1, 4f
4:                jal          ra, 5f
5:                jal          ra, 6f
6:                jal          s4, 11f
7:                jal          t1, 9f
8:                jal          ra, 2b
9:                jal          ra, 1b
10:               jal          ra, 12f
11:               jal          t1, 0b
12:               sllw         a7, s2, s7
                  la           t1, region_0+1124 #start load_store_instr_stream_1
                  ld           a6, 164(t1)
                  sb           a3, -181(t1)
                  lbu          a2, 131(t1)
                  la           s0, region_1+506 #start load_store_instr_stream_0
                  lbu          ra, -90(t1)
                  sb           sp, -238(t1)
                  lb           s10, 23(s0)
                  sh           s8, -26(s0)
                  sb           zero, -28(s0)
                  sb           s6, -1(t1)
                  lhu          tp, -24(s0)
                  lb           zero, 204(t1)
                  lbu          s7, 233(t1) #end load_store_instr_stream_1
                  lbu          t2, -35(s0)
                  lw           tp, 42(s0) #end load_store_instr_stream_0
                  addi         t5, zero, -5 #init loop 1 counter
                  mulhsu       s6, s0, t5
                  addi         t3, zero, -7 #init loop 1 limit
sub_3_73_1_t:     divw         gp, t4, a4
                  ori          a3, zero, -934
                  csrrs        a3, 0x340, s10
                  addi         t5, t5, -8 #update loop 1 counter
                  xor          t2, s3, t0
                  srai         s10, a2, 44
                  addi         s1, zero, 9 #init loop 0 counter
                  and          s5, gp, a0
                  remuw        a4, t3, s11
                  mul          s9, t2, s5
                  addi         a2, zero, -18 #init loop 0 limit
                  csrrwi       s4, 0x340, 31
sub_3_73_0_t:     nop
                  sllw         a0, s9, tp
                  addi         s1, s1, -4 #update loop 0 counter
                  andi         zero, a2, -1272
                  bge          s1, a2, sub_3_73_0_t #branch for loop 0
                  bge          t5, t3, sub_3_73_1_t #branch for loop 1
                  csrrsi       t4, 0x340, 0
sub_3_18:         jal          t4, 23f
0:                jal          ra, 15f
1:                jal          ra, 14f
2:                jal          ra, 17f
3:                jal          t1, 24f
4:                jal          ra, 22f
5:                jal          t1, 6f
6:                jal          a4, 19f
7:                jal          t1, 3b
8:                jal          ra, 4b
9:                jal          s6, 0b
10:               jal          t1, 16f
11:               jal          t1, 9b
12:               jal          s1, 21f
13:               jal          ra, 1b
14:               jal          a6, 20f
15:               jal          t1, 2b
16:               jal          ra, 25f
17:               jal          a2, 10b
18:               jal          t6, 5b
19:               jal          ra, 12b
20:               jal          ra, 18b
21:               jal          t3, 11b
22:               jal          ra, 7b
23:               jal          a7, 8b
24:               jal          ra, 13b
25:               jal          t1, 26f
26:               sraw         a0, t2, ra
                  la           t2, region_0+463 #start riscv_load_store_rand_instr_stream_16
                  srli         a5, t1, 22
                  srliw        t1, a1, 18
                  slliw        t6, t4, 14
                  csrrs        t3, 0x340, zero
                  sh           s11, -5(t2)
                  slti         ra, s7, -508
                  lb           s4, -4(t2)
                  csrrci       s1, 0x340, 21
                  lb           s7, -15(t2)
                  lb           s10, -5(t2)
                  or           gp, ra, a2
                  sh           t3, -13(t2)
                  lw           s0, -15(t2)
                  add          s0, s7, a4
                  csrrs        s1, 0x340, zero
                  xori         s5, s10, -1580
                  lhu          s9, 3(t2)
                  lb           s1, -4(t2)
                  nop
                  sw           s10, -11(t2)
                  .4byte 0x00100073 # ebreak
                  lbu          a4, -10(t2)
                  csrrsi       s6, 0x340, 9
                  fence
                  sllw         t4, s9, t2
                  lb           s11, 5(t2)
                  sb           gp, -9(t2)
                  divw         s8, s0, t2
                  sltiu        tp, a1, -1130
                  lb           a7, 16(t2)
                  or           gp, s11, s0
                  nop
                  sb           a2, -4(t2)
                  fence.i
                  mulhsu       t1, a0, s6
                  sb           s7, 4(t2)
                  lh           gp, -5(t2)
                  sb           t2, 4(t2)
                  lbu          t3, 16(t2)
                  sh           t5, 13(t2)
                  rem          t1, s0, t6
                  lbu          s6, -11(t2)
                  lh           a2, -1(t2) #end riscv_load_store_rand_instr_stream_16
                  la           s7, region_0+1453 #start riscv_hazard_instr_stream_16
                  lwu          s5, -125(s7)
                  mulhsu       s4, s5, a5
                  sb           a5, 180(s7)
                  lbu          s5, 113(s7)
                  sw           s5, -13(s7)
                  div          a5, s3, a3
                  lh           s1, -35(s7)
                  sb           a5, 22(s7)
                  lb           a5, 220(s7)
                  sraw         s3, s4, a5
                  lb           s1, -34(s7)
                  sh           a3, -135(s7)
                  lbu          a3, -132(s7)
                  sub          a3, s5, s5
                  srl          a3, a3, s1
                  lhu          a3, 253(s7)
                  rem          s1, s5, s1
                  remu         s1, a3, s5
                  srl          s3, s3, s3
                  sra          s1, a3, s1
                  lwu          s4, 115(s7)
                  andi         a5, a5, -833
                  lb           a5, -54(s7)
                  slt          s5, s5, s1
                  sll          s5, s4, s5
                  sb           s1, -22(s7)
                  lbu          s1, -162(s7) #end riscv_hazard_instr_stream_16
                  la           a0, region_1+815 #start riscv_load_store_rand_instr_stream_8
                  lbu          s11, -660(a0)
                  slliw        s7, a1, 17
                  fence
                  csrrsi       t2, 0x340, 0
                  lh           s10, 1157(a0)
                  lb           a3, -530(a0)
                  add          t0, t4, sp
                  lbu          s3, 234(a0)
                  mulhu        a7, t1, t0
                  sb           a5, 1116(a0)
                  sb           s7, -10(a0)
                  sllw         ra, s6, t2
                  addiw        a2, s4, -176
                  slt          gp, t6, s5
                  lhu          a2, 375(a0)
                  csrrs        s7, 0x340, t5
                  lbu          t4, -262(a0)
                  sraw         a7, s2, tp
                  sb           t3, 449(a0)
                  mulhsu       s7, a3, a0
                  lw           gp, 1093(a0)
                  slt          t0, s2, t0
                  lh           a7, -597(a0)
                  slt          a7, sp, s6
                  sltiu        s0, sp, -511
                  xor          s6, a0, a1
                  sltiu        a6, s9, -576
                  sraiw        s9, a2, 29
                  csrrsi       t6, 0x340, 21
                  sb           t4, -18(a0)
                  addw         s10, a2, s10
                  sltu         a3, ra, a0
                  lbu          gp, -684(a0)
                  csrrw        t0, 0x340, t0
                  csrrci       s9, 0x340, 0
                  lw           t6, 1065(a0)
                  sub          a3, s0, t1
                  lb           t5, -506(a0)
                  lbu          s7, -736(a0)
                  sll          s4, zero, a5
                  lbu          ra, 326(a0)
                  sb           s1, 116(a0)
                  sllw         a5, a4, sp
                  lb           a7, -806(a0)
                  lh           s10, -107(a0)
                  lbu          t3, 1019(a0)
                  auipc        t5, 775639
                  lb           tp, 683(a0)
                  sw           s11, -83(a0)
                  .4byte 0x00100073 # ebreak
                  lb           s6, -761(a0)
                  or           s8, a6, s0
                  sh           s0, 387(a0)
                  addw         s11, a5, s3
                  sb           s3, -64(a0) #end riscv_load_store_rand_instr_stream_8
                  la           gp, region_1+176 #start riscv_load_store_hazard_instr_stream_10
                  sb           s0, 5(gp)
                  lb           t1, 5(gp)
                  sw           t6, 12(gp)
                  xor          a6, a7, s8
                  lbu          a0, 12(gp)
                  lbu          s7, 12(gp)
                  lbu          s5, -5(gp)
                  lbu          a5, -7(gp)
                  lbu          zero, -7(gp)
                  lbu          a4, -7(gp)
                  lb           tp, -7(gp)
                  sb           t6, -7(gp) #end riscv_load_store_hazard_instr_stream_10
                  la           t3, region_1+1784 #start riscv_load_store_hazard_instr_stream_15
                  sw           s5, -812(t3)
                  lw           a6, -812(t3)
                  lb           gp, -1521(t3)
                  lb           a6, -1521(t3)
                  mulhsu       a7, a2, s3
                  sh           t2, 22(t3)
                  lh           a5, 22(t3)
                  lbu          ra, -803(t3)
                  fence
                  sb           s0, -803(t3)
                  lbu          a6, -1252(t3)
                  csrrc        s4, 0x340, sp
                  sh           s9, -586(t3) #end riscv_load_store_hazard_instr_stream_15
                  la           t4, region_1+375 #start riscv_load_store_rand_instr_stream_4
                  lbu          a2, -107(t4)
                  mulw         s4, s2, t4
                  lhu          s5, 1029(t4)
                  sb           s4, 53(t4)
                  sb           s5, 1198(t4)
                  lh           s9, 1251(t4)
                  sb           sp, 164(t4)
                  sb           s10, 1347(t4)
                  lbu          t1, -52(t4)
                  sw           sp, 1325(t4)
                  mulw         s11, s0, gp
                  remw         t0, s0, a7
                  addw         s10, s6, s1
                  lbu          s3, -59(t4)
                  lbu          s10, 344(t4)
                  lhu          a4, 651(t4)
                  remu         t0, s5, s4
                  lh           s8, 423(t4)
                  lb           a0, 1188(t4)
                  lb           zero, 1232(t4)
                  sb           s4, -56(t4)
                  lb           t5, -333(t4)
                  sb           s6, 1393(t4)
                  lb           ra, 1030(t4)
                  sb           t3, 166(t4)
                  addw         s4, s9, a5
                  remuw        s9, s11, s2
                  subw         a0, a7, t6
                  lb           s11, 1447(t4)
                  lb           s10, 937(t4)
                  .4byte 0x00100073 # ebreak
                  sh           s0, -343(t4)
                  lb           a7, 1410(t4)
                  lw           s1, 997(t4)
                  divu         s1, a4, s9
                  lhu          s6, 97(t4)
                  sb           t0, 65(t4)
                  sh           s6, 63(t4)
                  remuw        s11, a0, gp
                  lw           zero, 941(t4)
                  lbu          a4, 886(t4) #end riscv_load_store_rand_instr_stream_4
                  la           t2, region_0+597 #start riscv_hazard_instr_stream_15
                  lbu          zero, -32(t2)
                  lb           a5, 26(t2)
                  lh           zero, 25(t2)
                  .4byte 0x00100073 # ebreak
                  andi         zero, t3, -970
                  sub          zero, a2, s11
                  lbu          a5, 26(t2)
                  mulh         s4, t3, a2
                  slliw        a5, a5, 4
                  sd           a5, 27(t2)
                  lh           s4, -59(t2)
                  sltu         a2, s11, zero
                  lb           s11, 46(t2)
                  lbu          s4, 14(t2)
                  lhu          a2, -33(t2)
                  lhu          s11, -37(t2)
                  lb           a2, -59(t2)
                  lb           t3, -14(t2)
                  srl          zero, t3, s4
                  fence.i
                  lh           a5, -1(t2)
                  slliw        a5, a2, 6
                  remw         a2, s4, a5
                  lb           s11, -44(t2)
                  lb           s11, -55(t2)
                  slliw        zero, t3, 30
                  auipc        s4, 592007
                  sw           a5, 15(t2)
                  csrrsi       t3, 0x340, 0
                  lb           a5, -11(t2)
                  nop
                  csrrwi       a5, 0x340, 15
                  srliw        s4, a2, 12
                  lui          zero, 841143
                  slti         s11, s11, 912
                  sb           s11, -46(t2)
                  sb           s4, -46(t2)
                  lhu          t3, -35(t2)
                  sw           s11, 59(t2)
                  sb           zero, 52(t2)
                  lb           a5, -17(t2) #end riscv_hazard_instr_stream_15
                  la           gp, region_0+637 #start riscv_load_store_rand_instr_stream_15
                  csrrs        s10, 0x340, a4
                  lb           s4, -16(gp)
                  lhu          s10, 11(gp)
                  lh           a5, 7(gp)
                  add          t3, sp, a5
                  remu         s9, a3, gp
                  lb           s3, -12(gp)
                  sub          a5, gp, t6
                  rem          a6, t2, t6
                  sraiw        t4, a6, 3
                  srliw        t3, s5, 3
                  addi         s1, gp, 60
                  srlw         t4, a2, t2
                  lb           s0, 1(gp)
                  subw         a0, a4, a1
                  srlw         s0, s6, sp
                  lh           t6, -11(gp)
                  csrrsi       ra, 0x340, 26
                  sltu         a3, gp, t0
                  add          s11, a7, s4
                  mulh         t3, a0, a0
                  sraw         a6, sp, tp
                  lb           a2, 15(gp)
                  srlw         t5, s11, t1
                  lbu          s5, -14(gp)
                  srai         ra, s1, 38
                  divuw        s0, s2, s6
                  sb           s8, 16(gp)
                  fence
                  lwu          s3, 11(gp)
                  csrrci       s11, 0x340, 0
                  srai         a7, t4, 23
                  srliw        t5, a0, 12
                  sh           a3, 9(gp)
                  sb           s8, -12(gp)
                  sltiu        s7, s8, -30
                  sb           t4, -15(gp)
                  lb           t4, -4(gp)
                  lb           s7, 16(gp)
                  sd           a5, 11(gp)
                  lb           zero, -16(gp)
                  sb           s3, 8(gp)
                  addiw        t0, a2, -1380
                  sb           s1, 10(gp)
                  srl          a4, a4, a2
                  lb           s7, 14(gp)
                  srliw        tp, s5, 11
                  csrrw        t1, 0x340, s3
                  sb           a0, 13(gp)
                  lb           s5, -14(gp)
                  lbu          t1, 8(gp)
                  sb           s9, -13(gp) #end riscv_load_store_rand_instr_stream_15
                  la           a0, region_0+1890 #start riscv_load_store_hazard_instr_stream_11
                  csrrsi       s4, 0x340, 0
                  lb           s4, 53(a0)
                  lb           a6, 53(a0)
                  sb           tp, 53(a0)
                  sb           a6, 53(a0)
                  lb           gp, 19(a0)
                  slt          a4, s4, s9
                  sd           gp, -58(a0)
                  lhu          tp, -58(a0)
                  lwu          a7, -58(a0)
                  lhu          s11, -58(a0)
                  lw           t6, 30(a0)
                  sh           s7, 30(a0)
                  add          s5, t6, t4
                  lbu          s7, 30(a0) #end riscv_load_store_hazard_instr_stream_11
                  la           s4, region_1+1830 #start riscv_hazard_instr_stream_5
                  ld           a2, -222(s4)
                  lhu          t1, -18(s4)
                  srliw        t1, a2, 7
                  lbu          a4, -109(s4)
                  lbu          t5, -149(s4)
                  srl          s0, t1, a2
                  sh           s0, -120(s4)
                  csrrci       a2, 0x340, 23
                  sll          a6, a6, t1
                  csrrc        t1, 0x340, a4
                  lb           t1, -255(s4)
                  lb           a2, 37(s4)
                  lw           s0, 46(s4)
                  mulw         s0, a4, t5
                  sb           t5, 47(s4)
                  mulhsu       t1, t1, t5
                  lb           t5, 107(s4)
                  sb           a4, -47(s4)
                  sh           a2, -230(s4)
                  sraiw        t1, t5, 17
                  lw           t5, -170(s4)
                  mulw         s0, a4, a2
                  sb           a4, 52(s4)
                  mul          a2, a2, a2
                  sraiw        a4, a4, 6
                  sh           a6, -92(s4)
                  sb           a4, 68(s4)
                  and          s0, a2, a2
                  div          s0, t5, s0
                  lbu          a2, -157(s4)
                  lbu          t1, -227(s4)
                  srli         a2, s0, 50
                  srliw        a6, t1, 11
                  lbu          t1, 125(s4)
                  csrrc        t1, 0x340, a6
                  lb           a6, -89(s4)
                  lb           a2, -213(s4)
                  slti         t5, t5, -242
                  subw         t1, a4, a2
                  lbu          a4, -239(s4)
                  sra          t1, t5, s0
                  lbu          a4, -172(s4)
                  add          a4, a2, a4
                  lui          t1, 158534
                  lbu          a6, 142(s4)
                  lh           s0, 116(s4)
                  lb           t1, -72(s4)
                  lbu          a6, -96(s4) #end riscv_hazard_instr_stream_5
                  la           s10, region_0+855 #start riscv_hazard_instr_stream_9
                  lbu          a3, 58(s10)
                  srlw         a6, a4, t6
                  slt          a4, a4, s1
                  lb           a0, 198(s10)
                  sb           a4, -4(s10)
                  mul          a6, a3, t6
                  divw         a4, s1, a0
                  mulhu        a0, t6, a0
                  lb           t6, -146(s10)
                  .4byte 0x00100073 # ebreak
                  srli         a4, t6, 61
                  csrrs        a4, 0x340, a3
                  subw         a4, t6, a0
                  sh           a4, 115(s10)
                  xori         a3, a3, -971
                  lbu          t6, -136(s10)
                  fence.i
                  slli         a3, a0, 62
                  lbu          s1, 196(s10)
                  sh           s1, 177(s10)
                  xor          a3, a3, a0
                  sb           a0, -45(s10)
                  sb           a6, -32(s10)
                  addw         a4, a3, t6
                  sh           a6, 127(s10) #end riscv_hazard_instr_stream_9
                  la           t6, region_1+1020 #start riscv_load_store_rand_instr_stream_0
                  csrrs        tp, 0x340, t0
                  lb           s4, 153(t6)
                  sh           gp, -168(t6)
                  srlw         t5, a7, ra
                  sltu         a6, sp, s6
                  lb           s11, -129(t6)
                  and          a3, a6, s9
                  lbu          tp, 101(t6)
                  lb           s4, 93(t6)
                  sh           a7, -210(t6)
                  slt          a2, a4, t3
                  lhu          zero, 212(t6)
                  lb           s1, 153(t6)
                  sra          t1, s2, t3
                  lb           a2, 27(t6)
                  or           a7, t1, a5
                  auipc        s9, 520210
                  lbu          t4, 157(t6)
                  fence
                  lbu          s1, -255(t6)
                  add          a6, sp, a6
                  lh           t1, -184(t6)
                  csrrwi       tp, 0x340, 26
                  sb           t5, 91(t6)
                  .4byte 0x00100073 # ebreak
                  nop
                  sub          s9, t4, t1
                  sraw         s0, t5, t5
                  lui          s6, 778914
                  sra          t1, s9, s3
                  slliw        t3, s5, 14
                  lbu          a0, -149(t6)
                  lh           s8, -62(t6)
                  mulhu        t1, t5, t3
                  fence
                  sh           s6, 4(t6)
                  lhu          s5, -256(t6)
                  lbu          s11, -105(t6)
                  addw         a4, gp, s1
                  add          s5, s11, a6
                  mul          tp, t3, s2
                  lbu          tp, 175(t6)
                  sb           tp, 42(t6)
                  slliw        t5, gp, 21
                  sltu         s11, s5, a7
                  or           t3, t1, t2
                  sltu         gp, a5, t3
                  add          a5, ra, s9
                  lhu          a3, -214(t6)
                  sw           s4, -84(t6)
                  lb           a7, -175(t6) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_0+1232 #start riscv_load_store_hazard_instr_stream_2
                  lbu          t4, -115(s5)
                  lbu          t6, -593(s5)
                  slti         s8, s7, -1819
                  lbu          gp, -593(s5)
                  lbu          s4, -593(s5)
                  lb           gp, -593(s5)
                  lb           s4, -593(s5)
                  lbu          a2, 179(s5)
                  lb           t1, -1149(s5)
                  lhu          t5, -106(s5)
                  srli         s8, s0, 36
                  lh           s11, -106(s5)
                  lbu          s4, -179(s5)
                  sb           s8, -179(s5)
                  sraiw        s1, s3, 14
                  srli         t2, s10, 43
                  lbu          s1, -179(s5)
                  .4byte 0x00100073 # ebreak
                  sb           zero, -179(s5)
                  subw         a5, s3, a5
                  lb           t5, -179(s5)
                  lb           gp, -179(s5)
                  lbu          a6, -179(s5) #end riscv_load_store_hazard_instr_stream_2
                  la           t3, region_0+1532 #start riscv_hazard_instr_stream_7
                  sh           a6, 466(t3)
                  sb           t6, -1229(t3)
                  remu         t6, gp, a5
                  sb           a3, -851(t3)
                  slliw        gp, a5, 12
                  lhu          a0, -1154(t3)
                  lbu          gp, -1397(t3)
                  lhu          a5, -1234(t3)
                  divw         gp, a5, gp
                  sb           gp, 461(t3)
                  lb           a3, -735(t3)
                  csrrwi       gp, 0x340, 23
                  or           a5, a5, t6
                  lbu          a0, -590(t3)
                  lhu          gp, -990(t3)
                  sd           a3, 220(t3)
                  srliw        t6, a0, 5
                  sb           t6, 92(t3)
                  lb           t6, -458(t3)
                  lb           gp, -638(t3)
                  csrrc        t6, 0x340, a0
                  remuw        a5, t6, a3
                  srlw         a6, t6, gp
                  sb           a5, 225(t3)
                  sb           a6, -789(t3)
                  lw           a6, -1200(t3)
                  addiw        a0, t6, 385
                  sh           a0, -1502(t3)
                  slli         gp, gp, 4
                  csrrwi       gp, 0x340, 17
                  addi         a0, a3, -1071
                  remw         t6, t6, a0
                  lbu          a5, -899(t3)
                  lb           a3, 363(t3)
                  lbu          t6, -351(t3)
                  sw           a0, -148(t3)
                  sltu         gp, a3, a6
                  csrrs        a0, 0x340, a6
                  lh           a6, -928(t3) #end riscv_hazard_instr_stream_7
sub_3_21:         jal          t4, 1f
0:                jal          s3, 17f
1:                jal          t0, 0b
2:                jal          t0, 6f
3:                jal          gp, 10f
4:                jal          ra, 9f
5:                jal          ra, 21f
6:                jal          ra, 8f
7:                jal          tp, 22f
8:                jal          s10, 23f
9:                jal          t1, 13f
10:               jal          ra, 20f
11:               jal          t1, 14f
12:               jal          ra, 4b
13:               jal          gp, 18f
14:               jal          t0, 16f
15:               jal          ra, 19f
16:               jal          ra, 7b
17:               jal          s5, 11b
18:               jal          ra, 15b
19:               jal          ra, 5b
20:               jal          tp, 2b
21:               jal          t1, 3b
22:               jal          ra, 12b
23:               divw         a7, a6, s11
                  la           s9, region_0+936 #start riscv_load_store_hazard_instr_stream_6
                  sb           a0, -571(s9)
                  sraiw        a7, a6, 31
                  sb           a2, -850(s9)
                  csrrs        s8, 0x340, t6
                  sb           s6, -202(s9)
                  csrrc        t1, 0x340, zero
                  sh           sp, 668(s9)
                  sb           sp, 815(s9)
                  sllw         s0, a7, tp
                  addi         a0, ra, -295
                  lb           gp, -131(s9)
                  lbu          s4, -340(s9)
                  sh           a7, -340(s9)
                  lbu          s11, -340(s9)
                  lh           t5, 90(s9)
                  lh           s8, 90(s9)
                  lbu          s5, 90(s9)
                  lhu          zero, 90(s9)
                  lb           s4, 467(s9)
                  sb           s11, -446(s9) #end riscv_load_store_hazard_instr_stream_6
                  la           ra, region_1+1128 #start riscv_hazard_instr_stream_10
                  divw         tp, tp, a0
                  mulw         s5, s4, s5
                  lb           tp, -12(ra)
                  sb           s11, -7(ra)
                  sb           s11, 10(ra)
                  lbu          s3, -13(ra)
                  divuw        s5, s5, s5
                  lbu          s5, -12(ra)
                  lbu          a0, -13(ra)
                  lbu          s4, -11(ra)
                  add          s4, s3, s3
                  srli         s5, s4, 39
                  csrrc        s5, 0x340, s5
                  srli         s11, s11, 47
                  lhu          s11, -10(ra)
                  lw           s5, 8(ra)
                  sltiu        s5, s4, 1481
                  csrrc        s5, 0x340, s3
                  ori          s5, s4, 500
                  sb           s3, -15(ra)
                  andi         s11, tp, -128
                  lb           tp, -8(ra)
                  lbu          tp, 1(ra)
                  sb           a0, 9(ra)
                  fence.i
                  lh           s4, -12(ra)
                  lb           s3, 13(ra)
                  sb           a0, -7(ra)
                  lw           s11, 12(ra)
                  sb           s11, 1(ra)
                  subw         s4, a0, tp
                  sb           s4, -15(ra)
                  sb           s3, 1(ra)
                  lb           s11, -9(ra)
                  sb           s11, -13(ra)
                  lw           tp, -12(ra)
                  auipc        s5, 976269
                  srli         s11, a0, 39
                  lh           a0, 12(ra)
                  div          a0, s4, s11
                  sh           a0, -8(ra)
                  and          s11, s4, s3
                  sra          a0, s11, s11
                  lhu          s3, 4(ra)
                  xori         s11, s5, 1881
                  lbu          a0, -11(ra) #end riscv_hazard_instr_stream_10
                  la           s9, region_0+1105 #start riscv_load_store_rand_instr_stream_11
                  lb           s3, 24(s9)
                  lb           s1, -36(s9)
                  sb           gp, 46(s9)
                  mulh         tp, s5, s1
                  lbu          t5, -41(s9)
                  lbu          a4, 54(s9)
                  remw         t3, a1, s5
                  sw           s3, 63(s9)
                  lh           t6, -51(s9)
                  sltiu        a6, sp, 336
                  srlw         zero, t3, t0
                  sb           a4, -62(s9)
                  fence
                  sb           ra, -3(s9)
                  lwu          s6, 7(s9)
                  sltiu        a2, zero, 867
                  addi         t4, t6, -1164
                  slliw        s7, t3, 15
                  sllw         t2, s0, s9
                  lhu          a4, 17(s9)
                  slt          t2, t6, a6
                  sd           a5, 31(s9)
                  csrrci       a5, 0x340, 30
                  srlw         t0, s4, a6
                  mulhu        a0, ra, sp
                  lh           s5, 9(s9)
                  sll          a6, s4, s7
                  slti         s5, a5, 1983
                  sra          a5, a1, a4
                  sllw         t3, t4, s1
                  slliw        a3, a6, 14
                  srl          t4, s2, s1
                  csrrc        a6, 0x340, zero
                  csrrci       s11, 0x340, 0
                  lhu          t2, 49(s9)
                  fence.i
                  fence
                  ori          s0, a1, -47
                  remu         t6, s3, a0
                  lw           t1, 15(s9)
                  lwu          s8, -9(s9)
                  sraiw        a4, s0, 11
                  sb           sp, 22(s9)
                  sraw         s8, a6, a1
                  lw           t2, 11(s9) #end riscv_load_store_rand_instr_stream_11
                  la           a4, region_0+1252 #start riscv_load_store_rand_instr_stream_14
                  lbu          s8, -4(a4)
                  lbu          s7, 57(a4)
                  divw         a7, gp, gp
                  lbu          s11, -47(a4)
                  lb           t4, 1(a4)
                  lui          s9, 1010703
                  lb           s10, 61(a4)
                  sltiu        zero, s0, 1770
                  sb           s1, -1(a4)
                  divw         s6, ra, tp
                  lui          a6, 844073
                  csrrci       a2, 0x340, 0
                  sh           s2, 8(a4)
                  lh           s1, 10(a4)
                  lb           s3, 44(a4)
                  sb           t3, -27(a4)
                  nop
                  subw         s7, s6, t1
                  xor          s9, s2, ra
                  sltiu        s10, a2, -1923
                  sllw         a5, sp, a3
                  csrrs        s9, 0x340, sp
                  lh           s8, -2(a4) #end riscv_load_store_rand_instr_stream_14
                  addi         t1, zero, 2 #init loop 1 counter
                  srl          t3, s6, a2
                  addi         s1, zero, 15 #init loop 1 limit
sub_3_77_1_t:     mulhsu       t6, t6, a0
                  addiw        a6, t4, 1372
                  addi         t1, t1, 3 #update loop 1 counter
                  srai         t4, s7, 35
                  addi         a3, zero, 3 #init loop 0 counter
                  addi         tp, zero, 9 #init loop 0 limit
sub_3_77_0_t:     or           t2, s5, a5
                  addi         a3, a3, 5 #update loop 0 counter
                  srli         s10, s0, 20
                  bltu         a3, tp, sub_3_77_0_t #branch for loop 0
                  bltu         t1, s1, sub_3_77_1_t #branch for loop 1
                  subw         s9, gp, a6
                  la           tp, region_1+1012 #start load_store_instr_stream_1
                  la           s9, region_0+1804 #start load_store_instr_stream_0
                  lb           a6, -1391(s9)
                  sh           s1, -1564(s9)
                  lbu          s6, -11(tp)
                  sb           a5, -15(tp)
                  lbu          t4, -267(s9)
                  sh           t4, -6(tp)
                  lw           t2, -680(s9)
                  sb           t6, -14(tp)
                  lh           s4, -160(s9)
                  lb           t2, -16(tp)
                  lb           s5, -11(tp)
                  lh           s11, 16(tp)
                  lbu          s1, -4(s9)
                  lb           s6, -11(tp) #end load_store_instr_stream_1
                  lh           zero, -1514(s9)
                  sd           gp, -532(s9)
                  sb           t5, -554(s9) #end load_store_instr_stream_0
                  la           a0, region_1+224 #start load_store_instr_stream_3
                  lb           ra, 837(a0)
                  la           gp, region_1+1583 #start load_store_instr_stream_1
                  la           t3, region_1+297 #start load_store_instr_stream_2
                  sb           s8, 230(gp)
                  lw           s10, -815(gp)
                  la           t2, region_1+746 #start load_store_instr_stream_0
                  lbu          t1, 1121(a0)
                  lbu          ra, 812(t3)
                  lb           a7, 420(t3)
                  sd           ra, 1407(t3)
                  lb           s6, 218(t2)
                  sb           s6, -1368(gp)
                  lbu          ra, 185(t2)
                  lb           zero, 1381(a0)
                  lb           a4, 161(a0)
                  lh           a4, 1697(t3)
                  lbu          s5, 57(t2)
                  lh           s1, -273(gp)
                  sb           s3, 404(t3)
                  lb           t1, 1176(a0)
                  sb           t1, 185(a0)
                  sb           ra, 72(t2)
                  lb           s10, -233(t3)
                  sb           zero, -132(t3)
                  sb           s7, 1359(a0)
                  lbu          s10, 778(t3)
                  lbu          a7, -177(t2)
                  lb           s0, 1329(t3)
                  lb           t0, 4(t3) #end load_store_instr_stream_2
                  lb           a2, 595(a0)
                  sb           s5, -1106(gp)
                  sb           zero, -190(t2)
                  sh           s1, 239(gp)
                  lbu          a7, 593(a0)
                  lbu          s5, 40(gp)
                  lhu          s5, -677(gp) #end load_store_instr_stream_1
                  lb           s1, 391(a0) #end load_store_instr_stream_3
                  lb           s11, 159(t2) #end load_store_instr_stream_0
                  addi         a4, zero, 7 #init loop 1 counter
                  or           a5, sp, a0
                  xori         a0, s3, 533
                  nop
                  addi         t2, zero, -8 #init loop 1 limit
                  srl          s3, s7, s0
                  mul          s10, a0, s5
                  remuw        s4, t1, ra
                  mulw         t1, t4, s8
sub_3_70_1_t:     lui          gp, 703709
                  mulw         s3, s8, sp
                  addw         t6, t1, ra
                  addi         a4, a4, -3 #update loop 1 counter
                  srli         t6, gp, 20
                  addi         ra, zero, -3 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  addi         s6, zero, -10 #init loop 0 limit
                  mul          a7, sp, a0
sub_3_70_0_t:     remuw        a7, a7, t0
                  and          t6, a2, gp
                  addi         ra, ra, -6 #update loop 0 counter
                  bge          ra, s6, sub_3_70_0_t #branch for loop 0
                  mulhu        tp, t4, s0
                  .4byte 0x00100073 # ebreak
                  addi         s9, a7, -665
                  beq          a4, t2, sub_3_70_1_t #branch for loop 1
                  remuw        gp, t6, s9
                  addi         a6, zero, 5 #init loop 1 counter
                  addi         a7, zero, -1 #init loop 1 limit
sub_3_80_1_t:     addiw        t3, a1, 2011
                  addi         a6, a6, -3 #update loop 1 counter
                  addi         ra, zero, -3 #init loop 0 counter
                  addi         s10, zero, 10 #init loop 0 limit
sub_3_80_0_t:     slti         t4, a6, -1869
                  addi         ra, ra, 2 #update loop 0 counter
                  blt          ra, s10, sub_3_80_0_t #branch for loop 0
                  beq          a6, a7, sub_3_80_1_t #branch for loop 1
                  lui          t2, 1024067
                  la           s6, region_1+1642 #start riscv_hazard_instr_stream_1
                  csrrwi       s4, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  remuw        a5, a5, s0
                  srli         s11, gp, 18
                  lhu          s8, 50(s6)
                  lb           s8, -36(s6)
                  csrrc        a5, 0x340, s4
                  srli         gp, a5, 30
                  mulhu        s8, s8, a5
                  divw         s11, s11, s4
                  nop
                  divu         s8, s8, a5
                  sltiu        gp, s11, -447
                  add          s8, s4, s8
                  lb           a5, 18(s6)
                  ld           s11, 30(s6)
                  mulw         s11, s0, s11
                  sb           s0, -41(s6)
                  subw         s4, s11, s0
                  sb           gp, -29(s6)
                  srli         s4, s4, 14
                  lhu          s4, -58(s6)
                  sw           gp, -46(s6)
                  sllw         gp, a5, gp
                  andi         s8, s4, 976
                  srli         s11, s4, 34
                  lhu          s0, 52(s6)
                  subw         s4, s4, gp
                  srliw        s4, s11, 31
                  lbu          s11, 41(s6)
                  lh           s8, 34(s6)
                  mul          s8, s8, s4
                  lb           s8, 58(s6)
                  srlw         s0, s0, s8
                  lbu          s11, -24(s6)
                  fence
                  lb           s0, -12(s6)
                  or           s0, s0, s11
                  addi         gp, s4, -1150
                  xori         s0, s11, 469
                  lbu          s11, -24(s6) #end riscv_hazard_instr_stream_1
                  la           s4, region_1+826 #start riscv_load_store_hazard_instr_stream_8
                  lw           s0, 138(s4)
                  lb           a2, -739(s4)
                  mulhu        s3, s2, s7
                  ld           s6, -146(s4)
                  sb           ra, -167(s4)
                  addw         s0, a3, t1
                  lb           t2, -167(s4)
                  sb           s0, -167(s4)
                  lbu          ra, -167(s4)
                  lb           s8, -167(s4)
                  lb           s5, -167(s4)
                  lb           s10, -167(s4)
                  csrrci       a2, 0x340, 27
                  nop
                  sw           a4, 574(s4)
                  lbu          zero, 941(s4)
                  sb           s1, 941(s4)
                  lbu          s3, 941(s4)
                  sb           sp, 941(s4)
                  lbu          a4, 941(s4)
                  lbu          s6, 941(s4)
                  lb           t0, -525(s4) #end riscv_load_store_hazard_instr_stream_8
                  la           s0, region_0+1798 #start riscv_hazard_instr_stream_6
                  csrrw        s6, 0x340, s4
                  or           s5, s4, s5
                  rem          s5, a2, s7
                  lhu          s4, 12(s0)
                  sd           s5, -14(s0)
                  sb           s6, -5(s0)
                  sb           s5, 3(s0)
                  sb           s5, -9(s0)
                  lb           s7, -4(s0)
                  lb           a2, 2(s0)
                  sb           s7, -9(s0)
                  lbu          s7, -13(s0)
                  lb           s7, -7(s0)
                  auipc        s5, 450954
                  sllw         a0, s4, s6
                  lb           a2, 2(s0)
                  lb           s6, 11(s0)
                  sh           a0, -16(s0)
                  sltu         s4, s6, s4
                  lh           a2, -12(s0)
                  remuw        a0, a0, s7
                  lh           s6, 4(s0)
                  sb           s5, 1(s0)
                  lbu          s5, -8(s0)
                  lb           s4, 12(s0)
                  sb           a2, 14(s0)
                  lb           a0, -7(s0)
                  lb           s4, 14(s0)
                  srliw        a2, s5, 3
                  lb           a0, 13(s0)
                  srai         s4, s6, 13
                  lbu          s7, 1(s0)
                  sh           a0, -8(s0)
                  srlw         s6, a2, s4
                  sb           s7, 13(s0)
                  divuw        s7, s4, a0
                  sh           s7, 8(s0)
                  mulhsu       s7, a0, s6
                  sb           a0, 9(s0)
                  sraw         s4, s7, s7
                  lwu          s4, -6(s0)
                  sh           s5, 4(s0) #end riscv_hazard_instr_stream_6
                  la           a3, region_0+344 #start riscv_load_store_rand_instr_stream_5
                  slli         t4, s9, 2
                  sraw         tp, tp, s9
                  sra          t3, t4, a0
                  lw           a4, -68(a3)
                  fence
                  srai         tp, ra, 51
                  remw         tp, s11, gp
                  divu         tp, a4, t1
                  fence.i
                  srlw         a5, s9, a1
                  divuw        s3, s8, tp
                  sltiu        t0, s3, 1159
                  lbu          tp, 9(a3)
                  subw         t1, t3, t2
                  srai         s0, s11, 52
                  subw         ra, a4, s4
                  remuw        t4, s4, t3
                  lb           ra, -199(a3)
                  mulh         s6, tp, a5
                  sb           a2, 248(a3)
                  sh           s1, 66(a3)
                  lbu          s8, -229(a3)
                  andi         s11, a4, 984
                  ori          s8, s2, -683
                  divuw        gp, s2, t3
                  lbu          a5, 34(a3)
                  fence.i
                  csrrw        t5, 0x340, s10
                  lhu          s4, -150(a3)
                  sb           s1, 115(a3)
                  csrrs        s9, 0x340, a6
                  lbu          a5, -117(a3) #end riscv_load_store_rand_instr_stream_5
sub_3_33:         jal          t4, 11f
0:                jal          ra, 16f
1:                jal          t3, 9f
2:                jal          ra, 6f
3:                jal          ra, 10f
4:                jal          t1, 2b
5:                jal          t1, 12f
6:                jal          t1, 8f
7:                jal          ra, 18f
8:                jal          ra, 19f
9:                jal          ra, 13f
10:               jal          tp, 15f
11:               jal          ra, 5b
12:               jal          t1, 14f
13:               jal          ra, 17f
14:               jal          ra, 7b
15:               jal          gp, 21f
16:               jal          ra, 3b
17:               jal          t1, 4b
18:               jal          s9, 20f
19:               jal          ra, 0b
20:               jal          t1, 1b
21:               mulw         t3, s6, s11
                  la           t5, region_0+1611 #start load_store_instr_stream_1
                  lbu          s7, 38(t5)
                  la           a3, region_1+1176 #start load_store_instr_stream_0
                  lb           t6, -8(a3)
                  lb           gp, -17(t5)
                  sb           s3, 15(a3)
                  sh           s6, 15(t5)
                  lbu          s7, 30(t5)
                  sb           a4, 1(a3)
                  lbu          s5, -10(a3)
                  lb           a4, -5(t5)
                  lbu          a2, -44(t5)
                  lb           s3, -5(a3)
                  lb           t6, -7(a3)
                  lb           s6, 26(t5) #end load_store_instr_stream_1
                  lb           s8, 7(a3) #end load_store_instr_stream_0
sub_3_30:         jal          t4, 9f
0:                jal          ra, 5f
1:                jal          ra, 10f
2:                jal          s4, 13f
3:                jal          a5, 7f
4:                jal          ra, 3b
5:                jal          ra, 15f
6:                jal          s3, 16f
7:                jal          ra, 2b
8:                jal          a3, 0b
9:                jal          s3, 12f
10:               jal          s1, 6b
11:               jal          t1, 14f
12:               jal          a0, 8b
13:               jal          ra, 11b
14:               jal          ra, 1b
15:               jal          t1, 4b
16:               csrrsi       t2, 0x340, 23
                  la           s1, region_0+1596 #start load_store_instr_stream_2
                  la           a6, region_0+1389 #start load_store_instr_stream_1
                  la           t6, region_0+1919 #start load_store_instr_stream_3
                  lbu          t3, 170(a6)
                  sb           s0, -7(t6)
                  lbu          gp, 102(s1)
                  la           tp, region_0+465 #start load_store_instr_stream_0
                  lh           a4, 239(a6)
                  lbu          s8, -52(a6)
                  lhu          t1, 19(t6)
                  lhu          t0, 1393(tp)
                  lb           s8, -167(s1)
                  sh           ra, -57(a6)
                  sd           ra, -61(a6)
                  la           a3, region_0+1721 #start load_store_instr_stream_4
                  ld           t4, 68(s1)
                  sd           s6, -23(t6)
                  sb           s5, 93(a3)
                  lhu          t0, -91(a6)
                  lhu          s11, -75(a3)
                  lb           gp, -202(s1)
                  lb           s7, -242(a3)
                  sb           t6, 27(t6)
                  lbu          t4, 80(a6)
                  lhu          t1, 29(t6)
                  sb           a6, 190(s1)
                  sw           a0, 483(tp)
                  lb           t1, -254(a6)
                  sh           s4, -29(t6)
                  lbu          t0, 160(tp)
                  sb           zero, 30(t6)
                  sb           s1, -143(s1) #end load_store_instr_stream_2
                  sb           a3, -160(a6)
                  lb           s9, -22(t6) #end load_store_instr_stream_3
                  sb           s0, -132(a6) #end load_store_instr_stream_1
                  lh           a5, 171(a3)
                  sw           tp, -93(a3)
                  sb           t5, 1167(tp)
                  sh           s8, 243(a3)
                  lhu          ra, 221(a3) #end load_store_instr_stream_4
                  sb           s10, 1052(tp) #end load_store_instr_stream_0
                  la           ra, region_0+888 #start riscv_hazard_instr_stream_8
                  add          s3, s3, t2
                  mulhu        a5, a2, s4
                  lb           a0, 3(ra)
                  sb           t2, 5(ra)
                  addiw        s3, a5, 129
                  lw           a0, 4(ra)
                  sltu         a2, a0, a5
                  lbu          a2, -1(ra)
                  csrrs        t2, 0x340, a2
                  lui          a2, 1022413
                  lb           a0, -5(ra)
                  csrrwi       a0, 0x340, 17
                  lb           a0, -15(ra)
                  slt          t2, t2, a2
                  sra          a5, a0, a2
                  srli         s4, a5, 63
                  sb           s4, 13(ra)
                  lbu          s3, 16(ra)
                  lbu          a0, 5(ra)
                  addi         s3, t2, -901
                  xor          s3, s4, t2
                  lb           a0, -6(ra)
                  xori         a2, a5, 830
                  remw         a5, a5, s4
                  lb           a5, 16(ra)
                  sb           t2, 3(ra)
                  srai         a5, s3, 27
                  mulhu        a0, a2, a2
                  lb           t2, 8(ra)
                  ld           t2, 16(ra)
                  sllw         s4, a2, a0
                  lbu          s4, 16(ra)
                  lbu          a2, -6(ra)
                  sb           a0, -4(ra)
                  sb           a5, -3(ra)
                  lbu          a2, -14(ra)
                  lbu          s4, 3(ra)
                  divuw        a5, a0, t2
                  lb           a0, 15(ra)
                  lhu          t2, 8(ra)
                  slti         a5, t2, 1197
                  lbu          t2, 7(ra) #end riscv_hazard_instr_stream_8
                  la           t6, region_1+785 #start riscv_load_store_rand_instr_stream_7
                  lb           s1, 3(t6)
                  sb           s2, 12(t6)
                  sb           a4, 13(t6)
                  fence.i
                  csrrc        tp, 0x340, zero
                  csrrsi       t1, 0x340, 0
                  remu         t4, s8, t3
                  lhu          t5, -11(t6)
                  csrrs        s10, 0x340, t4
                  sh           tp, -11(t6)
                  sb           t4, 2(t6)
                  lb           tp, -11(t6)
                  sraw         ra, s2, t5
                  srai         s6, s10, 12
                  mulh         a4, t0, t4
                  remw         ra, s11, ra
                  lb           a3, -4(t6)
                  sra          s6, ra, s8
                  lb           zero, -6(t6)
                  sw           s7, -13(t6)
                  divu         a4, a5, a2
                  lb           s0, -5(t6)
                  srai         a3, s9, 8
                  lw           s10, 15(t6)
                  slli         s7, s5, 7
                  sb           sp, -2(t6)
                  auipc        s6, 514516
                  lui          s9, 1036730
                  sraw         tp, a6, s2
                  sb           t2, -4(t6)
                  csrrsi       s6, 0x340, 0
                  sub          s3, t6, tp
                  sraiw        s5, s7, 20
                  lb           s10, -2(t6)
                  fence.i
                  sw           gp, -5(t6)
                  remuw        s5, a7, tp
                  lb           s9, -12(t6)
                  slt          s11, s3, a0
                  sb           tp, 0(t6)
                  sb           s9, 16(t6)
                  sllw         t3, a2, s2
                  lb           s10, -16(t6) #end riscv_load_store_rand_instr_stream_7
                  la           a4, region_0+646 #start riscv_load_store_rand_instr_stream_13
                  sh           s2, 22(a4)
                  addiw        ra, sp, 1243
                  sb           s4, -33(a4)
                  lbu          tp, -40(a4)
                  lb           s5, -58(a4)
                  lbu          t2, 17(a4)
                  sh           a4, 48(a4)
                  ld           gp, 34(a4)
                  lbu          s11, 3(a4)
                  lbu          zero, 33(a4)
                  addw         t1, a4, a0
                  sll          s10, a2, s3
                  lb           a5, -37(a4)
                  mulhu        t0, s2, zero
                  remuw        s11, tp, zero
                  lbu          s6, 13(a4)
                  sh           t4, 60(a4)
                  sh           s11, 44(a4)
                  lb           t5, 52(a4)
                  sd           s8, 50(a4)
                  lb           ra, -32(a4)
                  fence
                  csrrwi       tp, 0x340, 31
                  lbu          a6, 38(a4)
                  sb           t6, -37(a4)
                  sb           a4, 3(a4)
                  lh           s3, -44(a4)
                  lb           a2, -62(a4)
                  lh           a3, 64(a4)
                  csrrsi       gp, 0x340, 0
                  lhu          tp, -64(a4)
                  sw           t4, -18(a4)
                  lbu          a5, 38(a4)
                  div          t0, a1, t2
                  csrrs        t5, 0x340, zero
                  lh           s7, -32(a4)
                  lbu          t1, -17(a4) #end riscv_load_store_rand_instr_stream_13
                  la           s5, region_0+401 #start load_store_instr_stream_1
                  la           s9, region_0+238 #start load_store_instr_stream_0
                  la           tp, region_0+1910 #start load_store_instr_stream_2
                  sd           s9, 1407(s5)
                  lb           t0, 90(s5)
                  lw           t0, -6(tp)
                  lh           t0, -204(s9)
                  lb           a2, -78(s5)
                  lb           a4, 1359(s5)
                  lb           s3, 1332(s5)
                  lb           a6, 7(tp)
                  lb           t4, 159(s9)
                  sb           a3, -174(s9)
                  lbu          a6, 74(s9)
                  lhu          zero, -62(tp)
                  lbu          s6, 702(s5)
                  sh           a1, -12(tp)
                  lbu          a0, 87(s9)
                  lbu          zero, 760(s5)
                  sb           t6, 72(s9)
                  sb           t5, 51(tp)
                  sb           s10, 1444(s5)
                  lbu          t3, -43(tp)
                  sb           a4, 19(tp)
                  lb           s6, 247(s9)
                  lb           t5, -63(tp) #end load_store_instr_stream_2
                  lbu          a6, -266(s5) #end load_store_instr_stream_1
                  lbu          s7, 169(s9)
                  lb           s3, 43(s9)
                  lhu          a7, 236(s9) #end load_store_instr_stream_0
                  la           t4, region_1+1348 #start riscv_hazard_instr_stream_3
                  sb           a3, -904(t4)
                  slliw        a3, a7, 18
                  lb           s3, -764(t4)
                  lhu          s3, -872(t4)
                  ori          s3, a7, 1728
                  lb           a6, 311(t4)
                  xori         s3, t5, 347
                  lbu          s3, -1079(t4)
                  lbu          a7, 537(t4)
                  xor          a3, s3, s3
                  sh           a7, -104(t4)
                  andi         a6, t5, -680
                  csrrci       a7, 0x340, 0
                  slliw        t5, a6, 25
                  csrrs        a5, 0x340, t5
                  .4byte 0x00100073 # ebreak
                  lbu          a6, -785(t4)
                  lh           a6, 326(t4)
                  lbu          a7, -495(t4)
                  lbu          t5, -579(t4)
                  srliw        s3, a5, 16
                  remw         a5, a7, a3
                  sb           a5, -1195(t4)
                  xor          a3, a6, a3
                  addiw        t5, a5, -446
                  csrrc        a3, 0x340, a3
                  lb           a7, -302(t4)
                  sraiw        s3, a7, 2
                  ori          a6, a5, 1287
                  lbu          a5, 457(t4)
                  fence.i
                  csrrs        s3, 0x340, a6
                  sw           a3, 620(t4) #end riscv_hazard_instr_stream_3
                  la           s1, region_0+1220 #start riscv_load_store_hazard_instr_stream_7
                  lbu          t3, -9(s1)
                  lbu          s9, -9(s1)
                  remu         s8, a6, a4
                  divuw        a2, tp, s6
                  lb           t5, -9(s1)
                  lb           gp, -9(s1)
                  sub          t2, s10, gp
                  lb           s9, -9(s1)
                  lb           s5, -9(s1)
                  auipc        t1, 388395
                  lb           s4, -9(s1)
                  sb           t5, -9(s1)
                  lb           s0, -9(s1)
                  mulh         s9, a5, a4
                  lbu          t3, -9(s1)
                  sb           s11, -9(s1)
                  lb           tp, -9(s1)
                  sb           t0, -9(s1) #end riscv_load_store_hazard_instr_stream_7
                  la           a7, region_0+50 #start riscv_load_store_hazard_instr_stream_3
                  sb           a5, 1796(a7)
                  sb           a2, 243(a7)
                  lbu          s5, 243(a7)
                  sll          a3, s2, a4
                  sb           a2, 243(a7)
                  sb           a1, 1551(a7)
                  sb           a1, 1328(a7)
                  srliw        a0, s6, 30
                  lbu          ra, 1328(a7)
                  sb           t5, 1339(a7)
                  lbu          gp, 1339(a7)
                  divu         t0, s6, s8
                  sra          s0, s7, t4
                  sb           t2, 1339(a7) #end riscv_load_store_hazard_instr_stream_3
                  la           s8, region_0+1917 #start load_store_instr_stream_4
                  la           ra, region_0+632 #start load_store_instr_stream_2
                  la           t4, region_0+832 #start load_store_instr_stream_3
                  la           t2, region_0+409 #start load_store_instr_stream_0
                  lbu          t3, 152(t2)
                  lh           s9, -830(t4)
                  lbu          t5, -13(ra)
                  la           s3, region_0+1410 #start load_store_instr_stream_1
                  sb           s10, -5(ra)
                  sh           sp, -1787(s8)
                  sb           t6, -533(t4)
                  sd           a7, 440(t4)
                  lbu          s0, 1332(t2)
                  lbu          t5, 5(ra)
                  lhu          a6, -1139(s8)
                  lhu          a4, 2(ra)
                  lw           a7, 8(ra)
                  lbu          a0, -914(s8)
                  lbu          s5, -64(s8)
                  sb           t1, -11(s3)
                  lw           gp, -1329(s8)
                  lbu          s7, -3(s3)
                  lhu          a2, -10(s3)
                  sw           s2, 1203(t2)
                  sb           s6, 394(t2)
                  sb           s8, 974(t4)
                  lw           s7, -161(t2)
                  lh           tp, 12(s3)
                  lbu          a3, 13(s3)
                  lb           t1, 1244(t2)
                  lhu          zero, -1411(s8)
                  lb           gp, 1038(t4)
                  ld           a0, -141(s8)
                  sb           t5, -180(s8)
                  sb           a7, 13(ra)
                  lh           s11, -4(s3) #end load_store_instr_stream_1
                  lb           a2, -643(t4)
                  lbu          t3, -14(ra)
                  sb           s5, -750(t4)
                  lbu          t3, -1028(s8)
                  lh           s0, -290(t4) #end load_store_instr_stream_3
                  sb           a2, -13(ra) #end load_store_instr_stream_2
                  sh           a7, -415(s8) #end load_store_instr_stream_4
                  lwu          s7, 1279(t2) #end load_store_instr_stream_0
                  addi         t5, zero, 0 #init loop 1 counter
                  mulw         a4, s11, a5
                  sub          s11, ra, s0
                  mulhu        t1, s7, a5
                  addi         t2, zero, 15 #init loop 1 limit
                  csrrw        a0, 0x340, s7
                  ori          tp, s7, -535
                  sub          t6, t6, a3
sub_3_69_1_t:     div          a6, t1, a3
                  addiw        zero, sp, 314
                  remu         s0, a1, t5
                  remuw        s0, a7, s6
                  addi         t5, t5, 2 #update loop 1 counter
                  addi         s9, zero, 5 #init loop 0 counter
                  sll          zero, a3, s0
                  remu         s8, s5, s2
                  sltu         s10, s11, s7
                  slli         a7, s11, 20
                  addi         a5, zero, 3 #init loop 0 limit
sub_3_69_0_t:     and          t4, t4, a7
                  slli         zero, a4, 33
                  addi         s9, s9, -2 #update loop 0 counter
                  bgeu         s9, a5, sub_3_69_0_t #branch for loop 0
                  remw         a4, zero, s4
                  sraiw        s8, a4, 19
                  divuw        s10, t6, ra
                  srliw        s8, s4, 1
                  rem          s0, a7, s4
                  mulhu        a2, s0, s8
                  bltu         t5, t2, sub_3_69_1_t #branch for loop 1
                  srl          s1, s0, s11
sub_3_24:         jal          t4, 16f
0:                jal          a2, 6f
1:                jal          s6, 0b
2:                jal          t1, 17f
3:                jal          t1, 19f
4:                jal          ra, 20f
5:                jal          ra, 8f
6:                jal          t4, 7f
7:                jal          ra, 14f
8:                jal          ra, 4b
9:                jal          t1, 18f
10:               jal          a5, 15f
11:               jal          ra, 2b
12:               jal          ra, 9b
13:               jal          a0, 11b
14:               jal          ra, 12b
15:               jal          ra, 21f
16:               jal          ra, 1b
17:               jal          t0, 5b
18:               jal          t1, 3b
19:               jal          t1, 13b
20:               jal          s11, 10b
21:               sllw         s7, s2, sp
                  la           s9, region_1+1260 #start load_store_instr_stream_1
                  la           s0, region_1+193 #start load_store_instr_stream_0
                  lbu          gp, 20(s0)
                  la           s8, region_1+452 #start load_store_instr_stream_3
                  sh           s6, 230(s8)
                  lhu          t6, -254(s8)
                  la           a7, region_1+1754 #start load_store_instr_stream_2
                  lw           s6, 0(s9)
                  sb           zero, -193(a7)
                  lh           s11, 35(s0)
                  sh           s7, 98(s8)
                  lw           s11, -204(s8)
                  lh           s7, 12(s9)
                  lbu          s11, -39(a7)
                  sw           a4, -37(s0)
                  lb           tp, 201(a7)
                  lbu          zero, -87(s8)
                  sw           tp, -12(s9)
                  ld           s6, 52(s8)
                  sh           s3, -27(s0)
                  sb           a1, -16(s9)
                  lbu          a6, -130(a7)
                  lbu          zero, 13(s9)
                  lbu          s3, -241(s8) #end load_store_instr_stream_3
                  lb           t1, 8(s0)
                  lb           ra, 201(a7)
                  lb           tp, -43(s0)
                  lb           s4, -15(s9) #end load_store_instr_stream_1
                  lbu          s5, 77(a7) #end load_store_instr_stream_2
                  lbu          a0, 48(s0) #end load_store_instr_stream_0
sub_3_28:         jal          t4, 13f
0:                jal          t1, 8f
1:                jal          s8, 20f
2:                jal          ra, 14f
3:                jal          ra, 18f
4:                jal          t1, 5f
5:                jal          ra, 6f
6:                jal          ra, 0b
7:                jal          a0, 11f
8:                jal          s9, 19f
9:                jal          t1, 1b
10:               jal          ra, 2b
11:               jal          ra, 12f
12:               jal          ra, 15f
13:               jal          s3, 9b
14:               jal          ra, 7b
15:               jal          ra, 4b
16:               jal          ra, 21f
17:               jal          ra, 16b
18:               jal          t1, 10b
19:               jal          ra, 17b
20:               jal          ra, 3b
21:               xori         t6, s7, -1030
                  la           t5, region_1+366 #start load_store_instr_stream_1
                  la           tp, region_1+1308 #start load_store_instr_stream_2
                  la           s5, region_1+1945 #start load_store_instr_stream_0
                  lb           a6, 257(tp)
                  sb           t2, -850(tp)
                  sh           s7, 12(t5)
                  sb           ra, -887(tp)
                  lh           s8, 14(t5)
                  lbu          a3, -87(s5)
                  lh           ra, -4(t5)
                  sw           s8, 14(t5)
                  lb           s4, -847(tp)
                  lh           s3, -16(t5)
                  lb           t6, -137(s5)
                  lh           zero, -1134(tp)
                  lb           a5, 43(s5)
                  lbu          zero, 13(t5)
                  lbu          t6, -5(t5)
                  lb           a0, -31(s5)
                  lb           a7, -134(s5)
                  lh           s3, 0(t5)
                  lh           s7, -684(tp)
                  lbu          t4, -1002(tp) #end load_store_instr_stream_2
                  lbu          s6, 15(t5) #end load_store_instr_stream_1
                  sh           t3, -5(s5) #end load_store_instr_stream_0
sub_3_26:         jal          t4, 16f
0:                jal          t1, 7f
1:                jal          s4, 9f
2:                jal          ra, 23f
3:                jal          ra, 19f
4:                jal          ra, 15f
5:                jal          ra, 2b
6:                jal          ra, 22f
7:                jal          t1, 20f
8:                jal          t3, 17f
9:                jal          ra, 14f
10:               jal          t1, 3b
11:               jal          ra, 5b
12:               jal          t0, 21f
13:               jal          ra, 4b
14:               jal          t0, 10b
15:               jal          gp, 1b
16:               jal          ra, 12b
17:               jal          ra, 0b
18:               jal          tp, 6b
19:               jal          t1, 18b
20:               jal          t1, 13b
21:               jal          ra, 8b
22:               jal          t1, 11b
23:               addiw        a7, t2, 319
                  addi         t0, zero, -5 #init loop 1 counter
                  sllw         s7, s3, a2
                  addi         t1, zero, -6 #init loop 1 limit
                  csrrw        t2, 0x340, s4
sub_3_78_1_t:     slti         s3, s2, 16
                  csrrwi       s3, 0x340, 5
                  addi         t0, t0, -1 #update loop 1 counter
                  addi         a7, zero, -7 #init loop 0 counter
                  sll          s8, sp, t3
                  xor          s5, t6, t3
                  addi         a2, zero, 13 #init loop 0 limit
sub_3_78_0_t:     ori          tp, s8, 1794
                  csrrw        s4, 0x340, sp
                  fence.i
                  and          t6, t5, s10
                  addi         a7, a7, 1 #update loop 0 counter
                  sraw         ra, a5, s0
                  mulw         s3, t1, a7
                  fence
                  sltu         a4, s9, s11
                  csrrw        s11, 0x340, a2
                  csrrc        s7, 0x340, t3
                  bltu         a7, a2, sub_3_78_0_t #branch for loop 0
                  sraw         s5, a2, s9
                  beq          t0, t1, sub_3_78_1_t #branch for loop 1
                  srli         zero, s9, 2
                  addi         s5, zero, -5 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  remu         a2, s9, a5
                  sltiu        s8, s3, 2047
                  mulw         t0, s7, t2
                  csrrwi       a6, 0x340, 30
                  addi         s7, zero, -12 #init loop 0 limit
sub_3_76_0_t:     add          s11, s9, ra
                  srli         s1, a6, 58
                  rem          t6, a6, s2
                  addi         s5, s5, -7 #update loop 0 counter
                  srli         gp, t5, 10
                  srlw         s6, s8, t5
                  sub          t6, a1, a7
                  div          s8, a2, s8
                  fence
                  sraiw        t1, t5, 3
                  csrrsi       a4, 0x340, 0
                  add          ra, a2, a6
                  fence
                  srliw        t3, s8, 30
                  slli         s11, t3, 18
                  subw         s4, t6, t0
                  mulhu        a6, a7, t1
                  beq          s5, s7, sub_3_76_0_t #branch for loop 0
                  remu         a2, t2, a1
                  la           s4, region_1+1631 #start load_store_instr_stream_0
                  la           s11, region_0+1798 #start load_store_instr_stream_1
                  lh           a5, 29(s4)
                  lb           a4, -70(s4)
                  sb           a5, -47(s11)
                  lbu          t4, -47(s11)
                  sb           s8, -134(s4)
                  lhu          s5, -121(s4)
                  lb           s8, -63(s11)
                  lbu          t3, -21(s11)
                  lhu          s1, -22(s11)
                  lh           t3, 54(s11)
                  lb           t6, 61(s11) #end load_store_instr_stream_1
                  sh           s2, 189(s4) #end load_store_instr_stream_0
sub_3_32:         jal          t4, 7f
0:                jal          s4, 2f
1:                jal          ra, 3f
2:                jal          s10, 16f
3:                jal          ra, 13f
4:                jal          ra, 18f
5:                jal          ra, 10f
6:                jal          s10, 12f
7:                jal          ra, 1b
8:                jal          t2, 20f
9:                jal          ra, 17f
10:               jal          s11, 6b
11:               jal          ra, 15f
12:               jal          ra, 14f
13:               jal          tp, 4b
14:               jal          ra, 19f
15:               jal          t1, 9b
16:               jal          s6, 8b
17:               jal          s4, 0b
18:               jal          t1, 5b
19:               jal          ra, 11b
20:               sltu         a4, s5, sp
sub_3_25:         jal          t4, 0f
0:                jal          t1, 18f
1:                jal          t1, 17f
2:                jal          ra, 15f
3:                jal          ra, 6f
4:                jal          ra, 1b
5:                jal          ra, 16f
6:                jal          s9, 14f
7:                jal          tp, 3b
8:                jal          ra, 12f
9:                jal          ra, 11f
10:               jal          ra, 13f
11:               jal          ra, 5b
12:               jal          ra, 25f
13:               jal          a0, 7b
14:               jal          s4, 22f
15:               jal          ra, 20f
16:               jal          t5, 2b
17:               jal          ra, 9b
18:               jal          ra, 23f
19:               jal          s5, 10b
20:               jal          s6, 8b
21:               jal          t1, 19b
22:               jal          a5, 4b
23:               jal          ra, 24f
24:               jal          ra, 21b
25:               slliw        t1, s0, 3
                  la           t1, region_1+340 #start riscv_load_store_rand_instr_stream_9
                  mulw         s7, s9, t4
                  lbu          a3, 125(t1)
                  fence
                  fence.i
                  lw           a3, -36(t1)
                  sb           tp, -189(t1)
                  ori          s6, s3, -1749
                  sb           a5, -144(t1)
                  remw         s11, t6, a2
                  auipc        s8, 1044104
                  csrrw        s11, 0x340, t4
                  srli         t5, t1, 63
                  mul          s11, s8, a1
                  mulh         ra, sp, ra
                  csrrc        a0, 0x340, zero
                  lbu          s9, -47(t1)
                  lb           a5, -229(t1)
                  remu         a3, s0, a1
                  csrrsi       s7, 0x340, 11
                  xori         t0, s0, 228
                  lui          s7, 1029925
                  csrrc        s4, 0x340, zero
                  mulhu        s0, s6, s9
                  csrrwi       s3, 0x340, 0
                  sllw         a6, t0, s10
                  slliw        t0, zero, 10
                  lbu          a2, 215(t1)
                  subw         a6, sp, s6
                  csrrci       s9, 0x340, 15
                  lui          s1, 173263
                  sb           s2, 41(t1)
                  lb           a6, 39(t1)
                  lb           t0, 49(t1)
                  sb           zero, 150(t1)
                  fence.i
                  mul          s6, t1, s4
                  div          a2, tp, zero
                  div          a5, a7, s3
                  and          s9, sp, s3
                  .4byte 0x00100073 # ebreak
                  lh           s8, 52(t1)
                  div          a6, gp, gp
                  sh           t6, -2(t1) #end riscv_load_store_rand_instr_stream_9
                  addi         s5, zero, -1 #init loop 1 counter
                  addi         t5, zero, 9 #init loop 1 limit
                  sll          s7, zero, sp
sub_3_71_1_t:     ori          s11, zero, -1194
                  sll          zero, a0, t5
                  addi         s5, s5, 1 #update loop 1 counter
                  addi         s0, zero, -5 #init loop 0 counter
                  div          zero, t2, s2
                  sub          t0, s8, t2
                  addi         s9, zero, 14 #init loop 0 limit
                  nop
                  subw         t4, a7, a6
                  nop
                  srl          tp, t0, a6
sub_3_71_0_t:     slt          t0, s0, s4
                  srlw         s7, t1, s9
                  lui          t6, 1045237
                  slli         s4, tp, 36
                  rem          t6, s7, tp
                  fence
                  lui          a7, 621149
                  remu         a7, t4, a5
                  fence
                  addi         s0, s0, 7 #update loop 0 counter
                  addi         a7, s0, 1859
                  bltu         s0, s9, sub_3_71_0_t #branch for loop 0
                  nop
                  csrrwi       t4, 0x340, 7
                  srai         s4, t5, 52
                  divu         s4, t0, a6
                  addw         s8, s2, s7
                  beq          s5, t5, sub_3_71_1_t #branch for loop 1
                  remu         t2, s0, s9
                  la           t5, region_1+1035 #start riscv_load_store_hazard_instr_stream_4
                  csrrc        t3, 0x340, a3
                  srliw        t6, s2, 28
                  lb           t6, 14(t5)
                  lb           s5, -45(t5)
                  sub          s1, gp, a5
                  lb           a2, -14(t5)
                  sb           s3, 40(t5)
                  rem          s4, s11, s11
                  xor          a5, a4, t2
                  sb           s5, 40(t5)
                  sb           s2, 23(t5)
                  csrrci       s6, 0x340, 19
                  sb           a3, -58(t5)
                  sraiw        s7, t2, 21
                  lhu          s9, 19(t5)
                  lh           t1, 19(t5)
                  lbu          s5, 19(t5)
                  lbu          a2, 19(t5)
                  sh           s10, 19(t5)
                  lb           a3, 27(t5) #end riscv_load_store_hazard_instr_stream_4
                  la           s4, region_1+1507 #start load_store_instr_stream_1
                  lbu          zero, 2(s4)
                  sb           a5, 2(s4)
                  la           s6, region_1+1754 #start load_store_instr_stream_0
                  lb           s1, -1195(s6)
                  la           s3, region_1+1654 #start load_store_instr_stream_2
                  lb           a3, 9(s3)
                  lbu          s10, 14(s4)
                  lw           a4, 10(s3)
                  sw           a2, -2(s3)
                  sb           s11, -7(s4)
                  lbu          s11, 3(s4)
                  sb           ra, 4(s4)
                  lbu          t0, 244(s6)
                  lb           s7, 5(s3)
                  lwu          s10, -6(s3)
                  lwu          a7, -1562(s6)
                  lbu          a0, -5(s3) #end load_store_instr_stream_2
                  lw           a2, -11(s4)
                  sd           s0, -1578(s6)
                  lb           s8, -13(s4)
                  sb           a6, -12(s4)
                  lb           a3, 2(s4) #end load_store_instr_stream_1
                  sb           t4, -292(s6) #end load_store_instr_stream_0
                  la           s4, region_0+290 #start riscv_load_store_rand_instr_stream_12
                  ld           s10, 6(s4)
                  lh           s9, -6(s4)
                  lui          s3, 488284
                  slli         t0, s3, 33
                  remuw        t0, t0, s1
                  lbu          s0, -9(s4)
                  divuw        s8, s2, ra
                  lhu          a7, 4(s4)
                  csrrsi       tp, 0x340, 17
                  lbu          s0, -15(s4)
                  rem          a6, s6, a5
                  lb           a6, -11(s4)
                  fence.i
                  srli         zero, a0, 1
                  mul          s7, t4, t2
                  sb           t4, 5(s4)
                  lb           s3, 15(s4)
                  lhu          a5, 4(s4)
                  sb           t0, -3(s4)
                  srli         a4, gp, 26
                  srli         a7, s5, 59
                  lhu          a7, -8(s4)
                  slti         s0, ra, -397
                  fence
                  div          s0, a6, s9
                  sb           t6, -2(s4)
                  add          a3, a7, gp
                  csrrc        zero, 0x340, s2
                  srliw        s6, gp, 0
                  sb           t0, 9(s4)
                  divu         t2, gp, s10
                  sll          a5, t0, t0
                  slliw        t5, t4, 17
                  sraiw        t5, t0, 20
                  slt          a2, t4, t3
                  csrrci       s10, 0x340, 21
                  mulw         a2, t5, gp
                  lb           a4, 3(s4)
                  sb           sp, 15(s4)
                  sb           t4, -11(s4)
                  div          a6, t0, a2
                  lh           t6, -8(s4)
                  sb           t1, 6(s4)
                  srliw        t0, s4, 1
                  lbu          t1, 8(s4)
                  lwu          a5, -10(s4)
                  lh           ra, -16(s4)
                  lbu          t5, 15(s4) #end riscv_load_store_rand_instr_stream_12
                  la           s4, region_1+1909 #start load_store_instr_stream_1
                  la           s6, region_0+1073 #start load_store_instr_stream_0
                  lh           a4, -3(s4)
                  lbu          s7, 1(s4)
                  lh           gp, -11(s6)
                  sb           a6, 12(s4)
                  lb           s11, -16(s6)
                  lbu          a0, 0(s4)
                  sb           s4, -1(s6)
                  lh           a3, -13(s4)
                  lbu          s5, -12(s6)
                  sb           t2, -14(s6)
                  sb           t5, 10(s6)
                  sb           s3, 6(s4)
                  sb           a5, -11(s6)
                  lb           zero, 15(s4)
                  sb           s5, 14(s4)
                  lbu          a2, -11(s4) #end load_store_instr_stream_1
                  sh           a2, 13(s6) #end load_store_instr_stream_0
                  la           a5, region_1+1459 #start load_store_instr_stream_1
                  la           s0, region_1+53 #start load_store_instr_stream_0
                  sb           a3, 118(a5)
                  lbu          t0, -114(a5)
                  lbu          t4, 1553(s0)
                  lhu          gp, 33(a5)
                  lbu          t4, -972(a5)
                  sb           a4, 224(s0)
                  lbu          s8, 1294(s0)
                  sb           s9, 105(a5)
                  sb           s1, 342(s0)
                  lb           s7, -454(a5)
                  sb           s1, -826(a5)
                  lbu          a4, -44(s0)
                  lhu          s5, 347(s0)
                  lhu          t4, 229(a5) #end load_store_instr_stream_1
                  lbu          a3, -41(s0) #end load_store_instr_stream_0
                  la           t6, region_0+925 #start load_store_instr_stream_1
                  la           t4, region_1+1305 #start load_store_instr_stream_0
                  lb           gp, -618(t4)
                  sw           s6, 163(t6)
                  lh           s11, 77(t4)
                  sb           s7, -155(t6)
                  lb           a5, -780(t4)
                  lh           s3, 623(t4)
                  sw           a4, -141(t6)
                  lbu          s11, 218(t6)
                  lb           a0, 168(t6) #end load_store_instr_stream_1
                  sd           s1, 295(t4) #end load_store_instr_stream_0
                  addi         a7, zero, 4 #init loop 0 counter
                  div          s10, s6, t1
                  sltiu        ra, t2, -895
                  remw         a6, a2, gp
                  xori         a3, a1, -1032
                  andi         a3, s0, 1501
                  divuw        s3, s10, s10
                  slt          tp, a6, s0
                  srli         t6, t0, 23
                  addi         t2, zero, 10 #init loop 0 limit
                  csrrci       s1, 0x340, 23
                  addw         a3, a5, a0
                  sll          t5, t1, s3
                  csrrsi       a2, 0x340, 0
                  srliw        s7, a2, 3
                  addi         t6, s5, 315
sub_3_68_0_t:     mul          a4, s2, s10
                  andi         gp, s7, 1781
                  csrrci       t0, 0x340, 30
                  csrrc        s6, 0x340, t6
                  addi         a7, a7, 4 #update loop 0 counter
                  srlw         t5, a5, s10
                  divw         t1, s1, s7
                  divw         a3, a5, ra
                  blt          a7, t2, sub_3_68_0_t #branch for loop 0
                  or           s10, a2, s0
                  la           s6, region_1+460 #start load_store_instr_stream_1
                  la           s8, region_0+1021 #start load_store_instr_stream_0
                  lh           t2, 1220(s6)
                  lbu          s9, 937(s6)
                  lh           zero, 89(s8)
                  lb           a2, -183(s8)
                  lb           a6, 357(s6)
                  lb           t3, 100(s8)
                  sb           t0, 276(s6)
                  lh           s1, -171(s8)
                  sb           a4, 1210(s6)
                  lbu          a5, 1469(s6) #end load_store_instr_stream_1
                  sh           a4, -33(s8)
                  sb           s6, -146(s8) #end load_store_instr_stream_0
                  la           s3, region_1+1591 #start load_store_instr_stream_0
                  sb           s1, -230(s3)
                  la           s9, region_0+1422 #start load_store_instr_stream_1
                  lb           s10, -88(s3)
                  lh           a2, 190(s9)
                  lhu          ra, -245(s3)
                  lhu          s1, 502(s9)
                  lhu          s4, -500(s9)
                  lb           s4, -247(s3)
                  lb           a3, -979(s9)
                  sb           t3, -392(s9)
                  sh           a4, 221(s3)
                  lbu          t0, -1225(s9)
                  lbu          s8, -188(s3)
                  lbu          s1, -230(s3)
                  sh           a5, -492(s9)
                  lbu          s4, 96(s3)
                  sb           a3, -108(s9)
                  sb           s4, -31(s9)
                  lbu          t1, 218(s3)
                  sh           t0, -660(s9) #end load_store_instr_stream_1
                  lw           s10, 61(s3) #end load_store_instr_stream_0
                  la           s8, region_0+386 #start riscv_load_store_rand_instr_stream_10
                  sltu         s10, s9, t2
                  andi         t4, s7, -756
                  lh           a3, -128(s8)
                  remuw        s9, t5, a7
                  addiw        s7, s5, 1566
                  srai         t1, t2, 1
                  divw         ra, s7, s3
                  and          s6, a6, s11
                  sra          s7, t0, a0
                  sb           a2, 123(s8)
                  srliw        a2, t3, 23
                  addi         t1, s2, 919
                  remw         gp, sp, a0
                  nop
                  sh           t4, 24(s8)
                  addiw        s3, a7, -119
                  lui          s7, 239294
                  mulhsu       t6, t6, sp
                  lui          a0, 780743
                  fence
                  ori          t1, t0, -429
                  sra          a5, s6, s5
                  sb           s6, 124(s8)
                  andi         tp, tp, -1340
                  sub          a6, s11, s1
                  lb           a5, -29(s8)
                  lw           t4, 86(s8)
                  add          t3, s9, a7
                  lbu          s5, 31(s8)
                  remu         s6, t6, s1
                  divuw        zero, s2, s3
                  divu         s0, t1, t1
                  lbu          s9, 203(s8)
                  srliw        a7, s11, 19
                  add          t1, a4, s0
                  sw           a5, 114(s8)
                  csrrc        s6, 0x340, s5
                  sub          s7, s7, sp
                  mulhu        t5, s1, s11
                  lw           a3, -134(s8) #end riscv_load_store_rand_instr_stream_10
                  la           a3, region_1+1063 #start riscv_hazard_instr_stream_13
                  lbu          s7, -249(a3)
                  sw           a6, 189(a3)
                  lbu          s3, -122(a3)
                  remuw        s7, a6, s7
                  and          s0, a4, t5
                  sb           s3, 156(a3)
                  csrrw        a4, 0x340, s3
                  lb           s0, -88(a3)
                  lbu          a4, -167(a3)
                  lwu          s7, 241(a3)
                  csrrw        t5, 0x340, s3
                  lbu          s7, -164(a3)
                  slliw        s0, s7, 26
                  lb           a6, 195(a3)
                  lbu          t5, -162(a3)
                  sw           a6, -131(a3)
                  lbu          a4, 38(a3)
                  sb           a6, 133(a3)
                  sh           s3, 35(a3)
                  remu         s3, s7, s7
                  addi         s0, a4, 1347
                  sh           s0, 243(a3)
                  lui          s7, 488886
                  ori          s3, s0, -653
                  lhu          s7, -135(a3)
                  lhu          a6, -137(a3)
                  sb           a6, -130(a3)
                  sltiu        s3, a4, -716
                  sw           s7, 113(a3)
                  srli         a4, t5, 16
                  sltu         s7, t5, s3
                  sb           a4, 58(a3) #end riscv_hazard_instr_stream_13
                  la           tp, region_0+1953 #start load_store_instr_stream_1
                  la           a2, region_1+262 #start load_store_instr_stream_0
                  lbu          t6, 1109(a2)
                  lb           t2, -32(tp)
                  lbu          zero, -58(tp)
                  sb           s11, 131(a2)
                  lw           a7, 3(tp)
                  lh           s5, 1446(a2)
                  lw           t2, -33(tp)
                  sh           s6, 302(a2)
                  lbu          a5, -30(tp)
                  lw           a3, 1394(a2)
                  lbu          a5, -62(tp)
                  lbu          ra, 934(a2)
                  sb           t1, 0(tp)
                  sb           a6, 39(a2)
                  lb           t3, -32(tp)
                  lhu          a7, -17(tp) #end load_store_instr_stream_1
                  lh           s7, 0(a2)
                  lh           a0, 206(a2) #end load_store_instr_stream_0
sub_3_23:         jal          t4, 12f
0:                jal          tp, 9f
1:                jal          t1, 25f
2:                jal          tp, 1b
3:                jal          ra, 24f
4:                jal          a2, 15f
5:                jal          ra, 10f
6:                jal          s10, 20f
7:                jal          t4, 4b
8:                jal          t1, 11f
9:                jal          t1, 6b
10:               jal          ra, 18f
11:               jal          ra, 13f
12:               jal          t1, 22f
13:               jal          t6, 21f
14:               jal          s7, 17f
15:               jal          ra, 16f
16:               jal          ra, 23f
17:               jal          t5, 7b
18:               jal          a2, 14b
19:               jal          ra, 0b
20:               jal          tp, 2b
21:               jal          ra, 28f
22:               jal          t1, 5b
23:               jal          ra, 27f
24:               jal          a5, 26f
25:               jal          s4, 3b
26:               jal          ra, 8b
27:               jal          ra, 19b
28:               srlw         a7, s6, a4
                  la           s5, region_0+1722 #start load_store_instr_stream_3
                  la           a4, region_0+1681 #start load_store_instr_stream_1
                  la           t5, region_0+1036 #start load_store_instr_stream_0
                  la           ra, region_0+1975 #start load_store_instr_stream_2
                  lh           a0, 14(t5)
                  la           t4, region_0+228 #start load_store_instr_stream_4
                  lb           a6, -26(ra)
                  lb           t1, -32(a4)
                  lh           t1, 21(ra)
                  sw           t5, -19(ra)
                  lbu          s4, 370(t4)
                  lbu          s6, -51(t5)
                  sb           t1, -169(s5)
                  lbu          s1, 287(t4)
                  lbu          s4, 185(a4)
                  lb           s11, -19(t5)
                  lb           tp, -68(a4)
                  lb           t6, -187(a4)
                  lb           t1, 57(t5)
                  lbu          a6, -214(a4)
                  lb           t0, -26(ra)
                  lhu          s8, 30(s5)
                  lb           t6, 100(a4)
                  sb           t0, 615(t4)
                  lbu          tp, 219(t4)
                  lbu          a7, -55(t5)
                  lb           a2, 130(s5)
                  lbu          a2, 1101(t4)
                  sb           a0, 84(s5)
                  lb           t1, -53(t5)
                  lb           a3, 155(t4)
                  lbu          s9, -9(ra)
                  sb           s3, 144(a4)
                  lb           a3, 417(t4)
                  lh           t6, -37(ra)
                  lbu          a7, 24(t5)
                  lhu          s3, -22(t5)
                  sb           zero, 3(ra)
                  lb           s3, 1557(t4)
                  lb           t3, 141(a4)
                  lb           s0, 1081(t4) #end load_store_instr_stream_4
                  sh           t2, -25(ra)
                  lb           s7, 201(s5) #end load_store_instr_stream_3
                  lb           s1, -28(ra) #end load_store_instr_stream_2
                  sd           s0, -161(a4) #end load_store_instr_stream_1
                  lbu          a2, 51(t5) #end load_store_instr_stream_0
                  la           a7, region_1+1297 #start riscv_load_store_rand_instr_stream_2
                  andi         t4, a6, -459
                  sb           s2, 16(a7)
                  lb           a2, -10(a7)
                  auipc        a0, 1013240
                  lhu          a2, -15(a7)
                  lh           s5, 13(a7)
                  lhu          a4, -1(a7)
                  nop
                  lbu          a4, 11(a7)
                  srl          s6, t1, t6
                  lb           s0, 2(a7)
                  addiw        s6, s1, 811
                  lbu          a6, 8(a7)
                  lw           a4, 3(a7)
                  lbu          tp, 10(a7)
                  lbu          s3, -16(a7)
                  lwu          a6, 15(a7)
                  lhu          ra, 13(a7)
                  sh           t1, 3(a7)
                  xor          t4, s3, a6
                  sb           a5, -4(a7)
                  lbu          a4, 10(a7)
                  subw         s1, gp, a2
                  lb           s4, -3(a7)
                  sb           s8, 13(a7)
                  lb           t6, 9(a7)
                  srliw        t5, ra, 18
                  lh           s4, 3(a7)
                  ld           s8, -9(a7)
                  lh           a2, -15(a7)
                  xor          ra, zero, t4
                  sraw         a6, zero, gp
                  lhu          t4, -3(a7)
                  lbu          a4, -2(a7)
                  lbu          s9, 12(a7)
                  divu         ra, s6, a7
                  nop
                  rem          t0, t0, a1
                  sb           a7, -2(a7) #end riscv_load_store_rand_instr_stream_2
                  la           s6, region_1+535 #start riscv_load_store_hazard_instr_stream_5
                  lb           s4, -13(s6)
                  sb           ra, -13(s6)
                  sb           tp, -2(s6)
                  sb           s2, -2(s6)
                  lb           s3, -2(s6)
                  sb           s2, -2(s6)
                  lbu          a6, -2(s6)
                  sll          t4, a1, a2
                  .4byte 0x00100073 # ebreak
                  lb           s7, -2(s6)
                  lb           a6, -2(s6)
                  sraiw        t4, ra, 1
                  addw         a6, t1, s3
                  lwu          s7, -7(s6)
                  sub          s3, sp, t2
                  sw           a6, 5(s6)
                  sb           a7, 0(s6)
                  lb           a0, 0(s6)
                  lb           s7, 0(s6)
                  srliw        t3, s4, 10
                  lbu          t1, -12(s6)
                  sb           a7, -12(s6)
                  fence
                  sb           s4, -12(s6) #end riscv_load_store_hazard_instr_stream_5
                  la           s4, region_0+644 #start riscv_hazard_instr_stream_14
                  divu         tp, s5, t3
                  lh           s5, 16(s4)
                  lh           tp, 4(s4)
                  lbu          t3, 1(s4)
                  lbu          a5, 9(s4)
                  divw         tp, s5, s9
                  divw         a5, tp, s0
                  subw         s0, t3, s5
                  sb           s5, -7(s4)
                  lh           s5, -14(s4)
                  lb           a5, 8(s4)
                  mulhsu       t3, s5, tp
                  sw           t3, -16(s4)
                  addi         a5, a5, -1848
                  lb           t3, 7(s4)
                  sb           s0, 1(s4)
                  sb           tp, 3(s4)
                  lb           s0, -4(s4)
                  csrrsi       s5, 0x340, 16
                  lb           a5, -11(s4)
                  lb           s9, -7(s4)
                  lbu          s5, -6(s4)
                  lb           a5, -16(s4)
                  ori          tp, s5, 532
                  lbu          tp, -1(s4)
                  or           t3, s0, t3
                  lb           tp, -15(s4)
                  lbu          s5, 11(s4)
                  srlw         t3, s9, s5
                  sb           t3, 11(s4)
                  sllw         s5, a5, tp
                  mulh         s9, a5, s9
                  lb           s9, -13(s4)
                  sb           s9, -4(s4)
                  slliw        s0, tp, 26
                  sllw         t3, t3, s5
                  lb           tp, -5(s4)
                  sb           tp, -6(s4)
                  csrrsi       t3, 0x340, 0
                  srliw        t3, t3, 23
                  lb           s0, -3(s4)
                  sw           t3, 8(s4)
                  sb           s0, 3(s4)
                  lb           s5, -5(s4)
                  lbu          s9, -8(s4)
                  csrrc        s0, 0x340, a5
                  divw         tp, t3, a5
                  lbu          s9, -3(s4) #end riscv_hazard_instr_stream_14
                  addi         a0, zero, 9 #init loop 1 counter
                  rem          t5, gp, a1
                  addi         s3, zero, 7 #init loop 1 limit
                  rem          a5, s5, s10
                  sub          t6, s5, a6
sub_3_74_1_t:     slti         t3, s3, 1310
                  addi         a0, a0, -4 #update loop 1 counter
                  mulhsu       t1, s11, s7
                  addi         tp, zero, -5 #init loop 0 counter
                  addi         s8, zero, 17 #init loop 0 limit
sub_3_74_0_t:     sltiu        t6, a2, 1957
                  slli         t2, s8, 18
                  addi         tp, tp, 2 #update loop 0 counter
                  srliw        a4, s4, 15
                  sltu         zero, a6, t5
                  sllw         s11, ra, sp
                  ori          a5, a5, -395
                  bltu         tp, s8, sub_3_74_0_t #branch for loop 0
                  mulh         s7, t1, a4
                  sraw         t5, s6, s8
                  addiw        gp, a2, 92
                  bgeu         a0, s3, sub_3_74_1_t #branch for loop 1
                  csrrs        a2, 0x340, sp
sub_3_22:         jal          t4, 6f
0:                jal          ra, 1f
1:                jal          a6, 4f
2:                jal          ra, 17f
3:                jal          t1, 7f
4:                jal          ra, 2b
5:                jal          a0, 18f
6:                jal          ra, 16f
7:                jal          ra, 12f
8:                jal          a7, 5b
9:                jal          t1, 13f
10:               jal          ra, 11f
11:               jal          ra, 19f
12:               jal          t1, 8b
13:               jal          ra, 3b
14:               jal          t1, 10b
15:               jal          gp, 0b
16:               jal          t1, 9b
17:               jal          ra, 14b
18:               jal          ra, 15b
19:               addw         t5, s0, a0
                  la           t1, region_1+1025 #start riscv_hazard_instr_stream_4
                  divuw        t6, t4, a0
                  sll          s4, s4, s4
                  mulhsu       t4, a0, a0
                  lh           ra, -667(t1)
                  divw         ra, a0, a0
                  slti         t6, t4, -967
                  lbu          a0, 347(t1)
                  lhu          t6, 465(t1)
                  sb           t4, -92(t1)
                  lhu          ra, 247(t1)
                  mulh         a0, s4, ra
                  remw         t4, ra, s4
                  srl          s1, s4, a0
                  sll          a0, a0, t4
                  lb           a0, -614(t1)
                  ori          ra, ra, -387
                  lb           t4, -272(t1)
                  lbu          s1, 362(t1)
                  sh           a0, -679(t1)
                  sb           s4, -854(t1)
                  sltiu        s4, s1, 1791
                  sraw         s1, a0, t6
                  div          t6, t4, ra
                  lhu          s4, 281(t1)
                  sltiu        ra, s1, 1149
                  sh           s4, 849(t1)
                  srlw         s1, ra, s1
                  sltiu        s4, s4, 1013
                  slt          t4, ra, a0
                  slliw        a0, s1, 4
                  lhu          s1, -371(t1)
                  srliw        a0, t4, 7
                  srai         a0, t6, 32
                  lbu          s4, -492(t1)
                  slliw        s1, a0, 10
                  remuw        s4, s4, t4
                  srlw         t6, s1, ra
                  sltiu        a0, s4, -1227
                  remw         s1, ra, t4
                  sw           t6, 147(t1)
                  fence
                  mul          a0, s4, t6
                  lb           ra, -495(t1)
                  sltu         t4, a0, t4
                  lhu          t4, 971(t1)
                  csrrw        t6, 0x340, t4
                  lb           t4, 952(t1)
                  lb           t4, 973(t1) #end riscv_hazard_instr_stream_4
                  la           t6, region_0+1942 #start load_store_instr_stream_1
                  la           t0, region_1+272 #start load_store_instr_stream_0
                  lbu          s9, -15(t6)
                  lb           s8, 14(t0)
                  lbu          s6, 9(t0)
                  sh           s10, -54(t6)
                  lbu          s6, 1(t0)
                  lw           s9, 16(t0)
                  sh           t1, -12(t0)
                  sd           t5, -30(t6)
                  lb           s3, 57(t6)
                  sb           a3, 16(t0)
                  lbu          a7, -60(t6)
                  sb           t4, 55(t6)
                  sb           t6, 14(t0)
                  lbu          s1, -41(t6)
                  lb           a6, -13(t0)
                  sh           s9, 44(t6)
                  sw           a3, 12(t0)
                  sb           s10, 51(t6)
                  lh           t1, 8(t6) #end load_store_instr_stream_1
                  lh           a6, -12(t0) #end load_store_instr_stream_0
                  la           t4, region_1+790 #start load_store_instr_stream_1
                  la           s0, region_1+1605 #start load_store_instr_stream_0
                  lb           tp, -1518(s0)
                  lhu          s4, 268(t4)
                  sb           t3, -237(t4)
                  sb           s2, 194(s0)
                  ld           s8, 1034(t4)
                  sh           s10, -347(s0)
                  sb           a1, -439(t4)
                  lbu          s5, 24(s0)
                  sb           s5, -159(t4) #end load_store_instr_stream_1
                  sb           a0, -784(s0)
                  sw           s11, -1105(s0)
                  sd           s1, -1453(s0) #end load_store_instr_stream_0
                  la           a5, region_1+1168 #start riscv_hazard_instr_stream_11
                  lh           s3, -2(a5)
                  and          s5, ra, t4
                  lbu          s3, -6(a5)
                  slti         s1, s3, -95
                  mulhsu       ra, t4, s3
                  sraw         s1, s5, s3
                  auipc        s5, 959480
                  xori         ra, ra, 917
                  lw           gp, 4(a5)
                  lh           t4, -4(a5)
                  mulhsu       t4, t4, s1
                  lb           t4, 5(a5)
                  lw           s5, -4(a5)
                  sllw         s3, s1, t4
                  ori          t4, s1, 1965
                  remu         s1, s1, s1
                  lbu          gp, 14(a5)
                  lw           t4, -8(a5)
                  srli         s1, ra, 55
                  lbu          ra, -13(a5)
                  remu         s1, t4, ra
                  mulhsu       ra, s5, s1
                  sb           s1, -9(a5)
                  and          ra, s1, t4
                  lhu          s5, -2(a5)
                  lb           s1, -15(a5)
                  lh           gp, 14(a5)
                  xori         s5, gp, 901
                  lw           s1, 8(a5)
                  lbu          s5, 1(a5)
                  lbu          s1, -13(a5)
                  subw         t4, t4, gp
                  csrrc        gp, 0x340, s1
                  srliw        t4, ra, 20
                  div          gp, t4, s1
                  sb           ra, 9(a5)
                  div          gp, s5, s3
                  lb           s1, 1(a5)
                  lbu          ra, -10(a5)
                  sb           s5, 5(a5)
                  lh           s3, 6(a5) #end riscv_hazard_instr_stream_11
                  la           gp, region_1+1102 #start load_store_instr_stream_0
                  la           t1, region_0+1706 #start load_store_instr_stream_1
                  sw           a5, 46(gp)
                  lb           s6, -23(gp)
                  lb           t0, 16(t1)
                  lbu          s8, 15(t1)
                  lbu          s4, 6(gp)
                  lb           s10, 19(gp)
                  lhu          t3, 46(gp)
                  sb           t0, 2(t1)
                  sb           s8, -29(gp)
                  lbu          s3, -32(gp)
                  lb           s6, 5(t1)
                  lh           s10, -32(gp)
                  lb           s0, 11(t1)
                  lb           t3, 4(t1) #end load_store_instr_stream_1
                  sb           s8, 45(gp) #end load_store_instr_stream_0
                  addi         a3, zero, 7 #init loop 0 counter
                  addw         gp, s0, sp
                  slt          t5, a3, a4
                  subw         t1, s2, s9
                  addiw        zero, s4, 1052
                  slt          t5, s10, gp
                  csrrsi       s5, 0x340, 2
                  addi         a7, zero, 15 #init loop 0 limit
                  addi         gp, s7, 129
                  srai         s1, s7, 54
                  srliw        s11, s4, 23
                  addiw        s5, t5, -350
                  sltiu        s4, a5, 1423
                  addiw        s1, zero, -1218
                  srai         s6, zero, 26
sub_3_75_0_t:     subw         a5, s11, ra
                  slli         a4, t3, 35
                  xori         s7, s8, 638
                  mulh         s9, s2, a7
                  fence
                  divw         ra, s2, s4
                  addi         a3, a3, 7 #update loop 0 counter
                  ori          s4, s0, 2037
                  srl          t4, t1, ra
                  srli         t3, t2, 23
                  blt          a3, a7, sub_3_75_0_t #branch for loop 0
                  and          t2, s3, a1
                  addiw        s10, ra, -225
                  remu         a6, a3, a4
                  mulhu        s7, a1, s3
                  or           a0, a5, a2
                  slt          s1, s8, s10
                  srlw         s0, sp, gp
                  slt          a2, gp, t3
                  remw         a6, s1, s9
                  remw         tp, s6, t0
                  add          zero, a6, t4
                  addw         t6, s2, t2
                  srlw         t1, t2, ra
                  bne          sp, s0, 31f
                  remw         s0, s4, s10
                  mulhsu       t4, s1, a5
                  ori          t2, s1, -119
                  sra          a2, zero, s10
                  srliw        s6, s9, 21
                  la           tp, region_1+592 #start load_store_instr_stream_1
                  la           t4, region_0+295 #start load_store_instr_stream_0
                  sb           s4, 977(tp)
                  lb           s0, 15(t4)
                  lb           a6, 8(t4)
                  lb           s1, 16(t4)
                  lbu          s5, -14(t4)
                  lb           s8, -305(tp)
                  lbu          a5, -173(tp)
                  sh           zero, -11(t4)
                  lb           a2, 11(t4)
                  lb           s11, 4(t4)
                  lb           s8, 118(tp)
                  lw           s8, 9(t4)
                  sb           ra, 467(tp) #end load_store_instr_stream_1
                  lb           t6, 2(t4) #end load_store_instr_stream_0
                  slliw        a0, s7, 4
                  mulw         ra, s8, s2
                  divuw        s3, s1, s2
                  fence.i
                  blt          s8, s7, 23f
23:               xori         a5, a6, 1808
                  andi         a2, t1, 1520
                  lui          s10, 880831
                  remuw        s0, a7, s9
                  andi         zero, s10, 1675
                  or           s11, ra, s6
                  sub          s4, gp, gp
                  sub          a4, t5, a5
31:               slli         t3, t0, 14
                  and          a4, s11, s3
                  mulhsu       t2, t3, gp
                  div          s10, s0, a7
                  csrrc        s8, 0x340, t3
                  div          tp, gp, s3
                  div          a4, s8, t6
                  sraiw        a0, a6, 15
                  sub          s4, zero, t3
                  slt          t3, t0, s3
                  .4byte 0x00100073 # ebreak
                  subw         s11, sp, s9
                  remuw        s1, a7, ra
                  mulhsu       a2, t3, s9
                  csrrwi       s9, 0x340, 25
                  sra          s9, s10, s5
                  slliw        t3, s6, 10
                  subw         t1, s10, a7
                  srliw        ra, a2, 15
                  slti         s1, zero, 824
                  bltu         s3, ra, 71f
                  .4byte 0x00100073 # ebreak
                  csrrci       zero, 0x340, 17
                  mulhu        t2, s1, sp
                  lui          a4, 1045947
                  add          a4, a4, a7
                  mul          s4, s2, a0
                  srai         gp, t6, 44
                  slti         s10, t4, 538
                  sllw         t1, t0, s1
                  fence
                  slliw        ra, t5, 2
                  sltu         t4, s3, s7
                  remuw        a0, s9, s4
                  bgeu         a0, s8, 73f
                  srli         t1, zero, 35
                  slti         t3, a1, 1082
                  divuw        t5, sp, t6
                  and          s4, s9, zero
                  sraiw        s11, a4, 17
71:               bne          gp, t5, 82f
                  bge          a4, zero, 91f
73:               beq          zero, t3, 74f
74:               remuw        t5, s3, t4
                  csrrc        a7, 0x340, sp
                  .4byte 0x00100073 # ebreak
                  xori         a6, t0, 92
                  csrrsi       s1, 0x340, 0
                  mulhu        t0, a3, t0
                  sltiu        s4, s7, -499
                  lui          s6, 851404
82:               csrrc        tp, 0x340, s7
                  rem          t1, t6, t4
                  mulw         s1, s11, a5
                  nop
                  mulhsu       ra, s4, ra
                  divu         s4, s0, a5
                  sraw         s3, tp, gp
                  sltu         a0, t5, a4
                  remuw        zero, a1, s9
91:               divuw        s0, s6, a3
                  slti         a5, a4, 945
                  srl          s6, t5, s8
                  and          s3, t0, t2
                  div          s6, t6, t4
                  xori         t0, t6, -492
                  mulhu        a2, s4, s6
                  remw         a3, a7, s6
                  ori          a5, a5, 353
                  srl          t0, s9, a1
                  mulhu        a5, s11, t6
                  lui          zero, 260128
                  srl          t2, tp, s10
                  sraiw        a3, a1, 24
                  mulw         a4, s8, a0
                  lui          s5, 441846
                  addiw        zero, s3, -1970
                  csrrci       s9, 0x340, 23
                  or           s1, zero, a3
                  bltu         s7, s6, 121f
                  ori          s6, a6, -1220
                  srliw        s8, s5, 15
                  addi         s0, s11, -298
                  bgeu         s4, a4, 125f
                  sltu         a4, s7, s5
                  fence.i
                  csrrs        t4, 0x340, a6
                  auipc        zero, 454291
                  mulw         s0, tp, gp
                  csrrc        a0, 0x340, zero
121:              subw         a3, s4, a6
                  mulw         s4, s4, s3
                  ori          s0, a0, -600
                  sraw         s5, gp, t2
125:              csrrc        a4, 0x340, zero
                  mulw         zero, s6, tp
                  srl          a5, s6, t2
                  ori          tp, s5, -748
                  bge          t6, ra, 149f
                  csrrc        s7, 0x340, zero
                  csrrci       t4, 0x340, 13
                  bltu         s5, s9, 137f
                  remuw        s11, zero, t2
                  mulh         s5, a1, zero
                  andi         s8, a5, -1514
                  fence.i
137:              lui          t5, 778117
                  slti         s5, a3, -1301
                  slli         s9, s8, 59
                  bgeu         t6, s3, 146f
                  sll          s9, s10, t6
                  xori         t5, a6, 77
                  csrrwi       t2, 0x340, 10
                  div          gp, a4, s8
                  bgeu         s5, ra, 149f
146:              fence.i
                  addw         s3, a0, s11
                  add          t1, ra, s11
149:              sllw         a6, t2, t1
                  mulhu        t6, s0, t4
                  nop
                  .4byte 0x00100073 # ebreak
                  slliw        a3, t4, 24
                  divu         t6, t6, t4
                  addi         s3, t4, 213
                  csrrwi       t0, 0x340, 7
                  csrrci       s8, 0x340, 15
                  mulhu        a4, gp, t0
                  blt          tp, t6, 165f
                  bgeu         t1, a6, 164f
                  mul          s6, t0, t4
                  bltu         s1, s1, 173f
                  and          a5, a4, s6
164:              remw         ra, t2, s7
165:              add          t4, s3, a4
                  bge          s6, zero, 182f
                  and          gp, ra, s9
                  .4byte 0x00100073 # ebreak
                  csrrsi       s5, 0x340, 27
                  mulw         s7, t1, s9
                  csrrc        t4, 0x340, zero
                  xor          ra, s0, s10
                  la           t5, region_1+320 #start riscv_hazard_instr_stream_2
                  lbu          t1, 77(t5)
                  csrrsi       s8, 0x340, 0
                  lb           s8, -55(t5)
                  sb           s8, -191(t5)
                  remuw        s8, t1, s8
                  lb           ra, -183(t5)
                  lb           gp, -156(t5)
                  sll          gp, a4, s8
                  slti         t1, s9, 711
                  remu         ra, ra, s8
                  sltiu        s9, a4, 288
                  sw           s8, 220(t5)
                  sh           t1, -102(t5)
                  divw         s9, s9, s8
                  csrrsi       ra, 0x340, 7
                  slli         s8, a4, 20
                  subw         a4, t1, a4
                  sb           gp, -217(t5)
                  sw           s8, 56(t5)
                  csrrsi       gp, 0x340, 0
                  slliw        ra, s8, 3
                  rem          a4, s9, gp
                  remu         s8, gp, s9
                  sb           t1, 28(t5)
                  sraw         a4, t1, s9
                  sb           a4, 111(t5)
                  sra          s8, ra, t1
                  divuw        s8, a4, s9
                  ori          s8, s8, -66
                  rem          s9, ra, ra
                  lbu          gp, 175(t5)
                  divw         a4, t1, s9
                  sh           s9, -68(t5)
                  lhu          s9, -150(t5) #end riscv_hazard_instr_stream_2
173:              bge          t5, gp, 178f
                  srliw        s6, s11, 2
                  sltu         s4, zero, gp
                  andi         t0, t2, -1208
                  srli         a3, ra, 62
178:              bne          s1, t0, 193f
                  and          s8, a3, s6
                  bge          t6, s8, 183f
                  slti         s3, a0, -1020
182:              addiw        t6, a7, 383
183:              fence.i
                  bge          s1, a0, 197f
                  csrrs        zero, 0x340, zero
                  or           s4, t4, s5
                  andi         a5, s11, 1809
                  csrrsi       s4, 0x340, 15
                  csrrs        ra, 0x340, zero
                  srai         s8, s7, 18
                  ori          s11, t0, -1471
                  slli         s1, gp, 31
193:              mulh         s6, t4, zero
                  remw         s9, s7, s10
                  csrrw        s5, 0x340, s6
                  mulh         s6, t4, a7
197:              sraiw        t2, t2, 31
                  bne          a5, sp, 204f
                  lui          a0, 1036812
                  .4byte 0x00100073 # ebreak
                  div          a7, s9, a1
                  mul          s0, zero, a4
                  blt          s5, s7, 220f
204:              srli         s4, s1, 2
                  srli         a3, tp, 45
                  subw         s5, t2, s8
                  xori         t0, tp, 913
                  slliw        a2, s8, 2
                  rem          s11, a4, s3
                  sub          s1, a5, s6
                  sltiu        a7, zero, -439
                  sraw         tp, a6, tp
                  mul          s6, s6, s7
                  sub          s11, zero, a3
                  csrrci       t4, 0x340, 0
                  csrrw        t6, 0x340, t6
                  nop
                  sra          t1, s7, s11
                  csrrs        s1, 0x340, zero
220:              nop
                  ori          a0, s9, 107
                  csrrc        t2, 0x340, s11
                  sllw         s11, s9, s6
                  srl          tp, a5, s7
                  bne          gp, sp, 244f
                  sraiw        zero, s7, 9
                  csrrw        a0, 0x340, s8
                  bgeu         s11, s8, 240f
                  rem          t1, s4, s4
                  slt          s5, zero, s6
                  xori         s11, a5, -1375
                  addi         gp, tp, -1275
                  sll          s6, ra, s10
                  divw         a2, tp, tp
                  addi         a6, a2, -1146
                  mulhsu       s4, s11, a7
                  sra          a6, s2, s5
                  or           s9, s7, s2
                  srlw         s11, t4, s7
240:              add          s10, t0, s2
                  mul          t6, t6, s4
                  div          t6, s5, s7
                  sltiu        a2, s8, 1389
244:              div          t0, s3, s8
                  fence.i
                  slliw        t3, s6, 12
                  bge          t5, gp, 257f
                  addiw        zero, s9, -737
                  slt          a6, s0, t0
                  mulhu        s5, t1, a4
                  remw         s6, t0, s4
                  bge          a7, s8, 259f
                  xori         s10, gp, -1626
                  sllw         s5, t3, zero
                  mul          a5, a3, s10
                  csrrc        t2, 0x340, zero
                  la           ra, region_1+846 #start load_store_instr_stream_1
                  la           a5, region_1+481 #start load_store_instr_stream_2
                  la           t5, region_1+1349 #start load_store_instr_stream_0
                  lhu          s3, -62(ra)
                  sb           s11, -4(a5)
                  lb           s9, 150(t5)
                  lb           t6, -16(a5)
                  lb           t6, -23(ra)
                  lb           s3, 12(a5)
                  lbu          s0, -168(t5)
                  lbu          tp, 40(a5)
                  lbu          a2, 52(t5)
                  sw           t2, 43(t5)
                  lb           t4, 46(ra)
                  lbu          s8, 78(t5)
                  lb           a0, -17(ra)
                  lb           gp, -14(a5)
                  sb           a1, -150(t5)
                  sb           t4, 41(ra)
                  lb           s5, 8(a5)
                  lb           a3, -48(a5) #end load_store_instr_stream_2
                  lbu          t6, -130(t5)
                  sb           t5, 12(ra) #end load_store_instr_stream_1
                  lb           a7, -210(t5)
                  lbu          t3, 212(t5) #end load_store_instr_stream_0
257:              beq          s7, s1, 260f
                  csrrsi       s8, 0x340, 2
259:              srliw        s6, ra, 10
260:              slt          s9, s8, s10
                  blt          s6, s8, 276f
                  bltu         a5, a5, 268f
                  csrrw        a4, 0x340, t6
                  slli         s11, s9, 59
                  xori         s6, s1, 1523
                  blt          s4, t5, 281f
                  rem          s8, s3, s5
268:              divuw        s4, t6, t1
                  fence
                  addw         a0, t4, sp
                  nop
                  slliw        s10, tp, 25
                  xori         a3, t1, 109
                  add          s4, zero, s3
                  srli         t4, s9, 19
276:              or           tp, s3, t3
                  add          a4, t3, s5
                  srliw        t1, t6, 2
                  sraiw        s6, s6, 11
                  mulw         tp, t2, a6
281:              xori         s0, tp, 126
                  blt          zero, tp, 289f
                  sltiu        t3, gp, -1859
                  csrrwi       a0, 0x340, 25
                  remu         a7, t1, s6
                  mul          zero, s9, sp
                  slt          tp, gp, s6
                  sra          a7, s8, s7
289:              bge          s2, t2, 292f
                  slt          a7, s6, a7
                  xor          s4, s10, a4
292:              srai         a4, a3, 50
                  srlw         t4, a5, a6
                  beq          a1, a7, 297f
                  and          s1, a2, s11
                  slt          zero, a1, t3
297:              sraiw        t2, s4, 29
                  srai         s5, s5, 5
                  sllw         a7, tp, s5
                  bgeu         a6, s10, 319f
                  remw         zero, a5, s5
                  bgeu         a2, a5, 321f
                  srlw         a3, a7, a3
                  xori         a4, tp, 1928
                  bge          s10, s7, 311f
                  auipc        gp, 1047385
                  remw         t1, sp, t5
                  blt          a7, zero, 309f
309:              csrrc        a3, 0x340, zero
                  csrrc        s7, 0x340, a6
311:              add          a6, ra, zero
                  csrrsi       a4, 0x340, 6
                  auipc        zero, 710906
                  xori         s8, s10, -27
                  fence
                  slti         t1, t0, 217
                  sltu         s7, a6, t5
                  mulhu        a2, s1, s5
319:              csrrs        gp, 0x340, t6
                  addw         t1, a6, a6
321:              sltu         a2, t0, a7
                  and          t5, s1, s11
                  subw         t2, tp, t6
                  bltu         ra, s3, 341f
                  srlw         a5, t4, s0
                  sll          s4, s8, a2
                  mul          t2, a2, s8
                  sra          a6, t5, s3
                  mulhu        s11, a7, a7
                  sllw         s5, a1, t6
                  bgeu         t0, a0, 347f
                  fence
                  csrrc        a5, 0x340, sp
                  rem          s9, s3, t5
                  addw         t0, s11, gp
                  auipc        a0, 917499
                  mulh         s7, t5, ra
                  fence.i
                  nop
                  div          zero, t5, a5
341:              sllw         a4, s4, zero
                  addi         tp, t3, -1032
                  fence
                  bltu         s8, a1, 356f
                  slliw        t3, tp, 20
                  srli         a2, zero, 57
347:              andi         t6, a4, 443
                  srli         s9, s9, 42
                  csrrc        s8, 0x340, a7
                  la           a7, region_1+260 #start load_store_instr_stream_1
                  lh           a3, 618(a7)
                  lb           s4, 1403(a7)
                  la           gp, region_0+1092 #start load_store_instr_stream_0
                  lw           t2, 120(a7)
                  sb           a1, -214(gp)
                  lhu          t5, 258(a7)
                  lb           t6, 483(gp)
                  lh           ra, -1002(gp)
                  lbu          t4, 953(a7) #end load_store_instr_stream_1
                  sh           t6, 22(gp)
                  lbu          t4, 777(gp)
                  lhu          s7, -254(gp)
                  lb           t1, -1045(gp) #end load_store_instr_stream_0
                  slt          s3, a7, s9
                  sltiu        s1, a5, -234
                  bne          a3, t1, 357f
                  mulh         t3, s2, a0
                  remuw        t4, t2, a5
                  csrrw        t2, 0x340, s0
356:              csrrc        s8, 0x340, a0
357:              ori          a4, a0, -674
                  remu         gp, gp, t6
                  sllw         s4, s9, t6
                  csrrw        s0, 0x340, a6
                  lui          t0, 645903
                  beq          s4, zero, 367f
                  mulhu        s7, a2, a5
                  sltiu        a6, s0, 720
                  csrrc        t6, 0x340, ra
                  srlw         t0, s7, t0
367:              sltu         a2, t2, s8
                  slli         a0, ra, 24
                  add          ra, t3, a5
                  or           s10, a0, t0
                  xor          t3, a4, s9
                  nop
                  csrrsi       tp, 0x340, 0
                  remw         s11, s5, sp
                  fence
                  mulhu        a6, t4, t4
                  csrrci       s11, 0x340, 0
                  mulhu        a4, s4, a2
                  bltu         t1, a7, 387f
                  mulh         a0, t6, s3
                  addw         s10, s5, s6
                  bge          s1, t3, 393f
                  slti         t3, a7, 184
                  andi         tp, tp, -1005
                  fence
                  mulw         s4, t5, gp
387:              fence
                  fence
                  div          a7, sp, s9
                  srli         s6, s7, 27
                  srl          t0, s3, s7
                  or           s4, s8, a7
393:              csrrc        a5, 0x340, zero
                  remuw        a5, t6, s5
                  bltu         a4, s8, 414f
                  nop
                  srli         a0, s5, 44
                  and          s6, gp, s5
                  slti         t2, t2, -135
                  csrrc        t6, 0x340, a3
                  blt          s8, s6, 407f
                  xor          s9, a4, a7
                  .4byte 0x00100073 # ebreak
                  csrrwi       ra, 0x340, 31
                  add          gp, s3, a3
                  srlw         a7, a1, a6
407:              beq          a7, a0, 417f
                  .4byte 0x00100073 # ebreak
                  srliw        ra, t4, 13
                  ori          a6, a4, -859
                  sra          t0, t6, gp
                  subw         ra, ra, a3
                  slt          gp, s0, gp
414:              slti         t3, s7, 1045
                  csrrwi       t6, 0x340, 28
                  xor          s11, t4, s2
417:              beq          s8, a1, 428f
                  sllw         a2, s11, tp
                  ori          t3, s7, 1193
                  csrrs        s11, 0x340, t5
                  mulhu        gp, s7, zero
                  csrrsi       s0, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  csrrwi       t0, 0x340, 24
                  remw         t1, a3, s7
                  div          s6, s4, s3
                  auipc        a0, 914799
428:              rem          a6, s9, t2
                  nop
                  srli         tp, a3, 55
                  remu         tp, t1, s2
                  or           s1, a4, t2
                  srli         tp, s3, 62
                  sll          t0, s3, s2
                  .4byte 0x00100073 # ebreak
                  mulh         s6, s4, ra
                  fence
                  or           s0, t4, a7
                  sub          s3, s9, s9
                  bgeu         ra, s3, 444f
                  addiw        a6, t0, 1175
                  csrrwi       a7, 0x340, 29
                  sllw         t4, a2, t3
444:              bne          s7, s3, 464f
                  addiw        s7, t6, 1638
                  bltu         t1, t5, 452f
                  csrrsi       s11, 0x340, 24
                  and          s6, ra, t5
                  slt          s4, s0, t1
                  add          a4, s10, t2
                  bgeu         s3, t0, 457f
                  la           tp, region_1+858 #start riscv_load_store_hazard_instr_stream_12
                  lbu          t1, -9(tp)
                  lb           a3, -9(tp)
                  sraw         a2, s9, s10
                  lb           s11, 37(tp)
                  lbu          t3, 29(tp)
                  sb           a6, -29(tp)
                  lb           s8, 29(tp)
                  addw         t0, a7, ra
                  lbu          t4, 29(tp)
                  sllw         s3, ra, s11
                  sltu         s4, ra, t3
                  sb           tp, -26(tp)
                  lbu          s10, -27(tp)
                  remuw        s10, s0, a4
                  lb           s10, -7(tp) #end riscv_load_store_hazard_instr_stream_12
452:              srlw         t1, tp, zero
                  or           a7, ra, a4
                  mulhsu       ra, t5, a0
                  srl          t1, s10, s0
                  sraiw        a0, t1, 7
457:              xor          a3, t5, s11
                  subw         s11, tp, s0
                  divuw        s1, s5, gp
                  sraiw        s0, s3, 28
                  .4byte 0x00100073 # ebreak
                  sll          zero, zero, t4
                  and          s7, a3, s2
464:              blt          s7, s0, 475f
                  srai         t3, t6, 23
                  csrrsi       s3, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  sraw         a7, t4, s0
                  fence
                  srai         gp, s1, 53
                  bgeu         s9, a7, 484f
                  andi         t5, s9, -339
                  csrrsi       s7, 0x340, 9
                  mul          a0, t2, s4
                  la           s9, region_1+955 #start riscv_load_store_rand_instr_stream_6
                  srliw        s1, t1, 8
                  lh           tp, 9(s9)
                  add          zero, s7, s3
                  fence
                  lhu          t3, -5(s9)
                  lbu          a4, -1(s9)
                  lbu          a7, 10(s9)
                  sb           s0, 4(s9)
                  lbu          t1, -5(s9)
                  lb           t0, -11(s9)
                  sub          s10, zero, a4
                  slliw        t1, t3, 15
                  lhu          gp, 3(s9)
                  sb           s1, 10(s9)
                  lbu          t4, -11(s9)
                  lbu          s11, 13(s9)
                  srai         s6, s10, 13
                  sb           sp, -6(s9)
                  mulhsu       t1, tp, s4
                  sb           gp, 15(s9)
                  lbu          a4, 12(s9)
                  fence
                  sllw         t3, s11, t6
                  sb           s2, -15(s9)
                  lb           s1, -5(s9)
                  lb           s7, 12(s9)
                  sub          a0, t3, t4
                  lbu          a5, -13(s9)
                  fence.i
                  lbu          t3, -10(s9)
                  sraiw        t4, t2, 8
                  remw         s1, s10, s10
                  div          zero, t2, s0
                  lbu          s4, 2(s9)
                  fence
                  lbu          t6, -14(s9)
                  sb           s7, 10(s9)
                  sb           zero, 14(s9)
                  lhu          t4, 11(s9) #end riscv_load_store_rand_instr_stream_6
475:              beq          a5, s10, 490f
                  csrrs        t2, 0x340, zero
                  csrrci       t3, 0x340, 0
                  srai         s3, s5, 51
                  csrrwi       a4, 0x340, 11
                  sra          a3, s11, t2
                  sub          zero, t1, a7
                  slli         s5, a3, 47
                  slli         a4, s5, 30
484:              sltiu        s1, a3, 720
                  bgeu         s6, s6, 486f
486:              auipc        zero, 783164
                  nop
                  andi         a4, a1, 1991
                  rem          t4, s6, a7
490:              addiw        s1, t6, -621
                  and          ra, zero, s4
                  csrrsi       s4, 0x340, 0
                  sllw         tp, s9, s9
                  slliw        s9, s0, 25
                  bgeu         a0, s11, 515f
                  bge          gp, t5, 507f
                  mulhsu       s10, a0, s5
                  divuw        t5, a1, tp
                  sltiu        s4, a7, -838
                  csrrs        a4, 0x340, zero
                  divw         a7, s7, a4
                  nop
                  xor          a4, s5, a4
                  or           gp, t6, a0
                  bne          a2, s4, 509f
                  bltu         s9, a2, 525f
507:              nop
                  divw         s10, a6, s9
509:              csrrsi       a0, 0x340, 25
                  srliw        a2, t2, 28
                  csrrs        s7, 0x340, zero
                  sraiw        a2, s9, 25
                  csrrwi       gp, 0x340, 29
                  csrrci       tp, 0x340, 0
515:              slliw        a0, s2, 3
                  mul          s8, s9, a3
                  fence
                  bge          tp, gp, 529f
                  xor          t0, s8, a1
                  fence.i
                  addw         ra, s5, s8
                  sltiu        s3, s10, 1688
                  ori          a3, gp, 229
                  srliw        t6, s1, 9
525:              srli         s4, s2, 26
                  addiw        t1, t4, -2008
                  addw         a2, t6, t0
                  csrrwi       tp, 0x340, 28
529:              xori         t6, s3, 224
                  slti         s5, ra, -1672
                  remw         a7, s4, s6
                  slt          t6, a1, a3
                  sraiw        s10, t4, 5
                  ori          a2, t3, 1242
                  addw         s1, s10, a0
                  slti         t4, s6, -1715
                  sltu         ra, s4, s3
                  sraiw        s7, t1, 30
                  bltu         t0, a5, 540f
540:              divw         t3, zero, ra
                  sltiu        t2, gp, -1784
                  sltu         ra, s2, zero
                  beq          s7, s0, 559f
                  sltu         a7, a2, s8
                  addi         t5, a1, 1995
                  divu         tp, t1, a0
                  divw         zero, sp, a5
                  sub          s8, t5, ra
                  srl          t2, sp, s2
                  mulhsu       tp, t0, a1
                  rem          s9, t6, a5
                  auipc        t2, 261458
                  mulw         s1, t0, s4
                  mulhsu       s0, a2, s1
                  csrrs        tp, 0x340, zero
                  csrrci       t0, 0x340, 0
                  or           s7, s4, a3
                  csrrsi       s6, 0x340, 7
559:              subw         a4, t1, sp
                  .4byte 0x00100073 # ebreak
                  sllw         t2, a5, a6
                  addi         t3, t4, -41
                  mulh         zero, a5, t2
                  div          ra, s0, t2
                  mulhsu       tp, s6, t4
                  sraw         gp, tp, tp
                  divw         s10, tp, gp
                  srliw        s11, sp, 0
                  beq          a6, t4, 588f
                  sll          t2, s5, s9
                  beq          sp, s7, 591f
                  divw         s5, ra, t5
                  and          tp, a2, a1
                  srai         a7, s10, 47
                  sra          a5, t3, t3
                  mulhu        s5, s8, zero
                  sub          s4, a1, s7
                  xori         a2, sp, -1383
                  bge          t4, s0, 598f
                  csrrci       gp, 0x340, 23
                  div          t1, a0, s10
                  and          ra, s10, a6
                  sub          ra, a5, a6
                  csrrc        s5, 0x340, t3
                  addw         a7, s3, a3
                  xori         t6, t6, 579
                  csrrc        ra, 0x340, a4
588:              divw         s5, a1, sp
                  mulhsu       s5, s11, s2
                  remu         a7, t1, s1
591:              csrrsi       s3, 0x340, 0
                  rem          tp, a3, s6
                  mulw         gp, s1, s5
                  sltiu        t4, a4, -567
                  mulh         s5, gp, t5
                  addi         a0, t4, 497
                  srl          s10, t5, t4
598:              csrrwi       s11, 0x340, 12
                  csrrsi       t2, 0x340, 27
                  slt          s11, t2, t1
                  slliw        s10, a2, 20
                  divuw        s11, a0, t1
                  srlw         t2, s4, s4
                  csrrci       t5, 0x340, 0
                  divuw        s5, s9, a5
                  ori          s4, s4, -475
                  csrrci       s9, 0x340, 7
                  srli         a3, s7, 18
                  addiw        s5, zero, -1531
                  bge          a1, s4, 627f
                  csrrs        gp, 0x340, s4
                  bltu         s1, t4, 615f
                  sltu         a6, s10, t3
                  and          t5, a0, sp
615:              mulw         t2, zero, zero
                  addi         s9, s2, -449
                  addiw        a7, a4, -1510
                  divw         s5, s3, t1
                  .4byte 0x00100073 # ebreak
                  divw         s10, a0, gp
                  or           s3, s8, a7
                  divuw        a6, t0, s3
                  addw         s4, t6, s0
                  fence.i
                  addiw        a3, a5, 1099
                  addw         t4, t2, sp
627:              rem          a6, t3, t2
                  bne          ra, t6, 631f
                  sraw         a5, a2, t4
                  srl          a4, t4, t3
631:              ori          a7, t4, 1399
                  sll          s7, a4, s10
                  or           s10, s11, s5
                  addw         a2, a3, t4
                  csrrsi       t4, 0x340, 23
                  mulhu        s7, tp, a0
                  mulh         a5, s7, zero
                  csrrsi       s4, 0x340, 1
                  mulhsu       s3, s1, a2
                  csrrc        a4, 0x340, s2
                  beq          t4, a6, 652f
                  mulhsu       s0, s8, s9
                  fence
                  beq          s2, a5, 657f
                  bne          s10, a5, 653f
                  srai         s5, a7, 31
                  remuw        a7, s1, tp
                  csrrw        ra, 0x340, s9
                  mulhu        zero, t5, a1
                  bne          s8, s8, 656f
                  sltiu        a6, a2, -980
652:              fence
653:              or           t1, s2, s10
                  add          t2, t4, tp
                  ori          t0, a2, -97
656:              addi         s1, s3, -1997
657:              remu         a3, s0, a5
                  slli         t5, s9, 39
                  fence.i
                  divw         s9, t6, ra
                  srliw        t0, s2, 15
                  rem          t0, sp, a7
                  fence.i
                  slli         a5, ra, 20
                  sltu         s1, t2, s10
                  srlw         a2, zero, t2
                  div          s1, gp, gp
                  div          a7, t1, a4
                  csrrw        a3, 0x340, s2
                  bne          t3, a2, 676f
                  fence.i
                  sll          t1, zero, a6
                  sra          a7, s5, a5
                  auipc        s5, 963047
                  srlw         s1, tp, t3
676:              or           s0, t5, s0
                  .4byte 0x00100073 # ebreak
                  ori          t0, s0, 1951
                  blt          s1, a4, 686f
                  sraw         a2, s1, a3
                  xor          gp, s1, ra
                  or           s7, s7, a0
                  csrrc        a4, 0x340, tp
                  andi         s5, s2, -13
                  srli         s7, a1, 21
686:              bltu         s10, t3, 697f
                  remuw        s8, s8, a3
                  srai         t2, a2, 6
                  sra          zero, s7, s5
                  srl          a2, t1, a0
                  csrrs        s4, 0x340, t6
                  xor          t6, s5, s0
                  srl          gp, s0, t4
                  bltu         t3, t0, 705f
                  sltu         a2, a0, s4
                  xori         a4, t6, 1606
697:              bge          a2, s0, 707f
                  lui          t3, 490712
                  nop
                  sraw         a2, s7, a5
                  andi         a7, s9, -1670
                  bge          s6, t2, 722f
                  and          ra, a1, s1
                  sltu         s11, a5, t1
705:              blt          gp, a3, 709f
                  remw         s1, a6, t1
707:              slti         a5, a1, 338
                  lui          a7, 719389
709:              bge          s6, t3, 714f
                  srliw        a4, t0, 27
                  addi         t0, gp, -1735
                  rem          s11, a0, a7
                  csrrsi       s6, 0x340, 0
714:              csrrci       t1, 0x340, 26
                  sub          s10, s7, a7
                  and          s11, a6, a1
                  srai         s1, s4, 43
                  csrrw        gp, 0x340, s8
                  srai         s3, ra, 50
                  slti         a3, gp, 2041
                  andi         s1, t1, 672
722:              auipc        t2, 648115
                  srli         t0, s8, 63
                  sltu         gp, tp, s4
                  srliw        s7, t0, 16
                  slti         t6, zero, -1916
                  srli         s10, s11, 53
                  divuw        t0, a2, tp
                  lui          t5, 593396
                  remu         s10, s9, sp
                  auipc        s9, 903583
                  srliw        a2, t0, 20
                  sraiw        a2, a7, 24
                  divu         t1, s1, s8
                  ori          t3, a0, -1871
                  addw         a4, s1, t2
                  sraw         t2, s6, a3
                  bgeu         a0, s2, 753f
                  slt          s0, s11, s5
                  slt          tp, s10, s5
                  csrrsi       s11, 0x340, 0
                  srai         a3, a7, 31
                  divuw        zero, s3, sp
                  srliw        t5, t4, 27
                  andi         t0, a0, 468
                  mulw         t2, s3, t0
                  auipc        a0, 779363
                  mulw         s10, t2, sp
                  addiw        a2, gp, 1939
                  bgeu         s7, t5, 756f
                  fence
                  addiw        s4, a6, 474
753:              div          t0, a2, t1
                  remu         t2, a0, t1
                  sub          a3, s9, a5
756:              .4byte 0x00100073 # ebreak
                  nop
                  srlw         s3, s1, zero
                  sraiw        a5, s3, 7
                  remu         t5, s9, a3
                  mul          s0, sp, gp
                  addi         t2, t2, 1754
                  addw         s3, s2, a6
                  csrrwi       zero, 0x340, 11
                  slli         s4, a1, 4
                  subw         t0, a3, s7
                  divw         s10, a5, s8
                  sltu         a0, a1, t3
                  slliw        ra, a0, 9
                  addw         t6, ra, a2
                  sll          zero, a0, s1
sub_3_j6:         jal          t4, sub_4 #jump sub_3 -> sub_4
                  csrrsi       a2, 0x340, 0
                  xor          a0, s9, s7
                  sll          s5, s6, t1
                  bgeu         s0, t3, 773f
                  csrrw        s1, 0x340, t0
                  divw         t4, zero, a4
                  lui          t2, 436096
                  sraw         t3, a4, s1
773:              lui          t2, 1039088
                  slli         a0, s3, 24
                  divw         a7, s8, sp
                  and          zero, s9, a2
                  lui          a0, 774584
                  divu         a2, sp, s10
                  sll          a3, s8, t6
                  remuw        s3, gp, s4
                  csrrc        s5, 0x340, s10
                  csrrsi       a2, 0x340, 0
                  slli         t2, s9, 15
                  addi         a4, a0, -1009
                  csrrci       s5, 0x340, 14
                  blt          t1, a6, 792f
                  sllw         s5, a1, t4
                  slti         a6, t2, -720
                  mul          a0, s5, a5
                  xori         a0, s3, -1414
                  ori          s11, t6, -1065
792:              remuw        s3, t2, a4
                  bltu         a3, s6, 808f
                  .4byte 0x00100073 # ebreak
                  remuw        a6, ra, a7
                  sllw         s9, s5, s10
                  bgeu         a5, s10, 809f
                  mul          s6, t2, a4
                  srl          a6, t2, s10
                  sltiu        t1, t5, -15
                  addw         s1, t6, a1
                  sraiw        s7, a1, 6
                  slliw        s8, a4, 18
                  srlw         ra, s9, s5
                  slt          t0, s3, s3
                  addiw        s10, t6, 1263
                  csrrc        t2, 0x340, zero
808:              auipc        t5, 980718
809:              srli         a0, s8, 3
                  .4byte 0x00100073 # ebreak
                  csrrw        t1, 0x340, t2
                  .4byte 0x00100073 # ebreak
                  csrrsi       a5, 0x340, 0
                  andi         a7, a0, 1780
                  andi         t3, a5, -388
                  fence.i
                  xor          gp, t2, sp
                  lui          s10, 949884
                  addiw        a4, s9, 1242
                  slti         s4, t2, -455
                  divuw        a4, s8, s0
                  srliw        s5, s8, 26
                  srai         t0, a7, 31
                  remuw        t0, a5, t6
                  fence
                  nop
                  divw         s4, t4, a0
                  srlw         t1, sp, a3
                  remw         tp, s10, t6
                  mulh         t5, s1, s11
                  csrrwi       gp, 0x340, 24
                  subw         t3, ra, a6
                  csrrc        s9, 0x340, zero
                  bne          zero, s3, 838f
                  fence
                  csrrwi       a5, 0x340, 13
                  csrrw        s1, 0x340, s11
838:              xori         s0, s4, -1470
                  auipc        a7, 523545
                  mulhu        a0, s7, s6
                  sra          t2, s4, s10
                  slti         t4, s11, -460
                  mul          s8, a2, s9
                  sraw         a3, t4, t4
                  slli         a2, s3, 16
                  mulw         a5, a4, s3
                  csrrsi       s7, 0x340, 0
                  auipc        tp, 905868
                  xori         a4, a0, 403
                  csrrwi       a5, 0x340, 3
                  or           s5, gp, s3
                  .4byte 0x00100073 # ebreak
                  csrrwi       a0, 0x340, 15
                  slli         a2, s2, 1
                  mulhu        tp, t1, a1
                  sllw         s10, a3, t2
                  srliw        ra, t1, 29
                  bgeu         gp, t0, 859f
859:              sraiw        s5, a6, 20
                  remu         a6, t3, a0
                  sra          ra, t0, a7
                  add          a7, s6, t5
                  srli         s11, t4, 36
                  mulhsu       t5, t2, t6
                  andi         t5, a6, -1774
                  mulh         t5, s11, a1
                  and          s8, t5, s10
                  divuw        t6, s1, a1
                  slliw        s10, t4, 16
                  sub          t1, s9, s8
                  bgeu         s10, s7, 890f
                  lui          tp, 975565
                  sllw         a3, s9, s6
                  fence
                  csrrsi       s9, 0x340, 17
                  lui          s10, 650622
                  addw         a7, s4, ra
                  divu         t6, s7, a3
                  slliw        t6, t3, 19
                  mul          s10, s1, s4
                  srli         s1, s4, 5
                  slti         s11, s8, 639
                  fence
                  lui          t4, 127097
                  add          zero, t4, s6
                  slti         ra, s10, -1964
                  sra          s0, t6, tp
                  mulhsu       t6, tp, s7
                  divu         ra, t1, s11
890:              sltiu        s5, a4, -515
                  auipc        s3, 916481
                  sraiw        ra, tp, 30
                  sra          t6, s8, t0
                  srl          s5, tp, tp
                  srai         a3, a4, 12
                  fence.i
                  and          s10, a0, a1
                  xor          ra, tp, ra
                  sra          gp, a3, s9
                  bltu         t4, s2, 912f
                  sltu         s8, s5, a7
                  or           a4, a0, a0
                  sub          s3, s5, sp
                  divw         a6, s9, a0
                  remw         a2, a6, s5
                  auipc        t5, 1030698
                  addiw        s6, t3, 1309
                  sub          s5, s6, s8
                  or           s1, zero, t0
                  .4byte 0x00100073 # ebreak
                  mulhu        a6, tp, s7
912:              ori          a4, sp, 771
                  .4byte 0x00100073 # ebreak
                  add          t0, a0, t6
                  sltiu        t1, s10, -908
                  mulhu        s4, a2, sp
                  csrrwi       s8, 0x340, 13
                  mulhu        t3, s5, s9
                  divuw        a5, s8, s10
                  srlw         a2, zero, s1
                  slti         a3, sp, 1941
                  mulhsu       s7, s2, a5
                  sllw         s3, s1, tp
                  srai         a3, s0, 32
                  bgeu         a6, s9, 938f
                  auipc        s4, 930187
                  sll          s11, a3, ra
                  remu         s4, s0, gp
                  slliw        s8, ra, 21
                  andi         a2, ra, 37
                  sltiu        s5, s10, -400
                  mulh         s6, t3, tp
                  divuw        tp, a2, a2
                  mulhsu       a3, a2, t1
                  mulh         t6, gp, s4
                  addiw        a0, t5, -1427
                  sra          s4, a6, a0
938:              divuw        a2, sp, s7
                  bgeu         s0, t2, 945f
                  divu         a0, s5, s6
                  slliw        t2, a6, 13
                  lui          zero, 129627
                  sub          a2, s8, a4
                  remu         ra, a6, s5
945:              mulw         a6, a2, a0
                  and          a2, s1, a7
                  andi         tp, t0, -21
                  remu         s9, t2, sp
                  bge          a3, s7, 957f
                  bne          s3, a3, 961f
                  sraiw        gp, s2, 11
                  mulh         gp, s6, t2
                  srai         a3, t2, 49
                  csrrwi       s1, 0x340, 31
                  and          s11, ra, gp
                  lui          ra, 457793
957:              divuw        a4, t5, ra
                  bgeu         s3, t6, 977f
                  addiw        s9, s10, -113
                  sub          zero, s11, a0
961:              add          s7, a6, a2
                  divw         a4, s0, s10
                  sllw         a4, s0, t6
                  addw         s4, a6, gp
                  bltu         s11, zero, 976f
                  csrrci       zero, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  sll          a0, a6, s8
                  bge          t5, a6, 975f
                  mul          s0, a6, s10
                  div          t6, a1, s5
                  srai         s3, a0, 60
                  slti         s11, s9, -1848
                  slliw        a2, s11, 19
975:              auipc        s10, 917290
976:              csrrsi       zero, 0x340, 7
977:              mulw         zero, a1, s9
                  sltiu        s11, s4, 1827
                  bne          a7, s6, 999f
                  div          a7, a5, tp
                  sub          s6, sp, s6
                  xori         gp, s11, -716
                  bne          t0, a5, 984f
984:              sra          t4, t1, t4
                  sltu         s4, a6, s0
                  divu         s11, s1, s7
                  or           s6, sp, a0
                  blt          s3, t6, 992f
                  csrrsi       tp, 0x340, 0
                  lui          s4, 844826
                  slli         t2, tp, 29
992:              csrrsi       s0, 0x340, 30
                  or           s10, a4, tp
                  addiw        t4, zero, 1262
                  divu         s4, a4, t3
                  beq          a1, s6, 1016f
                  sll          s11, zero, gp
                  addw         t6, a4, s11
999:              sll          s4, tp, s8
                  add          a0, s0, t3
                  mulh         t4, a7, s9
                  or           s8, t6, gp
                  fence.i
                  slli         gp, s5, 9
                  bge          t4, s7, 1015f
                  sraiw        a0, t3, 20
                  divw         a5, t1, sp
                  csrrci       s7, 0x340, 0
                  auipc        ra, 1036911
                  lui          t3, 998316
                  srliw        t6, s3, 9
                  mulhu        a3, s5, gp
                  csrrci       s5, 0x340, 0
                  addw         tp, tp, t1
1015:             sraiw        ra, a4, 17
1016:             or           ra, ra, s1
                  csrrsi       t6, 0x340, 16
                  xori         a3, t4, -297
                  csrrci       t4, 0x340, 0
                  nop
                  div          a7, a3, zero
                  csrrs        t3, 0x340, zero
                  bltu         s0, s4, 1034f
                  csrrw        a5, 0x340, s8
                  srl          a6, t1, ra
                  add          s11, s2, s10
                  .4byte 0x00100073 # ebreak
                  or           a6, s8, s2
                  addw         a4, zero, s9
                  remu         s0, s1, gp
                  sra          t4, s4, s11
                  sub          s3, sp, sp
                  andi         s9, s1, -51
1034:             srai         t4, a1, 51
                  csrrsi       s7, 0x340, 7
                  slt          s0, a1, a1
                  addiw        a2, a7, -34
                  .4byte 0x00100073 # ebreak
                  addw         t2, a6, s8
                  ori          t4, t6, -238
                  bltu         ra, t5, 1046f
                  sll          t4, s0, s8
                  slt          s6, gp, ra
                  addw         s5, s9, a0
                  and          a3, s6, s9
1046:             andi         a7, t6, 1532
                  and          tp, s8, ra
                  divw         a4, s4, gp
                  remw         t1, s3, t5
                  mulh         t5, t1, a4
                  xor          gp, a4, s3
                  mul          s9, a2, t2
                  addiw        s11, t4, -1786
                  srl          a4, s6, t3
                  div          s3, t4, a5
                  divw         a3, t0, t0
                  remu         s7, a3, a0
                  blt          s8, s11, 1063f
                  sub          ra, a7, gp
                  div          t5, t5, s4
                  divu         s0, t4, gp
                  sllw         a5, t6, s3
1063:             csrrs        s11, 0x340, s0
                  remw         t6, s10, s1
                  bgeu         gp, a2, 1072f
                  srlw         zero, s8, t6
                  nop
                  addw         s8, s7, s1
                  mulw         s7, a3, tp
                  remw         s11, t3, t1
                  addiw        s11, t2, -242
1072:             mul          t6, t1, s4
                  slliw        a0, s3, 26
                  xor          t0, t6, s2
                  mulhu        t4, gp, t2
                  mulh         t6, s2, t6
                  slt          tp, t1, ra
                  andi         s4, a1, -1414
                  slti         s10, s3, -1940
                  srli         a7, s11, 62
                  and          t4, s5, t1
                  mulw         s4, s10, s6
                  sltu         s3, tp, a6
                  mulhsu       a3, a0, s9
                  lui          ra, 997550
                  csrrs        t4, 0x340, s10
                  remw         zero, a4, t5
                  csrrc        s4, 0x340, t4
                  nop
                  srai         t4, s6, 33
                  srl          s7, a6, tp
                  beq          t2, s7, 1103f
                  bge          s0, a6, 1108f
                  sll          s8, t6, a0
                  subw         s4, a1, s7
                  srl          s4, a4, a7
                  blt          t0, a2, 1100f
                  xori         a0, a3, 326
                  sllw         s9, tp, a5
1100:             sub          s4, t4, a6
                  slli         s11, t3, 33
                  csrrwi       t4, 0x340, 4
1103:             fence.i
                  sltiu        s0, t2, 598
                  mulhsu       t5, t3, a2
                  csrrc        gp, 0x340, s5
                  slt          s1, s1, a5
1108:             subw         a4, s11, t3
                  mulhsu       a6, t6, sp
                  beq          t3, s9, 1127f
                  mulhsu       t5, t6, s5
                  srlw         s10, zero, s9
                  divuw        t6, gp, t0
                  slt          a2, a1, s1
                  sltu         s6, s2, t6
                  lui          s8, 883082
                  mul          s4, a2, a4
                  csrrs        t6, 0x340, a2
                  remuw        s8, t0, a3
                  remw         a3, s7, s8
                  .4byte 0x00100073 # ebreak
                  slliw        s5, a2, 30
                  xori         t2, a6, 1573
                  srli         t4, sp, 39
                  mulhsu       a7, a1, gp
                  sllw         s1, t6, ra
1127:             mulh         a5, t2, t3
                  subw         t4, a1, s7
                  andi         s10, t1, 709
                  csrrwi       a7, 0x340, 7
                  mul          a4, a1, zero
                  ori          s1, s5, 317
                  divuw        t2, a2, s5
                  remu         s5, s5, t2
                  sltu         a5, s5, s5
                  .4byte 0x00100073 # ebreak
                  mulhsu       s6, t6, s8
                  addw         gp, s9, a4
                  srai         a4, s1, 54
                  sltiu        t3, s10, 1311
                  srli         s1, tp, 53
                  srli         zero, s9, 12
                  slti         zero, t3, 717
                  bgeu         ra, s5, 1163f
                  csrrs        s8, 0x340, zero
                  slliw        s0, s7, 15
                  fence.i
                  divuw        t0, s4, s0
                  mul          s3, t6, gp
                  sllw         s5, t0, s2
                  blt          t3, s1, 1157f
                  sltu         a4, a5, tp
                  csrrs        s11, 0x340, a0
                  remw         s3, a1, a1
                  ori          a5, a7, -1711
                  slt          s3, s11, t6
1157:             divu         s5, a7, s5
                  auipc        s7, 520746
                  srai         tp, t5, 30
                  beq          gp, t3, 1166f
                  bgeu         s0, tp, 1165f
                  bne          s7, ra, 1177f
1163:             bge          a3, s0, 1179f
                  .4byte 0x00100073 # ebreak
1165:             nop
1166:             bge          ra, t6, 1167f
1167:             remw         s6, s8, s0
                  blt          ra, s0, 1171f
                  lui          t1, 916701
                  csrrci       t2, 0x340, 0
1171:             nop
                  sll          s9, t5, sp
                  mulhsu       s9, a6, t6
                  xori         s1, t0, -1969
                  bne          s10, t6, 1192f
                  divuw        s11, a3, a5
1177:             blt          a3, s8, 1188f
                  lui          s4, 486463
1179:             add          s11, a1, a7
                  and          s4, a1, s0
                  slt          s4, a4, s5
                  csrrwi       s0, 0x340, 14
                  sra          a2, t2, t4
                  slliw        s6, t1, 1
                  bne          s6, t3, 1191f
                  srl          zero, zero, s3
                  fence
1188:             mulh         gp, a1, a5
                  addw         t4, s3, s7
                  divw         t4, zero, sp
1191:             sub          t0, s6, a0
1192:             addw         s3, a5, s2
                  bge          zero, s5, 1199f
                  csrrc        t4, 0x340, zero
                  andi         a4, t5, -534
                  csrrc        zero, 0x340, s11
                  slt          s4, s8, tp
                  bge          gp, s3, 1204f
1199:             srai         s4, gp, 33
                  bge          zero, s8, 1203f
                  sraiw        s8, s9, 7
                  mulw         s7, s10, s6
1203:             addi         a2, s1, 906
1204:             fence
                  rem          a0, t5, sp
                  csrrsi       a3, 0x340, 26
                  addw         t2, gp, s9
                  sraiw        s0, s4, 24
                  blt          s0, a5, 1220f
                  slt          a3, a6, a7
                  slli         s5, a6, 40
                  fence
                  sllw         t5, t2, s9
                  xor          s10, a5, s2
                  sra          t5, a6, a3
                  lui          a2, 1014571
                  auipc        s4, 995698
                  subw         s0, s10, ra
                  csrrci       t3, 0x340, 0
1220:             slti         s10, s5, -454
                  divu         s4, zero, zero
                  and          t6, s0, ra
                  sltiu        gp, a5, -1536
                  srli         t5, sp, 32
                  nop
                  ori          a2, a1, 460
                  srli         s0, zero, 61
                  mulw         t1, a6, s10
                  csrrs        s5, 0x340, zero
                  slti         a4, s8, -1243
                  mulhsu       gp, s3, a4
                  remuw        t1, a0, s2
                  bne          zero, s2, 1237f
                  bltu         a7, s1, 1237f
                  csrrsi       s10, 0x340, 0
                  remuw        tp, s9, a6
1237:             andi         ra, a4, -1225
                  andi         t2, s1, 1707
                  csrrsi       t6, 0x340, 0
                  sltu         s7, a5, a2
                  slt          s3, a1, s10
                  slti         s4, tp, -1522
                  srl          gp, t3, tp
                  sra          t5, a4, s9
                  sltiu        ra, s4, 1706
                  slti         a5, a2, 237
                  blt          s0, s0, 1254f
                  srli         gp, tp, 54
                  csrrs        s4, 0x340, a6
                  bne          s7, s0, 1256f
                  slti         ra, s2, 1221
                  andi         s5, s9, 789
                  sltu         t3, s10, s11
1254:             sra          s9, t5, t3
                  addiw        t1, s1, -1935
1256:             slti         s10, t3, 797
                  bge          s10, t4, 1258f
1258:             .4byte 0x00100073 # ebreak
                  sltiu        s10, ra, 1655
                  beq          s11, t4, 1279f
                  csrrc        s6, 0x340, zero
                  srli         a4, a4, 3
                  csrrw        t5, 0x340, s6
                  xori         gp, t1, -1296
                  sra          t3, a7, s6
                  rem          t3, sp, s10
                  xori         s4, a5, -1849
                  remw         a5, s2, a5
                  sraiw        a7, a2, 31
                  sll          a4, zero, a0
                  sub          t4, s10, s0
                  fence.i
                  bltu         s4, t0, 1292f
                  sraw         gp, a6, t6
                  srlw         s6, s11, ra
                  la           a6, region_0+747 #start riscv_load_store_hazard_instr_stream_13
                  lb           s6, -57(a6)
                  sb           s3, -57(a6)
                  sb           a4, 219(a6)
                  lhu          t1, 219(a6)
                  lb           gp, -178(a6)
                  lbu          s10, -178(a6)
                  sb           t1, -41(a6)
                  sh           s8, -41(a6)
                  slti         a3, a7, 286
                  sh           s7, 135(a6)
                  sw           a0, 133(a6)
                  lbu          s9, -256(a6)
                  lb           t4, -256(a6)
                  sh           a2, 159(a6)
                  lhu          t4, 159(a6)
                  sb           t1, -225(a6)
                  lb           t3, -225(a6) #end riscv_load_store_hazard_instr_stream_13
                  add          zero, a2, t1
                  mulhsu       s0, s6, gp
                  subw         a4, gp, t2
1279:             mulhu        t1, s6, s5
                  sllw         a3, sp, gp
                  csrrs        t1, 0x340, zero
                  srlw         s8, a2, s3
                  bgeu         sp, zero, 1288f
                  fence
                  sub          t6, t6, s8
                  mul          a4, s4, a1
                  remu         a2, a7, t6
1288:             subw         a5, a5, s4
                  divw         t0, s11, ra
                  srl          s6, t6, t1
                  beq          gp, s5, 1292f
1292:             auipc        a0, 930112
                  srai         s9, t5, 49
                  blt          a2, s1, 1310f
                  blt          sp, s8, 1299f
                  csrrsi       s9, 0x340, 0
                  blt          s11, tp, 1317f
                  bge          zero, t3, 1310f
sub_3_27:         jal          t4, 14f
0:                jal          ra, 13f
1:                jal          tp, 2f
2:                jal          t3, 11f
3:                jal          ra, 7f
4:                jal          t1, 10f
5:                jal          ra, 12f
6:                jal          ra, 0b
7:                jal          a7, 15f
8:                jal          ra, 1b
9:                jal          ra, 5b
10:               jal          ra, 6b
11:               jal          s11, 9b
12:               jal          tp, 3b
13:               jal          s0, 8b
14:               jal          ra, 4b
15:               addiw        a3, ra, 190
1299:             xori         a3, a5, 483
                  ori          s8, gp, 1992
                  remu         a0, t3, a5
                  csrrci       ra, 0x340, 21
                  sraw         tp, t6, t5
                  blt          s0, s8, 1317f
                  bge          t3, s7, 1324f
                  divu         s9, s3, s4
                  mulw         t1, sp, t3
                  addi         a6, s8, -579
                  sub          s1, t4, a5
1310:             mulhsu       s10, s2, a1
                  srli         a5, a3, 32
                  sraiw        t0, s9, 23
                  divw         s5, s2, s4
                  mulhu        t1, a6, ra
                  srai         a2, s7, 61
                  div          tp, t6, s7
1317:             bne          ra, s6, 1328f
                  srlw         a7, tp, s3
                  mulhu        s7, s9, ra
                  sltu         s9, a2, t6
                  csrrsi       s9, 0x340, 0
                  mulw         s6, gp, s3
                  sraw         s7, t6, s0
1324:             srlw         t6, a4, t2
                  slti         s3, sp, 1567
                  srlw         zero, a0, a3
                  blt          t0, t1, 1342f
1328:             xori         t2, zero, -457
                  add          t4, s0, zero
                  divw         s9, s8, s4
                  bgeu         a1, s1, 1339f
                  slli         a6, zero, 11
                  .4byte 0x00100073 # ebreak
                  srlw         s3, tp, s9
                  mulh         t3, s2, s10
                  addw         t5, s1, a3
                  bgeu         a4, s4, 1342f
                  slliw        a4, s4, 19
1339:             mul          s1, s8, a4
                  csrrs        t2, 0x340, zero
                  rem          s8, s7, gp
1342:             mulh         t6, t5, tp
                  remuw        t2, s11, a0
                  slti         s7, a6, 1212
                  slli         s4, a5, 7
                  bgeu         s6, a4, 1366f
                  sra          s4, s5, a4
                  fence
                  mulhsu       a6, a6, t0
                  bge          a1, a1, 1361f
                  lui          ra, 474933
                  ori          s8, a6, -1576
                  divu         s5, s2, tp
                  xor          a5, a1, a1
                  sltu         s3, a5, a2
                  bgeu         sp, s4, 1371f
                  srl          tp, s5, t3
                  sltu         s11, t0, t1
                  addi         s7, a2, 1364
                  srlw         t0, a6, sp
                  la           s9, region_1+1140 #start load_store_instr_stream_2
                  la           ra, region_1+27 #start load_store_instr_stream_3
                  la           s6, region_1+671 #start load_store_instr_stream_0
                  lwu          s7, -255(s6)
                  lbu          s0, 343(ra)
                  la           gp, region_1+532 #start load_store_instr_stream_1
                  la           t3, region_1+509 #start load_store_instr_stream_4
                  sb           s1, -148(t3)
                  lbu          t4, 1215(ra)
                  lhu          a3, 139(s6)
                  lb           s0, 127(s9)
                  sb           s7, -433(t3)
                  lhu          a2, 1079(ra)
                  lbu          a4, 39(gp)
                  lh           a7, 0(gp)
                  sb           t5, 1126(t3)
                  lb           a6, -136(s9)
                  sh           tp, 983(ra)
                  lb           t5, -244(s6)
                  lh           a6, 381(t3)
                  lwu          a7, -28(gp)
                  lb           t4, -5(s9)
                  lw           a7, 1117(ra)
                  lbu          s4, -34(gp)
                  lwu          zero, -100(s9)
                  lb           t0, -270(t3)
                  lb           s10, 646(ra)
                  sb           a3, -75(t3)
                  sh           s0, -185(s6)
                  lbu          a4, 1755(ra)
                  lbu          s10, -156(s9)
                  lhu          tp, 197(s6)
                  lb           s8, 49(gp)
                  lhu          t0, 118(s9)
                  lb           a6, 40(s6)
                  sb           t0, 814(ra)
                  sb           t4, -31(gp)
                  lh           t0, -51(s6)
                  lb           a7, 51(s9)
                  lh           a7, 1515(ra) #end load_store_instr_stream_3
                  sb           t6, 1460(t3) #end load_store_instr_stream_4
                  sb           a0, 5(gp) #end load_store_instr_stream_1
                  lb           s10, -42(s6)
                  sb           s11, 229(s9) #end load_store_instr_stream_2
                  lb           t4, 238(s6) #end load_store_instr_stream_0
1361:             mulh         gp, s11, tp
                  sllw         a4, a2, gp
                  remu         tp, a5, s3
                  remw         s10, s0, t2
                  addiw        tp, a0, -212
1366:             addi         s0, tp, -1677
                  sltiu        s6, t1, -830
                  sraw         a7, tp, sp
                  xor          s1, s3, t6
                  sraw         zero, s0, a5
1371:             bltu         t0, s7, 1381f
                  srai         s11, s2, 41
                  divw         t6, s1, zero
                  add          gp, s10, t2
                  csrrwi       t4, 0x340, 8
                  srliw        s5, s9, 19
                  .4byte 0x00100073 # ebreak
                  beq          a4, a6, 1384f
                  remuw        s5, s6, t0
                  csrrwi       a7, 0x340, 5
1381:             auipc        s6, 916331
                  srliw        s1, t2, 6
                  auipc        gp, 710433
1384:             bne          a7, ra, 1390f
                  sub          a2, t5, t1
                  csrrs        a2, 0x340, zero
                  mulw         s5, t6, s3
                  bltu         a7, s9, 1404f
                  sub          t0, a1, t0
1390:             mulhu        s10, t6, a2
                  bne          a1, gp, 1406f
                  srlw         s4, s11, sp
                  or           a7, a7, s1
                  rem          zero, s0, s6
                  csrrwi       zero, 0x340, 3
                  la           t0, region_0+1256 #start load_store_instr_stream_1
                  la           s9, region_1+1007 #start load_store_instr_stream_0
                  sb           t1, -14(t0)
                  sb           s5, -164(s9)
                  lh           a6, 185(s9)
                  lbu          s8, -121(t0)
                  sb           t6, 100(t0)
                  lhu          t1, 159(s9)
                  lh           zero, -170(t0)
                  sb           s7, -141(s9)
                  lbu          s4, 206(t0)
                  sw           t6, 12(t0) #end load_store_instr_stream_1
                  lb           a3, 40(s9)
                  lb           t3, -136(s9)
                  lb           s8, 25(s9)
                  lbu          ra, -236(s9) #end load_store_instr_stream_0
                  .4byte 0x00100073 # ebreak
                  csrrwi       a3, 0x340, 2
                  sraw         t1, zero, t5
                  csrrc        a7, 0x340, a5
                  bltu         s2, a5, 1413f
                  fence.i
                  subw         a6, sp, tp
                  or           a7, a2, t1
1404:             xori         a7, s0, -170
                  fence
1406:             addi         a2, a3, -1549
                  fence.i
                  remw         s8, a6, gp
                  srli         s4, t3, 29
                  srliw        t3, s2, 29
                  bgeu         s9, gp, 1415f
                  sltu         t6, a3, t4
1413:             lui          a7, 496876
                  srai         s9, t0, 36
1415:             .4byte 0x00100073 # ebreak
                  sllw         gp, s11, a2
                  andi         tp, t3, -234
                  mul          ra, a4, t2
                  auipc        a5, 957027
                  auipc        t2, 914928
                  sll          t0, s8, a2
                  add          s8, s4, s6
                  csrrw        a0, 0x340, a4
                  andi         t0, t6, -1377
                  div          t0, a2, a7
                  andi         s4, a2, -714
                  sub          s11, a6, t2
                  mulw         t0, s10, s2
                  addiw        a0, a2, 1402
                  divu         s3, s2, t2
                  subw         a3, s8, s4
                  csrrci       t1, 0x340, 0
                  mul          s4, s8, a3
                  add          s0, s6, ra
                  rem          t6, s9, a3
                  srai         tp, t0, 2
                  addw         t0, a4, a7
                  bne          t4, tp, 1441f
                  and          a7, t1, t0
                  divuw        s4, s4, a5
1441:             div          s1, a5, s5
                  ori          s6, t4, -140
                  bne          s7, a2, 1462f
                  xor          t0, tp, tp
                  csrrwi       s4, 0x340, 26
                  sraiw        t0, a7, 9
                  addi         gp, a3, 1572
                  add          t4, gp, s10
                  nop
                  divu         s7, ra, a4
                  sll          a6, a5, gp
                  slti         s1, s3, 1898
                  sltiu        t5, s2, 854
                  csrrs        s10, 0x340, s7
                  remw         a3, t3, ra
                  srli         s0, t5, 4
                  fence
                  srli         s8, t0, 29
                  beq          a4, s7, 1464f
                  bne          s9, tp, 1471f
                  xori         a2, s5, -1172
1462:             mulhsu       t6, s11, s9
                  andi         gp, t1, 982
1464:             blt          s9, s10, 1469f
                  mulh         a7, t4, a3
                  fence
                  fence
                  sltu         a2, s11, s1
1469:             subw         s0, a7, s4
                  csrrci       a0, 0x340, 0
1471:             srl          a5, s0, a6
                  bne          s4, s5, 1492f
                  bgeu         t6, a6, 1479f
                  slliw        a4, tp, 26
                  csrrsi       s3, 0x340, 0
                  subw         s1, zero, s11
                  rem          a7, s6, sp
                  lui          a0, 259208
1479:             or           t6, t0, a1
                  sraiw        t2, a0, 0
                  .4byte 0x00100073 # ebreak
                  divu         t3, s0, sp
                  slliw        zero, a1, 16
                  srliw        t5, zero, 29
                  srlw         s3, s6, sp
                  divu         s0, a0, s11
                  csrrc        s3, 0x340, t1
                  srai         s1, a5, 37
                  sub          s3, t2, s6
                  csrrci       t3, 0x340, 0
                  csrrsi       t2, 0x340, 0
1492:             csrrs        s11, 0x340, zero
                  lui          t1, 1043091
                  bgeu         a2, a3, 1495f
1495:             remw         a3, t6, s4
                  fence.i
                  divu         tp, s3, s6
                  div          zero, s8, t2
                  slli         s4, sp, 37
                  remu         a3, s0, s1
                  sub          a4, t5, s9
                  addi         t0, t4, 1258
                  remuw        t2, a0, t5
                  sltiu        s1, a5, 1078
                  nop
                  addi         a2, s4, -1300
                  sub          s8, a4, s4
                  subw         t0, s9, s2
                  mul          s10, a3, s10
                  mulhsu       tp, s6, sp
                  csrrsi       a0, 0x340, 0
                  mulhu        t5, ra, s9
                  subw         t3, t4, s8
                  beq          a4, s8, 1524f
                  sltu         t5, t3, t0
                  sltu         t0, s5, sp
                  srli         a7, a6, 42
                  mulhu        t0, ra, s10
                  bge          s7, s8, 1539f
                  ori          t2, a2, -135
                  mulh         t4, s7, a3
                  blt          s7, t4, 1541f
                  divuw        t1, t6, a7
1524:             csrrci       zero, 0x340, 26
                  lui          a0, 717172
                  add          s11, t6, gp
                  remu         s7, s6, a5
                  csrrsi       s4, 0x340, 24
                  fence.i
                  mulw         a2, tp, gp
                  sltiu        gp, t1, -884
                  csrrw        t4, 0x340, gp
                  fence.i
                  mulhsu       s0, s0, s8
                  sllw         s9, sp, tp
                  fence
                  xori         s5, s11, -617
                  csrrs        t0, 0x340, zero
1539:             sra          s9, ra, zero
                  mulh         s8, a3, zero
1541:             slli         t0, zero, 28
                  xor          a5, ra, ra
                  sra          t1, a1, a7
                  bgeu         s8, s6, 1563f
                  or           t1, s11, a7
                  mulhsu       t3, t1, s0
                  slti         t6, a0, 1784
                  addiw        a4, a1, 764
                  bge          s4, s8, 1564f
                  mulhsu       gp, s4, a2
                  divu         s4, s7, t5
                  slliw        a7, sp, 23
                  divuw        a4, t0, a3
                  sraiw        a3, t2, 7
                  xori         a0, s8, 1827
                  mulhsu       s3, t6, t1
                  mul          t0, t2, t5
                  addi         s3, ra, -494
                  lui          t5, 793696
                  rem          gp, t1, s9
                  sltiu        s3, ra, -803
                  sub          s4, a7, s5
1563:             slli         s8, t2, 51
1564:             csrrc        t0, 0x340, s1
                  sltiu        s11, t4, -1723
                  fence.i
                  sraiw        t0, s0, 31
                  srl          a0, t4, zero
                  sraiw        zero, a3, 17
                  fence.i
                  xori         t5, a1, -1755
                  andi         t4, a1, -290
                  csrrw        t4, 0x340, s11
                  csrrci       zero, 0x340, 11
                  srl          a2, s7, s3
                  divuw        s6, t1, a4
                  andi         a6, tp, 1611
                  remu         s1, sp, s8
                  addi         s3, gp, 702
                  srliw        t6, s5, 3
                  beq          t5, s8, 1592f
                  rem          s11, s1, t3
                  nop
                  bltu         s5, zero, 1590f
                  mulw         s9, zero, sp
                  fence.i
                  nop
                  csrrwi       s3, 0x340, 3
                  slti         s1, s11, 567
1590:             csrrsi       gp, 0x340, 0
                  sllw         s0, ra, s11
1592:             bne          s1, t2, 1599f
                  divuw        zero, t2, s4
                  subw         s9, t1, s0
                  sll          gp, a4, gp
                  fence.i
                  srl          s0, t4, a6
                  sltu         t5, ra, s1
1599:             csrrsi       t0, 0x340, 0
                  lui          ra, 783379
                  rem          s11, t4, s6
                  remu         t5, tp, sp
                  addw         s11, s10, t0
                  csrrwi       ra, 0x340, 2
                  divu         a6, t5, sp
                  slti         s9, a2, 742
                  addi         s11, s5, 638
                  beq          s4, s5, 1616f
                  xor          a7, t5, a2
                  andi         s1, s7, 1555
                  ori          s8, tp, 293
                  xori         t6, a7, -787
                  ori          s11, s2, -292
                  ori          s11, a4, -1151
                  xor          a2, a5, a7
1616:             beq          a5, sp, 1627f
                  lui          a3, 342604
                  remuw        ra, s3, t4
                  divuw        t4, a3, ra
                  csrrci       t6, 0x340, 0
                  slti         zero, t1, 587
                  rem          a4, s7, s9
                  csrrc        ra, 0x340, s2
                  srlw         t1, t4, tp
                  mulw         t5, a5, gp
                  sltiu        s11, a4, -1386
1627:             mulhu        s0, s9, a5
                  or           s3, t2, a6
                  slli         t6, a6, 31
                  sraiw        t6, a5, 27
                  subw         t6, ra, a1
                  addiw        a5, a0, -1750
                  addiw        ra, zero, -587
                  divw         t4, a7, s2
                  divu         t4, a5, s9
                  addiw        s11, a2, -332
                  sltu         s5, a5, ra
                  divuw        a2, a5, s2
                  slt          s1, tp, gp
                  srl          s1, s2, a7
                  .4byte 0x00100073 # ebreak
                  slli         tp, s8, 59
                  bne          s2, s4, 1660f
                  divuw        s6, s7, t4
                  srli         t3, s10, 9
                  and          s8, t3, t2
                  csrrw        s1, 0x340, s4
                  addi         s9, t4, -486
                  and          zero, tp, s10
                  xor          t1, t2, s10
                  mulhsu       tp, s2, s3
                  slti         s4, a2, 1
                  csrrwi       t1, 0x340, 9
                  ori          t5, t6, -633
                  rem          s9, t0, zero
                  slt          a6, s10, zero
                  mulhu        gp, a7, a6
                  csrrci       ra, 0x340, 3
                  or           t5, a7, t3
1660:             mulhu        t6, t6, s9
                  add          t0, s10, t1
                  slli         t3, t6, 40
                  csrrs        s11, 0x340, t1
                  remu         a5, sp, s0
                  bge          s7, s6, 1677f
                  srli         s11, s5, 34
                  slt          s10, t0, a1
                  bltu         t3, s2, 1679f
                  divu         s1, t1, a7
                  slt          s5, a5, s6
                  sltiu        tp, s6, -1866
                  mul          a0, t6, s8
                  divuw        a0, a0, s6
                  slli         s10, t0, 27
                  .4byte 0x00100073 # ebreak
                  div          s5, t1, t1
1677:             sll          t6, t3, s4
                  srliw        t5, s0, 18
1679:             srl          gp, t0, tp
                  mulh         a0, a2, s2
                  srli         s0, a5, 47
                  slli         s4, tp, 55
                  bge          a0, s4, 1686f
                  mulhu        s9, s5, ra
                  csrrci       s0, 0x340, 0
1686:             lui          a6, 784807
                  mulhu        t5, t2, a1
                  remu         gp, tp, t0
                  addw         gp, sp, a3
                  and          s7, a6, t0
                  add          t2, sp, a2
                  beq          s3, a0, 1693f
1693:             andi         a0, s7, 704
                  sltiu        tp, s4, -1186
                  nop
                  auipc        s1, 914010
                  csrrc        t3, 0x340, zero
                  sltiu        t6, t3, -879
                  csrrci       t5, 0x340, 0
                  andi         tp, t4, 1719
                  add          s5, a1, t2
                  slli         t2, t6, 45
                  mulw         a2, s8, s10
                  csrrs        ra, 0x340, a2
                  sra          t1, sp, s11
                  sra          s0, s11, t1
                  mulhu        t6, s4, t3
                  csrrw        s8, 0x340, a3
                  csrrc        s7, 0x340, zero
                  sraiw        a7, a7, 2
                  xori         a4, sp, 629
                  slli         s5, s6, 19
                  bge          s4, gp, 1717f
                  srliw        gp, sp, 16
                  rem          s7, t3, s0
                  nop
1717:             csrrsi       tp, 0x340, 0
                  slli         s6, tp, 29
                  srai         s8, t6, 31
                  sraiw        t1, zero, 25
                  sraw         s9, zero, s1
                  lui          a5, 908792
                  slt          t4, a7, t4
                  sra          s1, a4, s4
                  .4byte 0x00100073 # ebreak
                  sllw         a5, sp, s7
                  auipc        t2, 703509
                  csrrw        a5, 0x340, s0
                  .4byte 0x00100073 # ebreak
                  ori          gp, a0, 1344
                  ori          t6, s6, 35
                  mul          s1, s10, s8
                  and          t5, t4, a4
                  bgeu         s0, s1, 1738f
                  sll          t6, s2, t5
                  csrrci       a0, 0x340, 0
                  divw         t3, s0, a2
1738:             beq          a0, tp, 1741f
                  srlw         s0, t5, a5
                  .4byte 0x00100073 # ebreak
1741:             srlw         t6, a5, s10
                  andi         a4, s8, -1525
                  csrrsi       a0, 0x340, 26
                  slt          a0, t4, a6
                  srliw        a3, t6, 18
                  la           s10, region_0+262 #start load_store_instr_stream_0
                  la           s7, region_0+161 #start load_store_instr_stream_2
                  la           gp, region_0+475 #start load_store_instr_stream_1
                  lb           s6, 11(s10)
                  lb           t6, -9(gp)
                  lbu          a4, -3(s10)
                  la           s1, region_0+1525 #start load_store_instr_stream_3
                  lbu          a6, 99(s1)
                  lbu          zero, -16(gp)
                  lh           t5, 57(s7)
                  lb           a3, 9(gp)
                  sb           s4, 3(s10)
                  lb           s6, 14(s10)
                  lbu          zero, -13(s10)
                  lhu          a7, -2(s10)
                  lh           ra, -1(gp)
                  lwu          s4, -3(gp)
                  lhu          a7, -823(s1)
                  lbu          s0, -467(s1)
                  lbu          s6, -52(s7)
                  sb           tp, 14(gp)
                  sh           tp, 401(s1)
                  lb           t5, -1(gp)
                  sb           s6, 16(s7)
                  lw           a4, -37(s7)
                  lb           s0, 58(s7)
                  lw           a3, 2(s10)
                  sb           s0, -31(s7)
                  lb           tp, 1(gp)
                  sh           s9, 11(gp) #end load_store_instr_stream_1
                  lb           s11, 280(s1) #end load_store_instr_stream_3
                  sh           s4, 31(s7) #end load_store_instr_stream_2
                  lhu          ra, -10(s10) #end load_store_instr_stream_0
                  subw         a3, t1, a6
                  fence
                  rem          t3, a0, t6
                  remuw        gp, a7, t6
                  lui          s6, 1038520
                  lui          s7, 1037881
                  sra          ra, t1, s11
                  andi         t4, gp, 1174
                  srai         a0, t0, 58
                  slliw        s6, t2, 11
                  addiw        s8, ra, -321
                  slt          t0, t0, s6
                  remw         s11, t3, a7
                  remuw        t2, t3, t2
                  mulh         s10, s0, a1
                  sltu         a5, s4, a6
                  csrrsi       s9, 0x340, 0
                  bne          s11, zero, 1769f
                  csrrwi       zero, 0x340, 11
                  addiw        zero, t4, -1422
                  subw         s11, t4, s1
                  divu         t2, zero, a7
                  srliw        tp, t2, 26
1769:             xor          a2, s5, a4
                  xori         a3, a3, 1010
                  slliw        a7, a5, 9
                  remu         a4, s2, s5
                  blt          s6, t0, 1779f
                  blt          s7, s9, 1789f
                  or           s5, a2, s2
                  xori         s3, t5, 1203
                  bne          a6, a2, 1778f
1778:             add          t6, a7, a5
1779:             srli         s8, t6, 14
                  bltu         a6, t5, 1785f
                  divuw        tp, sp, ra
                  bgeu         s3, a4, 1788f
                  beq          t3, sp, 1802f
                  bne          s10, s0, 1803f
1785:             divu         s7, tp, s0
                  csrrs        s6, 0x340, s10
                  srl          s4, s11, t0
1788:             srl          s8, s7, sp
1789:             slti         zero, a5, -982
                  srai         t3, a3, 9
                  slliw        s7, t3, 14
                  xor          a5, t0, a2
                  ori          s7, t2, 1366
                  csrrci       ra, 0x340, 19
                  xor          a6, s1, a7
                  auipc        s1, 982681
                  bgeu         s3, t5, 1814f
                  sub          s0, a5, s7
                  sltu         s5, ra, s1
                  nop
                  xor          t1, a4, s7
1802:             divu         t2, s3, t3
1803:             mulhu        s0, a7, s7
                  addw         a2, tp, t2
                  srli         t0, s6, 29
                  divw         s10, s4, ra
                  csrrci       ra, 0x340, 0
                  csrrw        a0, 0x340, a5
                  sltiu        a3, a6, -555
                  srlw         s8, s1, a1
                  rem          s0, t2, s6
                  fence
                  bne          t4, tp, 1814f
1814:             xori         t2, a4, 315
                  fence.i
                  slti         a3, t0, -651
                  xori         a4, t1, -1737
                  bne          s10, a6, 1834f
                  bltu         s7, t6, 1822f
                  slt          t6, sp, a3
                  xori         a0, a0, -846
1822:             fence.i
                  csrrwi       t5, 0x340, 3
                  div          s3, ra, s3
                  subw         s5, a2, a5
                  rem          a0, sp, a1
                  mulhu        a2, s4, s10
                  div          s1, t3, s5
                  srli         a0, ra, 9
                  beq          s2, s3, 1837f
                  nop
                  addw         gp, s7, s11
                  beq          s7, t1, 1839f
1834:             mulw         a7, s2, s3
                  csrrsi       s1, 0x340, 0
                  sra          s8, gp, ra
1837:             sllw         t0, t2, a0
                  bltu         tp, t6, 1849f
1839:             addi         a3, ra, 663
                  csrrw        a5, 0x340, sp
                  slli         s3, s11, 8
                  xor          t6, a4, sp
                  xor          zero, t0, s10
                  addw         s6, s2, a3
                  sltiu        s1, a0, -1037
                  bne          t4, s1, 1861f
                  divuw        s10, a2, s0
                  mulw         s11, a7, s7
1849:             div          t6, s4, t1
                  remu         s11, t0, s1
                  sraiw        a6, a5, 0
                  or           s7, s2, t3
                  srli         s4, a2, 10
                  mulw         a0, ra, zero
                  and          a3, t4, t3
                  remu         gp, s5, tp
                  andi         s7, s3, -1330
                  srlw         a4, s4, a2
                  addi         s7, s5, -99
                  remu         a3, s3, gp
1861:             csrrs        s9, 0x340, a0
                  csrrci       gp, 0x340, 21
                  srlw         t3, tp, gp
                  .4byte 0x00100073 # ebreak
                  slti         t5, a2, 262
                  beq          a4, zero, 1885f
                  fence
                  divu         a7, tp, s3
                  mulh         s4, s0, a0
                  csrrs        a4, 0x340, t6
                  fence.i
                  sraiw        s7, ra, 20
                  beq          t5, s1, 1884f
                  rem          s5, t5, a6
                  bgeu         t1, gp, 1895f
                  slt          a6, a6, t4
                  addi         a6, a1, -1664
                  csrrc        a0, 0x340, zero
                  srl          s1, s8, s1
                  auipc        a2, 1031649
                  beq          a7, t4, 1892f
                  divu         s9, gp, a4
                  bgeu         s10, t5, 1888f
1884:             subw         a6, ra, a4
1885:             slti         s9, tp, 1418
                  sll          s6, s9, s3
                  sllw         s0, s5, t6
1888:             slli         s9, sp, 33
                  slliw        t0, a7, 9
                  sub          a3, t4, a1
                  rem          t2, s4, a4
1892:             srai         s0, t1, 15
                  sra          gp, a0, s5
                  srai         s5, a3, 14
1895:             sltiu        s11, t1, -75
                  remuw        a4, s3, s3
                  mulhu        a7, s3, s4
                  mulh         a4, s5, t4
                  slli         s6, s4, 10
                  srai         a6, s10, 22
                  bne          s10, a3, 1909f
                  beq          a2, s0, 1915f
                  csrrsi       a0, 0x340, 5
                  mulhu        a3, a2, ra
                  div          s11, a1, t1
                  addw         t5, t3, s10
                  sltiu        t0, s10, -771
                  div          gp, s6, s4
1909:             csrrw        a2, 0x340, a2
                  and          s0, s5, s9
                  remu         gp, s5, t6
                  srli         s1, s0, 4
                  mulh         t2, t2, t4
                  slti         ra, tp, -67
1915:             nop
                  slliw        a6, sp, 7
                  csrrw        a5, 0x340, zero
                  or           s4, a5, s6
                  slti         a2, t2, -1578
                  sltu         t3, gp, a7
                  andi         a4, a5, 729
                  divuw        a3, s11, t3
                  csrrs        t2, 0x340, a3
                  mulhu        s8, a7, a1
                  bne          a2, a4, 1929f
                  and          t6, s6, t2
                  divuw        t5, s0, a5
                  sraiw        a6, a7, 2
1929:             csrrs        s1, 0x340, zero
                  srl          a5, a2, gp
                  mulh         s8, gp, gp
                  fence.i
                  mulhu        s1, sp, a0
                  divuw        t4, a7, t1
                  csrrw        gp, 0x340, s9
                  sub          a0, t3, s6
                  remu         t4, a1, t2
                  csrrci       s1, 0x340, 19
                  bgeu         a7, tp, 1949f
                  bge          sp, s6, 1952f
                  csrrs        t4, 0x340, s10
                  srli         t4, a5, 63
                  auipc        t3, 782686
                  remu         a0, sp, s9
                  xori         tp, t5, 1948
                  mulhsu       t4, a2, sp
                  divw         a3, a1, t4
                  .4byte 0x00100073 # ebreak
1949:             subw         a5, gp, t2
                  csrrw        a0, 0x340, s2
                  sraiw        a2, t6, 27
1952:             blt          s5, a4, 1972f
                  beq          s5, t6, 1964f
                  csrrci       s1, 0x340, 0
                  add          t3, a7, tp
                  or           t1, t0, s4
                  csrrs        a6, 0x340, zero
                  slti         s1, t1, 1732
                  csrrw        t6, 0x340, a4
                  and          t1, s9, a6
                  sraw         zero, t2, s8
                  mul          s6, a1, sp
                  bltu         a4, a2, 1978f
1964:             csrrsi       a7, 0x340, 20
                  .4byte 0x00100073 # ebreak
                  bge          s5, a5, 1977f
                  auipc        t3, 1047051
                  remw         a2, a4, t6
                  srli         a4, s2, 31
                  rem          s5, a4, ra
                  sra          s7, t4, s8
1972:             sltu         t1, tp, t1
                  beq          t3, a6, 1976f
                  srlw         a0, t0, sp
                  add          a3, s7, a1
1976:             ori          a6, s1, 1599
1977:             nop
1978:             xori         s7, s5, -2040
                  sll          ra, ra, t4
                  mulhu        s7, t5, a3
                  bne          a7, s10, 1982f
1982:             divuw        s10, tp, a0
                  csrrci       s3, 0x340, 15
                  divu         s5, tp, t2
                  srlw         ra, ra, s4
                  la           a5, region_1+137 #start load_store_instr_stream_1
                  sb           t3, -14(a5)
                  la           s5, region_0+32 #start load_store_instr_stream_0
                  lb           s9, -8(a5)
                  sb           tp, -13(a5)
                  sb           s2, -8(a5)
                  lbu          s11, 6(a5)
                  lhu          tp, 8(s5)
                  sb           s4, 12(a5)
                  lbu          a7, 15(s5)
                  lbu          t1, -6(a5)
                  lhu          a3, -13(a5)
                  sb           ra, 5(s5)
                  lhu          s3, 0(s5)
                  lbu          gp, -5(s5)
                  sb           ra, 2(s5)
                  sw           s5, 7(a5) #end load_store_instr_stream_1
                  sb           a2, -6(s5) #end load_store_instr_stream_0
                  csrrsi       t4, 0x340, 0
                  addi         t1, s1, 675
                  srl          s1, a2, sp
                  auipc        t3, 752295
                  csrrc        t2, 0x340, zero
                  sllw         t5, a4, s2
                  subw         t4, a5, s3
                  mulw         a4, a4, tp
                  beq          t1, s4, 2013f
                  srai         s8, s8, 2
                  sllw         t4, a1, a6
                  xori         s7, s1, -303
                  blt          tp, t0, 2009f
                  csrrwi       s6, 0x340, 1
                  sllw         t2, s9, s2
                  slliw        s6, a2, 6
                  addi         t3, t1, 1063
                  csrrc        s4, 0x340, zero
                  subw         a0, s8, t3
                  mulh         s7, a4, s11
                  fence
                  bltu         tp, a1, 2012f
                  srl          s10, s2, a7
2009:             mulw         ra, a4, a2
                  divuw        t1, s9, s3
                  remw         s4, t4, t3
2012:             csrrs        t5, 0x340, zero
2013:             addw         s7, t0, a3
                  or           t1, t1, a4
                  divu         s6, s10, t2
                  xor          s5, s9, tp
                  or           s6, s10, s6
                  addi         s3, s4, -385
                  and          gp, s11, t5
                  sra          s3, s0, t6
                  beq          a7, s10, 2027f
                  csrrc        s10, 0x340, zero
                  csrrc        a0, 0x340, a1
                  addi         s11, a6, 1167
                  .4byte 0x00100073 # ebreak
                  remw         s8, a2, s0
2027:             sraiw        s4, sp, 16
                  remw         t0, s11, a0
                  and          a3, a0, s0
                  mulh         s1, s11, s3
                  bltu         s11, zero, 2036f
                  blt          s11, s3, 2038f
                  xori         s0, s4, 1022
                  bne          t5, tp, 2053f
                  sra          a0, a7, a6
2036:             mul          s7, a6, s3
                  slt          t5, a0, ra
2038:             csrrwi       s1, 0x340, 23
                  csrrs        s3, 0x340, zero
                  fence.i
                  and          s7, t3, a6
                  sra          a2, a0, zero
                  slli         a4, ra, 0
                  csrrw        t4, 0x340, t0
                  nop
                  andi         a7, s9, -1053
                  div          ra, s4, ra
                  blt          zero, t6, 2059f
                  blt          t4, s10, 2060f
                  blt          t3, a0, 2062f
                  ori          s1, s6, -476
                  sra          s6, s9, t2
2053:             csrrsi       s10, 0x340, 0
                  remuw        a0, sp, t3
                  addi         a7, a4, 265
                  srai         s9, a5, 53
                  sraiw        s10, t3, 17
                  srl          tp, s5, t5
2059:             srai         s11, t3, 25
2060:             divw         zero, s11, s8
                  sub          s11, s11, a6
2062:             srai         s6, a2, 12
                  bgeu         s11, s9, 2067f
                  blt          s3, a0, 2079f
                  divuw        a4, s0, sp
                  remw         a6, s6, s9
2067:             and          a4, s8, t6
                  divuw        a4, sp, t1
                  csrrw        t4, 0x340, s5
                  remu         a7, s5, t2
                  csrrsi       t6, 0x340, 28
                  srlw         s0, s1, a1
                  csrrsi       s10, 0x340, 26
                  sraiw        ra, s1, 14
                  lui          s1, 228846
                  srlw         s11, t3, s5
                  mulhsu       s5, ra, s4
                  csrrw        ra, 0x340, s0
2079:             add          gp, t2, zero
                  srliw        a2, a0, 22
                  auipc        s9, 1029723
                  .4byte 0x00100073 # ebreak
                  slti         a5, s8, 1639
                  csrrwi       gp, 0x340, 14
                  sllw         s11, a5, t2
                  csrrc        a3, 0x340, ra
                  sll          a6, s7, a5
                  xori         t5, t0, -1062
                  bgeu         t5, a2, 2099f
                  csrrci       s5, 0x340, 0
                  remw         a4, tp, t1
                  sltiu        a7, a4, 158
                  csrrci       s1, 0x340, 14
                  remu         s4, s8, t4
                  slli         tp, s1, 36
                  slli         s6, a0, 41
                  srlw         t1, zero, a7
                  srlw         gp, a4, s6
2099:             mulw         s5, t6, t0
                  csrrsi       a6, 0x340, 0
                  subw         s8, a2, t1
                  rem          s3, t1, ra
                  nop
                  csrrsi       gp, 0x340, 0
                  slt          tp, s7, t3
                  sraw         s3, s1, a1
                  or           a4, a3, s2
                  csrrwi       t4, 0x340, 9
                  srl          a7, t6, t6
                  srl          t3, s11, s8
                  csrrci       t2, 0x340, 13
                  subw         a2, s2, sp
                  csrrci       a0, 0x340, 0
                  sltiu        gp, t4, -920
                  beq          s11, s11, 2121f
                  mulhsu       s11, gp, gp
                  sraiw        gp, ra, 9
                  addi         a6, s0, -1296
                  slliw        t3, a3, 2
                  mulhu        a6, a2, s8
2121:             mulhu        a0, t4, a4
                  divw         a7, t5, gp
                  bne          s5, ra, 2143f
                  srl          a5, a2, a6
                  andi         a4, a2, -822
                  xori         a4, a7, 63
                  mulh         t6, a7, t1
                  mulhu        s7, ra, t1
                  slli         s11, s8, 5
                  fence.i
                  sraiw        t0, sp, 27
                  mulhsu       s8, a1, sp
                  csrrwi       a7, 0x340, 13
                  mul          a6, s10, t1
                  sraiw        gp, a4, 29
                  fence.i
                  sllw         s1, a3, t5
                  csrrci       s4, 0x340, 0
                  auipc        a0, 521336
                  mulhu        tp, a7, a7
                  nop
                  srlw         t4, s6, a3
2143:             addw         s7, ra, s11
                  mulh         a6, t0, s4
                  sllw         t3, s6, a3
                  addw         t3, t0, s4
                  bge          a0, t2, 2163f
                  slt          tp, a3, s10
                  addiw        s4, a5, 2000
                  auipc        gp, 1045088
                  csrrwi       t2, 0x340, 23
                  addiw        a7, a2, 1037
                  sra          a6, s7, s3
                  andi         ra, s5, -747
                  .4byte 0x00100073 # ebreak
                  mulhsu       t3, t2, s11
                  sltu         t5, t5, t4
                  sltu         s8, a6, gp
                  sra          ra, s3, t4
                  andi         t4, s4, -1043
                  mul          tp, s5, s6
                  srai         a0, tp, 37
2163:             add          t1, gp, t2
                  .4byte 0x00100073 # ebreak
                  and          s5, a6, t3
                  csrrc        s7, 0x340, s2
                  sraiw        zero, ra, 2
                  addiw        s1, a1, -274
                  remu         tp, s4, t0
                  bltu         a7, sp, 2187f
                  add          s11, t1, a4
                  sltiu        a6, s0, -598
                  csrrc        a0, 0x340, zero
                  sraw         tp, s9, s2
                  csrrci       a6, 0x340, 27
                  srli         s8, s1, 39
                  bne          t3, a0, 2197f
                  sra          s10, a5, s1
                  srlw         s6, s8, a3
                  bge          a5, s1, 2188f
                  auipc        a2, 949717
                  csrrw        t0, 0x340, t1
                  bgeu         s9, a0, 2196f
                  mulw         s10, zero, tp
                  mulhsu       a5, sp, t5
                  slliw        tp, a0, 27
2187:             div          s11, s5, a5
2188:             sraw         a7, gp, s3
                  csrrs        t3, 0x340, s9
                  remuw        s10, a1, a5
                  auipc        s6, 774553
                  bge          s2, ra, 2196f
                  sllw         t2, s9, a4
                  lui          a4, 719330
                  srl          s0, t4, s0
2196:             xor          s10, a0, s1
2197:             beq          s4, s7, 2216f
                  auipc        s1, 1026573
                  subw         s7, a1, t6
                  div          t6, a1, gp
                  mulw         t2, s6, a0
                  fence
                  div          a6, s8, s8
                  srai         zero, gp, 38
                  mulhsu       s9, s8, t6
                  nop
                  addiw        a2, s6, 1079
                  addiw        t2, ra, -527
                  sltiu        a6, s5, -2031
                  sraiw        s8, t0, 6
                  addw         a2, s1, s8
                  bltu         s9, a1, 2219f
                  slli         s4, s2, 5
                  mulhsu       a2, a3, s3
                  sltiu        s1, s4, -800
2216:             nop
                  mulhsu       a6, s2, t6
                  xori         t3, s0, -635
2219:             divw         zero, a2, s5
                  mulh         s1, s4, s5
                  srli         t3, s11, 22
                  slli         s7, t6, 58
                  remu         t0, t1, s7
                  slt          tp, tp, s5
                  or           s8, t6, gp
                  csrrw        t1, 0x340, a3
                  csrrw        a3, 0x340, s1
                  addi         s6, t4, 179
                  slti         s5, s8, 1814
                  bgeu         s1, s2, 2233f
                  slli         a2, a0, 57
                  andi         t2, s8, 1373
2233:             andi         s4, a4, 639
                  srliw        a4, t4, 13
                  andi         zero, s4, 316
                  or           s8, a7, t1
                  srliw        a4, t0, 24
                  divu         t1, a2, s4
                  and          t5, gp, s9
                  slti         t6, s11, 1453
                  srai         s11, t6, 22
                  remuw        t3, s5, sp
                  csrrci       zero, 0x340, 0
                  auipc        s3, 637644
                  divw         s11, s9, a4
                  remuw        s11, s7, s9
                  divu         zero, a7, a0
                  srli         s1, sp, 46
                  mulw         a3, a1, t5
                  mul          t4, t2, t4
                  xor          a5, s4, sp
                  sltiu        ra, t1, -647
                  ori          t3, a2, 557
                  .4byte 0x00100073 # ebreak
                  sllw         gp, gp, t4
                  bge          t4, zero, 2262f
                  subw         s9, s3, a0
                  ori          s10, a6, -711
                  sltu         a3, s7, s7
                  slti         s10, s7, -393
                  sraw         a4, s4, s6
2262:             sltiu        s7, t5, 552
                  .4byte 0x00100073 # ebreak
                  sraiw        gp, s1, 12
                  mul          s6, s0, t2
                  mulhsu       t6, a3, s2
                  csrrsi       t5, 0x340, 0
                  remw         tp, s8, s6
                  mul          a5, a4, t3
                  remu         gp, gp, s4
                  csrrw        zero, 0x340, s6
                  subw         s6, s5, a6
                  csrrci       a2, 0x340, 0
                  divu         s6, s7, s7
                  .4byte 0x00100073 # ebreak
                  slli         t2, a7, 13
                  mulw         s10, s10, s2
                  mul          t3, a2, sp
                  rem          s11, a7, zero
                  slti         a4, s8, 2025
                  .4byte 0x00100073 # ebreak
                  auipc        t1, 258861
                  beq          tp, a1, 2284f
2284:             remw         a0, s2, a3
                  add          s8, s3, zero
                  mulhsu       t3, ra, sp
                  csrrc        s3, 0x340, a2
                  remuw        a2, gp, a7
                  sll          s7, s7, s6
                  csrrc        a7, 0x340, zero
                  auipc        s8, 912964
                  slliw        s11, s2, 16
                  csrrwi       s7, 0x340, 13
                  sraiw        a5, s9, 27
                  and          s3, a0, gp
                  and          a6, s9, s5
                  div          s11, t1, s4
                  sltu         s4, s1, s8
                  addi         t4, t0, -1210
                  remu         s7, a6, t6
                  addiw        s1, t0, 34
                  subw         tp, a6, tp
                  srliw        a7, gp, 27
                  mulhsu       s11, s9, s0
                  mulhsu       s1, t6, t5
                  xor          s5, s0, a3
                  rem          a4, s1, t5
                  mulhu        s6, zero, gp
                  csrrci       s6, 0x340, 0
                  fence.i
                  addiw        a0, gp, -1289
                  addiw        s0, s8, 364
                  blt          s1, t3, 2323f
                  sraiw        gp, a6, 25
                  fence.i
                  sraiw        t5, s3, 6
                  and          s9, zero, t3
                  srl          zero, a1, a6
                  sraw         ra, tp, s4
                  srli         s5, s4, 51
sub_3_29:         jal          t4, 21f
0:                jal          t1, 9f
1:                jal          ra, 25f
2:                jal          t1, 22f
3:                jal          ra, 13f
4:                jal          tp, 28f
5:                jal          t4, 27f
6:                jal          ra, 19f
7:                jal          t1, 11f
8:                jal          ra, 3b
9:                jal          t1, 12f
10:               jal          ra, 1b
11:               jal          ra, 15f
12:               jal          t1, 5b
13:               jal          t1, 29f
14:               jal          a6, 20f
15:               jal          ra, 30f
16:               jal          ra, 14b
17:               jal          ra, 8b
18:               jal          a3, 6b
19:               jal          s5, 4b
20:               jal          t5, 24f
21:               jal          t1, 23f
22:               jal          a5, 17b
23:               jal          ra, 26f
24:               jal          a5, 0b
25:               jal          ra, 18b
26:               jal          ra, 10b
27:               jal          t1, 2b
28:               jal          t3, 16b
29:               jal          ra, 7b
30:               slliw        s8, a7, 2
                  mulhu        t2, t2, t3
                  srlw         s11, a2, s0
2323:             xori         s10, t2, -480
                  remu         t6, s11, a6
                  csrrsi       s9, 0x340, 0
                  blt          t0, s0, 2334f
                  mulhsu       t0, a4, t1
                  srlw         tp, s7, s9
                  ori          s11, s11, 1486
                  nop
                  divu         s8, s1, a4
                  sltu         t1, s3, s11
                  addiw        a3, a3, -778
2334:             slliw        t2, s8, 3
                  csrrwi       s5, 0x340, 5
                  bgeu         a1, s3, 2349f
                  addiw        t6, sp, -2034
                  slt          t1, a7, a5
                  slli         t3, a0, 39
                  bge          a0, s4, 2345f
                  xor          t1, t3, s0
                  andi         a0, s9, 382
                  csrrsi       a7, 0x340, 7
                  remu         a0, t0, t5
2345:             add          t4, a6, s10
                  beq          a5, tp, 2347f
2347:             lui          s0, 1048192
                  add          s9, s9, a6
2349:             srai         s0, t3, 28
                  subw         gp, sp, s6
                  srai         t1, tp, 14
                  mulh         s8, s10, t3
                  csrrwi       ra, 0x340, 24
                  bltu         zero, s4, 2358f
                  srl          a0, t5, s9
                  csrrsi       a7, 0x340, 19
                  bltu         s7, t2, 2368f
2358:             mul          a5, zero, s2
                  or           t1, a7, t2
                  srli         a7, ra, 24
                  addiw        s5, zero, 908
                  slt          t2, ra, a2
                  slti         t4, gp, 1417
                  fence.i
                  beq          s1, s1, 2376f
                  mul          a3, t4, t6
                  srai         a6, s1, 23
2368:             addi         a4, s0, -726
                  mulh         a5, s2, s4
                  remu         a4, tp, a6
                  remuw        s0, sp, t4
                  remu         a5, s6, a6
                  mulw         gp, zero, s5
                  mulhu        t5, s7, a5
                  subw         s9, a5, s1
2376:             mulhsu       a4, a7, zero
                  csrrsi       tp, 0x340, 0
                  srliw        s10, s8, 1
                  or           s5, a3, t0
                  bltu         a4, t3, 2391f
                  mul          a2, zero, zero
                  srl          s1, t0, a4
                  bltu         a0, zero, 2386f
                  mulh         s5, s4, s9
                  mulw         t1, a6, s3
2386:             mulh         a5, s3, t0
                  bltu         t5, t1, 2406f
                  mulw         a4, t6, t3
                  addi         a2, gp, -342
                  addiw        s1, a4, -1953
2391:             mul          a0, s2, a0
                  srlw         s8, a5, a3
                  div          a5, ra, s6
                  addi         s11, s7, -517
                  mulhsu       a2, ra, s8
                  divuw        t4, t0, s9
                  xor          a4, t5, s4
                  and          zero, s0, t2
                  sltu         s5, sp, t5
                  srli         s10, s0, 46
                  srai         a6, gp, 17
                  remuw        t0, a2, gp
                  addw         s7, s5, s8
                  .4byte 0x00100073 # ebreak
                  sraiw        s1, a6, 13
2406:             remuw        a7, t1, t5
                  and          t5, sp, t6
                  csrrw        gp, 0x340, a1
                  srl          s8, tp, t4
                  sub          s5, sp, zero
                  divw         t3, t5, s0
                  add          s0, gp, a5
                  addiw        a3, s11, -459
                  csrrsi       t0, 0x340, 26
                  la           t0, region_1+1280 #start riscv_load_store_rand_instr_stream_1
                  lh           a4, 50(t0)
                  nop
                  rem          s10, s2, s8
                  add          t6, a1, s4
                  lbu          t3, -59(t0)
                  sb           s6, -3(t0)
                  slliw        gp, a4, 18
                  lb           s4, -15(t0)
                  srli         gp, a7, 45
                  lbu          s9, -49(t0)
                  lb           s11, -5(t0)
                  andi         a4, a5, 839
                  srliw        s3, t6, 7
                  lbu          s9, 27(t0)
                  sb           s5, 45(t0)
                  divw         a3, t2, a5
                  sb           t0, 8(t0)
                  fence
                  mulhu        a4, s3, sp
                  mulw         s10, tp, s6
                  sltiu        a7, a6, -1244
                  slliw        t6, t5, 31
                  mul          t2, a6, s2
                  sraw         zero, zero, s6
                  or           s10, ra, a6
                  rem          a4, tp, gp
                  slliw        t4, t0, 12
                  sh           s2, -20(t0)
                  lh           s10, -24(t0)
                  auipc        a6, 492173
                  sb           s7, -62(t0)
                  csrrci       s3, 0x340, 10
                  lbu          a6, 58(t0)
                  csrrwi       a6, 0x340, 26
                  lhu          a2, 24(t0)
                  lbu          s5, 53(t0)
                  sw           s11, -52(t0)
                  lh           a7, 16(t0)
                  sb           a0, 23(t0)
                  sh           zero, 54(t0)
                  add          ra, t6, a7
                  lb           t1, 42(t0)
                  lbu          t2, -5(t0)
                  srl          s6, zero, zero
                  sb           s2, 16(t0)
                  mul          s8, gp, t2
                  srai         s7, t3, 8
                  sh           sp, 26(t0)
                  lb           s5, -16(t0)
                  addiw        t5, zero, -109
                  sub          tp, s5, ra
                  lbu          s9, -17(t0)
                  lh           s4, -20(t0)
                  lbu          t5, -15(t0) #end riscv_load_store_rand_instr_stream_1
                  divu         s3, a6, s8
                  csrrsi       s9, 0x340, 0
                  slti         s11, s11, 1270
                  sraw         s0, s4, t6
                  mulhsu       ra, t5, s7
                  ori          s1, s11, -2021
                  addw         a3, t1, a7
                  ori          s5, tp, -737
                  sraw         ra, gp, t3
                  and          s4, sp, s10
                  bne          s10, s9, 2444f
                  remw         a2, tp, s10
                  andi         s1, tp, -543
                  csrrwi       s1, 0x340, 27
                  mul          s5, a3, s1
                  sltiu        s7, sp, -1321
                  beq          a2, gp, 2451f
                  fence.i
                  slt          ra, sp, s3
                  csrrs        s10, 0x340, zero
                  divuw        a3, a2, t4
                  fence.i
                  mulhsu       s8, s7, a1
                  beq          s8, t2, 2458f
                  divw         t3, tp, zero
                  sllw         a3, a5, t4
                  addi         zero, ra, -1724
                  addi         a6, a3, 1107
                  mulhsu       a2, s11, sp
2444:             mulhu        ra, zero, sp
                  slt          a2, s8, s4
                  csrrw        a7, 0x340, t4
                  addw         s8, s11, t4
                  slli         s3, a4, 39
                  slt          t1, s4, s6
                  divuw        zero, ra, s8
2451:             csrrsi       t5, 0x340, 15
                  sra          a5, t1, s5
                  bgeu         sp, s2, 2464f
                  sra          s9, s10, t6
                  nop
                  bge          s9, a4, 2472f
                  mulhsu       zero, t6, s5
2458:             slliw        a3, s11, 18
                  remuw        a4, a0, t3
                  bltu         a6, a2, 2466f
                  bgeu         s5, a0, 2462f
2462:             srai         s6, tp, 38
                  sra          t5, s9, sp
2464:             mulw         a2, t3, s9
                  csrrs        a3, 0x340, zero
2466:             addi         a0, s10, -335
                  addi         a2, zero, 295
                  beq          s11, a1, 2474f
                  mulhu        s1, s9, s8
                  mulw         s8, s10, sp
                  .4byte 0x00100073 # ebreak
2472:             divw         s6, a5, t5
                  ori          s5, tp, -139
2474:             slti         t3, s1, 1620
                  rem          a7, tp, a7
                  blt          s7, a1, 2482f
                  srlw         s3, s1, a3
                  auipc        t1, 847098
                  sub          zero, s10, s2
                  remu         a4, a1, s5
                  slt          zero, a3, gp
2482:             bgeu         s1, t3, 2486f
                  mulhsu       s11, s9, gp
                  bge          t4, t0, 2490f
                  mulhsu       t3, a1, s2
2486:             and          gp, s1, a1
                  csrrc        a0, 0x340, s1
                  divu         a2, s2, s7
                  addi         s10, t5, 640
2490:             remw         a6, t2, s8
                  addw         s10, t3, a6
                  blt          s11, s7, 2507f
                  bne          t2, ra, 2508f
                  sllw         s7, zero, t4
                  mulhu        s9, zero, a0
                  sraw         s10, a6, s7
                  div          s11, t0, s10
                  bltu         s0, s4, 2510f
                  sra          s8, t6, a2
                  nop
                  ori          gp, zero, -5
                  mulw         zero, t4, t6
                  srli         a4, s2, 12
                  sra          t3, a2, s6
                  rem          s0, zero, s0
                  srli         s0, t4, 2
2507:             remw         gp, t4, s5
2508:             slli         zero, s5, 46
                  divu         s10, t6, t0
2510:             andi         s1, t2, 713
                  sltiu        s5, gp, 1229
                  sub          tp, a5, s6
                  .4byte 0x00100073 # ebreak
                  sub          a7, a3, t0
                  srliw        a2, s4, 28
                  csrrs        t1, 0x340, t0
                  subw         a6, t2, s11
                  fence.i
                  bge          a0, s11, 2536f
                  slliw        gp, s7, 18
                  bge          t6, s1, 2526f
                  divw         t3, a4, s8
                  or           a0, a0, a1
                  srlw         t4, a1, t0
                  bge          a3, t4, 2544f
2526:             srlw         gp, a1, a7
                  lui          t0, 783358
                  sllw         a7, a2, a3
                  remw         s1, s8, t2
                  xor          s0, s5, a0
                  sraiw        s8, a1, 25
                  rem          s8, gp, t0
                  sll          zero, a3, ra
                  divuw        a5, s0, t2
                  csrrwi       s0, 0x340, 11
2536:             xori         ra, s6, -555
                  srai         t2, t0, 15
                  .4byte 0x00100073 # ebreak
                  fence
                  addw         s0, s3, a2
                  xor          t5, s6, ra
                  remw         s3, s1, s3
                  addw         s4, sp, zero
2544:             mulh         zero, a0, s5
                  andi         a6, zero, -1151
                  sll          a3, s4, tp
                  sraw         s9, s2, s0
                  mulw         s1, t6, s10
                  la           s11, region_1+1481 #start load_store_instr_stream_1
                  la           a0, region_1+879 #start load_store_instr_stream_3
                  la           s3, region_1+1045 #start load_store_instr_stream_2
                  lb           t3, -796(a0)
                  la           t1, region_1+1040 #start load_store_instr_stream_0
                  lbu          s5, 69(s11)
                  lhu          s1, -699(a0)
                  sb           s0, 224(s11)
                  sb           a6, -12(t1)
                  lbu          a7, 5(t1)
                  sb           s3, 15(t1)
                  lb           a4, -15(t1)
                  sb           zero, -106(s11)
                  sh           t3, 189(s11)
                  sh           s5, 47(s11)
                  lwu          ra, 255(s11)
                  lb           s7, 616(a0)
                  lwu          s7, 0(t1)
                  lhu          a3, -665(a0)
                  sb           s10, 376(a0)
                  lbu          gp, 218(s3)
                  lbu          t6, -404(a0)
                  sh           s3, 213(s11)
                  lh           t0, 861(a0)
                  lw           tp, 927(s3)
                  lb           t5, 11(t1)
                  lbu          t0, -15(t1)
                  lh           s9, -10(t1)
                  lbu          t3, -118(s11)
                  lhu          s10, 223(s3)
                  lbu          a6, 701(s3)
                  lh           a2, 6(t1)
                  lb           s9, 232(s3) #end load_store_instr_stream_2
                  sh           s1, 215(a0) #end load_store_instr_stream_3
                  lbu          s8, 40(s11) #end load_store_instr_stream_1
                  ld           a4, 16(t1) #end load_store_instr_stream_0
                  remuw        t1, s11, t3
                  sltu         s10, t1, t6
                  beq          t3, a1, 2554f
                  sraiw        a4, s3, 24
                  or           s0, a6, sp
2554:             csrrci       s3, 0x340, 0
                  rem          s10, t3, s4
                  csrrs        a7, 0x340, zero
                  srliw        s0, s0, 29
                  auipc        a7, 850418
                  slliw        s3, t1, 12
                  remw         s5, a2, s11
                  fence
                  nop
                  lui          s9, 1039376
                  fence
                  addw         s11, s5, sp
                  andi         t6, zero, 1637
                  or           s3, a2, gp
                  sra          t4, s4, s2
                  csrrc        t6, 0x340, a4
                  sltiu        a5, t4, -895
                  mulw         a0, a5, zero
                  blt          t0, a7, 2579f
                  remw         s6, a6, a7
                  beq          ra, s0, 2580f
                  csrrci       s8, 0x340, 23
                  csrrc        t2, 0x340, zero
                  or           a2, a1, t2
                  mulw         s11, s4, s10
2579:             slliw        a2, a0, 5
2580:             sraw         t0, a0, s9
                  andi         s8, sp, 1644
                  remw         a6, t4, s10
                  .4byte 0x00100073 # ebreak
                  sra          s11, t2, s0
                  addi         t4, ra, -777
                  and          s0, sp, s8
                  slli         s7, s8, 5
                  bge          s7, s7, 2603f
                  nop
                  xor          t6, s0, t3
                  auipc        s3, 1030717
                  mulhu        s4, sp, a7
                  csrrci       t6, 0x340, 0
                  slli         s10, s2, 46
                  csrrsi       s6, 0x340, 0
                  csrrwi       s6, 0x340, 1
                  divuw        a7, t6, s4
                  lui          s5, 809654
                  subw         t2, t3, s7
                  sllw         t2, tp, s7
                  add          a3, s8, a6
                  lui          gp, 847882
2603:             sub          s8, a5, tp
                  remuw        a3, gp, t4
                  addiw        s1, tp, 418
                  slt          s10, a4, zero
                  srli         t6, s4, 6
                  sltu         s10, s1, ra
                  addw         t0, s11, a3
                  srliw        ra, t4, 0
                  slli         ra, a2, 2
                  bge          t5, t5, 2618f
                  divw         a3, ra, sp
                  divw         t1, a0, a2
                  divu         t2, zero, s8
                  and          s5, t6, a0
                  remw         s10, t6, t1
2618:             blt          a4, a2, 2623f
                  bltu         s1, s9, 2624f
                  mulh         s6, a0, zero
                  fence.i
                  srliw        t1, t3, 24
2623:             lui          a7, 1046624
2624:             srlw         t4, a7, a4
                  mulw         a6, s10, a5
                  remu         a6, t1, a4
                  csrrwi       gp, 0x340, 12
                  mulw         a7, gp, gp
                  srl          a7, t2, t4
                  andi         a6, s3, -1321
                  bne          a3, s5, 2642f
                  auipc        s4, 883792
                  beq          t5, s10, 2653f
                  sllw         s0, s7, zero
                  ori          t3, t2, 1179
                  sraw         a7, zero, s5
                  sra          t3, s4, s4
                  mulhsu       a2, s4, s1
                  slt          s4, s0, s10
                  remuw        t3, t6, zero
                  csrrwi       a4, 0x340, 12
2642:             rem          s6, t2, s4
                  lui          s6, 1028590
                  remu         s0, zero, s6
                  mulh         a3, zero, t5
                  bgeu         sp, s6, 2657f
                  blt          t2, s5, 2648f
2648:             fence
                  divw         s8, s9, a6
                  xor          zero, a5, gp
                  bltu         zero, a0, 2662f
                  bge          s1, t4, 2662f
2653:             srl          s8, a0, a6
                  xori         s0, a7, -1250
                  subw         a4, t2, t0
                  srai         a7, s2, 42
2657:             sraiw        gp, gp, 3
                  remuw        s4, s10, t4
                  csrrc        s7, 0x340, a2
                  add          t4, a3, s9
                  sra          a3, t6, gp
2662:             bltu         a4, a0, 2681f
                  sltiu        a3, sp, 204
                  csrrwi       tp, 0x340, 9
                  xor          t1, s3, s2
                  remuw        s3, t5, sp
                  blt          s4, t3, 2675f
                  divw         tp, s11, a5
                  xor          s8, t0, t0
                  srl          a7, a3, s10
                  divuw        s9, s1, zero
                  sub          ra, s6, s7
                  sltiu        t2, t3, 1033
                  and          t3, a4, a0
2675:             csrrs        a7, 0x340, zero
                  slti         a5, a3, -1127
                  csrrs        s1, 0x340, s10
                  .4byte 0x00100073 # ebreak
                  srai         s4, tp, 34
                  csrrc        a7, 0x340, zero
2681:             and          a2, s9, s10
                  sraiw        ra, a3, 12
                  blt          a0, s10, 2696f
                  and          t1, a4, s1
                  sllw         s8, zero, t2
                  sll          t3, s11, s2
                  bgeu         t0, t0, 2693f
                  xor          s5, a1, s10
                  sll          s7, s2, s2
                  sltu         s7, t5, a3
                  auipc        gp, 179023
                  srlw         a3, ra, a5
2693:             divu         a0, s4, a4
                  mulh         a6, a7, sp
                  csrrs        t5, 0x340, t1
2696:             beq          s7, s8, 2702f
                  bge          t0, s0, 2700f
                  mulw         s8, t6, s0
                  divu         ra, ra, s10
2700:             bgeu         a0, a2, 2720f
                  add          a7, zero, ra
2702:             lui          s6, 393169
                  srliw        t0, ra, 9
                  andi         t5, a4, -1798
                  divuw        s5, a1, s9
                  auipc        ra, 1023698
                  mulh         t5, s6, s2
                  andi         t4, a1, 905
                  auipc        zero, 900510
                  mulhu        s5, zero, s0
                  addiw        t2, t5, -398
                  .4byte 0x00100073 # ebreak
                  auipc        s10, 914023
                  divu         s9, a3, t0
                  fence
                  sraiw        a3, a5, 20
                  remuw        s10, t0, s1
                  remu         ra, s2, ra
                  bne          s8, s1, 2722f
2720:             divw         gp, a1, t2
                  rem          ra, a2, gp
2722:             srliw        s8, a2, 11
                  add          t5, gp, s5
                  mulhu        s0, s9, ra
                  sraiw        s10, s5, 19
                  remu         t3, s7, gp
                  mul          t2, s5, t4
                  mulhsu       t6, s9, tp
                  addi         s0, a2, -1992
                  add          a6, s8, s5
                  divuw        t6, s11, s1
                  slt          a7, s8, t1
                  divuw        a6, t1, s2
                  xor          zero, s7, s4
                  mulhsu       ra, t5, t4
                  csrrs        t0, 0x340, s11
                  sll          t3, zero, a7
                  andi         t0, s7, 265
                  fence
                  addi         gp, s5, -1000
                  rem          s1, s9, s10
                  sllw         a7, s5, t6
                  srliw        s8, t6, 2
                  fence.i
                  sra          a7, t0, t2
                  bltu         t6, t2, 2765f
                  .4byte 0x00100073 # ebreak
                  srli         s3, s4, 25
                  sra          s6, s5, s8
                  srlw         a7, s10, s7
                  blt          a7, s5, 2763f
                  sub          a5, t3, s1
                  mulw         t3, gp, sp
                  sraw         zero, t0, s6
                  sraw         s11, s8, s2
                  slti         a6, s3, 1456
                  subw         s7, t5, zero
                  remuw        t2, zero, s11
                  sra          a6, s5, a6
                  mulh         t0, a6, gp
                  bge          a0, s5, 2778f
                  csrrsi       s1, 0x340, 0
2763:             sll          a3, t6, a3
                  csrrsi       ra, 0x340, 0
2765:             div          a4, s1, t1
                  addiw        a6, sp, 1283
                  sllw         s5, s2, s11
                  add          s0, a0, a1
                  srli         s8, ra, 36
                  ori          s9, ra, -1752
                  beq          s11, s5, 2775f
                  csrrc        t4, 0x340, s0
                  csrrwi       gp, 0x340, 6
                  sraiw        t2, t0, 31
2775:             srli         t1, t6, 42
                  csrrs        ra, 0x340, zero
                  nop
2778:             fence.i
                  addw         t4, t1, a3
                  bge          t5, gp, 2784f
                  remu         a4, s8, tp
                  lui          t4, 687223
                  addi         t3, ra, 360
2784:             mul          s0, a0, gp
                  divw         s4, s10, s9
                  beq          tp, zero, 2793f
                  srai         a3, s4, 5
                  fence.i
                  mulw         t1, t2, s0
                  sltu         t4, a5, s1
                  bne          t3, t1, 2802f
                  csrrwi       t3, 0x340, 22
2793:             mulhsu       ra, t4, a5
                  srl          t1, t3, t5
                  remuw        s6, t2, t6
                  csrrci       a4, 0x340, 12
                  bltu         t0, s10, 2816f
                  rem          gp, s3, t3
                  slli         s3, gp, 25
                  bgeu         ra, t0, 2816f
                  sraw         t3, ra, s2
2802:             fence.i
                  blt          t2, s0, 2818f
                  csrrwi       a5, 0x340, 16
                  csrrw        t3, 0x340, s5
                  xor          a4, s11, a5
                  fence
                  divw         s8, t2, a7
                  beq          t6, t2, 2810f
2810:             remw         a5, s9, t3
                  auipc        s10, 895786
                  remw         a3, a7, s6
                  or           ra, a1, a0
                  mul          t6, t5, a7
                  xor          a2, s10, a0
2816:             mulw         s8, s11, t6
                  divw         t1, t4, s9
2818:             mulhu        t6, a2, s3
                  lui          gp, 708634
                  nop
                  and          t1, s6, t1
                  slti         a6, tp, 901
                  remuw        s10, tp, t5
                  subw         gp, s7, s0
                  slli         a2, s3, 2
                  sra          t0, a3, t5
                  csrrsi       t6, 0x340, 23
                  mulhsu       zero, tp, tp
                  sraw         a5, zero, tp
                  beq          s6, ra, 2849f
                  mulhsu       s10, s6, a3
                  csrrwi       a6, 0x340, 0
                  csrrw        a2, 0x340, s4
                  nop
                  remu         a0, tp, zero
                  sraiw        a0, t6, 26
                  srli         gp, t2, 44
                  add          t6, s0, s7
                  slt          a4, a6, a5
                  addi         s0, s2, -921
                  addiw        s7, a6, -1853
                  sra          s11, a0, s8
                  sub          s10, tp, s5
                  sltu         a5, s6, a1
                  csrrsi       s3, 0x340, 0
                  or           s4, a4, s3
                  slti         s8, t5, -1434
                  csrrw        s10, 0x340, t2
2849:             mulw         t4, s6, s9
                  or           s10, s1, a3
                  srli         s0, s1, 52
                  remu         s8, sp, a4
                  bgeu         s1, ra, 2869f
                  andi         t1, sp, 1183
                  sra          a4, t4, a7
                  sraiw        gp, s7, 15
                  mulh         a3, a0, s0
                  fence.i
                  divw         a4, a0, t5
                  srl          t6, s4, zero
                  bne          t3, a6, 2876f
                  auipc        t1, 513792
                  sltu         t0, tp, a1
                  bltu         gp, t4, 2865f
2865:             or           gp, s5, s1
                  subw         s9, s5, a5
                  ori          t6, a7, 1306
                  sllw         a5, ra, t3
2869:             bne          s3, t4, 2875f
                  xor          s1, a7, tp
                  remuw        a3, t4, a5
                  mulhu        a4, t3, a1
                  srai         t3, a4, 17
                  subw         tp, ra, s8
2875:             mulh         s0, s1, ra
2876:             add          t6, s7, a5
                  srlw         s10, zero, s2
                  sllw         a7, s6, zero
                  mulw         s9, s5, s10
                  xor          t1, zero, a3
                  sraiw        s5, s11, 3
                  csrrw        s1, 0x340, a1
                  srlw         tp, s11, a1
                  slti         s0, t0, -581
                  lui          t1, 744067
                  mulhsu       a6, t2, s6
                  addiw        s4, t3, 958
                  sllw         s5, t6, t1
                  bge          s6, t6, 2895f
                  subw         a3, t5, t6
                  mul          a0, a1, a0
                  srliw        s9, t1, 15
                  addiw        s1, s6, 1453
                  bne          sp, sp, 2905f
2895:             mulw         a4, s9, s2
                  ori          t6, s2, -1841
                  divw         s1, zero, tp
                  bgeu         s8, s7, 2917f
                  rem          a3, gp, s6
                  or           s10, a7, t0
                  divw         a3, s6, sp
                  lui          zero, 764176
                  sub          s11, t4, a5
                  srl          t3, ra, t5
2905:             slli         s8, a5, 49
                  div          t4, t6, s11
                  sllw         tp, tp, a6
                  or           s11, s6, s6
                  or           a7, a2, a3
                  divw         zero, gp, a0
                  sltiu        t3, t2, -496
                  mul          s9, zero, t6
                  sltu         s9, s2, a0
                  bltu         t3, a7, 2929f
                  sub          t5, s6, s2
                  slli         s10, a0, 59
2917:             sllw         ra, s6, t2
                  bge          s9, s5, 2921f
                  srli         a5, gp, 50
                  div          a2, a4, a2
2921:             remw         t2, t0, s7
                  xor          s5, a1, a7
                  srlw         s5, s11, a7
                  fence
                  add          zero, ra, t0
                  sra          a2, t3, a6
                  csrrc        t4, 0x340, s5
                  mulh         gp, s7, s9
2929:             lui          a2, 1010384
                  sllw         gp, t5, t4
                  srliw        s8, t3, 1
                  srli         s7, sp, 3
                  mulhu        t0, s9, t5
                  csrrsi       zero, 0x340, 18
                  div          a0, a1, a7
                  addi         gp, t2, -1575
                  div          a3, t4, a1
                  sltu         gp, t6, s0
                  srli         a5, t4, 8
                  srli         s6, t5, 50
                  or           a5, a6, tp
                  slti         t6, s11, -1381
                  csrrs        a6, 0x340, zero
                  beq          a6, sp, 2945f
2945:             fence.i
                  bge          s6, s8, 2950f
                  addiw        zero, t5, -959
                  div          tp, s3, s11
                  sraw         tp, zero, t2
2950:             addiw        t5, s11, 1516
                  srai         t4, zero, 3
                  rem          s1, a2, s5
                  slti         t1, t5, 161
                  bne          t2, s9, 2964f
                  add          a0, a3, s5
                  sltiu        t0, s7, 1763
                  srai         zero, s10, 2
                  srai         t2, t5, 50
                  sra          tp, s2, t6
                  srlw         a7, s3, t0
                  csrrci       s8, 0x340, 0
                  bne          s5, s0, 2975f
                  mulhu        t6, t3, tp
2964:             mul          s10, s4, t3
                  srai         tp, s5, 10
                  xori         a3, a1, 1327
                  csrrsi       t4, 0x340, 0
                  ori          s8, t0, -540
                  remuw        t6, a5, tp
                  blt          t3, s6, 2990f
                  fence
                  divw         s11, tp, a5
                  srlw         s0, gp, a3
                  fence
2975:             addiw        t3, a4, 248
                  nop
                  auipc        s6, 913314
                  csrrsi       a4, 0x340, 17
                  fence.i
                  remuw        t4, a6, s2
                  and          s8, s3, s9
                  xori         t3, s11, 1230
                  mulw         t2, a7, gp
                  divu         gp, gp, t0
                  la           t5, region_0+864 #start riscv_load_store_hazard_instr_stream_1
                  lhu          s7, 8(t5)
                  divu         a0, a1, s2
                  lwu          a5, 8(t5)
                  mulhu        t3, a7, t5
                  lh           zero, 8(t5)
                  lb           s7, 8(t5)
                  lw           gp, 8(t5)
                  csrrwi       t6, 0x340, 20
                  lw           a4, -4(t5)
                  lui          s11, 476897
                  lbu          t1, -4(t5)
                  lbu          zero, 11(t5)
                  lbu          s9, 11(t5)
                  sb           ra, 11(t5)
                  lb           t0, 11(t5)
                  lb           t0, 11(t5)
                  lb           t4, 11(t5)
                  lbu          a2, 11(t5)
                  lbu          s5, 11(t5)
                  lbu          s3, -1(t5)
                  sb           a5, -1(t5)
                  sb           a4, -1(t5)
                  lhu          a5, -14(t5)
                  lbu          s4, -1(t5) #end riscv_load_store_hazard_instr_stream_1
                  or           a3, t2, s9
                  .4byte 0x00100073 # ebreak
                  bne          t0, t5, 2992f
                  sltu         s4, s7, s0
                  addw         a3, a0, s1
2990:             csrrs        t0, 0x340, zero
                  sra          a3, t2, s10
2992:             mul          a0, s6, s8
                  slti         t5, t0, 1058
                  csrrw        t0, 0x340, t2
                  sub          a0, t4, t1
                  bltu         s4, sp, 3013f
                  bgeu         t1, s2, 3005f
                  slliw        s6, s9, 20
                  div          s11, a2, t1
                  rem          s4, t5, a6
                  addi         t3, s0, -1281
                  divuw        a3, a0, sp
                  rem          zero, a4, a4
                  blt          sp, t0, 3008f
3005:             andi         a2, s1, 1512
                  addw         s1, s4, s5
                  sraw         a2, a3, a5
3008:             nop
                  addw         s11, a6, s1
                  subw         t0, s3, gp
                  sllw         zero, a4, s5
                  sltiu        s10, t0, 1056
3013:             sub          t5, s4, a5
                  srl          t6, s3, s11
                  csrrsi       gp, 0x340, 0
                  fence
                  slti         s0, s10, 1199
                  sll          t4, a0, s6
                  remuw        s1, t5, t1
                  addiw        ra, s11, 955
                  subw         a7, sp, a1
                  slti         a7, tp, 1837
                  beq          a4, a4, 3035f
                  divuw        s11, tp, s7
                  auipc        a3, 947185
                  xor          s8, t3, s10
                  srli         t0, s5, 12
                  sraiw        a7, a5, 24
                  divu         s0, s5, s5
                  sub          t5, a2, gp
                  csrrci       s6, 0x340, 26
                  divu         s11, s8, t1
                  srai         s6, a7, 19
                  fence
3035:             mulhsu       gp, a6, s4
                  rem          a2, t3, t4
                  sraw         t4, s5, t2
                  remw         a4, s1, a0
                  slt          zero, a3, t0
                  mul          s10, zero, t6
                  ori          t3, s11, -469
                  sraw         a7, t5, s6
                  srl          a6, a2, ra
                  bltu         tp, s5, 3055f
                  srl          gp, s11, tp
                  .4byte 0x00100073 # ebreak
                  blt          s9, a3, 3058f
                  addiw        zero, s7, 1459
                  and          s1, gp, tp
                  nop
                  sllw         tp, s4, t6
                  mulw         s3, s0, t4
                  sltiu        a5, a7, -542
                  remu         t0, t6, a3
3055:             sll          t2, a4, s2
                  srliw        t4, s3, 27
                  csrrsi       t0, 0x340, 0
3058:             beq          t4, s10, 3065f
                  csrrwi       a7, 0x340, 21
                  sltu         t2, a6, t5
                  csrrsi       t5, 0x340, 12
                  mulhsu       s0, s1, a5
                  mulhsu       s3, s8, a4
                  sllw         t2, s3, a2
3065:             mulhu        t5, s11, zero
                  div          s5, a3, s5
                  rem          s7, s6, s4
                  addi         a0, tp, 902
                  mulhsu       s4, t5, a5
                  srlw         s4, t2, a4
                  nop
                  srli         a5, zero, 19
                  bne          t5, a7, 3076f
                  csrrsi       s7, 0x340, 0
                  divw         s10, tp, a2
3076:             or           ra, s8, s8
                  srliw        s11, s8, 26
                  slli         t3, s7, 32
                  bltu         t3, tp, 3085f
                  divuw        t6, a2, s1
                  sltu         s4, a5, gp
                  lui          s11, 1011217
                  sub          t3, a6, a6
                  bgeu         tp, s11, 3103f
3085:             csrrwi       s6, 0x340, 3
                  csrrsi       t2, 0x340, 28
                  csrrs        t5, 0x340, s10
                  bne          s6, s8, 3099f
                  ori          t6, s10, 1105
                  fence.i
                  bne          t3, ra, 3111f
                  mulh         s4, a5, t2
                  bltu         s5, s4, 3098f
                  csrrwi       a7, 0x340, 11
                  srai         s3, a0, 27
                  sra          s1, t0, sp
                  divuw        a7, zero, t3
3098:             divu         t3, a1, s5
3099:             remu         s10, a4, a2
                  sraw         ra, a1, a6
                  srli         a7, s4, 0
                  bne          a3, s8, 3108f
3103:             sraiw        t3, a3, 4
                  divw         t6, a0, s5
                  srl          a7, t4, a2
                  csrrwi       a4, 0x340, 29
                  or           a6, tp, s9
3108:             csrrs        a3, 0x340, s5
                  lui          s8, 1026617
                  srliw        s4, s4, 20
3111:             xori         a3, s4, 1804
                  srliw        a3, a4, 0
                  srli         s0, s9, 54
                  sltiu        s11, s10, -496
                  sltiu        s3, tp, 1053
                  blt          s1, s10, 3127f
                  mulh         t0, s7, s3
                  blt          s11, t3, 3119f
3119:             xor          t0, a1, s0
                  mulh         s9, a1, t0
                  and          s6, s3, sp
                  auipc        zero, 1047084
                  xori         a4, a6, -453
                  sub          s4, s7, s5
                  add          a2, s7, t0
                  subw         s5, a2, a3
3127:             divuw        a5, s11, t5
                  sllw         t5, zero, a0
                  .4byte 0x00100073 # ebreak
                  srl          a5, t2, sp
                  mulhsu       zero, s5, a5
                  .4byte 0x00100073 # ebreak
                  csrrw        s1, 0x340, s8
                  csrrc        a4, 0x340, zero
                  sraw         t1, zero, s10
                  csrrs        s0, 0x340, zero
                  divu         a2, tp, gp
                  mulhu        s1, s4, zero
                  addw         s8, s8, a2
                  bne          t0, ra, 3146f
                  slt          t0, zero, a3
                  srai         t4, zero, 60
                  bne          s1, s5, 3147f
                  srl          s9, t6, a5
                  csrrs        t5, 0x340, zero
3146:             mulhu        s6, s9, gp
3147:             andi         s9, t1, -1041
                  subw         t0, tp, zero
                  addi         s8, t0, 96
                  bne          a4, a5, 3169f
                  bgeu         a7, t4, 3155f
                  addiw        zero, t5, 1490
                  bge          s9, a7, 3172f
                  csrrci       a7, 0x340, 0
3155:             mulh         gp, a6, zero
                  .4byte 0x00100073 # ebreak
                  slt          a5, s6, s4
                  slliw        s8, s9, 19
                  slt          s1, tp, tp
                  mulhsu       t5, s11, zero
                  divuw        t6, s4, t3
                  mulw         s3, s8, s8
                  sltiu        s5, a1, 1042
                  addi         s10, a3, -476
                  sraiw        a2, a4, 6
                  csrrs        t6, 0x340, a0
                  nop
                  add          t6, s0, zero
3169:             csrrw        t2, 0x340, s9
                  divu         s8, a0, a0
                  divu         zero, ra, t6
3172:             beq          t2, sp, 3191f
                  divu         s3, t1, s6
                  srlw         t5, zero, s10
                  mulw         s4, gp, s0
                  mulhsu       tp, s3, a3
                  remuw        t1, s11, s10
                  sraiw        s3, tp, 17
                  div          s0, s5, s7
                  csrrs        s5, 0x340, s10
                  mulhsu       a2, s9, s2
                  rem          t0, t5, t3
                  slti         a5, t3, -1023
                  bltu         a0, a4, 3190f
                  xor          a3, s7, t2
                  fence.i
                  auipc        a4, 714922
                  xori         s9, t6, -355
                  sll          a0, t4, t4
3190:             divw         zero, s2, tp
3191:             addw         s11, s4, a7
                  bltu         a1, a0, 3199f
                  add          s9, a0, a5
                  csrrc        t3, 0x340, s8
                  div          t0, s4, s0
                  remuw        t5, a3, s2
                  srliw        t2, t2, 5
                  and          t3, a2, s1
3199:             sraiw        s1, s5, 7
                  div          s8, s10, s4
                  csrrsi       s11, 0x340, 28
                  remu         a7, a0, t1
                  slti         s1, zero, -1033
                  fence
                  andi         s9, t0, -961
                  slliw        s8, s9, 7
                  bne          a2, a0, 3215f
                  csrrsi       t5, 0x340, 0
                  or           s11, zero, a3
                  fence.i
                  mulh         a5, t2, a3
                  csrrw        ra, 0x340, gp
                  slti         t0, s11, -892
                  slli         s9, s6, 2
3215:             sltu         s7, s4, s8
                  mulw         s6, s10, s0
                  srl          a5, s4, gp
                  fence
                  xor          s7, tp, gp
                  mul          tp, t0, s4
                  csrrw        a3, 0x340, a0
                  lui          a6, 449938
                  andi         t2, a4, -814
                  srlw         a4, s6, a2
                  beq          s5, a4, 3230f
                  remu         t0, s3, t0
                  divw         a0, t3, t3
                  divw         a7, s4, a0
                  sltiu        a6, t2, -1253
3230:             csrrci       s5, 0x340, 0
                  csrrw        t3, 0x340, s5
                  slli         s8, s2, 16
                  auipc        t5, 1013313
                  fence.i
                  sllw         a2, a5, t3
                  blt          s0, t6, 3251f
                  divw         a3, s1, tp
                  bge          s4, s7, 3249f
                  slt          zero, tp, s0
                  lui          zero, 433593
                  sub          a4, t5, a6
                  sll          s8, t4, t6
                  divw         s9, s9, a7
                  add          a5, a5, a0
                  slliw        s5, gp, 26
                  sra          a0, s11, tp
                  and          t2, a5, t4
                  bge          s5, s0, 3259f
3249:             add          a3, s3, t5
                  slt          s7, zero, s11
3251:             slt          tp, a5, a1
                  mulw         t4, t2, s1
                  auipc        a3, 1040509
                  fence
                  divu         t4, t3, gp
                  add          s5, a5, t1
                  slli         a7, s10, 13
                  mul          s0, s7, gp
3259:             ori          a6, t1, -544
                  mul          tp, s7, a6
                  rem          t3, s11, a6
                  and          s7, a6, a1
                  sllw         s0, s3, t0
                  addi         t3, t3, 324
                  bltu         t6, s1, 3275f
                  bge          a1, s4, 3277f
                  divuw        t2, s2, s3
                  srai         s6, gp, 27
                  sltu         s7, s5, sp
                  .4byte 0x00100073 # ebreak
                  divu         a5, sp, t6
                  addiw        t3, a1, -756
                  csrrw        ra, 0x340, s5
                  rem          t2, a4, a4
3275:             addi         s7, t0, -122
                  remw         s8, a7, a6
3277:             and          a0, zero, s1
                  sub          a2, t4, s0
                  bne          zero, t3, 3285f
                  blt          a2, t5, 3285f
                  srliw        s5, a1, 1
                  andi         a2, s6, -530
                  sltiu        a3, t6, 1301
                  csrrw        a2, 0x340, gp
3285:             slti         s6, s7, -1948
                  remw         a3, sp, s4
                  srlw         a7, s1, s9
                  slti         s8, s0, -665
                  mulhu        gp, a5, t6
                  csrrwi       s8, 0x340, 6
                  addiw        a5, gp, -1876
                  mulw         zero, s5, zero
                  beq          zero, zero, 3294f
3294:             subw         a3, s0, a4
                  or           s11, t6, t3
                  addw         s1, s4, a5
                  slti         s4, gp, 1592
                  sltu         a7, s6, s9
                  rem          t1, s8, tp
                  sub          a0, s4, s8
                  remw         gp, t6, s0
                  fence
                  bgeu         s9, s2, 3320f
                  sltu         a5, t4, s0
                  srai         t1, s3, 48
                  andi         t5, t4, 1068
                  or           s6, s8, tp
                  srli         tp, sp, 5
                  csrrci       a0, 0x340, 23
                  sra          t0, gp, t1
                  sll          a4, s7, s5
                  remu         s11, a5, t1
                  auipc        s6, 260646
                  addiw        a3, s5, 2025
                  remuw        a0, s0, a3
                  remu         s6, t1, s11
                  srlw         a6, s2, a7
                  sub          s11, tp, t0
                  xor          s9, s3, s1
3320:             srliw        a7, s3, 22
                  remw         t4, t1, t5
                  divuw        t4, ra, s3
                  bne          a0, s1, 3343f
                  srlw         s6, ra, s2
                  mulw         s11, s10, t6
                  sltiu        ra, t0, 1682
                  mulw         s4, s3, gp
                  divuw        s3, s9, s1
                  bgeu         s7, t3, 3349f
                  slliw        s8, a0, 29
                  rem          s10, a2, a2
                  bge          t3, t4, 3335f
                  srliw        tp, s2, 29
                  addw         t4, t0, s9
3335:             srlw         a2, zero, s9
                  addi         s0, s4, 1437
                  srli         tp, s8, 62
                  srl          s9, a3, s4
                  or           a3, a0, a3
                  or           s6, t2, t0
                  sltiu        ra, a4, 1693
                  remu         s0, s9, s3
3343:             mulh         a2, s9, a7
                  div          zero, a6, a5
                  mulhu        t6, a4, s0
                  add          t0, s7, s3
                  divu         t0, a1, zero
                  sltu         s0, t0, a5
3349:             add          t1, s7, a5
                  andi         t0, sp, 1631
                  srai         s11, s3, 4
                  addw         s11, ra, tp
                  csrrwi       s3, 0x340, 26
                  rem          zero, a5, t2
                  nop
                  addw         s0, a4, s1
                  div          t0, t3, t5
                  or           t5, t5, a6
                  sra          t6, a3, a0
                  andi         s0, s2, 1977
                  mulhsu       a2, s9, t5
                  csrrci       s0, 0x340, 14
                  subw         a6, t1, t4
                  sraiw        a3, s1, 4
                  sub          s9, s1, s0
                  csrrwi       tp, 0x340, 16
                  sltu         t4, a3, t2
                  sllw         s0, a0, gp
                  remu         t6, zero, zero
                  mul          s1, a6, s3
                  csrrc        a3, 0x340, a7
                  slliw        s7, t3, 22
                  srl          t6, s5, a2
                  sraiw        s11, t2, 24
                  csrrw        s5, 0x340, tp
                  bge          a7, t1, 3391f
                  mulhu        a3, a6, s3
                  fence.i
                  sltiu        a3, s10, 1145
                  srlw         s1, gp, s8
                  ori          gp, a5, 1647
                  sra          s7, s0, s5
                  sraiw        s1, t6, 28
                  bge          a0, a5, 3397f
                  .4byte 0x00100073 # ebreak
                  subw         t0, s2, a3
                  sllw         a6, a7, t2
                  xor          zero, s6, tp
                  slli         s8, s5, 40
                  add          a3, t2, gp
3391:             bge          a1, s9, 3394f
                  csrrsi       s3, 0x340, 0
                  addi         s8, t1, -1696
3394:             csrrs        t1, 0x340, t3
                  csrrsi       a5, 0x340, 0
                  sllw         tp, s2, a4
3397:             slliw        s6, s10, 4
                  xor          t0, s3, a1
                  bge          s4, t1, 3415f
                  add          s3, a5, a2
                  csrrwi       t2, 0x340, 1
                  sltiu        a0, t3, 222
                  mulhu        t5, s1, s2
                  divuw        t6, s8, s0
                  divu         s1, a4, a5
                  slt          a4, ra, s4
                  auipc        s7, 510224
                  lui          s10, 204954
                  sltu         a3, s4, t0
                  remuw        a2, s7, t2
                  divu         s6, s11, a6
                  sub          s11, tp, a4
                  sltu         s10, a6, ra
                  csrrwi       t5, 0x340, 10
3415:             andi         s5, t2, 1479
                  or           a0, t1, a6
                  .4byte 0x00100073 # ebreak
                  nop
                  csrrwi       t0, 0x340, 28
                  rem          s10, s7, s2
                  auipc        a3, 875790
                  div          t5, t3, a6
                  and          s3, t4, sp
                  sllw         ra, zero, t2
                  sltu         t1, a0, a0
                  csrrsi       a4, 0x340, 13
                  sraw         s3, t4, t4
                  divuw        a2, sp, t4
                  csrrwi       s4, 0x340, 18
                  sra          t2, sp, a1
                  xor          t0, s10, s6
                  divu         gp, t1, s2
                  srl          a4, a6, s10
                  mul          t6, a1, s6
                  andi         t1, a3, -1
                  div          s4, s3, s6
                  div          s4, a5, a1
                  sllw         s10, s2, a4
                  remuw        tp, t1, t5
                  mulhu        t4, a1, s3
                  csrrsi       s4, 0x340, 25
                  mulhsu       a5, a3, s2
                  csrrwi       a4, 0x340, 30
                  blt          s9, t3, 3450f
                  mulhu        a6, a0, s6
                  auipc        s9, 909683
                  fence.i
                  remu         tp, s1, t2
                  divuw        a3, t5, s5
3450:             remuw        t4, gp, t3
                  mulhsu       a5, t2, t0
                  fence
                  lui          a3, 1041581
                  slliw        s10, t0, 20
                  divuw        a7, s10, t1
                  slli         s9, t3, 54
                  srl          t6, a5, a5
                  csrrci       tp, 0x340, 5
                  sraw         s1, t4, a7
                  bgeu         s0, s0, 3472f
                  rem          s4, s7, t1
                  remw         s0, s6, s2
                  srl          gp, a4, s10
                  sraw         t5, s9, a3
                  and          s10, s10, t6
                  or           tp, a6, t5
                  bgeu         s9, s8, 3471f
                  mulhu        t1, s0, t5
                  mulhsu       a7, s5, s4
                  mulw         a0, s10, a1
3471:             beq          s7, s9, 3476f
3472:             csrrwi       s1, 0x340, 27
                  csrrw        s6, 0x340, t1
                  auipc        t3, 522718
                  beq          t5, a2, 3481f
3476:             addi         s8, a7, 285
                  mulhu        t0, s3, t2
                  slti         t1, t2, -302
                  beq          t3, a6, 3496f
                  sub          s9, gp, a1
3481:             addw         ra, s10, s0
                  and          s8, a3, a1
                  mul          a6, a6, s6
                  srl          t1, a5, s3
                  csrrci       s5, 0x340, 1
                  bltu         t5, ra, 3498f
                  add          s10, s6, s10
                  blt          t3, t2, 3489f
3489:             addi         tp, s6, -176
                  sraiw        s7, a6, 31
                  or           a7, s11, s10
                  remu         s4, t3, a6
                  remuw        a3, gp, s11
                  andi         t6, t0, 800
                  addw         gp, s11, s10
3496:             div          tp, t3, s10
                  xor          t2, a7, s0
3498:             sltiu        t4, t2, 1237
                  xor          a0, s5, t4
                  div          t4, s2, a2
                  srl          s4, s11, t0
                  or           s11, zero, s8
                  fence
                  addi         a0, a0, 215
                  srliw        s1, s3, 7
                  sltiu        t2, t0, 1280
                  csrrs        a0, 0x340, a3
                  lui          s4, 817847
                  blt          a2, s7, 3513f
                  addw         a5, s4, tp
                  bne          s0, t6, 3522f
                  subw         a0, s7, s1
3513:             csrrci       s3, 0x340, 0
                  or           t4, s3, t6
                  or           s9, a6, tp
                  div          t4, s5, t6
                  addw         t6, a6, zero
                  sllw         a3, t4, a4
                  mul          t6, a7, s3
                  csrrc        s3, 0x340, zero
                  slliw        a2, a5, 23
3522:             mulw         s1, s3, t2
                  slt          ra, t5, s0
                  remuw        s9, sp, a3
                  mulh         t2, tp, s6
                  .4byte 0x00100073 # ebreak
                  srli         s9, t1, 23
                  mulh         t4, a1, s7
                  rem          a7, t1, s0
                  slti         s9, t5, -269
                  divuw        zero, s4, gp
                  mulhu        zero, sp, a0
                  bne          tp, s6, 3548f
                  csrrs        t5, 0x340, s2
                  divuw        t3, a2, tp
                  mul          a6, a6, s3
                  mulhu        t0, t5, sp
                  mulhu        t3, s0, s7
                  beq          a1, s0, 3542f
                  addiw        s8, s3, -855
                  addiw        s9, t2, 1793
3542:             and          t3, s4, s10
                  srl          s0, s4, gp
                  sraw         zero, a5, s1
                  sraw         t4, ra, t4
                  sraiw        s11, s7, 21
                  srlw         t4, s6, ra
3548:             srai         a7, a5, 26
                  csrrsi       t2, 0x340, 0
                  sraw         t1, a3, t6
                  blt          zero, s3, 3557f
                  sltiu        t3, s9, 79
                  addi         s8, s6, -556
                  csrrw        s11, 0x340, t6
                  addw         s9, s0, s6
                  mulw         s1, a2, s1
3557:             bge          s5, tp, 3558f
3558:             ori          a6, s6, 358
                  divuw        s4, a0, gp
                  fence.i
                  add          s10, sp, t6
                  slli         s3, a6, 44
                  ori          a7, t5, -1793
                  mulhsu       tp, s2, sp
                  csrrw        tp, 0x340, s0
                  csrrsi       a5, 0x340, 21
                  csrrci       t6, 0x340, 15
                  sltiu        s6, t2, -1112
                  sll          t0, s2, t0
                  ori          s0, s11, 1750
                  slti         s4, t5, -213
                  lui          s8, 874150
                  andi         s4, s9, 1158
                  csrrw        s3, 0x340, zero
                  andi         a7, t6, -1194
                  mul          s1, s3, t1
                  subw         s4, t5, gp
                  or           s4, s0, s2
                  divuw        a3, a7, a4
                  bltu         a1, a2, 3600f
                  ori          t4, a0, -1614
                  sraiw        s11, t6, 18
                  divw         a4, a2, s5
                  blt          t4, a7, 3604f
                  sllw         s0, sp, tp
                  remuw        s6, s8, s1
                  mulhu        gp, s6, s2
                  bgeu         a2, gp, 3594f
                  xor          t2, a2, a1
                  csrrsi       t1, 0x340, 0
                  fence
                  sub          s3, s1, s6
                  addw         a6, a6, s3
3594:             sltu         t6, ra, a7
                  sltiu        zero, a7, -2009
                  or           a7, s6, a6
                  mulhu        s1, a7, a2
                  mulh         s4, sp, s2
                  and          s11, t5, t4
3600:             mul          t5, a6, s10
                  sra          s1, sp, s1
                  or           s11, s7, s5
                  sraiw        t2, t5, 24
3604:             bge          s11, s11, 3623f
                  slli         t6, s7, 33
                  srliw        a4, t5, 17
                  slliw        t0, a7, 24
                  mulhsu       a0, s5, zero
                  srai         a0, t3, 61
                  remw         a0, a1, s10
                  mul          s3, a3, zero
                  slti         t6, t0, -236
                  csrrci       a4, 0x340, 18
                  slli         t6, s0, 21
                  csrrsi       t4, 0x340, 30
                  srlw         t5, t0, t0
                  csrrsi       a6, 0x340, 0
                  blt          t6, a3, 3637f
                  div          t1, s5, ra
                  sltu         s3, a6, a3
                  sllw         a3, s4, t4
                  sraiw        a2, s11, 8
3623:             xor          s9, gp, sp
                  blt          t4, a2, 3639f
                  sltu         t4, s7, t6
                  bge          t4, a5, 3636f
                  nop
                  or           a0, a0, t0
                  mul          s0, t6, tp
                  fence
                  .4byte 0x00100073 # ebreak
                  srlw         t1, a2, a2
                  slti         a7, s0, -1789
                  div          t4, t3, t4
                  sra          a5, s4, a1
3636:             mulhu        a6, gp, s9
3637:             srliw        ra, sp, 20
                  srlw         t3, zero, a5
3639:             auipc        a5, 1028606
                  csrrc        s5, 0x340, zero
                  bltu         t0, s2, 3649f
                  sll          a5, a1, a4
                  csrrwi       s10, 0x340, 21
                  .4byte 0x00100073 # ebreak
                  sltu         tp, t6, a7
                  subw         ra, s9, a0
                  csrrc        ra, 0x340, s6
                  add          s0, s6, zero
3649:             bge          t3, sp, 3660f
                  divuw        s4, s8, gp
                  srlw         t3, t4, s2
                  sraw         a0, tp, t1
                  remuw        a3, t5, s5
                  addi         a0, t3, 968
                  xor          t2, t5, t6
                  div          a3, s1, s0
                  bge          s0, t5, 3668f
                  slliw        a7, a6, 31
                  rem          s1, s1, gp
3660:             csrrs        s9, 0x340, t2
                  mul          s4, a1, t6
                  addiw        s7, t2, -907
                  fence
                  lui          t1, 825534
                  div          a7, ra, s8
                  addi         t1, s10, -1060
                  divw         t4, a5, s3
3668:             lui          s8, 990688
                  addw         s10, gp, s10
                  mulh         t3, t4, a2
                  bge          s4, s10, 3677f
                  sraiw        a5, s4, 9
                  srai         t0, zero, 56
                  csrrs        tp, 0x340, s0
                  fence
                  remuw        t3, s9, a6
3677:             srl          t5, s4, s9
                  and          s6, a6, s0
                  sub          s10, zero, a0
                  slliw        t2, s8, 10
                  sllw         zero, ra, s6
                  fence
                  slti         s7, s7, -94
                  srliw        s6, t0, 11
                  slli         s1, s5, 58
                  sllw         s10, sp, s11
                  slti         t3, s11, -1704
                  mulh         ra, t4, a4
                  div          s5, a2, ra
                  bgeu         t4, a3, 3709f
                  div          gp, a3, t1
                  srai         t6, gp, 16
                  remw         s1, sp, zero
                  csrrci       ra, 0x340, 0
                  auipc        s5, 241311
                  slt          s6, t3, zero
                  slt          t0, gp, zero
                  .4byte 0x00100073 # ebreak
                  blt          s3, sp, 3704f
                  andi         gp, t5, -941
                  sltu         s10, s1, s6
                  fence.i
                  srlw         t2, a5, s6
3704:             lui          t5, 1011223
                  remw         a0, s10, t5
                  beq          t0, t3, 3717f
                  remw         ra, sp, a4
                  andi         a2, s10, 692
3709:             ori          tp, a1, -1642
                  div          t6, s9, a4
                  div          a2, t5, t2
                  srlw         t2, s1, a0
                  divuw        a4, s4, t6
                  srliw        a2, a1, 8
                  srlw         s3, s2, a7
                  mulh         t4, a5, a0
3717:             remu         s11, s0, a7
                  fence.i
                  fence
                  and          t0, zero, t0
                  bne          a4, t6, 3734f
                  mulhu        s6, a4, t5
                  la           t0, region_0+1116 #start riscv_load_store_hazard_instr_stream_9
                  lb           s6, 14(t0)
                  lbu          a4, 14(t0)
                  lh           s6, 14(t0)
                  sb           a1, 14(t0)
                  lbu          a3, 14(t0)
                  lb           s1, 2(t0)
                  sb           s4, 2(t0)
                  sb           t4, 2(t0)
                  lb           zero, 1(t0)
                  lbu          a5, 1(t0)
                  lb           s10, 1(t0)
                  lb           a0, 1(t0)
                  lb           s1, 1(t0)
                  lbu          s3, 12(t0)
                  sh           s7, -10(t0)
                  sb           s1, -10(t0)
                  srli         s10, s7, 31
                  lhu          s0, -10(t0) #end riscv_load_store_hazard_instr_stream_9
                  la           a6, region_1+187 #start riscv_load_store_hazard_instr_stream_0
                  sb           t3, -12(a6)
                  lbu          t1, -12(a6)
                  lb           t1, 220(a6)
                  lbu          t6, 220(a6)
                  lb           s8, 220(a6)
                  lb           s1, -31(a6)
                  sd           a4, 149(a6)
                  csrrw        t4, 0x340, a2
                  csrrc        s1, 0x340, s5
                  lb           t2, 149(a6)
                  lhu          a7, 59(a6)
                  lb           s3, 59(a6)
                  sb           t0, 184(a6)
                  lbu          s10, -38(a6)
                  lhu          s7, -117(a6)
                  sb           t1, -117(a6)
                  sb           t4, -168(a6) #end riscv_load_store_hazard_instr_stream_0
                  slliw        s4, s10, 19
                  remuw        t2, t2, t0
                  sltu         s6, s10, t4
                  rem          tp, t3, a0
                  remuw        a4, a4, a1
                  rem          s1, zero, tp
                  la           a3, sub_4
                  addi         a3, a3, 446
                  sra          s6, s5, s5
                  csrrci       s3, 0x340, 25
                  xor          t4, gp, s2
                  bltu         gp, gp, sub_3_j5 #branch to jump instr
                  andi         t4, s10, 1687
                  srl          a2, t5, s6
                  addi         t6, s0, 262
sub_3_j5:         jalr         t4, a3, -445 #jump sub_3 -> sub_4
                  mulw         zero, t3, sp
                  mul          t6, s5, s6
                  mulhsu       s1, s1, s2
                  bne          a5, gp, 3732f
                  mulhsu       a2, a5, sp
                  auipc        t0, 1048135
3732:             div          s7, t2, gp
                  nop
3734:             csrrsi       s0, 0x340, 0
                  bne          t5, t0, 3742f
                  sra          s5, a3, a2
                  remu         t1, t2, gp
                  srli         t1, s2, 44
                  fence.i
                  sltiu        t3, a3, 1526
                  xor          s1, s6, a3
3742:             csrrsi       s7, 0x340, 30
                  csrrsi       tp, 0x340, 8
                  bge          t4, zero, 3760f
                  divuw        s11, a1, a0
                  andi         s3, a0, 1245
                  lui          s4, 1005692
                  csrrwi       s5, 0x340, 2
                  mulhsu       a6, s9, s4
                  mul          tp, s0, tp
                  and          t6, t2, a1
                  fence
                  sraiw        s6, sp, 28
                  remuw        a6, a7, sp
                  xor          t4, s9, s2
                  mulw         s9, s10, t1
                  csrrci       s6, 0x340, 21
                  addw         s4, a4, gp
                  mulhsu       s1, s7, s4
3760:             andi         a5, a0, 1786
                  remuw        s9, s2, s4
                  andi         t3, s3, -1072
                  csrrci       zero, 0x340, 0
                  mulhu        t5, s10, s9
                  slt          t0, sp, a6
                  srlw         a7, s4, t6
                  or           a0, s3, ra
                  sltu         gp, s11, s0
                  divw         s5, t0, s0
                  sllw         s10, tp, a7
                  .4byte 0x00100073 # ebreak
                  auipc        s0, 343913
                  mulhsu       s3, t4, s11
                  .4byte 0x00100073 # ebreak
                  bltu         a5, a3, 3779f
                  mulh         zero, a6, s4
                  or           t5, sp, a5
                  remu         s8, t0, s4
3779:             fence
                  mulhu        s3, s1, zero
                  ori          t5, s8, 1679
                  sraw         t1, gp, s8
                  sll          s6, a5, s1
                  slti         gp, zero, 987
                  bne          s7, s10, 3788f
                  srai         a6, t6, 41
                  blt          s5, a7, 3806f
3788:             mulhu        a6, a0, s4
                  fence
                  bne          t2, a1, 3795f
                  blt          gp, a7, 3806f
                  mulh         t1, t4, t6
                  csrrwi       t3, 0x340, 21
                  sraw         t0, s4, t2
3795:             slt          s4, a3, t3
                  sub          t1, t3, zero
                  csrrwi       t5, 0x340, 26
                  csrrs        s9, 0x340, zero
                  csrrci       ra, 0x340, 27
                  bge          t1, a1, 3813f
                  divw         s11, s6, a1
                  sltu         s9, s4, sp
                  nop
                  srlw         t3, s0, s0
                  blt          s1, s4, 3822f
3806:             bne          t2, s11, 3817f
                  sll          t0, t4, a5
                  div          s5, a6, a2
                  sub          s4, s4, zero
                  mulhu        s11, a4, t2
                  slliw        t3, s8, 10
                  sltu         t1, t1, s0
3813:             divu         s7, gp, a0
                  remw         s5, a5, s7
                  csrrw        a2, 0x340, a5
                  remw         a3, a1, s3
3817:             mulhsu       gp, a0, a4
                  csrrci       zero, 0x340, 0
                  sub          a7, sp, s6
                  nop
                  or           s1, s4, a1
3822:             srli         a4, a2, 36
                  bge          a5, ra, 3834f
                  divw         tp, s1, s4
                  beq          a1, s4, 3826f
3826:             csrrci       s9, 0x340, 0
                  blt          a2, t0, 3832f
                  slliw        a2, t1, 0
                  csrrc        a7, 0x340, zero
                  csrrw        t4, 0x340, t4
                  and          a3, s9, s8
3832:             csrrci       s1, 0x340, 15
                  subw         s5, tp, s11
3834:             csrrwi       s4, 0x340, 3
                  divu         gp, ra, a2
                  xori         a5, sp, -137
                  nop
                  sltiu        s5, a1, -1254
                  fence.i
                  mulw         zero, a3, s6
                  sll          s1, sp, t4
                  mulhu        zero, tp, a6
                  lui          t6, 685037
                  slti         s0, s7, -1357
                  xor          a2, ra, a7
                  sltiu        a5, t3, 1416
                  csrrw        s6, 0x340, s10
                  csrrs        s10, 0x340, zero
                  xori         s10, t5, -826
                  beq          gp, a0, 3861f
                  or           s4, a1, s3
                  blt          a5, a0, 3863f
                  fence
                  mulh         s1, s7, t3
                  slli         a0, a0, 14
                  sra          s4, s10, a7
                  xor          s11, gp, a3
                  sraw         a2, s1, s0
                  div          s9, s5, s1
                  bltu         s4, t3, 3879f
3861:             csrrci       a7, 0x340, 0
                  slliw        a2, a7, 16
3863:             srlw         s8, s3, a2
                  or           s7, t6, t0
                  sraiw        s8, s6, 28
                  sraiw        s4, a2, 24
                  beq          a6, s5, 3879f
                  fence
                  add          a5, tp, sp
                  csrrci       zero, 0x340, 26
                  rem          s9, zero, s9
                  and          s9, t4, a0
                  addi         t6, t4, -1688
                  bltu         s8, a3, 3880f
                  bge          s3, s3, 3881f
                  srliw        t1, t4, 16
                  divuw        tp, a0, a4
                  mulh         t6, t1, s10
3879:             xor          s11, gp, a6
3880:             srliw        t4, a0, 31
3881:             or           s3, t6, s9
                  fence
                  subw         a3, t0, t6
                  csrrc        t4, 0x340, zero
                  beq          a2, s6, 3905f
                  sub          s11, s1, s9
                  bgeu         s0, t5, 3903f
                  divw         s9, a1, s11
                  and          t0, a0, s5
                  addw         s11, s4, s11
                  remw         a0, s9, tp
                  sraiw        a2, s6, 29
                  xori         ra, a1, -947
                  slt          a4, a2, s3
                  bge          s0, s4, 3896f
3896:             mul          s11, a5, s5
                  mul          ra, a2, s7
                  addiw        s5, t3, -856
                  slti         s4, a7, -423
                  andi         a0, s6, 930
                  csrrs        tp, 0x340, tp
                  mulh         a2, gp, s11
3903:             sltiu        s3, a2, -215
                  .4byte 0x00100073 # ebreak
3905:             fence
                  bltu         a4, s10, 3910f
                  sraiw        s3, s3, 3
                  add          t0, s10, s6
                  csrrw        s9, 0x340, s7
3910:             bgeu         s2, s10, 3918f
                  srl          t4, s0, s3
                  sub          s10, s9, s2
                  remuw        s0, t3, sp
                  divw         s9, a4, a7
                  bge          gp, zero, 3921f
                  addw         s11, ra, s0
                  bgeu         s4, s1, 3936f
3918:             mulhu        s0, s1, a7
                  csrrwi       ra, 0x340, 31
                  srli         a3, s5, 62
3921:             remw         t5, s10, s4
                  addw         s8, t1, s9
                  remw         t4, t5, s0
                  slt          a0, s7, gp
                  csrrci       a2, 0x340, 0
                  and          a6, s7, s1
                  mulh         s9, a2, s4
                  lui          t5, 651578
                  slt          t3, t2, s6
                  sltiu        a6, t0, -683
                  and          a6, s8, a1
                  csrrw        a0, 0x340, s5
                  csrrwi       a4, 0x340, 30
                  csrrs        t3, 0x340, t1
                  beq          s10, s8, 3938f
3936:             sub          a3, s8, a7
                  csrrwi       a7, 0x340, 22
3938:             sltiu        s4, s9, -652
                  srl          a6, s1, s9
                  beq          a3, t4, 3955f
                  divu         t4, t3, s8
                  bge          t1, gp, 3948f
                  rem          t0, s11, a1
                  slti         ra, ra, -1665
                  sub          a0, s5, s0
                  mulhu        s5, t3, s8
                  or           s6, a6, tp
3948:             srlw         s3, s10, tp
                  sltu         a0, s7, gp
                  bge          t2, a1, 3960f
                  divu         s7, a7, tp
                  srl          a5, tp, s0
                  bgeu         t1, tp, 3960f
                  sra          gp, a3, s4
3955:             mulw         s4, t5, t2
                  csrrw        s5, 0x340, gp
                  srliw        s5, ra, 5
                  divw         a7, s4, a5
                  andi         s0, t4, -714
3960:             ori          s9, s7, 1688
                  bltu         a0, a1, 3981f
                  slti         t3, ra, -681
                  bltu         s9, zero, 3969f
                  subw         s11, s7, a1
                  auipc        s11, 1038910
                  bltu         s2, s9, 3978f
                  fence.i
                  sltiu        gp, s0, 1331
3969:             divuw        a6, s7, a4
                  sra          a4, t2, s7
                  subw         s9, t0, t4
                  sub          a5, ra, a2
                  and          s6, t4, s8
                  mulhu        s10, a0, zero
                  divw         s4, a4, s1
                  andi         s8, a5, -993
                  srl          a6, s7, t2
3978:             divu         s11, a0, gp
                  divw         t3, s9, a5
                  andi         s0, s9, 1980
3981:             sraw         s9, s5, t4
                  blt          s10, gp, 4001f
                  remw         s11, ra, tp
                  remuw        a7, s7, a2
                  slt          t5, a1, a6
                  blt          s9, tp, 4003f
                  slli         t2, a1, 40
                  mulhsu       s5, t2, s9
                  fence.i
                  andi         t5, t4, -2008
                  nop
                  auipc        a2, 1039757
                  slt          s0, s2, s4
                  srliw        s10, t0, 31
                  remuw        s3, ra, t3
                  and          tp, a3, s7
                  remu         s0, s11, s11
                  add          t2, t0, t2
                  csrrw        t6, 0x340, s6
                  csrrw        ra, 0x340, gp
4001:             add          t0, s6, a4
                  sll          s8, s10, s5
4003:             remu         s6, a7, sp
                  divw         s6, gp, s3
                  srli         t4, s4, 21
                  rem          t6, s2, t1
                  slli         s3, t6, 49
                  mul          s11, a3, s2
                  bge          t5, sp, 4012f
                  subw         t4, sp, s7
                  nop
4012:             lui          zero, 1040551
                  sllw         s10, s6, a2
                  lui          s3, 1047735
                  sltiu        t5, s8, -825
                  sraiw        s0, tp, 3
                  mulhu        t6, s8, t5
                  mulh         s8, s8, zero
                  bgeu         t1, s0, 4029f
                  nop
                  srliw        a5, a2, 1
                  srlw         t2, t3, zero
                  remw         s9, s6, a5
                  auipc        a4, 580956
                  divuw        tp, a0, s3
                  addw         a0, a5, tp
                  slli         a3, s7, 43
                  mulh         s8, s0, s9
4029:             fence.i
                  remw         t4, t2, a6
                  sltu         ra, s6, a7
                  .4byte 0x00100073 # ebreak
                  div          tp, a7, t4
                  ori          s1, a6, -1330
                  csrrw        a5, 0x340, s0
                  bge          t3, s11, 4055f
                  andi         s9, a3, -38
                  mulhsu       t4, s9, s3
                  sltu         s7, s8, t2
                  xor          a6, t2, a7
                  slli         gp, s3, 21
                  slt          t0, t4, a4
                  bgeu         zero, s1, 4049f
                  slt          s10, s2, a0
                  .4byte 0x00100073 # ebreak
                  csrrc        s11, 0x340, s1
                  srliw        s4, a1, 23
                  slti         s8, s6, 1598
4049:             addiw        t4, a6, 1725
                  blt          a0, a7, 4051f
4051:             andi         s9, t0, -920
                  csrrc        s3, 0x340, tp
                  addiw        s6, a1, 742
                  sltiu        s1, a5, -40
4055:             remu         a7, s8, t5
                  bne          sp, sp, 4071f
                  remu         t5, s10, t2
                  mulhu        a0, s1, ra
                  mulw         gp, s4, t0
                  or           s8, s5, s11
                  mulh         t1, a0, s9
                  addi         t5, a5, -172
                  csrrci       s6, 0x340, 18
                  xori         s3, s0, 1180
                  auipc        s0, 783586
                  csrrc        s9, 0x340, t3
                  csrrwi       s11, 0x340, 14
                  divu         t4, t4, s0
                  lui          t3, 392122
                  csrrs        s1, 0x340, zero
4071:             srli         t4, s6, 6
                  fence
                  auipc        t1, 495798
                  remw         s11, a7, s6
                  or           t1, t4, gp
                  csrrw        s8, 0x340, a4
                  slliw        t6, a3, 10
                  .4byte 0x00100073 # ebreak
                  slliw        s6, s0, 27
                  csrrci       t6, 0x340, 8
                  rem          t4, a7, tp
                  srai         a7, s0, 11
                  slli         t3, s2, 21
                  subw         s3, s7, a6
                  csrrc        s3, 0x340, t4
                  remuw        a0, s3, zero
                  xor          a3, s6, ra
                  beq          s6, a3, 4095f
                  add          s5, t4, s1
                  div          s9, s1, sp
                  mul          s8, s3, t6
                  sub          s1, s10, t3
                  divw         s11, tp, a4
                  slliw        s4, a0, 5
4095:             sltiu        s5, a0, 361
                  divuw        t0, t4, t0
                  and          t4, t4, s3
                  srli         a4, a5, 2
                  .4byte 0x00100073 # ebreak
                  remu         t2, gp, tp
                  srli         gp, s4, 38
                  sll          s3, a6, s1
                  sraw         s10, s8, t2
                  rem          s11, s10, t0
                  fence
                  slt          t5, ra, t4
                  mulw         s0, tp, s4
                  csrrs        gp, 0x340, zero
                  divuw        a2, s1, zero
                  divw         s8, s10, a6
                  beq          zero, s9, 4115f
                  sra          t4, a0, tp
                  sra          s0, s0, s0
                  lui          a7, 915819
4115:             sltu         s9, gp, s8
                  srlw         t3, s7, t5
                  csrrs        gp, 0x340, a6
                  sll          t3, a0, a3
                  sltu         s10, t5, zero
                  rem          s3, s4, a0
                  auipc        s3, 958564
                  nop
                  fence
                  xori         ra, t2, -418
                  mulh         ra, s5, s1
                  csrrwi       ra, 0x340, 16
                  rem          a6, t0, t0
                  remuw        t6, tp, t4
                  slt          s8, s11, s7
                  bgeu         t5, t6, 4136f
                  blt          t0, ra, 4142f
                  blt          s4, tp, 4151f
                  srai         a6, a6, 5
                  csrrc        t4, 0x340, zero
                  fence.i
4136:             and          s8, s1, t4
                  srli         gp, gp, 21
                  addw         a2, t1, a1
                  xor          s8, s2, zero
                  sltu         gp, t1, tp
                  blt          t1, a4, 4152f
4142:             .4byte 0x00100073 # ebreak
                  remw         a2, a1, t3
                  srl          a7, a1, a3
                  mul          tp, tp, sp
                  csrrw        a0, 0x340, a5
                  sltu         s3, s10, a3
                  bge          s9, t6, 4159f
                  or           s10, sp, t3
                  addi         zero, a0, -1362
4151:             or           t5, a7, t0
4152:             slt          t6, s8, a3
                  beq          s6, a1, 4154f
4154:             divw         s9, s9, a4
                  sraw         s9, a5, s10
                  srl          s5, a6, t3
                  sll          gp, t2, a7
                  srlw         a4, t2, a3
4159:             blt          s7, s1, 4179f
                  csrrsi       t3, 0x340, 0
                  nop
                  sraw         a0, gp, s0
                  addw         t0, ra, t5
                  beq          s9, a4, 4167f
                  bge          t0, a4, 4170f
                  mulh         gp, a5, a5
4167:             andi         a7, s5, 1612
                  slli         a6, s5, 0
                  slti         s4, ra, -706
4170:             rem          s0, a2, zero
                  csrrwi       ra, 0x340, 19
                  fence
                  sllw         s1, a5, s5
                  or           s11, a6, a0
                  div          s7, s7, zero
                  ori          a2, s2, -552
                  divu         t1, gp, s5
                  srl          s11, t0, a6
4179:             mulh         a0, s3, t4
                  addw         s6, s7, a0
                  bne          s5, s5, 4201f
                  bge          a1, s3, 4186f
                  remw         a3, t5, t2
                  mulh         t3, s9, t2
                  sltiu        s9, t0, -549
4186:             xor          s0, s0, t3
                  divw         a3, t2, zero
                  sll          s8, t5, sp
                  csrrs        s11, 0x340, ra
                  csrrsi       s6, 0x340, 20
                  xor          a3, tp, s0
                  .4byte 0x00100073 # ebreak
                  rem          a4, s8, gp
                  sllw         s7, s4, a1
                  slt          s9, a0, s5
                  rem          a5, t0, s2
                  lui          a0, 1019117
                  srlw         a3, a7, s7
                  csrrc        t6, 0x340, t0
                  slliw        s4, a2, 27
4201:             csrrci       a3, 0x340, 0
                  bgeu         s6, t5, 4208f
                  lui          tp, 713714
                  csrrw        t0, 0x340, a1
                  sllw         tp, a2, zero
                  subw         t3, tp, ra
                  div          s9, gp, t0
4208:             xor          a5, a6, s8
                  srai         a3, t4, 5
                  slli         s9, s9, 39
                  xori         s8, sp, 1579
                  bltu         a3, t2, 4225f
                  mulhsu       a3, s4, t4
                  divw         a2, s1, s8
                  slli         a6, zero, 52
                  subw         s7, s6, s9
                  srl          zero, t1, s4
                  bne          a0, s2, 4226f
                  beq          ra, s3, 4224f
                  srlw         s8, gp, ra
                  bltu         a3, t3, 4236f
                  slli         ra, gp, 62
                  divw         tp, s7, s8
4224:             srai         s3, s11, 18
4225:             bltu         zero, s4, 4241f
4226:             remw         a6, s5, s8
                  blt          a4, s2, 4238f
                  lui          s4, 320533
                  beq          a6, zero, 4234f
                  srai         t1, a4, 21
                  lui          a3, 914241
                  xor          a6, sp, ra
                  mulhsu       zero, s2, zero
4234:             sltiu        a5, s11, 505
                  sll          zero, t4, s8
4236:             remuw        s0, s6, t6
                  mulhu        s8, zero, sp
4238:             bne          s6, t4, 4239f
4239:             srli         gp, a2, 50
                  slliw        s11, s10, 19
4241:             slliw        a2, a4, 20
                  mulw         tp, a1, a0
                  divuw        a3, a0, t0
                  mulhu        s7, t1, a5
                  bgeu         zero, t4, 4255f
                  sllw         t6, s5, zero
                  slliw        s7, zero, 2
                  subw         a5, s2, zero
                  blt          t3, a1, 4252f
                  csrrwi       s10, 0x340, 19
                  bge          s3, s3, 4262f
4252:             srai         s5, t6, 35
                  sll          t0, a2, ra
                  bltu         s11, a4, 4258f
4255:             srli         s11, t6, 41
                  sltu         s10, sp, s8
                  sraiw        t5, sp, 4
4258:             sraiw        t4, a4, 17
                  fence
                  slti         t2, t0, 1354
                  and          s5, a4, a6
4262:             sub          a3, s5, a4
                  csrrsi       a5, 0x340, 17
                  sra          s4, zero, gp
                  addi         zero, t6, 931
                  ori          a0, s8, -546
                  remuw        s8, sp, t1
                  csrrci       a7, 0x340, 0
                  or           s10, t1, gp
                  mulhsu       s11, s6, s9
                  sll          a5, s3, t1
                  slli         s11, t0, 15
                  addi         s11, gp, -127
                  mulh         s1, s3, t5
                  bltu         s7, s9, 4286f
                  srlw         t6, s3, a2
                  csrrci       s11, 0x340, 22
                  csrrci       ra, 0x340, 0
                  subw         s4, a5, zero
                  add          s4, ra, s1
                  addiw        s6, t6, -1146
                  bgeu         t0, a5, 4287f
                  remw         s8, a7, a2
                  .4byte 0x00100073 # ebreak
                  csrrs        s5, 0x340, t6
4286:             bgeu         s11, s2, 4305f
4287:             bltu         a5, tp, 4300f
                  csrrwi       t5, 0x340, 4
                  slliw        s8, a5, 13
                  csrrs        a7, 0x340, a2
                  beq          t4, a7, 4310f
                  blt          a6, a7, 4296f
                  srli         s7, sp, 26
                  slli         zero, tp, 21
                  blt          s6, a4, 4315f
4296:             slt          s10, s11, a7
                  csrrw        a2, 0x340, a3
                  slt          s0, s7, s4
                  or           t4, t3, s8
4300:             sltu         gp, s1, s0
                  nop
                  bne          t2, s11, 4319f
                  sll          s11, s1, a1
                  xor          a6, s4, s9
4305:             bgeu         a4, s10, 4311f
                  auipc        s8, 1004382
                  bge          s6, s7, 4318f
                  addiw        a2, a3, 1534
                  mulhu        gp, s2, t0
4310:             rem          a6, s10, t2
4311:             mulh         s3, t3, zero
                  srliw        zero, t2, 3
                  mulhu        t2, t1, s4
                  srli         s10, s8, 40
4315:             xor          a2, gp, s7
                  csrrci       t4, 0x340, 0
                  srai         t1, s0, 36
4318:             .4byte 0x00100073 # ebreak
4319:             add          a3, ra, t3
                  and          a3, ra, s7
                  beq          t6, gp, 4327f
                  sra          a2, s5, a5
                  slti         s10, a3, 1015
                  sltu         t3, s5, tp
                  rem          t1, s2, a2
                  fence
4327:             sllw         s5, s2, s5
                  slli         t3, a4, 32
                  divw         a4, zero, s7
                  add          s1, s0, tp
                  xori         s0, s4, 1283
                  fence.i
                  subw         s9, s0, a7
                  sltu         t3, a4, s5
                  csrrs        zero, 0x340, tp
                  remu         s6, sp, t6
                  srai         gp, s3, 11
                  addi         a7, t3, -1507
                  slli         s5, t5, 60
                  mul          s11, t5, s3
                  slliw        s6, gp, 29
                  add          s0, s8, a3
                  csrrw        s7, 0x340, a3
                  slti         t2, s1, -1803
                  slti         t6, a4, -846
                  mulhsu       s8, t5, a0
                  srai         s7, a6, 42
                  bgeu         t6, gp, 4354f
                  beq          gp, s11, 4361f
                  remu         t5, zero, s0
                  mul          t3, tp, s8
                  slli         s8, s11, 58
                  divuw        a2, t2, t2
4354:             srl          t4, a6, a1
                  mulw         zero, gp, a4
                  bltu         s2, a0, 4367f
                  sll          a4, a0, zero
                  csrrw        s3, 0x340, sp
                  sltiu        s10, s5, -590
                  bgeu         gp, s4, 4370f
4361:             .4byte 0x00100073 # ebreak
                  ori          ra, s11, -908
                  remuw        a2, gp, a1
                  addi         s8, s4, 1986
                  remw         a7, a1, t2
                  srlw         t5, sp, t1
4367:             srliw        a4, s0, 25
                  csrrci       s9, 0x340, 0
                  ori          zero, s7, -690
4370:             slli         s9, sp, 29
                  or           s3, sp, a0
                  auipc        tp, 226576
                  ld           t4, 8(s2)
                  divu         s8, s2, t6
                  srliw        a2, a7, 21
                  andi         a2, a4, -414
                  addi         s2, s2, 40
                  sllw         tp, s4, s0
7705:             addi x28, x29, 0
7705:             jalr x28, x28, 0
sub_4:            slliw        s1, tp, 4
                  bgeu         a3, a2, sub_4_stack_p
                  slliw        s1, a4, 17
sub_4_stack_p:    addi         s2, s2, -128
                  divuw        s8, t6, s5
                  fence
                  sltiu        t3, a5, -388
                  csrrw        ra, 0x340, a3
                  sd           t4, 8(s2)
                  csrrsi       t0, 0x340, 17
                  mulhsu       t3, a0, s6
                  csrrw        s10, 0x340, t0
                  la           a4, region_0+0 #start load_store_instr_stream_0
                  sb           a6, 911(a4)
                  la           a7, region_0+1328 #start load_store_instr_stream_1
                  lh           a5, 1486(a4)
                  lb           a5, -223(a7)
                  sb           s9, -162(a7)
                  lb           a2, 189(a4)
                  sb           s4, -143(a7)
                  lh           s6, 496(a4)
                  lb           t5, 195(a7)
                  sb           t0, 380(a4)
                  sb           s0, 813(a4)
                  lbu          a6, -127(a7) #end load_store_instr_stream_1
                  lhu          s1, 1230(a4) #end load_store_instr_stream_0
                  la           t4, region_1+1646 #start load_store_instr_stream_1
                  lbu          t1, -679(t4)
                  lw           t5, -1066(t4)
                  la           t6, region_0+1581 #start load_store_instr_stream_0
                  lb           a4, -1326(t4)
                  lh           s10, -15(t6)
                  lwu          t1, 11(t6)
                  sb           t2, -10(t6)
                  lh           ra, -24(t4)
                  lwu          s1, 11(t6)
                  lb           a7, -602(t4)
                  sw           s6, -1106(t4)
                  ld           s0, -5(t6)
                  lhu          t5, -1632(t4)
                  lbu          tp, -1391(t4)
                  lhu          a6, -13(t6)
                  lbu          a6, -1492(t4)
                  lw           s4, -1202(t4) #end load_store_instr_stream_1
                  lbu          s8, -15(t6) #end load_store_instr_stream_0
                  addi         t5, zero, -10 #init loop 1 counter
                  sltiu        zero, s9, 1247
                  addi         t3, zero, -19 #init loop 1 limit
                  slli         t1, s5, 1
sub_4_20_1_t:     xori         s6, ra, 1197
                  addi         t5, t5, -9 #update loop 1 counter
                  addi         s9, zero, -10 #init loop 0 counter
                  addi         s11, s7, 1512
                  addi         gp, zero, 18 #init loop 0 limit
                  sraw         a3, gp, s7
                  csrrc        s10, 0x340, t6
sub_4_20_0_t:     addiw        zero, a0, -895
                  addi         s9, s9, 7 #update loop 0 counter
                  csrrw        s7, 0x340, t2
                  bne          s9, gp, sub_4_20_0_t #branch for loop 0
                  srlw         zero, a2, s7
                  beq          t5, t3, sub_4_20_1_t #branch for loop 1
                  srlw         s4, s3, s11
sub_4_6:          jal          t4, 15f
0:                jal          tp, 5f
1:                jal          t1, 9f
2:                jal          ra, 16f
3:                jal          t1, 8f
4:                jal          t1, 14f
5:                jal          ra, 10f
6:                jal          ra, 4b
7:                jal          ra, 2b
8:                jal          t3, 12f
9:                jal          t1, 6b
10:               jal          ra, 7b
11:               jal          t6, 0b
12:               jal          t3, 13f
13:               jal          s11, 1b
14:               jal          ra, 17f
15:               jal          ra, 11b
16:               jal          t4, 3b
17:               divu         ra, t3, sp
                  la           s3, region_1+1258 #start riscv_load_store_rand_instr_stream_4
                  sw           s9, 654(s3)
                  lhu          zero, 80(s3)
                  fence
                  sltiu        s11, s7, 1257
                  csrrwi       t6, 0x340, 17
                  lb           a6, -575(s3)
                  fence.i
                  lw           t5, 82(s3)
                  slli         t6, a0, 62
                  slti         s9, t2, 466
                  sb           a6, 521(s3)
                  sh           t1, 58(s3)
                  divw         a6, ra, s1
                  csrrs        a5, 0x340, tp
                  csrrw        s4, 0x340, s5
                  mulhu        s7, t5, sp
                  sh           s2, -124(s3)
                  csrrw        gp, 0x340, a7
                  fence.i
                  lbu          t3, -761(s3)
                  ld           s4, 438(s3)
                  auipc        a2, 1014989
                  mulw         a7, a0, s10
                  lbu          a2, 18(s3) #end riscv_load_store_rand_instr_stream_4
sub_4_8:          jal          t4, 8f
0:                jal          ra, 13f
1:                jal          t1, 10f
2:                jal          ra, 5f
3:                jal          s11, 4f
4:                jal          t1, 6f
5:                jal          t5, 9f
6:                jal          ra, 7f
7:                jal          tp, 2b
8:                jal          ra, 12f
9:                jal          ra, 0b
10:               jal          s9, 3b
11:               jal          a0, 1b
12:               jal          s8, 11b
13:               jal          gp, 14f
14:               and          t5, a0, t3
sub_4_9:          jal          t4, 12f
0:                jal          s11, 11f
1:                jal          s9, 3f
2:                jal          ra, 8f
3:                jal          ra, 14f
4:                jal          t1, 9f
5:                jal          ra, 16f
6:                jal          ra, 17f
7:                jal          ra, 1b
8:                jal          tp, 0b
9:                jal          ra, 10f
10:               jal          ra, 5b
11:               jal          t0, 7b
12:               jal          a5, 15f
13:               jal          ra, 4b
14:               jal          a3, 13b
15:               jal          a0, 2b
16:               jal          ra, 6b
17:               fence
                  la           s11, region_1+1477 #start riscv_load_store_hazard_instr_stream_4
                  lb           t6, -54(s11)
                  mul          s5, s5, t0
                  sb           a5, -54(s11)
                  lbu          a3, -19(s11)
                  or           t4, a5, a1
                  lh           a2, -19(s11)
                  rem          s10, a7, a4
                  lh           s3, -19(s11)
                  lbu          a7, -19(s11)
                  add          a3, t6, t4
                  lb           t1, -19(s11)
                  lb           t2, -46(s11)
                  add          a4, s6, s6
                  lbu          t1, -46(s11)
                  csrrci       t1, 0x340, 0
                  lbu          s4, 47(s11)
                  lb           s3, 47(s11) #end riscv_load_store_hazard_instr_stream_4
sub_4_5:          jal          t4, 0f
0:                jal          s6, 14f
1:                jal          ra, 17f
2:                jal          ra, 5f
3:                jal          ra, 18f
4:                jal          ra, 15f
5:                jal          ra, 12f
6:                jal          a7, 3b
7:                jal          ra, 16f
8:                jal          ra, 20f
9:                jal          ra, 8b
10:               jal          tp, 6b
11:               jal          ra, 19f
12:               jal          t1, 7b
13:               jal          t1, 1b
14:               jal          s1, 4b
15:               jal          gp, 10b
16:               jal          ra, 13b
17:               jal          ra, 9b
18:               jal          ra, 11b
19:               jal          ra, 2b
20:               and          s10, gp, t0
                  la           s6, region_0+1963 #start load_store_instr_stream_1
                  lbu          a0, -1759(s6)
                  la           a7, region_0+79 #start load_store_instr_stream_0
                  la           t4, region_0+290 #start load_store_instr_stream_2
                  lb           t1, -811(s6)
                  lb           a6, 1593(t4)
                  lb           gp, 1484(a7)
                  sb           s11, -24(a7)
                  lb           t5, -1424(s6)
                  lwu          s3, 817(a7)
                  lbu          t2, 688(t4)
                  lbu          a3, 340(t4)
                  lwu          a4, 993(a7)
                  lbu          a0, 1293(t4)
                  sb           a4, 1028(a7)
                  lbu          t6, 1832(a7)
                  ld           s7, 1377(a7)
                  sd           a1, 1462(t4)
                  lb           gp, -46(s6)
                  sb           s2, 703(t4)
                  sb           s10, -10(t4)
                  lb           s3, -852(s6) #end load_store_instr_stream_1
                  sh           s2, 1356(t4)
                  lb           a3, 1369(t4)
                  sb           t0, 1732(a7)
                  lbu          s4, 811(t4) #end load_store_instr_stream_2
                  sb           zero, 336(a7) #end load_store_instr_stream_0
                  addi         a7, zero, -3 #init loop 0 counter
                  div          t4, s4, t2
                  csrrs        a0, 0x340, zero
                  sltu         s5, s10, gp
                  csrrci       s9, 0x340, 26
                  xori         s10, a6, -2045
                  srl          t2, s3, a7
                  addi         t1, zero, 6 #init loop 0 limit
                  sraw         tp, s11, a1
                  fence
                  xor          s9, s2, s6
                  xori         s11, s4, -1333
sub_4_21_0_t:     andi         t0, sp, 1839
                  csrrsi       s9, 0x340, 12
                  addi         a7, a7, 8 #update loop 0 counter
                  csrrci       ra, 0x340, 19
                  sll          s9, s6, a4
                  srli         a2, s11, 0
                  rem          s4, zero, s7
                  rem          tp, s8, s9
                  auipc        t2, 646272
                  blt          a7, t1, sub_4_21_0_t #branch for loop 0
                  remu         t3, s6, s7
                  la           a5, region_1+1344 #start riscv_hazard_instr_stream_3
                  slliw        t4, ra, 14
                  lhu          a0, 10(a5)
                  lbu          t5, -6(a5)
                  and          a0, s4, ra
                  sll          t5, tp, ra
                  lbu          t5, 15(a5)
                  remu         s4, tp, ra
                  lbu          t4, -5(a5)
                  sub          a0, s4, a0
                  .4byte 0x00100073 # ebreak
                  csrrci       ra, 0x340, 0
                  sllw         s4, ra, tp
                  div          s4, s4, tp
                  lwu          a0, -8(a5)
                  div          s4, s4, s4
                  or           t5, t4, s4
                  srai         ra, tp, 55
                  sb           t4, -2(a5)
                  addw         a0, s4, a0
                  sll          ra, a0, t5
                  .4byte 0x00100073 # ebreak
                  lb           t4, 0(a5)
                  .4byte 0x00100073 # ebreak
                  mul          t4, t4, tp
                  sb           ra, 9(a5)
                  sub          a0, t4, ra
                  nop
                  lbu          tp, -5(a5)
                  xor          t4, t5, s4
                  nop
                  sltu         t4, t4, t5
                  csrrc        ra, 0x340, t5
                  fence
                  sh           s4, -4(a5)
                  lb           t5, -1(a5)
                  lbu          t5, 7(a5)
                  lbu          s4, -7(a5)
                  lb           a0, -9(a5)
                  and          a0, t4, t5
                  div          ra, t4, ra
                  srl          a0, a0, t5
                  srliw        t5, t4, 20
                  sb           tp, 6(a5) #end riscv_hazard_instr_stream_3
                  la           s4, region_0+1716 #start load_store_instr_stream_0
                  sb           s8, 47(s4)
                  la           t3, region_1+1771 #start load_store_instr_stream_1
                  lbu          a3, -3(s4)
                  lb           s10, -30(s4)
                  lbu          gp, -10(s4)
                  sb           s9, -32(t3)
                  lh           a2, 22(s4)
                  lb           s5, -12(s4)
                  lb           a6, -34(t3)
                  lw           s10, 9(t3)
                  lh           a3, -54(s4)
                  sh           a2, 17(t3)
                  sb           a5, 30(s4)
                  sb           zero, -51(t3)
                  sb           t4, 4(t3) #end load_store_instr_stream_1
                  lbu          a4, 16(s4) #end load_store_instr_stream_0
sub_4_7:          jal          t4, 9f
0:                jal          t1, 8f
1:                jal          ra, 4f
2:                jal          t1, 3f
3:                jal          ra, 0b
4:                jal          ra, 2b
5:                jal          ra, 1b
6:                jal          t1, 7f
7:                jal          ra, 10f
8:                jal          t1, 6b
9:                jal          s8, 5b
10:               slliw        tp, gp, 21
                  la           t2, region_0+1807 #start load_store_instr_stream_2
                  la           t1, region_0+1452 #start load_store_instr_stream_1
                  la           t4, region_0+1870 #start load_store_instr_stream_3
                  lbu          s4, -46(t2)
                  lb           t6, -455(t1)
                  lhu          t6, -193(t2)
                  lhu          s0, 368(t1)
                  la           s9, region_0+1481 #start load_store_instr_stream_0
                  lbu          ra, -97(t2)
                  lh           s4, -210(t1)
                  sb           s1, -6(s9)
                  lb           gp, -1557(t4)
                  sb           s8, -4(s9)
                  lbu          tp, 35(t1)
                  lbu          a0, -6(s9)
                  lbu          s4, -679(t1)
                  sb           t0, 9(s9)
                  lh           s5, -978(t1)
                  lb           ra, -1790(t4)
                  lh           a3, -15(s9)
                  lbu          s8, -108(t2)
                  sh           s1, -1226(t4)
                  lbu          a3, -13(s9)
                  lhu          a2, -1638(t4)
                  sb           s11, -441(t1)
                  sb           s3, 15(s9)
                  lb           s7, -1549(t4) #end load_store_instr_stream_3
                  lh           t0, -203(t2) #end load_store_instr_stream_2
                  lbu          t6, -1410(t1)
                  sb           sp, 541(t1) #end load_store_instr_stream_1
                  sb           a2, -14(s9) #end load_store_instr_stream_0
                  la           a0, region_1+1934 #start load_store_instr_stream_1
                  lhu          tp, -938(a0)
                  lb           zero, -1044(a0)
                  la           t0, region_0+18 #start load_store_instr_stream_0
                  sb           t5, -859(a0)
                  lbu          a5, 702(t0)
                  lb           a2, 83(t0)
                  lhu          a6, -1478(a0)
                  lbu          a7, -600(a0)
                  lb           s7, 1328(t0)
                  lbu          s5, 1963(t0)
                  lbu          zero, 527(t0)
                  lb           a5, -876(a0)
                  sh           a0, 1884(t0)
                  lh           a6, -1512(a0)
                  lb           t6, -805(a0)
                  lb           tp, -1870(a0)
                  lb           t2, -1840(a0) #end load_store_instr_stream_1
                  lbu          s7, 458(t0) #end load_store_instr_stream_0
                  la           t0, region_1+630 #start riscv_load_store_rand_instr_stream_1
                  lui          a2, 745174
                  sub          s6, s2, t3
                  sb           a4, 232(t0)
                  sd           a4, -230(t0)
                  sb           t4, -200(t0)
                  lb           a2, -145(t0)
                  remuw        s7, a0, t4
                  csrrw        a2, 0x340, s6
                  slliw        a3, s4, 8
                  lb           a3, -107(t0)
                  lb           s3, -63(t0)
                  srli         s4, s11, 9
                  lb           t6, -39(t0)
                  div          s6, t5, tp
                  lbu          t5, -190(t0)
                  remu         a7, a7, gp
                  sb           s4, 225(t0)
                  lb           s4, 125(t0)
                  lbu          s3, 69(t0)
                  lb           a3, 173(t0)
                  sb           a7, -115(t0)
                  lbu          zero, 213(t0)
                  sd           t3, 114(t0)
                  lb           a7, -35(t0)
                  lbu          t4, 244(t0)
                  add          s10, t1, t2
                  lb           s10, 163(t0)
                  lbu          a0, 0(t0)
                  lb           s1, 149(t0)
                  lb           t1, -65(t0)
                  sb           t1, -19(t0)
                  mulh         a5, t0, ra
                  lh           t3, -144(t0)
                  slli         zero, t6, 46
                  sb           sp, 252(t0)
                  sh           s1, -236(t0)
                  lb           a0, -67(t0)
                  sb           sp, 9(t0)
                  lbu          t4, -167(t0)
                  sb           a0, 223(t0)
                  lh           s4, -88(t0) #end riscv_load_store_rand_instr_stream_1
                  la           t3, region_1+1007 #start riscv_load_store_hazard_instr_stream_3
                  sb           t2, -58(t3)
                  lb           s1, -58(t3)
                  sb           s2, -58(t3)
                  sltu         s4, s11, t2
                  lb           t2, -58(t3)
                  lb           zero, -58(t3)
                  lb           s10, 5(t3)
                  lh           s8, 5(t3)
                  sb           s8, 5(t3)
                  lhu          t5, 5(t3)
                  sb           a6, 5(t3)
                  lbu          gp, 5(t3)
                  slliw        s11, t0, 16
                  lh           s0, 5(t3)
                  sh           t5, 5(t3)
                  sb           a5, 5(t3)
                  lbu          s6, 5(t3)
                  lb           zero, 5(t3) #end riscv_load_store_hazard_instr_stream_3
                  la           t0, region_0+1433 #start riscv_hazard_instr_stream_1
                  slliw        a3, a3, 12
                  sra          s1, s8, a0
                  csrrs        s1, 0x340, s7
                  addw         s1, a3, a3
                  lbu          s1, 82(t0)
                  divuw        s7, a0, s7
                  sb           a0, 14(t0)
                  sb           s1, -225(t0)
                  remw         s7, t2, s1
                  mulhu        s8, t2, t2
                  divw         t2, a3, a3
                  subw         t2, t2, s8
                  mulhu        a3, a0, s1
                  srli         t2, s1, 8
                  slliw        s1, s1, 5
                  lw           s1, 107(t0)
                  csrrc        s8, 0x340, s7
                  srai         s8, s1, 50
                  sll          a0, s7, s8
                  xor          s8, t2, s7
                  fence
                  lhu          t2, 245(t0)
                  lb           t2, 232(t0)
                  srlw         s8, t2, t2
                  andi         a0, s7, 1368
                  lh           s7, 181(t0)
                  lb           a0, 46(t0)
                  lb           t2, -154(t0)
                  lb           t2, 20(t0)
                  sb           t2, 90(t0) #end riscv_hazard_instr_stream_1
                  la           t1, region_1+1234 #start riscv_load_store_hazard_instr_stream_0
                  lb           a5, 12(t1)
                  sb           s1, -13(t1)
                  lbu          s10, 9(t1)
                  ori          s7, t1, 1215
                  lb           s8, 9(t1)
                  srl          a7, s7, s0
                  lhu          t2, 2(t1)
                  lb           t0, 16(t1)
                  sb           s4, -4(t1)
                  lb           tp, -4(t1)
                  sb           s4, 13(t1)
                  sb           t6, -2(t1)
                  lwu          s11, -2(t1)
                  sh           s7, -2(t1)
                  lb           a7, 12(t1)
                  sw           a7, 14(t1)
                  lhu          t3, 14(t1)
                  lhu          t5, 0(t1)
                  slt          tp, t1, sp
                  sw           s4, 10(t1) #end riscv_load_store_hazard_instr_stream_0
                  addi         s9, zero, -4 #init loop 0 counter
                  nop
                  nop
                  add          t3, a6, t3
                  csrrs        zero, 0x340, zero
                  addi         s0, zero, 2 #init loop 0 limit
                  srl          t5, a2, a5
sub_4_23_0_t:     xori         gp, sp, 255
                  addi         s9, s9, 2 #update loop 0 counter
                  fence
                  beq          s9, s0, sub_4_23_0_t #branch for loop 0
                  sllw         t2, t1, a5
                  la           s1, region_0+573 #start load_store_instr_stream_0
                  la           s4, region_1+382 #start load_store_instr_stream_1
                  lb           gp, -28(s1)
                  sb           t0, 48(s1)
                  lb           s7, 55(s4)
                  lbu          s8, 11(s4)
                  lh           a6, -53(s1)
                  lhu          a3, -60(s4)
                  sb           t2, -31(s4)
                  lbu          t2, 14(s1)
                  sh           a5, -35(s1)
                  lbu          t0, 63(s4) #end load_store_instr_stream_1
                  sh           a2, 63(s1) #end load_store_instr_stream_0
                  addi         s8, zero, 4 #init loop 1 counter
                  xor          a7, s2, s10
                  sllw         ra, s4, t1
                  csrrc        s11, 0x340, zero
                  srliw        a2, a7, 14
                  divu         gp, a3, a7
                  lui          t1, 383829
                  .4byte 0x00100073 # ebreak
                  xor          t5, s2, sp
                  fence
                  addw         s11, gp, s9
                  sllw         t5, s4, zero
                  addi         s4, zero, -3 #init loop 1 limit
sub_4_22_1_t:     divuw        a6, a2, t3
                  rem          t0, a2, s9
                  mulhsu       s0, gp, s10
                  addi         s8, s8, -7 #update loop 1 counter
                  sra          a6, s6, s8
                  addi         s3, zero, 3 #init loop 0 counter
                  csrrsi       a3, 0x340, 10
                  sllw         s9, s1, t0
                  slti         t3, a1, 132
                  addi         t6, zero, 12 #init loop 0 limit
                  lui          t4, 1046558
sub_4_22_0_t:     slti         s0, a2, -82
                  csrrsi       t4, 0x340, 17
                  addi         s3, s3, 9 #update loop 0 counter
                  mulw         s5, a6, a7
                  mulw         t0, s2, s4
                  addi         t5, gp, -1412
                  bltu         s3, t6, sub_4_22_0_t #branch for loop 0
                  xori         a0, s8, 1882
                  csrrci       a6, 0x340, 27
                  bne          s8, s4, sub_4_22_1_t #branch for loop 1
                  srliw        ra, t6, 15
                  la           a2, region_0+1155 #start riscv_load_store_rand_instr_stream_3
                  sra          a5, s10, s5
                  sltu         t6, s2, tp
                  sw           t5, 109(a2)
                  remw         t5, a6, t0
                  srlw         s5, a6, t3
                  sub          a4, t0, t4
                  slt          s8, a7, a6
                  sra          s8, t1, t2
                  andi         a4, s0, 1589
                  slliw        ra, a4, 25
                  mulw         s6, t5, a3
                  lbu          s4, 156(a2)
                  sb           ra, 248(a2)
                  csrrwi       t6, 0x340, 2
                  sb           sp, 118(a2)
                  auipc        t6, 990474
                  slt          a4, a6, s11
                  add          zero, s6, a7
                  sra          a3, s5, s0
                  nop
                  lh           s5, -9(a2)
                  lb           t6, -81(a2)
                  sub          s10, s6, s2
                  divuw        s5, s4, a7
                  rem          zero, s10, s2
                  lh           gp, 241(a2)
                  srli         t1, s4, 31
                  sh           s10, 57(a2)
                  fence.i
                  sra          tp, a7, a1
                  lw           t3, 169(a2)
                  csrrc        a0, 0x340, zero
                  mul          t4, s11, a3
                  lb           s5, 172(a2)
                  srliw        s0, tp, 4
                  lb           a3, 168(a2)
                  sb           a1, -230(a2)
                  remu         s10, s7, t4
                  sll          s9, a6, s11
                  sb           s7, 165(a2)
                  sb           s4, -215(a2)
                  lbu          tp, -242(a2)
                  lbu          a6, 70(a2)
                  sra          s0, s7, t4
                  lbu          a0, -172(a2)
                  lbu          s8, -148(a2) #end riscv_load_store_rand_instr_stream_3
                  la           s0, region_0+304 #start riscv_load_store_rand_instr_stream_2
                  lw           t2, 1084(s0)
                  csrrsi       t3, 0x340, 13
                  sb           t1, 71(s0)
                  ori          a7, ra, -1358
                  sw           s0, 612(s0)
                  remuw        t1, s10, a2
                  lh           s7, 1486(s0)
                  and          t4, s3, a1
                  lbu          s5, 264(s0)
                  lb           a2, 1017(s0)
                  sub          a6, a5, t4
                  div          s3, ra, sp
                  lh           s3, 350(s0)
                  div          t4, sp, s7
                  lb           s7, 582(s0)
                  sd           s2, 1320(s0)
                  lhu          s6, 774(s0)
                  ori          t3, a2, 1549
                  srl          s5, a3, s4
                  lbu          s10, -130(s0)
                  lbu          a2, 1531(s0)
                  xor          a5, tp, s1
                  sd           t0, 584(s0)
                  lbu          ra, 1613(s0)
                  sra          t2, s3, a7
                  csrrsi       s11, 0x340, 0
                  srli         a2, a2, 34
                  lb           a2, 1207(s0)
                  sb           ra, 323(s0)
                  divw         a7, a0, s9
                  sb           s4, -287(s0)
                  lhu          s11, 532(s0)
                  add          s4, a4, a0
                  sb           a7, 797(s0)
                  auipc        t4, 916958
                  and          t0, t5, t5
                  sll          t4, s2, s5
                  lbu          t0, 873(s0)
                  lb           a7, 497(s0)
                  slli         s5, s7, 34
                  csrrci       a6, 0x340, 9
                  lb           s5, 617(s0)
                  mulh         s11, sp, tp
                  addiw        s9, sp, 105
                  fence.i
                  sh           a0, 1100(s0)
                  sh           gp, 1150(s0)
                  srai         s3, s0, 61
                  andi         a6, a2, 1024
                  sh           t3, 742(s0)
                  lb           a7, 1054(s0)
                  lhu          t2, -8(s0)
                  sh           tp, 698(s0) #end riscv_load_store_rand_instr_stream_2
                  la           s1, region_1+1249 #start load_store_instr_stream_1
                  lw           t3, 175(s1)
                  la           t5, region_0+1915 #start load_store_instr_stream_0
                  lbu          a5, -1283(t5)
                  lbu          t2, -82(s1)
                  lb           a2, 208(s1)
                  lb           a2, -1025(t5)
                  lh           t6, -1505(t5)
                  sb           s10, 227(s1)
                  lh           s9, -651(t5)
                  lbu          a7, -3(s1)
                  sb           ra, 159(s1) #end load_store_instr_stream_1
                  lbu          a3, -1180(t5) #end load_store_instr_stream_0
                  la           a3, region_0+1022 #start riscv_hazard_instr_stream_0
                  lb           a0, -12(a3)
                  mulhsu       a4, t4, a4
                  sltu         a4, s8, a0
                  lb           gp, 15(a3)
                  csrrwi       s8, 0x340, 7
                  divuw        gp, s9, a0
                  mul          t4, gp, a4
                  sh           gp, 16(a3)
                  srli         gp, t4, 40
                  xor          s8, gp, a0
                  fence
                  sh           gp, -4(a3)
                  srli         s9, gp, 24
                  div          a4, s8, gp
                  csrrs        a4, 0x340, s9
                  csrrsi       s9, 0x340, 9
                  nop
                  divuw        s9, a4, t4
                  lbu          s8, 6(a3)
                  remu         s8, s8, a4
                  mulw         a0, gp, s8
                  subw         s9, a4, a4
                  csrrwi       s9, 0x340, 2
                  csrrwi       t4, 0x340, 16
                  sraw         a4, gp, s8
                  lbu          t4, 15(a3)
                  csrrc        a0, 0x340, s8
                  srlw         gp, a0, s8
                  remuw        gp, s8, a0
                  add          s8, gp, a0
                  add          s8, s9, gp
                  sb           s9, 9(a3)
                  subw         gp, t4, a0
                  slli         a0, gp, 6
                  sub          a0, s9, s8
                  sb           a0, -5(a3)
                  sb           s8, 1(a3)
                  .4byte 0x00100073 # ebreak
                  or           t4, s8, s8
                  sh           s9, -2(a3) #end riscv_hazard_instr_stream_0
                  la           a0, region_0+1099 #start riscv_load_store_hazard_instr_stream_1
                  lb           s10, 76(a0)
                  sub          a3, s1, t6
                  .4byte 0x00100073 # ebreak
                  lbu          a2, 24(a0)
                  lh           t5, -223(a0)
                  lb           a4, -223(a0)
                  lhu          s0, 131(a0)
                  sb           t0, -118(a0)
                  sb           a2, -118(a0)
                  lb           t4, -118(a0)
                  sb           t1, -118(a0)
                  lb           s4, -118(a0)
                  lb           s5, -88(a0)
                  sb           s5, -88(a0)
                  sb           s9, 220(a0)
                  and          ra, s10, s8
                  addiw        s3, s9, 15
                  lbu          t3, 220(a0)
                  slt          t6, sp, t4
                  sb           t0, -180(a0)
                  srliw        s3, s2, 3
                  lb           a7, -180(a0)
                  lbu          zero, -180(a0)
                  sltiu        s8, s0, -758
                  sb           s7, 2(a0) #end riscv_load_store_hazard_instr_stream_1
                  la           t6, region_1+727 #start riscv_hazard_instr_stream_4
                  div          a0, t5, t5
                  lbu          a3, -26(t6)
                  mulw         a3, a3, a3
                  mulh         s7, a3, s7
                  divw         s7, a3, a3
                  slli         t4, t5, 60
                  lw           a3, -43(t6)
                  slt          t4, t5, t4
                  lb           a3, 43(t6)
                  andi         a3, a3, -724
                  add          t4, t5, s7
                  or           a0, s7, s7
                  lw           a0, 25(t6)
                  sll          a7, t4, s7
                  sb           s7, 16(t6)
                  lhu          t5, -49(t6)
                  xori         a7, a7, 1586
                  lhu          t4, -41(t6)
                  sltu         a3, s7, t4
                  srliw        s7, a0, 16
                  csrrs        t4, 0x340, a3
                  lb           s7, 33(t6)
                  lb           a0, -57(t6)
                  sb           t5, -58(t6)
                  mulh         a0, a3, a7
                  csrrwi       a7, 0x340, 8
                  lbu          a0, -31(t6)
                  addw         t5, t5, t4
                  divw         t5, a7, a7
                  lbu          a3, -26(t6)
                  remw         a3, a7, a7
                  sb           t4, 44(t6)
                  srai         a7, s7, 34
                  add          a0, a0, a3
                  sh           a0, 59(t6)
                  divuw        s7, a0, a7
                  lbu          t4, -62(t6)
                  sb           s7, 4(t6)
                  fence.i
                  mulh         s7, a7, a3
                  lb           a7, 64(t6) #end riscv_hazard_instr_stream_4
                  la           s3, region_0+1762 #start load_store_instr_stream_1
                  la           a6, region_0+1970 #start load_store_instr_stream_0
                  lbu          s4, 11(s3)
                  sb           a7, -12(a6)
                  sb           s9, -59(s3)
                  lbu          t4, 11(a6)
                  lbu          a7, 15(s3)
                  lbu          a4, 4(s3)
                  sh           t4, 60(s3)
                  lbu          s10, 15(a6)
                  sb           s10, -9(s3)
                  sw           tp, -14(a6)
                  sb           s6, 19(s3)
                  lbu          s4, -20(s3)
                  sb           a6, 5(a6)
                  lbu          t0, 18(s3) #end load_store_instr_stream_1
                  lhu          t4, 12(a6)
                  sb           t6, -2(a6) #end load_store_instr_stream_0
                  la           a4, region_0+1448 #start load_store_instr_stream_0
                  sb           t4, -11(a4)
                  la           a6, region_0+1630 #start load_store_instr_stream_1
                  lhu          a0, -4(a6)
                  sb           sp, 1(a4)
                  lbu          s5, 1(a6)
                  sb           s11, 7(a6)
                  sb           t6, 16(a4)
                  lh           ra, -10(a4)
                  lhu          s6, 10(a6)
                  lbu          t6, 9(a4)
                  lh           t6, -6(a6)
                  lbu          a0, -1(a4)
                  lhu          s7, 6(a6)
                  lbu          t6, 1(a4)
                  sb           zero, -7(a6)
                  lw           t4, 8(a4)
                  lh           s11, 2(a6) #end load_store_instr_stream_1
                  sh           tp, -10(a4)
                  lb           a3, -7(a4) #end load_store_instr_stream_0
                  srai         ra, a7, 17
                  srai         a3, tp, 42
                  divw         a0, a2, s0
                  nop
                  mulw         s4, t5, gp
                  srl          t3, ra, s8
                  sra          a4, t2, t1
                  remuw        s5, a1, a6
                  csrrci       ra, 0x340, 0
                  mulw         s4, s9, s0
                  addw         s7, s0, s10
                  div          s7, s1, a5
                  divw         s1, a2, a6
                  srlw         s3, s3, s1
                  mulh         t4, tp, t2
                  and          t0, s11, zero
                  csrrs        gp, 0x340, zero
                  csrrc        t6, 0x340, zero
                  beq          t5, tp, 31f
                  beq          sp, s2, 20f
20:               fence
                  beq          t1, s1, 28f
                  bgeu         ra, s0, 34f
                  srl          a5, t0, a6
                  andi         t1, t3, 543
                  srlw         t3, s6, t1
                  slliw        gp, s8, 22
                  srli         t2, tp, 63
28:               mulhu        s10, t0, a4
                  divu         s7, s10, ra
                  xori         t0, s6, 39
31:               srl          a5, t1, a5
                  csrrci       s7, 0x340, 6
                  ori          t4, s8, -1278
34:               sraiw        t3, sp, 12
                  remuw        a3, s10, s5
                  mulw         s0, s7, a3
                  blt          a1, s11, 54f
                  divu         s11, ra, s4
                  xori         t3, ra, -1737
                  add          s7, t2, a1
                  subw         t2, a5, s7
                  sllw         a3, sp, s1
                  xori         a5, zero, 5
                  auipc        s0, 1043783
                  srli         s4, t0, 3
                  sltiu        a3, s8, 1692
                  rem          a2, a7, s9
                  add          s10, t3, sp
                  rem          zero, t2, a6
                  remw         s10, s2, a0
                  slti         s7, gp, 289
                  sraiw        t3, a6, 30
                  xor          s6, s0, t2
54:               .4byte 0x00100073 # ebreak
                  ori          t4, tp, -1915
                  remuw        zero, a2, gp
                  andi         s10, s5, 219
                  remw         a5, sp, s9
                  addiw        s9, s8, -383
                  bltu         a6, gp, 76f
                  remuw        a6, a6, t6
                  csrrc        s1, 0x340, sp
                  divw         ra, a0, a1
                  bge          sp, a2, 72f
                  srli         s11, s6, 50
                  addiw        t6, t2, 1203
                  slti         a2, a2, -1718
                  mulhsu       a6, t0, s10
                  ori          a5, s8, 1461
                  sub          s3, ra, a5
                  addw         s7, s3, t6
72:               lui          s9, 980566
                  remw         s10, a6, a1
                  rem          s11, ra, s1
                  andi         s11, t6, 1419
76:               addi         gp, t0, 723
                  slli         gp, gp, 1
                  mulh         s6, s6, tp
                  auipc        s8, 1044952
                  mulhu        s1, t1, s6
                  addi         t5, gp, -1543
                  addi         s9, t2, 1283
                  lui          t2, 765267
                  rem          a3, t5, a2
                  slti         gp, a5, -8
                  sra          a3, s2, a5
                  subw         a3, a7, t5
                  mulw         a2, t3, tp
                  div          s4, s0, a1
                  sub          s10, t4, s8
                  csrrw        s7, 0x340, t1
                  csrrw        s7, 0x340, t6
                  sltiu        t2, s0, -255
                  slli         a4, gp, 47
                  csrrwi       tp, 0x340, 3
                  fence.i
                  xori         s11, a1, -801
                  sltu         t0, t4, a7
                  addi         tp, gp, 1724
                  mulw         a0, a5, t3
                  slt          zero, ra, a1
                  sltu         a2, s4, a3
                  sraiw        gp, t4, 12
                  csrrs        t6, 0x340, zero
                  slti         s8, s1, -830
                  mulhu        s7, s9, s11
                  srai         t4, s5, 58
                  xor          gp, s11, s6
                  sllw         s3, t0, sp
                  sraiw        s7, a7, 22
                  sra          a0, t2, a1
                  mulw         tp, a0, t0
                  slt          t4, a3, s4
                  or           s6, t4, a6
                  csrrwi       t0, 0x340, 16
                  mulhsu       t3, s1, s6
                  mul          a2, a1, a1
                  addi         a4, s8, 1636
                  bne          a4, a6, 136f
                  remuw        zero, s2, t0
                  bne          s8, ra, 132f
                  lui          t0, 766803
                  csrrs        t1, 0x340, t5
                  xori         s9, zero, 1967
                  bge          s3, s8, 128f
                  srlw         t0, t6, s7
                  sll          a3, t0, s0
128:              mulhu        gp, s4, a2
                  srai         tp, zero, 59
                  bgeu         t1, s3, 132f
                  sub          s3, s11, s6
132:              fence.i
                  mulhsu       t4, s6, ra
                  mulhsu       s8, ra, s2
                  ori          t3, s9, 1884
136:              blt          a6, a7, 154f
                  sll          s3, s0, a0
                  div          s1, zero, tp
                  addw         t6, t4, ra
                  addi         tp, s8, 227
                  srl          zero, a1, t6
                  bgeu         a1, s4, 157f
                  mulhu        s1, t5, s2
                  blt          s0, ra, 161f
                  sll          ra, a1, t5
                  addw         s5, t6, s0
                  slt          s8, s1, tp
                  addi         t5, t6, -1102
                  divu         a3, s4, t5
                  andi         a5, s3, -413
                  lui          t2, 485658
                  slt          a3, s3, a2
                  mulh         gp, s1, gp
154:              divw         t5, a1, a7
                  mulhu        s9, s1, s0
                  sraiw        a2, s0, 5
157:              slli         s9, s4, 17
                  bne          t0, a4, 164f
                  sraiw        a4, t4, 6
                  remw         s5, s0, a0
161:              remw         s0, s1, s8
                  addw         s4, t6, t1
                  remuw        a2, s10, a1
164:              fence.i
                  sra          a5, t4, s8
                  sltu         s8, s3, ra
                  fence
                  srlw         s0, t4, s1
                  mulhu        s7, t2, t6
                  addi         a5, a6, 345
                  srliw        s6, s5, 28
                  csrrwi       t4, 0x340, 29
                  subw         a4, t4, t1
                  bgeu         gp, gp, 189f
                  bge          gp, s5, 179f
                  srai         t1, a7, 12
                  addw         s11, a4, t5
                  xori         s6, s3, 1061
179:              bgeu         t6, zero, 193f
                  bne          t4, a2, 197f
                  slli         s3, zero, 43
                  and          s0, s11, s0
                  csrrwi       zero, 0x340, 1
                  csrrwi       s1, 0x340, 20
                  srliw        a7, a6, 28
                  srai         a7, s7, 62
                  remu         t4, t1, a3
                  add          gp, a3, zero
189:              slti         s5, t1, -1549
                  mulhu        a4, t5, s0
                  srliw        s11, a3, 4
                  sll          t5, t1, s9
193:              slt          tp, a2, s6
                  sub          s7, t3, a6
                  lui          a3, 450541
                  fence.i
197:              mul          gp, a3, tp
                  csrrc        s7, 0x340, s7
                  csrrc        gp, 0x340, zero
                  slti         s9, t0, -420
                  bgeu         zero, s1, 216f
                  sraw         zero, s4, sp
                  csrrwi       gp, 0x340, 2
                  .4byte 0x00100073 # ebreak
                  mul          t1, s8, ra
                  addiw        t5, a2, -94
                  bgeu         s9, s4, 211f
                  divw         s0, ra, s8
                  sraiw        a3, sp, 8
                  srl          s10, sp, t5
211:              slti         s11, a6, -1118
                  lui          t5, 488406
                  sub          s10, gp, a0
                  beq          s5, a5, 220f
                  sraiw        a4, a7, 27
216:              add          t5, t1, s9
                  sllw         s3, s9, t3
                  csrrc        a6, 0x340, a2
                  srlw         t0, a2, s6
220:              sraw         t4, t5, s3
                  csrrw        s9, 0x340, s4
                  sub          a4, gp, sp
                  sll          ra, t3, s5
                  sra          s11, t0, t2
                  subw         s1, tp, a2
                  bge          s9, t4, 231f
                  or           s0, ra, t1
                  ori          s9, t0, 1022
                  xori         s5, a5, -1638
                  sll          s0, s7, t1
231:              xor          a4, t5, s3
                  mulw         s0, a7, a7
                  srliw        s8, s3, 2
                  sltiu        t3, t4, -1469
                  remuw        a0, s6, ra
                  srli         a7, t1, 16
                  blt          s0, t5, 239f
                  csrrw        a6, 0x340, t1
239:              addiw        t3, s2, -1416
                  sltiu        t0, a0, -204
                  slti         t0, s1, 123
                  sub          s7, s2, a5
                  csrrsi       zero, 0x340, 0
                  divu         tp, s0, s6
                  srl          tp, a7, a2
                  slliw        t5, t6, 26
                  .4byte 0x00100073 # ebreak
                  addi         s4, a6, -1453
                  srl          a7, t1, s9
                  blt          ra, s7, 258f
                  remu         a7, s0, s3
                  add          a3, a1, t5
                  bge          ra, gp, 266f
                  rem          zero, a2, ra
                  sltiu        s8, a2, 225
                  addi         s5, t1, -2023
                  addw         a4, zero, t1
258:              divu         t6, s6, sp
                  sraiw        t4, a2, 21
                  remuw        s1, t3, s1
                  bne          t2, zero, 265f
                  andi         a5, ra, 125
                  bge          a6, tp, 268f
                  .4byte 0x00100073 # ebreak
265:              srliw        ra, zero, 7
266:              sll          s8, s6, s1
                  subw         s3, s11, s1
268:              srlw         zero, s9, s11
                  remuw        a4, s6, s0
                  slliw        t2, ra, 18
                  or           s4, t5, t2
                  or           a7, sp, tp
                  mulhu        tp, t4, ra
                  beq          a3, zero, 293f
                  divu         s9, t5, a1
                  beq          a5, t5, 283f
                  sltiu        a7, t3, 774
                  csrrw        s5, 0x340, t1
                  srli         t4, a6, 5
                  slli         s4, gp, 43
                  fence.i
                  addi         t0, s10, -1958
283:              mul          s3, t5, s0
                  fence.i
                  srliw        zero, tp, 3
                  srliw        tp, t1, 1
                  mulh         a3, s0, tp
                  csrrc        s11, 0x340, zero
                  slt          a5, a3, s0
                  beq          gp, t0, 307f
                  addi         ra, a0, -73
                  subw         s11, a7, s10
293:              sllw         tp, s11, s3
                  auipc        s4, 524048
                  sraiw        s3, a1, 29
                  mulh         t5, s4, s9
                  srl          s5, sp, a7
                  ori          t3, ra, -1175
                  sll          s8, s11, t3
                  xori         s3, a7, 201
                  addiw        s1, t6, 62
                  and          s4, s2, s2
                  bgeu         s0, t2, 310f
                  divuw        s1, s4, t5
                  .4byte 0x00100073 # ebreak
                  and          s3, a3, zero
307:              mulh         t2, s8, a3
                  lui          a3, 1044883
                  remu         s3, a7, tp
310:              csrrs        gp, 0x340, zero
                  xori         a5, s8, -243
                  srli         tp, s8, 56
                  sub          zero, s0, s7
                  slt          gp, a4, gp
                  ori          s7, t4, -740
                  sraw         s6, a7, s7
                  bltu         s9, a4, 324f
                  beq          t5, s10, 332f
                  remw         s10, s5, a7
                  mulw         s6, a5, a1
                  srai         t4, t1, 50
                  fence.i
                  andi         s0, t0, 1414
324:              addi         t5, s5, -541
                  auipc        a6, 1024507
                  and          s1, a1, a3
                  remw         t2, s11, zero
                  bltu         a2, s6, 345f
                  srai         t6, s0, 17
                  csrrci       t2, 0x340, 0
                  xor          t4, t4, s4
332:              csrrw        s10, 0x340, s0
                  rem          s10, a4, s11
                  mulw         ra, s3, a0
                  sra          s3, t6, ra
                  slti         a7, t6, -1593
                  div          s8, s7, t6
                  mulhsu       t3, t0, a0
                  csrrs        s0, 0x340, s8
                  blt          a2, ra, 353f
                  or           a3, a5, t5
                  ori          a6, s10, -518
                  csrrw        a3, 0x340, a7
                  divu         zero, s10, s8
345:              remuw        s0, t3, s8
                  andi         a7, s10, 705
                  divw         s1, s9, a6
                  sltiu        s4, s9, 356
                  sra          s10, t3, zero
                  sllw         t1, t6, zero
                  sraw         t2, s2, gp
                  remw         a6, t5, a6
353:              beq          zero, s5, 372f
                  fence
                  subw         ra, tp, s3
                  addiw        ra, s9, 428
                  bltu         a6, s1, 358f
358:              srai         ra, a5, 50
                  mulw         s11, a4, a6
                  csrrs        ra, 0x340, s3
                  xori         zero, ra, -351
                  fence.i
                  add          t0, t2, s4
                  remu         zero, a3, tp
                  rem          a7, s10, s6
                  rem          a2, s2, s10
                  csrrsi       a4, 0x340, 4
                  srl          t1, a3, s10
                  bne          s10, gp, 374f
                  and          s9, t0, s1
                  slt          gp, s2, a7
372:              sraw         s4, s1, s4
                  bne          s3, gp, 388f
374:              add          s0, s8, s8
                  bne          a5, s0, 379f
                  beq          s4, s3, 393f
                  rem          s6, sp, zero
                  slti         t3, a3, -959
379:              sltiu        a2, s1, -1622
                  lui          a0, 751769
                  sllw         a6, t1, a1
                  xor          a5, s2, t2
                  bgeu         a4, a3, 388f
                  blt          sp, s0, 401f
                  mul          a7, a7, s0
                  beq          s5, t5, 388f
                  sltu         gp, s11, t6
                  csrrc        zero, 0x340, zero
                  mulw         s3, a3, a2
                  la           s4, sub_5
                  addi         s4, s4, 278
                  bltu         a5, a7, sub_4_j8 #branch to jump instr
                  nop
                  mulhsu       a5, a7, s3
sub_4_j8:         jalr         t4, s4, -277 #jump sub_4 -> sub_5
                  divu         s8, t4, s4
388:              bltu         t6, s8, 391f
                  mulhsu       s6, a0, tp
                  divuw        a5, s5, zero
391:              .4byte 0x00100073 # ebreak
                  srliw        s8, a6, 6
393:              beq          a2, tp, 405f
                  mul          a2, s9, s1
                  slli         a0, a2, 28
                  bltu         sp, a6, 411f
                  andi         s9, a7, 628
                  bne          s1, s9, 411f
                  rem          t4, gp, a2
                  mulhsu       s6, t0, s0
401:              mul          s9, tp, a2
                  and          a4, a7, s0
                  xor          s6, a7, s6
                  and          t4, a7, s11
405:              csrrsi       a3, 0x340, 5
                  addw         a0, ra, s1
                  and          a5, a1, tp
                  mulhsu       t2, t5, t4
                  sllw         s1, s10, s2
                  csrrs        tp, 0x340, a4
411:              fence
                  ori          s11, s5, -124
                  nop
                  divuw        s4, a6, s11
                  srai         a3, a1, 7
                  sll          t4, a5, s8
                  srlw         s7, s2, a0
                  or           a0, s7, s6
                  bge          s4, tp, sub_4_j7 #branch to jump instr
                  srai         s8, ra, 49
                  remuw        s3, a4, s4
                  slti         a0, tp, 1931
                  mulh         t0, s1, s11
                  or           t5, s8, tp
sub_4_j7:         jal          t4, sub_5 #jump sub_4 -> sub_5
                  sll          tp, a4, s5
                  slliw        s9, t1, 23
                  beq          a6, a5, 425f
                  xori         a4, ra, -1413
                  srl          t4, s7, t4
                  sltu         s5, t1, a4
425:              mulhsu       a6, s11, s5
                  remu         a5, a7, gp
                  sltiu        a5, tp, 1225
                  divw         s7, a2, s7
                  sub          t1, a0, sp
                  addw         t3, s4, a7
                  mulh         s9, t2, s11
                  csrrwi       ra, 0x340, 24
                  .4byte 0x00100073 # ebreak
                  csrrsi       s10, 0x340, 0
                  slliw        s4, s2, 20
                  csrrw        a7, 0x340, s9
                  bge          s11, t4, 443f
                  add          t0, s3, gp
                  or           t1, t0, s7
                  srliw        s7, s8, 18
                  sll          s5, s7, a4
                  ori          zero, t6, 629
443:              csrrsi       a7, 0x340, 14
                  .4byte 0x00100073 # ebreak
                  remuw        s6, s1, ra
                  andi         s0, sp, 282
                  and          a7, s9, s2
                  bgeu         gp, a2, 456f
                  sltu         zero, t2, t0
                  slli         a4, s5, 48
                  xori         a5, s5, 457
                  remu         a5, a1, s4
                  subw         tp, s2, tp
                  sltu         s11, s11, s4
                  addw         s0, t2, t0
456:              csrrc        t6, 0x340, zero
                  remu         zero, a5, s0
                  sllw         t6, t6, s2
                  srlw         s8, t2, sp
                  srai         s7, a1, 4
                  slliw        t3, tp, 5
                  mul          s11, s2, s11
                  csrrci       s5, 0x340, 9
                  mulw         a2, s5, t4
                  csrrwi       s9, 0x340, 23
                  bne          t2, t5, 477f
                  beq          a1, tp, 469f
                  srliw        s1, s3, 21
469:              srlw         t5, zero, a6
                  and          s9, t1, a2
                  div          a6, tp, ra
                  slliw        s5, a7, 0
                  nop
                  slli         s5, a0, 23
                  bltu         t0, s0, 481f
                  srli         a3, a4, 26
477:              subw         t4, s3, t5
                  mulh         tp, a5, s9
                  sltu         s4, s2, sp
                  blt          s4, a6, 496f
481:              bgeu         a2, a5, 485f
                  divuw        a2, a7, s10
                  auipc        s7, 639936
                  sub          s5, a5, t0
485:              xor          s9, a5, s11
                  csrrs        s10, 0x340, s3
                  divu         s7, tp, a0
                  csrrwi       s9, 0x340, 5
                  mulw         s8, a3, a7
                  srl          s11, s9, a7
                  ori          t0, s0, 540
                  nop
                  bltu         s9, s1, 508f
                  sraiw        s6, t6, 27
                  bge          a4, a4, 503f
                  la           t1, region_1+164 #start riscv_load_store_hazard_instr_stream_2
                  lb           s1, 21(t1)
                  lb           t0, 3(t1)
                  sb           s1, 3(t1)
                  mulhsu       s9, s0, t6
                  lb           s8, 37(t1)
                  nop
                  fence.i
                  lbu          a6, 37(t1)
                  xor          s0, t4, s0
                  lbu          t4, -29(t1)
                  lb           a0, -29(t1)
                  sb           t3, -29(t1)
                  lb           s3, 43(t1)
                  lbu          a3, 43(t1)
                  lbu          ra, -11(t1)
                  sb           s0, -11(t1)
                  lb           a2, -11(t1)
                  sb           sp, -29(t1)
                  lwu          s5, -52(t1)
                  lhu          s5, -52(t1)
                  ld           gp, -52(t1)
                  sb           t3, -52(t1)
                  mul          t2, ra, s0
                  sb           ra, -5(t1)
                  lbu          t2, -5(t1) #end riscv_load_store_hazard_instr_stream_2
496:              csrrci       t4, 0x340, 13
                  sraiw        s3, a6, 5
                  bne          a0, s3, 516f
                  remu         s7, a7, t0
                  csrrwi       s9, 0x340, 7
                  csrrci       t6, 0x340, 10
                  rem          a4, s9, sp
503:              ori          t5, a4, -646
                  mul          t6, t6, ra
                  sub          gp, s8, s0
                  subw         a3, s10, t6
                  csrrsi       t2, 0x340, 29
508:              addiw        s9, a3, -2015
                  mulw         a0, s3, ra
                  srliw        t2, tp, 17
                  sub          t5, a7, a1
                  addiw        a7, a4, 665
                  csrrwi       s11, 0x340, 24
                  slt          a6, a4, a5
                  mulhu        s3, s4, a2
516:              andi         t0, a3, 639
                  srl          s8, a5, s8
                  srliw        a0, a4, 22
                  beq          gp, t6, 534f
                  blt          t2, a4, 527f
                  ori          a4, t0, 1531
                  bgeu         sp, s11, 524f
                  add          s8, t1, s0
524:              fence.i
                  addiw        zero, zero, -59
                  and          s3, a4, s8
527:              csrrw        a6, 0x340, t6
                  or           a6, a7, a0
                  sltiu        t1, s7, -1697
                  mulh         t1, t6, s4
                  bne          a1, s8, 549f
                  fence
                  and          a3, a1, t5
534:              sra          s1, a6, s11
                  nop
                  bge          t2, a0, 542f
                  sraw         s4, t2, a0
                  slti         tp, s6, -359
                  srl          t2, s0, a4
                  csrrc        s0, 0x340, zero
                  slli         gp, a3, 12
542:              srai         a5, s1, 33
                  srai         s4, s1, 56
                  sltiu        t0, ra, 1352
                  andi         gp, t0, -1673
                  srlw         a3, s1, s0
                  subw         t2, s1, sp
                  divw         a2, s5, t4
549:              andi         zero, s10, -542
                  remw         s7, a0, t1
                  csrrci       a2, 0x340, 0
                  add          s10, gp, t5
                  sllw         a7, s4, s11
                  slli         s3, sp, 30
                  csrrsi       s10, 0x340, 30
                  csrrwi       a5, 0x340, 0
                  auipc        t4, 204194
                  csrrc        s8, 0x340, a6
                  csrrw        a3, 0x340, tp
                  div          a3, a6, t5
                  add          a7, t4, t5
                  sllw         t4, ra, t5
                  rem          a7, s11, s6
                  rem          a2, s3, a2
                  xori         s11, a4, -1614
                  sub          t4, t0, sp
                  sltu         ra, a2, s3
                  divu         a0, s2, s4
                  csrrsi       s3, 0x340, 25
                  slti         s10, sp, 1665
                  div          s10, t5, s1
                  mulhsu       s11, a0, s3
                  sllw         a5, t1, a7
                  addw         gp, sp, a4
                  csrrci       s1, 0x340, 29
                  csrrwi       s8, 0x340, 31
                  csrrsi       t0, 0x340, 14
                  csrrs        s9, 0x340, zero
                  srl          t4, t6, tp
                  sllw         s7, zero, t1
                  nop
                  auipc        s3, 358522
                  addi         s9, zero, -950
                  addi         t2, a3, 749
                  slt          zero, t5, a1
                  and          s9, a1, s1
                  auipc        s1, 492089
                  csrrw        s10, 0x340, a1
                  lui          ra, 1039876
                  sraiw        s9, s5, 12
                  bgeu         a5, t5, 598f
                  beq          a4, a5, 606f
                  add          s3, sp, a4
                  addi         a4, a3, 1802
                  addi         s11, t0, -607
                  and          zero, gp, sp
                  sra          s3, s4, s2
598:              divw         gp, gp, s5
                  mulhu        t2, a0, a3
                  srl          t1, a1, t4
                  srai         s1, t2, 23
                  csrrc        a4, 0x340, s7
                  csrrwi       s6, 0x340, 11
                  remw         s4, s7, s2
                  divuw        s4, sp, t5
606:              mul          s3, tp, t0
                  remu         a5, zero, sp
                  sraw         s0, s7, a3
                  nop
                  srlw         t4, t0, s11
                  srli         t4, s3, 24
                  csrrci       s10, 0x340, 25
                  srai         s8, t5, 56
                  sltiu        s11, a6, -932
                  fence
                  csrrs        s4, 0x340, zero
                  xor          t2, s4, t2
                  nop
                  addw         t5, gp, a2
                  srl          a6, t5, s5
                  sltiu        t5, a4, 1097
                  remw         s7, zero, sp
                  sltiu        ra, t5, -851
                  slli         t1, a6, 24
                  divu         s5, a7, a2
                  ori          a4, tp, -1737
                  xor          s0, a0, s3
                  subw         gp, sp, t5
                  srli         s5, ra, 46
                  sllw         t1, s7, a7
                  sltiu        s5, t3, 319
                  fence.i
                  csrrc        a3, 0x340, zero
                  andi         s11, a6, -2016
                  mulhu        s9, s2, s10
                  sraiw        s5, s11, 12
                  and          t4, tp, s5
                  sll          a0, s4, a1
                  sll          a7, s11, gp
                  remu         a3, s6, s8
                  csrrwi       t5, 0x340, 6
                  rem          a6, zero, a5
                  mulhu        s5, a1, s5
                  xor          t4, ra, s0
                  sra          s7, ra, s7
                  sltiu        a5, s7, 1730
                  bgeu         gp, sp, 664f
                  csrrs        t0, 0x340, zero
                  xor          s5, s8, s4
                  ori          s3, a3, -565
                  mulw         t4, tp, t4
                  rem          a4, t5, a4
                  sra          gp, a6, s3
                  divw         s6, s8, s3
                  csrrs        tp, 0x340, zero
                  sraiw        s1, a4, 5
                  bge          t3, s11, 659f
                  and          zero, t3, a3
659:              auipc        s0, 1046167
                  sra          s10, t4, a1
                  mulhu        zero, s9, gp
                  sltu         s6, s10, s0
                  sll          a2, s8, ra
664:              slliw        t6, t2, 19
                  addw         a6, a4, t6
                  mulhsu       a2, t0, s2
                  mulhsu       s3, a5, t5
                  slli         a5, a3, 1
                  divu         a3, s8, s10
                  bne          ra, t3, 675f
                  divuw        a5, a6, t2
                  lui          s4, 981138
                  slti         t0, sp, 766
                  .4byte 0x00100073 # ebreak
675:              mul          s9, s8, s7
                  slliw        t2, s1, 31
                  sltiu        a4, t3, -1670
                  addiw        ra, t5, 932
                  divw         ra, a6, a1
                  slliw        a4, a6, 0
                  fence
                  srlw         s0, sp, s0
                  xori         t0, s10, 1181
                  sraiw        s11, a4, 13
                  bltu         ra, t2, 686f
686:              bne          s4, s9, 694f
                  auipc        ra, 521034
                  xor          t2, tp, s2
                  srlw         a4, t3, a1
                  srli         t5, t5, 30
                  beq          t5, s11, 708f
                  slt          s1, t2, a3
                  div          t3, a2, s4
694:              bne          s6, s10, 698f
                  sltu         a2, gp, s11
                  remu         s11, gp, t6
                  csrrci       s7, 0x340, 0
                  la           t1, region_0+234 #start riscv_hazard_instr_stream_2
                  sb           s10, -16(t1)
                  lbu          t2, 11(t1)
                  sltiu        s11, ra, -667
                  remuw        s10, s10, ra
                  mul          a7, a0, s11
                  sraw         t2, s11, s10
                  lb           s11, -12(t1)
                  sb           ra, -4(t1)
                  fence
                  lbu          ra, 13(t1)
                  slliw        s10, s10, 17
                  divu         s11, s11, a0
                  lh           a7, 8(t1)
                  mul          ra, ra, t2
                  sb           t2, -1(t1)
                  sb           a0, 11(t1)
                  sb           s11, -7(t1)
                  add          s11, a0, s11
                  lh           ra, 16(t1)
                  lh           t2, -10(t1)
                  auipc        ra, 915085
                  and          a7, ra, ra
                  lbu          t2, -2(t1)
                  nop
                  lb           s10, -11(t1)
                  auipc        a7, 785710
                  lhu          a0, -4(t1)
                  sltu         s11, a7, s11
                  xor          s10, t2, a0
                  remu         s11, s11, s10
                  sltu         t2, t2, a7
                  srlw         s10, a0, s11
                  lwu          ra, 6(t1)
                  sb           ra, 15(t1)
                  srlw         a0, a7, a7
                  lb           a7, 4(t1)
                  mulw         a7, a0, ra
                  lb           t2, 4(t1)
                  divw         s10, a0, t2
                  sltu         a7, s10, a7
                  lbu          s10, 5(t1)
                  lb           a7, 15(t1)
                  xori         s10, ra, -185
                  lbu          ra, -4(t1)
                  sll          ra, s10, ra
                  andi         t2, a0, 1379
                  ori          a0, a7, 1637
                  lw           s10, 2(t1)
                  sll          s11, a7, a0
                  sub          s10, a7, s10
                  lb           a7, 11(t1)
                  lh           s10, 4(t1) #end riscv_hazard_instr_stream_2
698:              sraiw        s4, t4, 29
                  addi         a0, t3, -1248
                  remuw        a0, tp, zero
                  lui          s11, 741254
                  csrrci       s8, 0x340, 0
                  slliw        tp, s7, 12
                  sraw         t6, s2, a3
                  sub          a2, gp, a5
                  csrrs        s7, 0x340, zero
                  csrrci       t0, 0x340, 0
708:              add          ra, s10, s6
                  auipc        s5, 1029354
                  sltu         t3, s1, s4
                  sub          tp, t4, a1
                  mulw         s9, a7, s10
                  .4byte 0x00100073 # ebreak
                  bne          sp, s9, 730f
                  fence.i
                  csrrci       s9, 0x340, 0
                  srai         zero, t2, 45
                  sraw         gp, s0, s5
                  remuw        a3, t2, s11
                  remu         t6, s5, a7
                  srli         tp, sp, 42
                  divu         a3, t6, t1
                  remuw        a5, s3, a4
                  and          a4, a5, a0
                  divu         a3, s4, a4
                  fence
                  remuw        s0, a4, t1
                  and          t2, t1, s11
                  csrrsi       a0, 0x340, 0
730:              slt          a4, gp, s9
                  fence
                  div          a5, s9, s11
                  slt          t1, a5, s6
                  .4byte 0x00100073 # ebreak
                  beq          tp, a5, 748f
                  blt          a7, s2, 740f
                  addiw        tp, s3, 1475
                  sltu         a7, a1, ra
                  sub          a6, t4, s4
740:              sra          zero, a2, a6
                  xori         zero, a4, 1493
                  .4byte 0x00100073 # ebreak
                  srai         a4, s1, 6
                  sra          tp, s9, gp
                  xor          t5, s8, sp
                  csrrc        a3, 0x340, tp
                  add          t0, t2, s5
748:              divu         s6, t2, t0
                  sraiw        a7, sp, 31
                  subw         s4, s2, s9
                  andi         t3, s8, -924
                  addiw        a3, sp, -1669
                  slli         s10, s3, 59
                  slliw        s4, s11, 29
                  beq          s2, t3, 763f
                  fence
                  sltiu        a7, t6, 302
                  sraw         a6, t5, s2
                  rem          s10, s2, t1
                  xori         a0, s3, -1782
                  andi         gp, s7, -711
                  bgeu         s3, s1, 773f
763:              nop
                  divuw        t4, a3, s8
                  beq          s6, t3, 777f
                  subw         a3, a0, s8
                  add          ra, s3, a6
                  subw         t1, a4, s10
                  divu         s9, s9, s8
                  divuw        t2, s8, t6
                  slti         a3, s8, 599
                  mulh         a7, t4, a3
773:              remu         t4, t3, gp
                  sraiw        t1, t0, 25
                  mulw         s7, s7, t1
                  mulh         a2, a2, a1
777:              xor          s10, t4, s8
                  .4byte 0x00100073 # ebreak
                  div          s3, s2, s1
                  addi         t3, a2, 1870
                  fence.i
                  .4byte 0x00100073 # ebreak
                  blt          s3, a2, 788f
                  div          s4, ra, t2
                  divu         a4, t5, t1
                  sraw         s4, s7, t3
                  bge          t5, a1, 804f
788:              csrrc        s9, 0x340, a0
                  csrrwi       t0, 0x340, 6
                  srliw        s1, t6, 10
                  la           t1, region_0+1783 #start riscv_load_store_rand_instr_stream_0
                  or           t3, zero, t4
                  sb           s7, -998(t1)
                  div          t2, a3, s0
                  csrrci       t6, 0x340, 0
                  add          ra, s2, ra
                  lbu          s11, -444(t1)
                  lh           tp, -1281(t1)
                  lb           t5, -268(t1)
                  sb           a4, -1747(t1)
                  lb           a3, -1725(t1)
                  slliw        t3, t3, 23
                  lh           t5, -1661(t1)
                  slliw        a6, a3, 20
                  xor          a3, t2, t0
                  lh           a2, -695(t1)
                  lh           s4, -1563(t1)
                  auipc        a2, 900157
                  lbu          s9, -1382(t1)
                  lb           a7, -1148(t1)
                  lbu          zero, -188(t1)
                  csrrwi       s9, 0x340, 11
                  sub          t5, t4, t1
                  lb           s0, -452(t1)
                  divw         gp, s3, s2
                  sw           s1, -1379(t1)
                  addw         s6, s5, gp
                  addw         a3, s6, s7
                  lbu          s7, -848(t1)
                  lbu          a0, -634(t1)
                  srl          s11, s4, ra
                  sw           s8, -627(t1)
                  div          ra, s8, zero
                  sub          zero, s3, a3
                  fence.i
                  lbu          s11, -1425(t1)
                  sh           t3, -149(t1)
                  nop
                  sllw         s10, s11, s8
                  lbu          s5, -795(t1)
                  csrrsi       a2, 0x340, 31
                  csrrc        tp, 0x340, a2
                  csrrwi       t4, 0x340, 1
                  sh           s6, -1159(t1)
                  subw         s11, t5, s9
                  sra          s8, s7, s10
                  csrrsi       s11, 0x340, 30
                  csrrsi       a4, 0x340, 7
                  lb           t0, 59(t1)
                  lb           s3, -133(t1) #end riscv_load_store_rand_instr_stream_0
                  sub          t3, t6, s1
                  remuw        s4, s2, s7
                  srliw        a4, s2, 28
                  divuw        t4, t6, t1
                  fence
                  fence
                  rem          t4, tp, s10
                  rem          t0, s3, t3
                  addiw        s9, s2, -419
                  csrrc        s3, 0x340, ra
                  bltu         t1, t6, 818f
                  csrrwi       t0, 0x340, 17
                  srliw        s11, t3, 29
804:              remuw        a3, s6, s11
                  csrrwi       a0, 0x340, 9
                  .4byte 0x00100073 # ebreak
                  or           a0, s6, a5
                  andi         a0, s3, -1175
                  bltu         s2, s4, 822f
                  addw         t5, t0, a2
                  slt          a7, s3, t3
                  .4byte 0x00100073 # ebreak
                  srli         s11, t0, 17
                  srlw         zero, s0, s1
                  csrrci       s6, 0x340, 0
                  srl          s10, s10, t6
                  lui          s11, 516263
818:              rem          s8, s4, s5
                  sra          a5, t4, tp
                  beq          s3, sp, 823f
                  srli         s5, s11, 58
822:              fence.i
823:              sraiw        t0, t2, 3
                  or           t0, s0, t6
                  xori         a4, s10, 1159
                  mulw         t1, s0, s0
                  subw         s5, a4, gp
                  xori         t6, s3, -631
                  sll          gp, s1, a6
                  remuw        t3, s1, a7
                  xor          s10, s5, sp
                  remu         s6, s0, gp
                  add          a0, a5, a4
                  lui          t1, 622408
                  or           s9, zero, a0
                  div          s11, s11, tp
                  remu         s10, t1, s5
                  sll          a5, zero, s10
                  slt          t6, a7, a1
                  div          s10, t6, gp
                  remw         gp, a7, gp
                  csrrwi       s4, 0x340, 18
                  nop
                  slliw        t0, a4, 9
                  subw         s1, tp, a2
                  divw         gp, s6, a3
                  sraiw        s6, a2, 15
                  srl          tp, s5, s7
                  sraiw        t4, s10, 4
                  slt          gp, a2, ra
                  mulh         s1, a3, t1
                  sraiw        s1, a4, 6
                  add          zero, tp, a0
                  rem          a3, zero, s8
                  csrrsi       a4, 0x340, 28
                  nop
                  fence
                  sll          t1, gp, zero
                  slli         a0, s4, 60
                  xor          a4, ra, s9
                  sraw         a3, a1, a3
                  fence.i
                  slli         a2, s4, 34
                  bne          a7, a4, 868f
                  srli         a3, t4, 15
                  mulw         a3, a1, t2
                  lui          s7, 987230
868:              slti         s0, t6, 1439
                  lui          s5, 1046409
                  or           s10, s11, t1
                  remu         s11, gp, s5
                  auipc        a4, 488702
                  bltu         t3, s1, 892f
                  sub          zero, s1, a3
                  mulhu        a0, a3, t5
                  beq          s11, s8, 882f
                  addiw        s10, t6, -194
                  divu         t6, sp, a1
                  bge          sp, t3, 894f
                  blt          s6, t4, 895f
                  mulhu        s7, ra, s10
882:              slti         t4, a5, 1345
                  addiw        s11, a5, -1022
                  sraiw        s3, t0, 14
                  sltiu        tp, a6, 1331
                  rem          t2, s11, s2
                  sll          s0, a2, t3
                  srai         s6, sp, 39
                  bgeu         a1, s0, 893f
                  ori          s1, s9, -931
                  mulhu        s4, s2, s5
892:              div          s6, t4, t6
893:              csrrc        a2, 0x340, zero
894:              addi         a2, gp, 1676
895:              fence.i
                  auipc        t5, 981538
                  subw         a6, gp, t0
                  slt          t5, t2, a1
                  csrrs        s10, 0x340, zero
                  csrrsi       t1, 0x340, 0
                  sub          s7, s5, t2
                  remu         s1, t4, s7
                  addw         s10, t6, a7
                  or           t3, s6, s8
                  sraw         s1, tp, zero
                  csrrw        a3, 0x340, a3
                  or           s9, s11, zero
                  csrrwi       a3, 0x340, 21
                  srlw         s6, t1, s0
                  mul          a2, a5, s2
                  remuw        t0, a6, s0
                  add          a5, t3, ra
                  bge          a5, t3, 929f
                  bgeu         a0, t4, 919f
                  csrrs        t6, 0x340, tp
                  divu         s8, t0, a4
                  mulw         t3, s8, a6
                  csrrsi       s7, 0x340, 0
919:              nop
                  sraiw        s1, s7, 12
                  srli         s6, ra, 54
                  divuw        a3, a1, gp
                  srli         a3, s11, 52
                  slli         t1, tp, 47
                  sraw         a6, t3, s7
                  addiw        tp, s2, 1383
                  auipc        a6, 523946
                  srlw         ra, s2, gp
929:              ori          a6, s7, 1473
                  sraw         s6, a6, t3
                  xor          tp, s7, s2
                  rem          t0, s9, t0
                  sll          zero, s6, s7
                  remw         a4, t4, s9
                  subw         t1, a3, s5
                  addiw        s8, t5, 1343
                  beq          a5, t6, 943f
                  nop
                  divuw        a2, s5, s3
                  csrrc        t4, 0x340, t5
                  ori          tp, a3, -2012
                  xori         a6, s11, 1519
943:              divuw        ra, gp, a3
                  divw         s10, s0, a3
                  csrrwi       s10, 0x340, 15
                  slliw        zero, a5, 11
                  srai         tp, t5, 13
                  csrrwi       gp, 0x340, 10
                  slli         t6, s5, 37
                  xor          s8, a5, a5
                  div          t0, sp, s1
                  mulhsu       a7, zero, s2
                  subw         s7, s9, zero
                  sltu         gp, s10, a7
                  remuw        t2, gp, a3
                  sra          a3, sp, s10
                  mulhu        t6, t6, s6
                  sltiu        s0, a4, -1685
                  ori          s8, t0, -558
                  divu         a2, ra, s5
                  blt          s11, t0, 965f
                  sub          t1, a4, a0
                  remw         a0, a0, a0
                  srlw         a6, t2, ra
965:              csrrsi       s3, 0x340, 10
                  addw         tp, s0, t6
                  .4byte 0x00100073 # ebreak
                  fence.i
                  slli         s8, s8, 30
                  bne          a6, s5, 983f
                  srliw        s9, s5, 16
                  add          ra, tp, s8
                  srl          t3, s6, s8
                  sraiw        t2, sp, 30
                  bltu         s9, a6, 990f
                  rem          s3, a0, t0
                  xori         t4, s10, 469
                  addw         ra, a6, t6
                  srlw         t1, s6, gp
                  divu         a0, sp, t0
                  mul          t2, t3, s2
                  div          a3, a2, s9
983:              .4byte 0x00100073 # ebreak
                  srlw         zero, a1, t3
                  sraiw        ra, a1, 12
                  csrrsi       t0, 0x340, 21
                  mulhsu       s3, a0, s0
                  .4byte 0x00100073 # ebreak
                  sltiu        t3, s11, 1418
990:              remw         a0, s0, t2
                  srai         ra, s8, 4
                  mulw         t4, s10, s3
                  ori          t6, s3, -116
                  sraw         s4, s7, ra
                  fence
                  lui          a7, 1009253
                  subw         a2, a4, s7
                  andi         s9, t4, 1603
                  lui          s10, 636789
                  nop
                  srliw        ra, t4, 9
                  csrrs        s7, 0x340, a5
                  sra          s7, t4, t5
                  mulhu        t0, t3, a3
                  subw         s9, s6, t1
                  slli         t1, s8, 8
                  or           t2, a2, s6
                  slli         s8, t2, 61
                  remuw        s3, t6, s11
                  slli         s10, s2, 58
                  sra          s11, a2, s9
                  csrrci       s3, 0x340, 0
                  srlw         t2, zero, t2
                  csrrci       tp, 0x340, 6
                  add          s1, s5, sp
                  remu         a2, t4, s1
                  beq          s8, s3, 1024f
                  srli         zero, zero, 26
                  srl          s3, t4, t1
                  beq          s6, s8, 1038f
                  blt          s5, t4, 1032f
                  sltiu        gp, s9, -326
                  csrrc        s8, 0x340, s9
1024:             csrrw        a5, 0x340, t6
                  addiw        t2, t4, -1623
                  auipc        t4, 1041279
                  sraw         t3, a4, t2
                  csrrwi       s6, 0x340, 17
                  sraw         ra, a0, s8
                  csrrs        s6, 0x340, a2
                  csrrci       a2, 0x340, 18
1032:             divu         a7, a4, a3
                  bgeu         a1, s7, 1037f
                  div          s6, a2, s5
                  mulhu        s7, s8, zero
                  fence.i
1037:             beq          s10, s3, 1040f
1038:             remu         t1, s6, tp
                  nop
1040:             slliw        s6, a5, 26
                  mulw         s10, ra, t6
                  and          gp, s7, a6
                  mulh         t6, a2, a7
                  bgeu         t2, s3, 1046f
                  addi         s6, sp, 1388
1046:             srlw         s11, s9, a3
                  sll          a0, t0, s0
                  remuw        s11, s10, s0
                  bne          t3, a1, 1061f
                  bgeu         t3, s3, 1058f
                  sraiw        s4, t2, 2
                  mulhsu       s0, a6, s7
                  divuw        s8, t6, tp
                  slliw        t6, s7, 17
                  mulhu        s6, t6, t6
                  csrrw        s4, 0x340, a5
                  add          t2, t4, sp
1058:             nop
                  slli         t6, a2, 14
                  bne          a5, a0, 1077f
1061:             xor          a5, s0, sp
                  blt          s0, s4, 1077f
                  sltu         s7, t5, s5
                  csrrs        t5, 0x340, zero
                  slt          s9, s9, a6
                  csrrci       ra, 0x340, 11
                  mulhu        s3, s0, s4
                  and          zero, s11, gp
                  srliw        s9, ra, 12
                  ori          a0, t1, -608
                  slliw        a6, s0, 25
                  slti         t3, s8, -1494
                  sub          a3, a3, t2
                  divu         t3, s3, s0
                  sltu         t1, t3, a1
                  divu         s3, s2, gp
1077:             sub          s8, t5, t5
                  bltu         t1, t1, 1093f
                  srli         t5, s2, 34
                  srliw        t1, s0, 22
                  csrrc        t5, 0x340, zero
                  blt          t6, a6, 1089f
                  bne          s10, t4, 1097f
                  xor          s11, s10, zero
                  srai         gp, a1, 37
                  remuw        a4, a3, t5
                  nop
                  auipc        t1, 1007811
1089:             addiw        a7, s3, -1804
                  blt          sp, t3, 1107f
                  remw         s11, gp, s7
                  csrrwi       s6, 0x340, 15
1093:             addi         s4, t5, -1503
                  beq          tp, t6, 1111f
                  csrrw        t4, 0x340, a1
                  fence
1097:             csrrw        s1, 0x340, t3
                  remuw        t0, t5, a4
                  sraiw        s11, a5, 2
                  divu         t5, s5, s11
                  sll          a4, s7, s2
                  sraiw        s7, t3, 24
                  sllw         tp, a6, a3
                  .4byte 0x00100073 # ebreak
                  slliw        gp, sp, 13
                  beq          s1, zero, 1107f
1107:             slliw        a2, a5, 14
                  auipc        t4, 973910
                  bltu         a3, a4, 1126f
                  sraw         t1, t3, s4
1111:             divw         a6, s10, t3
                  blt          s8, s6, 1118f
                  sll          t2, s9, a4
                  andi         ra, s4, -1155
                  blt          s11, s3, 1120f
                  bge          s6, a5, 1135f
                  addw         a4, tp, t3
1118:             fence
                  sltu         t4, a3, tp
1120:             beq          a1, a7, 1133f
                  csrrsi       a2, 0x340, 0
                  mulhsu       a4, a0, gp
                  sub          a5, a3, s2
                  lui          s3, 992064
                  slt          s8, a6, t4
1126:             srli         tp, t5, 24
                  lui          a4, 815496
                  addiw        t5, t4, 126
                  slliw        tp, s11, 24
                  fence.i
                  srlw         s0, ra, t6
                  remuw        s11, s10, t0
1133:             andi         ra, s3, -1852
                  srlw         t5, t2, s8
1135:             srli         a5, a5, 44
                  srlw         a7, t1, a7
                  mulw         s4, s3, gp
                  srai         s0, s8, 32
                  ori          s0, a0, -691
                  sltiu        gp, s7, -71
                  addi         a5, s0, 1971
                  remu         t2, s1, a7
                  mulhsu       a5, s8, t2
                  csrrc        t3, 0x340, t6
                  div          t1, s0, a6
                  xori         s0, t2, -383
                  divu         s9, t5, ra
                  srai         zero, t4, 47
                  mulh         t0, s7, s11
                  addiw        s0, a4, 877
                  addiw        a3, a7, 1438
                  csrrci       ra, 0x340, 31
                  ori          t5, a2, 264
                  addw         s4, t4, t0
                  blt          a1, a4, 1163f
                  srliw        a4, a6, 13
                  auipc        a5, 776025
                  add          a5, a6, s9
                  mul          s9, s5, t3
                  or           t3, t0, s7
                  srliw        zero, s10, 24
                  csrrci       t1, 0x340, 0
1163:             .4byte 0x00100073 # ebreak
                  lui          t0, 879546
                  subw         a4, a6, s6
                  .4byte 0x00100073 # ebreak
                  sraw         zero, t5, gp
                  bltu         gp, a0, 1170f
                  subw         s11, a0, s5
1170:             sll          s3, s0, a0
                  sllw         t6, s11, a7
                  sllw         a4, s11, s0
                  divw         s3, a0, t1
                  bne          t1, a2, 1181f
                  auipc        t5, 1048213
                  sllw         s4, s6, s4
                  srli         a2, t0, 40
                  srliw        s4, a4, 0
                  csrrc        s1, 0x340, zero
                  csrrc        a7, 0x340, s11
1181:             remuw        s8, zero, t2
                  csrrw        t4, 0x340, s8
                  subw         s5, s5, s1
                  bgeu         t0, t1, 1199f
                  mulhu        s9, s9, s9
                  addiw        s10, s7, -1568
                  auipc        t3, 865440
                  sll          t3, a3, s11
                  mulhu        s5, a5, sp
                  andi         zero, tp, -601
                  csrrw        t1, 0x340, a4
                  bgeu         a6, s3, 1209f
                  blt          a6, t5, 1209f
                  mulh         s0, s8, s5
                  mulh         t5, t1, a1
                  addiw        s0, a0, -93
                  csrrci       tp, 0x340, 30
                  srliw        t6, s9, 13
1199:             csrrc        t3, 0x340, a5
                  srl          a6, a0, a6
                  blt          a6, t3, 1214f
                  mulhsu       s10, tp, s3
                  sub          s10, s9, t0
                  mulw         t1, s2, s9
                  fence
                  bge          s2, s2, 1223f
                  csrrsi       ra, 0x340, 21
                  auipc        s4, 259283
1209:             remuw        gp, ra, s4
                  csrrci       s3, 0x340, 20
                  xor          tp, t3, s4
                  slt          t6, s9, s6
                  bge          a4, a5, 1219f
1214:             csrrc        a7, 0x340, sp
                  rem          s8, s4, t2
                  sllw         t4, s4, s7
                  csrrsi       t6, 0x340, 4
                  .4byte 0x00100073 # ebreak
1219:             divu         s9, s5, a3
                  nop
                  remu         zero, a5, t2
                  slliw        gp, a2, 5
1223:             csrrc        t6, 0x340, t2
                  sllw         t4, tp, s2
                  sraiw        s0, a3, 20
                  mul          s1, a5, ra
                  addi         t3, s10, -1820
                  addi         s9, t1, 1692
                  fence.i
                  andi         s5, t3, 1366
                  bge          t4, s7, 1234f
                  sra          ra, tp, s7
                  sub          s1, zero, t2
1234:             .4byte 0x00100073 # ebreak
                  fence.i
                  addi         s9, s1, 517
                  csrrsi       a4, 0x340, 17
                  mulw         s1, s3, t5
                  addi         a5, t1, 679
                  sltiu        s9, a3, 2026
                  srl          s6, sp, s2
                  sra          a6, t3, t1
                  fence
                  fence.i
                  mulw         s6, t2, t0
                  nop
                  sll          s5, tp, s5
                  bltu         gp, s8, 1265f
                  fence
                  xor          tp, t5, s9
                  sub          t0, t5, s10
                  csrrc        s5, 0x340, zero
                  addiw        gp, a3, -199
                  xori         t4, tp, -678
                  divu         s4, a5, ra
                  sra          a7, a5, t6
                  bltu         t2, t6, 1268f
                  xori         t3, a2, 418
                  csrrw        s6, 0x340, ra
                  srliw        a5, ra, 18
                  add          ra, t6, s8
                  blt          s5, gp, 1266f
                  andi         a3, t5, -1224
                  beq          a4, t4, 1281f
1265:             addw         s1, s5, t3
1266:             slti         a6, a1, -541
                  srl          s9, s0, t5
1268:             lui          a4, 1004728
                  slt          s7, s2, t1
                  divw         zero, a0, s0
                  mul          s5, gp, s0
                  mul          s3, sp, a2
                  addi         t2, s9, -1814
                  div          a4, s8, s5
                  srai         a3, t2, 56
                  sllw         s6, s2, a3
                  csrrsi       t4, 0x340, 0
                  sllw         a4, a7, a1
                  remw         s0, sp, s6
                  remw         t4, t1, s3
1281:             divuw        a2, a6, s11
                  bgeu         s10, s8, 1284f
                  beq          s1, s0, 1290f
1284:             sltu         a5, s7, sp
                  sra          gp, s1, t4
                  mulhu        a2, ra, s6
                  slliw        gp, t4, 15
                  bgeu         s9, t2, 1307f
                  csrrc        t3, 0x340, t0
1290:             sraiw        t5, a6, 21
                  addw         s3, s4, s9
                  addw         s5, t2, a1
                  lui          t4, 751649
                  bne          a0, s10, 1302f
                  and          s0, s2, zero
                  add          t0, t2, a6
                  sll          a6, t5, t0
                  sllw         s7, s4, a0
                  xori         t3, s8, -259
                  addiw        t1, s9, 1015
                  blt          s6, t4, 1307f
1302:             sub          t3, a6, t2
                  srai         t3, s10, 3
                  bltu         a7, a7, 1309f
                  sraiw        a3, s4, 26
                  bge          a7, gp, 1319f
1307:             sllw         t2, s2, t3
                  div          t3, t1, s3
1309:             sllw         t2, a1, t0
                  .4byte 0x00100073 # ebreak
                  and          a0, a5, tp
                  srai         s0, t2, 31
                  divu         a6, s4, s0
                  auipc        s9, 1013210
                  sltu         s5, s0, gp
                  mulhsu       a3, a7, s5
                  srai         t5, s6, 18
                  sra          t5, t2, a2
1319:             sltu         s4, s7, s8
                  remuw        s11, a2, sp
                  remuw        s4, gp, s3
                  srlw         s4, s2, s0
                  srai         t3, a6, 9
                  sub          zero, t2, s3
                  mulhu        t1, a3, s2
                  slliw        s9, a2, 15
                  andi         s3, a3, -903
                  beq          a1, zero, 1333f
                  remw         a0, t1, a5
                  csrrw        t2, 0x340, t6
                  sraiw        s0, s5, 24
                  csrrs        tp, 0x340, t0
1333:             slt          a3, a2, s1
                  sltiu        a0, zero, 241
                  slli         t5, s11, 40
                  or           s3, a5, a6
                  subw         a2, s0, a7
                  csrrwi       a7, 0x340, 15
                  divw         s11, s7, t3
                  auipc        t1, 1019166
                  xor          gp, s6, a3
                  divw         a6, s10, t2
                  andi         gp, s5, 1579
                  mulhsu       s6, s0, t6
                  csrrci       a0, 0x340, 29
                  xor          s11, a1, a3
                  remuw        s11, tp, s8
                  sllw         s10, s0, t2
                  sub          s7, s7, t4
                  sraiw        a7, a5, 13
                  sra          s9, a0, a4
                  divw         s0, a6, s8
                  csrrci       t0, 0x340, 0
                  bge          a5, t3, 1358f
                  blt          s4, s8, 1359f
                  sll          s8, t2, a2
                  sltu         tp, a5, tp
1358:             slt          s3, a6, s1
1359:             remu         a0, s0, a7
                  and          s7, a4, t1
                  csrrs        s3, 0x340, zero
                  xori         t4, s4, 721
                  slli         t5, a6, 33
                  bgeu         a7, zero, 1366f
                  ori          t6, s5, -1510
1366:             addiw        s7, s9, 539
                  blt          a7, a7, 1381f
                  csrrwi       t5, 0x340, 17
                  bge          s7, a4, 1370f
1370:             addw         t1, s1, s5
                  remu         a0, s2, t2
                  auipc        s9, 519406
                  csrrw        s11, 0x340, a4
                  remuw        s9, a6, t3
                  addw         t6, s2, s0
                  mulw         s9, s7, s0
                  beq          zero, t0, 1395f
                  nop
                  csrrwi       t2, 0x340, 6
                  subw         gp, s11, tp
1381:             addw         s3, t4, a3
                  csrrci       t4, 0x340, 0
                  mulhu        a5, t6, s11
                  divw         tp, a3, s3
                  srl          a4, tp, gp
                  slt          t5, a7, s1
                  and          t6, t5, t5
                  mulhu        t0, sp, t5
                  divu         s7, s9, t2
                  xori         t3, s5, -1378
                  divu         t4, a6, t5
                  divw         s9, a7, t5
                  slt          s1, t6, s9
                  sra          s5, t3, s10
1395:             auipc        tp, 764407
                  lui          t1, 697504
                  slti         t6, t0, 1720
                  sub          a5, s5, a1
                  slti         s6, s9, 1361
                  mulhsu       zero, sp, t4
                  auipc        t4, 1046644
                  slti         t0, a4, 289
                  andi         a3, a1, 483
                  fence.i
                  csrrs        s5, 0x340, tp
                  and          a3, s11, a7
                  addiw        a5, s9, -907
                  divuw        s10, t4, s2
                  blt          a3, t1, 1424f
                  srlw         a2, s9, a6
                  srliw        t1, t5, 5
                  lui          s1, 845750
                  mulh         a4, t1, s4
                  divu         tp, s10, t1
                  blt          a3, s5, 1423f
                  sllw         s4, ra, s10
                  addi         s1, a6, 892
                  csrrs        gp, 0x340, zero
                  srl          s4, t6, sp
                  nop
                  sraiw        s6, s3, 2
                  remuw        ra, s6, s7
1423:             mul          t0, zero, a2
1424:             blt          sp, t1, 1436f
                  sll          s7, a6, t1
                  mul          s3, s11, s6
                  csrrci       ra, 0x340, 19
                  bgeu         t4, a1, 1443f
                  slliw        a7, s10, 14
                  sraw         s6, sp, s1
                  bge          t0, s8, 1448f
                  sraiw        t6, s0, 13
                  lui          t3, 715169
                  mul          s8, t4, s3
                  sltu         a0, a7, gp
1436:             auipc        t5, 524088
                  mulhu        s3, t4, s0
                  andi         t2, a1, 1176
                  lui          t3, 1015502
                  addiw        t6, a0, -990
                  csrrs        s8, 0x340, zero
                  sllw         s4, t4, s6
1443:             mulw         a2, s8, a5
                  slliw        zero, a7, 27
                  fence
                  csrrw        s6, 0x340, s8
                  andi         zero, a1, 1226
1448:             divu         t2, t4, s6
                  mulhsu       s10, s5, s8
                  csrrc        a3, 0x340, a4
                  mulw         s9, t5, t4
                  fence.i
                  slt          t6, t5, t5
                  sltiu        a7, t2, -1031
                  slliw        s11, gp, 7
                  csrrsi       t0, 0x340, 0
                  srl          s9, s2, a2
                  nop
                  div          t4, s11, a2
                  csrrci       tp, 0x340, 13
                  sub          s4, t3, s2
                  csrrw        a5, 0x340, s9
                  mulhsu       a5, s2, s10
                  lui          t3, 450367
                  srli         t1, s3, 51
                  remw         s3, a1, a6
                  mulhu        ra, s6, t0
                  and          a2, s11, a1
                  mul          ra, s8, tp
                  sltu         tp, t3, sp
                  sllw         t2, a3, a5
                  andi         t4, s8, -1550
                  srliw        s1, s5, 9
                  mulhu        a5, a2, a7
                  sraw         a6, a5, t4
                  divu         t0, t3, a1
                  bne          a1, t2, 1483f
                  and          s5, a6, a3
                  addiw        t0, s10, 206
                  sraiw        t0, t4, 15
                  bltu         s5, a3, 1483f
                  sltu         s11, s3, s11
1483:             div          s5, gp, a0
                  .4byte 0x00100073 # ebreak
                  subw         s7, s7, tp
                  remw         ra, t1, t6
                  ld           t4, 8(s2)
                  sraw         zero, s10, t0
                  addi         s2, s2, 128
                  srli         s3, s10, 17
2425:             addi x19, x29, 0
2425:             jalr x19, x19, 0
sub_1:            subw         t0, t6, a0
                  bne          a0, s1, sub_1_stack_p
                  csrrsi       tp, 0x340, 24
                  srliw        a5, a2, 22
sub_1_stack_p:    addi         s2, s2, -104
                  sllw         a4, t6, s0
                  sraw         a3, s0, a0
                  sd           t4, 8(s2)
                  add          a6, s9, t4
                  or           ra, s10, sp
                  mul          s6, a5, a6
                  .4byte 0x00100073 # ebreak
                  sub          t2, s2, t3
                  mulw         s8, s9, a4
                  andi         s4, tp, 1652
                  la           s0, sub_2
                  srl          s3, a3, s11
                  auipc        a2, 122049
                  xori         s3, s11, 1753
                  addi         s0, s0, -766
                  sraiw        a4, s8, 7
sub_1_j3:         jalr         t4, s0, 767 #jump sub_1 -> sub_2
                  mulhsu       t6, t2, t0
                  remw         t1, sp, t0
                  mulhsu       zero, t5, a1
                  mulh         s6, s1, t4
                  slliw        a6, a1, 18
                  sub          t1, s11, a0
                  xor          a6, s3, s6
sub_1_j4:         jal          t4, sub_3 #jump sub_1 -> sub_3
                  beq          s7, a7, 3f
                  subw         s11, a4, a4
                  bltu         s0, a5, 3f
3:                remu         s10, t0, a4
                  srliw        s9, s9, 20
                  ori          a7, s8, -270
                  lui          s8, 924870
                  csrrw        t3, 0x340, a5
                  remuw        a6, t1, gp
                  mulhu        a0, a7, t4
                  .4byte 0x00100073 # ebreak
                  lui          s10, 390739
                  sltu         ra, a4, t6
                  sraw         s6, t0, s7
                  divuw        s11, s11, t0
                  slliw        a0, a2, 19
                  srlw         a3, t5, s5
                  remu         s4, s10, t2
                  div          s9, s10, zero
                  blt          gp, gp, 30f
                  sll          a3, a0, s7
                  bge          t2, a5, 29f
                  subw         t0, t6, s1
                  bge          a5, t1, 42f
                  bgeu         t0, s3, 26f
                  andi         a4, t1, 548
26:               xori         t3, ra, 84
                  ori          s10, s0, -1351
                  fence.i
29:               sltu         s0, a2, t3
30:               and          s7, a2, a5
                  addi         a0, a0, -1399
                  bgeu         s7, s6, 40f
                  srlw         a0, sp, s1
                  mulhu        s1, t5, t4
                  xor          gp, s7, t5
                  mul          s0, zero, t4
                  sll          t1, a7, s9
                  sltiu        a6, t0, -1682
                  csrrc        a4, 0x340, zero
40:               fence.i
                  lui          a7, 1015195
42:               csrrs        a6, 0x340, s9
                  ld           t4, 8(s2)
                  addi         s2, s2, 104
                  sll          s5, t0, s1
                  srlw         gp, s6, a4
                  rem          s5, s1, s2
                  remu         s4, zero, t4
79:               addi x28, x29, 0
79:               jalr x28, x28, 0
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
.word 0x8422a771, 0x728d7460, 0xe3ba4929, 0x75828f44, 0x2556f94c, 0x1e58d375, 0x61a59893, 0xe8c36f1d
.word 0xdaffcd27, 0xc8b19aa9, 0x66860795, 0x9dab3418, 0x8f8de24d, 0x61d5002c, 0x573d86bf, 0xdeaf56d6
.word 0x8deaa9fe, 0x31abdbcf, 0x78a84a71, 0xbfb88721, 0x2c286ca6, 0x6ca56333, 0x18918d80, 0x4ef4cf85
.word 0x9a915716, 0xb520ff9a, 0xa2eeb074, 0x65c606ac, 0x12d3dc96, 0x572fe2c6, 0x0d82772f, 0xd368fe6c
.word 0x00bb56e0, 0x467f0d50, 0xb18ea249, 0x2b1e64af, 0xee7eeee1, 0x3869c5ee, 0x05658a20, 0xc2955646
.word 0xfb0ddead, 0x49f7821b, 0x2839bd84, 0xcaa041a3, 0xfb23d3b7, 0x6747caa1, 0xe857e9e2, 0xb44d4e8f
.word 0x0042daf2, 0xa725e2de, 0x40ee090a, 0xf938e5fe, 0x1eb6f27e, 0xd53a2bd2, 0xb169641b, 0xae4156a0
.word 0x74ec804e, 0x40947e12, 0x8f44c01f, 0x259baea4, 0x86b38dac, 0x37a7b0cc, 0x4b741701, 0xd8eb2806
.word 0xaf5ad4c7, 0xffb3827d, 0x5858b0eb, 0x063c9ee2, 0x04024983, 0xa2b2a0a3, 0x7503f518, 0x8cf6c36b
.word 0x2fcf6b78, 0x95fe944d, 0x4fb93377, 0xd4d9bcda, 0x95c8e61c, 0xf7e775ce, 0x0b81f46e, 0x438bf029
.word 0x74dbbc84, 0xa5420844, 0xa3c4a15d, 0xe223193c, 0xb3411954, 0xc1f43e8c, 0x82b474f9, 0xf23db028
.word 0x8b8f5019, 0x3cb410a2, 0x8ad86868, 0x920fe798, 0x78adc373, 0x7927cde8, 0x3d7d13c5, 0xd884850d
.word 0xc6ec45e0, 0x5aa09afc, 0xadbf4155, 0xbc7a202f, 0xbb20f561, 0xb3fecef5, 0x1b910e9d, 0xf6cb085c
.word 0x36eeeb07, 0x1c5e5e99, 0xf1758efa, 0xf8be5d9f, 0x4d0a8537, 0x3c38a62c, 0x35a7f00a, 0x936fd80a
.word 0x7cad2f66, 0x02afd33a, 0xa166295b, 0x823a5b92, 0x94abb3e0, 0x425f4c64, 0xa5ea903b, 0x6057548f
.word 0x11f4990c, 0xab057719, 0x055f9bf8, 0x250a3831, 0x939f6410, 0x386b1133, 0x928c7498, 0x01208165
.word 0x36b3582d, 0x62b1b9ca, 0x6cb0e88c, 0x073a6258, 0xc550cfbb, 0x97693bf3, 0x7b41b58f, 0xfdfb3173
.word 0xcf235cca, 0x77d88baa, 0xc3630c00, 0x56a61617, 0xfaeea392, 0x2356412f, 0x82d2bda2, 0xdfcc1ea3
.word 0x2a856345, 0xef3ded44, 0x0c7ee821, 0xb2d62848, 0xda53a903, 0x9ccc13f4, 0x93192f2c, 0x14ce8e0b
.word 0xfa4ab594, 0xe7e39896, 0x229c9952, 0x1bb49f10, 0x4e40a0cb, 0x8e8de8ca, 0xb6a99857, 0x60720dd6
.word 0x180ec4e1, 0xe9eb54ae, 0xe5b5c5c8, 0xdd25d19f, 0xeb264c10, 0x2a403f63, 0xc40ba1c0, 0x12db36a5
.word 0x46e304f3, 0x1e865e64, 0xb51db949, 0x1ff725d3, 0xd7e962f8, 0x9b72d2a2, 0x159a0369, 0xf1a4a40e
.word 0xdec0da87, 0x9152976d, 0xee839d49, 0x051c2d0b, 0x7463fb83, 0xda87964b, 0x073f549d, 0x7f27519b
.word 0x0671941d, 0x09bb89c3, 0xcb9bf154, 0x6a7ef5f5, 0x4f6c6dcf, 0x76a58be1, 0x3c5d87c0, 0xb5e663e2
.word 0xd8a8c68e, 0xded00e99, 0x9f918e0c, 0x70e1b9b2, 0x3279545b, 0x88af6f9d, 0x42e77f8a, 0x6b0ab5ad
.word 0x568adb6a, 0x5fcf3b16, 0x469f8e6b, 0x4a7ca5f5, 0x265d96e8, 0x3584f452, 0xc1323845, 0x7f8c1c16
.word 0x6f7b74a0, 0x13151228, 0x19a29928, 0xc7077598, 0x5c9d4cb1, 0xf170a1f2, 0x9cffa6ed, 0x82bc5de0
.word 0x5b7bccaa, 0x24fc40a7, 0x88604fa7, 0x3ed4dc27, 0xfe3dbc2c, 0x4584bb0f, 0x66379dd0, 0x22d35d85
.word 0xb01f97f7, 0xa775fe3e, 0x66be491e, 0x82ec9b79, 0x15f4535b, 0x1b774115, 0x12204055, 0x3af9d518
.word 0x05346333, 0x2b4051a2, 0x3919de91, 0x076dc4e9, 0x1ae13c49, 0x22e03476, 0xe2177330, 0x0a8e2c1b
.word 0xf392982e, 0xce8168dc, 0x87bf371f, 0x3ed79c47, 0x67360d3e, 0xea4e97d1, 0xf02c553a, 0xa601909d
.word 0x0a341cbc, 0xe88056c3, 0xb3bc8e6b, 0xbd3be66a, 0x1712b06c, 0x09c7a012, 0x477417cc, 0xea6779e6
.word 0x13955e8c, 0x3914d299, 0x851e15b6, 0xd6f3402e, 0xb340ed66, 0xa31a55e0, 0xc2fecdc2, 0x6943de51
.word 0x7e88cc07, 0xf6490f7c, 0x754eb20a, 0x33856f3d, 0x30794179, 0xdbc93540, 0xfaf3aabf, 0xbbee1749
.word 0x7b9a7dc7, 0x3e512e07, 0xbb4e6a24, 0x432c77b7, 0x73359969, 0x3150b4be, 0xa5301915, 0x77cb5c42
.word 0x1cd43938, 0x87f123dc, 0x15992b4e, 0xfa208474, 0xc99c1d86, 0x6a89da06, 0x80259174, 0x23fe395c
.word 0xba5bb6ff, 0x17ec4656, 0x7a1b7ed8, 0x9c2adae3, 0xc1f6a834, 0xcc99f620, 0xe37cda49, 0xe2715eed
.word 0x81c47d52, 0xad6b1cfd, 0x57516778, 0x2135d4ca, 0xdeb7d45f, 0x34c746fa, 0x9f5e939f, 0x120bbfd1
.word 0xc42f2cde, 0x8e0568fe, 0x08766088, 0x3ea9b071, 0x6bce6c18, 0x93a9fcff, 0x6ec4473d, 0xbf74fdee
.word 0xabbf2c70, 0x3a670acf, 0x5fcc641b, 0x61a898e6, 0xe2f51ef7, 0xe2f99c63, 0xd1270215, 0x09490f6d
.word 0x64877276, 0x68af23ef, 0xb88021fe, 0xd0b4d18e, 0x3eaef019, 0xb2525233, 0x5b5fe7b0, 0x35e6ae9d
.word 0x3cdc21f1, 0xca4b239b, 0xb909ee38, 0x834effe4, 0x7e9b991c, 0xc8b0cdae, 0xb192655f, 0x2346e5f9
.word 0xc26a6f29, 0xe7927120, 0xc99894b1, 0x0a7d6884, 0x5b2152f8, 0x667432e3, 0x691f71ba, 0x97322e5c
.word 0x1997c652, 0x9c1ee68c, 0x9a463ec6, 0x2167ab15, 0x494be000, 0x382611a2, 0xdcd880f2, 0x75bdedcc
.word 0x64cc765b, 0x0365c6b2, 0x5c7b77e3, 0xebbad409, 0x65c48a2d, 0xc1c64ffe, 0x125c69fc, 0xe03486a8
.word 0x58adecbc, 0x307f00f6, 0x88f06ac7, 0x0604176d, 0x66185977, 0xe9fddb46, 0x91b36ac3, 0x8d8148e2
.word 0xe9ed5131, 0xefce9015, 0x3e21b4b4, 0xd8729ac6, 0x0aed53ee, 0x0c9a56e3, 0xa3951124, 0x338db802
.word 0xcda19f01, 0xe938b0f5, 0x66a0374a, 0xa69fe930, 0x95035a68, 0xecfa71cd, 0x72c2bbfa, 0x74a266e8
.word 0x2633ea64, 0xc33a77cc, 0x158fd775, 0x1c669530, 0x9b5e9ccb, 0x3c385a7f, 0x65d348ec, 0xce848aa6
.word 0x75751f1b, 0x09fc00ad, 0x4668b53f, 0xbf3c987f, 0xe0f02502, 0x40ace07e, 0xeefde0e6, 0xc875f736
.word 0x89890f71, 0x9a951bcd, 0x94ee193e, 0x05d8303d, 0x9e1d1bdf, 0x1f0d56b3, 0xc7b983cc, 0xd1c96462
.word 0xac4af2c2, 0xd0f81915, 0x31e145b1, 0x16271ea5, 0xbd410df0, 0xf3791153, 0xfdde5a55, 0x3d757453
.word 0x1d310583, 0xe6fdd757, 0xebf8053b, 0x5bb5329f, 0xf62c09fc, 0xcebe94ef, 0xd9bcb11f, 0x1b0ab386
.word 0x06523f41, 0xf283fd1f, 0xce6648ed, 0x950e16d6, 0xc4a00f78, 0xfd3cd188, 0x8bc7612a, 0xa8514fc1
.word 0x264b64c1, 0x02ab077f, 0xaa4f362a, 0x298ab116, 0x086f0a90, 0x06a1f46b, 0x5fe38982, 0xc988c0e4
.word 0x752c77de, 0x1ffc62f0, 0x6b572736, 0x19818d7e, 0x4585028f, 0x6513146a, 0xa781b539, 0x1ee146e1
.word 0xe456b5a0, 0x6768c9ba, 0x928bc864, 0xbf3f9b4e, 0x508eedb2, 0x259f642e, 0xee9e3d86, 0x9d87cfdc
.word 0x347628d9, 0xeca3a5cf, 0xd83670a2, 0xf9431b62, 0xc43b7538, 0x1f2d60f3, 0x40bbe7a0, 0xde696f0e
.word 0x0b3b583d, 0x21ed1f3e, 0x90b3ebed, 0xe438e0c7, 0xd40cd2f8, 0x6fb8780d, 0x18152482, 0xcfb24ab1
.word 0x80cb30e8, 0x500efbf8, 0xfeeb8c40, 0x368170bb, 0xd8461e08, 0x642bdb68, 0xfd42930e, 0x815e9dda
.word 0x889a3d8e, 0x67962cad, 0xe0f71967, 0x681c7baa, 0x5058066e, 0x9164072a, 0x4a90b027, 0xf890181e
.word 0x32660dfc, 0x399752c2, 0xe4209334, 0xe157bdcc, 0x84b41ed5, 0x1464c0dc, 0xe0670124, 0xcb97a490
.word 0x4c7ce1c6, 0x45acb310, 0xb88e1e1d, 0xcd3190cd
.section .region_1,"aw",@progbits;
region_1:
.word 0x3afbcc42, 0x6ac5a414, 0xecbb17ce, 0xa5392005, 0x658457eb, 0x87d9bca8, 0xb612050e, 0xb91dd7d5
.word 0xe9bf95fc, 0xc5c769e1, 0x1b42c252, 0x04759bb4, 0xabede4b0, 0x0decc456, 0x872af7e8, 0xecced4ec
.word 0x1caa1b3a, 0xe32d0dad, 0x9dbd97db, 0x07f456e1, 0x1a9f877e, 0x888abcbc, 0x0b29a44b, 0xf9556fdd
.word 0x193c2f4c, 0x64e35e6a, 0x7e964396, 0x322ca3fb, 0x34340772, 0xb437bb06, 0xf8a17064, 0xbe0dec2d
.word 0x2ca4fb7d, 0x0baf6292, 0xb0b9f464, 0xd7a3f75d, 0x5d4b331f, 0xe3cf0976, 0x80801ab6, 0x4c27b74b
.word 0xe3528236, 0x5479a166, 0x2e29f62c, 0xf1623d4b, 0x46b23780, 0x2cce2742, 0x9f61b693, 0x03147b35
.word 0x16c96f58, 0xb14edd17, 0x3a01b4fe, 0x87546dac, 0x2ffefc4a, 0x7463a250, 0x593e1877, 0x039c957a
.word 0x345c7567, 0xb4b8cef6, 0x93ce9099, 0x8df851ae, 0x1cc9bb43, 0x89392637, 0x3903dd6d, 0xb3ee4c70
.word 0x681038f4, 0x7e7d221c, 0x64303fb9, 0x11b1b9b4, 0x623d3ca4, 0x26254752, 0x8ab4ec11, 0xeecfe05b
.word 0xc0f74bf7, 0xe7274311, 0xd8a2cdae, 0x499d19f9, 0xdea3c791, 0x9820c8af, 0x955e08f5, 0x555a8ace
.word 0x54146835, 0xc92fed80, 0x45135578, 0x9240b84e, 0x273be4c5, 0xe0da6b37, 0xf2c029c6, 0x0de5e0c1
.word 0xe28da890, 0xbe1922f0, 0x05051b5b, 0x6bc1034a, 0x32b24839, 0xcd33df18, 0xb7c80afa, 0x146b39a3
.word 0x0017e77f, 0x9595f31a, 0x1b1ab228, 0xcb923d9f, 0x4333f955, 0x79d934a5, 0xb8337632, 0x894f7c1c
.word 0x92490ebf, 0x8f5027c4, 0x60b95d3d, 0x2c8ebfa0, 0x45cd4593, 0xa7ec8400, 0x834d6dea, 0x2dfa90cd
.word 0xb1339b6f, 0x5570a5c0, 0x9a36bd81, 0x2dc7788a, 0x240900f7, 0x8babf8fc, 0xf6572d7e, 0x2b02303c
.word 0xbc81bde3, 0xa9107d9a, 0xbd5c7543, 0x06855b70, 0x7be372eb, 0xa0e07237, 0x8d754ac0, 0xce77372a
.word 0xdeffe457, 0x3863c93b, 0x42e83639, 0xa2306692, 0xd0709109, 0x403c074e, 0x303ed0e9, 0xf36ca58d
.word 0xa861a0c7, 0xe406eade, 0x8f580ecf, 0xffadcdb5, 0xa69317ac, 0x614c2cfe, 0xf082f46f, 0x5a723253
.word 0xe90e9a7b, 0xbfec56bb, 0xa558b4ba, 0x94b1c51d, 0xe1ffea1c, 0x92bc64a5, 0x2e9b024e, 0x7b4dcbe5
.word 0x602193f8, 0x62967648, 0xd2fffab9, 0x720ed44e, 0x423c6643, 0x0eeac89d, 0x2cf4c162, 0x9f4779f2
.word 0x970c961f, 0x25d7d714, 0x4682b533, 0x543fe0dc, 0x6c893e04, 0xa13e8035, 0xea86d28a, 0x92fe1e44
.word 0x698fabd4, 0x17afef75, 0x56f77495, 0x440dc411, 0x3dbff426, 0x2ec423c8, 0xa6708e3f, 0xefa233cf
.word 0x82203111, 0xe05c3cc7, 0x3782b2eb, 0xa91c68db, 0xa0ccb0f6, 0x360d3c60, 0x301d970f, 0x726e8d17
.word 0x22f29b5c, 0xf3a682ec, 0x7070ce30, 0x08a54662, 0x52a771d5, 0x0f98e3a5, 0x22d2a1fa, 0x14329c53
.word 0x1fbdcbb4, 0x84f0995b, 0xae92bbe8, 0x03157011, 0x3d3717a7, 0x24a9885d, 0x02b86c56, 0x9059bb96
.word 0x30dd30e0, 0xcce09072, 0x0b90b3f3, 0x0b3ed054, 0x59200c9b, 0x8ba038e1, 0x432e3046, 0x85f7870e
.word 0xaa0e7091, 0x465e1396, 0xf1d245af, 0x742a17da, 0xc4cec502, 0xaa412950, 0xdc8a2b3e, 0x7a54457e
.word 0x24e35369, 0x655ebdfa, 0x2f59768d, 0x5fac9978, 0xc83ead17, 0x78bfa667, 0x8c323e1b, 0x4200e7ba
.word 0x17d500d4, 0x2e2772fe, 0x8d83d556, 0x10d556cc, 0x83a480e6, 0x3ffc8858, 0x934fee09, 0x05944df5
.word 0xabb54ac2, 0xb525cbc4, 0x39bbcfe9, 0xdb9bd233, 0xf7bbdaa8, 0xd8de43bc, 0x7c82d21c, 0x291cd60e
.word 0xf6853d84, 0x3177d4d3, 0xa9ffa061, 0x6bfe9d73, 0x30f6621b, 0xb42f49b0, 0xba91c925, 0x5df372a8
.word 0x0ad3faf3, 0x1b17659f, 0x04f2d371, 0x8805ea9f, 0x9e299d77, 0x806a367f, 0x633ca250, 0xe5b5e1bb
.word 0x2d31948d, 0xd2b94b6c, 0x74d9972b, 0x852927e4, 0xa0c5bc68, 0xb9e8878c, 0xc80bc4df, 0x70e62cf6
.word 0x1f28994a, 0x2f9d7e4a, 0xd8c2f94c, 0x0f3a3fc7, 0x79885040, 0x626312c1, 0x729469cd, 0x708c21f1
.word 0xd52d7658, 0x840b23a5, 0x7dfe783f, 0x4abf79d8, 0xf3a7d386, 0x4af2785e, 0xebbaf062, 0xf7459170
.word 0x74165cbf, 0xf7f69c98, 0x62a1229f, 0x7f23cec7, 0x2c2ff879, 0xd3a770c5, 0x977c9e9d, 0x007e5de3
.word 0xf903981a, 0xf0b9574f, 0x5394f2ff, 0xd31828e4, 0x84a3c91b, 0xe2ea73ca, 0xa30d9af9, 0x02bf39ef
.word 0x3c529485, 0x9ccc5f81, 0x0c60d09b, 0x9ff77f8d, 0xe87b6a12, 0x77cecc47, 0x48ca717e, 0x0e758ee4
.word 0x5eeb0f4b, 0x2c73b286, 0xd2369226, 0x33c100d2, 0xbc115674, 0x02fa6132, 0x0b8a692d, 0xe5d00bb5
.word 0xd0c1b74a, 0x70f2f65f, 0xe7d58684, 0xf729214b, 0x3bbb6708, 0x169b2892, 0xb7bb6ad0, 0x8b0c2e67
.word 0x7c2d4d9f, 0xdfd82bcb, 0x86e11104, 0xf8bf430f, 0x73756a76, 0xcc343109, 0xebeaaade, 0xc0520fa4
.word 0xd9792d76, 0xa59d69d1, 0x1c24b902, 0xdd5f510e, 0x1c301904, 0xac2d55a6, 0xd0937245, 0x6c491057
.word 0x79d3d0ab, 0xe95f910e, 0xf9bbf763, 0xf67a5447, 0x657381a8, 0x2ab7021c, 0xb8432702, 0x3c972dcd
.word 0x000a675c, 0x46fbe6d6, 0x93ad145e, 0xdf84d17b, 0x0d535327, 0xdd4396fe, 0x28f3cebe, 0xf43a4d4f
.word 0x21852ed8, 0xcabc4ded, 0xa11eaf9f, 0x38b3e072, 0xe5b72289, 0x965a3e77, 0x35feddb8, 0x610ba369
.word 0x24f54b2a, 0xaa98a195, 0x58680e81, 0xcab8ce56, 0xcf0776be, 0x72e1ca39, 0xf586e7e3, 0xbdad50a5
.word 0xbcde82f6, 0x1e2d0509, 0x38d0507b, 0x3dc9582d, 0x899cb89b, 0x0b4d54e8, 0x9c5966ca, 0x618b2716
.word 0x3700fb6f, 0x566145ce, 0xa9f98c52, 0xd5fd0740, 0xad8d13a5, 0x2639fc9e, 0xdbb93819, 0x7a4ea5d0
.word 0xc847160a, 0xbba7832c, 0xcd621437, 0xb04675f8, 0x3bdae680, 0xe785d234, 0x57d078e1, 0xb8f82d77
.word 0x48e6aa11, 0xdb04a867, 0x41fee428, 0x551b00aa, 0x7587a674, 0x9ef798ba, 0x73c2bf6d, 0xf14b266d
.word 0x931e31fa, 0x5f6a155f, 0x650d01dd, 0xecd95e9a, 0x98ff99e1, 0xcbae95d1, 0x3f2a6242, 0xc5b7f82f
.word 0x0046d099, 0x3a6c64d8, 0x8492b283, 0x4333bb1d, 0x04bfd49d, 0x71ffc082, 0x7a518b08, 0x375f0f7d
.word 0x2ac73e09, 0x7f6e6906, 0x40978a90, 0x99e398ff, 0xfbae9c61, 0x3a8c7bd5, 0x867b5853, 0xa8de64e3
.word 0x4b0c9ccb, 0xcb67233f, 0x80c9e743, 0xfbeae7eb, 0x87226a04, 0x621b2da9, 0x48ba9dbd, 0x25ea727d
.word 0x258d6e01, 0xc6a00b98, 0xbefcedd4, 0x9d32ab8a, 0xe1bee048, 0x33cbf1d9, 0x6858574c, 0x76066aa3
.word 0x4efb4a54, 0x84c5a411, 0xe47a7133, 0xfb63562d, 0x528c63cb, 0x9a96b0cf, 0xdf3e0f3a, 0xffb2e0a8
.word 0xa1ece023, 0x0e5c3927, 0x2e654cb1, 0x87a100ad, 0x3cf2822a, 0xd954919c, 0x5be16d5a, 0x0f149641
.word 0xbaf9dbe2, 0x31da69a2, 0x4ca76432, 0x7e985636, 0xbf965442, 0x5165d15d, 0xcc333447, 0x7a198822
.word 0xe004e624, 0xf0af4e67, 0x2b3fb428, 0x7aef5472, 0x7aa25914, 0xb80c3255, 0x5c6740db, 0x09eafb23
.word 0x81168bd7, 0x7d74630f, 0x260bcd14, 0x13f04136, 0x37a9e555, 0x3e95e362, 0xb9babf59, 0x3d0ee10a
.word 0x06cf442d, 0x646ba27c, 0x1207ed2c, 0xb9ce3525, 0x2c114c7f, 0xfd3fed7c, 0x7a72e077, 0x46b6f4d7
.word 0x2b70c85c, 0x24b78580, 0x9a165e77, 0x4f630af1, 0xa155d4d8, 0xc007b0eb, 0x9b965598, 0x3bd4ebf2
.word 0x3d63b3e8, 0x6b8600d4, 0x546be5c6, 0x04f98846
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
.align           2
mtvec_handler:    
                  addi x11, x11, -4
                  sd  x18, (x11)
                  add x18, x11, zero
                  addi x18, x18, -256
                  sd  x1, 8(x18)
                  sd  x2, 16(x18)
                  sd  x3, 24(x18)
                  sd  x4, 32(x18)
                  sd  x5, 40(x18)
                  sd  x6, 48(x18)
                  sd  x7, 56(x18)
                  sd  x8, 64(x18)
                  sd  x9, 72(x18)
                  sd  x10, 80(x18)
                  sd  x11, 88(x18)
                  sd  x12, 96(x18)
                  sd  x13, 104(x18)
                  sd  x14, 112(x18)
                  sd  x15, 120(x18)
                  sd  x16, 128(x18)
                  sd  x17, 136(x18)
                  sd  x18, 144(x18)
                  sd  x19, 152(x18)
                  sd  x20, 160(x18)
                  sd  x21, 168(x18)
                  sd  x22, 176(x18)
                  sd  x23, 184(x18)
                  sd  x24, 192(x18)
                  sd  x25, 200(x18)
                  sd  x26, 208(x18)
                  sd  x27, 216(x18)
                  sd  x28, 224(x18)
                  sd  x29, 232(x18)
                  sd  x30, 240(x18)
                  sd  x31, 248(x18)
                  add x11, x18, zero
                  csrr x29, 0x300 # MSTATUS
                  csrr x29, 0x342 # MCAUSE
                  srli x29, x29, 63
                  bne x29, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x29, 0x341 # MEPC
                  csrr x29, 0x342 # MCAUSE
                  li x10, 0x3 # BREAKPOINT
                  beq x29, x10, ebreak_handler
                  li x10, 0x8 # ECALL_UMODE
                  beq x29, x10, ecall_handler
                  li x10, 0x9 # ECALL_SMODE
                  beq x29, x10, ecall_handler
                  li x10, 0xb # ECALL_MMODE
                  beq x29, x10, ecall_handler
                  li x10, 0x1
                  beq x29, x10, instr_fault_handler
                  li x10, 0x5
                  beq x29, x10, load_fault_handler
                  li x10, 0x7
                  beq x29, x10, store_fault_handler
                  li x10, 0xc
                  beq x29, x10, pt_fault_handler
                  li x10, 0xd
                  beq x29, x10, pt_fault_handler
                  li x10, 0xf
                  beq x29, x10, pt_fault_handler
                  li x10, 0x2 # ILLEGAL_INSTRUCTION
                  beq x29, x10, illegal_instr_handler
                  csrr x10, 0x343 # MTVAL
                  1: la x2, test_done
                  jalr x1, x2, 0

ecall_handler:    
                  la x29, _start
                  sd x0, 0(x29)
                  sd x1, 8(x29)
                  sd x2, 16(x29)
                  sd x3, 24(x29)
                  sd x4, 32(x29)
                  sd x5, 40(x29)
                  sd x6, 48(x29)
                  sd x7, 56(x29)
                  sd x8, 64(x29)
                  sd x9, 72(x29)
                  sd x10, 80(x29)
                  sd x11, 88(x29)
                  sd x12, 96(x29)
                  sd x13, 104(x29)
                  sd x14, 112(x29)
                  sd x15, 120(x29)
                  sd x16, 128(x29)
                  sd x17, 136(x29)
                  sd x18, 144(x29)
                  sd x19, 152(x29)
                  sd x20, 160(x29)
                  sd x21, 168(x29)
                  sd x22, 176(x29)
                  sd x23, 184(x29)
                  sd x24, 192(x29)
                  sd x25, 200(x29)
                  sd x26, 208(x29)
                  sd x27, 216(x29)
                  sd x28, 224(x29)
                  sd x29, 232(x29)
                  sd x30, 240(x29)
                  sd x31, 248(x29)
                  la x2, write_tohost
                  jalr x0, x2, 0

instr_fault_handler:
                  add x18, x11, zero
                  ld  x1, 8(x18)
                  ld  x2, 16(x18)
                  ld  x3, 24(x18)
                  ld  x4, 32(x18)
                  ld  x5, 40(x18)
                  ld  x6, 48(x18)
                  ld  x7, 56(x18)
                  ld  x8, 64(x18)
                  ld  x9, 72(x18)
                  ld  x10, 80(x18)
                  ld  x11, 88(x18)
                  ld  x12, 96(x18)
                  ld  x13, 104(x18)
                  ld  x14, 112(x18)
                  ld  x15, 120(x18)
                  ld  x16, 128(x18)
                  ld  x17, 136(x18)
                  ld  x18, 144(x18)
                  ld  x19, 152(x18)
                  ld  x20, 160(x18)
                  ld  x21, 168(x18)
                  ld  x22, 176(x18)
                  ld  x23, 184(x18)
                  ld  x24, 192(x18)
                  ld  x25, 200(x18)
                  ld  x26, 208(x18)
                  ld  x27, 216(x18)
                  ld  x28, 224(x18)
                  ld  x29, 232(x18)
                  ld  x30, 240(x18)
                  ld  x31, 248(x18)
                  addi x18, x18, 256
                  add x11, x18, zero
                  ld  x18, (x11)
                  addi x11, x11, 4
                  mret

load_fault_handler:
                  add x18, x11, zero
                  ld  x1, 8(x18)
                  ld  x2, 16(x18)
                  ld  x3, 24(x18)
                  ld  x4, 32(x18)
                  ld  x5, 40(x18)
                  ld  x6, 48(x18)
                  ld  x7, 56(x18)
                  ld  x8, 64(x18)
                  ld  x9, 72(x18)
                  ld  x10, 80(x18)
                  ld  x11, 88(x18)
                  ld  x12, 96(x18)
                  ld  x13, 104(x18)
                  ld  x14, 112(x18)
                  ld  x15, 120(x18)
                  ld  x16, 128(x18)
                  ld  x17, 136(x18)
                  ld  x18, 144(x18)
                  ld  x19, 152(x18)
                  ld  x20, 160(x18)
                  ld  x21, 168(x18)
                  ld  x22, 176(x18)
                  ld  x23, 184(x18)
                  ld  x24, 192(x18)
                  ld  x25, 200(x18)
                  ld  x26, 208(x18)
                  ld  x27, 216(x18)
                  ld  x28, 224(x18)
                  ld  x29, 232(x18)
                  ld  x30, 240(x18)
                  ld  x31, 248(x18)
                  addi x18, x18, 256
                  add x11, x18, zero
                  ld  x18, (x11)
                  addi x11, x11, 4
                  mret

store_fault_handler:
                  add x18, x11, zero
                  ld  x1, 8(x18)
                  ld  x2, 16(x18)
                  ld  x3, 24(x18)
                  ld  x4, 32(x18)
                  ld  x5, 40(x18)
                  ld  x6, 48(x18)
                  ld  x7, 56(x18)
                  ld  x8, 64(x18)
                  ld  x9, 72(x18)
                  ld  x10, 80(x18)
                  ld  x11, 88(x18)
                  ld  x12, 96(x18)
                  ld  x13, 104(x18)
                  ld  x14, 112(x18)
                  ld  x15, 120(x18)
                  ld  x16, 128(x18)
                  ld  x17, 136(x18)
                  ld  x18, 144(x18)
                  ld  x19, 152(x18)
                  ld  x20, 160(x18)
                  ld  x21, 168(x18)
                  ld  x22, 176(x18)
                  ld  x23, 184(x18)
                  ld  x24, 192(x18)
                  ld  x25, 200(x18)
                  ld  x26, 208(x18)
                  ld  x27, 216(x18)
                  ld  x28, 224(x18)
                  ld  x29, 232(x18)
                  ld  x30, 240(x18)
                  ld  x31, 248(x18)
                  addi x18, x18, 256
                  add x11, x18, zero
                  ld  x18, (x11)
                  addi x11, x11, 4
                  mret

ebreak_handler:   
                  csrr  x29, 0x341
                  addi  x29, x29, 4
                  csrw  0x341, x29
                  add x18, x11, zero
                  ld  x1, 8(x18)
                  ld  x2, 16(x18)
                  ld  x3, 24(x18)
                  ld  x4, 32(x18)
                  ld  x5, 40(x18)
                  ld  x6, 48(x18)
                  ld  x7, 56(x18)
                  ld  x8, 64(x18)
                  ld  x9, 72(x18)
                  ld  x10, 80(x18)
                  ld  x11, 88(x18)
                  ld  x12, 96(x18)
                  ld  x13, 104(x18)
                  ld  x14, 112(x18)
                  ld  x15, 120(x18)
                  ld  x16, 128(x18)
                  ld  x17, 136(x18)
                  ld  x18, 144(x18)
                  ld  x19, 152(x18)
                  ld  x20, 160(x18)
                  ld  x21, 168(x18)
                  ld  x22, 176(x18)
                  ld  x23, 184(x18)
                  ld  x24, 192(x18)
                  ld  x25, 200(x18)
                  ld  x26, 208(x18)
                  ld  x27, 216(x18)
                  ld  x28, 224(x18)
                  ld  x29, 232(x18)
                  ld  x30, 240(x18)
                  ld  x31, 248(x18)
                  addi x18, x18, 256
                  add x11, x18, zero
                  ld  x18, (x11)
                  addi x11, x11, 4
                  mret

illegal_instr_handler:
                  csrr  x29, 0x341
                  addi  x29, x29, 4
                  csrw  0x341, x29
                  add x18, x11, zero
                  ld  x1, 8(x18)
                  ld  x2, 16(x18)
                  ld  x3, 24(x18)
                  ld  x4, 32(x18)
                  ld  x5, 40(x18)
                  ld  x6, 48(x18)
                  ld  x7, 56(x18)
                  ld  x8, 64(x18)
                  ld  x9, 72(x18)
                  ld  x10, 80(x18)
                  ld  x11, 88(x18)
                  ld  x12, 96(x18)
                  ld  x13, 104(x18)
                  ld  x14, 112(x18)
                  ld  x15, 120(x18)
                  ld  x16, 128(x18)
                  ld  x17, 136(x18)
                  ld  x18, 144(x18)
                  ld  x19, 152(x18)
                  ld  x20, 160(x18)
                  ld  x21, 168(x18)
                  ld  x22, 176(x18)
                  ld  x23, 184(x18)
                  ld  x24, 192(x18)
                  ld  x25, 200(x18)
                  ld  x26, 208(x18)
                  ld  x27, 216(x18)
                  ld  x28, 224(x18)
                  ld  x29, 232(x18)
                  ld  x30, 240(x18)
                  ld  x31, 248(x18)
                  addi x18, x18, 256
                  add x11, x18, zero
                  ld  x18, (x11)
                  addi x11, x11, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x29, 0x300 # MSTATUS;
                  csrr  x29, 0x304 # MIE;
                  csrr  x29, 0x344 # MIP;
                  csrrc x29, 0x344, x29 # MIP;
                  add x18, x11, zero
                  ld  x1, 8(x18)
                  ld  x2, 16(x18)
                  ld  x3, 24(x18)
                  ld  x4, 32(x18)
                  ld  x5, 40(x18)
                  ld  x6, 48(x18)
                  ld  x7, 56(x18)
                  ld  x8, 64(x18)
                  ld  x9, 72(x18)
                  ld  x10, 80(x18)
                  ld  x11, 88(x18)
                  ld  x12, 96(x18)
                  ld  x13, 104(x18)
                  ld  x14, 112(x18)
                  ld  x15, 120(x18)
                  ld  x16, 128(x18)
                  ld  x17, 136(x18)
                  ld  x18, 144(x18)
                  ld  x19, 152(x18)
                  ld  x20, 160(x18)
                  ld  x21, 168(x18)
                  ld  x22, 176(x18)
                  ld  x23, 184(x18)
                  ld  x24, 192(x18)
                  ld  x25, 200(x18)
                  ld  x26, 208(x18)
                  ld  x27, 216(x18)
                  ld  x28, 224(x18)
                  ld  x29, 232(x18)
                  ld  x30, 240(x18)
                  ld  x31, 248(x18)
                  addi x18, x18, 256
                  add x11, x18, zero
                  ld  x18, (x11)
                  addi x11, x11, 4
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
