.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x30, h0_start
jalr x0, x30, 0
h0_start:
                  li x26, 0x8000000000001100
                  csrw 0x301, x26
kernel_sp:        
                  la x15, kernel_stack_end

trap_vec_init:    
                  la x26, mtvec_handler
                  ori x26, x26, 1
                  csrw 0x305, x26 # MTVEC

mepc_setup:       
                  la x26, init
                  csrw 0x341, x26

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x26, 0x1800
                  csrw 0x300, x26 # MSTATUS
                  li x26, 0x0
                  csrw 0x304, x26 # MIE
                  mret
init:             
                  li x0, 0xf6bdec94
                  li x1, 0xfbb1a136
                  li x2, 0x0
                  li x3, 0xbe586294
                  li x4, 0x99d92b04
                  li x5, 0x1
                  li x6, 0x5
                  li x7, 0xf5e7953b
                  li x8, 0x2
                  li x9, 0x80000000
                  li x10, 0x0
                  li x11, 0xf41428aa
                  li x12, 0x8246aa03
                  li x13, 0x80000000
                  li x14, 0x0
                  li x17, 0x80000000
                  li x18, 0x0
                  li x19, 0xf81dd900
                  li x20, 0xe84f7c6e
                  li x21, 0x1dcdf20b
                  li x22, 0x2
                  li x23, 0x80000000
                  li x24, 0xc
                  li x25, 0x9fa4db9e
                  li x26, 0x0
                  li x27, 0xfc88998f
                  li x28, 0x0
                  li x29, 0xa3ef43a9
                  li x30, 0xfa07bddd
                  li x31, 0x0
                  la x16, user_stack_end
main:             la           s9, sub_4
                  srli         ra, s0, 19
                  addi         s9, s9, 238
                  sraw         t6, ra, s3
                  csrrw        s0, 0x340, t2
                  sraw         s0, s10, s3
                  slliw        s10, t2, 16
                  beq          gp, sp, main_j2 #branch to jump instr
                  divuw        t6, a5, s9
                  sraw         t6, t5, t0
main_j2:          jalr         t1, s9, -237 #jump main -> sub_4
                  la           t1, sub_3
                  slli         a1, s8, 33
                  sltiu        s0, t2, -190
                  srlw         s7, a2, t4
                  srliw        s3, s10, 9
                  remu         a2, s6, t5
                  sltu         sp, t4, a0
                  sra          s11, s6, s4
                  addi         t1, t1, 264
                  mul          t0, a2, zero
                  srl          s5, tp, s1
main_j3:          jalr         t1, t1, -264 #jump main -> sub_3
                  sltiu        t2, s11, -1010
                  srli         ra, s6, 54
                  la           a2, sub_2
                  .4byte 0x00100073 # ebreak
                  slliw        tp, s4, 6
                  srl          zero, sp, s9
                  remw         s1, s9, zero
                  csrrwi       s8, 0x340, 29
                  mulhsu       t4, s4, s2
                  addi         a2, a2, 435
                  csrrci       t1, 0x340, 0
                  sraiw        s1, s3, 19
main_j4:          jalr         t1, a2, -435 #jump main -> sub_2
                  la           s4, region_1+927 #start riscv_load_store_rand_instr_stream_0
                  or           s0, a2, t3
                  lb           tp, -918(s4)
                  lbu          s6, -644(s4)
                  srai         a3, s8, 23
                  lw           a1, 285(s4)
                  fence
                  lb           t4, -460(s4)
                  lbu          a2, -753(s4)
                  lbu          s9, -556(s4)
                  lbu          s8, 56(s4)
                  lhu          s2, 861(s4)
                  remw         a1, tp, s1
                  sb           a2, 548(s4)
                  csrrwi       s8, 0x340, 14
                  sb           ra, 1060(s4)
                  divuw        sp, a3, s8
                  remuw        t6, t1, gp
                  auipc        t3, 884608
                  sh           t4, 663(s4)
                  srai         s3, a0, 9
                  slli         s9, a3, 39
                  lbu          t0, 982(s4) #end riscv_load_store_rand_instr_stream_0
                  la           s10, region_0+559 #start load_store_instr_stream_1
                  lbu          s2, -290(s10)
                  la           s9, region_1+416 #start load_store_instr_stream_0
                  lh           a1, -50(s9)
                  lb           a1, 1305(s10)
                  lh           s8, 154(s9)
                  lb           tp, 167(s9)
                  lh           s5, -437(s10)
                  lb           t4, 1091(s10)
                  lb           s0, -125(s9)
                  lbu          t0, 250(s10)
                  lb           t6, -223(s9)
                  sw           s1, -52(s9)
                  lb           tp, 58(s10) #end load_store_instr_stream_1
                  sh           t5, -184(s9) #end load_store_instr_stream_0
                  addi         t0, zero, 6 #init loop 0 counter
                  addi         t2, zero, -6 #init loop 0 limit
                  sub          s11, t5, a5
                  mulhu        s1, gp, gp
main_4_0_t:       lui          gp, 619297
                  sll          a1, s4, a7
                  addi         t0, t0, -4 #update loop 0 counter
                  bne          t0, t2, main_4_0_t #branch for loop 0
                  fence
                  la           a4, region_0+2 #start riscv_load_store_hazard_instr_stream_0
                  rem          s7, s1, s10
                  sb           tp, 4(a4)
                  divw         s11, ra, t4
                  lh           s1, 4(a4)
                  sh           t3, 4(a4)
                  mulw         t4, gp, tp
                  sltiu        tp, s11, 1712
                  lhu          a2, 4(a4)
                  lh           s0, 4(a4)
                  lhu          t6, 4(a4)
                  sb           s1, 3(a4)
                  lbu          t1, 3(a4)
                  lwu          t4, 14(a4)
                  lh           s2, 14(a4)
                  lbu          s2, 14(a4)
                  lwu          sp, 14(a4)
                  and          s3, s5, s8
                  lh           a2, -2(a4)
                  lb           s11, -2(a4) #end riscv_load_store_hazard_instr_stream_0
                  la           t4, region_1+1851 #start load_store_instr_stream_0
                  la           tp, region_1+1813 #start load_store_instr_stream_1
                  lbu          s1, -3(t4)
                  lb           a0, -16(tp)
                  sb           t1, -30(tp)
                  lbu          a2, -61(tp)
                  lhu          s9, -15(t4)
                  sb           a4, 2(t4)
                  lbu          s11, -41(tp)
                  lb           sp, -59(tp)
                  lb           s3, -23(tp)
                  sb           zero, -6(t4)
                  lbu          a1, 8(tp)
                  lbu          s5, -5(tp) #end load_store_instr_stream_1
                  lh           t2, -1(t4)
                  lhu          s0, -11(t4)
                  sb           a4, -8(t4) #end load_store_instr_stream_0
main_1:           jal          t1, 2f
0:                jal          ra, 12f
1:                jal          ra, 11f
2:                jal          ra, 9f
3:                jal          ra, 14f
4:                jal          t1, 3b
5:                jal          ra, 15f
6:                jal          a3, 5b
7:                jal          tp, 22f
8:                jal          ra, 23f
9:                jal          s5, 16f
10:               jal          t0, 0b
11:               jal          t1, 20f
12:               jal          t1, 1b
13:               jal          t1, 24f
14:               jal          ra, 21f
15:               jal          t1, 7b
16:               jal          a0, 10b
17:               jal          s10, 19f
18:               jal          s9, 17b
19:               jal          ra, 4b
20:               jal          s5, 8b
21:               jal          sp, 6b
22:               jal          s10, 13b
23:               jal          t1, 18b
24:               andi         ra, a7, 1082
                  la           t0, region_1+1417 #start riscv_hazard_instr_stream_0
                  auipc        tp, 781937
                  sraw         s6, a3, t6
                  srli         s1, s10, 46
                  lbu          s1, -15(t0)
                  lbu          s6, -14(t0)
                  lui          s6, 779814
                  srai         s1, s1, 11
                  csrrc        s10, 0x340, s1
                  lb           a3, 33(t0)
                  lbu          s1, 16(t0)
                  lbu          s6, 8(t0)
                  xori         a3, tp, 990
                  lbu          a3, -2(t0)
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  lb           s6, -32(t0)
                  csrrsi       tp, 0x340, 6
                  csrrsi       s10, 0x340, 12
                  lbu          a3, 32(t0)
                  sraw         s1, s10, a3
                  sb           s6, 44(t0)
                  csrrc        t6, 0x340, s1
                  sra          s1, a3, s1
                  lb           t6, 48(t0)
                  lhu          tp, -55(t0)
                  rem          a3, a3, s10
                  xor          s10, s6, s6
                  sraiw        a3, a3, 11
                  sraw         s6, s1, t6
                  sltiu        t6, s1, 149
                  sub          s10, t6, s10
                  sraw         a3, s1, s6
                  srl          tp, s6, s6
                  sra          s10, s10, t6
                  lb           tp, -12(t0)
                  remw         s1, s6, s6
                  slli         s10, t6, 45
                  fence.i
                  rem          tp, s10, tp
                  addi         s6, s1, 1975
                  lh           s6, -35(t0) #end riscv_hazard_instr_stream_0
                  srliw        s1, s9, 26
                  srl          a7, a1, s10
                  and          a2, s6, tp
                  csrrci       a0, 0x340, 0
                  or           s7, s3, a1
                  csrrc        a0, 0x340, zero
                  xor          s11, a2, t2
                  la           s10, sub_1
                  slti         t2, a1, -288
                  remw         a7, t5, t5
                  divw         t0, a4, a3
                  csrrc        t3, 0x340, a3
                  addi         s10, s10, -276
                  blt          tp, a3, main_j1 #branch to jump instr
                  csrrci       t2, 0x340, 31
main_j1:          jalr         t1, s10, 276 #jump main -> sub_1
                  sltiu        a4, a3, -429
                  xor          s11, t3, tp
                  nop
                  addiw        a0, a2, 519
                  la x30, test_done
                  jalr x0, x30, 0
test_done:        
                  li gp, 1
                  ecall
sub_3:            slt          zero, s10, a5
                  bne          t3, t0, sub_3_stack_p
                  remuw        s0, s5, s8
                  and          a7, t5, zero
sub_3_stack_p:    addi         a6, a6, -96
                  sltu         t2, s4, a7
                  slti         s9, t0, -1146
                  sd           t1, 8(a6)
                  sllw         s8, s3, t0
                  mulh         a7, a2, a0
                  ori          s0, s9, 379
                  nop
                  csrrw        t6, 0x340, s8
                  mulw         gp, s5, sp
                  divu         a7, tp, zero
                  slti         t6, a2, -1245
                  beq          a1, s5, 21f
                  addiw        a4, s11, -869
                  sra          s11, t1, tp
                  mul          t3, s9, s9
                  rem          t1, s2, a4
                  srlw         s3, sp, a2
                  mulw         s8, s2, a2
                  mulhsu       gp, s8, a6
                  andi         s3, s0, -922
                  csrrsi       a3, 0x340, 0
                  blt          tp, s11, 31f
                  bne          a1, s9, 25f
                  bne          s7, t0, 31f
                  or           s2, t6, s1
21:               srli         a0, s2, 55
                  csrrc        s7, 0x340, t2
                  sltu         s5, s10, tp
                  csrrc        tp, 0x340, ra
25:               or           a3, gp, s4
                  csrrci       s2, 0x340, 17
                  sllw         t2, s1, ra
                  add          s2, ra, tp
                  sllw         a2, zero, a1
                  slli         s7, ra, 9
31:               sraiw        a2, s5, 30
                  lui          sp, 585638
                  divuw        sp, t6, a2
                  sltu         a3, s6, s10
                  mulhu        t1, s11, a2
                  xori         s4, a7, -240
                  sub          s3, a1, sp
                  remuw        s4, ra, tp
                  sra          s6, t0, gp
                  mulhu        s4, a5, tp
                  div          t2, a3, s9
                  mulw         sp, a1, a7
                  bgeu         ra, t1, 46f
                  remw         s2, t3, t3
                  bne          s6, t2, 53f
46:               sraiw        s5, s3, 2
                  rem          t4, s9, tp
                  andi         a2, s1, 1064
                  sra          sp, a4, t5
                  bge          s11, t3, 57f
                  remuw        a0, t3, tp
                  or           tp, gp, t4
53:               mulhu        s10, s5, zero
                  beq          s2, s8, 61f
                  remw         s8, s7, a4
                  slti         s2, t0, 1156
57:               rem          t0, ra, t4
                  csrrw        a1, 0x340, a2
                  lui          s4, 202464
                  xori         s9, t4, -774
61:               mulhu        s1, s10, t4
                  srai         sp, a0, 60
                  sltu         t2, s7, a7
                  auipc        a3, 494124
                  xor          t4, gp, s5
                  ori          gp, t6, -1670
                  xor          a4, a6, tp
                  sltiu        a1, s5, 483
                  csrrsi       s2, 0x340, 31
                  divw         gp, t0, a4
                  auipc        t4, 411836
                  or           a7, s0, t4
                  divw         t3, s3, s3
                  subw         t2, gp, t1
                  mulw         a7, a1, s3
                  remw         a1, a6, s2
                  remuw        t0, s4, t3
                  slti         tp, a1, 1082
                  divu         t4, a0, s10
                  slli         s0, t4, 34
                  lui          s6, 478131
                  divuw        s1, t0, s2
                  sltu         s5, t1, s2
                  sra          s6, s8, s11
                  divuw        s8, s1, a3
                  sll          s10, s10, s10
                  xor          t6, sp, sp
                  beq          s11, t0, 95f
                  mulw         s8, s0, gp
                  sra          a3, tp, s5
                  andi         t6, t3, -1694
                  auipc        t0, 583984
                  mulhsu       a3, t6, s2
                  sll          gp, zero, s8
95:               sraiw        a3, a1, 13
                  .4byte 0x00100073 # ebreak
                  srli         a1, s8, 44
                  add          a7, a4, t4
                  ld           t1, 8(a6)
                  add          s7, a4, a3
                  mulhu        s11, s11, gp
                  and          s0, s5, ra
                  addi         a6, a6, 96
                  sra          t4, s3, s0
                  srai         t0, t0, 11
115:              addi x12, x6, 0
115:              jalr x12, x12, 0
sub_4:            csrrc        s4, 0x340, s4
                  sub          gp, a7, a7
                  addi         a6, a6, -112
                  slliw        s3, sp, 15
                  slt          s11, s3, s11
                  sd           t1, 8(a6)
                  csrrci       a3, 0x340, 23
                  .4byte 0x00100073 # ebreak
                  mulhu        a2, t2, a2
                  la           t4, region_1+1962 #start load_store_instr_stream_1
                  la           a3, region_1+1615 #start load_store_instr_stream_0
                  la           s10, region_1+1907 #start load_store_instr_stream_3
                  la           s5, region_1+1207 #start load_store_instr_stream_2
                  lbu          s9, 21(s10)
                  sw           ra, -1830(t4)
                  sb           t3, -1026(a3)
                  sb           s0, -1533(t4)
                  lbu          t1, -727(t4)
                  sb           a3, -59(s10)
                  sb           sp, 480(s5)
                  sb           sp, -945(t4)
                  lbu          a2, -581(s5)
                  lb           s7, -452(a3)
                  lb           t2, 26(s10)
                  sh           s9, -25(s10)
                  lhu          s8, -401(s5)
                  lbu          tp, 5(s10)
                  sb           s4, -501(t4)
                  lbu          s2, 248(a3)
                  sb           t3, -9(s10)
                  lb           t0, 20(s10)
                  sd           t6, -58(t4)
                  lh           a1, -113(s5)
                  sh           s2, 3(a3)
                  lh           s2, -87(s5)
                  lhu          t2, 243(a3)
                  lb           sp, -117(t4)
                  sb           t0, 608(s5)
                  sb           s6, 334(a3)
                  sd           a3, -423(s5)
                  lb           a0, -1505(t4)
                  lb           t2, -1254(a3)
                  lbu          s7, -1145(s5) #end load_store_instr_stream_2
                  sb           t3, -48(s10)
                  lb           s2, 12(a3)
                  sh           s9, 7(s10) #end load_store_instr_stream_3
                  lwu          tp, -234(t4)
                  sb           a5, -1450(a3)
                  lbu          s8, -547(t4) #end load_store_instr_stream_1
                  lbu          s2, -756(a3) #end load_store_instr_stream_0
                  addi         sp, zero, 10 #init loop 1 counter
                  andi         zero, s7, 873
                  srliw        s3, t3, 12
                  or           a0, t6, s4
                  mulh         t4, tp, s11
                  xor          a2, a0, t4
                  addi         a3, zero, 10 #init loop 1 limit
                  mul          a4, a5, s11
                  addi         gp, t0, 710
sub_4_4_1_t:      mulhsu       s8, s4, a2
                  remw         s9, a7, a3
                  mul          s10, a4, s1
                  addi         sp, sp, -9 #update loop 1 counter
                  xor          a0, a7, t6
                  addi         tp, zero, 10 #init loop 0 counter
                  csrrsi       t1, 0x340, 0
                  addi         s7, zero, 9 #init loop 0 limit
                  remuw        s4, a6, s0
                  csrrci       a2, 0x340, 0
sub_4_4_0_t:      rem          s10, s8, s4
                  lui          a0, 635054
                  srlw         s2, a7, s10
                  addw         gp, a2, s5
                  mulhu        s9, a5, t0
                  addi         tp, tp, -8 #update loop 0 counter
                  addi         t2, t0, -1953
                  bgeu         tp, s7, sub_4_4_0_t #branch for loop 0
                  slli         s4, s7, 12
                  or           s8, s1, s11
                  mulh         t6, a0, s0
                  ori          s3, tp, -1274
                  sltu         a4, ra, s5
                  bgeu         sp, a3, sub_4_4_1_t #branch for loop 1
                  auipc        s1, 549080
                  la           s8, region_0+1373 #start riscv_load_store_hazard_instr_stream_0
                  lbu          a7, 5(s8)
                  divu         a4, s8, a7
                  sh           s0, 5(s8)
                  lb           s2, 5(s8)
                  sb           t3, 5(s8)
                  sb           s10, -12(s8)
                  sh           s5, 9(s8)
                  sb           s1, 8(s8)
                  slli         zero, ra, 6
                  lhu          s9, 3(s8)
                  mul          s11, a7, s7
                  csrrwi       t6, 0x340, 22
                  andi         a1, a4, 1475
                  sd           s1, 3(s8)
                  lb           s3, 3(s8)
                  lw           a3, 3(s8)
                  sh           s7, 3(s8)
                  sh           t3, -15(s8) #end riscv_load_store_hazard_instr_stream_0
                  la           t1, region_1+1424 #start riscv_load_store_rand_instr_stream_0
                  csrrsi       ra, 0x340, 28
                  slt          sp, a2, a6
                  sb           t5, 45(t1)
                  lh           s7, -62(t1)
                  add          ra, s1, ra
                  lb           ra, 25(t1)
                  lh           s9, -30(t1)
                  slti         s1, s6, 1445
                  lwu          t4, -24(t1)
                  lb           t2, -3(t1)
                  lb           t2, -19(t1)
                  fence
                  xor          s9, t0, t2
                  sb           t0, -58(t1)
                  remw         a2, t1, a6
                  sb           s5, -7(t1)
                  remuw        s7, t3, a3
                  lhu          t3, 32(t1)
                  mul          s3, tp, s4
                  slli         a4, a0, 27
                  mul          s1, t2, ra
                  srliw        sp, s6, 27
                  lb           ra, 53(t1)
                  lhu          t4, 34(t1)
                  divuw        s11, s3, s5
                  sh           t2, -12(t1)
                  mulhsu       t2, zero, t4
                  slli         a1, s11, 9
                  sd           s10, 8(t1)
                  addi         ra, a5, -740
                  sb           s11, -16(t1)
                  lh           s2, -36(t1)
                  sb           s3, -43(t1)
                  remu         s8, s6, tp
                  divu         t3, s5, s5
                  and          s5, s0, s3
                  lb           s8, -2(t1)
                  sb           a3, -61(t1)
                  sb           s4, -53(t1) #end riscv_load_store_rand_instr_stream_0
sub_4_1:          jal          t1, 15f
0:                jal          t1, 4f
1:                jal          t1, 7f
2:                jal          t4, 9f
3:                jal          ra, 6f
4:                jal          ra, 17f
5:                jal          s7, 12f
6:                jal          sp, 18f
7:                jal          tp, 11f
8:                jal          ra, 13f
9:                jal          ra, 1b
10:               jal          t1, 2b
11:               jal          ra, 14f
12:               jal          s2, 16f
13:               jal          tp, 5b
14:               jal          s1, 3b
15:               jal          t4, 0b
16:               jal          ra, 10b
17:               jal          s10, 8b
18:               jal          ra, 19f
19:               subw         t1, s3, ra
                  .4byte 0x00100073 # ebreak
                  addi         s9, t4, 1679
                  sraw         zero, s10, t6
                  divu         s6, a3, s0
                  sltu         t0, a3, a4
                  sll          s7, s10, s1
                  csrrci       t1, 0x340, 7
                  srli         s11, a1, 19
                  andi         t2, a1, 740
                  remu         a3, a6, s3
                  sraiw        s5, s6, 6
                  divuw        s5, t4, tp
                  bge          t6, a1, 14f
                  csrrsi       s2, 0x340, 0
14:               xor          s8, s9, s5
                  sltiu        s7, zero, 179
                  mulhu        a1, t3, s5
                  sra          s8, t0, s4
                  slt          s4, a6, s1
                  bne          a5, t1, 30f
                  srai         a1, t4, 60
                  srlw         zero, s3, t2
                  srliw        s3, tp, 1
                  srl          a2, a2, gp
                  remuw        a7, t0, t3
                  sllw         t2, s11, a4
                  sltiu        t1, a1, 155
                  slliw        s7, ra, 12
                  bne          a0, ra, 36f
                  csrrsi       a4, 0x340, 23
30:               mulw         t6, a3, s11
                  csrrs        a0, 0x340, zero
                  divw         sp, s2, s11
                  ori          s4, a1, 274
                  sra          s9, t0, a2
                  auipc        tp, 669124
36:               sraw         t4, gp, a3
                  srli         s11, s5, 17
                  sltiu        a3, s1, -149
                  xori         s2, a2, 1513
                  sllw         zero, ra, tp
                  mul          a1, gp, a5
                  div          t4, t3, s3
                  csrrw        sp, 0x340, s1
                  mulh         ra, s1, a5
                  srai         sp, t1, 31
                  blt          a4, s1, 55f
                  bge          s3, s9, 60f
                  srai         s11, s5, 56
                  rem          a7, s6, s9
                  addi         t0, a4, 946
                  addw         t6, t5, s10
                  divu         s7, gp, t6
                  sltu         t0, t5, s1
                  sraiw        s2, ra, 19
55:               div          t6, s11, s0
                  or           s5, t2, s6
                  or           s1, a6, t4
                  csrrc        s11, 0x340, s5
                  .4byte 0x00100073 # ebreak
60:               csrrci       t3, 0x340, 20
                  sltiu        a3, t2, -1654
                  csrrs        s10, 0x340, s2
                  mulhsu       sp, zero, tp
                  mul          a7, a7, t4
                  srlw         s10, zero, s8
                  add          s0, t2, s5
                  slti         a3, s10, 1436
                  bltu         a2, tp, 82f
                  rem          ra, a5, t2
                  subw         a0, s0, a1
                  mulhu        tp, s3, a0
                  mulh         a3, zero, s8
                  sll          s0, s9, gp
                  addiw        s8, a5, 236
                  srl          t6, s2, s3
                  slli         s9, t6, 61
                  sltiu        s5, s9, -422
                  srliw        s4, a3, 0
                  addiw        a2, t4, 942
                  or           s0, a0, t5
                  sub          s5, sp, a6
82:               mulw         s8, s4, zero
                  fence
                  lui          a2, 806893
                  mul          t6, a0, a3
                  xori         a2, s1, 1606
                  srli         tp, a0, 25
                  nop
                  fence.i
                  addi         s5, s9, 1665
                  srlw         s6, a5, s2
                  csrrwi       a0, 0x340, 21
                  or           sp, t1, t4
                  addi         ra, t3, 567
                  addw         s5, s11, ra
                  mul          a0, a4, gp
                  subw         s7, t5, a3
                  sraiw        gp, a0, 3
                  addi         s2, t4, -214
                  csrrci       t1, 0x340, 25
                  auipc        tp, 992890
                  addiw        sp, t1, 236
                  slliw        a2, s10, 2
                  csrrsi       s9, 0x340, 15
                  rem          gp, s2, a1
                  lui          sp, 842588
                  fence.i
                  rem          s7, t5, a3
                  sra          s1, s10, t2
                  div          s10, s5, t3
                  bne          sp, s3, 120f
                  blt          a0, s10, 128f
                  sra          ra, t1, s1
                  and          a3, s8, t3
                  mulhu        t3, s6, s6
                  sub          s8, t3, a1
                  remu         zero, a1, a0
                  mul          ra, s1, zero
                  csrrw        t0, 0x340, zero
120:              csrrsi       a0, 0x340, 0
                  lui          a0, 197027
                  ori          s3, s3, -1755
                  xori         t0, a6, -834
                  srlw         s6, s2, a3
                  xori         sp, s7, 503
                  srli         a3, gp, 8
                  slli         t1, s0, 46
128:              sllw         a1, a3, a6
                  srl          a3, s6, s1
                  and          s9, s9, s1
                  srlw         s5, t5, tp
                  mulw         a4, a1, ra
                  csrrw        tp, 0x340, t1
                  addi         a3, s7, -20
                  srai         a0, tp, 18
                  beq          s6, s10, 143f
                  la           t4, region_1+1853 #start load_store_instr_stream_1
                  la           s3, region_0+1792 #start load_store_instr_stream_0
                  sw           zero, -224(s3)
                  lw           a2, 88(s3)
                  lb           s11, 88(t4)
                  lwu          s7, -997(t4)
                  sb           s5, -336(t4)
                  lb           zero, -218(s3)
                  lb           t3, -466(t4)
                  sh           t4, 150(s3)
                  sb           s2, -284(t4)
                  sb           a3, -1592(t4) #end load_store_instr_stream_1
                  lbu          t0, 189(s3) #end load_store_instr_stream_0
                  addi         s11, s9, -1060
                  sub          s5, a6, t1
                  slli         t1, s3, 26
                  slli         sp, t2, 21
                  addiw        s4, s6, -1664
                  mul          a1, a4, s2
143:              beq          a3, s5, 153f
                  mulhu        s5, s10, t6
                  addw         s4, zero, s10
                  bltu         a2, ra, 159f
                  sra          s11, t6, s5
                  rem          s1, a1, s2
                  mulhsu       t3, t4, s9
                  addi         t2, a2, -1462
                  sub          s7, t5, s7
                  csrrsi       s7, 0x340, 0
153:              remw         zero, s2, t0
                  mulhsu       tp, t0, zero
                  addi         a7, s11, -216
                  sltiu        s11, t3, -1770
                  srli         s4, s7, 26
                  fence.i
159:              addiw        s7, s1, 1084
                  bne          s4, a3, 170f
                  .4byte 0x00100073 # ebreak
                  and          t6, sp, s9
                  sraiw        a4, sp, 6
                  sll          ra, sp, s8
                  mulhu        t0, gp, a0
                  addi         tp, t0, 1623
                  divw         s5, s5, gp
                  csrrwi       ra, 0x340, 31
                  andi         s6, a0, -2019
170:              srliw        sp, ra, 23
                  bltu         sp, s0, 179f
                  remuw        s9, a3, s7
                  add          s6, s10, s2
                  srliw        s9, s6, 16
                  xori         t1, s6, 532
                  mulhu        s9, t5, t4
                  slti         t1, s0, 578
                  bne          t0, a4, 181f
179:              srli         s9, s11, 45
                  slt          t6, a1, a2
181:              mulw         s5, s3, s5
                  sraiw        s11, s7, 15
                  slt          s0, t4, sp
                  slt          s2, t1, a3
                  srliw        s4, t4, 19
                  remuw        t4, s3, a5
                  xori         s4, ra, 511
                  remuw        t1, s3, s1
                  slliw        ra, s9, 14
                  add          s3, s6, ra
                  bne          a5, s11, 197f
                  csrrc        t2, 0x340, s7
                  andi         s0, t1, 279
                  bltu         s0, sp, 211f
                  nop
                  sraiw        s3, a4, 28
197:              slli         s10, s0, 53
                  csrrw        a2, 0x340, s2
                  slliw        s5, t4, 11
                  bgeu         t4, t6, 214f
                  srlw         t1, a0, s2
                  mulhu        s10, a4, s0
                  beq          zero, s7, 206f
                  sub          t3, s11, s7
                  ori          s0, t0, -232
206:              addiw        a4, s2, -1798
                  div          s9, a1, a3
                  mulh         s0, s8, t3
                  nop
                  bltu         zero, a2, 211f
211:              addiw        t1, a0, 572
                  sra          a1, sp, s8
                  divw         s10, t2, s6
214:              addw         s4, s0, t1
                  mulw         s2, s2, s1
                  srai         gp, s10, 21
                  divu         s8, s5, gp
                  blt          s6, t3, 225f
                  sltiu        s4, a0, 1108
                  mulw         sp, s3, a4
                  mulhsu       t1, a1, t0
                  nop
                  fence
                  remu         a1, t2, t2
225:              slti         s6, s0, 732
                  remu         s3, s8, t0
                  sraw         t3, s1, s3
                  andi         s1, zero, 158
                  remw         s10, a0, t0
                  fence.i
                  addw         t3, a0, s3
                  remuw        s5, a3, s5
                  and          s10, s11, t5
                  mulhsu       a1, t0, a1
                  sub          s2, s5, s9
                  or           s9, gp, a6
                  add          tp, s4, s7
                  beq          a0, t1, 252f
                  sll          s8, t3, s0
                  slliw        a0, t3, 15
                  bltu         s5, t3, 251f
                  add          ra, s5, sp
                  csrrci       s10, 0x340, 0
                  csrrc        s1, 0x340, t2
                  nop
                  .4byte 0x00100073 # ebreak
                  srlw         s1, t5, s0
                  bltu         t4, s9, 251f
                  lui          s9, 891163
                  lui          s0, 261920
251:              slli         t1, t5, 44
252:              andi         s5, s3, 401
                  fence.i
                  mulhsu       s1, s11, tp
                  addi         s6, t4, -995
                  div          s7, s0, ra
                  srli         a7, a7, 38
                  xor          t3, a1, t4
                  and          a7, s4, zero
                  mulw         t2, t4, a2
                  div          s10, gp, a7
                  mulhsu       s10, tp, a6
                  mulw         t6, s1, zero
                  bltu         t5, t0, 281f
                  nop
                  add          s0, a6, a1
                  subw         a7, s10, a1
                  divu         zero, a7, s9
                  addiw        t3, t3, 1310
                  sra          t1, s5, s7
                  ori          sp, ra, -1144
                  mulhu        t4, t6, s11
                  slliw        a0, tp, 30
                  sllw         a7, a6, a4
                  remw         s1, s4, t3
                  sltu         tp, a2, s11
                  xori         a2, s8, 975
                  addw         ra, a1, s7
                  fence.i
                  divuw        a4, s7, s7
281:              andi         s9, t1, -1722
                  sraw         s6, a7, a2
                  ori          ra, s11, 31
                  ori          s6, a6, -1037
                  srliw        a1, s7, 19
                  slt          t3, gp, a4
                  andi         s3, t0, -75
                  add          s8, t2, a6
                  csrrs        tp, 0x340, s9
                  .4byte 0x00100073 # ebreak
                  sub          a0, ra, t0
                  mulw         t1, s4, a5
                  srli         zero, s10, 40
                  sltu         a7, gp, t6
                  srli         s3, s8, 0
                  sub          s4, s9, a3
                  lui          a7, 738835
                  fence
                  bltu         a1, s6, 316f
                  beq          a4, s4, 315f
                  sraw         s4, s5, a0
                  sltu         t3, s7, s10
                  slli         sp, zero, 48
                  fence.i
                  mulhsu       s9, t2, s10
                  bge          s6, s4, 316f
                  divu         s9, a6, a6
                  fence
                  srliw        s4, sp, 0
                  divw         t1, a1, a4
                  divu         a0, t0, a6
                  srl          t3, t4, a2
                  lui          s7, 992264
                  srliw        t1, s1, 11
315:              srl          a1, a2, a5
316:              bge          a4, s6, 332f
                  xor          a3, s2, ra
                  srliw        t1, s8, 25
                  or           t4, t4, s8
                  subw         s10, s2, s5
                  remu         gp, a4, tp
                  srl          a4, t0, gp
                  srliw        gp, sp, 8
                  add          sp, t2, s10
                  sltiu        s5, s7, 1584
                  divu         t6, a6, s11
                  beq          t3, gp, 333f
                  addw         t3, gp, sp
                  fence.i
                  nop
                  or           s1, sp, s11
332:              nop
333:              div          gp, a5, t2
                  mulhu        s2, t5, t2
                  divw         a1, a6, t1
                  remu         s9, a0, zero
                  addi         a2, t2, -1688
                  sllw         t4, t3, a7
                  andi         a4, t4, 1440
                  divu         s7, a1, sp
                  sra          s3, s5, ra
                  remu         tp, tp, t5
                  sraiw        s4, a7, 8
                  bge          sp, s6, 349f
                  slti         t2, t1, 694
                  rem          s6, t3, a2
                  mul          s5, a2, s4
                  ori          ra, a7, 999
349:              add          sp, a2, tp
                  fence.i
                  slliw        a4, a0, 5
                  andi         s11, s1, 220
                  sraiw        gp, s5, 12
                  srliw        t2, s4, 24
                  ori          a7, t1, 132
                  .4byte 0x00100073 # ebreak
                  slti         t6, t4, -677
                  mulw         s3, a7, t5
                  divu         s0, t2, s2
                  .4byte 0x00100073 # ebreak
                  remuw        a0, a4, s6
                  sraiw        a2, s7, 24
                  blt          a4, s5, 372f
                  csrrwi       s10, 0x340, 24
                  mulh         t3, a4, gp
                  slti         t3, s9, -1023
                  addi         a1, a6, 1516
                  sraw         a2, zero, s6
                  bne          s7, a1, 384f
                  divu         tp, sp, s11
                  mulh         t2, a2, gp
372:              addi         s5, s10, -1057
                  sub          t4, t6, t0
                  lui          s4, 725362
                  or           a7, s9, s2
                  bgeu         a1, tp, 384f
                  andi         s2, s4, -934
                  remw         s3, s4, s4
                  slt          s7, t2, s8
                  xor          s4, t4, t4
                  remuw        s8, a7, a5
                  fence.i
                  remuw        s10, sp, t0
384:              srlw         s9, s0, zero
                  divw         s5, tp, s1
                  sll          s5, s4, a5
                  lui          a0, 141397
                  srliw        t3, s10, 29
                  ori          zero, s11, -1372
                  and          a2, t3, s5
                  sra          a1, t1, a4
                  srliw        sp, a0, 25
                  bne          t5, s7, 404f
                  sraw         s11, s10, t4
                  lui          t3, 258557
                  mul          s7, gp, ra
                  la           sp, region_1+181 #start riscv_hazard_instr_stream_0
                  sh           s6, 63(sp)
                  csrrs        a4, 0x340, s6
                  sh           s6, -39(sp)
                  lbu          a0, 0(sp)
                  mulw         s6, a0, s6
                  lb           a4, 62(sp)
                  sraw         t0, a0, a0
                  mul          a4, a0, a4
                  lbu          s6, 7(sp)
                  sb           ra, 11(sp)
                  slli         s6, a1, 24
                  addiw        s6, a0, 526
                  csrrw        a0, 0x340, t0
                  sw           a4, 19(sp)
                  andi         a0, a1, -1058
                  lbu          s6, -23(sp)
                  sb           a1, 58(sp)
                  ori          a0, a0, -370
                  lb           ra, -58(sp)
                  sh           a1, -61(sp)
                  sh           a4, -17(sp)
                  srliw        a4, ra, 2
                  slli         a0, ra, 57
                  slti         a4, a1, 1236
                  lb           a4, 53(sp)
                  divw         ra, a0, t0
                  lbu          a4, 16(sp)
                  sraw         t0, a4, s6
                  csrrs        t0, 0x340, a4
                  sltiu        a4, a4, -1857
                  lb           a0, 26(sp)
                  lbu          ra, -44(sp) #end riscv_hazard_instr_stream_0
                  beq          s1, s5, 404f
                  slli         s5, s3, 61
                  div          s3, gp, s0
                  mulh         a4, ra, s1
                  srl          s5, s9, a3
                  .4byte 0x00100073 # ebreak
                  mul          zero, s7, s2
404:              subw         s4, s8, a5
                  srai         sp, s4, 53
                  ld           t1, 8(a6)
                  srliw        s5, s7, 31
                  sraiw        s3, s6, 18
                  fence
                  sraiw        tp, a1, 4
                  csrrs        s1, 0x340, t5
                  divu         ra, s10, t1
                  add          a4, t3, s8
                  addi         a6, a6, 112
                  xor          a2, sp, t1
                  csrrwi       a0, 0x340, 22
627:              addi x20, x6, 1
627:              jalr x20, x20, 0
sub_1:            sltiu        s4, a4, -577
                  addi         t2, zero, 613
                  slt          s1, s3, t2
                  slli         gp, s1, 26
                  sra          sp, s9, a4
                  bne          s3, tp, sub_1_stack_p
sub_1_stack_p:    addi         a6, a6, -104
                  sd           t1, 8(a6)
                  srl          s8, zero, t2
                  srliw        ra, t2, 12
                  la           gp, region_0+1945 #start load_store_instr_stream_1
                  lb           s11, -38(gp)
                  la           a7, region_0+1199 #start load_store_instr_stream_3
                  la           a0, region_0+493 #start load_store_instr_stream_2
                  lb           s6, 18(gp)
                  la           t1, region_0+366 #start load_store_instr_stream_0
                  lhu          t6, -13(a0)
                  lbu          t0, -217(t1)
                  lbu          a3, 5(a0)
                  sb           s6, -4(a0)
                  lb           tp, -18(gp)
                  lwu          s3, -503(a7)
                  lb           s2, -510(a7)
                  lbu          s10, -48(t1)
                  lbu          t3, -106(t1)
                  lbu          t0, -1090(a7)
                  lw           t0, -1(a0)
                  lbu          ra, -13(a7)
                  sh           a4, 9(a0)
                  lb           s7, 241(t1)
                  lbu          t2, 10(a0)
                  sb           t0, -288(a7)
                  sb           s1, -14(gp)
                  sb           a0, 28(gp)
                  sw           s5, -5(a0)
                  sb           s0, -1183(a7)
                  sw           a7, 118(t1)
                  lbu          t0, -14(a0)
                  lhu          s5, -45(a7) #end load_store_instr_stream_3
                  sh           sp, 168(t1)
                  sb           a4, 42(gp) #end load_store_instr_stream_1
                  sb           s4, -10(a0) #end load_store_instr_stream_2
                  sh           a0, 176(t1) #end load_store_instr_stream_0
sub_1_24:         jal          t1, 15f
0:                jal          ra, 1f
1:                jal          t3, 7f
2:                jal          ra, 8f
3:                jal          ra, 20f
4:                jal          a7, 0b
5:                jal          ra, 11f
6:                jal          gp, 26f
7:                jal          t1, 25f
8:                jal          a1, 9f
9:                jal          t1, 18f
10:               jal          ra, 14f
11:               jal          t1, 4b
12:               jal          tp, 3b
13:               jal          s2, 10b
14:               jal          ra, 6b
15:               jal          ra, 12b
16:               jal          s7, 2b
17:               jal          ra, 23f
18:               jal          ra, 13b
19:               jal          t1, 22f
20:               jal          s11, 24f
21:               jal          ra, 19b
22:               jal          ra, 16b
23:               jal          ra, 21b
24:               jal          t1, 5b
25:               jal          ra, 17b
26:               mul          a2, s0, ra
                  la           sp, region_1+1300 #start riscv_load_store_hazard_instr_stream_7
                  lbu          s5, 13(sp)
                  lh           s11, -30(sp)
                  lh           t6, -30(sp)
                  lb           t6, 53(sp)
                  sb           t5, -23(sp)
                  sb           s0, -23(sp)
                  fence.i
                  sb           sp, -23(sp)
                  lw           s11, 0(sp)
                  sb           s10, 0(sp)
                  lw           t1, 0(sp)
                  sh           a2, -38(sp)
                  div          s11, s4, a6
                  sb           s8, -38(sp)
                  sh           s9, -38(sp)
                  lb           s10, 35(sp)
                  lb           s11, 35(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_1+843 #start riscv_hazard_instr_stream_1
                  ori          gp, s8, 573
                  xori         s8, t6, -757
                  mulhsu       t6, gp, gp
                  sllw         t0, s8, t1
                  lb           t6, -198(sp)
                  auipc        t1, 41132
                  and          a3, a3, t6
                  andi         a3, gp, 713
                  csrrwi       t6, 0x340, 27
                  slt          gp, a3, t1
                  lb           t6, -56(sp)
                  and          t1, a3, a3
                  csrrw        a3, 0x340, gp
                  auipc        t1, 20035
                  addiw        a3, t6, 1881
                  slti         s8, t0, 687
                  divuw        t0, a3, t1
                  lh           a3, -49(sp)
                  nop
                  fence
                  ld           t6, 181(sp)
                  csrrci       t1, 0x340, 0
                  sb           t1, -244(sp)
                  sb           gp, 80(sp)
                  lb           t0, 176(sp)
                  lh           gp, -213(sp)
                  lb           t1, 136(sp)
                  sb           t1, -116(sp)
                  sllw         gp, gp, a3
                  csrrw        t6, 0x340, t1
                  sb           t6, -85(sp)
                  xor          t1, t1, t0
                  mulh         t1, a3, t1
                  lb           t1, -114(sp)
                  div          t6, gp, gp
                  csrrs        t1, 0x340, a3
                  divu         a3, t0, t0
                  mulhsu       t0, s8, s8
                  srlw         t1, a3, gp
                  add          t6, s8, s8
                  sb           t1, -216(sp) #end riscv_hazard_instr_stream_1
                  la           sp, region_1+706 #start riscv_load_store_hazard_instr_stream_6
                  lhu          t1, 10(sp)
                  lb           s8, 10(sp)
                  lwu          a7, 14(sp)
                  csrrs        s8, 0x340, s10
                  sraw         s4, s9, a6
                  lb           s5, 2(sp)
                  lb           s10, -14(sp)
                  sb           a3, -14(sp)
                  lw           s4, -14(sp)
                  lw           zero, -14(sp)
                  lbu          s3, -14(sp)
                  slli         s11, t1, 38
                  sb           s10, -14(sp)
                  lb           t0, -9(sp)
                  sb           a2, 15(sp)
                  sh           t2, -12(sp)
                  srl          s10, s3, s1
                  andi         s8, s0, -1023
                  lbu          s9, 12(sp)
                  lb           s2, -9(sp)
                  lbu          s2, 8(sp)
                  lbu          s3, 8(sp)
                  sd           t5, 6(sp)
                  sh           a1, 6(sp) #end riscv_load_store_hazard_instr_stream_6
                  addi         t2, zero, -9 #init loop 0 counter
                  addi         a0, zero, 1 #init loop 0 limit
                  nop
sub_1_85_0_t:     remu         s3, s7, a3
                  addi         t2, t2, 10 #update loop 0 counter
                  auipc        a7, 876522
                  slli         s2, s7, 58
                  bne          t2, a0, sub_1_85_0_t #branch for loop 0
                  sltiu        s9, t1, 1682
                  la           sp, region_0+1386 #start load_store_instr_stream_1
                  la           s3, region_1+957 #start load_store_instr_stream_0
                  lb           s0, 239(sp)
                  lb           s7, -26(s3)
                  lb           a7, -49(s3)
                  lb           a0, -659(sp)
                  lb           zero, -31(s3)
                  sb           zero, -13(s3)
                  sb           a3, 290(sp)
                  sw           a1, 474(sp)
                  lbu          a4, -877(sp)
                  sb           zero, -4(s3)
                  lh           s0, 168(sp)
                  lb           s0, 548(sp)
                  lb           t2, -48(s3)
                  sb           a2, -21(s3)
                  sb           a5, 484(sp) #end load_store_instr_stream_1
                  lb           s6, -8(s3) #end load_store_instr_stream_0
sub_1_34:         jal          t1, 6f
0:                jal          ra, 14f
1:                jal          t1, 2f
2:                jal          ra, 20f
3:                jal          ra, 15f
4:                jal          ra, 16f
5:                jal          t1, 0b
6:                jal          ra, 9f
7:                jal          ra, 19f
8:                jal          ra, 4b
9:                jal          ra, 12f
10:               jal          a4, 8b
11:               jal          sp, 5b
12:               jal          ra, 7b
13:               jal          t3, 3b
14:               jal          t1, 18f
15:               jal          s6, 10b
16:               jal          gp, 17f
17:               jal          ra, 1b
18:               jal          ra, 13b
19:               jal          ra, 11b
20:               mul          s5, sp, a5
                  la           tp, region_0+831 #start riscv_load_store_rand_instr_stream_5
                  lb           t0, -57(tp)
                  subw         t4, s1, a5
                  lb           s0, 39(tp)
                  xori         a1, ra, -529
                  sw           s10, 29(tp)
                  sraiw        t1, zero, 16
                  mul          a0, s9, tp
                  sb           s2, -61(tp)
                  sraw         s11, a3, s1
                  mulhu        zero, s9, t4
                  sb           a1, 30(tp)
                  sub          a7, a4, t4
                  fence
                  lb           a7, 10(tp)
                  sb           a1, 27(tp)
                  lb           zero, 0(tp)
                  lb           s6, 46(tp)
                  div          t4, t1, t4
                  lbu          a7, -64(tp)
                  sh           s8, -5(tp)
                  sb           s6, 28(tp)
                  div          s9, s0, t1
                  srl          t4, t4, s3
                  csrrci       a4, 0x340, 0
                  lhu          t3, 45(tp)
                  srliw        s8, zero, 17
                  and          t4, a0, s11
                  sraw         a0, ra, a5
                  rem          s7, a0, tp
                  sb           s2, 47(tp)
                  addi         a2, zero, 989
                  slliw        s8, t3, 8
                  csrrc        t2, 0x340, t5
                  auipc        gp, 460247
                  lw           sp, 33(tp)
                  lb           s8, 48(tp)
                  sb           a5, 62(tp)
                  mulhsu       ra, a0, s11
                  lhu          a2, 47(tp)
                  sb           s3, 30(tp)
                  lbu          s5, -62(tp)
                  lbu          s2, 56(tp)
                  srlw         s5, s2, t3
                  xor          zero, t5, t3
                  auipc        s3, 690019
                  sh           a1, 27(tp)
                  lb           sp, -8(tp)
                  sh           t5, -31(tp)
                  and          t2, a2, t0
                  lb           a0, -23(tp) #end riscv_load_store_rand_instr_stream_5
                  addi         t1, zero, 7 #init loop 0 counter
                  mulhu        gp, s2, s4
                  fence.i
                  and          sp, t2, t5
                  xori         s0, t0, 1897
                  csrrsi       s8, 0x340, 16
                  slli         zero, s5, 35
                  .4byte 0x00100073 # ebreak
                  addi         s5, zero, 3 #init loop 0 limit
sub_1_76_0_t:     xor          a1, a3, a1
                  srli         tp, t0, 49
                  remw         t2, a6, ra
                  divuw        sp, s8, t4
                  sltu         ra, t6, s5
                  addi         t1, t1, -2 #update loop 0 counter
                  csrrsi       s1, 0x340, 5
                  andi         t0, s4, 739
                  fence.i
                  divuw        ra, a2, s2
                  bgeu         t1, s5, sub_1_76_0_t #branch for loop 0
                  and          sp, t4, a6
                  la           a2, region_1+1575 #start riscv_hazard_instr_stream_5
                  lb           a1, -40(a2)
                  remuw        s11, a3, s10
                  sw           s5, 29(a2)
                  or           a4, a3, s11
                  lb           a4, -20(a2)
                  lbu          a3, -34(a2)
                  sb           s11, 3(a2)
                  divuw        a4, s11, a4
                  sraw         a3, s5, s11
                  sh           a1, -61(a2)
                  lbu          s10, -34(a2)
                  lb           a1, -4(a2)
                  andi         a3, s11, -1305
                  lb           a4, 63(a2)
                  remuw        s10, s10, a3
                  lbu          a4, -33(a2)
                  sb           a1, -58(a2)
                  addiw        a1, a3, 445
                  lb           s10, 49(a2)
                  lb           a4, -50(a2)
                  remuw        s11, s11, a3
                  sb           s10, 11(a2)
                  lb           s5, 19(a2)
                  lb           a4, 24(a2)
                  lb           a1, -26(a2)
                  lbu          s10, -40(a2)
                  sb           a4, -8(a2)
                  remw         a3, s5, a4
                  lb           a3, 42(a2)
                  divuw        s5, s5, s10
                  sb           s10, 29(a2)
                  sb           s10, -28(a2)
                  lb           a1, -35(a2)
                  lhu          a3, -53(a2)
                  lb           a1, -17(a2)
                  ld           a1, -15(a2) #end riscv_hazard_instr_stream_5
                  la           sp, region_0+618 #start riscv_load_store_rand_instr_stream_9
                  fence
                  srli         s6, s6, 19
                  rem          s10, s0, gp
                  sll          s7, gp, s11
                  divu         gp, gp, s11
                  sb           s9, -8(sp)
                  sb           s7, 15(sp)
                  sb           zero, -15(sp)
                  lui          t6, 351653
                  srliw        s4, ra, 14
                  .4byte 0x00100073 # ebreak
                  subw         a7, sp, s8
                  sraw         a2, s10, sp
                  remu         s6, s5, ra
                  sb           a4, -16(sp)
                  sd           t1, 6(sp)
                  sh           sp, -14(sp)
                  addw         s11, s11, s2
                  addi         s6, t1, 838
                  fence
                  srlw         s0, a2, a3
                  remu         a3, s1, t6
                  fence.i
                  fence
                  sraiw        ra, s10, 12
                  slti         s4, a2, -1098
                  fence
                  nop
                  csrrwi       a7, 0x340, 12
                  lb           s8, 15(sp)
                  sb           a4, 12(sp)
                  sll          s5, t2, t0
                  slli         s11, t3, 50
                  sb           a0, 9(sp)
                  sb           s6, 15(sp)
                  sltu         t6, gp, t6
                  divuw        s5, t0, gp
                  sd           gp, -2(sp)
                  lb           s10, -13(sp)
                  addi         t4, a7, 1594
                  srliw        a0, s5, 24
                  srl          s1, t6, a0
                  sw           t2, 14(sp) #end riscv_load_store_rand_instr_stream_9
                  la           a2, region_0+943 #start load_store_instr_stream_1
                  la           t4, region_1+812 #start load_store_instr_stream_0
                  lb           a7, -703(t4)
                  sb           s2, 748(a2)
                  sh           t0, 707(a2)
                  lb           ra, -413(t4)
                  lbu          s3, -656(a2)
                  sb           gp, -807(t4)
                  sh           a3, 231(a2)
                  lb           a1, -104(a2)
                  sb           ra, 753(t4)
                  lbu          s2, 1001(a2)
                  lbu          a7, 938(t4)
                  lbu          t1, 538(a2)
                  sb           s3, 254(a2)
                  lb           s0, 815(t4)
                  lbu          ra, 884(a2) #end load_store_instr_stream_1
                  sb           s6, -411(t4)
                  lb           s6, 365(t4) #end load_store_instr_stream_0
                  la           sp, region_1+830 #start riscv_load_store_rand_instr_stream_6
                  slliw        tp, a3, 7
                  lbu          t2, 919(sp)
                  sllw         s7, s9, tp
                  nop
                  srliw        s11, a6, 12
                  slti         tp, s4, 1066
                  csrrci       s11, 0x340, 19
                  csrrsi       a0, 0x340, 24
                  addi         s9, s8, 1680
                  mul          t1, a7, t4
                  csrrwi       s6, 0x340, 3
                  lb           s3, 554(sp)
                  csrrw        s8, 0x340, s7
                  lw           s11, -450(sp)
                  sb           a5, 333(sp)
                  mulhsu       a7, s8, s10
                  sraiw        s4, s9, 10
                  fence
                  lbu          a4, 748(sp)
                  xor          t2, gp, a4
                  xori         t2, t3, -1138
                  slliw        s5, a5, 23
                  mulhsu       s4, s4, t6
                  sraiw        t2, s2, 19
                  lw           t4, 866(sp)
                  divw         s8, a6, sp
                  slt          s5, sp, ra
                  nop
                  lhu          s10, 508(sp)
                  andi         s7, sp, 1315
                  srai         t6, s10, 34
                  lb           ra, 1016(sp)
                  srlw         t4, a2, a0
                  fence.i
                  ori          s10, a2, 191
                  nop
                  lbu          t4, 126(sp)
                  sb           s8, -578(sp)
                  lb           gp, 869(sp)
                  lbu          a4, 474(sp)
                  slti         s8, zero, -1666
                  sb           s8, -265(sp) #end riscv_load_store_rand_instr_stream_6
                  la           t6, region_0+806 #start load_store_instr_stream_3
                  sb           ra, 858(t6)
                  la           a7, region_0+1928 #start load_store_instr_stream_1
                  la           t0, region_0+1791 #start load_store_instr_stream_0
                  la           s1, region_0+1593 #start load_store_instr_stream_2
                  lhu          s6, 41(s1)
                  lbu          a0, 711(t6)
                  lhu          s7, 201(t0)
                  lwu          zero, 842(t6)
                  sb           gp, -15(a7)
                  lbu          ra, 263(s1)
                  sh           a0, -133(t0)
                  sw           a6, 28(a7)
                  sb           a7, 11(a7)
                  lhu          s5, 4(a7)
                  sh           s8, 238(t6)
                  sb           t0, -1366(t0)
                  lbu          s8, -32(a7)
                  sb           gp, -55(a7)
                  sh           s1, -117(s1)
                  lb           ra, 86(t0)
                  lb           s7, 348(s1)
                  lbu          ra, 13(a7)
                  sb           s6, -716(t0)
                  lw           zero, -206(t6)
                  lh           s2, 10(a7) #end load_store_instr_stream_1
                  lb           tp, 811(t6)
                  lbu          a0, 10(t0)
                  sw           s2, 62(t6) #end load_store_instr_stream_3
                  lb           t4, -164(s1) #end load_store_instr_stream_2
                  sh           s11, -1267(t0) #end load_store_instr_stream_0
                  la           a1, region_1+936 #start riscv_load_store_rand_instr_stream_3
                  slli         t1, a6, 13
                  srli         s1, a4, 22
                  slt          tp, t2, s1
                  remu         a7, s6, a6
                  lb           sp, -177(a1)
                  lbu          t2, 647(a1)
                  mulh         s2, s3, gp
                  srliw        s1, s4, 26
                  lb           s9, -138(a1)
                  remu         s5, zero, t6
                  lb           s10, -463(a1)
                  csrrwi       zero, 0x340, 0
                  add          a3, a3, a3
                  slti         t4, a4, -806
                  lb           tp, -603(a1)
                  sb           tp, 1031(a1)
                  lhu          t4, 6(a1)
                  fence.i
                  sb           ra, -745(a1)
                  lhu          s5, -226(a1)
                  lbu          ra, 446(a1)
                  divu         s4, s3, s9
                  lb           sp, 267(a1)
                  lbu          s10, -365(a1)
                  .4byte 0x00100073 # ebreak
                  sb           s8, -590(a1)
                  andi         s3, a6, -202
                  csrrw        a3, 0x340, a7
                  lh           t0, -320(a1)
                  lb           t0, 557(a1)
                  sb           t4, 433(a1)
                  csrrci       s11, 0x340, 0
                  mulhu        a0, t4, t5
                  lbu          s8, 831(a1)
                  srli         sp, t5, 21
                  lbu          ra, -773(a1)
                  csrrsi       t3, 0x340, 28
                  sh           s10, 86(a1)
                  csrrw        t6, 0x340, zero
                  lbu          t3, -927(a1)
                  add          t0, a6, s9
                  lb           ra, 139(a1)
                  sw           tp, -324(a1)
                  lbu          tp, -88(a1)
                  lb           s0, -703(a1)
                  lb           a7, -731(a1)
                  lbu          tp, -441(a1)
                  sltiu        s8, a1, 1443
                  mulh         s10, t6, a7
                  lb           s7, 643(a1) #end riscv_load_store_rand_instr_stream_3
sub_1_21:         jal          t1, 6f
0:                jal          t1, 10f
1:                jal          ra, 12f
2:                jal          ra, 1b
3:                jal          ra, 7f
4:                jal          ra, 0b
5:                jal          t1, 3b
6:                jal          ra, 15f
7:                jal          ra, 4b
8:                jal          s5, 16f
9:                jal          ra, 5b
10:               jal          t1, 11f
11:               jal          s10, 14f
12:               jal          a7, 8b
13:               jal          t0, 2b
14:               jal          gp, 13b
15:               jal          ra, 9b
16:               fence
                  la           t2, region_0+267 #start load_store_instr_stream_1
                  la           s1, region_0+1141 #start load_store_instr_stream_2
                  la           t0, region_0+471 #start load_store_instr_stream_0
                  la           sp, region_0+1432 #start load_store_instr_stream_3
                  la           t3, region_0+1383 #start load_store_instr_stream_4
                  lbu          s4, 12(s1)
                  lbu          s4, 64(t2)
                  lhu          a4, -50(sp)
                  lb           t4, 62(t2)
                  lbu          a3, -194(t0)
                  sb           t2, -9(s1)
                  lh           s9, -79(t3)
                  lhu          s9, 29(t2)
                  lhu          s9, -59(s1)
                  lw           s5, -232(sp)
                  lb           zero, 33(t2)
                  sb           s2, -82(t0)
                  lwu          s7, 61(t2)
                  sh           zero, 17(t2)
                  lb           a4, -10(s1)
                  lb           a7, 255(sp)
                  lbu          zero, 26(t0)
                  lhu          s2, 214(sp)
                  lhu          s9, 33(t2)
                  lbu          s8, 35(t0)
                  lbu          s7, 191(sp)
                  lbu          s7, 6(t2) #end load_store_instr_stream_1
                  sh           s1, -51(t3)
                  sb           sp, -14(sp)
                  sb           a6, 40(s1)
                  sb           s0, -64(s1)
                  sb           s0, 14(t3)
                  lb           a3, -156(t0)
                  lhu          s10, 63(t3)
                  lbu          a2, 131(sp)
                  sh           t0, 33(s1)
                  sb           t5, -20(t3) #end load_store_instr_stream_4
                  lwu          s10, -61(s1)
                  sb           a5, 30(s1) #end load_store_instr_stream_2
                  lb           tp, 39(sp) #end load_store_instr_stream_3
                  lbu          gp, -99(t0) #end load_store_instr_stream_0
                  la           t0, region_0+1967 #start load_store_instr_stream_2
                  la           t6, region_0+1141 #start load_store_instr_stream_4
                  la           s8, region_0+1217 #start load_store_instr_stream_1
                  lbu          a1, -18(t0)
                  lbu          s5, -96(t0)
                  la           s7, region_0+136 #start load_store_instr_stream_3
                  lhu          s0, 683(s8)
                  sb           t5, -1(s7)
                  la           s10, region_0+393 #start load_store_instr_stream_0
                  lh           zero, -895(t6)
                  sb           s0, 247(s7)
                  lbu          tp, 26(t0)
                  lh           s9, 963(s10)
                  sb           s0, -429(s8)
                  lhu          a2, 214(s7)
                  sb           a2, -340(s8)
                  ld           tp, 1151(s10)
                  sb           a7, -147(t6)
                  lhu          a4, 1385(s10)
                  lb           ra, -776(t6)
                  lbu          zero, 682(s10)
                  lb           s9, -156(t0)
                  sb           s3, -953(s8)
                  lb           a2, 424(s10)
                  lb           sp, 194(s8)
                  sh           a5, 214(s7)
                  lb           a4, 11(t0)
                  lb           zero, -219(t6)
                  sb           t2, 826(s10)
                  sb           s8, 564(s8)
                  lbu          t1, 1325(s10)
                  sb           t4, 537(s10)
                  sb           a2, 71(s7)
                  sb           t0, 422(s8)
                  lbu          ra, -362(s10)
                  lh           s3, -213(t0) #end load_store_instr_stream_2
                  lb           s11, 58(s7) #end load_store_instr_stream_3
                  lb           a7, -24(s8)
                  lbu          t3, 728(s8) #end load_store_instr_stream_1
                  lbu          s0, 454(t6) #end load_store_instr_stream_4
                  lhu          a0, 1407(s10) #end load_store_instr_stream_0
                  la           s8, region_0+698 #start riscv_load_store_hazard_instr_stream_13
                  mulh         s0, s0, s10
                  lhu          s4, 12(s8)
                  lb           s5, 12(s8)
                  sh           s3, 12(s8)
                  lh           t2, 12(s8)
                  lbu          s9, 12(s8)
                  lb           a1, 12(s8)
                  lh           tp, 12(s8)
                  sh           t2, 12(s8)
                  lb           s4, 12(s8)
                  lb           gp, 12(s8)
                  lhu          s0, 12(s8)
                  addw         t2, a3, gp
                  sra          a4, s1, t0
                  and          s9, s4, s4
                  remuw        zero, a4, zero
                  xor          sp, a3, t4
                  sh           s9, 12(s8)
                  sb           s8, 12(s8) #end riscv_load_store_hazard_instr_stream_13
                  la           s5, region_1+735 #start load_store_instr_stream_1
                  lb           tp, 30(s5)
                  la           s6, region_0+272 #start load_store_instr_stream_0
                  lb           s1, -9(s6)
                  lb           a3, -2(s5)
                  lbu          a2, 53(s5)
                  sw           s10, 16(s6)
                  sh           s10, 10(s6)
                  lbu          s10, -44(s5)
                  lbu          sp, -9(s5)
                  sb           a5, -15(s6)
                  lb           t6, 44(s5)
                  lbu          zero, 40(s5)
                  sb           t1, 39(s5) #end load_store_instr_stream_1
                  lb           s0, 13(s6) #end load_store_instr_stream_0
                  la           s8, region_0+346 #start load_store_instr_stream_1
                  lbu          s2, -5(s8)
                  la           a3, region_1+69 #start load_store_instr_stream_0
                  sb           ra, 105(a3)
                  lbu          a2, -10(s8)
                  sb           s11, 216(a3)
                  sb           s11, 3(s8)
                  lwu          s6, -2(s8)
                  lb           s4, 140(a3)
                  lh           a4, 133(a3)
                  lbu          t1, 12(s8)
                  lb           a1, 84(a3)
                  lb           t3, 116(a3)
                  sb           t3, 1(s8)
                  lbu          s0, 13(s8)
                  lwu          t2, 51(a3)
                  sb           a1, 1(s8)
                  sb           t2, 180(a3)
                  lbu          s0, 155(a3)
                  lbu          a7, 15(s8) #end load_store_instr_stream_1
                  lw           s0, -5(a3) #end load_store_instr_stream_0
                  addi         t4, zero, 9 #init loop 0 counter
                  srli         sp, s8, 51
                  addi         a1, zero, 7 #init loop 0 limit
sub_1_81_0_t:     divuw        gp, zero, s3
                  addi         t4, t4, -6 #update loop 0 counter
                  csrrw        gp, 0x340, sp
                  bgeu         t4, a1, sub_1_81_0_t #branch for loop 0
                  slliw        a4, s6, 14
                  la           s0, region_1+595 #start riscv_hazard_instr_stream_8
                  remuw        s2, a1, a1
                  lhu          t1, 241(s0)
                  csrrw        a1, 0x340, tp
                  nop
                  nop
                  remw         tp, s2, tp
                  mulh         a4, s2, a1
                  csrrci       tp, 0x340, 0
                  lb           a1, 111(s0)
                  lb           a4, -578(s0)
                  srlw         s2, s2, tp
                  csrrs        a4, 0x340, s2
                  lb           s8, 915(s0)
                  lhu          t1, -543(s0)
                  lbu          s2, 1252(s0)
                  sh           a1, -185(s0)
                  sb           s2, 1156(s0)
                  rem          s8, s2, s2
                  .4byte 0x00100073 # ebreak
                  nop
                  sltiu        a4, a4, -1017
                  sra          s8, a1, tp
                  lbu          t1, -564(s0)
                  srliw        s8, s2, 8
                  divuw        tp, t1, t1
                  srl          s2, a4, tp
                  sb           a4, 458(s0)
                  lbu          s2, 988(s0)
                  lbu          s2, -145(s0)
                  sraw         t1, a4, tp
                  slli         s2, s2, 8
                  divuw        a4, s2, tp
                  lb           t1, 1067(s0)
                  xor          a4, s2, tp
                  .4byte 0x00100073 # ebreak
                  mulw         s8, tp, s8
                  lb           a1, 1088(s0)
                  csrrwi       tp, 0x340, 19
                  slli         t1, tp, 15
                  csrrwi       s2, 0x340, 9
                  lhu          s2, 303(s0)
                  sllw         s8, a4, a1
                  sltiu        a4, a1, -978
                  sb           a1, 28(s0) #end riscv_hazard_instr_stream_8
                  addi         s9, zero, 8 #init loop 1 counter
                  csrrs        a3, 0x340, t0
                  addi         s6, zero, 6 #init loop 1 limit
sub_1_88_1_t:     mul          zero, sp, t6
                  and          s0, s1, t2
                  addi         s9, s9, -6 #update loop 1 counter
                  addi         s1, zero, 1 #init loop 0 counter
                  addi         t2, zero, 6 #init loop 0 limit
sub_1_88_0_t:     divu         t1, sp, gp
                  addi         s1, s1, 9 #update loop 0 counter
                  bltu         s1, t2, sub_1_88_0_t #branch for loop 0
                  bge          s9, s6, sub_1_88_1_t #branch for loop 1
                  ori          s7, a0, 1902
                  la           s0, region_0+1095 #start load_store_instr_stream_1
                  lhu          t6, 51(s0)
                  la           ra, region_1+908 #start load_store_instr_stream_0
                  lbu          a0, -19(ra)
                  lh           a4, 3(s0)
                  lhu          tp, 34(ra)
                  lb           sp, -63(ra)
                  sb           t0, 23(s0)
                  lbu          a1, -39(ra)
                  lbu          t1, -50(s0)
                  lhu          s8, -10(ra)
                  sb           a0, 39(ra)
                  lwu          zero, -20(ra)
                  sb           a3, 0(s0)
                  lbu          t6, -31(ra)
                  lbu          gp, -38(s0)
                  lbu          a7, 63(ra)
                  sh           t5, -41(s0) #end load_store_instr_stream_1
                  lbu          s8, 29(ra) #end load_store_instr_stream_0
                  la           tp, region_1+1506 #start load_store_instr_stream_3
                  la           s10, region_1+547 #start load_store_instr_stream_1
                  la           a3, region_1+461 #start load_store_instr_stream_4
                  sb           s6, 518(s10)
                  la           s4, region_1+1417 #start load_store_instr_stream_0
                  lw           zero, -271(s10)
                  sb           t3, 11(tp)
                  lb           a7, 1511(a3)
                  sb           a2, -25(tp)
                  lh           s2, -3(s4)
                  la           a1, region_1+455 #start load_store_instr_stream_2
                  lb           s3, 1152(s10)
                  lbu          t3, -32(a1)
                  lb           t1, -53(tp)
                  sd           a3, -1(s4)
                  sb           s10, 44(a1)
                  lh           sp, -53(a1)
                  lh           sp, 279(s10)
                  sb           s5, -63(tp)
                  lbu          a4, -2(a1)
                  lhu          s1, 5(s4)
                  lb           s1, 957(a3)
                  lb           s1, 50(a1)
                  lbu          gp, -255(a3)
                  sb           s4, -33(a1)
                  sb           a5, 57(tp)
                  lb           s9, -10(s4)
                  lhu          a2, -1(s4)
                  lb           t3, 210(a3)
                  sw           s4, 37(a1)
                  sb           t2, -55(tp)
                  sh           a4, 13(a1)
                  lbu          s6, 47(tp)
                  lbu          s11, 181(a3)
                  lb           zero, 11(tp)
                  lbu          s2, 0(s4)
                  sb           t6, -447(a3)
                  lh           t4, -20(tp)
                  sb           t3, 14(s4)
                  lb           s9, -17(a1)
                  lb           s5, 349(a3)
                  sb           sp, 8(s4)
                  lh           ra, -61(a1) #end load_store_instr_stream_2
                  sb           zero, -7(tp) #end load_store_instr_stream_3
                  lbu          s3, 1209(s10) #end load_store_instr_stream_1
                  sw           t4, -65(a3) #end load_store_instr_stream_4
                  lhu          s5, 5(s4) #end load_store_instr_stream_0
                  la           sp, region_1+1782 #start riscv_hazard_instr_stream_6
                  lbu          gp, 55(sp)
                  lbu          t4, 52(sp)
                  lb           s0, 4(sp)
                  lbu          s4, -61(sp)
                  mulw         t4, t4, t1
                  or           s0, t1, gp
                  nop
                  lbu          t1, -10(sp)
                  csrrw        t4, 0x340, t4
                  sb           s4, 52(sp)
                  ld           t1, 18(sp)
                  lb           s0, -50(sp)
                  csrrsi       tp, 0x340, 13
                  divw         tp, t4, gp
                  lb           s0, -42(sp)
                  sb           t4, -55(sp)
                  sb           s0, 3(sp)
                  nop
                  fence.i
                  sh           t1, 4(sp)
                  lb           s4, -15(sp)
                  remw         gp, t4, s0
                  sb           t1, 1(sp)
                  slliw        tp, gp, 5
                  lbu          s0, 23(sp)
                  lb           s0, -35(sp)
                  sb           s4, -26(sp)
                  sb           s4, -5(sp)
                  lb           s0, 17(sp)
                  sb           t4, 45(sp)
                  sb           s0, 25(sp)
                  lb           s4, 20(sp)
                  sub          t1, gp, t1
                  csrrsi       t1, 0x340, 6
                  csrrc        gp, 0x340, s0
                  lb           gp, 47(sp)
                  addiw        t4, gp, -474
                  fence
                  csrrwi       s4, 0x340, 14
                  csrrw        s4, 0x340, s4
                  addiw        t1, t4, 331
                  sb           gp, -5(sp)
                  remu         s4, t4, s0
                  mulhsu       s4, s0, t4
                  sb           s4, 15(sp) #end riscv_hazard_instr_stream_6
                  la           s7, region_0+420 #start riscv_hazard_instr_stream_13
                  lb           t1, 17(s7)
                  addiw        a2, a2, 1338
                  slt          t4, s6, a7
                  nop
                  auipc        t1, 511229
                  lb           s6, -1(s7)
                  lb           s6, 64(s7)
                  lb           t4, 13(s7)
                  or           s3, a2, t4
                  sraiw        a7, a7, 27
                  csrrci       s6, 0x340, 19
                  mulh         t4, t4, s3
                  and          t4, s3, a7
                  lb           s6, 29(s7)
                  sb           s6, -16(s7)
                  divu         s6, s6, t4
                  lhu          t4, 58(s7)
                  lhu          s6, -20(s7)
                  ld           s6, 52(s7)
                  lhu          a2, 0(s7)
                  sd           t4, 52(s7)
                  sh           s3, 38(s7) #end riscv_hazard_instr_stream_13
                  la           a3, region_1+45 #start riscv_load_store_hazard_instr_stream_11
                  lhu          a7, 139(a3)
                  lbu          t6, 151(a3)
                  lbu          gp, 188(a3)
                  sb           s1, 188(a3)
                  lbu          t0, 143(a3)
                  lbu          a1, 143(a3)
                  sllw         s6, s5, t5
                  lbu          t0, 143(a3)
                  sb           s1, 162(a3)
                  sb           s9, 162(a3)
                  lb           s7, 162(a3)
                  lbu          s2, 162(a3)
                  divuw        t2, a7, sp
                  lb           a1, 162(a3)
                  divu         s0, tp, s6
                  sb           tp, -3(a3)
                  sltu         a0, s8, a6
                  lbu          tp, -3(a3)
                  lhu          a1, -3(a3)
                  srl          t0, s3, s6
                  lb           t2, 8(a3) #end riscv_load_store_hazard_instr_stream_11
                  la           t0, region_1+1577 #start load_store_instr_stream_2
                  la           s7, region_1+1170 #start load_store_instr_stream_3
                  la           s11, region_1+550 #start load_store_instr_stream_1
                  lb           a1, -9(s11)
                  lhu          a2, 3(t0)
                  la           s5, region_1+866 #start load_store_instr_stream_0
                  lh           t6, -7(t0)
                  lbu          gp, 3(s11)
                  lbu          t1, -8(s11)
                  lh           tp, -224(s7)
                  lbu          s8, 2(t0)
                  lh           s8, -12(s7)
                  lbu          s9, 49(s5)
                  lbu          t1, -3(s5)
                  lh           a2, 140(s7)
                  lb           a4, -15(s5)
                  sd           s0, -42(s5)
                  sw           gp, -9(t0)
                  lbu          a3, 63(s5)
                  lb           t3, 1(s11)
                  ld           a2, -14(s11)
                  lbu          a7, -149(s7)
                  lb           a4, 13(s5)
                  sw           s1, -14(s11)
                  lh           a4, -10(s5)
                  sw           s7, -13(t0)
                  sb           s11, 11(s11) #end load_store_instr_stream_1
                  lw           t6, -62(s7) #end load_store_instr_stream_3
                  lbu          a7, 12(t0) #end load_store_instr_stream_2
                  sb           a2, -20(s5) #end load_store_instr_stream_0
                  la           sp, region_1+1649 #start riscv_load_store_rand_instr_stream_2
                  sd           s8, -9(sp)
                  slti         s4, s6, -695
                  lbu          a7, -8(sp)
                  rem          gp, s0, a5
                  andi         t4, s9, 1920
                  div          a3, t3, s3
                  or           a2, s11, zero
                  sraiw        s7, s3, 14
                  lb           t2, 0(sp)
                  lhu          s7, -11(sp)
                  sb           s11, 8(sp)
                  sb           t2, -15(sp)
                  lbu          s5, -6(sp)
                  lhu          gp, 15(sp)
                  sb           t3, -6(sp)
                  csrrs        t2, 0x340, t4
                  lb           s2, -4(sp)
                  csrrc        s3, 0x340, a6
                  sb           s5, 15(sp)
                  slti         s10, a4, -329
                  remw         t6, t2, a5
                  .4byte 0x00100073 # ebreak
                  srli         ra, zero, 2
                  lh           t6, 9(sp)
                  sb           s2, 3(sp)
                  sb           s8, -2(sp)
                  mulhu        a7, s4, s10
                  sb           a3, -10(sp)
                  lbu          s8, 8(sp) #end riscv_load_store_rand_instr_stream_2
sub_1_22:         jal          t1, 7f
0:                jal          a7, 11f
1:                jal          ra, 3f
2:                jal          t1, 5f
3:                jal          ra, 6f
4:                jal          t1, 10f
5:                jal          ra, 0b
6:                jal          s11, 9f
7:                jal          sp, 8f
8:                jal          ra, 2b
9:                jal          t1, 12f
10:               jal          t4, 1b
11:               jal          t1, 4b
12:               sllw         t1, t3, s8
sub_1_32:         jal          t1, 9f
0:                jal          t0, 5f
1:                jal          ra, 8f
2:                jal          s0, 11f
3:                jal          ra, 2b
4:                jal          ra, 10f
5:                jal          s6, 7f
6:                jal          ra, 1b
7:                jal          t1, 4b
8:                jal          ra, 3b
9:                jal          t1, 0b
10:               jal          a3, 6b
11:               nop
                  la           tp, region_1+1835 #start load_store_instr_stream_0
                  la           s2, region_0+1768 #start load_store_instr_stream_1
                  lhu          a0, 58(s2)
                  sh           gp, 50(s2)
                  lbu          a1, -501(tp)
                  sb           s11, 33(s2)
                  lbu          a2, -428(tp)
                  lbu          s8, -1399(tp)
                  lbu          s7, 62(s2)
                  lwu          ra, -1723(tp)
                  lb           s11, -109(tp)
                  lbu          s4, -39(s2)
                  lb           a1, -64(s2)
                  lbu          t1, -349(tp)
                  lhu          t2, -14(s2)
                  sb           s5, 59(s2) #end load_store_instr_stream_1
                  lb           s1, -856(tp)
                  sd           gp, -955(tp) #end load_store_instr_stream_0
                  la           sp, region_1+682 #start riscv_load_store_rand_instr_stream_12
                  addi         a1, s8, 1992
                  ori          t2, ra, 1747
                  fence.i
                  lbu          s0, 814(sp)
                  lbu          a7, 338(sp)
                  sb           a6, 737(sp)
                  lb           zero, -407(sp)
                  lh           s6, -680(sp)
                  lhu          a2, 1220(sp)
                  lh           a1, 650(sp)
                  lb           s3, -183(sp)
                  lbu          a1, 647(sp)
                  xori         a7, s5, 953
                  sb           s11, 305(sp)
                  xori         t0, t4, -888
                  lb           s8, -532(sp)
                  .4byte 0x00100073 # ebreak
                  divu         s10, t5, sp
                  sra          a0, a3, s0
                  ori          a7, sp, 1612
                  sllw         s3, a2, t2
                  lbu          ra, 1114(sp)
                  srli         s0, s11, 16
                  andi         s6, tp, -830
                  sllw         t3, a5, s10
                  sb           t3, -516(sp)
                  auipc        s3, 968979
                  sll          t4, s9, s11
                  remuw        t3, t5, s6
                  lb           s11, 1177(sp)
                  remuw        t3, s11, a1
                  sw           s10, 526(sp)
                  div          s0, a3, a4
                  sll          s2, sp, s10
                  sltiu        t2, sp, 1728
                  addi         a1, t3, -23
                  lh           a7, -290(sp)
                  lb           s7, 530(sp)
                  sll          gp, t2, a2
                  csrrci       s4, 0x340, 19
                  sb           s1, 925(sp)
                  sh           s3, -180(sp)
                  lh           s9, -354(sp)
                  divu         s8, a5, s3
                  sw           a6, -614(sp)
                  addi         s0, t4, -43
                  sllw         t6, tp, t5
                  lb           s5, 73(sp)
                  sb           s11, 1268(sp)
                  lb           gp, 178(sp)
                  sb           a7, 993(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_1+133 #start riscv_load_store_hazard_instr_stream_15
                  lb           s1, 8(sp)
                  lwu          tp, 3(sp)
                  lhu          a1, 55(sp)
                  lb           t4, 58(sp)
                  lb           gp, 58(sp)
                  sb           s9, -26(sp)
                  sh           t0, 57(sp)
                  andi         s8, s7, -1369
                  addiw        s2, gp, 227
                  sb           s1, -2(sp)
                  sh           s7, -33(sp)
                  lbu          a1, 60(sp)
                  lbu          a2, -32(sp)
                  addi         s6, t3, -1533
                  remuw        zero, a4, s10
                  lh           s2, -57(sp)
                  lbu          s10, -24(sp)
                  lb           a2, 10(sp)
                  lb           ra, 30(sp)
                  lhu          a3, -57(sp)
                  sltiu        t6, gp, 246
                  sh           t0, -57(sp)
                  csrrwi       s1, 0x340, 7
                  sltu         s2, t1, a1
                  lb           s9, -46(sp)
                  lbu          a3, -46(sp) #end riscv_load_store_hazard_instr_stream_15
                  la           t3, region_0+69 #start load_store_instr_stream_1
                  la           t1, region_1+745 #start load_store_instr_stream_0
                  lb           a0, 988(t1)
                  sh           a0, 25(t3)
                  sb           gp, 5(t3)
                  lbu          a4, 20(t3)
                  lb           gp, 444(t1)
                  lh           s2, 681(t1)
                  sb           s4, -42(t3)
                  lb           s8, 290(t1)
                  sb           s11, 1018(t1)
                  lbu          s3, -36(t3)
                  lbu          s4, 56(t3)
                  lhu          s2, 631(t1)
                  lhu          s9, 827(t1)
                  sb           s9, -370(t1)
                  sb           ra, -21(t3)
                  lbu          a1, 630(t1)
                  sh           s9, -25(t3) #end load_store_instr_stream_1
                  ld           s3, 1087(t1) #end load_store_instr_stream_0
                  addi         s4, zero, 5 #init loop 0 counter
                  mulh         s2, s5, s3
                  ori          s7, s4, 1827
                  addi         a1, zero, 11 #init loop 0 limit
                  auipc        ra, 650499
                  addi         s2, t5, -1435
sub_1_82_0_t:     mulhsu       a7, s10, t5
                  lui          s1, 586988
                  sltu         zero, t4, s8
                  csrrwi       t1, 0x340, 7
                  srai         s10, gp, 12
                  addi         s4, s4, 6 #update loop 0 counter
                  csrrs        a0, 0x340, gp
                  bltu         s4, a1, sub_1_82_0_t #branch for loop 0
                  slli         s5, t3, 37
sub_1_25:         jal          t1, 3f
0:                jal          ra, 14f
1:                jal          s8, 6f
2:                jal          ra, 11f
3:                jal          ra, 4f
4:                jal          sp, 5f
5:                jal          ra, 8f
6:                jal          t6, 10f
7:                jal          ra, 0b
8:                jal          ra, 9f
9:                jal          ra, 12f
10:               jal          ra, 2b
11:               jal          a7, 7b
12:               jal          tp, 13f
13:               jal          t1, 1b
14:               csrrc        s11, 0x340, s8
                  la           s4, region_1+1081 #start riscv_hazard_instr_stream_0
                  sb           gp, -35(s4)
                  sllw         gp, s7, s0
                  sb           s1, 34(s4)
                  slt          s1, a7, a7
                  addw         s6, s6, a7
                  divw         s1, s0, gp
                  sb           s6, -27(s4)
                  auipc        s1, 160417
                  auipc        s1, 45706
                  sltiu        s6, s7, -1389
                  div          s7, s1, s7
                  sraiw        gp, gp, 13
                  lb           s7, 32(s4)
                  lb           s7, 35(s4)
                  lb           s0, 15(s4)
                  mulhu        s0, s1, s6
                  lui          a7, 542653
                  xori         gp, s1, 1018
                  ori          a7, gp, 1119
                  sb           a7, -11(s4)
                  lbu          s6, 48(s4)
                  sb           gp, -56(s4)
                  or           a7, s7, s1
                  lb           s6, 48(s4)
                  lbu          a7, 23(s4)
                  remuw        s0, a7, a7
                  sb           s7, -10(s4)
                  srai         s7, a7, 38
                  sb           s0, -56(s4)
                  sb           s0, 53(s4) #end riscv_hazard_instr_stream_0
sub_1_26:         jal          t1, 10f
0:                jal          t1, 21f
1:                jal          t3, 16f
2:                jal          ra, 20f
3:                jal          ra, 15f
4:                jal          t1, 7f
5:                jal          ra, 14f
6:                jal          t1, 19f
7:                jal          ra, 9f
8:                jal          a2, 6b
9:                jal          ra, 8b
10:               jal          t1, 0b
11:               jal          ra, 5b
12:               jal          ra, 18f
13:               jal          ra, 11b
14:               jal          ra, 24f
15:               jal          ra, 4b
16:               jal          ra, 3b
17:               jal          ra, 23f
18:               jal          ra, 1b
19:               jal          ra, 22f
20:               jal          ra, 17b
21:               jal          t1, 2b
22:               jal          t1, 13b
23:               jal          t1, 12b
24:               slli         s11, tp, 25
sub_1_31:         jal          t1, 12f
0:                jal          ra, 26f
1:                jal          ra, 4f
2:                jal          ra, 16f
3:                jal          ra, 2b
4:                jal          sp, 0b
5:                jal          ra, 1b
6:                jal          ra, 21f
7:                jal          t0, 5b
8:                jal          a2, 14f
9:                jal          t1, 13f
10:               jal          ra, 19f
11:               jal          a0, 6b
12:               jal          ra, 24f
13:               jal          s6, 20f
14:               jal          ra, 18f
15:               jal          t1, 3b
16:               jal          ra, 11b
17:               jal          s1, 15b
18:               jal          ra, 9b
19:               jal          ra, 8b
20:               jal          t1, 25f
21:               jal          ra, 7b
22:               jal          s6, 17b
23:               jal          s3, 22b
24:               jal          t1, 10b
25:               jal          sp, 23b
26:               sltu         tp, s1, a7
sub_1_29:         jal          t1, 12f
0:                jal          s11, 13f
1:                jal          t1, 7f
2:                jal          s9, 1b
3:                jal          sp, 11f
4:                jal          ra, 2b
5:                jal          t2, 6f
6:                jal          s8, 9f
7:                jal          tp, 3b
8:                jal          t0, 10f
9:                jal          ra, 8b
10:               jal          s9, 0b
11:               jal          ra, 5b
12:               jal          s10, 16f
13:               jal          a3, 14f
14:               jal          ra, 15f
15:               jal          a3, 17f
16:               jal          ra, 4b
17:               lui          s11, 716174
                  la           s2, region_0+293 #start riscv_load_store_hazard_instr_stream_9
                  lb           zero, -56(s2)
                  csrrsi       s3, 0x340, 0
                  lb           a3, -56(s2)
                  lb           a1, -56(s2)
                  addw         s5, s7, t1
                  nop
                  lbu          s6, -56(s2)
                  sra          ra, s10, s10
                  mulw         a7, t6, a0
                  sw           a4, 251(s2)
                  lh           t1, 251(s2)
                  lw           a1, 251(s2)
                  sb           t5, 214(s2)
                  lui          a0, 4796
                  lb           s6, 214(s2)
                  lbu          t6, 214(s2)
                  sb           tp, 214(s2) #end riscv_load_store_hazard_instr_stream_9
                  la           s9, region_1+1056 #start riscv_hazard_instr_stream_3
                  lb           s11, -11(s9)
                  xori         a1, a2, -855
                  sd           s10, 16(s9)
                  lh           s2, -6(s9)
                  lbu          s10, 4(s9)
                  sh           a1, -12(s9)
                  ori          t4, a1, -1036
                  slti         s10, t4, -504
                  ori          a2, s10, 715
                  lb           s10, -13(s9)
                  lbu          s10, 13(s9)
                  sh           s10, 6(s9)
                  mulw         s11, s11, s11
                  csrrc        s2, 0x340, t4
                  lb           a1, 11(s9)
                  fence.i
                  sb           s2, -12(s9)
                  sd           s2, 0(s9)
                  lw           a1, 12(s9)
                  sw           a2, 0(s9)
                  sb           s11, 1(s9)
                  remw         a2, s11, s10
                  csrrci       a2, 0x340, 10
                  lb           t4, 7(s9)
                  .4byte 0x00100073 # ebreak
                  slli         a2, s11, 34
                  lb           a2, 13(s9)
                  addi         s11, s11, -857
                  sb           a2, -5(s9)
                  sb           s11, 8(s9)
                  lbu          s11, 16(s9)
                  lhu          s10, 0(s9)
                  lh           a2, -14(s9)
                  lbu          s10, -7(s9)
                  srl          s2, t4, t4
                  auipc        s11, 586553
                  sb           a1, 11(s9)
                  sltiu        s11, s2, 1521
                  lbu          s11, 5(s9)
                  .4byte 0x00100073 # ebreak
                  lbu          s2, 11(s9)
                  lb           s2, -7(s9)
                  sll          s2, t4, a1
                  sh           s2, -8(s9)
                  sb           t4, -15(s9)
                  subw         t4, s2, s10
                  ori          a1, s2, 1187
                  sb           s2, 13(s9)
                  lb           a1, -6(s9) #end riscv_hazard_instr_stream_3
                  la           s9, region_0+1485 #start load_store_instr_stream_1
                  la           a4, region_1+581 #start load_store_instr_stream_0
                  sb           tp, -83(s9)
                  sb           s6, 105(s9)
                  lhu          t1, 7(a4)
                  sh           t2, 11(a4)
                  sb           t4, -10(a4)
                  lh           t3, -29(s9)
                  lhu          t3, 7(a4)
                  sw           a2, 15(a4)
                  lb           s4, 35(s9)
                  lbu          a2, 14(a4)
                  lhu          s11, -7(a4)
                  lbu          a1, 14(a4)
                  sb           zero, 217(s9)
                  lb           t3, 70(s9) #end load_store_instr_stream_1
                  lb           t6, 9(a4) #end load_store_instr_stream_0
                  la           a0, region_1+563 #start load_store_instr_stream_1
                  la           s9, region_1+1144 #start load_store_instr_stream_0
                  la           s7, region_1+1228 #start load_store_instr_stream_2
                  lhu          s3, 10(s7)
                  lhu          s2, -1(a0)
                  sh           t4, 22(s7)
                  sb           s10, -534(s9)
                  lbu          gp, -60(a0)
                  lb           a2, 53(a0)
                  lbu          a7, -13(s7)
                  sw           s8, 13(a0)
                  sw           a1, -36(s7)
                  lwu          t2, -464(s9)
                  lb           a4, -16(a0)
                  lbu          sp, -61(s7)
                  sb           a3, 50(a0)
                  lw           s2, 20(s7)
                  sh           a4, -566(s9)
                  lhu          s5, -46(s7)
                  sb           t2, 0(a0)
                  lb           t6, -338(s9)
                  sb           s9, -11(s7) #end load_store_instr_stream_2
                  lbu          t3, 547(s9)
                  sh           s3, 11(a0)
                  lb           s10, -13(a0)
                  sb           t3, 8(a0) #end load_store_instr_stream_1
                  sb           tp, 641(s9) #end load_store_instr_stream_0
                  la           t0, region_0+647 #start riscv_hazard_instr_stream_16
                  csrrsi       s5, 0x340, 2
                  sb           a1, 176(t0)
                  csrrs        tp, 0x340, s8
                  mulh         a1, tp, a0
                  sb           s8, -2(t0)
                  remuw        zero, s8, zero
                  lbu          s5, 6(t0)
                  lbu          a0, -240(t0)
                  srai         a1, zero, 29
                  srl          s5, a0, zero
                  csrrci       s8, 0x340, 0
                  sb           tp, -91(t0)
                  sub          a1, zero, s8
                  divu         s5, a0, s8
                  lhu          tp, -91(t0)
                  remw         a0, a0, a1
                  lui          tp, 412109
                  remuw        a0, zero, s8
                  lb           zero, -178(t0)
                  remu         zero, s5, a0
                  srliw        tp, a0, 0
                  lbu          tp, 226(t0)
                  ori          tp, tp, -1977
                  csrrc        tp, 0x340, a1
                  lb           s5, 23(t0)
                  sll          s8, tp, s5
                  sb           a1, 53(t0) #end riscv_hazard_instr_stream_16
                  addi         s7, zero, 9 #init loop 1 counter
                  addi         a0, zero, 8 #init loop 1 limit
sub_1_84_1_t:     mulhsu       s1, s4, s3
                  addi         s7, s7, -7 #update loop 1 counter
                  rem          a4, t2, s9
                  addi         a3, zero, 3 #init loop 0 counter
                  addi         s6, zero, 10 #init loop 0 limit
sub_1_84_0_t:     mulw         s3, t2, sp
                  addi         a3, a3, 1 #update loop 0 counter
                  .4byte 0x00100073 # ebreak
                  bltu         a3, s6, sub_1_84_0_t #branch for loop 0
                  bgeu         s7, a0, sub_1_84_1_t #branch for loop 1
                  slli         a2, t3, 38
                  la           sp, region_0+1133 #start riscv_load_store_rand_instr_stream_18
                  lb           t3, 100(sp)
                  addw         s10, a3, s5
                  csrrwi       a2, 0x340, 28
                  divu         ra, t1, t2
                  ld           s3, 59(sp)
                  slti         s9, ra, -1528
                  lb           s0, 242(sp)
                  sw           a7, -45(sp)
                  slliw        s0, ra, 26
                  auipc        s5, 174718
                  lbu          t2, -8(sp)
                  ori          s2, s9, -1084
                  subw         s5, t1, t4
                  mulhu        a7, s4, t0
                  lw           s7, -109(sp)
                  lw           s8, -153(sp)
                  srai         a3, tp, 25
                  lw           a2, -249(sp)
                  lb           t1, 94(sp)
                  sb           t4, 85(sp)
                  lb           s7, 31(sp)
                  lbu          s2, 60(sp)
                  lb           s5, 212(sp)
                  sb           t4, -136(sp)
                  lbu          zero, -234(sp)
                  remw         a2, t0, t3
                  lb           s0, 142(sp)
                  mulhsu       s0, s1, t5
                  slti         t2, gp, -469
                  auipc        a4, 735282
                  mulh         s0, gp, s3
                  sb           t1, -115(sp)
                  lbu          s3, 84(sp)
                  lw           t4, -217(sp)
                  sb           s10, 176(sp)
                  divu         s2, a6, tp
                  lbu          s8, 252(sp)
                  slt          a4, s9, t3
                  sb           s3, 157(sp)
                  and          t1, a0, ra
                  srai         t0, a4, 52
                  sb           t6, -200(sp)
                  andi         s2, s1, -233
                  srl          a0, sp, tp
                  lbu          t4, 234(sp)
                  sb           a4, 60(sp)
                  lbu          s4, -81(sp) #end riscv_load_store_rand_instr_stream_18
                  la           t3, region_1+85 #start riscv_load_store_hazard_instr_stream_14
                  remw         t6, ra, s6
                  lb           s2, 9(t3)
                  addi         s4, s5, -255
                  sh           t0, 9(t3)
                  mulh         sp, s1, s3
                  sh           a5, 1(t3)
                  lhu          s2, 1(t3)
                  lbu          s6, 5(t3)
                  lb           s0, 10(t3)
                  slliw        gp, t4, 15
                  lb           s11, 10(t3)
                  lb           a4, -12(t3)
                  sb           a5, 8(t3)
                  lbu          s8, -4(t3)
                  sll          a3, s10, s6
                  lbu          a7, -14(t3)
                  lb           s7, -14(t3)
                  lb           tp, -14(t3)
                  lhu          s3, -15(t3)
                  lb           s4, -7(t3)
                  sb           ra, -12(t3)
                  sb           s8, -12(t3)
                  lbu          s4, -10(t3)
                  lw           zero, -1(t3) #end riscv_load_store_hazard_instr_stream_14
                  la           sp, region_0+1556 #start riscv_load_store_hazard_instr_stream_10
                  srliw        ra, t3, 13
                  lhu          s1, -26(sp)
                  lb           t2, 1(sp)
                  lb           s1, 1(sp)
                  sb           gp, 1(sp)
                  xor          a2, sp, a1
                  sb           s2, 1(sp)
                  sb           gp, -47(sp)
                  lb           t3, -47(sp)
                  lbu          a3, -47(sp)
                  lb           s2, -47(sp)
                  sb           a5, -47(sp)
                  divuw        s2, a4, t4
                  rem          s11, t2, a4
                  lbu          a4, -47(sp)
                  div          s5, s8, t4
                  lb           a3, -47(sp)
                  lbu          a2, 50(sp)
                  lw           a1, 64(sp)
                  lh           s2, 64(sp)
                  sb           a0, 17(sp)
                  lbu          s10, -35(sp)
                  srai         s0, tp, 47
                  lb           tp, -35(sp)
                  lb           a7, -42(sp)
                  lb           zero, -46(sp) #end riscv_load_store_hazard_instr_stream_10
                  la           sp, region_1+1647 #start riscv_load_store_rand_instr_stream_1
                  addi         s5, s10, -1678
                  divu         s9, a3, sp
                  csrrwi       s0, 0x340, 9
                  sb           s4, 63(sp)
                  mul          s8, sp, s3
                  lh           t1, -31(sp)
                  rem          s9, s3, s3
                  andi         a0, a0, -320
                  sb           t0, -14(sp)
                  xor          t6, a1, t2
                  sb           s4, -36(sp)
                  sraiw        a2, s10, 17
                  csrrci       s3, 0x340, 0
                  lb           t1, -22(sp)
                  sb           a2, 4(sp)
                  lbu          tp, -20(sp)
                  sltu         t1, s7, t1
                  srai         s9, zero, 2
                  nop
                  slli         t6, ra, 50
                  lbu          s8, -18(sp)
                  andi         t6, t0, 670
                  remu         s5, s4, s5
                  slt          t2, t2, s9
                  srai         ra, sp, 3
                  sub          s9, t3, s6
                  lb           s2, 25(sp)
                  lbu          s7, -6(sp)
                  subw         s6, s3, t3
                  lb           t3, -20(sp)
                  addiw        s0, s9, -1815
                  sb           a0, 8(sp)
                  lh           s2, 29(sp)
                  sllw         s1, a1, s7
                  lw           s3, 37(sp)
                  sraw         a1, a2, s10
                  lb           s3, -39(sp)
                  csrrci       a1, 0x340, 22
                  csrrc        s7, 0x340, s0
                  srlw         s0, a4, t0
                  sb           t3, -29(sp)
                  sd           s9, -7(sp) #end riscv_load_store_rand_instr_stream_1
                  la           t6, region_0+751 #start riscv_load_store_hazard_instr_stream_0
                  lbu          a3, 754(t6)
                  lbu          s1, 754(t6)
                  lbu          s0, -290(t6)
                  lh           a7, 135(t6)
                  sw           s0, 1229(t6)
                  andi         s9, a6, -1272
                  lb           a3, -88(t6)
                  lw           gp, 373(t6)
                  slti         s4, t2, -640
                  lbu          t2, 375(t6)
                  lh           s7, 375(t6)
                  rem          s8, s5, a6
                  auipc        a0, 982675
                  addiw        t4, s11, -254
                  lb           sp, 498(t6)
                  sh           s8, 895(t6)
                  sltu         s9, t2, t3
                  sb           s9, 110(t6)
                  lb           s11, -67(t6) #end riscv_load_store_hazard_instr_stream_0
                  la           a2, region_1+814 #start load_store_instr_stream_1
                  lb           t4, -193(a2)
                  sb           s5, 927(a2)
                  lb           sp, 102(a2)
                  sh           s7, -70(a2)
                  la           s8, region_0+186 #start load_store_instr_stream_0
                  lb           s0, -787(a2)
                  lbu          s0, 13(s8)
                  lh           s5, 0(s8)
                  lb           tp, -659(a2)
                  lb           s1, 521(a2)
                  sb           gp, -653(a2)
                  sh           s3, 110(a2)
                  lb           s4, -15(s8)
                  lbu          t1, -12(s8)
                  lbu          t0, -474(a2) #end load_store_instr_stream_1
                  lbu          s6, 7(s8) #end load_store_instr_stream_0
sub_1_33:         jal          t1, 12f
0:                jal          ra, 2f
1:                jal          ra, 16f
2:                jal          t1, 7f
3:                jal          ra, 15f
4:                jal          ra, 17f
5:                jal          t1, 13f
6:                jal          t1, 5b
7:                jal          ra, 20f
8:                jal          ra, 0b
9:                jal          t4, 8b
10:               jal          s2, 9b
11:               jal          a1, 10b
12:               jal          t1, 19f
13:               jal          ra, 1b
14:               jal          ra, 18f
15:               jal          ra, 14b
16:               jal          t1, 4b
17:               jal          t1, 11b
18:               jal          t0, 6b
19:               jal          a0, 3b
20:               jal          s2, 21f
21:               jal          t1, 22f
22:               mulhsu       s6, s4, a6
                  la           s6, region_1+1581 #start riscv_hazard_instr_stream_15
                  sb           t2, -98(s6)
                  lb           a3, -42(s6)
                  nop
                  lbu          ra, 213(s6)
                  fence
                  sllw         a1, ra, s9
                  sll          s9, tp, s9
                  csrrc        t2, 0x340, s9
                  srlw         s9, tp, s9
                  slliw        a1, a3, 20
                  add          t2, tp, ra
                  srli         s9, s9, 58
                  sh           tp, 225(s6)
                  xor          tp, a1, s9
                  lbu          s9, -171(s6)
                  sraiw        s9, a3, 3
                  remw         tp, t2, a3
                  sb           ra, -88(s6)
                  lhu          t2, 5(s6)
                  lbu          s9, -121(s6)
                  lb           a1, -218(s6)
                  lb           a3, 190(s6)
                  slli         a3, tp, 35
                  sb           a1, -24(s6)
                  divu         a1, a1, a1
                  sltiu        a1, s9, -1492
                  subw         t2, tp, a3
                  sw           a3, -113(s6)
                  lb           a3, -176(s6)
                  lb           ra, -135(s6)
                  lbu          a3, -134(s6)
                  sh           t2, 199(s6) #end riscv_hazard_instr_stream_15
                  la           s2, region_1+379 #start load_store_instr_stream_2
                  sh           s3, 103(s2)
                  sh           gp, 1149(s2)
                  la           a7, region_1+1218 #start load_store_instr_stream_0
                  lb           s8, -239(a7)
                  lbu          a4, 1227(s2)
                  la           s10, region_1+1971 #start load_store_instr_stream_1
                  lb           t6, 769(s2)
                  sb           a0, 27(s2)
                  lb           s3, -121(a7)
                  lbu          s3, -238(s10)
                  lb           a0, 224(a7)
                  sd           t1, -227(s10)
                  lb           s1, 944(s2)
                  lb           s4, -92(s10)
                  lbu          s9, 1302(s2)
                  lbu          t2, 176(a7)
                  lbu          s1, -8(s10)
                  lbu          t3, 41(a7)
                  lb           s0, 1592(s2)
                  lb           s5, -18(s10)
                  sh           a7, 303(s2)
                  lbu          t0, -220(s10)
                  lb           gp, -142(s10) #end load_store_instr_stream_1
                  sb           a2, 77(a7)
                  lh           t4, 1407(s2) #end load_store_instr_stream_2
                  lw           a1, 98(a7) #end load_store_instr_stream_0
                  la           a7, region_0+1258 #start riscv_load_store_hazard_instr_stream_17
                  sh           s8, 28(a7)
                  lh           s10, 28(a7)
                  lhu          t0, 28(a7)
                  sb           s9, 28(a7)
                  lhu          s0, 28(a7)
                  csrrwi       a0, 0x340, 3
                  lh           s7, 28(a7)
                  or           a0, a5, a2
                  lh           a4, 28(a7)
                  sb           a5, 28(a7)
                  and          s4, s7, t2
                  sb           s0, -38(a7)
                  lui          s0, 29066
                  lbu          s2, -38(a7)
                  lbu          t3, -38(a7)
                  csrrsi       t1, 0x340, 0
                  lw           t6, -38(a7)
                  lbu          t0, -38(a7)
                  sw           s8, -38(a7)
                  lbu          s6, -38(a7)
                  lh           a2, -38(a7)
                  fence.i
                  lw           t2, -38(a7)
                  slt          s10, a0, s6
                  sh           a0, -38(a7)
                  lh           s4, -38(a7) #end riscv_load_store_hazard_instr_stream_17
                  la           gp, region_1+1897 #start riscv_hazard_instr_stream_17
                  sll          tp, ra, s10
                  lbu          s7, -5(gp)
                  lb           s10, 5(gp)
                  lbu          t6, -6(gp)
                  lbu          s10, -15(gp)
                  lhu          ra, -15(gp)
                  divw         ra, t6, t6
                  sh           tp, -15(gp)
                  sb           tp, 5(gp)
                  sw           a4, 15(gp)
                  sb           t6, -14(gp)
                  subw         s10, t6, s10
                  sra          s7, tp, t6
                  sb           a4, 14(gp)
                  lbu          tp, 1(gp)
                  sb           tp, -14(gp)
                  lbu          ra, -16(gp)
                  lh           s10, 3(gp)
                  slt          s7, tp, s10
                  mulhsu       ra, tp, t6
                  lw           s10, 11(gp)
                  lbu          s10, -4(gp)
                  sb           ra, 6(gp)
                  addw         s10, t6, s10
                  auipc        t6, 488218
                  lb           tp, 2(gp)
                  lbu          tp, -10(gp)
                  csrrs        s10, 0x340, t6
                  lhu          ra, -7(gp)
                  lbu          tp, 14(gp)
                  mulhu        s7, s10, ra
                  sb           s10, -2(gp)
                  lb           t6, 12(gp)
                  lbu          a4, -14(gp)
                  lb           s10, 8(gp)
                  srlw         tp, a4, s7
                  lbu          s10, 14(gp)
                  lhu          s7, -7(gp)
                  sb           s10, -5(gp)
                  sb           s7, -1(gp) #end riscv_hazard_instr_stream_17
                  la           s6, region_1+1602 #start load_store_instr_stream_1
                  la           s8, region_0+1997 #start load_store_instr_stream_0
                  lh           s7, -620(s6)
                  sb           gp, -27(s6)
                  lh           t6, -5(s8)
                  sb           t5, -1081(s6)
                  sb           tp, -2(s8)
                  sb           t0, -95(s6)
                  lb           s5, 365(s6)
                  sb           a3, -4(s8)
                  sb           s3, 156(s6)
                  lb           a0, -1141(s6)
                  lbu          s7, -14(s8)
                  lbu          a3, -977(s6)
                  lbu          ra, 69(s6) #end load_store_instr_stream_1
                  lb           a7, 2(s8) #end load_store_instr_stream_0
                  la           sp, region_1+1901 #start riscv_load_store_hazard_instr_stream_4
                  lbu          tp, -11(sp)
                  sh           a4, -11(sp)
                  lb           t6, 8(sp)
                  lb           a1, 8(sp)
                  lbu          a1, 8(sp)
                  csrrci       s0, 0x340, 0
                  lb           s0, 8(sp)
                  lb           s1, 8(sp)
                  lbu          a3, 8(sp)
                  lh           s4, -7(sp)
                  lh           a4, -7(sp)
                  lb           s2, 10(sp)
                  lbu          s4, 10(sp)
                  lb           s2, 10(sp)
                  lb           t1, 10(sp)
                  sb           s5, 11(sp)
                  sb           t0, -16(sp)
                  lbu          t3, -3(sp)
                  lb           a2, -3(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_1+1137 #start riscv_load_store_hazard_instr_stream_16
                  sb           zero, -44(sp)
                  lb           s3, -44(sp)
                  remu         s6, s3, s8
                  sltiu        tp, s3, -1597
                  lbu          t1, 50(sp)
                  sb           t4, -34(sp)
                  sh           s7, -53(sp)
                  sub          t1, s9, a4
                  sra          zero, a3, gp
                  sb           s0, -42(sp)
                  lbu          s4, -42(sp)
                  sh           s3, -15(sp)
                  sh           s10, 55(sp)
                  sh           s1, 29(sp)
                  sb           s9, 29(sp)
                  csrrsi       a7, 0x340, 8
                  sb           t2, -46(sp)
                  sb           s4, -46(sp)
                  lbu          a0, 58(sp)
                  lb           s1, 58(sp) #end riscv_load_store_hazard_instr_stream_16
                  la           s4, region_1+1720 #start load_store_instr_stream_1
                  lh           a0, -246(s4)
                  la           a1, region_0+1459 #start load_store_instr_stream_0
                  sb           s2, -1322(a1)
                  lb           t2, -420(a1)
                  lb           s6, -662(s4)
                  lbu          t3, -61(s4)
                  lbu          s1, 318(a1)
                  lhu          a7, 29(a1)
                  lb           t4, 392(a1)
                  lhu          s3, -281(a1)
                  ld           s3, -352(s4)
                  lhu          ra, -828(s4)
                  lhu          t2, -707(a1)
                  lb           a7, -149(s4)
                  lbu          tp, -925(s4) #end load_store_instr_stream_1
                  lb           t3, -10(a1)
                  sb           s1, 247(a1) #end load_store_instr_stream_0
                  la           s9, region_1+1431 #start riscv_load_store_rand_instr_stream_16
                  lb           s11, -220(s9)
                  slt          s10, a4, s5
                  lhu          t6, -181(s9)
                  sb           t3, -86(s9)
                  lbu          s0, 89(s9)
                  slti         s10, s10, -713
                  sraw         a7, s8, s11
                  slti         zero, s0, -1590
                  andi         a7, s4, 588
                  lbu          s0, -190(s9)
                  lh           gp, -157(s9)
                  lb           s7, -26(s9)
                  sb           t2, 70(s9)
                  addi         sp, a4, -833
                  csrrci       t6, 0x340, 10
                  lb           s7, 138(s9)
                  lbu          zero, 211(s9)
                  lhu          s4, 165(s9)
                  lb           t6, 76(s9)
                  lb           s5, 51(s9)
                  sb           s9, -124(s9)
                  sra          t0, a6, s2
                  slli         t3, tp, 61
                  sh           s1, -139(s9)
                  fence.i
                  sra          s5, s7, a1
                  srli         a2, zero, 28
                  fence
                  mulhu        s7, gp, t0
                  lb           a2, -17(s9)
                  lb           s1, -252(s9)
                  sh           ra, -191(s9)
                  sb           s8, -78(s9)
                  csrrwi       zero, 0x340, 13
                  lh           a1, -93(s9)
                  ld           s4, 65(s9)
                  remu         sp, t4, t2
                  lb           s1, 134(s9)
                  sb           s5, 19(s9)
                  lb           s8, -251(s9)
                  csrrc        t4, 0x340, t1
                  sraiw        s3, t0, 8
                  lbu          s0, -234(s9)
                  lh           a1, -23(s9) #end riscv_load_store_rand_instr_stream_16
                  la           gp, region_0+1383 #start load_store_instr_stream_2
                  la           s3, region_0+918 #start load_store_instr_stream_3
                  la           ra, region_0+1770 #start load_store_instr_stream_1
                  lbu          s5, -3(ra)
                  la           s0, region_0+782 #start load_store_instr_stream_0
                  lb           a1, -169(s3)
                  lhu          t4, 8(ra)
                  lb           s4, 174(gp)
                  sb           t1, 10(ra)
                  sw           tp, -162(s3)
                  lh           s9, -300(s0)
                  lbu          s1, 235(gp)
                  lbu          s7, 270(s0)
                  lbu          zero, 162(gp)
                  lb           t4, -160(gp)
                  lh           s1, -630(s0)
                  lb           a0, -169(s0)
                  lb           s6, -8(gp)
                  sb           s6, -1(ra)
                  lb           s10, -9(ra) #end load_store_instr_stream_1
                  lbu          sp, -105(s3)
                  sb           t4, 767(s0)
                  lbu          s7, 194(gp)
                  lhu          t4, 86(s3)
                  lbu          t6, 948(s0)
                  lh           sp, 206(s3)
                  sb           a7, 208(gp)
                  lb           s7, 1189(s0)
                  lbu          t0, 423(s0)
                  lb           a3, -154(gp)
                  sh           s11, 124(s3)
                  lhu          a7, 207(gp)
                  lh           s10, 122(s0)
                  sb           a4, -240(gp) #end load_store_instr_stream_2
                  sw           s10, 146(s3) #end load_store_instr_stream_3
                  lb           s10, 137(s0) #end load_store_instr_stream_0
                  addi         t2, zero, -4 #init loop 0 counter
                  and          a2, a1, a0
                  nop
                  addi         t1, zero, -20 #init loop 0 limit
sub_1_80_0_t:     mulw         a0, a3, s3
                  mulhu        tp, a4, s5
                  addi         t2, t2, -2 #update loop 0 counter
                  srai         t6, s6, 4
                  nop
                  bne          t2, t1, sub_1_80_0_t #branch for loop 0
                  sltiu        t3, s8, -1737
                  la           s2, region_1+1749 #start load_store_instr_stream_3
                  la           s7, region_1+736 #start load_store_instr_stream_0
                  la           t2, region_1+115 #start load_store_instr_stream_2
                  ld           s6, -5(s2)
                  sb           s10, 102(t2)
                  la           s10, region_1+316 #start load_store_instr_stream_1
                  lh           a4, 14(s10)
                  lh           ra, -4(s10)
                  la           t0, region_1+1783 #start load_store_instr_stream_4
                  lb           t4, 1(s7)
                  sb           t4, 12(t0)
                  sb           ra, 4(s2)
                  sb           a3, 9(s7)
                  sb           t0, 35(t2)
                  lbu          t3, -12(s2)
                  lb           t3, 8(s2)
                  lhu          a0, 8(s10)
                  lb           sp, -7(t0)
                  lh           t3, -1(t0)
                  lh           sp, -5(t0)
                  sb           s10, 55(t2)
                  lb           a4, 212(t2)
                  sh           s1, 3(t0)
                  lb           s8, 76(t2)
                  sh           a5, -113(t2)
                  lbu          a3, -11(s7)
                  sb           a5, -14(t0) #end load_store_instr_stream_4
                  lwu          t3, 0(s7)
                  lbu          s1, -72(t2)
                  sw           a2, 109(t2)
                  lbu          s11, 0(s2)
                  lbu          a4, 2(s10)
                  sb           s6, -6(s2) #end load_store_instr_stream_3
                  ld           tp, 4(s10) #end load_store_instr_stream_1
                  sb           s4, 143(t2)
                  lhu          s8, 39(t2) #end load_store_instr_stream_2
                  sd           s4, 0(s7) #end load_store_instr_stream_0
                  la           s10, region_1+1098 #start riscv_load_store_rand_instr_stream_17
                  lb           a1, 13(s10)
                  remw         s5, a0, t2
                  lb           s1, 5(s10)
                  subw         sp, a7, s11
                  sh           s5, 6(s10)
                  and          s6, sp, t6
                  sb           a2, -11(s10)
                  sub          gp, a6, s5
                  sb           a5, -3(s10)
                  sltiu        t0, a5, -749
                  csrrw        gp, 0x340, ra
                  srai         a2, s2, 56
                  lb           a1, -12(s10)
                  sb           s7, -14(s10)
                  lw           s0, -14(s10)
                  srlw         s2, t1, t2
                  lb           t0, -10(s10)
                  slli         a7, s5, 44
                  mulhu        t0, s11, s1
                  sb           a4, -8(s10)
                  srai         s4, s7, 10
                  sltiu        a2, t6, -259
                  sb           tp, 5(s10)
                  remw         s11, zero, s8
                  sltu         s8, tp, s11
                  fence
                  lb           tp, -12(s10)
                  sb           a2, -2(s10)
                  sb           s3, 11(s10)
                  sb           tp, 2(s10)
                  mulhsu       a7, s3, a7
                  remu         s7, a6, t3
                  lbu          t0, -7(s10)
                  lb           a1, 12(s10)
                  lb           ra, -6(s10) #end riscv_load_store_rand_instr_stream_17
                  la           s4, region_0+958 #start riscv_hazard_instr_stream_9
                  addw         s7, s0, s0
                  slli         s7, s7, 24
                  sraw         t0, sp, sp
                  sb           t3, -155(s4)
                  lbu          s7, -197(s4)
                  lbu          s0, -215(s4)
                  sb           s7, 6(s4)
                  lb           t6, 188(s4)
                  lbu          t6, -167(s4)
                  remu         t3, t3, t6
                  srl          t3, s7, s7
                  lbu          s7, -171(s4)
                  sb           t0, 47(s4)
                  lb           t0, -20(s4)
                  and          s0, s0, t3
                  srli         s0, s7, 21
                  slti         s7, t0, 1337
                  lb           t0, 221(s4)
                  srlw         t0, t3, s7
                  lbu          sp, 153(s4)
                  lb           t0, 241(s4)
                  sltu         s7, s7, t3
                  addi         t3, sp, 1674
                  sltu         sp, t6, s7
                  fence
                  add          s0, s7, sp
                  addw         t6, t6, s7
                  lhu          sp, 148(s4)
                  sh           s0, 192(s4)
                  sb           sp, -246(s4)
                  sb           t6, -195(s4)
                  sub          sp, t3, s7
                  xori         t0, s0, 419
                  subw         s0, t0, t3
                  sb           t0, -222(s4)
                  slt          s7, t3, t6
                  lbu          t6, 161(s4)
                  lbu          t0, 246(s4)
                  sw           s7, -90(s4)
                  lbu          t6, -119(s4)
                  sb           t0, 5(s4)
                  sb           sp, -43(s4)
                  sub          t0, t6, s0
                  sb           t3, -99(s4)
                  lbu          s7, -56(s4)
                  mulh         t6, t6, s0
                  csrrwi       t6, 0x340, 25
                  sb           t6, 161(s4)
                  lbu          s7, -233(s4)
                  andi         s7, s0, -1622
                  sb           t3, 134(s4)
                  lhu          sp, -2(s4)
                  sltu         s0, s0, t3
                  lhu          t3, 98(s4) #end riscv_hazard_instr_stream_9
                  la           a4, region_1+180 #start load_store_instr_stream_3
                  la           s1, region_1+796 #start load_store_instr_stream_1
                  la           a3, region_1+1942 #start load_store_instr_stream_2
                  la           a0, region_1+345 #start load_store_instr_stream_0
                  lhu          a1, 400(s1)
                  lbu          s11, -211(a3)
                  sb           s6, 21(a4)
                  lbu          t3, 67(a0)
                  lbu          s8, -129(a3)
                  lb           s4, -526(s1)
                  lbu          s3, 51(a4)
                  sh           s9, 239(a0)
                  lbu          sp, -128(a3)
                  lbu          ra, -49(a4)
                  lw           s8, -160(s1)
                  sb           s8, -38(a0)
                  lb           s3, -25(a4)
                  lhu          s4, 40(a4)
                  lb           t1, 133(s1)
                  lbu          t1, 1298(a0)
                  sh           s7, -339(a0)
                  lwu          gp, 684(s1)
                  lb           t4, -175(a3)
                  sb           s11, 764(s1)
                  sb           zero, 1572(a0)
                  sd           s7, -30(a3)
                  lw           t3, 712(s1)
                  lhu          gp, -212(a3) #end load_store_instr_stream_2
                  ld           t3, -52(a4)
                  lbu          s3, 518(a0)
                  lbu          a1, -37(a4) #end load_store_instr_stream_3
                  sb           a0, -183(a0)
                  sb           sp, 1036(a0)
                  sb           sp, -647(s1) #end load_store_instr_stream_1
                  lb           ra, 270(a0) #end load_store_instr_stream_0
                  la           sp, region_1+1250 #start riscv_load_store_rand_instr_stream_13
                  lb           s9, 171(sp)
                  sb           zero, -183(sp)
                  lb           s3, 205(sp)
                  sd           t6, 158(sp)
                  lwu          s4, -58(sp)
                  lbu          t4, -104(sp)
                  csrrc        zero, 0x340, t2
                  sra          t6, s8, t1
                  sb           a5, 96(sp)
                  lb           zero, 251(sp)
                  lhu          a7, 66(sp)
                  lbu          a2, -180(sp)
                  lb           s1, 105(sp)
                  sh           sp, 0(sp)
                  divuw        s5, t5, a1
                  sraw         a2, s1, s9
                  csrrsi       s7, 0x340, 0
                  lb           ra, 115(sp)
                  lh           t2, 148(sp)
                  lb           gp, 60(sp)
                  fence.i
                  lbu          s3, 127(sp)
                  lb           a4, -139(sp)
                  mulhu        zero, t5, a1
                  csrrc        s4, 0x340, t4
                  sh           s3, -144(sp)
                  sw           t2, -58(sp)
                  and          s1, a7, s3
                  lhu          s6, 148(sp)
                  xori         t2, s4, -1079
                  lhu          s8, -150(sp)
                  sb           s2, 111(sp)
                  lw           t4, 250(sp)
                  lb           a2, 237(sp)
                  lbu          s0, -112(sp)
                  lbu          t4, 53(sp)
                  lbu          s7, -76(sp)
                  sh           t2, 224(sp)
                  srli         a7, s10, 39
                  sb           s2, -228(sp)
                  lbu          zero, -177(sp) #end riscv_load_store_rand_instr_stream_13
                  la           sp, region_1+1529 #start riscv_load_store_rand_instr_stream_10
                  lhu          s3, -7(sp)
                  lb           s9, 6(sp)
                  srliw        a1, s4, 22
                  divu         s3, s11, a4
                  lb           s1, -50(sp)
                  divw         s1, s6, s8
                  lb           t3, 44(sp)
                  mul          s4, tp, s2
                  slt          s2, s2, s11
                  lbu          s0, -54(sp)
                  sb           a0, -64(sp)
                  xori         s9, s9, -516
                  srlw         t6, s11, gp
                  sb           s5, 0(sp)
                  mulhsu       a4, s2, a4
                  csrrw        a1, 0x340, t1
                  lbu          tp, -36(sp)
                  xor          s9, t1, a7
                  sw           s0, -5(sp)
                  auipc        zero, 137646
                  mulh         s2, t1, t5
                  srai         t6, t2, 60
                  csrrsi       s7, 0x340, 0
                  divu         t2, s5, s6
                  lbu          a4, -52(sp)
                  csrrwi       a1, 0x340, 30
                  sraiw        zero, s1, 1
                  mulhu        a3, sp, tp
                  lbu          a1, -56(sp) #end riscv_load_store_rand_instr_stream_10
                  la           s3, region_1+1887 #start riscv_load_store_rand_instr_stream_0
                  nop
                  sra          t6, a3, zero
                  sb           s1, -12(s3)
                  slt          t0, s10, zero
                  sb           s7, 16(s3)
                  xori         t2, t0, -1583
                  xor          s9, s4, s6
                  slti         s11, s6, -1905
                  lbu          s4, 6(s3)
                  lw           gp, -11(s3)
                  divuw        gp, t2, t0
                  slli         sp, s4, 53
                  xori         s7, s1, 1680
                  sltu         sp, s6, s1
                  lb           a7, 11(s3)
                  lb           a1, 14(s3)
                  sraiw        s2, sp, 17
                  lbu          s10, -16(s3)
                  lui          s8, 295852
                  mulw         s1, zero, a5
                  lhu          t0, -9(s3)
                  sb           s7, -10(s3)
                  srli         s4, ra, 55
                  sub          t1, a5, t3
                  addi         s11, t0, 1235
                  sra          t0, a0, s7
                  lh           a4, 7(s3)
                  lhu          a4, 3(s3)
                  rem          ra, ra, a4
                  sb           zero, 10(s3)
                  lb           s6, 10(s3)
                  divu         a2, s7, t4
                  sltiu        t3, s7, -498
                  or           s7, s7, a0
                  remw         s8, t2, s10
                  lb           t2, 9(s3)
                  lb           zero, -2(s3)
                  sb           ra, -6(s3)
                  nop
                  lbu          s9, 0(s3)
                  lbu          s10, -10(s3)
                  remu         s5, sp, s7
                  ori          s11, s8, -1224
                  lbu          s6, -14(s3)
                  fence
                  rem          gp, a0, zero
                  addiw        t1, tp, 839
                  mulhu        sp, zero, a1
                  sb           a6, 8(s3)
                  sb           s1, -2(s3)
                  lb           s0, 2(s3) #end riscv_load_store_rand_instr_stream_0
                  la           s9, region_0+170 #start riscv_hazard_instr_stream_11
                  lb           gp, -7(s9)
                  sb           s1, -8(s9)
                  srliw        s1, t1, 16
                  mul          a7, a7, s1
                  add          a2, t1, a7
                  andi         a2, a4, 774
                  remu         a7, gp, s1
                  csrrwi       s1, 0x340, 4
                  lb           a2, 2(s9)
                  sb           a7, -6(s9)
                  sb           a7, 11(s9)
                  slli         a7, a4, 2
                  lb           a4, 10(s9)
                  nop
                  subw         a7, a4, a2
                  lui          a4, 121055
                  mul          gp, a4, a7
                  srli         a7, a2, 10
                  sraw         s1, a4, t1
                  srl          t1, a4, gp
                  and          a2, gp, t1
                  slliw        s1, s1, 18
                  slti         a7, a4, -62
                  csrrc        s1, 0x340, a4
                  rem          a2, s1, a7
                  lb           a4, 13(s9)
                  andi         a7, gp, -171
                  xor          t1, s1, t1
                  srliw        gp, a4, 29
                  fence
                  nop
                  lbu          gp, -7(s9)
                  lbu          a2, 9(s9)
                  slti         a2, t1, 1457
                  lb           a7, 1(s9) #end riscv_hazard_instr_stream_11
                  la           s6, region_0+1573 #start load_store_instr_stream_1
                  lbu          zero, 135(s6)
                  la           s8, region_0+19 #start load_store_instr_stream_2
                  la           s7, region_0+1278 #start load_store_instr_stream_0
                  lbu          sp, 157(s6)
                  lh           s3, -18(s7)
                  lh           ra, 1(s8)
                  lb           a7, 28(s6)
                  sb           s1, -64(s7)
                  lb           t0, 0(s8)
                  sb           a4, -76(s6)
                  lbu          s1, -235(s7)
                  sb           s7, 14(s8)
                  lh           sp, 13(s8)
                  lhu          s3, -137(s6)
                  lb           s9, -99(s7)
                  lbu          t3, 25(s7)
                  sb           t4, -12(s8) #end load_store_instr_stream_2
                  lh           t0, -175(s6)
                  sb           s1, -170(s7)
                  lbu          a4, -170(s6)
                  lbu          a2, -178(s6)
                  lwu          t6, 226(s7)
                  sb           s6, 120(s6)
                  lb           s5, 96(s7)
                  sb           t3, -235(s7)
                  lhu          a7, -211(s6) #end load_store_instr_stream_1
                  lb           a7, 131(s7) #end load_store_instr_stream_0
                  addi         t2, zero, 10 #init loop 0 counter
                  sra          s5, gp, a5
                  subw         s1, t3, gp
                  addi         s4, zero, 10 #init loop 0 limit
sub_1_83_0_t:     mul          s10, t0, s0
                  addi         t2, t2, -9 #update loop 0 counter
                  subw         a7, a4, sp
                  bgeu         t2, s4, sub_1_83_0_t #branch for loop 0
                  rem          ra, s2, a1
                  la           s3, region_0+1819 #start load_store_instr_stream_2
                  la           a2, region_0+1436 #start load_store_instr_stream_1
                  la           t1, region_0+665 #start load_store_instr_stream_0
                  lb           gp, 56(t1)
                  sb           gp, 30(s3)
                  lb           a0, -240(s3)
                  sh           a5, 16(a2)
                  lhu          a4, -33(s3)
                  lb           t6, -6(a2)
                  sb           tp, 0(t1)
                  lb           s11, 7(a2)
                  lb           s4, 7(s3)
                  lb           s8, 56(t1)
                  lh           ra, -177(s3)
                  lb           s1, 2(a2)
                  lb           t3, 94(s3)
                  sb           s10, -22(t1)
                  sb           a4, -11(a2)
                  lb           gp, -11(a2)
                  sb           s7, -12(t1)
                  sw           a0, -31(s3)
                  sh           s3, 6(a2) #end load_store_instr_stream_1
                  sw           s3, -63(s3)
                  lbu          a7, 42(s3) #end load_store_instr_stream_2
                  lbu          s4, -18(t1) #end load_store_instr_stream_0
                  la           sp, region_1+1827 #start riscv_load_store_rand_instr_stream_4
                  sub          s6, a7, s6
                  sraw         zero, s11, s4
                  sb           t0, 12(sp)
                  sra          ra, s3, a1
                  sllw         s7, s1, t2
                  slliw        s4, a5, 12
                  addi         a0, t3, -1665
                  lb           gp, 123(sp)
                  lh           a1, -137(sp)
                  xori         a7, s11, -1489
                  addw         a0, gp, s1
                  sub          zero, a6, s10
                  remuw        s0, a7, s7
                  sb           a6, 111(sp)
                  lhu          t2, -61(sp)
                  sllw         a2, a6, tp
                  sll          s9, t3, s7
                  and          a0, s4, s2
                  remw         t6, a0, a1
                  nop
                  mulw         s4, a3, t5
                  lbu          s9, -74(sp)
                  csrrw        ra, 0x340, t3
                  div          s2, sp, a6
                  divw         s6, a7, s9
                  mul          s3, s10, a0
                  lbu          a2, -35(sp)
                  mul          s3, s2, s10
                  sra          gp, s9, a1
                  lb           s2, 102(sp)
                  div          a0, s2, s4
                  lb           t0, 153(sp)
                  lbu          a4, -198(sp)
                  .4byte 0x00100073 # ebreak
                  sb           s1, 30(sp)
                  fence
                  lbu          s4, -42(sp)
                  ori          t3, ra, -1640
                  lh           s2, -105(sp)
                  ld           zero, 21(sp)
                  ori          a2, a7, -975
                  lw           s11, -47(sp) #end riscv_load_store_rand_instr_stream_4
sub_1_27:         jal          t1, 18f
0:                jal          s1, 21f
1:                jal          ra, 6f
2:                jal          ra, 26f
3:                jal          t1, 22f
4:                jal          s9, 16f
5:                jal          ra, 13f
6:                jal          ra, 29f
7:                jal          ra, 10f
8:                jal          ra, 0b
9:                jal          ra, 14f
10:               jal          ra, 8b
11:               jal          ra, 4b
12:               jal          ra, 9b
13:               jal          tp, 24f
14:               jal          t1, 30f
15:               jal          ra, 20f
16:               jal          ra, 3b
17:               jal          s5, 7b
18:               jal          s9, 5b
19:               jal          ra, 27f
20:               jal          ra, 1b
21:               jal          ra, 11b
22:               jal          s10, 12b
23:               jal          t0, 2b
24:               jal          t1, 19b
25:               jal          t1, 17b
26:               jal          s10, 15b
27:               jal          ra, 23b
28:               jal          ra, 25b
29:               jal          a7, 28b
30:               sraw         t3, s5, t4
                  la           sp, region_0+1625 #start riscv_hazard_instr_stream_18
                  lh           s10, -3(sp)
                  mulhsu       zero, zero, s10
                  lw           zero, -9(sp)
                  sllw         s10, s10, s2
                  slli         s10, s2, 42
                  sub          s10, t6, zero
                  addiw        zero, gp, 1024
                  sra          gp, s2, a3
                  sb           gp, -10(sp)
                  lhu          s10, -15(sp)
                  lhu          t6, -15(sp)
                  remu         a3, t6, zero
                  auipc        s10, 667479
                  srlw         s2, s2, a3
                  lui          s10, 319709
                  addiw        gp, s10, 10
                  slliw        t6, gp, 16
                  sub          gp, s10, gp
                  fence
                  sra          gp, s2, gp
                  andi         gp, zero, 556
                  lbu          t6, 8(sp)
                  slti         zero, s10, 483
                  csrrw        zero, 0x340, zero
                  remu         t6, zero, gp
                  lbu          a3, 12(sp)
                  slti         gp, t6, 399
                  slliw        s10, s2, 2
                  sra          s2, gp, gp
                  remw         a3, s10, zero
                  addi         s10, s10, -719
                  divuw        t6, gp, s2
                  sub          s2, s10, t6
                  lw           s10, 15(sp)
                  mulhu        s10, zero, a3
                  lb           gp, 5(sp)
                  lhu          s2, -15(sp)
                  lbu          t6, -4(sp) #end riscv_hazard_instr_stream_18
                  la           s5, region_1+128 #start load_store_instr_stream_0
                  la           a0, region_0+1928 #start load_store_instr_stream_1
                  sb           s6, 245(s5)
                  sb           zero, 0(a0)
                  lhu          a2, -46(a0)
                  lw           t6, 60(a0)
                  lw           a3, 48(s5)
                  sb           t0, -12(a0)
                  sb           a3, 9(a0)
                  sb           s8, -86(s5)
                  lbu          zero, -35(a0)
                  lh           s11, 26(s5)
                  lbu          s0, -64(a0)
                  lbu          zero, -117(s5)
                  lh           s10, 6(a0) #end load_store_instr_stream_1
                  sb           s9, -85(s5)
                  lwu          a4, 232(s5) #end load_store_instr_stream_0
                  la           s4, region_0+943 #start load_store_instr_stream_1
                  la           t6, region_1+1615 #start load_store_instr_stream_0
                  lbu          s1, 0(t6)
                  ld           a2, -15(t6)
                  lbu          t1, 1(s4)
                  lwu          gp, 1(s4)
                  lbu          t2, 14(t6)
                  sb           a6, -12(s4)
                  lbu          a7, -14(t6)
                  lbu          ra, 3(s4)
                  lbu          t4, 0(s4) #end load_store_instr_stream_1
                  lbu          tp, -14(t6) #end load_store_instr_stream_0
                  la           s0, region_1+1777 #start load_store_instr_stream_1
                  sw           a4, 35(s0)
                  la           s1, region_0+1038 #start load_store_instr_stream_0
                  lb           a2, -21(s0)
                  sb           t5, 18(s0)
                  lw           s4, -10(s1)
                  lbu          s10, -12(s0)
                  lbu          s8, 15(s1)
                  lb           s8, 7(s1)
                  sb           ra, 6(s0)
                  lh           gp, -14(s1)
                  lb           s3, 29(s0)
                  sw           a4, -33(s0)
                  lh           t2, -21(s0)
                  lb           t6, 63(s0) #end load_store_instr_stream_1
                  lhu          ra, -16(s1) #end load_store_instr_stream_0
                  la           s4, region_0+1187 #start load_store_instr_stream_0
                  la           s3, region_1+1876 #start load_store_instr_stream_1
                  lh           s7, 11(s4)
                  lb           s7, -192(s3)
                  lb           a0, -64(s4)
                  sb           t3, -217(s3)
                  lb           a0, 63(s4)
                  lbu          a2, -99(s3)
                  lb           zero, 33(s3)
                  sh           a5, 15(s4)
                  lh           t3, -56(s3)
                  lbu          s7, 30(s4)
                  lbu          t4, 12(s3)
                  lb           a7, 50(s4)
                  lh           tp, 15(s4)
                  lbu          a1, 71(s3)
                  sb           t1, -10(s4)
                  lbu          s10, 16(s3)
                  sd           t2, 76(s3) #end load_store_instr_stream_1
                  lbu          t6, 14(s4) #end load_store_instr_stream_0
                  la           t0, region_0+1480 #start load_store_instr_stream_1
                  la           s1, region_1+217 #start load_store_instr_stream_0
                  lbu          t1, -1277(t0)
                  sb           t0, 93(t0)
                  sw           tp, 7(s1)
                  lhu          s2, 378(t0)
                  lbu          s3, -123(t0)
                  sh           s11, -694(t0)
                  lbu          s10, 4(s1)
                  sb           s2, -1253(t0)
                  lbu          t1, 8(s1)
                  sh           a6, 5(s1)
                  ld           ra, 7(s1)
                  sb           t6, -172(t0)
                  lwu          a7, 7(s1)
                  sb           ra, -16(t0)
                  sb           t6, -1215(t0) #end load_store_instr_stream_1
                  lbu          tp, -10(s1) #end load_store_instr_stream_0
sub_1_35:         jal          t1, 18f
0:                jal          ra, 24f
1:                jal          ra, 19f
2:                jal          ra, 22f
3:                jal          ra, 26f
4:                jal          t1, 15f
5:                jal          t1, 2b
6:                jal          ra, 20f
7:                jal          sp, 1b
8:                jal          ra, 7b
9:                jal          ra, 12f
10:               jal          ra, 25f
11:               jal          a1, 3b
12:               jal          ra, 17f
13:               jal          a3, 0b
14:               jal          ra, 8b
15:               jal          t1, 27f
16:               jal          s11, 9b
17:               jal          sp, 4b
18:               jal          ra, 11b
19:               jal          ra, 6b
20:               jal          ra, 21f
21:               jal          ra, 5b
22:               jal          ra, 13b
23:               jal          ra, 10b
24:               jal          s1, 23b
25:               jal          ra, 16b
26:               jal          ra, 14b
27:               addiw        a2, a4, -1258
                  la           a7, region_0+1090 #start load_store_instr_stream_0
                  la           s4, region_0+493 #start load_store_instr_stream_1
                  sb           t0, 873(a7)
                  sb           a2, 289(a7)
                  lbu          t6, 2(s4)
                  sb           a3, -2(s4)
                  sb           s7, -469(a7)
                  lbu          s7, -7(s4)
                  sw           t2, 254(a7)
                  lbu          s3, 16(s4)
                  lb           t0, -36(a7)
                  sb           ra, -8(s4)
                  lb           t0, 2(s4) #end load_store_instr_stream_1
                  lw           s9, -990(a7) #end load_store_instr_stream_0
                  la           sp, region_0+318 #start riscv_load_store_hazard_instr_stream_1
                  sh           t3, 782(sp)
                  lh           s0, 782(sp)
                  lb           tp, 782(sp)
                  lbu          a7, 782(sp)
                  fence
                  divw         t0, t4, t3
                  sb           zero, 725(sp)
                  lb           s0, 725(sp)
                  sb           s5, 725(sp)
                  csrrsi       s6, 0x340, 25
                  lbu          tp, 725(sp)
                  lbu          s11, 725(sp)
                  lbu          s7, 725(sp)
                  fence
                  lbu          ra, 725(sp)
                  subw         a3, s11, s1
                  fence.i
                  sb           s11, 725(sp)
                  sb           s10, 725(sp)
                  lb           a3, 725(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           ra, region_1+1844 #start riscv_hazard_instr_stream_7
                  csrrci       t6, 0x340, 9
                  mulhsu       a4, a4, a4
                  lbu          s4, -5(ra)
                  csrrc        tp, 0x340, t6
                  remuw        s4, t1, s4
                  slti         s0, s4, 799
                  slliw        a4, s4, 27
                  sllw         s0, s4, tp
                  lhu          s4, 58(ra)
                  sll          t1, s4, t1
                  addi         a4, s0, 295
                  sltu         a4, tp, s0
                  csrrwi       s0, 0x340, 13
                  sb           t6, -57(ra)
                  fence.i
                  lbu          s4, 1(ra)
                  lhu          s4, 42(ra)
                  srli         tp, t6, 58
                  csrrsi       s4, 0x340, 0
                  sb           s0, 59(ra)
                  div          s4, t6, t1
                  lwu          t6, 4(ra)
                  andi         s0, t1, 1072
                  lh           t6, -56(ra)
                  sb           s4, -9(ra)
                  lb           tp, -57(ra)
                  sw           s0, 20(ra)
                  lw           s0, -20(ra)
                  ori          a4, t1, 1257
                  fence.i
                  lh           a4, -62(ra)
                  srl          a4, a4, t1
                  csrrci       s4, 0x340, 0
                  sllw         t6, s0, t1
                  fence.i
                  addi         s4, s4, -1600
                  lb           s4, -63(ra)
                  lb           s4, 63(ra)
                  lbu          t6, 31(ra)
                  sh           t1, 58(ra)
                  sb           a4, -50(ra)
                  csrrc        t6, 0x340, t1
                  divu         s0, tp, t1
                  sltu         s4, s4, t1
                  sraw         a4, s4, a4
                  lbu          a4, -59(ra) #end riscv_hazard_instr_stream_7
                  la           s1, region_0+1179 #start load_store_instr_stream_0
                  la           s8, region_0+245 #start load_store_instr_stream_1
                  sb           t0, -8(s8)
                  sh           a7, -225(s8)
                  lb           a4, -53(s1)
                  sb           s6, 87(s8)
                  lb           a3, -4(s1)
                  lbu          s6, -185(s8)
                  sb           a6, -10(s8)
                  sb           a6, 53(s1)
                  sb           t6, 32(s1)
                  lb           a1, 28(s1)
                  sb           a1, 149(s8)
                  lb           s0, -24(s1)
                  lb           s11, -67(s8) #end load_store_instr_stream_1
                  lhu          a4, -9(s1)
                  sw           t1, 61(s1) #end load_store_instr_stream_0
                  la           a2, region_1+472 #start load_store_instr_stream_1
                  la           s1, region_0+1621 #start load_store_instr_stream_0
                  sb           s2, -247(a2)
                  lb           s3, -124(a2)
                  sb           t5, 30(a2)
                  lbu          tp, -30(s1)
                  sb           sp, 111(a2)
                  sh           s4, -55(s1)
                  lb           s11, 30(a2)
                  lhu          a1, 59(s1)
                  sb           tp, -210(a2)
                  lbu          a1, -11(s1)
                  lbu          s11, -59(a2) #end load_store_instr_stream_1
                  lbu          t1, -43(s1)
                  sw           s6, -57(s1) #end load_store_instr_stream_0
sub_1_19:         jal          t1, 6f
0:                jal          a3, 8f
1:                jal          t1, 7f
2:                jal          ra, 28f
3:                jal          ra, 18f
4:                jal          ra, 5f
5:                jal          ra, 11f
6:                jal          ra, 19f
7:                jal          ra, 21f
8:                jal          s10, 26f
9:                jal          ra, 3b
10:               jal          sp, 0b
11:               jal          ra, 22f
12:               jal          ra, 14f
13:               jal          sp, 15f
14:               jal          ra, 20f
15:               jal          t1, 2b
16:               jal          ra, 27f
17:               jal          ra, 1b
18:               jal          ra, 10b
19:               jal          ra, 23f
20:               jal          ra, 16b
21:               jal          t1, 25f
22:               jal          t1, 29f
23:               jal          t1, 13b
24:               jal          t1, 9b
25:               jal          ra, 30f
26:               jal          s3, 4b
27:               jal          s4, 17b
28:               jal          t1, 24b
29:               jal          ra, 12b
30:               csrrc        tp, 0x340, s11
sub_1_36:         jal          t1, 25f
0:                jal          gp, 7f
1:                jal          a3, 8f
2:                jal          t2, 3f
3:                jal          ra, 15f
4:                jal          s5, 18f
5:                jal          t0, 9f
6:                jal          s9, 14f
7:                jal          t1, 11f
8:                jal          t1, 6b
9:                jal          ra, 4b
10:               jal          t1, 17f
11:               jal          ra, 10b
12:               jal          ra, 13f
13:               jal          ra, 0b
14:               jal          tp, 12b
15:               jal          t1, 23f
16:               jal          ra, 26f
17:               jal          a3, 21f
18:               jal          s8, 19f
19:               jal          t1, 20f
20:               jal          t1, 24f
21:               jal          ra, 22f
22:               jal          t1, 5b
23:               jal          gp, 16b
24:               jal          ra, 2b
25:               jal          t1, 1b
26:               csrrs        s0, 0x340, s11
                  la           t6, region_1+1115 #start riscv_load_store_rand_instr_stream_14
                  slliw        s10, a3, 12
                  lhu          a3, 3(t6)
                  sb           s9, 2(t6)
                  srlw         s1, s11, sp
                  mulhsu       sp, s4, tp
                  mulw         a2, sp, t0
                  sb           zero, 2(t6)
                  lhu          t4, 3(t6)
                  addi         s7, a7, -647
                  lb           a7, -16(t6)
                  lbu          t3, -12(t6)
                  remw         s11, t4, s8
                  sh           zero, 7(t6)
                  remu         s0, s3, ra
                  sltu         s6, t6, t1
                  csrrw        tp, 0x340, sp
                  sll          s7, a4, s6
                  lui          s1, 720607
                  sb           a3, -8(t6)
                  sb           s0, 14(t6)
                  lb           a4, -16(t6)
                  div          a4, sp, ra
                  auipc        t3, 207265
                  lh           s11, -5(t6)
                  ori          s7, a5, 88
                  lh           a2, -13(t6)
                  divu         t4, a3, tp
                  sb           s9, 13(t6)
                  lbu          s8, 2(t6)
                  sb           s2, 16(t6)
                  mulw         ra, t0, tp
                  lb           t3, -2(t6)
                  lb           s0, -12(t6)
                  sb           a2, 15(t6)
                  lh           s4, 3(t6)
                  lh           ra, 13(t6)
                  addiw        tp, s4, 798
                  rem          a1, s0, a0
                  addiw        s0, s8, -159
                  sb           gp, -5(t6)
                  sraw         s5, ra, s5
                  lb           s3, 12(t6) #end riscv_load_store_rand_instr_stream_14
                  la           t0, region_1+9 #start riscv_load_store_hazard_instr_stream_8
                  sb           t1, 1311(t0)
                  srli         sp, s8, 58
                  sraiw        s2, s3, 7
                  lb           s2, 1311(t0)
                  lhu          s8, 1311(t0)
                  lb           tp, 1311(t0)
                  sh           t6, 1311(t0)
                  srli         s5, s11, 2
                  lhu          ra, 1311(t0)
                  sd           s8, 1311(t0)
                  sd           zero, 1311(t0)
                  sb           zero, 1311(t0)
                  sh           ra, 1311(t0)
                  sb           a2, 1311(t0) #end riscv_load_store_hazard_instr_stream_8
                  la           sp, region_0+553 #start riscv_load_store_hazard_instr_stream_3
                  sd           a3, -1(sp)
                  sd           s4, -1(sp)
                  ld           s5, -1(sp)
                  lb           t1, -1(sp)
                  sb           t4, -1(sp)
                  sd           t6, -1(sp)
                  remw         s5, s5, s1
                  ld           t1, -1(sp)
                  lhu          t2, -1(sp)
                  lbu          s11, -1(sp)
                  lhu          t3, -1(sp)
                  sb           t4, -1(sp)
                  sw           s8, -1(sp)
                  sh           s5, -1(sp)
                  sh           a4, -1(sp)
                  lwu          a7, -1(sp)
                  lwu          ra, -1(sp)
                  lhu          a2, -1(sp)
                  sh           s5, -1(sp)
                  sw           ra, -1(sp)
                  sb           s2, -1(sp) #end riscv_load_store_hazard_instr_stream_3
                  addi         a2, zero, 10 #init loop 0 counter
                  remu         t1, s0, s9
                  addi         s7, zero, -19 #init loop 0 limit
                  sltiu        sp, s10, -661
                  andi         s2, t0, -1425
                  csrrw        t6, 0x340, a6
sub_1_77_0_t:     xori         s3, s2, 1743
                  addi         a0, s9, -1586
                  remuw        s3, t0, s7
                  addi         a2, a2, -2 #update loop 0 counter
                  xori         s4, t6, -2035
                  xor          t4, s3, s2
                  bge          a2, s7, sub_1_77_0_t #branch for loop 0
                  srliw        a1, a5, 3
                  la           s0, region_1+1913 #start riscv_load_store_rand_instr_stream_15
                  lbu          zero, -6(s0)
                  mul          t0, t2, a2
                  lhu          s5, 5(s0)
                  sb           s1, 28(s0)
                  nop
                  sraiw        a3, t3, 31
                  lh           sp, 45(s0)
                  sraiw        s7, s11, 4
                  srli         zero, a1, 9
                  divuw        s3, t3, s4
                  lbu          sp, 18(s0)
                  lb           t4, 33(s0)
                  srli         ra, s5, 14
                  sllw         t3, s4, s0
                  lb           s5, 29(s0)
                  sb           gp, 42(s0)
                  lh           s1, -25(s0)
                  csrrc        a1, 0x340, s9
                  srliw        s9, s8, 2
                  sraiw        s11, a1, 8
                  srl          a2, a7, a0
                  ori          s6, s0, -767
                  sb           t1, 62(s0)
                  divu         t1, s8, ra
                  csrrci       tp, 0x340, 9
                  lbu          s7, 40(s0)
                  addiw        sp, t6, 1234
                  lb           s5, -45(s0)
                  div          ra, t3, s3
                  fence.i
                  div          t2, s7, t2
                  csrrw        t6, 0x340, a3
                  sllw         s7, s11, a1
                  sb           sp, -36(s0)
                  csrrwi       t2, 0x340, 24
                  lh           a2, 53(s0)
                  lb           s4, -17(s0)
                  lbu          t0, -56(s0)
                  ori          s4, t0, 1685
                  lh           s9, 19(s0)
                  lb           s3, -38(s0)
                  sltiu        s2, s10, 1092
                  lbu          s3, -60(s0)
                  srliw        s5, s0, 3
                  csrrwi       tp, 0x340, 13
                  lb           a7, -8(s0)
                  lbu          a1, 37(s0)
                  sb           a6, -60(s0)
                  remw         t6, s11, zero
                  lhu          a2, -33(s0)
                  xor          t3, s7, t0
                  lbu          t3, 28(s0)
                  lhu          s3, -59(s0)
                  lb           a0, -59(s0)
                  sb           t1, 37(s0)
                  sb           s9, 20(s0)
                  or           ra, sp, t4
                  lbu          s6, -30(s0)
                  nop
                  lwu          sp, -49(s0) #end riscv_load_store_rand_instr_stream_15
                  la           sp, region_1+105 #start riscv_hazard_instr_stream_14
                  lh           s9, 19(sp)
                  sb           a0, -42(sp)
                  lw           s1, 11(sp)
                  sb           ra, -4(sp)
                  lbu          tp, -2(sp)
                  sb           s9, -41(sp)
                  lb           ra, -64(sp)
                  sb           ra, -63(sp)
                  and          ra, a3, s1
                  sraw         a3, a0, tp
                  sra          ra, s9, a0
                  lb           tp, -28(sp)
                  lh           s9, 3(sp)
                  lw           s1, 43(sp)
                  srai         s1, s9, 40
                  lb           s1, -34(sp)
                  fence.i
                  sb           a0, -6(sp)
                  lbu          s1, -22(sp)
                  lbu          a3, 10(sp)
                  lh           a0, 47(sp)
                  lw           s1, -9(sp)
                  csrrs        s9, 0x340, tp
                  sraw         s9, tp, a3
                  sh           s1, 11(sp)
                  auipc        s9, 187530
                  lw           s9, 39(sp)
                  lbu          tp, -58(sp)
                  mulhu        s9, a0, ra
                  sb           s1, -63(sp)
                  srliw        tp, a0, 5
                  lb           s1, -59(sp)
                  csrrw        s9, 0x340, s9
                  csrrsi       tp, 0x340, 8
                  lhu          tp, 21(sp)
                  fence
                  sb           s1, 10(sp)
                  remu         ra, ra, a0
                  lui          s9, 922124
                  sh           s1, -59(sp) #end riscv_hazard_instr_stream_14
                  addi         a0, zero, 9 #init loop 0 counter
                  addi         t1, zero, 9 #init loop 0 limit
                  srli         s7, a5, 28
sub_1_87_0_t:     mulhu        a4, t6, ra
                  mul          ra, t2, a3
                  addi         a0, a0, -8 #update loop 0 counter
                  andi         s1, a5, 1653
                  sub          s10, s2, zero
                  sub          a2, s9, s0
                  slli         gp, s0, 22
                  csrrs        s0, 0x340, t5
                  bgeu         a0, t1, sub_1_87_0_t #branch for loop 0
                  mul          gp, gp, t4
                  la           sp, region_0+126 #start riscv_load_store_hazard_instr_stream_18
                  sb           a4, 1836(sp)
                  lh           a1, 1836(sp)
                  lhu          t6, 1836(sp)
                  sh           s7, 1836(sp)
                  lb           ra, 957(sp)
                  sb           a0, 1130(sp)
                  sw           sp, 1130(sp)
                  lb           s4, 737(sp)
                  srli         t3, t1, 19
                  srliw        s7, s5, 26
                  sb           s4, 737(sp)
                  lb           t4, 737(sp)
                  sh           s0, 1212(sp)
                  lbu          t4, 1212(sp)
                  sw           sp, 1582(sp)
                  lhu          a0, 1476(sp) #end riscv_load_store_hazard_instr_stream_18
sub_1_37:         jal          t1, 7f
0:                jal          s4, 8f
1:                jal          t6, 13f
2:                jal          ra, 12f
3:                jal          t1, 14f
4:                jal          t1, 0b
5:                jal          ra, 3b
6:                jal          ra, 9f
7:                jal          ra, 1b
8:                jal          ra, 15f
9:                jal          gp, 2b
10:               jal          ra, 5b
11:               jal          ra, 6b
12:               jal          ra, 10b
13:               jal          t1, 11b
14:               jal          s10, 4b
15:               sraiw        t6, tp, 28
sub_1_28:         jal          t1, 4f
0:                jal          ra, 18f
1:                jal          ra, 29f
2:                jal          ra, 28f
3:                jal          ra, 6f
4:                jal          ra, 9f
5:                jal          t1, 25f
6:                jal          ra, 10f
7:                jal          ra, 12f
8:                jal          sp, 22f
9:                jal          t1, 20f
10:               jal          s1, 23f
11:               jal          ra, 14f
12:               jal          tp, 19f
13:               jal          ra, 24f
14:               jal          s11, 0b
15:               jal          ra, 3b
16:               jal          ra, 21f
17:               jal          ra, 16b
18:               jal          gp, 27f
19:               jal          s8, 17b
20:               jal          s3, 5b
21:               jal          ra, 1b
22:               jal          ra, 13b
23:               jal          gp, 7b
24:               jal          ra, 15b
25:               jal          s6, 2b
26:               jal          ra, 8b
27:               jal          t1, 26b
28:               jal          gp, 11b
29:               xor          sp, t5, t5
                  la           t3, region_1+989 #start load_store_instr_stream_1
                  la           a1, region_1+406 #start load_store_instr_stream_3
                  la           tp, region_1+1525 #start load_store_instr_stream_2
                  lbu          gp, 667(t3)
                  lb           a2, -494(t3)
                  lhu          s3, -471(tp)
                  sb           ra, -1008(tp)
                  ld           s4, 234(a1)
                  la           t0, region_1+452 #start load_store_instr_stream_0
                  lb           zero, -788(tp)
                  lhu          s11, -379(t3)
                  sh           s7, 227(tp)
                  lbu          t1, -88(a1)
                  lhu          s11, 234(a1)
                  sb           sp, 205(a1)
                  lbu          ra, -726(t3)
                  lb           t1, 32(tp)
                  sb           a2, 33(tp)
                  lbu          a3, -9(t0)
                  lh           sp, -54(a1)
                  lbu          t2, 134(a1)
                  lb           a2, -15(t0)
                  sb           s1, 51(a1)
                  sb           s5, 43(a1)
                  sb           s9, 1(t0)
                  sh           gp, -509(tp)
                  sh           a6, 80(a1)
                  sb           ra, -143(t3)
                  ld           gp, -1181(tp)
                  lbu          t2, -1(t0)
                  lb           s3, -1(a1) #end load_store_instr_stream_3
                  sb           a4, 323(tp) #end load_store_instr_stream_2
                  lb           s3, 838(t3)
                  lh           s11, -79(t3) #end load_store_instr_stream_1
                  lb           ra, -5(t0) #end load_store_instr_stream_0
                  la           sp, region_0+1741 #start riscv_load_store_hazard_instr_stream_12
                  fence
                  lb           t3, -1263(sp)
                  lb           s3, -979(sp)
                  lbu          s1, -979(sp)
                  xor          s10, t3, a1
                  sh           t2, -979(sp)
                  sra          a3, t3, s0
                  lh           t1, -979(sp)
                  sb           a2, -979(sp)
                  nop
                  sb           a2, -979(sp)
                  lb           a7, -900(sp)
                  mulh         s8, a5, t1
                  srai         t4, ra, 25
                  lb           a7, -900(sp)
                  sb           zero, -900(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           t3, region_1+1720 #start riscv_load_store_rand_instr_stream_11
                  lbu          zero, 37(t3)
                  subw         t6, s3, a2
                  lbu          s7, 42(t3)
                  lbu          s5, -31(t3)
                  csrrwi       s6, 0x340, 25
                  srliw        s2, t2, 25
                  fence.i
                  lbu          a3, -37(t3)
                  lb           t6, -3(t3)
                  lui          s11, 546974
                  srliw        s1, s1, 3
                  remu         a3, s10, t5
                  lb           t4, 41(t3)
                  lbu          s9, 51(t3)
                  csrrw        s7, 0x340, sp
                  sll          a7, s1, a0
                  sb           s3, 10(t3)
                  slliw        s4, s4, 10
                  sb           t4, 22(t3)
                  lb           a4, -29(t3)
                  div          t1, a7, s2
                  srli         s6, t6, 38
                  lb           s9, -22(t3)
                  lbu          s11, 60(t3)
                  lbu          t2, -10(t3)
                  lbu          t0, 22(t3)
                  sb           t2, 11(t3)
                  .4byte 0x00100073 # ebreak
                  sb           s9, -13(t3)
                  slli         s6, s11, 40
                  sh           t0, -10(t3)
                  sb           sp, -53(t3)
                  sh           s5, -6(t3)
                  csrrci       t0, 0x340, 0
                  sra          gp, a4, s5
                  sb           s4, -32(t3)
                  divw         ra, t4, s4
                  lb           ra, -19(t3)
                  lhu          zero, 22(t3)
                  lb           s10, 9(t3)
                  lui          a1, 139276
                  xor          a2, a4, t4
                  lb           a1, -37(t3)
                  sllw         a7, a1, a6
                  lb           s4, -62(t3)
                  divw         s8, s11, t0
                  .4byte 0x00100073 # ebreak
                  sh           t5, -34(t3)
                  mulh         t0, a7, s3
                  lw           a7, -36(t3)
                  lhu          t1, -12(t3) #end riscv_load_store_rand_instr_stream_11
sub_1_30:         jal          t1, 4f
0:                jal          ra, 11f
1:                jal          ra, 9f
2:                jal          gp, 12f
3:                jal          s10, 10f
4:                jal          t1, 21f
5:                jal          ra, 17f
6:                jal          ra, 7f
7:                jal          ra, 2b
8:                jal          t1, 16f
9:                jal          ra, 25f
10:               jal          s4, 18f
11:               jal          ra, 23f
12:               jal          ra, 24f
13:               jal          ra, 19f
14:               jal          ra, 6b
15:               jal          ra, 22f
16:               jal          ra, 14b
17:               jal          t3, 8b
18:               jal          ra, 1b
19:               jal          ra, 0b
20:               jal          a3, 3b
21:               jal          s11, 15b
22:               jal          sp, 5b
23:               jal          ra, 20b
24:               jal          ra, 13b
25:               sllw         sp, gp, s7
                  la           s5, region_0+1264 #start load_store_instr_stream_2
                  la           t6, region_0+452 #start load_store_instr_stream_1
                  la           a1, region_0+1600 #start load_store_instr_stream_3
                  sw           s2, 60(t6)
                  lbu          a3, -5(a1)
                  la           gp, region_0+1403 #start load_store_instr_stream_0
                  lhu          s8, 10(t6)
                  sb           tp, 7(a1)
                  lb           s3, -13(a1)
                  sb           a1, 181(s5)
                  lh           s1, -134(s5)
                  lb           sp, 5(a1)
                  lbu          t3, 9(a1)
                  lw           sp, -44(t6)
                  lb           s7, -26(gp)
                  sh           s2, -170(s5)
                  lb           s0, 9(a1)
                  sb           s4, 13(t6)
                  sb           a4, -33(s5)
                  lbu          s10, 10(a1)
                  sb           s8, -230(gp)
                  sb           a1, 161(s5)
                  sb           t4, 20(gp)
                  lb           t2, -58(t6)
                  sb           t2, 31(s5)
                  lhu          s11, 4(t6) #end load_store_instr_stream_1
                  lh           s3, -10(s5)
                  lbu          s8, -56(gp)
                  lw           t1, -56(s5) #end load_store_instr_stream_2
                  sw           s10, 9(gp)
                  lh           t0, -4(a1) #end load_store_instr_stream_3
                  sb           s9, -234(gp) #end load_store_instr_stream_0
                  la           a2, region_0+1031 #start load_store_instr_stream_1
                  la           s4, region_0+902 #start load_store_instr_stream_4
                  la           s11, region_0+1557 #start load_store_instr_stream_3
                  la           s0, region_0+863 #start load_store_instr_stream_2
                  lw           s8, -23(s0)
                  lb           a0, -14(a2)
                  lbu          s10, 230(s4)
                  lbu          t6, 4(a2)
                  lbu          a1, 336(s11)
                  lbu          a0, -190(s4)
                  la           gp, region_0+1034 #start load_store_instr_stream_0
                  lbu          s1, -3(s0)
                  lhu          a3, 49(s0)
                  lbu          s7, 213(s4)
                  lhu          s10, -15(a2)
                  lbu          s8, 10(s0)
                  sb           s11, -5(s0)
                  lbu          a7, -797(gp)
                  lbu          s8, 58(s0)
                  lh           sp, -751(s11)
                  ld           t0, 1(a2)
                  lbu          s3, -434(s11)
                  sb           t3, -540(s11)
                  sb           zero, -221(s4)
                  sb           t6, 2(s4)
                  sb           s2, -440(s11)
                  lb           s9, -879(gp)
                  lb           a0, 43(s4)
                  sw           s7, 1(a2)
                  lb           t0, -380(s11)
                  lb           s7, -327(s11)
                  sb           s0, 208(gp)
                  sb           s10, -949(s11)
                  lbu          a0, -53(s0)
                  lb           t1, -8(a2) #end load_store_instr_stream_1
                  sb           a7, -187(s4)
                  sw           s4, 53(s0)
                  lbu          t0, -942(s11)
                  lbu          s8, 44(s0) #end load_store_instr_stream_2
                  sb           a1, -1015(gp)
                  lbu          t1, 233(s4) #end load_store_instr_stream_4
                  sb           ra, 301(s11) #end load_store_instr_stream_3
                  lh           a4, 284(gp) #end load_store_instr_stream_0
                  la           s9, region_1+543 #start load_store_instr_stream_0
                  la           t0, region_0+1397 #start load_store_instr_stream_1
                  lbu          a7, -66(s9)
                  lbu          s2, 452(t0)
                  sh           t0, 189(s9)
                  lbu          a2, -633(t0)
                  sb           t6, -12(s9)
                  lb           gp, -1310(t0)
                  lw           t6, -261(t0)
                  lbu          s2, 1102(s9)
                  lb           a1, 350(t0) #end load_store_instr_stream_1
                  sh           s6, 449(s9) #end load_store_instr_stream_0
                  sraiw        s6, a2, 26
                  slli         s2, s10, 19
                  remw         s10, s0, s10
                  addw         t3, s2, a1
                  mulhu        s10, a2, s5
                  xor          t6, t6, t6
                  andi         t1, t5, -1854
                  blt          s0, gp, 12f
                  la           sp, region_0+421 #start riscv_hazard_instr_stream_2
                  lb           a1, 4(sp)
                  csrrwi       a2, 0x340, 31
                  mulhu        t0, s6, t0
                  sb           t6, 16(sp)
                  slti         a1, s8, 533
                  lw           t0, -25(sp)
                  divu         t6, s6, s8
                  mul          s6, s6, a1
                  slt          a1, t6, s8
                  fence
                  divuw        t6, a2, t0
                  lb           t6, -6(sp)
                  lb           s8, 62(sp)
                  sh           t0, -59(sp)
                  sraiw        s8, t6, 22
                  lbu          t0, -32(sp)
                  sb           t0, 0(sp)
                  lb           a2, 16(sp)
                  lb           s6, 53(sp)
                  lh           s8, 53(sp)
                  srl          a2, t6, s8
                  sh           a2, 27(sp)
                  sltiu        t0, a1, -988
                  divu         s8, s8, t0
                  sb           a1, 62(sp)
                  sb           t6, -26(sp)
                  sra          t6, s8, a1
                  sb           s6, 60(sp)
                  lbu          t6, 31(sp)
                  lb           t0, -52(sp)
                  sb           a1, -10(sp)
                  sb           a1, -28(sp)
                  sb           a2, 26(sp)
                  lb           a1, 32(sp)
                  add          a2, t6, a1
                  lbu          s8, -24(sp)
                  lb           t6, 47(sp) #end riscv_hazard_instr_stream_2
                  slti         a1, t3, 2019
                  slti         a1, sp, -1254
                  divu         zero, s7, s2
                  andi         s3, s8, -1521
12:               csrrw        t3, 0x340, s3
                  csrrc        ra, 0x340, t1
                  mul          t6, s4, a0
                  bge          s1, t2, 24f
                  auipc        s9, 16392
                  mulw         t1, sp, a3
                  fence.i
                  csrrwi       s8, 0x340, 21
                  nop
                  sllw         a7, a7, a4
                  slt          s2, s6, s10
                  divu         s1, t4, a5
24:               srli         a0, s8, 4
                  bne          a4, t4, 35f
                  csrrs        s10, 0x340, t6
                  sraiw        t0, a2, 0
                  add          tp, s4, s2
                  remu         sp, s4, a0
                  srlw         s11, t4, a0
                  ori          t4, s2, 1631
                  bge          a0, t2, 40f
                  mulhsu       t3, s6, t3
                  slti         t0, s9, -977
35:               divw         s8, gp, s4
                  divuw        s6, a7, s10
                  remw         s8, a4, s1
                  divu         gp, a6, tp
                  andi         a7, a6, -820
40:               csrrw        zero, 0x340, s4
                  srli         ra, s10, 45
                  sraw         t0, t3, a1
                  slt          s0, a4, a0
                  div          s7, s2, s8
                  addi         s6, s8, 1997
                  slti         s5, s11, 1035
                  addw         a2, gp, t2
                  sraiw        s1, t4, 29
                  csrrwi       sp, 0x340, 29
                  srai         s6, s11, 33
                  srai         s0, s9, 53
                  xori         s0, t5, -1785
                  remu         zero, s4, a7
                  xor          t6, tp, a1
                  addiw        s4, s1, 240
                  auipc        s4, 128537
                  srlw         s1, a5, s5
                  and          s5, a7, s0
                  auipc        a2, 570324
                  fence
                  nop
                  fence.i
                  ori          a0, t3, 903
                  lui          s3, 185945
                  lui          a7, 259984
                  divuw        tp, t5, s8
                  mulhsu       gp, s2, gp
                  addw         tp, t2, a6
                  divu         t2, s3, s0
                  remu         s10, s5, t6
                  csrrci       a7, 0x340, 0
                  sraiw        s4, a4, 13
                  rem          s6, s2, s3
                  slli         t3, t2, 53
                  srli         s7, a6, 26
                  sll          s4, sp, t0
                  sltu         s4, a6, zero
                  nop
                  andi         s8, a7, 749
                  mulw         s6, s0, s8
                  bge          t4, a1, 91f
                  sub          s10, a5, sp
                  xori         t2, s1, 1008
                  auipc        s6, 136021
                  beq          t3, t1, 105f
                  csrrwi       s11, 0x340, 3
                  srliw        s7, t6, 2
                  mulhu        t6, a1, a5
                  sra          s10, s5, t4
                  csrrsi       a1, 0x340, 0
91:               sraw         s8, t3, gp
                  sltu         a3, t3, tp
                  sll          s11, sp, t6
                  csrrci       tp, 0x340, 0
                  remw         t2, tp, t4
                  nop
                  csrrci       a2, 0x340, 0
                  nop
                  add          a0, t3, gp
                  subw         s10, s2, sp
                  csrrs        s3, 0x340, a2
                  remw         a7, s6, t1
                  sraw         gp, s9, sp
                  fence
105:              addw         s8, s8, a3
                  subw         sp, t4, ra
                  beq          t5, s5, 109f
                  bne          tp, a7, 120f
109:              sraw         zero, t6, a3
                  beq          a2, a2, 127f
                  csrrs        a3, 0x340, a1
                  remu         sp, s7, a2
                  blt          s11, t5, 121f
                  remu         s8, s10, s6
                  remuw        s3, s2, gp
                  addiw        t1, s11, 839
                  add          t1, a4, zero
                  divuw        s11, s5, t0
                  srlw         s9, a0, a2
120:              slliw        t2, t5, 17
121:              srli         s10, s4, 23
                  and          t4, a5, t4
                  divuw        s4, tp, s0
                  andi         s9, zero, -1881
                  srl          sp, a5, s5
                  xor          a1, a6, t6
127:              bge          t0, s1, 144f
                  mul          s1, s11, t6
                  sltiu        s11, s9, 856
                  slti         a4, gp, 873
                  divu         a0, s6, s9
                  sub          s5, a4, s2
                  divu         tp, zero, t3
                  addi         zero, t2, -346
                  or           ra, a4, sp
                  slliw        s11, s8, 9
                  bne          a1, s5, 142f
                  auipc        s9, 865088
                  slli         s9, a4, 44
                  blt          t6, a7, 160f
                  beq          s1, t0, 151f
142:              addw         s5, s8, s0
                  nop
144:              andi         gp, a5, 1275
                  slt          a0, s9, s7
                  mulhsu       t3, gp, t3
                  bne          s7, a5, 166f
                  ori          a4, s10, 484
                  fence.i
                  nop
151:              sll          a1, s1, t0
                  .4byte 0x00100073 # ebreak
                  or           s11, s5, s6
                  ori          a0, a1, -932
                  add          gp, s4, s5
                  slti         s5, s4, 540
                  sltu         ra, ra, s6
                  remuw        a3, gp, a4
                  remu         a4, t2, a6
160:              srliw        s6, t0, 13
                  subw         zero, a3, a4
                  mulhsu       t3, t0, s6
                  slt          a0, t1, t5
                  beq          t5, zero, 170f
                  subw         s2, ra, t6
166:              bltu         a2, s5, 167f
167:              srlw         s1, s4, zero
                  divuw        s8, s4, s7
                  slt          tp, tp, t0
170:              srlw         s9, t2, s4
                  xori         s0, s4, 759
                  sra          t4, sp, s1
                  bne          s5, t1, 177f
                  slli         t4, s8, 33
                  fence
                  remu         gp, s3, s1
177:              mulh         s10, zero, s1
                  slliw        t4, tp, 16
                  slt          s7, t1, s4
                  rem          s0, t2, a0
                  csrrc        s0, 0x340, a5
                  xor          sp, s6, a5
                  subw         s7, t0, s3
                  addi         a4, a2, 148
                  slli         tp, t4, 55
                  beq          s3, a1, 192f
                  slli         s4, s5, 57
                  sltu         t1, s9, a0
                  slli         t0, s2, 6
                  divu         s4, t3, t0
                  sltu         t6, s3, sp
192:              lui          s10, 225097
                  csrrwi       t6, 0x340, 31
                  mulhu        a1, a5, s2
                  divw         s11, a1, s0
                  divu         s1, s3, t5
                  fence.i
                  ori          s7, t0, 497
                  lui          a0, 561489
                  xori         zero, t3, 1885
                  mulh         t6, a3, s5
                  divw         t4, s3, s1
                  xor          t3, a2, t0
                  csrrc        t3, 0x340, a4
                  mulw         ra, s8, a3
                  sraw         t2, a7, gp
                  .4byte 0x00100073 # ebreak
                  remu         a0, a1, s8
                  sra          a7, tp, a5
                  csrrwi       s8, 0x340, 16
                  remuw        ra, t4, a2
                  mulhsu       s1, ra, zero
                  sraiw        s1, t2, 5
                  srlw         t1, s11, t2
                  remuw        s0, s2, a2
                  or           s0, s4, s8
                  nop
                  .4byte 0x00100073 # ebreak
                  addw         s5, s7, t5
                  and          s2, zero, t1
                  addi         s2, s9, 241
                  addiw        a2, t2, -53
                  sub          s11, t4, a6
                  bne          s4, zero, 226f
                  srli         zero, s2, 52
226:              srlw         s10, s0, s5
                  fence
                  rem          ra, t0, a0
                  addi         t2, gp, -1209
                  remuw        zero, ra, t6
                  and          tp, sp, t4
                  divuw        s3, t1, a5
                  fence
                  xori         t2, s11, -477
                  divu         a1, a2, a1
                  sllw         a7, t6, s0
                  xori         s10, a6, -264
                  csrrs        a4, 0x340, t1
                  beq          s9, s1, 249f
                  ori          s9, s9, 866
                  srlw         ra, t3, s2
                  bge          a0, a2, 249f
                  csrrci       s7, 0x340, 0
                  fence
                  fence.i
                  sllw         t6, s2, t6
                  addiw        t2, s2, 396
                  fence
249:              lui          s3, 31501
                  rem          s6, a2, sp
                  srli         a3, gp, 39
                  add          s8, gp, a3
                  remuw        a1, s11, s5
                  sltiu        sp, ra, -1663
                  divu         a1, ra, s10
                  divu         s3, t4, zero
                  beq          t0, s6, 259f
                  srliw        s7, tp, 23
259:              lui          s1, 707542
                  sraiw        t1, s2, 23
                  addiw        s8, tp, -327
                  mulhsu       a7, s10, a3
                  sra          s2, t4, tp
                  remu         s1, s6, ra
                  srlw         t0, tp, t5
                  bne          s2, sp, 270f
                  addi         s3, t3, 1596
                  xor          s2, t0, t3
                  slliw        gp, t1, 24
270:              divw         sp, ra, s4
                  blt          a6, s1, 288f
                  addi         s4, t6, -394
                  slti         t4, a2, -944
                  subw         a4, tp, s9
                  fence.i
                  csrrsi       a2, 0x340, 0
                  sraw         gp, t0, a6
                  mulhsu       ra, t5, a0
                  andi         s2, s11, 1400
                  bltu         ra, s1, 290f
                  nop
                  beq          a1, sp, 296f
                  subw         t1, tp, s5
                  addw         zero, t1, s8
                  slliw        t3, s3, 11
                  srl          tp, t5, a3
                  fence
288:              sllw         s3, s10, s9
                  slli         a0, s8, 60
290:              add          s0, t3, ra
                  and          tp, a2, t5
                  add          ra, gp, t4
                  lui          a7, 480446
                  mulhsu       s11, s11, a2
                  slliw        tp, t2, 2
296:              xori         t0, s8, -1081
                  bge          t4, a7, 309f
                  divu         t0, s10, s2
                  fence
                  sub          s3, zero, t2
                  lui          a3, 195003
                  bge          s1, a5, 306f
                  remu         a1, a0, sp
                  divw         s5, s7, s6
                  ori          a0, a1, -631
306:              fence
                  addiw        s6, t4, -1888
                  add          s5, a7, t0
309:              sraiw        t0, t3, 4
                  srai         a2, s6, 37
                  csrrsi       s11, 0x340, 17
                  sub          ra, t0, s11
                  csrrci       s10, 0x340, 0
                  or           t6, t5, s9
                  mulh         t4, s6, s7
                  divw         t2, a4, s10
                  sll          s1, tp, t4
                  subw         s4, t4, a2
                  rem          s5, zero, s1
                  fence.i
                  and          s9, s4, s3
                  srliw        t6, s9, 4
                  sraw         s6, s5, zero
                  csrrsi       ra, 0x340, 0
                  csrrs        a4, 0x340, t3
                  slliw        s7, t5, 4
                  remu         s6, a4, s6
                  remu         a4, s8, s3
                  and          t3, s1, s1
                  bgeu         a5, tp, 344f
                  bgeu         s0, s8, 351f
                  csrrsi       zero, 0x340, 8
                  addiw        a4, zero, 1484
                  remu         a0, s4, a4
                  and          tp, gp, tp
                  blt          t6, t5, 348f
                  ori          a1, t1, -699
                  fence.i
                  srli         zero, s4, 19
                  lui          t0, 123681
                  sll          s9, s8, s6
                  fence.i
                  auipc        a1, 483354
344:              sraw         sp, a5, s0
                  bltu         s7, a5, 349f
                  remw         s2, s0, s3
                  addiw        t0, s5, -1479
348:              .4byte 0x00100073 # ebreak
349:              slti         gp, t2, -302
                  csrrci       tp, 0x340, 0
351:              sraiw        s8, s9, 0
                  lui          a7, 783500
                  bne          s0, a5, 370f
                  srliw        t3, a0, 13
                  ori          s7, s6, -181
                  remuw        a4, a2, ra
                  divu         a1, t6, t0
                  .4byte 0x00100073 # ebreak
                  slliw        a3, s5, 27
                  srli         a2, t1, 17
                  srl          s8, a1, s8
                  xori         a3, s6, 1474
                  csrrsi       s6, 0x340, 0
                  xori         t6, a4, 36
                  divu         a0, t6, a2
                  csrrs        t0, 0x340, t1
                  sltu         s3, s8, s0
                  addiw        gp, a6, -400
                  sltiu        a0, t2, 481
370:              slti         s10, s9, -1460
                  addiw        t1, zero, -1124
                  sra          s0, t4, tp
                  ori          s0, s6, 624
                  divuw        s5, s2, s2
                  addiw        t0, gp, -1348
                  mul          s6, t2, zero
                  sra          a3, s8, a0
                  slti         sp, t5, 374
                  sra          s11, t4, s3
                  divuw        s0, a5, tp
                  srl          a7, s2, gp
                  mul          s11, s9, a7
                  .4byte 0x00100073 # ebreak
                  add          s10, t0, t6
                  srliw        s1, t4, 28
                  addw         s11, a6, t5
                  bge          a7, gp, 389f
                  and          s10, ra, t6
389:              addi         s7, a5, 1737
                  csrrs        a4, 0x340, t1
                  blt          ra, s1, 401f
                  csrrs        zero, 0x340, s2
                  sraw         a1, s0, t3
                  nop
                  sllw         s5, a7, s8
                  mulhsu       ra, s5, t5
                  mulh         tp, zero, t5
                  mulh         t2, s9, t5
                  beq          t3, s3, 413f
                  csrrw        s11, 0x340, s2
401:              or           t2, s0, tp
                  divw         a4, s9, s9
                  srliw        s5, t2, 0
                  bgeu         t2, zero, 412f
                  srlw         a2, s2, t3
                  sraiw        tp, s10, 1
                  fence
                  ori          s10, s10, -376
                  or           t4, t2, s3
                  add          s7, s6, s2
                  sub          s5, a5, gp
412:              beq          a6, s0, 429f
413:              sra          a3, ra, t6
                  srlw         gp, s7, s11
                  addi         t2, s3, -380
                  and          a1, t5, a2
                  mulhsu       sp, s5, a4
                  remuw        a1, s3, s2
                  auipc        ra, 245015
                  srl          s1, t2, t5
                  remu         t3, s1, tp
                  addw         zero, s1, sp
                  bne          t1, t0, 433f
                  lui          a3, 194609
                  srliw        tp, a0, 6
                  addw         s4, a5, s0
                  srl          tp, t4, t6
                  fence.i
429:              auipc        ra, 381479
                  csrrw        zero, 0x340, s1
                  nop
                  csrrci       t4, 0x340, 27
433:              addw         s5, s1, a3
                  srli         a1, s5, 27
                  bgeu         s9, ra, 452f
                  srl          a7, s6, t4
                  sltu         t0, s1, s6
                  andi         s10, s11, -13
                  sra          zero, a7, gp
                  slt          s10, t4, a2
                  and          s10, s3, s0
                  divuw        a4, s10, ra
                  divu         a1, t5, t6
                  csrrci       s7, 0x340, 9
                  sllw         a4, t4, tp
                  sraw         s3, s5, s7
                  addw         gp, a6, s10
                  srl          s10, a1, s10
                  rem          ra, s10, s10
                  lui          s7, 193830
                  csrrc        s11, 0x340, t2
452:              blt          a3, s3, 461f
                  csrrw        a0, 0x340, a2
                  slliw        gp, a3, 7
                  remw         s1, a7, ra
                  slti         a7, s2, 1599
                  blt          s7, t0, 464f
                  div          s8, t5, s1
                  divuw        t2, a1, t2
                  .4byte 0x00100073 # ebreak
461:              bgeu         s7, s10, 467f
                  subw         a4, s9, a3
                  or           s4, s2, sp
464:              bne          t0, gp, 483f
                  bne          s11, ra, 467f
                  bne          ra, s2, 476f
467:              ori          s0, zero, -1483
                  divw         tp, ra, t1
                  csrrsi       s5, 0x340, 0
                  add          a0, gp, t1
                  addw         a4, a4, a6
                  sllw         t2, t2, t2
                  csrrc        gp, 0x340, a5
                  mulhsu       s11, s10, s8
                  divw         a3, sp, tp
476:              srl          s5, s3, t2
                  andi         t1, s8, -311
                  remw         t0, a3, tp
                  sltiu        s1, t2, 1080
                  srl          a1, a7, sp
                  rem          t4, t4, s2
                  auipc        a7, 246919
483:              .4byte 0x00100073 # ebreak
                  add          a4, a0, zero
                  srliw        t1, a5, 19
                  divuw        zero, zero, a1
                  sub          t6, gp, zero
                  divu         t4, t1, a5
                  sll          s9, s8, s7
                  slt          a4, a5, s2
                  srlw         t6, s6, s10
                  addi         sp, s4, -1974
                  slliw        s5, s6, 14
                  bgeu         zero, s7, 502f
                  sraw         s5, t0, a4
                  sltu         t0, s7, s6
                  auipc        s7, 506711
                  bge          s0, sp, 500f
                  sraiw        sp, a2, 5
500:              csrrwi       a4, 0x340, 25
                  srl          gp, a4, t4
502:              mul          s8, s9, t2
                  csrrs        a2, 0x340, gp
                  csrrwi       t1, 0x340, 0
                  sll          s7, t5, s2
                  csrrc        s4, 0x340, ra
                  mulh         s6, a5, sp
                  sllw         sp, t2, s5
                  divuw        a0, a7, t5
                  slliw        t3, s4, 28
                  mulw         s10, s7, tp
                  csrrs        s0, 0x340, zero
                  bne          zero, a6, 523f
                  .4byte 0x00100073 # ebreak
                  auipc        a2, 685188
                  csrrw        ra, 0x340, ra
                  mulw         tp, s5, sp
                  addi         a0, s5, -973
                  auipc        s9, 1022301
                  divu         a4, s11, s4
                  mulh         s8, t0, a5
                  sra          t6, t1, a1
523:              bge          a0, a6, 528f
                  bgeu         a0, s7, 534f
                  xor          s11, t4, s5
                  mul          sp, t5, s3
                  bltu         a3, s8, 533f
528:              csrrsi       sp, 0x340, 0
                  slt          s8, a3, s8
                  remuw        t3, s1, t3
                  sltu         t2, s11, sp
                  mulh         s7, a0, s2
533:              mulhu        t3, tp, s4
534:              mulh         s4, s3, a6
                  lui          a1, 321826
                  sraw         t1, t3, s7
                  rem          t0, ra, s9
                  addiw        a7, s4, 741
                  rem          s6, t2, t2
                  mul          s3, a5, s3
                  remw         a3, s11, sp
                  addw         a4, s9, s3
                  andi         a1, s8, 1120
                  lui          t3, 635621
                  xor          a1, a6, s7
                  xor          s9, t6, a3
                  csrrw        s10, 0x340, gp
                  sraiw        s4, t1, 25
                  mulw         a4, s1, s11
                  and          t0, s9, s5
                  srliw        t4, s5, 6
                  remw         t4, a3, a7
                  srli         s7, t1, 26
                  xor          s10, a5, a0
                  sub          t0, a7, a0
                  or           s4, a0, t5
                  auipc        s0, 126506
                  remuw        sp, s7, t1
                  mulhu        t1, s2, a0
                  addw         s9, s2, t3
                  srliw        a2, ra, 20
                  remw         s2, s11, a5
                  bne          a6, s10, 577f
                  sll          tp, t3, a7
                  sllw         gp, a4, a0
                  remuw        a2, s1, s6
                  blt          s8, a7, 568f
568:              csrrci       sp, 0x340, 4
                  or           s5, t5, t4
                  sll          sp, s1, s0
                  mulh         a2, t1, a0
                  auipc        zero, 918778
                  fence
                  and          s11, s0, s5
                  sll          tp, s6, s5
                  sllw         sp, s2, s0
577:              mulw         s3, s1, t1
                  sll          t4, s3, a2
                  sraw         tp, s7, s0
                  beq          t6, s9, 584f
                  csrrc        s10, 0x340, t0
                  rem          a7, a0, a6
                  csrrs        s11, 0x340, s1
584:              bgeu         s8, t1, 588f
                  beq          t4, s7, 590f
                  srliw        s4, ra, 29
                  mulhu        ra, gp, zero
588:              addw         s5, a5, a3
                  sltu         s2, ra, s6
590:              srliw        s2, t5, 31
                  la           gp, region_0+1545 #start riscv_hazard_instr_stream_12
                  remu         a2, zero, a4
                  divuw        zero, a4, t4
                  lhu          s0, -7(gp)
                  lui          zero, 8720
                  csrrwi       zero, 0x340, 16
                  lbu          s4, 14(gp)
                  rem          s0, zero, a4
                  fence.i
                  slt          t4, a2, zero
                  ld           t4, -9(gp)
                  lw           s0, 3(gp)
                  csrrs        s0, 0x340, zero
                  lui          s4, 616673
                  lbu          s0, -14(gp)
                  lb           t4, -4(gp)
                  lbu          a2, -5(gp)
                  lbu          zero, -4(gp)
                  lbu          a4, -6(gp)
                  lb           s4, 12(gp)
                  sb           zero, 12(gp)
                  addw         s4, s4, a2
                  lbu          zero, 0(gp)
                  lbu          a2, -4(gp)
                  lb           t4, -6(gp)
                  sb           s0, 3(gp) #end riscv_hazard_instr_stream_12
                  add          a1, a1, t4
                  xor          s11, t1, a3
                  sltu         s1, ra, s8
                  addi         s4, t4, 1170
                  rem          a2, t4, s0
                  srliw        s4, s8, 13
                  slliw        zero, gp, 29
                  mulw         t0, t6, s3
                  or           s10, a2, s10
                  sraiw        t0, t3, 27
                  csrrsi       ra, 0x340, 28
                  la           s3, region_1+1255 #start riscv_hazard_instr_stream_10
                  lhu          t0, -799(s3)
                  div          s0, s10, zero
                  lwu          s10, -991(s3)
                  sltu         s10, t0, zero
                  lbu          s7, -175(s3)
                  divu         s7, t0, zero
                  lb           zero, 552(s3)
                  lb           zero, 710(s3)
                  mulh         t0, t0, t0
                  slt          s0, gp, gp
                  lbu          t0, 400(s3)
                  lbu          t0, -1079(s3)
                  xori         s7, gp, 543
                  csrrs        s0, 0x340, t0
                  lb           s10, -895(s3)
                  sw           gp, -999(s3)
                  divu         s0, gp, s10
                  divw         s7, s0, s7
                  sraiw        gp, s0, 16
                  remw         zero, zero, zero
                  sb           s7, -173(s3)
                  lbu          s0, 160(s3)
                  sh           gp, 495(s3)
                  lh           s7, 219(s3)
                  sw           zero, -99(s3)
                  sb           s10, -348(s3)
                  sb           s7, -628(s3)
                  lb           s10, -955(s3)
                  and          zero, zero, s7
                  sub          s0, zero, zero
                  andi         zero, s7, -1493
                  lh           s0, 267(s3)
                  sra          s10, s0, s7
                  lhu          s10, -971(s3)
                  sb           t0, -172(s3)
                  sh           s7, -865(s3)
                  sb           s10, 35(s3)
                  add          t0, t0, t0
                  lb           s10, -824(s3)
                  lbu          s0, 528(s3)
                  lhu          gp, 565(s3)
                  lhu          s7, 179(s3)
                  divu         s10, s0, t0
                  sll          gp, s0, s10
                  lb           s10, -509(s3)
                  csrrc        zero, 0x340, s10
                  remw         zero, gp, t0
                  sh           s0, 163(s3)
                  sw           zero, -147(s3) #end riscv_hazard_instr_stream_10
                  srl          a7, a5, s11
                  slliw        a2, a3, 21
                  mulw         a7, sp, sp
                  sraw         a0, t0, zero
                  bltu         s7, a1, 618f
                  addi         a4, a4, -1036
                  divuw        t0, s4, s11
                  fence.i
                  mul          a7, t6, t5
                  mulw         a3, zero, t0
                  remuw        s9, a1, s9
                  slti         s10, s10, -990
                  ori          s3, s5, 1978
                  fence.i
                  auipc        s3, 719986
                  srl          a4, a6, t4
618:              sltu         s3, t0, t4
                  slti         s5, t5, -150
                  rem          t3, s5, s10
                  sltu         t4, a4, a3
                  sub          s9, zero, a3
                  remu         t4, s11, a3
                  srlw         s0, a1, t0
                  xor          a1, a7, s2
                  sraw         s2, s3, s5
                  sltiu        a1, t3, -718
                  sub          tp, t1, a3
                  remw         a3, t6, a7
                  lui          sp, 594803
                  subw         a7, s1, s10
                  ori          t6, a0, -383
                  or           a4, a3, a3
                  srai         t0, sp, 35
                  xori         tp, t0, 1365
                  mulh         tp, s3, a1
                  mulhsu       s3, a4, s3
                  bgeu         a5, a6, 658f
                  div          gp, s3, s4
                  divu         t2, a5, s9
                  csrrs        s1, 0x340, t2
                  sraw         s8, t3, a5
                  srai         a1, s1, 43
                  remw         s6, t3, a3
                  addw         t2, s9, a3
                  bne          a4, t2, 648f
                  lui          s2, 814285
648:              blt          a0, a5, 665f
                  ori          s11, a5, 720
                  subw         gp, a4, s3
                  csrrci       s9, 0x340, 31
                  addi         a4, tp, 568
                  bltu         s9, s9, 663f
                  subw         s1, ra, s4
                  xori         s4, a7, -1072
                  ori          s2, s8, -1741
                  sltu         s7, s0, s11
658:              add          a1, t4, t1
                  xor          s3, t5, s8
                  sub          t4, t4, t0
                  slli         gp, t3, 29
                  bgeu         t0, s5, 674f
663:              beq          ra, s10, 671f
                  divw         s7, ra, s0
665:              fence
                  csrrwi       t0, 0x340, 18
                  srai         t1, ra, 29
                  divw         s5, zero, s7
                  mulh         t0, s2, a1
                  csrrsi       s5, 0x340, 14
671:              subw         a4, a0, s8
                  mulhsu       s1, sp, s1
                  or           sp, s2, s11
674:              subw         a7, gp, t3
                  fence.i
                  lui          a3, 747068
                  mulhu        t2, t2, t6
                  remw         s2, t5, sp
                  sltu         a7, a0, s4
                  divw         s3, a7, a1
                  csrrci       a1, 0x340, 0
                  csrrsi       t3, 0x340, 0
                  add          ra, t1, tp
                  srai         a2, s5, 10
                  mulhu        t3, sp, a6
                  sub          s10, zero, t0
                  beq          t5, s5, 696f
                  div          s0, t3, ra
                  lui          s10, 337448
                  srli         a1, s9, 52
                  divu         tp, s6, s4
                  sraw         s6, s8, a4
                  sltu         s2, s7, s5
                  srai         s4, a6, 18
                  srai         t4, a1, 60
696:              sub          a2, s1, sp
                  srlw         a1, t0, t6
                  mulw         s2, a2, gp
                  slti         s5, t3, 327
                  fence.i
                  lui          a7, 452723
                  blt          t6, s3, 704f
                  sltu         a0, t6, a5
704:              remu         gp, s2, t3
                  mulhu        t6, s4, s6
                  or           zero, t4, a7
                  srliw        s9, a1, 26
                  srliw        a0, s3, 11
                  beq          s9, s10, 726f
                  srlw         s9, a7, a0
                  srliw        a3, a4, 15
                  beq          s4, sp, 716f
                  addi         s2, a5, -687
                  beq          t4, a6, 726f
                  ori          t4, s2, -1068
716:              .4byte 0x00100073 # ebreak
                  fence
                  csrrwi       t0, 0x340, 17
                  remuw        s10, s11, t2
                  csrrs        a4, 0x340, s5
                  ori          tp, a4, -1932
                  sraw         s3, s3, s0
                  bge          a6, t1, 729f
                  mulh         s6, s8, t0
                  andi         a7, s11, 774
726:              sraw         s2, s8, ra
                  srl          ra, s8, s8
                  sub          a0, t2, a4
729:              bgeu         s10, s8, 743f
                  srli         s4, s10, 0
                  fence.i
                  xor          s7, s3, t0
                  slt          tp, tp, ra
                  rem          s1, s6, a0
                  slli         s10, a6, 2
                  slli         tp, a3, 20
                  subw         t4, s3, t4
                  srl          t0, t6, s11
                  srlw         s7, ra, t0
                  srlw         zero, s11, t5
                  srliw        t3, a2, 17
                  addw         s11, t3, s9
743:              fence
                  xor          a7, s11, a3
                  ori          t1, a4, 1154
                  rem          gp, sp, t2
                  srl          a3, s4, t4
                  sll          s10, ra, ra
                  beq          s7, t1, 759f
                  sra          ra, s0, ra
                  div          s0, ra, t2
                  bgeu         s11, a5, 756f
                  divuw        s5, s6, s7
                  mulh         s7, s3, s8
                  auipc        sp, 72679
756:              div          s4, s4, s1
                  csrrc        s11, 0x340, a2
                  sll          t1, sp, t1
759:              lui          s2, 753746
                  sltiu        t6, s10, -1013
                  sra          s6, t5, s2
                  div          a7, t0, a3
                  sraiw        gp, s4, 2
sub_1_20:         jal          t1, 2f
0:                jal          t1, 17f
1:                jal          ra, 6f
2:                jal          ra, 15f
3:                jal          s11, 4f
4:                jal          ra, 0b
5:                jal          ra, 11f
6:                jal          ra, 12f
7:                jal          t1, 5b
8:                jal          ra, 14f
9:                jal          ra, 8b
10:               jal          gp, 16f
11:               jal          tp, 1b
12:               jal          ra, 13f
13:               jal          s1, 19f
14:               jal          t0, 3b
15:               jal          t1, 9b
16:               jal          t1, 18f
17:               jal          ra, 10b
18:               jal          s10, 7b
19:               andi         a3, s9, 147
                  sllw         s6, a0, s7
                  bltu         ra, t3, 769f
                  lui          s11, 361062
                  addiw        t2, a1, 2016
                  xori         a2, s7, -1270
769:              mul          s7, t6, gp
                  beq          t0, ra, 787f
                  csrrci       s0, 0x340, 0
                  addi         tp, sp, -781
                  fence
                  bltu         a7, t1, 779f
                  csrrsi       a3, 0x340, 30
                  remu         a0, s8, s0
                  fence.i
                  beq          a0, s4, 783f
779:              xor          s9, s3, s3
                  sraiw        s6, a3, 2
                  slt          s3, s2, a3
                  mulhu        s7, t5, s0
783:              .4byte 0x00100073 # ebreak
                  mul          zero, tp, sp
                  srliw        gp, s4, 12
                  auipc        ra, 277514
787:              bne          t0, t0, 789f
                  lui          s10, 611512
789:              .4byte 0x00100073 # ebreak
                  mul          t6, s10, t3
                  addiw        a7, a3, -342
                  srliw        s3, a2, 13
                  csrrwi       t2, 0x340, 4
                  divw         a3, a0, s10
                  sltiu        s0, t5, 1710
                  sll          ra, a2, s10
                  addw         gp, t1, zero
                  srliw        ra, s9, 10
                  bltu         s1, a6, 809f
                  divuw        s9, s11, a1
                  sllw         t4, gp, ra
                  mulhsu       t3, a7, s1
                  csrrci       a0, 0x340, 25
                  remw         sp, a2, s10
                  addi         t1, s10, 1404
                  remuw        s0, s2, t4
                  sraiw        gp, s3, 16
                  rem          a1, zero, s6
809:              bltu         tp, a7, 810f
810:              bge          tp, s7, 818f
                  xor          t0, sp, a4
                  srai         s2, s0, 62
                  xor          s0, t4, s1
                  bge          s4, s4, 834f
                  sra          ra, s7, a4
                  beq          zero, s8, 822f
                  addiw        a1, a0, 890
818:              slli         ra, t4, 11
                  .4byte 0x00100073 # ebreak
                  remw         ra, a0, a5
                  remw         s8, a3, s11
822:              xori         t4, s3, -808
                  csrrw        s7, 0x340, tp
                  bgeu         a2, s6, 838f
                  rem          s5, sp, ra
                  andi         gp, sp, -81
                  sub          ra, t6, s5
                  addi         t4, a2, 1682
                  csrrw        a4, 0x340, s11
                  csrrwi       s7, 0x340, 17
                  divuw        s6, t5, a4
                  slt          a1, tp, t3
                  rem          t6, t4, a1
834:              sra          sp, t2, t0
                  div          s1, s10, s5
                  mul          s9, a2, s0
                  xori         t4, a3, -655
838:              add          a7, a2, a5
                  blt          t5, s3, 849f
                  srl          gp, a7, a3
                  slli         s0, s6, 39
                  xor          s9, a2, t1
                  fence
                  lui          s11, 197441
                  srl          s6, s1, a0
                  bne          s11, t4, 865f
                  sll          t2, a1, a4
                  csrrci       s0, 0x340, 0
849:              xori         s1, a3, -1553
                  sraw         s1, a7, s9
                  mul          s3, s1, a3
                  addiw        s2, t0, -436
                  srliw        s5, s8, 23
                  sra          t4, s4, t2
                  xor          s5, s8, s1
                  sraiw        a3, sp, 27
                  mulhu        t0, s9, s8
                  mul          s9, t0, s4
                  mul          t6, t1, a2
                  srl          t1, t2, t5
                  csrrs        s5, 0x340, s8
                  sltu         t1, a1, s9
                  xor          ra, t2, t6
                  bge          a7, s10, 884f
865:              sltu         s5, s2, s4
                  blt          t5, s4, 873f
                  sraw         a3, sp, s6
                  remw         s11, s7, a4
                  slt          s6, a2, t2
                  or           a1, s9, zero
                  slliw        s6, zero, 22
                  addw         a3, a7, s5
873:              sltiu        s11, ra, -1471
                  rem          a1, a1, s10
                  sraiw        zero, t4, 29
                  slli         zero, s4, 4
                  beq          s1, s4, 887f
                  sub          s1, sp, a7
                  remw         t6, s9, s2
                  divw         s4, ra, t1
                  addi         t0, s11, 1752
                  divu         zero, s8, t1
                  sraw         s3, s11, s0
884:              bne          gp, a7, 886f
                  sra          a0, a5, a4
886:              csrrc        t6, 0x340, a2
887:              fence.i
                  addiw        s8, a6, 815
                  sltu         s4, t6, t4
                  beq          s9, s4, 909f
                  nop
                  andi         a1, s8, 1971
                  srli         t4, sp, 19
                  sraw         s4, s1, t5
                  rem          s7, t5, a0
                  .4byte 0x00100073 # ebreak
                  lui          s1, 944146
                  divw         tp, t3, a7
                  sltiu        s4, t6, 1270
                  sltu         s4, s6, a6
                  remw         s6, s2, s1
                  slli         s9, t6, 20
                  csrrci       s8, 0x340, 24
                  csrrsi       s8, 0x340, 0
                  csrrwi       t4, 0x340, 19
                  csrrc        s10, 0x340, tp
                  bge          t5, t2, 913f
                  remu         ra, s7, a3
909:              mulhsu       s3, a2, a1
                  srai         a1, t0, 60
                  csrrci       s8, 0x340, 0
                  fence.i
913:              sll          ra, t0, t1
                  bltu         zero, t0, 924f
                  slt          s4, s0, s11
                  remu         a0, zero, t1
                  csrrci       s3, 0x340, 15
                  slti         a4, t1, 1193
                  bltu         a5, a5, 936f
                  sll          tp, t1, s2
                  sraiw        sp, t6, 10
                  slt          s0, t2, t1
                  sltiu        s0, s11, 1509
924:              addiw        s1, t1, 1958
                  divu         s5, gp, zero
                  ori          s9, a1, 1300
                  sraiw        tp, tp, 10
                  sraw         s8, gp, s5
                  rem          s4, t4, a4
                  sub          a7, a2, s6
                  divuw        a0, t6, a1
                  mulhu        t1, ra, a1
                  mulhu        t6, a3, a1
                  lui          ra, 993913
                  remuw        t4, t6, t4
936:              mulw         ra, t1, gp
                  nop
                  sltu         gp, s0, s2
                  srlw         sp, sp, a0
                  la           t2, region_1+1100 #start load_store_instr_stream_0
                  la           a0, region_0+811 #start load_store_instr_stream_1
                  sb           s4, -725(a0)
                  lbu          gp, -2(t2)
                  lb           t4, -526(a0)
                  sb           a7, -10(t2)
                  lbu          a2, 94(a0)
                  lb           a1, 7(t2)
                  lw           s4, 117(a0)
                  sb           a3, 4(t2)
                  lb           t4, 8(t2)
                  lb           s3, 13(t2)
                  lbu          s10, 963(a0)
                  lw           s7, 16(t2)
                  sh           a7, -9(a0)
                  sb           zero, -606(a0) #end load_store_instr_stream_1
                  lbu          a7, -16(t2) #end load_store_instr_stream_0
                  div          a0, s7, s6
                  sltu         t4, zero, t6
                  bne          s7, t4, 952f
                  addiw        a1, s9, 926
                  subw         s9, sp, sp
                  auipc        s4, 767387
                  bge          t2, zero, 963f
                  fence.i
                  bgeu         t6, gp, 954f
                  bge          s10, tp, 959f
                  div          s7, s2, t0
                  remuw        a1, tp, a2
952:              div          a2, s4, a7
                  nop
954:              remuw        a4, s8, s0
                  srli         tp, t2, 2
                  sra          s0, s8, s7
                  sra          gp, s7, t6
                  mulhsu       gp, t5, a3
sub_1_23:         jal          t1, 19f
0:                jal          ra, 24f
1:                jal          ra, 23f
2:                jal          t0, 15f
3:                jal          a1, 11f
4:                jal          ra, 13f
5:                jal          ra, 4b
6:                jal          ra, 26f
7:                jal          ra, 5b
8:                jal          ra, 9f
9:                jal          ra, 10f
10:               jal          a3, 12f
11:               jal          ra, 17f
12:               jal          ra, 21f
13:               jal          ra, 18f
14:               jal          ra, 2b
15:               jal          t1, 20f
16:               jal          ra, 0b
17:               jal          ra, 1b
18:               jal          ra, 14b
19:               jal          ra, 6b
20:               jal          ra, 25f
21:               jal          ra, 22f
22:               jal          ra, 3b
23:               jal          ra, 27f
24:               jal          ra, 7b
25:               jal          ra, 8b
26:               jal          t1, 16b
27:               sra          a3, s5, a2
959:              srliw        s1, tp, 26
                  csrrci       s8, 0x340, 14
                  csrrs        a4, 0x340, s10
                  slt          t2, zero, t5
963:              or           a7, t3, t6
                  srlw         t0, s3, tp
                  lui          t1, 736703
                  sraiw        a0, tp, 18
                  csrrci       s2, 0x340, 3
                  lui          tp, 923459
                  div          gp, t1, zero
                  blt          s0, t4, 978f
                  beq          a4, t4, 973f
                  addw         a7, t6, s11
973:              addi         s0, a5, -580
                  sll          s4, t3, s2
                  mulhsu       a1, s7, s11
                  divuw        a3, s0, sp
                  sltiu        tp, s9, -1735
978:              lui          s10, 877817
                  xori         s6, zero, 973
                  blt          a0, s5, 985f
                  csrrw        a0, 0x340, gp
                  fence.i
                  bne          s9, s10, 985f
                  sub          t3, a1, t0
985:              remu         a7, s9, s1
                  fence
                  csrrsi       a0, 0x340, 0
                  lui          s8, 119260
                  sraw         t1, s10, gp
                  bgeu         s3, s6, 1002f
                  sub          s1, a2, t3
                  bge          a4, t2, 1002f
                  sraiw        a1, t6, 10
                  bltu         s1, s9, 1014f
                  slt          t0, a0, s7
                  blt          sp, t3, 1000f
                  csrrsi       t2, 0x340, 15
                  slt          s4, a0, a1
                  and          a3, a5, a2
1000:             addiw        s5, a2, 1294
                  bne          gp, a4, 1021f
1002:             slliw        tp, s11, 3
                  blt          t4, a5, 1012f
                  bgeu         s5, s3, 1008f
                  bne          s4, s6, 1009f
                  rem          s4, a1, s3
                  sltu         ra, s0, s10
1008:             divuw        a1, a2, s6
1009:             nop
                  add          t1, t5, s7
                  xor          tp, s9, s0
1012:             add          a4, t0, s11
                  sltiu        t2, a7, -935
1014:             srl          s6, a1, s7
                  slliw        t0, gp, 4
                  nop
                  sraw         t3, s1, t2
                  fence.i
                  mulw         gp, t1, s5
                  lui          t2, 820073
1021:             and          sp, t4, gp
                  srlw         s6, t1, t2
                  csrrwi       ra, 0x340, 21
                  blt          s6, tp, 1025f
1025:             divw         ra, a0, a1
                  addw         zero, zero, s3
                  xor          s7, t2, s10
                  srlw         t6, sp, t6
                  blt          s6, ra, 1039f
                  nop
                  ori          s3, s3, -94
                  mulhsu       t6, a3, a6
                  mul          gp, s2, s6
                  sraiw        s8, tp, 3
                  divuw        t4, s10, a6
                  slliw        a2, a2, 4
                  ori          a7, a2, 280
                  fence
1039:             bgeu         s8, t1, 1044f
                  addi         s9, t2, -1973
                  slti         zero, zero, 1960
                  csrrs        s6, 0x340, t1
                  and          s11, s1, zero
1044:             slliw        sp, a6, 19
                  beq          s10, s4, 1059f
                  sll          a4, s10, a6
                  mulw         s6, a5, s7
                  mulhu        tp, a1, s8
                  subw         ra, s1, s5
                  blt          tp, t0, 1062f
                  csrrw        tp, 0x340, zero
                  lui          t1, 324007
                  .4byte 0x00100073 # ebreak
                  mul          s10, s10, s1
                  csrrwi       s3, 0x340, 31
                  add          sp, s7, s7
                  andi         t2, s0, -1714
                  sub          zero, zero, t4
1059:             addw         t6, sp, ra
                  mul          s4, zero, s7
                  srliw        t0, t4, 24
1062:             addi         s9, gp, -607
                  sub          s10, t1, t1
                  sllw         a4, a3, a3
                  divu         s1, s11, s5
                  srai         s5, tp, 50
                  div          a0, t1, sp
                  bltu         t2, a1, 1075f
                  csrrw        s11, 0x340, a5
                  remw         s2, tp, t3
                  nop
                  srlw         zero, a1, s6
                  .4byte 0x00100073 # ebreak
                  srl          t4, s7, s4
1075:             csrrc        s3, 0x340, t2
                  slli         s8, a1, 45
                  nop
                  xor          s11, s0, s2
                  mul          s7, a3, t0
                  bltu         s0, s10, 1088f
                  subw         zero, tp, a5
                  mulw         s2, s10, s2
                  divu         s9, zero, s7
                  mulh         t4, t3, a1
                  ori          a7, s8, 235
                  csrrc        s9, 0x340, tp
                  slli         t6, s6, 17
1088:             or           s1, a7, s9
                  xori         tp, a5, 116
                  csrrs        a0, 0x340, a1
                  and          s5, a3, s8
                  bne          ra, s3, 1106f
                  slt          gp, t4, a4
                  slli         ra, t2, 59
                  rem          s11, a1, zero
                  subw         s11, s0, s10
                  nop
                  beq          t4, t4, 1115f
                  csrrc        s7, 0x340, a3
                  xori         a7, a3, 180
                  srlw         ra, a6, tp
                  srl          s0, t1, s7
                  mulhsu       a1, s4, s3
                  .4byte 0x00100073 # ebreak
                  addi         t0, t2, -819
1106:             subw         s11, a3, a0
                  mulhsu       s4, a5, a0
                  fence
                  csrrsi       sp, 0x340, 10
                  nop
                  csrrci       t0, 0x340, 24
                  addw         t1, t2, s4
                  mulhsu       a3, s3, a1
                  slli         t4, gp, 61
1115:             mulhu        s6, gp, s2
                  rem          tp, s1, a5
                  csrrci       s0, 0x340, 0
                  subw         a3, zero, t6
                  sltu         s6, t1, s10
                  addw         a7, a2, ra
                  andi         s4, s0, 694
                  csrrc        a3, 0x340, a4
                  addi         t0, s3, 1088
                  bgeu         t4, t1, 1128f
                  addiw        s5, tp, 1001
                  csrrs        s1, 0x340, sp
                  slli         s9, t1, 25
1128:             sllw         t3, s6, zero
                  sll          s4, t2, s2
                  sraw         s6, t3, a1
                  srai         s1, s5, 18
                  sltiu        t0, s6, -1770
                  slli         s11, a4, 32
                  or           s10, a2, t6
                  and          t0, gp, s1
                  csrrw        a2, 0x340, s3
                  divw         t4, s7, s5
                  auipc        s6, 837236
                  lui          t6, 663965
                  csrrwi       a1, 0x340, 27
                  sub          s10, a3, ra
                  slti         sp, s3, -1211
                  fence.i
                  mulhu        s0, zero, sp
                  auipc        a0, 287089
                  sll          sp, gp, t0
                  and          t1, s7, a7
                  divw         t2, a2, a7
                  ori          a4, s9, -928
                  mulhu        tp, s6, t1
                  slti         a0, s1, -790
                  fence
                  srli         tp, s6, 11
                  or           a2, zero, s7
                  slliw        a1, t6, 16
                  sltiu        s5, s3, 1774
                  ori          tp, t5, 109
                  auipc        s10, 827191
                  bne          tp, ra, 1179f
                  ori          s0, s2, -1984
                  bltu         sp, a3, 1181f
                  srai         s7, tp, 24
                  sra          t0, a2, t3
                  sltu         s2, a0, s6
                  bne          a2, a2, 1177f
                  fence
                  sraiw        s2, t6, 7
                  divuw        s2, a7, s5
                  sll          t1, a2, s1
                  srl          a2, s2, s5
                  srl          s9, a6, a2
                  srlw         s7, a6, s4
                  remu         s5, s0, a4
                  xor          zero, a3, a0
                  addi         a3, s6, -645
                  divw         s11, a4, t5
1177:             srlw         s10, s2, t1
                  mulhsu       s9, s9, a3
1179:             sllw         a4, a6, a5
                  blt          a6, a2, 1190f
1181:             sll          ra, s5, s9
                  or           a2, s5, sp
                  bltu         t2, s8, 1185f
                  rem          gp, s4, gp
1185:             bgeu         s10, sp, 1192f
                  addiw        t0, t1, -250
                  mulhsu       s4, a0, t1
                  auipc        t6, 301010
                  or           s10, t5, a6
1190:             lui          a2, 623230
                  ori          s2, t4, 1159
1192:             sub          s10, s1, s9
                  subw         ra, a4, s8
                  csrrci       sp, 0x340, 8
                  auipc        tp, 686166
                  beq          s10, t3, 1201f
                  csrrc        t2, 0x340, s10
                  bltu         s0, ra, 1202f
                  mulw         s7, t3, a2
                  sub          s2, a3, zero
1201:             mulw         zero, s9, a6
1202:             sllw         sp, t0, a1
                  divu         t4, gp, a5
                  srli         t3, a0, 41
                  sllw         t1, t6, a3
                  sll          s1, a7, s0
                  bgeu         t2, s6, 1221f
                  slt          ra, s11, a4
                  slti         a2, t3, 113
                  and          t3, s1, s0
                  mulhsu       s6, a7, s0
                  bge          s7, t6, 1224f
                  xor          s2, s5, a6
                  addw         t4, s10, s5
                  srai         zero, s4, 30
                  remuw        a1, ra, s3
                  bgeu         s10, ra, 1227f
                  sraw         t4, t2, t5
                  srai         t6, t1, 37
                  xor          t1, a0, s7
1221:             slti         t2, gp, 1386
                  csrrsi       a2, 0x340, 11
                  addiw        t1, s1, -642
1224:             blt          a7, s0, 1243f
                  bltu         s7, a3, 1235f
                  srl          t3, a2, s2
1227:             andi         t1, t3, -456
                  lui          s6, 232153
                  remu         a7, a6, t2
                  sltu         s6, s1, s4
                  sraiw        s9, a4, 14
                  bgeu         s5, a0, 1237f
                  slti         s8, a3, 1707
                  sllw         s8, t4, a0
1235:             ori          s0, t3, 52
                  bltu         s6, a0, 1253f
1237:             blt          s9, a7, 1246f
                  or           tp, sp, s4
                  div          t6, a2, ra
                  lui          s8, 855146
                  csrrwi       s0, 0x340, 11
                  bne          t4, s11, 1252f
1243:             bltu         a1, s5, 1257f
                  div          s2, gp, s7
                  fence.i
1246:             auipc        s5, 893860
                  sra          a0, s6, a7
                  csrrw        a7, 0x340, s0
                  mulhsu       s9, a6, s3
                  blt          t2, a3, 1251f
1251:             srl          s0, a2, a1
1252:             xori         s7, t6, -1024
1253:             lui          s6, 667155
                  remu         t1, a5, s5
                  srli         tp, s9, 37
                  div          s2, a4, s4
1257:             sltu         a2, sp, ra
                  fence
                  csrrci       tp, 0x340, 0
                  sub          ra, gp, a2
                  csrrwi       a3, 0x340, 3
                  mulh         t1, ra, gp
                  div          a2, s6, s1
                  slt          a0, sp, t5
                  srai         ra, a0, 35
                  sra          gp, tp, s1
                  andi         tp, gp, -187
                  sra          a1, s10, a0
                  csrrci       ra, 0x340, 27
                  remw         s1, s9, t5
                  mulh         a0, s1, a0
                  lui          a2, 487333
                  andi         sp, s0, 885
                  blt          s8, t1, 1280f
                  mulhsu       a2, a3, a7
                  addiw        a7, zero, -300
                  bge          a3, s2, 1279f
                  remu         t4, s11, t5
1279:             remu         s11, tp, t5
1280:             or           s8, s1, a3
                  lui          t2, 207239
                  addw         a3, t3, tp
                  csrrs        gp, 0x340, s1
                  beq          zero, s2, 1292f
                  csrrc        t4, 0x340, ra
                  srl          a4, zero, s0
                  csrrsi       zero, 0x340, 18
                  xor          t0, s4, a7
                  slt          s4, a1, s8
                  divw         s4, ra, s0
                  sraw         s3, t1, t5
1292:             bltu         t3, t1, 1294f
                  xori         s2, s1, -1551
1294:             remw         t2, t2, s4
                  bltu         s11, s2, 1303f
                  bge          s9, t5, 1302f
                  rem          sp, tp, t1
                  andi         t1, a7, 1405
                  addw         s9, s11, s5
                  addw         s5, s5, s4
                  blt          t4, tp, 1311f
1302:             srlw         s9, s7, s10
1303:             sll          sp, s5, s5
                  nop
                  srliw        sp, t4, 5
                  sltu         sp, ra, gp
                  addi         s6, s9, 119
                  fence
                  srlw         gp, a6, s1
                  div          s8, s1, a5
1311:             sraw         s7, t1, a7
                  divw         s0, a5, sp
                  sll          ra, s7, t2
                  xori         sp, s4, -1439
                  fence.i
                  slti         s9, t1, 398
                  addw         zero, gp, s3
                  bne          s8, s2, 1335f
                  csrrs        s9, 0x340, sp
                  csrrc        s2, 0x340, s0
                  csrrwi       ra, 0x340, 6
                  divu         tp, a5, a5
                  mulw         gp, a3, a6
                  srli         s4, t1, 24
                  csrrs        s5, 0x340, s11
                  fence
                  srl          t6, s1, a2
                  or           a1, s10, a1
                  csrrci       t2, 0x340, 20
                  sub          t1, t1, s3
                  or           zero, a5, a7
                  sub          a0, s11, a4
                  beq          t6, s8, 1337f
                  mulhu        t0, s2, a4
1335:             csrrwi       s8, 0x340, 25
                  ori          gp, s7, -1737
1337:             add          tp, s8, a2
                  slti         s6, t3, 366
                  srl          s7, s7, t4
                  srliw        s1, s9, 2
                  ori          gp, s2, -80
                  div          t1, t2, s3
                  fence.i
                  slliw        a0, sp, 24
                  mulh         s10, s0, t4
                  divu         s1, s8, s6
                  slliw        s6, gp, 6
                  csrrwi       s11, 0x340, 6
                  mulhsu       t1, a4, a6
                  auipc        s0, 623680
                  divu         t0, tp, a6
                  add          zero, a6, t6
                  csrrci       a2, 0x340, 29
                  remuw        a7, a3, s4
                  rem          t0, zero, s6
                  bltu         t0, s4, 1373f
                  rem          s9, tp, s9
                  remuw        s6, s9, t3
                  ori          a0, t1, -1091
                  rem          s8, s7, s11
                  divw         a0, t4, a1
                  csrrc        tp, 0x340, t2
                  sra          s10, a3, s9
                  xor          s1, s10, t5
                  srliw        s2, s10, 6
                  addw         sp, t5, gp
                  la           sp, region_1+1405 #start riscv_load_store_rand_instr_stream_8
                  mulhu        t3, s4, s7
                  csrrw        s1, 0x340, s9
                  sb           a6, 133(sp)
                  andi         tp, a3, 680
                  div          s3, ra, s6
                  sb           a2, -174(sp)
                  lbu          t2, 127(sp)
                  srai         tp, s1, 8
                  sb           s9, -126(sp)
                  lh           tp, 215(sp)
                  fence
                  lbu          zero, -87(sp)
                  sh           t4, -15(sp)
                  srai         a0, a5, 10
                  lbu          a3, -18(sp)
                  srl          s1, a3, ra
                  divw         gp, t3, a3
                  ori          a7, s7, 1288
                  lb           s11, -83(sp)
                  mulw         s7, s1, a1
                  srliw        t6, s2, 8
                  lb           s0, -144(sp)
                  srl          s0, s6, s4
                  lb           s0, -103(sp)
                  srlw         zero, t4, ra
                  divuw        zero, a7, s10
                  auipc        a7, 787944
                  mulh         s10, a3, s3
                  srlw         a3, a6, a1
                  sw           t6, -49(sp)
                  sb           s2, 145(sp) #end riscv_load_store_rand_instr_stream_8
                  sub          a4, s5, a4
                  divuw        s7, a7, sp
                  remu         s8, s7, t4
                  mul          a2, gp, t6
                  lui          t4, 40775
                  divw         a4, t5, s8
1373:             subw         s6, s0, tp
                  and          a4, ra, a0
                  beq          tp, t5, 1379f
                  fence.i
                  fence.i
                  addw         gp, s2, t6
1379:             slt          t6, t2, a1
                  remu         t6, t3, s3
                  rem          s11, s4, t1
                  add          s11, ra, zero
                  csrrci       s3, 0x340, 0
                  bgeu         tp, s2, 1385f
1385:             srai         zero, s2, 45
                  mulw         t2, s4, t4
                  andi         s2, s6, 986
                  csrrsi       t1, 0x340, 6
                  csrrw        s4, 0x340, s4
                  addiw        a7, t0, -1323
                  sraw         s4, s6, a4
                  andi         s8, zero, -698
                  sllw         ra, a3, zero
                  addiw        t2, a3, -1573
                  mulhsu       s6, s0, tp
                  csrrw        t2, 0x340, t6
                  csrrsi       gp, 0x340, 0
                  sll          t0, s7, s1
                  sraiw        s3, a5, 15
                  remw         t2, s11, a0
                  mulhu        s11, s3, s9
                  sra          s4, t0, tp
                  sub          a2, a3, s10
                  sllw         t1, a6, s3
                  rem          t4, a1, a5
                  sraw         t2, tp, s5
                  csrrwi       s11, 0x340, 18
                  csrrsi       t3, 0x340, 0
                  remw         a1, tp, s9
                  sltiu        ra, s1, -797
                  or           t4, s5, s3
                  remuw        t4, s7, s4
                  csrrw        a7, 0x340, s6
                  sltiu        s4, gp, -556
                  csrrwi       s6, 0x340, 0
                  srlw         s4, t6, t3
                  remuw        a2, s8, s9
                  remuw        s3, s4, s0
                  .4byte 0x00100073 # ebreak
                  andi         s5, gp, 1539
                  slli         s9, gp, 57
                  mul          t6, a7, s9
                  mulhsu       a3, sp, tp
                  fence.i
                  or           a2, a7, ra
                  lui          s1, 446610
                  addiw        a2, t5, 689
                  srli         s3, s5, 32
                  slli         s4, t3, 6
                  csrrci       tp, 0x340, 2
                  slli         t4, s2, 63
                  slli         gp, s5, 53
                  div          s1, zero, tp
                  srli         ra, t0, 42
                  lui          tp, 239644
                  csrrci       s6, 0x340, 0
                  div          t1, a7, a0
                  slliw        t1, a7, 16
                  mulw         gp, a7, s6
                  fence
                  mulh         sp, ra, tp
                  mulhu        s3, a0, a2
                  sraw         t1, sp, s6
                  csrrw        t6, 0x340, s8
                  slli         sp, zero, 55
                  fence
                  nop
                  sllw         t0, a1, a0
                  subw         tp, s5, a7
                  srlw         s8, s4, a6
                  divu         a7, a4, t1
                  csrrw        a3, 0x340, a2
                  srlw         a7, ra, a4
                  slt          zero, s1, s9
                  rem          s4, a7, sp
                  divw         zero, t5, s8
                  remw         s4, s2, a7
                  slti         s7, ra, -760
                  fence
                  divuw        a1, s4, t2
                  sraw         ra, ra, t5
                  addw         s6, t6, t3
                  csrrsi       s9, 0x340, 21
                  slt          a2, sp, sp
                  sltu         a1, ra, s3
                  sll          gp, s2, s4
                  divu         s6, s4, t5
                  sllw         a1, t1, a0
                  slti         t6, ra, -2027
                  sltiu        s8, tp, -102
                  remw         a7, a3, a7
                  mulhsu       a0, t0, ra
                  csrrci       zero, 0x340, 13
                  beq          s3, s0, 1486f
                  sub          tp, s0, a3
                  nop
                  sltiu        t0, s9, 321
                  mulw         s3, tp, s6
                  remuw        s5, s3, ra
                  mulw         s4, gp, t1
                  divw         t2, ra, s5
                  remu         a4, a6, t5
                  auipc        s0, 359137
                  remuw        ra, a5, a7
                  beq          s11, a5, 1505f
1486:             srli         ra, a4, 52
                  csrrc        s9, 0x340, a4
                  div          a1, s8, s10
                  csrrw        a1, 0x340, ra
                  subw         s2, a1, s0
                  sltiu        a3, gp, 529
                  csrrsi       s3, 0x340, 11
                  sraiw        t2, zero, 12
                  csrrc        s11, 0x340, a6
                  addi         a7, s10, 1940
                  sub          s8, s9, a0
                  or           s5, t2, gp
                  addiw        t2, s2, -1463
                  beq          s3, s11, 1509f
                  slti         a2, a5, -1354
                  csrrc        t1, 0x340, t2
                  bge          t1, t6, 1510f
                  sra          a4, s5, t4
                  addiw        tp, s8, -1396
1505:             remu         a1, s3, a1
                  nop
                  remu         s11, a6, s11
                  or           a7, s7, s9
1509:             add          s6, s3, tp
1510:             csrrci       s4, 0x340, 28
                  fence
                  srliw        t0, a3, 22
                  addi         s0, a2, 1898
                  remuw        s2, t1, zero
                  sltu         s7, t4, s8
                  fence.i
                  div          a4, t6, t1
                  csrrwi       s9, 0x340, 26
                  sub          a7, s0, s4
                  slt          s10, a1, t4
                  divu         a7, t1, t2
                  sltiu        s8, t6, 1306
                  srliw        t6, s3, 14
                  csrrw        a4, 0x340, s0
                  ori          a7, a7, -1403
                  bge          a2, s11, 1546f
                  sll          tp, s7, ra
                  sraiw        s3, sp, 16
                  divuw        s4, a5, t3
                  beq          a5, tp, 1542f
                  divu         t3, t1, t0
                  mulh         ra, a4, s5
                  slliw        a0, a7, 22
                  sltiu        s3, a2, 758
                  blt          s4, t6, 1545f
                  div          t0, a3, s9
                  csrrc        s3, 0x340, a5
                  remuw        a4, t3, zero
                  bne          s6, s4, 1556f
                  mul          a7, a5, a0
                  sltiu        a1, s11, -1589
1542:             sraw         s3, a0, a3
                  bge          gp, ra, 1560f
                  sub          t6, s7, t1
1545:             add          a4, t0, a1
1546:             add          s8, a6, t0
                  remu         t2, a1, s3
                  addw         a4, t6, s6
                  slli         t4, a0, 21
                  auipc        s11, 253015
                  srlw         s1, s8, tp
                  addw         a3, t4, s3
                  addiw        t1, s2, 354
                  sltiu        s0, ra, 1776
                  remu         a0, s5, s3
1556:             xor          a3, ra, s11
                  add          s1, s5, s11
                  mulhsu       t0, a7, t0
                  slt          s8, a5, s3
1560:             csrrwi       a2, 0x340, 31
                  addw         a1, ra, a1
                  beq          s7, a4, 1569f
                  srai         s2, a1, 54
                  fence.i
                  srli         sp, s7, 53
                  add          zero, a2, a3
                  addiw        t2, a1, 45
                  mulhu        s5, a5, a0
1569:             divuw        t3, t4, t0
                  slt          s0, a0, s10
                  sltu         tp, a6, s8
                  xor          t3, s11, s9
                  slt          zero, tp, sp
                  csrrs        s3, 0x340, s10
                  ori          s10, a0, 658
                  fence.i
                  srlw         s4, s6, a1
                  subw         t2, t2, a3
                  addi         t2, s8, 3
                  div          s9, tp, a1
                  csrrs        t1, 0x340, t6
                  csrrc        a2, 0x340, t2
                  nop
                  divw         s7, t3, a7
                  remuw        a7, s1, s9
                  csrrci       s8, 0x340, 0
                  slt          s3, t5, t4
                  addiw        a2, a6, -16
                  rem          s11, t3, s4
                  sltu         a7, a0, a7
                  .4byte 0x00100073 # ebreak
                  or           a7, s9, a5
                  rem          a1, zero, s5
                  slt          a1, s5, s0
                  sllw         s4, ra, a7
                  beq          t5, s8, 1606f
                  bltu         s4, s3, 1607f
                  rem          s9, a6, t6
                  sra          a3, a6, a7
                  csrrwi       a3, 0x340, 11
                  csrrsi       sp, 0x340, 5
                  slliw        s8, s9, 6
                  xori         ra, s10, 1136
                  mulhu        t0, a2, t6
                  .4byte 0x00100073 # ebreak
1606:             sltiu        t6, tp, 1046
1607:             csrrs        s1, 0x340, a0
                  addiw        s1, a3, -28
                  srai         a2, s9, 16
                  csrrsi       s6, 0x340, 0
                  csrrw        s9, 0x340, a6
                  add          s6, s7, a0
                  srliw        sp, gp, 9
                  srli         s9, s6, 11
                  bge          a5, s0, 1623f
                  .4byte 0x00100073 # ebreak
                  bne          ra, a6, 1631f
                  mul          s10, t2, sp
                  slli         s11, ra, 23
                  csrrw        s8, 0x340, s1
                  lui          t0, 636347
                  slliw        tp, a7, 18
1623:             divu         s2, a3, s4
                  addiw        s3, tp, 1175
                  mulh         t1, a3, t2
                  csrrs        tp, 0x340, s11
                  xori         s8, tp, -1339
                  srli         zero, sp, 45
                  fence.i
                  auipc        a0, 827284
1631:             or           s8, a1, a5
                  slli         s1, t2, 51
                  div          tp, t6, tp
                  slt          t3, a4, s11
                  slti         a3, a5, -1466
                  csrrsi       zero, 0x340, 0
                  xor          a2, s4, sp
                  sllw         s4, t5, s6
                  csrrc        a4, 0x340, s6
                  srl          t2, a2, a4
                  csrrsi       t0, 0x340, 29
                  addi         t0, a3, -172
                  mulh         t6, ra, s6
                  csrrw        a3, 0x340, t0
                  addi         a1, a6, -189
                  bge          a0, s9, 1650f
                  bgeu         s0, s2, 1652f
                  bltu         s0, s2, 1653f
                  csrrs        s8, 0x340, s3
1650:             addi         t2, s10, -594
                  addw         tp, zero, s0
1652:             sltu         s9, tp, s1
1653:             divuw        s10, t0, s4
                  sraiw        a0, s11, 31
                  div          a4, s0, a5
                  bgeu         s9, t1, 1658f
                  csrrc        a0, 0x340, t6
1658:             xori         s10, s10, 150
                  divuw        zero, sp, t1
                  srliw        a3, a1, 22
                  csrrs        t4, 0x340, gp
                  and          t2, s9, a4
                  remw         ra, t2, t6
                  auipc        t4, 940462
                  la           gp, region_1+94 #start riscv_load_store_hazard_instr_stream_5
                  lh           s2, 10(gp)
                  lh           s3, 60(gp)
                  lb           a4, 60(gp)
                  lb           zero, 43(gp)
                  lh           s6, 4(gp)
                  lh           a3, 56(gp)
                  lbu          a3, 26(gp)
                  sb           s10, -22(gp)
                  slli         s3, s5, 23
                  add          ra, s4, a0
                  lbu          t1, 4(gp)
                  sh           s8, 2(gp)
                  sw           t6, 58(gp)
                  lb           t6, -43(gp)
                  lb           a3, 19(gp) #end riscv_load_store_hazard_instr_stream_5
                  sra          s4, s5, s9
                  mulhsu       s11, sp, s1
                  srl          t6, ra, s3
                  sll          t4, a7, s8
                  csrrsi       s7, 0x340, 0
                  csrrs        s7, 0x340, s10
                  sraw         a2, a7, a1
                  srlw         s10, zero, s6
                  slti         t0, t3, -1250
                  srai         t4, a3, 14
                  sll          sp, s7, s0
                  fence.i
                  srl          s7, t1, a7
                  csrrsi       s2, 0x340, 12
                  beq          s6, a3, 1693f
                  csrrw        sp, 0x340, a6
                  divw         s6, s0, t3
                  fence.i
                  remu         zero, t6, a7
                  subw         a2, s10, tp
                  csrrc        sp, 0x340, s5
                  ori          s5, sp, -472
                  andi         t6, a1, 1740
                  sll          s11, s11, s2
                  nop
                  lui          t2, 241471
                  srlw         s10, s4, t4
                  divu         a2, t1, s7
1693:             sub          zero, a0, s4
                  sub          a1, t1, a1
                  auipc        a4, 787723
                  xori         t1, s4, 1252
                  xor          s11, ra, s9
                  andi         t2, a6, 306
                  divw         s9, a1, a0
                  csrrci       s8, 0x340, 0
                  div          t3, t0, a4
                  and          zero, s1, t3
                  addiw        s2, s1, 1733
                  slti         t0, a3, -1513
                  sraiw        s1, ra, 19
                  divw         a2, a1, s9
                  sltiu        t2, t0, 1794
                  csrrc        s3, 0x340, s1
                  xor          s2, gp, t4
                  lui          t1, 825745
                  slti         t6, s6, -28
                  sraw         s11, a4, a6
                  sltiu        s11, s7, -1720
                  divu         a2, t4, gp
                  addiw        t1, s2, -227
                  fence
                  fence
                  sltiu        s0, a7, -592
                  csrrci       t6, 0x340, 0
                  mulw         s10, zero, s5
                  sltu         s1, tp, s10
                  srai         t2, s1, 24
                  bgeu         gp, t1, 1725f
                  remw         t3, s3, tp
1725:             srliw        a1, s3, 16
                  sra          t2, s11, s11
                  or           gp, a7, s3
                  bne          s7, tp, 1734f
                  bne          t0, a5, 1731f
                  csrrw        t6, 0x340, ra
1731:             srl          s0, s0, a2
                  addi         s6, tp, -1148
                  divu         tp, zero, a0
1734:             xori         s6, s3, -311
                  csrrci       s3, 0x340, 0
                  rem          s6, s3, a4
                  sll          s9, tp, t4
                  .4byte 0x00100073 # ebreak
                  divu         t4, s5, t3
                  srliw        zero, sp, 23
                  slliw        s10, s6, 1
                  divu         t4, s5, ra
                  divw         s1, s7, t1
                  sltu         s2, tp, s0
                  csrrci       gp, 0x340, 0
                  srlw         s1, s0, t5
                  sraw         s5, s1, s3
                  xori         s5, s1, 957
                  fence.i
                  mulh         s11, t5, gp
                  srai         t0, a7, 14
                  mul          gp, a7, t3
                  srliw        s6, t1, 24
                  slliw        a3, s3, 17
                  csrrsi       s3, 0x340, 0
                  divw         gp, s6, s9
                  fence.i
                  remw         t4, s3, t2
                  rem          a0, a7, a3
                  nop
                  or           s11, t6, t1
                  csrrw        t6, 0x340, t1
                  srliw        t0, a0, 0
                  addiw        t3, s4, 1401
                  andi         a1, t1, -2043
                  csrrw        s10, 0x340, t2
                  slli         s2, a1, 40
                  remu         t4, s3, t1
                  xor          s6, a4, t2
                  remu         s1, a7, s4
                  slli         a3, t3, 3
                  mulhu        s0, t1, a3
                  xori         a1, a6, 700
                  lui          s4, 491146
                  addiw        a7, s4, 1620
                  subw         gp, s1, a7
                  slti         s0, s9, 1282
                  bltu         a6, t3, 1788f
                  beq          t4, a6, 1785f
                  addiw        sp, s2, -1580
                  sraiw        s8, a7, 9
                  or           s5, t4, zero
                  mul          s5, t1, s11
                  fence
1785:             srl          s1, t1, t6
                  remw         zero, ra, s4
                  remu         a7, t1, s9
1788:             srl          s10, s9, s10
                  divw         s5, t6, a1
                  mulhu        a2, t4, s7
                  addi         a4, s10, -478
                  slli         gp, a3, 5
                  add          gp, t1, s10
                  csrrc        s4, 0x340, s5
                  fence
                  srl          s9, a2, sp
                  remw         s4, a7, t0
                  slti         s7, s7, 1284
                  divu         s1, s11, s3
                  lui          gp, 77396
                  sllw         t3, a0, gp
                  or           a0, a6, s6
                  remw         a2, s7, t3
                  srli         s5, s5, 15
                  sll          ra, t5, s6
                  rem          s2, tp, s11
                  sra          a4, a3, t1
                  div          a3, s5, s4
                  .4byte 0x00100073 # ebreak
                  sraiw        a7, s0, 31
                  sltu         s11, t5, t1
                  mul          a4, s3, a1
                  mulhu        gp, s10, s11
                  addi         s8, s2, -628
                  mul          a7, a4, t5
                  mulw         t1, t1, a2
                  sub          t3, s8, s8
                  sub          s0, t0, a7
                  xori         s7, t3, -1342
                  addw         s2, s5, s10
                  slliw        t1, s5, 30
                  addi         s3, zero, -209
                  andi         tp, t3, 1618
                  add          s10, a5, s6
                  csrrsi       s6, 0x340, 4
                  beq          s11, s7, 1835f
                  divuw        t6, s6, t2
                  sraw         a1, s7, s8
                  fence
                  div          ra, a5, t3
                  bge          a0, s8, 1835f
                  mulhu        a7, a0, s4
                  xor          s6, s7, s2
                  sltu         s0, a6, s6
1835:             srlw         sp, s4, a4
                  slli         s7, t5, 18
                  srlw         s1, tp, s0
                  remu         a7, s9, a3
                  srlw         s7, s3, s5
                  nop
                  remuw        t4, t1, a0
                  csrrc        s7, 0x340, t0
                  mulhsu       a0, s7, t3
                  .4byte 0x00100073 # ebreak
                  slti         s1, t4, 1549
                  subw         a7, a0, s4
                  addiw        t3, s4, -294
                  mulhu        s6, s9, a6
                  sltiu        a1, a4, 1
                  beq          t2, a7, 1867f
                  sltiu        s1, a0, -990
                  csrrsi       t6, 0x340, 23
                  fence.i
                  mulw         t3, t3, a0
                  mulw         s11, s8, ra
                  mulhu        a1, t1, a7
                  and          s8, s5, s3
                  remw         s2, s10, s7
                  srliw        s11, t0, 12
                  csrrsi       s1, 0x340, 0
                  and          t6, a0, t2
                  srai         s4, ra, 39
                  remu         s11, s5, gp
                  andi         s0, s7, 1194
                  bne          s3, t1, 1884f
                  bgeu         s11, s2, 1872f
1867:             sltiu        s7, s2, 209
                  blt          t6, a1, 1872f
                  remu         a4, a3, t0
                  sub          t3, s3, s4
                  sraiw        tp, a4, 24
1872:             auipc        a2, 60192
                  nop
                  sltu         sp, a1, sp
                  srlw         gp, t2, a7
                  addw         s9, s5, s7
                  xori         s9, s3, 1647
                  mulw         s0, t2, s7
                  divw         s3, t4, s1
                  addi         a0, zero, 9 #init loop 0 counter
                  addi         s5, zero, 7 #init loop 0 limit
sub_1_86_0_t:     ori          a2, s8, -463
                  addi         a0, a0, -5 #update loop 0 counter
                  bgeu         a0, s5, sub_1_86_0_t #branch for loop 0
                  lui          t1, 24109
                  remuw        s4, s0, t4
                  bne          a7, t5, 1898f
                  andi         s9, t1, 1776
                  mul          zero, tp, s6
1884:             subw         t3, a7, s10
                  bge          s1, t1, 1895f
                  bne          gp, a4, 1888f
                  sra          a1, s3, s2
1888:             sraw         s2, t0, s4
                  remuw        t3, a2, s3
                  .4byte 0x00100073 # ebreak
                  srli         a1, sp, 29
                  sra          t1, t2, s9
                  csrrsi       s11, 0x340, 2
                  sub          s10, a2, t3
1895:             csrrc        s10, 0x340, a1
                  ori          gp, t3, 735
                  sll          s10, gp, s0
1898:             mul          a4, s3, t2
                  slli         t2, s8, 40
                  mulhsu       zero, a6, s6
                  andi         zero, s6, -1626
                  srai         a3, s2, 27
                  fence.i
                  mulh         tp, t3, t3
                  sllw         s4, t6, s4
                  csrrwi       t3, 0x340, 14
                  add          s6, gp, s2
                  mulhsu       s7, s2, t0
                  sltu         s6, t6, s5
                  addi         gp, t2, 789
                  sltiu        a0, s6, -1798
                  slti         a3, a3, 666
                  bgeu         t5, tp, 1933f
                  bltu         s11, s3, 1931f
                  bgeu         t3, zero, 1919f
                  add          a2, a2, t5
                  csrrsi       s6, 0x340, 0
                  bgeu         t4, s9, 1938f
1919:             csrrsi       s3, 0x340, 0
                  fence
                  sltu         s7, s5, s9
                  divw         t6, t5, a6
                  blt          a6, t5, 1928f
                  remw         a1, s10, a0
                  addiw        s7, a2, 89
                  bne          s0, zero, 1930f
                  sra          s4, a3, s11
1928:             csrrs        a1, 0x340, s3
                  srlw         s9, a6, s10
1930:             fence
1931:             subw         t0, s11, s0
                  slli         s3, s9, 54
1933:             or           s6, s7, ra
                  andi         s0, t3, -1338
                  addw         s6, s0, s10
                  sraw         t1, s2, a5
                  bgeu         s3, s7, 1944f
1938:             mulhsu       a3, t6, a7
                  xori         s9, tp, -59
                  ori          t0, s6, -428
                  csrrwi       zero, 0x340, 26
                  bgeu         s7, s1, 1954f
                  remuw        s11, s10, t6
1944:             or           a2, a4, t6
                  slti         s2, s5, 1510
                  csrrc        s1, 0x340, t1
                  divw         s11, zero, t6
                  sraiw        s5, gp, 10
                  bge          a3, a4, 1959f
                  divuw        tp, t1, a5
                  slli         s9, t6, 40
                  addw         t0, t2, sp
                  remu         zero, t5, s6
1954:             sltiu        s9, t1, 813
                  bne          s7, t2, 1965f
                  andi         s5, a4, 1905
                  srliw        s11, s1, 12
                  slti         s0, s3, 1627
1959:             blt          s6, t2, 1973f
                  nop
                  remuw        t6, a2, a6
                  fence
                  csrrs        t0, 0x340, s1
                  sll          t2, a7, t2
1965:             sltu         t2, s9, s5
                  rem          s5, a5, s6
                  bge          s2, s7, 1984f
                  slt          gp, a4, t5
                  blt          t1, s1, 1979f
                  andi         t0, t2, 1605
                  andi         s0, t0, 255
                  auipc        s7, 99001
1973:             srlw         a1, s7, s5
                  add          a4, t0, a6
                  bgeu         a1, s5, 1989f
                  divw         a3, s1, t5
                  nop
                  srliw        t2, a5, 29
1979:             fence.i
                  mulw         t1, gp, t1
                  srli         sp, a2, 28
                  remuw        a2, zero, a0
                  nop
1984:             srliw        s11, a2, 11
                  addi         s1, a7, -516
                  mulhsu       tp, a2, a7
                  bge          t6, tp, 2006f
                  divu         a7, a2, a0
1989:             sllw         s9, s6, a6
                  add          gp, ra, t6
                  sll          t3, s0, a3
                  sltu         s5, gp, t0
                  csrrw        tp, 0x340, zero
                  csrrw        s4, 0x340, zero
                  rem          a7, s11, a0
                  remu         s6, a4, s10
                  mul          gp, a7, t1
                  ori          t2, tp, -464
                  addi         s9, sp, 704
                  auipc        a3, 771156
                  div          s0, s11, s8
                  sraiw        t6, a3, 6
                  blt          s5, a4, 2015f
                  add          a1, ra, t3
                  ori          a4, s0, -821
2006:             auipc        s11, 972495
                  mulh         a3, s0, s10
                  xor          s3, s8, s4
                  srlw         s2, s4, a0
                  sllw         a2, s10, s10
                  sraw         a3, s9, a5
                  fence
                  srlw         s7, s6, s11
                  or           s9, a0, s0
2015:             srli         sp, a2, 25
                  fence
                  and          a3, gp, a2
                  ori          t6, a4, 1230
                  xor          t0, s9, a5
                  sllw         s5, t4, ra
                  remuw        s1, s9, s3
                  addw         a1, s8, a2
                  andi         t0, s7, 1655
                  bge          a0, sp, 2026f
                  subw         t2, a3, s10
2026:             remu         t3, sp, s6
                  .4byte 0x00100073 # ebreak
                  xori         a3, s1, -582
                  addi         t2, t4, 278
                  remu         a3, tp, t3
                  csrrs        t0, 0x340, s2
                  mulhsu       t2, a6, s3
                  divu         t0, ra, a6
                  remuw        t1, s7, t6
                  remw         t0, zero, s8
                  or           s6, a2, a0
                  csrrwi       zero, 0x340, 17
                  remw         t1, s11, t4
                  csrrw        s2, 0x340, s2
                  addi         a7, a6, 1528
                  bgeu         t3, gp, 2047f
                  divuw        s5, a7, t4
                  mul          s11, a6, tp
                  bgeu         a6, tp, 2054f
                  fence.i
                  slti         s4, t5, -1601
2047:             mulw         t0, t6, s11
                  nop
                  remu         sp, t3, sp
                  auipc        s3, 957539
                  add          t4, s1, t1
                  blt          a4, s8, 2060f
                  sub          gp, a3, tp
2054:             csrrw        a2, 0x340, t4
                  bgeu         a0, s11, 2060f
                  blt          gp, s4, 2065f
                  mul          a0, s5, a3
                  fence.i
                  csrrwi       zero, 0x340, 12
2060:             mulhu        s7, s3, a7
                  srli         sp, tp, 22
                  slliw        t6, t3, 15
                  srlw         zero, s10, a7
                  sraw         s3, sp, t2
2065:             bgeu         a4, t1, 2073f
                  bne          s2, t3, 2068f
                  remuw        s0, ra, a4
2068:             bltu         t0, t5, 2069f
2069:             mulh         s0, s5, s2
                  csrrc        gp, 0x340, t3
                  csrrsi       a3, 0x340, 0
                  remuw        t3, a7, s5
2073:             csrrwi       tp, 0x340, 27
                  slli         s3, s4, 51
                  srl          s7, s8, a4
                  addi         gp, a6, 1412
                  csrrsi       a2, 0x340, 0
                  addi         s1, a2, 942
                  mulhu        s8, a5, s11
                  xor          s10, a6, tp
                  subw         s10, s11, t6
                  rem          s4, a3, s7
                  xor          a7, a3, s1
                  mulh         s1, s7, s11
                  .4byte 0x00100073 # ebreak
                  rem          s1, sp, t3
                  sraw         gp, a1, s3
                  bne          s6, s8, 2090f
                  srli         t4, tp, 13
2090:             sra          s11, t2, a1
                  slti         tp, t6, -1609
                  remu         t4, s0, ra
                  divuw        s5, t4, a6
                  addi         s3, s1, -504
                  sra          s3, a6, a1
                  add          a2, s10, a0
                  sllw         s6, a2, t0
                  remuw        a7, a2, a0
                  sub          a2, ra, s6
                  .4byte 0x00100073 # ebreak
                  or           s10, a0, s7
                  .4byte 0x00100073 # ebreak
                  sltu         s10, zero, s10
                  bgeu         tp, a7, 2114f
                  and          a0, s2, s9
                  remu         tp, a2, t0
                  slli         s4, a4, 53
                  sll          ra, s10, s11
                  divw         sp, a5, a0
                  div          sp, s9, t2
                  bgeu         a2, tp, 2116f
                  csrrci       a7, 0x340, 0
                  bne          s4, a4, 2114f
2114:             divuw        s0, a1, a6
                  bltu         s0, a0, 2129f
2116:             blt          s7, s11, 2120f
                  remuw        a3, t4, a0
                  addw         s7, s4, a2
                  slli         s11, t0, 29
2120:             andi         t0, t3, 1922
                  mul          s4, t4, a6
                  divu         a1, s8, t6
                  xori         s10, gp, 42
                  xori         t6, t0, -1276
                  csrrc        a1, 0x340, gp
                  divu         sp, a0, gp
                  csrrs        s6, 0x340, a5
                  bltu         tp, t2, 2138f
2129:             remu         a0, a4, s1
                  addw         a2, s2, s9
                  bne          t3, s7, 2151f
                  add          s10, s10, zero
                  slli         s1, t3, 1
                  mulw         s3, s2, a6
                  remu         s9, a2, a0
                  srlw         s2, t2, s1
                  divw         a4, s8, s2
2138:             divw         s0, s6, a6
                  xor          s5, a7, a5
                  slti         gp, t0, -439
                  auipc        s2, 422579
                  fence.i
                  addiw        t6, zero, -1127
                  bge          s0, t0, 2152f
                  sltiu        ra, a4, 677
                  or           t2, zero, a4
                  slti         a2, s9, 1446
                  sltu         s11, s7, ra
                  mulhu        s5, s5, s9
                  divw         s3, tp, sp
2151:             and          s2, s0, a1
2152:             remuw        s3, a6, s0
                  or           t0, s0, t3
                  auipc        a3, 994712
                  subw         s1, t1, a3
                  andi         zero, a6, -1019
                  csrrs        s6, 0x340, s5
                  blt          s9, s7, 2166f
                  bge          a5, sp, 2171f
                  mul          a1, a7, t5
                  lui          a7, 720162
                  mulw         a4, a2, s7
                  slli         a7, s2, 26
                  ori          s2, s11, -457
                  srl          s0, a1, s9
2166:             xor          s2, gp, s5
                  bge          ra, s9, 2181f
                  rem          s6, gp, s3
                  slliw        s8, a4, 20
                  slli         t6, s6, 47
2171:             addi         s4, ra, 226
                  xor          s4, t0, t6
                  csrrwi       s7, 0x340, 22
                  mulhu        t6, t5, tp
                  nop
                  mulh         s1, s11, s0
                  bge          a3, t3, 2187f
                  csrrc        a7, 0x340, gp
                  beq          s8, gp, 2191f
                  remuw        s1, tp, t1
2181:             xori         sp, s7, -1850
                  csrrsi       ra, 0x340, 0
                  csrrc        a4, 0x340, t6
                  lui          s11, 49189
                  csrrs        s11, 0x340, s9
                  sraw         s4, t0, s9
2187:             and          a0, t5, s9
                  slti         s11, s10, -438
                  xori         a1, s11, -881
                  mulhsu       s7, s6, a7
2191:             subw         t2, a2, s0
                  slliw        t1, s1, 9
                  mulhu        s11, a2, t4
                  addiw        sp, a3, -804
                  fence
                  srliw        s2, s8, 8
                  subw         s3, s3, s8
                  bltu         s6, s10, 2208f
                  srai         s5, s9, 30
                  slli         s7, a2, 56
                  bne          s6, s10, 2207f
                  csrrc        s9, 0x340, s1
                  mulw         ra, a4, a2
                  xor          a7, a1, tp
                  srl          s2, gp, gp
                  or           ra, a2, s7
2207:             remu         t4, a4, t4
2208:             divw         s8, t0, ra
                  bgeu         t6, sp, 2219f
                  mulh         s10, s2, a7
                  divuw        gp, ra, s1
                  bne          t5, t5, 2216f
                  sub          s5, a7, ra
                  slli         s1, a5, 18
                  sll          a4, a5, s7
2216:             csrrwi       t4, 0x340, 30
                  addiw        sp, s3, -1698
                  add          s0, gp, s8
2219:             rem          t0, a1, zero
                  srliw        s11, sp, 5
                  or           s0, s9, s0
                  bge          a6, s4, 2228f
                  div          zero, a7, gp
                  csrrc        s7, 0x340, t1
                  srlw         s0, a2, s10
                  nop
                  mulhu        s1, sp, a0
2228:             srai         s5, a6, 61
                  mulh         s8, gp, s9
                  subw         gp, s2, s7
                  nop
                  mulhsu       a1, a6, t1
                  sraw         t4, t2, a2
                  addw         a0, s1, gp
                  csrrwi       a2, 0x340, 16
                  remuw        s11, s9, a3
                  xor          s10, t6, tp
                  remuw        s6, a4, s5
                  lui          gp, 22107
                  fence.i
                  csrrs        tp, 0x340, t5
                  ori          s5, s7, 1056
                  .4byte 0x00100073 # ebreak
                  sra          t3, a1, a6
                  remuw        t3, s9, a6
                  xor          s1, a5, t4
                  sraiw        t2, t1, 19
                  srl          ra, t2, tp
                  mulhsu       a7, t3, a2
                  mulh         a1, t1, s9
                  slli         s1, tp, 5
                  sltiu        s10, s11, 350
                  addw         a0, s2, a1
                  csrrw        t0, 0x340, a4
                  sllw         sp, t4, s7
                  bne          s8, t5, 2265f
                  addi         a0, s3, -878
                  csrrw        s2, 0x340, a1
                  addiw        s5, s2, -1767
                  srliw        s9, s0, 21
                  csrrsi       t1, 0x340, 11
                  mulhu        t1, ra, a0
                  srlw         s10, s8, a1
                  csrrsi       s11, 0x340, 15
2265:             srli         a7, gp, 41
                  csrrsi       s8, 0x340, 5
                  csrrwi       s10, 0x340, 17
                  mulhu        a2, s8, s3
                  ori          t1, s6, -664
                  xor          a7, a6, t4
                  sltu         sp, s8, ra
                  mulw         zero, a7, a2
                  sra          s2, s1, s4
                  ori          s11, s9, -1930
                  mulw         s5, t5, t2
                  sub          zero, t1, a5
                  sll          a0, t6, a0
                  bltu         s8, a7, 2298f
                  csrrci       tp, 0x340, 0
                  mulhu        t6, sp, s6
                  addw         a2, s8, t2
                  bne          t0, s6, 2287f
                  sltu         zero, s9, s8
                  add          t0, t5, zero
                  add          t2, t2, a7
                  mulw         a4, s9, a5
2287:             xor          s1, a3, t1
                  sllw         s0, a2, a5
                  remu         s1, s5, t5
                  and          s10, t3, zero
                  sub          t2, t5, a2
                  sltu         s4, t4, tp
                  bge          t4, a2, 2310f
                  andi         ra, s8, 159
                  andi         s7, a6, 563
                  and          ra, t4, ra
                  remuw        zero, a3, zero
2298:             .4byte 0x00100073 # ebreak
                  bgeu         s1, s2, 2318f
                  remw         s1, s6, s2
                  sllw         s4, a3, s11
                  mulh         s2, t2, s9
                  xori         a1, t1, 204
                  divw         s2, t0, t1
                  beq          s4, t1, 2307f
                  addiw        tp, tp, 1242
2307:             or           s11, a0, s4
                  slti         a7, s2, 592
                  and          a2, t5, s2
2310:             bne          t5, t2, 2327f
                  xori         ra, s3, -1791
                  bgeu         a0, s9, 2319f
                  or           s8, gp, t2
                  sllw         t3, s2, tp
                  lui          tp, 874627
                  nop
                  slti         s4, s1, 1453
2318:             auipc        s4, 320937
2319:             slt          zero, t6, t4
                  bgeu         gp, a3, 2322f
                  subw         t2, s9, a5
2322:             csrrsi       s11, 0x340, 14
                  ori          s9, t4, -1213
                  .4byte 0x00100073 # ebreak
                  bltu         a2, a1, 2342f
                  divuw        a1, t5, s0
2327:             sltiu        t4, t2, 1230
                  xor          s2, a2, t5
                  remuw        t3, a3, gp
                  slt          a7, t0, tp
                  or           a1, t5, t2
                  mul          t6, t1, s7
                  remw         t6, s10, a4
                  bne          t3, zero, 2338f
                  add          s11, t6, s1
                  mulhu        zero, sp, t4
                  add          a1, tp, tp
2338:             sltu         a0, s10, a0
                  csrrsi       gp, 0x340, 0
                  slt          s0, a3, ra
                  addiw        t6, gp, -891
2342:             rem          s9, s9, s1
                  srl          t3, s5, s3
                  .4byte 0x00100073 # ebreak
                  sraiw        s5, a2, 17
                  rem          s1, s4, s8
                  ori          s0, t3, 1571
                  slt          s1, s5, t6
                  bgeu         a7, a3, 2363f
                  csrrs        t4, 0x340, t2
                  div          t2, s4, a4
                  remu         gp, s10, sp
                  bge          t3, s0, 2370f
                  add          zero, gp, a6
                  mulhsu       s11, s10, t0
                  beq          a6, a2, 2376f
                  remu         a2, a7, a1
                  csrrci       zero, 0x340, 0
                  mulw         a7, t5, gp
                  addw         a4, tp, a5
                  csrrc        tp, 0x340, t5
                  mul          s4, s7, t1
2363:             fence
                  beq          a7, tp, 2381f
                  beq          t6, a2, 2369f
                  or           a3, a2, t0
                  sllw         s7, s0, ra
                  srlw         sp, s5, s2
2369:             mulhu        s11, a3, s2
2370:             srlw         a0, s1, t6
                  rem          t3, s9, t3
                  mulw         s8, a7, s1
                  remw         s4, tp, t2
                  ori          a4, t6, 58
                  csrrci       t3, 0x340, 8
2376:             slli         s8, sp, 46
                  addiw        a7, sp, -676
                  divw         s10, s7, t2
                  remuw        s4, s3, s7
                  bge          gp, s10, 2390f
2381:             csrrsi       s0, 0x340, 25
                  srl          s4, s7, sp
                  mulh         a1, t2, t5
                  xor          s6, ra, s5
                  srliw        t2, s4, 0
                  srliw        s4, s8, 3
                  sub          s2, s0, s7
                  sraiw        s8, a0, 30
                  sll          s5, t3, a4
2390:             fence
                  csrrw        ra, 0x340, t1
                  addiw        s8, s5, -860
                  mulh         t1, t0, t6
                  csrrwi       a1, 0x340, 20
                  divw         s1, a4, a3
                  bge          s7, zero, 2406f
                  srlw         t2, t1, s3
                  subw         s11, s2, zero
                  srli         a2, t1, 45
                  and          s10, t1, s9
                  xori         gp, ra, -486
                  fence.i
                  la           tp, region_1+1308 #start riscv_hazard_instr_stream_4
                  lbu          t6, -185(tp)
                  lbu          s9, -85(tp)
                  remu         s9, a2, t6
                  divuw        s10, s9, s7
                  ori          t6, t6, -65
                  add          s7, s7, t6
                  mulw         s9, t6, a2
                  nop
                  xor          s10, s10, s10
                  lbu          t6, -59(tp)
                  lbu          s10, -14(tp)
                  and          s1, a2, s9
                  lbu          a2, 15(tp)
                  add          s1, s10, s7
                  lbu          s7, -187(tp)
                  lbu          s10, 255(tp)
                  sub          s9, s1, s1
                  sb           s7, -111(tp)
                  rem          s7, s10, s9
                  sraiw        a2, s7, 27
                  lbu          s1, -169(tp)
                  lb           a2, 39(tp)
                  nop
                  xori         s7, t6, 1295
                  csrrwi       s1, 0x340, 21
                  subw         s9, s9, s7
                  srai         s10, s10, 17
                  csrrs        s10, 0x340, s1
                  .4byte 0x00100073 # ebreak
                  csrrc        a2, 0x340, s7
                  sd           t6, 12(tp)
                  sb           s10, -55(tp)
                  sb           s10, 89(tp)
                  divw         t6, a2, s10
                  lbu          s10, -240(tp)
                  mulw         s7, s10, s10
                  sltu         t6, s9, s9
                  lui          a2, 418499
                  sh           s7, 190(tp)
                  or           s7, s7, s7
                  sb           s7, 19(tp)
                  remuw        s7, a2, s7
                  slliw        a2, s7, 13
                  lbu          s10, 179(tp)
                  mul          s1, t6, s7
                  sh           s1, 72(tp)
                  divuw        s1, s7, s9
                  lb           s7, -221(tp)
                  lwu          s1, -236(tp) #end riscv_hazard_instr_stream_4
                  sllw         s11, s11, t6
                  bgeu         s0, tp, 2406f
                  remu         s6, a0, t2
2406:             ori          sp, t0, 1781
                  srlw         ra, a4, a3
                  fence
                  fence.i
                  subw         s4, s3, s4
                  xori         s8, a0, -147
                  mul          t3, s11, s10
                  auipc        tp, 830456
                  srli         t2, a1, 12
                  csrrs        s9, 0x340, s9
                  subw         a1, t6, a1
                  srliw        s1, t3, 26
                  slti         s6, t5, 462
                  srliw        t4, a5, 19
                  .4byte 0x00100073 # ebreak
                  sub          s5, s4, zero
                  mulw         t2, t3, t0
                  srliw        s3, a3, 23
                  mulw         zero, a3, a0
                  sltu         t2, s0, s5
                  xori         s3, t2, -702
                  subw         t1, s1, t0
                  divu         a1, a1, s5
                  nop
                  addw         t0, t6, a1
                  sltu         t3, a6, s6
                  csrrs        gp, 0x340, sp
                  remu         t2, ra, s1
                  mulhsu       a0, s9, s11
                  xori         s7, tp, 474
                  divu         zero, sp, a7
                  xor          t4, a5, s10
                  remuw        a1, s9, t3
                  slli         t3, t4, 32
                  bgeu         tp, s8, 2444f
                  sraw         t3, s8, t0
                  bgeu         zero, a2, 2454f
                  bne          sp, s9, 2457f
2444:             srl          a3, ra, s9
                  mulw         zero, s10, a0
                  srai         s8, s7, 46
                  csrrw        s3, 0x340, s9
                  srai         t6, s7, 28
                  sraw         s1, a1, a7
                  .4byte 0x00100073 # ebreak
                  csrrs        s1, 0x340, s10
                  csrrc        t0, 0x340, s3
                  beq          s3, a6, 2465f
2454:             or           a1, a3, s3
                  add          a0, s9, t1
                  slli         t0, s9, 3
2457:             bne          s10, t3, 2463f
                  mulhsu       a0, s8, sp
                  subw         a7, s2, a5
                  csrrc        t1, 0x340, a2
                  sll          s7, a7, s9
                  div          a3, a4, a7
2463:             sll          a3, t0, s10
                  lui          zero, 118359
2465:             or           s11, s7, ra
                  bltu         a1, s6, 2475f
                  srli         s10, a0, 14
                  andi         t3, ra, 1256
                  sub          s3, s4, a5
                  div          s10, s4, a5
                  csrrwi       a3, 0x340, 17
                  bgeu         tp, a0, 2479f
                  sra          t3, a5, s10
                  add          a3, t4, s1
2475:             sllw         s9, s1, sp
                  srl          a4, t0, a3
                  sra          s6, sp, tp
                  csrrci       s7, 0x340, 7
2479:             divu         tp, zero, a3
                  and          s1, tp, s10
                  nop
                  srli         a1, a5, 30
                  csrrw        s7, 0x340, tp
                  srli         tp, t0, 43
                  mulhsu       s7, s3, t6
                  .4byte 0x00100073 # ebreak
                  ori          s9, a4, -106
                  mulw         ra, a4, zero
                  .4byte 0x00100073 # ebreak
                  or           t2, s11, a6
                  sra          t2, s0, a2
                  divw         s6, s3, a5
                  bltu         s3, t6, 2510f
                  srai         s6, gp, 37
                  divw         t6, s2, sp
                  addw         a0, ra, t4
                  and          ra, t3, a4
                  remu         s4, t5, sp
                  bgeu         a6, t0, 2501f
                  addw         a4, s10, t6
2501:             srl          a3, t5, t0
                  sltu         s1, s10, a5
                  bgeu         a5, tp, 2508f
                  sll          gp, s9, tp
                  ori          s6, a0, 1924
                  slli         t0, zero, 55
                  div          t4, s1, t5
2508:             auipc        t6, 542805
                  addw         t4, s3, t4
2510:             or           s3, s8, s1
                  add          a7, tp, s6
                  csrrci       s7, 0x340, 0
                  bltu         s10, a2, 2518f
                  mulw         a2, t2, a5
                  slti         a0, a3, 1355
                  fence.i
                  slti         s7, tp, -1837
2518:             slli         s0, t4, 60
                  remu         a0, a2, s6
                  sll          s8, s0, a6
                  slli         t0, gp, 42
                  divuw        t6, s7, s1
                  fence.i
                  csrrw        s2, 0x340, s9
                  slli         s9, a4, 13
                  lui          sp, 948692
                  addi         a1, ra, 188
                  andi         s7, a3, -722
                  csrrsi       s9, 0x340, 20
                  slt          s3, a7, a2
                  fence
                  xor          a2, s9, s8
                  srliw        s5, s1, 6
                  mulhsu       a0, s7, s4
                  subw         s7, s3, s7
                  sltiu        t1, s9, -514
                  addi         zero, gp, -1017
                  bne          s1, t3, 2548f
                  bge          s8, t5, 2545f
                  slt          s5, s1, s4
                  bgeu         s4, t3, 2549f
                  srli         t4, t5, 20
                  sraw         tp, a1, gp
                  bltu         zero, s1, 2554f
2545:             bltu         t2, s2, 2549f
                  sraw         s6, t0, a5
                  srlw         s8, t1, a0
2548:             blt          s4, s5, 2550f
2549:             .4byte 0x00100073 # ebreak
2550:             srliw        s10, a3, 30
                  bne          s4, t3, 2559f
                  remuw        t0, s1, s0
                  fence
2554:             bne          a5, t3, 2574f
                  divu         t2, t2, t6
                  slti         t3, t6, -1319
                  fence
                  beq          t5, s2, 2559f
2559:             sraw         ra, a2, t5
                  slt          a3, t6, zero
                  add          s7, ra, s3
                  addiw        tp, s3, -1916
                  slt          s8, a0, t3
                  mulhu        a3, a2, s11
                  srliw        tp, t6, 5
                  xor          a1, s5, s11
                  csrrsi       s3, 0x340, 0
                  slliw        s7, a4, 0
                  mulhsu       t2, s8, zero
                  sub          t6, a0, zero
                  or           t6, ra, zero
                  slti         t2, a6, 1979
                  mul          gp, a5, gp
2574:             blt          s7, sp, 2584f
                  remu         s8, s8, t3
                  .4byte 0x00100073 # ebreak
                  csrrw        s2, 0x340, s1
                  srli         zero, s8, 14
                  addw         t0, ra, s5
                  srliw        t2, s11, 20
                  sra          a4, t5, t1
                  srai         t2, a0, 58
                  remw         t1, t3, a2
2584:             bge          s8, s4, 2603f
                  andi         s9, a6, 437
                  sub          t4, ra, a4
                  andi         s8, s3, -1990
                  subw         s7, a7, sp
                  srliw        ra, a6, 7
                  slti         zero, t2, 1153
                  csrrw        t6, 0x340, t3
                  addi         a2, zero, 820
                  sltiu        a1, a0, -577
                  divuw        t1, a6, gp
                  srliw        sp, zero, 23
                  div          a0, a4, s11
                  divu         t0, a4, s0
                  slti         s6, s9, 207
                  nop
                  auipc        gp, 738009
                  remw         s2, s3, zero
                  addiw        s4, s5, -586
2603:             srlw         t6, t4, a3
                  xor          ra, s6, s6
                  mulhsu       a4, zero, zero
                  csrrw        s11, 0x340, s10
                  srl          t2, s10, a7
                  or           a1, s7, s11
                  srl          s4, t0, a7
                  srliw        ra, s9, 7
                  sraiw        tp, gp, 7
                  mulh         s3, a5, s1
                  auipc        s11, 445061
                  blt          s3, t3, 2615f
2615:             bge          zero, s8, 2625f
                  and          s3, s1, s4
                  csrrsi       sp, 0x340, 7
                  and          a1, s2, tp
                  divuw        s9, a5, t2
                  csrrci       s10, 0x340, 13
                  csrrci       s11, 0x340, 0
                  slli         s8, s11, 61
                  csrrsi       t2, 0x340, 11
                  slti         s8, ra, 1909
2625:             lui          t6, 1008998
                  srliw        t0, zero, 21
                  div          a1, t3, t2
                  .4byte 0x00100073 # ebreak
                  srliw        s7, a7, 6
                  csrrw        s11, 0x340, zero
                  csrrwi       ra, 0x340, 22
                  mulhsu       s2, zero, s0
                  srliw        zero, s0, 25
                  sraw         s4, s4, t1
                  fence
                  sra          a7, a0, s9
                  remw         s10, sp, s2
                  sub          s1, s1, zero
                  xor          ra, t2, a6
                  ori          t0, ra, -1300
                  csrrwi       sp, 0x340, 15
                  divuw        t4, a0, s1
                  addiw        t1, ra, 883
                  bgeu         sp, zero, 2661f
                  srliw        t6, s4, 13
                  and          a4, a6, s8
                  or           a0, sp, s11
                  csrrs        zero, 0x340, a4
                  lui          a3, 597949
                  csrrsi       s1, 0x340, 0
                  bge          a2, a1, 2671f
                  divuw        s6, a4, s8
                  addi         a1, s1, 1587
                  nop
                  addiw        s6, t1, -1630
                  slli         s4, s2, 36
                  slli         s6, a1, 13
                  blt          t6, s4, 2660f
                  srliw        t6, t6, 25
2660:             divuw        a3, s4, s0
2661:             mul          t2, sp, tp
                  remuw        s5, s5, a7
                  or           s10, s11, zero
                  nop
                  sraiw        t0, a4, 1
                  csrrwi       s9, 0x340, 20
                  slliw        s2, a3, 27
                  nop
                  srl          t3, s6, t6
                  remu         ra, s3, a5
2671:             beq          a1, a4, 2675f
                  remuw        a7, s11, s6
                  div          s4, ra, t4
                  remw         s10, s5, ra
2675:             rem          t1, gp, gp
                  csrrc        s0, 0x340, s5
                  nop
                  mulhu        s1, tp, s8
                  sllw         t4, s11, a4
                  slt          a3, ra, s10
                  lui          t0, 462761
                  ori          s2, t1, 1895
                  mulh         t0, a6, s2
                  srai         s10, ra, 7
                  csrrwi       a0, 0x340, 7
                  sll          s7, s10, a5
                  remu         s7, t6, s8
                  nop
                  csrrwi       tp, 0x340, 1
                  remw         s8, a7, t5
                  slliw        s10, s6, 24
                  beq          s3, s6, 2704f
                  divuw        s7, tp, t2
                  mulhu        t2, t0, s10
                  ori          s9, sp, 488
                  sllw         t1, t4, s6
                  add          s11, a4, a4
                  bne          a2, s10, 2710f
                  sltu         a1, sp, a2
                  csrrwi       a1, 0x340, 6
                  mulhu        a7, s10, a1
                  beq          a1, s6, 2711f
                  blt          a6, s1, 2711f
2704:             csrrc        s1, 0x340, s10
                  csrrsi       a2, 0x340, 0
                  add          s10, s4, a2
                  mulw         s4, s8, gp
                  addiw        s8, s11, 1797
                  ori          s10, t5, 263
2710:             xor          sp, s9, t2
2711:             mulw         a0, s5, s8
                  remu         sp, a1, s0
                  slliw        s4, a6, 15
                  fence.i
                  sllw         t0, s8, t2
                  fence.i
                  sltiu        t6, s0, -1800
                  divuw        s1, tp, s11
                  slt          a4, t3, s7
                  addi         t1, s3, 1927
                  slt          t4, a6, a4
                  fence.i
                  srli         a7, s2, 1
                  slti         s7, ra, -1815
                  mulw         sp, a6, s2
                  bge          s2, t3, 2736f
                  addiw        s1, tp, 1370
                  slli         sp, t0, 6
                  sra          tp, s8, s2
                  mulhsu       s5, ra, s6
                  fence.i
                  slt          s3, s9, sp
                  srl          s10, a4, s10
                  sll          s4, a6, s5
                  xor          ra, s3, s2
2736:             bge          a0, s11, 2742f
                  fence.i
                  csrrci       a7, 0x340, 10
                  divw         s3, s10, t3
                  add          gp, s7, a3
                  csrrs        s9, 0x340, a6
2742:             bne          t6, gp, 2759f
                  sub          sp, s7, a4
                  csrrw        gp, 0x340, ra
                  mul          a3, t6, gp
                  bne          s10, a5, 2750f
                  beq          s11, s8, 2757f
                  addi         t6, t1, -969
                  csrrs        s8, 0x340, a0
2750:             mulhu        a0, a5, s0
                  xori         t2, s10, -1248
                  divw         s4, s8, s7
                  divu         ra, a5, s6
                  divw         gp, s4, a7
                  csrrw        t3, 0x340, s0
                  sltu         a7, s9, s5
2757:             remuw        zero, tp, tp
                  subw         s3, s6, t1
2759:             sltu         a7, a4, t2
                  csrrs        a3, 0x340, a6
                  slt          a4, t2, sp
                  csrrc        s2, 0x340, t1
                  fence.i
                  csrrwi       t0, 0x340, 10
                  divuw        gp, sp, a3
                  mul          t2, t0, t6
                  lui          t0, 299774
                  sltiu        t6, s9, 1816
                  divw         a3, tp, t2
                  addi         s4, s0, -1924
                  mulw         a7, s9, gp
                  mul          s5, s10, gp
                  srli         s8, tp, 29
                  csrrs        tp, 0x340, t6
                  srlw         s10, ra, ra
                  srl          t0, s10, s4
                  mulh         tp, s4, a2
                  srai         t3, t4, 25
                  csrrci       t0, 0x340, 0
                  beq          ra, sp, 2794f
                  srlw         t0, a6, s6
                  sltiu        s11, t6, 1001
                  srl          s4, a5, s5
                  slti         t4, t1, 916
                  mulhsu       s10, s3, s2
                  csrrci       a2, 0x340, 3
                  divu         a4, ra, s9
                  bltu         sp, s3, 2792f
                  mulhsu       a0, s11, t6
                  xori         t3, a7, 1671
                  xor          t1, a1, s4
2792:             rem          a4, s0, a7
                  mulh         s6, ra, ra
2794:             or           s6, a4, t4
                  rem          t2, t4, s3
                  csrrsi       t2, 0x340, 8
                  rem          s6, t3, a1
                  mulh         s7, s5, ra
                  blt          s9, t2, 2819f
                  lui          t6, 227843
                  sraiw        s6, s5, 27
                  divu         t2, s4, s7
                  andi         a2, s1, -1965
                  sraiw        zero, s2, 16
                  mulh         a1, s10, a5
                  sub          a3, a2, s11
                  bne          a6, s8, 2815f
                  mulw         s11, s9, a6
                  csrrw        a0, 0x340, s9
                  sub          t4, a6, a7
                  srai         s9, s7, 12
                  mul          s7, s11, ra
                  xor          sp, zero, ra
                  ori          ra, s5, 333
2815:             srli         s8, t5, 47
                  div          s5, a7, t6
                  bge          s11, a6, 2824f
                  andi         s11, t5, 974
2819:             sltiu        s7, t5, -524
                  or           s5, a0, s5
                  xor          t1, gp, t4
                  mul          s2, s8, s10
                  srl          a4, a5, t1
2824:             csrrci       t1, 0x340, 13
                  mulw         s9, ra, zero
                  ori          ra, t0, -660
                  slti         a1, s6, 1397
                  sll          s9, t0, s8
                  sllw         s5, zero, tp
                  div          s4, gp, a7
                  and          ra, s11, sp
                  srliw        a7, t5, 13
                  bge          t2, s11, 2838f
                  sra          s8, a3, t5
                  sraiw        t1, s5, 27
                  blt          s10, s0, 2838f
                  beq          a2, s0, 2843f
2838:             csrrw        t6, 0x340, a5
                  beq          s1, t6, 2849f
                  nop
                  addw         s9, s7, s6
                  div          t2, zero, sp
2843:             remw         a0, s3, t4
                  lui          a0, 791403
                  slt          tp, a1, t6
                  sltu         s4, s0, a4
                  remw         a7, s2, s8
                  csrrwi       a4, 0x340, 27
2849:             mulhu        a2, a1, s5
                  csrrw        a2, 0x340, t4
                  srliw        s0, s0, 24
                  sltu         s8, t2, s6
                  add          s6, tp, t3
                  slliw        ra, a7, 18
                  srliw        a3, sp, 25
                  sll          gp, s11, s11
                  csrrci       a3, 0x340, 0
                  slt          s0, ra, t5
                  mul          a2, t0, a3
                  addi         s0, t5, 941
                  sll          t4, sp, s2
                  sltu         s5, a7, s9
                  bne          s6, s1, 2882f
                  div          s5, a7, a0
                  rem          a2, tp, a5
                  subw         t0, s5, s2
                  sra          ra, s2, s3
                  auipc        a3, 89925
                  bgeu         t4, s9, 2883f
                  fence.i
                  addw         t0, s11, a0
                  slliw        s0, s3, 10
                  .4byte 0x00100073 # ebreak
                  csrrc        t6, 0x340, s3
                  fence.i
                  add          s7, s1, t2
                  mulhu        t3, sp, t6
                  blt          t0, zero, 2883f
                  remu         s7, s2, a2
                  divw         gp, t3, a1
                  srai         a7, ra, 13
2882:             srlw         s9, s8, s0
2883:             add          s10, s10, s6
                  sll          a2, t3, a3
                  fence
                  csrrc        s8, 0x340, s0
                  bgeu         s3, s5, 2889f
                  beq          a2, t2, 2898f
2889:             lui          t6, 320996
                  csrrw        t3, 0x340, s9
                  remw         s9, s8, a6
                  csrrci       t4, 0x340, 18
                  bgeu         s2, a4, 2910f
                  lui          s2, 275974
                  sraw         t2, a7, s10
                  csrrci       sp, 0x340, 6
                  rem          s1, s4, a0
2898:             srl          t6, a2, s2
                  xori         gp, a5, 691
                  csrrwi       s11, 0x340, 13
                  slti         sp, t6, 2013
                  blt          s1, t1, 2912f
                  divu         s11, zero, t6
                  srliw        t3, ra, 21
                  sllw         s2, s9, a5
                  sll          t1, s6, tp
                  div          s10, a6, a7
                  sra          a4, s6, s2
                  csrrwi       s1, 0x340, 2
2910:             slliw        s4, t6, 3
                  addw         a2, a3, tp
2912:             csrrw        a7, 0x340, s2
                  remu         s1, s11, a5
                  slti         gp, s4, -1184
                  addi         a4, a7, 1373
                  divuw        t0, t0, gp
                  mulhsu       a1, s3, gp
                  bltu         s6, s7, 2935f
                  srlw         t1, ra, s3
                  srliw        gp, a6, 12
                  add          a3, a1, a6
                  srlw         s10, s5, a0
                  remw         a1, s3, ra
                  sraw         t4, s9, a3
                  srl          t1, s8, ra
                  xori         a3, a6, -538
                  bge          a7, ra, 2933f
                  sltiu        s2, sp, -1917
                  sllw         t1, sp, s0
                  divu         a7, s6, a6
                  bne          a3, s5, 2939f
                  nop
2933:             csrrci       gp, 0x340, 0
                  remw         s3, s6, s9
2935:             bne          a6, zero, 2952f
                  csrrs        t1, 0x340, s2
                  ori          a1, a5, 58
                  slti         s3, t4, 18
2939:             sll          s3, t5, a6
                  csrrw        t1, 0x340, a1
                  fence.i
                  remuw        t4, s11, a0
                  csrrs        s3, 0x340, a1
                  div          s7, ra, s10
                  sltu         zero, t1, s1
                  slt          t6, a7, t2
                  div          t3, s3, t4
                  csrrci       t1, 0x340, 0
                  slti         zero, t5, 1403
                  and          t2, a4, t0
                  sra          a7, s8, a6
2952:             divu         t6, t1, gp
                  and          s6, tp, s4
                  andi         a1, t6, 847
                  subw         a4, s3, s9
                  mulh         t2, t1, a0
                  sraiw        s9, t4, 30
                  fence.i
                  mulw         t4, t3, gp
                  remuw        ra, s1, gp
                  srlw         sp, t4, t3
                  div          s10, a2, t6
                  addi         a7, sp, -1888
                  srai         t3, s1, 3
                  divuw        gp, zero, a1
                  blt          t5, t0, 2968f
                  mulw         a1, zero, t0
2968:             andi         t4, zero, -675
                  mulh         a1, t1, t3
                  mulhsu       s8, ra, s11
                  srai         gp, gp, 22
                  srlw         t0, a5, a2
                  remuw        gp, a1, s0
                  srlw         s10, a2, t1
                  addiw        t6, t4, 1793
                  sraiw        s6, a1, 28
                  remu         a1, a7, ra
                  bltu         zero, a0, 2997f
                  csrrw        a2, 0x340, a5
                  srlw         s4, zero, zero
                  mulhu        s10, t5, s3
                  sra          s2, s11, zero
                  sub          s9, a1, a6
                  slti         s1, a2, 995
                  fence
                  div          s7, s10, t1
                  or           t2, a5, s2
                  or           sp, a4, s6
                  and          gp, s8, t0
                  csrrw        ra, 0x340, a2
                  slti         s2, s5, 615
                  csrrs        tp, 0x340, s0
                  remu         t4, a2, s9
                  slt          t0, s0, a6
                  csrrwi       sp, 0x340, 6
                  sltu         s5, s3, s2
2997:             mulh         a4, ra, t2
                  sllw         t6, t2, a5
                  bne          sp, s4, 3019f
                  remu         a0, a7, t5
                  addi         s4, s0, 1449
                  auipc        s2, 3739
                  sltiu        s0, s8, 1887
                  csrrci       a1, 0x340, 10
                  csrrc        sp, 0x340, sp
                  csrrsi       a7, 0x340, 0
                  csrrsi       s8, 0x340, 18
                  slt          a4, tp, t5
                  divu         gp, s2, a6
                  srlw         a0, s6, a6
                  sraw         zero, s7, t6
                  sltu         t4, t5, a3
                  fence.i
                  remu         s4, s3, s4
                  auipc        s4, 410172
                  remuw        tp, a0, s9
                  auipc        a3, 537762
                  divuw        s1, a6, zero
3019:             slli         s1, t1, 18
                  ori          s4, tp, 582
                  addi         t2, t4, 874
                  addiw        a4, s0, 815
                  csrrci       s9, 0x340, 0
                  srlw         s4, t3, s9
                  beq          t0, t4, 3035f
                  remuw        t0, t1, a5
                  divuw        a2, t0, a5
                  slliw        t1, a1, 0
                  mulw         sp, s9, a0
                  divu         s7, gp, t0
                  bge          ra, t0, 3043f
                  csrrs        t2, 0x340, a0
                  xori         t1, s1, 1857
                  remuw        t2, s0, t1
3035:             csrrc        zero, 0x340, tp
                  mulh         s11, t4, gp
                  bne          t2, s7, 3038f
3038:             csrrwi       t0, 0x340, 30
                  blt          a0, a3, 3044f
                  divuw        s8, a5, t2
                  mulw         sp, a1, a1
                  beq          a4, zero, 3051f
3043:             bne          t3, s0, 3050f
3044:             srl          a1, s4, t4
                  bltu         s3, a6, 3055f
                  .4byte 0x00100073 # ebreak
                  addi         sp, gp, -509
                  srli         a2, t1, 62
                  sllw         zero, s9, s5
3050:             lui          s8, 893631
3051:             srli         s11, s1, 51
                  divuw        ra, s9, t4
                  sraiw        tp, s11, 27
                  bge          t6, s4, 3058f
3055:             bgeu         sp, a3, 3059f
                  and          gp, t4, s6
                  addw         s3, t1, a5
3058:             divw         s5, a7, a6
3059:             slti         s9, a6, 1664
                  ori          a3, t2, -1695
                  sraw         s1, s6, a6
                  fence.i
                  div          t4, t0, t6
                  xor          s3, a3, s11
                  csrrsi       s8, 0x340, 0
                  slliw        s6, a0, 11
                  nop
                  sll          t2, t4, t4
                  bne          s3, s4, 3079f
                  xori         t2, a3, -753
                  nop
                  mul          s9, a6, t6
                  sra          s11, t3, s2
                  beq          t1, t6, 3079f
                  mulh         t1, sp, t6
                  sllw         s3, s9, s9
                  divuw        gp, a2, a4
                  mulh         a3, s4, s2
3079:             add          zero, tp, s4
                  mulhu        ra, a2, s9
                  xor          zero, s9, s3
                  xor          s3, a1, s2
                  bne          a3, s1, 3087f
                  rem          s6, s4, s3
                  addi         a1, s4, 1637
                  sraiw        s5, s2, 11
3087:             addi         s8, t5, -1297
                  andi         ra, t6, 663
                  ori          s9, t5, -2027
                  bgeu         s9, t1, 3110f
                  andi         t4, gp, -453
                  mul          s2, t2, s3
                  .4byte 0x00100073 # ebreak
                  divw         s8, a4, s11
                  subw         t1, s3, tp
                  srli         s2, a0, 21
                  remu         t0, t5, a5
                  csrrs        a2, 0x340, tp
                  srlw         s4, t1, s8
                  csrrci       t2, 0x340, 0
                  ori          s1, t4, 1662
                  .4byte 0x00100073 # ebreak
                  xor          t2, gp, s8
                  slliw        s9, a5, 15
                  sra          tp, t0, a5
                  addi         a7, zero, 2011
                  csrrs        t0, 0x340, gp
                  slt          s3, s7, gp
                  sllw         s7, t2, s11
3110:             srl          a7, t3, t0
                  bltu         t2, a7, 3123f
                  sraw         s2, s1, s11
                  csrrwi       a1, 0x340, 0
                  sra          s11, a7, s9
                  srai         a7, s11, 37
                  mulh         s1, s7, s0
                  div          s0, s8, a0
                  mulhu        a1, s10, s2
                  addw         t4, s10, s6
                  fence.i
                  csrrsi       s5, 0x340, 28
                  csrrci       ra, 0x340, 20
3123:             divu         s11, t1, s5
                  addi         t2, a7, 344
                  csrrwi       s7, 0x340, 2
                  fence
                  remu         t1, t5, tp
                  sll          s7, s10, t0
                  mulhu        s8, gp, tp
                  remuw        t1, s11, s1
                  or           s6, gp, s10
                  sub          s9, t3, s11
                  divu         t4, s1, s3
                  mulw         s3, gp, s8
                  andi         t0, s3, -1399
                  slt          sp, ra, s1
                  sltu         s9, s11, a1
                  sltiu        a3, s2, -672
                  slliw        a4, s0, 4
                  remu         t6, a5, s6
                  srlw         s4, t5, a7
                  sra          a3, t6, t1
                  div          tp, s1, t3
                  sltu         tp, s2, a1
                  bltu         s9, tp, 3162f
                  slli         s7, t1, 33
                  rem          a0, t4, t0
                  bgeu         t4, s6, 3162f
                  blt          s10, s7, 3151f
                  sra          a3, sp, a6
3151:             bne          a0, zero, 3153f
                  addw         zero, s10, s3
3153:             fence.i
                  and          s2, t3, t6
                  andi         s7, s1, 1227
                  or           a7, s8, a4
                  bltu         s0, sp, 3165f
                  addi         t6, zero, 8 #init loop 0 counter
                  andi         a1, a6, 1967
                  mulw         a2, t3, s10
                  sraiw        s11, s0, 10
                  mulw         s7, t2, s6
                  addi         a3, zero, -13 #init loop 0 limit
                  fence.i
                  nop
                  sraw         zero, s3, s2
                  sub          a0, a2, s0
                  csrrs        zero, 0x340, a4
                  divu         s2, s6, s0
sub_1_79_0_t:     add          s8, a4, s8
                  .4byte 0x00100073 # ebreak
                  srl          sp, tp, s2
                  srai         s2, gp, 62
                  auipc        t2, 680361
                  sraiw        s9, t1, 17
                  auipc        zero, 323381
                  csrrw        s0, 0x340, s2
                  and          s1, a4, t4
                  srl          t1, a5, a4
                  subw         a2, t1, s10
                  addi         t6, t6, -8 #update loop 0 counter
                  csrrc        a0, 0x340, s1
                  srlw         gp, a5, a0
                  bge          t6, a3, sub_1_79_0_t #branch for loop 0
                  remuw        t1, t0, a7
                  rem          a2, a4, s1
                  add          s10, s11, a5
                  csrrs        t4, 0x340, a6
                  csrrci       sp, 0x340, 21
3162:             beq          a7, s9, 3176f
                  xori         s8, a7, -1841
                  srli         s8, s0, 5
3165:             slli         gp, t5, 58
                  csrrsi       a1, 0x340, 6
                  mulw         t0, s8, s5
                  remuw        s4, a3, s9
                  add          s11, sp, a3
                  slli         s0, s4, 18
                  remuw        a4, a6, a5
                  remu         s5, s0, s5
                  csrrsi       s6, 0x340, 0
                  csrrc        sp, 0x340, t1
                  csrrw        ra, 0x340, a5
3176:             sraiw        s9, s4, 13
                  srl          sp, t5, s4
                  slli         a0, a4, 30
                  xori         sp, s5, -1581
                  divuw        s8, s9, t6
                  slliw        s9, s3, 19
                  blt          t2, t4, 3188f
                  csrrw        s1, 0x340, a6
                  sll          s8, s11, s9
                  mul          s10, t6, a2
                  divuw        s11, t1, s6
                  addiw        sp, s8, -1241
3188:             sra          s8, a0, s5
                  sltu         s0, t2, a1
                  csrrwi       a1, 0x340, 23
                  csrrsi       a3, 0x340, 0
                  and          gp, s4, s6
                  csrrc        a3, 0x340, a2
                  xor          s2, s6, t3
                  and          s10, s8, t4
                  mulhu        s8, t5, t1
                  andi         s0, s6, 1598
                  srlw         a7, a3, s11
                  bltu         s8, sp, 3209f
                  mulw         t0, t2, a1
                  .4byte 0x00100073 # ebreak
                  addi         s5, s10, -552
                  remuw        t6, s1, s0
                  add          t6, a3, s4
                  divu         s3, s10, s7
                  csrrsi       gp, 0x340, 18
                  or           s4, sp, s7
                  and          s5, gp, t1
3209:             or           s11, s3, t0
                  divw         a4, s0, sp
                  slliw        tp, ra, 11
                  srliw        t2, t0, 0
                  sub          a3, t4, s5
                  bne          a0, sp, 3221f
                  add          a2, t6, s6
                  addi         t3, s2, -1699
                  mulh         s5, gp, s3
                  slli         a2, tp, 47
                  bne          t3, sp, 3231f
                  divuw        s0, a6, a3
3221:             lui          a1, 665958
                  sltiu        s2, s4, 1705
                  sraw         s3, s0, s9
                  xor          a4, a3, s7
                  add          s9, zero, s4
                  xor          s5, a7, gp
                  bgeu         a6, a7, 3229f
                  subw         t4, s9, sp
3229:             xor          a4, s8, s2
                  blt          ra, s1, 3249f
3231:             sraw         tp, a3, a0
                  bltu         zero, t0, 3238f
                  srli         gp, s5, 8
                  mulw         s7, s5, s2
                  sllw         tp, ra, gp
                  sub          t4, zero, s9
                  csrrci       sp, 0x340, 4
3238:             csrrs        t2, 0x340, a7
                  srlw         t6, t3, s0
                  srliw        s8, gp, 1
                  fence
                  auipc        t6, 1004106
                  slt          s9, s11, t4
                  csrrsi       tp, 0x340, 9
                  or           s9, s2, t0
                  sllw         sp, s9, t3
                  sltu         s1, a7, a4
                  and          s2, a6, a2
                  addi         s11, zero, -6 #init loop 1 counter
                  srli         t0, s4, 15
                  div          s8, s6, tp
                  slt          s3, t2, ra
                  divu         s6, a5, tp
                  addi         ra, zero, 13 #init loop 1 limit
                  srliw        zero, s8, 19
                  sub          t1, s5, t6
sub_1_89_1_t:     ori          a2, sp, -458
                  csrrwi       s6, 0x340, 6
                  csrrc        s3, 0x340, a0
                  addi         s11, s11, 6 #update loop 1 counter
                  sub          sp, a7, t6
                  addi         t4, zero, -8 #init loop 0 counter
                  xor          tp, t0, s1
                  addi         s2, zero, 5 #init loop 0 limit
sub_1_89_0_t:     addiw        s3, zero, 2040
                  addi         s1, s1, -9
                  mulhu        t3, t6, a4
                  addi         t4, t4, 10 #update loop 0 counter
                  nop
                  and          s4, t1, s10
                  blt          t4, s2, sub_1_89_0_t #branch for loop 0
                  remw         a7, sp, s9
                  bltu         s11, ra, sub_1_89_1_t #branch for loop 1
                  div          zero, tp, s5
3249:             bge          a1, s6, 3269f
                  la           ra, region_0+229 #start riscv_load_store_rand_instr_stream_7
                  lb           t3, 702(ra)
                  lb           s1, -18(ra)
                  lbu          s2, 223(ra)
                  lbu          s11, 934(ra)
                  sh           a3, 699(ra)
                  csrrci       s8, 0x340, 19
                  lbu          a0, 1310(ra)
                  ld           s6, 715(ra)
                  .4byte 0x00100073 # ebreak
                  xori         s1, t3, -875
                  sltiu        t2, t1, 126
                  fence
                  sw           s4, 1511(ra)
                  mulw         a4, s3, t3
                  srl          t6, s11, a0
                  lbu          s7, 1655(ra)
                  remw         a1, s1, s7
                  sb           s7, 826(ra)
                  lhu          s0, 579(ra)
                  auipc        s2, 742009
                  sra          t0, s3, t3
                  divu         s6, a3, ra
                  lb           zero, 1388(ra)
                  or           s10, t1, s3
                  csrrwi       s3, 0x340, 17
                  auipc        sp, 731800
                  sb           t6, 725(ra)
                  lbu          a2, 1348(ra)
                  sb           t0, 1253(ra)
                  lhu          s9, 1025(ra)
                  slt          a4, a6, a3
                  andi         t2, s5, 994
                  sb           s10, 1688(ra)
                  sltiu        gp, a5, 539
                  lb           t2, 838(ra)
                  lh           t6, 1277(ra)
                  lb           a1, 1668(ra) #end riscv_load_store_rand_instr_stream_7
                  divw         a4, t3, a0
                  csrrwi       s11, 0x340, 15
                  xor          t6, s5, s5
                  sra          s2, s10, t1
                  srlw         s6, a3, tp
                  ori          sp, s7, 189
                  csrrwi       s11, 0x340, 17
                  slti         s6, s6, -248
                  srl          t0, a4, a7
                  rem          t0, t2, a4
                  slti         t4, s4, -640
                  rem          s6, s4, a6
                  and          a1, t5, s7
                  sltiu        a2, s6, -1631
                  remuw        a2, a5, s5
                  div          a1, t0, s1
                  csrrw        t2, 0x340, t4
                  bltu         a0, a3, 3276f
                  beq          t6, s10, 3273f
3269:             srlw         a2, sp, ra
                  slli         t2, s3, 42
                  divuw        a4, gp, t0
                  sltiu        s3, a0, 1514
3273:             mulh         t2, a7, a5
                  sra          s10, a0, a4
                  srliw        sp, s0, 19
3276:             csrrs        s9, 0x340, a3
                  addi         t3, t1, 1208
                  mulh         s8, s0, s10
                  and          gp, a7, t5
                  sra          a7, tp, t0
                  bltu         a4, t4, 3285f
                  bne          s10, a7, 3302f
                  addw         t0, sp, a1
                  xori         a3, ra, 1040
3285:             csrrwi       a3, 0x340, 27
                  sltiu        tp, s9, -1088
                  bge          s0, s10, 3289f
                  subw         s6, t2, a3
3289:             csrrci       a4, 0x340, 0
                  divu         s7, sp, t5
                  fence
                  mulhu        a7, s0, a5
                  mul          s8, t0, a5
                  subw         s10, sp, ra
                  bne          s1, a4, 3305f
                  divuw        gp, s6, s7
                  and          s2, s8, s9
                  divuw        s5, s4, a6
                  .4byte 0x00100073 # ebreak
                  addi         a2, s1, 1613
                  mulhsu       a0, zero, ra
3302:             remw         s1, s0, t0
                  sll          s10, s7, t1
                  mulhsu       s4, s2, tp
3305:             csrrwi       s0, 0x340, 12
                  xor          a1, ra, s10
                  andi         gp, t5, 546
                  mul          s3, s7, s7
                  rem          t2, s9, s3
                  addi         s8, t0, 747
                  slliw        a0, t1, 23
                  mulhsu       a7, a7, t6
                  xor          sp, s11, t0
                  csrrsi       s0, 0x340, 22
                  csrrw        t3, 0x340, a5
                  lui          t2, 175489
                  csrrwi       s7, 0x340, 21
                  sraiw        t0, a2, 0
                  bgeu         t5, gp, 3329f
                  divw         s7, a6, t5
                  addiw        s10, a0, -830
                  bgeu         t6, zero, 3332f
                  csrrci       a2, 0x340, 0
                  ori          s7, s8, 121
                  and          t2, tp, s9
                  remw         s6, s7, tp
                  sub          s5, t4, t3
                  divu         ra, gp, s3
3329:             slt          a3, s1, a3
                  fence.i
                  sub          s0, s2, s5
3332:             rem          gp, t5, s5
                  csrrwi       s0, 0x340, 29
                  auipc        a1, 94285
                  addiw        s11, s7, 1144
                  sltu         t0, t3, s0
                  ori          a4, zero, -450
                  mulhu        gp, a4, a3
                  csrrc        s9, 0x340, t1
                  srlw         ra, a7, s11
                  mulw         s7, t2, s8
                  auipc        a1, 170710
                  mul          a0, s5, t0
                  srlw         t3, t0, a2
                  ori          t6, a4, -1246
                  slliw        s3, t3, 4
                  mulh         ra, a4, s4
                  add          a4, ra, s5
                  remw         ra, s8, s6
                  lui          t6, 216674
                  slli         t2, tp, 28
                  xor          s10, a5, t5
                  remuw        s4, s1, s5
                  slt          s8, t4, s10
                  blt          a0, t1, 3360f
                  csrrw        t3, 0x340, t3
                  slliw        t6, t5, 25
                  remuw        s8, a2, s7
                  srliw        s5, s6, 0
3360:             slt          tp, s0, t2
                  sra          a2, s7, t3
                  slliw        s6, t6, 19
                  srliw        t1, s4, 13
                  csrrwi       ra, 0x340, 1
                  mul          t3, ra, a2
                  rem          a4, t6, a0
                  ori          ra, t5, 513
                  sltiu        a1, s1, 264
                  srai         a2, zero, 37
                  csrrsi       t2, 0x340, 14
                  sraiw        sp, a2, 17
                  sraw         s0, s9, s7
                  div          ra, s2, t3
                  rem          s2, s8, s2
                  srli         t3, a7, 53
                  srliw        s8, s10, 0
                  subw         s8, ra, s7
                  sub          a7, s0, s1
                  sllw         t0, t0, s6
                  sltiu        s9, t1, -1183
                  .4byte 0x00100073 # ebreak
                  rem          s0, a7, a6
                  auipc        s10, 1014779
                  srai         s2, t2, 49
                  sraiw        t6, a1, 28
                  mul          s8, s10, s8
                  csrrwi       ra, 0x340, 2
                  sub          a4, gp, t1
                  mulh         t1, s5, s2
                  mulhsu       s4, gp, s3
                  add          s5, a0, a5
                  lui          s3, 743600
                  sraiw        ra, a7, 12
                  addiw        t6, a6, -1197
                  sra          sp, s11, t3
                  csrrwi       t1, 0x340, 6
                  divuw        t4, t4, s8
                  srl          a2, t0, ra
                  mulhu        a3, s1, t6
                  csrrci       s10, 0x340, 29
                  div          t1, a1, s2
                  bne          sp, t3, 3406f
                  mulw         s11, s5, s7
                  divw         a1, a6, s5
                  bge          zero, a2, 3417f
3406:             csrrw        s2, 0x340, s11
                  divu         a7, s5, a3
                  auipc        tp, 780907
                  bgeu         sp, t0, 3423f
                  divw         a2, s4, zero
                  slt          t3, a4, t5
                  or           a3, t4, s9
                  sub          gp, t1, a0
                  sra          s5, t3, a0
                  remuw        s11, s9, t3
                  divuw        a7, t2, s3
3417:             ori          tp, s11, 1248
                  subw         a2, a2, t6
                  srli         t2, s2, 52
                  blt          s6, s11, 3437f
                  sraiw        a0, s11, 23
                  divuw        a2, t2, t0
3423:             bne          t1, s4, 3431f
                  addiw        s11, s1, 1645
                  bgeu         t4, a2, 3439f
                  divu         ra, tp, a4
                  bne          t5, a1, 3444f
                  or           gp, s11, a4
                  sltu         t6, s0, ra
                  subw         s8, t1, a5
3431:             subw         a1, s4, t6
                  csrrwi       s0, 0x340, 12
                  subw         s6, t4, a6
                  bne          s9, s3, 3440f
                  divuw        t2, s8, a6
                  csrrwi       a4, 0x340, 21
3437:             sra          a2, s5, a3
                  csrrw        s8, 0x340, ra
3439:             andi         t0, s0, 529
3440:             or           s8, t2, s0
                  fence
                  xor          s3, a6, s7
                  csrrs        s5, 0x340, s9
3444:             sraw         s8, zero, a7
                  addi         s7, s8, 855
                  srlw         a0, s9, ra
                  csrrc        t3, 0x340, t1
                  slli         s8, gp, 11
                  csrrw        s10, 0x340, s7
                  fence
                  bne          s1, a7, 3459f
                  remu         t4, a1, t3
                  bltu         t1, s3, 3457f
                  blt          tp, s7, 3464f
                  fence
                  sllw         sp, t5, tp
3457:             addiw        s7, s10, 1948
                  csrrci       a7, 0x340, 0
3459:             csrrsi       sp, 0x340, 0
                  csrrsi       tp, 0x340, 0
                  srli         a1, a5, 29
                  rem          s0, s2, s10
                  bgeu         a0, s6, 3480f
3464:             andi         gp, ra, 905
                  sllw         s9, s5, s2
                  subw         t1, a7, s4
                  addw         a0, s9, a4
                  remu         s5, s2, s0
                  srli         zero, a2, 53
                  lui          s11, 335148
                  addi         s4, zero, 5 #init loop 1 counter
                  addi         s8, zero, -11 #init loop 1 limit
sub_1_78_1_t:     sltu         s9, s5, s0
                  divu         zero, a1, a1
                  addi         s4, s4, -9 #update loop 1 counter
                  addi         ra, zero, -4 #init loop 0 counter
                  addi         a7, zero, -5 #init loop 0 limit
sub_1_78_0_t:     mulhu        a0, a6, s1
                  addi         ra, ra, -2 #update loop 0 counter
                  srai         s6, gp, 59
                  bge          ra, a7, sub_1_78_0_t #branch for loop 0
                  csrrsi       s0, 0x340, 17
                  bge          s4, s8, sub_1_78_1_t #branch for loop 1
                  .4byte 0x00100073 # ebreak
                  sra          s0, a5, t2
                  srlw         a4, zero, s8
                  slliw        s1, gp, 11
                  bge          s2, a1, 3476f
                  la           s2, region_0+457 #start load_store_instr_stream_2
                  la           sp, region_0+68 #start load_store_instr_stream_0
                  la           t4, region_0+437 #start load_store_instr_stream_1
                  lhu          s3, 21(t4)
                  lbu          s1, -433(s2)
                  lhu          a2, 237(s2)
                  sb           t6, 14(t4)
                  lb           s3, -7(sp)
                  lb           s7, 37(t4)
                  la           t3, region_0+1783 #start load_store_instr_stream_3
                  lh           s6, 457(s2)
                  lb           a3, 11(t3)
                  lbu          t2, 51(sp)
                  lbu          a1, 10(t4)
                  lb           t6, 1(t3)
                  lh           s4, 1269(s2)
                  lb           s0, 23(sp)
                  lbu          s4, 12(t3)
                  lb           s9, 1000(s2)
                  lbu          s3, -202(s2)
                  lh           s0, 35(t4)
                  lb           a2, 11(t3)
                  lbu          a0, -416(s2)
                  lb           s0, 238(s2)
                  sb           t5, -32(t4)
                  lb           t1, 64(sp)
                  lbu          ra, 72(s2) #end load_store_instr_stream_2
                  lbu          t0, 7(t3) #end load_store_instr_stream_3
                  lh           ra, -22(sp)
                  lh           gp, 55(t4) #end load_store_instr_stream_1
                  sh           s3, -14(sp)
                  sw           s11, -64(sp) #end load_store_instr_stream_0
                  divuw        s3, s4, ra
3476:             or           a1, s0, t3
                  auipc        s4, 888450
                  bge          t3, s1, 3479f
3479:             mulw         s8, s11, a7
3480:             mul          s8, a2, s8
                  addiw        a3, a0, 961
                  .4byte 0x00100073 # ebreak
                  bltu         s2, s1, 3493f
                  slt          s4, s7, s5
                  bgeu         gp, s9, 3502f
                  bne          s1, s7, 3500f
                  sraiw        a1, t0, 7
                  bgeu         s0, s9, 3498f
                  .4byte 0x00100073 # ebreak
                  lui          tp, 257910
                  sllw         s9, a0, gp
                  bltu         a1, t4, 3512f
3493:             addiw        s7, s6, 2017
                  srl          t1, t6, s2
                  sraw         sp, t4, t0
                  subw         t4, t5, a6
                  add          ra, s8, ra
3498:             bge          t4, a1, 3503f
                  bltu         s3, s3, 3503f
3500:             divuw        a4, s0, t0
                  rem          s6, s5, zero
3502:             sraw         zero, s6, zero
3503:             fence.i
                  sra          s8, s1, ra
                  sltu         t4, tp, t3
                  andi         t2, a4, 263
                  subw         s7, t3, a2
                  and          zero, t4, tp
                  fence
                  mulhu        s5, ra, a4
                  addi         t0, s11, 70
3512:             mul          tp, s2, s11
                  sra          s9, a4, a3
                  xor          a7, s10, a2
                  subw         t4, t6, s4
                  bltu         a7, t0, 3536f
                  subw         s7, t2, sp
                  bge          s7, s1, 3522f
                  remuw        s5, zero, a0
                  .4byte 0x00100073 # ebreak
                  csrrci       gp, 0x340, 0
3522:             csrrci       zero, 0x340, 0
                  sltiu        t3, a4, -1168
                  mulhsu       a7, t3, s9
                  bltu         a4, t6, 3531f
                  csrrsi       t0, 0x340, 26
                  subw         tp, a7, s6
                  csrrci       s0, 0x340, 29
                  csrrci       t3, 0x340, 0
                  or           s2, s8, s8
3531:             bltu         s0, a7, 3543f
                  andi         t4, a3, 406
                  sub          t6, a7, tp
                  nop
                  slli         s3, ra, 19
3536:             mulh         t4, t0, t6
                  csrrci       s10, 0x340, 8
                  srai         t6, t2, 6
                  rem          s6, gp, t6
                  csrrsi       t4, 0x340, 0
                  subw         s6, s5, s3
                  slli         a0, t0, 50
3543:             csrrw        s0, 0x340, sp
                  divu         s8, a2, a0
                  mulhu        s1, t3, s6
                  slliw        ra, gp, 24
                  fence
                  srli         t0, a1, 8
                  srli         t6, s0, 22
                  xori         a2, t6, 1719
                  slli         s9, s3, 45
                  bne          a3, s10, 3566f
                  csrrci       s3, 0x340, 30
                  rem          s0, a5, t6
                  mulw         t6, s7, t5
                  slliw        t0, s11, 25
                  remuw        zero, gp, s4
                  mul          s4, ra, t4
                  bgeu         s0, a4, 3569f
                  andi         a3, s11, 1416
                  xor          gp, a0, s9
                  subw         tp, s5, t1
                  div          s0, s4, s4
                  andi         s3, t0, 657
                  sltu         sp, sp, s9
3566:             sub          s10, s1, s7
                  srli         a7, s6, 44
                  slli         t4, a3, 1
3569:             sltu         t6, s8, s8
                  slti         s4, s8, -129
                  fence.i
                  addiw        s10, a1, -49
                  blt          a6, s0, 3575f
                  sll          s0, s6, a5
3575:             sll          a4, a3, s5
                  csrrwi       gp, 0x340, 16
                  csrrci       s0, 0x340, 15
                  sllw         t6, zero, sp
                  sraw         zero, ra, a7
                  sra          s1, a3, t6
                  bltu         s0, ra, 3588f
                  auipc        s0, 558425
                  csrrwi       a1, 0x340, 5
                  bgeu         s10, a0, 3594f
                  div          s0, s1, s3
                  sraiw        s2, a6, 18
                  addiw        s9, s0, 1136
3588:             csrrs        a3, 0x340, t3
                  sllw         s0, s4, s4
                  addiw        t3, a4, -1685
                  remw         a4, a5, a3
                  fence.i
                  srliw        s3, s7, 12
3594:             divu         s0, s6, t1
                  xor          s0, s2, t6
                  mulhu        s6, gp, a5
                  rem          s4, t1, s0
                  slti         t1, a5, 137
                  la           s1, region_1+877 #start riscv_load_store_hazard_instr_stream_2
                  sb           s0, -8(s1)
                  rem          s6, sp, t6
                  lbu          s2, -8(s1)
                  csrrsi       a1, 0x340, 20
                  lbu          s0, -8(s1)
                  lhu          gp, 55(s1)
                  lh           ra, 67(s1)
                  csrrci       t4, 0x340, 0
                  sw           gp, -201(s1)
                  mulw         t2, gp, s11
                  lw           a7, -201(s1)
                  auipc        s3, 691976
                  lb           a0, -201(s1)
                  csrrs        s0, 0x340, tp
                  lb           t0, -164(s1)
                  lb           a2, -164(s1)
                  lbu          s9, -112(s1)
                  lb           s6, -112(s1)
                  sb           s6, -112(s1)
                  sb           s0, -112(s1)
                  lb           a3, -196(s1)
                  lbu          s8, -248(s1)
                  lh           ra, -245(s1) #end riscv_load_store_hazard_instr_stream_2
                  addw         a2, s9, s3
                  addi         zero, t2, -777
                  addiw        a1, a0, -1919
                  slli         a2, ra, 11
                  addiw        t6, s0, 1894
                  sltu         s7, t0, t4
                  sraw         s3, a7, sp
                  andi         s11, a6, 54
                  sltu         tp, t0, tp
                  csrrsi       t1, 0x340, 21
                  andi         a1, a4, 874
                  csrrc        gp, 0x340, s1
                  sltiu        s9, s11, -706
                  csrrs        s5, 0x340, a1
                  sraw         s9, s0, a6
                  bltu         tp, s10, 3615f
3615:             or           a1, s9, s7
                  remw         gp, t5, sp
                  srli         s5, t4, 22
                  srliw        s1, a3, 21
                  auipc        s9, 763969
                  auipc        s7, 142770
                  csrrc        s0, 0x340, zero
                  bne          tp, s2, 3634f
                  csrrw        s6, 0x340, s8
                  addi         a2, s3, 790
                  andi         s6, zero, -614
                  mulw         a1, s0, s3
                  remu         a0, a4, s3
                  remw         t3, a5, gp
                  csrrs        a2, 0x340, a2
                  csrrci       gp, 0x340, 0
                  add          a0, sp, gp
                  addi         a2, a2, 1239
                  remuw        t0, t4, t0
3634:             and          t2, a2, t6
                  srlw         s10, s7, a1
                  bgeu         a3, s5, 3638f
                  sltu         a2, s11, a0
3638:             or           s3, a3, t4
                  srliw        t0, t1, 29
                  ori          sp, t3, 310
                  sraiw        s0, t6, 8
                  ori          t3, a0, -1035
                  and          sp, ra, tp
                  sub          s10, s7, a1
                  mul          sp, a6, t4
                  xor          s11, s7, s6
                  srliw        s3, s4, 19
                  csrrs        t2, 0x340, a4
                  mul          s1, t3, t1
                  blt          a6, s7, 3669f
                  remu         t4, tp, s7
                  slti         zero, t3, -517
                  bne          s4, t2, 3659f
                  lui          zero, 591718
                  beq          t6, s1, 3657f
                  slt          s5, a1, s4
3657:             subw         t6, t3, s0
                  slli         s6, s0, 31
3659:             addi         s0, s2, 909
                  srliw        t6, s4, 23
                  bne          t4, a2, 3670f
                  sra          a3, s0, s2
                  slt          t2, a1, s0
                  beq          s9, a5, 3674f
                  sraiw        t0, t1, 17
                  srlw         s7, t2, s6
                  bne          t6, s3, 3684f
                  csrrc        s7, 0x340, s4
3669:             blt          tp, t6, 3677f
3670:             sltu         a4, t5, ra
                  slli         s4, s2, 28
                  mulw         s6, s3, ra
                  csrrsi       a1, 0x340, 0
3674:             addi         t2, a4, -972
                  auipc        s3, 1016753
                  srlw         s4, t4, s1
3677:             slliw        a1, a0, 4
                  sll          s4, t5, a1
                  div          t3, s9, s6
                  mulw         t0, t6, s5
                  sraiw        ra, a1, 7
                  add          t1, ra, s0
                  csrrwi       a0, 0x340, 3
3684:             beq          t4, a6, 3694f
                  addw         s0, s6, a4
                  rem          ra, zero, s11
                  mulhsu       t1, t4, t5
                  bge          s2, a5, 3705f
                  bltu         t1, t5, 3694f
                  csrrsi       t3, 0x340, 0
                  slliw        a2, s5, 18
                  csrrsi       s8, 0x340, 0
                  nop
3694:             sltiu        s1, s4, 499
                  div          ra, a2, zero
                  addi         gp, a4, 1862
                  add          gp, a5, a4
                  .4byte 0x00100073 # ebreak
                  mulhu        t2, s0, s6
                  .4byte 0x00100073 # ebreak
                  bne          a5, s0, 3705f
                  divu         t6, s3, s1
                  .4byte 0x00100073 # ebreak
                  bgeu         s9, t2, 3712f
3705:             mulhsu       s5, s0, zero
                  csrrc        s7, 0x340, t4
                  sraw         a4, t6, a1
                  sraiw        s9, sp, 4
                  mulw         tp, s9, a2
                  srli         tp, s10, 53
                  mulh         s5, s10, sp
3712:             srai         s5, sp, 59
                  divuw        zero, t4, a5
                  csrrwi       t4, 0x340, 9
                  mul          a2, s2, s6
                  auipc        s0, 1030634
                  bgeu         s11, s11, 3736f
                  blt          t1, a6, 3726f
                  xor          s10, s6, sp
                  slt          t1, s10, a1
                  remu         a4, t6, tp
                  fence.i
                  sltu         t3, a1, s10
                  auipc        a3, 615580
                  divw         s2, s9, s8
3726:             lui          s1, 184423
                  mul          s5, ra, zero
                  or           ra, t6, s0
                  slliw        s6, a5, 0
                  sllw         t2, s6, t5
                  or           a2, s4, ra
                  addi         a2, t3, -65
                  sub          ra, s7, tp
                  bltu         a7, s5, 3751f
                  rem          zero, a0, zero
3736:             sltu         s7, s3, sp
                  srai         s1, t0, 59
                  xori         a2, s9, 238
                  .4byte 0x00100073 # ebreak
                  andi         a0, s3, -248
                  slli         t0, t3, 56
                  sllw         s2, s2, tp
                  mul          sp, a0, s7
                  csrrci       s7, 0x340, 21
                  csrrs        s1, 0x340, t1
                  fence
                  nop
                  sll          s2, s1, a3
                  bltu         a5, zero, 3769f
                  xor          t0, s11, s7
3751:             bne          t0, s8, 3761f
                  mulw         a3, gp, tp
                  srlw         zero, a1, ra
                  sltiu        a7, s6, -1398
                  slliw        a1, a5, 20
                  csrrci       a0, 0x340, 0
                  xor          s0, s10, s5
                  subw         a2, s8, a2
                  xori         a2, ra, 892
                  slt          s9, t5, a0
3761:             csrrwi       a2, 0x340, 23
                  sllw         a0, t3, tp
                  slti         a3, s3, 390
                  subw         ra, zero, a7
                  sllw         t2, t0, t4
                  mulh         s9, t2, t1
                  slt          gp, t0, t6
                  csrrwi       s4, 0x340, 1
3769:             divu         gp, s7, a3
                  bgeu         s0, s0, 3772f
                  and          s11, s2, s8
3772:             csrrw        t1, 0x340, a0
                  divw         tp, t2, a2
                  slli         sp, a0, 35
                  div          s6, s11, zero
                  srli         s5, s1, 35
                  remw         s9, s11, a1
                  divw         t1, tp, t1
                  add          a0, zero, s8
                  sraiw        gp, s10, 16
                  nop
                  .4byte 0x00100073 # ebreak
                  rem          t3, gp, t1
                  addi         a2, a4, -939
                  csrrs        s9, 0x340, gp
                  divu         t6, s4, t2
                  .4byte 0x00100073 # ebreak
                  slliw        s3, s2, 24
                  srlw         t6, gp, a7
                  sll          s2, s2, a3
                  csrrw        s7, 0x340, s10
                  mul          tp, a4, a3
                  xori         t0, zero, 185
                  mulw         s4, s2, tp
                  auipc        t1, 275503
                  sltiu        a4, s7, -1320
                  divu         s10, s4, sp
                  sltu         a7, s9, t4
                  mulw         t4, s1, t0
                  mulhu        a3, a3, s7
                  sltiu        sp, s10, 1575
                  fence
                  or           s11, t6, t6
                  sraw         s7, a5, a0
                  csrrs        s2, 0x340, s7
                  slti         tp, s11, -1552
                  mulhu        s4, tp, s3
                  mulhu        ra, s10, ra
                  auipc        tp, 420151
                  xori         a1, tp, 573
                  subw         t3, t6, s3
                  srliw        t1, t3, 16
                  xori         t1, t3, 422
                  sll          a7, s8, s1
                  nop
                  remuw        ra, a2, ra
                  bne          s1, s1, 3827f
                  csrrw        t3, 0x340, a7
                  mulhsu       s0, s7, s2
                  xori         t4, a6, 1219
                  slli         a3, s0, 62
                  srlw         s8, s10, tp
                  ori          s6, s9, 918
                  csrrsi       s11, 0x340, 16
                  csrrci       gp, 0x340, 0
                  csrrs        s8, 0x340, s11
3827:             slliw        zero, s8, 16
                  nop
                  sra          ra, t0, gp
                  csrrwi       t3, 0x340, 24
                  sll          t2, s11, sp
                  csrrwi       s8, 0x340, 29
                  mulw         s11, a6, t0
                  srli         s8, s5, 38
                  andi         a2, a7, -313
                  srai         a0, s0, 22
                  divuw        s6, sp, tp
                  divw         a0, a3, s4
                  csrrw        s2, 0x340, tp
                  divuw        s11, gp, t0
                  beq          tp, zero, 3850f
                  beq          s2, gp, 3856f
                  fence
                  slt          a7, s9, s10
                  addiw        a7, t3, -1638
                  andi         a3, a0, 285
                  and          s10, t4, tp
                  xori         s5, a5, -119
                  remuw        a0, s10, t6
3850:             remu         t0, s4, t3
                  mulh         a1, s3, s8
                  mulhu        a1, a2, a3
                  csrrsi       a3, 0x340, 0
                  fence.i
                  rem          s10, a3, s6
3856:             addiw        a2, a3, -1177
                  subw         zero, t5, s8
                  srli         t4, s4, 29
                  divw         gp, a0, t5
                  csrrs        s9, 0x340, a5
                  csrrs        t4, 0x340, t1
                  sraw         s7, t3, t6
                  srai         t3, a1, 57
                  blt          a0, ra, 3874f
                  fence
                  remw         t0, a7, s1
                  remw         zero, t6, a1
                  and          zero, s0, sp
                  auipc        a7, 919965
                  subw         s10, s2, t5
                  divw         a1, a1, ra
                  csrrw        s10, 0x340, s0
                  sltiu        s8, ra, -1404
3874:             nop
                  csrrc        s11, 0x340, s10
                  remuw        s9, t0, s11
                  subw         t1, s9, s9
                  and          zero, s9, t6
                  div          s9, s5, t2
                  addi         gp, s1, 663
                  and          s4, a4, s4
                  addi         s9, t2, 1257
                  sraw         s10, t0, a2
                  csrrs        t4, 0x340, s9
                  bne          s6, t6, 3895f
                  divu         s11, a3, s11
                  csrrw        ra, 0x340, a3
                  blt          s6, tp, 3894f
                  csrrci       s5, 0x340, 0
                  and          s10, zero, s5
                  slti         t6, t0, -1216
                  fence.i
                  csrrwi       s7, 0x340, 20
3894:             bge          s6, s1, 3901f
3895:             mulh         s4, s7, zero
                  ori          s4, s0, -669
                  div          a2, gp, t2
                  fence.i
                  ori          s10, tp, 1224
                  .4byte 0x00100073 # ebreak
3901:             remu         t6, t6, s7
                  csrrwi       t1, 0x340, 4
                  subw         t4, s10, s10
                  srl          t6, s4, gp
                  csrrsi       t0, 0x340, 0
                  csrrsi       s4, 0x340, 7
                  auipc        s8, 705301
                  srai         s6, s5, 25
                  divuw        a0, ra, gp
                  xori         t4, t6, -82
                  divu         s6, a3, ra
                  csrrs        s7, 0x340, s1
                  lui          tp, 170326
                  addiw        s10, t4, -1246
                  csrrsi       t6, 0x340, 0
                  divu         s3, ra, a3
                  csrrwi       s11, 0x340, 23
                  remw         s3, s4, ra
                  sraiw        s11, t3, 26
                  remuw        t0, s5, a6
                  sltu         s8, t2, s4
                  sltiu        zero, s2, 1701
                  ori          a1, t0, 1962
                  addw         t0, s6, t0
                  mulw         s6, zero, sp
                  mulhu        s4, s9, t4
                  beq          a1, t2, 3944f
                  divuw        t6, ra, s8
                  slli         s0, s5, 51
                  auipc        a0, 737405
                  fence.i
                  auipc        t3, 484882
                  auipc        s3, 166266
                  divw         s0, t2, t4
                  bltu         s4, t0, 3936f
3936:             mulhsu       zero, s1, a1
                  bge          s7, s4, 3949f
                  slti         a0, s5, 1001
                  remu         a1, a4, s6
                  mulhsu       t3, ra, s2
                  sraiw        t0, s2, 30
                  divw         tp, t0, t1
                  mulw         a1, t4, ra
3944:             srliw        s3, a3, 24
                  remw         gp, sp, tp
                  xor          t3, t4, s3
                  addi         a1, s8, -98
                  remw         s8, s6, a1
3949:             lui          t1, 194189
                  ori          s4, a7, -1309
                  sltu         s6, t5, t2
                  sraiw        s9, s0, 6
                  mul          ra, sp, a1
                  beq          t1, s5, 3956f
                  slt          s0, a0, s2
3956:             slliw        sp, s6, 26
                  xori         s7, t1, 631
                  srlw         s6, s10, s4
                  csrrsi       s10, 0x340, 6
                  addw         zero, gp, s10
                  sub          s6, s4, tp
                  lui          s2, 500893
                  mulhu        sp, a6, tp
                  sllw         s11, a5, s2
                  divw         tp, s1, gp
                  mul          s5, a5, s4
                  mulw         t2, a0, a7
                  csrrw        tp, 0x340, t3
                  slli         s0, s2, 63
                  mulhsu       a1, s6, t2
                  sltu         a7, a5, s1
                  slti         a2, s0, -356
                  mulh         t6, t2, t3
                  srliw        a7, s4, 22
                  mulh         s4, tp, s11
                  or           a0, zero, a0
                  divu         t6, t2, a7
                  sra          s5, t3, a6
                  sraiw        t1, gp, 15
                  divu         sp, t5, t5
                  sraiw        a4, t1, 11
                  srliw        a4, a6, 1
                  slt          s2, a3, a2
                  csrrc        a7, 0x340, a5
                  srlw         t4, t4, a1
                  mulhu        t6, a4, a6
                  csrrci       s1, 0x340, 9
                  csrrc        s8, 0x340, t6
                  auipc        s10, 552016
                  srl          t2, a3, t4
                  rem          a1, t3, t3
                  csrrw        a3, 0x340, s5
                  csrrci       s8, 0x340, 0
                  divw         a2, t5, a6
                  sraiw        s4, t0, 9
                  beq          tp, zero, 3998f
                  mulw         sp, s0, t0
3998:             csrrci       s10, 0x340, 0
                  sub          sp, a5, s3
                  add          s9, s1, gp
                  blt          t0, s7, 4021f
                  lui          t3, 378879
                  mulw         a4, s5, a5
                  csrrwi       s10, 0x340, 10
                  mulhu        s0, gp, a6
                  mulhu        s6, s9, a2
                  mulhu        s5, t4, sp
                  andi         zero, a7, -765
                  addw         t0, a2, ra
                  add          t6, s8, s5
                  csrrsi       t4, 0x340, 20
                  nop
                  bge          a3, zero, 4018f
                  .4byte 0x00100073 # ebreak
                  fence.i
                  sraiw        s2, s8, 9
                  xori         sp, a4, 1685
4018:             slli         t1, a6, 40
                  fence
                  slt          s11, a4, a3
4021:             or           sp, a7, s1
                  andi         t6, s11, -1471
                  addiw        s9, zero, -389
                  addi         ra, t0, -808
                  csrrc        t1, 0x340, a1
                  srl          a0, ra, s11
                  xor          a2, s3, a6
                  mulhsu       sp, t3, s0
                  sra          s7, t5, a5
                  csrrc        s10, 0x340, t2
                  blt          a6, s0, 4035f
                  addi         s2, s0, 425
                  mul          s10, s0, s2
                  fence.i
4035:             lui          a7, 681620
                  sraiw        t6, gp, 8
                  srli         a7, t2, 2
                  add          t3, s1, s8
                  fence
                  csrrwi       s4, 0x340, 11
                  mulhu        s5, t2, t0
                  sllw         s10, t0, t3
                  slliw        t1, a3, 25
                  lui          t3, 420960
                  and          s9, t2, t1
                  sraiw        s8, t4, 3
                  andi         a4, a4, -1377
                  sltu         ra, s0, t0
                  mulhsu       t0, s5, s10
                  slti         s4, s0, 1799
                  csrrsi       gp, 0x340, 26
                  sraw         a4, tp, a5
                  csrrs        sp, 0x340, a4
                  fence
                  sub          s0, a0, s11
                  srliw        s2, s9, 27
                  xor          s10, s8, a1
                  mulhu        t6, s10, s7
                  bgeu         s11, t1, 4063f
                  csrrwi       t2, 0x340, 18
                  slt          a0, s9, tp
                  xor          t4, s11, tp
4063:             sraw         a4, a6, s11
                  or           t6, s1, s0
                  mul          a1, gp, t1
                  remuw        a4, gp, s2
                  fence
                  addi         s4, s3, -1904
                  bgeu         a3, tp, 4081f
                  addw         t2, a6, a1
                  bne          a3, t4, 4088f
                  sllw         a2, a0, gp
                  addiw        a0, t0, -191
                  slti         s7, s9, -1344
                  divuw        t1, t0, a1
                  addi         gp, a1, -1054
                  mulhu        s6, s1, a6
                  sraiw        a2, a4, 30
                  srli         t3, t6, 60
                  beq          a4, t5, 4086f
4081:             srliw        s11, a4, 16
                  addw         t3, tp, t4
                  srlw         a1, t5, a6
                  mulw         t6, t3, t3
                  sra          t3, a0, tp
4086:             addw         a4, t0, s3
                  mul          a0, zero, s9
4088:             and          a4, s9, tp
                  beq          s9, a1, 4093f
                  slliw        a1, t5, 30
                  sraw         a2, sp, s5
                  mulhu        s8, a6, a5
4093:             srl          a2, t1, gp
                  auipc        a4, 636043
                  csrrc        a4, 0x340, a4
                  subw         a7, s8, a5
                  sra          s0, ra, a1
                  bltu         t4, s2, 4108f
                  srliw        s4, a7, 0
                  sltu         t1, a7, s6
                  lui          s3, 951648
                  remuw        tp, s6, a3
                  srli         t4, a1, 61
                  csrrsi       s0, 0x340, 0
                  divuw        sp, s7, s5
                  csrrsi       a4, 0x340, 16
                  fence.i
4108:             mulh         a1, ra, t2
                  remuw        a7, tp, a3
                  sltu         s10, a4, a0
                  bge          s11, t1, 4119f
                  sll          sp, s7, s10
                  csrrw        sp, 0x340, s0
                  addi         s4, sp, 696
                  slli         s5, tp, 19
                  mulhu        ra, s3, a5
                  rem          a0, a6, s10
                  srlw         t2, s7, tp
4119:             fence
                  or           s9, t6, a5
                  csrrwi       t1, 0x340, 8
                  csrrwi       s5, 0x340, 11
                  sra          t4, a6, s5
                  srlw         sp, a3, t6
                  .4byte 0x00100073 # ebreak
                  sraw         s3, s6, s0
                  mulw         s2, zero, ra
                  srai         s4, s7, 60
                  csrrsi       tp, 0x340, 6
                  fence
                  csrrwi       gp, 0x340, 15
                  ori          s3, a0, 327
                  sub          s8, gp, s9
                  fence.i
                  srl          t1, s2, a2
                  addiw        a0, s10, -669
                  slli         a3, s9, 37
                  slli         t0, gp, 44
                  add          s1, ra, zero
                  subw         s2, s2, t6
                  mul          s8, a2, t5
                  remu         zero, s2, s6
                  addi         s2, a2, 1180
                  addi         ra, gp, 591
                  bge          t2, s4, 4159f
                  add          t4, a2, t6
                  srli         s6, t4, 30
                  and          s1, a2, s1
                  srai         t2, t2, 24
                  addi         t6, t2, 638
                  auipc        s5, 531298
                  sltiu        a1, t6, -1729
                  beq          a2, a2, 4158f
                  sraw         t3, a2, a1
                  csrrci       ra, 0x340, 0
                  sra          t4, ra, s11
                  xor          gp, s9, s10
4158:             or           t6, s1, a5
4159:             addiw        gp, s7, -1092
                  divu         t0, a5, ra
                  sraiw        t3, a5, 29
                  srl          gp, a4, t4
                  addi         t4, a1, 1619
                  remu         s5, s3, a5
                  sltiu        s8, s2, -1590
                  bne          s9, t1, 4180f
                  andi         zero, s0, -1692
                  addiw        a2, s1, -426
                  csrrc        zero, 0x340, s7
                  beq          t3, s4, 4180f
                  mulhu        s2, a0, t4
                  slt          t4, a0, tp
                  sll          s7, t3, t6
                  slti         ra, sp, -1992
                  addiw        t1, s6, 689
                  add          s2, tp, t1
                  ori          s11, s5, -1056
                  srliw        sp, a5, 19
                  mulh         gp, gp, a0
4180:             csrrc        zero, 0x340, s3
                  sraiw        a1, a4, 14
                  ori          s9, ra, -514
                  subw         t3, a6, s0
                  nop
                  auipc        a7, 991473
                  srlw         s10, a4, s3
                  srliw        s1, s4, 9
                  lui          s1, 82020
                  sllw         tp, s9, t2
                  add          a4, tp, s8
                  remu         zero, s3, zero
                  beq          a1, sp, 4202f
                  addiw        gp, t6, -46
                  sltu         s3, t6, a1
                  remuw        t6, t0, a5
                  csrrw        sp, 0x340, s0
                  divuw        sp, s1, s7
                  slli         s5, s0, 2
                  sltu         s0, t3, a4
                  blt          sp, s3, 4207f
                  or           s10, s5, t0
4202:             blt          s6, zero, 4212f
                  add          s1, s0, s2
                  sltu         s4, a0, zero
                  sllw         s4, a6, s6
                  remw         s6, t0, s10
4207:             xori         s1, s0, 1529
                  or           tp, zero, s2
                  div          s7, t0, t1
                  fence
                  or           a3, zero, t1
4212:             srl          s7, s10, a2
                  remu         t3, s11, t1
                  slliw        s1, s8, 29
                  csrrsi       t6, 0x340, 22
                  remuw        t2, a6, s11
                  csrrw        t4, 0x340, s5
                  srlw         sp, s5, s7
                  addi         s9, s2, 860
                  and          t6, a6, t4
                  srli         t6, gp, 20
                  mulw         s10, a3, s0
                  fence
                  mulh         gp, a0, t0
                  slliw        t0, a3, 9
                  addiw        s5, t1, -799
                  srli         s4, gp, 29
                  xor          s9, zero, s8
                  csrrsi       tp, 0x340, 2
                  andi         t2, t0, -556
                  slliw        a2, a5, 25
                  csrrci       sp, 0x340, 0
                  srl          a0, s11, ra
                  csrrwi       s4, 0x340, 24
                  csrrs        t4, 0x340, a3
                  xori         a4, s10, 1443
                  ori          t4, s4, 582
                  srl          gp, t0, a5
                  srai         t2, s1, 48
                  slli         s11, s5, 7
                  divu         s10, a0, s0
                  sltu         t1, s7, s4
                  csrrci       s7, 0x340, 27
                  lui          s7, 922420
                  blt          gp, sp, 4257f
                  mulhsu       sp, s11, s10
                  csrrsi       a7, 0x340, 0
                  xori         sp, s7, -322
                  bne          a0, a6, 4250f
4250:             srai         zero, s0, 3
                  srlw         s5, zero, s7
                  sraiw        t4, t4, 27
                  csrrs        t2, 0x340, s11
                  fence.i
                  bne          t6, t6, 4261f
                  .4byte 0x00100073 # ebreak
4257:             srl          zero, s1, a1
                  sltu         a1, a2, t3
                  mulh         a0, s5, a0
                  sltiu        s4, s2, -1722
4261:             remw         tp, s4, t5
                  csrrw        gp, 0x340, a7
                  srai         t1, s6, 33
                  srai         s4, s9, 20
                  nop
                  remw         a4, a1, t2
                  csrrw        tp, 0x340, s5
                  mul          a3, t1, a4
                  remu         t0, s11, a5
                  remw         s9, sp, t6
                  divw         s3, s10, a1
                  beq          a1, t3, 4274f
                  sllw         t3, s3, s11
4274:             lui          a4, 926878
                  sraiw        t3, sp, 6
                  sub          s1, gp, s7
                  slli         zero, s2, 24
                  fence.i
                  slt          t2, s11, t3
                  sltu         t3, s10, s2
                  rem          s3, s0, t3
                  bltu         s3, t2, 4286f
                  beq          a4, t6, 4287f
                  csrrci       gp, 0x340, 22
                  csrrw        s6, 0x340, a0
4286:             slt          a3, a0, a0
4287:             ori          gp, t1, -341
                  bge          gp, s9, 4297f
                  div          s10, t1, s9
                  sra          s7, s5, a7
                  and          t3, s9, s0
                  ori          a3, a6, -134
                  addiw        sp, a5, -1525
                  mulh         sp, s1, a7
                  auipc        tp, 599931
                  sraw         a1, a5, a1
4297:             csrrs        s10, 0x340, a4
                  sraw         s0, t6, gp
                  mulw         s0, t5, s1
                  sraiw        zero, gp, 31
                  bne          s1, t1, 4309f
                  srliw        gp, a4, 10
                  addi         tp, a4, 350
                  slli         s5, s11, 63
                  bge          a2, s4, 4324f
                  div          sp, s7, s6
                  fence.i
                  sraiw        s5, t1, 19
4309:             andi         s4, s3, -1842
                  xori         t0, a4, -361
                  subw         t0, s9, t0
                  srliw        a3, s6, 3
                  remw         t3, t1, s2
                  srai         t0, t2, 59
                  sll          a0, s11, a0
                  bgeu         t6, s7, 4318f
                  csrrw        s7, 0x340, gp
4318:             sra          s9, t0, a2
                  csrrc        s3, 0x340, a7
                  srl          s0, t4, a3
                  xori         s11, s2, 1130
                  srlw         gp, s10, a1
                  srai         t4, a5, 45
4324:             csrrsi       zero, 0x340, 30
                  mulhsu       s9, t6, s11
                  bgeu         t5, t5, 4346f
                  srliw        a3, s7, 1
                  add          a4, t6, t2
                  div          a2, a7, a7
                  sllw         s8, a5, a5
                  srl          zero, a4, t2
                  bge          t6, s0, 4334f
                  or           a4, a6, s1
4334:             srl          s8, s8, zero
                  sraw         s2, t5, a7
                  remu         s3, a5, a1
                  lui          s3, 789628
                  slt          t4, gp, t6
                  fence
                  sltu         a7, t1, s5
                  sub          s7, a4, a1
                  slli         ra, t0, 6
                  srli         t2, s3, 47
                  remw         sp, s11, a0
                  and          s4, t4, s3
4346:             beq          s0, s1, 4354f
                  slti         t3, s9, -181
                  bge          a6, t3, 4365f
                  lui          s9, 804656
                  .4byte 0x00100073 # ebreak
                  bge          tp, tp, 4355f
                  addi         s7, t6, 509
                  xori         gp, s3, -137
4354:             mulw         s5, sp, ra
4355:             srli         a4, t3, 21
                  remu         s4, zero, t4
                  or           s2, t5, s9
                  srai         s11, s11, 4
                  sltiu        gp, a7, -1371
                  auipc        s8, 1006748
                  or           s5, ra, t6
                  sllw         t0, t0, s10
                  .4byte 0x00100073 # ebreak
                  bne          t6, t6, 4369f
4365:             andi         a2, zero, 324
                  slt          a2, a3, a6
                  sltu         s4, s8, tp
                  slliw        s7, a7, 5
4369:             xor          t1, s5, a2
                  slli         s10, s5, 22
                  mul          s2, s1, s2
                  remu         a7, s10, s10
                  beq          tp, s7, 4383f
                  divw         a2, s10, s2
                  rem          s10, s2, s5
                  fence
                  addiw        s10, t5, -539
                  fence.i
                  sltiu        a1, zero, 312
                  sraw         s3, t3, t5
                  csrrc        t3, 0x340, t3
                  divw         t4, t4, a4
4383:             slliw        a3, t3, 23
                  and          a7, ra, s10
                  sraw         t2, s7, a2
                  csrrwi       t2, 0x340, 5
                  addi         s0, a7, 1265
                  srai         s10, s1, 16
                  csrrc        t4, 0x340, t5
                  divw         a2, zero, s7
                  sllw         s1, s11, s8
                  mulhsu       s0, s2, t2
                  sllw         s4, s8, tp
                  subw         t2, s9, s10
                  divuw        ra, sp, zero
                  fence.i
                  srai         t4, tp, 36
                  bge          t1, a3, 4408f
                  beq          a7, t6, 4413f
                  divuw        s11, t6, s1
                  lui          t4, 862077
                  lui          a4, 658401
                  bge          s3, a0, 4415f
                  csrrs        s9, 0x340, a3
                  andi         s4, s4, 415
                  bltu         t5, t6, 4426f
                  divuw        s3, s3, s7
4408:             sllw         s0, sp, ra
                  fence
                  srai         zero, s2, 5
                  bne          s5, s11, 4417f
                  bne          a7, t2, 4429f
4413:             srli         s0, s1, 15
                  addi         t1, tp, 1900
4415:             fence.i
                  csrrs        tp, 0x340, a5
4417:             nop
                  blt          s3, s8, 4423f
                  divw         a0, t4, a3
                  mul          s5, a6, zero
                  srliw        s6, sp, 5
                  rem          s3, a1, s2
4423:             csrrs        s1, 0x340, a5
                  csrrci       s9, 0x340, 11
                  xor          sp, t2, t4
4426:             blt          t0, t5, 4443f
                  srl          s0, s10, s1
                  srai         sp, a5, 12
4429:             slli         a2, a3, 29
                  srl          t0, a6, a3
                  slt          s1, a6, s6
                  and          a1, s1, t2
                  slti         s9, a2, 1600
                  bne          s6, ra, 4438f
                  addiw        a2, a0, -1189
                  csrrci       t4, 0x340, 0
                  divw         a2, s7, a0
4438:             addi         s11, a1, 251
                  divu         sp, a4, s4
                  addw         a2, t0, a3
                  csrrw        a2, 0x340, s7
                  srlw         t6, s9, s11
4443:             mulhsu       a3, s2, t1
                  divu         a3, s0, s2
                  xor          t1, s10, sp
                  srlw         t4, s1, a1
                  and          s7, s9, t4
                  sra          s6, tp, s2
                  csrrw        a3, 0x340, t1
                  slli         s0, t6, 44
                  srli         ra, sp, 61
                  remw         t1, a6, a5
                  addiw        gp, a1, 811
                  bge          a2, sp, 4459f
                  sllw         s4, t3, s1
                  divw         sp, t2, t3
                  addiw        a4, a6, 592
                  add          sp, t0, s1
4459:             auipc        zero, 92604
                  beq          ra, sp, 4466f
                  remuw        s5, s5, a7
                  bgeu         s7, a5, 4481f
                  bge          a2, s3, 4475f
                  remuw        s5, s4, tp
                  add          t6, t0, s0
4466:             auipc        a2, 225235
                  lui          s10, 850997
                  srlw         tp, t5, s0
                  divu         t6, t1, zero
                  div          s7, t2, t3
                  lui          s1, 129826
                  fence.i
                  bne          s6, a1, 4477f
                  div          ra, t6, ra
4475:             csrrc        sp, 0x340, a4
                  slt          a0, s7, a3
4477:             csrrs        s7, 0x340, a2
                  sub          zero, a1, tp
                  csrrs        gp, 0x340, s6
                  ori          t6, a7, -2048
4481:             or           a3, s8, a2
                  add          t0, gp, s10
                  divw         s5, a3, a4
                  sub          t1, s2, sp
                  sraiw        t3, gp, 7
                  div          t6, sp, s1
                  sltu         s11, t0, a5
                  csrrs        t3, 0x340, sp
                  divuw        a4, s4, a6
                  lui          t6, 631349
                  mul          ra, ra, a1
                  addiw        s10, s6, -408
                  subw         s9, s5, a4
                  sltu         s2, a7, s10
                  nop
                  mulh         a7, a0, s7
                  remuw        s10, zero, a6
                  bltu         a1, a6, 4500f
                  and          t0, t4, s1
4500:             csrrsi       s9, 0x340, 0
                  div          t0, t0, s5
                  sraiw        s4, t4, 14
                  bge          a1, gp, 4505f
                  mulh         s5, s11, a6
4505:             add          a0, ra, ra
                  divu         s6, a1, t2
                  bge          zero, s11, 4524f
                  mul          t0, a0, a2
                  slti         s2, t0, -767
                  srli         s4, t3, 49
                  sraiw        t4, a0, 4
                  divw         zero, zero, t5
                  bne          s2, s2, 4515f
                  sllw         a2, s4, s11
4515:             bne          s9, s6, 4535f
                  bge          s6, a6, 4526f
                  mulhu        a1, a7, t0
                  mulh         a2, s1, a3
                  sltu         s11, s7, s8
                  csrrwi       t1, 0x340, 12
                  sltiu        t1, s3, -2022
                  sltu         gp, t1, s5
                  srl          s9, a7, s2
4524:             or           a0, a0, t5
                  .4byte 0x00100073 # ebreak
4526:             sra          s10, t3, a6
                  subw         s10, s2, zero
                  sltu         gp, gp, gp
                  srai         s5, a1, 31
                  or           sp, sp, a5
                  remuw        s6, a4, s2
                  bge          s8, t6, 4542f
                  slt          zero, s9, a7
                  slti         a0, s7, 1326
4535:             ori          tp, sp, 439
                  srli         s1, tp, 26
                  sra          s6, a3, a0
                  sraw         t4, a3, s0
                  sub          s9, sp, zero
                  csrrwi       a3, 0x340, 26
                  slliw        sp, a2, 4
4542:             divuw        a4, a1, a2
                  ori          a2, s5, 472
                  srliw        s9, s7, 2
                  csrrci       s5, 0x340, 0
                  sltiu        s6, s3, 1152
                  sub          s9, s2, s1
                  sltiu        s3, t0, 1393
                  mul          sp, zero, s3
                  csrrsi       a2, 0x340, 5
                  mul          s3, ra, sp
                  sraiw        a4, s9, 31
                  fence
                  auipc        t1, 295334
                  slliw        s0, t0, 10
                  div          zero, a2, zero
                  sltu         t0, s4, s3
                  addiw        s11, ra, -1870
                  srai         a1, s1, 4
                  slliw        s6, t4, 30
                  divw         t3, a1, t0
                  blt          t5, t4, 4582f
                  divu         a7, a6, a5
                  bltu         zero, ra, 4574f
                  csrrc        t0, 0x340, s11
                  slti         tp, a4, 682
                  bge          a6, s7, 4572f
                  csrrsi       s4, 0x340, 18
                  mulhsu       s9, s10, t5
                  ori          s0, a0, 1988
                  subw         a7, s9, a2
4572:             divu         s4, s3, gp
                  xor          s8, t4, t1
4574:             sltiu        a3, a7, 1763
                  sll          a3, a1, s5
                  csrrs        a3, 0x340, tp
                  mul          s5, t3, t6
                  slt          a2, s4, t5
                  csrrci       t2, 0x340, 24
                  csrrc        a4, 0x340, s2
                  andi         t1, s8, 1944
4582:             csrrwi       a3, 0x340, 4
                  subw         t6, t6, t1
                  srl          s7, a4, sp
                  .4byte 0x00100073 # ebreak
                  fence
                  bgeu         s9, t3, 4596f
                  slti         a0, zero, -363
                  sll          a4, t6, s11
                  slti         s4, s1, 292
                  bge          gp, t1, 4598f
                  mulhu        s8, t1, s11
                  ori          s7, s6, -71
                  remw         s4, s7, s1
                  srli         tp, s1, 4
4596:             mulh         s0, s3, t5
                  and          s6, s3, t4
4598:             csrrwi       a1, 0x340, 23
                  bltu         t1, t0, 4609f
                  mulh         s11, s0, s4
                  beq          t4, ra, 4602f
4602:             slt          s8, a1, t6
                  subw         t0, s6, a7
                  addw         s1, ra, t6
                  bge          s4, t5, 4622f
                  or           s8, s11, gp
                  .4byte 0x00100073 # ebreak
                  lui          s6, 450231
4609:             addw         a7, ra, t1
                  addw         sp, s2, t6
                  divu         ra, s9, gp
                  xor          zero, t4, s10
                  sra          t4, s9, sp
                  subw         zero, sp, s6
                  divu         s11, t6, a6
                  or           s8, sp, s11
                  sltu         zero, a1, a5
                  mul          sp, s6, a5
                  csrrwi       s3, 0x340, 15
                  slli         s5, a4, 63
                  ori          a1, s1, -251
4622:             srliw        s8, t1, 31
                  divw         a3, a7, s2
                  ori          ra, t6, 1122
                  .4byte 0x00100073 # ebreak
                  csrrw        gp, 0x340, s11
                  lui          t0, 687409
                  remw         t4, s7, gp
                  sraw         t2, gp, t1
                  srl          s2, s9, a1
                  blt          zero, ra, 4637f
                  csrrs        s5, 0x340, t6
                  csrrsi       s5, 0x340, 28
                  slliw        a7, s1, 23
                  sll          a4, a1, s5
                  fence
4637:             srli         t6, a6, 7
                  divuw        s4, a0, t5
                  div          t3, a7, a0
                  rem          s5, s1, a1
                  ori          a0, t6, -737
                  bne          s11, tp, 4656f
                  add          t6, a4, t5
                  mulhu        s5, t1, zero
                  csrrsi       s5, 0x340, 28
                  remuw        t2, gp, s2
                  remu         gp, a4, t0
                  sub          s0, s8, ra
                  csrrsi       s1, 0x340, 20
                  nop
                  and          t2, s4, s4
                  sraiw        s8, s9, 19
                  mul          t2, a2, a0
                  mulhsu       s9, a3, tp
                  div          t1, ra, a6
4656:             remw         s7, a6, s8
                  rem          a7, s5, a6
                  mulhu        t6, gp, sp
                  bgeu         tp, s1, 4663f
                  sraiw        ra, t6, 7
                  srl          a4, s1, tp
                  csrrs        gp, 0x340, zero
4663:             mulhsu       s9, s10, tp
                  andi         a3, s7, -1484
                  bgeu         s5, s10, 4675f
                  slti         s9, s9, 1293
                  blt          a7, s4, 4679f
                  remw         a0, a1, t6
                  csrrc        a7, 0x340, s3
                  addi         t4, a0, -1762
                  sltiu        t0, a4, -639
                  div          a2, a1, a0
                  divuw        s2, a0, t5
                  mulw         s2, a2, s7
4675:             divuw        s5, a7, s4
                  .4byte 0x00100073 # ebreak
                  srli         s11, s1, 25
                  fence
4679:             divuw        a7, tp, t6
                  subw         s3, s8, s0
                  sraiw        s5, a5, 23
                  or           a3, a5, a1
                  slliw        s5, t5, 2
                  slt          s1, s9, t4
                  csrrci       s10, 0x340, 0
                  beq          a5, s8, 4694f
                  xori         s9, t2, 292
                  slli         a1, a7, 58
                  rem          a4, a0, s10
                  slliw        s1, a0, 8
                  .4byte 0x00100073 # ebreak
                  sllw         sp, ra, tp
                  remuw        a1, t2, a3
4694:             addw         a3, t4, s9
                  sll          s5, s2, tp
                  divw         s2, s2, s10
                  ori          s9, t6, -863
                  divw         zero, s0, t2
                  csrrsi       t2, 0x340, 0
                  addiw        s9, s8, 739
                  bgeu         s0, tp, 4718f
                  andi         s1, s11, -1355
                  bge          t4, a5, 4717f
                  addiw        t4, s9, 1561
                  remu         s2, s6, s8
                  divw         s8, zero, tp
                  mulhsu       s7, s6, s6
                  .4byte 0x00100073 # ebreak
                  srlw         s6, s11, s5
                  sllw         s2, t2, a0
                  csrrw        zero, 0x340, ra
                  srai         zero, s7, 62
                  srl          a1, s9, a0
                  mulhsu       s4, s4, a0
                  csrrci       sp, 0x340, 0
                  fence.i
4717:             csrrw        s3, 0x340, t3
4718:             xori         t3, a2, -451
                  xor          a0, ra, s5
                  sub          s9, a6, s10
                  addiw        a1, a3, -53
                  mulhu        t4, sp, a7
                  slti         sp, s9, 1178
                  srli         a2, a5, 61
                  divu         s3, s6, a4
                  csrrci       gp, 0x340, 0
                  remw         tp, a4, s10
                  divw         ra, s8, zero
                  remu         a0, s5, gp
                  auipc        s6, 981216
                  sllw         tp, gp, s11
                  bge          s9, s5, 4740f
                  add          t6, t6, s2
                  srliw        a1, s8, 22
                  csrrsi       s3, 0x340, 0
                  divw         tp, s8, sp
                  ori          ra, tp, 684
                  sraw         s9, s2, a1
                  srlw         s9, s8, s8
4740:             slt          a2, t2, s9
                  sraw         tp, a1, zero
                  sra          s6, ra, s6
                  subw         s11, s1, s7
                  divw         s1, t0, a5
                  add          s5, s8, zero
                  ori          s3, tp, -525
                  addi         a2, s5, -526
                  mulh         a7, t5, a3
                  srliw        s7, a0, 14
                  xor          tp, a1, t3
                  andi         a7, a1, -257
                  andi         s10, a1, -878
                  divuw        s4, s3, a6
                  mul          a4, a0, s9
                  remw         t4, a7, t1
                  andi         zero, a0, 86
                  mulhu        s0, s2, s1
                  blt          ra, a5, 4772f
                  subw         s8, s2, s1
                  bge          a1, a5, 4777f
                  xori         s1, s3, -1091
                  slt          a7, a5, t2
                  mulw         s10, gp, a6
                  slti         s11, a2, -1701
                  bne          ra, zero, 4775f
                  csrrc        a0, 0x340, s3
                  srl          a7, t1, t5
                  ori          s2, t5, 1696
                  slti         s11, t6, 996
                  csrrs        s7, 0x340, s8
                  sub          a1, t2, a7
4772:             remu         s10, t0, s10
                  mulw         s5, t0, s2
                  srlw         t2, a4, tp
4775:             csrrw        s4, 0x340, a1
                  sllw         t6, s4, ra
4777:             bge          s7, s9, 4787f
                  csrrci       s9, 0x340, 0
                  fence.i
                  csrrw        t3, 0x340, zero
                  nop
                  .4byte 0x00100073 # ebreak
                  sra          t3, s8, s9
                  mulw         s10, s6, a3
                  sra          tp, s8, a1
                  slliw        t2, s1, 12
4787:             blt          s3, s1, 4793f
                  addi         s3, tp, 949
                  .4byte 0x00100073 # ebreak
                  and          a0, a5, gp
                  sub          zero, t2, s8
                  srl          t4, a6, a1
4793:             add          a3, t5, t6
                  csrrci       s5, 0x340, 0
                  csrrci       a4, 0x340, 0
                  or           s4, a3, sp
                  remu         s1, a6, tp
                  sltiu        gp, s8, 166
                  subw         s3, tp, s7
                  ld           t1, 8(a6)
                  rem          gp, t5, t4
                  sraiw        ra, zero, 30
                  addi         a6, a6, 104
                  andi         t3, s3, 325
                  csrrc        a3, 0x340, t3
                  srliw        tp, gp, 2
8403:             addi x29, x6, 0
8403:             jalr x29, x29, 0
sub_2:            subw         a4, s0, s6
                  srl          s6, s2, zero
                  addi         a6, a6, -104
                  nop
                  csrrsi       a0, 0x340, 8
                  sd           t1, 8(a6)
                  divu         s3, tp, a0
                  add          s10, a3, t4
                  sllw         gp, s5, s3
                  sraiw        sp, tp, 13
                  addiw        s11, a1, 398
                  lui          a3, 117340
                  la           tp, sub_5
                  div          t1, zero, s5
                  addi         tp, tp, -159
                  slliw        a4, a0, 27
                  slti         s9, t1, 1985
                  div          t0, s0, s3
                  srlw         s4, s8, a2
                  .4byte 0x00100073 # ebreak
                  auipc        a3, 785367
                  sraiw        s7, s7, 20
sub_2_j5:         jalr         t1, tp, 160 #jump sub_2 -> sub_5
                  andi         t2, s7, 1459
                  csrrc        a4, 0x340, t4
                  csrrwi       s3, 0x340, 11
                  slli         s5, t4, 40
                  sltiu        zero, sp, 1154
                  or           a0, t4, t6
                  mul          t1, a3, s6
                  mulhsu       t2, t4, s8
                  divw         s3, a7, s8
                  csrrsi       s7, 0x340, 0
                  sraw         sp, t2, t3
                  ld           t1, 8(a6)
                  or           s2, s6, a1
                  addi         t4, s1, 1732
                  nop
                  addi         a6, a6, 104
                  srl          t3, a4, a7
                  and          s11, a3, s2
                  sraiw        s1, zero, 3
42:               addi x25, x6, 1
42:               jalr x25, x25, 0
sub_5:            addi         t0, t2, 1444
                  csrrwi       zero, 0x340, 9
                  addi         a6, a6, -16
                  sd           t1, 8(a6)
                  or           sp, a0, a7
                  divuw        s0, tp, s3
                  slt          ra, s7, ra
                  addi         a0, zero, -2 #init loop 0 counter
                  sra          s7, ra, sp
                  sraw         s5, ra, s9
                  and          s4, s2, a5
                  xori         s9, s2, -27
                  add          a1, s8, t5
                  addi         t6, zero, -8 #init loop 0 limit
                  slti         t3, s6, -400
                  slt          t3, t5, t6
sub_5_83_0_t:     sltu         t4, zero, t4
                  remw         t0, s7, a2
                  addi         a0, a0, -6 #update loop 0 counter
                  lui          s5, 655383
                  srli         ra, a1, 36
                  bne          a0, t6, sub_5_83_0_t #branch for loop 0
                  addw         tp, t6, a2
                  la           s8, region_1+746 #start riscv_hazard_instr_stream_7
                  div          s1, s0, a2
                  sb           a2, 764(s8)
                  slliw        sp, a2, 22
                  mulw         sp, s7, s1
                  sb           sp, -233(s8)
                  fence
                  remu         a1, s7, s0
                  remu         sp, s0, s1
                  fence.i
                  mulw         s7, a2, sp
                  lb           sp, 740(s8)
                  lhu          sp, -624(s8)
                  lb           a1, -36(s8)
                  divu         sp, s7, s1
                  sb           s0, -329(s8)
                  lhu          s0, 572(s8)
                  sb           a2, 200(s8)
                  addi         a1, sp, 821
                  xor          a1, a1, s7
                  lw           a2, 950(s8)
                  sh           a1, 792(s8)
                  xor          s1, a2, s1
                  div          a2, a2, s1
                  remu         sp, s0, s7
                  mulhu        sp, sp, s0
                  lb           s1, -665(s8)
                  auipc        a1, 665267
                  sra          s1, s0, s7
                  lbu          sp, 153(s8)
                  add          s0, a2, sp
                  divuw        a2, s7, sp
                  ori          a2, s7, 1455
                  lh           s0, 488(s8)
                  srl          s7, s7, a2
                  lbu          s7, 1145(s8)
                  sraw         a2, a1, s7
                  lb           s0, -549(s8)
                  addi         sp, s0, 201
                  lbu          a2, -593(s8)
                  sll          s7, s1, s7
                  lbu          s0, -639(s8)
                  divu         a1, a1, a2
                  sltu         a2, a2, s0
                  slti         sp, a1, -896
                  sh           sp, -242(s8)
                  lh           s0, 900(s8)
                  div          a1, s7, s1
                  csrrc        a1, 0x340, sp
                  sb           sp, -355(s8) #end riscv_hazard_instr_stream_7
sub_5_25:         jal          t1, 10f
0:                jal          ra, 2f
1:                jal          t3, 12f
2:                jal          ra, 16f
3:                jal          ra, 0b
4:                jal          ra, 14f
5:                jal          ra, 3b
6:                jal          ra, 9f
7:                jal          ra, 4b
8:                jal          t1, 1b
9:                jal          ra, 7b
10:               jal          a0, 6b
11:               jal          s10, 15f
12:               jal          ra, 11b
13:               jal          a7, 8b
14:               jal          ra, 13b
15:               jal          s8, 5b
16:               subw         a4, a2, a3
                  la           s4, region_1+1074 #start riscv_load_store_hazard_instr_stream_14
                  lw           tp, 190(s4)
                  sd           t1, -210(s4)
                  lh           t4, -210(s4)
                  and          a0, zero, a3
                  lhu          t0, -210(s4)
                  lwu          s1, -210(s4)
                  add          sp, a4, a6
                  divu         a2, s10, a6
                  ld           s2, -210(s4)
                  sd           a3, -210(s4)
                  lbu          a7, -210(s4)
                  addw         t1, a7, a6
                  sb           s9, -99(s4)
                  lb           s3, -99(s4)
                  csrrci       t0, 0x340, 0
                  lb           s1, -99(s4)
                  lbu          gp, -99(s4)
                  lbu          a2, -122(s4)
                  lwu          s0, -122(s4)
                  mulhsu       t1, a2, t1
                  csrrci       gp, 0x340, 23
                  sb           t1, -122(s4) #end riscv_load_store_hazard_instr_stream_14
                  la           a4, region_0+860 #start load_store_instr_stream_1
                  la           s10, region_0+1420 #start load_store_instr_stream_3
                  lb           s6, -151(a4)
                  la           s8, region_0+1848 #start load_store_instr_stream_0
                  lhu          t1, 1062(a4)
                  sh           a5, -316(a4)
                  lb           s4, 531(a4)
                  lb           a3, 16(s8)
                  lb           t2, -25(s10)
                  lb           a7, 3(s8)
                  la           a2, region_0+1007 #start load_store_instr_stream_2
                  sb           s3, -255(s10)
                  lb           s1, -392(a2)
                  sb           a7, -15(s8)
                  lbu          zero, -7(s8)
                  lb           a0, 244(a2)
                  sh           s10, 14(s8)
                  lb           t6, 399(s10)
                  lb           s9, -377(a4)
                  sb           s10, -1017(s10)
                  sb           s0, -284(a2)
                  lbu          t3, -225(a4) #end load_store_instr_stream_1
                  sh           a2, -71(a2)
                  sb           a5, -727(s10)
                  lb           sp, 9(s8)
                  sh           s5, 12(s8)
                  lh           zero, -306(s10)
                  lb           s7, -1319(s10) #end load_store_instr_stream_3
                  lbu          s9, -604(a2)
                  lb           t1, -14(s8)
                  lhu          t6, -273(a2)
                  sb           t4, 86(a2) #end load_store_instr_stream_2
                  sb           s8, 14(s8) #end load_store_instr_stream_0
                  la           sp, region_1+678 #start riscv_load_store_rand_instr_stream_14
                  sb           t5, 925(sp)
                  lb           a4, 199(sp)
                  fence.i
                  lbu          s9, -529(sp)
                  divuw        a1, t6, a3
                  addiw        ra, tp, 1373
                  lb           a1, 903(sp)
                  csrrw        s11, 0x340, a6
                  lbu          ra, -57(sp)
                  lbu          s11, 1132(sp)
                  csrrwi       s10, 0x340, 0
                  sd           s4, 482(sp)
                  slli         gp, t5, 27
                  sb           s11, 353(sp)
                  lbu          a3, -513(sp)
                  lhu          t6, 712(sp)
                  sb           t3, -379(sp)
                  lb           s10, -273(sp)
                  xori         t0, s1, -918
                  lbu          a4, 1292(sp)
                  lbu          gp, 443(sp)
                  csrrci       a4, 0x340, 5
                  lw           s1, -174(sp)
                  or           s5, a4, t6
                  lb           a4, 636(sp)
                  lbu          s7, 1304(sp)
                  xor          a3, ra, s5
                  lb           a7, -120(sp)
                  mulh         zero, s8, s11
                  sd           s10, -222(sp)
                  sh           a5, -248(sp)
                  lb           t4, -103(sp)
                  csrrwi       t1, 0x340, 18
                  lbu          s10, -16(sp)
                  sb           a6, -200(sp)
                  sb           zero, 1287(sp)
                  lb           s0, -230(sp)
                  mulhu        s1, s0, t1
                  sb           t2, 324(sp)
                  lbu          s4, -232(sp) #end riscv_load_store_rand_instr_stream_14
                  la           ra, region_1+1235 #start load_store_instr_stream_3
                  la           a7, region_1+1101 #start load_store_instr_stream_0
                  lbu          t0, -10(ra)
                  la           s8, region_1+1189 #start load_store_instr_stream_2
                  lb           s2, 838(a7)
                  lb           s3, -14(s8)
                  lbu          a3, 821(a7)
                  lb           s0, 8(ra)
                  la           s5, region_1+105 #start load_store_instr_stream_1
                  sb           t6, -5(s8)
                  sb           s1, 58(s5)
                  sd           s8, -49(s5)
                  lb           s2, 635(a7)
                  lhu          gp, 3(s8)
                  lb           s4, 1(ra)
                  lbu          s6, 44(s5)
                  lbu          s11, -7(ra)
                  lb           s0, -112(a7)
                  sb           t3, -7(s8)
                  sd           a6, 55(s5)
                  lb           a2, 10(ra)
                  sh           s2, -27(s5)
                  lb           s7, -4(ra)
                  lw           s0, 51(s5)
                  lbu          s1, 0(s8)
                  lbu          t3, -574(a7)
                  lh           s3, -13(s8)
                  lb           a4, 0(ra)
                  lbu          a3, 753(a7)
                  sb           s0, 60(s5) #end load_store_instr_stream_1
                  sh           a3, 5(ra) #end load_store_instr_stream_3
                  sh           a4, 9(s8) #end load_store_instr_stream_2
                  lb           s7, 195(a7) #end load_store_instr_stream_0
sub_5_18:         jal          t1, 10f
0:                jal          ra, 1f
1:                jal          ra, 3f
2:                jal          t1, 16f
3:                jal          t1, 11f
4:                jal          s5, 17f
5:                jal          s1, 18f
6:                jal          ra, 15f
7:                jal          s10, 9f
8:                jal          ra, 13f
9:                jal          ra, 2b
10:               jal          s1, 12f
11:               jal          t6, 5b
12:               jal          ra, 14f
13:               jal          ra, 7b
14:               jal          ra, 8b
15:               jal          ra, 4b
16:               jal          t1, 6b
17:               jal          a7, 0b
18:               divw         a3, a5, a0
sub_5_31:         jal          t1, 16f
0:                jal          sp, 10f
1:                jal          a2, 5f
2:                jal          gp, 12f
3:                jal          ra, 1b
4:                jal          s1, 17f
5:                jal          ra, 0b
6:                jal          s2, 15f
7:                jal          ra, 8f
8:                jal          ra, 4b
9:                jal          t1, 11f
10:               jal          t6, 9b
11:               jal          ra, 6b
12:               jal          ra, 19f
13:               jal          ra, 7b
14:               jal          ra, 18f
15:               jal          s5, 14b
16:               jal          ra, 13b
17:               jal          s11, 3b
18:               jal          t2, 2b
19:               divu         a1, t4, s4
sub_5_22:         jal          t1, 10f
0:                jal          t2, 11f
1:                jal          ra, 2f
2:                jal          sp, 21f
3:                jal          ra, 15f
4:                jal          ra, 9f
5:                jal          ra, 6f
6:                jal          ra, 16f
7:                jal          ra, 3b
8:                jal          t1, 17f
9:                jal          s9, 13f
10:               jal          ra, 14f
11:               jal          ra, 18f
12:               jal          ra, 1b
13:               jal          t1, 8b
14:               jal          t1, 0b
15:               jal          ra, 20f
16:               jal          s11, 7b
17:               jal          ra, 19f
18:               jal          sp, 12b
19:               jal          t2, 5b
20:               jal          t4, 23f
21:               jal          s7, 22f
22:               jal          s6, 4b
23:               remw         s11, s1, a0
                  la           t2, region_0+947 #start riscv_load_store_hazard_instr_stream_12
                  lbu          zero, -8(t2)
                  .4byte 0x00100073 # ebreak
                  lh           t4, -21(t2)
                  srliw        a4, a4, 8
                  lhu          s11, -21(t2)
                  lb           zero, -29(t2)
                  srli         s6, s1, 11
                  lh           s8, -29(t2)
                  lh           s2, -29(t2)
                  lb           s4, -22(t2)
                  lb           s3, 3(t2)
                  lhu          ra, 3(t2)
                  lhu          s2, 3(t2)
                  lhu          a2, 3(t2)
                  lb           s3, 3(t2)
                  fence.i
                  sb           s3, 3(t2)
                  sw           a6, 29(t2)
                  lui          t6, 840718
                  lw           s2, 29(t2) #end riscv_load_store_hazard_instr_stream_12
                  la           s9, region_1+1111 #start riscv_load_store_rand_instr_stream_2
                  csrrc        t6, 0x340, s4
                  sub          ra, ra, s9
                  slliw        sp, t5, 25
                  sb           a3, 735(s9)
                  remu         t1, s8, a2
                  sh           s0, -135(s9)
                  sll          ra, gp, zero
                  divuw        s8, a5, s10
                  sraiw        t4, t3, 14
                  xori         a4, s6, -580
                  srl          gp, t5, zero
                  lbu          s2, -1082(s9)
                  lh           s8, -543(s9)
                  lui          t1, 744335
                  sub          s10, t6, ra
                  sltu         s0, s9, t3
                  or           a7, s0, t1
                  sllw         zero, s7, a6
                  sraw         s2, a6, a7
                  lb           s4, 648(s9)
                  remuw        zero, a4, s2
                  lbu          a3, -940(s9)
                  srl          a0, ra, t5
                  lh           s2, -699(s9)
                  csrrwi       t1, 0x340, 5
                  ld           zero, 657(s9)
                  sh           a4, 487(s9)
                  lbu          t1, 685(s9)
                  sltiu        s8, a1, 994
                  xori         t1, a2, -1568
                  lhu          s10, 849(s9)
                  lh           t1, 519(s9)
                  srliw        s10, a1, 28
                  lbu          s4, 246(s9)
                  lbu          a0, -889(s9)
                  lbu          t2, -884(s9)
                  sb           zero, -234(s9)
                  lbu          ra, -1100(s9)
                  csrrsi       s10, 0x340, 23
                  sraiw        t0, s0, 16
                  lbu          a3, -450(s9)
                  sb           t6, -257(s9)
                  srliw        s11, zero, 26
                  .4byte 0x00100073 # ebreak
                  lbu          t4, -973(s9)
                  lbu          ra, -438(s9) #end riscv_load_store_rand_instr_stream_2
                  addi         s2, zero, 9 #init loop 1 counter
                  lui          s1, 361569
                  addi         t0, zero, 13 #init loop 1 limit
                  subw         t4, s8, sp
                  sltu         tp, gp, t6
                  mul          a0, ra, s11
                  or           zero, tp, t0
                  addiw        s1, a5, -550
                  .4byte 0x00100073 # ebreak
                  slli         sp, a6, 59
sub_5_72_1_t:     addi         s3, a2, -484
                  addi         s2, s2, 8 #update loop 1 counter
                  mulw         a1, s6, s10
                  remuw        ra, s6, a2
                  addi         a2, zero, -9 #init loop 0 counter
                  addi         t6, zero, 10 #init loop 0 limit
                  sra          zero, s2, t1
                  sltu         s6, zero, t4
sub_5_72_0_t:     auipc        a4, 42926
                  remw         gp, s1, s11
                  csrrw        a0, 0x340, s8
                  addi         a2, a2, 3 #update loop 0 counter
                  mulh         s3, a0, t5
                  bltu         a2, t6, sub_5_72_0_t #branch for loop 0
                  addw         a3, t1, a1
                  mulhsu       t3, t6, s1
                  nop
                  blt          s2, t0, sub_5_72_1_t #branch for loop 1
                  csrrsi       s7, 0x340, 0
                  addi         sp, zero, 8 #init loop 0 counter
                  addi         t6, zero, 0 #init loop 0 limit
                  or           gp, a5, zero
                  csrrwi       s0, 0x340, 17
sub_5_84_0_t:     ori          s2, s8, -1914
                  mul          a1, s10, a2
                  addi         sp, sp, -1 #update loop 0 counter
                  csrrw        s1, 0x340, a2
                  addi         s0, zero, -356
                  mulhu        t2, sp, s3
                  remu         s3, gp, s10
                  andi         s1, s11, 1078
                  beq          sp, t6, sub_5_84_0_t #branch for loop 0
                  slti         a4, s11, -1962
                  la           s4, region_0+242 #start load_store_instr_stream_0
                  la           gp, region_0+972 #start load_store_instr_stream_2
                  lb           a0, 61(s4)
                  la           a1, region_0+571 #start load_store_instr_stream_3
                  la           t3, region_0+1459 #start load_store_instr_stream_1
                  lbu          a0, 75(gp)
                  ld           s9, 325(a1)
                  sb           a0, 144(a1)
                  ld           s8, -164(gp)
                  lhu          s10, 603(a1)
                  sw           s11, 824(gp)
                  lbu          s0, 628(a1)
                  sd           sp, -92(gp)
                  lbu          t4, 6(t3)
                  lbu          zero, 37(s4)
                  sb           s11, -33(s4)
                  lb           a4, -18(t3)
                  lb           s7, 347(a1)
                  lb           s9, 18(t3)
                  sw           zero, -47(t3)
                  sb           s6, -59(s4)
                  lhu          s5, 57(t3)
                  sd           s9, 941(a1)
                  lb           s1, 805(gp)
                  sh           a4, -252(gp)
                  sw           a3, 25(t3)
                  sh           a1, -8(gp)
                  sb           t3, 59(s4)
                  lb           t1, 16(t3)
                  ld           s1, -292(gp)
                  sh           s1, 16(s4)
                  sb           t1, -204(a1) #end load_store_instr_stream_3
                  lhu          tp, 56(s4)
                  lbu          a2, 401(gp) #end load_store_instr_stream_2
                  lbu          a4, 36(t3)
                  lh           s9, 24(s4)
                  sh           s3, -49(t3) #end load_store_instr_stream_1
                  lhu          t2, -16(s4) #end load_store_instr_stream_0
                  la           s10, region_1+1410 #start load_store_instr_stream_1
                  la           t4, region_1+639 #start load_store_instr_stream_0
                  sb           a4, 60(s10)
                  lbu          a7, 235(s10)
                  sb           t4, 16(t4)
                  lw           s1, 398(s10)
                  lbu          a7, -49(s10)
                  lbu          a0, -11(t4)
                  lbu          s5, -853(s10)
                  sb           t0, -759(s10)
                  lb           t2, 173(s10)
                  lhu          t3, 1(t4)
                  lbu          s8, 3(t4)
                  sb           s2, 2(t4)
                  lb           a1, 14(t4)
                  lh           ra, 418(s10) #end load_store_instr_stream_1
                  lbu          t1, 4(t4) #end load_store_instr_stream_0
                  la           sp, region_0+1758 #start load_store_instr_stream_1
                  sb           s10, 56(sp)
                  la           a3, region_0+541 #start load_store_instr_stream_0
                  lb           s4, -29(sp)
                  lb           a7, -1(sp)
                  ld           s9, -46(sp)
                  lb           a2, -61(sp)
                  lhu          s3, 5(a3)
                  lb           a0, -48(sp)
                  sb           a2, -1(a3)
                  lb           s5, 4(a3)
                  sb           sp, 2(a3)
                  lb           a4, 42(sp)
                  sb           s4, 8(sp) #end load_store_instr_stream_1
                  lb           t6, -10(a3) #end load_store_instr_stream_0
sub_5_26:         jal          t1, 10f
0:                jal          ra, 5f
1:                jal          ra, 8f
2:                jal          ra, 0b
3:                jal          ra, 9f
4:                jal          ra, 3b
5:                jal          ra, 1b
6:                jal          ra, 2b
7:                jal          t1, 13f
8:                jal          ra, 14f
9:                jal          ra, 7b
10:               jal          ra, 4b
11:               jal          a3, 6b
12:               jal          ra, 11b
13:               jal          t1, 12b
14:               csrrc        gp, 0x340, s8
                  la           sp, region_1+1653 #start riscv_hazard_instr_stream_9
                  sb           s7, 7(sp)
                  sb           s1, -4(sp)
                  subw         a2, t6, s1
                  sra          t1, s7, t1
                  lhu          s1, -23(sp)
                  slti         s7, t4, 1136
                  sb           s7, -7(sp)
                  lb           s7, -26(sp)
                  sb           s7, 2(sp)
                  sh           t4, 5(sp)
                  sb           t1, -19(sp)
                  lbu          t6, -52(sp)
                  lb           t4, 40(sp)
                  sw           s7, -33(sp)
                  sb           t4, 33(sp)
                  sh           s1, 31(sp)
                  div          t6, s1, s1
                  sltu         t4, s7, a2
                  sb           a2, 36(sp)
                  lb           s7, -50(sp)
                  addiw        a2, t6, 301
                  lb           t4, -34(sp)
                  sb           a2, 26(sp)
                  lb           s1, -60(sp)
                  lb           t1, -58(sp)
                  sltiu        a2, t4, 1270
                  rem          a2, t6, t4
                  lbu          s7, 60(sp)
                  rem          a2, a2, s1
                  csrrc        s1, 0x340, s1
                  lh           t6, 7(sp)
                  srliw        t6, t6, 3
                  ld           s7, 11(sp)
                  sltiu        t6, t6, -1654
                  xor          t4, t6, s1
                  lbu          s7, 32(sp)
                  lbu          s7, 54(sp)
                  lhu          a2, 21(sp)
                  lbu          t4, -51(sp)
                  lbu          t4, 6(sp)
                  lbu          s1, -20(sp) #end riscv_hazard_instr_stream_9
sub_5_24:         jal          t1, 23f
0:                jal          t1, 5f
1:                jal          ra, 15f
2:                jal          ra, 10f
3:                jal          ra, 0b
4:                jal          t1, 12f
5:                jal          t0, 8f
6:                jal          ra, 26f
7:                jal          ra, 3b
8:                jal          s3, 21f
9:                jal          tp, 6b
10:               jal          ra, 24f
11:               jal          ra, 22f
12:               jal          ra, 9b
13:               jal          ra, 11b
14:               jal          t6, 4b
15:               jal          ra, 19f
16:               jal          ra, 7b
17:               jal          t1, 1b
18:               jal          ra, 16b
19:               jal          ra, 13b
20:               jal          ra, 25f
21:               jal          a1, 2b
22:               jal          t1, 18b
23:               jal          a2, 17b
24:               jal          ra, 20b
25:               jal          ra, 14b
26:               .4byte 0x00100073 # ebreak
                  la           s3, region_0+165 #start load_store_instr_stream_1
                  la           gp, region_1+602 #start load_store_instr_stream_0
                  lbu          s4, 229(gp)
                  sb           s3, 528(gp)
                  lwu          t2, 558(gp)
                  lh           ra, -109(s3)
                  sb           s7, -17(s3)
                  lbu          tp, -355(gp)
                  lbu          s5, -377(gp)
                  sb           t5, 116(s3)
                  lb           sp, 891(gp)
                  lbu          t6, 218(s3)
                  sb           a7, 699(gp)
                  sb           s0, -245(gp)
                  lb           t6, -137(s3)
                  sb           a7, -82(s3) #end load_store_instr_stream_1
                  lbu          a1, 1271(gp)
                  sb           a3, 1395(gp) #end load_store_instr_stream_0
                  la           sp, region_1+1188 #start riscv_load_store_rand_instr_stream_12
                  ori          s0, s1, -429
                  remu         a1, t5, s2
                  sb           s7, 15(sp)
                  lbu          a2, 11(sp)
                  lui          zero, 626216
                  lbu          a0, -14(sp)
                  nop
                  lbu          t3, -5(sp)
                  lbu          s5, 8(sp)
                  lb           s5, 5(sp)
                  sltu         zero, tp, a5
                  mulh         a0, zero, t1
                  lb           t6, -9(sp)
                  addw         s7, t2, s8
                  addw         s4, t2, a2
                  andi         t1, a1, 1269
                  and          zero, a2, zero
                  mulhu        t0, sp, s4
                  lb           a2, -11(sp)
                  lbu          t4, 8(sp)
                  lbu          a1, 6(sp)
                  sw           a3, -8(sp)
                  lb           zero, -7(sp)
                  srai         gp, a3, 60
                  lbu          s5, 16(sp)
                  addi         s3, t6, 271
                  csrrc        t4, 0x340, s11
                  lb           a1, 11(sp)
                  remuw        s11, t2, gp
                  lbu          s0, 6(sp)
                  sb           s10, -11(sp)
                  srl          s10, s11, a7
                  lw           a2, 8(sp)
                  sb           a0, -9(sp)
                  remuw        s9, s5, t0
                  lbu          t1, -10(sp)
                  sraiw        t2, zero, 27
                  srl          a4, s7, s10
                  lb           a7, 7(sp)
                  lbu          t6, 9(sp)
                  sb           a4, 14(sp)
                  divuw        s11, s7, s4
                  sb           a4, -3(sp)
                  csrrsi       t1, 0x340, 26
                  lbu          gp, -5(sp)
                  lb           s5, 11(sp)
                  divu         s7, s4, a6
                  addiw        t1, tp, 1627
                  lui          s11, 148280
                  sb           t2, -14(sp)
                  mul          s8, a0, s1
                  lbu          a1, -5(sp)
                  rem          a4, t5, sp
                  addw         a0, a0, a7
                  lh           a1, 0(sp)
                  sh           a1, 6(sp) #end riscv_load_store_rand_instr_stream_12
                  la           a2, region_1+1904 #start riscv_load_store_rand_instr_stream_1
                  sub          sp, s11, t2
                  divuw        zero, t3, t4
                  slliw        t3, zero, 26
                  lb           t3, 5(a2)
                  sd           s7, -8(a2)
                  sh           s2, -6(a2)
                  slli         a7, ra, 8
                  lb           ra, 2(a2)
                  remuw        s6, a5, t3
                  lbu          s5, -2(a2)
                  sraiw        t1, s2, 2
                  sb           t2, 1(a2)
                  sb           a7, -5(a2)
                  sllw         t0, a4, s9
                  lhu          gp, -2(a2)
                  lb           a3, 9(a2)
                  lbu          s6, 8(a2)
                  csrrsi       t6, 0x340, 8
                  srlw         s10, zero, a3
                  lbu          zero, -16(a2)
                  sh           a0, 2(a2)
                  sb           a5, 15(a2)
                  andi         t6, a2, -1812
                  sh           sp, -14(a2)
                  lbu          gp, 11(a2)
                  lbu          a3, 2(a2)
                  sb           a0, -16(a2)
                  csrrs        s7, 0x340, s3
                  sh           s0, 2(a2)
                  auipc        s0, 669352
                  sb           s3, 10(a2)
                  csrrs        sp, 0x340, a7
                  lb           gp, -11(a2)
                  lb           s6, 15(a2)
                  sb           s9, -3(a2)
                  sll          t2, t6, t4
                  csrrwi       s1, 0x340, 15
                  lhu          s1, 10(a2)
                  remuw        s8, s1, s2
                  .4byte 0x00100073 # ebreak
                  slti         sp, s5, 611
                  lb           s3, 11(a2) #end riscv_load_store_rand_instr_stream_1
                  la           s1, region_0+1979 #start load_store_instr_stream_0
                  la           a0, region_0+1327 #start load_store_instr_stream_1
                  lb           sp, 12(s1)
                  lbu          a1, -4(a0)
                  lbu          a3, 1(s1)
                  sh           ra, -13(a0)
                  lhu          t1, 15(s1)
                  sb           s8, 10(a0)
                  lb           t2, 0(a0)
                  sb           t5, 0(s1)
                  sb           t5, 14(a0)
                  sb           t3, -6(a0)
                  sb           a2, -8(a0) #end load_store_instr_stream_1
                  lhu          s11, -5(s1)
                  lbu          a2, 3(s1) #end load_store_instr_stream_0
                  la           s3, region_0+661 #start riscv_hazard_instr_stream_11
                  sh           a2, -37(s3)
                  sb           a0, 48(s3)
                  sb           a0, -22(s3)
                  lbu          a0, 0(s3)
                  csrrs        a2, 0x340, s6
                  sb           t1, -26(s3)
                  sb           t1, -24(s3)
                  .4byte 0x00100073 # ebreak
                  lhu          a2, -23(s3)
                  sw           s5, -21(s3)
                  slli         t1, t1, 7
                  csrrw        s5, 0x340, a2
                  sllw         a0, s5, a2
                  srl          t1, a0, s5
                  lb           s6, -48(s3)
                  subw         zero, zero, a0
                  div          zero, a0, s6
                  sub          s5, a0, a2
                  andi         a2, a2, -338
                  lb           s6, -36(s3)
                  sb           t1, 30(s3)
                  sh           s5, -23(s3)
                  mulw         a2, a0, a0
                  remu         s6, a0, a0
                  lbu          a2, -4(s3) #end riscv_hazard_instr_stream_11
                  la           sp, region_1+1452 #start riscv_load_store_rand_instr_stream_15
                  lhu          t0, -938(sp)
                  sllw         s11, s6, t3
                  sb           t2, -763(sp)
                  lb           a7, -273(sp)
                  sh           s10, -174(sp)
                  srl          t6, a5, t1
                  sb           t1, -635(sp)
                  sltu         t3, a1, t5
                  srai         s6, gp, 24
                  sub          t1, s8, s2
                  sh           s0, -190(sp)
                  lwu          s3, -948(sp)
                  sb           s4, 93(sp)
                  csrrc        s8, 0x340, t3
                  sh           a7, 416(sp)
                  slt          s10, t4, s1
                  sb           a3, -344(sp)
                  lh           tp, 338(sp)
                  lbu          t0, -543(sp)
                  lbu          s11, -1214(sp)
                  slt          gp, t1, s4
                  sh           s7, 334(sp)
                  srliw        s3, a2, 7
                  div          s10, tp, ra
                  lb           zero, -907(sp)
                  lui          s3, 26172
                  fence
                  sb           s2, -289(sp)
                  lb           gp, -678(sp)
                  sll          s7, zero, t5
                  sll          tp, s8, t5
                  lbu          ra, -1318(sp)
                  lbu          zero, -1079(sp)
                  lb           s2, 59(sp) #end riscv_load_store_rand_instr_stream_15
                  la           sp, region_0+414 #start riscv_load_store_rand_instr_stream_0
                  lbu          s9, 690(sp)
                  lw           s10, 982(sp)
                  and          s5, a7, a5
                  lbu          gp, 611(sp)
                  sb           t2, 1508(sp)
                  fence
                  lh           zero, 860(sp)
                  and          s3, s9, s9
                  csrrw        t0, 0x340, s8
                  .4byte 0x00100073 # ebreak
                  lh           t4, 734(sp)
                  ld           s10, 914(sp)
                  nop
                  mulhu        s8, a4, t5
                  csrrci       t6, 0x340, 12
                  slli         s7, sp, 20
                  .4byte 0x00100073 # ebreak
                  csrrci       s5, 0x340, 1
                  mulhu        s9, tp, s5
                  addiw        s9, a0, 184
                  mul          t4, s6, a0
                  sraw         zero, t6, zero
                  slt          a4, ra, t4
                  sltu         s3, a0, sp
                  lb           s1, -365(sp)
                  lbu          t4, 515(sp)
                  lb           a0, 1055(sp)
                  csrrc        gp, 0x340, zero
                  lh           zero, 1314(sp)
                  lb           t6, 933(sp)
                  sh           s6, 156(sp)
                  xori         s6, a2, 683
                  auipc        a3, 226397
                  andi         s5, sp, -1008
                  lb           a2, 169(sp)
                  sll          s3, t0, a0
                  or           ra, sp, a7
                  sltiu        ra, s4, -889
                  csrrs        a7, 0x340, zero
                  lbu          t1, 52(sp)
                  slt          s0, a4, t4
                  slt          t0, t2, s8
                  divw         t1, zero, ra
                  sub          s6, s7, s9
                  sb           zero, 380(sp)
                  csrrsi       s1, 0x340, 12
                  lbu          t4, 271(sp) #end riscv_load_store_rand_instr_stream_0
sub_5_29:         jal          t1, 13f
0:                jal          ra, 6f
1:                jal          ra, 9f
2:                jal          t1, 1b
3:                jal          s5, 7f
4:                jal          ra, 8f
5:                jal          s11, 3b
6:                jal          ra, 17f
7:                jal          ra, 10f
8:                jal          s0, 15f
9:                jal          t1, 16f
10:               jal          t3, 18f
11:               jal          t1, 0b
12:               jal          t1, 4b
13:               jal          ra, 5b
14:               jal          s2, 11b
15:               jal          ra, 14b
16:               jal          ra, 12b
17:               jal          t1, 19f
18:               jal          s5, 2b
19:               slt          t2, t2, s3
                  addi         t3, zero, 7 #init loop 0 counter
                  sll          s10, s8, s5
                  rem          t1, t1, t4
                  addi         s0, zero, 8 #init loop 0 limit
                  xor          s8, a1, t3
sub_5_82_0_t:     lui          sp, 227464
                  addi         t3, t3, 2 #update loop 0 counter
                  mulhu        a7, s10, t3
                  sraiw        a7, a3, 23
                  bltu         t3, s0, sub_5_82_0_t #branch for loop 0
                  sltiu        a7, s11, 1300
                  la           gp, region_0+702 #start riscv_load_store_hazard_instr_stream_9
                  lh           s1, -30(gp)
                  sltu         s6, t0, t4
                  nop
                  srlw         s4, gp, t5
                  lh           s3, -30(gp)
                  sb           t4, -26(gp)
                  sb           s0, -26(gp)
                  sb           t5, -26(gp)
                  sw           s3, -26(gp)
                  lw           s9, -26(gp)
                  lbu          t0, -26(gp)
                  lh           s5, 30(gp)
                  lhu          s1, 30(gp)
                  sb           t6, -43(gp)
                  lb           sp, -43(gp)
                  slli         zero, t3, 41
                  lb           s5, -43(gp)
                  mulw         s10, s0, a5
                  csrrw        zero, 0x340, t6
                  lb           s10, -43(gp)
                  sb           t4, -43(gp)
                  sb           s6, -43(gp) #end riscv_load_store_hazard_instr_stream_9
                  la           a4, region_1+1830 #start riscv_hazard_instr_stream_16
                  sh           s2, 86(a4)
                  mul          a2, a3, s8
                  lb           s7, 61(a4)
                  sraiw        s8, s7, 2
                  addi         s7, s2, -1352
                  .4byte 0x00100073 # ebreak
                  csrrs        s2, 0x340, s2
                  sra          a2, s2, s7
                  slt          s2, t4, a2
                  srai         s8, a3, 56
                  csrrsi       s7, 0x340, 0
                  sb           a3, 129(a4)
                  srliw        t4, s7, 19
                  addi         s8, a3, 450
                  lb           a3, -9(a4)
                  srai         t4, t4, 17
                  divu         s7, t4, s7
                  divw         t4, a2, s8
                  slli         s8, t4, 1
                  srl          s7, s2, a2
                  auipc        t4, 375131
                  lw           s2, 150(a4)
                  sh           s8, -16(a4)
                  lbu          a3, 137(a4)
                  mulh         s7, s8, t4
                  lbu          a3, 18(a4)
                  lbu          t4, -44(a4)
                  sub          s2, s2, a3
                  lbu          a3, -21(a4)
                  divw         s7, s2, s7
                  lbu          s2, -113(a4)
                  slt          s8, a2, a3
                  csrrc        s8, 0x340, s8
                  mulhu        a3, s2, a2
                  sb           a2, -60(a4)
                  sllw         a3, a3, s2
                  sw           a2, 90(a4)
                  lui          s2, 994206
                  sb           s8, 37(a4)
                  sraw         s2, s8, s2
                  sb           a2, -159(a4)
                  fence
                  mul          s8, a2, s8
                  sraw         s2, s7, a2
                  and          s7, a3, s7
                  lbu          s7, -212(a4) #end riscv_hazard_instr_stream_16
                  la           a0, region_0+124 #start riscv_load_store_rand_instr_stream_4
                  lbu          t4, -46(a0)
                  lb           t2, 59(a0)
                  srl          a2, t2, t1
                  lbu          s7, 217(a0)
                  lb           t4, 98(a0)
                  sllw         s10, t6, a1
                  divw         s2, s2, s10
                  sltiu        tp, a5, 60
                  lui          tp, 403218
                  sub          s1, t0, s6
                  divuw        s11, s4, a1
                  lhu          a2, 234(a0)
                  lb           s10, 232(a0)
                  lb           gp, 24(a0)
                  lw           s4, 136(a0)
                  sb           t6, -57(a0)
                  srl          s9, s10, a3
                  mulhu        tp, t4, s9
                  sb           a0, 169(a0)
                  rem          t3, a6, a1
                  mulhsu       s2, s5, sp
                  sh           zero, -24(a0)
                  lw           t6, -80(a0)
                  lbu          s9, -61(a0)
                  lb           s10, 0(a0)
                  sltu         s3, t6, s8
                  sb           t2, 35(a0)
                  lhu          t2, 148(a0)
                  csrrsi       s5, 0x340, 0
                  csrrc        s0, 0x340, s3
                  remu         gp, t5, ra
                  lbu          t0, 128(a0)
                  csrrs        a1, 0x340, a2
                  fence
                  lbu          s3, 230(a0)
                  sb           s7, 107(a0)
                  lb           s10, -26(a0)
                  andi         t0, zero, 242
                  lh           s8, -28(a0)
                  srliw        sp, s10, 13
                  lb           s2, 235(a0)
                  sd           s11, -116(a0)
                  mul          tp, a4, zero
                  lb           s10, 23(a0)
                  fence.i
                  ori          sp, s2, 1065
                  slt          sp, s11, s0
                  divw         a2, t2, tp
                  lbu          gp, 135(a0)
                  lbu          s2, 131(a0)
                  lb           s9, 119(a0)
                  sb           t6, -99(a0) #end riscv_load_store_rand_instr_stream_4
                  la           s2, region_1+918 #start riscv_load_store_rand_instr_stream_10
                  sb           s11, -307(s2)
                  sll          t6, gp, s4
                  ori          a2, a7, 2025
                  mulw         s4, s11, a4
                  xor          gp, a5, a4
                  srli         sp, a3, 41
                  sh           zero, -676(s2)
                  xori         t2, s10, -1014
                  sb           s2, 887(s2)
                  lb           s11, 663(s2)
                  lhu          gp, -600(s2)
                  mulhu        a2, s10, s7
                  sll          sp, sp, s10
                  lhu          s0, -584(s2)
                  xori         s6, a6, 27
                  srl          t0, t2, a6
                  lb           s3, 61(s2)
                  sb           a6, -393(s2)
                  sraw         t0, a7, s9
                  fence.i
                  lb           s10, 1061(s2)
                  xori         s4, ra, 362
                  divw         zero, a2, s3
                  csrrsi       s10, 0x340, 14
                  remuw        s5, t2, s2
                  lui          s5, 958765
                  .4byte 0x00100073 # ebreak
                  slt          gp, s2, s7
                  ld           t4, 394(s2)
                  lbu          s11, 265(s2)
                  srlw         t4, t0, a0
                  div          a2, t1, s11
                  remuw        t1, t4, a4
                  rem          s9, s10, s7
                  addi         t2, s2, -2011
                  xori         sp, t6, -1766
                  div          t0, a1, t6
                  slt          s11, t6, s7
                  srlw         a2, t5, a7
                  slti         a4, zero, 1962
                  lbu          a7, 435(s2) #end riscv_load_store_rand_instr_stream_10
                  la           s2, region_0+630 #start riscv_load_store_hazard_instr_stream_16
                  lbu          a2, -4(s2)
                  sh           t3, 0(s2)
                  lh           gp, 0(s2)
                  lhu          s4, -16(s2)
                  lh           t3, -8(s2)
                  lh           s0, -8(s2)
                  lhu          s8, -6(s2)
                  sh           s1, -2(s2)
                  lh           s4, 12(s2)
                  sraiw        s5, t6, 28
                  addi         a1, t2, 2014
                  lbu          s9, 14(s2)
                  lbu          s3, 16(s2)
                  lb           s6, -7(s2)
                  sd           a1, 2(s2)
                  sb           s10, -8(s2)
                  mulw         zero, s7, s8
                  sb           s1, -8(s2)
                  sh           sp, -8(s2) #end riscv_load_store_hazard_instr_stream_16
                  la           t0, region_1+564 #start load_store_instr_stream_0
                  la           t3, region_0+156 #start load_store_instr_stream_1
                  ld           s3, 12(t0)
                  lbu          a2, 579(t3)
                  lbu          a7, -8(t0)
                  lhu          a2, -22(t3)
                  sb           a4, 7(t0)
                  lbu          s0, 384(t3)
                  lb           s0, -11(t0)
                  sb           a3, -10(t0)
                  lbu          t2, 16(t0)
                  lb           ra, -7(t0)
                  sb           t3, 599(t3)
                  sb           s7, 7(t0)
                  lh           t1, 550(t3) #end load_store_instr_stream_1
                  lb           s4, -9(t0) #end load_store_instr_stream_0
                  la           tp, region_1+1319 #start riscv_load_store_hazard_instr_stream_1
                  lbu          a4, 32(tp)
                  lbu          sp, -891(tp)
                  lw           a4, -891(tp)
                  lh           s11, -891(tp)
                  sb           s7, -891(tp)
                  lbu          s6, -891(tp)
                  lb           s9, -891(tp)
                  lb           t4, -891(tp)
                  lbu          s1, -891(tp)
                  lb           t0, -891(tp)
                  lhu          s11, -891(tp)
                  sh           t1, -891(tp)
                  lh           a4, -891(tp)
                  lh           s0, -891(tp)
                  mulhsu       s11, t0, a4
                  sw           s1, -891(tp)
                  lbu          gp, -891(tp)
                  sw           gp, -891(tp) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_1+741 #start riscv_hazard_instr_stream_2
                  sraiw        s8, s8, 18
                  csrrci       s0, 0x340, 23
                  divu         a3, s2, s0
                  lui          s8, 719503
                  sltu         a2, s8, s2
                  lb           s8, -484(sp)
                  lb           s8, 340(sp)
                  sb           s2, -310(sp)
                  sw           a3, -693(sp)
                  sh           a3, -107(sp)
                  lb           a3, 994(sp)
                  csrrwi       a2, 0x340, 5
                  sb           s0, 1124(sp)
                  remuw        a3, s2, a2
                  mulhu        s0, a3, s2
                  sd           a3, 1227(sp)
                  srli         s8, a2, 57
                  lh           t2, 711(sp)
                  slt          a3, s2, t2
                  srl          t2, t2, s8
                  sw           a2, -33(sp)
                  lbu          s8, -251(sp)
                  lui          s0, 701455
                  lhu          s2, 449(sp)
                  or           s8, t2, t2
                  sw           s0, 55(sp)
                  sltiu        s8, a2, 1632
                  sb           s2, 1096(sp)
                  sll          t2, s2, a3
                  lbu          s8, 606(sp)
                  mulhu        a3, s0, a3
                  sw           a3, 955(sp)
                  lbu          s0, -674(sp) #end riscv_hazard_instr_stream_2
                  la           sp, region_0+1677 #start riscv_load_store_rand_instr_stream_6
                  lbu          s6, 52(sp)
                  lbu          t3, 18(sp)
                  remuw        a3, t2, s8
                  slti         a1, sp, 1700
                  sb           a7, 58(sp)
                  fence.i
                  sltiu        s8, a0, 821
                  sb           t1, -14(sp)
                  csrrc        t6, 0x340, zero
                  sb           s11, 24(sp)
                  sll          a4, sp, t2
                  andi         s9, s1, -1535
                  rem          t2, t2, t3
                  lbu          a3, -22(sp)
                  slliw        a7, s1, 6
                  sb           s3, 28(sp)
                  or           t6, s9, s6
                  lh           s7, -27(sp)
                  sb           s11, -1(sp)
                  lb           t2, -16(sp)
                  sw           s7, -57(sp)
                  sltiu        ra, a6, -1715
                  slliw        s8, s10, 26
                  lb           s5, -39(sp)
                  sb           s4, 60(sp)
                  srliw        t2, s1, 13
                  csrrc        ra, 0x340, a2
                  lw           tp, -25(sp)
                  mulhsu       t1, t3, t6
                  addi         s6, s0, 688
                  slti         ra, s4, 414
                  ori          zero, t4, -514
                  lb           s4, -32(sp)
                  srliw        t0, t2, 19
                  andi         a4, t4, -279
                  csrrsi       s0, 0x340, 0
                  lbu          s9, 62(sp)
                  sub          tp, t5, t2
                  rem          a3, s1, t4
                  lhu          a2, -41(sp) #end riscv_load_store_rand_instr_stream_6
                  la           a1, region_1+40 #start load_store_instr_stream_1
                  la           a0, region_0+394 #start load_store_instr_stream_0
                  lb           s0, 10(a1)
                  lb           t0, 4(a1)
                  lbu          s5, 1151(a0)
                  lh           s0, 2(a1)
                  sb           a6, 777(a0)
                  sb           s4, -177(a0)
                  sb           s4, -1(a1)
                  sw           t6, -66(a0)
                  lbu          t0, 9(a1)
                  lh           s8, 0(a1) #end load_store_instr_stream_1
                  lbu          t4, 1574(a0)
                  lhu          s1, 1388(a0)
                  lb           s3, 1429(a0)
                  lbu          tp, 382(a0)
                  lbu          s7, 1013(a0) #end load_store_instr_stream_0
                  addi         a4, zero, 6 #init loop 0 counter
                  addi         a1, zero, -15 #init loop 0 limit
sub_5_75_0_t:     ori          s7, a4, -202
                  addi         a4, a4, -7 #update loop 0 counter
                  bne          a4, a1, sub_5_75_0_t #branch for loop 0
                  fence
                  la           t4, region_1+1684 #start riscv_load_store_hazard_instr_stream_3
                  lh           s2, 6(t4)
                  lb           s1, 11(t4)
                  addw         ra, zero, s11
                  sb           s10, -15(t4)
                  sb           a3, -15(t4)
                  lbu          zero, -5(t4)
                  sh           s6, 14(t4)
                  andi         a3, s5, -1446
                  sh           a5, 14(t4)
                  lb           s3, 14(t4)
                  fence.i
                  xor          s7, s10, s4
                  lh           s3, 16(t4)
                  sltu         a2, a6, t0
                  lw           ra, 16(t4)
                  lbu          t1, 16(t4)
                  lhu          s1, -2(t4)
                  lbu          t2, -11(t4)
                  sb           zero, 6(t4)
                  csrrc        t6, 0x340, s2
                  lb           gp, 1(t4)
                  sb           s4, 1(t4)
                  lbu          tp, -1(t4) #end riscv_load_store_hazard_instr_stream_3
                  la           tp, region_0+1769 #start load_store_instr_stream_1
                  lbu          s4, 152(tp)
                  la           t4, region_1+1934 #start load_store_instr_stream_0
                  sb           t4, -13(t4)
                  sb           a5, -596(tp)
                  sb           t5, 9(t4)
                  sb           s7, -1632(tp)
                  lb           a1, 67(tp)
                  sh           tp, 16(t4)
                  lbu          s0, 4(t4)
                  lb           s7, -1246(tp)
                  sb           s4, 1(t4)
                  lbu          sp, -742(tp)
                  sw           a4, -2(t4)
                  sb           a7, -14(t4)
                  sh           s1, -1767(tp)
                  lbu          s8, 5(t4)
                  sb           a1, -488(tp) #end load_store_instr_stream_1
                  lbu          a1, 7(t4) #end load_store_instr_stream_0
                  la           t2, region_0+67 #start riscv_hazard_instr_stream_13
                  lh           a4, 781(t2)
                  sb           a1, 982(t2)
                  sltiu        a3, sp, -87
                  lb           sp, 754(t2)
                  lb           a3, 90(t2)
                  .4byte 0x00100073 # ebreak
                  lh           tp, 563(t2)
                  ori          a3, tp, 1972
                  sltu         a4, sp, a4
                  divu         a4, a3, a1
                  sb           tp, 1790(t2)
                  lui          a7, 68471
                  csrrci       a4, 0x340, 12
                  slliw        a7, tp, 31
                  lbu          a1, 515(t2)
                  fence.i
                  mulh         a4, a4, sp
                  lbu          a1, 716(t2)
                  addi         a3, tp, -1357
                  lbu          a1, 357(t2)
                  csrrci       sp, 0x340, 0
                  sb           a4, 1666(t2)
                  mulh         sp, tp, a4
                  lhu          a4, 653(t2)
                  lbu          tp, 13(t2)
                  csrrw        a1, 0x340, a3
                  lhu          a7, 1921(t2)
                  remu         a3, a7, a4
                  xor          a1, tp, tp
                  lb           tp, 1369(t2)
                  nop
                  lw           a1, 1077(t2)
                  lbu          a1, 831(t2)
                  lbu          a4, 724(t2)
                  lh           a3, 805(t2)
                  lbu          a1, 950(t2)
                  lwu          a4, 1301(t2)
                  lbu          a7, 708(t2)
                  sb           a7, 2(t2)
                  sb           a4, 678(t2)
                  sb           a4, 954(t2)
                  lh           a4, 347(t2)
                  lh           a1, 767(t2)
                  lbu          a1, 1358(t2)
                  lbu          tp, 1604(t2)
                  .4byte 0x00100073 # ebreak
                  sb           a7, 1300(t2)
                  sltiu        a7, a3, -316
                  fence
                  sraiw        tp, a7, 20
                  sltiu        a3, sp, -1645
                  sb           a3, 265(t2) #end riscv_hazard_instr_stream_13
                  la           sp, region_0+25 #start riscv_hazard_instr_stream_15
                  srli         s7, a4, 31
                  lb           t1, 136(sp)
                  csrrs        s5, 0x340, gp
                  lbu          s7, 20(sp)
                  lbu          s5, 124(sp)
                  sb           s5, 68(sp)
                  remu         s7, t1, tp
                  ld           s7, 159(sp)
                  nop
                  and          a4, tp, gp
                  lui          s5, 794797
                  csrrs        t1, 0x340, s7
                  sltu         s5, tp, gp
                  andi         s5, a4, 113
                  lbu          t1, 16(sp)
                  sub          s7, gp, s5
                  mulhsu       a4, tp, tp
                  lbu          s5, 226(sp)
                  lh           a4, 191(sp)
                  csrrwi       s7, 0x340, 8
                  lb           s7, 26(sp)
                  andi         t1, s5, -340
                  lbu          a4, 244(sp)
                  mulh         a4, a4, tp
                  sb           tp, 254(sp)
                  divu         s7, t1, s5
                  mulw         s7, s5, s7
                  csrrci       tp, 0x340, 0
                  sh           tp, 237(sp)
                  csrrci       tp, 0x340, 30
                  lbu          s5, 70(sp)
                  lbu          gp, 254(sp)
                  lb           t1, 126(sp)
                  lwu          s5, 63(sp)
                  lbu          a4, 192(sp)
                  lui          a4, 563946
                  lbu          a4, -6(sp)
                  csrrs        tp, 0x340, s7
                  slti         a4, t1, 640
                  sb           t1, 158(sp)
                  srli         tp, t1, 20
                  divu         t1, s5, tp
                  lhu          a4, 221(sp)
                  add          tp, t1, s7
                  or           gp, s5, tp
                  lhu          s5, 247(sp)
                  sh           t1, 49(sp) #end riscv_hazard_instr_stream_15
                  la           a7, region_0+1968 #start riscv_hazard_instr_stream_4
                  ori          t0, s6, 1187
                  remw         t0, ra, ra
                  lbu          s6, 17(a7)
                  mul          s6, s6, s6
                  sh           t3, -88(a7)
                  rem          s3, s3, t0
                  sh           t0, -186(a7)
                  mulhsu       a2, ra, s6
                  divu         s6, ra, ra
                  lh           t3, -190(a7)
                  sltiu        t0, t3, 666
                  remuw        ra, a2, a2
                  sraiw        t3, s3, 17
                  sll          t0, s3, a2
                  and          s3, ra, a2
                  add          a2, s3, t0
                  lb           t0, -161(a7)
                  srlw         ra, s6, a2
                  slliw        t0, t0, 13
                  sb           t0, -33(a7)
                  lhu          a2, -78(a7)
                  lb           ra, 11(a7)
                  or           s3, ra, a2
                  mulhsu       t0, ra, ra
                  csrrs        ra, 0x340, t3
                  sltu         s6, s6, ra
                  remw         a2, s6, a2
                  lb           ra, -107(a7)
                  lbu          s3, -251(a7)
                  sb           s3, -111(a7)
                  srliw        s6, a2, 29
                  lb           a2, -76(a7)
                  andi         t3, ra, 1002
                  or           s6, t3, s6
                  xori         ra, t3, 575
                  sw           t0, -100(a7)
                  csrrwi       s3, 0x340, 19
                  ori          t3, a2, 618
                  lb           s3, -111(a7)
                  mul          a2, s3, ra
                  subw         s3, s6, s6
                  sb           s3, -69(a7) #end riscv_hazard_instr_stream_4
                  la           sp, region_1+1312 #start riscv_hazard_instr_stream_10
                  lbu          gp, 193(sp)
                  and          s1, gp, gp
                  sw           s1, 140(sp)
                  sb           s6, -95(sp)
                  mul          s7, s6, s6
                  lui          s1, 82769
                  sb           s7, 145(sp)
                  sb           s7, -85(sp)
                  lh           s7, -90(sp)
                  lb           s7, 226(sp)
                  ld           s6, 112(sp)
                  lb           a3, -63(sp)
                  lhu          s6, 166(sp)
                  sh           s7, 100(sp)
                  andi         gp, s6, 240
                  slli         s7, a3, 5
                  sb           t1, 209(sp)
                  lbu          t1, -14(sp)
                  sb           s6, 234(sp)
                  and          gp, s6, s6
                  mulhu        s1, t1, gp
                  sh           s1, -118(sp)
                  sb           s6, 29(sp)
                  sllw         s7, gp, t1
                  mulhu        t1, gp, a3
                  lbu          t1, 79(sp)
                  sh           gp, -144(sp)
                  divw         s6, a3, a3
                  ld           gp, -96(sp)
                  lb           gp, -210(sp)
                  lw           t1, 180(sp)
                  lb           t1, 173(sp)
                  lb           s6, -97(sp)
                  sb           gp, 133(sp)
                  sb           s7, 146(sp) #end riscv_hazard_instr_stream_10
                  la           a0, region_1+1235 #start load_store_instr_stream_0
                  sh           s3, 181(a0)
                  la           a4, region_0+1170 #start load_store_instr_stream_1
                  lb           t0, -55(a4)
                  lwu          s0, 117(a0)
                  lhu          s11, -40(a4)
                  lb           t6, 61(a4)
                  lbu          tp, 36(a0)
                  sb           a6, 13(a4)
                  sb           a0, 218(a0)
                  sb           t1, 17(a4)
                  sb           a1, 20(a0)
                  lhu          gp, 60(a4)
                  lbu          s5, -60(a4) #end load_store_instr_stream_1
                  sh           s0, 195(a0)
                  lbu          a2, 123(a0) #end load_store_instr_stream_0
                  la           a3, region_0+67 #start load_store_instr_stream_1
                  lbu          t3, 975(a3)
                  la           a1, region_0+1127 #start load_store_instr_stream_0
                  lbu          a0, -9(a1)
                  sb           s10, 1688(a3)
                  sb           a1, -45(a3)
                  lbu          t6, -58(a1)
                  lb           t2, 0(a1)
                  sd           s10, 1181(a3)
                  sh           s5, 35(a1)
                  lh           a4, 313(a3)
                  sb           a2, 81(a3) #end load_store_instr_stream_1
                  lbu          t1, -20(a1) #end load_store_instr_stream_0
                  la           s4, region_1+180 #start riscv_load_store_hazard_instr_stream_15
                  sh           tp, -2(s4)
                  lb           a3, 32(s4)
                  lbu          t2, 1(s4)
                  fence.i
                  lbu          t2, -51(s4)
                  lb           zero, -47(s4)
                  nop
                  lb           s5, -47(s4)
                  sw           a7, -24(s4)
                  addw         s0, t6, s10
                  lb           a1, -24(s4)
                  lb           a4, 49(s4)
                  lb           a2, 31(s4)
                  sb           s6, -41(s4)
                  sb           s0, -9(s4)
                  lbu          s11, -9(s4)
                  lb           a2, -9(s4)
                  add          a0, s0, t2
                  sb           t2, -9(s4)
                  add          a1, t6, a6
                  sh           ra, 10(s4)
                  fence.i
                  lhu          a2, 10(s4)
                  lh           zero, -8(s4)
                  sb           s6, -51(s4) #end riscv_load_store_hazard_instr_stream_15
                  addi         ra, zero, -3 #init loop 1 counter
                  addi         s7, zero, 18 #init loop 1 limit
sub_5_85_1_t:     xori         a7, ra, 148
                  sub          s11, a7, ra
                  addi         ra, ra, 3 #update loop 1 counter
                  xori         gp, gp, 521
                  addi         t1, zero, 8 #init loop 0 counter
                  addi         s5, zero, 6 #init loop 0 limit
                  fence
                  addw         s8, tp, t6
sub_5_85_0_t:     add          a3, t1, s8
                  addi         t1, t1, -5 #update loop 0 counter
                  bgeu         t1, s5, sub_5_85_0_t #branch for loop 0
                  bltu         ra, s7, sub_5_85_1_t #branch for loop 1
                  srliw        s3, s7, 22
                  la           a7, region_1+729 #start riscv_hazard_instr_stream_5
                  srli         t1, s7, 25
                  lw           s3, 19(a7)
                  lbu          s0, 46(a7)
                  slli         gp, s0, 18
                  csrrw        s3, 0x340, s7
                  sb           a4, 59(a7)
                  lb           gp, -61(a7)
                  lbu          a4, 40(a7)
                  slti         a4, s0, 1119
                  lbu          s0, -59(a7)
                  remu         s7, a4, s0
                  lb           s0, 50(a7)
                  remu         s0, t1, t1
                  sb           t1, 11(a7)
                  lhu          s7, 13(a7)
                  sll          s0, s3, s3
                  lbu          a4, -2(a7)
                  sw           t1, 11(a7)
                  lbu          t1, -31(a7)
                  div          s0, s3, t1
                  csrrs        t1, 0x340, s7
                  ori          s3, s7, -733
                  sb           t1, -44(a7)
                  csrrci       s0, 0x340, 13
                  lb           s3, -26(a7)
                  csrrw        s0, 0x340, s7
                  ld           gp, -57(a7)
                  ori          gp, gp, 1250
                  lbu          s7, 40(a7)
                  lbu          t1, -50(a7)
                  lh           a4, 21(a7)
                  sb           a4, 4(a7)
                  lb           t1, 58(a7)
                  sll          t1, s3, gp
                  ori          s3, s0, 779
                  sb           t1, 1(a7)
                  csrrs        t1, 0x340, a4
                  lw           s3, -37(a7)
                  sb           s7, 42(a7)
                  mulhu        t1, gp, s0
                  .4byte 0x00100073 # ebreak
                  lhu          t1, -23(a7)
                  slli         s0, a4, 58
                  sb           a4, -63(a7)
                  sltiu        s7, a4, -1167
                  andi         gp, t1, -2021
                  sb           t1, -24(a7)
                  lbu          s0, 42(a7)
                  csrrs        gp, 0x340, s7
                  mulw         s0, t1, t1
                  sb           gp, 38(a7)
                  lb           a4, 38(a7) #end riscv_hazard_instr_stream_5
                  la           s0, region_1+205 #start riscv_load_store_rand_instr_stream_9
                  sraiw        a2, s7, 8
                  lbu          a7, 32(s0)
                  auipc        s5, 934209
                  remuw        a4, s7, a7
                  lb           s6, -35(s0)
                  xori         t2, a7, 800
                  ori          a7, t3, 1390
                  nop
                  rem          s3, a2, a4
                  sltu         t2, s9, a4
                  slli         s3, a1, 56
                  nop
                  srai         s9, a7, 31
                  lw           s4, -49(s0)
                  mulhsu       t0, s4, t1
                  srli         t4, t5, 55
                  lb           gp, 36(s0)
                  lb           t4, -16(s0)
                  add          s6, t0, sp
                  lh           ra, 17(s0)
                  lbu          t4, 32(s0)
                  div          s11, s4, s9
                  lbu          t0, -12(s0)
                  srai         s5, zero, 34
                  lhu          t6, 5(s0)
                  divw         s7, a1, t3
                  lb           a3, 10(s0) #end riscv_load_store_rand_instr_stream_9
                  addi         s2, zero, 9 #init loop 1 counter
                  addw         s4, ra, t4
                  sraiw        s9, a1, 16
                  mulh         gp, s4, s0
                  addi         t4, zero, 9 #init loop 1 limit
                  mulhsu       sp, s8, ra
                  mulhsu       s5, gp, s5
sub_5_81_1_t:     mul          s1, s7, t1
                  xori         s5, t5, 428
                  divuw        sp, s7, s5
                  addi         s2, s2, -8 #update loop 1 counter
                  sllw         s8, s0, t0
                  addi         s11, zero, -5 #init loop 0 counter
                  fence.i
                  addi         a2, zero, -8 #init loop 0 limit
                  mulh         a1, s2, a3
                  remuw        ra, s7, t3
                  divuw        zero, t6, gp
sub_5_81_0_t:     sltu         t1, s4, s8
                  csrrwi       s4, 0x340, 31
                  addi         s11, s11, -2 #update loop 0 counter
                  fence.i
                  nop
                  slt          a0, s6, gp
                  rem          s7, s0, a0
                  xor          tp, s3, t3
                  bge          s11, a2, sub_5_81_0_t #branch for loop 0
                  fence
                  divu         s5, gp, s8
                  div          t3, t1, a6
                  addiw        gp, s7, 983
                  sra          t2, a2, a7
                  bgeu         s2, t4, sub_5_81_1_t #branch for loop 1
                  sraw         t0, a1, ra
                  la           s10, region_0+214 #start load_store_instr_stream_0
                  la           t1, region_1+492 #start load_store_instr_stream_1
                  lbu          s7, -30(s10)
                  lb           s8, 46(t1)
                  lb           a2, 25(t1)
                  lhu          s9, -54(s10)
                  lb           s3, 34(s10)
                  sh           t0, -2(s10)
                  lwu          a1, -20(t1)
                  lhu          s8, 58(t1)
                  lbu          s5, -15(s10)
                  lhu          tp, 34(t1) #end load_store_instr_stream_1
                  sb           s8, -28(s10)
                  lbu          s0, -55(s10) #end load_store_instr_stream_0
                  la           tp, region_1+460 #start load_store_instr_stream_4
                  la           a3, region_1+1812 #start load_store_instr_stream_1
                  la           s8, region_1+1285 #start load_store_instr_stream_2
                  lbu          t3, -13(tp)
                  la           t1, region_1+1193 #start load_store_instr_stream_3
                  lb           t0, 0(t1)
                  la           s7, region_1+1139 #start load_store_instr_stream_0
                  lbu          s6, -14(s8)
                  lhu          a7, 0(tp)
                  lbu          s5, -211(s7)
                  sh           a4, -12(tp)
                  lbu          s10, -13(tp)
                  lw           s0, 7(t1)
                  sh           a6, -192(a3)
                  lb           gp, -28(t1)
                  lhu          t0, -11(t1)
                  lbu          a7, 144(a3)
                  lh           s9, -17(t1)
                  sh           a0, -95(s7)
                  lb           s4, -80(a3)
                  lbu          zero, 74(a3)
                  sb           a4, 2(tp)
                  lbu          s11, -13(tp)
                  sh           t1, -2(tp)
                  lb           t4, 32(t1)
                  sw           s0, -16(tp)
                  sb           a5, 55(s7)
                  lb           s5, 39(a3)
                  lh           s0, -53(t1)
                  lbu          a2, -1(tp)
                  lhu          gp, 235(s8)
                  lhu          sp, -51(s7)
                  sb           s5, -10(tp) #end load_store_instr_stream_4
                  sh           t4, -91(s8)
                  sh           t3, -241(s8)
                  sb           s3, 60(a3)
                  lb           s10, -127(a3) #end load_store_instr_stream_1
                  lbu          sp, -62(t1) #end load_store_instr_stream_3
                  sb           t2, -119(s8) #end load_store_instr_stream_2
                  lbu          s3, 154(s7) #end load_store_instr_stream_0
                  la           sp, region_1+797 #start load_store_instr_stream_0
                  la           s11, region_0+1180 #start load_store_instr_stream_1
                  lb           s6, 16(sp)
                  sh           t1, -4(s11)
                  lh           t0, 1(sp)
                  lh           s10, -8(s11)
                  lh           s1, 14(s11)
                  lbu          a0, -2(sp)
                  sb           t1, -6(sp)
                  lbu          gp, -8(s11)
                  lb           ra, -2(sp)
                  sb           s11, -13(s11)
                  lhu          s5, -16(s11)
                  lb           t4, 2(s11)
                  lbu          t3, -2(sp)
                  lb           a7, -15(s11)
                  lbu          s7, -7(s11)
                  lhu          s1, -14(s11) #end load_store_instr_stream_1
                  lbu          t6, -10(sp) #end load_store_instr_stream_0
                  la           tp, region_1+1181 #start riscv_hazard_instr_stream_3
                  sltu         t3, a1, t3
                  lb           sp, -152(tp)
                  lb           t2, -233(tp)
                  lh           s2, 133(tp)
                  lbu          a1, -52(tp)
                  lb           a1, -251(tp)
                  slti         s2, t2, -559
                  lb           sp, 53(tp)
                  lhu          a3, -5(tp)
                  sh           t2, 179(tp)
                  lb           sp, -199(tp)
                  lbu          t2, 238(tp)
                  rem          t3, a1, sp
                  lh           s2, -145(tp)
                  lh           s2, 193(tp)
                  sb           a1, 23(tp)
                  sb           s2, 44(tp)
                  and          s2, sp, s2
                  lb           sp, -192(tp)
                  lbu          t3, 68(tp)
                  lbu          a1, -256(tp)
                  sb           sp, -54(tp)
                  lbu          t3, 82(tp)
                  lbu          sp, 134(tp)
                  srl          t2, sp, sp
                  sltiu        t2, a3, -1645
                  lw           s2, -241(tp)
                  lb           a1, -11(tp)
                  lbu          a1, 118(tp)
                  sub          sp, sp, s2
                  sb           t3, 202(tp)
                  lb           s2, -205(tp)
                  csrrwi       a1, 0x340, 11
                  slliw        t3, a1, 22
                  lb           s2, 166(tp)
                  remw         a1, a1, a1
                  lb           a1, 98(tp)
                  and          t2, t2, s2
                  sb           t3, -185(tp)
                  lbu          t2, -5(tp) #end riscv_hazard_instr_stream_3
                  addi         a0, zero, -2 #init loop 0 counter
                  xor          s4, a2, a6
                  divw         t0, sp, t2
                  addi         s2, zero, 13 #init loop 0 limit
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  or           s8, s2, t5
                  csrrc        ra, 0x340, a1
                  slli         t6, s4, 19
                  divuw        s0, a4, t1
sub_5_79_0_t:     remw         a7, gp, s1
                  sub          t3, s8, s5
                  rem          t3, s0, s0
                  sllw         a1, gp, a1
                  srliw        s4, t6, 2
                  addi         t6, a7, 923
                  addi         a0, a0, 3 #update loop 0 counter
                  csrrw        s10, 0x340, s6
                  sltu         a2, sp, t0
                  and          s4, t2, s1
                  nop
                  sll          s0, s4, a1
                  mul          t1, a2, t6
                  blt          a0, s2, sub_5_79_0_t #branch for loop 0
                  and          sp, s7, s5
                  la           s8, region_1+584 #start riscv_hazard_instr_stream_17
                  sh           a3, -30(s8)
                  csrrsi       s2, 0x340, 0
                  sd           a2, 64(s8)
                  sh           a2, -4(s8)
                  sb           ra, -35(s8)
                  sllw         a3, t1, a3
                  sra          ra, t4, t1
                  lui          s2, 1014973
                  lbu          s2, 12(s8)
                  mulw         ra, a3, a2
                  addi         a2, ra, -1390
                  lb           t1, -31(s8)
                  div          t4, t4, t1
                  sb           ra, -25(s8)
                  lbu          t4, -11(s8)
                  sb           s2, 61(s8)
                  sb           a2, -35(s8)
                  xor          t4, ra, ra
                  lb           ra, 45(s8)
                  sub          t1, ra, t1
                  sllw         t4, a2, t4
                  mulh         a3, ra, t1
                  mul          a3, ra, ra
                  .4byte 0x00100073 # ebreak
                  slt          t4, t1, ra
                  csrrs        t1, 0x340, a2
                  xor          t4, t4, ra
                  lbu          s2, 21(s8)
                  sw           a3, -60(s8)
                  auipc        ra, 611217
                  div          t1, a2, t4
                  srliw        s2, s2, 9
                  mulhu        a2, t1, t4
                  srliw        ra, s2, 9
                  lb           t1, -55(s8)
                  fence.i
                  divw         a3, t1, a3
                  lb           s2, 25(s8)
                  srl          a3, a2, a2
                  mulh         a3, t4, a2
                  addw         a2, t4, t4
                  lb           a2, -2(s8)
                  lb           a2, -50(s8)
                  sb           a2, -13(s8) #end riscv_hazard_instr_stream_17
                  la           ra, region_1+1272 #start load_store_instr_stream_1
                  lbu          t4, -147(ra)
                  la           a0, region_0+36 #start load_store_instr_stream_0
                  sb           ra, -1(a0)
                  lb           t0, 15(a0)
                  lw           s0, -1252(ra)
                  lbu          s2, 59(ra)
                  lw           t1, 0(a0)
                  lbu          a1, 70(ra)
                  lb           s5, -5(a0)
                  sb           t2, -3(a0)
                  lh           s1, 706(ra)
                  lw           a7, 296(ra)
                  lb           s2, -155(ra) #end load_store_instr_stream_1
                  lb           gp, 8(a0) #end load_store_instr_stream_0
sub_5_30:         jal          t1, 8f
0:                jal          ra, 10f
1:                jal          ra, 5f
2:                jal          ra, 6f
3:                jal          sp, 12f
4:                jal          ra, 9f
5:                jal          ra, 4b
6:                jal          t1, 3b
7:                jal          tp, 11f
8:                jal          ra, 0b
9:                jal          s6, 7b
10:               jal          t1, 1b
11:               jal          ra, 2b
12:               jal          s6, 13f
13:               csrrs        s5, 0x340, s1
                  la           a4, region_1+1602 #start load_store_instr_stream_1
                  la           s2, region_1+288 #start load_store_instr_stream_3
                  la           s1, region_1+1675 #start load_store_instr_stream_4
                  la           s11, region_1+474 #start load_store_instr_stream_2
                  sb           t4, 526(s2)
                  lh           s8, -13(s1)
                  la           ra, region_1+1080 #start load_store_instr_stream_0
                  sb           gp, -29(s2)
                  sb           a6, -7(s1)
                  lb           sp, -149(a4)
                  sb           t5, 18(s11)
                  lbu          a2, -232(a4)
                  sb           s3, -5(s1)
                  sh           s10, 1104(s2)
                  lhu          a3, -34(ra)
                  lbu          a7, 425(s2)
                  sb           s7, -44(s11)
                  lbu          gp, 216(a4)
                  sh           t0, 910(s2)
                  lb           t0, 16(s1)
                  lw           a3, 472(s2)
                  lb           s6, 6(s1)
                  sb           a6, 31(s11)
                  lb           s8, 46(ra)
                  lb           t1, -61(a4)
                  sb           s6, -44(ra)
                  sb           s6, 15(s1)
                  lbu          tp, 1185(s2)
                  sb           s10, 47(ra)
                  lb           s0, -46(s11)
                  lh           t4, 230(a4) #end load_store_instr_stream_1
                  sb           a7, -1(s1)
                  lh           a2, -15(s1)
                  lb           s9, 0(s1) #end load_store_instr_stream_4
                  lb           t0, -71(ra)
                  lb           sp, 132(ra)
                  lb           s6, 203(ra)
                  sb           s3, 679(s2) #end load_store_instr_stream_3
                  lhu          a0, -8(s11)
                  sb           s0, 1(s11) #end load_store_instr_stream_2
                  lw           t4, -148(ra) #end load_store_instr_stream_0
sub_5_32:         jal          t1, 4f
0:                jal          ra, 25f
1:                jal          ra, 11f
2:                jal          sp, 12f
3:                jal          ra, 17f
4:                jal          sp, 7f
5:                jal          gp, 1b
6:                jal          ra, 24f
7:                jal          ra, 14f
8:                jal          ra, 3b
9:                jal          a3, 27f
10:               jal          sp, 9b
11:               jal          s2, 6b
12:               jal          ra, 5b
13:               jal          a2, 28f
14:               jal          ra, 16f
15:               jal          s9, 19f
16:               jal          t1, 21f
17:               jal          ra, 13b
18:               jal          ra, 15b
19:               jal          ra, 22f
20:               jal          ra, 2b
21:               jal          t1, 20b
22:               jal          gp, 10b
23:               jal          sp, 0b
24:               jal          ra, 18b
25:               jal          ra, 26f
26:               jal          ra, 8b
27:               jal          s4, 23b
28:               andi         s11, s7, -329
                  la           sp, region_0+866 #start riscv_hazard_instr_stream_0
                  srlw         s5, s1, s5
                  lh           t3, 4(sp)
                  csrrsi       t3, 0x340, 0
                  lh           s1, 12(sp)
                  sh           s5, -2(sp)
                  lui          s5, 1025901
                  lbu          s1, -11(sp)
                  divu         s1, s5, a1
                  divu         s1, t3, a1
                  divu         t3, s1, a1
                  lui          a2, 282920
                  andi         a1, a1, -200
                  sraiw        a2, a1, 24
                  lb           s1, -9(sp)
                  lb           t3, -13(sp)
                  slti         a1, a2, -1300
                  lw           a2, 6(sp)
                  csrrs        a0, 0x340, a2
                  and          s1, t3, a2
                  subw         a0, t3, a0
                  srlw         a0, s5, s5
                  lbu          s5, 5(sp)
                  remuw        a2, s5, t3
                  and          a2, s5, t3
                  slliw        a0, a0, 28
                  srliw        s1, t3, 23
                  sw           s5, 2(sp)
                  sraw         a2, s5, a0
                  rem          a0, s5, s1
                  sra          a0, s5, s5
                  sb           a0, 5(sp)
                  lb           a2, 11(sp)
                  mulh         a1, s5, a0
                  divw         a2, a1, s1
                  xori         s5, s5, -1099
                  lbu          t3, 5(sp)
                  rem          t3, a2, t3
                  sb           s1, -11(sp)
                  lb           a0, 8(sp)
                  srliw        s5, a2, 9
                  lb           s5, -6(sp)
                  lw           a2, 14(sp)
                  remu         a0, s1, s5
                  sb           s1, -9(sp)
                  sb           s1, -13(sp) #end riscv_hazard_instr_stream_0
                  la           t0, region_1+1868 #start riscv_load_store_rand_instr_stream_8
                  sh           a2, 78(t0)
                  rem          ra, s8, t4
                  and          a3, a2, s7
                  csrrc        a2, 0x340, a4
                  add          s11, gp, a5
                  or           s4, s2, a5
                  csrrs        gp, 0x340, zero
                  lbu          a2, -237(t0)
                  sb           t3, 49(t0)
                  addiw        s10, s9, 67
                  sb           s2, -195(t0)
                  sllw         t3, a2, s9
                  mulh         t4, t2, a0
                  lhu          s8, -232(t0)
                  sh           s4, -124(t0)
                  divuw        s2, s9, t2
                  slli         a3, a4, 42
                  sltiu        s5, s2, 15
                  lbu          ra, 55(t0)
                  addiw        s11, sp, 567
                  subw         s3, s5, a2
                  slliw        t6, sp, 0
                  addiw        sp, t5, 1828
                  lwu          s1, -156(t0)
                  sllw         t4, sp, s4
                  and          s11, a5, s2
                  sb           t4, -107(t0)
                  sb           a4, -73(t0)
                  lb           t1, -89(t0)
                  lbu          sp, 79(t0)
                  nop
                  divu         a7, s7, a2
                  divuw        gp, s10, s0
                  fence
                  csrrci       s3, 0x340, 0
                  sraw         s5, t3, gp
                  lh           tp, 20(t0)
                  lhu          t1, -46(t0)
                  srai         a7, t6, 3
                  sll          a7, a3, s6
                  lb           s10, -239(t0) #end riscv_load_store_rand_instr_stream_8
                  la           s2, region_1+691 #start load_store_instr_stream_1
                  la           tp, region_0+54 #start load_store_instr_stream_0
                  lbu          t6, -88(s2)
                  lbu          a0, 106(s2)
                  ld           zero, 165(s2)
                  sb           t4, 119(tp)
                  sh           t0, 161(s2)
                  sb           s4, 192(tp)
                  lbu          s7, 223(s2)
                  sb           s7, 35(tp)
                  sb           t4, 21(tp)
                  lb           a3, 244(s2)
                  sb           a4, -42(s2) #end load_store_instr_stream_1
                  lh           a0, -50(tp) #end load_store_instr_stream_0
sub_5_19:         jal          t1, 0f
0:                jal          tp, 12f
1:                jal          ra, 5f
2:                jal          ra, 11f
3:                jal          a0, 10f
4:                jal          ra, 9f
5:                jal          ra, 6f
6:                jal          ra, 2b
7:                jal          t1, 15f
8:                jal          t0, 1b
9:                jal          ra, 13f
10:               jal          a4, 16f
11:               jal          t1, 4b
12:               jal          ra, 7b
13:               jal          s10, 3b
14:               jal          gp, 8b
15:               jal          s9, 14b
16:               subw         a0, sp, tp
                  la           sp, region_0+940 #start riscv_load_store_rand_instr_stream_11
                  sh           sp, 610(sp)
                  remu         a0, ra, a6
                  divuw        a0, s8, s11
                  lhu          t4, 462(sp)
                  sb           s9, -207(sp)
                  csrrc        s3, 0x340, zero
                  lw           ra, 1040(sp)
                  mulw         t2, s6, s10
                  sraiw        s0, s10, 0
                  sub          s8, s6, s10
                  sra          s4, ra, a1
                  lh           gp, -702(sp)
                  mulhu        s0, a7, s3
                  add          s9, gp, s7
                  sb           s10, -334(sp)
                  sw           a7, 32(sp)
                  sd           a7, 28(sp)
                  remw         s8, s5, s1
                  lbu          s8, -730(sp)
                  lbu          tp, 255(sp)
                  lb           s9, 777(sp)
                  sb           t4, 847(sp)
                  lbu          a3, 841(sp)
                  xori         s9, t4, 106
                  lbu          a0, -373(sp)
                  lbu          ra, -780(sp)
                  lbu          s10, 951(sp)
                  sb           t2, 543(sp)
                  sb           t1, 999(sp)
                  sll          t0, a7, t6
                  sraiw        t3, tp, 22
                  lui          s3, 363500
                  lb           s1, 664(sp)
                  lhu          s2, -288(sp)
                  lh           s5, -526(sp)
                  sub          s2, tp, a2
                  lbu          t2, 837(sp)
                  sh           s4, -380(sp)
                  andi         t3, a0, 1713
                  lbu          s4, 127(sp)
                  mulh         s6, s7, tp
                  lb           s3, -739(sp)
                  andi         a7, a4, 1689
                  srli         t4, a4, 54
                  lb           s5, 695(sp)
                  lb           a2, -439(sp)
                  sltiu        s2, t6, -519
                  srai         a4, a1, 9
                  srai         a2, tp, 48
                  lbu          t0, 46(sp) #end riscv_load_store_rand_instr_stream_11
                  la           ra, region_0+831 #start load_store_instr_stream_2
                  la           s5, region_0+1971 #start load_store_instr_stream_3
                  la           t1, region_0+1716 #start load_store_instr_stream_0
                  lb           s10, -72(ra)
                  la           t4, region_0+637 #start load_store_instr_stream_1
                  sb           tp, -9(t1)
                  sb           s7, 28(ra)
                  lb           s6, -132(ra)
                  lhu          s3, -8(t1)
                  sb           s10, -62(s5)
                  lw           s4, -99(ra)
                  lb           s8, 48(t4)
                  la           s2, region_0+1924 #start load_store_instr_stream_4
                  lbu          s0, -56(t4)
                  lbu          s1, -58(s5)
                  lb           a4, -9(t1)
                  lbu          t2, 18(s5)
                  lhu          a4, -17(s5)
                  sb           a7, 49(s2)
                  lb           t0, -4(s5)
                  lb           t0, -142(ra)
                  sb           tp, -48(t4)
                  sb           s6, -12(t4)
                  sb           s5, -9(t1)
                  lb           s1, 29(s2)
                  lbu          s11, 56(t4)
                  sb           tp, -61(s2)
                  sb           s6, -50(s5)
                  lhu          zero, -131(ra)
                  sb           t3, -12(t4)
                  sh           a3, 12(s2)
                  sb           t3, -9(t1)
                  lb           s4, -14(s5)
                  lbu          a3, 12(t4)
                  lb           s7, -57(s5)
                  lh           t3, -55(t4)
                  lb           s7, 11(s5) #end load_store_instr_stream_3
                  sb           t1, -191(ra)
                  lbu          a1, 26(s2) #end load_store_instr_stream_4
                  lbu          zero, 188(ra)
                  sb           t2, 14(ra) #end load_store_instr_stream_2
                  lb           tp, 39(t4) #end load_store_instr_stream_1
                  lb           s8, 2(t1) #end load_store_instr_stream_0
                  addi         a3, zero, 8 #init loop 0 counter
                  csrrwi       s6, 0x340, 14
                  addi         a2, zero, 8 #init loop 0 limit
                  divu         t2, s0, tp
                  addw         gp, t5, t2
sub_5_77_0_t:     divuw        s7, ra, s5
                  slliw        s4, a2, 1
                  srai         s2, t5, 11
                  addi         a3, a3, -7 #update loop 0 counter
                  fence
                  srl          a1, s5, zero
                  bgeu         a3, a2, sub_5_77_0_t #branch for loop 0
                  sraiw        s6, a2, 28
                  la           s5, region_1+922 #start riscv_load_store_rand_instr_stream_7
                  sb           s10, 3(s5)
                  sh           t1, -2(s5)
                  lb           s11, -15(s5)
                  lhu          a1, 2(s5)
                  csrrsi       s11, 0x340, 2
                  mulhsu       gp, sp, a6
                  sh           s11, 14(s5)
                  lb           a1, 11(s5)
                  sraiw        s4, s4, 10
                  mulh         a7, s0, a6
                  slt          a1, zero, s0
                  lui          t4, 155071
                  sra          t1, a2, s7
                  sraw         a1, s0, a6
                  mul          t0, s0, gp
                  srlw         s1, sp, s3
                  lb           t3, 5(s5)
                  rem          t4, gp, a4
                  mul          s11, t4, t0
                  srli         s1, a7, 46
                  lb           gp, -15(s5)
                  srliw        s6, zero, 7
                  addw         s2, a6, s8
                  csrrci       s4, 0x340, 11
                  xor          s10, t3, a2
                  lhu          s9, -14(s5)
                  lbu          t6, 3(s5)
                  remu         s7, a0, a5
                  sllw         a1, tp, t4
                  sraiw        s4, s9, 24
                  lh           a0, -10(s5)
                  lbu          a7, 13(s5)
                  sraiw        a0, t0, 11
                  csrrci       s1, 0x340, 7
                  csrrs        s7, 0x340, s11
                  sllw         a3, t0, s4
                  sw           t3, -6(s5) #end riscv_load_store_rand_instr_stream_7
                  la           sp, region_0+1185 #start riscv_hazard_instr_stream_1
                  lb           t6, 263(sp)
                  mulhu        s0, t6, s0
                  addw         a2, a2, a2
                  csrrsi       t6, 0x340, 27
                  lbu          s0, -672(sp)
                  lb           s5, 530(sp)
                  srliw        s5, t2, 29
                  srliw        s5, t2, 15
                  sb           s0, 34(sp)
                  and          t2, s0, a2
                  addiw        s5, t2, -1298
                  fence.i
                  ori          t6, t2, 1437
                  auipc        s11, 732534
                  lb           s0, -1072(sp)
                  nop
                  slliw        a2, t6, 1
                  sb           s0, -1023(sp)
                  auipc        a2, 891759
                  .4byte 0x00100073 # ebreak
                  lbu          t6, -706(sp)
                  remuw        s11, s0, t2
                  nop
                  csrrci       t6, 0x340, 31
                  mulw         a2, s0, s5
                  sll          s5, t6, s0
                  csrrwi       s0, 0x340, 21
                  mul          s11, a2, a2
                  sra          s0, t6, a2
                  sraw         a2, t2, t6
                  add          a2, s0, s0
                  sraw         s11, t6, s0
                  srlw         s11, s11, t6
                  ori          s0, a2, 2000
                  xori         s11, t2, 170
                  lbu          s11, 561(sp)
                  lb           t6, -296(sp)
                  lbu          s5, -1030(sp)
                  lw           s11, 51(sp) #end riscv_hazard_instr_stream_1
                  la           t1, region_0+1533 #start riscv_load_store_rand_instr_stream_3
                  sub          zero, sp, a2
                  sw           t2, -5(t1)
                  fence.i
                  fence
                  auipc        s7, 378328
                  lh           s11, 9(t1)
                  lbu          a2, 8(t1)
                  addiw        zero, s8, -1713
                  lbu          tp, 5(t1)
                  andi         sp, t6, -47
                  lb           s3, 13(t1)
                  lbu          s3, -16(t1)
                  sll          sp, tp, s0
                  sltu         s1, s9, s10
                  fence
                  lb           s2, 4(t1)
                  sraw         s10, s1, s2
                  divw         s7, s8, s2
                  lh           s7, -5(t1)
                  addiw        s6, t1, 904
                  sraw         a0, a4, t5
                  lbu          a7, -15(t1)
                  lui          t4, 161509
                  mulh         t2, a1, s4
                  rem          t4, t6, sp
                  sb           a5, 2(t1) #end riscv_load_store_rand_instr_stream_3
                  la           s6, region_1+1754 #start load_store_instr_stream_1
                  la           s0, region_1+1493 #start load_store_instr_stream_2
                  la           t6, region_1+802 #start load_store_instr_stream_3
                  la           t1, region_1+720 #start load_store_instr_stream_0
                  sb           a5, -1044(s0)
                  sh           sp, -1724(s6)
                  lbu          zero, 182(s0)
                  lbu          sp, -369(s0)
                  lbu          gp, 17(t6)
                  sb           s3, -532(t1)
                  lhu          t2, -642(s6)
                  lbu          a2, -551(s0)
                  lbu          t3, -61(t6)
                  sb           gp, -615(t1)
                  lb           a0, -1357(s0)
                  lb           t3, -1547(s6)
                  lb           zero, -23(t6)
                  lb           a7, 66(s6)
                  lbu          s5, 306(s0)
                  lbu          s5, -496(t1)
                  lb           t2, 176(s0)
                  lbu          s5, 448(s0)
                  ld           gp, 54(t6)
                  lbu          s11, -1162(s0)
                  sd           s0, -178(s6) #end load_store_instr_stream_1
                  lb           a4, 37(t6)
                  sb           s11, -36(t6)
                  sb           t1, 818(t1)
                  lhu          ra, 12(t6) #end load_store_instr_stream_3
                  lbu          s10, -1390(s0) #end load_store_instr_stream_2
                  lbu          a3, 824(t1) #end load_store_instr_stream_0
                  la           sp, region_0+770 #start riscv_hazard_instr_stream_6
                  lh           a0, 38(sp)
                  csrrw        s10, 0x340, t6
                  lbu          s10, 21(sp)
                  slli         a0, gp, 56
                  sll          t6, a0, s10
                  sltiu        t6, tp, -1777
                  lb           s10, -11(sp)
                  lbu          a2, 3(sp)
                  slliw        tp, gp, 12
                  xor          s10, t6, t6
                  divw         s10, gp, gp
                  lbu          s10, -14(sp)
                  sraiw        a2, tp, 1
                  mulhsu       s10, s10, t6
                  lb           tp, 10(sp)
                  ori          s10, gp, 1587
                  divuw        t6, tp, gp
                  divw         tp, gp, tp
                  addiw        s10, a0, -2010
                  div          s10, a2, a2
                  lh           gp, 20(sp)
                  lb           a0, -7(sp)
                  div          t6, s10, t6
                  lwu          a0, -58(sp)
                  lhu          gp, -46(sp)
                  srl          t6, tp, gp
                  mulhu        a2, s10, gp
                  lbu          s10, 63(sp)
                  srlw         t6, s10, t6
                  sb           a2, 45(sp)
                  sub          t6, gp, gp
                  lb           gp, 21(sp)
                  subw         a2, s10, a0
                  lbu          a2, 60(sp)
                  sub          a0, gp, tp
                  lbu          a2, 19(sp)
                  add          a0, t6, a0
                  addi         a2, gp, -1537
                  sraw         a2, s10, s10
                  srlw         gp, a0, s10
                  sub          gp, s10, t6
                  sb           gp, 51(sp)
                  sb           gp, -11(sp)
                  lui          tp, 719961
                  sb           a2, 19(sp)
                  sb           gp, 21(sp)
                  sltu         s10, a2, a0
                  lw           gp, 34(sp) #end riscv_hazard_instr_stream_6
                  la           sp, region_1+421 #start load_store_instr_stream_2
                  la           s4, region_1+366 #start load_store_instr_stream_0
                  la           t4, region_1+1673 #start load_store_instr_stream_1
                  lbu          t2, -182(sp)
                  sh           a6, -123(t4)
                  lbu          t6, 1093(s4)
                  lbu          t0, -184(t4)
                  lh           tp, -81(sp)
                  sb           t4, 688(s4)
                  lbu          s2, -92(sp)
                  lbu          s10, -18(t4)
                  lb           t1, 426(s4)
                  sw           s5, 662(s4)
                  sb           t5, 236(t4)
                  sb           a2, -236(t4)
                  sb           t6, 343(s4)
                  lb           zero, 66(t4)
                  sb           tp, -124(sp)
                  sh           a0, -201(sp) #end load_store_instr_stream_2
                  lbu          t3, 138(t4)
                  lw           s10, 123(t4) #end load_store_instr_stream_1
                  lh           tp, 420(s4) #end load_store_instr_stream_0
                  la           gp, region_0+1328 #start load_store_instr_stream_0
                  la           t3, region_1+524 #start load_store_instr_stream_1
                  sb           a3, 185(t3)
                  sb           s7, -29(gp)
                  lhu          s1, 54(gp)
                  lhu          s3, 52(gp)
                  lbu          s10, -56(gp)
                  sb           a4, -49(gp)
                  lbu          t4, 77(t3)
                  lbu          a4, 26(gp)
                  lbu          t0, 3(t3)
                  lhu          t6, 202(t3)
                  sb           a3, 46(gp)
                  lb           s10, -88(t3) #end load_store_instr_stream_1
                  lhu          s10, 32(gp) #end load_store_instr_stream_0
                  la           t6, region_0+794 #start load_store_instr_stream_1
                  la           s7, region_1+1290 #start load_store_instr_stream_0
                  lb           ra, 59(s7)
                  lb           s0, -19(t6)
                  sb           s5, -16(s7)
                  sb           sp, -41(t6)
                  lw           t3, 6(s7)
                  lwu          s8, 30(t6)
                  lb           s3, 59(s7)
                  sh           a2, -58(t6)
                  lbu          a2, 37(t6)
                  lbu          s10, 38(t6) #end load_store_instr_stream_1
                  lhu          sp, -30(s7) #end load_store_instr_stream_0
                  la           s4, region_0+1197 #start load_store_instr_stream_1
                  lb           tp, -8(s4)
                  la           a2, region_0+1812 #start load_store_instr_stream_0
                  la           a3, region_0+212 #start load_store_instr_stream_2
                  lbu          s2, -1357(a2)
                  lbu          s6, -8(s4)
                  sb           s1, 251(a3)
                  lbu          s0, 10(s4)
                  sb           s5, -72(a2)
                  lhu          t6, -15(s4)
                  lbu          s8, -1119(a2)
                  lh           s3, -202(a3)
                  sb           a5, 93(a3)
                  lbu          t2, -1119(a2)
                  lb           s0, -4(s4)
                  lb           s3, 52(a2)
                  lbu          s10, 10(s4)
                  sb           s1, 128(a3)
                  sb           s4, -1132(a2)
                  sb           s1, -440(a2)
                  lb           a4, -35(a3)
                  lh           a0, -11(s4)
                  sb           s6, 143(a2)
                  lbu          a1, -57(a3) #end load_store_instr_stream_2
                  lbu          s7, 2(s4)
                  sb           s8, 1(s4)
                  sb           s3, 4(s4) #end load_store_instr_stream_1
                  lb           ra, 25(a2)
                  lb           t1, -1238(a2) #end load_store_instr_stream_0
sub_5_27:         jal          t1, 6f
0:                jal          gp, 15f
1:                jal          ra, 13f
2:                jal          t4, 4f
3:                jal          t1, 19f
4:                jal          ra, 10f
5:                jal          ra, 12f
6:                jal          ra, 1b
7:                jal          s9, 17f
8:                jal          t1, 16f
9:                jal          t1, 3b
10:               jal          ra, 18f
11:               jal          ra, 5b
12:               jal          sp, 2b
13:               jal          t0, 14f
14:               jal          t1, 8b
15:               jal          a4, 7b
16:               jal          gp, 11b
17:               jal          ra, 9b
18:               jal          t6, 0b
19:               sub          s3, s8, t6
                  la           s11, region_1+1865 #start load_store_instr_stream_2
                  la           gp, region_1+1392 #start load_store_instr_stream_1
                  lbu          s8, 126(s11)
                  la           a0, region_1+1042 #start load_store_instr_stream_0
                  sw           s5, -36(gp)
                  sb           sp, 57(a0)
                  sw           s7, -198(a0)
                  sw           s5, -30(a0)
                  lh           t3, -68(a0)
                  lbu          sp, -31(gp)
                  lwu          s9, 142(a0)
                  lh           t0, 50(gp)
                  sb           a3, -70(s11)
                  lb           s1, -174(s11)
                  lbu          s5, 38(gp)
                  sb           s5, -47(a0)
                  lb           s6, 63(gp)
                  lb           a4, -13(gp)
                  lbu          ra, 85(s11)
                  sb           zero, -64(s11) #end load_store_instr_stream_2
                  lb           t3, 208(a0)
                  sb           s3, 41(gp) #end load_store_instr_stream_1
                  lb           tp, 199(a0) #end load_store_instr_stream_0
                  addi         t1, zero, -2 #init loop 1 counter
                  srai         t2, s7, 20
                  srlw         s2, a6, t1
                  csrrs        zero, 0x340, s2
                  addi         t3, zero, 6 #init loop 1 limit
                  srli         s1, s2, 25
                  ori          t4, a4, 136
sub_5_74_1_t:     auipc        t2, 397126
                  addi         t1, t1, 2 #update loop 1 counter
                  mulw         a1, s2, t5
                  sraiw        s7, t0, 27
                  add          s8, a7, t6
                  fence.i
                  addi         s11, zero, 5 #init loop 0 counter
                  sllw         a0, t0, t3
                  fence
                  addi         s6, zero, 17 #init loop 0 limit
sub_5_74_0_t:     mul          zero, a4, s11
                  csrrwi       zero, 0x340, 26
                  and          s3, sp, a0
                  addi         s11, s11, 1 #update loop 0 counter
                  slt          s9, s6, t2
                  blt          s11, s6, sub_5_74_0_t #branch for loop 0
                  rem          s1, s4, gp
                  blt          t1, t3, sub_5_74_1_t #branch for loop 1
                  sraiw        s7, a4, 5
                  la           s10, region_1+639 #start load_store_instr_stream_1
                  lwu          t4, 9(s10)
                  la           s3, region_0+815 #start load_store_instr_stream_0
                  sb           a1, -22(s10)
                  lb           t0, 11(s10)
                  lh           a7, 49(s10)
                  sb           a7, -10(s3)
                  lhu          s1, -9(s10)
                  lbu          a3, -8(s3)
                  lbu          t6, 43(s10)
                  sb           t0, 10(s3)
                  lbu          s11, -40(s10)
                  lbu          s2, 2(s3)
                  sb           ra, -16(s10)
                  lb           s9, -10(s3)
                  sw           s9, 29(s10)
                  sb           ra, 24(s10) #end load_store_instr_stream_1
                  lh           a4, 13(s3) #end load_store_instr_stream_0
                  la           a7, region_0+556 #start riscv_load_store_rand_instr_stream_16
                  sh           a4, -30(a7)
                  sltu         t2, s7, s5
                  lhu          t4, 54(a7)
                  sw           s11, 48(a7)
                  lbu          tp, 45(a7)
                  mulw         sp, t6, t1
                  lb           a4, 53(a7)
                  sb           zero, 1(a7)
                  sb           ra, 14(a7)
                  fence
                  sb           a6, -37(a7)
                  subw         a3, s6, t2
                  divu         s4, s5, s5
                  sb           zero, 25(a7)
                  lb           a1, -57(a7)
                  csrrw        a0, 0x340, t6
                  lbu          s2, -53(a7)
                  sh           a5, 34(a7)
                  sllw         zero, tp, s8
                  lb           a0, -47(a7)
                  sb           t2, 34(a7)
                  lh           s9, 6(a7)
                  lbu          ra, -5(a7)
                  csrrc        s9, 0x340, t1
                  sh           s0, 38(a7)
                  lhu          s3, -40(a7)
                  sd           s4, 60(a7)
                  lb           s3, 33(a7)
                  sb           t3, -9(a7)
                  lbu          s1, 27(a7)
                  sw           a0, -16(a7)
                  slli         s10, a4, 13
                  lb           tp, -39(a7)
                  sb           a0, -9(a7)
                  lh           t6, 32(a7)
                  lb           s3, 15(a7)
                  addw         a0, t0, s11
                  sb           ra, -21(a7) #end riscv_load_store_rand_instr_stream_16
                  la           s9, region_1+1191 #start riscv_load_store_rand_instr_stream_17
                  sb           s8, -44(s9)
                  lbu          t1, -64(s9)
                  mul          s8, s1, t2
                  slti         s0, a1, 1562
                  sltiu        t6, s11, -982
                  lb           zero, 33(s9)
                  or           s4, a3, s6
                  srli         t6, a7, 11
                  sltu         a4, a4, a3
                  slli         t2, a6, 48
                  lh           ra, -55(s9)
                  lbu          s1, -40(s9)
                  addiw        s3, s6, -1384
                  lbu          s8, -36(s9)
                  lbu          s4, 50(s9)
                  sh           s5, -37(s9)
                  sub          t6, a5, s5
                  lhu          a1, -47(s9)
                  csrrsi       s10, 0x340, 31
                  remuw        s2, t0, s11
                  lb           t4, -28(s9)
                  sb           tp, -18(s9)
                  lh           s4, -49(s9)
                  csrrc        t0, 0x340, s6
                  lbu          tp, 4(s9)
                  remuw        s2, gp, s3
                  sh           a4, -31(s9)
                  sraw         tp, t6, a2
                  sll          t4, s0, s1
                  lb           s10, 14(s9)
                  xori         zero, s3, -1305
                  csrrwi       s4, 0x340, 6
                  lh           s10, 27(s9)
                  sw           a3, -3(s9)
                  csrrci       s6, 0x340, 23
                  lb           s1, -57(s9)
                  mulh         s10, a6, gp
                  lh           s2, -35(s9)
                  srlw         s8, a3, ra
                  lbu          s5, -12(s9)
                  slti         a3, a0, 1212
                  sw           a6, 41(s9)
                  lui          a3, 456877
                  srl          t6, t2, a5
                  sb           t5, 42(s9)
                  sb           s5, -63(s9)
                  sltu         t4, s1, zero
                  slt          s2, t3, t4
                  sd           s9, -23(s9)
                  lh           sp, 23(s9)
                  sb           s0, 19(s9)
                  lbu          a2, -41(s9) #end riscv_load_store_rand_instr_stream_17
                  la           t0, region_0+1844 #start riscv_hazard_instr_stream_12
                  divuw        a2, a3, s7
                  sb           s7, -961(t0)
                  ld           s7, -1100(t0)
                  sb           s7, -1195(t0)
                  csrrc        a2, 0x340, s7
                  slti         s8, s8, -516
                  sb           s8, -1663(t0)
                  lhu          s7, -1150(t0)
                  lbu          tp, 45(t0)
                  remuw        s7, a0, s7
                  slli         tp, s8, 19
                  sw           a3, -1056(t0)
                  lh           tp, -118(t0)
                  lb           a3, -718(t0)
                  subw         a3, s8, a3
                  lh           s7, -610(t0)
                  sh           s7, -514(t0)
                  lw           s8, -1220(t0)
                  lbu          tp, -61(t0)
                  lw           tp, -1228(t0)
                  sb           a2, -811(t0)
                  lbu          a0, -1419(t0)
                  lbu          a2, -287(t0)
                  csrrsi       tp, 0x340, 1
                  sd           a3, -180(t0)
                  xor          a3, a3, a3
                  addw         a2, s7, s7
                  sb           a3, -1275(t0)
                  addiw        a3, s7, 1162
                  lh           s8, -668(t0)
                  lw           a3, -1156(t0)
                  sltu         tp, a3, s7
                  lbu          tp, 54(t0)
                  lb           a0, -623(t0)
                  lhu          a0, -1546(t0)
                  sh           tp, -426(t0)
                  sh           a2, -1538(t0) #end riscv_hazard_instr_stream_12
                  la           s6, region_0+457 #start riscv_hazard_instr_stream_8
                  div          s10, a7, a7
                  sll          s2, a2, t0
                  srlw         s2, a2, s10
                  xor          s10, s2, s2
                  sh           a7, 33(s6)
                  sw           t0, -49(s6)
                  csrrci       t0, 0x340, 0
                  sltu         a7, s10, s10
                  lh           s10, -27(s6)
                  sllw         s2, t0, t0
                  slliw        t0, a7, 5
                  sb           s10, -38(s6)
                  remuw        s2, s10, t0
                  csrrw        t0, 0x340, a7
                  slt          t0, a2, a7
                  slt          s2, s2, s10
                  addiw        a7, a0, 1590
                  lb           a2, 2(s6)
                  sll          s2, a2, a0
                  lb           t0, 46(s6)
                  lbu          a7, -41(s6)
                  ori          a0, t0, -1873
                  and          a2, s10, a7
                  divuw        s2, s10, a7
                  lw           s2, 19(s6)
                  slt          s2, t0, s2
                  sub          t0, s10, s2
                  mul          s2, a0, a2
                  mul          a0, a2, a0
                  mul          a2, a2, t0
                  lh           s10, 43(s6)
                  sh           s2, 27(s6)
                  sh           a7, 53(s6) #end riscv_hazard_instr_stream_8
sub_5_35:         jal          t1, 1f
0:                jal          ra, 12f
1:                jal          t1, 10f
2:                jal          t1, 8f
3:                jal          t1, 13f
4:                jal          a1, 15f
5:                jal          ra, 9f
6:                jal          t0, 16f
7:                jal          t0, 0b
8:                jal          ra, 6b
9:                jal          ra, 14f
10:               jal          ra, 4b
11:               jal          ra, 5b
12:               jal          t1, 2b
13:               jal          t1, 11b
14:               jal          ra, 7b
15:               jal          t1, 3b
16:               divu         ra, s5, s8
                  la           sp, region_0+855 #start riscv_load_store_hazard_instr_stream_13
                  lbu          zero, -240(sp)
                  mul          s8, zero, s3
                  lb           a4, -240(sp)
                  sh           t2, 163(sp)
                  srl          t0, t4, a0
                  lbu          t2, 163(sp)
                  lb           s7, 184(sp)
                  sb           s2, 184(sp)
                  sb           t3, 190(sp)
                  addiw        tp, s0, 443
                  sb           a4, 190(sp)
                  lbu          s2, -142(sp)
                  sb           t1, -87(sp)
                  ld           s9, -87(sp)
                  divuw        s4, ra, s1
                  lbu          s7, -100(sp) #end riscv_load_store_hazard_instr_stream_13
                  la           s10, region_1+1426 #start load_store_instr_stream_1
                  la           a3, region_0+388 #start load_store_instr_stream_0
                  lbu          ra, 9(a3)
                  lbu          s8, -5(s10)
                  lwu          s1, 6(s10)
                  lbu          a4, 8(a3)
                  sh           a4, -4(s10)
                  lb           s0, -11(a3)
                  ld           s3, -2(s10)
                  lb           s0, 11(s10)
                  lb           s5, 4(a3)
                  sb           s4, 5(s10) #end load_store_instr_stream_1
                  sb           t3, -4(a3) #end load_store_instr_stream_0
                  la           tp, region_1+970 #start riscv_load_store_hazard_instr_stream_8
                  sb           t6, -862(tp)
                  sb           t5, -110(tp)
                  slliw        t0, zero, 25
                  lbu          s1, -110(tp)
                  lbu          a1, -110(tp)
                  sb           t5, -110(tp)
                  sw           a2, -110(tp)
                  lhu          a3, -110(tp)
                  sh           s1, -110(tp)
                  lbu          s8, -110(tp)
                  sh           zero, -110(tp)
                  lbu          s3, 653(tp)
                  srlw         s11, t0, t2
                  andi         a7, s4, -1391
                  sb           a1, 653(tp)
                  addiw        ra, t3, 1865
                  lbu          s8, 653(tp)
                  mul          a7, ra, ra
                  sb           t2, 653(tp) #end riscv_load_store_hazard_instr_stream_8
                  la           s5, region_0+1522 #start riscv_hazard_instr_stream_14
                  lbu          a3, 58(s5)
                  .4byte 0x00100073 # ebreak
                  csrrc        zero, 0x340, t1
                  lw           zero, -18(s5)
                  sraw         s4, zero, t4
                  lb           t4, -38(s5)
                  remuw        t4, s4, zero
                  lbu          a3, -6(s5)
                  srl          s0, s0, zero
                  sltu         s4, s0, t4
                  remu         zero, t4, zero
                  sb           a3, 23(s5)
                  mul          s4, t1, a3
                  csrrwi       t1, 0x340, 1
                  divw         s4, zero, s0
                  csrrsi       t4, 0x340, 6
                  sb           t4, -52(s5)
                  srliw        s4, a3, 10
                  lb           t1, -55(s5)
                  lhu          t4, 32(s5)
                  lb           s0, 0(s5)
                  slli         t4, s4, 45
                  csrrci       s4, 0x340, 0
                  mulhsu       zero, s4, s0
                  slliw        a3, t1, 3
                  csrrc        a3, 0x340, s4
                  or           s0, t4, s4
                  lbu          a3, -48(s5)
                  srli         t1, t1, 20
                  divw         t1, s0, a3
                  sllw         t4, t1, zero
                  sub          a3, s0, s0
                  sh           zero, -34(s5)
                  sraiw        s4, t4, 25
                  lb           t1, 15(s5)
                  fence.i
                  add          t4, s4, zero
                  srai         t4, zero, 27
                  lb           t4, -45(s5)
                  mulh         s4, a3, t4
                  lh           a3, 0(s5)
                  srlw         zero, zero, s4
                  lbu          s0, -39(s5)
                  sltu         s4, a3, t4
                  lh           s4, -24(s5)
                  lbu          a3, 26(s5)
                  sb           s0, 29(s5)
                  lbu          t1, 49(s5)
                  sb           s0, -49(s5)
                  lbu          s4, -1(s5)
                  sw           t4, 34(s5)
                  lb           a3, -63(s5) #end riscv_hazard_instr_stream_14
                  la           s9, region_1+1796 #start load_store_instr_stream_1
                  la           s7, region_1+1846 #start load_store_instr_stream_3
                  la           s1, region_1+1850 #start load_store_instr_stream_4
                  lhu          a4, 2(s7)
                  la           t4, region_1+508 #start load_store_instr_stream_2
                  la           t1, region_1+1570 #start load_store_instr_stream_0
                  sb           s1, 9(t4)
                  lhu          a0, 6(s7)
                  sb           t5, -45(s9)
                  lhu          zero, -10(t1)
                  lb           ra, -15(s1)
                  lb           t6, 1(t4)
                  lw           gp, 2(s1)
                  lb           s8, 10(s7)
                  sb           a2, -13(s1)
                  lb           t2, 11(s9)
                  lbu          t3, 2(t4)
                  lb           sp, 7(s7)
                  lbu          s4, -4(s1)
                  lb           s4, 11(t1)
                  lb           t0, -212(s9)
                  sd           s10, -6(s7)
                  lb           s4, 119(s9)
                  sb           s11, -41(s9)
                  ld           gp, 22(t1)
                  lb           s8, -11(s1)
                  lh           gp, -20(t1)
                  lbu          zero, -26(t1)
                  lwu          s0, -4(t4)
                  sb           a4, 12(t1)
                  lbu          t3, -5(t4)
                  sb           gp, -3(s1)
                  sh           a3, 16(t1)
                  lbu          s2, 73(s9)
                  lb           a3, 3(t4)
                  sb           s6, -15(s1)
                  lb           gp, -25(t1)
                  lh           s4, -16(t4) #end load_store_instr_stream_2
                  sb           a2, -11(s1)
                  lbu          s11, -7(s9)
                  lbu          s4, 8(s9)
                  sb           s9, -3(s1) #end load_store_instr_stream_4
                  sh           s4, 10(s7) #end load_store_instr_stream_3
                  lbu          s6, 17(s9) #end load_store_instr_stream_1
                  lbu          s6, 27(t1) #end load_store_instr_stream_0
                  la           sp, region_1+506 #start riscv_load_store_hazard_instr_stream_17
                  sh           t0, 84(sp)
                  sh           ra, 84(sp)
                  lbu          s9, 84(sp)
                  sb           s8, 97(sp)
                  lb           a1, 97(sp)
                  sw           t2, 190(sp)
                  slli         t1, gp, 12
                  sb           t5, 190(sp)
                  sd           s9, 190(sp)
                  srlw         s0, zero, s4
                  auipc        s10, 174342
                  sb           gp, 190(sp)
                  sb           t2, 190(sp)
                  sb           s1, -139(sp) #end riscv_load_store_hazard_instr_stream_17
                  addi         gp, zero, 10 #init loop 0 counter
                  divu         a4, zero, s0
                  mul          t0, s5, a6
                  addi         s1, zero, 13 #init loop 0 limit
                  csrrc        a3, 0x340, s5
                  srai         ra, s4, 9
                  csrrs        a3, 0x340, a1
                  subw         a3, a5, t2
                  slti         t6, tp, -560
                  mulh         s9, ra, s8
                  add          t6, t6, t6
                  sltu         tp, s8, s0
                  srai         s0, s0, 54
                  or           ra, s6, s0
sub_5_78_0_t:     div          a2, t4, a7
                  andi         a7, s0, -2037
                  add          ra, s2, s2
                  slli         s5, t3, 50
                  addi         gp, gp, 5 #update loop 0 counter
                  addw         s3, a3, zero
                  srl          a4, t6, s7
                  ori          s11, zero, -1358
                  addi         a4, a1, -1923
                  sll          t4, s5, s5
                  srai         s10, s3, 44
                  mul          s2, s2, gp
                  bltu         gp, s1, sub_5_78_0_t #branch for loop 0
                  addi         tp, t0, 578
                  la           s6, region_1+1297 #start riscv_load_store_hazard_instr_stream_10
                  sb           zero, 36(s6)
                  sb           a0, 36(s6)
                  lh           s11, -195(s6)
                  sh           s8, -195(s6)
                  sh           a6, -195(s6)
                  lbu          gp, 78(s6)
                  fence
                  lb           t2, 142(s6)
                  csrrwi       a1, 0x340, 11
                  lb           t6, 48(s6)
                  lbu          s9, 48(s6)
                  lb           gp, 48(s6)
                  sll          t4, s6, gp
                  lbu          t3, 192(s6)
                  lb           a0, 192(s6)
                  fence
                  sb           a4, 192(s6)
                  lb           t1, 192(s6)
                  slt          a3, gp, a2
                  sub          a1, a4, a7
                  lbu          a2, -201(s6)
                  lh           s7, -201(s6)
                  lb           a4, 254(s6) #end riscv_load_store_hazard_instr_stream_10
                  la           a7, region_1+1869 #start riscv_load_store_hazard_instr_stream_2
                  lui          t0, 861715
                  lb           s6, -53(a7)
                  andi         s5, s1, -742
                  sb           t1, -53(a7)
                  sw           t3, -53(a7)
                  sraiw        s4, t4, 10
                  sb           s8, -60(a7)
                  sb           t3, -60(a7)
                  csrrwi       tp, 0x340, 28
                  lbu          s5, -60(a7)
                  remw         gp, s4, s8
                  lbu          ra, -24(a7)
                  lbu          s11, 33(a7)
                  lhu          s8, 33(a7)
                  sb           s6, 18(a7)
                  lbu          a3, -46(a7)
                  lbu          s6, -1(a7)
                  lw           s1, -1(a7)
                  sw           a0, -1(a7)
                  sw           t1, -1(a7)
                  auipc        s1, 950874
                  lb           s11, -1(a7) #end riscv_load_store_hazard_instr_stream_2
                  la           s4, region_0+1641 #start load_store_instr_stream_1
                  lhu          t6, -1393(s4)
                  la           a0, region_1+1617 #start load_store_instr_stream_0
                  sw           s1, -693(s4)
                  lbu          gp, -824(a0)
                  lbu          a3, -944(a0)
                  sh           s0, -1109(a0)
                  lbu          a1, -445(s4)
                  lb           t2, -1024(a0)
                  lbu          s9, -1342(a0)
                  lb           s0, -1030(s4)
                  lb           a7, -682(a0)
                  lbu          zero, -1471(s4)
                  lbu          t6, 2(a0)
                  lb           s2, -250(s4)
                  sh           t3, -1573(s4) #end load_store_instr_stream_1
                  lbu          s10, -1502(a0)
                  lbu          s11, -978(a0) #end load_store_instr_stream_0
                  la           gp, region_1+323 #start riscv_load_store_rand_instr_stream_13
                  lbu          a3, 1515(gp)
                  lhu          t1, -273(gp)
                  sb           a4, 334(gp)
                  lb           s11, 1322(gp)
                  mulh         a7, s4, s2
                  lbu          s10, 904(gp)
                  xor          s2, gp, s6
                  lb           zero, 1248(gp)
                  sb           t5, 1636(gp)
                  subw         tp, t3, t2
                  lbu          t2, 194(gp)
                  lb           a3, 734(gp)
                  sd           tp, -267(gp)
                  lb           t1, -190(gp)
                  sb           a6, 1278(gp)
                  fence
                  .4byte 0x00100073 # ebreak
                  sb           s10, 1268(gp)
                  divu         a0, t5, t4
                  sllw         s0, t4, t4
                  remu         s7, gp, t6
                  .4byte 0x00100073 # ebreak
                  lb           s0, 316(gp)
                  lbu          s3, -214(gp)
                  lh           s7, 17(gp)
                  sub          a1, s4, t1
                  sb           t3, 104(gp) #end riscv_load_store_rand_instr_stream_13
sub_5_23:         jal          t1, 5f
0:                jal          ra, 20f
1:                jal          s11, 9f
2:                jal          a0, 13f
3:                jal          s0, 17f
4:                jal          gp, 0b
5:                jal          t1, 4b
6:                jal          t2, 2b
7:                jal          t2, 8f
8:                jal          s0, 6b
9:                jal          s2, 24f
10:               jal          ra, 29f
11:               jal          ra, 21f
12:               jal          ra, 3b
13:               jal          ra, 19f
14:               jal          t2, 18f
15:               jal          ra, 16f
16:               jal          t3, 12b
17:               jal          ra, 7b
18:               jal          ra, 25f
19:               jal          s6, 14b
20:               jal          ra, 11b
21:               jal          ra, 15b
22:               jal          t3, 1b
23:               jal          ra, 10b
24:               jal          s9, 28f
25:               jal          gp, 26f
26:               jal          t1, 27f
27:               jal          s0, 22b
28:               jal          ra, 23b
29:               .4byte 0x00100073 # ebreak
sub_5_20:         jal          t1, 6f
0:                jal          tp, 17f
1:                jal          t2, 12f
2:                jal          t1, 7f
3:                jal          ra, 2b
4:                jal          ra, 19f
5:                jal          ra, 13f
6:                jal          t1, 14f
7:                jal          t1, 0b
8:                jal          t1, 11f
9:                jal          t1, 4b
10:               jal          s1, 16f
11:               jal          s11, 5b
12:               jal          ra, 9b
13:               jal          ra, 15f
14:               jal          s11, 3b
15:               jal          ra, 1b
16:               jal          s10, 18f
17:               jal          s1, 10b
18:               jal          ra, 8b
19:               jal          ra, 20f
20:               and          s8, t3, t2
                  la           sp, region_1+897 #start riscv_load_store_rand_instr_stream_5
                  add          tp, a0, s0
                  addi         a2, zero, -700
                  lb           a1, -64(sp)
                  slli         s5, s8, 32
                  lbu          s1, -36(sp)
                  divw         t3, s7, t6
                  xor          a0, s5, ra
                  lbu          s7, -62(sp)
                  lh           t6, 11(sp)
                  sllw         a2, gp, t6
                  lbu          t4, -56(sp)
                  sltiu        s9, t2, -1701
                  sb           s3, 30(sp)
                  sb           a6, -31(sp)
                  lbu          a3, 26(sp)
                  subw         s4, t0, t5
                  mulhu        gp, zero, a2
                  lb           a2, -46(sp)
                  andi         s11, s4, -1923
                  lb           gp, -14(sp)
                  sll          s1, a7, t2
                  divw         a1, t3, a7
                  divw         s5, zero, t4
                  sw           t5, 19(sp)
                  mulh         s7, s8, s6
                  divu         s4, a1, s9
                  sltu         zero, zero, s1
                  sb           a0, -42(sp)
                  lb           t6, 11(sp)
                  fence
                  srli         s9, s5, 33
                  csrrsi       tp, 0x340, 0
                  sb           s4, 34(sp)
                  sraw         s0, t1, t2
                  mul          t1, s1, a6
                  lb           t6, 37(sp)
                  nop
                  srliw        gp, a2, 30
                  mul          s0, t1, t4
                  sb           a0, 24(sp)
                  addi         s2, t2, -1337
                  sb           sp, -24(sp)
                  remw         s5, t3, a7
                  and          s3, s1, a3
                  sb           s7, -48(sp) #end riscv_load_store_rand_instr_stream_5
                  la           gp, region_1+680 #start load_store_instr_stream_0
                  lbu          a1, -15(gp)
                  la           t6, region_0+1564 #start load_store_instr_stream_1
                  lw           t0, -12(gp)
                  lbu          s6, -3(t6)
                  sb           s4, 14(t6)
                  lbu          s4, 11(t6)
                  lb           sp, 15(gp)
                  sh           s11, -2(gp)
                  lb           t0, 1(t6)
                  sb           t2, -13(gp)
                  sh           a0, 6(t6)
                  lb           s7, -15(t6)
                  lb           s0, 3(t6)
                  lbu          s7, 3(gp)
                  lbu          a0, 4(t6)
                  lhu          t4, -14(t6)
                  lbu          s0, -5(gp)
                  lb           s10, 0(gp)
                  sb           s11, 14(t6) #end load_store_instr_stream_1
                  lbu          a1, 2(gp) #end load_store_instr_stream_0
                  la           s4, region_1+524 #start load_store_instr_stream_0
                  sb           t3, -40(s4)
                  la           a0, region_0+1981 #start load_store_instr_stream_1
                  lb           s5, -2(s4)
                  lb           s2, -15(s4)
                  sb           a2, -178(a0)
                  sd           s7, 60(s4)
                  sb           a4, -10(s4)
                  sb           s0, -62(s4)
                  lb           a7, -92(a0)
                  lbu          s2, 50(s4)
                  sb           s4, -19(s4)
                  sh           sp, -33(a0)
                  lb           a1, -24(s4)
                  sb           s2, -44(a0)
                  lb           a2, -132(a0) #end load_store_instr_stream_1
                  lbu          s11, -61(s4) #end load_store_instr_stream_0
                  la           sp, region_0+1948 #start riscv_load_store_hazard_instr_stream_0
                  addi         a1, t1, 912
                  csrrs        gp, 0x340, s1
                  lb           s11, 49(sp)
                  lwu          s1, 44(sp)
                  remw         a0, t4, t3
                  sb           a0, 43(sp)
                  lw           s0, -28(sp)
                  lb           s2, -37(sp)
                  addi         s9, t4, 499
                  lbu          s6, -37(sp)
                  divu         t2, s5, tp
                  sh           a7, 14(sp)
                  srli         t2, a5, 39
                  lbu          a7, -28(sp)
                  sh           s8, -16(sp)
                  sb           a4, 4(sp)
                  lb           s8, -29(sp)
                  lbu          ra, 5(sp)
                  lb           t3, -18(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           a7, region_0+810 #start riscv_load_store_hazard_instr_stream_6
                  sb           t3, 8(a7)
                  slti         s3, t5, 1086
                  lbu          s3, 8(a7)
                  sh           a2, 8(a7)
                  sb           s0, 8(a7)
                  csrrci       t4, 0x340, 26
                  lhu          a0, 8(a7)
                  lhu          s4, 8(a7)
                  lbu          zero, 7(a7)
                  lb           gp, 7(a7)
                  sraw         a3, s10, s6
                  sb           s2, 7(a7)
                  rem          s1, s11, s6
                  addw         t2, s0, s6
                  mulw         s10, t6, a7
                  lbu          a1, 7(a7)
                  lb           s3, 7(a7)
                  fence
                  sb           s10, 7(a7) #end riscv_load_store_hazard_instr_stream_6
                  la           a0, region_1+1577 #start riscv_load_store_hazard_instr_stream_5
                  sllw         sp, s2, s7
                  lbu          s2, 64(a0)
                  lb           zero, 64(a0)
                  lbu          a1, 64(a0)
                  lb           t1, 64(a0)
                  lbu          gp, 64(a0)
                  lb           tp, 64(a0)
                  lbu          s5, 64(a0)
                  sltiu        t0, zero, -808
                  and          s11, s11, t4
                  or           s3, a0, a4
                  lbu          t2, 64(a0)
                  lb           t4, 64(a0)
                  sb           s2, 64(a0)
                  lbu          s7, 64(a0)
                  sb           s2, 64(a0)
                  andi         sp, s5, -927
                  addiw        s3, a3, -629
                  sb           s6, 64(a0)
                  lb           a4, 64(a0)
                  lb           t2, 64(a0)
                  lbu          s9, 64(a0)
                  lb           s7, 64(a0)
                  sb           s0, 64(a0)
                  mulhu        s6, a5, sp
                  lb           gp, 64(a0) #end riscv_load_store_hazard_instr_stream_5
                  la           a0, region_0+430 #start load_store_instr_stream_0
                  la           s10, region_1+699 #start load_store_instr_stream_1
                  lb           s6, -10(a0)
                  lbu          sp, -687(s10)
                  sb           sp, 784(s10)
                  sb           a1, 9(a0)
                  lhu          t2, 223(s10)
                  lh           tp, -8(a0)
                  sb           t2, 15(a0)
                  lb           s9, 7(a0)
                  lbu          s7, -353(s10)
                  lh           t6, -8(a0)
                  lbu          tp, -11(a0)
                  lbu          s2, -85(s10) #end load_store_instr_stream_1
                  lbu          zero, 15(a0)
                  sh           zero, 16(a0)
                  lh           a1, 14(a0) #end load_store_instr_stream_0
                  andi         a7, sp, 1340
                  csrrwi       tp, 0x340, 21
                  sltu         s5, a7, a1
                  sltiu        s0, s7, -484
                  bne          s8, s4, 13f
                  mulhu        s7, t6, zero
                  slti         t3, s1, -355
                  slliw        zero, a7, 31
                  div          t6, t1, zero
                  addi         a1, s6, 962
                  addiw        s2, a0, -569
                  csrrs        a7, 0x340, s6
                  rem          a7, s9, s9
13:               add          tp, s2, s6
                  lui          s3, 504068
                  slli         zero, s5, 16
                  divuw        gp, s10, a1
                  slli         ra, a2, 34
                  sltiu        zero, t5, -657
                  bltu         s5, a1, 38f
                  .4byte 0x00100073 # ebreak
                  srliw        s9, s7, 16
                  srli         t4, s5, 38
                  slli         s8, a6, 39
                  srlw         a7, t2, t1
                  auipc        sp, 747043
                  csrrsi       ra, 0x340, 0
                  csrrc        s5, 0x340, tp
                  auipc        t4, 916594
                  divu         s3, zero, s6
                  addi         t4, zero, 4 #init loop 1 counter
                  fence
                  mulhu        s8, ra, t6
                  remu         s11, s11, t3
                  fence
                  slt          s8, sp, s1
                  addi         s1, zero, 18 #init loop 1 limit
                  ori          s6, t0, 1482
sub_5_80_1_t:     mul          s4, s10, s6
                  addi         t4, t4, 5 #update loop 1 counter
                  addi         t6, zero, -5 #init loop 0 counter
                  srlw         s8, t0, a7
                  addi         s3, zero, 7 #init loop 0 limit
                  xori         sp, t1, 261
                  remw         s2, gp, s0
                  csrrw        a0, 0x340, a6
                  lui          s9, 742362
sub_5_80_0_t:     div          t2, t2, a4
                  xori         t2, t0, -7
                  sraw         s9, sp, sp
                  addi         ra, s7, -1812
                  addi         t6, t6, 6 #update loop 0 counter
                  divuw        s9, s6, a2
                  srli         t3, t3, 46
                  bne          t6, s3, sub_5_80_0_t #branch for loop 0
                  addi         s7, a2, 284
                  mulhu        a1, t1, a4
                  divu         a0, ra, t5
                  sltiu        zero, t3, 1869
                  sll          s7, tp, t0
                  slti         t3, t3, 1333
                  bltu         t4, s1, sub_5_80_1_t #branch for loop 1
                  csrrs        a2, 0x340, t5
                  srlw         s1, s7, t0
                  slti         a2, t5, 2004
                  auipc        s1, 475977
                  and          t6, t2, sp
                  sra          s10, s9, a1
                  csrrci       a4, 0x340, 0
                  xori         s8, s6, -1322
                  bne          s3, a7, 39f
38:               srliw        s10, s7, 1
39:               addiw        a2, a6, -125
                  sra          s2, t3, t3
                  mulh         t6, t3, a3
                  csrrc        t4, 0x340, s3
                  slt          t4, a2, t6
                  slli         a7, s6, 21
                  bgeu         gp, s6, 63f
                  mulh         t2, t2, s4
                  csrrs        zero, 0x340, s8
                  or           a1, t1, t0
                  csrrci       s1, 0x340, 2
                  srlw         s3, s4, s6
                  fence.i
                  remw         s6, s8, t4
                  lui          s5, 1027492
                  bgeu         s9, s0, 74f
                  xori         s4, s10, 1675
                  remw         t0, s1, t1
                  divu         t4, s5, t1
                  csrrci       s0, 0x340, 0
                  bge          s1, s10, 79f
                  div          a3, s0, t6
                  fence
                  slli         s5, s9, 32
63:               slliw        t2, s1, 19
                  srai         tp, t0, 9
                  divuw        a3, s2, s2
                  slti         sp, t5, -878
                  mulw         s11, t6, s2
                  and          a3, a0, t0
                  csrrci       a7, 0x340, 1
                  slliw        t3, s4, 6
                  sraw         s8, s1, s9
                  mulhsu       t1, a5, s8
                  add          t3, zero, t5
74:               slliw        s0, s0, 16
                  .4byte 0x00100073 # ebreak
                  sllw         s0, sp, t5
                  auipc        zero, 337661
                  .4byte 0x00100073 # ebreak
79:               mulhu        s10, zero, t6
                  add          t0, s1, a2
                  divw         a7, s4, a0
                  rem          t0, s7, sp
                  csrrs        a3, 0x340, ra
                  srai         a2, zero, 1
                  xor          s8, gp, t4
                  sraw         zero, s9, a2
                  ori          s11, a3, 447
                  rem          s3, a1, s2
                  div          sp, a3, t4
                  bltu         tp, a1, 100f
                  srliw        s7, s1, 7
                  remuw        a4, a1, t4
                  slli         t4, a6, 16
                  csrrc        sp, 0x340, s5
                  csrrs        gp, 0x340, s4
                  subw         a4, s6, a5
                  rem          s11, s3, a5
                  divw         a0, s3, zero
                  sltu         gp, a3, s2
100:              slliw        sp, s10, 29
                  beq          gp, t0, 103f
                  add          s0, t6, zero
103:              mulhsu       ra, t5, gp
                  add          s9, t1, s5
                  bne          s8, s9, 121f
                  .4byte 0x00100073 # ebreak
                  mulhsu       a1, a7, s11
                  mulhu        s5, t4, t5
                  blt          t6, s10, 119f
                  mulw         s1, t5, s2
                  lui          s0, 358337
                  mulw         s10, s5, a1
                  fence
                  sltu         s7, tp, zero
                  add          t1, s4, t2
                  bne          t2, s10, 135f
                  divuw        t6, gp, t0
                  sraiw        t3, ra, 23
119:              divu         a4, t5, a6
                  slli         a4, t6, 29
121:              sraw         s10, zero, t0
                  addi         a3, zero, -4 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  remw         a7, a6, s11
                  divw         a1, s7, a7
                  xor          t1, a6, s11
                  .4byte 0x00100073 # ebreak
                  lui          sp, 198392
                  mulw         t4, a4, s8
                  csrrc        tp, 0x340, zero
                  addi         a4, zero, -13 #init loop 0 limit
                  divw         t3, a2, a6
                  sltu         tp, a6, t2
                  and          t4, a0, s1
                  csrrs        t0, 0x340, s8
                  sub          s10, ra, s4
                  mul          tp, s0, s5
                  .4byte 0x00100073 # ebreak
sub_5_76_0_t:     addi         t2, s10, -1965
                  div          t6, t5, zero
                  nop
                  csrrs        sp, 0x340, s4
                  sltu         t4, s1, a7
                  addi         a3, a3, -2 #update loop 0 counter
                  ori          s3, s0, -1252
                  bge          a3, a4, sub_5_76_0_t #branch for loop 0
                  addi         t1, s10, 1985
                  sub          a3, t4, s9
                  srlw         s6, t3, a3
                  slt          s9, a0, s0
                  and          s11, a1, t4
                  sltiu        ra, a2, 923
                  csrrw        s11, 0x340, a5
                  remu         t6, s7, t1
                  sraiw        s10, a3, 21
                  csrrw        t0, 0x340, a4
                  auipc        a4, 833090
                  auipc        ra, 749995
                  divuw        s9, s6, s10
                  addw         a1, a6, s4
135:              slti         t6, s10, 1875
                  mulw         s4, s8, t6
                  divu         a0, t0, a1
                  sraiw        s5, t5, 21
                  mulw         sp, s3, s11
                  csrrci       s7, 0x340, 11
                  bltu         a7, s8, 155f
                  csrrw        a7, 0x340, s3
                  divuw        s0, ra, a1
                  csrrc        t3, 0x340, t3
                  addi         ra, s1, -606
                  rem          s1, s9, a5
                  slt          s5, t4, s3
                  srai         t3, a1, 60
                  srai         t2, t4, 28
                  beq          a7, a3, 159f
                  sraiw        a7, a0, 10
                  sll          s11, s11, s0
                  divuw        s0, a4, a5
                  srai         s9, a3, 48
155:              csrrs        zero, 0x340, tp
                  slliw        t6, s8, 31
                  subw         zero, tp, t2
                  lui          s1, 1028407
159:              blt          a6, tp, 164f
                  blt          s1, a2, 164f
                  slliw        s10, s3, 22
                  blt          t5, zero, 182f
                  bne          s9, a6, 165f
164:              mulh         a0, a6, s1
165:              sraw         a1, ra, a5
                  slli         s8, s5, 42
                  srl          s0, s11, s7
                  mulhsu       s9, t3, t3
                  sltu         s10, s5, s3
                  srliw        s1, t4, 24
                  srlw         s1, a6, a5
                  xori         zero, gp, -402
                  divuw        s4, tp, s7
                  and          t2, t2, zero
                  and          gp, t2, s8
                  div          s1, t6, ra
                  blt          s2, sp, 192f
                  srli         a3, s4, 30
                  csrrci       s2, 0x340, 31
                  blt          s5, t1, 193f
                  fence
182:              sltu         ra, t0, zero
                  subw         a1, gp, s6
                  srai         t3, ra, 3
                  fence.i
                  srli         t4, s5, 33
                  rem          a1, ra, s2
                  sub          s1, s11, s0
                  sllw         s2, a5, zero
                  xori         s0, s1, 2029
                  slli         a3, a1, 56
192:              csrrc        s0, 0x340, zero
193:              sllw         s9, t0, a0
                  sltiu        s10, a7, 1204
                  srlw         sp, gp, s5
                  bgeu         s4, t1, 204f
                  sub          a7, a3, s10
                  csrrwi       a0, 0x340, 12
                  sltu         s4, t4, zero
                  or           a7, s5, t0
                  bltu         s6, t1, 217f
                  xor          s3, s11, ra
                  sraw         t4, s6, s11
204:              sraw         s10, s0, gp
                  remuw        a3, a5, s5
                  bgeu         zero, a0, 225f
                  xor          s11, s7, a2
                  .4byte 0x00100073 # ebreak
                  csrrwi       s10, 0x340, 17
                  nop
                  ori          s4, s0, -1717
                  addiw        ra, t3, 1236
                  sub          a4, s10, s3
                  addiw        sp, s3, -1968
                  slti         s6, s5, -1751
                  xor          a2, s7, a2
217:              mul          a1, a1, t2
                  sra          s11, s6, s5
                  sraiw        s5, t3, 16
                  bltu         s6, sp, 240f
                  mulhu        s3, sp, s7
                  divu         t1, a6, t6
                  mul          s2, s8, t2
                  andi         t1, s8, 818
225:              .4byte 0x00100073 # ebreak
                  bne          s0, t6, 241f
                  nop
                  srai         a1, t0, 42
                  subw         s7, s6, a7
                  sltiu        s5, gp, -1242
                  srlw         a7, tp, ra
                  mulhu        t4, a1, a6
                  sraw         s8, s11, s0
                  sll          a4, t0, sp
                  slt          s3, t5, a6
                  divuw        t1, a7, ra
                  xor          a4, s8, zero
                  csrrwi       tp, 0x340, 16
                  csrrs        t1, 0x340, gp
240:              slt          s1, s10, s3
241:              divuw        s9, s0, s8
                  xori         t1, s2, 72
                  sraiw        a0, s4, 13
                  .4byte 0x00100073 # ebreak
                  andi         a4, sp, -63
                  srli         t2, s4, 26
                  or           s9, zero, s4
                  lui          t3, 782436
                  xori         s11, a0, 430
                  slli         s9, a7, 57
                  div          t0, t0, a0
                  blt          t4, t2, 267f
                  auipc        s1, 467269
                  remuw        a4, t2, a1
                  beq          t0, a4, 261f
                  csrrw        tp, 0x340, zero
                  bge          s8, t3, 265f
                  srlw         s7, s0, t6
                  beq          s4, a0, 279f
                  nop
261:              sub          s7, t3, tp
                  add          s1, t2, ra
                  sll          s8, a0, t5
                  lui          t4, 281257
265:              rem          zero, a5, a5
                  mulw         ra, gp, t3
267:              remuw        s4, a1, s8
                  .4byte 0x00100073 # ebreak
                  csrrc        a3, 0x340, t4
                  csrrs        a3, 0x340, s3
                  divw         tp, s9, a6
                  sub          a3, t2, s0
                  xori         zero, s10, -1632
                  add          ra, t6, s2
                  blt          s4, s4, 286f
                  divuw        s2, a4, s6
                  addw         a4, a3, s6
                  csrrci       t3, 0x340, 3
279:              slti         s3, t5, 475
                  mulhu        t1, t3, a4
                  xori         s0, s4, -1337
                  sll          t6, t0, s7
                  srli         t6, t0, 30
                  csrrwi       s2, 0x340, 7
                  sra          a3, s8, s0
286:              remuw        t1, t5, s0
                  mulhsu       s11, tp, s7
                  rem          s9, s0, s6
                  mul          t0, s7, s6
                  srai         zero, a7, 49
                  subw         s6, s7, t2
                  fence
                  fence.i
                  csrrci       a1, 0x340, 5
                  bne          ra, s0, 306f
                  div          t1, s9, a7
                  auipc        t0, 180301
                  sll          t6, s9, a2
                  mul          t1, s11, sp
                  srl          s0, zero, s10
                  remu         s4, s8, a5
                  slt          tp, a6, t0
                  rem          a3, t2, zero
                  auipc        s1, 802136
                  slti         t0, t1, -1853
306:              lui          a3, 997150
                  csrrc        a7, 0x340, gp
                  csrrs        a0, 0x340, s8
                  srai         ra, a2, 60
                  csrrw        a1, 0x340, s10
                  div          t6, s5, ra
                  ori          s11, t0, 1074
                  or           a4, t1, t2
                  mul          s1, ra, a5
                  bge          s10, s2, 326f
                  slt          s6, s0, a3
                  addiw        a7, ra, 529
                  ori          a2, a7, 1563
                  rem          s3, sp, t4
                  remuw        t6, s2, ra
                  slliw        s11, t4, 1
                  slli         a7, t1, 63
                  bge          a5, t5, 333f
                  sltiu        zero, a5, -97
                  or           t0, a1, t0
326:              auipc        t1, 98166
                  bgeu         gp, ra, 346f
                  sraw         s0, t5, tp
                  csrrwi       s2, 0x340, 17
                  sltu         s8, a2, s11
                  bge          s2, gp, 333f
                  bge          s5, s0, 351f
333:              mulhu        s10, t2, zero
                  mulhsu       s0, a1, t6
                  .4byte 0x00100073 # ebreak
                  divu         a4, a6, s7
                  mul          ra, a2, gp
                  srai         t4, s1, 18
                  add          s4, sp, s6
                  add          a3, zero, a5
                  csrrw        s9, 0x340, tp
                  div          ra, a4, t2
                  addw         s2, s9, a6
                  bge          s1, a7, 364f
                  srl          t6, s8, a4
346:              fence.i
                  xori         a2, a4, -1993
                  xori         gp, tp, 624
                  slti         s7, s10, 2002
                  csrrci       a1, 0x340, 0
351:              bne          s2, sp, 353f
                  nop
353:              fence
                  rem          s8, t2, sp
                  bne          t6, zero, 374f
                  fence.i
                  beq          t5, ra, 372f
                  mulw         a1, s3, s11
                  slt          a7, sp, t2
                  addi         tp, s7, -1351
                  bne          s5, t1, 381f
                  srl          t1, t1, ra
                  mul          s4, a1, a4
364:              remuw        t0, s11, sp
                  remu         s6, s2, gp
                  div          sp, s5, t6
                  sllw         t4, t3, t4
                  csrrw        zero, 0x340, ra
                  mulhsu       a7, s9, zero
                  mulw         a4, a4, a0
                  ori          t2, s6, -793
372:              ori          a0, s10, -270
                  addiw        t2, zero, 997
374:              srai         s2, a2, 5
                  sllw         zero, s10, a2
                  mulhu        s10, t0, s0
                  ori          t2, zero, -2036
                  csrrc        s1, 0x340, ra
                  csrrci       s8, 0x340, 7
                  sltiu        t4, sp, 732
381:              csrrci       s4, 0x340, 12
                  mulw         s8, s0, t0
                  beq          t5, s4, 398f
                  lui          s10, 920611
                  csrrs        t2, 0x340, s1
                  .4byte 0x00100073 # ebreak
                  div          t6, s5, a1
                  srliw        s5, t5, 3
                  nop
                  divu         t0, s7, ra
                  blt          s2, a3, 411f
                  subw         zero, s2, s11
                  srl          a2, a6, a4
                  sra          a4, s11, s9
                  sraw         s7, s8, s11
                  srl          tp, zero, a2
                  csrrs        s3, 0x340, t6
398:              srl          ra, s2, tp
                  sra          t4, t0, s9
                  rem          zero, s1, s5
                  sra          a1, s7, s0
                  lui          t2, 594146
                  divw         a2, zero, sp
                  rem          s0, s1, t1
                  rem          zero, ra, s8
                  mulhu        s4, s11, a1
                  xori         zero, s9, -2003
                  divu         s7, s8, a0
                  csrrc        t6, 0x340, a5
                  bne          t3, s7, 412f
411:              csrrsi       a3, 0x340, 17
412:              srli         t2, s5, 63
                  fence.i
                  ori          s3, a4, 1836
                  sltiu        s10, t5, -386
                  fence.i
                  or           s0, zero, sp
                  sraiw        s3, s9, 7
                  ori          s2, t4, -319
                  slli         a4, a5, 61
                  sltiu        ra, sp, 1791
                  slt          tp, tp, s0
                  csrrc        a7, 0x340, s9
                  fence
                  bltu         s0, s0, 434f
                  .4byte 0x00100073 # ebreak
                  xori         s10, s11, -1527
                  sltu         s1, t2, t0
                  sra          sp, s4, a1
                  remu         gp, t3, t3
                  remu         tp, t0, zero
                  slliw        s2, s2, 29
                  sltu         s10, sp, a5
434:              addi         t2, a7, 185
                  bge          s2, a0, 443f
                  csrrci       s0, 0x340, 24
                  srlw         a0, t1, a7
                  sltu         t1, s7, s3
                  csrrw        s2, 0x340, a1
                  slliw        t4, a3, 31
                  ori          s1, t6, -888
                  .4byte 0x00100073 # ebreak
443:              csrrc        s7, 0x340, a0
                  andi         s8, t5, 268
                  xor          s3, s8, a7
                  remuw        s8, s6, t1
                  sltiu        s8, s9, 1803
                  add          s9, a6, a2
                  mul          s3, a3, s5
                  remw         a1, ra, t3
                  srlw         s11, t2, t6
                  bgeu         t6, t4, 465f
                  andi         s8, s4, -701
                  srliw        s0, tp, 8
                  mulhsu       a2, a6, s10
                  sra          a3, a2, t5
                  auipc        t6, 272844
                  sraw         t1, t0, a0
                  xori         s6, a0, 314
                  sllw         s11, s11, s9
                  sllw         s11, t0, gp
                  andi         t6, s3, -230
                  sltu         t1, t0, s0
                  slli         s6, s9, 63
465:              slli         s9, tp, 20
                  fence.i
                  addw         s11, sp, t4
                  add          a3, ra, a5
                  nop
                  csrrsi       s1, 0x340, 30
                  nop
                  addi         a7, s8, 231
                  div          a4, s7, a7
                  blt          s3, gp, 490f
                  remuw        s11, a1, t3
                  bge          s5, s11, 486f
                  bne          a3, tp, 492f
                  slti         s6, t1, 91
                  auipc        ra, 675474
                  mulhu        s2, s0, s5
                  mulh         t0, a4, s6
                  fence.i
                  sub          s7, s4, s5
                  csrrc        tp, 0x340, a0
                  auipc        gp, 135062
486:              csrrci       t0, 0x340, 0
                  csrrwi       t2, 0x340, 3
                  bge          t4, s10, 504f
                  auipc        a7, 542233
490:              csrrc        sp, 0x340, s11
                  sll          s10, s11, t3
492:              mulhsu       s3, a2, a2
                  remu         s2, s10, a3
                  subw         s10, s10, s3
                  blt          s4, a4, 501f
                  sraiw        a2, s9, 6
                  slt          gp, s8, s1
                  srlw         s1, s1, s3
                  blt          t0, a6, 510f
                  fence
501:              mulhsu       t0, s1, a6
                  sub          s11, s11, a6
                  slt          s0, s8, s3
504:              csrrsi       s10, 0x340, 0
                  sltu         tp, s1, t4
                  sraw         t3, s4, s1
                  rem          t1, t4, a4
                  divu         ra, s1, t4
                  xori         sp, a0, 750
510:              bgeu         t6, s7, 519f
                  slli         a7, t5, 21
                  sll          t6, s2, a5
                  and          a2, s4, ra
                  beq          ra, a5, 532f
                  slli         s1, a2, 27
                  addw         t3, ra, t1
                  sll          ra, a3, t2
                  bgeu         s10, zero, 538f
519:              sltiu        a7, gp, -983
                  nop
                  csrrci       s0, 0x340, 0
                  slti         gp, a3, 135
                  sltiu        t2, s9, -1401
                  sraw         s1, s1, a6
                  bltu         tp, s5, 529f
                  beq          t5, s11, 531f
                  mul          a0, a3, t3
                  remu         s2, s2, s9
529:              slti         t3, a2, 1899
                  blt          s6, s4, 544f
531:              div          s3, t4, s4
532:              bgeu         t2, s10, 540f
                  sra          a1, t5, a3
                  csrrsi       s1, 0x340, 0
                  bne          ra, s0, 555f
                  sll          a1, s0, t4
                  srl          s10, tp, t0
538:              xor          a3, a3, s8
                  xor          t2, s8, a3
540:              xori         s0, a2, -1024
                  fence
                  sltu         t6, a1, sp
                  csrrwi       a4, 0x340, 13
544:              sraw         a4, t0, t4
                  sub          a0, a6, a3
                  blt          s8, tp, 556f
                  remu         zero, t6, s0
                  bgeu         sp, s10, 563f
                  div          a2, t5, t2
                  slt          a4, t4, s10
                  andi         s2, a4, -978
                  bgeu         a2, s4, 561f
                  ori          t0, ra, -1666
                  beq          s0, s11, 562f
555:              xori         a7, s8, -1846
556:              add          s9, a5, t3
                  sllw         t1, a4, s7
                  slt          s6, a4, a4
                  remw         s0, t0, t4
                  srli         a3, a7, 23
561:              bgeu         t0, a7, 581f
562:              csrrs        sp, 0x340, a3
563:              bge          s1, t0, 565f
                  divw         t6, a3, a3
565:              srliw        a3, s4, 21
                  srl          s5, ra, t4
                  sltiu        s2, a2, -1029
                  fence.i
                  remuw        t3, t6, t3
                  mulhsu       s11, s4, s4
                  remu         ra, ra, s1
                  divu         s2, s11, s8
                  slliw        s10, a5, 17
                  xori         s3, s7, 220
                  sltu         a2, t5, s10
                  fence
                  mulhu        t3, s8, s10
                  xori         s2, sp, -1664
                  srai         s1, t3, 42
                  div          a7, a6, a2
581:              fence
                  mul          t1, s6, t3
                  csrrw        zero, 0x340, s7
                  mulh         t2, ra, s10
                  sraiw        s1, s11, 31
                  add          s1, zero, s2
                  csrrs        gp, 0x340, tp
                  addiw        s2, s10, -294
                  csrrw        a7, 0x340, t3
                  remuw        t4, t4, s8
                  addi         s10, t5, 442
                  bne          t1, s3, 612f
                  lui          s2, 649742
                  csrrw        s5, 0x340, ra
                  csrrw        a1, 0x340, s3
                  ori          gp, s7, 3
                  fence
                  csrrci       a1, 0x340, 30
                  csrrci       s7, 0x340, 0
                  bne          tp, s8, 620f
                  remw         t6, a7, t5
                  srai         a2, a2, 59
                  sub          s5, a2, sp
                  xor          t0, ra, s5
                  srliw        t3, ra, 30
                  remw         zero, t2, t6
                  mulw         gp, a5, s5
                  mulh         s8, s10, sp
                  bltu         a7, t1, 629f
                  sraiw        s5, t1, 29
                  bne          a4, s0, 627f
612:              srl          s9, s2, s8
                  subw         tp, gp, a1
                  auipc        s6, 270625
                  and          t1, sp, sp
                  srli         s4, s2, 55
                  addi         a1, s3, 1486
                  .4byte 0x00100073 # ebreak
                  slt          s0, tp, a3
620:              lui          t6, 992935
                  csrrsi       a4, 0x340, 0
                  csrrci       s7, 0x340, 16
                  mulhsu       t0, zero, a5
                  sub          s2, gp, ra
                  lui          s8, 173758
                  addi         t2, s0, -1655
627:              srl          t2, s6, a6
                  bltu         t3, s10, 647f
629:              srai         s5, s8, 42
                  remuw        s6, a5, a7
                  beq          sp, s9, 637f
                  bltu         t6, t5, 651f
                  mulhsu       a0, t3, a5
                  addw         a1, s5, t6
                  fence.i
                  addw         zero, a3, s0
637:              divuw        s7, t3, t3
                  csrrc        s8, 0x340, sp
                  subw         t2, s6, s2
                  bge          a7, s5, 658f
                  lui          s5, 858049
                  ori          t3, ra, 1961
                  divu         ra, t5, s4
                  csrrwi       s9, 0x340, 8
                  sraw         gp, a1, t4
                  mul          a3, t0, ra
647:              lui          a2, 988644
                  subw         a4, a0, zero
                  slti         t2, t4, 1196
                  addiw        a1, s2, -993
651:              mulhu        a1, s1, t5
                  mulh         s5, s2, t0
                  slti         t0, s11, -1599
                  andi         a2, a6, 1523
                  srli         s11, a3, 26
                  mulhu        s0, t2, gp
                  fence.i
658:              xor          gp, s2, s0
                  mulh         s2, s11, s10
                  .4byte 0x00100073 # ebreak
                  xori         t0, gp, -569
                  slti         s11, a4, -1996
                  bne          s10, t2, 682f
                  sub          a2, t1, t5
                  blt          a4, s9, 680f
                  beq          a3, s0, 679f
                  subw         s4, s6, a5
                  slt          s3, s2, s10
                  csrrc        a1, 0x340, a5
                  csrrs        tp, 0x340, s7
                  bgeu         a1, t4, 673f
                  sltu         a1, t0, a5
673:              srli         gp, a0, 52
                  slti         s0, zero, -1037
                  srai         t1, t1, 32
                  remw         t1, s2, a0
                  slli         a3, ra, 10
                  mulhsu       s3, t1, a2
679:              remu         a2, zero, s7
680:              mul          s0, s9, s6
                  srliw        tp, s3, 6
682:              div          s4, s2, t5
                  blt          s4, s8, 688f
                  slt          t3, t3, a1
                  srlw         a0, s6, gp
                  divw         a2, a5, a0
                  sltiu        s9, sp, -1617
688:              xor          s0, s5, ra
                  .4byte 0x00100073 # ebreak
                  slti         s9, s7, -1280
                  srliw        s3, t6, 24
                  divu         t1, t0, a3
                  fence.i
                  csrrs        s7, 0x340, t4
                  sraw         sp, s5, zero
                  sraiw        s6, zero, 2
                  sll          gp, ra, sp
                  mulhu        s1, s2, s9
                  lui          sp, 981675
                  divuw        a2, s11, t1
                  slt          s8, a7, s1
                  sll          s1, t1, t0
                  andi         t0, s11, -1126
                  xori         t1, t6, 143
                  csrrsi       s8, 0x340, 21
                  bltu         a2, s6, 720f
                  divw         s1, a4, s0
                  mulw         t3, sp, a7
                  sltiu        s4, t3, -1738
                  srai         s7, t0, 16
                  ori          a3, t3, 1664
                  sltiu        s8, a3, 1921
                  divw         a7, ra, t4
                  divu         a4, t6, t3
                  xori         s7, t6, -2046
                  sllw         s0, s9, s11
                  slti         t4, a0, 1939
                  add          t1, a7, ra
                  csrrwi       zero, 0x340, 13
720:              sub          t2, a6, s0
                  auipc        a1, 860152
                  auipc        s9, 1043007
                  bge          s3, tp, 732f
                  xori         s10, s0, -1670
                  fence
                  blt          s0, a3, 737f
                  mulhsu       ra, a2, s10
                  or           sp, t3, s5
                  divuw        s3, s4, zero
                  csrrs        s2, 0x340, a2
                  divu         s6, a7, a1
732:              mulw         a4, s10, a3
                  mulhu        t6, s1, a0
                  mulhsu       s1, t1, a2
                  sllw         t3, s8, s6
                  mul          s10, s3, ra
737:              addw         a0, sp, t3
                  sraiw        s5, zero, 25
                  addi         a0, s4, 1009
                  sub          a0, a7, a4
                  mulh         s0, s11, gp
                  csrrci       s10, 0x340, 0
                  or           t3, t2, t2
                  srai         t0, t2, 51
                  addw         s8, sp, a3
                  slti         s3, sp, 1535
                  bgeu         s8, s6, 751f
                  addi         a0, zero, 1234
                  lui          s0, 373533
                  mulhu        t4, s1, t2
751:              csrrwi       zero, 0x340, 14
                  xori         t2, t2, 362
                  and          s3, s7, gp
                  and          s2, s5, s11
                  blt          s4, zero, 763f
                  slti         s3, s4, 962
                  slti         s3, s5, -1857
                  rem          s1, a4, a1
                  sll          a2, t6, t0
                  csrrw        a0, 0x340, s1
                  add          s6, a5, s3
                  srli         t0, s5, 6
763:              slli         s0, sp, 53
                  sllw         s10, t1, a5
                  mulw         s2, a6, a6
                  srl          zero, a2, s10
                  mul          zero, s1, s9
                  mulhsu       t2, gp, t4
                  sra          t3, s4, t6
                  sll          a7, gp, a1
                  csrrc        a0, 0x340, a3
                  addw         gp, zero, s11
                  xori         a7, s6, -511
                  or           a3, a7, s11
                  mulhsu       t3, gp, t4
                  sraiw        t6, t5, 16
                  sra          s4, ra, a7
                  remw         t0, s0, t4
                  sltu         s1, sp, s10
                  lui          t4, 200176
                  fence.i
                  sltiu        s9, s2, 1837
                  addi         ra, a7, 1254
                  srlw         s6, s11, a3
                  lui          sp, 926684
                  divuw        s5, a4, sp
                  divuw        s6, s3, s1
                  csrrci       s7, 0x340, 0
                  fence
                  srlw         a4, a1, s6
                  remu         s9, a4, s3
                  divw         s8, s5, s10
                  fence.i
                  divuw        sp, a1, s1
                  nop
                  srl          t3, sp, a2
                  remw         tp, s0, a4
                  addw         s9, t0, s11
                  fence.i
                  bgeu         a6, a4, 815f
                  sltu         s10, s3, s5
                  auipc        gp, 377359
                  srlw         zero, s9, tp
                  remw         a4, tp, s2
                  addi         s10, s8, -1661
                  blt          s7, ra, 808f
                  and          t4, s8, s1
808:              bne          a4, zero, 818f
                  sll          t0, s8, s7
                  auipc        s3, 868860
                  xor          s2, s0, ra
                  mulhsu       ra, ra, s1
                  slli         a4, zero, 34
                  sllw         zero, sp, t1
815:              and          t1, t6, a5
                  bne          t1, s11, 827f
                  subw         s2, a5, s1
818:              bltu         s4, s2, 834f
                  mulh         a3, s11, a4
                  addiw        t4, t6, -969
                  sltu         s10, s0, t0
                  srli         a4, s2, 17
                  bge          t3, s7, 843f
                  div          t4, s7, sp
                  mul          s0, s0, s8
                  mulh         s9, s0, s7
827:              sra          a3, s8, s10
                  bge          s1, s10, 836f
                  slt          zero, s11, a3
                  bltu         s7, ra, 841f
                  addi         a2, sp, 939
                  addiw        s5, ra, -703
                  addi         t3, s4, 950
834:              sllw         zero, s8, gp
                  sra          s2, t1, s8
836:              rem          a2, t3, t2
                  divuw        s1, s3, a4
                  divuw        sp, gp, s9
                  csrrsi       ra, 0x340, 3
                  xori         zero, t6, -427
841:              csrrwi       s6, 0x340, 7
                  sltiu        s10, s3, -1698
843:              mulw         zero, t3, t5
                  mulw         t2, t1, a1
                  srl          a1, gp, a1
                  divu         a0, a4, a0
                  csrrw        ra, 0x340, a3
                  or           a0, tp, s10
                  csrrc        s0, 0x340, t0
                  sllw         a4, a7, a5
                  sllw         a1, s6, s9
                  sltiu        t0, a3, -1614
                  rem          s9, s0, sp
                  bne          t5, s3, 869f
                  sltiu        t1, a3, 1887
                  beq          t3, a7, 875f
                  divuw        t0, zero, s6
                  subw         t3, s10, t4
                  .4byte 0x00100073 # ebreak
                  fence
                  blt          a1, s11, 876f
                  csrrwi       a3, 0x340, 0
                  bge          sp, a3, 867f
                  slt          t1, s1, s10
                  addiw        a3, tp, 684
                  slti         gp, gp, -878
867:              csrrci       zero, 0x340, 0
                  mul          s10, a4, s7
869:              sub          s8, a5, s6
                  csrrsi       t2, 0x340, 14
                  xor          s8, a7, s6
                  srai         t4, s10, 2
                  csrrci       t6, 0x340, 0
                  sltu         t1, a6, a6
875:              slliw        a1, a2, 6
876:              remu         t1, t5, sp
                  xor          s3, t3, tp
                  sra          a0, sp, s0
                  slliw        t2, t1, 12
                  mul          t4, t3, a1
                  srl          a3, s10, s2
                  csrrs        s6, 0x340, gp
                  srlw         s11, a1, t5
                  sltiu        s3, a6, -1216
                  mulhsu       s3, a1, a4
                  mulw         a3, a2, s0
                  divu         a2, s11, s2
                  beq          a4, t3, 890f
                  addw         a2, s3, s4
890:              .4byte 0x00100073 # ebreak
                  slli         tp, s4, 21
                  mulhsu       a1, a5, t5
                  or           ra, s0, s8
                  sltiu        a0, s4, -1833
                  slt          s1, a6, tp
                  add          s0, t6, s10
                  fence.i
                  bgeu         a7, zero, 917f
                  bltu         gp, s4, 908f
                  mulhu        s5, s9, s6
                  auipc        a4, 174117
                  ori          s8, a5, 657
                  xor          a3, s7, t1
                  srai         a0, s0, 36
                  divuw        tp, s10, sp
                  slliw        t3, ra, 15
                  lui          s10, 198834
908:              csrrw        tp, 0x340, t0
                  add          a4, t6, tp
                  mul          t6, t6, s3
                  ori          a1, a1, 85
                  sltiu        s3, gp, -1227
                  divu         s1, sp, s5
                  srli         a2, s2, 50
                  slli         s3, a3, 14
                  csrrs        s8, 0x340, s10
917:              csrrci       s8, 0x340, 0
                  slt          s2, a1, a7
                  slliw        s2, a3, 9
                  fence
                  .4byte 0x00100073 # ebreak
                  csrrsi       t4, 0x340, 16
                  bgeu         s9, t0, 943f
                  srliw        a2, a3, 1
                  srl          t3, zero, tp
                  srlw         ra, s3, a7
                  srlw         s4, s7, s0
                  remuw        a3, a5, gp
                  csrrsi       s6, 0x340, 21
                  addiw        a7, s4, 917
                  xor          s2, s4, s6
                  srai         s4, a2, 55
                  mul          s6, s0, s1
                  slti         s3, t0, 1634
                  or           t0, zero, a2
                  srlw         s7, t5, a2
                  slti         sp, tp, 169
                  subw         zero, s0, s11
                  blt          t1, t0, 959f
                  add          a2, t0, s6
                  srliw        a2, a3, 20
                  srliw        sp, t6, 3
943:              xori         ra, s1, -1782
                  and          a3, a5, s9
                  mulhsu       t4, a4, gp
                  csrrwi       t2, 0x340, 24
                  csrrs        ra, 0x340, gp
                  sltiu        s8, sp, 1587
                  sll          gp, s0, tp
                  mul          a4, a4, t1
                  srai         zero, a2, 41
                  add          tp, gp, a5
                  rem          gp, tp, a7
                  sltiu        a2, a1, -1755
                  srlw         ra, t0, a5
                  divuw        t0, s4, s11
                  srlw         s0, s4, a2
                  fence
959:              or           t4, a1, tp
                  addw         a3, s11, t2
                  or           t2, s4, t3
                  csrrsi       a4, 0x340, 7
                  slt          a1, a5, s7
                  remu         t1, s8, s2
                  .4byte 0x00100073 # ebreak
                  subw         s1, a3, s0
                  auipc        s4, 162874
                  sraiw        t3, t3, 6
                  remu         gp, s8, s10
                  csrrwi       s1, 0x340, 19
                  csrrci       s10, 0x340, 22
                  csrrw        s0, 0x340, s10
                  bgeu         gp, a5, 975f
                  andi         tp, t4, 646
975:              xori         zero, s2, -1933
                  csrrci       sp, 0x340, 19
                  slliw        a1, zero, 27
                  srl          ra, ra, a2
                  bne          s6, ra, 988f
                  mulhsu       s4, s5, s0
                  add          a3, s7, t5
                  mulh         sp, a6, t1
                  bne          a2, s2, 1001f
                  mulh         s8, a6, t1
                  csrrw        a0, 0x340, a1
                  mul          t6, t3, a2
                  bgeu         sp, s8, 1003f
988:              auipc        a7, 14550
                  mulhsu       a1, zero, s11
                  mulh         t6, t2, a3
                  add          sp, t5, ra
                  nop
                  csrrwi       s10, 0x340, 16
                  subw         s7, s1, s3
                  xori         s0, s0, -1624
                  addi         gp, t6, -1539
                  srliw        t0, a4, 5
                  srai         a4, t4, 19
                  sll          s8, s0, zero
                  srai         s5, s6, 54
1001:             srai         s3, s2, 14
                  bge          t3, tp, 1018f
1003:             addw         s0, a5, a0
                  mulw         sp, s10, sp
                  remw         s0, t5, a4
                  xori         ra, ra, -31
                  subw         t1, a7, s2
                  srliw        s8, s0, 7
                  bge          s2, s11, 1028f
                  subw         t6, a4, s5
                  bltu         ra, zero, 1019f
                  mulhsu       t2, t4, t2
                  .4byte 0x00100073 # ebreak
                  sra          t2, a3, a6
                  fence
                  bgeu         s11, a6, 1026f
                  fence
1018:             blt          a2, a4, 1038f
1019:             slti         sp, t0, 847
                  remw         s6, t6, t5
                  andi         s0, t6, 1610
                  csrrwi       s6, 0x340, 15
                  sub          t3, s4, t0
                  and          a7, t1, t0
                  addiw        a2, t6, 2014
1026:             andi         a7, a7, 721
                  .4byte 0x00100073 # ebreak
1028:             fence
                  sra          s8, s3, tp
                  divuw        s11, tp, ra
                  csrrc        t0, 0x340, a3
                  slt          t3, s0, a5
                  xor          t2, t6, s6
                  csrrc        tp, 0x340, a6
                  addw         a7, t5, t1
                  xori         s5, a3, -1599
                  addi         a4, s9, 1128
1038:             bltu         s6, s8, 1040f
                  nop
1040:             sraiw        a1, s5, 28
                  or           t0, a2, s2
                  bge          s10, s2, 1053f
                  ori          s4, s0, -1503
                  fence
                  sub          t0, s4, s1
                  divuw        sp, zero, ra
                  srli         zero, s2, 34
                  ori          t2, tp, -844
                  remw         t1, s9, a6
                  or           s3, t2, t3
                  csrrc        s9, 0x340, a7
                  sltu         t3, a0, t2
1053:             srai         zero, s10, 8
                  lui          a0, 904724
                  remw         a0, s1, a0
                  or           s8, a3, a6
                  csrrsi       a4, 0x340, 13
                  slti         t1, t6, -89
                  csrrs        s2, 0x340, s8
                  addiw        s10, t4, 1626
                  sll          s8, t2, a0
                  add          zero, sp, zero
                  add          s7, s5, s3
                  .4byte 0x00100073 # ebreak
                  csrrw        a1, 0x340, s9
                  mulhu        s3, s4, t4
                  remuw        a2, s8, a3
                  .4byte 0x00100073 # ebreak
                  remu         s5, a5, s1
                  nop
                  csrrs        a2, 0x340, t2
                  rem          s6, t2, s4
                  xori         s9, ra, 1010
                  bne          t4, a1, 1080f
                  addi         s6, s5, 1434
                  srai         s0, tp, 58
                  mul          t2, t6, s5
                  addi         t1, t5, 1272
                  slt          s9, s11, t4
1080:             subw         gp, gp, s10
                  div          t0, a7, a2
                  sllw         gp, s10, s1
                  slt          t1, a1, s10
                  slti         a1, t4, 1148
                  csrrci       a7, 0x340, 11
                  srli         sp, gp, 1
                  bltu         t3, s3, 1102f
                  slli         s0, s11, 24
                  srai         s5, t3, 60
                  mulhu        s5, s7, s2
                  srl          s11, a4, zero
                  andi         s7, a2, -920
                  csrrw        s10, 0x340, s8
                  bne          a7, s2, 1114f
                  nop
                  sltiu        t2, s3, -1781
                  nop
                  xor          t1, a1, t6
                  csrrw        t6, 0x340, t1
                  beq          s3, s7, 1120f
                  fence.i
1102:             srliw        s7, s7, 14
                  bltu         t4, ra, 1117f
                  bge          t4, t6, 1114f
                  andi         s5, zero, 1370
                  and          s1, tp, gp
                  auipc        s8, 561258
                  slti         t4, s3, -452
                  csrrsi       gp, 0x340, 12
                  sraw         a4, t1, t3
                  .4byte 0x00100073 # ebreak
                  csrrwi       t3, 0x340, 9
                  fence
1114:             addi         s0, t3, 71
                  blt          t0, s0, 1128f
                  remw         sp, zero, gp
1117:             sub          s3, s7, s8
                  bltu         a1, s5, 1123f
                  srliw        s7, s5, 25
1120:             sll          s11, s2, s1
                  sub          s0, sp, t6
                  addiw        a2, gp, -1422
1123:             subw         t3, t0, a7
                  auipc        s0, 682016
                  csrrwi       s0, 0x340, 19
                  sllw         a7, zero, s8
                  csrrsi       a3, 0x340, 0
1128:             slliw        gp, zero, 2
                  slt          t3, t6, s0
                  divuw        t3, s2, s4
                  sub          s11, s10, a5
                  sllw         s10, zero, a6
                  fence
                  sll          s10, a4, a5
                  bltu         gp, s4, 1150f
                  csrrsi       s1, 0x340, 0
                  csrrs        s8, 0x340, s4
                  remw         s11, s10, a6
                  mulhu        s10, s9, a6
                  sll          a1, s2, tp
                  csrrc        tp, 0x340, a0
                  sraiw        s7, a3, 4
                  mulw         gp, a5, a5
                  srlw         s3, tp, a7
                  xor          t0, t2, a5
                  auipc        t1, 639130
                  addw         s8, sp, t5
                  bltu         s7, s9, 1158f
                  div          sp, s2, s6
1150:             blt          zero, s7, 1152f
                  sll          a7, zero, a1
1152:             srli         s0, s2, 49
                  mulhu        t2, t6, t6
                  sub          zero, s6, s11
                  lui          s3, 226772
                  divw         t0, s10, t1
                  mulh         s9, a3, s8
1158:             div          t3, t2, s6
                  slt          s0, a2, t3
                  mulh         s7, a0, a6
                  bne          gp, sp, 1174f
                  bne          a7, a0, 1182f
                  slli         t0, tp, 33
                  csrrw        ra, 0x340, s4
                  srliw        s1, s10, 5
                  bge          t2, t0, 1186f
                  sra          s1, s8, s7
                  mulh         t0, s4, tp
                  beq          s7, s1, 1189f
                  addi         t0, s10, -434
                  fence
                  or           s2, zero, ra
                  ori          s9, zero, -21
1174:             andi         s2, s6, 376
                  beq          s6, s4, 1191f
                  mulhu        s0, s5, tp
                  sra          s7, s11, gp
                  srlw         sp, s6, s0
                  remu         s4, a6, s1
                  and          t4, ra, sp
                  bne          t3, a2, 1200f
1182:             addw         a4, s10, t4
                  csrrw        a0, 0x340, t1
                  or           s10, a2, zero
                  slli         s7, t3, 56
1186:             srai         gp, gp, 43
                  slt          t4, t0, s7
                  andi         t1, s0, 27
1189:             rem          zero, s8, zero
                  beq          ra, a5, 1206f
1191:             srlw         s5, t1, t6
                  csrrw        sp, 0x340, tp
                  mul          s2, t6, s3
                  csrrci       gp, 0x340, 5
                  csrrsi       a3, 0x340, 10
                  nop
                  csrrsi       ra, 0x340, 16
                  xori         a4, s2, 535
                  divu         t3, sp, s11
1200:             divu         s2, s4, t1
                  srl          t3, t6, t0
                  nop
                  sraw         s9, s7, sp
                  csrrsi       t4, 0x340, 16
                  srlw         s11, s2, t3
1206:             csrrc        s5, 0x340, s5
                  srlw         a1, a1, a5
                  sltu         t4, ra, s8
                  csrrc        t3, 0x340, a5
                  la           s3, region_0+555 #start load_store_instr_stream_0
                  la           s4, region_1+1015 #start load_store_instr_stream_1
                  lbu          t3, -64(s3)
                  sw           t5, 13(s4)
                  lbu          t2, -16(s4)
                  sb           s2, -5(s4)
                  lbu          t6, -17(s3)
                  lbu          a7, 30(s3)
                  lb           s6, 8(s4)
                  lbu          s0, -8(s4)
                  lb           tp, -54(s3)
                  lb           a4, 41(s3)
                  lb           a0, -9(s4)
                  sh           a5, -9(s4)
                  sb           s0, 12(s4) #end load_store_instr_stream_1
                  sh           zero, 17(s3)
                  sw           a0, -35(s3)
                  sb           sp, -23(s3) #end load_store_instr_stream_0
                  sraw         s8, a2, s8
                  remuw        s6, s3, s8
                  mulw         a4, gp, t2
                  sll          ra, a5, s9
                  mulhsu       s4, t1, gp
                  mulh         a1, t0, a3
                  addi         s1, s0, -477
                  srl          a4, t2, t1
                  divuw        s11, a3, s9
                  sraiw        t6, t2, 12
                  csrrwi       s1, 0x340, 3
                  or           a1, s6, a6
                  csrrci       a3, 0x340, 0
                  csrrsi       s9, 0x340, 0
                  sll          s3, s6, sp
                  bge          t2, s3, 1233f
                  mulhu        s4, a6, t3
                  sltiu        s3, ra, 11
                  mulhu        t0, t0, sp
                  divu         tp, s9, t6
                  or           t3, gp, a4
                  blt          t1, sp, 1250f
                  slti         sp, s4, -772
1233:             csrrsi       a0, 0x340, 0
                  blt          s11, a7, 1243f
                  xori         sp, s4, -30
                  bgeu         s3, s8, 1241f
                  srl          ra, zero, tp
                  divu         s8, s0, s8
                  bltu         s1, t3, 1259f
                  sra          a4, a3, t6
1241:             sltiu        a2, a7, 387
                  mulh         s4, s2, s6
1243:             fence.i
                  blt          s11, sp, 1255f
                  blt          t1, s9, 1265f
                  csrrs        t1, 0x340, s7
                  srai         t0, ra, 29
                  sll          s8, zero, s0
                  and          a1, s4, s3
1250:             csrrwi       s9, 0x340, 23
                  auipc        s6, 664151
                  bne          s2, s4, 1270f
                  bne          gp, a7, 1255f
                  sra          s5, a4, a5
1255:             blt          a4, gp, 1259f
                  srli         tp, s0, 54
                  addiw        sp, sp, 230
                  divw         t4, t4, s10
1259:             rem          s5, a2, t2
                  csrrsi       gp, 0x340, 0
                  xori         zero, t0, 893
                  sraiw        s0, s1, 29
                  slti         t2, s1, -1033
                  sltu         gp, s6, s1
1265:             fence.i
                  rem          zero, a7, t0
                  mulh         a1, s10, s4
                  srl          s4, tp, a2
                  rem          a4, s4, s3
1270:             divu         tp, ra, sp
                  or           t6, s0, zero
                  lui          s11, 635038
                  csrrsi       s4, 0x340, 24
                  sraw         t4, t4, s3
                  sllw         s5, s11, zero
                  mulhu        a0, s9, a7
                  remu         zero, s10, s0
                  remuw        a0, a5, s10
                  csrrwi       ra, 0x340, 26
                  slti         t1, s9, -692
                  mulhu        s11, s8, a3
                  mulh         s7, s10, a2
                  remu         ra, t3, a1
                  nop
                  slt          a0, s11, t6
                  ori          s8, t4, 612
                  blt          a6, t2, 1298f
                  slti         s11, s0, -1292
                  sll          a4, a6, s10
                  addi         zero, s4, -1740
                  auipc        s10, 891110
                  fence
                  csrrs        a3, 0x340, s1
                  srai         s11, t3, 46
                  bge          s5, a0, 1314f
                  add          t4, t0, t1
                  slliw        s0, a4, 2
1298:             srlw         s4, s2, s2
                  mulhu        s6, a3, tp
                  addiw        s7, s10, -1136
                  remw         ra, gp, ra
                  mulhu        s5, s5, s10
                  bge          s8, s7, 1318f
                  addi         t0, a5, -1491
                  sraw         a3, a5, t0
                  sub          ra, s6, s0
                  srliw        s4, t4, 9
                  csrrs        tp, 0x340, s8
                  csrrci       t6, 0x340, 19
                  xor          s2, a4, s2
                  addw         s4, zero, gp
                  xori         s9, s3, 1234
                  remw         t4, t2, s6
1314:             divw         s3, a2, t1
                  slliw        a2, a0, 17
                  sltiu        zero, t1, -1999
                  divw         t6, s10, a7
1318:             slliw        s5, a1, 29
                  fence.i
                  lui          a7, 1000850
                  csrrs        s11, 0x340, s6
                  bne          gp, a6, 1328f
                  csrrsi       t1, 0x340, 0
                  sllw         s0, zero, s0
                  csrrw        ra, 0x340, s0
                  slti         s5, t3, 438
                  divw         t4, ra, s6
1328:             csrrc        s6, 0x340, s0
                  csrrci       sp, 0x340, 0
                  csrrci       s4, 0x340, 0
                  sltu         a1, t5, a7
                  mulhu        t2, zero, t0
                  srl          s9, t5, sp
                  xor          s5, gp, sp
                  csrrs        t3, 0x340, zero
                  csrrc        s2, 0x340, ra
                  blt          a5, a5, 1347f
                  ori          s1, a2, -1723
                  beq          s7, s6, 1347f
                  or           s6, a2, a3
                  csrrw        s6, 0x340, t1
                  blt          a6, ra, 1351f
                  fence.i
                  mulh         a2, a4, s11
                  remu         s4, s0, s3
                  bge          ra, ra, 1361f
1347:             slt          s8, t0, a0
                  csrrc        a7, 0x340, s6
                  div          a4, s10, t3
                  mulh         t1, a1, sp
1351:             slli         t0, s5, 59
                  slt          t1, s6, a4
                  srlw         a0, t4, t0
                  remuw        t4, sp, t1
                  sll          s7, s8, zero
                  srliw        s4, ra, 24
                  xori         s10, t1, 814
                  subw         t1, t1, t5
                  remu         s0, s7, s9
                  bge          a1, tp, 1362f
1361:             fence
1362:             fence
                  divuw        tp, zero, t4
                  xori         t4, a2, -725
                  slti         a1, zero, 1766
                  bge          t6, zero, 1380f
                  addiw        a7, sp, 616
                  mulhsu       a4, zero, s1
                  csrrci       gp, 0x340, 0
                  srl          t4, t4, a5
                  nop
                  srli         s4, s4, 40
                  srliw        t0, s3, 3
                  csrrc        a1, 0x340, t0
                  sltiu        zero, a4, -1847
                  slliw        tp, zero, 0
                  sraw         a2, a0, s9
                  csrrci       t4, 0x340, 21
                  subw         sp, a5, s8
1380:             sraiw        s6, s9, 29
                  remu         s1, a7, a5
                  sll          s1, t1, s6
                  ori          a0, ra, 1199
                  sub          a4, a2, t4
                  srliw        s1, zero, 4
                  div          s2, a7, a6
                  lui          s8, 480841
                  divuw        a1, a1, a0
                  xori         a7, s1, 165
                  srlw         s9, t0, a4
                  .4byte 0x00100073 # ebreak
                  addw         s9, t0, s1
                  subw         a3, s9, s1
                  bge          t5, t5, 1404f
                  .4byte 0x00100073 # ebreak
                  sraw         s9, a1, s3
                  fence
                  csrrsi       a3, 0x340, 0
                  bne          s0, t0, 1414f
                  divw         a3, zero, s9
                  csrrc        s6, 0x340, a7
                  and          a3, s4, t6
                  csrrs        t4, 0x340, t0
1404:             srlw         a0, t3, s0
                  fence.i
                  csrrc        a4, 0x340, s11
                  srl          s0, t4, t2
                  csrrc        s5, 0x340, gp
                  div          s6, s11, a4
                  csrrw        ra, 0x340, s0
                  slli         t6, s9, 32
                  sraiw        s8, a3, 19
                  and          a0, gp, a3
1414:             bge          s9, tp, 1422f
                  rem          t0, tp, s6
                  div          s4, a0, a3
                  auipc        s10, 428798
                  csrrsi       a1, 0x340, 0
                  lui          t1, 212376
                  addiw        t3, t4, 96
                  slliw        a3, a6, 14
1422:             sltu         s10, t3, zero
                  srai         s11, t6, 30
                  beq          gp, t2, 1426f
                  xori         t1, a5, 1364
1426:             sraw         tp, t0, a6
                  rem          s10, s3, s4
                  beq          a5, gp, 1437f
                  sll          s0, sp, s10
                  sraw         t3, zero, a0
                  csrrwi       zero, 0x340, 17
                  csrrw        s1, 0x340, s8
                  .4byte 0x00100073 # ebreak
                  mul          a7, s9, a5
                  remu         a1, s10, t4
                  bgeu         s4, s3, 1451f
1437:             srl          s1, s10, a2
                  divu         a3, a2, t0
                  nop
                  bne          a5, t3, 1458f
                  srl          ra, s11, t4
                  bne          s9, t6, 1462f
                  srliw        s6, s10, 8
                  sllw         a3, s3, a0
                  mulhsu       a4, s2, s2
                  bltu         sp, a1, 1457f
                  beq          t4, s5, 1458f
                  .4byte 0x00100073 # ebreak
                  lui          s3, 524727
                  fence
1451:             csrrwi       t6, 0x340, 2
                  addi         s7, a5, -1363
                  subw         t2, t5, a0
                  bne          t4, s9, 1473f
                  srai         t4, t5, 57
                  csrrci       s9, 0x340, 0
1457:             rem          s11, s9, s0
1458:             rem          s11, a1, t1
                  addi         s10, a4, -1206
                  bne          t0, s8, 1476f
                  remuw        a1, ra, tp
1462:             srli         tp, s6, 54
                  div          s5, a6, s0
                  sub          s8, ra, s1
                  srli         a0, t6, 19
                  bgeu         s0, s11, 1486f
                  fence
                  addiw        zero, t3, -1068
                  auipc        a0, 1001371
                  beq          a0, s7, 1475f
                  blt          s9, s6, 1490f
                  slt          s11, t1, zero
1473:             mulhsu       s9, s1, a3
                  sll          s3, t5, t1
1475:             .4byte 0x00100073 # ebreak
1476:             bne          s10, a7, 1490f
                  csrrs        t3, 0x340, s7
                  sltu         a7, s7, a0
                  divuw        t1, t2, t1
                  andi         s10, s0, -513
                  xori         s0, a0, -1369
                  bge          a2, s9, 1497f
                  sll          s5, a2, a5
                  auipc        t1, 739761
                  fence.i
1486:             sraw         t4, s3, s5
                  csrrs        t2, 0x340, s6
                  bne          a5, a6, 1508f
                  sraw         t1, ra, s7
1490:             divuw        ra, t5, a7
                  mulhu        a3, t0, s9
                  xori         a7, s2, -1235
                  mulh         t6, a4, s4
                  csrrw        sp, 0x340, s0
                  and          s4, s4, s0
                  sltiu        s1, s3, 966
1497:             nop
                  sll          t6, a1, a4
                  beq          sp, s5, 1509f
                  remw         s9, s8, sp
                  srlw         s9, a4, s0
                  sll          a7, a7, gp
                  mulhu        t4, t5, s7
                  csrrc        s1, 0x340, t1
                  slt          t6, s0, ra
                  srliw        s6, s7, 12
                  csrrs        s2, 0x340, a5
1508:             .4byte 0x00100073 # ebreak
1509:             auipc        s0, 740805
                  subw         s7, a4, s5
                  andi         a7, zero, -1465
                  csrrs        s9, 0x340, t5
                  divw         sp, s1, sp
                  fence.i
                  auipc        s7, 937904
                  xor          s8, s7, s0
                  csrrw        a2, 0x340, s7
                  mulh         s0, ra, t4
                  csrrw        a1, 0x340, t4
                  sraiw        s5, t5, 12
                  bltu         a1, s8, 1527f
                  srai         s6, a0, 14
                  sltu         t2, t5, t2
                  addiw        t6, sp, -1128
                  csrrwi       a4, 0x340, 27
                  xori         s6, tp, -336
1527:             addiw        s6, t1, -458
                  remuw        t1, t6, a3
                  div          tp, a0, a2
                  addiw        a0, t2, -546
                  add          t1, t1, s9
                  ori          s5, s8, 1032
                  csrrwi       s8, 0x340, 3
                  andi         a0, a3, -1954
                  auipc        a2, 729073
                  csrrci       s6, 0x340, 23
                  addi         gp, ra, 1745
                  sub          a1, s6, t2
                  divu         tp, gp, s1
                  slliw        a7, s2, 0
                  slti         s2, a7, -209
                  remuw        sp, a1, a1
                  addw         t4, s1, zero
                  sraw         t0, s10, s3
                  sra          tp, a4, a0
                  bltu         s1, a5, 1555f
                  add          s10, tp, gp
                  divu         s11, s2, s1
                  mulw         s1, s7, a6
                  auipc        s5, 1018183
                  bltu         sp, s2, 1553f
                  sltiu        s11, a7, -1846
1553:             srli         s11, t6, 22
                  nop
1555:             remuw        t2, a5, tp
                  srai         tp, a1, 23
                  andi         t1, sp, 436
                  div          s8, tp, s9
                  csrrw        s5, 0x340, t0
                  bge          a2, s2, 1573f
                  nop
                  bne          gp, s4, 1582f
                  addiw        gp, s1, 222
                  remuw        t3, t6, t4
                  divw         s0, sp, s8
                  addiw        s11, gp, 464
                  csrrc        s2, 0x340, a5
                  addiw        a3, s8, 953
                  and          a2, a3, s1
                  csrrc        t1, 0x340, s9
                  div          ra, a5, s0
                  slti         s8, tp, 1261
1573:             slliw        zero, zero, 4
                  sltiu        sp, a5, 440
                  add          ra, s5, sp
                  andi         sp, t4, -897
                  divu         s5, s8, s2
                  fence
                  mulhu        t6, a2, a7
                  srliw        s5, a3, 12
                  divw         s7, zero, s10
1582:             csrrw        gp, 0x340, s4
                  add          s4, t1, s9
                  sraiw        a3, t3, 0
                  mul          a7, s0, t3
                  slliw        s1, t2, 3
                  bne          s0, t1, 1591f
                  csrrs        s0, 0x340, s6
                  srli         zero, s11, 6
                  srlw         s5, a7, zero
1591:             csrrc        t0, 0x340, zero
                  div          t1, s4, s6
                  mulhu        t3, t4, a1
                  remuw        s5, a0, sp
                  csrrw        a4, 0x340, a4
                  div          t2, s5, s1
                  remuw        a3, s4, t0
                  blt          s5, s11, 1600f
                  div          s0, a1, t0
1600:             sltu         a3, zero, t3
                  srliw        a1, gp, 28
                  sra          s6, a5, a6
                  mul          a4, a0, s2
                  fence.i
                  srai         s5, s11, 23
                  bgeu         t5, t5, 1622f
                  auipc        a4, 982179
                  divw         t6, s6, s9
                  and          sp, s7, t6
                  srli         t4, t1, 8
                  blt          s1, t5, 1631f
                  nop
                  rem          a4, t5, s3
                  srlw         s5, s3, a4
                  sraiw        s9, a1, 12
                  sra          s1, a4, t2
                  mul          a2, zero, s6
                  sllw         s9, t6, s0
                  beq          s0, ra, 1627f
                  csrrci       s3, 0x340, 0
                  sra          s4, s6, zero
1622:             xori         s6, s10, -342
                  and          s1, t2, a5
                  srli         s7, a3, 56
                  mulhu        t2, a3, sp
                  sltiu        a0, a4, 592
1627:             addiw        s10, s0, 1811
                  csrrwi       s10, 0x340, 24
                  xori         s8, a3, -369
                  ori          s1, t5, -1201
1631:             sllw         s8, t1, s8
                  mulhu        sp, sp, a7
                  add          a0, s1, s10
                  divu         ra, gp, t6
                  div          a3, zero, ra
                  sraiw        tp, a6, 11
                  mulhu        a0, t4, s10
                  remuw        s6, t4, a7
                  and          a4, s9, s6
                  fence.i
                  ori          t3, s0, -1015
                  slliw        ra, t0, 10
                  csrrs        s7, 0x340, t1
                  remw         t6, s0, t5
                  sraiw        a7, s10, 30
                  csrrw        sp, 0x340, s11
                  slti         s6, a1, 912
                  bne          s10, a6, 1667f
                  slli         s6, a3, 61
                  blt          s2, a3, 1658f
                  bgeu         s11, a2, 1670f
                  nop
                  bgeu         a7, ra, 1664f
                  andi         a3, s0, 369
                  beq          s0, s9, 1657f
                  nop
1657:             slliw        t4, s7, 12
1658:             beq          zero, a5, 1667f
                  mul          s4, s11, t1
                  sllw         tp, tp, a4
                  mulh         s8, t5, a0
                  blt          s10, a2, 1677f
                  csrrs        t1, 0x340, t1
1664:             divu         t0, s11, zero
                  mulhu        a0, s9, s9
                  auipc        s4, 557020
1667:             csrrwi       gp, 0x340, 8
                  csrrc        s4, 0x340, s11
                  slti         t2, s8, 1766
1670:             mul          a7, ra, a6
                  or           s7, s10, a7
                  srliw        tp, t6, 23
                  bgeu         s3, ra, 1693f
                  csrrw        s8, 0x340, s9
                  mulh         a0, t2, s10
                  csrrc        a2, 0x340, s0
1677:             remuw        zero, gp, s4
                  remw         s1, s3, sp
                  slliw        s8, tp, 4
                  sraw         s5, s6, t0
                  fence
                  bgeu         sp, t1, 1684f
                  ori          a3, a4, -2013
1684:             srl          s0, s7, a2
                  mulhu        t2, sp, s10
                  ori          zero, t2, -1250
                  srl          a0, a5, sp
                  sra          t4, s11, a4
                  remuw        s9, tp, gp
                  remuw        s1, a3, s8
                  subw         s1, gp, s2
                  fence
1693:             sub          ra, s9, t4
                  divuw        s1, s10, t2
                  nop
                  csrrw        s10, 0x340, a0
                  sraiw        s4, s5, 21
                  nop
                  slli         t0, s2, 33
                  csrrsi       t6, 0x340, 0
                  remuw        s11, a5, s8
                  addiw        a1, sp, -1639
                  srlw         s10, gp, t5
                  fence.i
                  mul          zero, s0, s11
                  bgeu         a1, t0, 1710f
                  and          s4, a2, t4
                  add          s3, a6, gp
                  mulw         ra, a4, t6
1710:             csrrw        s11, 0x340, a7
                  fence
                  mulh         s5, a2, t1
                  srl          s0, a0, zero
                  ori          s2, a2, 1523
                  srliw        t6, s4, 26
                  divw         s8, t5, s7
                  slti         s9, t5, -1192
                  subw         a7, gp, s4
                  slti         a0, s2, 1430
                  remu         s1, s5, a2
                  csrrs        a0, 0x340, s2
                  divuw        s8, a0, gp
                  xori         sp, a3, 1233
                  slti         t4, s8, 1543
                  bge          a4, t5, 1745f
                  or           s9, sp, s11
                  csrrs        a2, 0x340, a3
                  and          ra, s4, sp
                  sub          s11, a5, s10
                  xori         t1, s1, 1182
                  slti         t3, tp, -1511
                  mulw         t0, a4, a5
                  lui          t2, 529612
                  bgeu         t2, a4, 1753f
                  div          t3, sp, s0
                  csrrsi       a1, 0x340, 6
                  srl          zero, t2, gp
                  srl          a4, s0, a4
                  addw         ra, t1, s4
                  remuw        s11, t0, t0
                  add          ra, t3, a7
                  addw         s5, t3, t4
                  mulw         s9, t0, gp
                  xori         gp, s3, -1972
1745:             div          s9, s7, zero
                  mulhu        a4, t6, s11
                  blt          t3, a2, 1757f
                  csrrc        s10, 0x340, gp
                  srli         s8, t2, 52
                  sllw         sp, s3, a6
                  subw         s3, a6, s8
                  bne          a2, ra, 1763f
1753:             auipc        s5, 59002
                  csrrci       a7, 0x340, 18
                  sraiw        a3, tp, 11
                  fence.i
1757:             div          s1, a7, s10
                  bne          a1, ra, 1772f
                  remuw        s10, t4, s8
                  addi         a7, s2, 659
                  csrrc        a2, 0x340, s10
                  mulhsu       a7, a0, t4
1763:             beq          a5, s8, 1771f
                  bgeu         a4, s11, 1774f
                  div          s9, t5, s0
                  srai         t2, t5, 23
                  srlw         s2, s6, s4
                  sllw         s9, s9, s11
                  remw         t3, s1, t2
                  slt          s9, a6, s5
1771:             and          t4, s6, a3
1772:             csrrwi       t1, 0x340, 25
                  slliw        s5, a5, 17
1774:             subw         t1, t6, t5
                  lui          a4, 172162
                  addi         a0, t0, -1400
                  csrrs        t4, 0x340, ra
                  fence.i
                  beq          s9, ra, 1799f
                  xori         a7, s10, -1544
                  srli         t3, ra, 36
                  rem          t0, s3, a6
                  slt          s6, s4, a3
                  xor          s11, s4, s4
                  andi         s4, a7, -716
                  xori         a4, zero, 561
                  remw         zero, t0, zero
                  or           s4, t5, s6
                  lui          a1, 1042928
                  srlw         gp, tp, s0
                  sll          s10, t2, s7
                  divu         s11, a0, s8
                  addiw        tp, s9, -1152
                  sra          s0, t0, s0
                  sra          s5, t0, a1
                  csrrw        s8, 0x340, a4
                  ori          s6, a4, 110
                  remu         s4, s0, s0
1799:             remuw        tp, t4, a7
                  fence
                  nop
                  remw         t1, s0, a5
                  or           t6, ra, t1
                  mulhsu       a2, s2, zero
                  beq          a2, a5, 1823f
                  remu         s8, s7, t4
                  divu         s2, s10, t5
                  fence.i
                  slli         s4, t0, 18
                  sltu         a7, a4, t1
                  slti         a7, s9, 52
                  sra          t1, zero, s0
                  lui          s6, 664596
                  divu         zero, t5, s8
                  fence
                  and          s0, t3, t6
                  remuw        t3, a7, s11
                  remuw        s1, s10, s11
                  srliw        a7, tp, 9
                  csrrwi       a4, 0x340, 8
                  remuw        s2, t6, s7
                  sra          s10, a4, zero
1823:             addi         t6, t4, -652
                  sltu         t0, s7, a6
                  mulhsu       s3, t6, s3
                  subw         s2, a6, t5
                  sub          zero, s2, gp
                  srl          gp, a5, a2
                  blt          a1, s4, 1849f
                  csrrs        a4, 0x340, s2
                  divu         t3, tp, s10
                  .4byte 0x00100073 # ebreak
                  add          a2, t2, s5
                  bltu         ra, s10, 1850f
                  remu         s1, s4, a0
                  sraiw        t4, a7, 31
                  addw         s0, s6, t2
                  srlw         ra, a3, a2
                  srlw         s11, a2, a6
                  remw         s3, s11, s8
                  ori          s9, t5, 1528
                  add          s5, s1, t3
                  bgeu         a4, a4, 1845f
                  divw         t0, t4, t2
1845:             sltu         s6, t0, t1
                  mulhu        s7, a4, gp
                  slti         s10, t4, 1939
                  srliw        s0, a5, 5
1849:             addw         s0, tp, s11
1850:             addw         s3, s9, a6
                  csrrw        s9, 0x340, a1
                  sraw         a0, sp, a0
                  .4byte 0x00100073 # ebreak
                  addiw        t1, s11, 701
                  csrrwi       t3, 0x340, 27
                  fence.i
                  la           gp, region_1+1557 #start load_store_instr_stream_1
                  lbu          t4, 12(gp)
                  la           s7, region_1+1132 #start load_store_instr_stream_0
                  lbu          tp, -3(gp)
                  sb           t3, 5(gp)
                  lb           s1, -35(s7)
                  sb           t1, 13(gp)
                  lb           tp, -10(gp)
                  sb           s3, 63(s7)
                  sb           sp, 5(s7)
                  lh           s10, 1(gp) #end load_store_instr_stream_1
                  lb           sp, 52(s7)
                  sb           a1, -7(s7)
                  lb           a0, 11(s7)
                  ld           a0, -28(s7) #end load_store_instr_stream_0
                  mul          a7, s1, t5
                  csrrw        gp, 0x340, s8
                  mul          a1, s1, a2
                  beq          s1, a3, 1869f
                  sltu         a3, zero, t3
                  csrrci       a3, 0x340, 0
                  addiw        t1, s11, -1488
                  bgeu         t4, s8, 1879f
                  remuw        ra, s6, s3
                  xori         a2, tp, 782
                  remw         sp, a6, t1
                  beq          s11, s5, 1873f
1869:             addi         a4, a4, 1687
sub_5_33:         jal          t1, 5f
0:                jal          s10, 19f
1:                jal          t1, 7f
2:                jal          s6, 9f
3:                jal          a3, 15f
4:                jal          gp, 25f
5:                jal          ra, 26f
6:                jal          ra, 14f
7:                jal          ra, 28f
8:                jal          ra, 23f
9:                jal          ra, 8b
10:               jal          ra, 22f
11:               jal          s11, 18f
12:               jal          a4, 27f
13:               jal          ra, 12b
14:               jal          ra, 1b
15:               jal          ra, 29f
16:               jal          ra, 17f
17:               jal          t1, 24f
18:               jal          ra, 10b
19:               jal          t1, 11b
20:               jal          t1, 13b
21:               jal          t1, 2b
22:               jal          t1, 21b
23:               jal          t1, 3b
24:               jal          t0, 4b
25:               jal          t1, 6b
26:               jal          ra, 20b
27:               jal          t1, 16b
28:               jal          gp, 0b
29:               mul          a2, s10, s0
                  remw         s11, ra, s3
                  auipc        t2, 301719
                  div          a1, a5, zero
1873:             srai         ra, s9, 17
                  rem          s11, t4, sp
                  divu         sp, t6, s11
                  addw         zero, a3, t2
                  lui          ra, 228933
                  sllw         sp, sp, s11
1879:             remu         a2, a4, t5
                  slli         zero, s5, 35
                  addiw        tp, t1, 738
                  mulhu        s10, s5, a3
                  auipc        a3, 674521
                  .4byte 0x00100073 # ebreak
                  slliw        s7, a2, 30
                  xor          t3, a4, a0
                  remu         s10, s6, a5
                  slt          t6, s5, t5
                  mulhu        t6, a2, s3
                  mul          t6, a6, a5
                  srliw        t6, t4, 3
                  bne          t4, t6, 1898f
                  nop
                  xori         t6, s1, -1325
                  csrrwi       a2, 0x340, 18
                  ori          t2, s1, 1707
                  sra          s11, s4, sp
1898:             csrrc        t3, 0x340, a6
                  addi         s10, s9, -658
                  mulh         s9, s5, s4
                  csrrwi       s2, 0x340, 15
                  sltiu        tp, t5, -618
                  divu         a7, gp, sp
                  csrrci       s10, 0x340, 22
                  slt          s3, zero, tp
                  divu         s5, s5, a5
                  nop
                  mul          s2, sp, s6
                  auipc        t1, 850303
                  mulhu        ra, s7, ra
                  sub          s10, s3, s2
                  sub          a2, t2, a2
                  srl          s3, t5, t6
                  bgeu         s10, s3, 1934f
                  bne          s10, a1, 1934f
                  div          t0, a5, t5
                  remu         t6, s10, s6
                  mul          sp, s4, t6
                  sll          s3, s0, t0
                  csrrw        t6, 0x340, a0
                  divw         s11, s7, t3
                  and          sp, a2, a5
                  mulh         t0, a0, sp
                  csrrwi       s5, 0x340, 5
                  mulhu        t2, s1, t0
                  sltiu        a0, t1, 1255
                  mul          t2, s1, a4
                  bge          t1, t1, 1943f
                  bltu         zero, tp, 1942f
                  csrrw        s2, 0x340, sp
                  csrrw        a2, 0x340, a5
                  srliw        s6, a0, 20
                  blt          gp, s7, 1949f
1934:             sll          t4, a4, sp
                  sub          a7, zero, t4
                  blt          s1, s9, 1955f
                  fence.i
                  srlw         s9, s3, s10
                  mul          a2, a1, a2
                  srli         s10, s1, 35
                  csrrc        t3, 0x340, t4
1942:             andi         s6, t3, -1100
1943:             divu         t4, ra, t3
                  blt          a4, sp, 1954f
                  remuw        s11, s10, s1
                  mulh         t1, s3, s8
                  andi         s2, s11, 870
                  divw         a1, t4, t6
1949:             srai         a7, s11, 43
                  add          s9, s7, t4
                  bgeu         sp, s5, 1966f
                  sll          a2, s6, t3
                  ori          s4, t3, 99
1954:             srai         a1, a3, 26
1955:             srl          zero, tp, s10
                  lui          tp, 759976
                  add          s2, a2, a0
                  slli         s1, a5, 18
                  csrrw        s8, 0x340, s9
                  blt          s2, sp, 1979f
                  andi         a3, t0, 1193
                  xori         a7, zero, 687
                  add          a2, s1, t4
                  slti         t2, a7, 1885
                  bltu         s3, tp, 1975f
1966:             remuw        s6, a4, a2
                  sraiw        a0, t6, 7
                  blt          gp, s11, 1976f
                  srliw        t0, a5, 23
                  srliw        s0, s7, 19
                  mul          t2, a2, s1
                  remw         s8, a7, s2
                  sraw         a7, s2, s0
                  srliw        a4, a4, 14
1975:             xor          t4, sp, s8
1976:             subw         ra, a3, s11
                  fence
                  sraiw        s8, a3, 11
1979:             mulh         gp, s8, a1
                  sraw         gp, a1, s4
                  ori          t3, tp, 1593
                  xori         s6, sp, -628
                  mul          a2, s3, a0
                  xor          t0, a2, t0
                  sraiw        s0, t0, 18
                  divuw        s2, a6, tp
                  slt          t2, ra, s3
                  remu         s1, t3, a5
                  andi         tp, zero, -898
                  divw         a2, s8, a7
                  add          sp, s3, s6
                  and          s3, s8, gp
                  xori         s5, s11, 1559
                  ori          t2, gp, 1203
                  andi         zero, s0, -1769
                  mulhsu       t1, s4, zero
                  sraiw        gp, s5, 19
                  csrrc        a2, 0x340, s7
                  srai         s4, a0, 24
                  xor          s6, t0, t3
                  bne          s2, a2, 2017f
                  divw         a0, t6, gp
                  .4byte 0x00100073 # ebreak
                  csrrci       s9, 0x340, 16
                  sltu         sp, t4, s3
                  slli         s8, s7, 13
                  srli         t0, t2, 31
                  csrrwi       a3, 0x340, 24
                  sltiu        s4, a5, -1893
                  sraw         s1, t5, a5
                  add          s3, t1, t4
                  rem          t2, t2, a1
                  slti         ra, s5, -107
                  slliw        sp, t0, 28
                  divuw        tp, a1, s0
                  srlw         s3, s4, a2
2017:             sllw         s0, s6, gp
                  slti         s1, s5, -1074
                  csrrsi       a3, 0x340, 19
                  .4byte 0x00100073 # ebreak
                  sraiw        s9, s7, 3
                  sraiw        s4, t0, 21
                  slli         a4, t2, 41
                  csrrc        tp, 0x340, s8
                  fence
                  csrrc        a2, 0x340, s0
                  csrrw        s6, 0x340, t1
                  sltu         s7, a3, a2
                  fence
                  mulw         s8, s3, t5
                  andi         s2, a3, -785
                  sltiu        s0, a6, 1869
                  sraiw        s11, a2, 7
                  mulhu        a0, a6, t0
                  sltu         a7, t0, s3
                  mulh         s6, s8, s10
                  sllw         s2, tp, t4
                  csrrsi       s6, 0x340, 0
                  bltu         t6, gp, 2059f
                  sub          s6, a3, t5
                  xori         t6, gp, -1210
                  srlw         t3, a3, a5
                  csrrwi       s1, 0x340, 3
                  bge          s8, a2, 2050f
                  fence.i
                  csrrci       gp, 0x340, 18
                  srlw         s6, a5, t0
                  csrrsi       a1, 0x340, 0
                  srli         sp, s0, 10
2050:             csrrw        a1, 0x340, t5
                  nop
                  srlw         t4, a7, t3
                  mulhu        a4, s2, a6
                  srl          s4, t2, a7
                  sra          s8, zero, a7
                  remw         t1, t5, a5
                  rem          s11, t4, s9
                  ori          s11, s7, -1831
2059:             mulw         s0, s7, sp
                  auipc        t1, 794433
                  slli         s3, a2, 54
                  remuw        a7, s5, t5
                  auipc        s10, 158362
                  .4byte 0x00100073 # ebreak
                  lui          s2, 1038000
                  nop
                  srlw         a7, s2, s9
                  blt          s6, s10, 2088f
                  sltiu        s9, s11, 824
                  sll          t1, a4, a2
                  slli         s10, s8, 9
                  bgeu         s10, s2, 2074f
                  divuw        s2, s1, s1
2074:             mulw         s1, t2, sp
                  mulw         s0, a0, t5
                  sltiu        ra, t4, 1072
                  slt          s4, tp, gp
                  rem          t0, s4, t1
                  csrrwi       s11, 0x340, 23
                  bgeu         s8, s7, 2088f
                  remw         t6, a5, s2
                  addw         s3, s1, t1
                  remw         s10, zero, zero
                  mulhsu       sp, s4, t0
                  srlw         t2, a2, t0
                  srl          a3, ra, s8
                  csrrw        ra, 0x340, t1
2088:             divw         a4, s4, t2
                  bltu         a7, a6, 2102f
                  bge          tp, tp, 2105f
                  divu         t6, a5, a6
                  sraw         zero, t0, ra
                  csrrsi       a1, 0x340, 17
                  nop
                  csrrw        a4, 0x340, t0
                  bne          gp, s0, 2116f
                  bge          s1, s1, 2106f
                  fence.i
                  slti         zero, zero, 1355
                  ori          t6, s7, -1794
                  or           s0, t5, a3
2102:             fence
                  mul          t6, s5, a5
                  srai         s3, s0, 26
2105:             slti         t4, s6, -1639
2106:             rem          t6, s6, t1
                  mulhsu       s10, t3, a7
                  bgeu         s11, s11, 2110f
                  divu         s8, a7, s5
2110:             slliw        a1, s7, 11
                  mulhu        s11, t5, t5
                  csrrw        s9, 0x340, t3
                  addiw        zero, t4, 100
                  sraw         zero, t3, a7
                  andi         a4, s2, 651
2116:             csrrc        s2, 0x340, s1
                  sub          sp, s3, t4
                  srliw        s0, a5, 8
                  sub          a2, t0, t2
                  xor          t2, t2, a4
                  divuw        t3, t3, a2
                  subw         s9, s1, a0
                  mulhsu       a3, a1, s0
                  add          sp, t0, s7
                  sllw         s4, a5, s8
                  srlw         s11, a3, s1
                  bgeu         t4, s6, 2147f
                  divw         t1, a7, t2
                  nop
                  sub          s8, t3, sp
                  beq          a0, s6, 2142f
                  sltu         a4, ra, tp
                  srli         a0, tp, 48
                  csrrsi       s0, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  srliw        t1, t5, 25
                  auipc        s0, 565375
                  divw         s5, a1, t2
                  sraiw        tp, t1, 15
                  csrrs        t1, 0x340, a0
                  remw         s5, s3, a0
2142:             mulhsu       s8, gp, t4
                  sub          tp, t4, t3
                  srli         t0, s9, 33
                  sll          t2, t6, t4
                  sllw         t3, s1, tp
2147:             mulw         t3, s1, t2
                  bge          tp, s3, 2163f
                  lui          t4, 370625
                  srli         s0, s11, 41
                  addw         s8, ra, s8
                  sltu         s10, s4, a2
                  sltu         sp, a7, a0
                  .4byte 0x00100073 # ebreak
                  sub          a3, zero, a4
                  sra          s10, a7, a2
                  auipc        sp, 48517
                  remu         s1, s0, t2
                  bltu         t5, a1, 2175f
                  srli         a4, gp, 57
                  bltu         t4, ra, 2175f
                  auipc        s6, 191673
2163:             csrrsi       a4, 0x340, 0
                  beq          s3, t5, 2169f
                  bgeu         s1, s6, 2184f
                  sltu         t2, s6, s7
                  beq          ra, s9, 2171f
                  csrrwi       s5, 0x340, 30
2169:             sub          a7, s3, t6
                  or           s5, s2, s5
2171:             and          a3, s10, a7
                  srliw        a0, s11, 7
                  csrrwi       t6, 0x340, 26
                  srlw         a3, s4, s10
2175:             remw         tp, s10, ra
                  divu         ra, a7, a3
                  remw         t6, a2, gp
                  andi         t0, sp, 110
                  csrrwi       zero, 0x340, 17
                  beq          a5, t6, 2191f
                  bge          s9, s1, 2190f
                  andi         a7, t5, 238
                  fence.i
2184:             sltu         s7, s7, ra
                  bgeu         t6, s7, 2205f
                  slli         a4, gp, 36
                  andi         s3, a2, -1457
                  remu         sp, t2, tp
                  bne          s7, s5, 2207f
2190:             auipc        a3, 986078
2191:             add          t3, zero, t1
                  bne          s11, s1, 2194f
                  or           s3, tp, t3
2194:             srliw        s8, t1, 23
                  mulw         s11, s5, t4
                  csrrsi       zero, 0x340, 0
                  and          t3, s0, a2
                  csrrc        t6, 0x340, a4
                  divu         s8, ra, t0
                  srli         t3, a5, 1
                  subw         s1, zero, s6
                  slti         s9, t2, -1144
                  xor          s9, a0, s7
                  srlw         t3, s11, s9
2205:             divw         zero, s1, a4
                  addw         t4, gp, t1
2207:             csrrci       t3, 0x340, 0
                  auipc        t0, 835524
                  .4byte 0x00100073 # ebreak
                  mulh         s6, t3, zero
                  fence.i
                  blt          s11, s3, 2214f
                  slti         s5, s5, 214
2214:             ori          s6, s6, 1040
                  mul          zero, s0, s11
                  srlw         ra, s10, t5
                  lui          ra, 712543
                  csrrwi       a4, 0x340, 1
                  addiw        s5, s2, 778
                  slt          a4, s8, a2
                  sll          t4, t4, t6
                  divuw        t2, s11, gp
                  addiw        s2, s11, -480
                  srli         a0, sp, 25
                  srlw         a0, t3, s10
                  div          s4, t5, s10
                  divu         a7, sp, a1
                  xori         s10, s11, -1196
                  bne          sp, s6, 2231f
                  mulw         a2, s1, s8
2231:             csrrwi       s11, 0x340, 28
                  bge          s2, ra, 2252f
                  sub          t6, t3, ra
                  csrrwi       t3, 0x340, 5
                  and          tp, a6, t1
                  rem          t1, a3, a2
                  csrrw        zero, 0x340, a2
                  sraiw        s9, a0, 22
                  rem          s3, tp, s7
                  bne          s9, a5, 2249f
                  slt          t4, s3, s8
                  csrrs        s6, 0x340, a3
                  srlw         a0, s0, s11
                  slli         s3, s1, 40
                  mulw         tp, a7, t2
                  .4byte 0x00100073 # ebreak
                  bne          s0, s8, 2258f
                  remuw        t4, tp, a4
2249:             srai         a4, gp, 21
                  bne          t1, a0, 2269f
                  csrrw        a2, 0x340, s1
2252:             sra          s10, s7, zero
                  bgeu         gp, t0, 2255f
                  subw         a1, a1, s7
2255:             slliw        s10, s7, 15
                  mulw         t1, a6, tp
                  remw         s11, s5, a0
2258:             divw         zero, a4, a6
                  bgeu         s0, t1, 2279f
                  addi         s9, s2, 1136
                  slliw        a0, t0, 20
                  sll          a7, s9, zero
                  sltiu        zero, s8, 1032
                  beq          s3, t0, 2273f
                  sraiw        zero, s3, 9
                  sllw         s11, s2, s8
                  csrrwi       gp, 0x340, 27
                  sllw         s1, t1, a3
2269:             bge          s3, a1, 2287f
                  slli         t6, s8, 63
                  lui          ra, 41481
                  slli         t2, s11, 51
2273:             blt          s7, s4, 2292f
                  mul          ra, tp, s4
                  sllw         t2, sp, zero
                  srli         tp, tp, 35
                  sltu         t6, gp, t4
                  subw         s1, t5, s8
2279:             nop
                  auipc        a0, 6549
                  sll          s1, s3, a0
                  sraiw        s10, s0, 29
                  andi         a2, tp, 1450
                  slti         a0, s1, -3
                  addw         a0, zero, t3
                  xori         s11, t1, 693
2287:             srl          t4, t5, t0
                  remuw        a1, a4, t4
                  addi         sp, tp, 687
                  slliw        ra, tp, 4
                  remw         ra, t2, zero
2292:             bge          sp, s1, 2307f
                  sraiw        a7, t4, 1
                  xor          t2, ra, a2
                  csrrw        s9, 0x340, t2
                  remw         s10, a5, t3
                  sra          s4, s7, t6
                  mulhsu       s6, s11, s6
                  mulhu        t0, s4, s9
                  mul          a1, a3, s0
                  divw         a2, s7, s9
                  sll          ra, t4, t5
                  slliw        t0, s7, 15
                  csrrwi       a4, 0x340, 10
                  divw         t1, gp, gp
                  srai         a0, s5, 30
2307:             add          s5, a7, s5
                  ori          t0, a6, 1388
                  mulh         s4, s10, a3
                  bne          a7, t5, 2315f
                  addi         s11, zero, 9 #init loop 0 counter
                  xor          s6, a0, a6
                  csrrw        t2, 0x340, s8
                  addi         t4, zero, 13 #init loop 0 limit
                  srai         s0, s8, 16
sub_5_73_0_t:     remuw        s0, gp, a2
                  addi         s11, s11, 1 #update loop 0 counter
                  sraiw        s8, s8, 11
                  fence
                  blt          s11, t4, sub_5_73_0_t #branch for loop 0
                  mulhu        tp, tp, t1
                  subw         s8, t0, t0
                  fence.i
                  remu         s11, a1, a1
                  sra          ra, t5, s3
2315:             remw         a3, a4, a1
                  add          s7, s5, gp
                  sub          s7, s1, a1
                  mulhu        s4, t5, t0
                  bltu         t4, a2, 2339f
                  sllw         a2, a2, t0
                  srliw        a1, zero, 5
                  slti         t2, a5, 1864
                  sltu         a2, a6, s11
                  sraw         a0, a4, tp
                  csrrw        tp, 0x340, s0
                  sllw         s2, t2, a6
                  sub          s8, t0, t2
                  csrrc        s8, 0x340, a2
                  sltu         s0, s7, s6
                  sltu         s4, zero, a2
                  csrrc        s0, 0x340, zero
                  divuw        tp, s6, sp
                  csrrs        sp, 0x340, tp
                  sllw         zero, t1, a3
                  slli         a4, s1, 21
                  fence.i
                  sltiu        a1, a5, -35
                  sraiw        s1, s5, 3
2339:             sraiw        sp, s7, 13
                  slti         t3, sp, -614
                  srai         s11, s7, 23
                  or           tp, s2, zero
                  xori         a0, s1, -945
                  xor          a7, t6, s3
                  remw         s4, zero, gp
                  slliw        s2, ra, 11
                  slliw        s11, a0, 13
                  auipc        t4, 888773
                  slliw        s9, a4, 22
                  remuw        t1, zero, s5
                  .4byte 0x00100073 # ebreak
                  xori         t6, tp, -42
                  bge          a6, t6, 2363f
                  or           s2, a6, a3
                  srlw         gp, a5, a6
                  mulh         t6, sp, t2
                  xor          t4, a4, a1
                  divu         s10, s3, a5
                  srai         s6, t4, 9
                  csrrs        s10, 0x340, a0
                  sll          t2, s0, t4
                  csrrw        a4, 0x340, a7
2363:             slt          s0, sp, a2
                  srli         tp, t4, 13
                  bltu         s2, a3, 2373f
                  mulhsu       s2, tp, t0
                  mulhsu       t4, a5, s0
                  bgeu         t1, ra, 2388f
                  slli         sp, s2, 15
                  slliw        t0, s2, 17
                  lui          gp, 674948
                  remuw        gp, t3, a3
2373:             sra          a7, s5, t0
                  srl          t2, s2, s5
                  slliw        s7, s11, 15
                  rem          s9, gp, a6
                  srai         t0, t1, 10
                  fence.i
                  divu         zero, a2, t3
                  sllw         a3, a4, t6
                  blt          s1, s11, 2385f
                  csrrwi       t6, 0x340, 30
                  bge          s6, a2, 2389f
                  addi         s10, gp, -1494
2385:             slliw        a1, t0, 12
                  sll          s11, s0, t2
                  divw         s7, s3, s5
2388:             sub          t6, s8, s3
2389:             div          s0, a2, s6
                  ori          a1, tp, -1204
                  subw         a3, s9, s7
                  subw         s7, s4, s6
                  andi         a3, t6, 744
                  and          gp, t4, a5
                  rem          a1, s9, t6
                  csrrw        a1, 0x340, a1
                  bltu         t5, a3, 2412f
                  bgeu         s7, s9, 2418f
                  sraiw        s10, a1, 10
                  srlw         a4, gp, s7
                  divu         t0, a1, zero
                  sub          t4, a3, a1
                  add          t1, t1, t1
                  ori          a7, t3, -108
                  divw         s6, s4, t2
                  xori         s6, t1, -1681
                  divuw        tp, a2, a7
                  sra          t6, a2, a0
                  bge          a4, s5, 2420f
                  fence
                  srai         a4, t3, 53
2412:             srai         s9, a3, 41
                  sllw         s5, s4, s10
                  remu         s0, s6, a2
                  csrrc        zero, 0x340, sp
                  srli         t6, s6, 22
                  bgeu         s8, a5, 2431f
2418:             addi         s10, s9, -1856
                  sltiu        s5, t0, 1218
2420:             slliw        s6, s3, 18
                  csrrc        gp, 0x340, s6
                  srlw         s1, s3, gp
                  beq          a5, s6, 2439f
                  csrrwi       s11, 0x340, 9
                  csrrwi       zero, 0x340, 25
                  sraw         sp, s9, t3
                  sltiu        s2, a5, -1155
                  blt          a6, a1, 2438f
                  addi         t2, a1, -532
                  csrrwi       s7, 0x340, 23
2431:             .4byte 0x00100073 # ebreak
                  sltiu        t2, ra, 309
                  and          a2, s8, s8
                  bge          s6, sp, 2447f
                  mulw         t0, t6, a2
                  bgeu         s0, s11, 2444f
                  addi         sp, t0, 1779
2438:             addiw        s3, s9, -466
2439:             div          gp, a6, s9
                  beq          s6, t0, 2459f
                  slliw        s11, sp, 12
                  slliw        s9, gp, 11
                  div          a1, s7, s4
2444:             divuw        s1, s5, s3
                  or           t0, t4, s7
                  sltiu        s3, s10, -1659
2447:             nop
                  bge          s8, s0, 2464f
                  remuw        s4, sp, tp
                  nop
                  divu         sp, t2, t5
                  srl          s6, s3, tp
                  csrrw        s10, 0x340, t0
                  slliw        t3, s3, 21
                  subw         s3, ra, a2
                  subw         sp, s5, t3
                  csrrc        s0, 0x340, t2
                  rem          s8, a5, s9
2459:             mulhu        s5, s6, t4
                  divuw        s11, t2, s9
                  mulh         s11, t4, s9
                  srliw        t1, a1, 23
                  remw         a2, t0, a7
2464:             nop
                  divu         s3, t0, a6
                  blt          s2, a7, 2481f
                  subw         s3, s1, a6
                  csrrc        s2, 0x340, gp
                  subw         s9, a0, s7
                  or           s9, a7, s7
                  beq          s3, t3, 2491f
                  slt          zero, s6, s1
                  add          gp, t6, t1
                  srai         s8, t2, 7
                  lui          s9, 795540
                  ori          a7, s4, -1739
                  andi         tp, a1, 251
                  mulh         s2, s4, t6
                  bge          t4, s0, 2489f
                  addiw        t4, a1, -1552
2481:             addi         t3, s6, 1202
                  .4byte 0x00100073 # ebreak
                  auipc        t2, 853716
                  srliw        s6, a2, 13
                  add          s9, t6, a2
                  andi         t0, gp, 476
                  .4byte 0x00100073 # ebreak
                  xor          s7, s8, gp
2489:             .4byte 0x00100073 # ebreak
                  srl          s2, t6, a4
2491:             srli         s1, s11, 24
                  xor          s4, sp, ra
                  bltu         a1, s10, 2504f
                  sltiu        ra, sp, 525
                  srli         s2, a1, 41
                  sraiw        a1, t3, 8
                  addi         s10, a2, 980
                  addi         s5, s11, -446
                  csrrsi       a3, 0x340, 3
                  beq          t3, sp, 2514f
                  .4byte 0x00100073 # ebreak
                  addw         t0, s9, s1
                  srai         tp, a0, 55
2504:             mul          s9, t4, t5
                  csrrc        s9, 0x340, t6
                  divu         s9, s1, gp
                  divw         gp, s1, s7
                  mulhsu       s5, s10, a1
                  lui          t1, 589360
                  and          t3, sp, a2
                  srlw         s10, a0, s0
                  rem          a3, s8, a7
                  blt          s1, s0, 2533f
2514:             bltu         s6, a2, 2533f
                  csrrc        t3, 0x340, a4
                  srli         s11, zero, 58
                  remw         s3, t0, tp
                  sraiw        s0, s6, 12
                  bge          zero, t2, 2521f
                  sltiu        t0, s10, -995
2521:             fence
                  mulh         s4, t3, t3
                  slti         s4, t1, -107
                  sub          s7, t5, a0
                  slliw        tp, s2, 12
                  slli         s5, s6, 22
                  mulhu        t2, t6, t0
                  andi         a4, zero, 124
                  divw         a3, s10, a1
                  div          s7, t4, t5
                  srl          t3, a1, tp
                  sraiw        t6, s5, 3
2533:             beq          zero, a2, 2535f
                  fence
2535:             srli         a1, s0, 1
                  ori          t3, s8, 1673
                  addiw        gp, t6, -1400
                  srai         s10, t3, 40
                  remw         a7, s11, t1
                  addiw        sp, a7, -713
                  sraiw        t2, a4, 13
                  sllw         zero, s6, a1
                  .4byte 0x00100073 # ebreak
                  mul          t0, gp, t1
                  srli         zero, gp, 16
                  xor          s3, tp, t6
                  srliw        s7, t3, 14
                  xor          a7, sp, s10
                  sub          s5, t3, s7
                  slliw        s5, gp, 2
                  slli         s3, sp, 2
                  srli         a3, a7, 28
                  lui          s0, 140437
                  beq          s0, zero, 2565f
                  sllw         sp, s9, ra
                  csrrs        t4, 0x340, s3
                  nop
                  bltu         s7, s1, 2566f
                  mulh         gp, a2, t4
                  csrrs        t0, 0x340, s0
                  auipc        s0, 179370
                  slt          s6, a3, s11
                  slli         s2, s5, 4
                  rem          s7, a5, a3
2565:             csrrs        a1, 0x340, t4
2566:             csrrci       s5, 0x340, 13
                  rem          s4, a0, s11
                  sub          sp, sp, a4
                  beq          s11, t1, 2585f
                  srai         s10, s7, 28
                  xor          t2, a3, t5
                  slliw        gp, s2, 13
                  slliw        s7, sp, 17
                  sraw         s2, t1, t4
                  bgeu         t6, s5, 2583f
                  remuw        a7, s1, zero
                  divu         a7, sp, s4
                  ori          t1, t5, 1987
                  .4byte 0x00100073 # ebreak
                  srai         s8, zero, 30
                  sra          t6, s4, t2
                  div          t4, t2, zero
2583:             beq          t6, t3, 2602f
                  blt          a4, s10, 2600f
2585:             rem          t0, t0, t2
                  sraw         s11, t4, a6
                  srli         s4, t5, 23
                  srl          tp, t0, t4
                  slli         s4, t5, 13
                  sll          ra, sp, s7
                  bge          s2, s9, 2611f
                  sub          s5, t1, t6
                  mul          a7, s4, gp
                  addi         s8, a3, -1817
                  csrrwi       s10, 0x340, 12
                  auipc        t6, 440750
                  sllw         a0, s5, t1
                  csrrwi       s6, 0x340, 5
                  fence.i
2600:             beq          s3, t5, 2609f
                  bge          a4, s6, 2616f
2602:             fence.i
                  sraw         a1, a1, t1
                  mulh         s2, a0, a2
                  beq          a6, s3, 2624f
                  remu         t2, s11, s11
                  div          s4, t6, gp
                  sub          tp, ra, a6
2609:             div          s11, s1, s5
                  csrrci       t6, 0x340, 0
2611:             xor          s5, s1, a4
                  divw         s4, gp, sp
                  blt          s1, s1, 2633f
                  slli         s2, tp, 56
                  csrrc        a7, 0x340, s1
2616:             bgeu         t2, ra, 2626f
                  srliw        t4, s3, 1
                  mulw         a7, s4, a1
                  sltiu        ra, t2, -1019
                  slliw        s0, a7, 12
                  divw         t3, a4, t2
                  nop
                  mulh         a4, s8, sp
2624:             beq          a3, t4, 2639f
                  bltu         a3, ra, 2629f
2626:             beq          a2, zero, 2641f
                  sltu         s5, a7, t3
                  srliw        sp, s5, 21
2629:             beq          t6, s1, 2642f
                  csrrsi       a2, 0x340, 24
                  sub          s8, s6, s0
                  lui          zero, 1019397
2633:             csrrci       s10, 0x340, 0
                  andi         t6, a6, 773
                  csrrw        tp, 0x340, s10
                  .4byte 0x00100073 # ebreak
                  remw         s10, a1, zero
                  srlw         s8, s3, a4
2639:             and          ra, zero, s8
                  srlw         s7, s6, s4
2641:             mulw         s3, gp, a7
2642:             csrrsi       s5, 0x340, 0
                  and          s11, a1, t2
                  sll          a7, s4, s3
                  sllw         s2, sp, t0
                  slliw        s4, a7, 30
                  slti         s8, ra, 1665
                  sllw         t0, s8, s3
                  slt          s9, sp, s9
                  addw         a2, s5, tp
                  remuw        a2, s8, s2
                  sra          t2, t5, t2
                  sllw         t3, a1, s8
                  slt          gp, s4, s6
                  csrrw        s2, 0x340, s7
                  srai         a2, s4, 4
                  sra          a0, ra, a0
                  addiw        s6, zero, -773
                  sra          s9, zero, t1
                  .4byte 0x00100073 # ebreak
                  fence.i
                  and          sp, t6, t4
                  mulw         t6, s7, gp
                  srai         t4, a0, 6
                  andi         s7, a6, -1246
                  slliw        a2, a5, 1
                  or           s5, t5, t3
                  mul          t3, zero, t0
                  bne          s5, ra, 2675f
                  sraw         s8, tp, tp
                  and          a0, t4, s2
                  addi         s0, zero, -1586
                  or           s8, s2, a5
                  srliw        s11, sp, 16
2675:             remw         tp, t6, s11
                  addiw        s6, a7, -1519
                  fence
                  bne          a2, s2, 2680f
                  srl          s5, s11, s7
2680:             rem          ra, a0, s0
                  divu         s1, a6, s6
                  divuw        a7, s0, sp
                  rem          ra, s4, s2
                  srlw         a4, s1, t1
                  remu         s11, s3, a3
                  sra          s10, s6, s1
                  .4byte 0x00100073 # ebreak
                  addw         t2, t2, a1
                  subw         zero, a7, t4
                  srai         s8, s11, 30
                  sraw         t1, s1, a5
                  lui          sp, 229154
                  sraiw        a4, s9, 0
                  mulw         t3, tp, t6
                  slti         s4, ra, 1596
                  slti         s5, a4, 690
                  ori          s0, s2, 439
                  mulhsu       a4, t4, t1
                  and          s3, a1, s8
                  srlw         a7, zero, a7
                  slliw        s4, zero, 31
                  csrrc        s9, 0x340, s11
                  la           sp, region_1+1791 #start riscv_load_store_hazard_instr_stream_4
                  sb           t5, -88(sp)
                  sd           sp, -143(sp)
                  ld           t2, -143(sp)
                  lh           t1, 167(sp)
                  sh           t6, -35(sp)
                  lb           ra, -22(sp)
                  lb           a2, -22(sp)
                  sb           s11, 118(sp)
                  lbu          s8, 118(sp)
                  sb           t5, 75(sp)
                  fence.i
                  sh           a3, 75(sp)
                  lb           s10, -138(sp)
                  sb           s8, 23(sp) #end riscv_load_store_hazard_instr_stream_4
                  csrrsi       tp, 0x340, 5
                  bge          a2, t6, 2709f
                  nop
                  srai         s2, t5, 20
                  slliw        t1, ra, 17
                  csrrw        t4, 0x340, t0
2709:             sllw         s2, tp, s2
                  srai         s5, t6, 53
                  bge          s9, t2, 2720f
                  srliw        a2, s5, 17
                  xor          t6, a3, s11
                  bge          a0, a6, 2732f
                  remw         s2, s3, a3
                  xor          s9, s9, a0
                  or           s8, ra, t3
                  sra          a7, t1, t3
                  sraw         t1, s1, t1
2720:             remuw        a3, zero, a4
                  mulh         s11, a7, a7
                  sraiw        t3, a2, 1
                  remuw        gp, zero, s2
                  csrrw        s0, 0x340, s8
                  divu         a2, s6, a5
                  nop
                  csrrci       s2, 0x340, 27
                  srl          t2, s6, s6
                  csrrc        s4, 0x340, a5
                  srli         a7, s7, 14
                  divw         ra, gp, ra
2732:             divuw        zero, t1, t6
                  csrrci       t2, 0x340, 0
                  csrrwi       t3, 0x340, 22
                  or           s9, t0, s5
                  csrrsi       t3, 0x340, 23
                  slti         a7, a1, -985
                  add          t1, tp, a6
                  mulhsu       s11, t0, s6
                  sraiw        s8, t0, 17
                  fence
                  srliw        s3, s4, 14
                  sllw         s5, s4, zero
                  add          s5, a4, s4
                  blt          a0, s1, 2765f
                  csrrci       t1, 0x340, 0
                  csrrc        a0, 0x340, a2
                  fence
                  sltu         t0, t0, t4
                  srliw        ra, s9, 7
                  andi         s3, s6, 1668
                  divw         s3, t5, a2
                  csrrw        t2, 0x340, t5
                  remw         s7, a6, s0
                  .4byte 0x00100073 # ebreak
                  andi         a3, a7, 881
                  srliw        s2, a4, 20
                  csrrci       sp, 0x340, 28
                  sll          s9, a2, a1
                  fence
                  divuw        zero, t3, s3
                  slliw        a7, s2, 13
                  bne          a1, s2, 2783f
                  divuw        s10, a0, a5
2765:             rem          a4, t6, s10
                  mulw         a1, s0, s3
                  andi         t6, zero, 704
                  and          s11, tp, a6
                  sll          s7, s3, a5
                  beq          a0, s10, 2781f
                  remuw        s3, t0, s10
                  subw         s10, s2, t4
                  srliw        s3, t6, 14
                  auipc        a1, 993596
                  addiw        tp, s11, -1190
                  csrrsi       a0, 0x340, 0
                  sub          t4, s8, s7
                  sra          s6, tp, t6
                  addi         sp, t5, 1253
                  xor          a7, zero, s2
2781:             csrrci       s10, 0x340, 0
                  sltiu        a7, s11, -1503
2783:             mulhu        a0, a7, t1
                  auipc        t4, 422728
                  sra          s8, s11, s7
                  slli         s0, s6, 62
                  divu         a3, ra, s10
                  and          t3, zero, a0
                  sll          t6, ra, s11
                  xori         s11, a6, -1709
                  div          s9, a1, a1
                  sra          a4, a7, t2
                  csrrsi       sp, 0x340, 0
                  divu         s0, t0, a1
                  mulhsu       a4, s11, ra
                  remw         s5, t6, t4
                  srlw         s4, t4, tp
                  bge          s1, s11, 2817f
                  xor          s4, sp, s6
                  addw         t6, t3, s0
                  sraiw        a2, s6, 12
                  srl          t2, gp, a1
                  bne          t2, s3, 2818f
                  lui          a0, 488203
                  sllw         s4, t2, t2
                  mulh         sp, tp, a7
                  slt          t2, t3, tp
                  sraiw        t2, a7, 23
                  sltu         a2, s10, s2
                  .4byte 0x00100073 # ebreak
                  remu         s2, t1, s11
                  blt          t1, t0, 2814f
                  sub          a7, ra, s5
2814:             srliw        zero, s1, 5
                  lui          s0, 627534
                  sllw         ra, s3, a3
2817:             xori         s6, s10, 1780
2818:             sra          s0, s10, s9
                  div          a7, s9, t5
                  sraw         s8, s10, t0
                  fence.i
                  sll          s11, tp, s10
                  sll          s8, a7, s7
                  srai         sp, t3, 0
                  subw         a3, s0, a5
                  mulhsu       a2, a6, a7
                  srliw        a7, ra, 19
                  nop
                  or           s10, zero, a3
                  sllw         a7, gp, a0
                  csrrci       a0, 0x340, 0
                  srliw        s11, t4, 12
                  mulw         s6, s9, a7
                  slliw        s5, s5, 21
                  div          s10, s2, a1
                  and          s10, zero, t2
                  srliw        ra, t4, 1
                  beq          t2, s0, 2858f
                  sraw         zero, a6, a3
                  mulhsu       s7, s7, s2
                  fence
                  csrrw        gp, 0x340, gp
                  sltu         a4, s8, s8
                  subw         s4, s11, a1
                  mulh         t6, s7, s6
                  slliw        s6, t4, 20
                  sraiw        a7, s10, 29
                  divw         s5, s0, gp
                  nop
                  add          gp, a6, t2
                  div          s7, sp, zero
                  csrrsi       sp, 0x340, 3
                  csrrs        ra, 0x340, a3
                  sltiu        s7, s7, -127
                  sll          s3, s8, s4
                  csrrwi       a7, 0x340, 21
                  csrrc        s0, 0x340, s3
2858:             divw         s2, t1, a4
                  bne          s5, s8, 2865f
                  divuw        tp, zero, s3
                  fence
                  csrrs        a0, 0x340, s7
                  divuw        sp, gp, s8
                  .4byte 0x00100073 # ebreak
2865:             blt          t0, s6, 2884f
                  sra          t2, a2, a0
                  sltiu        t4, s3, -1717
                  blt          t6, zero, 2877f
                  bltu         t1, s10, 2877f
                  bgeu         sp, t3, 2872f
                  divu         t6, zero, s9
2872:             divu         a3, s4, a0
                  csrrc        a2, 0x340, a0
                  sra          sp, s6, a1
                  or           s9, a4, s3
                  bne          s2, s9, 2881f
2877:             mulh         a0, t2, tp
                  addw         gp, s7, s3
                  add          a1, a1, a0
                  remw         zero, s11, t5
2881:             divw         tp, s10, s6
                  srlw         s9, t2, s3
                  divuw        ra, s5, ra
2884:             slt          s10, s5, t6
                  srlw         ra, s11, t4
                  blt          a4, s0, 2899f
                  srlw         a1, t4, ra
                  addiw        s10, t2, 1802
                  csrrsi       gp, 0x340, 0
                  div          s10, a0, sp
                  fence.i
                  srli         t2, t2, 19
                  slt          sp, t2, a3
                  divuw        s7, a4, s8
                  divuw        a4, t1, t5
                  rem          s3, a5, gp
                  slti         s8, s9, -192
                  remu         t0, tp, s3
                  la           s11, region_1+644 #start riscv_load_store_hazard_instr_stream_11
                  srl          t0, zero, a4
                  sb           s10, 859(s11)
                  addi         a0, t5, -890
                  lbu          a3, 859(s11)
                  lbu          a0, 859(s11)
                  mulhu        a1, a2, a7
                  xori         a2, t3, -1995
                  sb           zero, 859(s11)
                  lb           t3, -265(s11)
                  .4byte 0x00100073 # ebreak
                  lhu          t6, 1318(s11)
                  lbu          s3, 1318(s11)
                  mulw         a0, a4, s6
                  lbu          s9, 1318(s11)
                  csrrw        s5, 0x340, s11
                  sh           a1, 1318(s11)
                  sb           a4, 1318(s11)
                  lhu          t0, 1318(s11)
                  lh           a0, 1318(s11)
                  sh           t1, 634(s11)
                  lb           s6, 634(s11)
                  lhu          tp, 634(s11) #end riscv_load_store_hazard_instr_stream_11
2899:             slli         t6, s0, 57
                  bltu         a4, gp, 2910f
                  srai         a3, s1, 5
                  csrrw        s6, 0x340, tp
                  csrrw        s5, 0x340, s2
                  csrrci       s9, 0x340, 24
                  addi         s11, t4, -1623
                  bne          t2, sp, 2908f
                  andi         s5, s1, 1490
2908:             bgeu         s3, s10, 2917f
                  bltu         a7, s0, 2917f
2910:             lui          a3, 190229
                  subw         s3, ra, t2
                  ori          tp, s6, -357
                  addi         sp, s2, -1604
                  bge          s0, a3, 2929f
                  subw         ra, a3, t2
                  srlw         a0, a5, ra
2917:             bne          a2, s11, 2927f
                  mulh         a1, sp, s2
                  bne          a2, t2, 2923f
                  slt          s8, a7, a5
                  sub          t2, a1, s2
                  or           s7, s10, t3
2923:             sra          ra, t2, s10
                  srliw        s0, a6, 19
                  addiw        a3, s5, 370
                  divu         s3, s10, a7
2927:             slt          t2, a0, sp
                  mulh         s3, a3, a7
2929:             mulhsu       s4, t0, a5
                  srlw         s6, s3, a5
                  csrrc        zero, 0x340, t0
                  remuw        t3, a4, tp
                  sll          t1, s11, a1
                  srliw        s7, s9, 15
                  csrrc        s1, 0x340, ra
                  fence.i
                  sllw         s11, tp, s5
                  add          s5, sp, t4
                  blt          a0, s4, 2953f
                  srli         s10, s2, 41
                  mulhsu       s5, t1, s4
                  remw         ra, t4, a7
                  remw         t4, s7, s0
                  sra          sp, s3, gp
                  fence
                  ori          s10, a7, -1542
                  sll          sp, tp, t3
                  divuw        s7, a1, t0
                  remu         s3, s5, t3
                  mulw         t6, sp, a6
                  blt          s9, sp, 2971f
                  sllw         s11, s5, sp
2953:             fence.i
                  sra          a0, s10, s3
                  srai         t3, t0, 55
                  slti         tp, s9, 1741
                  addi         s0, t3, 1627
                  sraiw        t2, s8, 16
                  lui          gp, 13967
                  remu         sp, s2, t1
                  divu         s7, a6, s9
                  nop
                  bge          sp, s4, 2979f
                  xor          s7, t1, t2
                  srai         a2, gp, 28
                  nop
                  rem          sp, ra, a1
                  add          ra, t1, ra
                  sub          t2, s1, gp
                  sraw         zero, a7, a4
2971:             bltu         s10, a1, 2986f
                  sra          t4, a3, s0
                  .4byte 0x00100073 # ebreak
                  xor          t4, s10, gp
                  remu         s8, s9, sp
                  rem          t0, a5, a7
                  csrrc        s7, 0x340, a3
                  fence
2979:             divw         ra, s9, a4
                  .4byte 0x00100073 # ebreak
                  fence.i
                  bne          a4, t1, 3002f
                  .4byte 0x00100073 # ebreak
                  slt          ra, zero, t3
                  csrrwi       zero, 0x340, 3
2986:             slli         s7, zero, 52
                  sub          s5, sp, s6
                  nop
                  or           s6, s4, s5
                  slti         zero, t0, 1388
                  sub          sp, t6, s3
                  slli         s6, ra, 11
                  add          s2, t0, gp
                  mulw         s1, s8, a5
                  subw         s9, t6, a2
                  slti         s2, s4, -1017
                  srl          t2, s3, tp
                  and          t0, a1, s11
                  lui          t2, 516480
                  srai         a2, zero, 28
                  add          a2, t5, sp
3002:             slli         tp, ra, 13
                  remw         s6, a7, a5
                  remu         t4, s8, s0
                  slli         a3, s8, 11
                  div          s10, s0, t6
                  nop
                  mul          t1, s8, a1
                  or           s1, a2, s3
                  xor          s3, tp, tp
                  add          s5, a6, zero
                  slliw        s7, tp, 31
                  srlw         s5, s3, s1
                  remw         s0, s10, s6
                  sltu         gp, t4, a0
                  divuw        a7, s1, t3
                  sra          s1, s10, a3
                  sll          s6, t4, a3
                  fence.i
                  mulhsu       a7, s8, t2
                  remuw        s7, tp, s0
                  sraw         a2, sp, a0
                  srlw         t2, s2, s6
                  sltu         s6, s2, a5
                  srai         s8, t2, 54
                  csrrwi       s0, 0x340, 24
                  csrrc        s5, 0x340, s11
                  mulhsu       s8, s7, s6
                  ori          s7, t3, -236
                  add          a3, s5, sp
                  divuw        t6, gp, a0
                  divuw        s5, t6, t5
                  srliw        ra, t0, 22
                  sraiw        t3, t6, 24
                  sllw         t1, a2, ra
                  nop
                  remw         s10, t5, t0
                  srli         s9, s4, 20
                  andi         sp, s9, -150
                  csrrc        zero, 0x340, a3
                  addi         a1, s6, 1279
                  csrrs        s6, 0x340, a7
                  xori         t6, s0, 260
                  slti         a0, s8, 1385
                  .4byte 0x00100073 # ebreak
                  sraw         t0, s5, s7
                  .4byte 0x00100073 # ebreak
                  blt          a6, s11, 3066f
                  slt          a4, s7, t0
                  rem          s6, t5, gp
                  slliw        a2, t4, 26
                  fence.i
                  csrrs        t0, 0x340, s4
                  or           s5, s10, s10
                  bgeu         a2, t6, 3071f
                  mulh         zero, a0, zero
                  bne          a1, s5, 3077f
                  xori         s5, t4, 872
                  sub          t1, t3, s8
                  addw         a2, a6, a3
                  fence.i
                  remu         a2, t2, a0
                  bne          a4, s10, 3082f
                  add          zero, s2, s1
                  add          a2, s7, a2
3066:             divuw        sp, t6, s10
                  and          s9, a4, t4
                  xor          s5, s6, s2
                  srlw         s11, ra, gp
                  divuw        s3, s6, t0
3071:             sraiw        tp, s11, 10
                  remu         s4, t0, s5
                  csrrc        s11, 0x340, gp
                  fence
                  mulh         t4, a6, a5
                  andi         a2, a2, -401
3077:             nop
                  bge          t0, zero, 3089f
                  csrrs        zero, 0x340, s1
                  ori          t1, s5, 1147
                  mulhsu       s10, s8, s3
3082:             addi         s2, s0, 1262
                  slli         s11, s0, 6
                  csrrc        a2, 0x340, s11
                  srlw         t0, s9, s0
                  mulhu        t1, s8, tp
                  sllw         s6, s6, tp
                  bge          s10, t3, 3096f
3089:             addiw        a0, s0, -1626
                  lui          a4, 744154
                  fence.i
                  auipc        s11, 811155
                  mulw         s2, ra, a1
                  addw         gp, t0, a2
                  addw         t0, t1, t3
3096:             divuw        sp, tp, tp
                  remuw        s0, s0, s0
                  addw         t1, t0, t6
                  and          a7, tp, s7
                  mulhu        t2, a4, ra
                  mulhu        s0, t6, gp
                  csrrs        s10, 0x340, s5
                  auipc        s6, 203750
                  csrrci       t0, 0x340, 19
                  csrrc        a0, 0x340, t4
                  ori          tp, s4, -756
                  divw         gp, t2, s1
                  fence
                  sltiu        s9, s9, 1895
                  fence
                  remu         t3, gp, a4
                  srli         s9, s2, 56
                  div          s4, gp, ra
                  slti         t4, t6, 585
                  bne          gp, s0, 3131f
                  add          s10, s7, s3
                  lui          s0, 431781
                  divw         s6, a5, a7
                  addi         zero, a3, 515
                  blt          s4, t3, 3126f
                  .4byte 0x00100073 # ebreak
                  bne          s7, t1, 3141f
                  bgeu         zero, t6, 3131f
                  csrrc        sp, 0x340, tp
                  sllw         t4, s0, s5
3126:             slt          a7, t6, ra
                  ori          a7, a3, -1373
                  auipc        s7, 136389
                  fence
                  slli         a3, s11, 9
3131:             slli         t2, s4, 32
                  remuw        a0, s10, a0
                  sraw         s4, t6, a6
                  bgeu         a7, gp, 3154f
                  srl          a4, s3, a5
                  srliw        a4, s10, 5
                  and          t6, s9, s3
                  andi         a4, t3, 597
                  mulhsu       a3, t1, s4
                  mulw         s5, s4, s10
3141:             div          a1, a5, a7
                  nop
                  slt          t1, s2, a2
                  lui          a1, 724687
                  auipc        s7, 666157
                  mulhsu       t3, a5, s9
                  bgeu         s2, t3, 3157f
                  addiw        t3, sp, -1062
                  remw         s5, t0, ra
                  csrrw        s6, 0x340, a2
                  remuw        s6, t5, t6
                  slt          t2, t0, a3
                  slt          s8, s3, zero
3154:             divu         a1, s7, zero
                  slliw        t6, t0, 6
                  xori         s1, s4, 1472
3157:             slti         tp, s5, -626
                  mulhu        a2, t4, s7
                  beq          s4, t4, 3161f
                  addw         s10, s8, s2
3161:             div          s3, s10, t2
                  csrrc        s5, 0x340, a1
                  sra          s1, ra, s3
                  bgeu         t1, s2, 3184f
                  add          t3, s11, sp
                  remw         ra, t3, t5
                  xori         s5, t0, -152
                  remw         s2, a2, s3
                  csrrsi       a7, 0x340, 0
                  bne          t3, s11, 3189f
                  csrrci       s1, 0x340, 0
                  addi         t0, s6, 1186
                  blt          tp, s5, 3182f
                  or           a1, s6, s0
                  sub          a2, a5, s6
                  mulhu        t6, sp, s10
                  sraw         s0, gp, s3
                  slli         t0, s5, 42
                  auipc        a4, 466002
                  addw         s5, a2, s8
                  srli         a2, a0, 41
3182:             blt          sp, s1, 3196f
                  fence.i
3184:             add          t2, s9, a7
                  mul          t1, s11, zero
                  sraiw        s11, a5, 5
                  csrrsi       a3, 0x340, 2
                  remu         t3, tp, s3
3189:             srai         zero, s7, 23
                  sub          a2, s3, s7
                  slti         t4, t0, -2029
                  bltu         t1, a4, 3207f
                  sra          a2, tp, t5
                  xor          gp, a0, a4
                  csrrci       s1, 0x340, 0
3196:             mul          t6, a5, gp
                  srai         s11, a3, 50
                  slti         tp, a7, 1376
                  remuw        a3, a5, zero
                  srai         s3, s4, 36
                  slt          s0, s4, s3
                  mul          s2, s5, zero
                  mulhu        sp, t6, s7
                  lui          gp, 387995
                  and          t4, t3, ra
                  subw         s3, s9, t0
3207:             xor          a0, a4, a3
                  .4byte 0x00100073 # ebreak
                  divu         s1, a2, zero
                  divu         s7, s5, t4
                  sub          s6, sp, ra
                  bne          a2, s3, 3230f
                  sra          t2, t4, a2
                  and          s8, s7, a3
                  bne          t5, s4, 3231f
                  csrrsi       s5, 0x340, 1
                  andi         t4, s2, 1334
                  sltu         s2, tp, a4
                  srai         s5, a2, 32
                  lui          s4, 646611
                  sra          s7, t2, s3
                  sltu         s6, s10, a4
                  mulhu        t0, t3, a1
                  lui          sp, 602231
                  rem          s10, a1, s10
                  .4byte 0x00100073 # ebreak
                  slliw        t1, a5, 22
                  csrrsi       s3, 0x340, 26
                  csrrs        s5, 0x340, s3
3230:             sltiu        tp, a3, -915
3231:             or           s7, a1, a6
                  ori          zero, tp, -120
                  srlw         s0, t0, a6
                  addw         t4, a7, a2
                  .4byte 0x00100073 # ebreak
                  srl          s1, s5, s4
                  andi         sp, s9, -1659
                  srliw        t6, a5, 25
                  bge          a6, s3, 3241f
                  or           s2, a4, a4
3241:             srliw        t6, s9, 15
                  srlw         zero, s9, a3
                  ori          s7, a2, -1539
                  add          t2, t1, s9
                  csrrs        s0, 0x340, s4
                  addi         t2, s7, 607
                  beq          t3, t5, 3267f
                  sraw         t3, s0, t0
                  sltiu        s2, s8, -1540
                  auipc        a1, 19111
                  csrrw        s10, 0x340, zero
                  bge          zero, t3, 3263f
                  sub          gp, s4, s5
                  sllw         t1, ra, s9
                  sltu         s2, t0, s3
                  mul          s2, a0, t1
                  divw         s11, t3, s3
                  sltiu        s0, s5, -1687
                  sltu         tp, a6, s3
                  and          sp, a6, a4
                  mulw         t0, s7, a5
                  xori         tp, s2, 892
3263:             or           s7, s3, s7
                  subw         s1, a7, a3
                  divu         s0, sp, t6
                  srlw         ra, s6, s4
3267:             slt          s10, a4, s1
                  sub          t3, t1, s0
                  slti         s6, t0, 1823
                  .4byte 0x00100073 # ebreak
                  slti         s9, s8, -1573
                  divu         t6, s3, tp
                  srliw        gp, a3, 15
                  mulw         t0, t2, t4
                  divw         t3, t3, sp
                  slliw        s3, tp, 30
                  srliw        s5, ra, 18
                  srli         zero, s8, 15
                  lui          s0, 709679
                  srlw         t0, t0, t2
                  sllw         s10, a6, s4
                  mulw         s2, t3, a5
                  xor          s6, a4, s10
                  blt          a3, ra, 3293f
                  .4byte 0x00100073 # ebreak
                  subw         t3, zero, s2
                  xori         a2, s0, 196
                  sraiw        s5, s3, 30
                  sllw         s10, s4, t0
                  andi         s8, s10, -423
                  srli         s1, a6, 50
                  sltu         gp, t3, t4
3293:             slt          s3, t3, t2
                  beq          a7, t6, 3309f
                  csrrci       s5, 0x340, 0
                  srl          ra, a2, a1
                  slti         t3, a6, -981
                  ori          zero, s4, -1466
                  remu         zero, a6, s1
                  xor          t4, s11, a6
                  add          s2, a0, a1
                  csrrs        t0, 0x340, ra
                  sra          s2, s6, a7
                  slli         tp, a7, 27
                  slti         s6, t4, -982
                  csrrs        s4, 0x340, s11
                  blt          s4, t2, 3326f
                  andi         a1, a7, 1079
3309:             sltu         t3, s11, s1
                  srai         gp, s1, 63
                  bge          t6, a5, 3331f
                  or           s4, a1, t6
                  divu         ra, s2, s10
                  srl          s7, zero, s6
                  or           s11, a6, a3
                  mulw         s3, s11, s0
                  bltu         t0, a0, 3330f
                  csrrw        t2, 0x340, zero
                  bgeu         s10, sp, 3321f
                  blt          a4, t3, 3324f
3321:             sllw         s1, s6, s10
                  csrrwi       s3, 0x340, 9
                  auipc        a3, 929356
3324:             .4byte 0x00100073 # ebreak
                  sllw         t4, s4, a2
3326:             slti         sp, ra, -1850
                  addi         s3, zero, 352
                  .4byte 0x00100073 # ebreak
                  slliw        s7, a0, 19
3330:             auipc        a3, 415661
3331:             xori         zero, s10, 1911
                  sub          s4, a0, t5
                  sraiw        s7, s2, 10
                  csrrs        s11, 0x340, a2
                  srliw        sp, a3, 9
                  bgeu         t5, a2, 3341f
                  sllw         s6, a0, s10
                  andi         s7, a5, -1700
                  fence
                  csrrs        s1, 0x340, s7
3341:             auipc        t0, 290891
                  remuw        s8, t4, a6
                  srai         ra, a0, 17
                  sltiu        s6, zero, -1741
                  lui          s7, 563132
                  subw         s3, a3, t3
                  srliw        s4, ra, 0
                  csrrc        zero, 0x340, a4
                  .4byte 0x00100073 # ebreak
                  add          a1, s4, s0
                  fence
                  srai         a2, s4, 17
                  .4byte 0x00100073 # ebreak
                  sltiu        zero, a5, -1839
sub_5_34:         jal          t1, 9f
0:                jal          t1, 5f
1:                jal          t1, 13f
2:                jal          ra, 15f
3:                jal          t1, 12f
4:                jal          ra, 1b
5:                jal          s2, 6f
6:                jal          s0, 4b
7:                jal          s9, 10f
8:                jal          s1, 7b
9:                jal          ra, 14f
10:               jal          ra, 16f
11:               jal          ra, 0b
12:               jal          ra, 8b
13:               jal          ra, 2b
14:               jal          s6, 11b
15:               jal          ra, 3b
16:               srli         s2, sp, 1
                  srliw        s9, t5, 21
                  slt          t6, t2, a6
                  sra          t2, a3, t6
                  slliw        sp, a5, 8
                  div          tp, a4, a0
                  xor          a3, a4, t1
                  mulh         a4, a6, s2
                  srlw         s6, a4, s11
                  and          t0, s5, s7
                  fence
                  bge          s9, t4, 3376f
                  divu         t2, s1, t5
                  mulh         s6, s0, a4
                  sraiw        a0, t3, 7
                  beq          a2, t6, 3384f
                  addi         s5, s7, 455
                  sub          t6, zero, t4
                  ori          a3, gp, -197
                  remuw        s6, t5, s1
                  csrrsi       gp, 0x340, 22
                  .4byte 0x00100073 # ebreak
3376:             bgeu         a5, a3, 3396f
                  sltiu        t3, a7, -1447
                  and          s10, a3, a0
                  divuw        a1, t2, a4
                  sltiu        s10, s2, 1054
                  blt          a6, zero, 3391f
                  bne          zero, a3, 3390f
                  csrrci       a0, 0x340, 0
3384:             csrrc        t6, 0x340, s10
                  bne          zero, s6, 3394f
                  csrrwi       s4, 0x340, 22
                  mulw         s9, s7, t6
                  srlw         s11, a1, t0
                  .4byte 0x00100073 # ebreak
3390:             remuw        s0, s10, gp
3391:             ori          a2, a6, -11
                  mul          t0, s2, s5
                  mulhu        t6, s9, s10
3394:             srlw         s7, t1, s0
                  csrrsi       t1, 0x340, 27
3396:             csrrw        s10, 0x340, s3
                  sltiu        t6, t5, 134
                  addi         s6, a4, 674
                  sra          s6, t0, a2
                  sltu         sp, a7, a0
                  remw         s0, a0, a4
                  addw         s10, s0, t6
                  sllw         a7, s7, t5
                  mulhu        t1, s7, s10
                  csrrci       a3, 0x340, 25
                  .4byte 0x00100073 # ebreak
                  srai         s4, s0, 14
                  ori          s11, gp, 1490
                  csrrwi       a3, 0x340, 15
                  csrrw        tp, 0x340, a4
                  lui          ra, 982622
                  sraiw        t0, s5, 12
                  sltiu        a2, a0, 1532
                  csrrsi       a2, 0x340, 27
                  sltu         a1, a1, s7
                  sra          t3, s7, t3
                  remu         a4, tp, s10
                  addiw        sp, tp, 550
                  csrrsi       t1, 0x340, 13
                  div          s5, s9, a4
                  fence.i
                  andi         t3, s2, -535
                  bne          s0, a6, 3442f
                  blt          a0, gp, 3432f
                  remw         s6, t6, s0
                  csrrs        a0, 0x340, t0
                  fence
                  csrrc        s10, 0x340, a3
                  .4byte 0x00100073 # ebreak
                  slti         s0, s4, -1850
                  and          s1, ra, s11
3432:             auipc        a2, 774231
                  srliw        s1, s6, 16
                  mulhsu       s5, s11, s8
                  remw         gp, t3, zero
                  addi         s7, gp, -1469
                  or           a7, a6, t0
                  slt          s0, a0, t6
                  sll          t6, s2, t5
                  .4byte 0x00100073 # ebreak
                  blt          a0, tp, 3459f
3442:             srai         t3, s6, 32
                  beq          sp, s2, 3462f
                  xori         s7, a7, 535
                  srliw        ra, t2, 16
                  lui          s3, 375758
                  sra          s9, t5, s10
                  csrrwi       t0, 0x340, 17
                  sraiw        t3, tp, 11
                  rem          s9, s3, a4
                  srl          tp, a7, s9
                  mulhsu       t0, s8, zero
                  slt          t1, a2, s11
                  srlw         s10, a5, s2
                  subw         s10, t4, s6
                  sraw         s3, t1, t3
                  subw         s6, zero, s8
                  andi         t2, t4, 1591
3459:             nop
                  csrrc        s0, 0x340, a6
                  fence
3462:             remuw        s6, a1, s5
                  divuw        a1, s2, s9
                  bne          a7, gp, 3469f
                  and          s4, t6, t2
                  sra          gp, s8, s6
                  csrrw        s3, 0x340, s11
                  nop
3469:             and          s10, s7, a0
                  bne          a7, s1, 3485f
                  addiw        t3, t6, -515
                  remuw        a1, t3, s3
                  srlw         s0, s0, t6
                  rem          s2, zero, s2
                  sraw         s3, zero, t3
                  remw         a1, a6, a0
                  rem          sp, s7, zero
                  or           s11, s1, a0
                  subw         s5, a1, t3
                  addi         t3, s6, -724
                  and          a4, a7, a2
                  csrrwi       zero, 0x340, 12
                  fence
                  slliw        a3, t5, 3
3485:             csrrs        s10, 0x340, s11
                  mulhu        sp, gp, s1
                  bge          s8, a5, 3501f
                  addw         a1, s8, s3
                  .4byte 0x00100073 # ebreak
                  fence.i
                  csrrc        zero, 0x340, t1
                  srai         a7, ra, 29
                  remuw        sp, a1, zero
                  or           s4, s0, a5
                  divu         sp, a6, s3
                  mul          a1, t5, a7
                  remu         s10, t4, s3
                  sra          s10, s1, t2
                  mulw         a3, s8, s10
                  lui          t4, 208836
3501:             addiw        ra, t5, 1795
                  csrrwi       s8, 0x340, 22
                  xori         zero, t1, 391
                  csrrwi       gp, 0x340, 10
                  bne          s10, a4, 3520f
                  bne          gp, t3, 3522f
                  sltu         t0, a0, t1
                  .4byte 0x00100073 # ebreak
                  ori          s10, sp, 1973
                  sllw         a4, a3, gp
                  srliw        s0, a5, 25
                  mulhsu       t6, s7, t0
                  csrrwi       t2, 0x340, 15
                  slt          sp, s10, t4
                  nop
                  rem          s8, s3, s3
                  csrrwi       a0, 0x340, 2
                  srli         s7, a5, 14
                  bgeu         t3, ra, 3530f
3520:             beq          a3, a3, 3533f
                  srliw        t3, s8, 13
3522:             csrrwi       s9, 0x340, 8
                  remuw        s9, t0, s8
                  nop
                  beq          s6, s3, 3535f
                  slt          t0, a7, s4
                  andi         t2, s7, 1557
                  slli         s8, t3, 0
                  beq          s7, s8, 3549f
3530:             bge          a2, s3, 3541f
                  subw         s8, sp, s1
                  divu         s9, ra, s2
3533:             xor          a3, t4, a6
                  divu         a0, s5, s4
3535:             sltu         s4, s5, t1
                  andi         a2, a0, -654
                  slli         a0, s4, 11
                  sltu         a3, t4, s4
                  slli         t2, a4, 39
                  xori         a1, s2, -1862
3541:             and          a3, gp, a2
                  slliw        zero, t0, 16
                  addw         s7, sp, s3
                  bgeu         s10, a4, 3546f
                  csrrci       s1, 0x340, 6
3546:             .4byte 0x00100073 # ebreak
                  sra          t4, a7, zero
                  and          s3, t0, s11
3549:             sll          a3, t0, t1
                  fence.i
                  xor          a7, t1, gp
                  srai         t0, s2, 30
                  sra          s8, ra, a7
                  srl          t1, a5, s1
                  divw         s1, s10, a4
                  subw         a7, s10, a6
                  lui          s9, 954313
                  bgeu         s7, s8, 3574f
                  srliw        t6, gp, 24
                  addi         s8, gp, 1594
                  divu         s1, tp, s4
                  blt          a2, s5, 3581f
                  csrrc        t3, 0x340, a4
                  remu         gp, t2, a2
                  sraiw        zero, zero, 10
                  or           t4, a2, t2
                  sllw         gp, a4, s3
                  nop
                  auipc        sp, 207188
                  csrrc        sp, 0x340, a2
                  slt          s9, a1, t6
                  bltu         a5, s10, 3592f
                  sltiu        t0, a2, 91
3574:             addi         a4, s10, 1325
                  bgeu         s5, s1, 3577f
                  mulh         s7, ra, a2
3577:             bltu         gp, sp, 3583f
                  rem          s7, s7, t1
                  fence.i
                  addiw        s9, t6, 257
3581:             csrrs        a3, 0x340, s5
                  add          s10, gp, s4
3583:             csrrc        tp, 0x340, s1
                  bge          a7, s1, 3593f
                  mulhsu       s6, a6, s9
                  srl          s1, t6, s6
sub_5_28:         jal          t1, 9f
0:                jal          a1, 5f
1:                jal          ra, 3f
2:                jal          t1, 4f
3:                jal          s11, 0b
4:                jal          s5, 11f
5:                jal          s4, 14f
6:                jal          t6, 13f
7:                jal          ra, 2b
8:                jal          ra, 12f
9:                jal          ra, 6b
10:               jal          ra, 1b
11:               jal          ra, 10b
12:               jal          ra, 15f
13:               jal          t1, 7b
14:               jal          ra, 8b
15:               xori         a3, s7, -1652
                  sltiu        t1, a1, 1492
                  mul          s3, a0, ra
                  csrrci       s2, 0x340, 3
                  slliw        s3, t3, 19
                  divuw        t0, zero, tp
3592:             csrrci       a4, 0x340, 0
3593:             addi         s1, a2, 1557
                  rem          s3, s8, t5
                  .4byte 0x00100073 # ebreak
                  addi         s0, ra, -126
                  srai         t3, s6, 49
                  or           a3, s3, t6
                  csrrci       s6, 0x340, 0
                  slliw        s11, t4, 26
                  subw         s11, t4, s3
                  remu         s2, t3, a0
                  sub          t4, s2, t1
                  or           s8, s1, t5
                  srli         s7, a2, 6
                  div          gp, t0, t0
                  xor          sp, s4, s7
                  csrrsi       zero, 0x340, 0
                  sltu         s3, s8, a1
                  or           tp, gp, a2
                  lui          s3, 697306
                  csrrci       s2, 0x340, 15
                  andi         s0, s1, -1119
                  csrrwi       t6, 0x340, 30
                  csrrci       a0, 0x340, 22
                  csrrw        tp, 0x340, a5
                  slt          s2, s7, a7
                  bge          a0, t5, 3633f
                  slliw        s8, s10, 5
                  bge          t0, s7, 3624f
                  mul          s7, t2, gp
                  divu         a3, s10, s8
                  sllw         s10, s4, t5
3624:             csrrwi       s3, 0x340, 21
                  addi         a0, s2, 2039
                  csrrw        t1, 0x340, s1
                  addw         t4, tp, s9
                  slli         s4, s7, 4
                  srli         s11, sp, 49
                  div          zero, t3, a1
                  bne          t1, s6, 3651f
                  divu         s2, s0, a4
3633:             beq          t6, gp, 3635f
                  auipc        t0, 818818
3635:             add          t2, a0, t6
                  auipc        s7, 683002
                  nop
                  sllw         s6, s4, s8
                  sub          s7, s8, t1
                  csrrsi       s8, 0x340, 0
                  srl          s8, a5, a7
                  srliw        a2, gp, 27
                  csrrc        s11, 0x340, s6
                  remuw        sp, tp, a4
                  or           a3, s7, s5
                  csrrci       a2, 0x340, 19
                  subw         a1, t5, a1
                  srli         s7, s3, 61
                  subw         a1, s10, a4
                  divu         s11, gp, s2
3651:             fence.i
                  sraw         zero, t5, gp
                  bge          a3, t4, 3673f
                  div          s5, t2, s2
                  blt          a4, s10, 3665f
                  remu         s11, t3, tp
                  rem          a0, s0, a7
                  blt          t2, a7, 3678f
                  srl          s8, ra, tp
                  sllw         a1, a2, s6
                  bgeu         s7, t3, 3669f
                  add          s1, a6, gp
                  bltu         a3, t6, 3669f
                  csrrs        s8, 0x340, a3
3665:             mulw         s8, a3, t4
                  mulh         s0, a1, s4
                  srlw         s10, s10, s4
                  sltu         t0, s0, s10
3669:             slt          sp, t5, s11
                  csrrw        t2, 0x340, s6
                  mul          a3, t5, a5
                  csrrci       s7, 0x340, 10
3673:             mulw         gp, a5, t4
                  bltu         a7, a2, 3676f
                  mulhu        tp, s5, s9
3676:             csrrc        a3, 0x340, a4
                  andi         t4, tp, 836
3678:             xori         a0, sp, -885
                  mulhsu       t6, s5, a0
                  xor          tp, s7, s1
                  bge          a6, ra, 3701f
                  mul          s3, s2, a7
                  srai         s6, s11, 6
                  or           sp, a5, tp
                  fence
                  sllw         t1, s4, t1
                  srli         a1, s5, 7
                  sllw         s7, a7, a6
                  srl          s0, s10, tp
                  divuw        tp, tp, t0
                  sub          t3, s7, s1
                  divw         s2, a1, ra
                  fence.i
                  csrrwi       t6, 0x340, 11
                  mulw         t2, a5, t3
                  csrrs        t2, 0x340, s8
                  ori          s11, s6, -142
                  mulhu        s3, s3, tp
                  csrrs        t2, 0x340, s3
                  remuw        s1, s8, a0
3701:             sltu         a0, t5, s4
                  fence
                  sltiu        t3, a5, -1859
                  xori         a0, t1, 1056
                  xor          a2, s8, a3
                  srliw        t4, s11, 0
                  remu         t6, a5, a1
                  csrrwi       s3, 0x340, 5
                  slti         s10, a0, -595
                  mulw         s9, t6, a5
                  mulw         a1, s9, s11
                  srl          t0, a3, tp
                  andi         s6, s10, -1159
                  sllw         s11, t0, t5
                  sraiw        a4, a0, 28
                  or           t3, a4, a6
                  add          t0, gp, a6
                  rem          t3, a2, t4
                  sll          sp, ra, sp
                  mulh         a0, a7, gp
                  lui          zero, 748724
                  nop
                  andi         a7, s3, -1373
                  sub          s6, a6, a6
                  srli         s2, t0, 27
                  slt          s4, t4, s3
                  divw         s7, t0, a7
                  slt          s11, tp, t6
                  xori         t0, a0, 1594
                  divuw        s4, t2, a4
                  sra          s1, ra, s10
                  beq          t3, s8, 3746f
                  bltu         s5, t0, 3744f
                  remuw        s2, t1, a6
                  or           t1, a0, s10
                  csrrs        sp, 0x340, s5
                  srl          t1, a5, a5
                  csrrci       s6, 0x340, 19
                  srlw         s0, a3, t2
                  fence.i
                  slliw        a3, s2, 22
                  slti         s6, tp, -299
                  mulhu        a7, a6, a6
3744:             blt          t0, a2, 3755f
                  sra          t3, a0, t4
3746:             remuw        t2, t1, s2
                  xori         s1, a3, 674
                  remw         s1, tp, a3
                  andi         t3, gp, 723
                  slli         a3, a3, 38
                  slt          a1, tp, s9
                  bgeu         s8, tp, 3754f
                  srli         t4, s9, 26
3754:             fence
3755:             srlw         t3, s8, s8
                  rem          gp, s4, t4
                  bne          zero, s5, 3777f
                  mulh         s1, s1, zero
                  sllw         s9, a2, t5
                  lui          t0, 457367
                  rem          tp, zero, a6
                  addi         t4, zero, 7
                  .4byte 0x00100073 # ebreak
                  addiw        t2, t3, 153
                  sra          a7, tp, t4
                  srli         t3, a0, 22
                  srliw        s8, a6, 11
                  addw         t2, t5, s5
                  sllw         s2, a1, t6
                  sll          tp, s1, t5
                  csrrw        ra, 0x340, s7
                  sltiu        t4, s6, -859
                  sraiw        t2, sp, 20
                  csrrwi       a7, 0x340, 11
                  bgeu         s9, s7, 3784f
                  mulhsu       zero, s1, t6
3777:             remuw        a0, gp, a5
                  mulh         s9, t4, a6
                  slliw        a3, gp, 5
                  subw         t3, t4, a5
                  andi         zero, a5, 1052
                  .4byte 0x00100073 # ebreak
                  divw         s9, ra, a7
3784:             remu         s11, s5, s0
                  mulh         a3, a3, t2
                  remuw        s4, a3, t4
                  blt          s8, s11, 3803f
                  csrrsi       a7, 0x340, 0
                  csrrc        t1, 0x340, ra
                  srlw         t1, s3, t0
                  blt          gp, ra, 3793f
                  divuw        s11, s0, t6
3793:             fence.i
                  divw         s4, s2, s2
                  sll          s8, s10, a0
                  sllw         a3, s7, s10
                  csrrci       s7, 0x340, 0
                  fence.i
                  csrrsi       t4, 0x340, 0
                  mul          s9, s11, tp
                  addiw        a4, t2, 571
                  or           tp, s7, t3
3803:             csrrci       s9, 0x340, 2
                  mulh         a0, a1, t6
                  or           s3, t2, s1
                  .4byte 0x00100073 # ebreak
                  auipc        s9, 359030
                  csrrs        zero, 0x340, gp
                  bne          s8, a3, 3824f
                  mulw         gp, sp, a7
                  srlw         s2, s9, a0
                  remu         a3, s10, a3
                  slli         t0, sp, 21
                  bgeu         s6, s6, 3829f
                  sraw         t0, s9, sp
                  mulw         t1, a6, s4
                  mulhsu       a7, s7, a4
                  sraiw        s4, t6, 13
                  addiw        s2, t2, 1715
                  sltu         s10, a2, a3
                  bltu         tp, a5, 3836f
                  sraiw        s8, s7, 0
                  srli         s2, s6, 50
3824:             mul          t1, s0, s6
                  csrrsi       a1, 0x340, 4
                  .4byte 0x00100073 # ebreak
                  srliw        t1, ra, 18
                  sra          s10, t0, t5
3829:             sltu         s4, s0, s10
                  auipc        a3, 1041731
                  srlw         ra, a7, s3
                  csrrwi       s11, 0x340, 2
                  csrrw        s11, 0x340, a4
                  sllw         t4, a6, s2
                  csrrw        s10, 0x340, a1
3836:             or           t0, s9, a2
                  bgeu         s5, t3, 3853f
                  slti         s6, s9, 856
                  slti         s8, a4, -1463
                  srai         ra, t3, 31
                  and          t4, a2, t6
                  srlw         a4, a2, s3
                  mul          t6, s4, s0
                  slt          a4, s8, a0
                  csrrsi       a2, 0x340, 0
                  sllw         t1, t0, a6
                  csrrc        s6, 0x340, tp
                  sra          ra, tp, t4
                  bne          s2, tp, 3867f
                  mulhu        a3, a6, t2
                  andi         t2, s10, 2002
                  andi         a7, t5, 1895
3853:             slti         t2, s4, 930
                  bge          s8, s4, 3864f
                  srlw         s8, s9, gp
                  slliw        s11, t0, 14
                  csrrwi       a7, 0x340, 30
                  srl          a2, s7, s6
                  csrrc        s1, 0x340, t2
                  andi         s8, s4, 1884
                  csrrw        t4, 0x340, a5
                  addi         s6, t2, -668
                  mulhu        s8, t2, s7
3864:             ori          t0, a5, -1756
                  addw         s11, s10, s3
                  mul          t2, a3, a6
3867:             srliw        s10, a6, 1
                  addiw        t1, a0, -1433
                  csrrsi       a3, 0x340, 16
                  slli         a3, t0, 12
                  remu         t1, ra, t4
                  div          s7, s0, t4
                  bgeu         tp, s8, 3893f
                  divw         t1, a1, a4
                  sraw         t1, s1, s2
                  bltu         t0, s8, 3889f
                  sra          a2, t5, sp
                  sltu         s3, t3, a3
                  subw         s7, t6, s6
                  srl          s4, a1, s4
                  bge          t2, s11, 3891f
                  fence
                  bltu         s3, a3, 3902f
                  add          a4, t4, s10
                  .4byte 0x00100073 # ebreak
                  addi         a0, t1, 1439
                  blt          zero, s9, 3896f
                  or           a0, s10, s1
3889:             sltiu        s0, a5, -365
                  xor          s1, t4, s7
3891:             mul          s3, a5, s4
                  sll          s11, t1, sp
3893:             csrrs        s10, 0x340, s4
                  addi         t3, s1, 720
                  auipc        s6, 471302
3896:             srli         t2, t0, 16
                  or           t4, s0, s3
                  slliw        t2, gp, 28
                  slliw        s5, s8, 17
                  subw         t4, gp, s8
                  auipc        t6, 390300
3902:             remuw        a0, t4, t3
                  blt          s4, t5, 3923f
                  csrrsi       a3, 0x340, 0
                  mulhsu       a1, gp, t0
                  csrrsi       s6, 0x340, 0
                  add          t2, a7, t3
                  ori          a1, s4, 1059
                  sll          s10, s7, zero
                  nop
                  remu         s7, t3, a7
                  addi         s1, tp, 671
                  bltu         s8, s4, 3933f
                  beq          a3, s10, 3919f
                  csrrc        t2, 0x340, zero
                  ori          s3, sp, -1648
                  addi         s6, a3, 1274
                  bge          t5, s5, 3937f
3919:             csrrsi       a3, 0x340, 19
                  fence.i
                  fence.i
                  remw         t1, a6, s9
3923:             csrrci       t3, 0x340, 0
                  sraw         ra, tp, s7
                  addiw        t0, tp, 1973
                  xori         s6, gp, 739
                  ori          a1, ra, -309
                  fence
                  csrrs        a4, 0x340, a2
                  div          s10, s9, s3
                  blt          s4, s10, 3935f
                  remuw        s1, s8, s11
3933:             sra          tp, gp, s0
                  bltu         s9, ra, 3953f
3935:             sltu         t1, t6, t4
                  rem          a3, s3, ra
3937:             srai         s1, a0, 11
                  sll          s7, tp, a3
                  add          t4, s2, t4
                  csrrw        t0, 0x340, ra
                  mul          tp, s6, a0
                  divu         a4, t1, s0
                  remu         ra, ra, a0
                  srai         s8, a6, 4
                  mul          a1, t4, s10
                  sll          a7, zero, s5
                  addiw        gp, sp, -781
                  fence.i
                  csrrc        a0, 0x340, a2
                  srlw         sp, s3, a6
                  bne          s6, s5, 3959f
                  sltiu        t3, s8, -1894
3953:             mulw         t4, s1, s5
                  mulh         s9, s1, s4
                  sub          s8, t5, s11
                  subw         s11, sp, a2
                  srl          a1, ra, zero
                  bgeu         s8, s0, 3973f
3959:             sllw         s5, a6, a6
                  divw         s6, s10, s8
                  slt          a4, sp, tp
                  divu         s6, s11, s3
                  srliw        s9, s3, 6
                  sllw         s11, a2, s3
                  rem          zero, a7, t4
                  add          s8, gp, tp
                  mulhsu       s4, ra, s5
                  or           t6, t4, t1
                  and          tp, a4, a5
                  xori         s7, s8, -163
                  mulw         sp, s2, ra
                  bne          a6, s2, 3981f
3973:             addw         s11, s10, a0
                  sraiw        ra, s2, 3
                  divu         sp, s4, a4
                  ori          t4, s1, 1251
                  sub          s6, a5, s0
                  mulhu        s10, t2, a4
                  srai         s6, a5, 14
                  remuw        t0, s3, s11
3981:             sltiu        s9, s7, 285
                  sra          a2, a0, zero
                  lui          s6, 861467
                  fence
                  sraw         t4, zero, a3
                  divu         s1, t6, a5
                  sllw         t0, zero, zero
                  nop
                  addiw        s11, zero, -748
                  mul          t0, s0, gp
                  bge          a5, a3, 4001f
                  or           s3, a1, a5
                  bltu         zero, s11, 3997f
                  .4byte 0x00100073 # ebreak
                  remu         s8, t3, sp
                  csrrw        t2, 0x340, t5
3997:             slli         s7, t3, 29
                  or           s6, a7, t3
                  sltiu        s8, zero, -113
                  slti         a7, s10, -1358
4001:             sraw         t4, s1, s0
                  sltu         s4, a5, a2
                  slti         t0, a4, 386
                  bgeu         tp, s3, 4017f
                  andi         t0, tp, 185
                  andi         tp, s4, -558
                  srliw        s8, ra, 14
                  csrrs        t0, 0x340, ra
                  csrrsi       s8, 0x340, 0
                  slliw        s8, s10, 24
                  addiw        s3, a2, -487
                  remu         t1, t3, s10
                  srl          s6, t5, s9
                  addi         zero, a3, 1945
                  bge          s1, s6, 4023f
                  divw         a0, s0, s8
4017:             add          s9, s8, a5
                  divu         a1, a7, ra
                  srai         s5, s2, 43
                  xor          t3, zero, a7
                  auipc        s10, 301911
                  slt          tp, tp, s1
4023:             mulhsu       s3, a5, a4
                  div          tp, a0, s10
                  sll          t2, s7, t3
                  nop
                  divw         s5, t5, s11
                  slliw        zero, a7, 12
                  csrrci       a3, 0x340, 0
                  srli         s8, tp, 29
                  sltu         a2, a3, s3
                  rem          s7, t5, s1
                  slliw        a1, s2, 18
                  blt          a7, t0, 4048f
                  csrrs        ra, 0x340, t3
                  divu         s4, s4, s6
                  sltu         a0, a5, s11
                  slti         gp, a2, 497
                  csrrw        s10, 0x340, a7
                  blt          t3, a6, 4060f
                  bgeu         zero, t1, 4052f
                  lui          s8, 166484
                  sub          t2, s7, a0
                  slliw        tp, a6, 15
                  or           a7, sp, s2
                  fence
                  mul          t4, t6, a2
4048:             srl          a0, a5, a7
                  addiw        s9, a5, -1737
                  csrrwi       s6, 0x340, 11
                  fence.i
4052:             lui          s6, 497307
                  divu         a7, s4, s0
                  srai         t0, s9, 52
                  sllw         a0, ra, t3
                  add          s5, sp, t1
                  mulw         gp, t1, s7
                  addw         tp, t3, s2
                  xor          t0, t1, t2
4060:             mulhsu       s0, a7, a4
                  bne          t2, t5, 4071f
                  xori         s8, s11, 253
                  srlw         t4, t4, tp
                  rem          s1, ra, t2
                  rem          a1, s9, ra
                  add          s4, t2, ra
                  lui          a3, 687673
                  slliw        zero, ra, 25
                  srliw        s5, s9, 16
                  ori          t3, s9, -1274
4071:             sllw         s1, s3, s11
                  csrrsi       sp, 0x340, 0
                  fence
                  sraiw        t2, sp, 22
                  sub          t2, t3, s4
                  remuw        t6, tp, a2
                  remu         s9, s1, ra
                  remu         s11, s7, ra
                  sraw         s5, s0, t5
                  remw         s9, s4, s6
                  or           s9, a2, s4
                  or           t3, a6, t2
                  sll          t4, a1, a1
                  csrrsi       a4, 0x340, 0
                  ori          a0, a6, 400
                  srai         t3, s11, 43
                  beq          s3, s8, 4102f
                  sraw         s1, a1, s6
                  mulhu        s2, a5, gp
                  mulh         s10, s4, a2
                  srli         t0, s6, 31
                  add          a1, s4, zero
                  mulh         sp, s5, a6
                  xor          tp, t5, s0
                  mulw         tp, a0, t5
                  csrrs        tp, 0x340, s5
                  remw         tp, s2, a0
                  sub          t1, s3, s4
                  sraiw        s10, a3, 0
                  sra          s8, s9, a3
                  nop
4102:             sra          t4, s11, t5
                  sraw         tp, s9, a4
                  la           s4, region_0+582 #start load_store_instr_stream_4
                  la           s9, region_0+982 #start load_store_instr_stream_1
                  lh           a0, -14(s4)
                  la           s2, region_0+1094 #start load_store_instr_stream_2
                  la           s3, region_0+882 #start load_store_instr_stream_3
                  lbu          t2, -7(s4)
                  la           gp, region_0+1404 #start load_store_instr_stream_0
                  lw           zero, 10(s3)
                  lh           tp, 8(s4)
                  lb           a3, -100(s9)
                  sw           s9, -2(s2)
                  lb           a3, 3(s2)
                  lb           sp, -5(s3)
                  lw           s5, 6(s2)
                  lb           a7, -14(s4)
                  sb           a2, -31(gp)
                  sb           s2, 11(s3)
                  sb           zero, 46(gp)
                  sb           gp, -935(s9)
                  lh           t6, -14(s2)
                  sb           s11, 5(s4)
                  lbu          a7, -11(s2)
                  sb           t5, 57(gp)
                  sb           ra, -284(s9)
                  lbu          s10, -11(s3)
                  lb           s11, 441(s9)
                  lh           s7, -16(s3) #end load_store_instr_stream_3
                  lbu          a7, 1(s2)
                  sb           a0, -2(gp)
                  lh           ra, -544(s9) #end load_store_instr_stream_1
                  lb           s1, 0(s4) #end load_store_instr_stream_4
                  lhu          s5, 12(s2) #end load_store_instr_stream_2
                  lb           t4, 19(gp) #end load_store_instr_stream_0
                  subw         s9, s4, t0
                  mulhu        s9, zero, a1
                  csrrs        sp, 0x340, t2
                  mulhsu       t4, a4, sp
                  addiw        a7, ra, -1113
                  slli         s7, s1, 61
                  slt          s8, s11, s4
                  csrrc        a3, 0x340, a3
                  or           a4, s3, a3
                  sraiw        s11, a4, 20
                  mulh         zero, zero, a4
                  csrrci       s8, 0x340, 31
                  addiw        t4, s10, 1845
                  srli         t3, t0, 18
                  sra          s3, t4, t4
                  ori          s2, s10, -1797
                  divw         t0, t1, t0
                  bne          s11, s0, 4141f
                  sllw         s3, a3, a7
                  blt          s7, a2, 4143f
                  beq          s7, s6, 4129f
                  bltu         a4, t4, 4127f
                  csrrc        s1, 0x340, a6
4127:             divuw        s8, s8, t2
                  mulw         a4, s0, a7
4129:             sraiw        tp, s8, 31
                  xori         t6, a5, 1880
                  fence.i
                  slliw        t4, gp, 16
                  fence.i
                  blt          a2, s10, 4149f
                  subw         a1, s3, s8
                  or           s6, a6, t3
                  srliw        s1, t3, 30
                  lui          s2, 288839
                  subw         s4, a7, t0
                  slt          gp, tp, s2
4141:             add          a2, s6, sp
sub_5_21:         jal          t1, 10f
0:                jal          t1, 18f
1:                jal          s2, 2f
2:                jal          ra, 0b
3:                jal          s11, 5f
4:                jal          ra, 20f
5:                jal          t1, 6f
6:                jal          t1, 14f
7:                jal          ra, 17f
8:                jal          ra, 19f
9:                jal          t1, 1b
10:               jal          tp, 3b
11:               jal          ra, 13f
12:               jal          t1, 11b
13:               jal          a4, 8b
14:               jal          ra, 15f
15:               jal          ra, 9b
16:               jal          ra, 12b
17:               jal          ra, 4b
18:               jal          ra, 16b
19:               jal          t1, 7b
20:               addiw        a1, t2, -898
                  mulw         t0, s3, t1
4143:             addi         s7, s7, 1844
                  andi         s4, a4, -1974
                  fence
                  sltu         a4, gp, ra
                  ori          s6, s4, 1269
                  .4byte 0x00100073 # ebreak
4149:             srl          a7, a1, s8
                  xor          t0, a4, t3
                  srl          s2, t5, t4
                  csrrsi       t6, 0x340, 27
                  bltu         a0, a4, 4172f
                  divw         a2, a2, t5
                  remw         s11, a3, t1
                  mulhu        a4, s11, s4
                  .4byte 0x00100073 # ebreak
                  csrrs        t4, 0x340, t2
                  ori          s11, s5, 2006
                  slliw        t2, s3, 27
                  slli         t4, tp, 9
                  lui          a3, 363167
                  andi         sp, s6, -575
                  remw         s8, s10, s0
                  sltiu        s5, a4, -563
                  sraw         t1, a0, a3
                  rem          s7, a3, t5
                  csrrci       t0, 0x340, 0
                  srli         s6, a7, 49
                  and          a4, s8, s4
                  sllw         gp, gp, sp
4172:             beq          s11, gp, 4191f
                  sub          sp, s8, s8
                  sllw         tp, a1, a3
                  bge          s10, t5, 4184f
                  blt          a0, s9, 4196f
                  div          s9, s8, t0
                  remuw        a0, s9, s7
                  csrrsi       t0, 0x340, 6
                  sra          s5, a0, s5
                  fence.i
                  addw         s10, s0, s0
                  sllw         s10, t5, s3
4184:             sltiu        t4, s11, -1139
                  slliw        s4, s11, 10
                  sraw         s11, s1, t5
                  slt          s5, s8, a0
                  auipc        s1, 474955
                  slliw        s6, s6, 4
                  remw         gp, s0, t0
4191:             mulhu        t0, a2, s11
                  mulhu        a4, a6, t1
                  remw         t3, a2, gp
                  divw         sp, s6, s4
                  csrrsi       zero, 0x340, 14
4196:             slli         a1, a5, 55
                  sltiu        s8, t5, -508
                  xori         s0, s11, -1730
                  csrrci       s5, 0x340, 12
                  sltiu        a0, s0, -1186
                  addi         zero, t0, -1948
                  xor          s5, a0, s1
                  or           a1, t5, a3
                  xor          s10, t5, a2
                  mulhu        a4, a5, a7
                  nop
                  remu         a1, t0, t4
                  sraw         s1, t1, t2
                  beq          t1, s1, 4225f
                  mulw         a1, t6, s9
                  mulhsu       a4, s7, s9
                  sraiw        a3, a6, 24
                  divuw        s4, t6, a3
                  div          s11, a6, s6
                  sltu         a4, s9, s10
                  mulh         ra, s6, t1
                  divw         t0, gp, t3
                  mul          gp, zero, s1
                  csrrs        zero, 0x340, s1
                  slt          tp, s1, s8
                  sra          a7, a2, t5
                  sraw         a2, s9, a0
                  slt          s9, t1, t3
                  lui          s5, 390250
4225:             csrrs        s8, 0x340, s1
                  csrrsi       t2, 0x340, 5
                  srliw        s5, t2, 26
                  addw         a0, t6, s3
                  divuw        zero, s1, a5
                  slli         s3, a1, 7
                  sraw         s11, ra, s8
                  srl          gp, s9, a3
                  xor          s11, s6, a6
                  la           t2, region_0+1313 #start load_store_instr_stream_0
                  la           tp, region_0+1533 #start load_store_instr_stream_1
                  lb           s4, -674(t2)
                  sb           t5, 133(tp)
                  lhu          a2, -449(t2)
                  lbu          t3, 59(tp)
                  lbu          a4, -1059(t2)
                  sb           a1, 120(tp)
                  sd           ra, -753(t2)
                  lhu          t4, -13(tp)
                  lh           s3, -711(t2)
                  lb           s7, -544(t2)
                  sb           a2, -142(tp)
                  lwu          s11, -689(t2)
                  lbu          sp, 40(tp) #end load_store_instr_stream_1
                  lbu          a3, -740(t2) #end load_store_instr_stream_0
                  slliw        t2, t3, 8
                  mulh         t2, t0, s11
                  sltu         s4, t2, t1
                  and          s10, s7, ra
                  divw         zero, s9, tp
                  bge          a0, s2, 4241f
                  remw         s7, a6, a1
4241:             bge          a5, s2, 4252f
                  csrrwi       s3, 0x340, 17
                  nop
                  sltu         s7, tp, sp
                  sra          t3, t4, s0
                  addi         s6, sp, -436
                  andi         s4, s6, 1427
                  mulw         s4, s0, s3
                  csrrc        a2, 0x340, s4
                  lui          gp, 815105
                  fence.i
4252:             sraw         sp, ra, t1
                  remw         s3, s5, t0
                  xor          s1, t4, a7
                  slti         a0, gp, 1046
                  divu         s9, a5, gp
                  andi         t1, s6, 725
                  lui          t6, 879406
                  bge          t0, s9, 4278f
                  addi         sp, sp, -1112
                  mulh         s6, s3, s10
                  sra          sp, t1, sp
                  csrrci       sp, 0x340, 15
                  csrrs        a7, 0x340, t6
                  .4byte 0x00100073 # ebreak
                  fence.i
                  divuw        t4, t5, sp
                  remuw        ra, t5, a5
                  srl          t4, s11, a7
                  sll          a7, s3, t5
                  add          s7, t0, s4
                  slt          t3, s4, a3
                  andi         a1, a6, -197
                  divu         a4, a3, t3
                  div          t2, tp, s9
                  csrrci       s11, 0x340, 0
                  sraw         s2, s4, t4
4278:             div          s8, t4, s4
                  lui          gp, 82358
                  and          a2, zero, a2
                  divu         s9, s2, a1
                  mul          s0, s9, a3
                  andi         t2, s6, 334
                  div          s3, s5, s3
                  addw         a0, s5, s11
                  sltu         a0, t4, s8
                  divu         s2, s10, s5
                  sllw         s2, a1, s11
                  csrrci       t3, 0x340, 0
                  sub          a1, t2, t6
                  addi         a1, tp, 1239
                  sra          a4, t2, s4
                  csrrsi       a3, 0x340, 0
                  divuw        a1, sp, t4
                  csrrs        s9, 0x340, a4
                  sllw         s2, a2, s0
                  addw         s9, a6, t4
                  mulw         a7, s9, a1
                  sltiu        s0, t3, 721
                  csrrc        a3, 0x340, sp
                  mulw         a1, s4, s11
                  bgeu         s5, s11, 4308f
                  andi         s0, s9, -562
                  csrrw        a7, 0x340, s1
                  mulhu        ra, zero, a3
                  csrrsi       tp, 0x340, 0
                  srl          s6, zero, a3
4308:             mul          s5, sp, s8
                  sra          sp, zero, t6
                  xori         s11, a4, -1284
                  mulh         s11, sp, t5
                  csrrwi       t1, 0x340, 24
                  lui          s1, 465392
                  mulh         tp, s0, a0
                  div          a7, t0, s11
                  sra          s10, s4, a6
                  sra          t0, a1, a1
                  auipc        t4, 65748
                  csrrci       ra, 0x340, 0
                  mulh         a7, t1, s5
                  bgeu         t5, t2, 4341f
                  divu         gp, s3, t4
                  and          a7, a3, s8
                  blt          t5, s10, 4332f
                  csrrc        sp, 0x340, s5
                  bne          a7, tp, 4344f
                  csrrwi       a1, 0x340, 30
                  csrrci       s3, 0x340, 0
                  ori          s8, a4, -205
                  remw         s0, a6, s4
                  mulw         s8, s11, sp
4332:             mulhu        s2, ra, s2
                  sll          a3, t1, t4
                  srliw        s11, tp, 21
                  divw         s0, s0, a6
                  sraiw        t2, tp, 31
                  slt          sp, zero, t4
                  mulh         s5, s6, a4
                  bge          a6, s10, 4341f
                  subw         s10, a5, a0
4341:             sllw         ra, a5, tp
                  .4byte 0x00100073 # ebreak
                  lui          t6, 193537
4344:             divuw        s9, s10, s0
                  xor          t6, a2, s9
                  .4byte 0x00100073 # ebreak
                  csrrs        sp, 0x340, a4
                  nop
                  addw         s10, a3, s9
                  addiw        a7, s1, 113
                  sraiw        s5, t0, 4
                  slt          a1, a7, s1
                  mulw         s10, t3, tp
                  lui          a2, 370169
                  nop
                  la           s5, region_0+1600 #start riscv_load_store_hazard_instr_stream_7
                  ori          ra, a4, -607
                  lb           t4, -92(s5)
                  sb           a4, -841(s5)
                  lbu          s0, -272(s5)
                  sb           t0, -1342(s5)
                  srai         a0, t3, 22
                  nop
                  sh           t1, -1342(s5)
                  lh           s0, -1342(s5)
                  lb           s4, 123(s5)
                  lb           a2, 123(s5)
                  lbu          s8, 123(s5)
                  add          a1, s6, t3
                  sb           s2, 123(s5)
                  lb           t2, 123(s5)
                  lbu          gp, 123(s5)
                  lb           s6, 123(s5)
                  sb           a3, 123(s5)
                  lb           s0, 123(s5)
                  csrrw        ra, 0x340, s10
                  lb           tp, 123(s5)
                  sb           t6, 123(s5)
                  lbu          t6, 123(s5)
                  lbu          s4, 123(s5)
                  addw         s6, s3, t3
                  sh           s8, -740(s5) #end riscv_load_store_hazard_instr_stream_7
                  rem          s4, tp, t0
                  srai         t1, a6, 51
                  bgeu         s2, a6, 4374f
                  remuw        s1, s11, a3
                  divu         zero, s3, s0
                  div          t3, gp, t3
                  addi         a7, s5, 628
                  rem          t6, s4, a1
                  addw         s4, a2, a1
                  sraw         s11, tp, a2
                  mul          s3, s5, t6
                  lui          a7, 511379
                  remw         t4, s7, t6
                  subw         s6, s10, a7
                  and          a4, s5, a6
                  auipc        ra, 254243
                  lui          t0, 18796
                  csrrwi       gp, 0x340, 14
4374:             addiw        t3, t0, -1967
                  remuw        t6, s11, a7
                  remu         a7, a0, t1
                  lui          s6, 419955
                  sll          s2, sp, s3
                  slliw        t1, a1, 6
                  addi         t4, s11, 1461
                  mul          s5, ra, s4
                  xor          sp, s4, ra
                  srliw        t3, t4, 7
                  csrrwi       tp, 0x340, 14
                  slt          s2, s9, s7
                  auipc        a4, 906632
                  sraw         s5, tp, t5
                  remuw        s9, a3, s5
                  sraw         s4, t0, a4
                  divu         s11, ra, a4
                  xori         s5, s3, -925
                  csrrsi       t3, 0x340, 10
                  slti         sp, a4, -643
                  divu         s7, t6, a7
                  bne          a2, ra, 4410f
                  mulhu        s6, a0, s11
                  sll          a3, a1, ra
                  lui          a4, 61279
                  remu         a1, a6, s3
                  slliw        s4, a4, 13
                  mul          t0, t1, s6
                  remuw        tp, s10, s3
                  nop
                  sraw         sp, s6, t5
                  remw         s5, s7, s9
                  and          s6, a2, a1
                  nop
                  sraiw        s9, s9, 17
                  mulhsu       a2, s6, a6
4410:             divu         a3, s0, s4
                  srliw        a7, s6, 28
                  sra          sp, s4, t0
                  sraiw        s1, a4, 25
                  csrrc        sp, 0x340, s7
                  slti         a7, t2, 1391
                  remu         s11, t5, ra
                  beq          a0, t1, 4437f
                  divu         s2, s7, ra
                  srl          zero, t3, sp
                  div          a3, zero, s1
                  add          t2, t3, a0
                  sltiu        s0, t5, 2005
                  sllw         t3, s6, zero
                  sltu         s8, t2, s11
                  sra          gp, t5, s10
                  csrrwi       a3, 0x340, 4
                  bne          zero, a5, 4447f
                  csrrc        t3, 0x340, s6
                  srl          t2, s3, s3
                  mulhsu       t1, s7, t0
                  sra          a1, a2, t3
                  sra          s3, s10, s10
                  sub          s8, s7, zero
                  .4byte 0x00100073 # ebreak
                  ori          t3, a7, 1340
                  sraw         sp, t6, t4
4437:             bne          ra, t2, 4446f
                  sllw         a4, ra, tp
                  addw         a7, s10, s0
                  sltu         zero, a2, s7
                  csrrw        s5, 0x340, a6
                  divw         a0, s2, a6
                  divw         t6, t4, s8
                  mulhu        sp, t3, t1
                  srliw        a4, t2, 24
4446:             sub          t0, s0, t4
4447:             bgeu         s0, gp, 4462f
                  beq          zero, a2, 4458f
                  bge          t0, tp, 4454f
                  remu         s2, s11, a3
                  sub          a3, s3, s10
                  slti         zero, s7, -832
                  slti         a3, t2, -692
4454:             .4byte 0x00100073 # ebreak
                  sll          a3, a2, s9
                  fence
                  remuw        a4, tp, s2
4458:             and          sp, s4, t3
                  blt          s8, t6, 4461f
                  csrrw        s8, 0x340, zero
4461:             auipc        s10, 726009
4462:             csrrw        t0, 0x340, s8
                  ori          s1, s9, -1162
                  divu         s5, t0, tp
                  andi         tp, s1, 431
                  auipc        s9, 603955
                  divuw        s3, s4, s5
                  .4byte 0x00100073 # ebreak
                  and          s5, a3, a3
                  slti         a4, tp, -1131
                  mul          t0, s9, s3
                  add          a0, a6, a2
                  csrrc        a1, 0x340, gp
                  divw         ra, t1, a1
                  srlw         t1, a7, t5
                  remuw        zero, s11, s1
                  mulhu        s7, s7, s6
                  ori          t6, s10, -453
                  slliw        t6, sp, 7
                  bltu         a2, a5, 4493f
                  rem          s6, t6, a1
                  remuw        s0, t6, ra
                  remw         s7, tp, zero
                  subw         s9, ra, a1
                  add          a1, a4, s0
                  remw         gp, s3, a2
                  srl          t0, t5, zero
                  srai         tp, gp, 29
                  blt          t3, a1, 4508f
                  csrrs        s11, 0x340, a2
                  add          s5, t6, s0
                  srli         t2, s8, 25
4493:             addw         s1, t5, a4
                  sraiw        s1, t0, 11
                  .4byte 0x00100073 # ebreak
                  srl          a7, a6, t1
                  addiw        t2, s3, -87
                  csrrs        t4, 0x340, a1
                  sltiu        zero, s3, 1186
                  mulhsu       s1, s1, s8
                  addw         ra, a3, t4
                  rem          s9, zero, s6
                  srli         t0, s2, 26
                  blt          s5, a6, 4524f
                  xor          a7, a6, ra
                  mul          gp, s2, s6
                  remw         s9, a4, s5
4508:             sltu         s11, s11, sp
                  bge          a2, a0, 4528f
                  slti         ra, a2, 840
                  remuw        t6, s0, a6
                  srlw         s5, a4, a2
                  srlw         a1, ra, a4
                  bgeu         a1, tp, 4530f
                  bge          tp, s1, 4535f
                  slti         t6, a3, -935
                  subw         s10, s10, zero
                  remw         gp, a7, a0
                  subw         a4, s10, t2
                  div          ra, a0, s0
                  slliw        ra, zero, 12
                  sraw         s9, a7, s7
                  slliw        s1, s0, 9
4524:             sub          s10, tp, a0
                  srli         s2, s0, 54
                  addi         zero, s1, -314
                  csrrw        s10, 0x340, a7
4528:             srliw        a0, s2, 26
                  addw         tp, s4, a6
4530:             blt          gp, s9, 4540f
                  csrrsi       t4, 0x340, 0
                  csrrsi       s9, 0x340, 21
                  mulhsu       t3, s1, a2
                  sltu         s7, a7, a6
4535:             sub          a3, gp, gp
                  and          s5, s9, a6
                  csrrci       s11, 0x340, 9
                  addiw        t6, s6, -1761
                  mulh         sp, t2, s8
4540:             bge          s5, ra, 4551f
                  mulhsu       gp, a7, zero
                  csrrs        gp, 0x340, t6
                  addiw        s11, sp, 107
                  slti         s2, a3, -450
                  csrrwi       a7, 0x340, 28
                  divu         a0, gp, a4
                  divu         a2, gp, a2
                  bge          tp, t3, 4559f
                  srli         t2, t4, 6
                  remu         s2, gp, a0
4551:             sraiw        ra, t1, 20
                  srai         s9, a2, 53
                  addw         a0, t6, s6
                  sltu         t6, t0, t5
                  blt          a0, a0, 4557f
                  andi         a1, s5, 499
4557:             csrrs        s7, 0x340, a6
                  mulw         a2, t0, s3
4559:             bgeu         a3, tp, 4568f
                  slliw        s3, t6, 29
                  sltu         s4, t6, s0
                  fence.i
                  srli         s1, s11, 18
                  csrrc        s8, 0x340, a6
                  srlw         t1, s9, a2
                  andi         tp, a7, 111
                  mulhsu       s2, ra, gp
4568:             mulh         s5, a6, a7
                  sltiu        s9, a3, -1272
                  csrrci       a2, 0x340, 0
                  srlw         a1, t3, s11
                  sltiu        t4, a1, 1183
                  sra          s11, s10, zero
                  slli         a1, s0, 48
                  mul          t1, s1, t0
                  addi         s5, s11, 142
                  csrrw        t3, 0x340, s10
                  csrrs        zero, 0x340, t4
                  csrrwi       t1, 0x340, 6
                  csrrci       s11, 0x340, 0
                  addi         t0, tp, 564
                  srliw        s0, t0, 24
                  divu         t3, ra, t4
                  csrrsi       s3, 0x340, 0
                  mul          s3, t0, t4
                  sraiw        sp, s8, 10
                  srlw         s6, t1, t0
                  csrrs        s1, 0x340, t1
                  or           t3, tp, s5
                  fence
                  srl          s11, t2, a0
                  sllw         t3, t0, zero
                  andi         s8, s4, 1273
                  csrrw        t4, 0x340, s1
                  addi         zero, a6, 320
                  subw         a1, t5, a3
                  slti         t0, a5, -652
                  sraiw        s8, s9, 26
                  bltu         t3, s1, 4605f
                  sra          a3, a7, ra
                  and          t3, t6, a2
                  add          tp, s8, s5
                  srli         sp, s6, 45
                  subw         s4, zero, a4
4605:             .4byte 0x00100073 # ebreak
                  xori         ra, a1, -641
                  sltiu        s1, s9, -60
                  nop
                  mulh         s7, t4, s8
                  add          a0, s1, gp
                  csrrc        a3, 0x340, s10
                  bgeu         s6, s11, 4630f
                  mulhu        t0, s6, sp
                  sltu         s6, s8, a4
                  remw         s8, t4, a3
                  slliw        t1, a7, 1
                  auipc        s4, 460282
                  srai         t3, s7, 48
                  nop
                  and          s11, t2, t0
                  srlw         s11, t0, s7
                  slt          s1, a1, s3
                  srai         s9, t4, 39
                  beq          a1, ra, 4632f
                  csrrc        s5, 0x340, s7
                  addi         s4, a4, 409
                  csrrci       t6, 0x340, 10
                  lui          t1, 352782
                  srlw         gp, s3, s8
4630:             slli         zero, s4, 10
                  divuw        s8, s6, s1
4632:             remw         s7, tp, t2
                  remuw        s7, t5, s2
                  srl          t2, t3, s4
                  divw         t6, t6, s6
                  bltu         s11, s10, 4652f
                  divw         s1, t5, sp
                  add          a3, s5, t0
                  lui          zero, 253829
                  srl          s6, gp, ra
                  bgeu         t5, s5, 4656f
                  srliw        a3, s1, 1
                  bgeu         t2, a5, 4651f
                  addw         a0, t4, t1
                  srlw         s11, s11, s4
                  xori         s0, tp, 860
                  bgeu         a1, ra, 4651f
                  sllw         a0, a5, t6
                  auipc        sp, 582344
                  sll          a1, t1, t1
4651:             divw         s4, a2, a1
4652:             addiw        s4, tp, -1691
                  remuw        t3, t5, s6
                  ori          s11, s10, -234
                  srl          s9, a6, s2
4656:             sltiu        s1, a2, 839
                  div          a0, s7, sp
                  sltu         t3, s3, t1
                  mulhsu       t0, s1, s10
                  csrrci       a4, 0x340, 15
                  slliw        zero, s1, 30
                  mulhu        s8, s2, s7
                  fence.i
                  lui          t6, 802147
                  divuw        s11, a2, s2
                  addw         a3, s10, s10
                  csrrw        a4, 0x340, s10
                  xori         t4, s11, -1059
                  nop
                  csrrw        s1, 0x340, t6
                  xori         s3, sp, -1698
                  divw         s3, s6, s6
                  subw         s1, s4, s5
                  and          a2, s6, s6
                  slt          s5, a2, t2
                  beq          s4, tp, 4677f
4677:             sll          a2, gp, s6
                  .4byte 0x00100073 # ebreak
                  div          s8, s8, s8
                  mulh         s9, s0, t0
                  ld           t1, 8(a6)
                  fence
                  addi         a6, a6, 16
                  slliw        t6, a2, 1
                  xori         s10, s7, -46
                  csrrw        a3, 0x340, s7
                  srliw        sp, sp, 4
                  sllw         a0, a5, t0
                  slti         s1, t1, -1246
8100:             addi x4, x6, 1
8100:             jalr x4, x4, 0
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
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_2:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_3:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_4:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_5:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_6:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_7:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_8:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_9:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_10:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_11:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_12:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_13:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_14:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_15:
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x342 # MCAUSE
                  srli x26, x26, 0x3f
                  beqz x26, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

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
                  addi x15, x15, -4
                  sd  x16, (x15)
                  add x16, x15, zero
                  addi x16, x16, -256
                  sd  x1, 8(x16)
                  sd  x2, 16(x16)
                  sd  x3, 24(x16)
                  sd  x4, 32(x16)
                  sd  x5, 40(x16)
                  sd  x6, 48(x16)
                  sd  x7, 56(x16)
                  sd  x8, 64(x16)
                  sd  x9, 72(x16)
                  sd  x10, 80(x16)
                  sd  x11, 88(x16)
                  sd  x12, 96(x16)
                  sd  x13, 104(x16)
                  sd  x14, 112(x16)
                  sd  x15, 120(x16)
                  sd  x16, 128(x16)
                  sd  x17, 136(x16)
                  sd  x18, 144(x16)
                  sd  x19, 152(x16)
                  sd  x20, 160(x16)
                  sd  x21, 168(x16)
                  sd  x22, 176(x16)
                  sd  x23, 184(x16)
                  sd  x24, 192(x16)
                  sd  x25, 200(x16)
                  sd  x26, 208(x16)
                  sd  x27, 216(x16)
                  sd  x28, 224(x16)
                  sd  x29, 232(x16)
                  sd  x30, 240(x16)
                  sd  x31, 248(x16)
                  add x15, x16, zero
                  csrr x26, 0x341 # MEPC
                  csrr x26, 0x342 # MCAUSE
                  li x21, 0x3 # BREAKPOINT
                  beq x26, x21, ebreak_handler
                  li x21, 0x8 # ECALL_UMODE
                  beq x26, x21, ecall_handler
                  li x21, 0x9 # ECALL_SMODE
                  beq x26, x21, ecall_handler
                  li x21, 0xb # ECALL_MMODE
                  beq x26, x21, ecall_handler
                  li x21, 0x1
                  beq x26, x21, instr_fault_handler
                  li x21, 0x5
                  beq x26, x21, load_fault_handler
                  li x21, 0x7
                  beq x26, x21, store_fault_handler
                  li x21, 0xc
                  beq x26, x21, pt_fault_handler
                  li x21, 0xd
                  beq x26, x21, pt_fault_handler
                  li x21, 0xf
                  beq x26, x21, pt_fault_handler
                  li x21, 0x2 # ILLEGAL_INSTRUCTION
                  beq x26, x21, illegal_instr_handler
                  csrr x21, 0x343 # MTVAL
                  1: la x30, test_done
                  jalr x1, x30, 0

ecall_handler:    
                  la x26, _start
                  sd x0, 0(x26)
                  sd x1, 8(x26)
                  sd x2, 16(x26)
                  sd x3, 24(x26)
                  sd x4, 32(x26)
                  sd x5, 40(x26)
                  sd x6, 48(x26)
                  sd x7, 56(x26)
                  sd x8, 64(x26)
                  sd x9, 72(x26)
                  sd x10, 80(x26)
                  sd x11, 88(x26)
                  sd x12, 96(x26)
                  sd x13, 104(x26)
                  sd x14, 112(x26)
                  sd x15, 120(x26)
                  sd x16, 128(x26)
                  sd x17, 136(x26)
                  sd x18, 144(x26)
                  sd x19, 152(x26)
                  sd x20, 160(x26)
                  sd x21, 168(x26)
                  sd x22, 176(x26)
                  sd x23, 184(x26)
                  sd x24, 192(x26)
                  sd x25, 200(x26)
                  sd x26, 208(x26)
                  sd x27, 216(x26)
                  sd x28, 224(x26)
                  sd x29, 232(x26)
                  sd x30, 240(x26)
                  sd x31, 248(x26)
                  la x30, write_tohost
                  jalr x0, x30, 0

instr_fault_handler:
                  add x16, x15, zero
                  ld  x1, 8(x16)
                  ld  x2, 16(x16)
                  ld  x3, 24(x16)
                  ld  x4, 32(x16)
                  ld  x5, 40(x16)
                  ld  x6, 48(x16)
                  ld  x7, 56(x16)
                  ld  x8, 64(x16)
                  ld  x9, 72(x16)
                  ld  x10, 80(x16)
                  ld  x11, 88(x16)
                  ld  x12, 96(x16)
                  ld  x13, 104(x16)
                  ld  x14, 112(x16)
                  ld  x15, 120(x16)
                  ld  x16, 128(x16)
                  ld  x17, 136(x16)
                  ld  x18, 144(x16)
                  ld  x19, 152(x16)
                  ld  x20, 160(x16)
                  ld  x21, 168(x16)
                  ld  x22, 176(x16)
                  ld  x23, 184(x16)
                  ld  x24, 192(x16)
                  ld  x25, 200(x16)
                  ld  x26, 208(x16)
                  ld  x27, 216(x16)
                  ld  x28, 224(x16)
                  ld  x29, 232(x16)
                  ld  x30, 240(x16)
                  ld  x31, 248(x16)
                  addi x16, x16, 256
                  add x15, x16, zero
                  ld  x16, (x15)
                  addi x15, x15, 4
                  mret

load_fault_handler:
                  add x16, x15, zero
                  ld  x1, 8(x16)
                  ld  x2, 16(x16)
                  ld  x3, 24(x16)
                  ld  x4, 32(x16)
                  ld  x5, 40(x16)
                  ld  x6, 48(x16)
                  ld  x7, 56(x16)
                  ld  x8, 64(x16)
                  ld  x9, 72(x16)
                  ld  x10, 80(x16)
                  ld  x11, 88(x16)
                  ld  x12, 96(x16)
                  ld  x13, 104(x16)
                  ld  x14, 112(x16)
                  ld  x15, 120(x16)
                  ld  x16, 128(x16)
                  ld  x17, 136(x16)
                  ld  x18, 144(x16)
                  ld  x19, 152(x16)
                  ld  x20, 160(x16)
                  ld  x21, 168(x16)
                  ld  x22, 176(x16)
                  ld  x23, 184(x16)
                  ld  x24, 192(x16)
                  ld  x25, 200(x16)
                  ld  x26, 208(x16)
                  ld  x27, 216(x16)
                  ld  x28, 224(x16)
                  ld  x29, 232(x16)
                  ld  x30, 240(x16)
                  ld  x31, 248(x16)
                  addi x16, x16, 256
                  add x15, x16, zero
                  ld  x16, (x15)
                  addi x15, x15, 4
                  mret

store_fault_handler:
                  add x16, x15, zero
                  ld  x1, 8(x16)
                  ld  x2, 16(x16)
                  ld  x3, 24(x16)
                  ld  x4, 32(x16)
                  ld  x5, 40(x16)
                  ld  x6, 48(x16)
                  ld  x7, 56(x16)
                  ld  x8, 64(x16)
                  ld  x9, 72(x16)
                  ld  x10, 80(x16)
                  ld  x11, 88(x16)
                  ld  x12, 96(x16)
                  ld  x13, 104(x16)
                  ld  x14, 112(x16)
                  ld  x15, 120(x16)
                  ld  x16, 128(x16)
                  ld  x17, 136(x16)
                  ld  x18, 144(x16)
                  ld  x19, 152(x16)
                  ld  x20, 160(x16)
                  ld  x21, 168(x16)
                  ld  x22, 176(x16)
                  ld  x23, 184(x16)
                  ld  x24, 192(x16)
                  ld  x25, 200(x16)
                  ld  x26, 208(x16)
                  ld  x27, 216(x16)
                  ld  x28, 224(x16)
                  ld  x29, 232(x16)
                  ld  x30, 240(x16)
                  ld  x31, 248(x16)
                  addi x16, x16, 256
                  add x15, x16, zero
                  ld  x16, (x15)
                  addi x15, x15, 4
                  mret

ebreak_handler:   
                  csrr  x26, 0x341
                  addi  x26, x26, 4
                  csrw  0x341, x26
                  add x16, x15, zero
                  ld  x1, 8(x16)
                  ld  x2, 16(x16)
                  ld  x3, 24(x16)
                  ld  x4, 32(x16)
                  ld  x5, 40(x16)
                  ld  x6, 48(x16)
                  ld  x7, 56(x16)
                  ld  x8, 64(x16)
                  ld  x9, 72(x16)
                  ld  x10, 80(x16)
                  ld  x11, 88(x16)
                  ld  x12, 96(x16)
                  ld  x13, 104(x16)
                  ld  x14, 112(x16)
                  ld  x15, 120(x16)
                  ld  x16, 128(x16)
                  ld  x17, 136(x16)
                  ld  x18, 144(x16)
                  ld  x19, 152(x16)
                  ld  x20, 160(x16)
                  ld  x21, 168(x16)
                  ld  x22, 176(x16)
                  ld  x23, 184(x16)
                  ld  x24, 192(x16)
                  ld  x25, 200(x16)
                  ld  x26, 208(x16)
                  ld  x27, 216(x16)
                  ld  x28, 224(x16)
                  ld  x29, 232(x16)
                  ld  x30, 240(x16)
                  ld  x31, 248(x16)
                  addi x16, x16, 256
                  add x15, x16, zero
                  ld  x16, (x15)
                  addi x15, x15, 4
                  mret

illegal_instr_handler:
                  csrr  x26, 0x341
                  addi  x26, x26, 4
                  csrw  0x341, x26
                  add x16, x15, zero
                  ld  x1, 8(x16)
                  ld  x2, 16(x16)
                  ld  x3, 24(x16)
                  ld  x4, 32(x16)
                  ld  x5, 40(x16)
                  ld  x6, 48(x16)
                  ld  x7, 56(x16)
                  ld  x8, 64(x16)
                  ld  x9, 72(x16)
                  ld  x10, 80(x16)
                  ld  x11, 88(x16)
                  ld  x12, 96(x16)
                  ld  x13, 104(x16)
                  ld  x14, 112(x16)
                  ld  x15, 120(x16)
                  ld  x16, 128(x16)
                  ld  x17, 136(x16)
                  ld  x18, 144(x16)
                  ld  x19, 152(x16)
                  ld  x20, 160(x16)
                  ld  x21, 168(x16)
                  ld  x22, 176(x16)
                  ld  x23, 184(x16)
                  ld  x24, 192(x16)
                  ld  x25, 200(x16)
                  ld  x26, 208(x16)
                  ld  x27, 216(x16)
                  ld  x28, 224(x16)
                  ld  x29, 232(x16)
                  ld  x30, 240(x16)
                  ld  x31, 248(x16)
                  addi x16, x16, 256
                  add x15, x16, zero
                  ld  x16, (x15)
                  addi x15, x15, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x26, 0x300 # MSTATUS;
                  csrr  x26, 0x304 # MIE;
                  csrr  x26, 0x344 # MIP;
                  csrrc x26, 0x344, x26 # MIP;
                  add x16, x15, zero
                  ld  x1, 8(x16)
                  ld  x2, 16(x16)
                  ld  x3, 24(x16)
                  ld  x4, 32(x16)
                  ld  x5, 40(x16)
                  ld  x6, 48(x16)
                  ld  x7, 56(x16)
                  ld  x8, 64(x16)
                  ld  x9, 72(x16)
                  ld  x10, 80(x16)
                  ld  x11, 88(x16)
                  ld  x12, 96(x16)
                  ld  x13, 104(x16)
                  ld  x14, 112(x16)
                  ld  x15, 120(x16)
                  ld  x16, 128(x16)
                  ld  x17, 136(x16)
                  ld  x18, 144(x16)
                  ld  x19, 152(x16)
                  ld  x20, 160(x16)
                  ld  x21, 168(x16)
                  ld  x22, 176(x16)
                  ld  x23, 184(x16)
                  ld  x24, 192(x16)
                  ld  x25, 200(x16)
                  ld  x26, 208(x16)
                  ld  x27, 216(x16)
                  ld  x28, 224(x16)
                  ld  x29, 232(x16)
                  ld  x30, 240(x16)
                  ld  x31, 248(x16)
                  addi x16, x16, 256
                  add x15, x16, zero
                  ld  x16, (x15)
                  addi x15, x15, 4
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
