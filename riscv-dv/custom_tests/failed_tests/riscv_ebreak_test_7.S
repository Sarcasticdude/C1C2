.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x12, h0_start
jalr x0, x12, 0
h0_start:
                  li x28, 0x8000000000001105
                  csrw 0x301, x28
kernel_sp:        
                  la x4, kernel_stack_end

trap_vec_init:    
                  la x28, mtvec_handler
                  ori x28, x28, 0
                  csrw 0x305, x28 # MTVEC

mepc_setup:       
                  la x28, init
                  csrw 0x341, x28

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x28, 0x1800
                  csrw 0x300, x28 # MSTATUS
                  li x28, 0x0
                  csrw 0x304, x28 # MIE
                  mret
init:             
                  li x0, 0x2
                  li x1, 0x0
                  li x2, 0x80000000
                  li x3, 0xf52ae80
                  li x5, 0xfc84b56f
                  li x6, 0x0
                  li x8, 0xfb737751
                  li x9, 0x4054c819
                  li x10, 0x80000000
                  li x11, 0xfe67e27b
                  li x12, 0x0
                  li x13, 0x80000000
                  li x14, 0x0
                  li x15, 0x80000000
                  li x16, 0x0
                  li x17, 0x7f0adaa0
                  li x18, 0x9
                  li x19, 0x3
                  li x20, 0x0
                  li x21, 0xfbca3fc6
                  li x22, 0xfecf8aac
                  li x23, 0xe
                  li x24, 0x2
                  li x25, 0x4
                  li x26, 0xf5129a9f
                  li x27, 0x80000000
                  li x28, 0x80000000
                  li x29, 0x0
                  li x30, 0x65bc67d4
                  li x31, 0x0
                  la x7, user_stack_end
main:             c.subw       a5, a1
                  csrrwi       t0, 0x340, 13
                  la           a1, sub_2
                  addi         a1, a1, -655
                  divu         s8, sp, a3
                  bne          a3, t3, main_j4 #branch to jump instr
                  and          a0, s3, s1
                  addw         s1, a6, a2
                  csrrw        a3, 0x340, s1
                  mulhsu       zero, s9, t3
main_j4:          jalr         t0, a1, 655 #jump main -> sub_2
                  la           gp, region_1+1596 #start riscv_load_store_rand_instr_stream_5
                  lhu          s9, -2(gp)
                  lb           ra, -7(gp)
                  sw           t1, 8(gp)
                  c.nop
                  lbu          t5, 13(gp)
                  addiw        s3, t6, -240
                  sb           s4, 13(gp)
                  lhu          s1, 14(gp)
                  sb           s7, -3(gp)
                  lh           sp, -14(gp)
                  sra          t4, s0, t1
                  c.sub        a5, s0
                  divu         t1, a7, s1
                  divu         s8, s1, sp
                  lb           s10, -7(gp)
                  lb           a7, 15(gp)
                  c.lui        a3, 26
                  sb           s0, 11(gp)
                  lb           t3, -3(gp)
                  lhu          a0, 10(gp)
                  sb           s6, -15(gp)
                  lhu          a4, -6(gp)
                  andi         s9, sp, 266
                  lbu          s7, 9(gp)
                  sra          s6, s9, s8
                  lh           a1, -10(gp)
                  sb           s4, -3(gp)
                  lb           t5, -10(gp)
                  sb           t0, -13(gp)
                  remw         a1, s4, s10
                  sb           s8, 1(gp)
                  c.addiw      sp, 30
                  lb           t3, -9(gp)
                  c.srli       a3, 23
                  srl          s4, t4, s3
                  sb           tp, 7(gp)
                  lb           t3, 14(gp)
                  nop
                  sb           t2, 5(gp) #end riscv_load_store_rand_instr_stream_5
                  la           s8, region_0+1558 #start riscv_load_store_rand_instr_stream_0
                  srliw        t5, sp, 14
                  lhu          ra, 6(s8)
                  lw           t4, -14(s8)
                  subw         a6, t2, a4
                  lw           s6, 6(s8)
                  sb           a3, 0(s8)
                  rem          a6, a3, s4
                  lbu          s2, -14(s8)
                  lb           t0, 1(s8)
                  c.li         gp, -1
                  lbu          sp, -4(s8)
                  xor          s0, t4, t0
                  sw           s8, 6(s8)
                  sb           t0, 1(s8)
                  xor          a0, s7, a0
                  lb           s2, -10(s8)
                  slli         ra, s10, 58
                  lb           a7, 15(s8)
                  lbu          zero, -11(s8)
                  lw           s7, -2(s8)
                  srliw        a0, s7, 11
                  srliw        a7, s6, 25
                  addiw        a3, s6, 348
                  sraw         t5, s2, s3
                  sb           s7, -9(s8)
                  lw           s3, 6(s8)
                  c.srai       a4, 17
                  xori         s7, t4, 921
                  remuw        a0, t1, a0
                  c.lui        a7, 21
                  ld           a6, 10(s8)
                  subw         t1, s11, t5
                  sh           ra, -12(s8) #end riscv_load_store_rand_instr_stream_0
                  la           t1, region_1+1003 #start riscv_load_store_hazard_instr_stream_3
                  sh           s2, 3(t1)
                  lh           a7, 3(t1)
                  lhu          s3, 3(t1)
                  lhu          s9, 13(t1)
                  lb           s6, -6(t1)
                  lbu          s10, -6(t1)
                  sb           s11, -6(t1)
                  divu         a0, s5, gp
                  lbu          t3, -6(t1)
                  sb           sp, -6(t1)
                  lb           t4, 2(t1)
                  remw         ra, s11, s1
                  divu         s4, s4, s4
                  lbu          gp, 2(t1)
                  lh           a1, 1(t1)
                  lbu          t6, -10(t1)
                  lbu          t5, 14(t1)
                  lbu          t5, -12(t1)
                  sra          t4, a0, a2
                  c.slli       s2, 12
                  lb           gp, -12(t1) #end riscv_load_store_hazard_instr_stream_3
                  la           a0, region_0+1734 #start riscv_load_store_hazard_instr_stream_6
                  lwu          s9, -6(a0)
                  ld           t0, -6(a0)
                  lwu          a5, -6(a0)
                  addw         s4, gp, tp
                  lh           s4, -6(a0)
                  lh           s0, -6(a0)
                  lbu          t4, -10(a0)
                  lhu          t1, -10(a0)
                  sw           s3, -10(a0)
                  c.ebreak;c.nop;
                  sb           a0, -10(a0)
                  csrrsi       s8, 0x340, 0
                  lb           s5, -10(a0)
                  lh           s11, -10(a0)
                  lh           t4, -10(a0)
                  lbu          s2, -10(a0)
                  lhu          s10, -10(a0)
                  sb           s6, -10(a0)
                  lh           s10, -10(a0)
                  sb           s10, -10(a0) #end riscv_load_store_hazard_instr_stream_6
                  addi         s8, zero, 4 #init loop 1 counter
                  sub          a1, s5, s9
                  addi         t4, zero, -11 #init loop 1 limit
main_32_1_t:      rem          s4, s9, s2
                  addi         s8, s8, -1 #update loop 1 counter
                  addi         s7, zero, -2 #init loop 0 counter
                  div          s5, a2, s11
                  addi         t3, zero, 14 #init loop 0 limit
main_32_0_t:      subw         t1, ra, s10
                  srai         s6, t1, 14
                  addi         s7, s7, 3 #update loop 0 counter
                  div          s4, s6, a5
                  blt          s7, t3, main_32_0_t #branch for loop 0
                  divw         sp, t6, gp
                  bge          s8, t4, main_32_1_t #branch for loop 1
                  sra          t6, s8, a5
                  la           s5, region_0+387 #start load_store_instr_stream_0
                  lb           t4, -42(s5)
                  la           t0, region_1+354 #start load_store_instr_stream_1
                  sw           t4, -43(s5)
                  sb           s1, 5(t0)
                  sb           s9, -7(t0)
                  sh           a1, -63(s5)
                  lhu          sp, -14(t0)
                  lw           s2, 10(t0)
                  sb           s3, -3(t0)
                  sb           s9, 7(t0)
                  sh           s0, -1(s5)
                  sd           t2, -35(s5)
                  lh           s10, -10(t0) #end load_store_instr_stream_1
                  sb           t4, 51(s5)
                  lh           s3, 45(s5) #end load_store_instr_stream_0
                  la           sp, region_0+153 #start riscv_load_store_hazard_instr_stream_5
                  sb           a4, 31(sp)
                  lh           s3, 21(sp)
                  lbu          t3, 21(sp)
                  c.addw       s1, a1
                  sb           t1, 21(sp)
                  sh           zero, 21(sp)
                  c.subw       s1, a0
                  lb           s3, -30(sp)
                  addi         gp, t2, 1820
                  c.ebreak;c.nop;
                  lbu          t3, -30(sp)
                  lb           t3, 33(sp)
                  sraw         t4, t3, t3
                  lbu          t0, 2(sp)
                  sltu         s10, sp, t4
                  srli         t0, a4, 30
                  sb           s4, -28(sp)
                  lb           a4, -28(sp)
                  lb           s10, -28(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           a5, region_1+415 #start load_store_instr_stream_4
                  la           s1, region_1+1350 #start load_store_instr_stream_3
                  la           t3, region_1+1064 #start load_store_instr_stream_2
                  la           t4, region_1+564 #start load_store_instr_stream_1
                  lw           sp, 909(a5)
                  lb           zero, -133(t4)
                  sb           s10, -253(s1)
                  lh           t0, 906(t3)
                  lb           s7, -240(s1)
                  sb           s3, 17(t4)
                  la           s6, region_1+1672 #start load_store_instr_stream_0
                  lb           sp, -194(t4)
                  lb           a6, 143(a5)
                  lb           t0, 201(s6)
                  lhu          gp, 228(t4)
                  lbu          a4, -589(t3)
                  sh           s11, -146(s6)
                  sb           a7, -234(t3)
                  lh           s7, 27(a5)
                  sw           t2, 128(t4)
                  lbu          t1, 19(t4)
                  lb           a6, 173(t3)
                  lhu          s11, 248(s6)
                  lbu          ra, -141(t4)
                  lb           s11, -190(t4) #end load_store_instr_stream_1
                  sb           t1, 21(s1)
                  lb           s7, 1413(a5)
                  sb           s11, -867(t3)
                  lbu          a3, 59(s6)
                  lhu          t5, 544(t3)
                  lh           a7, 170(s1)
                  sb           gp, 205(s6)
                  lbu          s2, 636(t3) #end load_store_instr_stream_2
                  lb           a0, -77(s6)
                  lh           t0, 28(s1) #end load_store_instr_stream_3
                  lb           a7, -98(s6)
                  sb           t2, 162(a5) #end load_store_instr_stream_4
                  sh           t4, 52(s6) #end load_store_instr_stream_0
                  la           t6, region_1+794 #start riscv_load_store_rand_instr_stream_2
                  sb           t6, -315(t6)
                  rem          a4, s5, s8
                  remw         t3, a0, a0
                  c.or         a3, a1
                  c.subw       a0, a5
                  mul          t3, a5, s4
                  lb           a5, -323(t6)
                  c.addi16sp   sp, 432
                  srai         s1, s9, 49
                  lb           s2, 869(t6)
                  sb           t3, 583(t6)
                  c.subw       a0, a0
                  srl          s8, ra, sp
                  c.ebreak;c.nop;
                  c.addi       s7, -1
                  lbu          a3, 290(t6)
                  lbu          a7, -744(t6)
                  lbu          s9, -646(t6)
                  lbu          a4, -76(t6)
                  lh           s8, 1200(t6)
                  addw         s0, a0, s5
                  srliw        s4, t3, 12
                  ld           t5, 390(t6)
                  lhu          s11, 708(t6)
                  fence
                  sh           a0, 242(t6)
                  slli         s11, s7, 10
                  sb           t4, -538(t6)
                  lhu          ra, 74(t6)
                  sh           a5, 728(t6)
                  mulhsu       s4, s3, s5
                  mul          a3, t5, t1
                  c.addi       t0, 3
                  add          a6, s2, s7
                  sw           a0, 670(t6)
                  subw         t4, s4, s11
                  lb           s0, 961(t6)
                  sb           t4, -629(t6)
                  c.nop
                  sb           s10, -730(t6) #end riscv_load_store_rand_instr_stream_2
                  addi         a4, zero, 10 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  c.li         s7, 30
main_30_0_t:      divu         a3, s4, a3
                  addi         a4, a4, -5 #update loop 0 counter
                  remw         s2, a0, t3
                  c.beqz       a4, main_30_0_t #branch for loop 0
                  srl          t4, a0, s8
                  la           a1, region_0+1134 #start riscv_load_store_rand_instr_stream_4
                  andi         t6, a2, 124
                  div          s7, a1, t1
                  lb           a4, 461(a1)
                  .4byte 0x00100073 # ebreak
                  lw           sp, -178(a1)
                  or           t4, t2, a6
                  sllw         a3, a2, s10
                  sub          s7, t5, a5
                  srai         zero, s1, 21
                  lb           s1, -45(a1)
                  lhu          s1, -542(a1)
                  sb           s9, -923(a1)
                  c.nop
                  lb           t6, 227(a1)
                  lb           s10, 557(a1)
                  sll          ra, a4, tp
                  lb           s10, -796(a1)
                  srl          s10, s6, t0
                  lbu          s8, 305(a1)
                  lbu          s11, -138(a1)
                  lbu          t1, -9(a1)
                  lbu          s6, -601(a1)
                  lb           a0, -35(a1)
                  lhu          a0, 332(a1)
                  lb           t6, 89(a1)
                  remu         ra, ra, a1
                  srl          s4, a6, a3
                  lbu          s8, 47(a1)
                  csrrci       a0, 0x340, 0
                  lbu          s6, -751(a1)
                  lb           s10, -1078(a1)
                  c.nop
                  lb           s0, 676(a1)
                  sw           s11, -1106(a1)
                  div          zero, a2, s5
                  sh           s11, -1120(a1) #end riscv_load_store_rand_instr_stream_4
                  addi         s3, zero, 8 #init loop 1 counter
                  c.li         t4, -1
                  nop
                  c.ebreak;c.nop;
                  slliw        s6, s6, 1
                  csrrci       s1, 0x340, 21
                  xor          a6, s10, tp
                  fence
                  fence
                  c.or         a1, s0
                  addi         s9, zero, -6 #init loop 1 limit
main_31_1_t:      slt          s10, t3, s11
                  c.andi       s1, 7
                  c.and        s0, s0
                  addi         s3, s3, -10 #update loop 1 counter
                  mulw         a6, s5, a0
                  sllw         a5, gp, t2
                  addi         a3, zero, -9 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
main_31_0_t:      ori          ra, a1, 739
                  c.li         s2, -1
                  addi         a3, a3, 9 #update loop 0 counter
                  c.bnez       a3, main_31_0_t #branch for loop 0
                  c.lui        s4, 27
                  andi         s6, s1, 1641
                  slliw        s6, gp, 15
                  sltu         s2, s3, t6
                  fence.i
                  c.srai       a5, 1
                  or           t5, a5, t1
                  bge          s3, s9, main_31_1_t #branch for loop 1
                  remu         s5, a5, t4
                  la           a1, region_1+44 #start riscv_hazard_instr_stream_3
                  c.andi       a5, -1
                  lh           s1, 442(a1)
                  xori         s3, s3, -1170
                  lw           s4, 1704(a1)
                  lh           a6, 1486(a1)
                  sb           s3, 194(a1)
                  csrrci       a6, 0x340, 13
                  csrrsi       t6, 0x340, 14
                  fence.i
                  sh           s3, 150(a1)
                  sb           t6, 247(a1)
                  and          a5, s3, s3
                  sb           s1, 1745(a1)
                  addi         s1, s1, -1501
                  addw         s1, a6, t6
                  c.nop
                  lb           a5, 751(a1)
                  c.sub        s1, a5
                  sub          t6, s4, s3
                  c.mv         a6, s1
                  sd           s4, 1324(a1)
                  lbu          a6, 1369(a1)
                  divw         t6, s3, a5
                  sb           s3, 523(a1)
                  div          a5, a5, t6
                  slti         s1, s1, -760
                  lbu          s1, 37(a1)
                  lhu          t6, 248(a1)
                  lb           s1, 747(a1)
                  c.andi       a5, -1
                  mulhu        a6, t6, a5
                  lbu          s3, 287(a1)
                  lh           t6, 1674(a1) #end riscv_hazard_instr_stream_3
                  addi         a4, zero, 0 #init loop 1 counter
                  remuw        a1, gp, t2
                  addi         s9, zero, 17 #init loop 1 limit
                  c.srai       a0, 5
main_29_1_t:      addiw        s3, s10, -2040
                  c.addi4spn   s1, sp, 288
                  addi         a4, a4, 9 #update loop 1 counter
                  subw         s5, sp, t6
                  fence
                  addi         a5, zero, 2 #init loop 0 counter
                  addi         a3, zero, 18 #init loop 0 limit
                  lui          s1, 846417
                  srai         a7, t5, 40
                  c.sub        a1, a4
                  c.ebreak;c.nop;
                  xor          a1, s3, s8
main_29_0_t:      nop
                  remuw        s1, s10, gp
                  addi         a5, a5, 2 #update loop 0 counter
                  c.sub        a0, s0
                  div          s0, tp, t4
                  bne          a5, a3, main_29_0_t #branch for loop 0
                  c.or         s1, a1
                  c.ebreak;c.nop;
                  rem          s5, t3, t4
                  blt          a4, s9, main_29_1_t #branch for loop 1
                  andi         s7, zero, 1627
                  la           sp, region_1+1879 #start riscv_hazard_instr_stream_5
                  sb           a5, -570(sp)
                  c.nop
                  divu         a3, a5, t4
                  ori          a3, t4, -987
                  csrrs        ra, 0x340, ra
                  c.srai       s1, 18
                  c.addiw      a3, 2
                  c.nop
                  c.nop
                  div          ra, s3, a3
                  c.lui        s3, 15
                  lbu          s3, -1712(sp)
                  sb           a3, -1480(sp)
                  lhu          s1, -1509(sp)
                  sllw         t4, a5, s3
                  fence
                  csrrci       t4, 0x340, 29
                  lb           t4, -80(sp)
                  c.addiw      a5, -1
                  auipc        t4, 298527
                  lbu          a5, -1446(sp)
                  sd           s1, 65(sp)
                  c.ebreak;c.nop;
                  sh           a3, -1043(sp)
                  lbu          s3, -1776(sp)
                  c.or         a5, a5
                  srl          a5, a3, a3
                  lbu          a5, -1272(sp)
                  divw         t4, a3, t4
                  sraw         t4, a5, a5
                  lb           s3, -417(sp)
                  lhu          s1, -979(sp)
                  srl          a5, a5, a3
                  c.or         s1, a3
                  lbu          s1, -1374(sp)
                  lb           s1, -880(sp)
                  lw           ra, -403(sp)
                  slliw        a3, a5, 31
                  mulw         ra, s1, a3
                  sb           ra, -1505(sp)
                  addiw        a5, t4, 1243
                  c.srai       a3, 25
                  lh           t4, -1389(sp)
                  lbu          a3, -1848(sp)
                  sb           a5, -244(sp)
                  lb           a3, -584(sp)
                  slti         t4, t4, 166
                  slli         ra, a3, 32
                  c.or         a3, a5
                  slti         t4, ra, 2034
                  sb           t4, -1456(sp) #end riscv_hazard_instr_stream_5
main_13:          jal          t0, 6f
0:                c.j          9f
1:                jal          ra, 7f
2:                jal          ra, 5f
3:                c.j          1b
4:                jal          sp, 2b
5:                c.j          3b
6:                c.j          15f
7:                c.j          13f
8:                jal          s8, 17f
9:                jal          ra, 11f
10:               c.j          14f
11:               c.j          8b
12:               c.j          4b
13:               c.j          0b
14:               c.j          16f
15:               c.j          10b
16:               c.j          12b
17:               sllw         s3, t0, a3
                  la           t0, region_1+825 #start riscv_load_store_rand_instr_stream_6
                  sb           sp, -60(t0)
                  lh           sp, 5(t0)
                  sb           a2, -56(t0)
                  sraw         a5, t5, ra
                  lbu          t6, -29(t0)
                  add          zero, ra, t3
                  sb           t4, -10(t0)
                  addi         s6, t6, -86
                  lhu          a4, 39(t0)
                  lbu          s8, -41(t0)
                  and          t6, a1, ra
                  csrrs        s5, 0x340, a1
                  lbu          zero, 32(t0)
                  addiw        s1, s10, -1167
                  slti         s2, tp, -216
                  mulhu        a0, s4, a4
                  lbu          t5, -42(t0)
                  sb           t2, -32(t0)
                  sb           t4, 54(t0)
                  sb           a4, 10(t0)
                  lh           s0, 15(t0)
                  lb           t3, 52(t0)
                  lhu          s11, -47(t0)
                  c.addiw      s4, 10
                  lb           a6, -14(t0)
                  lbu          a6, -51(t0)
                  lbu          s2, -5(t0)
                  addiw        a5, gp, -1797
                  csrrc        a4, 0x340, s3
                  sb           zero, 13(t0)
                  lh           a7, 11(t0)
                  sb           a0, 58(t0)
                  lui          s8, 176959
                  divuw        a5, s9, t0
                  c.addi4spn   s1, sp, 288
                  lbu          t1, -14(t0)
                  .4byte 0x00100073 # ebreak
                  slliw        s11, s6, 12
                  sh           t3, -5(t0)
                  sw           s7, 27(t0)
                  sb           t0, 45(t0)
                  lh           s2, -35(t0)
                  sb           s7, 6(t0)
                  lbu          a0, 13(t0)
                  c.addiw      a3, 4
                  sw           t5, -29(t0) #end riscv_load_store_rand_instr_stream_6
                  la           s9, region_0+1380 #start riscv_hazard_instr_stream_0
                  lbu          a7, 215(s9)
                  lb           s0, -51(s9)
                  srlw         a3, a3, a0
                  divuw        a0, a7, a3
                  srliw        t4, t4, 14
                  lw           a3, 0(s9)
                  subw         t4, t4, s5
                  lb           t4, -85(s9)
                  c.mv         a7, a7
                  sb           a0, -197(s9)
                  c.and        s0, s0
                  lbu          a3, 108(s9)
                  sb           a3, 233(s9)
                  sb           a3, -21(s9)
                  sb           s5, 160(s9)
                  srliw        t4, t4, 27
                  c.xor        s0, a3
                  slliw        a3, s0, 27
                  c.subw       a0, a3
                  sub          a3, a0, s5
                  slti         a7, s5, -1257
                  c.nop
                  sb           a7, -128(s9) #end riscv_hazard_instr_stream_0
                  la           a5, region_0+1929 #start load_store_instr_stream_1
                  sh           sp, -1013(a5)
                  sb           t0, -1639(a5)
                  la           s4, region_1+20 #start load_store_instr_stream_0
                  lb           gp, -558(a5)
                  sb           a0, -1734(a5)
                  sb           t1, -1050(a5)
                  lhu          a6, -1(a5)
                  sb           zero, 1239(s4)
                  lw           a7, 1296(s4)
                  sb           a6, 978(s4)
                  lbu          t5, -84(a5)
                  lbu          s3, -967(a5)
                  lbu          a6, 393(s4)
                  sb           a1, 1843(s4)
                  sh           ra, -1713(a5) #end load_store_instr_stream_1
                  lbu          a6, 1355(s4) #end load_store_instr_stream_0
                  la           a6, region_0+1281 #start load_store_instr_stream_0
                  la           a1, region_0+671 #start load_store_instr_stream_1
                  lb           zero, -8(a6)
                  la           a4, region_0+248 #start load_store_instr_stream_2
                  lbu          sp, 598(a1)
                  sb           t3, -6(a6)
                  lw           ra, -43(a1)
                  sb           a6, -6(a6)
                  sb           t5, -14(a6)
                  lb           t3, -6(a4)
                  lb           s1, 331(a1)
                  lbu          a3, -10(a6)
                  sb           t6, 238(a1)
                  sb           tp, -496(a1)
                  lhu          s7, -7(a6)
                  sh           s9, -10(a4)
                  lb           s10, -10(a4)
                  sb           a5, 8(a6)
                  sb           s0, 11(a4)
                  lh           a0, -437(a1)
                  lbu          s6, -3(a4)
                  sb           a2, 626(a1)
                  sb           t3, -572(a1) #end load_store_instr_stream_1
                  lb           a5, -14(a4)
                  c.sd         a1, 8(a4) #end load_store_instr_stream_2
                  sb           a4, 12(a6) #end load_store_instr_stream_0
                  la           t1, region_1+1343 #start load_store_instr_stream_1
                  la           a4, region_1+1580 #start load_store_instr_stream_0
                  lb           s0, -429(t1)
                  la           a6, region_1+510 #start load_store_instr_stream_4
                  la           t6, region_1+666 #start load_store_instr_stream_3
                  lbu          a3, -19(a6)
                  la           s2, region_1+995 #start load_store_instr_stream_2
                  lb           s11, -29(a6)
                  lbu          s1, 110(s2)
                  lb           a1, -32(a4)
                  lb           s8, 51(a6)
                  lhu          a1, -4(t6)
                  lb           s1, -201(a4)
                  sb           zero, -178(t1)
                  sb           t0, -796(s2)
                  lb           t5, -49(a6)
                  lwu          a3, -519(t1)
                  lh           s3, 2(t6)
                  sh           s0, 347(t1)
                  sb           a5, -38(a6)
                  lb           a1, 208(a4)
                  lh           a1, -670(a4)
                  lb           s11, 402(t1)
                  lbu          a7, 32(a6)
                  lb           a1, -468(t1)
                  lbu          t4, 936(s2)
                  lbu          t5, -717(a4)
                  lbu          s3, -837(a4)
                  sh           a6, -10(t6)
                  lb           s4, -609(s2)
                  sd           a0, 509(s2)
                  lb           s8, -1435(a4)
                  lb           a0, 448(t1)
                  lb           s7, 134(s2)
                  lbu          a1, -245(t1)
                  lbu          ra, 3(t6)
                  lbu          s8, -44(a6)
                  lbu          t3, -358(s2)
                  lb           zero, -409(t1)
                  lbu          s4, 11(t6)
                  lbu          s9, -927(s2)
                  lh           s10, -4(t6) #end load_store_instr_stream_3
                  sb           a6, 553(t1) #end load_store_instr_stream_1
                  sb           a3, -9(a6)
                  lhu          s10, 803(s2) #end load_store_instr_stream_2
                  lbu          a0, -391(a4)
                  sb           s10, -31(a6) #end load_store_instr_stream_4
                  lb           ra, 37(a4) #end load_store_instr_stream_0
main_8:           jal          t0, 7f
0:                c.j          1f
1:                c.j          10f
2:                jal          ra, 11f
3:                jal          ra, 9f
4:                c.j          5f
5:                c.j          3b
6:                jal          ra, 2b
7:                jal          s11, 8f
8:                jal          ra, 4b
9:                c.j          0b
10:               c.j          6b
11:               and          t1, tp, s7
                  la           s6, region_1+1805 #start load_store_instr_stream_1
                  la           s5, region_0+996 #start load_store_instr_stream_0
                  lhu          t3, 75(s6)
                  sh           s9, -399(s6)
                  sb           a4, 456(s5)
                  lbu          s9, -368(s5)
                  sh           s8, 79(s6)
                  lh           s1, -499(s6)
                  lbu          s4, 795(s5)
                  lh           s11, -856(s5)
                  sw           s10, -660(s5)
                  lbu          s0, -454(s6)
                  sh           s3, -267(s6)
                  lhu          t5, 748(s5)
                  lb           gp, -1739(s6)
                  sb           s7, -246(s6) #end load_store_instr_stream_1
                  sh           tp, 78(s5) #end load_store_instr_stream_0
main_10:          jal          t0, 1f
0:                c.j          8f
1:                c.j          28f
2:                c.j          7f
3:                jal          t1, 20f
4:                jal          t1, 14f
5:                c.j          11f
6:                jal          ra, 18f
7:                c.j          25f
8:                jal          gp, 24f
9:                c.j          2b
10:               jal          ra, 27f
11:               c.j          17f
12:               jal          t3, 13f
13:               c.j          0b
14:               jal          ra, 5b
15:               jal          t1, 29f
16:               c.j          21f
17:               c.j          9b
18:               c.j          12b
19:               c.j          26f
20:               c.j          23f
21:               c.j          22f
22:               c.j          19b
23:               jal          t1, 16b
24:               c.j          15b
25:               jal          ra, 6b
26:               jal          t1, 10b
27:               jal          ra, 4b
28:               c.j          3b
29:               addiw        s7, s3, 858
                  la           a0, region_0+141 #start riscv_load_store_hazard_instr_stream_0
                  sb           t4, -1(a0)
                  lbu          a3, -1(a0)
                  sw           t0, -1(a0)
                  lh           a6, -9(a0)
                  lb           a5, -16(a0)
                  sh           s1, -9(a0)
                  lb           s7, 6(a0)
                  c.subw       a3, a1
                  lb           t1, -3(a0)
                  lb           s10, -3(a0)
                  lb           ra, 10(a0)
                  lbu          a3, -11(a0)
                  c.ebreak;c.nop;
                  remw         t6, s6, gp
                  lhu          t3, -3(a0)
                  addi         s2, sp, 14
                  lbu          s5, 5(a0)
                  sh           s4, 9(a0)
                  lb           s7, 9(a0)
                  sb           s2, 9(a0) #end riscv_load_store_hazard_instr_stream_0
main_9:           jal          t0, 13f
0:                c.j          3f
1:                c.j          20f
2:                c.j          17f
3:                c.j          8f
4:                jal          t0, 7f
5:                jal          t6, 11f
6:                jal          ra, 1b
7:                jal          s3, 23f
8:                jal          t1, 12f
9:                c.j          21f
10:               c.j          15f
11:               c.j          18f
12:               c.j          4b
13:               c.j          5b
14:               jal          sp, 2b
15:               c.j          19f
16:               jal          ra, 14b
17:               c.j          9b
18:               c.j          6b
19:               jal          ra, 22f
20:               c.j          16b
21:               jal          ra, 10b
22:               jal          t1, 0b
23:               .4byte 0x00100073 # ebreak
                  la           sp, region_1+1656 #start riscv_load_store_hazard_instr_stream_4
                  lb           s7, -503(sp)
                  lb           s0, -503(sp)
                  lbu          t5, -503(sp)
                  sb           a1, -503(sp)
                  lbu          gp, -51(sp)
                  lb           s0, -370(sp)
                  sh           s10, -370(sp)
                  lh           zero, -1506(sp)
                  lb           s10, -23(sp)
                  addw         s6, tp, s8
                  lb           s6, -849(sp)
                  lb           a7, -849(sp)
                  srlw         s6, a3, a3
                  lb           t6, -849(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_0+1374 #start riscv_load_store_rand_instr_stream_3
                  sb           s4, 27(sp)
                  c.srai       s0, 28
                  sh           a3, 46(sp)
                  c.or         a4, a4
                  lb           s8, 51(sp)
                  sb           t2, -83(sp)
                  csrrwi       s9, 0x340, 10
                  sraw         s9, a1, t0
                  c.addiw      t6, -1
                  c.sub        a5, s0
                  lh           a1, 196(sp)
                  c.addi       a6, 6
                  lhu          s9, 90(sp)
                  slt          s8, a5, s6
                  csrrs        s8, 0x340, a7
                  remw         a6, s7, sp
                  sw           gp, 230(sp)
                  lh           zero, 204(sp)
                  lb           a5, -87(sp)
                  sb           tp, 227(sp)
                  lbu          t5, -205(sp) #end riscv_load_store_rand_instr_stream_3
                  la           ra, region_1+190 #start riscv_hazard_instr_stream_2
                  sb           s11, 659(ra)
                  csrrwi       t3, 0x340, 28
                  mulhu        t3, s3, s3
                  lb           s10, 87(ra)
                  subw         s11, s10, t3
                  lhu          t3, 1236(ra)
                  sb           s11, 1605(ra)
                  sltiu        a3, s10, -494
                  lbu          s3, 1390(ra)
                  lb           s0, -75(ra)
                  srliw        s0, s0, 15
                  c.subw       s0, s0
                  sb           s11, 993(ra)
                  slliw        s11, s10, 10
                  lb           a3, 1471(ra)
                  sb           s11, 1069(ra)
                  remu         s0, s0, s0
                  c.addw       a3, a3
                  lbu          a3, 736(ra)
                  slti         s10, s3, -551
                  .4byte 0x00100073 # ebreak
                  lw           a3, 758(ra)
                  c.andi       s0, -1
                  sb           s0, 37(ra)
                  addw         s11, t3, t3
                  c.addi       t3, 5
                  lbu          s0, 1706(ra)
                  sltiu        a3, s10, 472
                  lhu          s0, 1668(ra)
                  lhu          s10, 1040(ra)
                  lui          s0, 296027
                  or           s0, t3, s3
                  csrrsi       s11, 0x340, 21
                  csrrw        a3, 0x340, s3
                  addiw        s10, t3, 1809
                  lb           s10, 1105(ra)
                  c.mv         s11, s3
                  lb           s10, 311(ra)
                  lhu          s0, 1310(ra)
                  sw           s10, 1634(ra)
                  lhu          s0, 220(ra)
                  csrrsi       s11, 0x340, 0
                  ld           s0, 802(ra)
                  lb           t3, 1159(ra)
                  lb           s10, -129(ra)
                  divw         a3, s3, a3
                  lb           a3, 1053(ra)
                  srlw         s11, s10, s10
                  lbu          s0, 1147(ra)
                  sb           a3, 691(ra) #end riscv_hazard_instr_stream_2
                  la           s1, region_1+1317 #start load_store_instr_stream_1
                  lhu          a5, -7(s1)
                  la           sp, region_1+1777 #start load_store_instr_stream_0
                  lbu          a1, -62(s1)
                  lbu          s4, -23(s1)
                  lbu          s3, -108(sp)
                  lb           a1, -156(sp)
                  lb           t1, -130(sp)
                  lbu          t3, -48(s1)
                  lb           a7, -186(sp)
                  lb           a3, -56(s1)
                  sh           t5, 109(sp)
                  lbu          zero, 54(sp)
                  lbu          s8, -22(s1)
                  lbu          s0, -80(sp)
                  lhu          s11, 11(s1)
                  lb           s7, -212(sp)
                  lb           s2, -8(s1) #end load_store_instr_stream_1
                  lw           a7, 107(sp) #end load_store_instr_stream_0
                  la           s5, region_0+1412 #start load_store_instr_stream_2
                  la           s4, region_0+723 #start load_store_instr_stream_4
                  sh           a0, 22(s5)
                  la           s2, region_0+545 #start load_store_instr_stream_1
                  lbu          s8, -12(s4)
                  sb           a3, 7(s5)
                  la           a3, region_0+201 #start load_store_instr_stream_0
                  sb           zero, 13(a3)
                  lh           a5, 9(s4)
                  lb           s3, -18(s5)
                  sh           s9, 23(s2)
                  lwu          s0, 7(s2)
                  lb           s11, -16(s4)
                  la           a0, region_0+98 #start load_store_instr_stream_3
                  lbu          ra, -48(a0)
                  sb           t4, -1(s5)
                  sb           a0, -60(a3)
                  lbu          a1, -31(a0)
                  lw           t4, -44(s5)
                  lbu          t5, 16(s4)
                  lb           zero, -6(a3)
                  lhu          a5, 45(s2)
                  lb           s1, 47(a0)
                  sh           a3, 7(a3)
                  lbu          s1, 16(s4)
                  lb           sp, 54(a3)
                  lb           t5, -6(s2)
                  sb           t5, 3(a0)
                  lbu          a5, 10(s4)
                  lhu          s7, 60(s5)
                  sb           a1, 48(a3)
                  sb           t1, -9(s5)
                  lh           s9, 15(s4)
                  lb           gp, 13(a0)
                  lbu          sp, -16(s2) #end load_store_instr_stream_1
                  lb           t1, 10(s4)
                  lbu          s8, -37(s5)
                  sb           t5, 51(a0)
                  sb           zero, 51(s5) #end load_store_instr_stream_2
                  lbu          s9, 10(a3)
                  sb           t6, -15(s4) #end load_store_instr_stream_4
                  ld           ra, -42(a0) #end load_store_instr_stream_3
                  lbu          a4, -64(a3) #end load_store_instr_stream_0
                  la           sp, region_1+1058 #start riscv_load_store_hazard_instr_stream_1
                  c.slli       s10, 24
                  lbu          s3, -20(sp)
                  sw           s4, 26(sp)
                  sb           s3, -45(sp)
                  lb           s9, -45(sp)
                  sb           t6, -45(sp)
                  lb           s0, 61(sp)
                  lbu          s5, 61(sp)
                  lbu          s2, 61(sp)
                  c.nop
                  lb           zero, 61(sp)
                  sraw         t6, a7, s5
                  lbu          a5, 61(sp)
                  divw         t1, s6, s11
                  srl          s9, zero, s9
                  sb           s9, 61(sp)
                  sh           s4, 56(sp) #end riscv_load_store_hazard_instr_stream_1
                  addi         s6, zero, 5 #init loop 1 counter
                  csrrci       s2, 0x340, 0
                  c.mv         s5, t3
                  c.addi16sp   sp, -16
                  sllw         s1, t4, a2
                  slt          s11, gp, t0
                  nop
                  c.addiw      gp, 31
                  sltiu        a7, a5, -1952
                  sll          s11, a5, a5
                  addi         s9, zero, -16 #init loop 1 limit
                  csrrci       s5, 0x340, 0
                  csrrs        t5, 0x340, s1
main_28_1_t:      sub          s0, a0, t6
                  addi         s6, s6, -2 #update loop 1 counter
                  addiw        s4, a7, -1198
                  sub          a5, s10, s8
                  c.or         a3, a2
                  addi         a4, zero, 3 #init loop 0 counter
                  ori          a0, tp, -1089
                  addi         zero, zero, 0 #init loop 0 limit
                  divu         a0, a1, ra
main_28_0_t:      xori         sp, ra, -1209
                  mulh         t0, s11, s4
                  addi         a4, a4, -3 #update loop 0 counter
                  csrrwi       a7, 0x340, 21
                  c.bnez       a4, main_28_0_t #branch for loop 0
                  fence
                  bge          s6, s9, main_28_1_t #branch for loop 1
                  or           a7, s5, zero
                  la           a7, region_0+1845 #start riscv_load_store_rand_instr_stream_1
                  c.slli       t6, 8
                  lh           sp, -3(a7)
                  sb           a1, 6(a7)
                  lh           gp, -7(a7)
                  lh           a0, 15(a7)
                  sllw         s0, gp, a7
                  remuw        a3, s11, zero
                  c.addiw      s5, -1
                  c.addi       t3, -1
                  csrrsi       t6, 0x340, 27
                  lui          s4, 917708
                  sb           a2, -8(a7)
                  lb           t4, -1(a7)
                  nop
                  sb           a2, -14(a7)
                  remu         ra, a3, s1
                  sltu         s2, a0, a0
                  lbu          s11, 0(a7)
                  sb           s1, 2(a7)
                  lbu          s0, 12(a7)
                  lb           a0, 2(a7)
                  lbu          a1, 2(a7)
                  lh           s5, 7(a7)
                  lw           s10, -9(a7)
                  lb           s11, 12(a7)
                  lb           t3, -12(a7)
                  c.sub        a1, a4
                  c.li         t5, -1
                  xor          t6, a2, sp
                  lbu          sp, -6(a7)
                  lbu          zero, 4(a7)
                  mulw         t4, s11, a0
                  addw         t6, t2, t1
                  sh           s0, 15(a7)
                  lbu          a3, -3(a7) #end riscv_load_store_rand_instr_stream_1
                  la           s10, region_0+334 #start load_store_instr_stream_1
                  la           a4, region_0+299 #start load_store_instr_stream_2
                  la           s1, region_0+1473 #start load_store_instr_stream_0
                  sb           t5, -42(a4)
                  lbu          t5, -5(s10)
                  lbu          a5, -54(s1)
                  sb           s10, -30(s10)
                  lbu          a7, 22(a4)
                  lbu          s7, 14(a4)
                  sh           s7, -52(s10)
                  sb           s0, 26(a4)
                  lb           t1, 6(s1)
                  lbu          t1, -56(s1)
                  sh           a4, 45(s1)
                  lb           s8, -22(a4)
                  sh           s3, 35(a4)
                  lbu          s9, -63(s10)
                  lhu          s7, 28(s10) #end load_store_instr_stream_1
                  lhu          s5, -13(s1)
                  lb           s11, 20(a4)
                  lb           s11, 35(a4)
                  lb           s4, -33(a4)
                  lbu          t3, -26(a4) #end load_store_instr_stream_2
                  lbu          t1, 18(s1) #end load_store_instr_stream_0
                  la           gp, region_1+1337 #start riscv_hazard_instr_stream_1
                  lh           zero, 37(gp)
                  csrrwi       a0, 0x340, 2
                  lw           a1, 7(gp)
                  lw           ra, 7(gp)
                  sh           s0, -35(gp)
                  srl          t6, a0, a0
                  subw         s0, t6, s0
                  c.addiw      t6, 25
                  sh           a0, 31(gp)
                  sltiu        a1, a1, -966
                  .4byte 0x00100073 # ebreak
                  lui          a0, 312873
                  lhu          zero, -43(gp)
                  sub          zero, ra, ra
                  lbu          t6, 44(gp)
                  sh           a0, -45(gp)
                  sltu         s0, t6, a0
                  csrrci       a1, 0x340, 0
                  addw         t6, s0, zero
                  c.srli       s0, 25
                  lbu          a0, 35(gp)
                  sb           ra, -6(gp)
                  sb           a0, 35(gp) #end riscv_hazard_instr_stream_1
main_12:          jal          t0, 2f
0:                jal          t1, 17f
1:                c.j          9f
2:                jal          ra, 13f
3:                jal          ra, 4f
4:                jal          ra, 12f
5:                c.j          8f
6:                jal          ra, 10f
7:                c.j          15f
8:                c.j          16f
9:                c.j          7b
10:               jal          sp, 22f
11:               c.j          5b
12:               c.j          18f
13:               jal          sp, 14f
14:               jal          t0, 23f
15:               jal          t1, 26f
16:               c.j          1b
17:               c.j          28f
18:               jal          ra, 20f
19:               jal          t4, 27f
20:               jal          ra, 24f
21:               jal          gp, 11b
22:               c.j          25f
23:               c.j          3b
24:               jal          s3, 21b
25:               jal          gp, 19b
26:               jal          s7, 6b
27:               c.j          0b
28:               slliw        s5, a7, 19
main_7:           jal          t0, 13f
0:                c.j          2f
1:                jal          ra, 7f
2:                c.j          4f
3:                jal          ra, 0b
4:                jal          ra, 5f
5:                c.j          16f
6:                jal          s9, 15f
7:                jal          t0, 14f
8:                c.j          17f
9:                jal          t1, 10f
10:               c.j          18f
11:               jal          ra, 3b
12:               c.j          11b
13:               jal          ra, 8b
14:               c.j          12b
15:               jal          ra, 1b
16:               jal          ra, 9b
17:               c.j          6b
18:               slti         s3, s7, 1885
                  la           a6, region_1+1230 #start load_store_instr_stream_0
                  la           s5, region_1+596 #start load_store_instr_stream_2
                  lhu          zero, -298(a6)
                  lbu          s3, -5(s5)
                  la           s4, region_1+100 #start load_store_instr_stream_1
                  lb           a1, 82(s5)
                  lb           s6, 343(a6)
                  sb           s4, -1059(a6)
                  sh           a7, 130(s5)
                  sb           gp, -39(s4)
                  lbu          s11, 375(a6)
                  sh           s10, -378(a6)
                  lb           s7, 237(s4)
                  lhu          s9, 504(a6)
                  sb           a6, 119(s4)
                  lbu          a4, 5(s4)
                  sb           a3, -638(a6)
                  lbu          s6, 158(s4)
                  sb           zero, 26(s5)
                  sh           tp, 26(a6)
                  sb           a5, 66(s5)
                  lbu          t1, 311(a6)
                  lh           ra, -52(s4)
                  lbu          a7, 104(s4)
                  sb           a0, -49(s5) #end load_store_instr_stream_2
                  lbu          t0, 107(s4) #end load_store_instr_stream_1
                  lh           s11, 178(a6) #end load_store_instr_stream_0
                  la           gp, region_0+457 #start riscv_load_store_hazard_instr_stream_2
                  csrrc        a7, 0x340, zero
                  sb           s0, 1036(gp)
                  lbu          s4, 1036(gp)
                  lb           t6, 1036(gp)
                  lb           t4, 1036(gp)
                  lb           a7, 1036(gp)
                  lb           s11, 1036(gp)
                  sb           s3, 1036(gp)
                  lbu          t4, 1036(gp)
                  lbu          s10, 1036(gp)
                  lb           a5, 1036(gp)
                  sb           a5, 1036(gp)
                  lb           sp, 1036(gp)
                  lbu          t4, 1036(gp)
                  lb           s5, 132(gp)
                  lbu          t0, 132(gp) #end riscv_load_store_hazard_instr_stream_2
                  la           s3, region_0+1437 #start load_store_instr_stream_1
                  la           t1, region_1+616 #start load_store_instr_stream_0
                  sw           s10, -4(t1)
                  lbu          a5, 17(s3)
                  lb           t6, -12(t1)
                  sh           s1, 49(s3)
                  lhu          t6, 55(s3)
                  lbu          s11, -5(t1)
                  lbu          a6, -6(s3)
                  lbu          a1, 46(s3)
                  lb           a1, -7(t1)
                  lbu          t6, -14(s3) #end load_store_instr_stream_1
                  lb           t5, -3(t1)
                  lb           s4, -9(t1) #end load_store_instr_stream_0
main_11:          jal          t0, 6f
0:                jal          ra, 13f
1:                jal          a0, 0b
2:                c.j          10f
3:                c.j          9f
4:                c.j          14f
5:                c.j          2b
6:                c.j          12f
7:                c.j          16f
8:                jal          ra, 11f
9:                c.j          4b
10:               c.j          8b
11:               c.j          1b
12:               jal          s7, 3b
13:               jal          t1, 7b
14:               jal          ra, 15f
15:               jal          t1, 5b
16:               c.add        s0, t3
                  la           s0, region_1+1694 #start load_store_instr_stream_0
                  la           s7, region_0+522 #start load_store_instr_stream_1
                  sw           s6, -230(s0)
                  sw           a5, 14(s7)
                  lw           a3, -114(s0)
                  sb           a7, -3(s7)
                  sb           sp, 163(s0)
                  lb           s4, -3(s7)
                  sb           t3, 99(s0)
                  sb           t0, 129(s0)
                  sb           a7, -67(s0)
                  lb           s1, -7(s7)
                  lbu          a6, 69(s0)
                  lb           t0, 1(s7) #end load_store_instr_stream_1
                  sb           a4, -164(s0)
                  lbu          s6, 235(s0) #end load_store_instr_stream_0
                  c.srli       a1, 29
                  c.addw       a1, s1
                  blt          s9, s6, 20f
                  c.xor        a5, a2
                  bgeu         sp, t4, 18f
                  c.srli       s0, 30
                  csrrsi       s3, 0x340, 24
                  c.xor        a3, a0
                  divw         t1, a0, s3
                  fence
                  fence.i
                  csrrs        a3, 0x340, a5
                  sllw         a3, s11, t3
                  fence.i
                  c.lui        a0, 27
                  andi         s2, a2, 1893
                  slti         t5, ra, 437
                  auipc        a7, 492127
                  rem          s2, s8, sp
                  c.addi16sp   sp, -16
                  c.addi       s4, -1
                  la           s5, sub_1
                  addi         s5, s5, 224
                  addiw        s4, t6, 817
                  xori         a5, a3, -882
main_j5:          jalr         t0, s5, -223 #jump main -> sub_1
                  csrrw        s6, 0x340, tp
                  c.addi       a1, -1
18:               mulw         a6, s6, s1
                  c.nop
20:               addw         s0, a1, a6
                  sllw         sp, s3, s2
                  csrrc        s10, 0x340, t5
                  addw         s5, t2, s11
                  and          a6, s1, ra
                  sraw         a6, s11, s2
                  sra          t3, s7, s6
                  c.and        a3, a3
                  remw         s1, t4, t0
                  c.beqz       a5, 48f
                  ori          zero, t0, 1340
                  addw         a6, a3, a2
                  slliw        a4, a2, 3
                  sllw         t5, s4, s8
                  srai         t6, s10, 46
                  c.addiw      t6, 9
                  add          a7, s10, a0
                  mulh         s5, s8, t6
                  c.srai       a1, 26
                  c.addi4spn   s1, sp, 944
                  addw         t1, s0, zero
                  srliw        s0, a3, 10
                  c.sub        a3, a3
                  and          a1, t2, a6
                  mulw         t4, s10, tp
                  rem          t5, t4, t3
                  addi         s5, s11, -268
                  slliw        s3, a3, 6
48:               csrrw        s9, 0x340, a7
                  srli         s9, s6, 31
                  c.addiw      gp, -1
                  xor          s11, a4, a2
                  csrrwi       s1, 0x340, 23
                  c.slli       a0, 22
                  bne          ra, t3, 59f
                  add          gp, t2, ra
                  sraw         a0, s2, s0
                  c.ebreak;c.nop;
                  divu         s9, s9, gp
59:               csrrc        s8, 0x340, t1
                  divuw        gp, t5, t4
                  divw         s2, a4, s4
                  c.or         a1, a3
                  c.slli       s2, 2
                  andi         t6, a3, 1590
                  slliw        a6, s11, 16
                  bltu         t5, s11, 75f
                  sra          a3, s8, a3
                  bltu         s7, s11, 73f
                  divw         a4, a4, t4
                  csrrc        s10, 0x340, s2
                  sraw         a0, a1, ra
                  sltiu        s4, sp, 24
73:               sltiu        sp, t3, 753
                  mulhu        a0, a1, tp
75:               mulhu        t0, t1, t5
                  xor          s6, s11, s1
                  c.addw       a4, a2
                  .4byte 0x00100073 # ebreak
                  rem          s1, s3, a5
                  srli         t6, a5, 43
                  subw         sp, a5, s4
                  csrrwi       a0, 0x340, 31
                  bgeu         a0, a1, 100f
                  sraw         s10, a1, a1
                  bltu         s1, s7, 96f
                  ori          s10, t4, 1735
                  c.addw       s1, a1
                  bltu         s6, a1, 101f
                  mul          t3, s2, tp
                  c.nop
                  mulhsu       t3, s1, t0
                  slti         zero, s7, 1322
                  c.subw       a3, s0
                  divuw        s0, t6, t6
                  c.addiw      s10, 19
96:               fence.i
                  c.addw       a0, a3
                  sub          t0, a1, t3
                  c.andi       a5, -1
100:              c.add        s0, s3
101:              andi         s8, t3, 650
                  div          s9, t1, t0
                  sub          a7, a4, ra
                  beq          t0, t3, 114f
                  bne          t5, s8, 114f
                  sltu         t0, s3, t4
                  srl          a3, s3, s11
                  sraw         a6, s7, t5
                  c.nop
                  slt          s0, zero, a6
                  xor          t1, s4, s8
                  sraw         s9, t2, t6
                  sraw         s0, s4, zero
114:              div          s8, s5, s7
                  c.li         a1, 27
                  add          s3, tp, s11
                  csrrsi       a5, 0x340, 26
                  nop
                  c.addi       s3, -1
                  mulhu        t0, s1, s8
                  csrrwi       s7, 0x340, 22
                  c.srli       s0, 11
                  xor          t1, s9, t1
                  addi         zero, s1, -509
                  sra          ra, s6, tp
                  mulh         ra, zero, s9
                  srliw        t5, t4, 2
                  subw         t3, a5, s2
                  remu         s0, s9, ra
                  andi         a0, sp, 978
                  csrrs        s2, 0x340, t3
                  csrrsi       s2, 0x340, 3
                  sra          t6, s7, zero
                  c.bnez       a3, 144f
                  c.addw       s0, a5
                  mulh         s3, a4, a3
                  .4byte 0x00100073 # ebreak
                  csrrc        a5, 0x340, t3
                  remw         t4, s0, a1
                  div          a0, a6, s9
                  c.ebreak;c.nop;
                  addw         t1, s7, t2
                  slti         ra, s0, 10
144:              mulhsu       s0, a6, a4
                  sll          s6, s2, a0
                  csrrci       a1, 0x340, 28
                  c.addw       a0, a2
                  c.ebreak;c.nop;
                  divw         a0, s4, a7
                  srl          s1, s1, a1
                  sra          s7, s6, t5
                  bgeu         a7, s2, 159f
                  c.sub        a3, a1
                  fence.i
                  c.slli       s8, 4
                  blt          t3, s7, 171f
                  remu         a5, t1, t3
                  c.mv         a5, t2
159:              c.lui        t6, 19
                  c.li         s7, -1
                  srl          a5, t4, t2
                  srlw         a0, s9, s10
                  fence.i
                  .4byte 0x00100073 # ebreak
                  addw         a0, a4, t1
                  .4byte 0x00100073 # ebreak
                  csrrc        s9, 0x340, s9
                  fence
                  c.beqz       a5, 181f
                  csrrci       t0, 0x340, 0
171:              xor          ra, t5, a7
                  sll          a0, ra, s11
                  c.sub        a0, s1
                  sltu         a0, a7, t6
                  c.srli       a1, 16
                  remuw        s7, s1, s7
                  bne          s10, s3, 180f
                  mulhsu       s6, s2, s5
                  and          sp, s1, s9
180:              c.beqz       a5, 191f
181:              .4byte 0x00100073 # ebreak
                  c.srai       s1, 21
                  beq          s1, s11, 200f
                  rem          t5, t5, sp
                  c.li         a4, 9
                  xor          a0, s1, s5
                  srliw        s6, a6, 7
                  subw         s8, s3, s8
                  sub          s4, s7, t6
                  c.ebreak;c.nop;
191:              c.bnez       a3, 195f
                  remu         a7, a5, s3
                  c.xor        a4, a2
                  slli         s0, t3, 57
195:              bltu         sp, a7, 196f
196:              c.addw       a1, a1
                  sraiw        s10, tp, 27
                  c.mv         t3, a0
                  xori         zero, a7, -260
200:              csrrci       s8, 0x340, 30
                  remuw        s6, a3, zero
                  c.lui        t3, 15
                  sub          gp, gp, t1
                  srli         t4, t2, 28
                  srliw        t0, t3, 5
                  c.li         t6, -1
                  remu         zero, zero, a3
                  andi         a0, a3, -893
                  sra          t4, a4, s6
                  c.slli       a1, 3
                  c.addi4spn   s1, sp, 816
                  sltu         s10, s0, a2
                  divu         gp, a7, s0
                  nop
                  c.ebreak;c.nop;
                  srliw        s6, a5, 22
                  c.addi       t0, 4
                  divu         a1, s1, a7
                  addw         a5, a7, s0
                  c.addi       a1, 23
                  srli         s11, s7, 32
                  blt          a4, s2, 231f
                  blt          a5, s6, 241f
                  sra          a6, sp, zero
                  srai         t0, tp, 54
                  c.srli       a1, 10
                  xori         a1, s10, -1066
                  sltiu        t1, s1, 1472
                  bne          t3, s0, 246f
                  c.add        t5, t0
231:              mulw         s0, t4, t5
                  c.addw       a4, a3
                  bge          s1, tp, 240f
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  c.srai       a5, 2
                  sraw         s10, s9, s7
                  subw         sp, a7, t6
                  la           a6, sub_3
                  mulh         a0, a1, s10
                  srl          s4, a1, t6
                  addi         a6, a6, -310
                  srai         a3, t1, 36
                  auipc        t6, 308863
                  auipc        a3, 385115
main_j1:          jalr         t0, a6, 310 #jump main -> sub_3
                  sra          a7, zero, s7
                  fence
                  divw         s2, s11, t3
                  mulh         s10, s4, s0
                  fence
240:              c.subw       s1, a2
241:              csrrc        s9, 0x340, tp
                  c.slli       a0, 21
                  andi         s2, gp, 585
                  bge          t5, a4, 262f
                  subw         s8, a5, s1
246:              sraiw        t1, s1, 26
                  sltiu        t0, a5, 1902
                  addw         t0, t6, a1
                  mulh         a0, a4, s7
                  c.srli       s1, 23
                  xori         zero, a1, 2029
                  sltu         t6, zero, a4
                  mulhu        a7, t6, s8
                  c.srli       s0, 15
                  csrrsi       s1, 0x340, 19
                  bltu         s2, zero, 270f
                  remuw        a3, s7, s5
                  mulhu        a4, t2, a7
                  addw         t1, gp, zero
                  csrrw        ra, 0x340, a2
                  c.mv         s2, s9
262:              bltu         zero, t3, 274f
                  c.or         a4, s0
                  slliw        s8, ra, 17
                  ori          t4, t6, -1697
                  bgeu         zero, s0, 269f
                  srai         a4, a0, 11
                  nop
269:              srlw         a4, zero, s5
270:              srli         s4, ra, 12
                  csrrci       s3, 0x340, 18
                  fence.i
                  c.andi       a1, 20
274:              c.andi       s1, 22
                  div          a7, t3, gp
                  remw         s7, s10, s7
                  slti         sp, a2, 667
                  bltu         s11, t3, 295f
                  divuw        ra, tp, zero
                  c.srli       a5, 31
                  divw         a0, ra, s8
                  bne          sp, t6, 299f
                  c.addi       s0, 24
                  xor          a7, a2, a1
                  xor          s11, s1, a2
                  xor          s3, s11, s10
                  c.beqz       s1, 294f
                  c.subw       a3, a3
                  sra          s0, t3, a7
                  fence
                  .4byte 0x00100073 # ebreak
                  addi         s8, s5, 1169
                  c.addi4spn   s0, sp, 320
294:              csrrc        s2, 0x340, s11
295:              slli         t3, a0, 25
                  c.bnez       s1, 314f
                  .4byte 0x00100073 # ebreak
                  c.beqz       s0, 299f
299:              c.nop
                  slliw        s0, t6, 15
                  c.andi       a3, 11
                  blt          gp, s1, 320f
                  c.addi4spn   a3, sp, 800
                  c.ebreak;c.nop;
                  srai         s2, ra, 1
                  c.addi       t3, -1
                  slt          a7, a2, t4
                  c.beqz       a0, 319f
                  c.slli       s4, 9
                  c.ebreak;c.nop;
                  mul          s2, a3, t5
                  blt          t5, t1, 326f
                  bltu         ra, s9, 332f
314:              c.bnez       a5, 324f
                  mulhsu       sp, s1, gp
                  remuw        s9, a3, s7
                  slli         s7, s0, 56
                  sltu         a4, a5, s5
319:              srliw        s2, s9, 11
320:              c.beqz       a5, 329f
                  c.slli       s8, 11
                  divw         ra, t4, a7
                  divw         t1, a0, s1
324:              sltu         a1, t2, s4
                  remw         s3, a0, a5
326:              c.add        s0, s8
                  c.subw       s1, s0
                  sltu         t0, s7, s10
329:              c.add        ra, s2
                  srli         s9, tp, 17
                  sub          s0, a3, sp
332:              c.addi16sp   sp, 48
                  c.li         t1, 23
                  c.srli       s1, 8
                  mulhsu       s4, gp, a1
                  c.nop
                  blt          a4, t3, 354f
                  c.xor        a1, a1
                  c.subw       s1, a2
                  c.li         gp, 16
                  andi         t0, t2, 118
                  subw         t4, a5, t3
                  bltu         t6, tp, 353f
                  blt          s8, a2, 356f
                  mul          a3, s11, a3
                  sltu         s1, t0, s10
                  srl          s10, t1, t4
                  c.mv         s1, s1
                  c.add        t5, s11
                  mulhu        s7, gp, s1
                  c.andi       a1, 28
                  mul          t3, t6, tp
353:              c.and        a1, a2
354:              ori          s0, s0, -353
                  div          a3, sp, t5
356:              remuw        a4, a3, s6
                  c.addi16sp   sp, -16
                  srl          t5, s10, a0
                  c.bnez       a0, 372f
                  c.beqz       a5, 367f
                  subw         zero, a2, a3
                  c.li         a1, 22
                  auipc        s0, 98676
                  sub          s2, t2, s9
                  csrrci       t1, 0x340, 0
                  divu         s5, s1, a2
367:              c.and        a5, a5
                  c.addi16sp   sp, -16
                  c.nop
                  divu         s1, s9, t2
                  c.srai       s1, 1
372:              remw         t4, s4, a6
                  add          a6, a3, t2
                  nop
                  subw         s0, t6, t4
                  remu         a6, t1, s9
                  c.slli       s7, 20
                  addi         s0, a3, -1137
                  c.ebreak;c.nop;
                  c.srai       a4, 17
                  mul          a3, s8, t6
                  addi         s1, tp, -1763
                  subw         s2, t3, a7
                  c.lui        s4, 16
                  bltu         s9, a2, 403f
                  remu         a6, t5, s11
                  blt          t0, a6, 399f
                  mulw         a6, s4, a4
                  c.addi4spn   s0, sp, 240
                  sraw         ra, t5, a0
                  c.addiw      t6, 1
                  sllw         s8, ra, tp
                  sllw         s4, t3, t6
                  c.and        s1, s0
                  srai         a3, a7, 24
                  c.bnez       s1, 410f
                  c.addw       a5, a2
                  addi         s3, a3, -1161
399:              sllw         a7, s10, s11
                  bge          a4, s2, 405f
                  .4byte 0x00100073 # ebreak
                  csrrw        s10, 0x340, s8
403:              srliw        s6, s7, 7
                  bne          s11, t3, 415f
405:              mulhu        zero, a2, s3
                  and          s2, s4, s6
                  addi         a3, t5, -159
                  and          a4, gp, s4
                  div          a7, t2, s2
410:              div          s6, t3, a7
                  c.nop
                  sllw         a7, s7, s10
                  rem          s10, a1, a5
                  sra          s10, s1, s11
415:              sltiu        s7, s1, 994
                  sra          zero, s8, gp
                  mulw         s9, a3, s0
                  c.srli       a4, 30
                  mul          s4, s3, s9
                  csrrsi       s4, 0x340, 0
                  slliw        a6, a2, 10
                  srliw        a4, t6, 12
                  addiw        a5, t1, -1334
                  c.xor        s1, a4
                  c.addi16sp   sp, -16
                  mulhu        s10, gp, tp
                  sra          a6, sp, tp
                  csrrsi       s1, 0x340, 5
                  la           sp, region_1+589 #start riscv_hazard_instr_stream_4
                  srliw        a3, a3, 2
                  lh           s0, -291(sp)
                  lbu          a0, 748(sp)
                  lh           a4, 681(sp)
                  lb           gp, 222(sp)
                  csrrs        gp, 0x340, gp
                  csrrs        a3, 0x340, t5
                  sb           a3, -245(sp)
                  lw           a3, -217(sp)
                  sb           s0, -18(sp)
                  sb           gp, 637(sp)
                  c.addw       a3, a4
                  div          gp, a3, s0
                  lbu          t5, -400(sp)
                  lb           a3, 1122(sp)
                  sw           s0, -553(sp)
                  c.and        a4, a3
                  and          s0, t5, gp
                  lbu          t5, 1386(sp)
                  lbu          t5, 1312(sp)
                  div          t5, a3, s0
                  remw         a3, a0, t5
                  lb           a3, 1364(sp)
                  mul          a0, a0, gp
                  sub          a4, t5, a0
                  sh           a3, 493(sp)
                  or           gp, s0, a4
                  sh           a0, 1221(sp)
                  auipc        gp, 402707
                  lb           a4, 25(sp)
                  srlw         a4, gp, gp
                  divw         t5, s0, a0
                  lb           t5, -123(sp)
                  lb           s0, 441(sp)
                  lbu          s0, 88(sp)
                  lbu          a4, 706(sp)
                  sb           gp, 130(sp)
                  c.lui        s0, 10
                  sw           gp, 575(sp)
                  lbu          s0, -526(sp)
                  addw         gp, gp, gp
                  sb           a0, -409(sp) #end riscv_hazard_instr_stream_4
                  c.sub        a1, a2
                  c.nop
                  or           s10, a6, t1
                  fence
                  bgeu         t2, gp, 438f
                  sltu         s1, t4, a0
                  nop
                  sllw         ra, a6, a2
                  auipc        t1, 422887
438:              divw         s10, s0, s0
                  c.or         s1, a4
                  c.nop
                  c.subw       a4, s0
                  lui          s10, 1023563
                  sltu         t5, t4, a2
                  beq          a2, t3, 461f
                  bge          a4, a3, 449f
                  rem          s8, a6, s10
                  add          gp, s1, a4
                  div          t5, s2, s2
449:              addi         s5, ra, 89
                  remw         s0, t3, a3
                  csrrwi       s0, 0x340, 28
                  c.and        s1, a5
                  c.subw       a5, a4
                  remw         t3, s2, s0
                  .4byte 0x00100073 # ebreak
                  fence.i
                  beq          s7, a6, 474f
                  subw         s10, s1, a4
                  srli         t0, s0, 21
                  csrrw        s1, 0x340, a0
461:              mulhu        a6, s7, t4
                  csrrsi       s8, 0x340, 0
                  divu         gp, s4, a6
                  c.addi       s1, -1
                  addiw        a0, gp, 1269
                  sraw         s0, t0, s10
                  remu         s8, t6, s9
                  sllw         t0, gp, tp
                  xor          s0, t4, a6
                  addiw        s1, t6, 1032
                  beq          t4, s1, 488f
                  csrrw        t4, 0x340, tp
                  bge          t5, s5, 476f
474:              mulw         t0, a7, a6
                  or           s11, t4, s4
476:              lui          s6, 790204
                  ori          s3, s1, 1881
                  remu         t4, s0, t4
                  c.srai       a0, 14
                  c.xor        a4, a3
                  c.add        s7, t3
                  c.addw       s1, a1
                  .4byte 0x00100073 # ebreak
                  c.bnez       s1, 493f
                  c.addi4spn   a3, sp, 80
                  bne          s6, a7, 495f
                  c.xor        a1, a0
488:              subw         s8, s9, s1
                  bltu         s8, s10, 504f
                  c.addw       s1, a0
                  c.add        t0, s9
                  divw         gp, sp, t1
493:              sltiu        a7, tp, 339
                  fence.i
495:              sra          s3, a5, s2
                  divuw        s3, t0, t4
                  mulhu        t1, s3, gp
                  mulh         a1, s5, gp
                  or           s3, s0, a0
                  ori          a6, sp, 503
                  csrrwi       a5, 0x340, 9
                  beq          a1, tp, 505f
                  addw         t4, gp, s2
504:              srlw         s9, s2, sp
505:              bge          ra, s5, 522f
                  c.srli       a1, 8
                  c.nop
                  slt          a7, tp, tp
                  srli         t5, a5, 6
                  addw         s5, a4, s3
                  c.lui        s3, 28
                  addi         ra, s5, -1746
                  remuw        ra, a6, t1
                  .4byte 0x00100073 # ebreak
                  c.addiw      a6, -1
                  c.sub        s0, s1
                  c.sub        a4, s1
                  remw         a0, s5, t0
                  csrrsi       a3, 0x340, 20
                  c.addi16sp   sp, 224
                  remu         s4, t2, a5
522:              csrrsi       s10, 0x340, 0
                  c.addi4spn   a1, sp, 816
                  c.subw       s1, a4
                  csrrw        s10, 0x340, t0
                  divu         ra, s2, a2
                  xori         gp, s3, -1651
                  sltu         t6, s6, s5
                  csrrc        a6, 0x340, t5
                  csrrsi       a4, 0x340, 5
                  c.nop
                  mulhsu       t5, s5, s10
                  c.sub        a0, a4
                  bltu         s1, t5, 535f
535:              xor          zero, a2, t4
                  c.addi4spn   a3, sp, 160
                  csrrs        s3, 0x340, t3
                  lui          t3, 425708
                  csrrw        t3, 0x340, a3
                  rem          s8, tp, t1
                  remu         a4, tp, s6
                  divuw        a6, a7, s9
                  slliw        a5, t2, 5
                  divu         s6, s10, t4
                  auipc        a5, 650385
                  c.andi       a4, 9
                  add          s4, a5, a7
                  beq          s7, a4, 558f
                  remw         s4, t3, s11
                  bgeu         t6, s8, 557f
                  and          s1, zero, s3
                  c.subw       s0, s1
                  sra          s9, sp, s0
                  mul          s6, t3, s7
                  mulh         s3, t3, s9
                  c.bnez       a0, 568f
557:              rem          a0, s1, s4
558:              c.addi4spn   a1, sp, 672
                  add          t5, gp, a0
                  div          t0, a1, a2
                  or           t5, s10, s9
                  c.addw       a1, s1
                  bge          s9, t0, 577f
                  csrrs        t5, 0x340, s9
                  mulhu        ra, s4, s4
                  sltu         a4, sp, a6
                  mulw         s10, t1, tp
568:              xor          t0, a7, a4
                  addiw        t1, s3, -1333
                  nop
                  addi         s5, t4, 1214
                  c.srai       a1, 15
                  c.addiw      s5, 5
                  mulw         t6, s7, s0
                  sub          t5, s8, a1
                  remuw        a6, s1, a6
577:              c.slli       a6, 6
                  nop
                  srliw        s4, t6, 20
                  or           s3, t5, t6
                  divu         s1, s4, gp
                  bgeu         s8, t4, 596f
                  c.xor        a1, a5
                  srliw        t5, a2, 25
                  slt          a5, t2, zero
                  csrrw        a6, 0x340, a6
                  bne          s9, s2, 604f
                  rem          s3, a6, t5
                  c.add        a5, a2
                  c.beqz       a4, 594f
                  remuw        a3, s8, a2
                  c.li         ra, 30
                  mul          s5, t0, ra
594:              xor          a3, a5, a7
                  c.subw       a1, s1
596:              addi         a7, a1, -1546
                  slti         t5, a3, 395
                  slliw        s10, a1, 23
                  srlw         s2, t1, t1
                  csrrs        zero, 0x340, s6
                  sllw         t3, s2, tp
                  srl          a6, s4, s7
                  csrrwi       a6, 0x340, 21
604:              srliw        s8, sp, 7
                  or           sp, s10, s4
                  srai         a1, a1, 41
                  csrrsi       s4, 0x340, 0
                  sltiu        s11, t6, -627
                  c.addi16sp   sp, 480
                  csrrwi       t0, 0x340, 24
                  subw         t4, a3, s11
                  sltu         a3, t3, t4
                  divuw        s11, t6, t4
                  and          s7, t6, t6
                  bne          a1, s4, 625f
                  slli         a4, s7, 42
                  c.addi16sp   sp, 496
                  c.nop
                  xor          s11, t1, a3
                  lui          a6, 2910
                  div          s2, s9, s10
                  nop
                  c.bnez       a4, 628f
                  bgeu         zero, sp, 627f
625:              csrrwi       s6, 0x340, 8
                  divu         s11, s8, s1
627:              sll          s0, sp, t3
628:              srli         t0, t1, 15
                  mulh         s5, s10, s1
                  auipc        a5, 664207
                  csrrs        s11, 0x340, t3
                  sll          s2, zero, s2
                  c.ebreak;c.nop;
                  c.addw       a5, a2
                  la           s8, sub_4
                  addi         s8, s8, -636
                  c.add        s1, gp
                  fence.i
                  bgeu         s1, a5, main_j3 #branch to jump instr
                  c.add        s2, gp
                  .4byte 0x00100073 # ebreak
                  c.mv         ra, s5
main_j3:          jalr         t0, s8, 636 #jump main -> sub_4
                  c.li         a5, -1
                  sltu         a7, s4, t5
                  and          gp, s0, s9
                  mulw         s2, t2, t3
                  beq          tp, s11, 657f
                  bgeu         tp, a3, 657f
                  and          s7, gp, sp
                  divuw        ra, a2, a6
                  xor          s8, s0, a5
                  sltiu        s5, s0, 967
                  divw         s10, a5, a6
                  remw         t1, s8, a1
                  andi         t3, s4, 1168
                  remu         s5, s8, a7
                  srai         a6, s2, 7
                  add          s10, s7, a4
                  add          s4, s10, s6
                  c.addw       s1, s1
                  nop
                  c.bnez       a0, 669f
                  sllw         s10, t6, s11
                  c.addw       a4, a4
657:              csrrwi       ra, 0x340, 13
                  c.addi16sp   sp, 64
                  c.beqz       a1, 671f
                  csrrsi       t0, 0x340, 0
                  mul          t1, a7, sp
                  mulw         a5, a3, a2
                  sraw         gp, gp, t5
                  rem          t4, a4, a0
                  c.li         s11, -1
                  addi         t4, a7, -2022
                  divu         a6, a6, s8
                  c.mv         s3, a5
669:              csrrc        s4, 0x340, a2
                  c.subw       a0, a5
671:              remuw        t6, s9, s3
                  csrrs        a4, 0x340, a3
                  fence
                  c.mv         a3, tp
                  c.srli       a5, 9
                  c.or         a1, a3
                  c.nop
                  csrrwi       s0, 0x340, 16
                  c.andi       s0, 28
                  csrrwi       a1, 0x340, 0
                  bgeu         a0, s8, 699f
                  sllw         s5, tp, s4
                  bge          s1, s2, 688f
                  c.slli       t3, 27
                  bltu         s6, a3, 698f
                  divw         a3, sp, s7
                  c.srli       a5, 10
688:              csrrsi       s1, 0x340, 0
                  remuw        t5, t0, t1
                  mulhsu       s0, s5, a0
                  fence.i
                  rem          zero, t6, s4
                  lui          a4, 766290
                  mulh         a4, a1, s9
                  divu         a3, a7, a6
                  c.andi       s0, -1
                  c.addi       s2, 3
698:              c.srli       a4, 13
699:              sraiw        s4, s1, 12
                  c.mv         t4, a0
                  add          a5, a0, a7
                  beq          s5, zero, 713f
                  c.xor        s0, a3
                  auipc        t4, 954314
                  c.beqz       a0, 722f
                  bne          t5, a5, 709f
                  rem          a0, s2, s3
                  subw         gp, tp, s5
709:              subw         ra, a2, tp
                  divu         t5, a1, s0
                  csrrw        s9, 0x340, s11
                  srliw        zero, s11, 20
713:              remuw        s8, s2, s5
                  nop
                  c.ebreak;c.nop;
                  c.addw       a4, a5
                  divuw        s1, s10, tp
                  div          a6, zero, s3
                  mulw         a5, a5, s7
                  c.ebreak;c.nop;
                  slt          s4, tp, s8
722:              auipc        s8, 34085
                  andi         s1, s6, -385
                  mul          gp, a0, s9
                  c.and        a1, a4
                  fence
                  c.nop
                  srliw        t6, a4, 7
                  or           s6, s10, a4
                  csrrwi       t0, 0x340, 5
                  c.bnez       s0, 748f
                  c.add        t4, t5
                  csrrw        s9, 0x340, s4
                  mul          a0, a6, s7
                  divw         s4, t1, s9
                  .4byte 0x00100073 # ebreak
                  subw         t0, s9, sp
                  bgeu         t4, t2, 755f
                  auipc        a1, 114215
                  remuw        gp, tp, a3
                  mulh         gp, ra, a2
                  csrrsi       s11, 0x340, 0
                  bge          s2, s5, 752f
                  bgeu         s3, s7, 753f
                  srli         t4, s2, 9
                  srlw         t1, s8, t6
                  c.mv         a4, t0
748:              mulw         sp, t3, s0
                  fence.i
                  csrrci       s3, 0x340, 0
                  div          t3, sp, t0
752:              subw         s8, t1, t4
753:              subw         a7, s5, t6
                  addiw        s9, t6, 215
755:              c.srli       a0, 23
                  sraw         t3, s7, s11
                  c.sub        s0, a3
                  .4byte 0x00100073 # ebreak
                  srlw         t3, s11, a5
                  srli         t1, s5, 11
                  c.or         a4, a4
                  mulw         s6, a5, s2
                  csrrci       a7, 0x340, 0
                  mulhu        t6, s8, s9
                  c.srli       a5, 7
                  remu         s4, tp, t1
                  csrrci       ra, 0x340, 0
                  mul          a3, a2, s0
                  c.mv         s9, sp
                  subw         t1, a1, s11
                  c.bnez       a4, 778f
                  nop
                  c.srai       s1, 1
                  beq          s11, t2, 792f
                  c.addw       a5, s1
                  rem          a1, gp, s5
                  csrrwi       a1, 0x340, 21
778:              c.nop
                  bltu         a1, ra, 798f
                  blt          a1, gp, 791f
                  divu         s6, s9, s9
                  or           s3, t0, s0
                  addw         t3, s9, ra
                  sll          sp, sp, s1
                  c.addiw      gp, -1
                  remuw        s6, t6, t3
                  bltu         s2, t5, 796f
                  srlw         t3, a4, s10
                  sllw         a3, a7, t6
                  xor          s4, a3, a1
791:              divuw        t6, s6, t6
792:              add          s2, zero, tp
                  c.xor        a0, a5
                  sraw         t1, s6, s0
                  c.addw       a5, a4
796:              slti         t4, a6, 1988
                  c.bnez       a1, 802f
798:              addw         s0, t5, t1
                  c.andi       a4, -1
                  csrrci       a6, 0x340, 14
                  add          s7, a7, a7
802:              bltu         s11, gp, 814f
                  c.slli       t1, 4
                  mulhu        s11, s8, sp
                  bltu         t0, t2, 814f
                  bne          s10, a5, 824f
                  sra          s9, a5, a3
                  and          ra, s10, a1
                  c.addi16sp   sp, 272
                  c.addi4spn   a5, sp, 928
                  bne          a2, t2, 822f
                  sltu         a6, s5, s3
                  c.ebreak;c.nop;
814:              c.andi       s1, -1
                  rem          t1, a1, s9
                  srliw        a4, s7, 3
                  srai         s5, a0, 37
                  div          s0, s10, t1
                  c.beqz       a4, 837f
                  mul          s1, a7, s6
                  sra          zero, t6, a6
822:              sraw         a0, s11, s4
                  c.subw       a5, a3
824:              c.li         t3, -1
                  srai         a7, s2, 38
                  div          s4, t4, gp
                  c.lui        a1, 6
                  c.bnez       a1, 845f
                  lui          sp, 1047124
                  sltu         a6, s10, a6
                  c.beqz       s0, 832f
832:              csrrs        s8, 0x340, s4
                  c.bnez       a0, 843f
                  sraiw        s2, a1, 27
                  c.srai       a0, 22
                  or           zero, t4, s5
837:              remu         s11, s11, a0
                  div          s3, a6, ra
                  mulhsu       a4, gp, s3
                  slli         gp, t2, 8
                  c.srai       s0, 3
                  c.addi16sp   sp, 496
843:              slli         t6, s2, 27
                  fence
845:              beq          a7, t2, 862f
                  auipc        a6, 585883
                  slliw        s3, s11, 12
                  bge          zero, a5, 855f
                  c.srai       s1, 25
                  slt          s2, a0, a3
                  srliw        t0, t5, 1
                  c.slli       s11, 22
                  c.bnez       a3, 865f
                  c.srai       a0, 18
855:              remuw        sp, t4, s7
                  mulw         gp, s7, t2
                  addi         s7, s1, -1195
                  addiw        a5, a7, -570
                  c.lui        t5, 9
                  blt          s1, s2, 869f
                  xor          t6, t1, a4
862:              c.slli       s2, 4
                  bltu         sp, a6, 878f
                  c.bnez       a0, 881f
865:              or           s3, a7, sp
                  lui          a5, 285170
                  srai         t5, t3, 13
                  mulhsu       s10, tp, s1
869:              and          t1, t0, s6
                  divuw        s1, t6, a2
                  c.bnez       a5, 874f
                  c.andi       a5, -1
                  mulw         s5, s3, s7
874:              srl          ra, t3, t2
                  remw         s5, s6, a0
                  andi         zero, t5, -132
                  bne          a6, t2, 881f
878:              c.srai       a5, 21
                  sraiw        a6, t0, 17
                  remw         a5, a2, a0
881:              c.addiw      a1, 20
                  srli         a7, a0, 49
                  c.beqz       a1, 890f
                  slt          t3, a3, tp
                  bge          t2, a5, 898f
                  c.nop
                  bltu         t2, s4, 898f
                  csrrw        t6, 0x340, s7
                  c.subw       s1, s0
890:              bgeu         t6, a1, 904f
                  sraw         a4, a7, sp
                  c.subw       a1, a5
                  blt          s10, a3, 910f
                  remw         t4, ra, a1
                  or           s5, t3, s6
                  sltu         a1, tp, a5
                  c.lui        s1, 29
898:              csrrc        s10, 0x340, a4
                  and          t0, sp, sp
                  divw         a4, ra, a4
                  sraiw        zero, a2, 21
                  srlw         s2, s1, a1
                  auipc        a3, 612381
904:              beq          ra, s1, 907f
                  beq          a0, s11, 924f
                  bltu         t0, ra, 923f
907:              c.addw       a3, a4
                  addw         gp, s10, s5
                  mul          a1, s5, s11
910:              addi         t1, s1, -857
                  remw         zero, s1, t0
                  sltiu        gp, s5, 1144
                  sll          s11, s3, t2
                  c.xor        s0, a1
                  divw         t0, t1, t2
                  csrrsi       s10, 0x340, 0
                  mulw         a3, zero, s0
                  sltu         zero, t5, t2
                  sltiu        a1, gp, -1655
                  c.addw       a4, a2
                  c.and        s1, a3
                  bge          s3, s11, 927f
923:              ori          t4, t2, -556
924:              andi         s2, t2, -1767
                  blt          a1, t0, 943f
                  c.addi4spn   a5, sp, 416
927:              c.addi16sp   sp, 112
                  sra          a1, s4, zero
                  c.beqz       s0, 938f
                  sraiw        s1, t4, 5
                  divw         s11, s9, t6
                  bne          t3, a5, 942f
                  divu         ra, s10, a7
                  rem          s8, s11, a4
                  csrrsi       s7, 0x340, 14
                  sll          a0, t2, t5
                  slt          s9, s4, s8
938:              div          t0, a5, a4
                  c.bnez       a1, 953f
                  c.xor        s0, a1
                  divw         gp, s3, a1
942:              rem          s7, sp, a6
943:              remuw        a6, t5, gp
                  c.subw       s1, a4
                  srlw         a3, t2, a3
                  bgeu         zero, t5, 963f
                  srli         t4, s4, 47
                  addiw        t4, a5, 1313
                  div          s10, t3, ra
                  remw         s7, s10, a5
                  srlw         sp, s0, a0
                  blt          t5, s5, 963f
953:              add          gp, s7, t6
                  c.lui        ra, 3
                  andi         s10, s5, -1886
                  sllw         a0, t3, s0
                  add          t3, a3, t3
                  fence
                  lui          s10, 543690
                  or           s10, s1, a1
                  c.and        a4, a0
                  c.mv         t1, gp
963:              xori         sp, t2, -1414
                  mulh         s4, t6, s11
                  csrrc        gp, 0x340, t0
                  c.xor        a0, a4
                  c.subw       a5, s1
                  c.slli       a1, 10
                  slti         s11, t0, 879
                  c.sub        s1, a4
                  csrrc        t3, 0x340, t4
                  fence
                  divu         t1, s3, t1
                  sltu         ra, t6, s9
                  c.beqz       a1, 993f
                  mul          s3, a1, s6
                  sub          s3, s3, s4
                  mul          a0, s8, a4
                  addiw        t1, s8, -1224
                  sltu         a5, t1, t1
                  fence.i
                  addi         t0, a5, 1813
                  xor          t0, a2, s2
                  xori         s10, s1, -997
                  auipc        s8, 201007
                  and          s11, a0, s1
                  c.addw       s1, a3
                  csrrs        a0, 0x340, a0
                  remu         s7, t4, a7
                  rem          a4, a0, t1
                  remw         s3, t2, s10
                  c.addi16sp   sp, -16
993:              c.slli       s2, 11
                  csrrci       s6, 0x340, 12
                  csrrsi       a1, 0x340, 0
                  srai         t1, t4, 38
                  addi         a6, a3, -36
                  rem          a3, t1, sp
                  sltu         t0, s2, s1
                  xori         a4, a1, 1333
                  slliw        zero, s7, 22
                  bgeu         s11, s9, 1006f
                  c.sub        a5, s0
                  remuw        a6, a0, t5
                  csrrsi       t6, 0x340, 0
1006:             sraiw        t1, a1, 23
                  remuw        a4, t6, a5
                  fence.i
                  mulhu        a6, t1, t0
                  csrrci       a6, 0x340, 29
                  c.nop
                  sltiu        sp, s10, -544
                  c.nop
                  fence.i
                  addi         a6, s4, -1626
                  csrrwi       s6, 0x340, 29
                  csrrw        gp, 0x340, s10
                  c.add        s11, a6
                  c.addi       s3, 19
                  blt          s4, a6, 1035f
                  add          t1, t6, t4
                  c.ebreak;c.nop;
                  c.lui        a0, 2
                  divu         a1, a1, t0
                  remw         t3, a4, s5
                  add          a7, t5, s10
                  csrrwi       s6, 0x340, 2
                  blt          t2, tp, 1033f
                  mulh         a1, t4, s11
                  c.addiw      ra, 26
                  csrrc        s11, 0x340, s1
                  beq          ra, s8, 1035f
1033:             csrrw        a4, 0x340, s9
                  sra          t3, gp, t4
1035:             bne          t0, s1, 1054f
                  sub          a4, t0, s7
                  c.addi4spn   a1, sp, 688
                  mulhu        t1, s10, s11
                  c.sub        s1, a4
                  c.li         s11, -1
                  srli         s1, s6, 28
                  slti         s8, s8, 409
                  c.xor        s0, a2
                  c.addi4spn   s0, sp, 576
                  csrrsi       t0, 0x340, 0
                  slli         s8, s7, 55
                  remw         s10, s4, s3
                  and          s10, a0, s0
                  sraw         a5, s3, s1
                  auipc        s4, 885642
                  c.li         s8, -1
                  addw         a6, a5, a5
                  bge          t3, ra, 1070f
1054:             c.slli       s3, 19
                  slliw        t5, gp, 3
                  nop
                  csrrci       a5, 0x340, 4
                  slliw        s6, s4, 25
                  .4byte 0x00100073 # ebreak
                  and          t0, zero, a5
                  lui          s8, 481882
                  c.addi16sp   sp, -16
                  slliw        s6, tp, 13
                  srli         s0, a0, 43
                  c.addw       s0, a0
                  c.li         t4, 16
                  c.srai       s1, 31
                  c.mv         a1, t0
                  srlw         a5, s9, s11
1070:             mulhu        a4, s3, s8
                  csrrs        a5, 0x340, t5
                  bltu         s8, t5, 1081f
                  sltu         s7, t4, a3
                  c.or         a1, a4
                  c.addi       s9, 10
                  divu         s8, t4, t3
                  c.srli       a4, 7
                  c.addw       a4, s1
                  subw         s3, s5, tp
                  and          s2, t3, t2
1081:             lui          s5, 660427
                  c.sub        a5, a2
                  .4byte 0x00100073 # ebreak
                  subw         s7, t6, a0
                  c.andi       a0, -1
                  remuw        s10, s0, t5
                  divuw        t4, gp, a3
                  mul          zero, s1, s11
                  lui          s5, 843790
                  c.addiw      a5, 19
                  c.xor        a1, a5
                  rem          t0, a1, t0
                  mulhu        s11, a2, ra
                  bge          a7, s8, 1111f
                  srli         s7, s2, 9
                  mulhsu       gp, a0, t1
                  addw         t3, a7, t3
                  c.addi       s0, -1
                  c.li         a0, -1
                  addiw        zero, s8, -960
                  c.ebreak;c.nop;
                  c.addi4spn   s0, sp, 352
                  bgeu         s4, t3, 1116f
                  c.or         a5, a2
                  beq          a3, s4, 1115f
                  c.and        a5, a4
                  csrrwi       t1, 0x340, 14
                  remw         t6, s10, a5
                  or           s11, s5, t1
                  bltu         s10, t3, 1124f
1111:             csrrw        a1, 0x340, t4
                  nop
                  c.add        a5, s1
                  c.ebreak;c.nop;
1115:             c.bnez       a1, 1133f
1116:             c.addi       s11, 3
                  sraw         sp, t2, s0
                  addi         ra, s10, 1613
                  c.addi       gp, 8
                  c.ebreak;c.nop;
                  csrrs        s3, 0x340, tp
                  srli         t0, a2, 53
                  bge          a6, t5, 1132f
1124:             srl          s9, s4, t0
                  c.subw       a3, a2
                  mul          s4, s10, s9
                  c.sub        a4, a4
                  remu         t6, t3, s5
                  sraiw        t4, zero, 9
                  fence.i
                  fence.i
1132:             blt          s2, t5, 1149f
1133:             mul          s8, a3, s7
                  slt          s4, s2, zero
                  rem          s11, t5, a5
                  csrrw        a7, 0x340, s2
                  mulhu        s10, s7, sp
                  c.li         s2, -1
                  c.nop
                  .4byte 0x00100073 # ebreak
                  csrrw        t3, 0x340, s5
                  sraiw        s5, gp, 29
                  fence
                  c.slli       a5, 28
                  bltu         s5, a1, 1163f
                  remw         s7, ra, a3
                  add          a7, a7, ra
                  addw         t3, gp, t2
1149:             and          s5, s9, a4
                  slt          t1, s1, t5
                  srl          a5, t5, t3
                  auipc        s5, 793497
                  fence.i
                  mulh         t0, s11, s9
                  lui          a5, 938983
                  beq          a0, sp, 1165f
                  bne          a1, tp, 1169f
                  nop
                  remu         ra, a1, a4
                  div          s0, a6, a5
                  remu         s5, a3, t5
                  c.or         a4, a5
1163:             sraw         t4, t3, s7
                  div          t0, a0, sp
1165:             remuw        a0, s9, s0
                  c.addi       a5, 11
                  c.mv         a0, s2
                  divw         a0, s6, s1
1169:             slli         s8, s5, 54
                  fence.i
                  .4byte 0x00100073 # ebreak
                  addiw        s5, s8, 808
                  beq          tp, a1, 1185f
                  c.addi4spn   a3, sp, 416
                  la           a1, region_1+1084 #start load_store_instr_stream_1
                  la           s2, region_0+388 #start load_store_instr_stream_0
                  lb           s4, 9(s2)
                  lb           a3, -65(a1)
                  lbu          a4, 226(a1)
                  sb           a5, -6(s2)
                  lhu          t3, -804(a1)
                  lhu          zero, -110(a1)
                  sb           s4, -1051(a1)
                  lb           a7, -15(s2)
                  lbu          a0, -339(a1)
                  lh           s0, -360(a1)
                  sb           s0, -247(a1)
                  lh           s1, -6(s2)
                  lb           s3, 887(a1)
                  lh           s8, -328(a1) #end load_store_instr_stream_1
                  lb           t0, 16(s2)
                  lb           t4, -5(s2) #end load_store_instr_stream_0
                  csrrwi       t3, 0x340, 1
                  bltu         a2, t2, 1179f
                  sll          a5, s9, t1
                  addi         a5, gp, -81
1179:             c.addw       a3, s1
                  nop
                  c.addw       s1, a1
                  csrrsi       a6, 0x340, 0
                  srliw        s3, a6, 16
                  c.addi       t5, -1
1185:             andi         a7, t6, -613
                  c.ebreak;c.nop;
                  slti         a5, s9, 1619
                  mulw         s5, a7, s2
                  sub          s0, t6, gp
                  c.xor        a5, s0
                  remw         s4, t2, t4
                  c.slli       sp, 6
                  c.subw       a4, a4
                  add          s4, s4, a1
                  divw         sp, s10, t1
                  div          t4, s5, ra
                  and          s5, s11, s0
                  blt          s7, gp, 1205f
                  mul          sp, a0, a7
                  and          t3, tp, gp
                  and          t6, t2, s7
                  c.xor        a4, a2
                  csrrwi       a6, 0x340, 20
                  csrrsi       a7, 0x340, 0
1205:             c.addiw      a5, 1
                  bge          ra, s0, 1217f
                  nop
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   s0, sp, 144
                  srli         t6, s1, 47
                  slti         t6, a3, -304
                  xori         a6, a5, 1706
                  c.mv         a4, t1
                  c.subw       s0, s1
                  sll          s10, t2, t5
                  c.and        s1, a0
1217:             addi         t0, ra, -1749
                  fence.i
                  c.addi4spn   a5, sp, 912
                  c.addiw      s4, 22
                  or           a4, s8, a2
                  csrrs        a1, 0x340, a1
                  fence.i
                  xori         t5, sp, 1765
                  csrrwi       s11, 0x340, 1
                  c.andi       a4, 28
                  slti         s1, a6, 1978
                  c.addi16sp   sp, -16
                  addw         s6, a1, a3
                  bne          s6, t1, 1240f
                  mul          s4, s1, a1
                  andi         s5, s2, -975
                  c.addi       s6, 3
                  divw         s7, ra, s8
                  srliw        ra, s10, 7
                  and          gp, s6, t2
                  c.bnez       a3, 1244f
                  div          s0, t1, s9
                  addw         a6, a5, gp
1240:             c.and        a4, a3
                  mulh         s0, a5, t1
                  c.addi4spn   a4, sp, 416
                  c.subw       s0, a4
1244:             remu         s2, s6, s1
                  mulw         a5, t3, a7
                  c.andi       s0, -1
                  srli         a1, t3, 7
                  slliw        t1, s0, 10
                  srli         s11, s0, 40
                  mul          gp, t5, s0
                  slliw        a5, s0, 29
                  .4byte 0x00100073 # ebreak
                  add          a3, gp, t6
                  divw         t0, ra, s10
                  add          t5, a5, t3
                  slli         s0, a2, 32
                  mulh         s6, s0, gp
                  csrrs        s7, 0x340, s11
                  c.or         a3, s0
                  c.nop
                  remw         sp, s11, t1
                  rem          sp, a7, ra
                  divw         s0, s9, s10
                  mulhsu       a6, gp, s8
                  c.slli       s6, 18
                  sltu         s5, t5, a5
                  sra          t1, s7, zero
                  lui          t6, 355135
                  c.li         s3, -1
                  sltu         a0, a4, s3
                  sll          s5, s8, s6
                  and          a4, a0, a3
                  fence.i
                  sraiw        a1, ra, 13
                  c.ebreak;c.nop;
                  sraw         s6, a2, s9
                  c.li         gp, 10
                  add          t6, s0, a6
                  srai         a0, s6, 21
                  c.ebreak;c.nop;
                  addiw        sp, ra, -927
                  c.srli       a1, 1
                  c.addw       a3, s1
                  c.addw       s0, a4
                  subw         s4, s8, sp
                  c.srai       s1, 15
                  rem          gp, s2, t0
                  subw         t0, s10, zero
                  div          s3, a1, a6
                  subw         s0, a1, ra
                  sraw         s9, a2, gp
                  subw         gp, ra, a0
                  c.add        t0, a6
                  sltiu        ra, s6, -419
                  srl          t0, t0, a6
                  srl          s11, a7, ra
                  csrrs        a0, 0x340, s4
                  beq          sp, s2, 1303f
                  sub          sp, a3, s2
                  srl          s4, t5, tp
                  c.lui        a5, 19
                  c.srli       s0, 6
1303:             c.mv         a0, a2
                  divw         s0, s9, a1
                  fence
                  csrrw        s7, 0x340, s6
                  slliw        a5, a4, 27
                  c.nop
                  remu         ra, s1, s9
                  slt          s7, s6, s0
                  divw         a1, t4, a2
                  mul          a4, ra, t1
                  remw         ra, a6, tp
                  c.addi16sp   sp, -16
                  mulhu        sp, t3, s4
                  csrrw        t3, 0x340, ra
                  slliw        s0, s7, 31
                  remu         a5, gp, gp
                  c.sub        a1, a3
                  srl          t1, s0, a1
                  mul          a4, s2, s10
                  c.addiw      t0, 25
                  c.nop
                  slti         a0, a7, -1900
                  csrrsi       sp, 0x340, 0
                  fence.i
                  xori         s3, tp, -1999
                  slt          s11, s1, s8
                  remu         t5, t2, ra
                  c.li         a3, -1
                  c.addi4spn   s0, sp, 432
                  srliw        gp, s4, 26
                  nop
                  c.slli       t3, 2
                  blt          t2, s6, 1352f
                  subw         a0, t0, a5
                  c.and        s1, s1
                  srli         t6, s11, 47
                  lui          s7, 617154
                  csrrs        s9, 0x340, ra
                  remu         s2, a7, ra
                  c.beqz       a3, 1356f
                  sll          s8, a7, s1
                  c.srli       a1, 29
                  c.or         a5, a2
                  csrrci       t6, 0x340, 0
                  slt          zero, a0, t4
                  addiw        t1, a3, -1486
                  slt          s5, t2, t4
                  remw         a6, s0, t6
                  srlw         a6, s9, gp
1352:             csrrc        a6, 0x340, s1
                  fence.i
                  addw         sp, tp, tp
                  srliw        s7, s7, 27
1356:             c.mv         t0, t5
                  c.nop
                  c.subw       a0, a0
                  c.or         a4, s1
                  sll          s0, zero, a3
                  remw         s0, a6, a0
                  auipc        s6, 481388
                  mulw         t3, t3, s1
                  c.mv         a3, t3
                  csrrs        gp, 0x340, s2
                  bgeu         ra, a5, 1367f
1367:             c.xor        s1, a4
                  csrrw        a5, 0x340, s7
                  csrrwi       a4, 0x340, 5
                  divw         s6, a0, s5
                  fence.i
                  c.subw       a1, a0
                  c.addi4spn   a0, sp, 800
                  bge          s0, s5, 1391f
                  slti         a7, s2, -198
                  csrrci       a6, 0x340, 15
                  sraiw        s11, t1, 24
                  divuw        s1, t5, s9
                  slt          a1, tp, a1
                  c.andi       a1, -1
                  xor          a5, t4, tp
                  remu         t0, gp, s2
                  c.li         sp, 2
                  xori         gp, a1, -89
                  c.add        a7, t0
                  srliw        a0, a4, 7
                  mulh         s4, a7, s10
                  c.mv         s2, t5
                  srli         zero, t3, 36
                  remw         ra, s1, a2
1391:             mulw         s2, tp, a6
                  c.srai       a3, 25
                  sltiu        s11, s5, -1548
                  fence
                  divu         s7, s8, t4
                  or           a0, s11, s10
                  c.srli       s1, 16
                  bgeu         a1, s2, 1399f
1399:             csrrsi       a4, 0x340, 0
                  bgeu         a0, s4, 1417f
                  add          t3, s5, s5
                  addiw        a5, zero, 743
                  fence.i
                  auipc        zero, 928853
                  csrrw        s6, 0x340, s9
                  c.addi16sp   sp, 496
                  mulh         s9, tp, t1
                  c.addi16sp   sp, -16
                  c.addi       s11, 17
                  slti         a7, a4, -977
                  srl          a4, a4, s7
                  auipc        sp, 259411
                  div          s11, gp, s1
                  csrrwi       s8, 0x340, 0
                  csrrw        s2, 0x340, a2
                  mulhsu       s0, t6, t5
                  sraw         a0, t4, t5
                  mul          s3, gp, a6
                  mulw         t3, zero, s11
                  srlw         t6, s8, a4
                  mulh         a1, s9, tp
                  c.mv         s7, a1
                  c.sub        a3, a3
                  la           s11, sub_1
                  addi         s11, s11, -541
                  c.and        s0, s0
main_j2:          jalr         t0, s11, 541 #jump main -> sub_1
1417:             sraiw        a7, s3, 28
                  sllw         s3, a6, s7
                  slli         sp, a0, 46
                  or           s0, a4, t2
                  bne          t1, s2, 1426f
                  csrrwi       t0, 0x340, 12
                  remw         s5, t1, tp
                  c.sub        a1, a0
                  c.nop
1426:             mulhu        zero, a1, t3
                  andi         a5, a4, -1457
                  c.srli       a3, 20
                  c.lui        t6, 6
                  sllw         a7, s10, zero
                  sltiu        a4, a3, 668
                  beq          s6, a4, 1437f
                  sll          t6, s0, ra
                  c.and        a3, a4
                  csrrci       s10, 0x340, 4
                  addi         a4, tp, -1439
1437:             c.nop
                  or           a0, s6, s2
                  addw         s5, sp, sp
                  c.xor        s0, s1
                  c.li         t1, -1
                  c.addi4spn   a5, sp, 304
                  c.ebreak;c.nop;
                  addi         s3, t4, -1176
                  slt          s3, t6, s0
                  slti         s8, s2, 1746
                  c.addi       a5, 2
                  mulw         s2, t0, a6
                  slliw        s3, s2, 10
                  bgeu         s10, a2, 1453f
                  c.nop
                  c.addi16sp   sp, 160
1453:             c.slli       t0, 1
                  c.xor        a3, a4
                  divuw        s4, a3, t3
                  c.addi16sp   sp, -16
                  mulw         s1, ra, zero
                  .4byte 0x00100073 # ebreak
                  c.beqz       a3, 1469f
                  c.nop
                  add          gp, t4, a4
                  and          sp, t0, a6
                  add          t3, t3, s3
                  c.add        ra, t6
                  mul          t6, a6, a5
                  c.nop
                  divu         s8, ra, a7
                  c.addi4spn   a3, sp, 416
1469:             slli         a5, s3, 62
                  csrrwi       sp, 0x340, 8
                  remu         t4, t0, s9
                  mulh         ra, t2, gp
                  slli         s2, s1, 6
                  c.addi       s10, -1
                  bne          a0, a2, 1488f
                  divuw        zero, a4, t4
                  addi         a1, tp, -172
                  c.sub        s0, a3
                  c.beqz       a1, 1483f
                  slli         t6, t6, 43
                  c.andi       s1, -1
                  div          s3, t4, ra
1483:             csrrsi       s10, 0x340, 12
                  srlw         a4, s1, s8
                  c.li         s5, 10
                  addiw        s10, s3, -279
                  auipc        a3, 1011501
1488:             csrrci       s1, 0x340, 0
                  xor          t1, t6, s5
                  xori         zero, a6, 1128
                  auipc        gp, 40300
                  divuw        s2, a7, a4
                  mulhsu       t0, t0, s1
                  slt          t6, s2, gp
                  csrrw        s8, 0x340, s1
                  divuw        s1, s6, s5
                  lui          a7, 560911
                  slti         a6, s8, -1365
                  csrrc        a5, 0x340, a4
                  nop
                  c.addi4spn   s0, sp, 864
                  csrrc        s10, 0x340, t4
                  c.andi       a1, 26
                  sra          gp, a3, t3
                  xori         s3, a0, -607
                  c.bnez       s1, 1513f
                  c.subw       a3, s0
                  slti         t1, a1, -1418
                  csrrwi       t0, 0x340, 30
                  c.addi       s1, -1
                  remw         s9, s1, sp
                  c.bnez       a1, 1530f
1513:             auipc        s0, 688553
                  sub          sp, t2, t4
                  slli         a7, a5, 4
                  rem          zero, t0, a7
                  sltu         gp, s2, a5
                  xori         t0, s0, 2030
                  beq          a4, t5, 1530f
                  sra          s3, s4, a1
                  auipc        s7, 841325
                  c.andi       s0, -1
                  sllw         s1, zero, s7
                  beq          ra, sp, 1533f
                  and          zero, t1, s3
                  slli         s7, s6, 45
                  fence.i
                  csrrs        s9, 0x340, s0
                  c.lui        s3, 24
1530:             xor          s4, s9, t3
                  c.addiw      s11, -1
                  ori          t1, s10, 614
1533:             sll          s11, s11, a0
                  mul          s1, sp, tp
                  c.sub        a0, a4
                  c.addw       s1, a5
                  c.sub        s1, a4
                  subw         s9, s11, t3
                  csrrc        a7, 0x340, a3
                  c.or         s1, a5
                  ori          a0, t0, 1815
                  sraiw        s0, s4, 20
                  div          sp, a0, t1
                  slti         ra, s6, -892
                  csrrs        s7, 0x340, tp
                  c.and        a3, a3
                  sll          t5, s7, s4
                  nop
                  srai         a7, s2, 3
                  .4byte 0x00100073 # ebreak
                  xor          t6, s1, s9
                  c.addi4spn   a0, sp, 304
                  sub          a3, t1, a5
                  srliw        t1, s2, 1
                  c.subw       a4, a1
                  sraiw        s10, s8, 20
                  slti         t5, t6, -388
                  addiw        t1, a3, -1289
                  csrrs        t4, 0x340, s5
                  divu         s1, a5, s4
                  c.xor        a0, a3
                  addw         a7, a6, s3
                  c.ebreak;c.nop;
                  xor          t3, s3, t4
                  addw         t4, a2, s1
                  c.nop
                  mul          zero, t2, a3
                  sub          s2, a5, s9
                  slli         gp, s11, 29
                  slliw        s4, tp, 23
                  csrrsi       gp, 0x340, 9
                  c.mv         t5, s11
                  mulw         s1, a7, a4
                  srli         gp, a3, 3
                  c.addw       a4, a3
                  xori         s0, s2, 1493
                  or           a6, t1, zero
                  sraiw        s5, sp, 4
                  addiw        t4, a0, -1345
                  beq          sp, s1, 1597f
                  srlw         a1, t6, s4
                  c.addi4spn   a1, sp, 688
                  c.addiw      sp, 24
                  sraiw        gp, s9, 16
                  mulw         s5, s3, s10
                  mulhu        s11, s5, t4
                  bgeu         s5, a7, 1605f
                  divuw        s1, s6, s11
                  xor          a5, a1, t4
                  c.andi       a5, 27
                  slti         s7, s2, 1883
                  and          s10, a5, a1
                  sltu         t4, s11, a6
                  fence
                  c.xor        a5, s0
                  bge          a1, a7, 1615f
1597:             ori          a0, a1, -927
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  addi         t5, s9, 161
                  sltu         sp, tp, s11
                  sraiw        ra, t4, 17
                  div          s4, a6, a7
                  c.srai       a3, 3
1605:             c.subw       a0, a1
                  sra          ra, s0, a2
                  rem          s10, ra, ra
                  mulw         a0, s4, t0
                  xor          t4, a0, s4
                  lui          s5, 771776
                  xor          a1, s7, s4
                  lui          s2, 745711
                  fence.i
                  blt          t4, t4, 1623f
1615:             srlw         s10, t2, t2
                  mulhu        a5, tp, zero
                  c.add        gp, a7
                  fence
                  csrrs        a3, 0x340, s2
                  c.li         s11, 2
                  csrrwi       a7, 0x340, 1
                  c.andi       a0, 16
                  csrrs        t1, 0x340, s6
                  la           ra, sub_5
                  addi         ra, ra, 731
                  c.or         a0, a1
                  c.addi4spn   a4, sp, 464
                  csrrci       t0, 0x340, 0
                  addi         a1, s10, -551
                  divuw        s1, s5, s8
                  beq          t1, s2, main_j6 #branch to jump instr
                  csrrsi       s10, 0x340, 0
main_j6:          jalr         t0, ra, -731 #jump main -> sub_5
                  divu         t1, gp, s1
1623:             or           s6, s3, s3
                  remuw        t0, t4, zero
                  addi         s4, s5, -963
                  bgeu         gp, zero, 1637f
                  auipc        sp, 499100
                  c.addi4spn   a0, sp, 272
                  sllw         s11, a1, t5
                  srlw         s2, a0, ra
                  divuw        s0, s5, a4
                  bltu         t3, t3, 1647f
                  div          zero, t1, t3
                  addw         ra, s7, a5
                  mulh         sp, t3, s9
                  la           s8, region_1+657 #start riscv_hazard_instr_stream_6
                  lui          a4, 545515
                  csrrc        a4, 0x340, a5
                  lb           a7, -11(s8)
                  lbu          a5, -52(s8)
                  c.andi       s0, 20
                  sra          s10, s0, s6
                  andi         s6, s0, -1509
                  c.srai       s0, 16
                  lbu          a4, 21(s8)
                  lbu          a4, 44(s8)
                  lb           a5, -22(s8)
                  sb           s0, -47(s8)
                  sb           a4, -12(s8)
                  sllw         s10, s0, s10
                  .4byte 0x00100073 # ebreak
                  sb           s0, 40(s8)
                  lb           a4, 21(s8)
                  c.addw       a5, a5
                  sb           s6, 54(s8)
                  lb           s10, 21(s8)
                  csrrw        s10, 0x340, a7
                  xori         s6, a4, -6
                  sb           a7, 38(s8)
                  nop
                  lb           s10, 22(s8)
                  sh           s6, -55(s8)
                  lb           a5, 2(s8)
                  remw         a4, s6, a4
                  lh           a5, -33(s8)
                  sb           s10, 1(s8)
                  lb           s10, 16(s8)
                  lh           s6, 25(s8)
                  remw         s6, s10, a4
                  sb           s6, 18(s8)
                  sra          s6, a4, s10
                  lbu          a4, 20(s8)
                  lbu          s6, 50(s8)
                  lbu          a7, 3(s8)
                  sw           s6, 39(s8)
                  lbu          s0, -40(s8)
                  slliw        s10, a4, 11
                  sd           s6, 7(s8)
                  lbu          a7, 64(s8)
                  ori          a5, a7, -957
                  c.lui        s10, 3
                  lbu          a4, -2(s8)
                  lb           s0, -2(s8)
                  c.addw       a4, a4
                  sb           s0, -24(s8) #end riscv_hazard_instr_stream_6
                  c.srli       a1, 18
1637:             ori          s9, a7, 1503
                  sllw         s5, sp, s4
                  c.addw       a4, a2
                  c.ebreak;c.nop;
                  bne          a2, a1, 1651f
                  add          a5, a6, tp
                  srliw        t0, a5, 31
                  addw         ra, s5, a6
                  fence
                  c.subw       a0, s0
1647:             c.addw       a5, s0
                  csrrwi       t3, 0x340, 1
                  sll          t3, t2, s2
                  c.mv         s9, t4
1651:             srlw         a7, sp, s11
                  bltu         a5, a6, 1670f
                  sub          s1, t3, s7
                  c.subw       a3, a2
                  xor          t3, a2, t1
                  div          s3, t4, s0
                  c.sub        a0, a4
                  div          s7, a2, a1
                  c.addw       a5, a5
                  srai         sp, t2, 54
                  addw         t6, a6, s5
                  c.addi       s0, 26
                  sll          a5, t0, s7
                  c.bnez       a5, 1676f
                  c.mv         a4, a1
                  mul          gp, t0, s9
                  auipc        s8, 156991
                  c.mv         s2, a7
                  bgeu         s11, t0, 1672f
1670:             remuw        a3, a7, t2
                  bne          t2, sp, 1678f
1672:             c.li         a6, -1
                  sltu         a6, s2, tp
                  c.beqz       s0, 1686f
                  c.lui        a0, 2
1676:             csrrwi       s2, 0x340, 21
                  mulhsu       s3, s10, s7
1678:             bltu         t4, s6, 1692f
                  c.add        gp, t1
                  fence
                  sllw         a5, s0, s9
                  auipc        s6, 67806
                  divw         s11, a4, t0
                  addw         s4, s7, s4
                  c.ebreak;c.nop;
1686:             csrrsi       gp, 0x340, 0
                  c.nop
                  csrrwi       s11, 0x340, 26
                  beq          sp, a3, 1703f
                  c.srai       s0, 14
                  c.addiw      s2, -1
1692:             rem          t5, a6, a1
                  addw         t4, s2, s2
                  slti         t4, zero, -880
                  andi         t4, s5, 524
                  auipc        t6, 886486
                  c.slli       t3, 26
                  divuw        a3, t0, s3
                  c.sub        a5, a1
                  c.srli       a3, 28
                  csrrw        s1, 0x340, gp
                  rem          s8, tp, a7
1703:             c.subw       a3, a4
                  remu         sp, s11, t5
                  lui          a6, 241407
                  sraiw        t1, s4, 10
                  bne          t2, s2, 1724f
                  c.addi       t6, 25
                  add          t1, a5, a3
                  beq          a2, sp, 1719f
                  csrrc        a4, 0x340, t5
                  mulh         s5, sp, s8
                  xori         s7, t4, 1771
                  bne          s9, a0, 1731f
                  slli         a1, t1, 59
                  c.srai       a1, 27
                  addi         s10, gp, 265
                  sllw         gp, a2, t2
1719:             sllw         s2, s5, a0
                  andi         s7, t2, 1933
                  addw         sp, s3, a7
                  csrrci       t3, 0x340, 0
                  or           s7, s4, s10
1724:             c.addiw      s7, -1
                  .4byte 0x00100073 # ebreak
                  fence
                  div          s2, gp, t5
                  c.li         t3, 25
                  addi         s9, s7, 1379
                  bne          tp, s1, 1742f
1731:             c.or         s1, a0
                  divuw        a5, s4, tp
                  mulh         t3, s9, s4
                  beq          a7, t4, 1743f
                  mulh         s6, s2, a4
                  c.beqz       a0, 1753f
                  divu         sp, t2, s8
                  c.add        a4, gp
                  sltu         s5, a5, s2
                  rem          t4, t4, t3
                  srl          s9, s5, s1
1742:             c.and        a5, a1
1743:             bgeu         t3, sp, 1760f
                  divw         gp, s7, s0
                  slliw        t5, a3, 25
                  fence.i
                  sraiw        t0, s9, 5
                  c.addi       gp, -1
                  sltiu        s3, s2, -1748
                  c.nop
                  .4byte 0x00100073 # ebreak
                  mulhsu       a6, tp, gp
1753:             remuw        a6, t2, a7
                  auipc        t4, 627970
                  csrrw        s4, 0x340, a1
                  bltu         s5, a3, 1760f
                  c.lui        s10, 3
                  mul          a7, s4, ra
                  .4byte 0x00100073 # ebreak
1760:             c.addi4spn   a4, sp, 96
                  fence.i
                  sub          s4, a7, sp
                  c.subw       a4, s1
                  beq          s6, t3, 1767f
                  la           t4, region_1+1939 #start load_store_instr_stream_1
                  lbu          sp, 16(t4)
                  la           gp, region_0+1693 #start load_store_instr_stream_0
                  lb           a6, -40(t4)
                  lw           sp, -211(t4)
                  lb           a1, 62(gp)
                  lbu          s1, -51(t4)
                  lbu          a5, -1(gp)
                  lb           s5, -110(t4)
                  lb           a3, -59(gp)
                  lb           a6, -100(t4)
                  sb           gp, -5(t4)
                  lh           t1, -199(t4)
                  sh           s5, -187(t4)
                  sb           gp, 15(gp)
                  lbu          s1, -172(t4) #end load_store_instr_stream_1
                  lb           s7, 48(gp) #end load_store_instr_stream_0
                  div          s10, s6, s1
                  sub          s6, ra, a7
1767:             sll          a0, s4, a2
                  sllw         a0, a3, sp
                  blt          s2, a6, 1780f
                  sllw         s0, s9, s6
                  sraiw        a3, t3, 16
                  c.xor        a4, a4
                  divu         s8, s6, s1
                  slti         gp, t0, 1804
                  srliw        s2, a0, 16
                  divu         a7, t1, s4
                  c.li         s10, 0
                  csrrsi       s2, 0x340, 0
                  mulw         s3, t4, tp
1780:             ori          sp, ra, 930
                  mulh         sp, s11, a4
                  mulh         t4, a3, s3
                  c.addi       a4, -1
                  c.li         s0, -1
                  bne          s1, a7, 1797f
                  c.xor        a5, s1
                  srai         s3, a5, 42
                  c.srai       a1, 14
                  c.bnez       a4, 1799f
                  srliw        t3, t0, 10
                  srliw        t3, s9, 5
                  sra          t3, sp, a3
                  beq          tp, t4, 1799f
                  csrrc        a3, 0x340, s6
                  beq          t2, s2, 1798f
                  c.and        a4, a0
1797:             c.subw       s1, a5
1798:             c.lui        t5, 1
1799:             or           s9, t1, t1
                  la x12, test_done
                  jalr x0, x12, 0
test_done:        
                  li gp, 1
                  ecall
sub_5:            subw         t3, a4, t2
                  auipc        a5, 257293
                  c.bnez       s0, sub_5_stack_p
sub_5_stack_p:    addi         t2, t2, -104
                  c.mv         a1, t3
                  sd           t0, 8(t2)
                  slli         a3, a1, 5
                  remu         a6, s5, s2
                  c.addi       a4, -1
sub_5_4:          jal          t0, 11f
0:                c.j          12f
1:                jal          t1, 10f
2:                c.j          0b
3:                jal          t1, 14f
4:                c.j          2b
5:                c.j          4b
6:                jal          t5, 9f
7:                c.j          3b
8:                c.j          6b
9:                jal          ra, 13f
10:               c.j          7b
11:               jal          s10, 5b
12:               jal          t1, 8b
13:               jal          ra, 1b
14:               srli         a0, t5, 24
                  la           ra, region_1+386 #start riscv_load_store_hazard_instr_stream_0
                  lh           s8, 1536(ra)
                  lb           s8, 1536(ra)
                  lh           s5, 1536(ra)
                  sh           sp, 1536(ra)
                  lhu          s7, 1536(ra)
                  sb           s5, 1536(ra)
                  lbu          s5, 1536(ra)
                  sb           a1, 1536(ra)
                  lbu          a3, 1536(ra)
                  lhu          s10, 1536(ra)
                  lh           s3, 1536(ra)
                  lb           s2, 1536(ra)
                  sb           s3, 1536(ra)
                  sh           t2, 1536(ra)
                  lh           a0, 1536(ra)
                  lhu          t0, 1536(ra)
                  and          s7, t2, zero
                  lbu          s10, 1536(ra)
                  lbu          a5, 1536(ra)
                  sh           a0, 1536(ra)
                  lb           s1, 1536(ra) #end riscv_load_store_hazard_instr_stream_0
                  addi         t6, zero, 3 #init loop 1 counter
                  mulw         t3, t2, a0
                  addi         a4, zero, -17 #init loop 1 limit
                  c.addi16sp   sp, 112
sub_5_13_1_t:     remu         t3, s1, t1
                  c.and        a1, a1
                  fence.i
                  addi         t6, t6, -10 #update loop 1 counter
                  c.lui        gp, 16
                  c.and        a5, a4
                  addi         a3, zero, -9 #init loop 0 counter
                  addi         t4, zero, 6 #init loop 0 limit
                  c.addw       s1, a1
sub_5_13_0_t:     remuw        s9, gp, a5
                  fence.i
                  addi         a3, a3, 6 #update loop 0 counter
                  fence.i
                  bltu         a3, t4, sub_5_13_0_t #branch for loop 0
                  sltu         a7, t2, sp
                  c.ebreak;c.nop;
                  slliw        t3, a2, 2
                  bne          t6, a4, sub_5_13_1_t #branch for loop 1
                  fence.i
                  la           sp, region_0+1103 #start riscv_load_store_hazard_instr_stream_2
                  lh           s10, -131(sp)
                  lh           s8, -131(sp)
                  div          t3, s2, t3
                  andi         s4, a7, 1151
                  lb           a4, 76(sp)
                  and          t0, s5, s1
                  lbu          s3, 76(sp)
                  sb           t4, 76(sp)
                  sll          s5, gp, a3
                  lhu          a6, -171(sp)
                  lb           a0, 59(sp)
                  addw         a7, sp, t5
                  sh           t6, 59(sp)
                  sh           t3, 59(sp)
                  sh           t2, 155(sp)
                  sb           a3, 155(sp)
                  lhu          t3, 155(sp)
                  sltiu        s9, s7, 491
                  lbu          s10, -240(sp)
                  lb           s9, -240(sp)
                  lbu          t6, -240(sp)
                  sb           s7, -240(sp)
                  lbu          s5, 188(sp)
                  fence.i
                  lh           s6, 55(sp)
                  lhu          a7, 55(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           s1, region_1+890 #start load_store_instr_stream_1
                  la           a6, region_1+1629 #start load_store_instr_stream_2
                  lbu          s9, 3(s1)
                  la           s8, region_1+486 #start load_store_instr_stream_4
                  lh           s0, 12(s1)
                  la           t4, region_1+1748 #start load_store_instr_stream_3
                  sb           t6, -184(t4)
                  lb           a4, -34(s8)
                  sh           s6, 2(s1)
                  la           s10, region_1+526 #start load_store_instr_stream_0
                  lbu          gp, 53(s8)
                  lb           a3, 17(a6)
                  lb           s6, 3(s1)
                  ld           s4, 234(s10)
                  lbu          sp, -137(t4)
                  lbu          a7, 46(a6)
                  sb           t1, 29(a6)
                  lhu          s6, -150(t4)
                  lbu          s3, -56(s8)
                  lb           s2, -238(s10)
                  lbu          s11, -247(t4)
                  lbu          s11, -60(a6)
                  sb           s9, -218(t4)
                  lb           s11, 137(t4)
                  lhu          a4, -58(s8)
                  lb           s3, 1(s1)
                  sw           t6, -61(a6)
                  lb           t3, -36(s8)
                  lbu          zero, -56(a6)
                  sb           a1, 7(s1)
                  lb           s6, 19(t4)
                  lb           sp, 4(s1)
                  lbu          a1, -66(t4)
                  sb           a0, 59(s10)
                  lb           a0, 60(a6)
                  lb           s0, -5(s1)
                  lb           a0, 58(a6)
                  lbu          t0, 4(s1)
                  lbu          a5, -13(s10)
                  sh           s9, -29(a6)
                  sb           t3, 47(a6) #end load_store_instr_stream_2
                  sb           t5, -219(t4)
                  sb           s11, 12(s1) #end load_store_instr_stream_1
                  sh           zero, -52(s8) #end load_store_instr_stream_4
                  lbu          t5, -233(s10)
                  sb           t4, -54(t4) #end load_store_instr_stream_3
                  sw           t2, 202(s10) #end load_store_instr_stream_0
                  addi         s9, zero, -8 #init loop 1 counter
                  c.mv         s10, a6
                  sll          s10, zero, a1
                  addi         a1, zero, -20 #init loop 1 limit
                  and          s1, s10, s4
                  csrrci       s10, 0x340, 0
                  xori         t4, s0, 1762
                  remw         t6, ra, ra
                  c.srli       a5, 14
                  csrrs        s6, 0x340, t4
sub_5_12_1_t:     c.addi       t6, 28
                  csrrc        s8, 0x340, gp
                  xor          s10, a1, a1
                  c.slli       s7, 29
                  addi         s9, s9, -2 #update loop 1 counter
                  andi         a3, tp, -1029
                  addi         sp, zero, 1 #init loop 0 counter
                  sll          a6, s0, a1
                  addi         a7, zero, 16 #init loop 0 limit
                  sltiu        ra, a1, 1160
                  remu         gp, a7, s1
                  c.and        a3, s1
sub_5_12_0_t:     addw         t4, a4, ra
                  slli         t6, t3, 53
                  addi         sp, sp, 3 #update loop 0 counter
                  c.or         a3, a0
                  beq          sp, a7, sub_5_12_0_t #branch for loop 0
                  slli         ra, t1, 44
                  bne          s9, a1, sub_5_12_1_t #branch for loop 1
                  c.add        a3, a6
                  la           s11, region_1+485 #start load_store_instr_stream_0
                  la           t6, region_0+1652 #start load_store_instr_stream_1
                  sw           s3, -233(s11)
                  lh           s6, -59(s11)
                  lb           zero, 39(t6)
                  sb           s11, -123(s11)
                  lb           s10, 64(s11)
                  lb           a4, 32(t6)
                  lb           s4, -204(s11)
                  lbu          a7, 51(t6)
                  lbu          a3, -122(s11)
                  lbu          a5, -116(s11)
                  lw           s10, -56(t6)
                  lb           s0, -17(t6) #end load_store_instr_stream_1
                  lb           s4, 203(s11)
                  lh           gp, -91(s11)
                  lbu          s10, -172(s11) #end load_store_instr_stream_0
                  la           s4, region_0+1174 #start load_store_instr_stream_1
                  la           a5, region_1+1063 #start load_store_instr_stream_0
                  lbu          gp, 6(a5)
                  sd           tp, -14(s4)
                  lbu          s9, -17(a5)
                  lh           s11, 22(s4)
                  lb           s6, 62(a5)
                  sb           t6, -20(s4)
                  sb           s5, 42(s4)
                  lb           t3, 53(s4)
                  lh           a0, 0(s4)
                  lbu          s7, 64(a5)
                  sb           a7, 15(s4)
                  lbu          t5, -5(s4)
                  sb           s4, 44(s4)
                  lb           s2, -30(s4) #end load_store_instr_stream_1
                  lb           a7, -32(a5) #end load_store_instr_stream_0
                  la           sp, region_0+1018 #start riscv_load_store_rand_instr_stream_2
                  lh           s6, -22(sp)
                  lbu          a0, -580(sp)
                  srlw         a4, t2, a0
                  lb           s11, 394(sp)
                  lb           t5, -207(sp)
                  srlw         s6, a6, t5
                  lbu          s4, 925(sp)
                  lb           s7, 606(sp)
                  slliw        s8, t2, 29
                  c.add        a1, s4
                  sh           a2, 904(sp)
                  lbu          ra, 596(sp)
                  lh           a7, 740(sp)
                  lh           s8, -646(sp)
                  c.or         s1, a5
                  addiw        t0, t2, 381
                  lbu          a5, -236(sp)
                  lbu          a3, -487(sp)
                  sb           tp, -136(sp)
                  fence
                  lbu          a1, -160(sp)
                  sb           s3, -15(sp)
                  sb           t1, 922(sp)
                  or           a1, a2, s11
                  lhu          a6, 914(sp)
                  and          s3, a4, s11
                  lb           s10, 155(sp)
                  slli         t3, t6, 25
                  lbu          a7, -861(sp)
                  lb           s5, -479(sp)
                  csrrc        s4, 0x340, s3
                  sb           s2, -83(sp)
                  lhu          a4, 636(sp)
                  sd           s0, -90(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+1358 #start riscv_hazard_instr_stream_2
                  lb           a5, 41(sp)
                  sraiw        a5, zero, 26
                  slt          gp, a5, zero
                  addiw        a5, zero, -951
                  auipc        a5, 58627
                  c.addw       s0, a5
                  lbu          t6, -43(sp)
                  srli         gp, s0, 15
                  c.lui        a5, 4
                  lb           a5, 0(sp)
                  c.or         s0, s0
                  divu         zero, s7, gp
                  c.xor        s0, a5
                  csrrci       s7, 0x340, 0
                  fence
                  csrrw        a5, 0x340, a5
                  andi         s7, s0, -1750
                  c.ebreak;c.nop;
                  lui          zero, 635326
                  lb           a5, -194(sp)
                  sraw         a5, s0, s7
                  slt          zero, t6, gp
                  lhu          s0, 230(sp)
                  lbu          s7, 31(sp)
                  srlw         a5, gp, s0
                  addi         gp, zero, -957
                  c.or         s0, s0
                  remuw        t6, gp, zero
                  sb           s0, -213(sp)
                  lbu          gp, 3(sp)
                  lbu          s0, 95(sp)
                  c.andi       a5, 14
                  mulw         t6, t6, t6
                  sb           s0, -151(sp)
                  sh           t6, 202(sp)
                  lhu          a5, -8(sp) #end riscv_hazard_instr_stream_2
sub_5_3:          jal          t0, 22f
0:                c.j          5f
1:                jal          ra, 21f
2:                c.j          12f
3:                jal          ra, 19f
4:                c.j          15f
5:                c.j          11f
6:                jal          ra, 10f
7:                jal          ra, 25f
8:                jal          gp, 3b
9:                c.j          17f
10:               c.j          26f
11:               jal          ra, 27f
12:               c.j          24f
13:               c.j          7b
14:               c.j          1b
15:               c.j          9b
16:               jal          sp, 8b
17:               c.j          0b
18:               jal          t1, 2b
19:               c.j          23f
20:               jal          a1, 28f
21:               c.j          4b
22:               jal          ra, 6b
23:               c.j          18b
24:               c.j          13b
25:               jal          ra, 14b
26:               jal          t1, 16b
27:               c.j          20b
28:               sllw         s4, s6, s9
                  la           sp, region_1+318 #start riscv_load_store_rand_instr_stream_0
                  sb           t2, -9(sp)
                  sb           tp, -8(sp)
                  sll          a5, s8, gp
                  csrrwi       t6, 0x340, 15
                  c.or         s0, a0
                  sll          t1, zero, gp
                  c.ebreak;c.nop;
                  c.or         a3, a5
                  addi         s3, a2, 642
                  lbu          a5, 15(sp)
                  sraiw        s6, tp, 17
                  c.addw       a3, a0
                  sb           a6, 1(sp)
                  lw           s11, 6(sp)
                  sub          t0, a1, s3
                  remw         s3, s11, s6
                  lh           s1, 16(sp)
                  sltiu        a6, t0, -874
                  lh           zero, -4(sp)
                  sb           s7, -11(sp)
                  lbu          zero, -5(sp)
                  slliw        s11, t5, 7
                  sb           s3, -10(sp)
                  csrrw        s8, 0x340, s0
                  csrrsi       a0, 0x340, 3
                  sb           sp, 5(sp)
                  slli         a6, t1, 18
                  lbu          s0, 13(sp)
                  lhu          a3, -16(sp)
                  srli         s7, s6, 25
                  fence.i
                  csrrwi       s9, 0x340, 9
                  sraiw        t4, t0, 31
                  lb           t3, 3(sp)
                  divw         s0, t3, t4
                  sh           sp, 16(sp)
                  c.li         a7, -1
                  lbu          s7, 5(sp)
                  sb           zero, 5(sp)
                  lb           s7, -11(sp)
                  lbu          zero, -9(sp) #end riscv_load_store_rand_instr_stream_0
                  la           s10, region_0+1629 #start load_store_instr_stream_2
                  sw           a3, -9(s10)
                  la           a5, region_0+843 #start load_store_instr_stream_1
                  sb           t3, 503(a5)
                  sb           s3, 0(s10)
                  sd           a4, 1085(a5)
                  lbu          ra, 1(s10)
                  la           s2, region_0+991 #start load_store_instr_stream_0
                  sb           tp, 554(a5)
                  lbu          sp, -126(s2)
                  sb           s11, 709(s2)
                  sb           s0, 8(s10)
                  sb           t4, 191(s2)
                  sb           t3, 938(s2)
                  lhu          a1, -11(s10)
                  lbu          t3, 889(a5)
                  sh           a5, -3(s10) #end load_store_instr_stream_2
                  sb           t1, 25(a5)
                  lw           s5, -651(s2)
                  lb           t1, 1082(a5)
                  sh           s9, 729(a5) #end load_store_instr_stream_1
                  lh           a1, 435(s2) #end load_store_instr_stream_0
                  la           s11, region_1+545 #start load_store_instr_stream_1
                  la           s10, region_1+1579 #start load_store_instr_stream_0
                  la           s5, region_1+1737 #start load_store_instr_stream_3
                  lb           zero, -12(s10)
                  lb           s6, -65(s5)
                  sh           s5, -1527(s5)
                  sb           ra, -12(s11)
                  la           s8, region_1+1975 #start load_store_instr_stream_2
                  lbu          s0, 4(s11)
                  sh           zero, -225(s8)
                  lbu          t3, -3(s11)
                  lb           a3, -60(s8)
                  sb           a0, -2(s10)
                  lhu          t6, -189(s8)
                  sh           t1, 13(s11)
                  sb           a7, 11(s10)
                  lbu          s0, -144(s8)
                  lh           zero, 167(s5)
                  lbu          s6, -121(s8)
                  lbu          a4, 16(s11)
                  lb           a1, -113(s5)
                  lw           s3, -1069(s5)
                  lbu          t4, -224(s8)
                  sb           s1, 7(s10)
                  lbu          s1, -178(s8)
                  lbu          a0, -4(s11)
                  lbu          zero, -14(s11)
                  lb           a4, -164(s8)
                  lb           gp, -93(s8)
                  lb           s1, 24(s10)
                  sb           s1, -1148(s5) #end load_store_instr_stream_3
                  sh           a2, 57(s10)
                  lbu          t0, 6(s8) #end load_store_instr_stream_2
                  lhu          s4, -15(s11) #end load_store_instr_stream_1
                  lb           t6, -1(s10) #end load_store_instr_stream_0
                  la           s11, region_0+738 #start riscv_hazard_instr_stream_0
                  sh           a5, 450(s11)
                  sh           s1, 504(s11)
                  lb           a5, -593(s11)
                  c.and        a3, a3
                  lb           s4, 1006(s11)
                  csrrs        a3, 0x340, t0
                  c.addw       a3, a3
                  lb           a3, 413(s11)
                  add          a3, t0, t0
                  sltiu        s1, t0, -109
                  lui          s10, 214503
                  sb           a5, 1023(s11)
                  lb           s4, -333(s11)
                  lhu          s4, -300(s11)
                  sb           s4, 660(s11)
                  slt          a3, a5, a5
                  lh           a3, -628(s11)
                  lbu          s4, -96(s11)
                  sb           t0, 1022(s11)
                  lb           s10, -77(s11)
                  csrrw        s10, 0x340, s10
                  lbu          s4, -496(s11)
                  lb           s1, -601(s11)
                  lb           t0, -671(s11)
                  lw           s1, 542(s11)
                  remw         a3, t0, s4
                  lbu          s4, -156(s11)
                  lbu          a3, -399(s11)
                  lbu          s4, 119(s11)
                  lw           s1, 622(s11)
                  csrrci       s10, 0x340, 25
                  csrrw        s4, 0x340, t0
                  lb           a3, 583(s11)
                  addiw        a3, s4, 1035
                  c.andi       a5, -1
                  lbu          a3, 135(s11)
                  lb           a5, 1121(s11)
                  sb           s1, 239(s11)
                  sb           s10, 975(s11)
                  c.and        s1, s1
                  sb           t0, 605(s11) #end riscv_hazard_instr_stream_0
                  la           t5, region_0+534 #start load_store_instr_stream_1
                  la           s1, region_1+1818 #start load_store_instr_stream_0
                  lbu          s0, 380(t5)
                  lb           a1, 176(t5)
                  lb           s9, 14(s1)
                  sd           t4, 770(t5)
                  sb           a4, -14(s1)
                  lbu          s5, -50(t5)
                  lb           s8, -9(s1)
                  lhu          sp, 8(s1)
                  lh           s2, 554(t5)
                  lhu          s3, 1064(t5) #end load_store_instr_stream_1
                  lh           a7, -4(s1)
                  lb           gp, 7(s1) #end load_store_instr_stream_0
                  la           s10, region_1+293 #start riscv_load_store_hazard_instr_stream_1
                  lbu          ra, 504(s10)
                  remuw        t4, t6, a4
                  sb           t2, 342(s10)
                  lh           a4, 563(s10)
                  sb           s1, 882(s10)
                  addi         a6, s4, 807
                  lb           s8, -184(s10)
                  lbu          s1, -184(s10)
                  sb           s0, -184(s10)
                  c.xor        a3, a1
                  lhu          a4, -177(s10)
                  srliw        t6, a3, 5
                  lbu          a4, 1366(s10)
                  lb           t1, 1366(s10)
                  lbu          a1, 1366(s10)
                  c.ebreak;c.nop;
                  lbu          t4, 1366(s10)
                  sh           s3, 1679(s10)
                  sb           a4, 608(s10)
                  lbu          t0, 274(s10)
                  sb           a6, 1048(s10)
                  lbu          a4, 1224(s10) #end riscv_load_store_hazard_instr_stream_1
sub_5_5:          jal          t0, 13f
0:                jal          t1, 5f
1:                c.j          15f
2:                jal          gp, 9f
3:                jal          t0, 2b
4:                jal          ra, 11f
5:                c.j          1b
6:                jal          ra, 8f
7:                jal          ra, 10f
8:                c.j          4b
9:                c.j          0b
10:               c.j          6b
11:               jal          t0, 3b
12:               c.j          7b
13:               c.j          14f
14:               c.j          12b
15:               srl          a3, s7, a6
                  csrrc        t0, 0x340, t1
                  and          a0, s8, t2
                  addw         s3, t4, s0
                  c.srai       a1, 3
                  bge          s4, a3, 18f
                  c.sub        a4, a2
                  c.addw       a0, a3
                  c.or         a1, a5
                  c.addw       a1, a3
                  div          a4, a3, a6
                  bltu         a6, s11, 29f
                  c.addiw      s1, 12
                  mulw         a3, s9, s0
                  sub          a1, a3, a5
                  addi         zero, s1, 1236
                  c.addi16sp   sp, 240
                  c.xor        s0, a2
                  c.add        t6, t0
18:               or           a1, t1, tp
                  remw         a6, a5, s7
                  bltu         s0, s3, 38f
                  lui          s9, 541804
                  c.srai       a5, 29
                  sraiw        ra, t6, 25
                  fence
                  mulw         s1, t6, s2
                  csrrc        s11, 0x340, a0
                  csrrs        ra, 0x340, s5
                  sub          t0, s1, s4
29:               divu         a7, a7, s9
                  addw         a0, s3, a7
                  slli         t5, gp, 13
                  c.ebreak;c.nop;
                  slt          s6, a2, t3
                  subw         s11, s3, a6
                  srl          s11, s9, a2
                  srli         s8, gp, 30
                  xor          a3, a6, a5
38:               slli         a4, a0, 56
                  remu         s6, s6, s0
                  srai         zero, a1, 16
                  and          t1, s11, t2
                  addw         s1, t3, s6
                  c.bnez       a0, 51f
                  remuw        a5, a7, s2
                  mul          t6, s3, t2
                  bne          t1, s6, 55f
                  and          ra, a3, s8
                  slliw        gp, a5, 7
                  mulh         s2, a0, sp
                  mulh         s2, a4, a3
51:               auipc        s1, 129970
                  sltiu        a0, s3, -137
                  c.srai       a5, 20
                  slliw        s0, s9, 7
55:               c.srli       a0, 22
                  addi         t3, t1, 1594
                  c.addi16sp   sp, -16
                  c.addiw      sp, 18
                  sra          s6, sp, t6
                  c.add        a0, s0
                  ori          s9, a7, 1783
                  c.andi       a1, -1
                  addw         a6, a7, s8
                  andi         s8, s5, -866
                  sltiu        s0, t1, 915
                  addi         s10, a5, -1165
                  c.subw       a1, a4
                  c.addw       s1, s0
                  bltu         t0, tp, 72f
                  andi         gp, tp, -1249
                  bge          s1, tp, 81f
72:               c.addiw      t0, -1
                  c.bnez       a3, 93f
                  sltu         a1, ra, a5
                  c.nop
                  rem          s7, s2, s4
                  fence
                  sllw         a0, tp, s6
                  bne          s8, t1, 98f
                  sll          a6, gp, s9
81:               andi         s1, a1, 327
                  srai         sp, a1, 5
                  sltiu        t4, t4, 1461
                  xor          s1, s9, s5
                  c.lui        a6, 24
                  remuw        a6, zero, a5
                  divw         s1, s10, a6
                  divu         t0, s9, t5
                  slti         ra, ra, -1961
                  beq          t6, a5, 104f
                  c.srli       a4, 21
                  csrrw        a3, 0x340, a0
93:               csrrc        a0, 0x340, a7
                  slt          s11, sp, s5
                  c.slli       ra, 11
                  srliw        zero, t1, 13
                  slliw        t6, a7, 25
98:               slti         s0, tp, 2023
                  mulhsu       a1, s2, t3
                  remuw        t0, a2, t1
                  bge          s9, t0, 105f
                  auipc        a5, 821307
                  sub          a5, s10, a0
104:              c.bnez       s0, 120f
105:              mulw         t3, s7, s0
                  mulhu        t4, s11, t3
                  srliw        s6, t5, 25
                  csrrs        zero, 0x340, s7
                  mulhsu       s11, t0, s4
                  c.sub        a1, s1
                  c.beqz       a3, 123f
                  c.srli       a1, 29
                  c.lui        a5, 24
                  addi         s6, a2, 1387
                  addw         t5, a2, a2
                  c.beqz       s1, 122f
                  c.mv         t6, s4
                  divw         s6, s6, t5
                  c.add        s2, s5
120:              bltu         s2, s2, 124f
                  c.srai       s0, 18
122:              c.and        a5, s0
123:              xor          t4, a2, a2
124:              .4byte 0x00100073 # ebreak
                  csrrs        s1, 0x340, zero
                  c.addw       a0, a0
                  addiw        s2, a7, 1973
                  mulhsu       s4, s0, a7
                  c.subw       a1, a2
                  c.beqz       a4, 140f
                  c.beqz       s0, 146f
                  sltiu        zero, t3, -1990
                  c.ebreak;c.nop;
                  srai         t4, s10, 49
                  lui          s9, 50038
                  csrrwi       s5, 0x340, 21
                  sltiu        a0, s2, -1346
                  fence
                  mulh         s8, s2, t2
140:              mulh         a6, a1, t0
                  c.lui        t6, 1
                  c.sub        s0, s1
                  fence
                  sll          a3, a2, a5
                  remw         a4, zero, s3
146:              sraiw        a4, s10, 23
                  xor          a6, s8, s3
                  sraiw        s8, a4, 18
                  bgeu         s8, s8, 153f
                  nop
                  c.addi4spn   a5, sp, 960
                  lui          s4, 5838
153:              csrrs        sp, 0x340, a6
                  rem          t4, s5, s3
                  csrrsi       s9, 0x340, 0
                  sub          a4, s8, t4
                  c.sub        a5, a1
                  c.addi4spn   s1, sp, 128
                  c.addiw      t0, -1
                  remu         zero, t3, s9
                  addiw        s4, s9, -1978
                  csrrs        sp, 0x340, t2
                  sub          s9, s10, a7
                  csrrwi       ra, 0x340, 12
                  c.beqz       a3, 166f
166:              nop
                  fence.i
                  c.mv         t4, a1
                  c.subw       a0, s0
                  csrrci       t0, 0x340, 0
                  mulw         s2, s11, s8
                  subw         a1, s5, tp
                  slli         s3, t6, 54
                  c.xor        a3, a2
                  slli         sp, s8, 26
                  mul          s6, a6, a6
                  mulw         a4, a1, s4
                  c.andi       s1, 3
                  c.subw       a1, a5
                  rem          ra, s7, s5
                  srai         s0, t1, 41
                  bne          s8, a3, 198f
                  remuw        s10, s5, t4
                  remuw        a3, s5, tp
                  mulw         s5, s1, t2
                  sllw         s11, t6, a6
                  c.subw       a1, a2
                  mulhsu       s0, gp, s2
                  c.srai       s0, 18
                  c.srai       s0, 14
                  rem          t1, t3, sp
                  c.xor        a4, s1
                  c.and        s0, a0
                  slliw        t3, s10, 8
                  sraiw        s8, t6, 0
                  sra          a6, a2, s8
                  srl          t5, s3, s8
198:              blt          s1, s0, 211f
                  c.sub        a3, a1
                  srlw         t5, s1, a0
                  blt          t0, s9, 208f
                  ori          s9, t0, 331
                  bgeu         t2, s6, 205f
                  div          s3, s1, s5
205:              add          t0, s9, tp
                  xor          a6, s2, t1
                  auipc        s3, 378883
208:              remw         a0, a3, a4
                  csrrc        s3, 0x340, s9
                  sll          s3, t3, t3
211:              .4byte 0x00100073 # ebreak
                  fence.i
                  c.mv         t5, s5
                  c.nop
                  mulh         sp, a7, a2
                  slt          ra, s3, s8
                  and          a4, s3, gp
                  remu         s6, s8, t2
                  subw         a0, s6, t4
                  c.addi16sp   sp, -16
                  c.nop
                  mulw         a1, t4, a4
                  divu         s2, s9, t4
                  c.addi4spn   a4, sp, 208
                  slliw        s0, a6, 20
                  auipc        a7, 847571
                  addi         s8, t2, 1770
                  mulhu        s0, s6, s3
                  add          s3, sp, ra
                  c.xor        a3, a1
                  slt          s8, s2, s7
                  c.addi       t4, 8
                  c.bnez       s1, 239f
                  and          s6, tp, t2
                  sltiu        s3, t6, -515
                  auipc        sp, 531983
                  c.srli       s0, 19
                  beq          a1, a7, 255f
239:              c.andi       a1, -1
                  csrrsi       s7, 0x340, 12
                  remuw        a6, tp, a4
                  c.addi16sp   sp, 416
                  c.lui        gp, 20
                  beq          s0, s5, 253f
                  and          s0, s2, s7
                  mulhu        s6, s8, a1
                  nop
                  bge          s1, s4, 262f
                  c.srai       s0, 3
                  c.addi16sp   sp, 48
                  lui          gp, 480923
                  blt          s6, t4, 263f
253:              slt          s11, zero, ra
                  beq          a0, t1, 263f
255:              bgeu         ra, t5, 262f
                  addw         s2, a7, s9
                  c.lui        s9, 13
                  sub          s7, t2, t1
                  c.andi       a5, -1
                  fence
                  or           s0, s11, tp
262:              csrrc        a3, 0x340, sp
263:              beq          a4, s2, 276f
                  c.addi4spn   s0, sp, 992
                  mulw         s8, a1, t2
                  bltu         a6, a7, 280f
                  remu         a1, s4, s9
                  c.mv         s8, t4
                  c.andi       a4, 17
                  c.ebreak;c.nop;
                  slti         s4, a7, 2003
                  c.subw       a5, a5
                  addiw        a1, t2, 1702
                  c.addiw      s3, -1
                  c.sub        a4, a0
276:              c.ebreak;c.nop;
                  xor          s7, ra, t6
                  and          s9, gp, s4
                  xori         s11, t1, 30
280:              blt          s6, a0, 294f
                  xor          t4, s4, a5
                  srliw        t0, t0, 6
                  rem          a0, s9, s10
                  subw         t3, a1, t6
                  c.addiw      a7, -1
                  remw         a3, s2, s3
                  sub          t6, s2, a5
                  bne          s11, ra, 304f
                  sub          s2, t1, t3
                  csrrci       a0, 0x340, 2
                  csrrsi       s11, 0x340, 12
                  csrrci       a6, 0x340, 24
                  nop
294:              c.addi       s2, 20
                  nop
                  sraw         t4, ra, a3
                  addi         s8, ra, 1561
                  c.srli       a4, 14
                  srliw        t3, t5, 29
                  addiw        s2, a7, 1947
                  sraw         a3, a3, s11
                  mulhsu       sp, t3, s7
                  c.and        a5, a2
304:              sltu         s1, s2, a7
                  remu         s5, s0, s4
                  c.mv         sp, s10
                  c.addiw      s6, -1
                  slliw        s11, s5, 28
                  sraw         a7, gp, s8
                  bge          a4, zero, 326f
                  beq          t6, t0, 325f
                  srai         a1, s5, 63
                  c.xor        a4, a4
                  csrrwi       t5, 0x340, 5
                  csrrc        t5, 0x340, s4
                  csrrci       a6, 0x340, 20
                  sltu         t0, t3, s7
                  divw         s10, ra, t5
                  sub          t4, s3, s0
                  divu         s2, t1, t2
                  mulhu        zero, tp, s0
                  div          t1, a3, tp
                  sll          s5, t3, s6
                  sllw         a5, t2, a5
325:              c.lui        s1, 5
326:              c.add        a0, gp
                  ori          gp, tp, 1949
                  c.addiw      s9, -1
                  sllw         a7, t5, gp
                  sra          s9, tp, s9
                  csrrci       s0, 0x340, 0
                  mulw         t5, s1, zero
                  srliw        a6, t2, 30
                  c.subw       a0, a5
                  srli         gp, s7, 30
                  sll          sp, s4, s7
                  c.srai       a1, 5
                  mulhu        a1, a4, a5
                  bltu         ra, t0, 358f
                  c.and        a1, a4
                  c.srai       a4, 6
                  c.lui        gp, 3
                  subw         s6, s5, a2
                  lui          t4, 622116
                  rem          s11, t4, t3
                  c.srli       a0, 5
                  c.nop
                  c.sub        s0, a5
                  csrrsi       a5, 0x340, 24
                  c.slli       ra, 15
                  csrrs        s9, 0x340, s0
                  mulh         s1, a6, s6
                  fence.i
                  lui          s4, 953370
                  remw         a1, s3, s7
                  csrrci       a0, 0x340, 0
                  csrrsi       a3, 0x340, 9
358:              c.subw       a4, a3
                  mulhsu       a0, a1, t3
                  srlw         s11, zero, a7
                  slliw        a4, t0, 26
                  csrrw        a6, 0x340, a3
                  c.mv         s2, t3
                  csrrs        s5, 0x340, zero
                  sra          s3, t5, a2
                  mulhsu       s6, t4, a4
                  slti         s7, s3, 502
                  c.subw       s1, a2
                  divw         t4, s2, s9
                  c.beqz       a0, 388f
                  c.xor        a3, a5
                  sltu         s6, s7, t4
                  c.nop
                  c.slli       ra, 11
                  c.addi       s3, 3
                  mulhsu       a6, t3, tp
                  c.addi       t6, -1
                  mulhsu       a4, a4, a0
                  c.beqz       a3, 396f
                  add          a0, a1, zero
                  bge          a5, tp, 387f
                  c.addi       t3, 16
                  xor          a4, t4, a0
                  bge          sp, s9, 394f
                  slti         gp, s10, -419
                  nop
387:              c.xor        s0, a3
388:              auipc        s5, 915386
                  sub          a5, t6, gp
                  bne          a7, t1, 394f
                  mul          t3, tp, s9
                  or           a6, t6, t0
                  divuw        t4, t4, gp
394:              c.bnez       a5, 403f
                  c.sub        s0, a3
396:              divu         s9, a6, sp
                  addi         t5, t3, 767
                  divw         a4, t5, gp
                  sraw         t1, gp, gp
                  csrrsi       a0, 0x340, 0
                  c.nop
                  mulhsu       a5, zero, a7
403:              bge          a3, a6, 411f
                  sllw         a0, tp, s8
                  fence.i
                  sltu         a6, s10, a0
                  divuw        s3, a0, a0
                  addw         s3, sp, a0
                  sra          t6, s0, t5
                  sraiw        t0, s2, 9
411:              csrrw        s9, 0x340, a0
                  divuw        zero, a2, s11
                  c.xor        a0, a2
                  c.srli       s0, 3
                  c.addiw      t3, 31
                  lui          a7, 947868
                  sub          t3, t5, t3
                  c.addi       t5, 15
                  c.nop
                  slliw        a1, s10, 7
                  c.ebreak;c.nop;
                  c.addw       a0, a5
                  c.addw       s1, a5
                  divu         s8, t3, s3
                  csrrci       s8, 0x340, 0
                  slliw        t1, a2, 26
                  csrrwi       t1, 0x340, 20
                  auipc        s4, 842128
                  subw         s2, a2, s6
                  remw         s2, s8, a0
                  sraiw        t4, a3, 21
                  sllw         t1, a3, s11
                  slti         a0, s11, -1902
                  sub          s6, t3, t2
                  fence
                  c.addw       a4, a0
                  sltu         sp, t3, sp
                  add          s10, s3, a1
                  xor          a1, gp, a7
                  auipc        a0, 425776
                  andi         s6, s5, 630
                  c.xor        s1, a0
                  c.andi       a0, 26
                  csrrc        s7, 0x340, s8
                  sllw         a6, a5, s10
                  subw         a1, s7, s5
                  sll          s9, s7, s2
                  andi         a5, t4, 355
                  c.sub        a0, a2
                  rem          t1, t1, zero
                  c.add        s6, t0
                  csrrc        sp, 0x340, t3
                  c.addw       a1, s0
                  c.lui        s8, 24
                  rem          s2, s7, gp
                  fence
                  sll          t3, sp, t4
                  lui          a3, 833751
                  .4byte 0x00100073 # ebreak
                  rem          a7, t6, a2
                  xori         s6, sp, -81
                  sllw         t5, s7, s1
                  mul          t5, a7, s4
                  csrrci       s4, 0x340, 16
                  andi         a5, a4, -569
                  c.and        a1, a0
                  rem          a6, a5, s7
                  remw         a6, a2, s0
                  remw         sp, t5, t6
                  c.li         s3, -1
                  sll          s5, a0, t5
                  c.nop
                  mulh         t5, s2, s7
                  addw         s1, s1, s8
                  srl          a0, sp, s5
                  remuw        a4, s9, t2
                  mul          s8, s4, ra
                  remu         sp, a6, t4
                  bltu         s4, s9, 491f
                  csrrc        zero, 0x340, s10
                  slti         a5, t4, -1523
                  xori         s6, a2, -679
                  divuw        a1, s1, s0
                  blt          s5, s5, 485f
485:              lui          gp, 810873
                  srli         s9, s7, 50
                  slli         s1, tp, 53
                  div          t5, s0, t3
                  csrrsi       s10, 0x340, 0
                  sllw         t1, a6, gp
491:              divu         a6, s4, s1
                  c.addw       s1, a3
                  div          a6, tp, s6
                  srlw         a0, s7, t0
                  fence
                  div          ra, s5, s2
                  c.xor        s0, a1
                  mul          s1, s10, t6
                  bltu         a1, a2, 503f
                  remuw        a5, a3, t4
                  sltiu        a6, a5, -1786
                  and          sp, t1, s8
503:              c.and        a0, a1
                  c.mv         a5, ra
                  slti         a0, t2, -152
                  c.nop
                  or           s10, s10, a2
                  srai         sp, t1, 37
                  sraw         t1, s4, ra
                  c.slli       a0, 31
                  csrrc        t5, 0x340, ra
                  csrrsi       sp, 0x340, 0
                  nop
                  c.addi       s1, 4
                  ori          a6, t2, -1704
                  mulw         s10, s5, a6
                  mulh         a5, t5, t3
                  c.and        a1, a2
                  srlw         t3, t6, t0
                  c.nop
                  sltiu        a7, s8, 1598
                  c.ebreak;c.nop;
                  subw         s10, a4, t4
                  bltu         s2, s2, 533f
                  remuw        gp, tp, a7
                  divuw        t6, a5, s1
                  c.srai       s0, 19
                  mulhsu       s11, s10, s5
                  slti         s10, s2, -743
                  addi         zero, a5, 1553
                  ori          t6, s10, -1447
                  c.mv         s7, s1
533:              bne          s3, t6, 553f
                  divw         s2, tp, zero
                  slti         t4, t0, 108
                  bne          a2, s8, 539f
                  remu         t1, s1, a1
                  c.ebreak;c.nop;
539:              fence.i
                  divu         s8, t6, a7
                  sra          s11, s1, a4
                  mul          a3, s10, tp
                  bgeu         a1, s11, 553f
                  divuw        a1, t5, s10
                  bne          t6, s1, 564f
                  divuw        s10, s4, a3
                  c.addi       t6, 15
                  lui          a6, 907606
                  bltu         a0, s9, 564f
                  csrrwi       t0, 0x340, 25
                  and          gp, a4, s5
                  srli         t6, a4, 49
553:              xor          s10, s5, t4
                  c.or         a1, a3
                  divuw        s9, s10, gp
                  divu         t5, s6, s8
                  srlw         s4, t6, a7
                  c.li         a6, 10
                  slliw        a1, sp, 9
                  sll          t1, s6, s7
                  divu         s1, s5, a4
                  xori         s4, t3, 885
                  bgeu         s6, s9, 565f
564:              slti         t0, t1, 1573
565:              sllw         s8, a0, gp
                  srlw         a5, s10, t5
                  ori          t5, t6, 2023
                  mulhu        t4, sp, t1
                  csrrsi       s2, 0x340, 8
                  c.beqz       a1, 581f
                  add          s6, t0, a7
                  and          s10, ra, ra
                  c.bnez       a3, 580f
                  bge          s2, t2, 583f
                  xor          a4, a1, s1
                  sraw         s6, a0, zero
                  xor          a5, s5, s0
                  c.addi16sp   sp, -16
                  auipc        s2, 605088
580:              csrrsi       s2, 0x340, 0
581:              bne          a6, s3, 588f
                  xori         ra, s9, -439
583:              blt          zero, a3, 589f
                  remu         sp, tp, t3
                  xori         a6, t3, -1874
                  la           s5, region_0+1312 #start riscv_load_store_rand_instr_stream_1
                  sh           a0, 10(s5)
                  sw           s6, 12(s5)
                  lhu          t5, 12(s5)
                  lhu          a0, -14(s5)
                  sb           t6, 3(s5)
                  remu         s8, a2, t3
                  c.srai       s1, 20
                  lb           t3, -1(s5)
                  sb           a6, 1(s5)
                  lwu          a7, -16(s5)
                  lbu          a1, 13(s5)
                  mulh         a7, s4, a0
                  sll          s9, s10, a3
                  divuw        s0, s7, s0
                  remuw        s10, s5, s11
                  csrrs        t5, 0x340, s0
                  sub          gp, s9, a6
                  fence
                  slli         s4, a3, 61
                  sllw         t6, s6, s4
                  sb           a6, -11(s5)
                  lb           zero, 7(s5)
                  sb           s5, 4(s5)
                  c.addi16sp   sp, 96
                  lb           gp, 13(s5)
                  slt          s7, a3, s9
                  c.addi16sp   sp, -16
                  sb           sp, 9(s5)
                  addiw        t6, zero, 351
                  sb           a6, -11(s5)
                  c.srli       a5, 15
                  sltu         t1, a3, s8
                  andi         a7, s7, 1462
                  lh           t3, 14(s5)
                  sraiw        a1, t1, 16
                  sb           a1, 15(s5)
                  lb           a7, -11(s5)
                  lb           a4, -3(s5)
                  slt          s10, t1, t4
                  lhu          sp, -4(s5)
                  lbu          t4, -1(s5)
                  sb           a1, -11(s5)
                  slli         zero, t1, 20
                  fence
                  lb           t6, -3(s5) #end riscv_load_store_rand_instr_stream_1
                  mul          a0, s7, gp
                  subw         t5, gp, a7
588:              c.slli       s8, 26
589:              nop
                  sltu         t4, a7, a0
                  c.sub        a3, a4
                  addw         s2, s5, a1
                  c.addiw      gp, -1
                  remu         a4, t4, a5
                  divu         gp, s0, a1
                  c.sub        a0, s0
                  csrrwi       ra, 0x340, 7
                  slliw        a6, s5, 4
                  c.addw       a1, a0
                  c.slli       s2, 26
                  csrrs        t6, 0x340, sp
                  csrrwi       gp, 0x340, 4
                  rem          a3, s5, t2
                  slliw        t1, s8, 7
                  c.bnez       s1, 609f
                  sllw         s11, t4, t5
                  c.ebreak;c.nop;
                  divuw        zero, s7, s2
609:              srai         a1, s0, 42
                  c.ebreak;c.nop;
                  mulhsu       ra, a4, t1
                  divu         gp, s2, s9
                  mulw         gp, s5, sp
                  div          t6, a6, s1
                  rem          gp, a0, ra
                  c.andi       s1, -1
                  divu         sp, a2, s8
                  sll          s7, a0, t4
                  c.bnez       a5, 638f
                  c.sub        a3, a3
                  andi         s4, a5, -75
                  sraw         t3, a6, t2
                  divu         s5, t5, s1
                  mulw         t1, s8, t4
                  addi         s3, s8, -719
                  addi         t4, gp, -1350
                  divuw        t4, a7, s1
                  mulw         t0, t6, a1
                  c.xor        a5, a1
                  bgeu         t0, s1, 647f
                  bge          a6, a3, 645f
                  divu         a5, s0, t3
                  fence.i
                  or           s2, s5, a6
                  and          t3, t3, s5
                  c.addi       s5, 15
                  beq          s10, s10, 644f
638:              srli         a6, t5, 4
                  csrrs        t1, 0x340, s2
                  mulhu        t3, t5, a1
                  divuw        s8, a5, t5
                  sra          s8, a7, s9
                  csrrs        a4, 0x340, a1
644:              sllw         s10, s4, tp
645:              mul          s7, t2, a2
                  or           s3, gp, s10
647:              csrrci       s5, 0x340, 16
                  csrrc        zero, 0x340, tp
                  bne          gp, t0, 659f
                  sll          t6, t3, a2
                  sltu         t1, s8, a0
                  c.add        s9, s4
                  c.addw       s0, a5
                  add          zero, a4, s4
                  csrrc        a3, 0x340, t5
                  mulhu        s9, t2, a6
                  xori         s9, a2, 258
                  c.or         s1, s1
659:              c.mv         a6, a2
                  c.nop
                  c.mv         gp, s4
                  and          s6, zero, tp
                  csrrc        s4, 0x340, s2
                  slt          s11, t4, tp
                  sraw         s11, s6, s6
                  c.addiw      a5, 5
                  bge          a0, t1, 673f
                  sra          s11, t2, s9
                  c.ebreak;c.nop;
                  c.srli       s1, 8
                  srli         s3, s1, 43
                  c.mv         s8, s5
673:              ori          s10, t2, -561
                  c.li         s0, 11
                  sra          zero, a3, tp
                  beq          t4, a1, 685f
                  fence
                  bgeu         t5, a2, 682f
                  c.beqz       a4, 683f
                  c.nop
                  remu         s4, s11, ra
682:              srlw         s4, s9, a4
683:              .4byte 0x00100073 # ebreak
                  lui          t5, 933765
685:              addi         zero, s8, 1262
                  divu         zero, zero, s4
                  sltu         a4, gp, s0
                  lui          s6, 313091
                  auipc        s11, 970185
                  csrrw        t3, 0x340, t6
                  c.nop
                  mulhu        s6, a6, tp
                  c.subw       a0, a3
                  sub          s1, t1, s10
                  sra          s3, a4, a4
                  sra          s9, s4, t0
                  xori         s7, s0, -518
                  csrrwi       a4, 0x340, 14
                  xor          a6, a4, s11
                  srl          t4, ra, s9
                  c.lui        gp, 24
                  blt          a0, t6, 720f
                  srli         s0, a0, 41
                  sllw         s11, tp, a4
                  sll          a0, t1, s11
                  beq          s3, s8, 712f
                  sub          t1, a4, t5
                  mulhu        s2, a5, t0
                  xor          a6, t5, a1
                  bgeu         ra, s10, 711f
711:              nop
712:              c.add        s6, s3
                  bge          s11, s1, 722f
                  auipc        a6, 908628
                  csrrs        a3, 0x340, gp
                  mulw         s5, tp, s2
                  remu         sp, t2, a3
                  c.ebreak;c.nop;
                  srai         a4, t1, 18
720:              c.addw       a3, a4
                  c.addw       s0, s0
722:              c.xor        s0, a4
                  srl          s0, t1, s4
                  xor          a0, s7, a0
                  c.xor        s0, a0
                  c.addiw      t3, -1
                  srliw        zero, t5, 24
                  subw         ra, s2, a6
                  srai         t5, t1, 54
                  sltiu        a0, s3, 464
                  blt          ra, s5, 745f
                  c.addw       a3, a0
                  csrrs        a5, 0x340, a1
                  csrrwi       s5, 0x340, 11
                  slti         a4, s10, -1583
                  divw         a3, zero, s3
                  c.addi4spn   s1, sp, 624
                  sra          t1, ra, t6
                  auipc        s7, 988406
                  xori         t4, t0, -554
                  slliw        t5, s9, 31
                  c.sub        a4, a5
                  c.addi4spn   a3, sp, 208
                  srli         s7, a1, 9
745:              c.xor        a4, a4
                  csrrwi       s1, 0x340, 27
                  slliw        s1, a4, 21
                  blt          gp, a7, 763f
                  fence.i
                  c.slli       s4, 9
                  c.addi16sp   sp, -16
                  c.add        s6, s4
                  c.bnez       s0, 755f
                  and          s0, t0, s5
755:              xor          s4, t4, t3
                  sraiw        a1, sp, 11
                  and          t6, t0, s5
                  subw         a4, s5, s8
                  srli         a0, s6, 34
                  fence
                  auipc        t5, 982682
                  c.addiw      s6, 16
763:              div          s7, s4, s10
                  c.sub        a0, a0
                  c.mv         a5, s9
                  csrrci       a0, 0x340, 0
                  c.subw       s1, a3
                  c.addi16sp   sp, -16
                  fence
                  slliw        s2, a4, 30
                  csrrw        a7, 0x340, ra
                  rem          t3, t6, s10
                  c.nop
                  srli         t1, s6, 2
                  c.srli       a0, 6
                  mulhsu       t4, a1, a4
                  or           a7, s10, gp
                  csrrwi       s5, 0x340, 14
                  divuw        s6, s9, s6
                  c.addi4spn   a1, sp, 592
                  c.sub        s0, a1
                  fence.i
                  fence
                  remw         s0, tp, a4
                  slti         s4, s1, -298
                  csrrci       a4, 0x340, 12
                  c.bnez       a4, 790f
                  .4byte 0x00100073 # ebreak
                  rem          t0, a2, ra
790:              remu         ra, s2, ra
                  sra          zero, a7, tp
                  csrrwi       zero, 0x340, 14
                  csrrs        t3, 0x340, a7
                  sraiw        s4, zero, 9
                  fence
                  andi         a0, a6, -1668
                  csrrs        gp, 0x340, a2
                  c.addw       a1, s0
                  and          a0, s0, s11
                  addw         sp, zero, t0
                  csrrs        t1, 0x340, s2
                  remuw        t6, s6, tp
                  c.bnez       a0, 819f
                  nop
                  sraw         s2, sp, zero
                  divw         a4, s1, t1
                  la           sp, region_0+1112 #start riscv_hazard_instr_stream_1
                  lbu          s5, -14(sp)
                  lbu          a0, 5(sp)
                  remuw        s5, a0, a5
                  mul          t0, a0, t1
                  divuw        t0, a5, a0
                  c.ldsp       a0, 0(sp)
                  fence
                  mulw         a0, t1, t0
                  sltiu        s3, a0, 656
                  srlw         a5, t0, t0
                  csrrw        s3, 0x340, s5
                  add          s5, a0, t1
                  c.sdsp       s5, 8(sp)
                  .4byte 0x00100073 # ebreak
                  lh           s5, -16(sp)
                  sb           s5, -13(sp)
                  sb           a0, -1(sp)
                  c.srli       a5, 14
                  lbu          s3, 3(sp)
                  lb           a0, -3(sp)
                  slli         a5, a0, 53
                  div          s5, s5, s3
                  remw         a5, a5, a0
                  sb           t1, -3(sp)
                  c.nop
                  srlw         s3, s5, a0
                  csrrci       t1, 0x340, 0
                  c.nop
                  lbu          s5, 9(sp)
                  c.addi       s5, 23
                  mul          t1, s3, t1
                  addw         a0, s3, t1
                  csrrw        a5, 0x340, s3
                  c.mv         s3, s5
                  or           a5, s3, s5
                  mulhu        a0, s3, s3
                  mulhu        s3, s5, a5
                  slliw        t1, s3, 1
                  rem          s3, s3, t1
                  sh           t1, -16(sp)
                  c.sdsp       t0, 0(sp)
                  remuw        a5, t0, t1
                  lbu          t0, -1(sp)
                  c.ldsp       s3, 16(sp)
                  remuw        s5, s5, s3
                  lbu          s5, -14(sp) #end riscv_hazard_instr_stream_1
                  sltiu        t5, a4, 1254
                  c.mv         s1, t5
                  srli         ra, a0, 55
                  beq          s3, zero, 818f
                  beq          gp, a7, 824f
                  csrrc        a0, 0x340, t6
                  divuw        t0, a7, gp
                  c.addw       a0, a3
                  srai         a5, zero, 45
                  sra          a0, t3, a6
                  subw         s0, a5, s5
818:              csrrci       s7, 0x340, 0
819:              and          s6, s3, a3
                  nop
                  and          gp, t4, s0
                  csrrw        a7, 0x340, gp
                  mulhsu       a3, a7, s0
824:              c.nop
                  srlw         a4, ra, a6
                  c.beqz       a1, 840f
                  rem          gp, t4, s2
                  mulhu        s10, s1, s1
                  bge          s2, a3, 840f
                  bge          a6, s2, 837f
                  remu         a4, s3, t6
                  mulhu        s2, ra, s3
                  c.addi       a4, 20
                  slt          sp, t6, a4
                  add          s5, a2, a3
                  blt          a7, s2, 856f
837:              sra          sp, a3, a0
                  sraiw        a7, s7, 5
                  bne          a7, s3, 849f
840:              c.subw       a5, s0
                  bge          a6, t0, 845f
                  divw         t1, t0, t4
                  csrrsi       s5, 0x340, 18
                  mulhsu       s0, t0, a3
845:              c.srli       a4, 22
                  mulhu        s1, s2, s5
                  subw         s8, t1, a3
                  c.beqz       s0, 857f
849:              addiw        a6, a1, 430
                  subw         s7, s1, s8
                  c.addi       t1, 23
                  addi         a5, t3, 1749
                  subw         a4, s9, s11
                  srai         t1, s10, 45
                  sltiu        s0, s10, 175
856:              c.li         s3, 25
857:              c.subw       a5, s1
                  srlw         a5, s2, s1
                  div          a3, a5, t5
                  slti         a4, s3, -471
                  remw         ra, s4, t4
                  srli         s1, a3, 7
                  remu         s6, s4, t6
                  ori          a5, s3, -1079
                  addi         s1, t1, 473
                  bne          tp, s10, 878f
                  c.addw       a1, a2
                  bge          t0, a5, 887f
                  or           s2, t0, t4
                  div          t3, a7, a4
                  c.addw       a1, a0
                  c.addi       s0, -1
                  sllw         s6, t6, s1
                  c.andi       a1, -1
                  c.and        s1, a0
                  c.subw       a4, a2
                  addi         s1, a0, 1923
878:              sub          a6, s4, t1
                  c.xor        a1, a1
                  c.slli       s10, 5
                  and          t3, s8, a3
                  mulhu        t5, t4, t5
                  c.mv         t4, t4
                  addiw        s9, s6, 1803
                  slliw        a4, s2, 11
                  ori          s7, s6, -1398
887:              c.srli       a1, 8
                  c.mv         s7, t4
                  csrrsi       s2, 0x340, 0
                  ori          gp, s10, -1921
                  lui          s1, 15204
                  c.addi16sp   sp, 256
                  ori          a5, s10, -521
                  csrrsi       s5, 0x340, 0
                  csrrwi       t0, 0x340, 24
                  csrrsi       a1, 0x340, 16
                  mul          a3, s10, s5
                  or           ra, zero, a2
                  srl          zero, a1, sp
                  nop
                  sraiw        gp, a4, 15
                  addiw        s10, a5, 266
                  mulw         a1, s0, t3
                  c.li         t0, -1
                  remw         a4, s6, zero
                  bgeu         zero, t3, 922f
                  c.bnez       a3, 915f
                  andi         t1, tp, 1001
                  and          s8, t5, a1
                  csrrs        s2, 0x340, s0
                  slt          t5, sp, s8
                  auipc        s0, 1040680
                  c.addw       s0, a2
                  csrrsi       s6, 0x340, 28
915:              divu         a6, s4, s0
                  nop
                  c.addw       a5, a0
                  srlw         t4, s0, s5
                  beq          gp, t1, 921f
                  sltiu        s10, t3, -1668
921:              csrrci       s11, 0x340, 0
922:              sll          s11, s0, s2
                  or           a3, t0, a2
                  c.ebreak;c.nop;
                  c.addw       a0, a2
                  bne          t5, s1, 946f
                  csrrsi       s9, 0x340, 0
                  csrrci       a0, 0x340, 8
                  c.addi16sp   sp, 32
                  sraiw        sp, ra, 20
                  c.mv         ra, t4
                  andi         a1, t0, -1224
                  sraw         t5, t0, ra
                  xor          s7, s1, ra
                  c.lui        s4, 4
                  c.andi       a0, -1
                  slliw        a3, s9, 5
                  c.sub        a0, a5
                  c.addi16sp   sp, -16
                  srliw        a5, s2, 29
                  srliw        ra, s5, 19
                  c.slli       gp, 31
                  mulhsu       s10, gp, s6
                  andi         a6, s11, 794
                  xor          zero, t2, s0
946:              csrrci       s5, 0x340, 3
                  ori          t0, t0, 565
                  c.slli       s1, 31
                  bgeu         s5, s8, 952f
                  sltiu        t0, t5, -1395
                  csrrci       s8, 0x340, 12
952:              c.beqz       a0, 958f
                  c.srai       s1, 28
                  mulh         s3, s2, s8
                  fence.i
                  csrrc        s6, 0x340, s7
                  bltu         tp, a4, 958f
958:              fence.i
                  c.subw       s0, a3
                  c.xor        a5, s0
                  subw         t3, s9, a2
                  sraw         s0, a3, t1
                  fence
                  ld           t0, 8(t2)
                  c.li         a6, -1
                  addi         t2, t2, 104
                  c.srai       a4, 29
                  c.srli       s1, 15
1567:             addi x13, x5, 1
1567:             c.jalr x13
sub_2:            sraiw        s10, a7, 11
                  addi         t2, t2, -96
                  sd           t0, 8(t2)
                  slti         s1, s4, 1913
                  c.andi       a4, 2
                  mul          s0, s2, a4
                  la           s2, region_0+684 #start riscv_load_store_rand_instr_stream_5
                  lb           ra, -11(s2)
                  lh           s0, 6(s2)
                  csrrsi       a5, 0x340, 30
                  srlw         a5, t0, s11
                  c.addw       a3, a3
                  sb           a1, 6(s2)
                  lbu          s7, -9(s2)
                  sb           s11, 5(s2)
                  c.subw       a4, s0
                  remw         s9, tp, a7
                  c.xor        a5, s0
                  c.srli       s0, 21
                  lwu          s6, -4(s2)
                  sub          zero, s7, ra
                  rem          s1, a5, a0
                  divu         s5, s6, a1
                  sb           s11, -9(s2)
                  divw         s11, s2, a4
                  lw           t6, -4(s2)
                  lbu          s5, 2(s2)
                  remw         a6, s0, s2
                  c.srai       s1, 28
                  sb           s3, 7(s2)
                  sb           zero, 15(s2)
                  srli         t3, s4, 25
                  mulhu        s7, s8, s9
                  sltu         s0, s10, s0
                  lb           sp, 8(s2) #end riscv_load_store_rand_instr_stream_5
                  addi         a4, zero, 7 #init loop 0 counter
                  andi         s7, s3, -478
                  addi         zero, zero, 0 #init loop 0 limit
                  c.andi       a3, 2
                  or           t6, s1, s4
                  sraiw        a6, t3, 4
                  csrrc        s1, 0x340, t6
                  c.addi4spn   a5, sp, 992
sub_2_73_0_t:     lui          s2, 660614
                  srl          s2, t4, a2
                  c.addw       s1, a0
                  srai         t1, s9, 18
                  addi         a4, a4, -7 #update loop 0 counter
                  addw         a6, t3, s6
                  c.addw       a0, a5
                  addi         ra, t6, -681
                  c.bnez       a4, sub_2_73_0_t #branch for loop 0
                  c.addw       s0, a2
                  la           t4, region_1+286 #start load_store_instr_stream_0
                  la           s0, region_0+1152 #start load_store_instr_stream_1
                  lb           t6, -173(s0)
                  sb           s4, -6(t4)
                  lhu          s8, 98(s0)
                  sb           s2, 161(s0)
                  sh           a3, -4(t4)
                  lb           s1, -9(t4)
                  lb           s8, -248(s0)
                  sh           a1, 36(s0)
                  lh           t5, 12(t4)
                  lbu          s10, -9(t4)
                  sb           s6, 249(s0)
                  sb           tp, 101(s0)
                  lbu          t0, -11(t4)
                  lb           s9, 25(s0)
                  sb           a5, -10(t4)
                  c.sd         a1, 56(s0)
                  lbu          a3, 15(s0) #end load_store_instr_stream_1
                  lhu          a0, 8(t4) #end load_store_instr_stream_0
                  la           t6, region_0+604 #start load_store_instr_stream_1
                  lbu          s0, -31(t6)
                  la           s4, region_1+1912 #start load_store_instr_stream_0
                  sb           s7, -182(t6)
                  lb           a6, -105(s4)
                  lb           a0, -45(t6)
                  lb           a3, 169(t6)
                  lbu          s5, -189(s4)
                  sb           s8, -49(t6)
                  sb           tp, -87(s4)
                  lb           gp, 23(t6)
                  lbu          a4, -79(s4)
                  lwu          s7, -172(t6)
                  lb           a4, -190(s4)
                  lb           s10, -123(t6)
                  sb           a1, -119(s4)
                  lbu          t1, -249(s4)
                  lbu          s6, -122(t6) #end load_store_instr_stream_1
                  lw           s2, -228(s4) #end load_store_instr_stream_0
                  la           sp, region_1+636 #start riscv_load_store_hazard_instr_stream_4
                  sb           s5, 13(sp)
                  lbu          s8, 13(sp)
                  ori          s1, gp, 879
                  lb           s4, -16(sp)
                  lw           ra, -16(sp)
                  sw           t5, -16(sp)
                  lhu          a1, -16(sp)
                  sw           ra, -16(sp)
                  c.swsp       a3, 0(sp)
                  sb           a7, 3(sp)
                  lb           s4, -7(sp)
                  remw         s11, a3, a1
                  lb           t6, -3(sp)
                  lb           zero, -3(sp)
                  lbu          s1, -3(sp)
                  sb           gp, -3(sp)
                  sraiw        a0, s9, 1
                  sll          a6, t6, a2
                  lbu          s5, -3(sp)
                  sb           a1, -3(sp)
                  .4byte 0x00100073 # ebreak
                  lui          a1, 422557
                  srlw         s11, gp, ra
                  lbu          a1, 13(sp)
                  lhu          s11, -2(sp)
                  lbu          t5, -2(sp)
                  lbu          a1, -15(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           t5, region_0+1614 #start load_store_instr_stream_1
                  la           s5, region_1+437 #start load_store_instr_stream_0
                  sh           t0, -10(t5)
                  sh           a4, -14(t5)
                  sb           a1, 12(t5)
                  sw           a7, 14(t5)
                  lb           s9, 11(t5)
                  lhu          s3, -11(s5)
                  sb           s7, 0(t5)
                  lbu          a1, 10(s5)
                  sb           s0, 2(t5)
                  lbu          zero, -9(s5)
                  sh           a7, 4(t5)
                  lbu          ra, -4(s5)
                  lb           a7, -9(t5) #end load_store_instr_stream_1
                  lb           zero, 12(s5) #end load_store_instr_stream_0
                  la           t6, region_1+1833 #start riscv_load_store_rand_instr_stream_2
                  andi         t0, s0, 1586
                  lbu          t3, -1362(t6)
                  sb           s4, -1574(t6)
                  lb           a4, -110(t6)
                  srliw        s4, a4, 1
                  sb           a5, -1686(t6)
                  csrrs        s3, 0x340, a2
                  mulw         a4, t5, a3
                  srliw        s5, t5, 28
                  c.slli       a7, 15
                  c.addi4spn   a3, sp, 752
                  divu         a5, t6, t1
                  addi         s2, ra, -1976
                  lbu          s10, -266(t6)
                  lh           zero, -1519(t6)
                  sb           t0, -1411(t6)
                  div          s0, a2, t1
                  lb           sp, -312(t6)
                  slliw        a4, t6, 7
                  andi         a5, s5, 504
                  lb           s8, -1282(t6)
                  lb           t5, -558(t6)
                  nop
                  c.addi       s4, -1
                  and          s8, s5, s5
                  lb           s5, -1260(t6)
                  lb           gp, -1212(t6)
                  div          a7, t0, sp
                  lb           s1, -23(t6)
                  lbu          gp, -1402(t6)
                  lbu          sp, -466(t6) #end riscv_load_store_rand_instr_stream_2
                  la           a3, region_1+1341 #start riscv_hazard_instr_stream_12
                  lbu          zero, -133(a3)
                  lb           t0, -90(a3)
                  rem          a0, a0, a0
                  lb           s1, -38(a3)
                  mul          s1, s1, s8
                  slt          zero, zero, t0
                  c.addiw      s0, -1
                  rem          zero, s8, s0
                  or           t0, s8, zero
                  lb           zero, -2(a3)
                  slli         t0, s1, 35
                  csrrc        a0, 0x340, a0
                  sw           a0, -1(a3)
                  sb           s1, 215(a3)
                  div          s1, s8, s0
                  sb           s8, -191(a3)
                  c.slli       a0, 12
                  fence
                  lbu          t0, 34(a3)
                  mulh         t0, s1, s1
                  lbu          a0, 24(a3)
                  nop
                  csrrwi       a0, 0x340, 4
                  c.srli       s0, 17
                  sb           a0, -54(a3)
                  sb           zero, -170(a3)
                  c.ebreak;c.nop;
                  sltu         a0, s0, a0
                  lh           a0, 133(a3)
                  lbu          s0, -52(a3)
                  divw         a0, s8, s0
                  c.subw       s1, a0
                  lbu          a0, -64(a3)
                  sw           t0, -173(a3)
                  addiw        t0, zero, -1591
                  sb           s1, -4(a3)
                  slti         zero, t0, 172
                  c.srai       s1, 23
                  sh           s1, -141(a3)
                  sb           t0, -55(a3)
                  sb           s8, -180(a3)
                  xor          s1, a0, s0
                  c.mv         t0, a0
                  rem          s1, a0, t0
                  lb           a0, 254(a3)
                  csrrwi       a0, 0x340, 5
                  lb           s1, 158(a3)
                  sb           s8, 227(a3)
                  csrrwi       s0, 0x340, 8
                  c.xor        s0, a0
                  mulhsu       s0, s0, s1
                  lh           s8, -25(a3) #end riscv_hazard_instr_stream_12
                  la           s3, region_1+1429 #start riscv_load_store_rand_instr_stream_7
                  csrrsi       t1, 0x340, 0
                  c.nop
                  c.slli       s6, 20
                  c.addi       s7, -1
                  addi         s4, t1, 2045
                  c.lui        s5, 22
                  c.ebreak;c.nop;
                  mul          a1, t1, t4
                  lbu          s9, -57(s3)
                  lb           t5, -36(s3)
                  lb           s5, 60(s3)
                  sb           t2, -24(s3)
                  sra          a5, gp, t2
                  lbu          s10, 26(s3)
                  lb           s1, 48(s3)
                  lb           zero, -42(s3)
                  c.add        s4, t4
                  andi         s0, a0, -1849
                  sraw         s10, tp, s4
                  lh           s1, -53(s3)
                  sb           a6, -58(s3)
                  c.addi16sp   sp, -16
                  c.addiw      s9, 21
                  fence
                  lhu          s4, -11(s3)
                  xori         ra, s10, -309
                  lhu          t5, -55(s3)
                  .4byte 0x00100073 # ebreak
                  sra          sp, a4, ra
                  c.and        a5, s0
                  addiw        a4, tp, 608
                  addw         a1, s4, a5
                  and          s6, s6, a2
                  lbu          s1, -36(s3)
                  c.srai       s1, 15
                  c.addi4spn   s0, sp, 912
                  lb           s0, -50(s3) #end riscv_load_store_rand_instr_stream_7
                  la           s3, region_1+557 #start load_store_instr_stream_2
                  la           s8, region_1+679 #start load_store_instr_stream_1
                  sb           ra, -194(s8)
                  lh           sp, -155(s8)
                  la           s6, region_1+108 #start load_store_instr_stream_0
                  lb           s2, 10(s3)
                  lbu          t4, 10(s6)
                  lwu          t0, -52(s6)
                  lh           ra, 15(s3)
                  sh           a4, 1(s3)
                  ld           sp, 89(s8)
                  sb           a2, 5(s6)
                  lb           s1, 23(s6)
                  lb           a1, 8(s3)
                  lbu          t4, -225(s8)
                  lbu          a6, -2(s6)
                  lb           a6, 6(s3)
                  lbu          t5, 169(s8)
                  lb           t1, 9(s3)
                  lb           s4, 29(s6)
                  sb           t3, 167(s8)
                  sb           t3, 1(s6)
                  lbu          s7, 8(s3) #end load_store_instr_stream_2
                  lb           a0, -15(s6)
                  lbu          s11, -8(s6)
                  lbu          a5, 74(s8) #end load_store_instr_stream_1
                  sh           s9, 10(s6) #end load_store_instr_stream_0
                  la           s6, region_1+1528 #start load_store_instr_stream_1
                  la           s0, region_0+1969 #start load_store_instr_stream_0
                  lb           a5, 8(s0)
                  lb           t6, -14(s0)
                  sb           s0, 64(s6)
                  lh           zero, 26(s6)
                  sb           a4, 12(s0)
                  lh           ra, 11(s0)
                  lbu          t1, 39(s6)
                  lw           t4, -44(s6)
                  sb           zero, -13(s0)
                  lbu          s9, 23(s6)
                  lbu          s11, 10(s0)
                  lbu          t3, -13(s0)
                  lbu          sp, 1(s0)
                  sb           a7, 30(s6) #end load_store_instr_stream_1
                  lb           ra, -6(s0)
                  lw           s9, -13(s0) #end load_store_instr_stream_0
                  addi         s11, zero, 0 #init loop 0 counter
                  divw         a7, t1, t6
                  c.mv         s6, s0
                  sub          t4, a1, s3
                  addi         a5, zero, 3 #init loop 0 limit
                  addiw        gp, a1, 494
                  sllw         a6, s4, t5
                  auipc        t0, 159164
sub_2_64_0_t:     remw         a0, t4, gp
                  csrrwi       s0, 0x340, 31
                  slliw        s6, t5, 2
                  remu         t1, t5, a2
                  divw         s5, zero, s11
                  mulhu        t1, s7, a1
                  addi         s11, s11, 1 #update loop 0 counter
                  slli         s0, t5, 44
                  lui          a4, 329308
                  fence
                  bltu         s11, a5, sub_2_64_0_t #branch for loop 0
                  addiw        s8, a2, -935
                  la           t0, region_0+1571 #start riscv_hazard_instr_stream_5
                  sllw         a7, a6, a5
                  c.ebreak;c.nop;
                  srli         a4, t4, 44
                  divu         t4, a5, a4
                  xor          a6, a7, t1
                  c.or         a4, a5
                  addiw        t4, t1, 1785
                  sll          a5, a6, a6
                  csrrw        a5, 0x340, a6
                  sh           a5, -81(t0)
                  fence
                  xori         a7, a7, 1041
                  sb           a4, 232(t0)
                  sb           t1, 9(t0)
                  c.li         a4, 5
                  remw         a5, a5, a5
                  lbu          a7, 212(t0)
                  lwu          t4, -131(t0)
                  c.addiw      t4, -1
                  lh           t1, -245(t0)
                  lhu          a4, 105(t0)
                  sb           a6, 28(t0)
                  c.srai       a4, 14
                  sh           t4, 137(t0)
                  sltiu        t4, a4, 1847
                  .4byte 0x00100073 # ebreak
                  sub          a7, a4, a4
                  lbu          t4, 12(t0)
                  c.addw       a4, a5
                  csrrc        t4, 0x340, a7
                  or           t4, a5, t1
                  lh           t4, -151(t0)
                  c.addw       a4, a5
                  addiw        a7, a4, -48
                  sb           a4, 168(t0)
                  c.or         a5, a5
                  divu         t4, a6, a7
                  lbu          a6, -130(t0)
                  xor          a5, a5, a7
                  srli         a5, t1, 13
                  sb           t1, -132(t0) #end riscv_hazard_instr_stream_5
                  la           sp, region_1+1042 #start riscv_load_store_hazard_instr_stream_6
                  or           ra, s5, t0
                  lh           a4, 54(sp)
                  sb           t1, -31(sp)
                  sb           s5, -31(sp)
                  lbu          s9, -31(sp)
                  sb           sp, -31(sp)
                  lbu          s1, -13(sp)
                  lbu          t5, 27(sp)
                  sb           s8, 27(sp)
                  lhu          s11, 24(sp)
                  lbu          s7, -25(sp)
                  lbu          t6, -25(sp)
                  lhu          s0, 60(sp)
                  addiw        s8, a2, -1104
                  lb           a6, -59(sp)
                  lb           t0, 36(sp)
                  sraiw        s11, ra, 27
                  sd           sp, 46(sp)
                  sraw         a4, a4, s2
                  srliw        s9, ra, 29
                  lh           a3, 30(sp)
                  sw           s9, 30(sp)
                  fence
                  lbu          s8, -26(sp)
                  lh           a6, -8(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           a3, region_0+1530 #start riscv_load_store_hazard_instr_stream_12
                  sb           a4, -37(a3)
                  lhu          a6, 46(a3)
                  addiw        ra, gp, 317
                  lbu          sp, 25(a3)
                  lbu          t0, 36(a3)
                  sh           t3, 36(a3)
                  sb           s11, 4(a3)
                  lb           s2, 4(a3)
                  sb           a1, -55(a3)
                  addw         s4, s7, s3
                  lb           s10, 12(a3)
                  sh           a7, 48(a3)
                  sb           tp, 60(a3) #end riscv_load_store_hazard_instr_stream_12
                  la           s3, region_0+1000 #start riscv_load_store_hazard_instr_stream_11
                  mulh         s8, t6, t4
                  ld           s11, 32(s3)
                  lb           s5, 32(s3)
                  sd           a3, 32(s3)
                  sd           s4, 32(s3)
                  c.and        a1, a5
                  lb           t6, 32(s3)
                  lbu          ra, 32(s3)
                  lb           t4, -146(s3)
                  mulw         s10, t5, s2
                  sraw         s8, t1, sp
                  sb           ra, 68(s3)
                  lb           sp, -239(s3)
                  sllw         t3, t5, a5
                  sb           a6, 137(s3)
                  lb           sp, 137(s3)
                  sh           s1, -32(s3) #end riscv_load_store_hazard_instr_stream_11
                  la           a1, region_0+103 #start load_store_instr_stream_1
                  la           s7, region_1+1243 #start load_store_instr_stream_0
                  lb           a7, -8(a1)
                  lb           a0, -4(a1)
                  lbu          a3, -88(s7)
                  sh           a3, 221(s7)
                  sb           a3, -2(a1)
                  lbu          s5, 10(s7)
                  lb           a4, -226(s7)
                  lbu          t6, -20(s7)
                  lhu          s11, -7(a1)
                  lw           t0, -107(s7)
                  lbu          s1, 3(a1)
                  sb           s11, -4(a1)
                  sb           tp, 143(s7)
                  lb           t3, -13(a1)
                  lhu          t0, -3(a1) #end load_store_instr_stream_1
                  lb           t4, -78(s7)
                  lbu          s4, -63(s7) #end load_store_instr_stream_0
                  addi         t1, zero, 0 #init loop 1 counter
                  addi         s1, zero, 15 #init loop 1 limit
                  remu         a6, a4, sp
                  xori         sp, a3, -345
sub_2_68_1_t:     add          t5, sp, t3
                  nop
                  c.mv         s8, t5
                  addi         t1, t1, 3 #update loop 1 counter
                  c.subw       a0, a2
                  remu         s3, a1, sp
                  addi         a3, zero, 7 #init loop 0 counter
                  ori          sp, s6, 350
                  addi         a5, zero, 5 #init loop 0 limit
sub_2_68_0_t:     mulw         zero, s10, t3
                  divu         s3, a4, s1
                  c.add        s5, a7
                  sll          s10, tp, t5
                  c.xor        s0, a5
                  sltiu        a0, tp, 653
                  slt          gp, s5, s4
                  slti         zero, s5, -1201
                  csrrci       s8, 0x340, 30
                  c.xor        s0, a2
                  sra          s0, t6, gp
                  csrrc        a1, 0x340, t0
                  srliw        a4, t0, 5
                  addi         a3, a3, -2 #update loop 0 counter
                  andi         s3, s3, -1934
                  mulhu        s3, a7, t1
                  remu         sp, s2, a6
                  bgeu         a3, a5, sub_2_68_0_t #branch for loop 0
                  c.srli       a1, 8
                  bne          t1, s1, sub_2_68_1_t #branch for loop 1
                  divuw        t5, s11, ra
                  la           s4, region_0+940 #start load_store_instr_stream_1
                  la           s2, region_1+670 #start load_store_instr_stream_0
                  lhu          t0, -630(s2)
                  lbu          a3, 293(s2)
                  lhu          a5, 14(s4)
                  lbu          a0, 7(s4)
                  sh           s0, -14(s4)
                  sh           a0, 16(s4)
                  sb           s9, 727(s2)
                  sb           t6, -9(s4)
                  sb           t2, 5(s4)
                  lbu          a3, -7(s4)
                  sh           s3, 192(s2)
                  lh           a0, 10(s4)
                  lh           s5, 8(s4) #end load_store_instr_stream_1
                  sh           a3, 780(s2) #end load_store_instr_stream_0
sub_2_30:         jal          t0, 12f
0:                c.j          3f
1:                jal          t1, 5f
2:                jal          s7, 11f
3:                jal          ra, 15f
4:                c.j          8f
5:                jal          ra, 14f
6:                jal          ra, 10f
7:                jal          t1, 16f
8:                jal          gp, 6b
9:                jal          ra, 17f
10:               c.j          9b
11:               c.j          1b
12:               c.j          0b
13:               c.j          4b
14:               jal          ra, 13b
15:               c.j          7b
16:               c.j          2b
17:               sra          t0, s1, a3
sub_2_27:         jal          t0, 4f
0:                jal          ra, 5f
1:                jal          ra, 6f
2:                jal          a3, 8f
3:                jal          ra, 7f
4:                jal          sp, 3b
5:                c.j          10f
6:                jal          t1, 0b
7:                c.j          2b
8:                jal          gp, 9f
9:                c.j          1b
10:               mulw         a0, a2, a0
                  la           a7, region_0+1828 #start riscv_hazard_instr_stream_4
                  csrrwi       s7, 0x340, 20
                  sb           s7, -1031(a7)
                  lb           s1, -285(a7)
                  lhu          s1, -248(a7)
                  fence.i
                  csrrs        s3, 0x340, s0
                  addiw        a4, s1, 989
                  sb           s1, -1097(a7)
                  auipc        s7, 401462
                  c.and        s1, a4
                  lb           s1, 112(a7)
                  srlw         s7, s3, s7
                  addw         s1, s0, s1
                  lb           s0, -275(a7)
                  sb           s0, -993(a7)
                  sh           s1, -138(a7)
                  sb           s7, -1037(a7)
                  sb           s0, -1335(a7)
                  lbu          s0, -200(a7)
                  sraw         s7, s3, s3
                  c.srai       a4, 30
                  c.add        s7, s1
                  sb           s0, -1260(a7)
                  lbu          a4, -969(a7)
                  lb           s1, -1415(a7)
                  lb           t3, -424(a7)
                  sb           a4, -1611(a7)
                  divw         s1, t3, s0
                  lbu          t3, -1181(a7)
                  c.srli       s0, 5
                  lb           s1, -919(a7)
                  auipc        s0, 414894
                  csrrs        s1, 0x340, t3
                  lbu          s1, -29(a7)
                  lbu          s1, -790(a7)
                  sraw         s7, a4, s1
                  sb           a4, -842(a7)
                  c.sub        s1, a4
                  add          s3, s1, a4
                  sb           s7, -59(a7)
                  lb           s7, -1537(a7)
                  sd           s1, -1220(a7)
                  slli         a4, s0, 6
                  lb           s7, -841(a7)
                  csrrci       s3, 0x340, 0
                  sh           s0, -944(a7)
                  csrrs        a4, 0x340, s1
                  xori         s0, t3, 720
                  mulhu        s7, s7, s7
                  sb           s1, -739(a7)
                  csrrc        s3, 0x340, s1
                  sll          s0, s1, a4
                  c.or         s1, a4
                  lb           s1, -23(a7)
                  sb           s7, -927(a7) #end riscv_hazard_instr_stream_4
                  la           a4, region_1+13 #start riscv_load_store_hazard_instr_stream_10
                  c.srai       a1, 6
                  sb           a5, 10(a4)
                  sb           s2, 10(a4)
                  lbu          a6, 10(a4)
                  lbu          gp, 10(a4)
                  sb           t2, 10(a4)
                  sllw         s7, s5, t5
                  lbu          t4, 10(a4)
                  c.addw       a1, s1
                  c.addw       s0, a0
                  lb           zero, 10(a4)
                  lbu          s11, 10(a4)
                  sb           s4, 10(a4)
                  lbu          t6, 10(a4)
                  remu         t1, a1, s8
                  sltiu        s9, t4, -1764
                  lb           gp, 10(a4)
                  nop
                  lbu          t1, 10(a4)
                  lb           t3, 10(a4)
                  sh           a7, 5(a4) #end riscv_load_store_hazard_instr_stream_10
                  la           sp, region_1+1553 #start riscv_load_store_hazard_instr_stream_14
                  csrrw        a7, 0x340, a4
                  lhu          ra, 125(sp)
                  lh           s4, 125(sp)
                  lb           s6, -88(sp)
                  lbu          s0, 216(sp)
                  sb           s5, 62(sp)
                  lb           a4, 62(sp)
                  sb           a7, -112(sp)
                  csrrwi       s9, 0x340, 31
                  sb           a7, -126(sp)
                  lh           s9, 245(sp)
                  lb           s9, -18(sp)
                  sb           t3, -102(sp)
                  lbu          a3, -102(sp)
                  lbu          s4, -164(sp) #end riscv_load_store_hazard_instr_stream_14
                  la           t4, region_0+953 #start riscv_load_store_hazard_instr_stream_13
                  remuw        a6, s10, s5
                  lbu          a5, 8(t4)
                  sb           t2, 8(t4)
                  slliw        sp, zero, 13
                  lb           s1, 8(t4)
                  lw           a5, 11(t4)
                  lw           a4, 11(t4)
                  sh           s2, 11(t4)
                  sb           t0, 11(t4)
                  lh           a6, 11(t4)
                  lbu          t6, 2(t4)
                  remu         s9, t6, a2
                  sra          sp, s5, zero
                  lbu          a1, 2(t4)
                  srl          s9, t1, t6
                  lbu          t1, -6(t4)
                  sh           a5, -3(t4)
                  lb           a7, 14(t4)
                  csrrs        s9, 0x340, zero
                  lb           t1, 12(t4)
                  lbu          s4, 12(t4)
                  sb           t6, 12(t4)
                  sb           tp, 12(t4)
                  sb           s11, 12(t4)
                  lbu          sp, -15(t4)
                  mulw         zero, s0, s6
                  lb           t3, -15(t4) #end riscv_load_store_hazard_instr_stream_13
                  la           sp, region_1+1651 #start riscv_hazard_instr_stream_11
                  lbu          t1, -114(sp)
                  mulhu        t6, a6, t1
                  or           a4, a3, t6
                  mulhsu       t1, a6, a4
                  lb           a6, 9(sp)
                  c.add        t1, t1
                  fence.i
                  remuw        t6, a4, a6
                  c.nop
                  addi         a4, a4, -748
                  sb           a6, 246(sp)
                  lbu          a4, -90(sp)
                  fence
                  lb           t1, 58(sp)
                  mulw         t6, t1, t6
                  remuw        t1, a6, zero
                  lh           t6, 135(sp)
                  sb           a3, 52(sp)
                  sltiu        t1, zero, 1075
                  sltiu        t1, t6, -104
                  csrrsi       t1, 0x340, 12
                  lw           t1, -131(sp)
                  c.subw       a3, a4
                  lb           a6, -218(sp)
                  sb           a3, 17(sp)
                  srliw        a3, a6, 20
                  lbu          zero, 216(sp)
                  lb           t1, -237(sp)
                  sw           a6, -131(sp)
                  lb           a6, -91(sp)
                  fence.i
                  sd           t1, 229(sp)
                  slliw        a6, a6, 12
                  divu         zero, a3, a6
                  remu         a6, t6, a4
                  lui          zero, 618304
                  sb           a6, 9(sp)
                  c.andi       a3, 29
                  sd           a4, -43(sp)
                  lbu          a3, 191(sp)
                  lh           t1, 243(sp)
                  lbu          a6, 244(sp)
                  csrrs        t1, 0x340, t6
                  sraiw        a3, zero, 6
                  lbu          a3, 8(sp)
                  auipc        a6, 553996
                  lhu          t1, -163(sp)
                  sltiu        t1, t1, 1167
                  lbu          a4, 159(sp) #end riscv_hazard_instr_stream_11
sub_2_26:         jal          t0, 14f
0:                c.j          26f
1:                c.j          22f
2:                jal          t0, 25f
3:                c.j          10f
4:                jal          ra, 24f
5:                jal          ra, 1b
6:                jal          ra, 15f
7:                c.j          17f
8:                jal          ra, 6b
9:                c.j          4b
10:               c.j          11f
11:               jal          ra, 0b
12:               jal          s3, 23f
13:               c.j          3b
14:               c.j          12b
15:               c.j          9b
16:               c.j          18f
17:               jal          t1, 13b
18:               c.j          21f
19:               c.j          28f
20:               jal          s0, 2b
21:               jal          s9, 27f
22:               jal          gp, 8b
23:               jal          t1, 5b
24:               jal          sp, 20b
25:               jal          ra, 7b
26:               jal          s1, 16b
27:               c.j          19b
28:               slliw        t4, a2, 0
                  addi         s0, zero, 7 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  addi         zero, zero, 0 #init loop 0 limit
                  add          a0, a0, ra
                  slti         s10, t3, -686
                  div          t5, s0, s7
                  mul          s9, t0, s10
sub_2_75_0_t:     c.nop
                  slliw        a4, t3, 28
                  addi         s0, s0, -7 #update loop 0 counter
                  c.and        a4, a4
                  divu         s10, t1, a0
                  c.addi16sp   sp, -16
                  divuw        s5, t0, zero
                  c.beqz       s0, sub_2_75_0_t #branch for loop 0
                  subw         t0, a0, a2
                  la           a1, region_0+162 #start load_store_instr_stream_2
                  la           t0, region_0+546 #start load_store_instr_stream_0
                  la           gp, region_0+1693 #start load_store_instr_stream_1
                  sb           s5, 141(a1)
                  lbu          a4, -157(t0)
                  sh           ra, 460(t0)
                  sh           s5, 1330(a1)
                  lhu          t1, 1084(a1)
                  lbu          s7, 875(t0)
                  sb           s6, 803(a1)
                  sd           s4, 1470(a1)
                  sb           t3, 4(gp)
                  lh           s5, -392(t0)
                  lbu          s0, 45(gp)
                  lbu          t4, 21(gp)
                  lbu          s8, 1275(t0)
                  lb           s1, -36(gp)
                  sb           a3, 701(t0)
                  sb           zero, 38(gp)
                  lb           s4, 1032(a1)
                  sb           a4, 18(gp)
                  lb           s7, 963(a1)
                  lh           s4, -29(gp) #end load_store_instr_stream_1
                  lbu          ra, 124(t0)
                  lbu          a6, 1379(a1) #end load_store_instr_stream_2
                  sb           tp, 1112(t0) #end load_store_instr_stream_0
                  la           s3, region_1+1623 #start riscv_load_store_rand_instr_stream_0
                  andi         s8, tp, -744
                  c.srli       a0, 2
                  sb           s6, -175(s3)
                  lb           s0, -1340(s3)
                  lb           s6, 149(s3)
                  sw           a7, -231(s3)
                  sh           a3, -53(s3)
                  lhu          t3, -341(s3)
                  lb           s11, -1445(s3)
                  divu         t5, s2, s11
                  c.and        s0, a0
                  lb           a7, -258(s3)
                  divw         t6, s7, t4
                  sllw         s8, gp, s4
                  c.and        a0, a3
                  sb           gp, -564(s3)
                  lhu          ra, 143(s3)
                  csrrw        s11, 0x340, t6
                  srliw        sp, t6, 21
                  subw         t0, s0, t3
                  sb           t6, -656(s3)
                  fence.i
                  lb           s2, 242(s3)
                  divw         s2, s2, t1
                  sb           a3, -779(s3)
                  sllw         s10, t5, s2
                  srai         ra, t2, 49
                  sra          s2, s5, tp
                  sra          t3, s8, a7
                  auipc        s8, 259561
                  sh           zero, -185(s3)
                  slti         sp, t4, 412
                  c.srli       s0, 7
                  sw           a3, -59(s3) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_0+443 #start riscv_hazard_instr_stream_8
                  slti         s0, a4, -573
                  csrrsi       s2, 0x340, 17
                  lbu          s9, -63(sp)
                  lb           t0, -42(sp)
                  lwu          s0, 45(sp)
                  lbu          t0, 48(sp)
                  mulhsu       s8, s0, t0
                  sb           s8, 22(sp)
                  lbu          s8, 42(sp)
                  c.slli       s2, 19
                  csrrw        s9, 0x340, t0
                  c.mv         s8, s2
                  srl          s8, s0, t0
                  lhu          a4, 31(sp)
                  lh           s0, 11(sp)
                  slliw        s9, s8, 6
                  ori          a4, a4, -1066
                  lbu          s8, 27(sp)
                  csrrwi       s9, 0x340, 31
                  csrrwi       s8, 0x340, 7
                  lb           s0, 50(sp)
                  ori          s8, s8, 1229
                  rem          s9, s9, a4
                  lbu          t0, -43(sp)
                  add          a4, a4, s0
                  c.sub        a4, s0
                  sraiw        a4, s2, 23
                  lb           s9, -63(sp)
                  lbu          s9, -51(sp) #end riscv_hazard_instr_stream_8
                  addi         t6, zero, 1 #init loop 1 counter
                  sraw         ra, s4, a6
                  addi         a3, zero, 16 #init loop 1 limit
                  addi         a1, t1, -813
sub_2_67_1_t:     slti         t5, s6, -1712
                  addi         t6, t6, 4 #update loop 1 counter
                  c.ebreak;c.nop;
                  remw         gp, s10, gp
                  csrrs        a6, 0x340, sp
                  and          a6, s9, s2
                  divuw        t3, ra, zero
                  mulw         s9, t2, a4
                  mulw         a5, a4, s7
                  remu         s9, s3, s5
                  csrrsi       s11, 0x340, 20
                  c.slli       sp, 8
                  addi         s0, zero, 6 #init loop 0 counter
                  csrrw        ra, 0x340, t3
                  addi         s1, zero, -10 #init loop 0 limit
sub_2_67_0_t:     addi         s7, s3, 1150
                  add          t4, t4, gp
                  addi         s0, s0, -6 #update loop 0 counter
                  div          s3, a2, a7
                  c.nop
                  bge          s0, s1, sub_2_67_0_t #branch for loop 0
                  slti         s8, s11, -543
                  c.ebreak;c.nop;
                  bltu         t6, a3, sub_2_67_1_t #branch for loop 1
                  c.addi4spn   a5, sp, 48
sub_2_25:         jal          t0, 0f
0:                c.j          19f
1:                c.j          22f
2:                c.j          11f
3:                jal          a6, 21f
4:                c.j          17f
5:                jal          ra, 4b
6:                c.j          7f
7:                jal          t1, 3b
8:                c.j          13f
9:                jal          t1, 1b
10:               c.j          2b
11:               c.j          14f
12:               jal          t6, 10b
13:               jal          t1, 12b
14:               c.j          16f
15:               jal          ra, 18f
16:               c.j          5b
17:               jal          t1, 20f
18:               jal          t1, 6b
19:               c.j          9b
20:               jal          ra, 23f
21:               jal          ra, 24f
22:               jal          ra, 8b
23:               jal          t3, 15b
24:               divu         t1, t4, s8
                  la           s5, region_0+294 #start riscv_load_store_rand_instr_stream_13
                  div          s3, s6, s7
                  divw         s3, a1, zero
                  lbu          s3, 35(s5)
                  sh           s6, -60(s5)
                  lbu          zero, -13(s5)
                  srli         s10, zero, 4
                  csrrs        s0, 0x340, t2
                  slliw        s3, s8, 24
                  lb           sp, -32(s5)
                  xor          a0, tp, t6
                  srl          s10, t1, a7
                  c.xor        a3, a0
                  c.mv         s1, a1
                  sb           a4, 64(s5)
                  subw         t4, s5, s3
                  csrrwi       a7, 0x340, 5
                  lw           t3, 18(s5)
                  .4byte 0x00100073 # ebreak
                  sub          s2, s7, a2
                  c.addiw      t4, 6
                  csrrw        s4, 0x340, s3
                  lbu          gp, 19(s5)
                  lbu          s10, -9(s5)
                  sraiw        a1, s4, 23
                  lbu          a6, -43(s5)
                  fence.i
                  lb           ra, -63(s5)
                  lb           s2, 49(s5)
                  c.addi       s9, 30
                  ori          zero, a2, -1791
                  addw         t4, t2, a4
                  lb           s4, -37(s5)
                  lb           s8, 59(s5) #end riscv_load_store_rand_instr_stream_13
                  la           sp, region_0+841 #start riscv_load_store_rand_instr_stream_14
                  auipc        zero, 313850
                  lbu          s0, -8(sp)
                  lb           a1, -6(sp)
                  .4byte 0x00100073 # ebreak
                  rem          s6, s10, s0
                  c.addiw      s9, -1
                  sh           t0, -3(sp)
                  csrrc        a4, 0x340, gp
                  divw         a3, s8, sp
                  sb           s5, -4(sp)
                  c.add        gp, t2
                  divw         s11, t1, s11
                  lb           s4, -7(sp)
                  lwu          zero, 7(sp)
                  divuw        t1, s4, s5
                  lbu          s11, -8(sp)
                  lb           ra, -10(sp)
                  andi         zero, s11, 1424
                  lb           t1, 10(sp)
                  lbu          t5, 10(sp)
                  sb           t3, -15(sp)
                  lb           zero, -5(sp)
                  divuw        zero, a1, s5
                  ld           t0, -9(sp)
                  srlw         a7, sp, s4
                  c.srai       s0, 3
                  sw           a3, 7(sp)
                  add          s8, a6, t1
                  sraw         ra, a1, s8
                  sb           s8, -4(sp)
                  mulhsu       gp, s3, s3
                  c.ebreak;c.nop;
                  lbu          s5, 14(sp)
                  lb           zero, 10(sp)
                  c.ebreak;c.nop;
                  c.addw       a4, a1
                  csrrsi       s1, 0x340, 21
                  auipc        t3, 281671
                  lb           t6, 9(sp)
                  sb           a1, -4(sp)
                  lb           s2, -6(sp)
                  xori         a6, s8, 1186
                  mulh         s2, t2, t2
                  srl          a7, a1, sp
                  lb           t4, -8(sp)
                  sh           s2, 15(sp)
                  remu         a1, t1, s4
                  lbu          s6, 4(sp)
                  lb           t1, -4(sp)
                  fence
                  mulhu        s11, s8, s10
                  sra          t0, zero, s4
                  lb           a1, 5(sp)
                  lbu          s8, -7(sp)
                  remu         t5, t5, s7
                  lb           s5, -3(sp) #end riscv_load_store_rand_instr_stream_14
                  la           sp, region_1+501 #start riscv_load_store_rand_instr_stream_8
                  .4byte 0x00100073 # ebreak
                  lbu          s10, 1293(sp)
                  lb           ra, -434(sp)
                  lbu          gp, 400(sp)
                  sll          t6, a0, t5
                  nop
                  lb           a4, 1114(sp)
                  mulw         s9, a0, t1
                  sh           s11, 65(sp)
                  sb           s2, 410(sp)
                  srliw        s10, s5, 16
                  c.nop
                  sb           s9, 560(sp)
                  mulhu        ra, s7, s8
                  lhu          a0, 255(sp)
                  lbu          s5, -346(sp)
                  c.slli       s0, 12
                  addw         zero, a4, t2
                  sra          t5, tp, a7
                  sw           a2, -93(sp)
                  lw           t4, 839(sp)
                  sb           s9, 1412(sp)
                  c.srli       s1, 22
                  lb           s5, 268(sp)
                  sb           s4, 1204(sp)
                  lb           t3, 444(sp)
                  sb           ra, 528(sp)
                  sub          t4, gp, s9
                  divu         t3, s5, s3
                  divu         s4, a6, ra
                  csrrwi       ra, 0x340, 1
                  c.subw       a0, a5
                  lb           a4, 136(sp)
                  lbu          ra, 1426(sp)
                  lbu          a1, 226(sp) #end riscv_load_store_rand_instr_stream_8
                  la           s5, region_0+64 #start riscv_load_store_rand_instr_stream_12
                  slli         s8, s0, 48
                  c.addw       a3, s0
                  lh           s3, 234(s5)
                  lb           t3, 76(s5)
                  c.ebreak;c.nop;
                  addiw        s3, a0, 1291
                  lw           s0, 212(s5)
                  c.srai       a4, 26
                  lw           s10, 84(s5)
                  fence.i
                  c.slli       t6, 6
                  c.sub        a0, a1
                  lb           s9, 117(s5)
                  div          gp, s1, t2
                  csrrc        a3, 0x340, t1
                  xor          a3, t4, a4
                  lhu          a0, 232(s5)
                  sb           s9, 162(s5)
                  lb           s7, -27(s5)
                  addiw        s8, a4, -485
                  c.or         s0, a4
                  lb           s2, 41(s5)
                  sraw         s6, a2, t4
                  sb           a7, 9(s5)
                  srl          s3, a6, a0
                  mulhu        a6, gp, gp
                  c.subw       a5, a1
                  csrrci       a5, 0x340, 0
                  sb           s10, 5(s5)
                  andi         s2, s0, -1434
                  srai         a0, sp, 31
                  addw         s11, t1, s4
                  sb           t5, 183(s5)
                  c.andi       s1, -1
                  sb           s3, 117(s5)
                  c.addi4spn   s1, sp, 560
                  sb           s7, 108(s5)
                  sb           s9, 75(s5)
                  csrrc        s9, 0x340, a2
                  mul          s9, sp, a3
                  srliw        s6, s5, 4
                  add          zero, ra, s0
                  sh           t5, 2(s5)
                  csrrc        s11, 0x340, sp
                  lhu          s2, 222(s5)
                  lbu          s7, 74(s5) #end riscv_load_store_rand_instr_stream_12
sub_2_19:         jal          t0, 1f
0:                jal          t1, 3f
1:                c.j          8f
2:                jal          t1, 9f
3:                c.j          7f
4:                jal          ra, 6f
5:                c.j          12f
6:                jal          s7, 5b
7:                jal          gp, 13f
8:                jal          s3, 4b
9:                c.j          11f
10:               c.j          2b
11:               jal          ra, 0b
12:               c.j          10b
13:               c.add        gp, a6
sub_2_18:         jal          t0, 0f
0:                c.j          4f
1:                c.j          8f
2:                jal          ra, 6f
3:                c.j          15f
4:                c.j          9f
5:                c.j          16f
6:                jal          t0, 12f
7:                jal          ra, 1b
8:                c.j          2b
9:                c.j          14f
10:               c.j          5b
11:               c.j          3b
12:               c.j          11b
13:               jal          ra, 7b
14:               c.j          13b
15:               c.j          10b
16:               mulh         s5, t3, s9
sub_2_23:         jal          t0, 11f
0:                c.j          6f
1:                jal          ra, 9f
2:                c.j          1b
3:                jal          ra, 14f
4:                jal          t1, 2b
5:                jal          ra, 15f
6:                jal          t0, 8f
7:                c.j          0b
8:                c.j          4b
9:                jal          sp, 13f
10:               c.j          3b
11:               jal          t1, 10b
12:               c.j          5b
13:               jal          ra, 12b
14:               jal          s4, 7b
15:               sub          s1, t4, zero
                  addi         s1, zero, -10 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
sub_2_72_1_t:     ori          s7, a2, 1684
                  addi         s1, s1, 5 #update loop 1 counter
                  c.addi       s9, 11
                  addi         s11, zero, 4 #init loop 0 counter
                  slt          t0, gp, a3
                  addi         t4, zero, 14 #init loop 0 limit
sub_2_72_0_t:     c.xor        a0, a4
                  sub          a6, t2, s7
                  addi         s11, s11, 10 #update loop 0 counter
                  bne          s11, t4, sub_2_72_0_t #branch for loop 0
                  c.bnez       s1, sub_2_72_1_t #branch for loop 1
                  c.subw       s0, a2
                  la           sp, region_1+735 #start riscv_hazard_instr_stream_10
                  slliw        t5, a4, 10
                  lbu          a1, 716(sp)
                  srlw         a1, a3, a3
                  fence.i
                  srai         a4, s2, 54
                  c.srli       a1, 12
                  xor          s2, s2, a4
                  divw         t5, a4, a1
                  lb           s1, -536(sp)
                  slti         a3, a4, 1223
                  c.xor        s1, s1
                  lui          s1, 969529
                  sb           s1, 758(sp)
                  lhu          a4, -467(sp)
                  lw           t5, 1037(sp)
                  sb           a1, -257(sp)
                  sllw         a4, t5, s1
                  lb           s2, 495(sp)
                  c.srli       a4, 1
                  lb           s2, 803(sp)
                  c.srai       s1, 11
                  remw         a1, a4, s2
                  srai         a4, t5, 7
                  slt          a1, a1, t5
                  sb           a4, -145(sp)
                  lbu          a1, 69(sp)
                  sh           s2, -577(sp)
                  sb           a4, 997(sp) #end riscv_hazard_instr_stream_10
                  la           a4, region_0+1595 #start load_store_instr_stream_0
                  la           a6, region_1+1071 #start load_store_instr_stream_1
                  lw           t0, -887(a6)
                  lh           t1, -917(a4)
                  sb           s9, -788(a6)
                  sh           t3, 51(a6)
                  lb           t0, 344(a6)
                  lwu          s5, -735(a6)
                  lh           s0, -1437(a4)
                  lb           s5, -801(a6)
                  lbu          s6, 96(a4)
                  sb           gp, -954(a6)
                  sh           a1, -1541(a4)
                  sw           a0, -727(a6)
                  sb           s7, -1496(a4)
                  sb           t1, 820(a6)
                  lb           t0, -186(a4)
                  sb           t0, 283(a4)
                  lbu          a1, 914(a6) #end load_store_instr_stream_1
                  sb           a7, -998(a4) #end load_store_instr_stream_0
                  la           t5, region_1+24 #start load_store_instr_stream_0
                  sb           s11, 5(t5)
                  la           s3, region_1+996 #start load_store_instr_stream_1
                  lb           s10, 3(t5)
                  sw           gp, -236(s3)
                  sb           s2, 11(t5)
                  lb           s9, -177(s3)
                  lbu          t1, 199(s3)
                  lb           t6, 55(s3)
                  lb           s9, 1(t5)
                  lh           s7, 78(s3)
                  sb           s10, -5(t5)
                  lh           s5, -2(s3)
                  sd           s2, -116(s3) #end load_store_instr_stream_1
                  lbu          gp, 7(t5) #end load_store_instr_stream_0
                  la           t6, region_1+819 #start load_store_instr_stream_1
                  la           s5, region_0+1895 #start load_store_instr_stream_0
                  sb           t1, -16(s5)
                  lb           gp, 1180(t6)
                  lbu          a6, 364(t6)
                  lbu          s9, 8(s5)
                  sh           t3, 1059(t6)
                  lb           s7, -11(s5)
                  lh           a5, 35(t6)
                  lhu          s9, -485(t6)
                  lb           t3, 4(s5)
                  sb           a5, -217(t6)
                  lb           s6, 863(t6)
                  sb           zero, 154(t6) #end load_store_instr_stream_1
                  sb           t5, -10(s5) #end load_store_instr_stream_0
sub_2_28:         jal          t0, 0f
0:                c.j          10f
1:                c.j          3f
2:                jal          ra, 8f
3:                c.j          2b
4:                c.j          1b
5:                jal          ra, 9f
6:                jal          t1, 4b
7:                c.j          6b
8:                jal          ra, 5b
9:                jal          a5, 11f
10:               jal          s10, 7b
11:               sltiu        a5, t2, -797
                  la           a7, region_1+750 #start riscv_load_store_hazard_instr_stream_5
                  lb           s11, -62(a7)
                  lhu          s5, -62(a7)
                  lbu          a5, -35(a7)
                  lbu          t4, -35(a7)
                  lbu          s9, -23(a7)
                  rem          s11, a1, a1
                  lbu          t3, 19(a7)
                  lbu          ra, 19(a7)
                  sb           a3, 6(a7)
                  sh           a3, 6(a7)
                  lhu          t0, 6(a7)
                  lb           a3, 6(a7)
                  lbu          t1, 6(a7)
                  mulw         s0, zero, gp
                  sh           gp, -36(a7)
                  sh           t0, -16(a7)
                  lhu          s9, -16(a7)
                  lhu          s9, -16(a7)
                  sh           s7, -44(a7)
                  mulhsu       s1, s1, ra
                  sb           s9, -44(a7) #end riscv_load_store_hazard_instr_stream_5
                  la           s8, region_1+1358 #start load_store_instr_stream_1
                  lwu          t0, -22(s8)
                  la           s10, region_1+999 #start load_store_instr_stream_0
                  la           a0, region_1+217 #start load_store_instr_stream_2
                  lbu          gp, -54(s8)
                  lb           s3, 15(a0)
                  lw           t0, 13(s10)
                  sb           s7, 31(s8)
                  lw           s4, 1(s10)
                  lb           a4, 13(a0)
                  sb           sp, 6(a0)
                  lb           t0, 26(s8)
                  lbu          s11, -21(s8)
                  sb           t4, -13(a0)
                  lb           s9, 16(s10)
                  sb           t1, 2(a0)
                  lb           a5, 16(a0)
                  lb           s1, 7(s8)
                  lhu          t1, -9(s10)
                  lb           gp, -1(s8)
                  lbu          ra, 4(a0)
                  sb           zero, -15(s8)
                  lb           t0, -64(s8) #end load_store_instr_stream_1
                  lbu          t4, 14(a0)
                  sb           s11, 10(s10)
                  lb           s5, -16(a0) #end load_store_instr_stream_2
                  lb           ra, 10(s10) #end load_store_instr_stream_0
sub_2_24:         jal          t0, 1f
0:                jal          t0, 9f
1:                jal          sp, 10f
2:                c.j          3f
3:                jal          gp, 7f
4:                jal          ra, 14f
5:                jal          sp, 2b
6:                c.j          11f
7:                jal          ra, 4b
8:                c.j          5b
9:                jal          ra, 13f
10:               jal          ra, 0b
11:               jal          ra, 16f
12:               c.j          15f
13:               jal          sp, 12b
14:               c.j          6b
15:               jal          gp, 8b
16:               auipc        gp, 813608
                  la           s1, region_0+873 #start riscv_load_store_rand_instr_stream_3
                  sb           t4, -3(s1)
                  subw         t6, s11, a3
                  lb           a5, 12(s1)
                  c.nop
                  lb           zero, -6(s1)
                  sb           a1, -13(s1)
                  sb           t5, -12(s1)
                  srai         a5, a7, 6
                  lw           s7, -5(s1)
                  sb           ra, 4(s1)
                  lw           t0, -9(s1)
                  c.slli       s0, 11
                  lb           s7, 16(s1)
                  sll          s4, t2, a6
                  divu         s0, a5, a1
                  c.li         a4, 12
                  lh           gp, 1(s1)
                  lbu          s2, 4(s1)
                  csrrs        a1, 0x340, t0
                  lb           s11, 8(s1)
                  .4byte 0x00100073 # ebreak
                  addiw        s11, a4, 1349
                  sb           a6, 14(s1)
                  mul          zero, a5, zero
                  c.srli       a3, 28
                  remu         s7, a2, t3
                  lwu          t3, 15(s1)
                  lbu          gp, -1(s1)
                  sb           s4, -10(s1) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+1384 #start riscv_load_store_hazard_instr_stream_8
                  sh           t3, -50(sp)
                  lhu          zero, -50(sp)
                  add          s0, gp, a4
                  sb           s5, -50(sp)
                  sh           s0, -50(sp)
                  sh           s9, -50(sp)
                  ori          s5, a2, 416
                  lb           gp, -50(sp)
                  lh           a4, -50(sp)
                  divuw        s11, a5, s11
                  srl          a6, a1, s7
                  addiw        s8, s0, 1334
                  c.or         a3, s0
                  sb           s6, -50(sp)
                  sh           s3, -50(sp)
                  lhu          a3, -50(sp)
                  lbu          t4, -50(sp)
                  mul          s6, s5, s10
                  lbu          a3, -50(sp)
                  lbu          a0, -50(sp)
                  lbu          s10, -50(sp)
                  lhu          s1, -50(sp)
                  lhu          s1, -50(sp)
                  lb           gp, -50(sp)
                  lhu          s1, -50(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           s9, region_0+125 #start riscv_hazard_instr_stream_3
                  srlw         t6, s2, sp
                  c.addi4spn   s1, sp, 336
                  c.sub        s1, s1
                  mulh         s0, s1, s2
                  c.or         s0, s1
                  sb           sp, 886(s9)
                  c.addi16sp   sp, 320
                  lb           s0, 569(s9)
                  sb           t5, 671(s9)
                  sb           s0, 816(s9)
                  lb           s0, -84(s9)
                  c.srai       s0, 28
                  rem          sp, sp, s0
                  sltiu        s1, sp, 773
                  c.addw       s0, s0
                  c.and        s1, s0
                  c.lui        s0, 26
                  slti         s2, s0, 991
                  nop
                  lbu          s1, 856(s9)
                  lbu          s0, 800(s9)
                  slt          s2, s0, t5
                  ori          s0, sp, -1397
                  .4byte 0x00100073 # ebreak
                  csrrw        s2, 0x340, s1
                  lwu          t6, 587(s9)
                  lbu          sp, 281(s9)
                  lh           t5, 1207(s9)
                  sb           s0, 432(s9)
                  sh           t6, 1633(s9)
                  lbu          s2, 924(s9)
                  c.srli       s1, 24
                  lb           t6, 894(s9)
                  sh           s0, 1831(s9)
                  lwu          s0, 59(s9)
                  lh           s1, 1329(s9)
                  csrrs        t5, 0x340, s0
                  nop
                  divu         s1, s1, sp
                  addw         s2, t5, s1
                  sh           t6, 991(s9)
                  sb           t5, 1746(s9)
                  or           t5, t6, s1
                  andi         t5, s0, -370
                  lbu          t5, 36(s9)
                  lbu          t5, 376(s9)
                  sh           s2, 951(s9) #end riscv_hazard_instr_stream_3
sub_2_17:         jal          t0, 2f
0:                c.j          4f
1:                jal          t1, 10f
2:                jal          s7, 1b
3:                jal          a0, 12f
4:                c.j          9f
5:                jal          ra, 7f
6:                c.j          0b
7:                jal          ra, 6b
8:                c.j          3b
9:                c.j          11f
10:               jal          s2, 8b
11:               c.j          13f
12:               jal          ra, 5b
13:               c.and        s1, a2
                  addi         s8, zero, -6 #init loop 1 counter
                  c.addw       s0, a1
                  c.srli       s1, 24
                  sraw         s3, s11, s4
                  c.addw       s0, a4
                  .4byte 0x00100073 # ebreak
                  csrrsi       s3, 0x340, 3
                  c.addi4spn   a3, sp, 352
                  addi         a0, zero, 13 #init loop 1 limit
                  c.addw       s1, a0
                  mulhsu       t5, s1, t3
                  remuw        s2, s1, a0
                  slliw        t0, zero, 9
                  mulw         t1, a5, s3
sub_2_71_1_t:     nop
                  c.and        a5, a1
                  addi         s8, s8, 10 #update loop 1 counter
                  srl          a1, t3, s0
                  addi         a4, zero, -7 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  srai         s2, s8, 57
sub_2_71_0_t:     addw         s11, a5, a6
                  c.addw       a3, a1
                  slliw        ra, s8, 0
                  addi         a4, a4, 7 #update loop 0 counter
                  sltiu        t0, s11, -2009
                  c.bnez       a4, sub_2_71_0_t #branch for loop 0
                  c.addi16sp   sp, 352
                  c.srli       a3, 4
                  bltu         s8, a0, sub_2_71_1_t #branch for loop 1
                  ori          s10, s1, 286
                  la           a3, region_0+145 #start load_store_instr_stream_0
                  la           a5, region_0+816 #start load_store_instr_stream_1
                  lb           s10, -156(a5)
                  lbu          s3, -16(a3)
                  lb           t4, -29(a5)
                  sb           a4, 5(a3)
                  sb           a7, -215(a5)
                  lbu          a6, 93(a5)
                  lw           ra, -240(a5)
                  lb           s6, -245(a5)
                  sh           s1, -7(a3)
                  lb           a0, 131(a5)
                  sb           s8, -7(a3)
                  lbu          t5, 11(a3)
                  sh           a0, -7(a3)
                  sb           s5, 2(a3)
                  lb           a0, -211(a5)
                  lhu          s10, -238(a5)
                  lb           s7, -12(a3)
                  lh           s3, -13(a3)
                  sh           s1, -226(a5) #end load_store_instr_stream_1
                  lb           s5, 16(a3) #end load_store_instr_stream_0
                  la           t0, region_0+290 #start load_store_instr_stream_1
                  la           s5, region_1+1277 #start load_store_instr_stream_0
                  sh           s9, -6(t0)
                  lb           ra, -13(t0)
                  sb           t0, 5(t0)
                  lhu          s4, 0(t0)
                  lhu          a5, -6(t0)
                  lbu          zero, 0(s5)
                  sb           a5, -9(t0)
                  lb           s8, 15(s5)
                  lh           s4, -7(s5)
                  ld           a0, -2(t0)
                  sb           a4, -16(s5)
                  lbu          s8, 12(s5)
                  lb           s3, -3(t0) #end load_store_instr_stream_1
                  lbu          s4, 13(s5) #end load_store_instr_stream_0
                  addi         a5, zero, 6 #init loop 1 counter
                  addi         sp, zero, 17 #init loop 1 limit
                  sll          s11, t5, ra
sub_2_66_1_t:     subw         s0, ra, a7
                  addi         a5, a5, 4 #update loop 1 counter
                  addi         a1, zero, 8 #init loop 0 counter
                  lui          a0, 129443
                  addi         ra, zero, 12 #init loop 0 limit
sub_2_66_0_t:     remw         t1, s11, s9
                  addi         a1, a1, 1 #update loop 0 counter
                  beq          a1, ra, sub_2_66_0_t #branch for loop 0
                  bltu         a5, sp, sub_2_66_1_t #branch for loop 1
                  mulhu        s6, t0, a7
                  la           sp, region_0+763 #start riscv_load_store_rand_instr_stream_9
                  slt          s11, s7, a0
                  sraw         ra, s0, a2
                  sltiu        zero, sp, -1131
                  lh           s3, 53(sp)
                  c.li         gp, 5
                  sw           tp, 161(sp)
                  lb           a4, 50(sp)
                  lbu          s11, 249(sp)
                  addiw        s0, gp, 774
                  lbu          a0, -18(sp)
                  c.addw       a0, a1
                  xor          s5, s4, a2
                  c.li         s8, 17
                  lhu          s5, 199(sp)
                  sb           s9, -201(sp)
                  csrrc        a5, 0x340, t4
                  slli         t3, t3, 12
                  c.lui        t3, 28
                  lb           a4, -193(sp)
                  lb           s1, 180(sp)
                  sh           t3, -245(sp)
                  remw         gp, a4, t4
                  srli         a7, s1, 2
                  nop
                  c.add        s8, a6
                  c.slli       s9, 18
                  sb           a4, -45(sp)
                  div          t3, s7, t0
                  sw           zero, -195(sp)
                  lh           gp, 193(sp)
                  lbu          a3, -148(sp)
                  lb           s0, 62(sp)
                  c.and        a4, a5
                  lb           a5, 256(sp)
                  divu         a7, a6, t6
                  lb           s1, 198(sp)
                  sh           t3, 25(sp)
                  sb           a4, -149(sp)
                  lh           a0, -231(sp)
                  c.sub        a4, a3
                  divu         s0, t2, s7
                  or           a4, s5, s3
                  sltiu        a7, sp, -340
                  fence
                  sb           a4, 254(sp)
                  sb           s9, -38(sp)
                  lh           a6, 199(sp)
                  lb           s11, 82(sp)
                  mul          s10, t5, a1
                  sb           a0, -229(sp) #end riscv_load_store_rand_instr_stream_9
                  la           gp, region_1+1469 #start load_store_instr_stream_1
                  lh           s9, 5(gp)
                  lhu          s7, -5(gp)
                  la           a1, region_0+977 #start load_store_instr_stream_0
                  sh           a2, 9(gp)
                  lbu          s0, -253(a1)
                  lb           s9, -405(a1)
                  lbu          s4, 10(gp)
                  lbu          s2, 528(a1)
                  sb           t4, 0(gp) #end load_store_instr_stream_1
                  lb           s8, -668(a1)
                  lhu          s2, -833(a1) #end load_store_instr_stream_0
                  la           s2, region_1+1684 #start load_store_instr_stream_1
                  lb           a0, 37(s2)
                  sb           a6, 63(s2)
                  la           s4, region_0+58 #start load_store_instr_stream_0
                  lh           s8, 50(s2)
                  sh           t0, 100(s4)
                  lbu          t6, -44(s2)
                  lb           s3, 4(s4)
                  lh           s1, 198(s4)
                  lh           a5, -32(s2)
                  lb           sp, 50(s2)
                  lhu          s6, 12(s4)
                  lb           sp, 41(s2)
                  sb           t4, 63(s2)
                  lh           t5, -32(s2)
                  sh           s8, -34(s2) #end load_store_instr_stream_1
                  lb           t6, 121(s4) #end load_store_instr_stream_0
                  la           t6, region_0+1874 #start load_store_instr_stream_1
                  la           a7, region_0+1824 #start load_store_instr_stream_0
                  sh           a4, -72(t6)
                  lb           s0, -240(t6)
                  la           t4, region_0+1746 #start load_store_instr_stream_2
                  sb           s3, -79(t6)
                  lh           ra, -234(t4)
                  lhu          sp, 230(t4)
                  sb           s11, 5(a7)
                  lbu          a4, -203(t6)
                  lbu          s0, 239(t4)
                  lb           s4, -93(t4)
                  lb           t3, 55(a7)
                  lb           s6, 8(t4)
                  lb           a3, 47(a7)
                  sb           ra, 69(t6)
                  sb           s0, -62(a7)
                  lhu          s8, 140(t4)
                  lb           s7, -133(t6)
                  lb           a1, 219(t4)
                  sb           t2, -254(t6)
                  lh           t3, 2(a7)
                  lb           a4, 57(t6) #end load_store_instr_stream_1
                  lbu          s1, -17(t4)
                  sh           a6, 242(t4) #end load_store_instr_stream_2
                  lbu          t5, -55(a7)
                  lbu          s1, 15(a7) #end load_store_instr_stream_0
                  la           a0, region_0+745 #start riscv_load_store_rand_instr_stream_1
                  lb           s4, 1172(a0)
                  lb           t5, 665(a0)
                  c.addw       a1, a4
                  subw         s10, a7, zero
                  mulhsu       a4, a0, s9
                  or           s2, gp, t0
                  fence
                  slli         s7, s5, 57
                  sb           s3, 801(a0)
                  mul          a1, a3, s3
                  c.addi4spn   s0, sp, 416
                  c.addi4spn   a1, sp, 672
                  addw         s4, a2, s8
                  srli         s5, t6, 36
                  sb           a4, -660(a0)
                  sh           a1, -655(a0)
                  lui          a5, 701595
                  lw           t6, -669(a0)
                  lhu          s3, -5(a0)
                  slti         t0, s9, 1407
                  sb           t2, -680(a0)
                  lb           s9, -720(a0)
                  sra          t0, s6, t3
                  sb           s0, 342(a0)
                  csrrs        s8, 0x340, t2
                  c.addiw      s0, 2
                  mulhu        t1, s2, s7
                  slli         a5, s5, 55
                  lb           s8, -146(a0)
                  c.or         a3, a3
                  lhu          s8, 569(a0)
                  lb           t4, 676(a0)
                  lbu          a5, 962(a0)
                  lhu          s11, -395(a0)
                  mulhsu       s5, s3, s9
                  addiw        sp, t0, 1757
                  lb           a1, -633(a0)
                  sb           a0, 714(a0)
                  sb           a3, -424(a0)
                  addw         s2, s11, t2
                  c.add        a5, s4
                  sb           t3, -738(a0)
                  lwu          s6, 1087(a0)
                  fence.i
                  sraiw        a3, s2, 8
                  lw           t5, 807(a0)
                  addiw        a5, s11, -1165
                  .4byte 0x00100073 # ebreak
                  lb           s11, -633(a0)
                  lb           s1, -667(a0)
                  lb           a4, 141(a0) #end riscv_load_store_rand_instr_stream_1
                  la           t5, region_1+598 #start load_store_instr_stream_1
                  lb           a1, -56(t5)
                  la           a3, region_1+961 #start load_store_instr_stream_0
                  sh           a2, 44(t5)
                  lbu          zero, -6(a3)
                  lh           s9, 54(t5)
                  lh           s5, 28(t5)
                  sb           t1, 34(a3)
                  lhu          s2, 16(t5)
                  lb           a0, 40(a3)
                  lhu          a6, 58(t5)
                  sh           ra, -39(a3)
                  sd           a0, -54(t5)
                  lb           t4, 50(a3)
                  sb           t6, -22(t5) #end load_store_instr_stream_1
                  sb           s6, 17(a3)
                  sb           a1, 37(a3)
                  sb           ra, -32(a3) #end load_store_instr_stream_0
sub_2_22:         jal          t0, 14f
0:                c.j          22f
1:                c.j          5f
2:                jal          s6, 20f
3:                jal          ra, 19f
4:                c.j          3b
5:                c.j          17f
6:                jal          ra, 21f
7:                jal          ra, 0b
8:                c.j          10f
9:                jal          t3, 16f
10:               jal          gp, 18f
11:               c.j          13f
12:               jal          t1, 8b
13:               jal          t4, 4b
14:               c.j          11b
15:               jal          s4, 1b
16:               jal          s1, 23f
17:               jal          sp, 6b
18:               c.j          7b
19:               jal          a0, 15b
20:               c.j          24f
21:               c.j          12b
22:               jal          ra, 9b
23:               jal          ra, 2b
24:               csrrci       zero, 0x340, 9
sub_2_31:         jal          t0, 16f
0:                jal          ra, 2f
1:                jal          ra, 9f
2:                c.j          6f
3:                c.j          0b
4:                jal          t3, 10f
5:                jal          t1, 14f
6:                c.j          12f
7:                c.j          1b
8:                jal          ra, 5b
9:                c.j          3b
10:               jal          t1, 17f
11:               jal          t1, 13f
12:               c.j          8b
13:               c.j          7b
14:               jal          t1, 15f
15:               jal          t1, 4b
16:               c.j          11b
17:               c.mv         s2, a6
                  la           s9, region_0+725 #start riscv_hazard_instr_stream_9
                  lhu          t1, -3(s9)
                  div          a4, s1, a4
                  lhu          t1, 29(s9)
                  lbu          s6, 3(s9)
                  .4byte 0x00100073 # ebreak
                  c.slli       s6, 9
                  lb           a4, -15(s9)
                  lbu          s10, 54(s9)
                  c.xor        a4, s1
                  div          s6, s1, s6
                  add          t4, s10, s6
                  sb           s10, 0(s9)
                  lbu          s10, -54(s9)
                  add          s1, t1, t4
                  sd           t1, 43(s9)
                  c.li         t4, 12
                  slt          s1, t1, s1
                  sra          s1, a4, s1
                  csrrci       s6, 0x340, 6
                  srlw         t4, s10, t4
                  srliw        s6, t4, 15
                  sraw         s10, s10, s6
                  ori          t1, a4, -469
                  lwu          a4, -53(s9)
                  addiw        a4, s10, -122
                  lb           t1, 15(s9)
                  sb           t1, -45(s9)
                  lb           s10, 56(s9)
                  lbu          t1, -18(s9)
                  sh           s10, 3(s9)
                  lbu          s1, -12(s9)
                  c.slli       t4, 3
                  sb           a4, 34(s9)
                  c.lui        s1, 16
                  andi         s10, t1, 775
                  c.or         s1, a4
                  rem          t1, t1, t4
                  lbu          s1, -2(s9)
                  lb           s1, 40(s9)
                  lbu          s6, 49(s9)
                  and          a4, t4, t1
                  srl          s1, t1, t4
                  c.addi       s1, 1
                  lbu          s6, -40(s9)
                  add          a4, s6, t1
                  lhu          s1, -11(s9)
                  ori          s6, s1, -343
                  sh           t1, 39(s9)
                  lbu          s1, -32(s9)
                  lui          a4, 352498
                  sb           s1, -39(s9)
                  sw           t4, -45(s9)
                  lbu          s6, -50(s9)
                  lbu          s1, -33(s9)
                  nop
                  lhu          t1, -41(s9)
                  lb           a4, -4(s9) #end riscv_hazard_instr_stream_9
                  la           sp, region_0+1268 #start riscv_load_store_rand_instr_stream_4
                  c.addi       t1, 23
                  sh           ra, -194(sp)
                  c.add        a3, s1
                  sb           s8, 153(sp)
                  div          s2, t6, sp
                  c.nop
                  subw         a6, tp, gp
                  lui          gp, 21489
                  c.addiw      s8, -1
                  lbu          s8, 249(sp)
                  remw         a5, t3, zero
                  lb           a6, 143(sp)
                  c.mv         s10, t2
                  lbu          s5, -219(sp)
                  lb           s10, -118(sp)
                  srl          s10, s0, a2
                  sb           t4, -107(sp)
                  c.lui        s11, 17
                  divuw        t6, t6, s5
                  ori          a5, t0, 1984
                  slt          s9, s10, t3
                  slt          s10, s4, t6
                  c.and        a3, a1
                  mulhsu       a6, s6, s6
                  lbu          t5, -130(sp)
                  c.swsp       a4, 96(sp)
                  c.subw       a4, s0
                  c.xor        a4, a3
                  mul          s2, a6, sp
                  c.addw       a0, s0
                  c.andi       s1, -1
                  srai         ra, s4, 49
                  csrrs        t3, 0x340, s8
                  csrrci       t3, 0x340, 0
                  div          a0, a2, t1
                  sllw         a4, s8, sp
                  sltu         a5, s7, s8
                  sb           t2, 102(sp)
                  lb           a5, 99(sp)
                  sh           a2, 226(sp) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_1+1060 #start riscv_load_store_rand_instr_stream_6
                  csrrci       s2, 0x340, 4
                  lb           t0, -3(sp)
                  lb           s0, -1(sp)
                  sllw         a6, s5, s7
                  mulh         a3, gp, s2
                  nop
                  lui          a0, 925726
                  auipc        ra, 274965
                  csrrw        t4, 0x340, a5
                  lbu          t5, 7(sp)
                  remuw        s3, zero, t1
                  subw         gp, t6, a6
                  mulhu        ra, t0, a5
                  c.swsp       t0, 12(sp)
                  lb           a5, 1(sp)
                  sb           s11, -6(sp)
                  sb           s0, -2(sp)
                  c.and        a5, s0
                  sb           s8, 9(sp)
                  c.addi       a6, -1
                  lhu          s1, -6(sp)
                  mulhsu       s4, s10, s3
                  sb           s11, 14(sp)
                  c.or         s1, a2
                  lbu          a4, 13(sp)
                  sb           t3, -11(sp)
                  lbu          a6, -1(sp)
                  c.srai       a1, 2
                  csrrsi       s5, 0x340, 0
                  sb           a2, -3(sp)
                  srl          s2, a5, tp
                  lbu          s5, -6(sp)
                  lb           t1, 11(sp)
                  addw         s6, a5, t2
                  .4byte 0x00100073 # ebreak
                  lh           t0, -14(sp)
                  srl          zero, s4, a6
                  sh           s9, 6(sp)
                  and          a5, t2, ra
                  remw         a1, t3, t2
                  lbu          s2, 9(sp)
                  rem          t3, s6, t2
                  ld           s2, 12(sp)
                  sb           s1, 11(sp)
                  sllw         s8, s8, t2
                  lb           a6, -2(sp)
                  sd           t4, 12(sp)
                  lbu          s0, -9(sp)
                  sb           s4, -16(sp)
                  lb           s8, -3(sp)
                  rem          s1, t1, a7
                  lh           a3, 10(sp)
                  lbu          a5, -9(sp) #end riscv_load_store_rand_instr_stream_6
                  la           a3, region_0+1688 #start riscv_load_store_hazard_instr_stream_2
                  divw         a5, a4, a7
                  rem          s0, zero, s3
                  lbu          gp, 107(a3)
                  lb           s3, 199(a3)
                  fence.i
                  lb           a7, 199(a3)
                  lb           t1, 199(a3)
                  lb           gp, 199(a3)
                  c.and        a1, a5
                  lbu          s11, 199(a3)
                  sb           a6, 199(a3)
                  lbu          a5, 199(a3)
                  lb           s8, 199(a3)
                  fence
                  lbu          a0, 199(a3)
                  lbu          s6, 199(a3)
                  sw           a2, -160(a3)
                  lb           s0, -160(a3)
                  sw           ra, -160(a3)
                  lhu          t4, -160(a3)
                  lb           a0, -160(a3)
                  ld           s2, -160(a3) #end riscv_load_store_hazard_instr_stream_2
                  la           t3, region_0+237 #start riscv_load_store_hazard_instr_stream_3
                  lh           a1, 9(t3)
                  sb           s4, 9(t3)
                  lhu          s2, 9(t3)
                  remw         s8, s7, s11
                  sb           t6, 9(t3)
                  lh           zero, 9(t3)
                  lh           s10, 9(t3)
                  add          t6, sp, sp
                  lbu          sp, 9(t3)
                  csrrw        ra, 0x340, s4
                  sb           s8, 9(t3)
                  sub          s10, t5, s6
                  lbu          t5, 9(t3)
                  lhu          a1, 9(t3)
                  sh           s0, 9(t3)
                  lh           s4, 9(t3)
                  lb           a1, 9(t3)
                  srliw        s7, tp, 17
                  lh           s0, 9(t3)
                  sb           s1, 9(t3)
                  sh           t0, 9(t3)
                  lhu          t6, 9(t3)
                  lh           s7, 9(t3)
                  auipc        s8, 969276
                  sh           a0, 9(t3) #end riscv_load_store_hazard_instr_stream_3
                  addi         s8, zero, 9 #init loop 1 counter
                  addi         s0, zero, 5 #init loop 1 limit
sub_2_74_1_t:     c.lui        t4, 17
                  addi         s8, s8, -4 #update loop 1 counter
                  addi         a1, zero, 9 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_2_74_0_t:     andi         t1, s0, -181
                  addi         a1, a1, -9 #update loop 0 counter
                  c.beqz       a1, sub_2_74_0_t #branch for loop 0
                  bgeu         s8, s0, sub_2_74_1_t #branch for loop 1
                  slt          s10, s4, t2
                  addi         a0, zero, 5 #init loop 1 counter
                  c.nop
                  c.addi4spn   s0, sp, 976
                  slli         a4, s0, 36
                  addi         s8, zero, 2 #init loop 1 limit
                  sraw         ra, s0, s6
                  c.and        s1, a3
sub_2_69_1_t:     div          t4, tp, s9
                  c.li         t3, -1
                  addi         a0, a0, -3 #update loop 1 counter
                  addi         a3, zero, 3 #init loop 0 counter
                  mulw         s10, gp, a1
                  addi         s9, zero, 3 #init loop 0 limit
sub_2_69_0_t:     mulh         a5, s0, t4
                  addi         a3, a3, -2 #update loop 0 counter
                  divuw        t0, s8, s4
                  bgeu         a3, s9, sub_2_69_0_t #branch for loop 0
                  csrrci       t0, 0x340, 0
                  csrrw        gp, 0x340, sp
                  beq          a0, s8, sub_2_69_1_t #branch for loop 1
                  div          a6, a0, s11
sub_2_29:         jal          t0, 13f
0:                c.j          15f
1:                c.j          6f
2:                jal          ra, 11f
3:                jal          t1, 20f
4:                c.j          24f
5:                c.j          25f
6:                c.j          17f
7:                c.j          23f
8:                c.j          21f
9:                jal          ra, 7b
10:               jal          t1, 14f
11:               c.j          5b
12:               c.j          9b
13:               c.j          22f
14:               jal          ra, 3b
15:               c.j          16f
16:               c.j          12b
17:               c.j          4b
18:               jal          ra, 8b
19:               jal          t0, 1b
20:               c.j          26f
21:               jal          ra, 2b
22:               c.j          18b
23:               c.j          10b
24:               c.j          0b
25:               jal          ra, 19b
26:               c.nop
                  la           t1, region_0+1017 #start load_store_instr_stream_1
                  la           s6, region_1+360 #start load_store_instr_stream_0
                  lbu          s4, 16(t1)
                  lbu          a1, 9(s6)
                  sh           s7, 13(t1)
                  lh           zero, -2(s6)
                  lh           a5, -16(s6)
                  lbu          a6, -5(s6)
                  lbu          s0, -8(t1)
                  lbu          s5, 4(s6)
                  lb           zero, 6(s6)
                  lbu          zero, -22(t1)
                  lbu          s11, 9(s6)
                  lb           a3, 42(t1) #end load_store_instr_stream_1
                  sb           ra, -1(s6)
                  lbu          s1, -1(s6) #end load_store_instr_stream_0
                  la           sp, region_1+1835 #start riscv_load_store_hazard_instr_stream_7
                  srlw         a1, s9, a0
                  lb           s0, -914(sp)
                  lbu          t6, -914(sp)
                  sb           s6, -914(sp)
                  sb           s10, -914(sp)
                  lb           t6, -914(sp)
                  lb           a6, -914(sp)
                  lb           s7, -914(sp)
                  lb           s11, -914(sp)
                  lb           a4, -914(sp)
                  lb           s9, -914(sp)
                  c.or         s1, a3
                  divu         t5, zero, a6
                  lb           s10, -914(sp)
                  lb           s7, -914(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           a4, region_1+848 #start load_store_instr_stream_1
                  la           s10, region_0+170 #start load_store_instr_stream_0
                  lb           s5, -3(a4)
                  lb           t6, 14(a4)
                  lb           t6, 14(s10)
                  lh           s5, -8(s10)
                  sb           s6, -8(s10)
                  lb           s0, -14(a4)
                  sh           t0, 4(s10)
                  sb           s7, 12(a4)
                  sb           s4, 20(s10)
                  lb           a3, -13(a4)
                  sb           t5, -11(a4) #end load_store_instr_stream_1
                  sh           t5, -32(s10)
                  lbu          a0, -25(s10) #end load_store_instr_stream_0
                  la           sp, region_0+183 #start riscv_hazard_instr_stream_1
                  sb           s7, 37(sp)
                  sw           s6, -11(sp)
                  lbu          a1, 114(sp)
                  sh           a7, -49(sp)
                  sb           s6, 6(sp)
                  lw           s2, -59(sp)
                  divw         s6, a1, s1
                  mulhu        s6, s6, a1
                  addi         s6, s2, 1634
                  lbu          s1, 209(sp)
                  remuw        s2, a7, s7
                  lbu          s1, 14(sp)
                  sb           s1, -137(sp)
                  sb           s1, -155(sp)
                  lb           s6, 256(sp)
                  lbu          s1, -8(sp)
                  lb           s7, -152(sp)
                  lwu          a1, 161(sp)
                  sb           a7, 170(sp)
                  sltiu        s6, s1, 1474
                  c.and        a1, s1
                  lhu          s2, 153(sp)
                  remu         a1, a1, a7
                  c.nop
                  mulw         s7, s2, s1
                  sll          s6, a1, s2
                  lhu          s2, -149(sp)
                  lb           s7, 62(sp) #end riscv_hazard_instr_stream_1
                  la           s6, region_0+780 #start load_store_instr_stream_3
                  la           s8, region_0+1785 #start load_store_instr_stream_2
                  la           s4, region_0+51 #start load_store_instr_stream_1
                  la           a5, region_0+1516 #start load_store_instr_stream_0
                  sb           a0, 43(s6)
                  lbu          s7, -16(s8)
                  sb           s3, 7(s6)
                  lh           s11, -5(s4)
                  lbu          t5, -9(a5)
                  lh           t6, 2(a5)
                  lbu          s9, 35(s6)
                  sb           tp, 11(a5)
                  sb           s1, 52(s6)
                  sb           a0, -9(a5)
                  ld           s7, -12(s6)
                  lbu          s10, 5(a5)
                  lb           a7, -4(s4)
                  lb           a3, 5(s4)
                  lb           s10, 14(s4)
                  lbu          a0, -3(a5)
                  lb           zero, 55(s6)
                  lh           t5, 6(a5)
                  lhu          a1, -13(s4)
                  sb           s6, -1(s4)
                  lbu          ra, -5(a5)
                  sb           zero, -12(s8)
                  lbu          a6, 57(s6)
                  sw           t5, -15(s4)
                  lb           t5, -6(s8)
                  sb           s7, -10(s8)
                  sh           a2, -12(s6)
                  sh           s9, -8(s6) #end load_store_instr_stream_3
                  lbu          s1, 13(s4)
                  lb           s0, -2(s4) #end load_store_instr_stream_1
                  lbu          t6, 6(s8) #end load_store_instr_stream_2
                  lb           t3, 5(a5) #end load_store_instr_stream_0
                  la           t0, region_0+1242 #start riscv_load_store_hazard_instr_stream_9
                  lh           t5, -170(t0)
                  lbu          s6, -251(t0)
                  sw           a5, 246(t0)
                  lbu          t6, 246(t0)
                  sll          zero, tp, s7
                  lh           a0, -74(t0)
                  lw           s9, -74(t0)
                  lb           s1, -115(t0)
                  lb           s2, -115(t0)
                  lbu          s3, -115(t0)
                  sb           a7, 101(t0)
                  lbu          s10, -151(t0)
                  sb           a3, -151(t0)
                  slti         a6, a5, -1194
                  sb           zero, -151(t0)
                  sb           a7, -151(t0)
                  lbu          s0, 94(t0)
                  sh           s5, 94(t0)
                  srliw        a1, a2, 25
                  lwu          ra, 94(t0)
                  lhu          gp, 94(t0)
                  lh           s8, 94(t0)
                  sll          a3, a4, tp
                  lb           sp, 94(t0) #end riscv_load_store_hazard_instr_stream_9
                  la           ra, region_1+248 #start riscv_hazard_instr_stream_13
                  c.or         a3, a3
                  sb           gp, 5(ra)
                  sb           s2, 8(ra)
                  lbu          t0, -5(ra)
                  .4byte 0x00100073 # ebreak
                  sb           a3, -1(ra)
                  lbu          s2, -1(ra)
                  srliw        t0, gp, 11
                  sb           s2, 0(ra)
                  sra          s10, t0, s10
                  lbu          s10, -4(ra)
                  slt          a3, s10, gp
                  slli         s10, sp, 50
                  sllw         t0, gp, gp
                  lb           sp, -7(ra)
                  sb           s2, -3(ra)
                  sb           s10, 13(ra)
                  c.or         a3, a3
                  sb           s2, -5(ra)
                  lbu          gp, -3(ra)
                  sll          s10, sp, s10
                  lhu          s2, 12(ra)
                  add          a3, t0, sp
                  srai         s2, sp, 54
                  lbu          gp, -11(ra)
                  lb           gp, -13(ra)
                  fence
                  sw           s10, 0(ra)
                  sb           sp, -9(ra)
                  lbu          s2, -14(ra)
                  sw           s2, 16(ra)
                  lhu          t0, -16(ra)
                  lbu          a3, 12(ra) #end riscv_hazard_instr_stream_13
                  la           sp, region_0+988 #start riscv_load_store_hazard_instr_stream_0
                  slliw        t5, a3, 22
                  sb           tp, -59(sp)
                  sb           a0, -59(sp)
                  mulw         ra, zero, a4
                  lb           t1, -59(sp)
                  sraiw        t5, a5, 6
                  sb           a1, -59(sp)
                  add          zero, zero, t4
                  lb           s11, -59(sp)
                  c.addw       s0, a0
                  sh           s3, -46(sp)
                  lhu          a3, -46(sp)
                  sb           a2, 11(sp)
                  srl          t3, sp, a0
                  lbu          s6, 11(sp)
                  srliw        s4, zero, 20
                  lbu          t1, 11(sp)
                  lbu          s6, 11(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_1+479 #start riscv_hazard_instr_stream_0
                  slti         s6, zero, -337
                  lbu          zero, 670(sp)
                  lhu          s11, 1209(sp)
                  mulh         a4, a0, zero
                  mulw         s6, s0, zero
                  lb           a4, 44(sp)
                  lb           s11, 1186(sp)
                  c.ebreak;c.nop;
                  subw         s0, a0, s11
                  divu         s6, s11, s0
                  srlw         zero, s6, s6
                  csrrs        s0, 0x340, s11
                  lb           zero, 242(sp)
                  sb           zero, 234(sp)
                  lbu          s6, 916(sp)
                  srliw        s11, s6, 26
                  sb           a0, -20(sp)
                  mulw         s11, s0, zero
                  fence
                  csrrc        a4, 0x340, s11
                  mulhu        zero, s11, a4
                  and          s6, zero, a0
                  c.srai       a0, 7
                  sraiw        a0, s0, 6
                  lb           a0, -190(sp)
                  csrrc        a4, 0x340, zero
                  xori         a4, s11, -1699
                  csrrsi       s6, 0x340, 21
                  lhu          zero, 877(sp)
                  .4byte 0x00100073 # ebreak
                  mulw         s11, s6, s11
                  sb           s6, -20(sp)
                  sh           a0, -35(sp)
                  lhu          s0, -121(sp)
                  rem          s0, a4, zero
                  or           zero, zero, s6
                  sh           a0, 699(sp)
                  lh           s0, 787(sp)
                  divu         zero, a0, s6
                  lb           s6, -238(sp)
                  csrrci       s11, 0x340, 28
                  c.sub        a0, a4
                  sllw         s0, s11, a4
                  c.or         s0, a0
                  lbu          s11, -328(sp) #end riscv_hazard_instr_stream_0
                  la           sp, region_1+1038 #start riscv_load_store_hazard_instr_stream_15
                  lbu          s7, -549(sp)
                  c.sub        a4, a4
                  c.addi       t0, 8
                  lbu          a0, -549(sp)
                  addi         s9, a2, -6
                  lbu          t4, 671(sp)
                  c.srai       s1, 28
                  lbu          a5, 671(sp)
                  sb           s0, 671(sp)
                  lbu          t6, 895(sp)
                  lbu          a5, 577(sp)
                  lb           a7, 267(sp)
                  lb           s10, 267(sp)
                  mulhu        t1, a2, t3
                  sb           a3, 267(sp)
                  c.addw       s1, a4
                  srli         s0, ra, 43
                  sb           s11, 267(sp)
                  lbu          t4, 267(sp)
                  sb           s2, 267(sp) #end riscv_load_store_hazard_instr_stream_15
                  la           s5, region_1+902 #start riscv_hazard_instr_stream_7
                  lhu          s6, 158(s5)
                  lb           a4, 76(s5)
                  lb           a4, 86(s5)
                  slti         s0, a4, -1191
                  sh           t0, -60(s5)
                  lb           ra, -67(s5)
                  .4byte 0x00100073 # ebreak
                  sb           s6, 73(s5)
                  nop
                  mulhu        a4, s6, a4
                  lb           s3, -177(s5)
                  srli         s6, a4, 52
                  mulw         ra, a4, s0
                  lb           t0, 7(s5)
                  sh           a4, -148(s5)
                  lb           ra, 42(s5)
                  lb           s3, -80(s5)
                  lb           a4, 239(s5)
                  sb           a4, 173(s5)
                  lbu          a4, -247(s5)
                  sw           ra, -122(s5)
                  c.ebreak;c.nop;
                  lb           ra, -45(s5)
                  remu         s3, ra, s0
                  sraw         s6, ra, a4
                  slti         s3, s3, 904
                  sb           ra, -127(s5)
                  ori          t0, a4, 416
                  slti         t0, t0, -248
                  lbu          s3, 23(s5)
                  lb           t0, -236(s5)
                  lbu          s3, 89(s5)
                  lb           a4, 185(s5)
                  lbu          s0, -183(s5)
                  sb           s3, 239(s5)
                  lb           ra, -215(s5)
                  lw           t0, 38(s5)
                  sb           t0, 227(s5) #end riscv_hazard_instr_stream_7
                  la           sp, region_0+1793 #start riscv_load_store_rand_instr_stream_11
                  lbu          zero, -1464(sp)
                  lb           t6, -1422(sp)
                  lbu          t1, -216(sp)
                  lb           t4, -1110(sp)
                  lbu          t0, -1626(sp)
                  sh           s6, -1599(sp)
                  c.ebreak;c.nop;
                  lbu          a3, -734(sp)
                  sd           sp, 47(sp)
                  lb           s0, 206(sp)
                  lh           ra, -1581(sp)
                  sb           s9, -95(sp)
                  remu         s9, s8, s9
                  c.and        a4, a1
                  c.slli       t1, 23
                  sltu         s7, tp, s6
                  sb           t2, -822(sp)
                  sraiw        t5, t6, 14
                  lbu          a1, 162(sp)
                  sb           t4, -1690(sp)
                  addw         s8, s3, s8
                  sb           sp, -652(sp)
                  divw         a1, a6, a2
                  csrrw        s0, 0x340, t5
                  andi         s7, s7, 966
                  srl          ra, a7, s11
                  sb           t3, -458(sp)
                  ld           a1, -921(sp)
                  lbu          s11, -250(sp)
                  sb           a6, 127(sp)
                  lb           s6, -1762(sp)
                  sb           t3, -498(sp) #end riscv_load_store_rand_instr_stream_11
                  la           s5, region_1+370 #start load_store_instr_stream_0
                  la           a1, region_1+354 #start load_store_instr_stream_1
                  sb           s7, -3(a1)
                  la           t0, region_1+1412 #start load_store_instr_stream_2
                  sb           s2, 102(t0)
                  lw           s8, -44(t0)
                  sh           a6, 8(s5)
                  lbu          s6, -96(t0)
                  sb           s10, -14(s5)
                  lbu          a0, -115(t0)
                  lbu          s2, 1(a1)
                  sh           s9, 204(t0)
                  sb           s4, -9(s5)
                  lb           s7, -231(t0)
                  sb           s5, -1(a1)
                  sb           s10, 77(t0)
                  sb           t2, -7(s5)
                  lb           gp, 15(a1)
                  lbu          t4, 107(t0)
                  lw           a0, 68(t0)
                  lhu          a4, 10(s5)
                  lh           s11, 8(a1) #end load_store_instr_stream_1
                  lb           s9, 1(s5)
                  sb           s3, 12(s5)
                  lbu          s8, -78(t0) #end load_store_instr_stream_2
                  lbu          gp, 7(s5)
                  lw           t4, 10(s5)
                  lbu          a3, -9(s5) #end load_store_instr_stream_0
                  la           t6, region_0+1038 #start load_store_instr_stream_0
                  la           s5, region_1+1188 #start load_store_instr_stream_1
                  lbu          s11, 1(t6)
                  sb           a2, 0(t6)
                  lb           s4, 15(t6)
                  lb           zero, 18(s5)
                  sb           a2, -2(t6)
                  lb           gp, 5(t6)
                  lh           t1, -10(s5)
                  lbu          ra, -35(s5)
                  lbu          t3, -11(t6)
                  lbu          t4, 3(t6)
                  lb           t5, -5(s5)
                  lw           sp, 36(s5)
                  lbu          gp, -9(t6)
                  lbu          a0, 9(s5)
                  lh           s9, -10(t6)
                  sb           s7, -42(s5) #end load_store_instr_stream_1
                  lbu          zero, -13(t6) #end load_store_instr_stream_0
sub_2_21:         jal          t0, 0f
0:                jal          ra, 19f
1:                c.j          3f
2:                c.j          25f
3:                c.j          6f
4:                c.j          10f
5:                jal          a5, 9f
6:                jal          a0, 11f
7:                c.j          13f
8:                c.j          5b
9:                jal          sp, 16f
10:               jal          ra, 26f
11:               c.j          22f
12:               jal          s8, 15f
13:               jal          t1, 1b
14:               jal          a5, 2b
15:               c.j          18f
16:               c.j          4b
17:               c.j          21f
18:               jal          ra, 20f
19:               c.j          23f
20:               c.j          17b
21:               c.j          7b
22:               jal          a0, 24f
23:               c.j          12b
24:               jal          ra, 14b
25:               c.j          8b
26:               mulhsu       a3, s9, s7
                  la           a7, region_1+1330 #start riscv_hazard_instr_stream_14
                  c.li         a0, 1
                  lbu          a0, 37(a7)
                  csrrsi       a3, 0x340, 22
                  sraiw        a3, sp, 22
                  srai         t4, t5, 49
                  c.ebreak;c.nop;
                  sh           sp, 8(a7)
                  srlw         s7, t4, sp
                  lbu          sp, -41(a7)
                  lhu          t5, -12(a7)
                  lb           t4, 9(a7)
                  .4byte 0x00100073 # ebreak
                  c.mv         a0, t4
                  andi         sp, t4, 1336
                  lwu          a3, 6(a7)
                  slti         a3, sp, -122
                  csrrw        s7, 0x340, t4
                  addi         a3, s7, -78
                  lb           s7, -17(a7)
                  sb           a0, 25(a7)
                  c.srai       a3, 13
                  lh           a3, 20(a7)
                  c.andi       a3, 21
                  remu         sp, t4, s7
                  remw         s7, a0, a0
                  xori         t4, a3, 2020
                  addiw        sp, a0, 1794
                  c.and        a0, a3
                  lbu          a0, -44(a7)
                  sraw         t5, sp, s7
                  lh           a3, -24(a7)
                  lbu          t4, -14(a7)
                  fence.i
                  fence
                  sb           s7, -9(a7)
                  subw         s7, sp, a0
                  lbu          s7, -63(a7) #end riscv_hazard_instr_stream_14
                  la           s2, region_1+1612 #start riscv_load_store_hazard_instr_stream_1
                  c.add        s10, s3
                  lhu          a3, 158(s2)
                  c.mv         sp, s6
                  lh           a7, 158(s2)
                  lbu          s4, -185(s2)
                  lb           s3, -185(s2)
                  sb           s5, -185(s2)
                  lbu          t4, -185(s2)
                  srlw         s5, s3, s0
                  lbu          gp, -185(s2)
                  lb           s1, -185(s2)
                  sraiw        t6, s0, 9
                  lb           gp, 256(s2)
                  lh           s7, 256(s2)
                  lbu          a4, 78(s2)
                  lbu          s8, 78(s2) #end riscv_load_store_hazard_instr_stream_1
                  addi         s6, zero, 0 #init loop 1 counter
                  c.lui        gp, 4
                  c.addi       s5, -1
                  sra          t5, t6, a6
                  srl          s0, s1, s2
                  sltiu        a1, t1, 1546
                  srliw        a3, a5, 23
                  c.addw       a0, a0
                  srliw        s9, a2, 2
                  c.or         s1, s1
                  addi         s7, zero, 8 #init loop 1 limit
sub_2_70_1_t:     mulhsu       a0, a5, s0
                  mul          a3, s1, a6
                  sll          s2, s10, s7
                  c.srli       s0, 22
                  addi         s6, s6, 7 #update loop 1 counter
                  addi         a4, zero, 5 #init loop 0 counter
                  andi         a7, gp, -1801
                  srliw        t6, a3, 5
                  mulhsu       a0, s11, s0
                  fence
                  addi         s8, zero, 16 #init loop 0 limit
                  slti         s0, t0, -798
sub_2_70_0_t:     divu         s10, s10, s1
                  addi         a4, a4, 1 #update loop 0 counter
                  bltu         a4, s8, sub_2_70_0_t #branch for loop 0
                  divu         t4, s5, ra
                  srl          a7, s6, t5
                  sraiw        zero, a5, 2
                  auipc        a7, 457234
                  addi         a3, a3, 454
                  blt          s6, s7, sub_2_70_1_t #branch for loop 1
                  divw         a5, s4, a7
sub_2_20:         jal          t0, 0f
0:                jal          t1, 14f
1:                jal          ra, 19f
2:                jal          t1, 18f
3:                jal          t1, 15f
4:                jal          ra, 17f
5:                jal          t1, 10f
6:                c.j          4b
7:                c.j          2b
8:                jal          ra, 11f
9:                c.j          6b
10:               c.j          20f
11:               jal          ra, 23f
12:               c.j          13f
13:               jal          sp, 22f
14:               jal          ra, 8b
15:               c.j          5b
16:               c.j          9b
17:               jal          ra, 24f
18:               c.j          3b
19:               jal          t1, 21f
20:               c.j          16b
21:               jal          ra, 12b
22:               c.j          7b
23:               jal          t1, 1b
24:               addw         a1, zero, a0
                  la           t1, region_0+697 #start load_store_instr_stream_1
                  lbu          s9, -11(t1)
                  la           gp, region_1+573 #start load_store_instr_stream_0
                  sb           s7, -2(t1)
                  lbu          s2, 46(gp)
                  lbu          sp, 38(gp)
                  lb           s9, 7(t1)
                  lwu          zero, 43(gp)
                  sb           a6, -35(gp)
                  lb           a3, -54(gp)
                  lbu          s7, 3(t1)
                  sb           s4, -2(t1)
                  lbu          s1, -45(gp)
                  lb           ra, 4(t1)
                  lb           s2, 10(gp)
                  sb           a4, 12(t1)
                  lb           s3, -13(t1) #end load_store_instr_stream_1
                  sb           a7, 34(gp) #end load_store_instr_stream_0
                  and          zero, a3, a1
                  c.li         a6, 29
                  sraiw        s8, a6, 17
                  srliw        sp, s1, 3
                  c.slli       s8, 30
                  c.li         t1, -1
                  csrrw        a3, 0x340, t6
                  sltu         s1, s3, t4
                  c.add        t4, t4
                  addi         sp, t1, -696
                  c.mv         s8, s3
                  c.xor        s0, a4
                  sltiu        t5, zero, 1500
                  slti         sp, a7, -1343
                  srai         a4, a1, 62
                  remuw        a0, s8, t5
                  xor          a5, a4, sp
                  c.slli       sp, 18
                  c.ebreak;c.nop;
                  c.beqz       s1, 23f
                  and          a7, s7, s3
                  c.nop
                  c.bnez       a4, 38f
23:               addiw        t1, t3, -1228
                  remuw        gp, s0, a5
                  csrrci       a4, 0x340, 0
                  remuw        a5, a5, a6
                  c.mv         t1, ra
                  beq          s4, t4, 48f
                  remuw        a3, t6, t4
                  sll          s8, a7, t4
                  nop
                  c.mv         s7, s4
                  remu         sp, s9, t2
                  andi         sp, t0, -1259
                  c.addiw      a6, 4
                  c.addw       s0, a0
                  divu         s9, t1, s4
38:               c.lui        s10, 4
                  c.and        s0, s0
                  or           s1, a4, tp
                  rem          ra, t1, t5
                  sraw         s7, t0, t5
                  .4byte 0x00100073 # ebreak
                  c.add        t5, sp
                  slt          s11, ra, s5
                  subw         s7, s6, tp
                  andi         s0, s4, -374
48:               sra          zero, s5, t3
                  c.beqz       a0, 51f
                  srli         s11, sp, 7
51:               c.xor        a4, a4
                  c.slli       s3, 6
                  beq          a7, tp, 55f
                  c.addi4spn   a0, sp, 528
55:               c.andi       s1, 27
                  remuw        t3, t3, a5
                  c.mv         a1, tp
                  c.subw       a4, s1
                  csrrc        zero, 0x340, t0
                  remu         t5, t1, tp
                  addiw        s1, zero, -1351
                  slt          s1, a4, s6
                  c.add        s1, s10
                  mulh         a5, t3, s2
                  beq          tp, s1, 85f
                  mulh         s10, a5, s10
                  csrrw        s4, 0x340, t2
                  divuw        t6, a6, zero
                  srlw         a4, sp, s2
                  c.srli       a5, 26
                  ori          ra, gp, 320
                  c.lui        ra, 2
                  c.lui        t1, 9
                  slt          a4, s2, s2
                  srliw        a5, s10, 5
                  sllw         t0, a0, a6
                  c.andi       s0, -1
                  rem          a3, s0, t4
                  c.lui        t3, 3
                  remw         gp, t6, s4
                  c.sub        s0, s0
                  slliw        a6, s11, 16
                  lui          s5, 85614
                  rem          s8, a5, s3
85:               bltu         gp, a1, 103f
                  xor          t6, s11, s1
                  xor          s2, s11, s6
                  c.slli       s2, 26
                  slti         a3, s3, -777
                  c.slli       a1, 25
                  sltiu        s10, tp, -26
                  c.subw       a4, a2
                  c.lui        a7, 2
                  csrrwi       s7, 0x340, 9
                  c.addi4spn   a3, sp, 528
                  and          t1, a3, s0
                  sraiw        s8, s6, 23
                  srli         s10, a4, 59
                  subw         a3, t1, a5
                  remw         a3, a7, t0
                  subw         t1, gp, s7
                  addi         s7, t1, 2020
103:              ori          s5, t0, 378
                  c.addw       a1, s0
                  add          a7, s10, s5
                  sra          sp, zero, sp
                  slti         s2, a4, -1606
                  c.bnez       a0, 111f
                  c.beqz       a4, 113f
                  bge          a3, s4, 124f
111:              xor          s0, t1, tp
                  c.sub        a5, s1
113:              c.beqz       a3, 116f
                  c.li         t5, 11
                  c.addw       s1, a0
116:              c.mv         t5, t5
                  divu         a4, t2, a4
                  srliw        a7, t1, 20
                  mulw         a6, a1, s9
                  sraw         a3, t4, a2
                  slti         s9, s11, -253
                  c.addi4spn   s1, sp, 976
                  beq          t4, gp, 127f
124:              c.ebreak;c.nop;
                  nop
                  c.li         s0, 7
127:              csrrci       t1, 0x340, 8
                  c.slli       s7, 4
                  c.addw       a3, a5
                  c.bnez       a3, 139f
                  csrrwi       sp, 0x340, 19
                  blt          a7, tp, 135f
                  fence
                  c.addi16sp   sp, 48
135:              c.addi4spn   a0, sp, 704
                  slt          t3, a1, a2
                  mulw         t6, s8, s2
                  c.slli       a4, 7
139:              sltiu        a6, s4, -496
                  srai         ra, t6, 38
                  c.li         t3, -1
                  fence.i
                  sub          t6, s7, a1
                  c.srai       s1, 23
                  c.addi16sp   sp, 384
                  sllw         s1, s11, gp
                  bltu         t3, a6, 149f
                  csrrsi       s3, 0x340, 4
149:              remu         a6, sp, tp
                  c.lui        s0, 18
                  mulh         t4, s1, a3
                  sltiu        s4, t1, -665
                  fence
                  remw         s3, a3, a7
                  srl          a3, ra, s1
                  div          s5, s0, s0
                  c.add        ra, s4
                  fence.i
                  c.add        s5, a6
                  la           s0, region_1+1458 #start load_store_instr_stream_1
                  lh           t6, -4(s0)
                  sb           s10, -5(s0)
                  la           s2, region_1+318 #start load_store_instr_stream_0
                  lbu          s9, 9(s0)
                  sb           t2, 1461(s2)
                  lb           a5, 1(s0)
                  lb           s9, -15(s0)
                  sb           s6, 3(s0)
                  lhu          s8, 816(s2)
                  lb           s8, 9(s0)
                  sh           sp, 1046(s2)
                  lhu          sp, 12(s0)
                  sb           s10, 1547(s2)
                  sh           s0, -12(s0) #end load_store_instr_stream_1
                  lb           s11, 573(s2) #end load_store_instr_stream_0
                  blt          tp, t5, 168f
                  bgeu         gp, t1, 168f
                  blt          s3, a1, 168f
                  remu         a3, s11, t1
                  or           t0, a4, s4
                  addw         a7, a4, t5
                  sltu         a6, s6, s0
                  mulhsu       s9, a4, s8
168:              csrrci       t0, 0x340, 0
                  c.and        s0, a4
                  c.slli       a3, 3
                  c.beqz       a1, 174f
                  c.srai       a1, 28
                  sraiw        a4, t2, 6
174:              c.nop
                  c.sub        a1, a4
                  c.srai       a1, 25
                  c.addw       a0, a2
                  c.slli       a7, 10
                  c.ebreak;c.nop;
                  srai         t3, zero, 53
                  divw         s5, t4, sp
                  div          s4, s3, s2
                  c.andi       a3, -1
                  c.subw       a1, a1
                  c.addi       s3, 8
                  c.srli       s0, 28
                  bne          a2, tp, 188f
188:              c.or         a3, a3
                  remu         s3, a7, s8
                  c.srli       a0, 5
                  csrrc        t1, 0x340, a4
                  sll          a0, s6, ra
                  remuw        s5, s8, a7
                  divu         zero, a2, s10
                  slli         s8, s11, 10
                  srlw         s3, s5, s11
                  ori          s9, t3, -719
                  srliw        sp, t5, 17
                  c.srai       a1, 13
                  c.srli       s0, 10
                  or           s7, s1, s0
                  c.and        s0, s0
                  remu         s7, a7, s6
                  slli         s1, s0, 60
                  mulh         ra, s1, t1
                  c.and        a1, a4
                  fence.i
                  srlw         a1, sp, a4
                  c.add        s0, t2
                  slli         a5, t2, 49
                  fence
                  c.sub        a3, a4
                  slliw        a6, t1, 17
                  blt          t2, a2, 217f
                  c.subw       s1, s0
                  c.subw       a1, s1
217:              c.andi       s1, -1
                  divw         a3, s0, a2
                  bne          s0, s1, 221f
                  csrrwi       a6, 0x340, 3
221:              c.ebreak;c.nop;
                  c.beqz       a4, 242f
                  bltu         sp, t5, 230f
                  ori          s2, s6, -197
                  c.addi4spn   a0, sp, 480
                  c.xor        a1, a2
                  mulhsu       s4, s1, s7
                  mulhu        s9, a7, ra
                  c.xor        a1, a2
230:              srlw         s6, s10, t6
                  mulw         t4, a2, s6
                  divu         t1, a0, s6
                  remuw        a6, ra, a0
                  addw         a7, a2, a6
                  c.addiw      t5, -1
                  mulw         s1, t3, s10
                  subw         s8, s2, s0
                  xori         t1, s4, -163
                  srli         t1, tp, 55
                  csrrc        s1, 0x340, s7
                  mulh         s1, s1, s7
242:              div          a7, s1, tp
                  csrrc        s0, 0x340, zero
                  fence
                  .4byte 0x00100073 # ebreak
                  srl          gp, t2, gp
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a5, sp, 640
                  bne          s1, a1, 266f
                  sll          a3, s3, a6
                  bne          a7, s4, 267f
                  srlw         a4, zero, s5
                  bltu         t2, gp, 261f
                  rem          t4, a3, a5
                  fence
                  sra          s3, t5, s3
                  bge          a4, s8, 274f
                  c.and        a3, s0
                  srlw         a1, t4, s9
                  div          sp, t5, s8
261:              and          a0, s6, sp
                  csrrsi       a7, 0x340, 0
                  c.addi       s1, 19
                  and          s0, s3, s11
                  and          t0, gp, t3
266:              slliw        a6, a1, 12
267:              sltu         zero, s10, a7
                  c.bnez       a1, 288f
                  fence
                  c.bnez       a1, 284f
                  bgeu         gp, t3, 273f
                  c.li         s8, 1
273:              mul          s11, s9, s3
274:              beq          a7, ra, 288f
                  sllw         a0, t6, a1
                  divuw        a1, s0, a3
                  srliw        s11, s9, 29
                  c.andi       a4, -1
                  c.sub        a0, a1
                  mulw         t4, gp, s7
                  xori         ra, tp, -606
                  auipc        s1, 1028553
                  divuw        gp, t1, s6
284:              sub          s5, s6, zero
                  slli         a1, s9, 23
                  c.srai       a1, 28
                  rem          s10, s8, s8
288:              sraw         s0, s11, s6
                  subw         sp, s4, tp
                  rem          a7, a1, s2
                  remuw        a5, t5, tp
                  csrrc        s4, 0x340, a1
                  mulhu        zero, a7, t5
                  sraw         s7, a2, a5
                  c.add        a3, tp
                  sllw         s8, a2, t0
                  c.andi       s0, 3
                  c.srli       a4, 12
                  slliw        t1, s2, 19
                  sub          a3, zero, s5
                  c.srli       a3, 12
                  remu         t1, s10, s3
                  c.slli       t0, 25
                  bne          s11, s1, 312f
                  srl          s8, t5, s1
                  csrrc        a0, 0x340, s0
                  or           a5, t1, t4
                  slt          gp, ra, a5
                  add          t6, a1, sp
                  bne          s10, ra, 317f
                  remuw        t5, s8, t6
312:              c.addi       a7, -1
                  slliw        s7, s4, 16
                  c.slli       t6, 30
                  srl          t4, t6, t2
                  bne          s7, t0, 332f
317:              mulw         a3, s5, s7
                  c.addi16sp   sp, -16
                  c.bnez       s0, 335f
                  xor          s9, tp, s4
                  sllw         a6, s4, t4
                  div          ra, t1, s4
                  srai         t1, s11, 22
                  xor          s4, a5, t3
                  beq          a5, t1, 342f
                  c.addiw      a7, 25
                  srl          t1, t6, a1
                  c.subw       a0, a1
                  mulhsu       a7, t5, a0
                  srl          a6, s4, s0
                  c.addi4spn   s0, sp, 928
332:              srai         s6, a4, 40
                  or           zero, s6, tp
                  srli         zero, sp, 9
335:              c.nop
                  c.addiw      t5, -1
                  bltu         ra, a0, 339f
                  c.and        s1, s1
339:              c.andi       s1, -1
                  addw         t1, s1, s11
                  subw         a0, s2, a6
342:              c.addi16sp   sp, -16
                  divu         a7, s1, s5
                  c.mv         t3, t2
                  or           s1, a2, s4
                  mulhu        ra, sp, s3
                  sltiu        s7, t3, -609
                  xori         a5, s2, 1118
                  addw         t0, s9, s9
                  auipc        s1, 984598
                  fence.i
                  c.and        s1, a4
                  subw         s1, a6, gp
                  c.slli       a0, 22
                  div          t3, a0, sp
                  remw         s7, s9, tp
                  c.srli       a5, 12
                  srli         t4, zero, 30
                  sra          s0, s3, gp
                  addi         t4, t5, -349
                  sllw         t0, a7, s6
                  remw         s6, t4, t3
                  nop
                  slli         a6, ra, 20
                  csrrci       ra, 0x340, 31
                  sub          s6, t4, a5
                  srli         s0, s6, 49
                  beq          s8, t3, 377f
                  slt          a7, tp, s11
                  and          t6, t0, a7
                  c.slli       t6, 28
                  xori         a0, t0, 1019
                  csrrwi       s10, 0x340, 21
                  div          t6, a0, s2
                  sll          s3, t1, t1
                  c.sub        a3, a2
377:              blt          s8, gp, 380f
                  c.beqz       s0, 385f
                  divuw        a3, t0, a7
380:              fence
                  sraw         t1, gp, a2
                  divw         s5, t3, t5
                  csrrw        a6, 0x340, tp
                  c.lui        a0, 8
385:              c.ebreak;c.nop;
                  remuw        s2, s6, t6
                  c.and        s1, a1
                  add          a7, a2, a3
                  slli         t0, ra, 63
                  slti         s8, s1, 693
                  mulh         s6, s1, a3
                  sraiw        a7, s4, 1
                  c.ebreak;c.nop;
                  auipc        s0, 732349
                  c.sub        s1, a5
                  andi         s3, a7, 781
                  c.bnez       a0, 417f
                  or           s3, ra, a0
                  sltu         t4, s6, s0
                  slli         s1, t5, 42
                  mulh         ra, tp, t3
                  sll          t0, s3, a2
                  c.nop
                  bne          s5, t1, 407f
                  sltiu        s6, s5, 1254
                  c.nop
407:              c.li         t6, -1
                  c.andi       a0, 31
                  bne          s4, t6, 413f
                  c.subw       a1, a5
                  c.or         a1, a5
                  c.addi       t4, -1
413:              xori         s6, a1, 1237
                  slli         a3, t5, 48
                  c.beqz       s0, 418f
                  fence
417:              c.addi       sp, -1
418:              addw         t4, s0, s5
                  slt          t0, a5, a1
                  beq          s1, t5, 440f
                  srl          sp, s8, s8
                  csrrc        s10, 0x340, t5
                  addi         t6, a6, 1558
                  beq          s5, t0, 426f
                  bltu         t6, s2, 429f
426:              c.li         ra, 21
                  srli         a1, gp, 53
                  c.addi4spn   a3, sp, 448
429:              c.sub        a4, a3
                  c.mv         s0, t4
                  mulh         s8, a0, s1
                  c.andi       s1, -1
                  mulw         s8, t2, a1
                  blt          t6, s2, 454f
                  c.sub        a1, a3
                  mulhsu       s1, tp, s4
                  xor          gp, a3, s7
                  sub          s11, s5, s5
                  mulh         t0, sp, s4
440:              blt          t5, gp, 448f
                  c.and        a3, a1
                  sraiw        s4, s1, 3
                  remu         s5, ra, s1
                  c.add        a7, a1
                  csrrs        s0, 0x340, s11
                  xori         s0, tp, -238
                  sra          s8, a4, a5
448:              c.srli       a5, 25
                  remu         a6, a3, t6
                  bltu         s1, s2, 453f
                  sra          s7, t1, a6
                  add          s8, s8, s10
453:              addi         t0, s5, 664
454:              fence.i
                  c.srai       a4, 22
                  srli         s1, s0, 9
                  srliw        t6, s2, 21
                  sltu         s8, s1, s1
                  csrrs        a7, 0x340, s3
                  divw         s5, s5, t2
                  c.xor        a4, s1
                  div          ra, a6, s9
                  c.andi       s0, -1
                  c.xor        a1, a2
                  auipc        sp, 23619
                  bne          s4, gp, 470f
                  srl          s6, s3, t2
                  c.xor        s1, a0
                  mulh         s11, s11, ra
470:              divw         s9, t6, a3
                  beq          t1, s10, 474f
                  c.add        a6, a4
                  sra          a4, s10, s8
474:              c.ebreak;c.nop;
                  slliw        ra, s6, 12
                  subw         s5, t1, t5
                  addi         s8, zero, 1738
                  c.li         t3, -1
                  c.nop
                  sub          s0, a7, t6
                  mulhu        a0, ra, a6
                  slti         s4, t0, 801
                  .4byte 0x00100073 # ebreak
                  c.or         a4, a3
                  sltu         a7, a6, a0
                  mulhsu       a6, s4, t4
                  c.xor        a5, a3
                  ori          t3, s3, 974
                  mulw         t1, a1, s8
                  c.addi4spn   a4, sp, 736
                  addi         a1, s2, 1009
                  c.addiw      s7, 17
                  c.srai       s1, 25
                  c.addi16sp   sp, 32
                  c.beqz       s0, 496f
496:              srl          a4, s1, a5
                  c.ebreak;c.nop;
                  slliw        s5, a6, 20
                  c.mv         t3, s5
                  c.srli       a1, 7
                  divw         a1, zero, t6
                  bge          s9, s0, 519f
                  remw         s2, a0, ra
                  srlw         a1, a4, t3
                  fence
                  c.sub        a1, a3
                  c.add        s0, s4
                  c.subw       a3, a4
                  c.mv         a3, s6
                  srlw         gp, t5, a6
                  c.addi4spn   s1, sp, 400
                  c.addw       a4, a4
                  auipc        s9, 31161
                  c.srli       s0, 31
                  c.addi4spn   s0, sp, 448
                  csrrs        s0, 0x340, a3
                  auipc        t1, 292532
                  subw         ra, zero, s9
519:              sub          sp, s9, s9
                  srliw        a0, a6, 20
                  blt          a4, s1, 523f
                  sraw         t1, a4, a7
523:              beq          t5, sp, 541f
                  bge          gp, s9, 538f
                  remu         t1, a7, a6
                  xori         zero, tp, -132
                  c.lui        t6, 9
                  csrrc        ra, 0x340, a7
                  srliw        t0, s11, 21
                  mulhu        a0, s2, s5
                  sll          s1, a1, a7
                  mulw         s11, t2, s11
                  mulhu        t6, s8, s11
                  mulhu        sp, a2, s6
                  sltiu        s10, s5, 814
                  srai         a5, a1, 16
                  fence
538:              bne          s8, zero, 544f
                  c.nop
                  addi         ra, t6, -508
541:              addiw        t3, s8, 1212
                  sub          t6, t3, s3
                  auipc        a4, 404074
544:              c.addi16sp   sp, -16
                  rem          a5, a1, tp
                  srlw         a7, tp, gp
                  add          t5, t4, a2
                  ori          a7, a2, 752
                  c.srli       a4, 22
                  slli         sp, s6, 29
                  .4byte 0x00100073 # ebreak
                  mul          s2, ra, s8
                  mulhu        t4, s6, a4
                  fence
                  add          ra, a5, t2
                  or           s0, s11, zero
                  c.addi       s9, -1
                  bgeu         a7, a1, 578f
                  bgeu         sp, a3, 579f
                  c.addw       a1, a2
                  beq          a7, gp, 563f
                  c.slli       a6, 22
563:              remuw        t3, tp, t5
                  beq          s0, s10, 578f
                  andi         s6, s9, 760
                  sll          gp, a7, a4
                  csrrw        s9, 0x340, a1
                  c.addiw      a1, -1
                  div          a1, t5, s10
                  c.srai       a1, 1
                  srlw         t5, a1, t5
                  sraw         a3, s3, a6
                  or           a0, a0, a2
                  c.addi4spn   s0, sp, 1008
                  sll          zero, a3, t3
                  divuw        t0, a1, gp
                  fence
578:              c.addi       a0, 18
579:              andi         gp, s8, -1161
                  c.addw       a5, a4
                  c.andi       a3, -1
                  srai         t0, s5, 26
                  slliw        s11, s4, 8
                  slt          gp, zero, t1
                  blt          a2, tp, 594f
                  csrrw        a5, 0x340, s6
                  mulh         a3, s4, a1
                  mulhsu       s4, a1, t4
                  csrrwi       t5, 0x340, 28
                  sra          s0, s8, s6
                  sll          s11, zero, t1
                  addiw        zero, s10, -1070
                  mulhu        s6, t1, s9
594:              c.lui        gp, 8
                  csrrci       gp, 0x340, 0
                  slliw        s6, s1, 19
                  csrrci       s10, 0x340, 0
                  fence.i
                  nop
                  subw         s0, a6, s7
                  slli         s10, t4, 28
                  divu         a4, t1, zero
                  csrrwi       s9, 0x340, 18
                  c.xor        a5, a3
                  divu         t6, a1, t4
                  div          s11, s10, ra
                  c.mv         s11, t5
                  c.mv         s3, a7
                  div          t5, t0, t0
                  sll          s10, t5, s10
                  remuw        a0, a1, s11
                  c.xor        a0, a3
                  c.beqz       a5, 630f
                  c.lui        a6, 12
                  c.srai       a4, 6
                  c.addi       s2, -1
                  bgeu         s11, s11, 637f
                  c.or         s1, s0
                  csrrwi       s1, 0x340, 21
                  remw         t6, s11, s5
                  lui          s11, 1021682
                  ori          ra, s8, -1345
                  fence.i
                  div          t4, t5, s6
                  addi         a0, s10, 1640
                  slti         s2, a4, 1770
                  csrrs        s8, 0x340, a6
                  divuw        s9, t1, tp
                  ori          sp, s11, 305
630:              xor          t0, s2, s3
                  addw         a1, ra, t2
                  nop
                  mulhsu       a6, s3, a7
                  srl          s5, s7, t4
                  c.li         s7, 29
                  add          s9, s5, s0
637:              nop
                  srlw         ra, tp, s7
                  srli         s11, s7, 34
                  sltu         s11, a6, t4
                  sllw         a7, s4, t2
                  remw         s4, ra, a6
                  c.or         a4, a3
                  divuw        ra, t3, s4
                  bgeu         a2, a3, 647f
                  c.and        s1, a3
647:              c.addi4spn   a4, sp, 736
                  fence
                  xor          t6, s9, a3
                  c.beqz       a5, 666f
                  beq          a2, s5, 657f
                  c.xor        a1, a5
                  c.andi       a0, 9
                  csrrc        s8, 0x340, s10
                  ori          s2, s1, -1857
                  csrrwi       a6, 0x340, 22
657:              xor          zero, t2, a6
                  and          s8, s10, t5
                  slt          s5, a6, a7
                  sub          s2, a5, gp
                  c.and        a5, a2
                  sraw         t1, a1, s9
                  sll          s4, s9, tp
                  c.or         s0, s0
                  divu         t1, a5, zero
666:              c.sub        s1, a3
                  slli         t0, s1, 60
                  c.addw       s0, a3
                  divu         t3, s4, t2
                  csrrc        ra, 0x340, a0
                  lui          a4, 864692
                  slt          s7, t3, gp
                  sra          a6, s8, s9
                  mulhsu       t0, t1, sp
                  c.addi16sp   sp, 336
                  c.mv         s11, s4
                  or           s9, t4, t1
                  sllw         t4, ra, t5
                  nop
                  sraiw        s3, t4, 5
                  c.li         a0, -1
                  srai         s7, s11, 32
                  c.addi       s11, 18
                  sltiu        s6, tp, 929
                  nop
                  sraiw        a5, s7, 10
                  c.beqz       s0, 695f
                  c.beqz       a5, 695f
                  divuw        a6, t5, s9
                  csrrc        s9, 0x340, a6
                  c.addw       a3, a4
                  subw         t3, s9, s10
                  mulh         s7, a0, s5
                  rem          s11, s2, tp
695:              addi         t5, s5, 1722
                  nop
                  c.srli       a3, 16
                  beq          a5, a2, 702f
                  add          t5, a3, s5
                  remuw        a4, s9, a5
                  mulhsu       s0, s11, s0
702:              bne          sp, zero, 722f
                  blt          t0, s8, 706f
                  or           t5, s6, s5
                  c.li         a5, -1
706:              c.addi       sp, 13
                  mulhsu       s4, t3, a4
                  beq          s3, t0, 726f
                  divu         a7, a7, s2
                  csrrci       t5, 0x340, 0
                  sraw         gp, s11, s0
                  remuw        s9, ra, sp
                  rem          t5, a2, ra
                  sub          t4, sp, t0
                  subw         s7, t5, a2
                  c.andi       a5, 28
                  auipc        s0, 131693
                  c.slli       t5, 14
                  c.srli       s1, 21
                  c.li         s8, -1
                  remuw        t3, a1, t5
722:              c.addi       s11, 18
                  addi         t4, s3, 1362
                  mul          s0, a4, zero
                  divuw        s0, a7, t1
726:              auipc        s9, 928399
                  divu         a3, ra, s3
                  la           t3, region_1+453 #start load_store_instr_stream_1
                  sb           t6, -59(t3)
                  la           a5, region_1+1865 #start load_store_instr_stream_2
                  la           t1, region_1+1056 #start load_store_instr_stream_0
                  sb           s6, -80(t3)
                  lb           s6, -2(a5)
                  la           a4, region_1+1757 #start load_store_instr_stream_3
                  la           t0, region_1+793 #start load_store_instr_stream_4
                  sw           s1, -17(t0)
                  sh           t4, 33(t3)
                  sh           s11, -37(t0)
                  sb           gp, 367(t1)
                  lbu          s0, -46(t3)
                  lw           s2, -13(a5)
                  sb           t3, -648(a4)
                  sh           a2, 660(t1)
                  sd           a3, 15(a5)
                  sh           s9, 37(t0)
                  lhu          s8, -1(a5)
                  sw           a6, -129(t3)
                  lh           s1, -11(t0)
                  lhu          s11, -1433(a4)
                  sb           a5, -273(a4)
                  sb           sp, -5(t0)
                  sd           s1, 7(a5)
                  sw           s3, -5(t0)
                  ld           s4, 155(t3)
                  sb           s2, -483(t1)
                  sb           t4, -120(t3)
                  lb           s6, -218(t3)
                  lb           a3, 14(a5)
                  lh           t4, -1(t0)
                  lbu          ra, -48(a4)
                  sb           s3, 742(t1)
                  lbu          s1, -16(a5)
                  lb           t5, -15(a5)
                  lbu          s7, -1448(a4) #end load_store_instr_stream_3
                  sb           s11, 42(t0) #end load_store_instr_stream_4
                  lh           s3, 157(t3) #end load_store_instr_stream_1
                  lwu          s11, 7(a5) #end load_store_instr_stream_2
                  lbu          s1, -763(t1) #end load_store_instr_stream_0
                  sraiw        sp, s9, 13
                  csrrs        t3, 0x340, t3
                  c.subw       a4, a2
                  c.addiw      s6, 10
                  c.lui        s8, 3
                  xor          a3, t2, t2
                  csrrs        t0, 0x340, zero
                  xor          t1, t5, gp
                  c.slli       s7, 12
                  sraiw        s2, t6, 3
                  sllw         a7, t1, s5
                  bge          t0, t0, 742f
                  sraw         s11, a5, t4
                  divw         s10, a7, s3
742:              nop
                  c.addw       a3, a3
                  csrrc        s5, 0x340, s3
                  srai         s1, s10, 37
                  csrrs        t4, 0x340, s3
                  xor          s3, a4, sp
                  blt          s10, a1, 755f
                  bgeu         zero, t2, 752f
                  ori          s5, t3, 1785
                  c.lui        a4, 1
752:              mulhsu       s7, a1, a1
                  sub          t6, t3, s0
                  sllw         s0, s2, t4
755:              bgeu         s3, gp, 775f
                  srai         zero, s8, 38
                  c.xor        a0, s1
                  sra          s10, s7, s5
                  sltiu        ra, t5, 1709
                  srli         t0, a7, 32
                  c.li         s8, 18
                  sraiw        a0, s6, 25
                  srliw        t1, a7, 28
                  rem          s4, s2, tp
                  srl          a3, s1, a6
                  c.sub        a3, a1
                  beq          s8, s11, 775f
                  bne          s4, t0, 770f
                  c.addi4spn   s1, sp, 656
770:              c.ebreak;c.nop;
                  csrrc        s2, 0x340, t6
                  sra          a3, a0, t1
                  csrrsi       a0, 0x340, 0
                  csrrs        s10, 0x340, t3
775:              addiw        t5, s7, -1563
                  csrrs        a1, 0x340, ra
                  subw         s9, a5, s8
                  sltu         t5, zero, s7
                  ori          s3, zero, -1976
                  add          gp, s6, s8
                  la           s0, region_0+64 #start riscv_load_store_rand_instr_stream_10
                  sb           s11, 1865(s0)
                  lbu          a4, 1054(s0)
                  sb           s3, 1257(s0)
                  c.slli       s9, 7
                  addiw        a1, s4, 1588
                  remu         ra, a2, a5
                  lb           a1, 1287(s0)
                  addw         gp, t3, a7
                  csrrsi       t0, 0x340, 21
                  lwu          s4, 688(s0)
                  lhu          t0, 138(s0)
                  lhu          s3, 916(s0)
                  sh           s1, 1370(s0)
                  lb           a1, 1287(s0)
                  c.nop
                  csrrsi       ra, 0x340, 0
                  sb           a1, 713(s0)
                  csrrs        t6, 0x340, s10
                  sra          sp, t5, t5
                  c.addi16sp   sp, -16
                  sh           ra, 1752(s0)
                  lhu          a6, 936(s0)
                  sh           t2, 984(s0)
                  lbu          s8, -62(s0)
                  lb           s8, 547(s0)
                  sb           a1, 1781(s0)
                  csrrwi       s10, 0x340, 26
                  c.and        a3, s1
                  c.nop
                  lbu          a0, 1263(s0) #end riscv_load_store_rand_instr_stream_10
                  bgeu         a6, t1, 785f
                  c.srai       a0, 18
                  or           s7, s5, s0
                  srli         zero, t6, 5
785:              slti         s10, t1, 1922
                  c.addi4spn   a4, sp, 48
                  remuw        s5, a6, a2
                  c.nop
                  srlw         s6, s11, t2
                  sllw         a3, a6, zero
                  addiw        s9, zero, 230
                  sll          a3, tp, s11
                  beq          s11, t2, 807f
                  divw         s7, a6, s10
                  div          s1, t3, s3
                  nop
                  csrrsi       s7, 0x340, 0
                  remw         ra, s8, t1
                  remu         a3, t6, s11
                  divuw        a7, gp, t3
                  bgeu         a3, s1, 804f
                  fence.i
                  c.addw       s0, a5
804:              c.and        s0, a0
                  csrrci       t4, 0x340, 1
                  csrrc        s3, 0x340, sp
807:              lui          a0, 656290
                  csrrsi       zero, 0x340, 5
                  srai         a3, s8, 45
                  sraw         s0, tp, a2
                  c.addi4spn   a4, sp, 272
                  slti         a7, s8, -1565
                  c.subw       a4, a5
                  auipc        t5, 518937
                  or           a3, s10, sp
                  slli         s7, a5, 51
                  slliw        gp, gp, 13
                  csrrs        a3, 0x340, ra
                  c.addiw      s4, -1
                  slt          a1, t6, t0
                  csrrw        t6, 0x340, t4
                  ori          s3, t0, -704
                  add          zero, a7, a4
                  c.ebreak;c.nop;
                  c.nop
                  mulh         sp, gp, a1
                  fence.i
                  c.addw       a4, a1
                  sltu         s7, gp, a6
                  c.srai       a4, 18
                  sltu         t4, a7, zero
                  div          s11, s4, sp
                  mul          t0, t5, s9
                  divuw        s8, t3, s1
                  c.andi       s0, -1
                  sltiu        s10, s3, -254
                  xor          ra, a4, s4
                  remuw        s3, ra, a1
                  c.addw       a1, s0
                  c.bnez       a5, 856f
                  xor          s2, s6, a4
                  nop
                  srlw         zero, gp, s7
                  remu         s9, ra, s4
                  mulhsu       a3, a2, a0
                  beq          s9, a3, 850f
                  c.addiw      s1, -1
                  addi         s4, t2, 1978
                  sltiu        t4, ra, -2026
850:              c.andi       a5, -1
                  divuw        s1, t6, s4
                  mulh         sp, s6, a7
                  c.addiw      a6, 17
                  blt          s9, s11, 855f
855:              auipc        s6, 981703
856:              remuw        t6, t4, t1
                  srli         a6, a1, 52
                  or           t5, a0, s1
                  divu         sp, t6, sp
                  mulh         t1, tp, gp
                  sraw         zero, s3, t2
                  bltu         s7, sp, 865f
                  divw         zero, a0, a2
                  c.addi       a1, -1
865:              remuw        a0, s1, s10
                  add          t5, s5, ra
                  or           a6, s9, s7
                  slt          s0, s6, gp
                  remuw        s8, zero, a5
                  and          s1, a3, zero
                  c.mv         s1, s11
                  mulhsu       t5, a7, ra
                  sraw         a3, t4, s9
                  c.addi16sp   sp, -16
                  c.lui        s10, 11
                  csrrw        s11, 0x340, s6
                  csrrsi       a7, 0x340, 0
                  auipc        t1, 359194
                  remu         s8, t3, s10
                  divuw        s1, s4, s4
                  slliw        s7, s11, 17
                  c.xor        a3, a4
                  srl          a5, s3, a3
                  c.li         ra, 0
                  srai         s11, s9, 37
                  divu         s1, gp, t5
                  bltu         zero, zero, 889f
                  bne          s7, t4, 905f
889:              divuw        ra, s6, t6
                  c.srli       s1, 3
                  c.srai       a3, 12
                  c.lui        a7, 19
                  c.slli       s2, 5
                  sraiw        a3, a3, 4
                  bgeu         a7, ra, 912f
                  auipc        a4, 169087
                  slliw        a1, tp, 28
                  sra          a4, a4, s0
                  divw         s10, t2, s2
                  c.nop
                  lui          s7, 453787
                  addi         t1, t3, -1551
                  c.addi4spn   a1, sp, 336
                  csrrc        a1, 0x340, t2
905:              sraw         a7, s0, a0
                  xor          s6, t1, sp
                  c.slli       t3, 22
                  .4byte 0x00100073 # ebreak
                  nop
                  mulhu        a4, s6, s8
                  c.sub        s1, a4
912:              fence.i
                  div          t6, ra, s6
                  c.addw       s1, a5
                  mulw         t4, t3, t4
                  srai         s10, a2, 0
                  srai         a4, a0, 6
                  remw         s9, t0, s9
                  c.addiw      t6, -1
                  srli         a6, gp, 57
                  sllw         s2, s11, s2
                  sub          a0, s8, a2
                  remuw        gp, zero, s4
                  c.addiw      sp, 3
                  c.addw       a4, s1
                  lui          s11, 228671
                  blt          s9, s1, 929f
                  sub          s11, a1, gp
929:              c.bnez       a1, 945f
                  add          s5, a0, t3
                  .4byte 0x00100073 # ebreak
                  c.addw       a1, a0
                  mulw         a1, t6, s0
                  bltu         s5, t6, 936f
                  c.srli       a4, 29
936:              c.addi       s4, -1
                  add          t1, a6, t1
                  slti         s11, a0, 327
                  c.xor        s0, a5
                  sub          s8, a4, a5
                  bge          a4, s10, 945f
                  srlw         s1, ra, t1
                  csrrwi       s4, 0x340, 7
                  bltu         a5, s6, 962f
945:              sllw         s9, sp, s1
                  fence
                  srl          s5, s0, tp
                  c.srai       s0, 1
                  or           a4, a0, s6
                  sltiu        s4, s2, -101
                  c.srli       s1, 8
                  c.srli       a0, 14
                  .4byte 0x00100073 # ebreak
                  sraiw        s5, t3, 30
                  divw         zero, s2, tp
                  c.sub        a4, s1
                  nop
                  c.subw       s1, a2
                  c.li         s6, 9
                  csrrw        t0, 0x340, s3
                  srliw        a6, t1, 30
962:              sraw         a5, a3, tp
                  c.li         a6, -1
                  c.srai       a4, 6
                  mulw         gp, a7, s4
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  srliw        s9, t3, 17
                  c.nop
sub_2_16:         jal          t0, 0f
0:                jal          t1, 27f
1:                c.j          17f
2:                c.j          21f
3:                c.j          18f
4:                c.j          11f
5:                c.j          8f
6:                jal          t1, 28f
7:                c.j          25f
8:                jal          a7, 2b
9:                jal          ra, 20f
10:               c.j          13f
11:               c.j          10b
12:               c.j          9b
13:               c.j          24f
14:               c.j          1b
15:               c.j          29f
16:               jal          s2, 22f
17:               jal          s3, 15b
18:               c.j          4b
19:               jal          ra, 3b
20:               jal          ra, 23f
21:               c.j          14b
22:               jal          t1, 26f
23:               jal          t0, 5b
24:               c.j          6b
25:               c.j          19b
26:               c.j          12b
27:               jal          t1, 7b
28:               jal          sp, 16b
29:               c.srli       s1, 9
                  c.beqz       a3, 978f
                  mul          a7, s8, s8
                  mulhsu       t6, t6, t6
                  csrrwi       s3, 0x340, 12
                  c.li         s1, -1
                  sllw         a1, t4, zero
                  andi         s7, s8, -1827
                  sll          s0, tp, a6
978:              fence.i
                  c.lui        s10, 10
                  ori          s7, s11, 1106
                  sllw         gp, s5, s3
                  addi         s3, sp, 132
                  c.andi       a3, 22
                  fence.i
                  sll          t1, a2, s7
                  c.xor        s1, a3
                  srl          a3, a2, a3
                  bge          t2, t6, 995f
                  bne          t4, t3, 1009f
                  slliw        a0, s4, 2
                  lui          t1, 326970
                  fence
                  sra          zero, s10, ra
                  c.bnez       a4, 1008f
995:              c.addi       a7, -1
                  c.mv         s11, s11
                  bltu         t3, sp, 1005f
                  xor          s5, s2, t2
                  c.subw       s0, s0
                  c.or         a1, s1
                  addiw        s8, a2, 1965
                  subw         a1, s11, gp
                  lui          zero, 859928
                  c.addw       s0, a3
1005:             sltiu        t5, sp, -554
                  c.addw       a0, a0
                  c.ebreak;c.nop;
1008:             c.or         a0, s0
1009:             c.addw       s1, s0
                  c.bnez       a5, 1012f
                  lui          s3, 340254
1012:             addi         s2, t6, 463
                  csrrwi       t4, 0x340, 30
                  c.sub        a3, s1
                  rem          s4, t0, ra
                  c.addi16sp   sp, -16
                  or           t1, a1, sp
                  sltiu        s7, a5, -1428
                  andi         t4, s4, 185
                  sltiu        a4, tp, 637
                  sub          s4, t4, zero
                  addiw        t1, t2, 884
                  srlw         ra, a3, t5
                  c.xor        s0, a4
                  c.beqz       a4, 1029f
                  lui          s5, 778946
                  fence
                  mul          s4, s8, s9
1029:             subw         t6, t5, a3
                  slliw        s11, zero, 10
                  srai         s6, t1, 31
                  sltu         gp, t5, a7
                  div          s10, t5, t4
                  csrrs        a3, 0x340, s4
                  c.sub        a0, a5
                  c.lui        s10, 15
                  sllw         s9, a0, t4
                  c.addiw      s9, 23
                  c.srai       a5, 22
                  fence
                  c.mv         t0, s7
                  addi         s6, s0, 529
                  rem          s6, a4, s8
                  addiw        s8, t0, 393
                  addi         t6, t0, 810
                  and          s7, s5, a2
                  c.lui        s7, 8
                  c.addi16sp   sp, 128
                  remuw        a7, t5, t5
                  csrrc        s11, 0x340, zero
                  addw         s0, t0, t5
                  c.xor        a3, a3
                  addw         s3, sp, a1
                  c.li         t6, -1
                  ori          s0, a3, 1314
                  sra          t1, a1, t0
                  ori          s10, s3, -1198
                  rem          s7, a4, sp
                  slli         s7, s4, 39
                  div          s3, t5, a2
                  addiw        s11, t5, -1565
                  c.addw       s0, s1
                  remu         s0, s6, a0
                  slti         a5, s7, 1535
                  nop
                  fence.i
                  mulh         t6, t2, s2
                  c.lui        s6, 11
                  c.andi       a3, 4
                  auipc        t1, 391793
                  blt          t3, t2, 1087f
                  add          s10, s5, sp
                  srl          t6, tp, t2
                  c.lui        t6, 16
                  c.srli       s1, 6
                  andi         s2, a1, 1287
                  slti         s7, a4, 1047
                  c.nop
                  bne          ra, s8, 1082f
                  or           gp, a0, s7
                  csrrs        s8, 0x340, t4
1082:             sltu         s0, gp, a6
                  c.and        a3, s0
                  and          a1, s6, s1
                  add          t4, a7, a7
                  beq          a0, t0, 1093f
1087:             mulh         ra, s11, s3
                  slliw        s1, a4, 28
                  c.andi       s0, -1
                  divu         a5, t0, a7
                  srli         t0, s10, 60
                  beq          s4, s2, 1098f
1093:             c.xor        a4, s1
                  bne          a1, zero, 1096f
                  remw         a7, zero, tp
1096:             srlw         s5, s8, s0
                  addi         t6, gp, -2014
1098:             and          s2, t4, zero
                  c.addiw      s11, 25
                  csrrsi       s9, 0x340, 12
                  mul          t6, s1, s7
                  c.or         a4, a5
                  divuw        a7, a0, t3
                  mulw         t1, tp, t0
                  la           a7, region_1+1907 #start riscv_hazard_instr_stream_15
                  lb           t3, -112(a7)
                  csrrwi       t4, 0x340, 16
                  lhu          a5, -251(a7)
                  mulw         gp, t4, sp
                  lhu          sp, 57(a7)
                  lh           sp, -31(a7)
                  lbu          t4, 28(a7)
                  lb           t1, 86(a7)
                  lb           a5, -22(a7)
                  lb           t4, 48(a7)
                  c.nop
                  sraw         t4, t1, gp
                  c.addw       a5, a5
                  lhu          sp, -213(a7)
                  lb           sp, -198(a7)
                  lw           t3, 37(a7)
                  sb           gp, 58(a7)
                  csrrs        t4, 0x340, sp
                  sh           t4, -57(a7)
                  lbu          t3, -207(a7)
                  c.or         a5, a5
                  c.addw       a5, a5
                  sll          a5, sp, t4
                  sb           t4, -16(a7)
                  lb           t4, 34(a7)
                  c.add        gp, t3
                  lb           t1, -204(a7)
                  sb           t4, -165(a7) #end riscv_hazard_instr_stream_15
                  bge          a6, zero, 1125f
                  remu         s6, tp, a0
                  remu         a6, s4, s1
                  or           t0, s0, t3
                  mulhu        t3, gp, a0
                  csrrwi       s9, 0x340, 7
                  c.sub        a0, a4
                  c.lui        t3, 3
                  sllw         a5, sp, t2
                  c.bnez       a1, 1117f
                  c.lui        s3, 2
                  xor          ra, s7, t1
1117:             c.subw       a4, a5
                  c.li         sp, 17
                  rem          gp, s9, t6
                  c.li         s2, -1
                  .4byte 0x00100073 # ebreak
                  divuw        t4, t1, a2
                  sraw         a6, s7, s8
                  xori         s8, t0, -426
1125:             andi         s7, a7, -1579
                  c.mv         s5, t0
                  c.slli       t6, 25
                  mulhsu       sp, s1, s6
                  c.lui        s1, 28
                  c.addi16sp   sp, 32
                  sub          s0, a5, s5
                  beq          a1, t5, 1146f
                  blt          s9, a6, 1136f
                  sub          zero, s4, a5
                  c.lui        s9, 5
1136:             c.or         s1, a0
                  slli         t6, s3, 27
                  c.and        s1, a2
                  divuw        sp, s6, zero
                  mulhu        s5, zero, t6
                  srli         a6, a5, 51
                  fence
                  c.nop
                  c.andi       a5, 12
                  csrrsi       s11, 0x340, 0
1146:             divw         ra, a3, s4
                  sraiw        s0, zero, 9
                  xori         s10, s1, -257
                  divuw        zero, t2, s3
                  bltu         a4, s3, 1159f
                  nop
                  sltiu        s2, s5, 1445
                  c.addi16sp   sp, 432
                  c.srli       s1, 22
                  c.or         s1, a2
                  addi         s5, gp, 1050
                  rem          a7, s11, s0
                  fence.i
1159:             bltu         sp, t5, 1179f
                  c.addi16sp   sp, -16
                  addi         s3, sp, 334
                  fence
                  c.addw       s1, a4
                  sra          t6, a7, t3
                  c.xor        a4, a4
                  csrrci       s5, 0x340, 14
                  mul          t1, t4, s6
                  sltu         s2, tp, a4
                  c.andi       a5, 14
                  sltu         s0, s6, tp
                  csrrwi       s11, 0x340, 27
                  csrrwi       a7, 0x340, 21
                  c.or         a4, a1
                  andi         s9, s2, 1830
                  mulw         t3, s10, a7
                  andi         s8, t5, -383
                  mulhsu       t4, gp, t0
                  slt          sp, a3, a1
1179:             fence.i
                  and          s5, s1, t4
                  subw         a0, a6, a2
                  c.add        a6, t5
                  c.sub        a5, a1
                  bge          tp, a7, 1188f
                  sll          s4, s6, a7
                  c.addw       a5, a0
                  sra          s5, s4, t6
1188:             c.andi       a5, 15
                  mulhu        a1, s8, ra
                  beq          a6, s2, 1193f
                  c.mv         s6, a7
                  c.mv         s0, s8
1193:             c.subw       a5, s0
                  xori         zero, tp, -374
                  mulw         sp, s7, s9
                  slli         a5, s9, 21
                  fence
                  csrrc        s6, 0x340, a6
                  c.subw       a0, a0
                  mulhsu       s6, t5, s9
                  c.addi       s5, 24
                  bne          gp, gp, 1219f
                  bne          t1, s4, 1206f
                  blt          a2, ra, 1205f
1205:             divu         s4, t1, gp
1206:             sub          s5, s1, s10
                  srlw         t4, a4, a2
                  c.nop
                  xori         s4, t4, -2030
                  mul          gp, s2, s2
                  c.bnez       a5, 1231f
                  srli         a4, s8, 27
                  xori         a5, s9, -1960
                  c.addw       a0, a0
                  slliw        a7, a2, 15
                  subw         a5, a2, t1
                  slt          s7, t0, s10
                  rem          a6, s0, a4
1219:             or           gp, t0, s6
                  slli         a1, s8, 27
                  and          t3, tp, s6
                  csrrci       s7, 0x340, 0
                  auipc        s7, 561364
                  bgeu         t3, a6, 1233f
                  divw         a1, a4, tp
                  rem          a6, s1, a0
                  divuw        a6, s11, t3
                  c.and        a4, s0
                  bne          gp, t6, 1236f
                  or           s1, s8, a5
1231:             mulhsu       a4, s10, a0
                  sra          t6, s5, s11
1233:             slliw        s4, s1, 9
                  c.add        a4, t3
                  c.and        a0, a0
1236:             c.nop
                  c.nop
                  andi         s1, s7, 790
                  c.add        a4, s4
                  c.li         a1, 7
                  slti         t1, gp, -212
                  sltiu        a1, s7, -1492
                  addiw        s11, s0, -311
                  c.addw       a0, a1
                  addiw        s3, zero, -1341
                  slli         s8, a3, 42
                  c.srli       s1, 17
                  csrrsi       t0, 0x340, 0
                  divuw        t5, s8, t5
                  remu         s1, s0, s4
                  c.subw       a4, a2
                  c.srai       s0, 23
                  c.srai       a4, 4
                  rem          sp, zero, s8
                  c.or         s0, a0
                  c.srai       s0, 15
                  bgeu         a6, t0, 1277f
                  c.or         s1, a1
                  bltu         s4, t0, 1260f
1260:             c.ebreak;c.nop;
                  srai         a6, s8, 18
                  c.add        t4, s0
                  sll          gp, s3, s10
                  bne          a6, s0, 1272f
                  srli         zero, a1, 44
                  sllw         t4, s4, gp
                  c.slli       a5, 11
                  mul          s7, t6, s2
                  remw         t4, t5, t2
                  slliw        t4, s6, 19
                  sllw         a1, s2, t0
1272:             c.xor        a5, s0
                  bge          s9, s8, 1275f
                  csrrs        t6, 0x340, t4
1275:             srai         sp, a5, 63
                  bltu         s11, s0, 1279f
1277:             subw         s2, s6, t2
                  c.bnez       s0, 1281f
1279:             sltiu        t0, s10, -961
                  nop
1281:             csrrsi       a0, 0x340, 0
                  beq          a3, a4, 1286f
                  c.lui        a5, 30
                  mulhsu       s2, a6, s9
                  slliw        a3, a7, 30
1286:             sra          a5, t3, s8
                  c.sub        a0, a0
                  slli         a6, t5, 3
                  fence.i
                  srlw         s5, s2, a0
                  subw         t6, s4, a4
                  .4byte 0x00100073 # ebreak
                  mul          a4, a7, ra
                  addi         t5, zero, -1030
                  c.li         t4, -1
                  lui          zero, 246731
                  mul          t3, t0, zero
                  c.bnez       a1, 1300f
                  c.li         s0, 5
1300:             mulhsu       s6, gp, t1
                  remuw        s0, a0, a4
                  mul          a1, a3, s6
                  sraw         s2, t5, sp
                  xor          t4, t5, t6
                  c.mv         t5, s7
                  fence
                  srl          a5, zero, t2
                  slliw        gp, ra, 3
                  csrrc        ra, 0x340, s4
                  xori         t5, s6, 506
                  bltu         s9, s3, 1315f
                  c.addi       s4, -1
                  sraiw        s1, a3, 2
                  c.addw       a3, s0
1315:             add          s6, a5, s8
                  remu         t1, zero, s11
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a0, sp, 16
                  lui          s8, 710358
                  or           s2, tp, s2
                  andi         s11, s11, -481
                  ori          sp, s9, -11
                  c.lui        t3, 29
                  fence.i
                  c.li         s4, -1
                  divw         a1, t5, a4
                  srai         a3, sp, 37
                  c.addi4spn   a3, sp, 688
                  xori         s10, t5, 1455
                  c.subw       s1, a5
                  fence
                  add          a0, s10, s1
                  c.nop
                  mulhu        s4, s2, s0
                  c.or         a0, a3
                  srli         s5, a0, 61
                  c.srai       a1, 10
                  c.addi4spn   a4, sp, 384
                  c.li         gp, 20
                  slt          ra, s1, t4
                  c.addiw      a7, -1
                  sub          a1, s1, s5
                  addi         sp, a6, 1733
                  srli         s9, s10, 27
                  srai         s9, t5, 40
                  sraw         s5, s9, a6
                  c.addi16sp   sp, -16
                  xor          s1, t1, zero
                  c.addw       a5, a0
                  addw         s9, zero, t6
                  addw         s0, s8, s6
                  srliw        s1, a0, 28
                  mul          a6, gp, s9
                  csrrwi       a6, 0x340, 25
                  c.li         a4, -1
                  c.srai       a0, 27
                  and          t4, a7, s3
                  lui          a4, 367256
                  c.mv         a0, t6
                  subw         ra, s9, a7
                  remw         t0, s2, t4
                  c.add        a1, t0
                  xori         s10, a6, 1880
                  divuw        s2, zero, t4
                  csrrwi       a7, 0x340, 23
                  slti         s11, a5, -187
                  xor          t3, zero, a0
                  mul          ra, t3, t6
                  andi         s1, t6, 190
                  sll          t0, s1, s3
                  slt          s8, s2, s4
                  c.bnez       a4, 1380f
                  xori         s0, a2, 2016
                  bltu         a3, ra, 1391f
                  c.bnez       a1, 1377f
                  csrrci       a4, 0x340, 31
1377:             beq          a2, a6, 1380f
                  mul          s4, tp, s1
                  slli         s1, t3, 27
1380:             slli         s8, s7, 45
                  c.andi       a0, -1
                  fence
                  slti         a1, s4, 1032
                  csrrs        t0, 0x340, t2
                  c.srai       a5, 10
                  c.lui        a7, 27
                  c.nop
                  c.addi4spn   s1, sp, 544
                  c.andi       a4, -1
                  c.nop
1391:             c.andi       a1, 22
                  c.or         s0, a2
                  sll          s8, s7, a7
                  bgeu         a1, gp, 1396f
                  addiw        a7, t0, 682
1396:             c.mv         s9, t4
                  rem          s11, s7, s1
                  c.beqz       a1, 1418f
                  fence.i
                  remuw        t0, tp, sp
                  c.addw       s0, a3
                  c.or         a5, s0
                  divuw        ra, a2, a4
                  sub          t0, s5, a4
                  slliw        ra, s1, 15
                  mulhu        s3, s10, a7
                  sra          s2, a5, a3
                  mulh         a1, a0, a0
                  and          s9, s0, a6
                  mul          s11, a2, t5
                  beq          s0, ra, 1427f
                  c.addi16sp   sp, 48
                  andi         s9, s11, -788
                  addw         t0, t4, sp
                  c.ebreak;c.nop;
                  sltiu        ra, t2, 445
                  bge          s11, t2, 1431f
1418:             c.or         a3, a4
                  rem          s5, t4, a5
                  srliw        a5, a2, 9
                  beq          t6, t5, 1437f
                  sllw         a7, a6, s8
                  blt          s0, s0, 1443f
                  mul          sp, a0, a3
                  bltu         a0, t3, 1431f
                  divw         t6, t2, a2
1427:             c.slli       s10, 3
                  remu         a0, s9, s7
                  bne          a7, a5, 1443f
                  c.addi16sp   sp, 240
1431:             c.andi       a3, -1
                  csrrw        t6, 0x340, s7
                  c.add        s6, t2
                  remu         t3, t3, a4
                  c.and        a3, a1
                  .4byte 0x00100073 # ebreak
1437:             ori          ra, t0, -1701
                  c.lui        a6, 4
                  fence.i
                  c.bnez       a4, 1443f
                  srli         s10, t2, 57
                  add          s5, a5, a4
1443:             or           a5, a7, sp
                  div          s9, ra, s9
                  c.addw       a3, s1
                  sllw         s4, s5, a1
                  bgeu         a6, s8, 1454f
                  fence.i
                  addw         a4, s10, gp
                  lui          s10, 510632
                  c.add        s6, a4
                  addw         s6, s11, t0
                  c.xor        s1, a3
1454:             slti         a7, a4, -1810
                  and          a6, s3, s10
                  sraiw        s2, s1, 9
                  divw         s2, s6, s11
                  c.mv         a4, tp
                  bge          a4, s9, 1477f
                  csrrc        s5, 0x340, s10
                  sra          s10, tp, a7
                  slt          sp, s3, a4
                  subw         t4, gp, ra
                  and          s11, s3, a3
                  .4byte 0x00100073 # ebreak
                  remuw        s10, s9, t1
                  sll          s3, s1, tp
                  remw         t5, a5, t4
                  bne          a1, zero, 1489f
                  bge          a3, gp, 1473f
                  sll          s2, s10, t6
                  c.mv         s1, s1
1473:             c.addi       a7, -1
                  c.mv         s2, a2
                  srai         s5, s3, 33
                  csrrci       s1, 0x340, 8
1477:             blt          s0, zero, 1494f
                  sraiw        a7, sp, 17
                  lui          a1, 909071
                  lui          a1, 822019
                  c.ebreak;c.nop;
                  c.or         s1, a4
                  ori          s4, s4, -12
                  srliw        s7, t2, 14
                  c.xor        s1, a2
                  sra          ra, s1, s4
                  remu         a7, s3, s0
                  c.addi       a3, -1
1489:             srl          a6, a6, a7
                  sra          a0, s10, a4
                  sltu         t4, t2, gp
                  mul          s1, tp, a3
                  add          s3, gp, a1
1494:             divuw        s9, s5, s6
                  remw         a4, s10, a7
                  mulhsu       ra, gp, a4
                  xori         s6, s4, -252
                  mul          t3, a0, s8
                  sraw         sp, s6, s11
                  slli         s8, t0, 55
                  sraw         s7, s6, a7
                  slliw        s2, t4, 28
                  srai         gp, s11, 5
                  csrrwi       a7, 0x340, 22
                  csrrw        s3, 0x340, s2
                  csrrwi       t5, 0x340, 18
                  csrrc        t4, 0x340, a6
                  remuw        a3, s5, s4
                  mulw         a0, s10, s3
                  .4byte 0x00100073 # ebreak
                  csrrci       s3, 0x340, 0
                  bge          t5, t3, 1516f
                  addw         t1, t0, s5
                  ori          s3, gp, 961
                  divw         a1, ra, a6
1516:             sllw         s6, ra, tp
                  c.and        a4, a2
                  sltiu        s2, s5, 2022
                  c.addi       a5, 15
                  divuw        a6, a5, a2
                  c.sub        s1, s1
                  c.lui        a1, 3
                  c.li         s6, 27
                  mul          s1, t3, t4
                  c.addi       s7, -1
                  c.beqz       a0, 1529f
                  .4byte 0x00100073 # ebreak
                  fence
1529:             auipc        s2, 704754
                  bge          t6, a7, 1544f
                  srli         t6, s8, 43
                  c.sub        s1, a0
                  mulhu        t4, a6, s4
                  addi         a6, s4, -2045
                  c.subw       s1, s1
                  and          t6, t1, s6
                  sraw         s11, a6, zero
                  slt          gp, t3, s8
                  c.slli       s2, 16
                  slt          s9, s6, t5
                  sra          a5, t1, sp
                  andi         a7, s7, -1860
                  or           s5, s1, a2
1544:             c.and        a5, a5
                  sltu         s10, s10, t6
                  srliw        s8, a7, 29
                  beq          s8, s6, 1549f
                  csrrw        s10, 0x340, s0
1549:             slt          t3, s1, s11
                  beq          t2, s10, 1554f
                  add          t5, s8, a4
                  srli         s9, s7, 20
                  div          gp, s0, t6
1554:             mulh         gp, t0, gp
                  sllw         a7, t2, a5
                  csrrwi       a6, 0x340, 24
                  csrrs        s4, 0x340, a1
                  c.mv         s11, a6
                  c.and        a3, a1
                  andi         t3, s7, -1897
                  rem          a0, s5, s2
                  bltu         a1, t2, 1582f
                  mulw         zero, t6, s7
                  csrrw        a7, 0x340, t5
                  c.lui        s8, 1
                  add          a3, a0, zero
                  c.addi4spn   a3, sp, 32
                  sraw         a5, s5, zero
                  ori          zero, t4, -319
                  slli         a7, a0, 25
                  c.beqz       a5, 1591f
                  addw         s11, s9, tp
                  sltu         a7, zero, a6
                  sltu         sp, a6, t2
                  csrrwi       s0, 0x340, 8
                  srli         a1, s3, 62
                  add          s7, a2, s7
                  csrrwi       a1, 0x340, 24
                  bltu         s8, s0, 1586f
                  csrrsi       zero, 0x340, 25
                  srl          a6, sp, s3
1582:             and          t1, sp, s11
                  andi         a6, s1, 1879
                  c.addi16sp   sp, 272
                  sub          t5, s11, s7
1586:             sraw         a5, s3, a7
                  rem          t0, s0, s1
                  remw         s4, gp, t1
                  remw         a0, a2, a3
                  slliw        s0, s8, 11
1591:             bltu         ra, t4, 1607f
                  remw         s0, a6, a6
                  sltu         s5, t2, gp
                  bltu         gp, t4, 1597f
                  auipc        s6, 128674
                  csrrs        s7, 0x340, a1
1597:             c.addiw      s3, -1
                  auipc        a1, 23427
                  sraiw        s3, s3, 4
                  blt          t4, t0, 1608f
                  csrrwi       t4, 0x340, 11
                  xori         s7, s7, 242
                  sub          t3, a7, t3
                  c.addw       s0, a2
                  c.or         a1, a1
                  srlw         a5, t5, t6
1607:             bltu         t0, s0, 1611f
1608:             slli         s5, a0, 44
                  andi         ra, s5, -1205
                  srlw         s7, s2, s0
1611:             nop
                  blt          sp, s8, 1614f
                  sraiw        s4, s9, 15
1614:             slli         s0, s8, 13
                  lui          s8, 754778
                  c.sub        a3, a2
                  srai         t4, s9, 40
                  div          s7, s11, t6
                  c.nop
                  slli         s6, s7, 25
                  ori          gp, a4, -2014
                  c.slli       s1, 23
                  bgeu         s6, zero, 1640f
                  sltiu        a3, s6, 1975
                  csrrci       zero, 0x340, 0
                  srli         t3, s9, 27
                  c.bnez       s0, 1629f
                  c.mv         s11, t5
1629:             c.addw       a0, a3
                  c.beqz       a5, 1631f
1631:             div          sp, a5, s8
                  xori         zero, a1, -891
                  c.or         a4, s1
                  auipc        a3, 22239
                  c.addi4spn   a4, sp, 48
                  c.or         s1, a4
                  subw         a1, a4, a5
                  c.add        a1, a5
                  slti         a3, s6, 336
1640:             bltu         a1, t2, 1657f
                  c.addi16sp   sp, -16
                  c.andi       s1, 20
                  bge          ra, s6, 1645f
                  .4byte 0x00100073 # ebreak
1645:             c.srli       s0, 11
                  blt          s7, zero, 1666f
                  divu         zero, a2, s4
                  csrrs        t6, 0x340, s5
                  ori          t0, t5, 677
                  divw         s0, s8, t2
                  c.or         a0, a5
                  bge          a6, s9, 1655f
                  bge          s4, t1, 1657f
                  c.beqz       a1, 1657f
1655:             c.srai       s0, 31
                  csrrw        zero, 0x340, a2
1657:             srl          s6, s2, t2
                  c.ebreak;c.nop;
                  sllw         t6, s11, tp
                  csrrci       s6, 0x340, 0
                  fence.i
                  c.srai       a1, 24
                  rem          t0, t0, t4
                  div          gp, ra, s9
                  bltu         t0, tp, 1672f
1666:             c.li         s6, 6
                  sub          a0, t4, a0
                  c.li         a1, 29
                  bne          a1, a6, 1677f
                  slt          a3, s9, s1
                  c.slli       a4, 19
1672:             sraw         t1, s6, a5
                  xori         a7, a4, 1749
                  csrrsi       s6, 0x340, 0
                  addi         s4, s2, 779
                  rem          sp, s11, t1
1677:             c.li         s2, -1
                  srlw         s3, a1, s3
                  mulhsu       a3, a6, s0
                  and          ra, tp, a0
                  c.mv         s2, a1
                  blt          a4, a1, 1700f
                  c.ebreak;c.nop;
                  c.addi4spn   s1, sp, 400
                  srlw         s1, gp, t5
                  c.lui        a5, 26
                  blt          a0, tp, 1703f
                  c.sub        a5, a1
                  sraiw        a1, gp, 17
                  c.srai       a4, 1
                  c.or         a4, a3
                  .4byte 0x00100073 # ebreak
                  bge          s11, s6, 1699f
                  bgeu         a0, s9, 1697f
                  bne          t2, a4, 1709f
                  sltiu        s7, t4, -1605
1697:             c.nop
                  divuw        s10, gp, t2
1699:             lui          s5, 756713
1700:             bne          a7, a0, 1709f
                  sltu         t6, a7, gp
                  andi         s2, sp, -1341
1703:             xori         t0, t1, -1330
                  or           gp, t0, s5
                  c.addi16sp   sp, 384
                  remu         t3, gp, t1
                  c.xor        a4, a1
                  bge          s3, a2, 1728f
1709:             c.srli       a1, 22
                  c.nop
                  addiw        t5, s2, -199
                  c.slli       t5, 21
                  c.addiw      t4, -1
                  slli         s5, s2, 57
                  bgeu         s2, t4, 1735f
                  bge          s0, a4, 1718f
                  c.beqz       a5, 1720f
1718:             c.addi       s11, 3
                  xori         a4, s11, 1900
1720:             c.beqz       a1, 1734f
                  sraw         s7, t3, a7
                  xor          a1, s9, t5
                  csrrsi       a1, 0x340, 0
                  remu         a3, s6, s6
                  c.or         a4, a3
                  ori          t4, t0, 979
                  xor          s11, s3, t3
1728:             and          s9, zero, a1
                  mul          gp, a6, a1
                  c.nop
                  c.nop
                  remw         s0, s10, s11
                  c.addi16sp   sp, 80
1734:             lui          t5, 522208
1735:             c.bnez       a4, 1744f
                  bltu         s9, s2, 1756f
                  andi         ra, s3, -867
                  remu         a7, t3, t2
                  remw         s5, s11, t4
                  csrrc        t5, 0x340, s3
                  sltu         s5, sp, s9
                  slt          t1, t4, s2
                  sra          s6, a4, s10
1744:             auipc        t4, 406266
                  beq          tp, t3, 1753f
                  andi         s4, t5, 949
                  remuw        zero, t0, s11
                  remw         t4, tp, sp
                  mul          t3, sp, t4
                  bltu         a0, a1, 1756f
                  div          a7, a0, s9
                  c.slli       t3, 11
1753:             mulhu        s0, s9, s3
                  csrrci       s10, 0x340, 0
                  sll          zero, s9, s11
1756:             csrrsi       ra, 0x340, 18
                  sllw         s2, a5, s4
                  c.or         a1, a2
                  c.lui        a4, 22
                  xori         a7, a2, 1584
                  csrrc        t0, 0x340, sp
                  .4byte 0x00100073 # ebreak
                  mul          a7, gp, a5
                  c.xor        a5, s1
                  add          s5, t4, s1
                  bltu         zero, t2, 1782f
                  csrrsi       gp, 0x340, 0
                  rem          t6, s4, s7
                  addw         t5, s7, s4
                  blt          t0, t2, 1790f
                  addw         a7, s11, t4
                  xori         s10, s2, -1833
                  c.addw       a4, a4
                  and          s1, a5, t4
                  c.subw       s1, a5
                  csrrs        s10, 0x340, t5
                  xori         a6, a4, -101
                  csrrsi       a6, 0x340, 0
                  c.subw       a5, a3
                  c.li         t3, -1
                  divu         a3, a4, s2
1782:             c.addw       s1, a4
                  c.ebreak;c.nop;
                  c.subw       s1, s0
                  subw         s9, a7, s10
                  remu         s4, s8, t0
                  c.nop
                  mulh         s2, s7, gp
                  mulw         ra, s2, a6
1790:             bne          t4, a4, 1794f
                  slliw        s4, t4, 17
                  c.addw       a5, a4
                  add          t3, t6, a3
1794:             add          s3, a1, a7
                  div          s8, ra, ra
                  bge          s5, a2, 1800f
                  c.addi4spn   a3, sp, 528
                  ori          s9, a6, -1208
                  mulh         s1, s8, ra
1800:             sltu         s9, a4, zero
                  div          s1, a7, a1
                  csrrci       gp, 0x340, 10
                  c.xor        a5, s1
                  c.addi       s10, -1
                  addiw        gp, s2, 380
                  csrrw        s8, 0x340, a5
                  srli         t4, s5, 36
                  mulw         s1, s3, a3
                  blt          s0, s0, 1817f
                  auipc        s10, 358665
                  bgeu         a0, a2, 1814f
                  xori         s8, sp, 85
                  sra          s4, a3, a2
1814:             mul          ra, s5, a2
                  sll          s3, a5, s1
                  sub          t1, s9, s1
1817:             c.andi       s0, 6
                  sra          t1, t2, a3
                  and          a7, a6, ra
                  c.srai       s0, 6
                  addi         t3, a0, 500
                  srl          s5, t2, a5
                  csrrw        s5, 0x340, a6
                  csrrwi       s6, 0x340, 19
                  c.add        a5, s11
                  andi         t5, s8, -1344
                  srai         s0, t4, 22
                  sub          s4, t6, s8
                  xor          s11, t3, t2
                  c.and        a4, a3
                  fence
                  sltiu        gp, s9, -223
                  divuw        a0, a2, s5
                  c.mv         sp, t5
                  c.add        t1, ra
                  auipc        a5, 309588
                  subw         s2, t5, s11
                  add          a6, t4, s10
                  rem          t0, t3, s0
                  sra          s9, t4, s11
                  c.xor        a1, a2
                  remuw        t0, t6, s11
                  sllw         a3, s0, s0
                  srli         s2, s10, 58
                  sraiw        t6, a7, 17
                  c.beqz       a3, 1853f
                  mulh         t6, t2, t1
                  bgeu         s4, s9, 1862f
                  mulh         s6, sp, sp
                  c.xor        a3, a1
                  bgeu         s2, a6, 1868f
                  csrrc        t4, 0x340, t6
1853:             sraiw        a7, a1, 10
                  srlw         t1, a3, s6
                  c.subw       a3, a3
                  auipc        t5, 416362
                  add          a3, t3, zero
                  c.subw       s1, a1
                  xor          a7, t2, t2
                  srlw         a1, s9, zero
                  c.nop
1862:             srl          t4, s2, t0
                  sltu         s1, t3, a7
                  csrrw        s0, 0x340, zero
                  .4byte 0x00100073 # ebreak
                  mulhsu       s9, gp, zero
                  csrrw        s7, 0x340, t1
1868:             bgeu         s3, s1, 1875f
                  xori         t1, s2, 1468
                  rem          s2, s6, s11
                  c.mv         a7, t0
                  c.addi16sp   sp, 288
                  xori         a1, s10, -1621
                  srlw         t0, s5, a7
1875:             c.addi4spn   a4, sp, 976
                  c.addiw      a6, -1
                  c.sub        a5, s1
                  beq          s2, s8, 1895f
                  divuw        a0, a7, a1
                  sllw         s2, a5, ra
                  addiw        t6, s10, -1931
                  c.srai       a3, 5
                  c.li         s9, 5
                  mul          t0, a1, ra
                  c.and        s1, s1
                  xori         t4, a5, 504
                  c.and        a4, s1
                  bltu         s1, zero, 1891f
                  bne          zero, s4, 1891f
                  remu         s2, s3, s6
1891:             remw         t4, t6, a7
                  c.addi       t1, -1
                  c.subw       a1, s1
                  c.sub        a1, a2
1895:             or           a0, s6, a7
                  ori          a5, t4, -516
                  la           t1, region_0+1460 #start load_store_instr_stream_1
                  sh           s4, -566(t1)
                  la           a6, region_1+144 #start load_store_instr_stream_0
                  lh           s6, 394(t1)
                  lbu          s6, -7(a6)
                  sh           s9, 16(a6)
                  lb           a5, 11(a6)
                  sb           s0, 8(a6)
                  lbu          ra, -345(t1)
                  lhu          a7, 208(t1)
                  lbu          s7, 1(a6)
                  lh           a4, -926(t1)
                  sb           s5, -1289(t1)
                  sb           ra, 8(a6)
                  lbu          s1, 7(a6)
                  lh           s8, -416(t1)
                  sb           t5, -621(t1) #end load_store_instr_stream_1
                  lb           s6, 13(a6) #end load_store_instr_stream_0
                  addiw        t6, a1, 950
                  addiw        sp, t3, -134
                  c.srli       a3, 17
                  addw         a4, s10, t6
                  c.addw       a1, a3
                  remuw        t4, a5, t4
                  bne          t5, t1, 1904f
1904:             fence.i
                  c.addi4spn   a4, sp, 384
                  mul          t3, s9, s5
                  csrrsi       a1, 0x340, 3
                  sra          ra, t3, a4
                  c.xor        a1, a0
                  sub          s4, t5, t4
                  srli         t5, s8, 32
                  c.sub        s0, a3
                  mulhsu       t6, a5, s11
                  subw         t3, s6, t5
                  mulhu        a0, s1, a6
                  auipc        s5, 245604
                  addw         t5, s7, s7
                  .4byte 0x00100073 # ebreak
                  sub          t3, gp, t1
                  c.xor        s1, s0
                  c.xor        a4, a4
                  c.sub        s0, a0
                  c.add        s8, s3
                  remw         s7, a0, s7
                  c.lui        a3, 27
                  beq          s6, t4, 1930f
                  csrrc        s11, 0x340, s1
                  xori         s11, s2, -1821
                  xori         a3, s6, -1056
1930:             xor          s5, a0, t6
                  csrrci       s10, 0x340, 13
                  or           t1, gp, s7
                  bne          a0, t0, 1936f
                  csrrsi       s3, 0x340, 24
                  divu         s11, t2, s9
1936:             sll          s2, a5, t2
                  fence.i
                  divw         gp, a3, a5
                  rem          a6, s9, tp
                  bltu         a0, t5, 1943f
                  c.addiw      t5, 6
                  slt          ra, a0, s6
1943:             c.xor        a5, s0
                  slli         t3, s11, 49
                  sra          s11, s4, a7
                  c.ebreak;c.nop;
                  c.bnez       a4, 1965f
                  c.xor        a3, a3
                  mulhsu       gp, a4, sp
                  c.add        t5, t1
                  c.srli       a0, 4
                  sllw         t6, a7, s9
                  srli         s6, a7, 39
                  add          a0, s2, t4
                  csrrs        s11, 0x340, s11
                  c.or         a3, a5
                  mulh         s11, s10, t0
                  sltiu        gp, s10, 1118
                  sub          t0, t3, s6
                  subw         t6, gp, sp
                  c.lui        t3, 15
                  or           s8, a2, s4
                  mulh         a6, a3, s9
                  subw         t0, s9, s1
1965:             add          t6, t6, t3
                  csrrsi       t3, 0x340, 9
                  c.andi       a0, 11
                  or           t3, s7, t4
                  remw         s4, zero, ra
                  divw         a1, sp, a3
                  c.li         t0, -1
                  sraw         t6, a6, s1
                  andi         s0, s6, 1588
                  add          t1, a1, s6
                  csrrsi       a5, 0x340, 26
                  beq          a5, t3, 1978f
                  c.subw       a3, a4
1978:             sra          s7, s1, a6
                  remw         a1, a7, a5
                  c.lui        t5, 22
                  slli         a1, s0, 40
                  c.slli       s6, 5
                  xor          s8, s7, s2
                  divuw        s4, a2, t1
                  c.beqz       s0, 2001f
                  srai         s4, t3, 35
                  fence
                  c.addi16sp   sp, 160
                  fence.i
                  bltu         s0, s0, 2010f
                  sltu         s2, s9, ra
                  bne          a7, gp, 1994f
                  div          a6, s11, s5
1994:             c.xor        a3, a4
                  bne          t2, s5, 1996f
1996:             c.addi4spn   a3, sp, 448
                  c.subw       a0, a5
                  c.addi16sp   sp, -16
                  divu         t3, a7, s8
                  remw         sp, s9, a0
2001:             bgeu         s2, s6, 2009f
                  c.addi       s8, -1
                  bge          a7, s1, 2005f
                  mul          s1, t2, a4
2005:             c.add        t3, a7
                  nop
                  or           a0, a3, t5
                  div          s0, s10, s9
2009:             blt          gp, s3, 2013f
2010:             sll          t4, sp, t3
                  fence.i
                  addw         a4, s5, s6
2013:             and          s5, s11, a1
                  c.and        a3, s1
                  mulhsu       a1, a6, a7
                  c.bnez       a0, 2018f
                  add          t1, a1, sp
2018:             csrrw        a7, 0x340, a6
                  c.andi       s0, 29
                  sub          a3, a4, s1
                  srai         a4, gp, 7
                  rem          t6, s7, a5
                  sllw         s3, s0, s9
                  slli         t4, tp, 62
                  addiw        s9, t0, 423
                  c.srli       a3, 18
                  sra          s9, a3, a6
                  la           a5, region_0+1817 #start load_store_instr_stream_0
                  lbu          s2, -56(a5)
                  la           s9, region_0+648 #start load_store_instr_stream_1
                  lhu          zero, 49(a5)
                  sb           s7, -3(s9)
                  lbu          a7, 2(s9)
                  lbu          s6, 3(s9)
                  lb           s5, 56(a5)
                  lb           a4, -10(a5)
                  lbu          s1, 0(s9)
                  lb           s2, -2(a5)
                  sb           gp, -62(a5)
                  sb           gp, 5(s9)
                  sb           a0, -9(s9)
                  lbu          gp, 26(a5)
                  lbu          s6, 40(a5)
                  lbu          s8, -4(s9)
                  lb           a1, 48(a5)
                  lb           zero, 10(s9) #end load_store_instr_stream_1
                  sb           a7, -56(a5) #end load_store_instr_stream_0
                  srli         s3, a3, 43
                  addw         a7, t4, t1
                  c.ebreak;c.nop;
                  slti         t4, s7, 1422
                  c.xor        a1, a0
                  div          s7, s2, zero
                  divw         s7, t6, gp
                  sll          t5, a0, t2
                  or           a7, a4, sp
                  blt          ra, t1, 2039f
                  sltu         t4, a3, t3
2039:             c.ebreak;c.nop;
                  fence
                  c.ebreak;c.nop;
                  c.addw       a3, s0
                  slt          a0, t0, s3
                  addiw        t5, t6, -1280
                  srliw        a4, t4, 5
                  c.addiw      s7, -1
                  subw         s0, s7, gp
                  c.xor        a5, a1
                  c.subw       s1, s0
                  mulhsu       t4, zero, a5
                  lui          s11, 605850
                  csrrwi       gp, 0x340, 5
                  srai         s1, a6, 63
                  bgeu         ra, gp, 2060f
                  c.addi16sp   sp, 464
                  c.addiw      a0, 0
                  csrrci       t0, 0x340, 26
                  lui          a1, 127425
                  beq          s5, a6, 2073f
2060:             c.srli       s1, 2
                  sraiw        t6, s7, 21
                  addi         s1, zero, -8 #init loop 0 counter
                  fence.i
                  c.addi       t4, -1
                  addi         zero, zero, 0 #init loop 0 limit
                  c.subw       a1, a0
sub_2_65_0_t:     auipc        gp, 476850
                  divu         a6, gp, s4
                  addi         s1, s1, 8 #update loop 0 counter
                  csrrs        t0, 0x340, a7
                  srai         a5, a4, 40
                  c.beqz       s1, sub_2_65_0_t #branch for loop 0
                  addw         s2, a3, s11
                  fence.i
                  c.subw       a1, s1
                  sub          t6, a1, s11
                  fence.i
                  xor          s11, s1, tp
                  c.subw       s0, a0
                  csrrci       a7, 0x340, 1
                  c.or         a5, a2
                  bge          tp, t1, 2088f
                  c.add        s5, s9
                  c.subw       s0, a3
2073:             slti         a7, sp, 1761
                  csrrci       s3, 0x340, 0
                  blt          a1, a6, 2077f
                  c.ebreak;c.nop;
2077:             addiw        s10, s2, -917
                  sltu         a5, sp, s9
                  blt          a0, s1, 2083f
                  addiw        s5, s6, 92
                  csrrci       t6, 0x340, 0
                  fence.i
2083:             slliw        a6, a3, 22
                  auipc        t0, 36643
                  sub          a3, s5, a3
                  slli         t6, tp, 35
                  beq          s6, a1, 2107f
2088:             srai         s1, ra, 20
                  srlw         gp, a5, tp
                  rem          s3, s1, a4
                  sllw         a6, t6, a3
                  mul          s3, a0, a5
                  fence.i
                  andi         a0, a0, -1874
                  auipc        s3, 896489
                  auipc        s8, 484012
                  andi         s1, s6, 179
                  c.addi4spn   s0, sp, 640
                  c.srai       a1, 6
                  mul          s1, a2, sp
                  csrrc        s9, 0x340, t5
                  auipc        a3, 220618
                  slliw        t6, t4, 19
                  sraw         s8, zero, s11
                  bgeu         a7, s6, 2112f
                  c.bnez       a3, 2109f
2107:             mulhsu       zero, ra, a5
                  and          t3, s8, gp
2109:             sub          s8, a6, s1
                  c.slli       a0, 21
                  csrrci       zero, 0x340, 25
2112:             c.lui        s2, 19
                  div          t3, t0, a2
                  c.and        a4, a4
                  c.beqz       a1, 2118f
                  slti         t5, zero, 398
                  c.addi4spn   a1, sp, 544
2118:             mulhu        a7, s0, t0
                  blt          s3, s7, 2123f
                  subw         t0, a7, ra
                  divuw        s9, tp, s1
                  c.sub        a0, a3
2123:             c.addiw      ra, 15
                  beq          t4, a2, 2144f
                  rem          t5, zero, a1
                  srliw        s4, s11, 6
                  c.addi16sp   sp, -16
                  remw         t0, s10, s1
                  csrrci       s3, 0x340, 28
                  fence
                  bne          t0, s10, 2134f
                  sraw         gp, s2, a1
                  add          t3, t4, t4
2134:             c.slli       s1, 30
                  c.srli       a4, 26
                  ori          sp, s4, 845
                  c.addi4spn   a0, sp, 496
                  c.ebreak;c.nop;
                  sltiu        gp, a7, 1281
                  or           a1, s10, a6
                  bltu         s1, a7, 2158f
                  c.bnez       a5, 2162f
                  mulh         a1, s4, gp
2144:             c.xor        a5, s0
                  remuw        a0, s2, s3
                  andi         s1, a6, -371
                  mulhu        s3, s11, a0
                  rem          sp, t5, t2
                  bne          s4, s11, 2165f
                  ori          ra, gp, -677
                  srai         s5, s0, 45
                  sraiw        a0, a0, 7
                  c.and        a1, a3
                  c.srli       a4, 12
                  addw         s2, gp, s9
                  or           s4, zero, s3
                  beq          gp, a4, 2177f
2158:             fence.i
                  srliw        a7, sp, 23
                  c.addiw      t1, -1
                  or           a7, a2, t6
2162:             sll          t6, t0, t1
                  c.slli       s9, 10
                  nop
2165:             csrrs        s8, 0x340, sp
                  bne          s4, a3, 2169f
                  bne          s4, s1, 2181f
                  c.srai       s0, 5
2169:             nop
                  c.addi4spn   a4, sp, 496
                  addiw        s1, a0, -1710
                  sub          a5, s4, s4
                  c.srai       a1, 14
                  slliw        t5, s6, 0
                  slti         s1, a3, -2025
                  c.srli       a3, 25
2177:             beq          s7, tp, 2193f
                  csrrci       s1, 0x340, 0
                  add          t5, t4, ra
                  csrrw        s3, 0x340, sp
2181:             csrrs        a5, 0x340, s3
                  ori          t5, a2, -851
                  nop
                  nop
                  fence
                  addiw        a1, t3, -1284
                  c.nop
                  mulhu        s7, t0, tp
                  auipc        s6, 804870
                  andi         a5, gp, -143
                  add          s6, s6, s3
                  sraw         s3, s11, gp
2193:             remu         sp, s5, t1
                  blt          s8, s6, 2201f
                  c.bnez       a1, 2212f
                  remuw        s5, t2, s8
                  srliw        a1, t2, 16
                  .4byte 0x00100073 # ebreak
                  csrrwi       ra, 0x340, 17
                  bgeu         t2, s3, 2208f
2201:             sltiu        zero, s8, 746
                  c.sub        a1, a4
                  slliw        a4, a0, 11
                  divu         a6, sp, s5
                  srlw         s3, zero, t5
                  c.ebreak;c.nop;
                  divu         t3, s3, t6
2208:             or           a5, zero, s0
                  remu         sp, s5, a3
                  bne          t3, ra, 2219f
                  c.xor        s0, a2
2212:             c.slli       gp, 19
                  lui          t0, 114843
                  csrrwi       s3, 0x340, 25
                  xori         s8, s10, 403
                  sltu         t3, s9, t2
                  c.addi16sp   sp, 448
                  c.ebreak;c.nop;
2219:             xori         t0, a5, 16
                  addi         s0, ra, -1191
                  slliw        s7, a5, 19
                  c.nop
                  divuw        t3, a0, a4
                  ori          t0, s2, 790
                  divu         zero, s8, a0
                  csrrwi       s4, 0x340, 24
                  c.xor        a3, a3
                  sub          s0, s11, t6
                  sllw         s6, a4, zero
                  auipc        a5, 261997
                  c.subw       a4, a1
                  sub          a7, s7, s0
                  c.and        a3, a3
                  csrrsi       s2, 0x340, 6
                  srai         t0, s4, 1
                  lui          t5, 977767
                  c.srai       a4, 24
                  ori          s7, s5, 56
                  c.bnez       a1, 2242f
                  srl          s1, s8, s9
                  c.mv         s1, s1
2242:             add          s9, tp, t4
                  blt          s7, t2, 2245f
                  xori         s11, t1, 237
2245:             c.beqz       a4, 2248f
                  blt          a2, s7, 2263f
                  fence.i
2248:             srai         a1, s3, 45
                  c.or         a1, a1
                  subw         s4, s4, t6
                  csrrci       zero, 0x340, 4
                  fence.i
                  add          t0, s9, s6
                  c.addw       a1, a4
                  c.addw       a0, a3
                  c.xor        a5, a1
                  add          gp, a1, a1
                  or           a3, tp, s11
                  xor          s4, ra, t0
                  sllw         s9, s5, tp
                  c.addi16sp   sp, 368
                  c.lui        t0, 8
2263:             mulh         gp, a5, a3
                  mul          a5, a2, a4
                  c.li         a5, 8
                  c.andi       a4, -1
                  blt          s1, s11, 2287f
                  c.or         a3, a3
                  srlw         a1, t0, s9
                  c.addi       t6, -1
                  bge          s0, s6, 2287f
                  c.andi       a5, 8
                  c.srai       a3, 6
                  divu         s7, a3, gp
                  sraiw        t3, a2, 1
                  beq          s4, s8, 2284f
                  beq          s1, s8, 2281f
                  c.addi16sp   sp, -16
                  xor          s7, a7, s4
                  rem          a1, a1, s5
2281:             sub          a1, t5, s10
                  auipc        a1, 267418
                  sraiw        gp, t3, 1
2284:             nop
                  sllw         s7, a7, t3
                  csrrsi       a3, 0x340, 25
2287:             mulhsu       s9, s1, t6
                  c.addw       a3, s0
                  c.beqz       a0, 2291f
                  mul          a4, ra, s10
2291:             andi         a4, t1, 1631
                  c.li         a5, 21
                  c.andi       a1, -1
                  auipc        s11, 463390
                  sltiu        zero, s9, 1416
                  mulhu        s11, a4, t1
                  subw         s5, ra, a4
                  c.addi       ra, 28
                  srl          s5, t4, a7
                  srli         a7, t2, 37
                  remw         ra, s6, s7
                  c.lui        t3, 23
                  divw         s6, s5, s7
                  remu         s9, s0, s9
                  c.lui        t1, 19
                  sllw         a1, s8, a4
                  ori          t4, tp, -1495
                  .4byte 0x00100073 # ebreak
                  c.srai       s0, 21
                  csrrsi       s0, 0x340, 0
                  andi         s5, t0, -1047
                  remw         a0, ra, s7
                  div          t6, s9, sp
                  sltu         a0, s4, gp
                  c.mv         s8, s1
                  c.addi16sp   sp, 368
                  c.srai       a0, 3
                  lui          s5, 1012160
                  remu         s7, s5, s3
                  c.addi4spn   a3, sp, 1008
                  bltu         s0, s0, 2327f
                  c.slli       t5, 20
                  .4byte 0x00100073 # ebreak
                  slti         s8, zero, 755
                  fence
                  remu         t3, a5, a7
2327:             c.nop
                  csrrwi       s2, 0x340, 20
                  remuw        ra, a5, s2
                  sraiw        a0, a3, 22
                  or           a5, t6, t2
                  c.srli       a1, 10
                  srlw         s0, t2, a3
                  remu         s1, s5, t0
                  add          s5, s9, t4
                  mulhsu       a4, t5, a0
                  sraiw        ra, s0, 26
                  csrrwi       s3, 0x340, 29
                  lui          t1, 318945
                  xor          s4, a4, a1
                  .4byte 0x00100073 # ebreak
                  and          a7, s1, a6
                  c.bnez       a1, 2363f
                  c.mv         a3, s9
                  rem          s3, a1, s3
                  c.addw       a4, a2
                  c.or         s0, a1
                  ori          s4, zero, 1962
                  xor          s10, t1, tp
                  sllw         s3, t6, t0
                  c.bnez       a1, 2371f
                  fence
                  c.addi16sp   sp, 416
                  divuw        a7, a3, t0
                  lui          s10, 152439
                  mulh         t3, s0, ra
                  csrrc        s1, 0x340, a6
                  or           a3, s8, zero
                  srl          s2, t0, s11
                  srlw         s5, s0, zero
                  c.ebreak;c.nop;
                  srliw        s5, zero, 14
2363:             lui          t6, 671617
                  add          s6, zero, s3
                  bge          t4, a4, 2369f
                  sllw         s11, s6, s6
                  addw         s4, s9, t6
                  sll          s8, s10, a0
2369:             slti         a1, s5, 1626
                  sltiu        a0, t6, 1386
2371:             divw         s1, s1, s4
                  c.and        a1, a0
                  csrrci       t6, 0x340, 10
                  blt          s9, s2, 2383f
                  sra          s10, t0, s10
                  c.addi16sp   sp, -16
                  fence.i
                  blt          sp, a5, 2398f
                  csrrwi       s11, 0x340, 21
                  srai         s11, t2, 63
                  slt          a3, s0, ra
                  andi         s11, tp, -1189
2383:             csrrw        a0, 0x340, t6
                  sltiu        t5, a0, -1275
                  remw         ra, t2, a3
                  addi         s0, a5, -453
                  csrrc        s4, 0x340, s10
                  sraiw        t5, s7, 8
                  c.lui        gp, 16
                  nop
                  bge          a3, t5, 2398f
                  lui          zero, 417115
                  csrrw        s10, 0x340, a2
                  rem          s2, s9, tp
                  divu         a1, tp, a3
                  sll          t1, a6, ra
                  c.slli       a5, 19
2398:             c.ebreak;c.nop;
                  srl          s10, s11, a2
                  c.beqz       s1, 2403f
                  remw         s6, a7, s0
                  bne          s0, a3, 2406f
2403:             ori          t0, a2, 1457
                  sllw         s7, a2, sp
                  csrrwi       a7, 0x340, 12
2406:             sraw         s6, s3, t1
                  lui          a6, 370583
                  subw         t1, t4, a5
                  sraw         ra, s6, s7
                  c.addi       s6, -1
                  c.and        a3, a4
                  sll          t3, s11, zero
                  sltu         a3, t4, s10
                  srlw         s5, a6, s2
                  divu         a7, t4, t1
                  div          s0, ra, a4
                  c.andi       a1, 4
                  mulhsu       t5, sp, ra
                  c.lui        s1, 25
                  slt          t6, zero, a4
                  c.addiw      s9, 14
                  or           s8, a4, t2
                  xori         a1, s2, 1167
                  c.or         s0, s0
                  c.ebreak;c.nop;
                  c.sub        a1, a4
                  c.addi16sp   sp, -16
                  mulhu        a6, zero, s2
                  andi         a5, s6, 78
                  c.sub        a4, a2
                  sll          zero, tp, s1
                  csrrc        s6, 0x340, a7
                  csrrs        ra, 0x340, a6
                  bne          s6, t3, 2435f
2435:             c.mv         s4, s1
                  or           zero, s7, s1
                  c.addi       a5, 28
                  c.addi4spn   a4, sp, 96
                  c.sub        a3, a4
                  xor          s4, s2, a6
                  bltu         t1, t0, 2455f
                  mul          t4, a2, s3
                  addw         s2, t2, a1
                  c.beqz       a1, 2446f
                  beq          s4, a2, 2447f
2446:             sll          a7, s1, t1
2447:             remw         s11, s10, a4
                  csrrci       a4, 0x340, 0
                  slt          t3, s4, a6
                  csrrc        a6, 0x340, s4
                  addiw        t1, s4, 1250
                  c.mv         gp, a4
                  c.srai       s0, 30
                  divuw        t3, a4, s10
2455:             andi         t1, a4, -1738
                  or           t1, t0, a5
                  c.slli       a1, 10
                  bne          t0, zero, 2475f
                  or           s4, t3, t3
                  c.subw       a1, a2
                  c.addi4spn   a5, sp, 32
                  mulw         s8, s7, s3
                  c.and        a3, a2
                  c.srai       s1, 11
                  sraiw        t0, t5, 5
                  bltu         gp, t6, 2469f
                  srai         a6, s0, 37
                  la           s10, region_0+934 #start load_store_instr_stream_2
                  la           t3, region_0+1061 #start load_store_instr_stream_0
                  la           s3, region_0+1795 #start load_store_instr_stream_1
                  sw           a2, -1(t3)
                  lb           s4, 63(s3)
                  lw           a5, -10(s10)
                  la           s0, region_0+700 #start load_store_instr_stream_3
                  lhu          a6, -31(t3)
                  lb           zero, 709(s0)
                  lbu          s9, -24(s3)
                  lb           sp, -46(s3)
                  lb           s6, -22(t3)
                  lb           a1, -43(s3)
                  lh           s8, -362(s0)
                  lhu          a0, 15(s3)
                  sb           a4, 30(s3)
                  lh           a3, -454(s0)
                  sh           s10, 8(s10)
                  lb           s1, 55(t3)
                  sb           sp, 1(s10)
                  sb           s1, 293(s0)
                  lhu          ra, 37(s3)
                  lh           s4, 260(s0)
                  sb           s11, -9(s10)
                  lb           a6, -60(t3)
                  sb           tp, -17(s3)
                  sb           t0, 13(t3)
                  lbu          a4, -37(s3)
                  sh           a2, 992(s0) #end load_store_instr_stream_3
                  lb           s4, -1(s10)
                  lbu          zero, -16(s10) #end load_store_instr_stream_2
                  sb           s3, 49(t3)
                  lb           s2, 31(s3) #end load_store_instr_stream_1
                  sb           t6, 41(t3) #end load_store_instr_stream_0
                  lui          s1, 184343
2469:             csrrci       s7, 0x340, 29
                  .4byte 0x00100073 # ebreak
                  slt          a6, a3, s9
                  sub          a4, s7, ra
                  addi         s0, s0, 1341
                  c.ebreak;c.nop;
2475:             sra          s4, s6, t3
                  csrrwi       s9, 0x340, 11
                  bgeu         a1, a6, 2485f
                  c.addi       s11, 2
                  beq          s4, ra, 2493f
                  sllw         s7, sp, t3
                  remw         zero, t4, s1
                  la           sp, region_0+1248 #start riscv_load_store_rand_instr_stream_15
                  c.addiw      a4, -1
                  lb           s8, -405(sp)
                  sra          a6, t6, s9
                  lw           a7, -852(sp)
                  c.lui        a4, 23
                  c.srli       a4, 16
                  lbu          t3, -881(sp)
                  c.slli       a3, 1
                  srl          s2, a3, s10
                  c.srai       a4, 30
                  slt          t0, s5, s3
                  lb           a1, -1171(sp)
                  lhu          s7, 642(sp)
                  remw         t5, s1, a7
                  lui          s2, 104138
                  sb           s5, 89(sp)
                  c.and        a4, s0
                  mulw         t1, a6, a4
                  lbu          s11, -199(sp)
                  lb           zero, 161(sp)
                  ori          s4, a2, 1472
                  lb           t3, 593(sp)
                  lb           s6, -1147(sp)
                  sb           t6, 5(sp)
                  lb           t1, 151(sp)
                  mulw         s0, a4, a7
                  c.nop
                  lb           s6, 195(sp)
                  sll          a1, t6, a0
                  lbu          t6, 3(sp)
                  sb           s9, 329(sp)
                  lbu          t5, 362(sp)
                  mulh         s11, a7, a1
                  lbu          s5, 186(sp)
                  lbu          s8, -982(sp)
                  lhu          zero, 376(sp)
                  lbu          s9, -453(sp)
                  c.sub        a1, a0
                  addw         t4, s2, sp
                  c.sub        a5, s0
                  lbu          s2, -513(sp)
                  lbu          gp, 372(sp) #end riscv_load_store_rand_instr_stream_15
                  c.andi       a5, 10
                  slti         s7, zero, 390
                  c.or         a5, s0
2485:             sltu         zero, a6, a6
                  auipc        t1, 964610
                  csrrsi       s10, 0x340, 0
                  srai         s1, a7, 30
                  addi         s4, s10, 1797
                  c.lui        a7, 7
                  subw         ra, s7, a4
                  c.addi4spn   a3, sp, 624
2493:             beq          s8, t2, 2511f
                  srliw        a3, t4, 2
                  remu         t6, a7, t5
                  sra          a0, tp, s3
                  c.addw       a1, a2
                  c.addi4spn   a3, sp, 272
                  addi         ra, s3, -739
                  c.addw       s0, s1
                  mul          a0, t3, tp
                  la           gp, region_0+1602 #start load_store_instr_stream_4
                  la           s1, region_0+1567 #start load_store_instr_stream_2
                  la           s10, region_0+569 #start load_store_instr_stream_0
                  la           s3, region_0+586 #start load_store_instr_stream_3
                  la           s7, region_0+421 #start load_store_instr_stream_1
                  lb           t4, -217(s1)
                  lbu          zero, 12(s1)
                  lb           a6, 235(s3)
                  sw           s2, 137(s1)
                  lb           s8, -33(s10)
                  lb           s8, -126(s3)
                  lbu          a7, 668(s10)
                  lbu          a7, -77(s1)
                  lb           s0, 204(s7)
                  sb           a0, 51(s3)
                  sh           s0, -117(s1)
                  lb           a1, 43(gp)
                  lbu          a0, 1320(s10)
                  sh           t6, -137(s7)
                  sb           s6, 233(gp)
                  lbu          a4, -62(s10)
                  sb           t4, 93(s3)
                  lw           s11, -57(s7)
                  lbu          s9, -56(s1)
                  lb           t4, 187(s7)
                  lb           a4, 93(gp)
                  lbu          a1, 67(gp)
                  lb           a4, 23(s3)
                  lbu          t6, -153(s1)
                  sb           a0, 111(s3)
                  lhu          t5, -30(gp)
                  lbu          t1, -391(s10)
                  sb           sp, -152(s7)
                  sh           s11, -139(s1)
                  lbu          s4, -131(gp)
                  sb           a0, -58(s3)
                  sw           a0, 231(s7)
                  lb           t6, -80(s7)
                  lb           a1, -215(s3)
                  lbu          a6, -256(s7) #end load_store_instr_stream_1
                  lbu          a6, -211(s1) #end load_store_instr_stream_2
                  lb           t5, 90(gp) #end load_store_instr_stream_4
                  lbu          s5, -207(s3) #end load_store_instr_stream_3
                  lb           s9, 228(s10)
                  lb           a3, 50(s10) #end load_store_instr_stream_0
                  c.li         s4, 27
                  c.and        s1, a5
                  beq          tp, s9, 2507f
                  nop
                  c.subw       a5, a5
2507:             auipc        t3, 1030877
                  slti         a3, s2, 219
                  c.add        s1, s7
                  bgeu         a4, a6, 2513f
2511:             mulw         s9, s4, t4
                  fence
2513:             c.bnez       a5, 2520f
                  lui          t1, 531708
                  sltu         s9, sp, s7
                  remw         t3, zero, s2
                  divuw        a0, a2, s2
                  srl          s9, s1, ra
                  srliw        a3, a3, 17
2520:             fence
                  c.ebreak;c.nop;
                  sra          t4, s1, s5
                  sraw         ra, s4, t5
                  c.addi4spn   a3, sp, 544
                  srl          s5, s2, sp
                  c.subw       s0, s1
                  csrrs        a0, 0x340, s4
                  addi         s6, s0, 1521
                  .4byte 0x00100073 # ebreak
                  c.subw       a5, a3
                  addw         s5, t0, zero
                  c.addiw      a0, 14
                  c.addi4spn   a5, sp, 976
                  bgeu         s4, a3, 2550f
                  c.addi       t0, 1
                  and          s4, s8, t5
                  addw         s4, t2, gp
                  addw         t3, s2, s2
                  lui          t0, 179312
                  c.sub        s1, a1
                  c.addiw      t1, 23
                  beq          zero, a6, 2562f
                  sraiw        s5, s2, 2
                  c.addw       a1, a5
                  srli         t6, gp, 40
                  bltu         s11, a6, 2547f
2547:             c.slli       a7, 9
                  c.addi4spn   s0, sp, 752
                  srai         t4, s5, 36
2550:             c.and        a0, a0
                  csrrsi       s11, 0x340, 0
                  slti         ra, a2, -910
                  mulh         s1, a2, a3
                  addi         a6, a4, -207
                  sraw         s10, s3, t3
                  ori          t3, a3, 1091
                  addw         s9, t5, s6
                  c.bnez       a0, 2565f
                  c.add        a1, s4
                  sraiw        sp, s6, 19
                  auipc        sp, 538034
2562:             or           ra, t0, s4
                  div          a6, a5, s5
                  c.subw       s0, s1
2565:             mulw         s3, a1, t4
                  c.addi       t6, 8
                  bne          s8, a7, 2571f
                  sraiw        s8, s5, 18
                  .4byte 0x00100073 # ebreak
                  c.sub        a0, s0
2571:             slti         s9, s4, 389
                  mulw         s8, s1, t1
                  c.addi16sp   sp, -16
                  bge          a0, s7, 2590f
                  c.addi16sp   sp, -16
                  andi         a7, s4, -1141
                  c.add        s0, a3
                  c.beqz       a0, 2598f
                  remu         t3, t1, s9
                  remuw        s6, s10, t0
                  slt          t1, s9, t6
                  fence.i
                  blt          s7, a6, 2603f
                  slt          s10, t0, zero
                  c.and        s0, a3
                  c.slli       t3, 3
                  addw         gp, t6, t1
                  divu         s7, tp, t0
                  srai         a6, a4, 56
2590:             sllw         a1, t1, tp
                  add          s8, t0, s0
                  div          t0, s3, s3
                  c.addi16sp   sp, 320
                  mulhu        s9, s2, s2
                  csrrc        gp, 0x340, s0
                  c.add        a5, a3
                  subw         gp, s1, t4
2598:             xor          gp, ra, t0
                  c.mv         s2, t1
                  div          a1, s10, s7
                  addi         t6, t4, -1655
                  srli         a0, a3, 7
2603:             addw         a7, a5, gp
                  nop
                  add          s3, s5, s11
                  c.sub        a3, a0
                  fence
                  csrrc        t6, 0x340, s2
                  mulh         s4, s6, a4
                  c.bnez       s0, 2613f
                  add          ra, a0, a5
                  csrrs        t0, 0x340, t3
2613:             c.sub        a4, a4
                  srai         a4, a1, 49
                  c.nop
                  slti         t4, a5, -1603
                  srli         t1, s0, 57
                  slli         sp, a4, 55
                  c.addw       a4, a0
                  mulhsu       s10, s7, s10
                  bltu         a3, a6, 2639f
                  sraiw        t0, s0, 13
                  slli         t1, a6, 54
                  remuw        a5, s1, tp
                  andi         a7, a1, -144
                  or           a7, t0, a4
                  csrrc        a5, 0x340, s1
                  sub          s1, t0, tp
                  srlw         a0, s4, a1
                  slli         zero, t4, 1
                  beq          s8, s0, 2645f
                  bne          s7, a2, 2635f
                  rem          a5, s3, t0
                  srlw         t5, a6, t6
2635:             c.subw       s0, a4
                  csrrci       t4, 0x340, 12
                  bltu         gp, a7, 2639f
                  blt          s11, tp, 2654f
2639:             bltu         a5, t4, 2642f
                  sllw         t1, tp, s2
                  and          t5, s1, s7
2642:             bge          zero, a5, 2645f
                  c.ebreak;c.nop;
                  csrrwi       s9, 0x340, 25
2645:             csrrwi       t0, 0x340, 2
                  csrrsi       t4, 0x340, 0
                  c.xor        a3, a5
                  c.xor        a1, a4
                  addiw        t1, s10, -1170
                  slli         s9, a4, 16
                  c.bnez       a1, 2657f
                  bne          s11, a6, 2660f
                  csrrs        a7, 0x340, t4
2654:             remuw        a1, zero, a7
                  fence.i
                  and          t1, t1, s10
2657:             sra          s8, a1, a7
                  sllw         zero, a7, s1
                  addi         sp, s8, 1865
2660:             c.li         t3, 8
                  srliw        a7, a3, 23
                  add          t5, a1, tp
                  c.sub        a3, s1
                  csrrc        s0, 0x340, a6
                  remu         s5, t2, t1
                  c.mv         s3, t5
                  c.srai       s0, 15
                  auipc        zero, 324062
                  blt          s7, s0, 2671f
                  remw         t1, a0, t3
2671:             slliw        a6, s0, 15
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a0, sp, 384
                  fence
                  bge          a4, s4, 2695f
                  c.lui        s11, 31
                  c.subw       a5, a3
                  addw         sp, t0, s5
                  srl          s5, a2, t4
                  ori          ra, t5, 800
                  ori          zero, s10, 1285
                  xori         a4, sp, -2002
                  fence.i
                  csrrsi       s5, 0x340, 14
                  divu         t0, t5, a5
                  sra          t1, s2, sp
                  c.addi       s0, 2
                  .4byte 0x00100073 # ebreak
                  slti         a0, t3, 543
                  bltu         s5, gp, 2704f
                  xori         a6, a1, 1862
                  c.xor        s1, a5
                  bgeu         t4, a4, 2710f
                  auipc        s6, 714809
2695:             c.add        s6, t5
                  bgeu         s7, s6, 2703f
                  sraw         a5, s9, s7
                  csrrs        zero, 0x340, t2
                  c.addi       a3, 31
                  add          a0, a4, ra
                  c.li         gp, -1
                  and          ra, s2, s1
2703:             slt          s7, a3, t6
2704:             blt          t1, s8, 2707f
                  c.beqz       s1, 2714f
                  rem          ra, a6, s7
2707:             c.lui        s3, 22
                  c.addi4spn   a0, sp, 992
                  c.addi4spn   a0, sp, 800
2710:             sltiu        t4, a7, -778
                  sub          t1, s2, s2
                  mulh         t5, s6, s6
                  c.xor        a5, s0
2714:             c.srli       a3, 19
                  c.bnez       a5, 2723f
                  c.subw       a3, a4
                  c.beqz       a0, 2719f
                  sra          a4, s6, s2
2719:             or           s4, s9, sp
                  c.add        a4, s5
                  auipc        gp, 424298
                  lui          gp, 184348
2723:             bne          a7, s7, 2725f
                  remuw        gp, t0, s5
2725:             div          a3, t6, a7
                  c.subw       s0, a3
                  sltu         s2, tp, a7
                  c.addi4spn   a1, sp, 592
                  c.mv         t3, a5
                  slt          s5, s5, t0
                  csrrc        s11, 0x340, sp
                  c.or         a1, s1
                  remu         s2, t4, a6
                  sra          s10, s1, s10
                  sltu         s2, s10, s9
                  addi         zero, a4, -1883
                  c.and        a5, a2
                  auipc        t0, 1795
                  mulw         s1, a2, a6
                  srl          t6, t4, zero
                  c.andi       s1, 10
                  .4byte 0x00100073 # ebreak
                  csrrs        s6, 0x340, t0
                  xori         s10, a5, -331
                  divuw        a0, t4, t2
                  xor          ra, t5, s5
                  addw         s5, s0, t5
                  remw         ra, s4, a5
                  fence.i
                  srl          sp, a6, gp
                  csrrci       t0, 0x340, 27
                  rem          a1, s11, a3
                  blt          t1, a1, 2757f
                  xor          s9, gp, t1
                  xori         a6, s3, -577
                  bne          t3, a5, 2773f
2757:             bge          t4, t0, 2761f
                  addiw        a4, s8, 43
                  srliw        s1, s0, 3
                  srli         t0, a3, 49
2761:             c.addi4spn   a3, sp, 48
                  add          s11, a3, a6
                  and          t3, gp, s7
                  srai         ra, t3, 53
                  c.beqz       a0, 2767f
                  mulh         s8, a4, s0
2767:             beq          t2, tp, 2783f
                  and          s7, t6, t1
                  c.addiw      s6, -1
                  c.andi       a5, -1
                  csrrc        s3, 0x340, s2
                  c.slli       t3, 20
2773:             c.mv         a4, a5
                  divu         a3, t0, s9
                  sllw         a4, s6, s4
                  fence.i
                  divu         s0, a3, a0
                  divu         s5, t1, a4
                  sltiu        a5, s8, 1208
                  sltu         s11, s3, a7
                  nop
                  subw         a1, t6, a7
2783:             slliw        sp, s6, 3
                  fence.i
                  c.addw       s1, a0
                  andi         t5, a0, 1254
                  sraw         s6, t0, t5
                  addw         a1, s9, s11
                  remw         s0, s5, a4
                  mulh         t0, s2, tp
                  sub          s11, a1, s8
                  c.subw       a4, s0
                  c.and        a1, a0
                  csrrwi       s4, 0x340, 30
                  div          gp, t6, a3
                  csrrsi       a1, 0x340, 25
                  div          s9, s5, s10
                  srliw        t3, zero, 8
                  nop
                  fence
                  remw         a5, a4, s1
                  c.slli       s5, 2
                  csrrw        t6, 0x340, gp
                  c.and        a4, a5
                  srai         s6, a0, 2
                  slliw        s4, t3, 24
                  addiw        t4, a0, 12
                  c.addi4spn   s0, sp, 160
                  c.or         a3, s1
                  srliw        s7, s4, 31
                  divu         t0, s2, s3
                  c.lui        ra, 15
                  c.mv         a6, a7
                  nop
                  mulh         s7, gp, s4
                  mulh         a0, a6, t6
                  c.addi16sp   sp, 160
                  mulhsu       s2, s8, s11
                  c.subw       s1, a2
                  c.xor        a0, a4
                  c.srli       a0, 2
                  c.lui        t6, 25
                  bltu         a5, s9, 2840f
                  csrrc        s1, 0x340, a3
                  mulhsu       s0, t6, s9
                  or           t6, tp, t6
                  .4byte 0x00100073 # ebreak
                  and          s10, s10, gp
                  csrrci       s9, 0x340, 16
                  sraw         s9, t2, ra
                  slli         s8, t0, 44
                  beq          s10, s8, 2834f
                  auipc        a3, 568081
2834:             csrrw        t1, 0x340, a3
                  xori         t4, a1, 589
                  sub          t5, s7, s2
                  c.li         sp, 3
                  slliw        a5, gp, 18
                  csrrw        s5, 0x340, gp
2840:             c.add        s8, s2
                  sra          s3, t0, a7
                  srli         t1, s1, 4
                  sub          s4, t0, t4
                  c.beqz       a1, 2858f
                  c.and        a5, a2
                  c.subw       a1, a4
                  c.srai       s1, 13
                  rem          zero, t6, a5
                  mulw         a3, zero, s11
                  and          s7, s4, s4
                  slliw        a6, t4, 4
                  and          a5, s2, a3
                  csrrw        s8, 0x340, s10
                  c.addi4spn   a1, sp, 448
                  mulhsu       s6, a3, sp
                  c.lui        s0, 8
                  c.xor        s0, a5
2858:             csrrs        s1, 0x340, zero
                  bge          gp, s10, 2867f
                  sllw         t5, zero, s11
                  sltiu        s3, a6, -1882
                  addw         a7, s7, t4
                  sra          zero, zero, gp
                  c.subw       a5, a3
                  sra          a0, s11, a3
                  csrrci       a7, 0x340, 0
2867:             c.slli       s8, 24
                  c.addi4spn   a1, sp, 800
                  subw         s3, s8, ra
                  slt          a1, s11, s0
                  addiw        a4, gp, 1297
                  c.li         a1, 31
                  bne          s10, s7, 2893f
                  divuw        s7, s7, t6
                  c.li         t4, 13
                  mulhu        s3, a0, t2
                  rem          a3, t2, a4
                  c.addiw      a4, -1
                  divw         a1, s10, s7
                  c.addi4spn   s0, sp, 784
                  remu         s6, a0, s2
                  c.ebreak;c.nop;
                  srliw        s2, t2, 4
                  remu         s3, sp, t5
                  c.nop
                  sraw         s3, a7, t6
                  c.srai       a4, 10
                  csrrs        s8, 0x340, a1
                  sltiu        s10, s1, -1780
                  mulhu        gp, s0, s8
                  sllw         a4, s9, s6
                  csrrci       t3, 0x340, 0
2893:             c.srai       s0, 21
                  c.mv         s9, t1
                  c.slli       ra, 26
                  sra          s7, a6, s2
                  c.ebreak;c.nop;
                  rem          s6, s3, gp
                  or           s10, s4, t1
                  blt          s10, t6, 2901f
2901:             and          t4, a2, t3
                  .4byte 0x00100073 # ebreak
                  csrrc        a7, 0x340, t0
                  c.srli       a3, 29
                  mulw         t5, t1, s4
                  addw         zero, s0, a0
                  slt          sp, t3, s2
                  slli         t5, ra, 57
                  slli         a0, tp, 2
                  c.addi16sp   sp, -16
                  div          gp, t3, a2
                  c.addi16sp   sp, -16
                  sltiu        s11, t2, -1158
                  mulw         s9, t4, s3
                  mulhu        s0, t3, s9
                  csrrci       s2, 0x340, 5
                  la           t4, region_0+651 #start load_store_instr_stream_1
                  la           s11, region_0+60 #start load_store_instr_stream_2
                  la           s2, region_0+1442 #start load_store_instr_stream_3
                  la           t0, region_0+863 #start load_store_instr_stream_4
                  lb           a4, 364(t4)
                  la           s5, region_0+804 #start load_store_instr_stream_0
                  lhu          s6, 173(t0)
                  sb           t3, 87(s11)
                  ld           t1, 141(t4)
                  lb           a0, 1933(s11)
                  lhu          a0, 92(s5)
                  lb           gp, 17(s2)
                  lbu          a0, -506(t4)
                  lbu          a7, 1190(t4)
                  sb           a0, 584(t4)
                  sb           t2, 61(s2)
                  lh           t6, 256(s11)
                  lbu          ra, 62(s2)
                  lbu          a0, -207(s5)
                  lh           a4, 95(t0)
                  sb           s8, 1014(s11)
                  lb           s0, -112(t0)
                  sh           sp, 1586(s11)
                  sb           s11, -642(t4)
                  lb           gp, -119(s5)
                  sw           s10, 1113(t4)
                  sh           s6, 1398(s11)
                  lhu          s8, 74(s5)
                  lbu          t6, 209(s2)
                  lbu          t5, -263(t4)
                  lhu          a4, 57(t0)
                  sb           s8, 750(t4)
                  lb           t3, -47(s2)
                  lbu          s0, -3(s5)
                  lhu          s7, 1120(s11)
                  sb           t0, 177(s2)
                  sb           t3, -2(t0)
                  lb           s4, 7(s5)
                  lbu          a3, -31(s2)
                  sb           t3, 232(t0)
                  sb           tp, 63(s2)
                  lbu          t5, -139(s2)
                  lb           s4, 138(t0)
                  sd           t3, 1(t0)
                  lb           s4, -70(t4) #end load_store_instr_stream_1
                  lbu          a6, -221(t0) #end load_store_instr_stream_4
                  sb           s9, 181(s2) #end load_store_instr_stream_3
                  sb           t1, 771(s11) #end load_store_instr_stream_2
                  lhu          a1, 124(s5) #end load_store_instr_stream_0
                  bltu         t5, s8, 2920f
                  c.subw       s0, a2
                  slliw        t4, ra, 7
2920:             sra          s3, s1, s6
                  sltiu        s0, s4, -1572
                  remuw        s4, t5, t1
                  mulw         a0, a2, a1
                  add          s4, s8, tp
                  mulh         s8, tp, zero
                  divw         gp, s11, t5
                  divu         t5, zero, t5
                  c.srli       s1, 1
                  sltu         t6, t1, s8
                  c.xor        a0, a5
                  c.addi16sp   sp, -16
                  divuw        a0, a4, a2
                  subw         t6, a5, s10
                  bge          s2, sp, 2952f
                  sraw         gp, a2, a3
                  xor          s11, a0, s8
                  and          ra, ra, a3
                  srli         t1, sp, 32
                  sra          a3, s10, a4
                  div          a6, tp, s4
                  sra          s4, s6, s11
                  remw         t5, a6, a6
                  remu         a1, s10, t0
                  c.lui        s2, 2
                  slli         a7, a0, 59
                  c.addw       s1, a3
                  slliw        gp, a1, 22
                  beq          a4, t4, 2956f
                  c.addi16sp   sp, 224
                  rem          s8, a6, t6
                  ori          a5, a6, -1849
2952:             csrrwi       s4, 0x340, 30
                  csrrci       zero, 0x340, 13
                  remu         zero, sp, a0
                  mulh         s8, tp, s6
2956:             srai         a4, a4, 55
                  slli         s11, s2, 33
                  rem          s7, ra, t5
                  mulh         ra, s6, t1
                  divuw        a6, a6, t1
                  c.add        s9, a4
                  remu         t6, zero, a7
                  remw         a6, a3, a4
                  bgeu         t6, a2, 2968f
                  c.andi       a5, 2
                  c.bnez       a0, 2982f
                  or           t0, s9, s10
2968:             slt          s11, ra, a0
                  srai         s2, ra, 50
                  subw         t1, s4, tp
                  remw         t6, tp, a5
                  beq          a4, s11, 2976f
                  fence.i
                  c.xor        s1, a0
                  c.ebreak;c.nop;
2976:             c.xor        a3, a2
                  blt          t6, a1, 2997f
                  ori          s3, t2, 79
                  srl          s0, t6, s0
                  slli         s2, gp, 48
                  mulw         t0, ra, a1
2982:             sll          t0, a7, t0
                  c.mv         s0, s7
                  sltiu        a0, s8, 793
                  slt          s11, sp, t3
                  fence
                  c.addi16sp   sp, 160
                  addw         s5, a2, s8
                  c.addi16sp   sp, -16
                  sltu         a5, a4, t2
                  .4byte 0x00100073 # ebreak
                  c.addi       a3, -1
                  csrrw        t0, 0x340, t5
                  sra          s1, t1, s6
                  c.add        s0, t2
                  addw         a6, sp, s9
2997:             fence
                  csrrsi       a5, 0x340, 16
                  ori          t4, s9, -212
                  mul          t0, s4, t4
                  srlw         ra, t3, a0
                  c.lui        t0, 3
                  sraiw        a4, t0, 15
                  srlw         s0, s4, a7
                  srlw         s7, a7, a0
                  mulhu        t3, a4, t0
                  or           a0, a1, s0
                  csrrci       a5, 0x340, 0
                  mulhu        s10, zero, zero
                  c.or         a4, a2
                  lui          t6, 249967
                  rem          zero, sp, s3
                  c.li         t1, -1
                  sll          s9, gp, s9
                  sra          s9, a1, t4
                  fence
                  fence.i
                  slti         t3, s10, 621
                  add          s1, t1, a0
                  slt          a3, t5, tp
                  mulw         s11, s9, t3
                  bge          s9, s8, 3036f
                  c.beqz       a0, 3027f
                  nop
                  mulw         zero, t4, a6
                  div          a3, s11, a2
3027:             remu         gp, s7, zero
                  sub          a5, tp, s7
                  slliw        a0, a0, 17
                  c.beqz       a5, 3037f
                  srai         a3, a0, 41
                  mulhu        sp, s5, s8
                  blt          s4, s2, 3050f
                  slti         sp, t4, -452
                  c.subw       s1, s0
3036:             c.and        a3, a1
3037:             slli         s0, t4, 63
                  .4byte 0x00100073 # ebreak
                  srli         s5, t3, 25
                  c.lui        a7, 1
                  c.add        s0, a2
                  srl          t5, ra, s4
                  c.srai       a4, 3
                  blt          gp, a5, 3047f
                  bltu         zero, s1, 3054f
                  srliw        s5, a5, 14
3047:             xor          s1, a2, a5
                  addw         ra, t6, sp
                  slliw        s5, t6, 2
3050:             csrrsi       t3, 0x340, 0
                  mulw         a1, s1, zero
                  c.add        sp, a0
                  csrrc        gp, 0x340, s7
3054:             addw         a0, t2, s1
                  sub          s8, a5, s8
                  c.li         a6, 11
                  srliw        a4, t6, 2
                  c.and        s0, a4
                  c.and        s1, a0
                  c.addi16sp   sp, 112
                  c.subw       s0, a5
                  c.nop
                  sltiu        t1, s6, 490
                  c.andi       s0, 22
                  .4byte 0x00100073 # ebreak
                  divw         gp, t6, t4
                  srlw         s9, s11, s9
                  csrrwi       ra, 0x340, 20
                  and          s8, a0, a4
                  rem          t4, a0, s8
                  c.srai       a5, 22
                  c.addi16sp   sp, -16
                  beq          t2, a4, 3075f
                  and          s5, tp, s10
3075:             slliw        s10, t1, 25
                  c.addiw      sp, 9
                  c.li         s7, 10
                  mulhu        t3, t4, t0
                  lui          s0, 922408
                  sll          gp, s2, t0
                  c.addi4spn   a0, sp, 896
                  bltu         a0, s10, 3088f
                  xor          sp, t4, s6
                  slliw        t4, s11, 10
                  mulhu        a0, a2, a5
                  xori         s6, s0, -2037
                  bne          t3, a6, 3090f
3088:             csrrc        gp, 0x340, ra
                  c.addiw      s5, 22
3090:             fence.i
                  slliw        s3, s5, 14
                  c.ebreak;c.nop;
                  csrrsi       a4, 0x340, 14
                  xor          s9, t5, t6
                  divuw        gp, gp, t2
                  c.li         gp, 31
                  c.subw       s0, s1
                  csrrci       a6, 0x340, 14
                  nop
                  divu         s10, a5, a6
                  c.addi       a3, -1
                  sll          a7, a7, s1
                  sraw         t3, t1, a0
                  c.mv         s9, a5
                  mulhsu       t1, t6, a2
                  c.addw       a4, s1
                  blt          a6, t6, 3127f
                  xori         a3, s8, -695
                  csrrs        a0, 0x340, a4
                  c.lui        s5, 23
                  sub          t1, s8, a4
                  c.bnez       a3, 3132f
                  fence
                  fence
                  lui          sp, 301648
                  c.subw       a5, a3
                  c.ebreak;c.nop;
                  sub          a3, s1, gp
                  sraw         s11, s0, s6
                  c.addi4spn   a5, sp, 560
                  csrrsi       gp, 0x340, 15
                  or           t5, a6, a6
                  c.mv         s5, t6
                  lui          a1, 884023
                  slti         t6, sp, 1039
                  c.xor        s1, a1
3127:             c.addiw      s2, -1
                  blt          s0, sp, 3135f
                  addw         a3, zero, a2
                  div          t1, ra, t4
                  c.mv         a6, a6
3132:             remu         s8, gp, a7
                  c.nop
                  srli         a5, ra, 54
3135:             addiw        sp, a3, -176
                  c.mv         a4, t1
                  nop
                  blt          a6, a5, 3141f
                  c.beqz       a3, 3142f
                  subw         s7, s1, s2
3141:             srlw         s8, a5, t0
3142:             c.add        s2, s3
                  or           t4, a0, t3
                  subw         t3, ra, s2
                  c.ebreak;c.nop;
                  remuw        ra, s9, ra
                  xor          s1, t1, s1
                  fence
                  srai         s9, s11, 26
                  divw         sp, t4, gp
                  slti         a1, s3, 53
                  c.andi       a1, -1
                  divu         t3, s11, s11
                  c.addw       a0, a3
                  c.addi4spn   a5, sp, 912
                  addi         t0, s2, -243
                  srliw        sp, a3, 14
                  c.and        a1, a3
                  div          s10, t2, tp
                  c.add        t0, a1
                  .4byte 0x00100073 # ebreak
                  c.lui        t4, 18
                  sllw         t1, gp, a6
                  addi         a5, t2, -36
                  c.addw       a0, a3
                  c.addw       s0, a4
                  remw         sp, a0, s3
                  c.addi4spn   a3, sp, 240
                  c.slli       a1, 8
                  divw         ra, t5, t6
                  c.lui        s11, 25
                  ori          a4, a6, 522
                  fence.i
                  addiw        sp, a5, 1049
                  bltu         s10, t2, 3177f
                  c.subw       a5, s0
3177:             andi         a3, t2, -1215
                  c.sub        a0, s1
                  remuw        a5, s7, a0
                  add          t0, a3, s6
                  andi         a5, t6, 538
                  sraw         s0, s1, t2
                  bge          s4, ra, 3203f
                  xori         t3, s4, -1779
                  c.bnez       s0, 3188f
                  remuw        s1, t3, t1
                  slt          s5, t1, ra
3188:             fence.i
                  sra          gp, s7, s8
                  c.or         a1, a0
                  addi         t3, a7, 1187
                  c.nop
                  c.li         s5, -1
                  remu         sp, sp, s9
                  bltu         a2, t1, 3196f
3196:             csrrc        s11, 0x340, t2
                  srlw         a4, s4, a5
                  c.beqz       a3, 3201f
                  addi         s11, a2, 426
                  c.xor        s0, a5
3201:             c.or         s1, a5
                  c.addi4spn   a1, sp, 720
3203:             bne          a7, s5, 3210f
                  sllw         s8, s6, a0
                  sllw         t6, tp, t2
                  mulh         gp, ra, a5
                  c.sub        a0, a3
                  addi         s5, tp, 396
                  c.or         s0, a0
3210:             c.li         s5, 3
                  divw         t6, zero, s0
                  divu         t4, tp, a1
                  slli         a7, t2, 16
                  c.addw       a0, a3
                  mulhu        a4, t2, s0
                  and          s9, t4, s0
                  sllw         a5, s0, a4
                  c.beqz       a0, 3221f
                  slli         a6, t4, 36
                  c.sub        a5, a1
3221:             mulw         s11, t1, a2
                  bge          s2, t6, 3224f
                  csrrw        s1, 0x340, s7
3224:             remuw        a1, a1, tp
                  slli         s3, t5, 57
                  sll          s5, a2, t2
                  and          t4, s5, t6
                  bltu         s4, a2, 3248f
                  fence.i
                  mulh         a7, gp, t6
                  c.srai       s0, 18
                  or           a0, s3, tp
                  xor          a0, ra, zero
                  subw         a6, s11, s0
                  bne          t5, s8, 3241f
                  srai         a4, zero, 36
                  csrrsi       t4, 0x340, 14
                  srl          s9, gp, s8
                  mulhu        ra, s1, a1
                  c.mv         gp, tp
3241:             sltiu        a4, t5, -413
                  divu         a6, t3, s8
                  bgeu         t6, t0, 3251f
                  mulhsu       s7, t0, gp
                  srliw        t3, s6, 15
                  mulhsu       t5, a4, s8
                  c.and        a3, a1
3248:             c.lui        a6, 1
                  add          s7, t1, s2
                  slt          gp, gp, s1
3251:             bltu         s11, s5, 3253f
                  auipc        t5, 653147
3253:             srl          a3, gp, t5
                  srli         s5, s7, 13
                  c.srli       s1, 9
                  xor          t5, a1, t4
                  slliw        a6, s0, 4
                  c.add        s1, s0
                  c.subw       s0, s1
                  bgeu         s0, tp, 3278f
                  fence.i
                  sraiw        t3, a6, 13
                  lui          s2, 782109
                  csrrs        s4, 0x340, t3
                  remu         s11, t5, s11
                  sub          s3, t1, a0
                  csrrwi       s6, 0x340, 1
                  c.sub        a1, a3
                  or           a3, gp, s7
                  auipc        s0, 37604
                  .4byte 0x00100073 # ebreak
                  c.addiw      ra, 31
                  c.xor        a3, a2
                  mulhsu       sp, a3, s4
                  c.li         s11, 25
                  bne          a0, t4, 3290f
                  andi         t6, a1, -162
3278:             or           s1, ra, s6
                  c.addi       t3, 23
                  sltiu        a1, t4, -289
                  c.slli       s11, 14
                  csrrw        s3, 0x340, gp
                  srlw         zero, a6, t0
                  bge          a7, sp, 3300f
                  c.lui        t1, 5
                  mulhsu       s3, s1, t4
                  csrrwi       sp, 0x340, 16
                  srli         a0, a2, 42
                  divuw        t4, s2, a4
3290:             c.sub        s1, a3
                  c.bnez       a1, 3308f
                  c.slli       a0, 5
                  subw         t3, ra, s3
                  slliw        sp, a0, 15
                  c.mv         s3, s6
                  c.srli       a4, 6
                  c.xor        a5, a3
                  mul          s4, s7, s1
                  mulhsu       ra, t3, s4
3300:             divu         t0, t1, zero
                  auipc        s6, 202499
                  csrrw        s4, 0x340, a5
                  c.lui        s3, 20
                  srai         a0, gp, 36
                  slli         s3, s3, 56
                  srai         gp, t2, 13
                  c.slli       t4, 28
3308:             csrrci       s5, 0x340, 29
                  or           s7, s7, ra
                  c.add        s6, t4
                  addi         s11, a7, 1122
                  sraw         t0, t3, s6
                  srliw        t4, t0, 20
                  c.and        a1, a0
                  srai         a5, sp, 4
                  srliw        t0, s1, 8
                  c.or         s0, s0
                  sll          a5, a1, s1
                  csrrci       s3, 0x340, 0
                  or           t4, tp, a5
                  c.addi4spn   a5, sp, 336
                  divuw        t6, t5, s10
                  rem          gp, s4, t1
                  c.bnez       a1, 3326f
                  slli         t1, sp, 8
3326:             bgeu         t4, s5, 3330f
                  csrrw        t5, 0x340, t4
                  slti         a4, sp, 121
                  beq          s5, s9, 3345f
3330:             addi         s6, s10, 1775
                  subw         t3, tp, a3
                  c.srli       a4, 12
                  div          zero, sp, ra
                  csrrci       s11, 0x340, 21
                  auipc        s6, 312229
                  slt          t4, a3, a3
                  csrrwi       s7, 0x340, 27
                  mulhu        s4, s2, t1
                  slliw        s10, a0, 13
                  c.slli       ra, 27
                  and          a7, t4, ra
                  subw         s8, s11, t5
                  and          gp, s5, gp
                  c.li         s0, 24
3345:             c.lui        s1, 20
                  c.beqz       a1, 3355f
                  bgeu         s6, sp, 3361f
                  sra          s11, zero, s6
                  csrrci       gp, 0x340, 0
                  bltu         a1, s1, 3354f
                  c.slli       s8, 19
                  remuw        s3, a1, gp
                  c.srai       a1, 21
3354:             c.andi       s0, 24
3355:             c.addw       a5, a3
                  c.slli       s2, 17
                  andi         s6, s7, -548
                  sltiu        a1, gp, 298
                  remu         s6, s1, s2
                  csrrs        a5, 0x340, s8
3361:             slliw        a6, tp, 4
                  csrrwi       a0, 0x340, 22
                  sltiu        a7, t6, 1471
                  fence.i
                  subw         t5, s10, t6
                  sllw         s4, a3, t3
                  mulw         t0, gp, zero
                  c.ebreak;c.nop;
                  xori         s9, t4, 814
                  mulh         t5, a0, s7
                  bge          tp, t1, 3374f
                  bltu         s5, a4, 3375f
                  c.or         s0, a4
3374:             csrrw        t5, 0x340, gp
3375:             c.nop
                  or           s4, a2, t3
                  c.sub        a0, a5
                  sraiw        ra, t2, 24
                  c.add        s6, gp
                  c.nop
                  c.srli       a3, 8
                  c.mv         gp, a4
                  bgeu         s3, a4, 3385f
                  c.li         s9, 31
3385:             mulhsu       s0, s9, s9
                  c.or         s0, a1
                  csrrwi       gp, 0x340, 18
                  nop
                  sllw         a5, t1, s7
                  lui          a1, 940963
                  c.nop
                  subw         s7, a4, tp
                  auipc        a1, 897436
                  c.addi4spn   s0, sp, 736
                  c.addi4spn   a3, sp, 800
                  sub          t4, s9, ra
                  add          s3, s9, a3
                  sraw         s6, a6, s0
                  .4byte 0x00100073 # ebreak
                  srlw         a4, t4, t3
                  csrrwi       a4, 0x340, 5
                  divuw        zero, s6, sp
                  and          a1, t2, s10
                  sra          a5, ra, a6
                  and          a6, s5, tp
                  c.xor        a0, a3
                  ori          s2, a0, -824
                  andi         t5, t5, -582
                  c.srai       s1, 18
                  subw         a0, s2, a3
                  csrrw        gp, 0x340, t1
                  add          s5, s2, t5
                  lui          s8, 640491
                  c.slli       a6, 16
                  c.add        a1, s4
                  csrrc        a0, 0x340, s1
                  nop
                  nop
                  or           t6, s10, s1
                  slli         a7, a4, 45
                  srli         s11, tp, 56
                  c.addi16sp   sp, -16
                  or           s1, s5, a4
                  c.bnez       a1, 3428f
                  .4byte 0x00100073 # ebreak
                  csrrsi       a1, 0x340, 23
                  sltiu        t5, t4, -1473
3428:             csrrs        s6, 0x340, ra
                  c.addw       a3, s0
                  .4byte 0x00100073 # ebreak
                  sllw         s7, t1, a1
                  bge          s3, s6, 3440f
                  .4byte 0x00100073 # ebreak
                  csrrw        t3, 0x340, sp
                  sra          s9, sp, t0
                  divw         s3, t3, tp
                  c.srai       a0, 23
                  andi         s3, a4, -1255
                  csrrw        s11, 0x340, s2
3440:             c.andi       a3, -1
                  beq          s9, s3, 3461f
                  sraiw        s6, a6, 8
                  subw         t4, s1, s8
                  c.addiw      s0, 15
                  xori         t1, t0, -1835
                  divw         s3, t0, a6
                  c.or         a5, s1
                  sra          s6, s10, t4
                  divw         t1, t0, sp
                  sll          s3, s6, s1
                  c.or         s1, s1
                  csrrs        s0, 0x340, t0
                  c.srai       a0, 27
                  bgeu         gp, s7, 3474f
                  addiw        s9, t0, 1675
                  c.add        t4, s6
                  blt          s9, s5, 3464f
                  remu         s10, t2, s6
                  srai         s7, t0, 44
                  divu         t5, s3, sp
3461:             slliw        sp, t1, 10
                  c.xor        a0, a1
                  c.andi       a1, 12
3464:             and          s6, s11, s10
                  c.bnez       s0, 3482f
                  div          s9, t0, a5
                  fence
                  c.and        a3, a3
                  sraw         s0, t2, s0
                  and          s7, a2, s11
                  or           s8, s10, a2
                  srl          s1, s8, t6
                  la           t5, region_0+673 #start riscv_hazard_instr_stream_2
                  and          a3, s11, s10
                  sb           s7, -16(t5)
                  sb           s1, 41(t5)
                  lh           ra, 13(t5)
                  lb           s11, -64(t5)
                  c.srli       a3, 9
                  c.xor        s1, a3
                  c.lui        ra, 20
                  addiw        s1, s1, -872
                  slliw        s11, s1, 4
                  lbu          a3, -36(t5)
                  lb           ra, 20(t5)
                  sb           a3, 8(t5)
                  sllw         s11, s7, s1
                  remu         ra, ra, s11
                  sraiw        s7, s11, 20
                  c.srai       s1, 8
                  c.nop
                  c.or         s1, a3
                  lw           s11, -5(t5)
                  lb           s10, -51(t5)
                  sb           s11, 26(t5)
                  sub          ra, s10, ra
                  lbu          s11, -59(t5)
                  lbu          s11, -54(t5)
                  csrrc        a3, 0x340, s10
                  srli         ra, s1, 0
                  divu         s11, s7, s10
                  sb           a3, 3(t5)
                  lbu          s1, 36(t5)
                  lbu          s7, -32(t5)
                  lwu          s7, -17(t5)
                  auipc        s11, 506859
                  lbu          ra, 64(t5) #end riscv_hazard_instr_stream_2
                  remu         t5, s8, a7
3474:             mulw         ra, s4, gp
                  la           s1, region_1+1227 #start riscv_hazard_instr_stream_6
                  fence.i
                  lw           s5, -31(s1)
                  sh           s5, 27(s1)
                  lbu          zero, 44(s1)
                  sb           a5, -25(s1)
                  addw         a5, s5, a4
                  lbu          s0, -42(s1)
                  divu         a5, a5, s5
                  div          a4, s0, zero
                  sb           s5, -8(s1)
                  lbu          a5, 51(s1)
                  addiw        s5, a5, -1098
                  csrrsi       s0, 0x340, 0
                  slti         sp, a4, 853
                  lbu          s0, -3(s1)
                  c.srai       a4, 24
                  addi         zero, s0, -461
                  c.nop
                  lbu          a5, -58(s1)
                  csrrci       a4, 0x340, 0
                  lb           s5, -19(s1)
                  lb           s0, 25(s1)
                  remuw        a5, a5, a5
                  c.andi       a4, 29
                  .4byte 0x00100073 # ebreak
                  mul          sp, zero, sp
                  div          a4, zero, s0
                  lbu          a5, 55(s1)
                  sb           a5, -32(s1)
                  sra          s0, s0, s0
                  sb           s5, 64(s1)
                  csrrci       sp, 0x340, 16
                  lbu          a5, 20(s1)
                  lbu          s5, 10(s1)
                  lb           s0, -12(s1)
                  divuw        sp, a4, s5
                  c.addi       s5, -1
                  andi         sp, a4, 1614
                  c.xor        a4, s0
                  lb           s5, -36(s1)
                  sb           a4, -48(s1) #end riscv_hazard_instr_stream_6
                  beq          tp, s2, 3479f
                  .4byte 0x00100073 # ebreak
                  csrrs        a7, 0x340, t2
                  c.nop
3479:             sll          s11, s3, t0
                  c.addi       s7, 1
                  csrrwi       s9, 0x340, 24
3482:             divu         t4, s9, a6
                  c.addi       s7, -1
                  c.xor        s1, a3
                  sll          ra, a2, t3
                  c.addi4spn   a4, sp, 976
                  slli         t3, t1, 52
                  c.addi4spn   a0, sp, 80
                  bge          a2, t6, 3506f
                  addw         a3, t2, s4
                  srli         a1, a1, 20
                  srliw        s11, t6, 26
                  divuw        t5, ra, s0
                  xori         t0, gp, 103
                  c.subw       s1, a0
                  andi         a4, sp, -787
                  bgeu         t5, t3, 3513f
                  remu         a3, s7, t6
                  c.beqz       a3, 3515f
                  sllw         zero, tp, gp
                  c.addi4spn   a0, sp, 656
                  sllw         s9, s0, s9
                  bge          tp, s0, 3523f
                  c.bnez       s1, 3505f
3505:             c.srai       a5, 31
3506:             or           s1, a7, s11
                  c.and        a5, s0
                  csrrwi       t5, 0x340, 13
                  c.subw       a1, a4
                  lui          a6, 321429
                  c.addi4spn   a5, sp, 960
                  bgeu         a4, a4, 3526f
3513:             c.ebreak;c.nop;
                  bge          s0, s8, 3522f
3515:             sll          t6, s5, a6
                  c.or         a3, a1
                  blt          t3, s6, 3520f
                  remw         a1, a1, s7
                  and          a0, a5, t6
3520:             mul          t3, t3, a4
                  slti         a5, a7, -1536
3522:             bltu         t3, s5, 3524f
3523:             c.addi       sp, 24
3524:             csrrci       t1, 0x340, 16
                  srlw         s7, s8, t4
3526:             remu         t3, a0, a5
                  srai         s1, a7, 30
                  sltu         s10, a3, a3
                  bltu         t1, s0, 3549f
                  sraw         s2, s3, t3
                  addiw        a0, s7, -1777
                  sraw         a1, t2, a3
                  srl          t5, a6, s1
                  slliw        s7, t3, 26
                  mulhu        a0, s5, a0
                  csrrc        a3, 0x340, a7
                  srai         a5, a6, 24
                  div          a3, t6, s5
                  sllw         s10, a0, s0
                  sub          t4, s4, s6
                  c.or         a5, a4
                  divu         zero, t1, s10
                  divuw        t4, s0, s7
                  mulh         a0, s8, s6
                  addw         ra, s1, s8
                  c.addiw      sp, 20
                  srliw        a3, a2, 5
                  sraiw        s4, s0, 9
3549:             c.addi16sp   sp, -16
                  mulhsu       t6, a5, s7
                  c.li         sp, 18
                  lui          t3, 331161
                  c.addi16sp   sp, 352
                  mulhu        s10, a3, s10
                  c.addi4spn   a1, sp, 784
                  xor          t5, s2, t2
                  mulhu        t3, s9, zero
                  c.beqz       a0, 3560f
                  c.bnez       s0, 3561f
3560:             divu         zero, gp, a7
3561:             bge          t3, a6, 3568f
                  andi         s6, a3, -101
                  or           a4, s1, t0
                  c.mv         a4, s9
                  c.addi4spn   a4, sp, 384
                  .4byte 0x00100073 # ebreak
                  c.and        a1, a2
3568:             sub          t0, a5, s9
                  divuw        zero, s10, s3
                  la           sp, region_0+299 #start load_store_instr_stream_2
                  la           s3, region_0+1145 #start load_store_instr_stream_1
                  la           t3, region_0+1204 #start load_store_instr_stream_0
                  lb           s9, -530(s3)
                  sb           a7, -32(s3)
                  lb           t5, 47(t3)
                  lbu          t1, -908(s3)
                  sb           a2, -48(sp)
                  lb           t0, -22(sp)
                  sb           s0, -1071(s3)
                  lbu          a4, 30(sp)
                  lw           zero, 44(t3)
                  lhu          t6, 791(s3)
                  sw           t2, -3(sp)
                  lbu          t6, 10(s3)
                  lwu          s8, 4(t3)
                  lh           zero, 41(sp)
                  sw           ra, -43(sp)
                  sb           s4, -1083(s3)
                  lbu          t1, -15(t3)
                  lhu          t5, -911(s3)
                  lbu          a0, -828(s3) #end load_store_instr_stream_1
                  sh           t4, -11(sp) #end load_store_instr_stream_2
                  sb           a4, 5(t3) #end load_store_instr_stream_0
                  slliw        sp, t5, 23
                  slti         s0, t1, -358
                  csrrsi       a5, 0x340, 0
                  c.bnez       a5, 3581f
                  c.mv         t3, a4
                  beq          ra, s11, 3592f
                  remu         t3, s0, s7
                  slti         s11, t4, 1932
                  c.ebreak;c.nop;
                  csrrsi       s2, 0x340, 0
                  slti         s0, s2, -1280
3581:             subw         s8, s3, t1
                  srli         t6, ra, 58
                  c.add        t4, t1
                  sraw         s0, s7, a7
                  c.slli       s9, 28
                  div          t4, s7, a5
                  c.beqz       a0, 3607f
                  c.andi       a1, 17
                  c.bnez       s1, 3609f
                  ori          t4, a3, -4
                  c.slli       sp, 18
3592:             c.slli       s8, 13
                  c.sub        a5, a1
                  bge          a5, a5, 3608f
                  c.sub        a0, a1
                  sltu         a3, sp, t0
                  sraiw        a0, s1, 27
                  mulhu        ra, tp, s8
                  sraw         s4, t4, s8
                  sraiw        s0, tp, 6
                  bltu         a5, s0, 3619f
                  remw         s7, ra, s3
                  srliw        t0, s2, 22
                  beq          a4, t4, 3613f
                  bltu         a3, t4, 3608f
                  csrrsi       a0, 0x340, 22
3607:             csrrsi       s9, 0x340, 0
3608:             sraiw        a4, s5, 26
3609:             remw         t0, a2, a0
                  csrrs        s9, 0x340, s4
                  c.addi16sp   sp, 368
                  c.srli       a1, 13
3613:             mulhu        a4, a3, gp
                  subw         a5, a7, a4
                  c.add        a4, a5
                  sll          s5, s0, s6
                  slti         t1, a4, -87
                  lui          a4, 64372
3619:             subw         s6, s5, t5
                  c.xor        a3, a0
                  c.subw       a3, a0
                  div          s3, a7, a1
                  fence
                  rem          gp, tp, t5
                  c.nop
                  c.addw       a1, a5
                  c.srai       s1, 26
                  ori          t3, a4, -1878
                  c.sub        s1, a5
                  csrrc        gp, 0x340, a1
                  c.srli       s1, 9
                  csrrci       s0, 0x340, 0
                  bgeu         s9, t1, 3637f
                  remu         a1, s5, s10
                  sraiw        a6, t4, 16
                  fence.i
3637:             bne          t1, a4, 3639f
                  csrrci       t0, 0x340, 0
3639:             csrrwi       s5, 0x340, 9
                  c.slli       a7, 22
                  beq          zero, zero, 3644f
                  nop
                  or           s0, gp, t6
3644:             mulh         s11, a0, s6
                  srlw         s7, s2, t4
                  addiw        s5, s2, 150
                  remw         s8, s2, a0
                  sub          a7, s10, a0
                  csrrwi       gp, 0x340, 31
                  c.subw       a1, a3
                  bltu         a6, s11, 3654f
                  slt          s3, t6, a7
                  c.xor        a5, a1
3654:             c.addiw      a7, 1
                  c.addw       s0, a0
                  srl          s10, s9, s11
                  rem          s4, t0, s1
                  csrrwi       s2, 0x340, 27
                  xor          zero, s1, a4
                  c.slli       s6, 15
                  srl          s6, a4, a2
                  c.xor        a1, a2
                  c.addw       s0, s1
                  sraw         t0, zero, s6
                  remuw        a5, s7, s4
                  c.xor        a5, a0
                  c.sub        a4, s0
                  mulw         s6, s0, t1
                  and          s10, t6, s6
                  remw         s4, t5, a7
                  .4byte 0x00100073 # ebreak
                  slli         a6, tp, 47
                  remuw        s7, s11, t3
                  mulhsu       t1, a6, s11
                  xori         s10, t6, 2015
                  addi         a3, s8, -569
                  slliw        t3, a7, 15
                  ori          s6, t4, 824
                  srli         t0, a5, 17
                  andi         t4, t1, -1871
                  sra          s10, t6, s6
                  c.xor        a3, a4
                  c.li         t1, -1
                  c.addi       s10, -1
                  .4byte 0x00100073 # ebreak
                  mulw         s3, tp, s3
                  addw         s4, t2, a6
                  c.andi       s0, -1
                  srli         s6, t0, 42
                  sltiu        s2, a6, -1174
                  sltu         s2, tp, a2
                  andi         a4, ra, -937
                  auipc        s8, 387596
                  mulh         t6, t6, a2
                  c.addw       a4, a1
                  mul          a5, t2, s2
                  csrrsi       s4, 0x340, 0
                  slliw        t3, t0, 20
                  blt          zero, t6, 3702f
                  sllw         t0, sp, s5
                  c.li         t0, 6
3702:             auipc        s0, 159676
                  bne          a3, ra, 3710f
                  c.addi16sp   sp, 384
                  mulh         s7, s4, a7
                  c.addi4spn   a0, sp, 1008
                  mulhu        s4, s4, tp
                  csrrwi       t5, 0x340, 14
                  andi         s1, a6, -1638
3710:             add          s4, s0, s4
                  addiw        t3, t0, -341
                  slti         a1, s2, 281
                  divw         a4, t2, s9
                  c.addi       a4, -1
                  slt          a4, s5, zero
                  addw         a1, t6, s11
                  csrrwi       ra, 0x340, 22
                  csrrsi       zero, 0x340, 25
                  c.addi16sp   sp, -16
                  divu         zero, gp, t5
                  beq          zero, t0, 3725f
                  csrrwi       ra, 0x340, 5
                  c.addi4spn   s1, sp, 640
                  mulhu        sp, t6, zero
3725:             c.andi       a3, -1
                  sraiw        a3, ra, 24
                  subw         s10, zero, s5
                  sra          s2, a4, s7
                  nop
                  c.ebreak;c.nop;
                  subw         a7, s8, t2
                  mulhu        s9, a7, t3
                  add          s11, t5, t0
                  c.slli       t4, 8
                  subw         t3, a1, zero
                  rem          a6, ra, a6
                  div          sp, a2, s3
                  andi         s6, s11, 907
                  fence
                  c.xor        s0, s0
                  c.addi16sp   sp, 32
                  divu         a4, t2, a2
                  csrrwi       s4, 0x340, 16
                  sub          s0, a2, s7
                  srli         a1, gp, 52
                  remuw        s6, ra, s8
                  c.beqz       a1, 3753f
                  c.addi16sp   sp, 304
                  nop
                  csrrc        s9, 0x340, gp
                  c.addw       s0, a4
                  c.nop
3753:             mulhu        t0, s3, sp
                  csrrci       a3, 0x340, 0
                  or           s5, a2, s1
                  sub          s7, t4, tp
                  remw         ra, a3, s9
                  c.or         a1, a3
                  fence.i
                  xori         s10, t0, -619
                  sll          t3, t1, s4
                  divuw        s6, t2, s4
                  sraw         t5, t5, s1
                  c.lui        s5, 10
                  c.xor        a0, s1
                  c.add        s6, a1
                  divu         s4, s5, t6
                  csrrw        s6, 0x340, s9
                  csrrci       ra, 0x340, 0
                  srli         ra, t5, 52
                  c.ebreak;c.nop;
                  mulh         t5, s8, ra
                  csrrw        t0, 0x340, sp
                  sra          a7, s10, a2
                  remu         a0, s3, s7
                  c.mv         s6, s2
                  srl          a3, a2, t2
                  remuw        s11, s8, a2
                  .4byte 0x00100073 # ebreak
                  blt          s0, s7, 3788f
                  srai         s9, a4, 6
                  csrrs        a6, 0x340, s3
                  c.or         s1, s1
                  c.slli       s9, 8
                  c.mv         a3, a4
                  subw         s1, s8, tp
                  fence.i
3788:             slliw        a4, s9, 0
                  c.and        a5, s0
                  srliw        s9, zero, 24
                  divuw        s10, s1, s8
                  csrrc        s0, 0x340, tp
                  csrrwi       s0, 0x340, 25
                  xori         s7, t0, 1396
                  slti         a6, s2, 1020
                  csrrci       sp, 0x340, 7
                  c.nop
                  nop
                  bltu         a3, t4, 3819f
                  sub          sp, s3, gp
                  srliw        zero, a2, 29
                  divw         s1, a1, t6
                  addi         s7, s4, -1340
                  add          s3, sp, t4
                  sltiu        s10, a2, 582
                  mulhu        a3, s5, sp
                  c.sub        a3, s1
                  csrrw        a1, 0x340, s10
                  srlw         a4, a4, tp
                  slt          t5, t6, zero
                  c.li         a4, -1
                  slt          s10, a2, t1
                  csrrsi       s9, 0x340, 0
                  andi         s4, a3, 1725
                  sra          a5, s5, t1
                  sll          t1, s7, s11
                  mulhu        a1, tp, s4
                  csrrwi       t5, 0x340, 27
3819:             c.subw       a3, a2
                  c.or         a5, s0
                  .4byte 0x00100073 # ebreak
                  lui          s10, 112958
                  c.nop
                  mulh         t5, t0, sp
                  c.add        s0, a4
                  divw         ra, s6, s11
                  or           t5, s10, s3
                  sll          a5, t6, s6
                  fence.i
                  fence.i
                  mulw         a1, s7, a6
                  bne          s8, t1, 3846f
                  remuw        a3, t4, s10
                  lui          t1, 678112
                  slli         a3, a1, 58
                  remu         a7, a7, a6
                  mulhsu       ra, s2, zero
                  bgeu         s10, t1, 3858f
                  c.mv         a0, s6
                  bgeu         s11, t0, 3843f
                  or           s11, t5, t1
                  rem          s1, a6, a0
3843:             csrrsi       s6, 0x340, 0
                  fence.i
                  ori          a0, tp, -1103
3846:             divu         a6, ra, s0
                  addiw        ra, t0, 430
                  c.srai       a3, 22
                  c.ebreak;c.nop;
                  mulhu        a4, a6, t2
                  addiw        a3, a5, 355
                  c.sub        s1, a2
                  mulhsu       a3, s5, t3
                  c.srai       a3, 29
                  c.mv         s5, s3
                  mulhu        ra, a7, s11
                  csrrsi       s2, 0x340, 17
3858:             slt          t6, s3, t2
                  csrrw        s7, 0x340, a4
                  nop
                  sub          a1, s8, zero
                  auipc        t6, 501311
                  c.xor        s1, s1
                  csrrci       t6, 0x340, 25
                  sraw         s5, t2, s7
                  bne          a3, a3, 3868f
                  c.li         s3, -1
3868:             srli         a4, a6, 26
                  nop
                  srli         t3, zero, 10
                  auipc        s6, 75305
                  c.and        a4, a0
                  c.lui        a5, 15
                  sltiu        s6, s7, 268
                  remuw        t6, t1, s11
                  div          a1, s2, t4
                  addiw        s4, s11, 1281
                  auipc        t6, 65295
                  slli         t0, s0, 36
                  bgeu         s9, gp, 3882f
                  divu         s4, t5, a7
3882:             c.and        a5, s1
                  mulw         t5, a3, s9
                  subw         s7, s6, t6
                  c.addi       s0, 3
                  c.addiw      a6, 20
                  c.beqz       a0, 3891f
                  sra          a4, a4, s11
                  srl          a7, t6, t0
                  c.subw       a4, a5
3891:             c.addi       ra, 21
                  and          sp, s1, s2
                  c.addw       a0, a1
                  c.addi4spn   a1, sp, 976
                  blt          t3, a1, 3913f
                  csrrw        a0, 0x340, a3
                  csrrwi       s5, 0x340, 27
                  divw         a4, s5, s0
                  srl          s7, t2, s1
                  c.mv         sp, a7
                  remw         s2, ra, a2
                  bne          a0, t4, 3905f
                  c.addi4spn   s0, sp, 32
                  c.or         s1, a5
3905:             c.add        s2, a3
                  addw         a1, s3, s5
                  divuw        a5, tp, s8
                  divuw        t5, s2, s7
                  srl          a7, s11, a2
                  sltiu        t3, t5, -268
                  mulhsu       s5, s9, s2
                  c.add        a7, t2
3913:             c.slli       s4, 10
                  fence
                  sraiw        t1, t3, 9
                  c.add        s11, a6
                  xor          a7, t3, s3
                  blt          a4, s1, 3920f
                  c.addw       a3, a0
3920:             fence
                  or           s10, s2, s11
                  c.or         a4, a2
                  mulh         a1, tp, a1
                  c.add        s3, a0
                  andi         a5, s0, 671
                  srliw        s2, a0, 6
                  addi         sp, a2, -1915
                  srlw         s5, s5, a7
                  c.addw       a3, a5
                  remuw        gp, t0, a6
                  nop
                  sraw         s3, t5, tp
                  c.and        a1, s0
                  c.and        a3, a3
                  blt          s2, t0, 3952f
                  bne          s0, s6, 3943f
                  divuw        a4, a6, s4
                  c.addw       a0, a2
                  c.addi       a5, -1
                  slli         s8, s2, 7
                  srai         s7, t1, 47
                  c.ebreak;c.nop;
3943:             csrrci       s2, 0x340, 10
                  bgeu         t1, a7, 3946f
                  mulhu        zero, s6, s9
3946:             c.beqz       a4, 3950f
                  bgeu         gp, a5, 3950f
                  sllw         a4, t1, a3
                  c.addi       s5, -1
3950:             xori         zero, s5, 1564
                  c.sub        a5, a2
3952:             c.sub        a1, a5
                  c.andi       a5, -1
                  or           s5, s1, gp
                  slliw        s9, t1, 8
                  c.addiw      t1, -1
                  c.addi4spn   s0, sp, 832
                  c.bnez       a1, 3967f
                  csrrs        a1, 0x340, t3
                  xori         s5, a1, -1154
                  addiw        s0, tp, -671
                  addi         zero, s9, -514
                  xori         s1, s3, 1343
                  c.srli       a4, 16
                  c.addiw      ra, -1
                  remu         s1, s4, s6
3967:             c.or         a4, a5
                  fence
                  rem          s9, a7, zero
                  auipc        a3, 821231
                  slli         s9, t3, 1
                  .4byte 0x00100073 # ebreak
                  srlw         gp, sp, s1
                  sltu         s9, gp, a7
                  c.lui        t4, 13
                  remuw        t0, s3, s0
                  addi         gp, s0, 899
                  c.bnez       a1, 3982f
                  c.beqz       a1, 3995f
                  c.slli       s3, 1
                  bgeu         s11, a7, 4001f
3982:             sllw         a7, s1, a3
                  xor          ra, ra, s6
                  auipc        s10, 183626
                  c.and        s1, a5
                  andi         zero, sp, 1986
                  xor          t4, a1, a6
                  c.add        t1, a0
                  auipc        a1, 771796
                  c.subw       a3, a5
                  ori          s11, s7, -1188
                  sllw         a3, t0, ra
                  srai         a3, ra, 58
                  csrrw        s0, 0x340, a2
3995:             csrrwi       s7, 0x340, 9
                  rem          zero, s5, a1
                  c.andi       a5, -1
                  divu         s7, gp, t4
                  sub          s9, s9, a1
                  c.lui        t1, 3
4001:             bge          a6, sp, 4009f
                  c.addw       a4, a3
                  csrrsi       s10, 0x340, 28
                  slt          s1, t2, gp
                  nop
                  xori         s6, s0, 1958
                  sraw         sp, gp, t1
                  c.lui        a5, 25
4009:             slti         gp, t4, 1602
                  beq          t1, gp, 4011f
4011:             slliw        t3, t0, 24
                  fence
                  xori         a0, s5, 818
                  c.addw       s0, a3
                  c.sub        s1, s0
                  srai         s3, s8, 19
                  bge          a1, s4, 4033f
                  c.subw       a0, a5
                  remuw        t5, a2, s0
                  divuw        s5, s9, a3
                  c.andi       a4, 1
                  ori          a5, tp, 1188
                  remuw        sp, s3, s11
                  csrrw        t4, 0x340, t5
                  addi         t4, a0, 699
                  c.slli       a7, 19
                  c.bnez       a4, 4030f
                  fence
                  c.srai       a4, 26
4030:             divuw        a0, a6, t1
                  sltiu        a6, s3, -1812
                  sltiu        s8, sp, -1170
4033:             c.addi       t1, 19
                  sraw         t6, a2, t0
                  andi         a7, t2, -376
                  auipc        t1, 459060
                  srli         s0, s0, 53
                  subw         a0, a1, tp
                  nop
                  bne          t5, t4, 4054f
                  c.nop
                  c.li         gp, 26
                  srlw         zero, t0, s9
                  c.andi       a5, -1
                  c.add        s3, a2
                  lui          gp, 757615
                  sltu         gp, s6, s9
                  slliw        a5, zero, 2
                  blt          a1, t1, 4052f
                  sraiw        t5, s5, 0
                  c.addiw      a0, 6
4052:             c.and        a1, a0
                  c.and        a3, a4
4054:             div          s2, s2, a4
                  c.and        a4, a3
                  xor          sp, s9, a7
                  c.andi       s0, 27
                  c.addi4spn   s0, sp, 992
                  sltiu        s1, t1, 508
                  addiw        a6, s9, -358
                  srai         gp, gp, 9
                  c.mv         t1, s2
                  beq          a7, t2, 4070f
                  div          s8, a5, s2
                  and          gp, a3, a5
                  srl          t1, s4, a1
                  beq          s5, s1, 4087f
                  auipc        s3, 484196
                  mulw         sp, s1, t5
4070:             c.slli       s2, 12
                  csrrci       gp, 0x340, 0
                  divw         s6, a6, s1
                  c.add        sp, gp
                  mulhsu       zero, gp, a7
                  bltu         s10, s4, 4081f
                  c.and        a0, a1
                  bgeu         t5, a6, 4094f
                  sra          s6, a3, a0
                  andi         s6, t5, 1690
                  csrrwi       s0, 0x340, 8
4081:             csrrc        s3, 0x340, a2
                  auipc        s5, 106484
                  srai         s3, a4, 35
                  slli         a4, s2, 18
                  blt          a3, s1, 4100f
                  sll          s5, a7, s0
4087:             xor          s3, s2, a2
                  divuw        a0, t0, s1
                  fence.i
                  c.or         a3, s0
                  xori         a4, t1, -511
                  bltu         s2, a7, 4100f
                  div          s1, s5, s7
4094:             divu         s5, t3, sp
                  c.addw       a1, a5
                  xori         s2, zero, -1354
                  divw         s0, a7, s5
                  mulw         s3, s0, a0
                  subw         t6, a2, t4
4100:             addiw        t3, t6, 1918
                  srai         a4, s6, 26
                  sltu         s6, a5, gp
                  lui          a5, 592567
                  csrrsi       s6, 0x340, 0
                  c.addi4spn   a3, sp, 176
                  .4byte 0x00100073 # ebreak
                  xor          t5, zero, s7
                  ld           t0, 8(t2)
                  addi         t2, t2, 96
                  slli         t1, s0, 28
                  sub          s3, s7, s4
7088:             addi x22, x5, 0
7088:             c.jr x22
sub_4:            c.add        s7, a7
                  c.xor        s1, a1
                  csrrsi       s5, 0x340, 22
                  addi         t2, t2, -40
                  sd           t0, 8(t2)
                  srli         ra, zero, 58
                  c.and        s0, a1
                  la           s10, region_0+83 #start load_store_instr_stream_2
                  sh           a2, 151(s10)
                  lbu          s8, 756(s10)
                  lh           a5, 1875(s10)
                  la           t3, region_0+1797 #start load_store_instr_stream_1
                  la           a4, region_0+895 #start load_store_instr_stream_0
                  lb           s7, 1294(s10)
                  lhu          s2, -93(t3)
                  lbu          s3, -16(a4)
                  sb           t3, -1704(t3)
                  lb           t1, 1219(s10)
                  ld           s3, -1093(t3)
                  lbu          t5, 14(a4)
                  lhu          t6, -11(a4)
                  sb           s7, 1218(s10)
                  sb           zero, 1845(s10)
                  lh           ra, 1097(s10)
                  lb           s11, -880(t3)
                  lbu          s3, -4(a4)
                  lhu          s8, 171(t3)
                  lbu          t4, 1855(s10) #end load_store_instr_stream_2
                  lbu          gp, -13(a4)
                  lbu          s0, -533(t3)
                  lbu          t5, 15(a4)
                  lhu          zero, -1115(t3) #end load_store_instr_stream_1
                  lb           s8, -1(a4)
                  lbu          ra, -14(a4) #end load_store_instr_stream_0
                  la           s1, region_1+1640 #start riscv_load_store_rand_instr_stream_3
                  lbu          s10, -21(s1)
                  lbu          t1, -236(s1)
                  lb           s10, 164(s1)
                  sb           s7, 46(s1)
                  lh           ra, -14(s1)
                  csrrc        s2, 0x340, s7
                  ori          s6, sp, 165
                  lbu          s9, -117(s1)
                  sb           t6, 19(s1)
                  lbu          a6, 38(s1)
                  c.lui        s0, 13
                  lb           s2, 232(s1)
                  lhu          a6, 130(s1)
                  divuw        t4, gp, s3
                  csrrsi       s11, 0x340, 0
                  slliw        a4, s10, 20
                  c.srai       a5, 5
                  remu         s9, a2, t1
                  c.addiw      s7, 22
                  xori         t5, s2, 1789
                  mulhu        s2, s3, gp
                  lbu          zero, 237(s1)
                  c.andi       s0, -1
                  subw         t3, s1, t1
                  c.subw       a5, a5
                  c.addi16sp   sp, -16
                  lbu          zero, 218(s1)
                  lb           a4, 82(s1)
                  sb           t2, -83(s1)
                  sltiu        t3, sp, 338
                  sb           a1, -131(s1)
                  .4byte 0x00100073 # ebreak
                  lbu          s2, -184(s1)
                  lbu          a7, 73(s1)
                  c.mv         a0, s5
                  sraw         s9, tp, s2
                  lbu          gp, -79(s1)
                  remuw        a7, s6, s7
                  srl          zero, a4, a1
                  c.ebreak;c.nop;
                  addi         a7, tp, -636
                  remw         ra, s4, a0
                  sb           zero, 43(s1)
                  lb           a0, -246(s1)
                  c.li         s3, -1
                  lb           s10, 39(s1)
                  lb           a4, 142(s1)
                  csrrci       s3, 0x340, 0
                  c.srli       a3, 3
                  lh           t3, 22(s1)
                  c.slli       a4, 9
                  lb           t1, 125(s1) #end riscv_load_store_rand_instr_stream_3
                  la           s6, region_0+416 #start load_store_instr_stream_2
                  la           s11, region_0+146 #start load_store_instr_stream_1
                  sb           a6, 50(s6)
                  sh           a3, 88(s11)
                  la           a4, region_0+969 #start load_store_instr_stream_0
                  sh           t4, 20(s11)
                  sb           t0, 59(s6)
                  sb           t4, 53(s11)
                  lw           t1, 12(s6)
                  lw           t0, 74(s11)
                  lb           s1, 15(a4)
                  lb           t0, 44(s6)
                  lbu          s4, 113(s11)
                  lb           t0, 33(s6)
                  sb           s0, -53(s6)
                  lbu          s4, -24(s11)
                  sb           a4, -2(a4)
                  sb           a6, -3(a4)
                  lbu          a7, 56(s6)
                  lbu          s0, -15(a4)
                  lbu          s8, 19(s11) #end load_store_instr_stream_1
                  lbu          a6, -19(s6)
                  lh           s0, 15(a4)
                  lbu          s1, 43(s6) #end load_store_instr_stream_2
                  lbu          s9, -2(a4) #end load_store_instr_stream_0
sub_4_12:         jal          t0, 6f
0:                jal          t1, 14f
1:                jal          ra, 7f
2:                c.j          1b
3:                c.j          10f
4:                c.j          16f
5:                c.j          11f
6:                c.j          9f
7:                jal          ra, 3b
8:                c.j          18f
9:                c.j          19f
10:               jal          gp, 17f
11:               jal          t1, 2b
12:               c.j          4b
13:               c.j          0b
14:               jal          ra, 15f
15:               jal          ra, 5b
16:               jal          t1, 8b
17:               jal          ra, 20f
18:               c.j          13b
19:               jal          ra, 12b
20:               sra          s9, t3, s1
                  la           t3, region_0+1849 #start load_store_instr_stream_1
                  la           ra, region_1+439 #start load_store_instr_stream_0
                  lb           s5, -103(ra)
                  lb           s6, -180(ra)
                  lbu          t5, 41(t3)
                  sb           s6, -48(t3)
                  sb           s6, -46(t3)
                  lbu          t5, -54(ra)
                  lb           a6, -8(t3)
                  lb           sp, 182(ra)
                  lb           s0, 18(t3)
                  sb           tp, 15(ra)
                  lb           s10, 32(t3) #end load_store_instr_stream_1
                  lbu          s7, -98(ra) #end load_store_instr_stream_0
                  addi         t6, zero, 4 #init loop 0 counter
                  addi         t0, zero, 4 #init loop 0 limit
                  sll          a7, s1, a4
                  sra          a4, s3, t6
                  c.or         s0, s0
sub_4_31_0_t:     c.addi       s11, 20
                  c.li         s7, 3
                  c.addi16sp   sp, -16
                  nop
                  csrrsi       s5, 0x340, 17
                  srliw        s1, a4, 22
                  addi         t6, t6, -1 #update loop 0 counter
                  c.addiw      s4, 9
                  c.slli       s7, 15
                  bgeu         t6, t0, sub_4_31_0_t #branch for loop 0
                  lui          t3, 784387
                  la           t0, region_0+1282 #start load_store_instr_stream_1
                  la           s3, region_1+1948 #start load_store_instr_stream_0
                  lbu          s2, -8(s3)
                  sb           zero, -5(t0)
                  sw           a3, -256(s3)
                  sb           t6, 8(t0)
                  lbu          s5, 39(s3)
                  sh           t2, -42(s3)
                  lbu          a0, -13(t0)
                  sb           a4, -221(s3)
                  lbu          s8, -112(s3)
                  lhu          a3, 0(t0)
                  sb           gp, -93(s3)
                  sh           s9, -8(t0)
                  lh           zero, -238(s3)
                  lbu          t1, 9(t0) #end load_store_instr_stream_1
                  sb           s4, -225(s3)
                  sb           t6, -196(s3) #end load_store_instr_stream_0
                  addi         a1, zero, -8 #init loop 0 counter
                  slt          sp, t5, t6
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_28_0_t:     c.addi       a5, -1
                  slt          gp, s10, s0
                  csrrsi       a7, 0x340, 0
                  addi         a1, a1, 8 #update loop 0 counter
                  c.subw       a4, a1
                  remuw        s1, t0, s4
                  remuw        a3, ra, t6
                  c.beqz       a1, sub_4_28_0_t #branch for loop 0
                  csrrc        s11, 0x340, t5
                  la           a0, region_0+1216 #start riscv_hazard_instr_stream_0
                  lhu          t5, -6(a0)
                  csrrwi       gp, 0x340, 26
                  lbu          s0, -39(a0)
                  lb           s1, -26(a0)
                  lh           s0, -2(a0)
                  srlw         s0, t1, s1
                  sb           gp, -16(a0)
                  lb           s11, -59(a0)
                  divu         t1, t5, s11
                  c.add        t1, s0
                  srliw        s11, t1, 7
                  sb           t1, -30(a0)
                  divu         s1, t5, s0
                  sra          s11, s0, gp
                  lbu          gp, -21(a0)
                  csrrsi       gp, 0x340, 0
                  sb           s11, 48(a0)
                  csrrs        s0, 0x340, s0
                  lhu          s0, 60(a0)
                  sh           gp, 14(a0)
                  lh           s1, 26(a0)
                  csrrw        gp, 0x340, t5
                  sraw         t5, s1, s11
                  c.li         s0, 0
                  lbu          s11, 53(a0)
                  remuw        gp, t5, gp
                  lui          s11, 794205
                  lb           t5, -15(a0)
                  sh           t5, -44(a0)
                  csrrs        t1, 0x340, t1
                  csrrci       s0, 0x340, 12
                  lui          s0, 702709
                  c.srai       s0, 6
                  mulw         gp, gp, t5
                  c.xor        s0, s1
                  csrrsi       t1, 0x340, 0
                  lb           gp, -10(a0)
                  nop
                  lbu          s11, -29(a0)
                  lbu          t5, -4(a0)
                  lb           gp, 61(a0)
                  c.add        s11, t5
                  lb           s1, -41(a0)
                  addw         t5, s0, t5
                  sraiw        s1, t1, 21
                  lh           gp, -58(a0)
                  lbu          gp, 23(a0)
                  nop
                  sb           t5, -14(a0)
                  sb           gp, -3(a0)
                  lbu          t5, 3(a0) #end riscv_hazard_instr_stream_0
                  la           t6, region_0+71 #start riscv_load_store_hazard_instr_stream_4
                  lbu          s10, 86(t6)
                  sb           s4, 86(t6)
                  sb           s5, 12(t6)
                  lb           a1, 12(t6)
                  sb           zero, 12(t6)
                  sb           s11, 12(t6)
                  sb           a6, 79(t6)
                  lb           gp, 79(t6)
                  lbu          t4, 79(t6)
                  lb           s3, 79(t6)
                  lbu          a4, 79(t6)
                  ori          a3, s6, 475
                  lh           sp, 79(t6)
                  lhu          gp, 79(t6)
                  lhu          a1, 79(t6)
                  mulhsu       s8, s10, a6
                  lb           s3, 79(t6)
                  lbu          s2, 79(t6) #end riscv_load_store_hazard_instr_stream_4
                  la           a1, region_0+1043 #start riscv_load_store_hazard_instr_stream_5
                  lbu          t4, 898(a1)
                  sb           s0, 898(a1)
                  c.subw       s1, a4
                  c.subw       s1, a0
                  csrrs        s9, 0x340, a1
                  sb           t4, 898(a1)
                  lb           s3, 898(a1)
                  lb           s4, 898(a1)
                  srlw         a7, s4, a2
                  lb           zero, -489(a1)
                  lhu          s8, -489(a1)
                  sb           t4, 482(a1)
                  lb           sp, -314(a1)
                  lbu          s5, -314(a1)
                  lb           s5, -501(a1)
                  lbu          s0, 502(a1)
                  lb           s3, 502(a1) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_1+941 #start riscv_load_store_hazard_instr_stream_2
                  lb           s6, 9(sp)
                  lwu          s3, -5(sp)
                  sh           s10, 7(sp)
                  lb           s6, -1(sp)
                  sb           s4, -13(sp)
                  lwu          s2, -13(sp)
                  lwu          a4, 11(sp)
                  lh           a3, 11(sp)
                  xori         s5, t6, 1920
                  sb           a0, -15(sp)
                  lbu          s0, -15(sp)
                  lb           s9, -15(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           gp, region_0+513 #start load_store_instr_stream_1
                  la           t5, region_1+343 #start load_store_instr_stream_0
                  sb           s6, -117(t5)
                  sb           s4, 183(t5)
                  lwu          a1, -1(gp)
                  lbu          zero, -215(t5)
                  lb           s5, 6(gp)
                  lb           s9, 2(t5)
                  lh           s10, 187(t5)
                  lbu          s2, 1(gp)
                  lw           a1, 69(t5)
                  lbu          s0, 247(t5)
                  sh           t1, 15(gp)
                  lbu          zero, -36(t5)
                  sb           t0, 3(gp) #end load_store_instr_stream_1
                  lb           t1, 28(t5) #end load_store_instr_stream_0
sub_4_8:          jal          t0, 5f
0:                jal          ra, 10f
1:                jal          t1, 18f
2:                jal          ra, 15f
3:                jal          ra, 4f
4:                c.j          0b
5:                jal          ra, 16f
6:                c.j          14f
7:                c.j          2b
8:                c.j          7b
9:                c.j          8b
10:               jal          ra, 12f
11:               jal          t6, 3b
12:               jal          ra, 1b
13:               jal          t1, 17f
14:               jal          t1, 11b
15:               c.j          6b
16:               jal          t1, 13b
17:               c.j          9b
18:               .4byte 0x00100073 # ebreak
                  la           s5, region_1+914 #start riscv_load_store_rand_instr_stream_6
                  lh           a7, 500(s5)
                  lh           zero, -254(s5)
                  nop
                  lbu          s2, -473(s5)
                  xori         a6, a4, -1975
                  lb           s10, -357(s5)
                  mulhsu       a6, gp, a7
                  srli         s1, s3, 56
                  srai         s10, a0, 7
                  lb           s9, -527(s5)
                  srlw         a6, a5, ra
                  sb           t0, 85(s5)
                  c.srli       a5, 4
                  lbu          t4, 47(s5)
                  lbu          a5, -141(s5)
                  xori         s1, ra, 1545
                  lb           a1, 696(s5)
                  srli         s0, t5, 60
                  lb           s4, 171(s5)
                  fence.i
                  sra          s7, t4, sp
                  lbu          t5, 559(s5)
                  c.srai       a1, 29
                  subw         t4, gp, s6
                  srli         t5, t0, 47
                  csrrci       s9, 0x340, 0
                  mulhsu       t4, gp, t6
                  csrrc        s0, 0x340, s3
                  sb           t3, -109(s5)
                  lb           a7, 1029(s5)
                  and          s4, s5, s1
                  lb           s0, 270(s5) #end riscv_load_store_rand_instr_stream_6
sub_4_10:         jal          t0, 0f
0:                c.j          15f
1:                c.j          10f
2:                c.j          4f
3:                c.j          11f
4:                c.j          18f
5:                c.j          8f
6:                c.j          9f
7:                c.j          3b
8:                c.j          14f
9:                c.j          7b
10:               c.j          5b
11:               jal          ra, 2b
12:               jal          ra, 6b
13:               jal          ra, 16f
14:               jal          ra, 20f
15:               c.j          1b
16:               c.j          17f
17:               jal          s4, 21f
18:               jal          sp, 13b
19:               jal          t0, 12b
20:               jal          t3, 19b
21:               or           s9, sp, t5
                  la           s2, region_0+166 #start load_store_instr_stream_4
                  la           s1, region_0+253 #start load_store_instr_stream_1
                  la           sp, region_0+1682 #start load_store_instr_stream_0
                  sb           s0, -76(s1)
                  la           s7, region_0+1105 #start load_store_instr_stream_3
                  sd           t4, 23(s7)
                  lbu          s9, -216(s1)
                  la           a1, region_0+1975 #start load_store_instr_stream_2
                  sh           t5, -56(sp)
                  lbu          a0, -157(s1)
                  sb           s7, -140(s2)
                  lb           s6, 45(s2)
                  lb           t5, 81(s2)
                  lhu          s10, 48(sp)
                  lwu          t3, 178(s2)
                  lb           a3, 53(sp)
                  lb           t5, 788(s7)
                  lb           a4, 666(s7)
                  sb           s8, 59(sp)
                  lbu          s4, -9(sp)
                  sh           s0, -955(s7)
                  ld           t6, 1(a1)
                  lbu          ra, 175(s2)
                  sh           tp, -90(s2)
                  lb           t3, -53(sp)
                  sh           a0, -79(s1)
                  lb           a0, -17(s2)
                  lb           s0, -24(a1)
                  sb           t1, 47(sp)
                  lbu          a6, -176(s1)
                  lbu          a0, 37(sp)
                  lhu          s11, 74(s2)
                  lwu          gp, 17(a1)
                  lw           t1, -9(s7)
                  sb           s10, 233(s1)
                  lh           s5, -45(a1)
                  lb           s11, -21(a1)
                  sb           s10, -45(a1) #end load_store_instr_stream_2
                  sb           t3, -239(s1) #end load_store_instr_stream_1
                  lbu          s0, -104(s2) #end load_store_instr_stream_4
                  lbu          s8, -690(s7) #end load_store_instr_stream_3
                  lbu          s0, 37(sp) #end load_store_instr_stream_0
                  la           t1, region_0+874 #start load_store_instr_stream_3
                  la           s0, region_0+1414 #start load_store_instr_stream_1
                  la           s10, region_0+1776 #start load_store_instr_stream_4
                  sb           s8, 9(t1)
                  la           a6, region_0+30 #start load_store_instr_stream_0
                  lb           ra, 51(t1)
                  sh           a5, -36(s0)
                  sb           s5, -43(s0)
                  lbu          t5, -3(s10)
                  la           s6, region_0+659 #start load_store_instr_stream_2
                  sh           s9, 6(s10)
                  lhu          sp, 11(s6)
                  sb           s6, 4(s10)
                  lb           ra, -5(a6)
                  sh           a0, 16(s10)
                  sd           a4, -6(s0)
                  sb           a1, 11(s6)
                  lb           sp, -1(a6)
                  lh           s3, -34(s0)
                  sb           ra, 11(s10)
                  lbu          t5, 11(s6)
                  lb           s2, -48(t1)
                  sb           t0, -15(a6)
                  lbu          s8, 1(s0)
                  sb           a4, 7(s6)
                  lhu          s1, -30(t1)
                  sb           tp, -13(s10)
                  sh           s4, -12(s10)
                  lb           t6, -16(s10)
                  lb           t6, 35(t1) #end load_store_instr_stream_3
                  sh           sp, 13(s6)
                  lb           s3, 47(s0)
                  lbu          t4, -51(s0)
                  sb           s1, 3(s10) #end load_store_instr_stream_4
                  lhu          a7, 3(s6) #end load_store_instr_stream_2
                  lbu          s3, -3(a6)
                  sb           sp, 7(a6)
                  sb           t2, -55(s0) #end load_store_instr_stream_1
                  sb           s3, -1(a6) #end load_store_instr_stream_0
                  la           t5, region_1+1366 #start riscv_load_store_hazard_instr_stream_0
                  lb           s8, -775(t5)
                  sb           s0, -775(t5)
                  sb           s10, -775(t5)
                  lb           a0, -775(t5)
                  lb           s5, -775(t5)
                  lbu          sp, -775(t5)
                  sb           s6, -775(t5)
                  lb           s5, -775(t5)
                  lb           s2, -775(t5)
                  lb           t6, -775(t5)
                  addiw        a6, t1, -1726
                  sb           s11, -775(t5)
                  sb           sp, -775(t5)
                  lbu          a5, -775(t5)
                  lb           s6, -775(t5)
                  sb           a0, -775(t5) #end riscv_load_store_hazard_instr_stream_0
                  la           s5, region_1+1940 #start riscv_load_store_rand_instr_stream_5
                  sb           t3, 16(s5)
                  lbu          s4, 33(s5)
                  lbu          a1, -16(s5)
                  add          s3, ra, a5
                  ori          s10, s2, -1717
                  remw         t5, zero, s3
                  lw           s10, -48(s5)
                  lhu          s0, -2(s5)
                  sb           t1, 49(s5)
                  lb           s8, -43(s5)
                  mul          a0, t0, t6
                  c.slli       s2, 28
                  sb           s0, -29(s5)
                  csrrsi       s10, 0x340, 20
                  lbu          s3, 46(s5)
                  lb           t4, 55(s5)
                  sd           zero, 52(s5)
                  addiw        t4, a4, 1687
                  lb           t6, -42(s5)
                  sll          t0, s3, s6
                  sltu         a5, sp, t5
                  lui          a6, 566445
                  sraiw        a5, s9, 29
                  rem          s10, t3, a4
                  lbu          t5, -13(s5)
                  or           a1, sp, t3
                  lb           s9, -31(s5)
                  sraw         s0, s8, a2
                  sb           a6, 19(s5)
                  lb           a4, 19(s5)
                  lbu          s1, -5(s5)
                  sraw         s6, ra, t6
                  c.lui        a1, 15
                  lhu          s0, 14(s5)
                  lbu          t6, -61(s5)
                  csrrc        s6, 0x340, gp
                  sb           s8, 28(s5)
                  subw         t5, a6, s0
                  lbu          t3, 15(s5)
                  c.addiw      s2, 21
                  c.and        a0, a3
                  lb           t4, 29(s5) #end riscv_load_store_rand_instr_stream_5
                  addi         a0, zero, -3 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_30_0_t:     c.lui        t3, 13
                  addi         a0, a0, 3 #update loop 0 counter
                  c.beqz       a0, sub_4_30_0_t #branch for loop 0
                  rem          t0, a4, a3
                  la           a5, region_1+1464 #start riscv_load_store_hazard_instr_stream_3
                  mulh         ra, a3, s1
                  divu         s4, a4, s0
                  lb           sp, -94(a5)
                  sraiw        gp, s8, 4
                  lbu          ra, -94(a5)
                  sb           ra, -94(a5)
                  sb           s2, -94(a5)
                  c.addi4spn   s1, sp, 752
                  lbu          s10, -73(a5)
                  lbu          ra, -73(a5)
                  srai         t0, s7, 5
                  lb           s8, -73(a5)
                  ori          t4, gp, 955
                  lhu          s6, 110(a5)
                  sw           a1, -244(a5)
                  lb           t1, -244(a5)
                  lw           s7, -244(a5)
                  c.sd         a3, 160(a5)
                  lhu          t6, 160(a5)
                  sb           a1, -214(a5)
                  lhu          s2, -214(a5)
                  lhu          s2, -214(a5)
                  lb           a6, -125(a5) #end riscv_load_store_hazard_instr_stream_3
                  addi         s1, zero, 4 #init loop 0 counter
                  rem          a5, t4, s1
                  csrrci       t1, 0x340, 0
                  nop
                  c.and        a1, a4
                  mulw         s0, s7, a5
                  fence.i
                  addi         zero, zero, 0 #init loop 0 limit
                  remu         t3, t1, gp
                  auipc        s5, 176808
                  srliw        s7, s8, 27
sub_4_29_0_t:     c.mv         ra, gp
                  addi         s1, s1, -4 #update loop 0 counter
                  addi         t1, a6, 1349
                  c.bnez       s1, sub_4_29_0_t #branch for loop 0
                  csrrci       s2, 0x340, 0
                  la           sp, region_1+1517 #start riscv_hazard_instr_stream_3
                  fence.i
                  c.mv         t0, ra
                  sllw         t0, a7, s0
                  lwu          s6, 59(sp)
                  csrrc        s0, 0x340, s0
                  or           ra, ra, s6
                  c.ebreak;c.nop;
                  sll          s0, s6, s0
                  lbu          t0, 235(sp)
                  lb           s9, -210(sp)
                  subw         ra, t0, s0
                  sllw         s0, ra, s9
                  sb           ra, -78(sp)
                  sb           s0, 200(sp)
                  subw         t0, a7, ra
                  mulhsu       a7, ra, t0
                  lhu          ra, -151(sp)
                  lhu          t0, -77(sp)
                  lb           t0, -53(sp)
                  sb           ra, -190(sp)
                  c.and        s0, s0
                  sltiu        a7, s9, -2006
                  subw         s0, t0, ra
                  or           a7, s6, ra
                  lw           ra, 167(sp)
                  auipc        t0, 833312
                  lhu          t0, -61(sp)
                  c.li         ra, -1
                  lb           a7, 130(sp)
                  lb           s6, 121(sp)
                  lbu          ra, -194(sp) #end riscv_hazard_instr_stream_3
                  la           gp, region_0+352 #start load_store_instr_stream_1
                  lbu          a4, -61(gp)
                  lw           t3, -16(gp)
                  la           a5, region_0+756 #start load_store_instr_stream_0
                  lb           a0, -9(gp)
                  lb           sp, -14(a5)
                  sh           ra, 16(gp)
                  lb           t1, -44(gp)
                  sb           s9, -10(a5)
                  lhu          s6, 10(a5)
                  lbu          a3, -8(gp)
                  sb           a6, -5(a5)
                  sw           t2, -40(gp) #end load_store_instr_stream_1
                  lbu          a7, 1(a5) #end load_store_instr_stream_0
                  la           t4, region_0+1949 #start riscv_load_store_hazard_instr_stream_1
                  lbu          s1, 3(t4)
                  fence.i
                  sh           s1, 3(t4)
                  mulhu        s0, s2, a0
                  addiw        a3, ra, -1753
                  lw           ra, 3(t4)
                  lh           s6, 3(t4)
                  csrrw        zero, 0x340, s10
                  c.andi       s0, -1
                  sltu         s6, s9, zero
                  lh           s8, 3(t4)
                  sh           t5, 3(t4)
                  ld           s6, 3(t4)
                  slli         s2, ra, 14
                  lw           gp, 3(t4)
                  lw           t6, 3(t4)
                  lbu          s3, 3(t4)
                  lw           sp, 3(t4) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+431 #start riscv_load_store_rand_instr_stream_4
                  csrrci       gp, 0x340, 0
                  lwu          s1, -7(sp)
                  sh           ra, 63(sp)
                  sltiu        s9, a0, 78
                  sb           t4, 30(sp)
                  lb           t1, -15(sp)
                  sh           s0, -27(sp)
                  sb           a3, 53(sp)
                  c.addw       s1, s1
                  subw         s7, s10, a6
                  add          a7, s4, t1
                  sh           s3, -1(sp)
                  lw           a1, 45(sp)
                  srli         s3, t3, 22
                  remw         s5, t3, a3
                  lbu          ra, 12(sp)
                  mulhsu       t0, t6, t3
                  nop
                  sra          a3, gp, a0
                  sb           s6, 48(sp)
                  remu         a1, a1, s4
                  divuw        zero, s11, t3
                  c.addw       s1, s0
                  andi         s5, a5, -494
                  lbu          t5, 11(sp)
                  c.andi       a3, -1
                  sb           s6, -33(sp)
                  lbu          t5, -1(sp) #end riscv_load_store_rand_instr_stream_4
                  la           t5, region_0+588 #start load_store_instr_stream_2
                  la           t4, region_0+1640 #start load_store_instr_stream_1
                  sh           zero, 124(t5)
                  la           s9, region_0+333 #start load_store_instr_stream_0
                  la           a5, region_0+79 #start load_store_instr_stream_3
                  sb           a4, -4(s9)
                  lb           a4, 16(s9)
                  sb           ra, 388(a5)
                  lbu          s10, 5(s9)
                  sw           sp, 1813(a5)
                  lhu          t3, 10(t4)
                  lb           s10, -163(t5)
                  lbu          s2, -5(t4)
                  lhu          t1, 27(a5)
                  lbu          t0, -14(t4)
                  lb           a3, 43(t5)
                  ld           s5, 204(t5)
                  sw           s2, 12(t4)
                  sb           gp, 8(s9)
                  sh           a6, 147(a5)
                  sb           t1, 2(s9)
                  lbu          t0, 18(t5)
                  sb           a1, 558(a5)
                  lb           s5, -2(s9)
                  sh           a5, 34(t5) #end load_store_instr_stream_2
                  lb           s5, -3(t4)
                  lbu          s7, 15(t4) #end load_store_instr_stream_1
                  sb           a1, 860(a5) #end load_store_instr_stream_3
                  lhu          s5, -7(s9)
                  sh           s3, -15(s9) #end load_store_instr_stream_0
sub_4_7:          jal          t0, 6f
0:                jal          t0, 13f
1:                c.j          16f
2:                c.j          5f
3:                jal          ra, 2b
4:                c.j          17f
5:                jal          ra, 23f
6:                jal          sp, 10f
7:                jal          ra, 21f
8:                c.j          20f
9:                c.j          11f
10:               c.j          14f
11:               c.j          7b
12:               jal          s8, 8b
13:               jal          t1, 12b
14:               jal          t1, 19f
15:               c.j          4b
16:               jal          t1, 22f
17:               jal          ra, 18f
18:               jal          sp, 1b
19:               c.j          3b
20:               c.j          9b
21:               c.j          24f
22:               c.j          0b
23:               c.j          15b
24:               srli         t1, tp, 51
                  la           s1, region_1+620 #start riscv_hazard_instr_stream_1
                  sraw         a5, s0, s0
                  lbu          a5, -11(s1)
                  slt          a5, t3, s9
                  subw         s10, s9, s0
                  .4byte 0x00100073 # ebreak
                  sb           s10, 9(s1)
                  c.srai       s0, 21
                  mulw         s0, s9, s10
                  sb           t3, -2(s1)
                  divuw        t3, s10, s0
                  sh           s9, 14(s1)
                  lhu          s9, 0(s1)
                  lb           s10, 3(s1)
                  csrrc        t3, 0x340, t3
                  sb           sp, -3(s1)
                  sb           s0, -7(s1)
                  rem          s9, s0, t3
                  lb           a5, 11(s1)
                  lb           sp, -6(s1)
                  c.sw         s0, 16(s1)
                  sub          sp, s9, t3
                  c.slli       s9, 24
                  csrrc        s9, 0x340, s9
                  c.lw         a5, 4(s1)
                  divuw        s9, sp, a5
                  c.add        s10, a5
                  and          a5, t3, s0
                  sb           sp, 15(s1)
                  c.addi       s0, -1
                  c.mv         t3, sp
                  subw         s9, s9, t3
                  sllw         s9, sp, a5
                  c.and        a5, a5
                  csrrw        s9, 0x340, t3
                  c.ebreak;c.nop;
                  mulw         s0, sp, a5
                  sb           a5, -11(s1)
                  c.li         s0, 22
                  csrrwi       a5, 0x340, 25
                  c.addi4spn   s0, sp, 640
                  c.addi4spn   a5, sp, 176
                  sllw         a5, t3, sp
                  lwu          a5, 12(s1)
                  lbu          sp, 9(s1)
                  and          a5, s10, s10
                  lbu          s9, 9(s1) #end riscv_hazard_instr_stream_1
                  la           sp, region_0+952 #start riscv_load_store_rand_instr_stream_2
                  div          s2, s5, s1
                  lw           s4, -208(sp)
                  c.sdsp       a2, 32(sp)
                  c.add        s8, s7
                  divuw        s10, zero, a2
                  c.addw       a5, a3
                  sh           s9, 74(sp)
                  sub          s1, s9, a3
                  sb           t2, 47(sp)
                  nop
                  lb           s5, 245(sp)
                  lhu          s7, -32(sp)
                  addiw        t5, s11, -509
                  c.ldsp       a3, 8(sp)
                  sll          s1, s10, a2
                  lbu          a1, -10(sp)
                  sb           a1, -50(sp)
                  lbu          s10, 193(sp)
                  srl          a1, a0, a7
                  andi         s6, t6, 812
                  lui          s8, 846955
                  addw         gp, s10, sp
                  lh           s1, 196(sp)
                  lb           s6, 187(sp)
                  c.or         a0, s0
                  ld           s4, -24(sp)
                  divuw        a7, s7, a1
                  c.ldsp       t1, 176(sp)
                  c.xor        a3, a3
                  lwu          s0, -96(sp)
                  add          zero, t4, s8
                  sh           t0, -92(sp)
                  sh           s1, -196(sp)
                  srl          t3, s11, s8
                  sb           a6, 77(sp)
                  c.swsp       s3, 76(sp)
                  lbu          a1, 91(sp)
                  lh           a5, 86(sp)
                  sh           a2, 188(sp)
                  sh           t3, -242(sp)
                  lh           s8, -68(sp) #end riscv_load_store_rand_instr_stream_2
sub_4_13:         jal          t0, 14f
0:                jal          t0, 17f
1:                jal          ra, 12f
2:                c.j          10f
3:                c.j          18f
4:                c.j          8f
5:                jal          ra, 9f
6:                c.j          3b
7:                c.j          11f
8:                c.j          21f
9:                jal          ra, 6b
10:               jal          ra, 4b
11:               c.j          13f
12:               jal          t1, 15f
13:               jal          ra, 2b
14:               jal          s2, 1b
15:               c.j          20f
16:               jal          t1, 5b
17:               c.j          7b
18:               jal          ra, 19f
19:               c.j          0b
20:               jal          s4, 16b
21:               add          a1, ra, t5
                  la           s6, region_1+892 #start riscv_load_store_rand_instr_stream_1
                  auipc        a3, 357760
                  lbu          s8, -11(s6)
                  lhu          a4, 10(s6)
                  lh           s2, 16(s6)
                  lb           a4, 3(s6)
                  sh           s4, -10(s6)
                  div          t6, t2, s8
                  lh           s9, 2(s6)
                  lbu          t3, -14(s6)
                  and          sp, s2, s3
                  sltu         a4, zero, a6
                  lb           s0, 11(s6)
                  lwu          t4, 12(s6)
                  srli         a0, t6, 9
                  lb           s2, 11(s6)
                  lbu          t3, 5(s6)
                  sb           s4, 5(s6)
                  lbu          t4, -5(s6)
                  lb           t5, -15(s6)
                  c.addw       a4, s0
                  lbu          zero, 16(s6)
                  sw           t0, 4(s6)
                  andi         s3, s3, 1148
                  lb           s7, 13(s6)
                  c.xor        a1, s0
                  c.ebreak;c.nop;
                  lbu          gp, 16(s6)
                  lb           sp, -15(s6)
                  lbu          t5, 3(s6)
                  lw           t1, -8(s6)
                  lbu          t5, -16(s6)
                  lb           s9, 9(s6)
                  lb           s1, 8(s6)
                  lh           a1, 8(s6)
                  divuw        t1, a4, t5
                  lbu          s2, -7(s6)
                  sb           a3, 15(s6) #end riscv_load_store_rand_instr_stream_1
                  la           s5, region_0+297 #start riscv_hazard_instr_stream_2
                  c.addi       ra, -1
                  lb           ra, -10(s5)
                  sra          s4, ra, a1
                  ori          s1, t5, 1974
                  sra          a4, a1, s4
                  sb           s1, -14(s5)
                  srlw         s1, s1, s4
                  addiw        ra, a4, -363
                  lh           s4, -7(s5)
                  mulw         ra, s1, a4
                  remw         s1, s1, t5
                  add          s1, t5, s4
                  c.subw       s1, s1
                  lhu          t5, -5(s5)
                  sb           a1, -3(s5)
                  addi         s1, s1, -445
                  lb           t5, 10(s5)
                  sb           ra, 4(s5)
                  c.addw       a4, s1
                  srli         a4, a4, 39
                  .4byte 0x00100073 # ebreak
                  sb           t5, 5(s5)
                  sh           a1, -11(s5)
                  c.mv         a4, a1
                  c.nop
                  sd           a1, 7(s5)
                  sltiu        a1, a1, -1240
                  lb           a1, 14(s5)
                  sb           t5, -2(s5)
                  divu         ra, ra, a4
                  ld           a1, -1(s5)
                  sh           ra, 15(s5)
                  sraw         s4, s4, t5
                  srliw        t5, t5, 6
                  mulhsu       s1, ra, a1
                  c.and        s1, a4
                  c.add        ra, ra
                  sb           s1, -15(s5)
                  csrrci       a1, 0x340, 0
                  lbu          t5, -6(s5)
                  lb           t5, 5(s5)
                  lb           s4, -8(s5) #end riscv_hazard_instr_stream_2
                  la           a6, region_1+1379 #start load_store_instr_stream_0
                  la           s5, region_0+315 #start load_store_instr_stream_1
                  sh           a1, 131(s5)
                  lhu          s3, -1(a6)
                  sb           gp, -20(s5)
                  lh           a3, -45(s5)
                  lh           s9, 5(a6)
                  sb           s9, 11(a6)
                  lb           t1, 14(a6)
                  lh           s2, -9(a6)
                  lb           a7, -120(s5)
                  sb           t1, -14(a6)
                  sd           t6, 205(s5) #end load_store_instr_stream_1
                  sb           s10, -6(a6)
                  sb           s11, -10(a6)
                  lh           a7, 3(a6) #end load_store_instr_stream_0
                  la           sp, region_0+416 #start riscv_hazard_instr_stream_5
                  lbu          s10, 23(sp)
                  lbu          a6, 22(sp)
                  addw         s10, s10, s2
                  lhu          a7, -58(sp)
                  c.sdsp       a4, 152(sp)
                  c.srli       a4, 13
                  lb           s5, 121(sp)
                  lbu          s2, 145(sp)
                  add          a4, s5, s2
                  lb           s2, -161(sp)
                  mulw         a4, a6, a6
                  lb           s2, -17(sp)
                  c.sdsp       s5, 208(sp)
                  sb           s10, 93(sp)
                  c.sdsp       s5, 8(sp)
                  srliw        a6, s10, 0
                  sh           s5, -206(sp)
                  sltiu        a6, s10, 1999
                  or           a6, a6, s2
                  slliw        s5, a6, 1
                  lbu          a6, -9(sp)
                  nop
                  sb           s5, 150(sp)
                  sb           a4, 67(sp)
                  sb           s10, 123(sp)
                  lbu          s10, 93(sp)
                  sb           a4, -139(sp)
                  lh           a4, -66(sp)
                  lbu          s10, -190(sp)
                  lb           a4, -116(sp)
                  lbu          a6, 23(sp)
                  lh           s10, 114(sp)
                  sw           s10, -124(sp)
                  lb           a4, 139(sp)
                  c.sdsp       a6, 136(sp)
                  srli         s10, a4, 49
                  sb           s2, 247(sp)
                  csrrwi       a4, 0x340, 9
                  c.srli       a4, 15
                  sw           s5, -68(sp)
                  .4byte 0x00100073 # ebreak
                  sb           s2, 145(sp)
                  sb           a4, 237(sp) #end riscv_hazard_instr_stream_5
                  la           t0, region_1+991 #start load_store_instr_stream_1
                  sw           s6, -59(t0)
                  la           s7, region_0+1278 #start load_store_instr_stream_0
                  sb           s6, -20(t0)
                  lb           t4, -48(t0)
                  lh           t6, 17(t0)
                  sb           s11, -128(s7)
                  lb           a7, 14(s7)
                  lh           s8, 15(t0)
                  sh           s4, -34(s7)
                  lbu          s0, -20(t0)
                  sd           sp, 41(t0)
                  lbu          s8, -60(t0)
                  sd           a2, 226(s7)
                  lbu          a6, -21(t0)
                  sb           t3, 33(t0) #end load_store_instr_stream_1
                  sd           s2, 114(s7) #end load_store_instr_stream_0
                  addi         a1, zero, 6 #init loop 1 counter
                  c.or         a4, a5
                  mulhsu       a0, s2, s7
                  fence.i
                  srl          a6, s7, gp
                  mulw         s4, s3, sp
                  slt          s2, t3, s3
                  c.lui        s11, 6
                  addi         zero, zero, 0 #init loop 1 limit
                  sraw         a0, t6, a4
sub_4_32_1_t:     remuw        s3, s11, a5
                  addi         a1, a1, -6 #update loop 1 counter
                  csrrsi       s8, 0x340, 22
                  fence
                  c.srai       s1, 13
                  addi         a7, zero, 7 #init loop 0 counter
                  addi         t5, zero, -11 #init loop 0 limit
                  c.addiw      s2, -1
sub_4_32_0_t:     c.add        a6, t3
                  c.and        a3, a5
                  addi         a7, a7, -4 #update loop 0 counter
                  bge          a7, t5, sub_4_32_0_t #branch for loop 0
                  fence
                  c.bnez       a1, sub_4_32_1_t #branch for loop 1
                  csrrw        t6, 0x340, a6
                  la           t4, region_0+994 #start riscv_hazard_instr_stream_6
                  lw           a4, -894(t4)
                  c.mv         t1, s2
                  sb           s11, 525(t4)
                  lbu          s5, -605(t4)
                  sh           s2, 588(t4)
                  lhu          s3, 56(t4)
                  sh           a4, -184(t4)
                  mul          t1, s5, t1
                  sw           a4, 666(t4)
                  lb           s3, 891(t4)
                  nop
                  sw           a4, 570(t4)
                  c.slli       s5, 13
                  lb           s5, 1001(t4)
                  lb           s5, -560(t4)
                  andi         s2, s5, -477
                  lb           s3, 858(t4)
                  lb           s5, -924(t4)
                  c.ebreak;c.nop;
                  lb           a4, -907(t4)
                  sw           t1, 578(t4)
                  fence.i
                  lb           s5, -585(t4)
                  div          s11, s2, s11
                  lb           s3, -924(t4)
                  c.li         s11, -1
                  lb           t1, 954(t4)
                  lbu          s2, 257(t4)
                  lb           a4, -75(t4)
                  lw           s5, 110(t4)
                  sub          s5, s5, s2
                  lbu          s3, -121(t4)
                  lbu          t1, 155(t4)
                  subw         s5, s2, t1
                  sb           a4, 610(t4)
                  divw         s11, a4, t1
                  mulh         s2, s3, s3
                  lb           s3, -109(t4)
                  slti         a4, t1, 166
                  fence.i
                  csrrw        a4, 0x340, s3
                  lhu          a4, 384(t4)
                  sb           s11, 987(t4)
                  c.sub        a4, a4
                  c.addi       s2, 4
                  addiw        s3, a4, -164
                  addi         a4, a4, 1231
                  lb           s11, 121(t4)
                  c.subw       a4, a4
                  c.xor        a4, a4
                  divu         s2, s11, s2
                  sb           s5, -685(t4) #end riscv_hazard_instr_stream_6
                  la           t4, region_0+1244 #start load_store_instr_stream_1
                  la           a4, region_1+1489 #start load_store_instr_stream_0
                  sd           a6, -17(a4)
                  sh           s11, -1198(t4)
                  sb           a5, -107(t4)
                  sw           a2, -200(t4)
                  sb           t0, 2(a4)
                  ld           s7, 412(t4)
                  lb           a6, 46(a4)
                  lbu          a1, -439(t4)
                  lbu          a7, 52(a4)
                  sb           gp, 8(a4)
                  sh           tp, -184(t4)
                  sb           a3, -54(a4)
                  sb           a7, -52(a4)
                  sb           a0, 677(t4)
                  sb           s9, -62(a4)
                  lwu          s3, 692(t4)
                  sb           ra, -1008(t4)
                  lb           gp, -249(t4) #end load_store_instr_stream_1
                  sb           s11, 38(a4) #end load_store_instr_stream_0
                  divw         s6, ra, s10
                  c.slli       s0, 21
                  nop
                  c.andi       a4, 21
                  bltu         s11, s10, 7f
                  blt          zero, t3, 23f
                  c.slli       s1, 2
7:                srliw        s7, s7, 31
                  c.sub        s1, s0
                  c.lui        t6, 5
                  csrrwi       zero, 0x340, 30
                  slli         s6, gp, 10
                  csrrc        a3, 0x340, a5
                  c.addw       a5, a0
                  csrrwi       t6, 0x340, 30
                  remu         s4, s3, s1
                  xori         t6, sp, -521
                  csrrw        s5, 0x340, a6
                  subw         t3, s3, t2
                  addi         a7, s2, 1065
                  remu         s2, s2, s5
                  c.add        t5, t6
                  sraw         s6, s3, s3
23:               beq          s1, s2, 27f
                  c.andi       a0, -1
                  add          a0, t0, a4
                  la           sp, region_0+927 #start riscv_load_store_hazard_instr_stream_6
                  sb           t2, -94(sp)
                  sb           a0, -94(sp)
                  sraiw        s7, s5, 10
                  lb           a6, -94(sp)
                  lbu          a1, -94(sp)
                  sb           a2, -94(sp)
                  lbu          gp, -94(sp)
                  lbu          s2, -94(sp)
                  lbu          a1, -94(sp)
                  remu         zero, s5, t1
                  lbu          s11, -94(sp)
                  and          s7, s8, s6
                  mulhu        s1, s11, a0
                  sb           t2, 84(sp) #end riscv_load_store_hazard_instr_stream_6
                  srli         a1, t5, 39
27:               c.sub        a0, a4
                  .4byte 0x00100073 # ebreak
                  c.srai       s1, 3
                  blt          s6, s4, 37f
                  nop
                  c.ebreak;c.nop;
                  c.andi       a4, -1
                  csrrci       ra, 0x340, 0
                  sltu         gp, s3, s6
                  remw         s6, a2, a1
37:               remu         s8, s7, s10
                  csrrci       s1, 0x340, 0
                  and          s8, s3, ra
                  mulhsu       s3, t0, s9
                  andi         s7, sp, -1477
                  c.srai       s0, 21
                  mulhsu       s7, a0, sp
                  srlw         a4, t6, t6
                  c.add        t6, s7
                  c.nop
                  c.bnez       a0, 60f
                  mulh         t5, t0, t2
                  addw         s8, s1, s1
                  c.bnez       a0, 68f
                  divuw        zero, s6, t0
                  mulh         s4, s6, a1
                  bltu         a1, t2, 69f
                  and          s7, sp, s7
                  c.andi       a0, 20
                  blt          a6, tp, 71f
                  sraiw        s11, s11, 18
                  c.nop
                  divu         ra, s5, t3
60:               mulhsu       s3, s6, a1
                  sllw         a5, s11, a3
                  divu         s1, t2, a5
                  and          gp, ra, tp
                  srl          s0, tp, s7
                  lui          a5, 122685
                  xori         s6, zero, -1572
                  srli         a6, s2, 22
68:               srliw        t0, zero, 23
69:               divw         s9, s11, t1
                  rem          s8, zero, s6
71:               c.mv         a5, s7
                  andi         a3, a3, -2017
                  mulhsu       s11, t0, s9
                  c.addw       s0, s1
                  addi         t5, t3, 1223
                  srlw         a6, a5, t1
                  addi         s4, t3, -66
                  xori         t1, s3, 1719
                  fence.i
                  srai         t3, t3, 54
                  xor          a7, s9, s8
                  lui          a4, 902081
                  c.sub        s0, a3
                  remuw        s0, s7, a5
                  remu         s0, s0, t6
                  c.sub        a5, a1
                  c.addi       s4, 25
                  c.add        a3, a0
                  sltu         gp, a0, s11
                  sllw         s4, t5, sp
                  srl          s10, t2, sp
                  bne          s3, s7, 107f
                  or           s4, ra, t1
                  slt          a5, s7, a7
                  c.slli       s8, 13
                  sraiw        t0, s9, 25
                  c.addi16sp   sp, 192
                  c.ebreak;c.nop;
                  c.sub        s1, a1
                  bge          s0, s1, 119f
                  div          a4, s11, a0
                  sll          a4, s10, tp
                  srai         s5, s2, 29
                  mulhsu       t0, tp, a3
                  c.addi       s6, -1
                  c.or         a0, a5
107:              divuw        s5, a4, s8
                  sll          s8, t4, zero
                  slliw        s8, a1, 20
                  sltiu        s6, s8, 907
                  srli         a6, a6, 41
                  c.or         a4, s1
                  rem          a6, t6, a6
                  sub          a6, a1, t5
                  bgeu         s11, t5, 120f
                  sra          s4, t0, a0
                  c.slli       s7, 19
                  blt          t5, a7, 119f
119:              divuw        a6, t2, t6
120:              csrrw        s4, 0x340, t4
                  addw         a1, a0, a5
                  c.bnez       a0, 125f
                  sllw         s3, s1, t2
                  c.and        s1, a3
125:              srai         s1, a5, 25
                  lui          t4, 694007
                  c.subw       s0, s0
                  beq          s5, s0, 148f
                  csrrc        a0, 0x340, s5
                  remu         gp, a5, ra
                  c.li         a1, -1
                  slliw        s0, s2, 3
                  c.addi       a5, -1
                  mulw         ra, s11, s5
                  .4byte 0x00100073 # ebreak
                  c.sub        s0, a1
                  c.bnez       a4, 154f
                  c.xor        s0, a2
                  srl          s3, s1, t2
                  c.addi       a5, 8
                  slti         t0, zero, -1272
                  c.subw       a1, a0
                  c.xor        a4, a4
                  or           a0, ra, s10
                  auipc        s7, 888552
                  c.andi       s1, 2
                  sraw         t3, a1, s11
148:              c.addi16sp   sp, -16
                  mulh         t4, s8, s6
                  c.subw       a5, a5
                  div          gp, s11, a5
                  andi         t1, ra, 1037
                  addiw        ra, t1, 1656
154:              csrrsi       a0, 0x340, 24
                  c.srai       a0, 22
                  addi         t0, ra, -992
                  addi         t1, s2, -3
                  slli         gp, a1, 36
                  srli         s4, t0, 29
                  divu         s8, s2, a2
                  blt          s4, s1, 175f
                  fence
                  div          s11, s10, gp
                  beq          t1, t5, 174f
                  c.and        s1, a1
                  addw         t6, a0, t2
                  sltiu        s5, t6, -2015
                  or           a1, s0, t5
                  xori         a4, s6, 398
                  mulw         t0, ra, s5
                  c.ebreak;c.nop;
                  c.srai       a5, 20
                  c.addw       a1, s0
174:              sll          t1, t3, a0
175:              and          s5, s0, s7
                  fence.i
                  csrrwi       t1, 0x340, 5
                  and          s6, s0, s3
                  c.addw       a4, a1
                  bne          t2, a0, 182f
                  csrrwi       sp, 0x340, 29
182:              c.addi16sp   sp, 16
                  nop
                  divuw        t4, a2, t5
                  c.or         s0, a5
                  c.andi       a3, 25
                  .4byte 0x00100073 # ebreak
                  divw         s2, a3, a0
                  rem          ra, a5, s5
                  sltiu        s8, s0, 1593
                  bne          t1, zero, 196f
                  .4byte 0x00100073 # ebreak
                  c.andi       a4, 4
                  srlw         ra, t6, s10
                  c.bnez       a0, 197f
196:              slti         a5, a6, 1121
197:              bge          t5, s9, 212f
                  remu         t4, s1, gp
                  csrrsi       s8, 0x340, 0
                  c.srli       a1, 17
                  divw         t3, t5, s7
                  addi         s1, t6, 274
                  bne          s11, sp, 221f
                  c.xor        a1, a4
                  c.srli       s0, 18
                  srlw         t1, t3, a0
                  div          s4, zero, t6
                  fence
                  fence
                  fence.i
                  c.sub        a5, a0
212:              and          s10, s0, a0
                  addi         a5, gp, 1595
                  c.addiw      a1, -1
                  c.slli       a0, 8
                  sub          gp, s6, t4
                  sraw         t4, s5, t6
                  slti         s6, s2, -1950
                  slliw        gp, s10, 9
                  mulh         ra, s6, a3
221:              sltu         s8, s7, tp
                  c.slli       t4, 28
                  c.beqz       a1, 236f
                  fence
                  divw         s11, a7, t6
                  sllw         zero, s4, t0
                  c.bnez       a1, 246f
                  c.ebreak;c.nop;
                  c.subw       s0, a0
                  or           t4, s11, t2
                  bne          a6, s9, 235f
                  c.srai       a5, 11
                  auipc        ra, 659132
                  ori          zero, a5, -2041
235:              xor          s6, t6, a3
236:              slti         t3, a1, 79
                  xori         s11, t0, -1320
                  sraw         s5, s4, s7
                  c.lui        t4, 18
                  subw         t4, sp, a5
                  div          s5, a7, s4
                  c.addi       gp, 11
                  c.slli       s11, 15
                  bge          a1, a1, 250f
                  sub          ra, s9, t4
246:              beq          s10, s5, 260f
                  srl          s2, gp, s0
                  ori          s11, t5, -454
                  mulhsu       s5, s10, a2
250:              c.or         a3, a5
                  mulhsu       a0, s10, zero
                  sltiu        t4, zero, -174
                  c.andi       s1, -1
                  c.addi16sp   sp, 400
                  rem          ra, t1, a3
                  sll          t1, a2, s3
                  nop
                  c.add        s5, t0
                  srlw         s11, a4, a4
260:              bne          a1, t1, 274f
                  sraiw        t5, s11, 22
                  srl          s8, a2, a1
                  bge          a2, s2, 266f
                  c.addiw      t4, -1
                  c.and        a0, a2
266:              rem          s5, tp, a6
                  c.sub        a3, s0
                  or           s8, s10, t2
                  c.and        a0, a5
                  c.li         s5, -1
                  sltu         zero, sp, gp
                  la           a3, region_1+605 #start load_store_instr_stream_0
                  lb           a1, 800(a3)
                  la           s5, region_0+318 #start load_store_instr_stream_1
                  lbu          t5, 1321(a3)
                  sh           t5, 6(s5)
                  sb           t0, 848(a3)
                  lb           t0, 56(s5)
                  lb           sp, -17(s5)
                  lb           t0, -45(s5)
                  lhu          s9, -259(a3)
                  lhu          s11, 20(s5)
                  lbu          s11, -459(a3)
                  lb           a5, 53(s5)
                  lhu          gp, -50(s5)
                  lb           s2, -32(s5)
                  lbu          s11, -37(s5) #end load_store_instr_stream_1
                  sb           a3, 984(a3) #end load_store_instr_stream_0
                  c.addi4spn   a5, sp, 304
                  rem          ra, s2, a2
274:              c.li         t0, 11
                  srl          s6, gp, s8
                  bltu         t3, a2, 287f
                  divu         a6, gp, ra
                  csrrs        a6, 0x340, a3
                  fence.i
                  mulh         t6, a3, a4
                  csrrs        a6, 0x340, s0
                  auipc        s10, 84433
                  xori         t5, s2, 14
                  xor          t1, t2, s9
                  sub          a0, a7, s6
                  c.beqz       s1, 300f
287:              c.slli       s11, 20
                  csrrci       ra, 0x340, 0
                  csrrsi       s7, 0x340, 0
                  c.ebreak;c.nop;
                  c.addi       s3, -1
                  mulh         zero, s1, s6
                  mulh         a3, s5, s0
                  c.addi4spn   a0, sp, 128
                  srai         t4, a4, 24
                  c.andi       s0, -1
                  slt          s7, s4, t0
                  c.beqz       a3, 313f
                  and          gp, s9, s1
300:              csrrw        zero, 0x340, zero
                  csrrs        zero, 0x340, a5
                  c.addi       s9, 10
                  c.srli       a5, 28
                  slti         gp, s7, 515
                  and          a5, a6, t6
                  fence.i
                  sraw         s10, s6, a4
                  slt          s3, s10, s3
                  c.add        a7, s3
                  divu         ra, a2, t0
                  mulw         ra, gp, t3
                  c.lui        s3, 8
313:              csrrw        s1, 0x340, t5
                  csrrc        s6, 0x340, a4
                  add          gp, s6, a7
                  c.srai       a5, 28
                  bne          t4, t1, 337f
                  slti         a5, gp, 817
                  c.andi       a4, 19
                  srl          t0, s1, a7
                  c.beqz       a3, 334f
                  andi         a7, s5, 1332
                  mul          ra, s0, sp
                  divu         s8, s7, s9
                  slt          ra, s6, sp
                  c.mv         s8, s1
                  srli         gp, t0, 28
                  mulhsu       s6, s11, sp
                  mulw         t5, zero, tp
                  and          s2, zero, t2
                  bge          s9, t3, 334f
                  c.mv         t4, a1
                  addi         s5, t4, 156
334:              fence.i
                  rem          s7, a5, t1
                  csrrsi       s11, 0x340, 6
337:              mulhsu       zero, a3, s7
                  c.ebreak;c.nop;
sub_4_9:          jal          t0, 4f
0:                c.j          1f
1:                c.j          7f
2:                c.j          0b
3:                jal          ra, 5f
4:                jal          ra, 3b
5:                jal          ra, 6f
6:                jal          ra, 8f
7:                jal          s1, 9f
8:                c.j          2b
9:                jal          a1, 10f
10:               csrrsi       a3, 0x340, 22
                  lui          s10, 145336
                  srai         ra, s2, 44
                  subw         zero, s5, a7
                  c.addw       a1, a4
                  c.addi       a4, -1
                  srai         s8, s8, 20
                  auipc        s4, 717591
                  fence.i
                  csrrc        s7, 0x340, a4
                  srl          a6, sp, t1
                  remu         s2, t2, a6
                  c.and        s0, a5
                  c.slli       t6, 19
                  srlw         ra, sp, s8
                  auipc        s1, 76261
                  srlw         s3, t4, t5
                  mul          gp, a6, t2
                  bltu         s3, s5, 358f
                  c.addi       a1, 2
358:              div          sp, s5, a1
                  mulh         sp, s5, t3
                  slti         sp, a3, -1870
                  ori          s7, tp, -1502
                  csrrci       s2, 0x340, 0
                  c.lui        a7, 31
                  csrrw        t6, 0x340, s2
                  c.nop
                  c.add        s7, t4
                  srai         t4, t0, 23
                  srai         a7, t0, 15
                  slli         t3, a6, 43
                  beq          s4, s0, 377f
                  andi         s7, ra, -1198
                  c.slli       gp, 23
                  c.andi       a4, -1
                  bge          t4, a4, 379f
                  c.li         s4, -1
                  slti         s8, s2, -1638
377:              c.bnez       a0, 393f
                  mulhsu       s5, t4, s1
379:              srai         t4, a7, 28
                  csrrwi       s11, 0x340, 8
                  bne          tp, a1, 398f
                  c.sub        a3, a1
                  csrrci       s10, 0x340, 0
                  c.srli       a0, 22
                  blt          s5, s0, 390f
                  lui          s1, 80303
                  remuw        t5, t1, tp
                  sltu         a0, sp, ra
                  divw         a7, a4, s4
390:              c.mv         a3, s4
                  csrrsi       s1, 0x340, 7
                  divw         a5, s3, s0
393:              srli         t5, tp, 39
                  c.addiw      a7, 10
                  remw         a6, t0, t1
                  sltu         s3, a2, a7
                  bgeu         a2, a6, 416f
398:              c.addi       t5, 24
                  srai         zero, a6, 28
                  sub          s5, a2, a0
                  csrrc        a1, 0x340, sp
                  addiw        a1, zero, -724
                  c.beqz       s1, 404f
404:              c.nop
                  mul          t6, gp, a6
                  c.nop
                  addi         t0, t0, 1881
                  csrrsi       s1, 0x340, 0
                  lui          s5, 440314
                  mulw         s9, s6, t6
                  blt          t1, zero, 421f
                  c.slli       s3, 18
                  c.addi4spn   a1, sp, 896
                  sraiw        a4, gp, 27
                  div          s7, zero, s6
416:              fence
                  bgeu         t1, s8, 435f
                  c.subw       s0, a2
                  c.addiw      t3, 11
                  slli         a4, s11, 29
421:              mulhu        a3, s11, a3
                  lui          s3, 943620
                  srli         a4, t0, 37
                  mulw         t6, s10, t6
                  sll          s3, tp, a7
                  c.addi4spn   a5, sp, 432
                  and          zero, t2, s4
                  c.addi4spn   s1, sp, 784
                  andi         t4, s9, 1252
                  blt          a7, t4, 434f
                  bne          s3, t2, 433f
                  addi         s10, gp, 276
433:              slti         gp, s1, 1534
434:              and          a6, zero, t6
435:              c.addiw      s0, -1
                  rem          a0, s11, s5
                  c.and        a0, a4
                  c.addi4spn   a5, sp, 224
                  c.mv         a4, t1
                  srlw         a4, s11, s1
                  slti         s4, s9, 1083
                  slti         t5, s8, 244
                  c.addi       a4, -1
                  addi         t3, s2, -457
                  mulh         s6, s8, a7
                  sltiu        s8, a3, 1672
                  csrrs        a0, 0x340, s9
                  csrrsi       a6, 0x340, 6
                  slli         a3, a1, 12
                  c.srai       a1, 21
                  mulhu        s5, s2, s10
                  sll          t1, t4, s10
                  blt          a6, s6, 468f
                  csrrci       s9, 0x340, 22
                  c.nop
                  mulhu        zero, ra, a1
                  c.addi16sp   sp, 416
                  addi         a3, t1, 282
                  csrrc        s11, 0x340, s3
                  bgeu         s9, s1, 463f
                  beq          s3, s11, 479f
                  slliw        s2, s2, 21
463:              c.mv         gp, t2
                  div          s8, s9, a0
                  bge          s8, gp, 480f
                  fence.i
                  .4byte 0x00100073 # ebreak
468:              srai         s7, a0, 39
                  c.or         a5, s1
                  c.or         a0, a5
                  nop
                  c.sub        a1, a5
                  sltu         t1, t4, s3
                  divuw        s1, ra, t5
                  c.beqz       a4, 488f
                  addi         t5, a7, -1235
                  div          a0, a7, s3
                  sub          s0, a1, t4
479:              sllw         a7, a5, a2
480:              c.mv         t0, t3
                  c.add        a4, tp
                  sraw         zero, t5, s10
                  bge          tp, t0, 501f
                  xor          a5, a2, t6
                  mulw         sp, a3, s11
                  srai         t3, s0, 49
                  or           s9, s6, t6
488:              csrrsi       s4, 0x340, 0
                  csrrsi       a0, 0x340, 5
                  bne          s6, t2, 496f
                  slt          t1, s7, s1
                  sub          gp, zero, t1
                  c.mv         t5, s2
                  sraw         ra, t5, s8
                  addiw        ra, sp, -346
496:              divw         s0, t4, s3
                  fence
                  slti         s1, s7, 1261
                  c.addi16sp   sp, -16
                  bgeu         t4, s7, 514f
501:              csrrwi       a6, 0x340, 21
                  c.or         s1, a3
                  sllw         t5, t5, a7
                  beq          a2, s4, 515f
                  div          t6, s7, zero
                  bge          t4, s2, 520f
                  c.li         t0, 30
                  sltu         ra, s9, s1
                  beq          s5, a2, 513f
                  div          s3, s4, t0
                  c.mv         s7, t5
                  c.addi16sp   sp, -16
513:              srl          a1, t2, s9
514:              sra          t4, ra, s1
515:              c.srai       a5, 22
                  c.mv         s3, t6
                  csrrw        s0, 0x340, a0
                  fence
                  c.addi4spn   a1, sp, 832
520:              divu         s3, a0, s3
                  srai         a6, s9, 0
                  addw         t3, t2, s11
                  srliw        t4, ra, 28
                  srai         t4, t6, 40
                  c.subw       a0, a0
                  srl          t0, s5, zero
                  c.addi16sp   sp, -16
                  c.mv         s11, s7
                  srai         s2, s2, 47
                  andi         ra, a7, 747
                  add          t1, s0, s7
                  divuw        s11, s9, zero
                  c.slli       s7, 28
                  add          a1, t5, s0
                  c.add        s2, a2
                  fence
                  andi         t4, gp, 1845
                  sltu         s7, a1, s0
                  addi         a3, s10, -1439
                  andi         a5, a3, 1636
                  csrrw        a6, 0x340, a4
                  slliw        t0, s5, 15
                  csrrw        a1, 0x340, a3
                  bgeu         a6, tp, 547f
                  bltu         a7, sp, 564f
                  slliw        s8, s5, 18
547:              c.andi       a1, 14
                  srliw        t5, zero, 13
                  mulhu        t5, a2, a3
                  sra          a4, a1, t1
                  remu         t6, a0, a0
                  csrrci       gp, 0x340, 0
                  c.addi16sp   sp, 80
                  mulhu        s4, a4, t5
                  c.li         s8, -1
                  csrrs        s0, 0x340, ra
                  c.add        t1, sp
                  subw         a0, a3, sp
                  add          sp, s4, tp
                  add          a1, s9, s3
                  c.ebreak;c.nop;
                  auipc        t3, 611469
                  addiw        s10, t4, 259
564:              addi         s11, t5, -1637
                  csrrc        t3, 0x340, ra
                  mulhu        s10, s1, t0
                  c.beqz       s0, 574f
                  sltu         s4, a2, a1
                  remw         t1, t6, s0
                  sltiu        s1, ra, -1561
                  slli         a1, a4, 8
                  srl          t0, s5, a6
                  c.add        a5, s9
574:              bltu         s11, a6, 585f
                  add          a6, s1, s3
                  csrrsi       s2, 0x340, 0
                  divu         gp, a7, s5
                  slt          zero, s8, s5
                  xori         a6, sp, 868
                  divu         a0, a2, sp
                  c.bnez       a4, 586f
                  c.ebreak;c.nop;
                  slliw        s3, a0, 12
                  c.sub        a1, s1
585:              or           a0, t1, t0
586:              remw         gp, tp, t6
                  slli         s6, t2, 0
                  c.addi4spn   a1, sp, 352
                  c.addiw      a3, -1
                  c.xor        a3, a3
                  divu         t1, zero, s2
                  bltu         s4, a6, 606f
                  c.subw       a0, a5
                  c.srai       s0, 12
                  c.ebreak;c.nop;
                  div          t3, t3, a6
                  .4byte 0x00100073 # ebreak
                  beq          a0, s3, 612f
                  lui          a3, 922369
                  c.addi4spn   a5, sp, 528
                  bge          s3, s10, 615f
                  bne          a0, t4, 621f
                  and          ra, t3, s10
                  srli         s10, t5, 59
                  mul          ra, a6, s11
606:              slli         s9, s5, 13
                  slti         s4, a2, -1689
                  slt          t5, t5, ra
                  slli         a0, tp, 43
                  c.sub        a3, s1
                  remuw        s0, a1, gp
612:              mulh         t4, s9, s11
                  csrrci       s7, 0x340, 0
                  andi         s7, a4, -897
615:              csrrwi       a0, 0x340, 16
                  auipc        t0, 550762
                  bgeu         zero, t5, 632f
                  xor          gp, s11, a3
                  div          gp, ra, t2
                  sll          s7, t0, s5
621:              slt          gp, zero, s8
                  sltu         s6, a7, s9
                  remw         t5, t1, a1
                  mul          s3, t6, t2
                  c.and        s0, s1
                  c.sub        a1, a5
                  c.andi       a4, -1
                  c.li         s11, -1
                  rem          s1, t6, sp
                  subw         t0, t5, t2
                  addw         a3, s11, tp
632:              or           t6, s0, s2
                  mulh         s6, s11, gp
                  slliw        s8, t6, 4
                  c.addi       s0, 24
                  csrrc        s8, 0x340, s2
                  bge          gp, a2, 640f
                  c.beqz       s0, 656f
                  mulhsu       t1, s8, gp
640:              fence.i
                  .4byte 0x00100073 # ebreak
                  sra          a3, s1, s3
                  fence
                  c.mv         s9, a1
                  csrrci       s3, 0x340, 0
                  c.addiw      a1, 25
                  c.and        a5, s1
                  c.add        t1, t2
                  mulw         s6, s6, tp
                  sltiu        a6, zero, 116
                  c.beqz       s0, 654f
                  beq          s0, s3, 662f
                  slli         s4, a4, 33
654:              add          sp, s7, t1
                  sltiu        sp, s11, 1045
656:              addw         s1, s10, a5
                  add          t0, t3, t1
                  lui          s7, 371395
                  divw         s7, a2, a3
                  andi         a0, s1, -961
                  remw         s3, sp, t5
662:              beq          t1, s7, 681f
                  c.addi       a6, -1
                  add          a4, gp, t6
                  mulw         s1, t5, sp
                  c.andi       a1, 31
                  add          s10, tp, zero
                  c.mv         t0, s8
                  blt          a3, s10, 682f
                  c.andi       a3, 31
                  c.mv         a4, s1
                  c.addi4spn   a0, sp, 864
                  srlw         a7, a1, t4
                  sll          sp, t3, a7
                  divw         s6, t5, ra
                  bgeu         a7, t4, 677f
677:              slt          s6, t6, a7
                  c.xor        s1, a3
                  bne          t4, s6, 682f
                  addi         ra, t6, -1994
681:              c.mv         a3, t0
682:              c.nop
                  sllw         s8, s3, s10
                  sra          t6, t4, s0
                  bgeu         t4, a3, 689f
                  fence.i
                  auipc        s2, 257360
                  srliw        s10, a2, 20
689:              c.srai       a1, 27
                  c.addi4spn   a1, sp, 144
                  sll          t4, s1, s10
                  remuw        s6, s3, s4
                  la           sp, region_0+1788 #start riscv_hazard_instr_stream_4
                  lb           a1, 107(sp)
                  csrrs        t6, 0x340, a1
                  lb           a0, 165(sp)
                  sb           s3, 77(sp)
                  c.ebreak;c.nop;
                  lbu          a0, 166(sp)
                  sb           s6, 81(sp)
                  lbu          a1, -157(sp)
                  add          s6, a0, t6
                  remuw        s3, s6, a6
                  lb           s6, -131(sp)
                  lb           a0, 191(sp)
                  lbu          s3, -230(sp)
                  lbu          a1, -9(sp)
                  divu         s6, s3, s3
                  srliw        s6, a1, 23
                  lb           s3, 49(sp)
                  lhu          t6, 154(sp)
                  sub          a1, t6, a0
                  csrrw        s6, 0x340, a1
                  sh           s3, -166(sp)
                  remu         a1, a0, a0
                  remuw        s3, a6, a0
                  lb           s6, -62(sp)
                  add          a1, t6, a0
                  lb           s3, 149(sp)
                  lbu          a6, 211(sp)
                  csrrs        s6, 0x340, a1
                  sb           a0, 17(sp)
                  sb           a6, -117(sp) #end riscv_hazard_instr_stream_4
                  slt          s6, s9, s1
                  c.addi16sp   sp, 304
                  srli         s9, t4, 30
                  fence
                  andi         t3, s9, 431
                  c.sub        a4, a1
                  addi         s3, t6, -1662
                  andi         a0, t1, -1251
                  rem          gp, a7, a5
                  addiw        s11, a1, -763
                  remu         zero, sp, s9
                  csrrsi       ra, 0x340, 0
                  remw         s7, tp, t5
                  bge          ra, s9, 708f
                  c.srai       a4, 20
708:              addiw        a4, ra, -1665
                  c.srli       s1, 19
                  c.lui        a3, 2
                  c.sub        s1, a1
                  add          a4, s4, a0
                  sub          gp, a4, s6
                  srliw        s10, a0, 26
                  blt          a1, ra, 730f
                  mulhsu       s3, t4, t0
                  remuw        t6, ra, t6
                  addi         t1, zero, 84
                  blt          t3, gp, 723f
                  slli         s8, ra, 47
                  c.addi       s6, 7
                  srai         s7, t6, 17
723:              csrrwi       s4, 0x340, 23
                  bne          a7, a7, 730f
                  mulh         gp, a5, s2
                  srliw        s9, a4, 11
                  sltu         a7, s1, a5
                  csrrw        s0, 0x340, a0
                  csrrs        ra, 0x340, a7
730:              bge          s3, s11, 748f
                  mul          sp, s11, t2
                  xori         t5, s2, -505
                  andi         a4, s7, -651
                  addw         s4, a4, s0
                  c.add        s7, s8
                  andi         s6, s5, 69
                  srai         s8, a5, 16
                  c.add        a4, s7
                  addi         s9, s9, -710
                  srliw        a1, s3, 22
                  xori         s5, t6, 1217
                  sub          s1, s3, s10
                  c.lui        t4, 30
                  csrrci       s4, 0x340, 2
                  div          s2, sp, t3
                  bne          tp, a5, 762f
                  sltu         s4, t3, t6
748:              c.slli       a5, 4
                  andi         s11, t4, 25
                  c.slli       s7, 4
                  c.addi       sp, -1
                  c.or         a4, a4
                  sraiw        s8, a7, 29
                  sltiu        a6, a5, -1807
                  c.lui        s1, 23
                  bltu         t5, zero, 761f
                  mulw         a3, s0, sp
                  addiw        ra, a2, 828
                  c.addw       s0, s0
                  fence.i
761:              c.subw       a4, a4
762:              sltiu        s2, tp, -840
                  c.slli       gp, 23
                  c.and        s0, a1
                  lui          s2, 1025504
                  or           s11, s6, a4
                  csrrci       s7, 0x340, 0
                  c.beqz       a3, 783f
                  bge          a1, s1, 771f
                  addw         a7, s10, zero
771:              c.addi4spn   a5, sp, 608
                  fence
                  sraiw        a4, a1, 27
                  sraiw        s5, s3, 17
                  add          gp, gp, sp
                  sraiw        s11, ra, 9
                  add          t1, t3, ra
                  xori         s2, s6, -996
                  addi         s4, t5, -348
                  xori         ra, t2, -600
                  mul          t6, t4, a6
                  sltiu        t6, s4, -1130
783:              c.add        s1, a2
                  c.lui        t4, 20
                  subw         a3, t5, s2
                  xori         a3, t3, -263
                  bltu         t3, a2, 807f
                  ori          t6, a6, 1503
                  sltu         a4, s3, s4
                  sraw         s2, t1, a7
                  c.subw       a1, a3
                  divw         t4, sp, sp
                  c.bnez       s0, 810f
                  srl          s3, t0, a6
                  divu         zero, a0, a6
                  c.slli       s6, 17
                  csrrs        s8, 0x340, s1
                  bne          s5, t3, 816f
                  csrrw        t0, 0x340, s4
                  bgeu         s2, t4, 813f
                  addi         s2, a0, -502
                  srl          t0, gp, t4
                  mulhu        t0, s3, a2
                  c.addi       s0, 30
                  c.addw       a4, a0
                  divu         t1, a3, s4
807:              blt          a4, s2, 822f
                  bltu         zero, a4, 822f
                  rem          s3, s3, tp
810:              addi         t5, s1, 872
                  divu         s1, zero, sp
                  c.bnez       a1, 813f
813:              c.ebreak;c.nop;
                  sraw         gp, t2, a2
                  c.nop
816:              nop
                  c.add        s5, t5
                  csrrc        a1, 0x340, a7
                  c.addi16sp   sp, -16
                  csrrsi       s5, 0x340, 0
                  c.srli       a4, 28
822:              sub          a7, t6, tp
                  c.add        s0, t4
                  c.and        a4, a0
                  csrrc        a3, 0x340, s8
                  remw         s0, s11, tp
                  divuw        a3, t0, s3
                  csrrci       s3, 0x340, 5
                  sraiw        t5, t0, 27
                  auipc        a3, 362118
                  mulhu        t6, a3, a3
                  c.lui        s6, 8
                  c.srai       a5, 15
                  c.subw       s0, s0
                  remuw        s10, a7, t4
                  srlw         a3, a1, a7
                  c.addw       a0, s1
                  remuw        t0, t1, t2
                  remuw        s5, s3, s8
                  remu         a5, s3, t0
                  slli         a1, s0, 52
                  c.subw       s0, a4
                  srai         s6, tp, 26
                  c.addiw      a3, -1
                  slli         t4, s6, 38
                  sltu         a7, s8, s8
                  srl          t5, s2, s8
                  lui          ra, 126579
                  add          s0, s7, s6
                  csrrw        a1, 0x340, t4
                  mul          t1, a5, a1
                  add          a6, a5, s6
                  div          sp, gp, t3
                  div          a6, a5, ra
                  c.srli       a5, 2
                  andi         s5, s1, 1593
                  csrrci       t4, 0x340, 0
                  add          gp, t4, tp
                  slti         s9, a7, -65
                  sllw         s3, s9, s11
                  addiw        sp, gp, 367
                  beq          s3, s9, 875f
                  div          a0, t2, s3
                  c.lui        a4, 15
                  c.sub        a3, a3
                  addw         s4, t6, s9
                  c.andi       s1, -1
                  divuw        s2, s6, s6
                  xori         s10, t6, 255
                  sra          t0, t5, zero
                  divu         t5, s3, t1
                  xori         s2, t5, 1742
                  mulh         s3, s1, zero
                  c.addiw      gp, 3
875:              c.nop
                  slti         ra, a1, -1030
                  c.beqz       a0, 892f
                  c.sub        s0, a3
                  and          s11, s1, s8
                  srl          s9, s11, t0
                  c.sub        a4, a5
                  div          t0, s7, s9
                  c.subw       a4, a3
                  sll          a0, s2, t1
                  subw         zero, sp, s10
                  slti         s10, zero, -1062
                  sll          a7, t3, s7
                  csrrw        s8, 0x340, s9
                  sltu         zero, a6, t6
                  c.xor        a3, a2
                  csrrwi       sp, 0x340, 27
892:              addi         s3, gp, -1247
                  c.lui        s4, 12
                  c.subw       a4, a1
                  nop
                  csrrw        a7, 0x340, s1
                  xor          t5, s4, a1
                  srli         s10, t0, 57
                  csrrci       s1, 0x340, 0
                  nop
                  and          sp, a1, a5
                  csrrci       s7, 0x340, 0
                  fence
                  remuw        a0, a5, s1
                  addiw        a4, s6, 2019
                  c.lui        s10, 19
                  remuw        s8, a0, t4
                  srli         s3, a1, 4
                  div          s11, gp, t1
                  and          a4, s6, s10
                  andi         t6, s5, -1266
                  fence
                  srl          s0, s10, tp
                  csrrci       t1, 0x340, 4
                  divu         a6, s8, s0
                  subw         s11, t1, sp
                  srli         ra, t0, 5
                  mulhsu       s1, t1, t5
                  c.addw       a4, a4
                  csrrs        a0, 0x340, t1
                  srl          t3, a0, a3
                  blt          s3, t0, 925f
                  add          ra, s0, s7
                  sltiu        zero, s8, -1514
925:              c.srli       s1, 3
                  divw         t0, a4, zero
                  beq          s6, zero, 932f
                  srli         t0, s11, 20
                  c.bnez       a5, 942f
                  and          a4, s8, gp
                  c.addw       a5, a2
932:              addw         t4, s6, s6
                  c.addiw      t6, -1
                  divuw        s0, zero, a6
                  sltu         t0, s9, a5
                  bltu         a2, s0, 951f
                  remu         a7, a7, t1
                  bgeu         s4, s1, 944f
                  c.xor        a0, a0
                  blt          t4, gp, 947f
                  add          s7, s7, a3
942:              c.li         t4, -1
                  c.andi       a5, -1
944:              c.addi       a0, 15
                  csrrw        a0, 0x340, a1
                  c.addi16sp   sp, 416
947:              xori         s2, t0, 149
                  sltu         a3, s7, s4
                  c.ebreak;c.nop;
                  c.xor        s1, s0
951:              lui          s8, 650404
                  c.addi       a5, 28
                  remu         s9, s9, s4
                  and          s7, t4, t0
                  bgeu         t5, t6, 960f
                  c.bnez       a4, 974f
                  c.addi4spn   a5, sp, 448
                  c.li         a4, -1
                  csrrc        t1, 0x340, s1
960:              blt          a1, s3, 964f
                  bltu         a3, a3, 980f
                  srl          s0, gp, a3
                  .4byte 0x00100073 # ebreak
964:              c.addiw      t3, -1
                  sraiw        s11, t2, 17
                  c.or         a1, a2
                  and          zero, a0, gp
                  sllw         s4, t6, a4
                  addw         a7, s2, a6
                  c.sub        a4, a3
                  c.add        a0, a3
                  rem          ra, s2, a3
                  auipc        sp, 855550
974:              c.ebreak;c.nop;
                  csrrsi       s2, 0x340, 0
                  fence
                  c.mv         t6, s9
                  srai         s2, s8, 45
                  slliw        s9, a2, 31
980:              ori          s5, s1, -2005
                  c.addiw      gp, 4
                  srai         a7, s0, 60
                  lui          s4, 863103
                  csrrsi       s9, 0x340, 0
                  addiw        s7, ra, -620
                  c.addw       a4, a4
                  c.and        a4, a0
                  and          s10, s0, t2
                  divu         a4, s3, a5
                  sraiw        s7, s5, 1
                  csrrc        a5, 0x340, a1
                  blt          zero, ra, 1011f
                  sraiw        a0, sp, 24
                  xori         s10, s1, 1465
                  sub          s0, tp, zero
                  c.add        t1, a0
                  fence
                  bge          t5, tp, 1014f
                  fence
                  divw         gp, t0, s0
                  mulhu        s6, t6, t1
                  srliw        s7, ra, 4
                  c.lui        s0, 20
                  fence.i
                  rem          a3, tp, t5
                  srlw         s4, a2, s10
                  subw         s6, s11, ra
                  fence.i
                  mulw         gp, a4, a1
                  c.addiw      s0, 15
1011:             or           sp, s3, a5
                  mulhu        gp, s0, sp
                  c.sub        s1, s1
1014:             c.addi       s5, -1
                  c.bnez       s0, 1025f
                  c.add        t4, s9
                  c.and        a3, a0
                  c.ebreak;c.nop;
                  div          a0, zero, a0
                  c.andi       s0, 2
                  mulw         gp, a2, t1
                  remu         t3, s2, a0
                  fence
                  remw         a7, t0, s2
1025:             remw         a0, a3, gp
                  beq          t5, a6, 1040f
                  csrrs        a1, 0x340, s1
                  sraiw        s8, s4, 5
                  c.and        a0, a1
                  c.add        s0, tp
                  sub          s8, s6, a7
                  slt          t1, tp, a5
                  c.addi16sp   sp, -16
                  divu         s5, s4, s2
                  divw         t0, s11, a0
                  andi         s7, s7, -774
                  csrrwi       a1, 0x340, 31
                  divuw        t1, s1, s8
                  c.slli       a5, 5
1040:             and          s5, t3, t3
                  c.xor        a4, a5
                  sub          s10, ra, a5
                  c.beqz       s1, 1063f
                  srlw         a5, t4, t2
                  remu         t4, t4, s0
                  bne          gp, a6, 1057f
                  mulhsu       s4, ra, s10
                  sraw         s4, a5, t6
                  div          gp, s1, a0
                  srlw         a3, a0, s11
                  sllw         s0, zero, a0
                  rem          t3, s1, a4
                  mulh         s0, s6, s6
                  sllw         t4, tp, s0
                  sll          s0, a1, s4
                  slt          a0, gp, t3
1057:             sraw         s7, a5, s7
                  bgeu         s0, s10, 1072f
                  slliw        s11, a1, 17
                  bgeu         t4, s9, 1077f
                  slt          sp, a3, tp
                  c.bnez       a1, 1065f
1063:             slt          s7, zero, s10
                  c.andi       s0, -1
1065:             c.and        a0, a2
                  c.addi16sp   sp, -16
                  mulhsu       s1, s1, s3
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 48
                  c.add        a5, s2
                  rem          s2, t6, s9
1072:             sraw         a7, s2, a0
                  nop
                  sltu         a5, s1, s0
                  c.beqz       a0, 1077f
                  c.li         t1, 10
1077:             c.mv         s8, a0
                  bltu         t3, a3, 1096f
                  div          s11, t1, t3
                  or           s11, s5, s1
                  srai         a7, t0, 4
                  srliw        s9, zero, 10
                  xor          a6, s2, s7
                  csrrwi       t1, 0x340, 20
                  c.addi4spn   a4, sp, 720
                  slt          a1, a0, s3
                  c.slli       t3, 11
                  sltiu        s4, ra, -1644
                  or           ra, zero, s6
                  mul          s0, s1, s10
                  slt          zero, s3, a0
                  c.bnez       s1, 1110f
                  fence
                  mulh         a3, s7, t5
                  auipc        a7, 1034749
1096:             mul          a3, sp, s10
                  divw         s8, t4, gp
                  c.ebreak;c.nop;
                  beq          s11, t1, 1103f
                  c.addiw      s0, 29
                  blt          s2, ra, 1104f
                  srliw        t4, t0, 27
1103:             c.addi4spn   a5, sp, 64
1104:             div          a3, a1, t0
                  divw         t6, a3, t1
                  csrrsi       a3, 0x340, 18
                  fence.i
                  srli         s10, a3, 37
                  slt          a5, a6, a4
1110:             c.addi16sp   sp, -16
                  fence.i
                  mulhsu       a3, a7, s11
                  addi         gp, s4, -1879
                  and          s0, a0, s10
                  c.srli       a1, 3
                  divu         a6, t6, s6
                  mul          a1, tp, s0
                  c.addw       a3, s0
                  divu         t3, t6, t3
                  csrrc        a0, 0x340, ra
                  mul          s2, ra, a0
                  c.xor        a3, a2
                  fence.i
                  csrrci       a5, 0x340, 6
                  remw         sp, s6, a7
                  blt          s0, gp, 1128f
                  c.andi       a1, 11
1128:             c.mv         a3, t3
                  csrrc        a6, 0x340, s7
                  or           t3, zero, sp
                  sltiu        s1, a4, 1831
                  c.addiw      s1, 8
                  lui          ra, 751863
                  c.addi16sp   sp, -16
                  c.srli       a1, 19
                  xor          t3, s6, a3
                  divuw        t5, a7, zero
                  add          s11, s0, a5
                  c.lui        a4, 10
                  divuw        s1, tp, t4
                  c.li         gp, -1
                  fence
                  c.srli       a4, 5
                  xori         s8, ra, 279
                  mul          a1, a1, t6
                  c.addi       t5, 27
                  sub          s10, s5, t4
                  mul          s10, s3, t2
                  slliw        t1, s11, 26
                  bne          t1, s9, 1170f
                  remw         sp, s2, s3
                  rem          s8, s6, a4
                  c.addw       s1, a1
                  .4byte 0x00100073 # ebreak
                  blt          t3, s3, 1161f
                  andi         s1, s1, 1074
                  sltu         t3, zero, t3
                  bne          s9, tp, 1174f
                  addi         s2, s0, -931
                  slt          s9, s7, t1
1161:             c.lui        t1, 22
                  bne          s7, s6, 1165f
                  c.sub        a1, a4
                  csrrc        sp, 0x340, s10
1165:             srlw         t5, ra, a3
                  c.addw       a4, s1
                  slti         t0, s1, -149
                  c.addi       t0, -1
                  sltu         s1, a6, s0
1170:             c.srli       s1, 31
                  sraw         s5, s3, s4
                  bgeu         s3, a0, 1187f
                  lui          gp, 511218
1174:             lui          t0, 432485
                  c.sub        a1, a5
                  addiw        t5, s9, 1582
                  sllw         t3, t3, s8
                  mulhu        a0, a5, a0
                  .4byte 0x00100073 # ebreak
                  mulw         a4, ra, a4
                  srlw         s5, s7, sp
                  sltu         a3, t4, s6
                  div          s11, zero, gp
                  sltu         s3, t1, s5
                  c.subw       s1, a5
                  c.subw       a5, a5
1187:             divu         s3, t2, s10
                  blt          gp, s6, 1190f
                  c.ebreak;c.nop;
1190:             c.addw       s1, a5
                  slti         t5, a3, 452
                  sltu         a4, s8, s8
                  bge          t4, s8, 1212f
                  add          s10, t6, s0
                  rem          s6, s6, s3
                  sub          s3, a0, s11
                  srl          s5, s7, t3
                  csrrs        gp, 0x340, tp
                  c.and        a3, s1
                  slt          t4, tp, a7
                  c.lui        a1, 2
                  c.addi16sp   sp, -16
                  c.add        s5, t2
                  mulhu        sp, s7, a5
                  c.srai       s1, 11
                  sraiw        t5, a6, 16
                  c.sub        a0, a4
                  fence.i
                  slt          a0, t0, a1
                  c.addw       s0, a4
                  c.nop
1212:             c.add        sp, s10
                  c.ebreak;c.nop;
                  c.add        gp, s4
                  c.bnez       s0, 1222f
                  c.addi       s4, 30
                  srai         a3, t0, 54
                  c.bnez       a4, 1235f
                  srl          t4, a6, s10
                  remw         s2, a1, t1
                  lui          s5, 195590
1222:             add          s11, a1, s0
                  csrrwi       s10, 0x340, 10
                  c.srai       a5, 24
                  sltiu        s3, s0, 1499
                  csrrw        t1, 0x340, a7
                  csrrw        s0, 0x340, s8
                  divu         s7, a0, t0
                  remuw        t4, tp, s6
                  xori         gp, zero, 1138
                  sub          a7, t4, s5
                  sub          s10, sp, t5
                  c.li         s9, -1
                  auipc        t0, 1037269
1235:             mulhsu       a3, s1, a2
                  c.addi4spn   s1, sp, 528
                  c.add        s2, a3
                  add          a4, s10, t1
                  srlw         s10, s3, t2
                  c.or         a0, a5
                  sltiu        s9, s5, -1039
                  csrrw        s5, 0x340, a6
                  and          a3, t0, t3
                  divw         sp, s11, a2
                  bge          s6, s2, 1263f
                  csrrw        s8, 0x340, t4
                  c.add        s3, t6
                  subw         a1, s4, t0
                  csrrsi       t1, 0x340, 31
                  c.addi       a5, -1
                  slti         s2, s0, -196
                  csrrci       t6, 0x340, 14
                  c.add        s0, a5
                  bge          a7, s8, 1268f
                  c.bnez       s1, 1260f
                  sltu         a1, s5, t4
                  c.subw       a3, s0
                  sub          s1, s6, s8
                  divw         s4, s10, s5
1260:             c.and        a4, a2
                  xor          zero, s10, a4
                  blt          t6, s7, 1272f
1263:             nop
                  fence
                  sll          s1, s10, a2
                  srlw         ra, t2, s2
                  csrrwi       t5, 0x340, 24
1268:             addi         s6, a4, -1291
                  c.lui        s0, 28
                  addiw        t5, t3, 595
                  c.nop
1272:             c.addiw      s1, -1
                  bge          t0, tp, 1276f
                  addiw        a7, gp, -831
                  and          a4, t4, a0
1276:             and          s8, a0, t6
                  divw         s8, s4, a7
                  csrrci       t4, 0x340, 14
                  and          s11, t6, a3
                  srai         t3, t1, 14
                  sraiw        s5, s1, 0
                  mulh         t5, tp, a0
                  c.addi4spn   a5, sp, 720
                  mul          a5, tp, t5
                  c.andi       a5, 4
                  csrrci       t0, 0x340, 18
                  csrrs        s0, 0x340, t3
                  c.lui        s3, 15
                  sllw         s5, a2, a6
                  divw         a4, t4, t6
                  slliw        s4, s2, 24
                  csrrs        a1, 0x340, t2
                  fence.i
                  srli         a4, t3, 36
                  c.bnez       a3, 1308f
                  bltu         s7, s3, 1309f
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  add          s10, a4, a3
                  mul          a1, t2, s0
                  mulh         s6, a1, sp
                  mul          t6, a1, gp
                  c.sub        a3, a0
                  c.addi4spn   s1, sp, 656
                  or           s0, s9, a3
                  c.ebreak;c.nop;
                  csrrsi       sp, 0x340, 0
1308:             csrrwi       a4, 0x340, 25
1309:             c.srli       s1, 13
                  nop
                  fence.i
                  c.addiw      s5, -1
                  subw         a7, s6, t5
                  c.or         a4, s0
                  slti         a4, s8, 748
                  subw         s10, t0, s3
                  lui          t5, 331074
                  srliw        ra, s5, 15
                  beq          a1, s6, 1338f
                  c.subw       a0, s1
                  subw         ra, zero, s6
                  mulw         s4, a4, a6
                  mulh         a4, s10, a6
                  c.addw       a3, a0
                  c.srli       a1, 31
                  rem          t0, a4, a2
                  csrrc        sp, 0x340, tp
                  csrrwi       a0, 0x340, 7
                  bne          t0, s11, 1340f
                  sltu         a4, a2, ra
                  mulw         s6, s1, s11
                  c.and        a5, s1
                  sra          gp, a1, s8
                  xor          a1, s6, s5
                  c.srai       a4, 20
                  mul          a6, a7, t0
                  mulh         a0, a5, a5
1338:             sra          sp, gp, sp
                  csrrc        zero, 0x340, s3
1340:             c.or         s1, a4
                  mulw         s3, s2, a1
                  c.slli       s10, 12
                  blt          s1, a4, 1345f
                  divw         a4, a0, zero
1345:             c.xor        a3, a3
                  blt          t0, ra, 1361f
                  xor          s10, t3, t4
                  c.ebreak;c.nop;
                  srliw        s8, a7, 0
                  c.addi       gp, -1
                  c.addi16sp   sp, 496
                  c.addw       s1, a5
                  sll          a3, s11, s1
                  addiw        s2, s5, -1934
                  c.addi16sp   sp, 208
                  fence.i
                  sltu         s9, s3, a4
                  srliw        t4, tp, 29
                  rem          t1, s4, a3
                  srl          s0, s3, s5
1361:             ori          a7, t3, -417
                  rem          a5, t3, t1
                  bgeu         s10, s9, 1368f
                  c.or         a5, s0
                  mulw         t4, a2, s8
                  andi         t4, t5, 588
                  srl          t1, s1, s0
1368:             sraiw        t4, s11, 29
                  mulh         t1, zero, a0
                  andi         a0, t4, 402
                  c.sub        s0, s0
                  divuw        sp, a1, t6
                  xor          zero, t5, s4
                  mulhu        sp, s6, t1
                  c.addi16sp   sp, 64
                  remu         s4, a0, s5
                  sltu         t6, a5, a3
                  remu         t1, a2, s1
                  xor          t0, t1, s5
                  bltu         t2, s2, 1398f
                  bgeu         ra, s7, 1385f
                  beq          s3, t0, 1386f
                  sub          s2, s4, gp
                  rem          s2, t2, a7
1385:             .4byte 0x00100073 # ebreak
1386:             remu         s1, t2, s1
                  c.addi4spn   a3, sp, 832
                  c.li         s9, -1
                  srli         a1, t3, 2
                  c.andi       a3, -1
                  csrrw        a5, 0x340, s10
                  lui          s2, 514653
                  xori         s4, s9, -1519
                  addw         t0, a4, s2
                  c.addiw      t3, 9
                  csrrc        zero, 0x340, t3
                  c.slli       s9, 10
1398:             slt          s0, zero, a4
                  xor          s2, s11, t6
                  slti         a7, t1, -1039
                  csrrs        sp, 0x340, s3
                  sub          s6, s7, a0
                  beq          zero, t1, 1404f
1404:             csrrsi       t3, 0x340, 0
                  c.xor        s0, a1
                  c.addw       a1, s1
                  c.srli       a4, 13
                  mulw         s10, a0, a0
                  sraw         t0, a1, s7
                  srl          a6, a4, ra
                  auipc        t6, 813465
                  csrrsi       s8, 0x340, 1
                  mulhsu       t0, s6, s0
                  c.mv         s3, sp
                  sra          t4, s6, t3
                  mulh         s10, t4, s5
                  ori          gp, a2, 706
                  srai         s4, t4, 2
                  c.sub        s0, a2
                  fence
                  srai         a0, a5, 9
                  csrrsi       s3, 0x340, 0
                  srlw         s3, t6, t0
                  c.li         s6, -1
                  c.srli       a1, 30
                  c.addi4spn   a0, sp, 864
                  csrrwi       zero, 0x340, 22
                  csrrci       s1, 0x340, 0
                  xori         t5, s6, -40
                  srlw         a7, zero, zero
                  xori         zero, a7, -1403
                  blt          t1, a7, 1450f
                  subw         s8, s3, s10
                  c.nop
                  mul          t4, a3, t4
                  c.add        s6, s1
                  slti         t1, s5, -1550
                  csrrwi       t4, 0x340, 17
                  c.li         s0, 9
                  fence.i
                  bltu         a3, zero, 1444f
                  slti         s7, a1, 1793
                  csrrc        s11, 0x340, s2
1444:             addw         ra, s5, tp
                  xori         t6, a3, -389
                  fence
                  sraw         ra, a5, zero
                  sraw         t0, t1, a3
                  csrrw        t1, 0x340, a4
1450:             srl          s1, s0, s7
                  remuw        t5, s1, zero
                  .4byte 0x00100073 # ebreak
                  fence
                  srl          t4, sp, s4
                  mulh         a4, a6, a5
                  sltiu        gp, a1, 563
                  c.lui        t5, 25
                  remw         s7, zero, s6
                  remuw        t0, a3, a2
                  csrrw        t0, 0x340, ra
                  or           s5, a2, a2
                  c.andi       a3, -1
                  div          s10, s0, s10
                  c.andi       s0, -1
                  addiw        s9, s0, -178
                  remw         s1, a1, a6
                  divu         s8, s3, a7
                  c.andi       a5, 11
                  c.addi4spn   a3, sp, 992
                  bge          s6, s5, 1484f
                  c.addi16sp   sp, -16
                  srl          t0, s3, zero
                  fence.i
                  sllw         s9, t2, a1
                  xori         a1, s11, -1172
                  c.nop
                  or           a0, s4, s2
                  csrrsi       t0, 0x340, 14
                  remuw        a0, a0, gp
                  c.sub        a3, a3
                  addiw        a7, s5, 985
                  rem          ra, s8, a2
sub_4_11:         jal          t0, 19f
0:                c.j          5f
1:                jal          a0, 21f
2:                jal          ra, 14f
3:                jal          ra, 8f
4:                c.j          9f
5:                jal          t1, 3b
6:                c.j          25f
7:                jal          t0, 4b
8:                jal          ra, 2b
9:                c.j          1b
10:               c.j          24f
11:               jal          ra, 22f
12:               jal          ra, 13f
13:               jal          ra, 11b
14:               jal          ra, 17f
15:               c.j          0b
16:               c.j          12b
17:               c.j          10b
18:               jal          t1, 23f
19:               c.j          15b
20:               c.j          6b
21:               jal          t1, 20b
22:               jal          ra, 7b
23:               jal          ra, 16b
24:               c.j          18b
25:               remuw        ra, s11, s4
                  slt          gp, tp, t0
1484:             divu         a4, ra, s3
                  bgeu         s6, s7, 1500f
                  slti         s2, t2, 1635
                  mulhsu       s3, s2, a1
                  add          a4, s3, s0
                  ori          a4, s1, 1682
                  srai         a1, s9, 47
                  c.subw       a3, a1
                  sraiw        s1, s10, 14
                  csrrc        t4, 0x340, s7
                  srli         t1, a4, 56
                  bgeu         t1, s8, 1509f
                  sraiw        s5, s6, 23
                  divu         s11, s6, t6
                  c.addw       s1, s0
                  div          s3, a0, s3
1500:             srli         a5, ra, 58
                  csrrwi       s0, 0x340, 30
                  csrrsi       t6, 0x340, 0
                  mulhsu       gp, ra, a4
                  ori          a3, t0, 643
                  bgeu         a2, tp, 1520f
                  csrrw        a4, 0x340, s5
                  divuw        s1, a2, s6
                  rem          s7, s3, s8
1509:             c.addi16sp   sp, 304
                  slliw        s11, s7, 30
                  add          t1, sp, t3
                  xor          s9, s9, a3
                  divuw        sp, a0, a7
                  sub          a0, t2, t1
                  c.beqz       a5, 1528f
                  srl          s5, s10, a0
                  c.sub        a0, s0
                  ori          gp, t6, 1358
                  c.slli       t0, 18
1520:             sllw         s3, a3, zero
                  divuw        t3, t5, s7
                  rem          s7, s2, s7
                  slli         s2, sp, 18
                  addw         s0, s1, t2
                  srliw        a0, s2, 20
                  fence.i
                  csrrc        s1, 0x340, zero
1528:             slti         ra, a5, -1211
                  csrrc        s10, 0x340, s5
                  sraiw        s6, tp, 30
                  srl          zero, a4, zero
                  auipc        t3, 607553
                  csrrci       t6, 0x340, 0
                  csrrci       zero, 0x340, 0
                  c.addi4spn   s0, sp, 64
                  c.lui        a1, 14
                  c.beqz       s1, 1552f
                  c.mv         s1, s11
                  and          gp, a4, t1
                  c.xor        a0, a3
                  srai         s1, s1, 28
                  nop
                  csrrci       t1, 0x340, 0
                  addw         a5, s1, t1
                  xori         t4, s8, 1348
                  sraiw        s2, s3, 9
                  c.li         a4, 18
                  add          a6, tp, t2
                  mulhsu       s6, s4, s8
                  slt          s10, s1, a6
                  mulw         gp, s0, s7
1552:             lui          s8, 54023
                  mulw         t1, a1, tp
                  c.srai       a4, 22
                  bgeu         s5, s10, 1569f
                  addiw        a0, a4, -22
                  remuw        t0, s10, a2
                  nop
                  c.and        a4, s1
                  remu         s8, a5, t1
                  slt          t0, a6, a4
                  blt          a1, s3, 1565f
                  addi         s5, a0, -424
                  nop
1565:             .4byte 0x00100073 # ebreak
                  remu         s4, t5, s4
                  sraiw        s3, a5, 5
                  .4byte 0x00100073 # ebreak
1569:             remu         a7, a3, a2
                  slti         s10, s10, 1313
                  slti         t4, t1, -21
                  c.lui        s5, 17
                  csrrsi       a6, 0x340, 0
                  c.subw       a0, a3
                  mulhsu       a6, gp, s5
                  c.addi4spn   a3, sp, 432
                  sltiu        t5, a1, -1987
                  remuw        a3, s10, t1
                  sllw         s4, t4, s0
                  mul          s11, s10, t2
                  fence
                  div          a3, s4, t4
                  auipc        t3, 407265
                  blt          s11, s7, 1587f
                  c.srli       s1, 14
                  srai         s7, a0, 61
1587:             c.addi4spn   s1, sp, 704
                  xor          a1, t0, t6
                  csrrw        t0, 0x340, t6
                  sltu         s11, a1, s4
                  c.or         a0, s1
                  c.and        a3, a2
                  csrrci       s1, 0x340, 0
                  la           sp, region_1+1414 #start load_store_instr_stream_2
                  la           a6, region_1+1818 #start load_store_instr_stream_0
                  lb           t5, 7(a6)
                  lh           a4, 12(sp)
                  la           ra, region_1+1882 #start load_store_instr_stream_3
                  la           a3, region_1+713 #start load_store_instr_stream_1
                  lb           a1, -6(a3)
                  lh           s8, 88(sp)
                  lbu          a7, 9(ra)
                  sb           t1, 11(a3)
                  sb           s1, 195(sp)
                  lb           gp, -13(a6)
                  sb           s11, 13(a3)
                  lbu          gp, -7(ra)
                  sb           s9, -4(a6)
                  sb           t2, -1(ra)
                  sh           a6, -8(ra)
                  lb           s10, -185(sp)
                  sd           s7, -10(ra)
                  sb           sp, 15(a6)
                  lh           s0, 8(a6)
                  lb           gp, -14(a3)
                  sh           t0, -252(sp)
                  lbu          s5, 6(a3)
                  sw           a0, 2(a6)
                  lw           s7, 7(a3)
                  sw           a4, -14(a6)
                  lh           a0, 12(ra)
                  sb           s7, -7(a3)
                  lbu          s7, 98(sp) #end load_store_instr_stream_2
                  lb           zero, -7(ra)
                  lb           s7, 14(a3) #end load_store_instr_stream_1
                  sw           t6, -2(ra) #end load_store_instr_stream_3
                  lhu          s0, -8(a6) #end load_store_instr_stream_0
                  c.addi       t1, -1
                  slli         a3, gp, 48
                  andi         s10, s8, -111
                  bge          s4, gp, 1616f
                  c.addi4spn   a1, sp, 432
                  srai         s10, tp, 4
                  blt          s7, zero, 1604f
                  sltiu        t0, ra, 1680
                  csrrwi       s3, 0x340, 14
                  c.addiw      s3, 16
1604:             addiw        s8, t2, 1648
                  divw         gp, a4, s6
                  sraiw        s10, s0, 30
                  remuw        s11, t0, t5
                  mulhsu       a6, t3, s1
                  div          t5, s10, t3
                  addw         ra, tp, sp
                  remu         s11, s11, t3
                  mulhsu       s5, sp, s3
                  c.xor        a1, a1
                  c.addi       s3, -1
                  fence.i
1616:             div          a1, t4, s10
                  rem          s4, s9, s10
                  sltu         s0, a2, gp
                  c.or         a4, a3
                  bgeu         gp, t1, 1631f
                  sraw         s5, ra, a6
                  c.addiw      t0, -1
                  srli         s2, t2, 62
                  sraiw        t4, s1, 0
                  csrrwi       t4, 0x340, 4
                  c.li         s6, -1
                  la           sp, region_0+1500 #start riscv_load_store_rand_instr_stream_0
                  lb           s6, -529(sp)
                  and          a1, sp, s9
                  sb           s11, -440(sp)
                  c.xor        s0, a5
                  sb           s9, -379(sp)
                  mulw         s2, s8, t0
                  lb           t0, -942(sp)
                  lh           s2, -952(sp)
                  and          s5, s3, t5
                  lwu          s7, 292(sp)
                  c.andi       s1, -1
                  lb           a5, -288(sp)
                  c.add        a7, s0
                  csrrci       s3, 0x340, 20
                  lbu          s6, -524(sp)
                  addw         zero, t3, t5
                  c.ebreak;c.nop;
                  c.xor        a3, a0
                  ld           zero, 68(sp)
                  ori          t4, s2, 1785
                  c.slli       s2, 26
                  slli         zero, a3, 48
                  c.srli       a4, 11
                  lbu          t3, -50(sp)
                  lb           a4, 15(sp)
                  c.srli       a0, 4
                  slli         zero, s11, 13
                  lbu          a5, -947(sp)
                  c.addiw      t4, -1
                  lb           s0, -120(sp)
                  slliw        a7, t4, 0
                  lb           s5, -1173(sp)
                  c.add        s10, a5
                  srlw         s5, a2, a1
                  srlw         s5, a1, s3
                  lhu          t4, 310(sp)
                  lb           t3, -167(sp)
                  lw           t5, -1272(sp)
                  lbu          s3, -531(sp)
                  lbu          s2, -1469(sp)
                  c.addw       a0, a1
                  sd           s0, -460(sp)
                  sh           t0, -188(sp)
                  xor          a7, t6, s2
                  sb           t0, -33(sp)
                  sb           t1, 111(sp)
                  sh           sp, -826(sp)
                  srli         a3, tp, 32
                  c.and        a3, s1
                  lh           a5, -56(sp)
                  lh           s8, 94(sp)
                  c.lui        a4, 13
                  srai         a4, t3, 1
                  lb           a6, -1403(sp)
                  lhu          t1, -1130(sp) #end riscv_load_store_rand_instr_stream_0
                  srai         s10, s8, 4
                  c.mv         a0, a4
                  c.lui        s7, 9
                  bltu         s6, a2, 1631f
1631:             c.addw       a5, a2
                  fence.i
                  csrrci       a6, 0x340, 0
                  c.subw       a4, a5
                  csrrci       gp, 0x340, 0
                  srl          t1, s4, gp
                  c.addi16sp   sp, 272
                  c.or         a4, a4
                  sltu         a4, s11, s0
                  andi         a0, s4, -793
                  slliw        gp, gp, 17
                  mulw         s7, zero, zero
                  c.add        s2, t5
                  ori          t4, a7, -688
                  srli         t1, ra, 25
                  lui          t5, 869563
                  c.mv         sp, t6
                  beq          a5, a2, 1666f
                  c.subw       a5, a1
                  xor          ra, s5, gp
                  remw         s11, s2, t4
                  divw         s1, s3, a1
                  c.srai       a0, 27
                  c.nop
                  xori         a0, t2, 1592
                  addw         s7, a2, tp
                  c.addi16sp   sp, 224
                  addi         a7, t4, -538
                  srl          s7, sp, s9
                  srai         gp, gp, 12
                  c.nop
                  srai         s10, zero, 10
                  csrrsi       ra, 0x340, 21
                  sltiu        a4, s8, 470
                  srai         ra, a1, 55
1666:             mulh         t5, s9, s10
                  c.bnez       a4, 1673f
                  beq          s8, s8, 1673f
                  slliw        ra, s2, 30
                  mul          a7, a6, a3
                  sra          a7, s4, a7
                  sltu         s7, zero, s7
1673:             srli         s10, s5, 61
                  c.andi       a5, -1
                  srli         a0, ra, 38
                  sltiu        t0, s9, 1464
                  sub          t6, t4, zero
                  lui          s2, 943282
                  bne          a0, gp, 1684f
                  add          s11, s10, a3
                  sll          a0, s4, sp
                  mulhu        sp, s9, s8
                  csrrwi       s5, 0x340, 6
1684:             c.srai       s0, 22
                  xori         s3, s11, 1233
                  bltu         a6, a7, 1703f
                  bge          a7, t6, 1697f
                  csrrwi       s3, 0x340, 15
                  c.mv         t5, a1
                  sub          s2, tp, s9
                  c.addiw      s6, 7
                  c.mv         t5, a2
                  srli         a0, t6, 29
                  addw         t5, s0, s8
                  sltu         gp, s9, t2
                  csrrc        s1, 0x340, t3
1697:             csrrwi       t1, 0x340, 8
                  lui          s4, 652115
                  c.or         a5, s0
                  c.add        a1, a1
                  slt          zero, s4, s9
                  csrrsi       t1, 0x340, 0
1703:             and          a5, s4, s1
                  subw         t1, t5, s11
                  c.addi       gp, 4
                  srai         s10, gp, 15
                  c.or         a5, a3
                  .4byte 0x00100073 # ebreak
                  or           sp, a5, s10
                  auipc        a4, 743240
                  c.add        s11, t4
                  fence
                  sraiw        a6, t2, 1
                  mul          a4, t6, s4
                  bltu         t1, a7, 1717f
                  nop
1717:             srl          t3, t6, zero
                  c.lui        a5, 28
                  c.addiw      t5, 18
                  srlw         a1, s0, sp
                  sraw         gp, t6, sp
                  addw         ra, zero, sp
                  bltu         a0, tp, 1730f
                  bltu         s10, a3, 1727f
                  sraw         s7, gp, gp
                  slt          t3, s8, s6
1727:             c.addi       s3, -1
                  add          s0, t5, s11
                  c.srai       a1, 18
1730:             rem          s11, a2, ra
                  bge          t3, zero, 1749f
                  slti         zero, t3, -2007
                  c.nop
                  c.beqz       a3, 1750f
                  sltu         t5, s0, s3
                  c.mv         t5, s7
                  c.andi       s0, 9
                  subw         sp, s5, s1
                  sub          a4, tp, sp
                  beq          t0, s1, 1760f
                  bgeu         sp, t4, 1745f
                  xori         a1, t4, -413
                  c.nop
                  srlw         t3, s4, s9
1745:             c.srai       a3, 19
                  csrrw        a0, 0x340, a5
                  and          a0, gp, t1
                  sra          a0, t5, s10
1749:             c.subw       s0, s0
1750:             xor          t1, s1, tp
                  csrrw        s3, 0x340, s11
                  c.xor        a4, a5
                  mulw         a4, t4, a1
                  sltiu        s9, s5, -183
                  sllw         t1, s6, s4
                  c.addi4spn   a4, sp, 816
                  sraiw        s4, s3, 24
                  srli         s6, t1, 46
                  lui          s10, 409700
1760:             remu         a7, s5, t2
                  csrrci       t5, 0x340, 0
                  c.addi4spn   a5, sp, 1008
                  c.xor        a5, a1
                  c.subw       s0, a2
                  mulw         s4, ra, t4
                  c.add        s5, s7
                  andi         s3, t3, -738
                  nop
                  sll          t3, a3, a6
                  ld           t0, 8(t2)
                  xor          a7, s3, s5
                  addi         t2, t2, 40
                  c.addi       s2, -1
3060:             addi x23, x5, 0
3060:             jalr x23, x23, 0
sub_3:            auipc        s9, 129673
                  srl          s2, sp, s11
                  xori         a0, s8, -1443
                  c.addi4spn   s0, sp, 496
                  c.addi16sp   sp, -16
                  addi         t2, t2, -96
                  add          s8, zero, t3
                  sd           t0, 8(t2)
                  subw         a7, s1, s0
                  addw         a7, a0, gp
                  divw         s7, a3, t4
                  c.addiw      t1, -1
                  addiw        t6, t5, -1824
                  srli         a4, a4, 14
                  mulhu        s3, ra, s3
                  c.beqz       a4, 5f
5:                mul          t0, s8, s10
                  subw         a6, a2, s3
                  c.mv         t6, a7
                  fence
                  c.lui        t6, 24
                  xori         s6, a2, -412
                  mulw         a4, zero, t2
                  mulw         zero, t5, t0
                  auipc        s3, 747040
                  fence
                  srai         t5, a2, 0
                  .4byte 0x00100073 # ebreak
                  xori         s3, s1, -292
                  remu         t3, a7, a6
                  c.sub        a0, a5
                  srl          a3, t3, a0
                  slli         zero, s9, 26
                  c.slli       a7, 7
                  remw         a0, t6, a6
                  mulhu        s5, a1, s10
                  c.beqz       a5, 31f
                  srliw        t6, t6, 7
                  c.sub        a0, s0
                  lui          a6, 678077
                  c.lui        s4, 31
                  c.addi4spn   s0, sp, 64
31:               c.addi4spn   a5, sp, 784
                  add          s1, ra, a0
                  auipc        s8, 1034904
                  c.addiw      t0, 3
                  mulh         a0, t2, a1
                  sltu         s5, s2, gp
                  bgeu         ra, s8, 40f
                  remu         t3, t0, a7
                  c.mv         s4, a6
40:               c.addiw      s11, 6
                  subw         t6, s4, t6
                  bgeu         a6, s9, 53f
                  srliw        s5, s2, 21
                  c.li         s10, 21
                  csrrci       s3, 0x340, 2
                  fence
                  c.addi4spn   a3, sp, 128
                  c.addiw      s2, 26
                  sltu         t6, a5, tp
                  srlw         a6, a4, t0
                  fence.i
                  xori         sp, ra, -677
53:               c.addw       a1, a5
                  c.srai       a5, 11
                  subw         t3, s3, a6
                  remu         a6, a0, t1
                  c.addi4spn   a3, sp, 432
                  ori          s9, s1, -379
                  addi         t4, s8, -351
                  c.li         s11, 7
                  c.ebreak;c.nop;
                  srl          s7, t2, t2
                  remu         a7, s11, a1
                  bltu         t5, s9, 66f
                  c.or         a5, a4
66:               c.addi       a3, 3
                  srli         s2, a0, 58
                  c.andi       a3, 23
                  c.addi       s10, 28
                  andi         a3, t5, 1150
                  rem          s6, s4, a6
                  add          s10, ra, s6
                  c.subw       a3, a2
                  slti         s10, t5, -492
                  srai         s3, s5, 45
                  add          s1, t3, gp
                  sltiu        s8, t5, 1370
                  mulw         a0, a1, s5
                  addiw        s3, t0, -1283
                  slliw        ra, s7, 26
                  c.lui        t5, 19
                  mul          s9, a5, sp
                  mulh         a4, a3, zero
                  c.andi       a0, -1
                  c.addi4spn   a3, sp, 928
                  csrrc        s4, 0x340, a5
                  div          s7, t1, ra
                  slti         s6, a4, -1750
                  or           t3, a0, s7
                  csrrw        s7, 0x340, s5
                  slt          s7, s0, s5
                  srai         t5, a0, 24
                  sltu         t4, t0, t0
                  divw         t4, t5, s9
                  c.bnez       s0, 96f
96:               c.xor        a3, a3
                  remw         a0, s7, a7
                  ld           t0, 8(t2)
                  sra          t5, s4, t6
                  and          s6, s4, t6
                  ori          a0, s11, 853
                  addi         t2, t2, 96
                  c.mv         s5, s10
115:              addi x15, x5, 1
115:              jalr x15, x15, 0
sub_1:            addw         a7, s7, s8
                  addi         t2, t2, -16
                  xor          s4, gp, t5
                  sd           t0, 8(t2)
                  add          t5, s6, t2
                  slli         a0, s3, 23
                  c.ebreak;c.nop;
                  auipc        a1, 693449
                  slti         t3, t3, -532
                  srl          t5, t6, s9
                  la           s8, region_1+868 #start load_store_instr_stream_4
                  la           s1, region_1+160 #start load_store_instr_stream_2
                  la           t3, region_1+809 #start load_store_instr_stream_1
                  sb           zero, 12(s8)
                  lb           s3, -1(s1)
                  la           sp, region_1+67 #start load_store_instr_stream_0
                  la           t0, region_1+684 #start load_store_instr_stream_3
                  lb           a4, -12(s8)
                  sb           a7, 1776(sp)
                  lw           t6, 0(s8)
                  sw           s4, 160(t0)
                  sb           t0, 36(t3)
                  lb           t4, 54(t3)
                  lb           s9, 18(t3)
                  sb           a2, -137(t0)
                  lb           s0, 7(s1)
                  sh           t0, 1795(sp)
                  lb           t1, 14(s8)
                  lh           s3, -130(t0)
                  lbu          s10, -4(s1)
                  lbu          s7, 452(sp)
                  lh           s7, 8(s8)
                  lbu          s2, -4(s1)
                  sb           s5, 11(t3)
                  sb           gp, 1666(sp)
                  lbu          t5, 1819(sp)
                  lbu          a3, -192(t0)
                  lbu          t5, -39(t3)
                  sb           a7, 3(s8) #end load_store_instr_stream_4
                  sh           a0, 0(s1) #end load_store_instr_stream_2
                  lh           a0, -61(t3)
                  sb           t4, -187(t0)
                  lhu          a3, 23(t3) #end load_store_instr_stream_1
                  lbu          s10, 18(t0) #end load_store_instr_stream_3
                  lh           s10, 751(sp) #end load_store_instr_stream_0
                  addi         a4, zero, -8 #init loop 0 counter
                  addi         a6, zero, -15 #init loop 0 limit
                  sraiw        s0, s2, 17
                  .4byte 0x00100073 # ebreak
sub_1_20_0_t:     c.addi       t6, -1
                  c.and        a3, a3
                  addi         a4, a4, -7 #update loop 0 counter
                  bne          a4, a6, sub_1_20_0_t #branch for loop 0
                  c.mv         t4, tp
sub_1_8:          jal          t0, 4f
0:                c.j          11f
1:                jal          a3, 8f
2:                c.j          5f
3:                jal          ra, 7f
4:                jal          ra, 0b
5:                jal          t1, 12f
6:                c.j          10f
7:                jal          ra, 2b
8:                jal          s9, 9f
9:                jal          a6, 6b
10:               c.j          3b
11:               jal          ra, 1b
12:               remu         zero, sp, tp
sub_1_9:          jal          t0, 12f
0:                c.j          2f
1:                c.j          15f
2:                jal          s0, 11f
3:                c.j          13f
4:                c.j          7f
5:                c.j          1b
6:                jal          ra, 4b
7:                jal          ra, 17f
8:                c.j          5b
9:                jal          ra, 10f
10:               jal          ra, 3b
11:               jal          t1, 16f
12:               c.j          9b
13:               c.j          8b
14:               c.j          6b
15:               c.j          0b
16:               c.j          14b
17:               c.lui        t5, 31
                  la           t5, region_0+1090 #start riscv_hazard_instr_stream_4
                  c.addi16sp   sp, -16
                  mulhsu       a4, t0, a4
                  nop
                  c.li         a4, 6
                  divu         t0, s10, t0
                  c.addw       a4, a4
                  sh           t0, 92(t5)
                  lb           s0, 195(t5)
                  c.add        a4, s0
                  c.add        a4, t0
                  csrrw        s10, 0x340, ra
                  sra          s10, s10, s10
                  lhu          sp, -142(t5)
                  div          s10, s0, sp
                  andi         s0, ra, 369
                  mulh         a4, s10, ra
                  csrrc        t0, 0x340, s10
                  lb           sp, 119(t5)
                  srlw         s10, sp, s0
                  csrrw        ra, 0x340, a4
                  divuw        sp, s10, s0
                  add          a4, s10, s0
                  c.nop
                  slti         t0, s0, 1267
                  c.slli       t0, 8
                  sra          s0, s0, ra
                  sw           sp, -162(t5)
                  ori          s0, t0, 1135
                  srl          a4, s10, t0
                  lb           ra, -145(t5)
                  lh           s0, -44(t5)
                  c.addiw      s10, 29
                  sb           s0, -13(t5)
                  sb           ra, -78(t5)
                  lb           a4, -127(t5)
                  and          s0, ra, t0
                  lbu          t0, -73(t5) #end riscv_hazard_instr_stream_4
                  la           t3, region_1+1074 #start load_store_instr_stream_0
                  lbu          a3, 215(t3)
                  lb           s8, -248(t3)
                  lhu          zero, -30(t3)
                  sh           ra, -176(t3)
                  la           a4, region_1+1962 #start load_store_instr_stream_1
                  la           s3, region_1+1113 #start load_store_instr_stream_2
                  sh           s8, 106(t3)
                  ld           s8, 6(a4)
                  lh           t6, -16(a4)
                  sb           s11, -12(a4)
                  lb           a0, 95(t3)
                  lbu          a3, -11(s3)
                  sb           t6, 3(a4)
                  sw           a2, 7(s3)
                  lbu          s5, -7(a4)
                  lw           t0, -118(t3)
                  lh           a1, 4(a4)
                  lb           s2, -2(s3)
                  lb           s8, -75(t3)
                  lh           s0, 8(a4)
                  lh           ra, 5(s3)
                  lbu          s9, -16(s3) #end load_store_instr_stream_2
                  lb           zero, 11(a4)
                  sb           t5, 236(t3)
                  sw           s2, 10(a4) #end load_store_instr_stream_1
                  lbu          s0, -221(t3) #end load_store_instr_stream_0
                  la           a6, region_1+995 #start load_store_instr_stream_1
                  la           s1, region_1+1496 #start load_store_instr_stream_3
                  sb           ra, 5(s1)
                  la           t6, region_1+67 #start load_store_instr_stream_4
                  sh           a6, -37(a6)
                  lb           s8, 37(a6)
                  la           s0, region_1+511 #start load_store_instr_stream_0
                  lw           t3, -8(s1)
                  sb           a3, -23(a6)
                  la           a3, region_1+693 #start load_store_instr_stream_2
                  sb           t5, 121(a3)
                  lbu          s10, 7(s1)
                  lb           a5, 90(s0)
                  ld           a7, 0(s1)
                  sb           s5, 128(a3)
                  lw           s5, 625(t6)
                  lb           a5, 182(a3)
                  lbu          s9, 49(a6)
                  lbu          s10, 1632(t6)
                  sb           s2, 200(s0)
                  sw           s11, -49(a3)
                  lbu          t1, 9(s1)
                  lbu          a1, 5(a6)
                  lb           ra, 26(a6)
                  sh           s6, 53(a6)
                  sb           s3, -16(s1)
                  lhu          a1, -199(a3)
                  lb           a0, -139(s0)
                  lbu          s7, 128(a3)
                  lb           s9, 888(t6)
                  lhu          s9, -12(s1) #end load_store_instr_stream_3
                  lbu          t0, -28(a3)
                  lb           ra, 10(a6)
                  sb           tp, 190(a3) #end load_store_instr_stream_2
                  ld           s9, 581(t6)
                  lhu          a7, 53(a6)
                  lbu          t5, 45(s0)
                  sh           s11, 373(t6)
                  sw           a7, 53(a6) #end load_store_instr_stream_1
                  lb           s9, 414(t6) #end load_store_instr_stream_4
                  sb           tp, -107(s0) #end load_store_instr_stream_0
sub_1_6:          jal          t0, 4f
0:                jal          t1, 13f
1:                c.j          3f
2:                jal          s10, 20f
3:                c.j          8f
4:                jal          ra, 6f
5:                jal          sp, 12f
6:                c.j          11f
7:                jal          t0, 5b
8:                jal          sp, 9f
9:                c.j          14f
10:               c.j          17f
11:               jal          ra, 15f
12:               jal          t1, 21f
13:               c.j          19f
14:               c.j          2b
15:               c.j          10b
16:               jal          t1, 1b
17:               c.j          18f
18:               jal          t0, 16b
19:               jal          t1, 7b
20:               jal          ra, 0b
21:               divuw        zero, s9, s2
                  addi         s5, zero, -9 #init loop 1 counter
                  mulhsu       s7, a1, s10
                  srai         ra, s3, 7
                  lui          s10, 369068
                  addi         a6, zero, -79
                  addi         t3, zero, 7 #init loop 1 limit
sub_1_22_1_t:     divw         s3, a6, s11
                  c.addiw      s7, -1
                  addi         s5, s5, 10 #update loop 1 counter
                  rem          s8, a6, t0
                  addi         s6, zero, -2 #init loop 0 counter
                  addi         t5, zero, 13 #init loop 0 limit
sub_1_22_0_t:     ori          a1, a5, -1763
                  addi         s6, s6, 4 #update loop 0 counter
                  mulhu        a6, t6, a0
                  bltu         s6, t5, sub_1_22_0_t #branch for loop 0
                  xori         t1, s10, 1566
                  sllw         ra, sp, s11
                  slti         s9, t3, -1187
                  fence.i
                  blt          s5, t3, sub_1_22_1_t #branch for loop 1
                  c.xor        a4, a3
                  la           sp, region_0+237 #start riscv_load_store_rand_instr_stream_0
                  c.subw       a1, a0
                  lbu          t5, 662(sp)
                  c.or         a4, a5
                  lwu          s0, 1579(sp)
                  sb           sp, 1108(sp)
                  c.addw       s0, s0
                  c.mv         t0, a4
                  sb           s6, 206(sp)
                  sb           t0, 1080(sp)
                  sb           a3, 560(sp)
                  lhu          s8, 323(sp)
                  lbu          s5, 869(sp)
                  lb           a6, 695(sp)
                  lb           a4, 802(sp)
                  lh           a4, 287(sp)
                  fence.i
                  lui          s7, 591646
                  mulw         t4, a2, t3
                  sh           s8, 1555(sp)
                  c.addw       a0, s1
                  lw           a3, 1143(sp)
                  srl          a0, a1, s9
                  srliw        s10, a0, 9
                  lh           t1, 283(sp)
                  lb           ra, 58(sp)
                  lbu          s7, 1218(sp)
                  c.xor        a3, s0
                  sll          t5, s6, t6
                  sraiw        t4, s7, 24
                  srai         s3, s3, 37
                  addiw        t4, s3, -80
                  .4byte 0x00100073 # ebreak
                  lb           a7, -198(sp)
                  slt          a7, s4, s11
                  lhu          t3, 1561(sp)
                  lb           t3, 534(sp)
                  sb           s11, 1652(sp)
                  mul          a0, s10, s11
                  srl          a0, s2, s4
                  div          t1, a3, a6
                  sw           t0, 1463(sp)
                  mul          t5, a2, t1
                  sb           t2, 1632(sp) #end riscv_load_store_rand_instr_stream_0
                  la           a4, region_1+1167 #start load_store_instr_stream_1
                  lhu          gp, 11(a4)
                  la           s10, region_0+982 #start load_store_instr_stream_0
                  lb           a5, 5(a4)
                  lbu          s0, 13(a4)
                  lb           s0, -103(s10)
                  lbu          a6, 8(a4)
                  ld           s6, -166(s10)
                  lbu          t0, 0(a4)
                  sb           s1, 211(s10)
                  lbu          t6, -33(s10)
                  lb           s3, -153(s10)
                  sb           a4, 233(s10)
                  lbu          t6, -4(a4) #end load_store_instr_stream_1
                  lb           t3, -199(s10) #end load_store_instr_stream_0
                  la           t1, region_1+584 #start load_store_instr_stream_0
                  sb           t6, 173(t1)
                  la           s7, region_0+1044 #start load_store_instr_stream_1
                  sb           t2, -103(t1)
                  sb           a3, -799(s7)
                  lbu          a7, 189(t1)
                  sh           t5, -430(s7)
                  lbu          s9, -1025(s7)
                  sb           t6, -151(t1)
                  sb           t2, -543(s7)
                  lb           s5, -959(s7)
                  sw           s2, -224(t1)
                  sb           s11, 517(s7)
                  sb           t4, 867(s7) #end load_store_instr_stream_1
                  lb           a3, 52(t1) #end load_store_instr_stream_0
                  la           s6, region_0+160 #start riscv_hazard_instr_stream_1
                  lb           s1, -115(s6)
                  lb           s1, -26(s6)
                  c.subw       s0, s1
                  lb           t6, -103(s6)
                  xor          s1, s0, t6
                  subw         ra, s0, s1
                  sb           s1, 193(s6)
                  nop
                  fence.i
                  lh           ra, -30(s6)
                  xor          s0, ra, s1
                  lb           s1, 217(s6)
                  lh           s1, 252(s6)
                  lh           s0, -104(s6)
                  lbu          s3, 5(s6)
                  sb           s11, 57(s6)
                  lbu          s11, 55(s6)
                  nop
                  ori          s3, s11, 877
                  lhu          s0, 82(s6)
                  sw           ra, 76(s6)
                  c.subw       s0, s1
                  sraw         ra, ra, s3
                  slt          ra, s0, ra
                  c.xor        s0, s0
                  mulw         t6, ra, ra
                  lbu          s1, -26(s6)
                  csrrw        t6, 0x340, ra
                  lb           t6, 51(s6)
                  lui          s1, 393873
                  c.mv         s11, s3
                  c.sub        s0, s0
                  sh           s11, 2(s6)
                  lhu          ra, -148(s6)
                  lbu          t6, 169(s6)
                  add          s1, s3, ra
                  c.xor        s1, s1
                  lbu          s0, 116(s6)
                  lw           s1, -32(s6)
                  lb           t6, 49(s6)
                  csrrw        s1, 0x340, ra
                  subw         s11, s1, s11
                  lbu          s11, -119(s6) #end riscv_hazard_instr_stream_1
                  la           s9, region_1+695 #start riscv_load_store_hazard_instr_stream_0
                  sb           a4, -645(s9)
                  sh           s11, -645(s9)
                  sh           s10, -645(s9)
                  csrrs        s4, 0x340, zero
                  addiw        a7, t4, 1589
                  lb           s5, -130(s9)
                  sw           a1, 985(s9)
                  fence
                  lbu          t0, 1055(s9)
                  lhu          s2, 411(s9)
                  sh           a1, 411(s9)
                  sb           ra, 411(s9)
                  sb           gp, 411(s9)
                  sb           tp, -80(s9)
                  sb           zero, -669(s9)
                  sll          a7, sp, s2
                  sh           s11, -669(s9) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_1+387 #start riscv_load_store_rand_instr_stream_3
                  lhu          s6, 11(sp)
                  csrrs        s10, 0x340, s11
                  lhu          a3, 13(sp)
                  lh           t6, -3(sp)
                  c.addiw      s1, 4
                  mulh         s4, ra, a3
                  xor          a4, t5, gp
                  lw           a7, -7(sp)
                  auipc        s10, 80884
                  slti         s3, s5, -299
                  lw           t0, -3(sp)
                  sb           s10, 8(sp)
                  subw         s3, t3, a2
                  lw           s8, -3(sp)
                  csrrsi       s8, 0x340, 0
                  sh           gp, 3(sp)
                  csrrsi       s6, 0x340, 7
                  sub          s4, t0, t4
                  add          a7, a6, t2
                  lb           t6, 13(sp)
                  remuw        s5, t4, s9
                  lb           t3, 6(sp)
                  c.srai       a3, 31
                  c.or         a5, a2
                  lb           t0, -12(sp)
                  add          a5, t1, a2
                  c.mv         t0, a4
                  lb           a6, 10(sp)
                  c.li         s0, -1
                  lb           t3, 6(sp)
                  lb           s11, -9(sp)
                  lb           t4, 10(sp)
                  c.and        a0, a0
                  sraw         s1, tp, s9
                  lb           s3, -5(sp)
                  sb           t5, -5(sp)
                  fence
                  nop
                  srli         s11, a4, 7
                  ld           zero, 5(sp)
                  lbu          t0, 8(sp)
                  sllw         t4, s6, a1
                  lb           a6, -4(sp)
                  lui          s11, 642030
                  lb           gp, 12(sp)
                  xori         t1, a5, 1378
                  c.ebreak;c.nop;
                  lh           t0, -1(sp) #end riscv_load_store_rand_instr_stream_3
sub_1_5:          jal          t0, 7f
0:                jal          s7, 8f
1:                jal          t1, 0b
2:                c.j          11f
3:                c.j          4f
4:                c.j          5f
5:                c.j          1b
6:                jal          ra, 2b
7:                c.j          3b
8:                c.j          10f
9:                c.j          6b
10:               jal          ra, 9b
11:               c.subw       a0, a4
                  addi         s7, zero, 2 #init loop 0 counter
                  addi         t4, zero, 13 #init loop 0 limit
sub_1_21_0_t:     slti         s11, t0, 1808
                  addi         s7, s7, 7 #update loop 0 counter
                  bltu         s7, t4, sub_1_21_0_t #branch for loop 0
                  sraiw        a3, zero, 23
                  la           gp, region_1+704 #start riscv_hazard_instr_stream_3
                  lbu          t4, -191(gp)
                  lb           s9, 187(gp)
                  fence.i
                  c.subw       s1, s1
                  sraiw        t4, t4, 29
                  lb           s9, 41(gp)
                  sltiu        s9, s10, 3
                  divw         s9, s8, s9
                  c.andi       s1, 26
                  sltiu        t5, s10, 965
                  csrrwi       s9, 0x340, 7
                  lb           s1, 5(gp)
                  lb           s8, -79(gp)
                  lh           t4, 92(gp)
                  sb           t5, -29(gp)
                  lb           s10, -93(gp)
                  remw         s8, s9, t4
                  lbu          s10, 226(gp)
                  sb           s9, 185(gp)
                  lb           s10, 175(gp)
                  remuw        s9, s8, s10
                  sub          s8, t4, s1
                  lui          s8, 417619
                  lb           s9, 10(gp)
                  lbu          s8, 203(gp)
                  xor          s8, t5, s9
                  sh           s10, -246(gp)
                  mulw         s1, s9, s1
                  slti         s10, s1, 1409
                  sw           s1, 100(gp)
                  c.li         s9, -1
                  lbu          t4, 205(gp)
                  srliw        s9, t4, 5
                  lb           s10, -127(gp)
                  sll          s8, s10, s10
                  sw           s9, -172(gp)
                  sb           s10, -109(gp)
                  lbu          s1, 167(gp)
                  addiw        s10, s8, 1081
                  srai         t4, s8, 51
                  sw           s9, -256(gp)
                  addi         t5, s9, -1501
                  lb           t5, -1(gp)
                  c.nop
                  lb           s9, -235(gp)
                  lhu          s8, 130(gp)
                  sra          s10, s1, s9
                  lbu          s8, -252(gp)
                  lb           s8, -239(gp)
                  csrrwi       s9, 0x340, 12
                  sh           s10, 130(gp) #end riscv_hazard_instr_stream_3
                  la           s8, region_1+1994 #start riscv_load_store_hazard_instr_stream_1
                  sll          s4, t0, s9
                  sh           a7, -246(s8)
                  sb           tp, -246(s8)
                  lb           s3, -97(s8)
                  lb           sp, -97(s8)
                  sb           s6, -97(s8)
                  sb           zero, -97(s8)
                  sb           a6, -97(s8)
                  lb           ra, -97(s8)
                  sb           t6, -97(s8)
                  lb           s1, -97(s8)
                  c.sub        a0, a3
                  sb           gp, -97(s8)
                  sh           s3, -38(s8)
                  lb           a1, -38(s8)
                  slliw        s5, gp, 16
                  lhu          s3, -38(s8)
                  lw           zero, -38(s8)
                  c.srai       a0, 4
                  lbu          s0, -38(s8)
                  c.addiw      a3, 14
                  lhu          a3, -38(s8)
                  add          a0, s4, s9
                  lbu          t6, -38(s8)
                  fence.i
                  lw           t4, -38(s8) #end riscv_load_store_hazard_instr_stream_1
                  la           s3, region_0+210 #start load_store_instr_stream_3
                  la           s8, region_0+1058 #start load_store_instr_stream_2
                  la           a6, region_0+993 #start load_store_instr_stream_4
                  lhu          sp, 85(a6)
                  sb           s7, -197(a6)
                  la           s2, region_0+1215 #start load_store_instr_stream_1
                  lb           gp, 935(s3)
                  lbu          s5, -968(a6)
                  ld           s4, -745(a6)
                  sb           zero, 624(s8)
                  lhu          s10, -524(s8)
                  lbu          s11, -988(a6)
                  la           t6, region_0+442 #start load_store_instr_stream_0
                  lbu          s1, -15(t6)
                  sw           a0, 10(t6)
                  sh           s8, 562(s3)
                  lw           zero, 5(s2)
                  sh           sp, -25(s2)
                  lbu          s9, -391(s8)
                  ld           t4, -10(t6)
                  lb           t4, 1732(s3)
                  lhu          a3, 914(s8)
                  sh           t2, 53(s2)
                  lbu          a0, 798(a6)
                  sb           t6, 4(t6)
                  lbu          t4, 282(a6)
                  lh           a4, 0(t6)
                  lbu          s10, 165(s3)
                  sb           s0, -628(a6)
                  lbu          a7, 530(a6)
                  lh           s7, -43(s2)
                  lbu          s1, 16(s8)
                  sh           a7, 988(s3)
                  lh           s4, 16(t6)
                  lb           a0, 888(s8)
                  lbu          sp, -981(s8)
                  lb           s0, 1651(s3)
                  lbu          a5, 147(s8)
                  lbu          t3, -58(s2) #end load_store_instr_stream_1
                  lhu          s4, -188(s3) #end load_store_instr_stream_3
                  sb           s7, -251(s8)
                  lbu          t3, -396(s8) #end load_store_instr_stream_2
                  sh           s1, -155(a6) #end load_store_instr_stream_4
                  lbu          t5, -8(t6) #end load_store_instr_stream_0
                  la           s0, region_1+1742 #start riscv_hazard_instr_stream_2
                  sb           a7, -1337(s0)
                  lhu          zero, -826(s0)
                  lb           s2, -1440(s0)
                  lb           s1, 177(s0)
                  sraw         t0, a7, a7
                  sd           t0, -1254(s0)
                  lh           s10, 16(s0)
                  sb           s10, -1263(s0)
                  addw         zero, a7, s1
                  sraiw        zero, s2, 16
                  srl          t0, t0, zero
                  sb           zero, -1392(s0)
                  auipc        a7, 15706
                  sltiu        a7, t0, 961
                  add          s2, zero, a7
                  lbu          s10, -1635(s0)
                  c.add        a7, s10
                  lbu          s1, 147(s0)
                  divu         t0, zero, s10
                  sb           s1, -1340(s0)
                  sltiu        a7, zero, -1515
                  c.slli       s10, 11
                  lh           t0, -146(s0)
                  lh           zero, -1564(s0)
                  slti         s2, s2, -1240
                  sraiw        t0, zero, 0
                  lbu          s1, -840(s0)
                  lb           a7, -137(s0)
                  lb           s10, -233(s0)
                  lb           zero, -519(s0)
                  lhu          a7, -708(s0)
                  sb           a7, -165(s0)
                  c.add        t0, t0
                  mulhsu       s2, t0, zero
                  sb           a7, 136(s0)
                  lb           s2, -285(s0)
                  lhu          s2, 74(s0)
                  sb           s1, -162(s0)
                  lbu          a7, -692(s0)
                  sb           s2, -249(s0)
                  lbu          zero, -1083(s0)
                  sb           t0, -789(s0) #end riscv_hazard_instr_stream_2
                  la           sp, region_0+798 #start riscv_load_store_hazard_instr_stream_3
                  lbu          a0, 1(sp)
                  c.addw       s0, a0
                  lbu          s8, 1(sp)
                  ori          t4, s7, 329
                  csrrci       t5, 0x340, 0
                  lb           s8, 1(sp)
                  lb           t4, 16(sp)
                  sub          a5, s7, gp
                  sh           s1, 16(sp)
                  lbu          s2, 16(sp)
                  sb           s5, 16(sp)
                  sh           t6, 16(sp)
                  lbu          s7, 16(sp)
                  lb           a7, 4(sp)
                  divuw        s9, t5, s7
                  sw           s3, -14(sp)
                  lbu          t4, -14(sp)
                  sd           t1, -14(sp)
                  lb           s11, -14(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           sp, region_0+822 #start riscv_load_store_hazard_instr_stream_2
                  lb           s2, 51(sp)
                  sh           s11, -204(sp)
                  csrrw        s0, 0x340, s11
                  sb           t3, -141(sp)
                  lb           gp, -141(sp)
                  lbu          s3, 163(sp)
                  c.xor        s1, a1
                  lwu          ra, -246(sp)
                  lb           a0, -183(sp)
                  lbu          t3, -183(sp)
                  sb           s7, -17(sp)
                  sw           t6, 90(sp)
                  or           s7, a2, s3
                  lh           s4, -180(sp)
                  c.srai       a0, 27
                  srlw         ra, a3, t5
                  sw           t0, -134(sp)
                  lb           t3, -41(sp)
                  lhu          a7, -256(sp)
                  lbu          s8, 9(sp)
                  lbu          s8, 55(sp)
                  lbu          t1, -51(sp)
                  sb           a0, 31(sp)
                  lbu          gp, 31(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           s10, region_1+789 #start load_store_instr_stream_0
                  la           t1, region_0+1563 #start load_store_instr_stream_1
                  sw           s0, 1(t1)
                  lbu          gp, 46(s10)
                  sb           a6, -40(s10)
                  sh           s1, -7(t1)
                  sb           s9, 1(t1)
                  lb           s9, -2(t1)
                  lbu          s2, -12(t1)
                  sd           s6, -85(s10)
                  sb           a6, -1(t1)
                  lhu          a3, -137(s10)
                  lwu          s5, 155(s10)
                  lb           s7, -2(t1)
                  lbu          a5, -4(t1) #end load_store_instr_stream_1
                  lb           t4, -10(s10) #end load_store_instr_stream_0
sub_1_7:          jal          t0, 8f
0:                jal          ra, 12f
1:                c.j          0b
2:                c.j          3f
3:                c.j          7f
4:                c.j          5f
5:                c.j          2b
6:                c.j          9f
7:                c.j          11f
8:                c.j          4b
9:                c.j          10f
10:               c.j          1b
11:               jal          t1, 6b
12:               c.j          13f
13:               slliw        a0, s0, 22
                  la           t0, region_0+76 #start load_store_instr_stream_1
                  la           t1, region_0+1511 #start load_store_instr_stream_2
                  la           s0, region_0+809 #start load_store_instr_stream_3
                  lb           t3, 1(t1)
                  la           a3, region_0+240 #start load_store_instr_stream_4
                  sh           s8, -3(t1)
                  sb           s8, 19(t0)
                  lbu          s7, -730(s0)
                  lhu          s10, -36(a3)
                  la           a7, region_0+1727 #start load_store_instr_stream_0
                  lbu          a4, -27(t0)
                  sb           t3, -486(s0)
                  sw           a4, 587(s0)
                  lb           s4, -1570(a7)
                  lb           ra, -5(t1)
                  lwu          a1, -487(a7)
                  lb           ra, -92(a3)
                  lbu          s5, 8(t1)
                  lbu          ra, -14(t1)
                  lh           s4, 254(a3)
                  sb           s8, 1085(s0)
                  lb           a6, 29(t0)
                  lbu          s7, 505(s0)
                  lbu          a6, -54(t0)
                  lb           s5, 146(a3)
                  sb           a5, -582(a7)
                  sh           t5, -48(t0)
                  lb           sp, -1434(a7)
                  lhu          t3, 9(t1)
                  lbu          t3, 209(s0)
                  lbu          zero, -224(s0)
                  lhu          sp, -13(t1)
                  lbu          s3, -155(a3)
                  lh           a0, -1537(a7)
                  lbu          s4, -13(t1)
                  sb           t6, 748(s0) #end load_store_instr_stream_3
                  sb           a7, 23(a3)
                  sb           a3, -39(t0)
                  sh           a3, 15(t1)
                  lb           s6, 245(a3) #end load_store_instr_stream_4
                  lhu          s1, -4(t0) #end load_store_instr_stream_1
                  lbu          a0, 6(t1) #end load_store_instr_stream_2
                  sb           zero, -882(a7) #end load_store_instr_stream_0
                  la           sp, region_1+968 #start riscv_load_store_rand_instr_stream_2
                  c.xor        a1, a1
                  lh           s6, -922(sp)
                  lb           a4, -735(sp)
                  lb           a3, 132(sp)
                  sub          t6, s6, s11
                  lbu          a5, -320(sp)
                  c.ldsp       a6, 184(sp)
                  sh           s0, -736(sp)
                  .4byte 0x00100073 # ebreak
                  lb           s0, 23(sp)
                  lbu          s5, 317(sp)
                  lbu          a1, 326(sp)
                  sh           a0, -678(sp)
                  c.mv         s3, t3
                  rem          gp, ra, s9
                  lb           s2, 730(sp)
                  lb           a7, 803(sp)
                  lbu          a7, 563(sp)
                  c.slli       a5, 11
                  c.srli       a1, 21
                  lh           s10, -634(sp)
                  lh           t3, 614(sp)
                  lb           a0, -447(sp)
                  lb           s7, -69(sp)
                  lb           a3, 631(sp)
                  divu         s0, a4, s6
                  sh           a5, -434(sp)
                  lbu          t1, -544(sp)
                  sb           s0, -750(sp)
                  andi         s1, a6, 846
                  addiw        t5, s9, 970
                  sraiw        gp, s9, 22
                  lb           s5, -683(sp)
                  lb           s3, -283(sp)
                  lbu          t3, -687(sp)
                  ld           s3, 696(sp)
                  lh           t0, 70(sp)
                  lbu          t6, 566(sp)
                  addi         a6, s1, 143
                  lb           a3, -821(sp)
                  sh           a3, -642(sp)
                  sb           s8, -42(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+1654 #start riscv_hazard_instr_stream_0
                  lbu          s1, -33(sp)
                  ori          s1, s1, -1378
                  srl          t5, s3, a0
                  lbu          s1, 35(sp)
                  lbu          t5, 31(sp)
                  slti         t5, s1, -468
                  srai         s8, s9, 46
                  sb           s1, 48(sp)
                  sw           t5, 10(sp)
                  lbu          s9, 21(sp)
                  c.xor        a0, a0
                  lw           s8, 54(sp)
                  lb           a0, -21(sp)
                  addi         t5, t5, -826
                  mulhsu       s8, s9, t5
                  mulh         s1, s1, a0
                  sh           s1, -18(sp)
                  lb           t5, 15(sp)
                  sh           a0, 12(sp)
                  lb           s3, -25(sp)
                  sb           a0, 57(sp)
                  lw           s1, 26(sp)
                  c.li         s8, -1
                  srl          s3, s9, a0
                  c.addw       a0, a0
                  srlw         t5, a0, t5
                  srlw         t5, s9, s8
                  sb           s3, -41(sp)
                  lbu          s1, -5(sp)
                  lbu          s8, 35(sp)
                  slliw        s1, s8, 10
                  lbu          s1, 25(sp)
                  lbu          s1, 28(sp)
                  c.addiw      s3, 11
                  slli         s9, s1, 18
                  c.and        s1, s1
                  lh           t5, -36(sp) #end riscv_hazard_instr_stream_0
                  la           t1, region_1+1427 #start riscv_load_store_rand_instr_stream_1
                  c.srli       s1, 15
                  lb           ra, -57(t1)
                  c.or         s1, a3
                  sltu         ra, s8, s8
                  sb           a3, 167(t1)
                  mul          zero, s4, a2
                  addi         s3, t3, 1747
                  lw           s2, 177(t1)
                  divu         s11, t2, t3
                  xori         s10, t6, -1448
                  csrrwi       ra, 0x340, 1
                  remuw        a0, a0, t3
                  csrrwi       s7, 0x340, 22
                  srl          s0, ra, a0
                  remuw        t0, t3, a5
                  mulhsu       s3, t4, a4
                  c.srli       s1, 9
                  c.xor        a5, a5
                  sb           a6, -180(t1)
                  sb           s1, -196(t1)
                  c.ebreak;c.nop;
                  mulhsu       s1, t1, t2
                  c.subw       a0, s0
                  fence.i
                  c.addi16sp   sp, -16
                  lbu          gp, 234(t1)
                  sltiu        a3, s4, 542
                  sra          t0, t2, t6
                  csrrci       s6, 0x340, 5
                  c.srai       s0, 1
                  lbu          s1, 118(t1)
                  divu         s1, s3, s7
                  c.andi       s0, 12
                  c.srai       s0, 12
                  sb           a6, 242(t1)
                  sb           s6, -37(t1)
                  c.sub        s0, s0
                  addi         s9, tp, 1841
                  sb           t3, -120(t1) #end riscv_load_store_rand_instr_stream_1
                  fence
                  xor          a5, a4, s7
                  divuw        a6, a2, sp
                  csrrwi       s2, 0x340, 18
                  c.xor        s1, a2
                  remw         s9, s3, s0
                  mul          a5, t2, sp
                  bne          a4, t5, 24f
                  c.bnez       s0, 9f
9:                xor          sp, t2, a4
                  c.addi4spn   a1, sp, 384
                  beq          s5, a5, 16f
                  sltiu        ra, a4, 590
                  sub          s1, a1, a2
                  srai         t6, t1, 44
                  or           s10, a2, a7
16:               lui          t6, 37525
                  csrrci       a7, 0x340, 0
                  xori         t6, t6, -403
                  mulw         s0, s10, s11
                  csrrw        s11, 0x340, ra
                  mul          s10, s9, t0
                  beq          ra, a1, 41f
                  mulhsu       s7, zero, s11
24:               c.andi       a3, 18
                  addi         s10, s5, 375
                  c.andi       a1, -1
                  c.addw       s0, s1
                  bgeu         s10, t4, 29f
29:               and          a7, s8, s4
                  c.or         a5, s0
                  bgeu         s9, s2, 41f
                  xor          s3, s5, a7
                  sraw         a4, a3, a4
                  divw         s9, a3, zero
                  c.mv         s10, t5
                  c.li         s9, -1
                  mulw         s3, zero, s10
                  c.andi       a3, 23
                  c.addi4spn   s0, sp, 928
                  .4byte 0x00100073 # ebreak
41:               rem          sp, gp, t6
                  sraiw        ra, s1, 23
                  sra          s10, a6, s4
                  sll          a4, s0, s11
                  c.addw       a0, s0
                  c.add        sp, ra
                  ori          a5, t1, 1891
                  slliw        s4, sp, 20
                  slliw        s2, s2, 10
                  and          s3, t2, t1
                  mulhu        t5, t0, s9
                  c.xor        s0, a2
                  sraiw        a5, gp, 29
                  srai         sp, s6, 0
                  beq          a3, t5, 61f
                  remuw        s5, t2, sp
                  add          a4, t3, a2
                  c.nop
                  sraw         a6, s9, a3
                  subw         s4, t1, a6
61:               addiw        s5, a5, 977
                  sraw         s4, s7, a1
                  c.add        a7, tp
                  or           s8, t5, t2
                  remuw        s7, t3, s11
                  sub          s0, s10, a7
                  div          t6, a4, t4
                  .4byte 0x00100073 # ebreak
                  c.or         a0, a3
                  bge          gp, s2, 88f
                  bgeu         s5, s10, 79f
                  sra          sp, s0, s2
                  addi         a1, a1, 874
                  rem          a5, tp, s7
                  csrrsi       t6, 0x340, 19
                  xor          s1, sp, s1
                  c.addi16sp   sp, -16
                  slt          t0, a7, zero
79:               addiw        s6, ra, 701
                  c.nop
                  auipc        s5, 898305
                  addi         t0, a1, 1849
                  c.srai       s0, 2
                  rem          t1, a1, a0
                  srlw         t5, t6, a3
                  divuw        gp, tp, t0
                  xori         s1, a3, 697
88:               addiw        a7, a2, 1652
                  c.subw       s1, a4
                  divw         s4, a5, sp
                  remuw        a5, s9, tp
                  mulh         a4, t0, a4
                  fence
                  c.addw       s0, s0
                  slti         s9, s11, -239
                  fence
                  auipc        zero, 830873
                  slliw        a6, a2, 20
                  sltu         t3, ra, s6
                  fence.i
                  divw         a1, s11, t0
                  remuw        s4, a7, s10
                  sra          a0, ra, s4
                  c.nop
                  csrrci       a0, 0x340, 0
                  fence
                  addiw        a6, t6, -629
                  c.and        a0, a4
                  c.addw       a1, a1
                  csrrci       a7, 0x340, 30
                  c.srli       a4, 1
                  auipc        s8, 681188
                  sraw         s10, s6, gp
                  sraiw        t6, a7, 21
                  blt          t0, s2, 116f
116:              remw         s7, a3, a0
                  addw         a5, t1, a4
                  c.sub        a5, a5
                  c.beqz       s1, 129f
                  csrrw        s8, 0x340, s10
                  sraw         s8, t1, s1
                  divu         s11, a1, a7
                  c.nop
                  mulh         ra, s1, s3
                  mulhsu       t6, a3, t3
                  remuw        ra, t0, s7
                  c.srai       a4, 30
                  subw         gp, tp, zero
129:              mulw         s1, a7, t1
                  sll          sp, a6, s10
                  c.andi       a0, 4
                  csrrs        s1, 0x340, s9
                  c.slli       t6, 9
                  c.or         a1, a0
                  c.and        a5, a0
                  c.srli       a3, 17
                  csrrw        gp, 0x340, a1
                  fence
                  blt          t2, t1, 142f
                  c.slli       s0, 28
                  csrrw        s2, 0x340, t0
142:              c.subw       a0, a5
                  csrrsi       s9, 0x340, 0
                  and          gp, s7, s6
                  fence
                  c.and        s1, a0
                  remuw        s1, t1, tp
                  c.lui        t4, 15
                  c.sub        s0, a5
                  sub          s0, a5, s0
                  mulhu        s4, s6, s6
                  slliw        a5, s8, 3
                  mul          s7, s3, t6
                  c.and        a5, s0
                  slti         a3, s0, -1349
                  sub          a0, t2, t1
                  and          s10, t0, t6
                  sll          zero, gp, a3
                  csrrci       a1, 0x340, 0
                  c.or         a3, s1
                  xor          s10, a2, t4
                  div          s4, t6, gp
                  addiw        t1, s9, 1352
                  mulhsu       a3, s8, gp
                  andi         s6, s0, 1782
                  c.slli       s2, 22
                  c.addiw      s10, -1
                  mulhsu       t6, a0, s5
                  andi         t1, sp, 387
                  csrrsi       ra, 0x340, 0
                  mulhu        s9, a0, s5
                  srliw        a0, s5, 31
                  addiw        t3, a5, 1046
                  slli         t4, s7, 8
                  and          s10, s2, t1
                  c.and        a1, s0
                  bne          t3, a5, 197f
                  c.andi       s1, -1
                  c.slli       t5, 2
                  c.li         a3, -1
                  c.addw       s0, a4
                  mul          sp, sp, s4
                  .4byte 0x00100073 # ebreak
                  srl          a1, a5, a7
                  srl          s8, s3, t3
                  srlw         s6, s2, s5
                  slti         a0, ra, 534
                  rem          s3, a2, s3
                  divu         s10, sp, a1
                  addi         s9, s5, -684
                  slli         s9, a5, 35
                  slt          t0, a6, s4
                  beq          a2, a1, 204f
                  srai         gp, t3, 52
                  nop
                  srli         gp, zero, 59
197:              nop
                  fence.i
                  .4byte 0x00100073 # ebreak
                  c.xor        s1, s1
                  csrrc        a6, 0x340, s11
                  c.xor        s1, a2
                  c.srli       a1, 13
204:              mulhu        s6, a0, a6
                  c.lui        ra, 25
                  c.li         gp, -1
                  csrrci       s6, 0x340, 12
                  remw         s9, a7, a0
                  csrrs        t0, 0x340, gp
                  add          a5, ra, tp
                  csrrci       s3, 0x340, 0
                  lui          s1, 670147
                  c.mv         a0, s4
                  addiw        t6, s1, -46
                  .4byte 0x00100073 # ebreak
                  bne          t5, a6, 235f
                  divuw        ra, sp, tp
                  c.and        s1, a0
                  srai         ra, a0, 45
                  c.srai       s0, 28
                  andi         a5, t5, 1918
                  c.and        a3, s1
                  csrrwi       t4, 0x340, 25
                  fence.i
                  c.addiw      t0, -1
                  c.or         s1, a2
                  fence.i
                  auipc        s4, 79963
                  xor          s3, t1, t3
                  c.nop
                  blt          t3, t6, 234f
                  mulhu        s4, a2, ra
                  c.li         ra, -1
234:              addi         zero, t0, -1405
235:              csrrci       s10, 0x340, 26
                  srai         s11, s7, 24
                  nop
                  bne          a5, zero, 246f
                  srlw         s3, t1, tp
                  subw         ra, zero, t1
                  auipc        s10, 220569
                  sraiw        s11, s11, 15
                  c.mv         a5, a2
                  blt          t2, s2, 260f
                  sltiu        t4, s11, 635
246:              csrrsi       t4, 0x340, 0
                  c.or         s1, a0
                  or           t4, s3, s6
                  c.srli       a5, 12
                  mulhu        a6, s10, a2
                  andi         s1, sp, 72
                  fence.i
                  sraiw        s11, a1, 18
                  xori         a4, t4, -1858
                  c.addi       t3, 19
                  srlw         s7, ra, t3
                  c.srai       s0, 7
                  csrrw        a5, 0x340, tp
                  srlw         ra, s3, s10
260:              c.sub        a1, s0
                  or           s2, t5, a7
                  lui          s0, 539657
                  srl          ra, a2, s11
                  remu         s1, a4, s5
                  c.subw       s0, s0
                  slt          s7, a2, tp
                  blt          a4, t5, 285f
                  c.addiw      t6, -1
                  addiw        s9, gp, -1726
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  csrrwi       a1, 0x340, 15
                  c.srai       a0, 9
                  slti         gp, a1, 1627
                  c.slli       a3, 10
                  fence.i
                  srl          s6, s11, s8
                  sraiw        gp, zero, 21
                  sra          t4, sp, t0
                  csrrci       s7, 0x340, 12
                  slliw        s6, s9, 0
                  addi         a4, t4, 2046
                  srliw        s1, a6, 24
                  ori          s11, t5, -791
285:              and          a0, a5, s4
                  bltu         s0, a4, 301f
                  sllw         s1, zero, a5
                  c.addi       s8, 9
                  c.addi       t1, 11
                  c.slli       s0, 3
                  or           s4, tp, a7
                  addiw        s4, gp, -264
                  or           a6, a7, gp
                  xori         a5, a6, -1810
                  slt          a7, a6, s4
                  xori         t1, t6, -1058
                  c.bnez       s0, 313f
                  csrrci       s4, 0x340, 18
                  c.slli       sp, 20
                  remu         t1, s4, s1
301:              sltu         a0, a5, s11
                  mulhu        a7, s4, s11
                  c.slli       s11, 18
                  sraiw        a1, s11, 16
                  c.slli       t4, 9
                  bgeu         tp, sp, 313f
                  remw         s10, s6, t3
                  c.sub        a1, a4
                  csrrs        a0, 0x340, sp
                  csrrwi       a5, 0x340, 15
                  bge          s1, ra, 318f
                  c.slli       s11, 27
313:              c.and        a3, s1
                  mulh         t4, t6, s8
                  remu         a4, s9, s1
                  c.lui        s2, 12
                  srl          s1, s11, a2
318:              c.beqz       a5, 337f
                  xor          ra, a4, s1
                  slt          t4, sp, s11
                  c.addi16sp   sp, -16
                  c.li         s7, 8
                  c.beqz       a5, 327f
                  csrrc        s10, 0x340, ra
                  c.li         a1, -1
                  c.li         a0, 26
327:              slli         s8, s9, 2
                  srl          a3, t1, a4
                  srliw        s7, s0, 9
                  remw         s11, s0, a7
                  addiw        s9, s2, 1363
                  sraiw        sp, s3, 17
                  remw         s3, a7, a6
                  c.subw       a4, a3
                  fence
                  c.sub        a0, a5
337:              srliw        s6, s6, 26
                  remuw        t6, t2, a5
                  c.addi4spn   a5, sp, 528
                  c.addw       a1, a2
                  c.mv         s7, s8
                  csrrs        t5, 0x340, t6
                  c.or         a1, a3
                  c.mv         s10, s5
                  divu         a5, s2, s10
                  sraw         t4, s5, a0
                  c.addi4spn   a0, sp, 864
                  lui          t4, 583642
                  la           a5, region_0+1762 #start riscv_load_store_hazard_instr_stream_4
                  remu         s10, s6, a2
                  sb           t0, -14(a5)
                  sraiw        s10, t3, 16
                  sb           ra, -14(a5)
                  lh           s10, -14(a5)
                  lbu          zero, -14(a5)
                  sw           s1, -14(a5)
                  lb           a1, -14(a5)
                  lb           s7, -14(a5)
                  srl          s2, zero, a2
                  sw           s7, -14(a5)
                  c.andi       a4, 12
                  lhu          ra, -14(a5)
                  c.nop
                  .4byte 0x00100073 # ebreak
                  lhu          a3, -14(a5) #end riscv_load_store_hazard_instr_stream_4
                  bgeu         s8, s11, 356f
                  divw         s6, s4, ra
                  xori         t3, t3, 369
                  div          t5, sp, s6
                  remuw        a4, s11, a1
                  xori         sp, ra, -1807
                  slliw        a1, s11, 7
356:              c.li         s0, 12
                  fence
                  srlw         s6, a1, a3
                  sub          a0, a1, s4
                  csrrci       s1, 0x340, 0
                  srai         a7, a3, 6
                  c.lui        s2, 15
                  csrrc        s9, 0x340, t5
                  c.and        a0, a3
                  c.addi       a3, -1
                  sraw         s11, s5, a2
                  srliw        sp, t0, 11
                  remuw        a6, sp, t6
                  div          ra, s9, s0
                  bgeu         t0, a5, 371f
371:              slliw        t4, a6, 7
                  xor          t4, a4, a6
                  sllw         s4, tp, t2
                  remuw        t3, ra, t0
                  .4byte 0x00100073 # ebreak
                  c.slli       s7, 13
                  sllw         t1, s5, s10
                  c.nop
                  divu         t1, t2, t1
                  remw         t4, gp, a1
                  csrrsi       s10, 0x340, 0
                  csrrwi       s1, 0x340, 18
                  srli         t3, ra, 17
                  csrrci       t3, 0x340, 0
                  nop
                  srai         t5, ra, 50
                  remu         a5, ra, a5
                  c.lui        a6, 27
                  addi         gp, a5, 1353
                  addi         t0, s5, -1817
                  fence.i
                  c.andi       a0, 26
                  c.ebreak;c.nop;
                  csrrs        a0, 0x340, t6
                  c.slli       s1, 21
                  fence.i
                  sraiw        a6, s3, 13
                  sllw         a1, s0, s6
                  bne          s0, s2, 416f
                  add          s11, s7, s6
                  addiw        s2, t5, 44
                  rem          t5, s4, t2
                  sll          a1, tp, t6
                  divu         s7, gp, t6
                  c.mv         s1, a4
                  slt          gp, ra, t6
                  c.and        a4, s0
                  c.addi4spn   a4, sp, 496
                  c.nop
                  c.beqz       s0, 424f
                  c.li         gp, -1
                  blt          s2, gp, 424f
                  bne          gp, s4, 414f
414:              addiw        s9, s2, -1412
                  and          t5, t3, t0
416:              c.nop
                  c.beqz       a1, 434f
                  c.addw       a0, s0
                  sltiu        a1, ra, 1856
                  csrrwi       t1, 0x340, 14
                  blt          t4, a3, 427f
                  beq          s6, t3, 442f
                  ori          sp, ra, 641
424:              csrrci       s11, 0x340, 0
                  slli         s4, t6, 12
                  srliw        gp, s7, 7
427:              c.srli       s0, 12
                  bne          zero, t1, 440f
                  c.li         t1, 1
                  divu         sp, a4, a0
                  csrrsi       s5, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, -16
434:              csrrw        t1, 0x340, a2
                  nop
                  c.mv         s8, s10
                  c.addiw      sp, -1
                  csrrc        t6, 0x340, s3
                  sra          a3, s10, a0
440:              c.srai       a1, 17
                  fence.i
442:              divuw        a5, s1, t6
                  csrrc        t3, 0x340, gp
                  c.bnez       a0, 460f
                  c.nop
                  csrrc        s6, 0x340, a7
                  c.subw       a5, a4
                  add          gp, s0, sp
                  csrrsi       gp, 0x340, 13
                  sltiu        zero, t6, -358
                  sltiu        t4, a2, 1222
                  bne          sp, tp, 470f
                  rem          s7, t0, zero
                  remuw        t4, a0, t0
                  fence.i
                  div          s9, t0, a4
                  csrrci       ra, 0x340, 0
                  addi         s0, a0, 1602
                  csrrc        t5, 0x340, a2
460:              c.andi       a0, 20
                  bgeu         t0, t6, 471f
                  remw         zero, a0, t2
                  nop
                  xori         sp, s10, 1689
                  c.sub        s1, a2
                  and          t5, gp, a4
                  c.and        a5, a4
                  beq          gp, sp, 487f
                  bne          t4, s5, 470f
470:              bltu         s10, gp, 471f
471:              c.and        a3, a0
                  srai         a7, t3, 10
                  c.add        s10, t4
                  bgeu         s0, ra, 493f
                  c.nop
                  slt          a3, s6, s8
                  divw         zero, t5, s2
                  c.beqz       a4, 495f
                  sub          sp, a5, s2
                  lui          s0, 737037
                  xor          zero, s5, t5
                  srai         s4, s9, 63
                  csrrc        ra, 0x340, t0
                  andi         a1, s8, -1069
                  nop
                  remw         t1, s6, gp
487:              xor          a0, s8, a0
                  slliw        s2, s11, 22
                  slli         t5, s0, 39
                  c.nop
                  .4byte 0x00100073 # ebreak
                  addw         s0, t5, s2
493:              slli         ra, s5, 40
                  sll          s7, a7, s8
495:              fence.i
                  c.bnez       a5, 503f
                  c.and        s0, a0
                  auipc        s11, 482155
                  c.addi16sp   sp, 128
                  bge          a5, sp, 508f
                  divw         t5, a2, a5
                  remuw        a6, s4, a0
503:              csrrc        sp, 0x340, t3
                  sraw         s2, a3, t4
                  divw         gp, a0, a1
                  mulh         a3, s7, s10
                  xor          s5, s9, s0
508:              c.slli       s10, 23
                  csrrsi       a3, 0x340, 1
                  sltu         s3, t6, s6
                  c.li         sp, 16
                  c.slli       t6, 24
                  srliw        t6, t4, 26
                  sltu         t3, s3, s10
                  bgeu         a2, a1, 533f
                  c.lui        a6, 3
                  c.slli       a1, 30
                  c.bnez       a5, 534f
                  xor          a7, t0, a3
                  csrrw        s1, 0x340, a2
                  c.nop
                  remw         t4, tp, a0
                  addi         zero, gp, 135
                  slti         s4, t2, -466
                  divuw        s5, ra, t6
                  c.srai       a1, 29
                  divu         a0, s3, ra
                  xor          gp, a0, tp
                  la           t5, region_1+1664 #start load_store_instr_stream_1
                  la           s1, region_0+1478 #start load_store_instr_stream_0
                  lb           s9, -7(s1)
                  lbu          t3, -45(t5)
                  sb           t5, -15(s1)
                  sb           gp, 7(s1)
                  lh           s5, 34(t5)
                  sh           s2, -10(t5)
                  lb           s5, -11(s1)
                  lw           ra, -64(t5)
                  lbu          a7, -62(t5)
                  sw           s4, -12(t5) #end load_store_instr_stream_1
                  lb           a4, 1(s1) #end load_store_instr_stream_0
                  or           s8, s1, s4
                  slt          t0, s0, t5
                  c.addi16sp   sp, -16
                  c.addiw      s7, 3
533:              divuw        gp, a6, s4
534:              blt          a4, t2, 539f
                  add          s4, s4, t6
                  mulh         a4, s7, s9
                  sll          s9, t2, t6
                  remuw        a3, s9, a4
539:              fence
                  slti         s7, zero, 1283
                  csrrs        t5, 0x340, a0
                  fence.i
                  slt          a4, a4, s10
                  c.li         a6, 23
                  c.beqz       s0, 546f
546:              c.srli       s0, 17
                  beq          s7, s2, 561f
                  mul          a0, a6, s8
                  c.bnez       a5, 559f
                  sltiu        t1, s0, -1192
                  c.addi4spn   a1, sp, 672
                  mul          t0, s11, sp
                  remuw        t5, t2, a6
                  slliw        s11, tp, 2
                  slliw        s5, tp, 10
                  csrrs        a7, 0x340, t6
                  fence
                  and          t4, s7, sp
559:              c.addw       s0, a3
                  c.srli       s0, 19
561:              c.beqz       a4, 572f
                  rem          s8, t6, s2
                  c.beqz       a1, 570f
                  csrrsi       sp, 0x340, 21
                  bgeu         t5, ra, 569f
                  addw         s3, s8, t0
                  c.lui        t4, 14
                  mulhu        gp, a7, s9
569:              c.srli       a5, 24
570:              sll          t0, t5, a7
                  addw         t1, s11, s2
572:              add          a6, tp, a0
                  remu         t5, s3, t1
                  sraw         s7, a2, s9
                  srliw        t5, s8, 12
                  andi         s10, s1, -1268
                  c.addi       s4, 17
                  sra          a5, s10, t2
                  bgeu         t1, a0, 582f
                  sllw         s9, tp, tp
                  csrrc        t3, 0x340, t4
582:              sub          s7, gp, gp
                  mul          s4, s7, s8
                  addiw        zero, a6, 903
                  blt          a3, s8, 592f
                  lui          a6, 835988
                  c.li         s9, 21
                  addi         a0, s5, 1124
                  beq          s2, s1, 608f
                  sllw         s11, a0, a6
                  c.andi       a4, 17
592:              andi         a6, t6, 1912
                  c.subw       s0, a3
                  sltu         a5, s2, s11
                  c.addi       s5, 5
                  csrrci       s4, 0x340, 26
                  divu         s11, a4, s6
                  sll          a3, s2, s5
                  mul          s10, t6, t4
                  xori         s9, gp, 685
                  sll          t1, s6, a1
                  csrrs        ra, 0x340, ra
                  remuw        t1, ra, sp
                  srlw         zero, a7, t0
                  c.li         s11, 16
                  divu         s6, a0, tp
                  sraw         t3, s5, s3
608:              slt          a3, a2, s4
                  c.add        s9, t4
                  lui          s7, 118051
                  divw         s9, s10, s6
                  c.lui        s1, 9
                  subw         sp, t5, t4
                  c.addi       a3, 17
                  mulhu        t0, ra, s2
                  c.or         a4, a0
                  mulh         s9, s9, ra
                  addiw        t0, a0, 1151
                  srai         s5, s1, 55
                  subw         s0, s0, t5
                  c.addiw      t0, 0
                  c.srai       s0, 29
                  srli         zero, t0, 52
                  remw         s6, a4, t0
                  c.and        s1, a1
                  bge          a5, a5, 629f
                  andi         sp, t4, -921
                  c.nop
629:              c.mv         s6, tp
                  c.bnez       s1, 645f
                  .4byte 0x00100073 # ebreak
                  srli         s10, a5, 0
                  mulhsu       s1, a4, s0
                  csrrw        s6, 0x340, tp
                  c.and        s1, a0
                  ori          t6, s1, 276
                  c.or         s1, a3
                  mulhsu       t6, s3, a6
                  sraw         t5, t3, t6
                  csrrsi       a4, 0x340, 0
                  mul          a1, zero, t0
                  xori         s5, zero, -1093
                  c.nop
                  divw         s11, a2, s9
645:              c.srai       s0, 19
                  nop
                  slli         a6, s1, 12
                  and          a5, gp, s2
                  divuw        a5, a2, s2
                  c.add        t0, sp
                  c.lui        t1, 17
                  sll          ra, s8, zero
                  mulhsu       t0, s0, t6
                  sraw         s3, t0, s8
                  c.add        s5, s6
                  mulw         s3, s5, t3
                  sub          zero, s5, ra
                  c.lui        s3, 17
                  addw         a4, t0, t2
                  bge          ra, a1, 668f
                  divuw        a6, s0, t2
                  slti         a0, a6, 1649
                  c.andi       a0, -1
                  addw         t3, t3, t4
                  csrrs        t0, 0x340, t2
                  c.ebreak;c.nop;
                  bne          s2, a2, 670f
668:              csrrsi       t6, 0x340, 0
                  sll          s4, a5, sp
670:              c.lui        s11, 21
                  c.mv         s5, s7
                  fence.i
                  bge          s9, a2, 684f
                  auipc        a5, 523223
                  slti         s9, s11, -631
                  blt          t4, a1, 695f
                  csrrwi       a3, 0x340, 12
                  sltu         t5, s3, s3
                  c.add        s3, s0
                  mulw         s7, zero, s10
                  c.addiw      t1, 22
                  remu         s6, a7, a4
                  subw         s6, s3, s7
684:              slt          s6, sp, s6
                  c.and        a4, s1
                  rem          t4, s9, tp
                  c.or         s0, a5
                  and          a5, t4, a2
                  mulh         a3, zero, t0
                  c.addi       s11, 7
                  c.bnez       a0, 699f
                  csrrw        t1, 0x340, a5
                  lui          gp, 612693
                  andi         s7, a3, -1786
695:              sltiu        s7, s3, 777
                  c.bnez       a1, 708f
                  xor          a1, s4, a4
                  slliw        t4, a5, 21
699:              ori          t0, s10, 1241
                  slli         s5, s6, 57
                  remw         a1, a0, s4
                  and          t1, zero, a4
                  fence
                  mul          t1, a5, a1
                  xor          s7, gp, s3
                  remuw        s3, a7, a4
                  srliw        gp, s4, 17
708:              c.slli       a5, 6
                  c.srli       a1, 18
                  sraw         s11, s3, a3
                  sltu         s0, s4, t5
                  c.addi       s9, -1
                  fence.i
                  csrrsi       s9, 0x340, 0
                  add          a5, s9, sp
                  fence.i
                  c.bnez       a0, 735f
                  divu         t1, t1, tp
                  c.addi16sp   sp, -16
                  c.nop
                  c.srai       s1, 4
                  csrrci       t3, 0x340, 16
                  c.add        t5, a5
                  subw         t4, a0, tp
                  andi         s6, s8, 524
                  sub          s2, t4, sp
                  c.addw       a0, s1
                  c.slli       gp, 2
                  beq          a0, s8, 734f
                  ori          s5, gp, 1189
                  beq          a1, sp, 739f
                  xor          s9, a6, s6
                  csrrw        s4, 0x340, zero
734:              c.srli       a3, 1
735:              c.add        a3, s7
                  srlw         a7, s9, a7
                  c.sub        a5, a2
                  c.lui        a0, 24
739:              bge          t4, a6, 756f
                  divu         s3, ra, s5
                  andi         gp, a1, 250
                  slli         a3, s6, 12
                  divw         a7, t6, s8
                  addw         s11, s5, s5
                  sraiw        s0, t5, 9
                  sraiw        a7, t3, 20
                  c.subw       a0, s1
                  c.addi16sp   sp, 336
                  divw         zero, s4, a3
                  beq          t3, t1, 766f
                  c.addi       a0, -1
                  csrrw        t1, 0x340, s8
                  mulhsu       gp, t6, s4
                  c.srai       s1, 30
                  beq          s0, s7, 772f
756:              c.nop
                  c.add        a6, a3
                  c.addi16sp   sp, -16
                  c.addiw      s3, 25
                  mul          a3, s11, t4
                  c.sub        a1, a4
                  bgeu         s0, s7, 772f
                  c.slli       s7, 10
                  c.srli       a3, 5
                  sraiw        s11, s1, 29
766:              srliw        a6, t1, 22
                  divw         a0, s7, s3
                  srli         s1, s4, 17
                  c.addiw      s0, 14
                  slliw        s4, s7, 6
                  c.srai       a0, 20
772:              c.sub        a4, a3
                  c.sub        a5, a4
                  mulw         t1, t2, t3
                  c.addi4spn   s0, sp, 112
                  sltu         s9, t4, a3
                  c.li         t5, 18
                  beq          t0, s11, 797f
                  xori         s7, s7, 1383
                  ori          s3, s10, -23
                  sll          s1, s11, s11
                  c.li         a1, 19
                  mulw         ra, a7, sp
                  sltu         a1, a2, a6
                  csrrw        s6, 0x340, sp
                  c.addi16sp   sp, 400
                  csrrs        t6, 0x340, a6
                  sllw         s10, a4, a7
                  sraiw        gp, s3, 12
                  or           s7, t0, t2
                  c.srai       s0, 2
                  c.addiw      a5, 13
                  add          s3, s6, a6
                  bne          s0, t3, 797f
                  mulhu        s5, tp, zero
                  c.addiw      a7, -1
797:              bgeu         s11, t2, 803f
                  c.xor        a5, a3
                  c.add        s7, s8
                  mulhu        s4, s7, t6
                  mulhu        t0, zero, sp
                  bgeu         s8, s2, 816f
803:              c.srai       a5, 14
                  blt          a2, t3, 805f
805:              xor          a5, a5, zero
                  c.add        s5, a7
                  c.andi       a1, -1
                  addi         s5, t1, 249
                  remu         s11, zero, a6
                  c.add        a1, a5
                  csrrwi       a7, 0x340, 30
                  c.srai       s1, 6
                  remu         t6, a5, a6
                  slti         t0, s8, 305
                  c.nop
816:              srai         s6, s7, 31
                  addiw        s8, t4, 1931
                  c.addi16sp   sp, 336
                  auipc        a3, 1035274
                  beq          a2, s6, 830f
                  c.or         s1, a5
                  csrrwi       a3, 0x340, 18
                  addiw        a4, a0, 1295
                  c.bnez       a4, 831f
                  mul          a1, a4, s3
                  xor          t5, s8, s7
                  bgeu         t6, t1, 843f
                  c.ebreak;c.nop;
                  csrrci       zero, 0x340, 0
830:              divw         t3, t2, s8
831:              addiw        s7, t6, 1086
                  csrrwi       s9, 0x340, 3
                  slti         sp, t3, -1748
                  add          a1, a0, a0
                  sll          t6, s4, s11
                  srlw         a5, a0, s8
                  c.xor        a1, s0
                  addiw        t0, a7, -1239
                  srai         s4, a6, 42
                  c.srli       s1, 24
                  c.sub        a0, s0
                  csrrw        t5, 0x340, a1
843:              csrrci       a0, 0x340, 23
                  bltu         tp, t4, 845f
845:              subw         t3, a4, s1
                  c.addi       s10, -1
                  sub          a1, sp, s1
                  slti         s2, a7, -183
                  c.slli       sp, 5
                  c.addi16sp   sp, -16
                  and          s10, s4, t1
                  or           a7, a6, s8
                  div          t4, a6, t1
                  c.lui        a4, 18
                  bltu         s4, ra, 859f
                  remu         s0, t6, s3
                  sllw         s0, a3, s10
                  slli         t0, a5, 5
859:              fence.i
                  c.li         sp, 5
                  slti         sp, s7, 30
                  c.addi16sp   sp, 16
                  c.ebreak;c.nop;
                  c.add        s3, a3
                  bgeu         s3, t0, 872f
                  mulhu        t1, ra, a1
                  c.add        s6, s10
                  bltu         a2, t4, 869f
869:              c.andi       a4, 19
                  csrrci       s6, 0x340, 0
                  c.addi16sp   sp, 432
872:              slt          a0, sp, s11
                  c.sub        a1, s0
                  csrrsi       gp, 0x340, 6
                  csrrsi       s4, 0x340, 0
                  slt          s2, gp, sp
                  c.andi       a3, 15
                  lui          t1, 282346
                  add          t0, t2, a6
                  fence
                  fence.i
                  lui          s9, 324451
                  slli         s4, s3, 49
                  sltiu        s2, t4, -1598
                  c.slli       s10, 31
                  add          a4, a2, a4
                  add          t1, s11, t1
                  c.add        t0, a2
                  slti         s9, sp, 997
                  slt          a0, t2, ra
                  c.lui        gp, 8
                  remw         s2, zero, s10
                  andi         s11, s2, -1194
                  remu         a3, s11, a5
                  sraw         s11, a0, t5
                  c.bnez       a0, 915f
                  csrrci       s11, 0x340, 0
                  c.or         s1, a0
                  bne          a4, a1, 917f
                  bgeu         s4, t0, 920f
                  fence
                  rem          a3, s7, a0
                  slli         a0, a7, 53
                  div          ra, a2, s4
                  slt          a7, gp, zero
                  sllw         a6, t4, s3
                  c.nop
                  divu         t0, sp, t2
                  blt          s10, tp, 910f
910:              remu         s0, zero, t5
                  c.addi       t0, -1
                  div          gp, a2, s5
                  c.srai       s0, 24
                  divu         t6, a6, s2
915:              srli         a4, a0, 62
                  bge          a4, s1, 931f
917:              srai         t0, a1, 14
                  csrrsi       a5, 0x340, 0
                  srai         t4, s3, 4
920:              add          t5, s6, s2
                  bltu         s7, t1, 928f
                  divuw        sp, t4, s1
                  mul          s9, t3, t4
                  and          t1, t5, s2
                  lui          t4, 7277
                  c.srli       a5, 7
                  c.andi       a3, 23
928:              srli         a5, s2, 39
                  subw         s6, t6, a4
                  bgeu         s4, t1, 931f
931:              fence.i
                  xori         a7, t5, -575
                  c.srai       s1, 3
                  remuw        a1, s4, t0
                  mulhsu       t4, t2, a2
                  or           t1, tp, t4
                  xor          s5, a4, t6
                  mulw         a0, t4, a3
                  sltu         t1, gp, a0
                  mulw         s4, sp, a0
                  csrrs        t4, 0x340, t0
                  andi         gp, a1, 1942
                  sltu         s4, s3, s3
                  addiw        s4, t2, -554
                  slti         a1, a0, 1787
                  mulhu        a3, a3, s6
                  c.mv         t0, s4
                  slt          s0, gp, a4
                  sltu         t6, s9, t2
                  c.nop
                  lui          a4, 984276
                  bne          t2, s2, 955f
                  c.sub        s1, a5
                  c.ebreak;c.nop;
955:              c.xor        s0, a2
                  and          a5, a6, t0
                  c.andi       a0, -1
                  sub          a1, s4, s8
                  addi         a6, s10, -1361
                  mulhu        a1, a5, s2
                  blt          s10, a0, 965f
                  sllw         a1, a0, s9
                  sra          s5, ra, a4
                  addw         a1, a5, s8
965:              .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 400
                  c.or         a0, s1
                  beq          s0, t3, 971f
                  c.li         s1, 3
                  c.addiw      t5, 6
971:              auipc        t4, 861193
                  c.add        gp, s8
                  c.lui        a4, 2
                  csrrci       s5, 0x340, 19
                  c.ebreak;c.nop;
                  sltiu        a6, s6, 387
                  slliw        sp, gp, 4
                  remuw        t3, t6, s7
                  srli         s10, s7, 9
                  bltu         ra, a2, 999f
                  slliw        t6, s0, 21
                  csrrs        a1, 0x340, sp
                  sub          a5, s2, a3
                  c.add        s8, s2
                  and          t1, s5, s11
                  srli         t3, s0, 31
                  c.add        a3, a2
                  .4byte 0x00100073 # ebreak
                  addw         s8, t0, t1
                  rem          t0, t3, s9
                  blt          a4, t4, 1001f
                  c.addi4spn   a4, sp, 304
                  csrrw        s6, 0x340, s3
                  divw         s2, a0, t3
                  xori         a3, t6, -581
                  xor          t6, s11, s10
                  fence
                  la           sp, region_0+148 #start riscv_load_store_rand_instr_stream_4
                  c.addi       gp, 11
                  xor          t1, s9, a4
                  sra          a6, s4, a4
                  xori         s11, t4, 1816
                  div          s3, s0, s8
                  slti         t5, t5, 1539
                  lhu          t3, -94(sp)
                  lb           t1, 47(sp)
                  srliw        ra, a4, 31
                  c.and        a4, a4
                  srli         s2, s9, 53
                  nop
                  c.li         s9, -1
                  lbu          s2, -96(sp)
                  srai         a3, s1, 26
                  nop
                  andi         s6, a3, -1779
                  c.and        a3, a1
                  sb           tp, -143(sp)
                  remu         t6, t3, s1
                  sd           ra, -28(sp)
                  sltu         ra, s2, t3
                  addw         s1, s1, s3
                  lbu          a3, 221(sp)
                  c.mv         s5, t5
                  srl          zero, gp, a1
                  sb           s3, -65(sp)
                  sltu         s10, a2, t4
                  sh           s8, -114(sp)
                  lhu          a5, 176(sp)
                  lb           a1, 79(sp)
                  c.swsp       a4, 120(sp)
                  lb           s10, 63(sp)
                  lbu          s5, 243(sp)
                  lbu          a7, 9(sp)
                  c.addiw      a4, -1
                  rem          t5, t1, s5
                  mulhsu       ra, t3, a1
                  c.slli       s11, 30
                  rem          a4, a4, a4
                  lbu          a4, 9(sp)
                  sb           s0, 105(sp)
                  addw         s4, s11, t4
                  sh           s7, -36(sp)
                  srliw        t0, s7, 13
                  c.addw       s0, a2
                  lh           s11, -34(sp)
                  lhu          a6, -46(sp) #end riscv_load_store_rand_instr_stream_4
                  slt          t1, t0, s3
999:              srli         a4, s7, 10
                  csrrsi       s0, 0x340, 0
1001:             addiw        s3, zero, 219
                  bge          tp, s6, 1020f
                  divuw        s1, s7, s10
                  auipc        s11, 485595
                  c.sub        a0, a3
                  subw         s5, s6, s6
                  rem          a5, a3, t5
                  c.li         sp, -1
                  sraw         s3, s0, a5
                  c.bnez       s0, 1024f
                  bne          t6, s8, 1030f
                  slli         ra, tp, 14
                  csrrwi       s9, 0x340, 15
                  beq          t2, s1, 1029f
                  xori         s8, a7, -1759
                  sltiu        a6, t2, 1960
                  lui          s3, 284445
                  csrrci       t3, 0x340, 0
                  remu         a3, a4, t5
1020:             mulhu        gp, s2, t2
                  lui          s11, 268331
                  auipc        s4, 1034587
                  ori          s4, s2, 747
1024:             or           zero, a7, tp
                  slt          s9, tp, a2
                  c.nop
                  c.sub        s1, a3
                  lui          ra, 599460
1029:             remu         s10, s8, a4
1030:             c.mv         s8, s1
                  divw         t4, t1, s11
                  bgeu         t5, a4, 1049f
                  c.addw       a1, a4
                  bge          s10, gp, 1046f
                  c.addi16sp   sp, -16
                  srliw        t4, a7, 7
                  c.xor        s1, a5
                  rem          sp, a5, t4
                  srlw         sp, s6, a7
                  andi         s6, sp, -717
                  bge          s3, s2, 1042f
1042:             div          t6, a0, s11
                  c.and        s1, a0
                  c.srli       a4, 7
                  addw         a3, s4, t3
1046:             c.addi16sp   sp, 464
                  c.ebreak;c.nop;
                  srliw        a6, ra, 25
1049:             srai         s10, t1, 43
                  csrrci       t6, 0x340, 0
                  srliw        s7, t0, 8
                  div          ra, s10, s0
                  slt          t1, zero, ra
                  bge          s0, s0, 1072f
                  slliw        s10, s9, 11
                  csrrsi       a5, 0x340, 0
                  divw         t1, a2, s9
                  c.mv         s0, t4
                  sltu         s8, s2, s5
                  sraiw        s1, a5, 15
                  lui          s2, 534727
                  c.mv         a5, s6
                  mulw         t4, s4, s5
                  mulhu        a1, s10, a5
                  c.subw       s0, a2
                  sltiu        zero, t3, -835
                  sraiw        s1, t6, 23
                  fence
                  c.lui        a5, 3
                  c.srai       s0, 3
                  c.nop
1072:             nop
                  c.li         s6, 2
                  auipc        zero, 148231
                  c.add        a3, a2
                  csrrci       a7, 0x340, 0
                  mulhu        t4, tp, s8
                  sll          s11, sp, s6
                  auipc        s7, 628642
                  bge          t5, a6, 1096f
                  ori          s4, t6, 822
                  div          a1, s2, s10
                  srlw         t5, zero, s7
                  slliw        t6, tp, 5
                  c.or         s1, a4
                  srlw         t4, s7, a5
                  srli         sp, s4, 26
                  c.mv         t1, t4
                  sub          a6, sp, s4
                  auipc        a5, 56154
                  mul          s2, t1, s3
                  sra          t3, s1, a0
                  bne          s3, s11, 1101f
                  mulhu        a7, a1, tp
                  c.lui        a5, 30
1096:             csrrsi       a1, 0x340, 0
                  and          a5, s10, a6
                  csrrs        t6, 0x340, t5
                  c.addi16sp   sp, 240
                  mulw         s6, s9, a2
1101:             addw         s1, s3, a5
                  divuw        s3, s10, a3
                  c.nop
                  c.xor        s1, s1
                  c.ebreak;c.nop;
                  remw         a7, ra, s3
                  srai         s5, a0, 25
                  srlw         t0, a6, t3
                  auipc        s8, 358364
                  mul          s2, a1, a0
                  remu         a7, a6, t5
                  csrrci       s5, 0x340, 5
                  c.xor        a3, a5
                  sll          s11, s11, s9
                  srliw        t6, tp, 22
                  nop
                  c.sub        a1, a3
                  csrrw        t0, 0x340, s6
                  addi         s9, a7, -1602
                  c.addi16sp   sp, -16
                  sllw         s6, a3, t0
                  sll          t3, t0, t0
                  lui          a4, 313108
                  slt          s3, s1, zero
                  la           a4, region_0+1127 #start load_store_instr_stream_0
                  la           s9, region_1+1103 #start load_store_instr_stream_1
                  lb           t0, 144(a4)
                  sb           s11, -224(a4)
                  sb           a1, 40(a4)
                  sb           t3, 3(s9)
                  sb           t2, -13(s9)
                  sb           s2, -162(a4)
                  lh           a0, 193(a4)
                  lh           s3, 1(s9)
                  sw           a7, -147(a4)
                  lhu          ra, 215(a4)
                  lbu          a3, -3(s9)
                  sh           t3, -1(s9)
                  lhu          t3, -77(a4)
                  sw           a5, -11(s9)
                  lbu          sp, 14(s9)
                  sh           sp, 85(a4)
                  sb           s7, 4(s9) #end load_store_instr_stream_1
                  sb           t6, 174(a4) #end load_store_instr_stream_0
                  slti         s8, a7, 1940
                  slliw        t5, a7, 26
                  bne          t2, a2, 1146f
                  srl          s6, t0, s7
                  lui          s5, 629447
                  beq          zero, s5, 1131f
1131:             andi         a6, a6, -1067
                  addw         a7, s2, s7
                  c.slli       a1, 5
                  lui          a7, 676547
                  c.beqz       a1, 1151f
                  srlw         s5, s4, gp
                  fence.i
                  lui          t1, 979044
                  mulh         s11, a5, t1
                  addi         sp, s11, -1763
                  csrrwi       a4, 0x340, 10
                  div          a0, s6, gp
                  lui          s1, 707234
                  c.srli       s0, 27
                  sra          s0, s3, s1
1146:             divu         s8, zero, a5
                  xori         s7, tp, 602
                  c.or         a3, a0
                  divw         a0, t6, s4
                  sltu         t5, gp, t0
1151:             c.mv         s2, s0
                  remuw        s2, s8, t4
                  rem          a0, sp, t6
                  slti         s6, t5, -611
                  sraw         t1, s3, a7
                  c.and        a0, a1
                  lui          a5, 115604
                  div          a4, s0, t0
                  mul          s0, sp, s8
                  addw         s0, s0, t5
                  addiw        a5, t4, 192
                  c.addi4spn   a1, sp, 736
                  or           t0, ra, t4
                  slti         s9, t3, 50
                  sll          s8, sp, t0
                  sllw         s1, gp, gp
                  csrrw        t4, 0x340, t4
                  srl          a0, s7, sp
                  beq          s4, s10, 1177f
                  fence.i
                  slli         s2, a3, 61
                  remuw        s2, t1, s11
                  bne          gp, s5, 1184f
                  sllw         s11, ra, s11
                  c.slli       sp, 16
                  sraiw        ra, a3, 31
1177:             c.and        a1, s0
                  c.addi4spn   s1, sp, 896
                  c.addiw      ra, -1
                  c.nop
                  bge          t2, s1, 1188f
                  csrrwi       t4, 0x340, 25
                  addi         zero, t1, -527
1184:             divw         s1, t0, zero
                  c.and        a4, a5
                  c.lui        s10, 3
                  c.andi       a4, 14
1188:             csrrw        s4, 0x340, s5
                  csrrs        s8, 0x340, s1
                  sltiu        a3, s0, -414
                  lui          sp, 373793
                  bge          s0, t2, 1202f
                  add          s11, gp, a1
                  c.srai       s0, 2
                  c.subw       a1, a3
                  divu         a1, s3, t3
                  c.srli       s1, 10
                  mulh         s2, t3, t5
                  addi         s8, tp, -411
                  srai         t5, s6, 59
                  fence.i
1202:             subw         s11, t5, tp
                  rem          s10, t3, zero
                  divw         a6, sp, a2
                  c.addi4spn   a1, sp, 208
                  csrrci       t5, 0x340, 19
                  c.mv         gp, a1
                  c.or         s1, a0
                  bgeu         a4, s8, 1215f
                  bge          a2, ra, 1215f
                  xor          s10, s2, a4
                  blt          s10, s6, 1213f
1213:             rem          s6, s5, s6
                  mulhu        t1, s4, a0
1215:             c.mv         ra, s11
                  srli         t5, s11, 8
                  c.andi       a4, 7
                  .4byte 0x00100073 # ebreak
                  sra          s9, s8, a5
                  sll          s2, tp, tp
                  subw         s10, s3, s7
                  c.addi16sp   sp, 288
                  slliw        s4, s9, 27
                  slli         s9, s4, 37
                  c.ebreak;c.nop;
                  divu         gp, s11, s3
                  c.xor        a1, a3
                  c.addw       a3, s1
                  mulw         gp, s0, s11
                  c.ebreak;c.nop;
                  c.add        a1, sp
                  srai         s1, s6, 25
                  srlw         t0, tp, s0
                  srliw        s6, s2, 1
                  csrrci       zero, 0x340, 28
                  remw         zero, s11, a4
                  nop
                  c.addi       s7, 31
                  divuw        s3, t1, t4
                  srlw         t1, a6, a3
                  mulh         a1, a6, s2
                  subw         s3, t2, t6
                  addw         s4, zero, s4
                  csrrsi       s1, 0x340, 0
                  c.xor        a0, a1
                  div          t6, t0, s9
                  divuw        a4, ra, s5
                  and          t5, ra, s4
                  c.addi4spn   s0, sp, 928
                  c.beqz       a1, 1257f
                  xori         s1, sp, 232
                  slli         a6, t6, 42
                  bltu         s5, s4, 1270f
                  c.andi       a3, -1
                  csrrs        s11, 0x340, a2
                  nop
1257:             fence.i
                  mulhu        t0, s7, zero
                  beq          ra, s10, 1266f
                  remu         a5, a3, tp
                  c.bnez       a3, 1276f
                  andi         zero, t4, 1424
                  rem          gp, s5, s9
                  rem          t3, s11, zero
                  sraiw        t6, a0, 29
1266:             sraw         s1, t5, s2
                  bgeu         t0, s5, 1275f
                  mul          s4, a6, s4
                  auipc        s8, 93594
1270:             c.andi       a0, 20
                  c.mv         s1, a0
                  auipc        t3, 912360
                  sltu         t3, s7, s0
                  srlw         s8, t4, zero
1275:             or           t0, ra, s0
1276:             c.subw       s1, a4
                  ld           t0, 8(t2)
                  sllw         s5, t4, t2
                  addi         t2, t2, 16
                  slti         s11, s0, -967
                  csrrci       ra, 0x340, 29
2229:             addi x8, x5, 0
2229:             c.jr x8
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
.8byte 0x0
.endr
user_stack_end:
.8byte 0x0
.align 2
kernel_instr_start:
.text
.align           2
mtvec_handler:    
                  addi x4, x4, -4
                  sd  x7, (x4)
                  add x7, x4, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x4, x7, zero
                  csrr x28, 0x300 # MSTATUS
                  csrr x28, 0x342 # MCAUSE
                  srli x28, x28, 63
                  bne x28, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x28, 0x341 # MEPC
                  csrr x28, 0x342 # MCAUSE
                  li x18, 0x3 # BREAKPOINT
                  beq x28, x18, ebreak_handler
                  li x18, 0x8 # ECALL_UMODE
                  beq x28, x18, ecall_handler
                  li x18, 0x9 # ECALL_SMODE
                  beq x28, x18, ecall_handler
                  li x18, 0xb # ECALL_MMODE
                  beq x28, x18, ecall_handler
                  li x18, 0x1
                  beq x28, x18, instr_fault_handler
                  li x18, 0x5
                  beq x28, x18, load_fault_handler
                  li x18, 0x7
                  beq x28, x18, store_fault_handler
                  li x18, 0xc
                  beq x28, x18, pt_fault_handler
                  li x18, 0xd
                  beq x28, x18, pt_fault_handler
                  li x18, 0xf
                  beq x28, x18, pt_fault_handler
                  li x18, 0x2 # ILLEGAL_INSTRUCTION
                  beq x28, x18, illegal_instr_handler
                  csrr x18, 0x343 # MTVAL
                  1: la x12, test_done
                  jalr x1, x12, 0

ecall_handler:    
                  la x28, _start
                  sd x0, 0(x28)
                  sd x1, 8(x28)
                  sd x2, 16(x28)
                  sd x3, 24(x28)
                  sd x4, 32(x28)
                  sd x5, 40(x28)
                  sd x6, 48(x28)
                  sd x7, 56(x28)
                  sd x8, 64(x28)
                  sd x9, 72(x28)
                  sd x10, 80(x28)
                  sd x11, 88(x28)
                  sd x12, 96(x28)
                  sd x13, 104(x28)
                  sd x14, 112(x28)
                  sd x15, 120(x28)
                  sd x16, 128(x28)
                  sd x17, 136(x28)
                  sd x18, 144(x28)
                  sd x19, 152(x28)
                  sd x20, 160(x28)
                  sd x21, 168(x28)
                  sd x22, 176(x28)
                  sd x23, 184(x28)
                  sd x24, 192(x28)
                  sd x25, 200(x28)
                  sd x26, 208(x28)
                  sd x27, 216(x28)
                  sd x28, 224(x28)
                  sd x29, 232(x28)
                  sd x30, 240(x28)
                  sd x31, 248(x28)
                  la x12, write_tohost
                  jalr x0, x12, 0

instr_fault_handler:
                  add x7, x4, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x4, x7, zero
                  ld  x7, (x4)
                  addi x4, x4, 4
                  mret

load_fault_handler:
                  add x7, x4, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x4, x7, zero
                  ld  x7, (x4)
                  addi x4, x4, 4
                  mret

store_fault_handler:
                  add x7, x4, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x4, x7, zero
                  ld  x7, (x4)
                  addi x4, x4, 4
                  mret

ebreak_handler:   
                  csrr  x28, 0x341
                  addi  x28, x28, 4
                  csrw  0x341, x28
                  add x7, x4, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x4, x7, zero
                  ld  x7, (x4)
                  addi x4, x4, 4
                  mret

illegal_instr_handler:
                  csrr  x28, 0x341
                  addi  x28, x28, 4
                  csrw  0x341, x28
                  add x7, x4, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x4, x7, zero
                  ld  x7, (x4)
                  addi x4, x4, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x28, 0x300 # MSTATUS;
                  csrr  x28, 0x304 # MIE;
                  csrr  x28, 0x344 # MIP;
                  csrrc x28, 0x344, x28 # MIP;
                  add x7, x4, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x4, x7, zero
                  ld  x7, (x4)
                  addi x4, x4, 4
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
