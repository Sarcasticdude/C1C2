.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x23, h0_start
jalr x0, x23, 0
h0_start:
                  li x11, 0x8000000000001105
                  csrw 0x301, x11
kernel_sp:        
                  la x15, kernel_stack_end

trap_vec_init:    
                  la x11, mtvec_handler
                  ori x11, x11, 0
                  csrw 0x305, x11 # MTVEC

mepc_setup:       
                  la x11, init
                  csrw 0x341, x11

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x11, 0x1800
                  csrw 0x300, x11 # MSTATUS
                  li x11, 0x0
                  csrw 0x304, x11 # MIE
                  mret
init:             
                  li x0, 0xf1196134
                  li x1, 0xc1ed1c64
                  li x2, 0x80000000
                  li x3, 0xfae91e83
                  li x4, 0x3
                  li x5, 0x0
                  li x6, 0x80000000
                  li x7, 0xe
                  li x8, 0xf1ce6a5f
                  li x9, 0xa223d9ab
                  li x11, 0x0
                  li x12, 0x5
                  li x13, 0x0
                  li x14, 0x5
                  li x16, 0x50e18f1a
                  li x17, 0xfde18517
                  li x18, 0x80000000
                  li x19, 0x80000000
                  li x20, 0xf14fa2d9
                  li x21, 0x0
                  li x22, 0x80000000
                  li x23, 0xd
                  li x24, 0x798b7970
                  li x25, 0x6
                  li x26, 0x1
                  li x27, 0x0
                  li x28, 0xcc52c460
                  li x29, 0xf3f190ac
                  li x30, 0x64325a14
                  li x31, 0xc
                  la x10, user_stack_end
main:             csrrc        a1, 0x340, s8
                  sra          t6, zero, zero
                  c.xor        a2, a2
                  c.andi       a2, -1
                  la           t3, sub_3
                  fence
                  addi         t3, t3, -752
                  bne          sp, s10, main_j3 #branch to jump instr
                  srl          t2, a2, zero
                  mul          s9, t5, s11
                  csrrw        s5, 0x340, gp
                  c.addiw      a7, -1
                  c.srai       a4, 30
main_j3:          jalr         t1, t3, 753 #jump main -> sub_3
main_3:           jal          t1, 11f
0:                c.j          6f
1:                c.j          23f
2:                c.j          8f
3:                jal          t5, 12f
4:                c.j          1b
5:                jal          ra, 16f
6:                c.j          2b
7:                jal          ra, 20f
8:                jal          ra, 18f
9:                c.j          21f
10:               c.j          7b
11:               jal          ra, 9b
12:               c.j          14f
13:               c.j          19f
14:               c.j          0b
15:               c.j          4b
16:               jal          ra, 13b
17:               jal          t1, 15b
18:               c.j          22f
19:               jal          t1, 3b
20:               jal          ra, 17b
21:               jal          t1, 5b
22:               c.j          10b
23:               mulh         a2, ra, s8
                  la           sp, region_1+959 #start riscv_hazard_instr_stream_0
                  add          s2, s2, a1
                  c.srli       s0, 19
                  srli         a1, a7, 2
                  and          s2, s0, s2
                  srl          a7, a1, s2
                  c.addi       a4, 16
                  sw           a1, -843(sp)
                  lhu          t5, -177(sp)
                  csrrw        a4, 0x340, a4
                  .4byte 0x00100073 # ebreak
                  sh           a4, -607(sp)
                  divu         s0, s0, t5
                  srai         s0, a1, 8
                  slli         t5, a4, 3
                  sh           a7, 975(sp)
                  lbu          s0, -952(sp)
                  lh           a1, 433(sp)
                  lwu          a7, -31(sp)
                  sll          a4, a7, a1
                  or           s2, a7, a1
                  sraw         a7, a1, a4
                  sh           s0, -617(sp)
                  c.sub        a1, s0
                  sllw         s2, a7, s2
                  mulhsu       a4, t5, s0
                  c.add        s0, s2
                  sltu         t5, a4, a7
                  lh           a7, -317(sp)
                  addiw        s2, a4, -1568
                  lb           a4, -932(sp)
                  slliw        a7, a1, 12
                  lbu          s0, 266(sp)
                  mulhsu       a1, a7, a7
                  lh           s2, -21(sp)
                  sb           a4, 210(sp) #end riscv_hazard_instr_stream_0
                  la           gp, region_1+776 #start load_store_instr_stream_2
                  la           s1, region_1+754 #start load_store_instr_stream_1
                  la           a1, region_1+289 #start load_store_instr_stream_0
                  lh           a3, -116(s1)
                  lbu          s0, 381(s1)
                  lb           s5, -24(a1)
                  lb           s11, -36(a1)
                  lb           t4, -701(s1)
                  lhu          t0, -268(s1)
                  lwu          t2, 7(a1)
                  lb           s10, 62(a1)
                  sb           s4, 187(gp)
                  sh           a6, 566(s1) #end load_store_instr_stream_1
                  lbu          s9, -38(a1)
                  sh           a1, 21(a1)
                  sh           a6, 238(gp)
                  sw           s6, 35(a1)
                  lbu          t0, 27(a1)
                  lbu          tp, 93(gp)
                  lh           t1, -180(gp)
                  lb           s3, -44(a1)
                  lbu          a2, 15(gp) #end load_store_instr_stream_2
                  lbu          s6, 54(a1) #end load_store_instr_stream_0
main_4:           jal          t1, 7f
0:                c.j          12f
1:                c.j          6f
2:                jal          ra, 3f
3:                c.j          4f
4:                jal          t1, 11f
5:                jal          t1, 0b
6:                jal          ra, 10f
7:                c.j          8f
8:                c.j          5b
9:                c.j          13f
10:               jal          ra, 9b
11:               c.j          1b
12:               c.j          2b
13:               c.j          14f
14:               c.addiw      a6, 25
                  la           a1, region_0+30 #start riscv_hazard_instr_stream_2
                  lui          s10, 455360
                  sb           sp, 1878(a1)
                  lb           t3, 1662(a1)
                  sb           sp, 1792(a1)
                  c.srai       s0, 13
                  srliw        t3, s6, 18
                  mulh         sp, s0, t3
                  csrrci       t3, 0x340, 31
                  lw           s6, 454(a1)
                  lbu          s6, 628(a1)
                  remuw        s6, t3, sp
                  lui          s4, 129885
                  lb           t3, 1051(a1)
                  c.nop
                  sb           t3, 295(a1)
                  sb           s0, 520(a1)
                  .4byte 0x00100073 # ebreak
                  lwu          sp, 202(a1)
                  sb           sp, 1355(a1)
                  csrrci       t3, 0x340, 0
                  remu         s0, sp, s6
                  sub          sp, sp, t3
                  c.srli       s0, 10
                  lb           s6, 1769(a1)
                  divw         s0, s10, s10
                  c.addi16sp   sp, 96
                  xor          s10, s6, s10
                  c.sub        s0, s0
                  remuw        s4, s6, s4
                  csrrwi       s0, 0x340, 28
                  c.addi4spn   s0, sp, 112
                  lb           s4, 111(a1)
                  lh           s6, 1522(a1)
                  c.addi16sp   sp, 80
                  lbu          t3, 1881(a1)
                  sb           s4, 1147(a1)
                  slliw        t3, sp, 6
                  mulhsu       sp, s10, s10
                  sltu         s0, sp, s10
                  c.subw       s0, s0
                  fence
                  lbu          t3, 491(a1)
                  c.ebreak;c.nop;
                  sh           s10, 1736(a1)
                  sh           s10, 860(a1) #end riscv_hazard_instr_stream_2
                  la           a6, region_0+1909 #start riscv_hazard_instr_stream_1
                  addi         a7, tp, 675
                  c.mv         s0, tp
                  mulh         tp, t5, t5
                  sltiu        t5, t5, -229
                  lh           tp, 33(a6)
                  divuw        a7, s1, tp
                  lwu          s0, 3(a6)
                  lb           ra, 88(a6)
                  lbu          s1, -60(a6)
                  lbu          s1, -58(a6)
                  remw         s1, t5, s1
                  div          a7, s1, s0
                  c.lui        ra, 21
                  csrrw        a7, 0x340, t5
                  sh           a7, -239(a6)
                  mulhsu       t5, tp, a7
                  sltiu        t5, s0, -831
                  divw         a7, tp, s0
                  sra          tp, tp, s1
                  div          tp, s1, ra
                  lhu          s0, -111(a6)
                  sltiu        s0, s0, 1493
                  sb           ra, 80(a6)
                  lhu          t5, -79(a6)
                  and          t5, s1, ra
                  mulw         s1, tp, ra
                  mulh         tp, s0, s1
                  sraiw        t5, s1, 17
                  lbu          s0, 41(a6)
                  c.or         s1, s0
                  sb           tp, -132(a6) #end riscv_hazard_instr_stream_1
                  la           t6, region_1+1771 #start load_store_instr_stream_0
                  la           s5, region_0+588 #start load_store_instr_stream_1
                  sb           tp, -10(s5)
                  sb           t5, 3(s5)
                  sb           ra, 171(t6)
                  lbu          zero, -232(t6)
                  lh           a7, 2(s5)
                  lbu          a6, -15(s5)
                  lbu          a1, 138(t6)
                  lh           s11, -49(t6)
                  sw           ra, -12(s5)
                  lb           s9, 12(s5)
                  lw           a1, -71(t6)
                  lbu          t2, -61(t6)
                  lbu          s0, 3(s5)
                  lbu          t5, -40(t6)
                  sh           s9, 12(s5) #end load_store_instr_stream_1
                  lhu          s11, 41(t6) #end load_store_instr_stream_0
                  la           s9, region_1+702 #start load_store_instr_stream_1
                  la           sp, region_1+615 #start load_store_instr_stream_0
                  la           s3, region_1+993 #start load_store_instr_stream_2
                  la           a2, region_1+469 #start load_store_instr_stream_3
                  lhu          s0, -323(s3)
                  lh           t5, -31(a2)
                  lh           t4, 42(s9)
                  lbu          s6, -135(s3)
                  lbu          t3, -558(s3)
                  lbu          t6, -6(sp)
                  lbu          gp, 924(s3)
                  sb           s5, 760(s3) #end load_store_instr_stream_2
                  sb           a1, 64(a2)
                  sb           a5, -21(s9)
                  lbu          t3, -61(a2)
                  sb           s5, -51(s9)
                  lbu          a4, 37(a2)
                  sw           s5, 62(s9)
                  lbu          a4, 38(a2)
                  lb           a1, 23(s9)
                  lb           t0, -19(a2)
                  lhu          t4, -5(sp)
                  lhu          s6, 41(a2)
                  lb           s11, -41(s9)
                  lb           t4, 11(sp)
                  sb           a5, -3(sp)
                  lb           gp, -9(sp)
                  lbu          t1, -60(a2)
                  lb           a7, -18(s9) #end load_store_instr_stream_1
                  sb           s10, -40(a2) #end load_store_instr_stream_3
                  lb           s2, 14(sp) #end load_store_instr_stream_0
                  addi         t4, zero, 0 #init loop 0 counter
                  c.addi       a4, 19
                  mul          s8, a5, t1
                  mulhu        a1, t0, s8
                  mul          s6, a7, s1
                  csrrsi       ra, 0x340, 0
                  csrrc        t0, 0x340, a2
                  mulhu        s0, a0, t2
                  xor          s9, a4, t5
                  remw         s8, s8, t2
                  fence.i
                  subw         t0, a3, zero
                  c.add        t5, a6
                  addi         s5, zero, 19 #init loop 0 limit
                  mul          a6, s0, s11
                  csrrwi       t5, 0x340, 19
                  slliw        a3, s6, 3
main_12_0_t:      ori          a1, a4, -1293
                  sraw         t6, zero, s2
                  mulhu        a4, t0, a6
                  addi         t4, t4, 6 #update loop 0 counter
                  nop
                  blt          t4, s5, main_12_0_t #branch for loop 0
                  divw         a6, a6, ra
                  la           t6, region_1+806 #start load_store_instr_stream_1
                  la           t0, region_0+365 #start load_store_instr_stream_0
                  sw           a5, -5(t0)
                  lb           a2, 623(t6)
                  sh           s7, 1008(t6)
                  lb           t5, -255(t6)
                  lb           gp, 392(t6)
                  sb           a4, 13(t0)
                  lb           s0, 9(t0)
                  lh           s5, -358(t6)
                  lh           t3, 7(t0)
                  lw           s5, 286(t6)
                  lwu          a3, 178(t6) #end load_store_instr_stream_1
                  sb           s4, 12(t0) #end load_store_instr_stream_0
                  la           a3, region_0+1917 #start riscv_load_store_hazard_instr_stream_0
                  lbu          s0, 16(a3)
                  lb           sp, 16(a3)
                  sb           a4, 16(a3)
                  lbu          a7, 16(a3)
                  lb           ra, 16(a3)
                  lbu          t0, 14(a3)
                  lbu          s9, 14(a3)
                  mulh         a1, tp, t6
                  lbu          s11, 14(a3)
                  lb           s9, -4(a3)
                  lb           t5, -4(a3)
                  lb           zero, -4(a3)
                  sb           s5, -4(a3)
                  sb           sp, -4(a3) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+1186 #start riscv_load_store_rand_instr_stream_2
                  lbu          a1, -265(sp)
                  lh           s1, 728(sp)
                  sd           a5, -186(sp)
                  c.subw       a1, s0
                  lbu          t3, -413(sp)
                  sb           t3, 182(sp)
                  lb           a2, -201(sp)
                  lh           s9, -234(sp)
                  mulhsu       s1, a7, t5
                  add          a7, gp, s9
                  lb           zero, 75(sp)
                  lb           t2, -515(sp)
                  c.srli       s0, 10
                  c.lui        gp, 14
                  sb           t3, 459(sp)
                  slti         s2, zero, 698
                  lhu          t2, -598(sp)
                  csrrwi       a1, 0x340, 25
                  addw         s4, s1, a6
                  lh           t1, -1102(sp)
                  sb           s9, -67(sp)
                  addiw        s4, sp, 1678
                  sb           a7, -271(sp)
                  sw           s7, -18(sp)
                  lb           a6, -103(sp)
                  sb           gp, -790(sp)
                  lhu          s3, -4(sp)
                  lb           s4, -766(sp)
                  ori          s6, a7, 25
                  lhu          a3, -192(sp)
                  sb           s7, -441(sp)
                  lw           s1, 618(sp) #end riscv_load_store_rand_instr_stream_2
                  la           s2, region_1+62 #start riscv_load_store_rand_instr_stream_1
                  addiw        s0, s9, 1533
                  lhu          sp, 56(s2)
                  fence.i
                  slt          t1, a2, s5
                  lbu          t0, 61(s2)
                  lbu          s1, -9(s2)
                  lhu          t4, 24(s2)
                  srli         a4, s0, 27
                  subw         t1, s7, s0
                  ori          t4, s11, 21
                  lhu          a1, -8(s2)
                  srli         gp, t4, 35
                  lb           a7, -62(s2)
                  lb           s0, -45(s2)
                  xori         s3, gp, -20
                  sb           s1, -61(s2)
                  sb           a6, 46(s2)
                  lb           s6, -37(s2)
                  lbu          a7, 39(s2)
                  slt          s0, a1, t3
                  sb           a1, 1(s2)
                  divu         s1, s6, s9
                  srliw        a3, s2, 25
                  lhu          t2, -10(s2)
                  lb           s0, -16(s2)
                  srl          t0, t2, s4
                  lbu          t2, -25(s2)
                  divuw        t2, s1, s2
                  lbu          t6, -37(s2)
                  csrrc        t4, 0x340, a4
                  auipc        s10, 681038
                  c.addi       s5, -1
                  c.addi       a7, 17
                  sw           a6, -50(s2)
                  sb           s7, 53(s2)
                  sraiw        a1, a4, 17
                  c.addi16sp   sp, 160
                  or           t3, a2, ra
                  lb           t0, -43(s2)
                  .4byte 0x00100073 # ebreak
                  lbu          tp, 40(s2)
                  lbu          s0, 11(s2)
                  lhu          t0, 56(s2)
                  sb           s6, 15(s2)
                  sb           s2, -11(s2)
                  sb           t0, -13(s2)
                  lb           s0, 33(s2)
                  csrrci       gp, 0x340, 11
                  sd           sp, 50(s2)
                  c.addiw      t5, -1
                  lw           a1, 18(s2)
                  lh           s1, -24(s2)
                  sh           a6, -4(s2) #end riscv_load_store_rand_instr_stream_1
                  la           t2, region_0+1745 #start load_store_instr_stream_1
                  sb           t5, -21(t2)
                  la           s9, region_1+1886 #start load_store_instr_stream_0
                  lb           s4, 26(t2)
                  sb           t2, -7(s9)
                  lbu          s6, -58(t2)
                  sb           t0, 3(s9)
                  lbu          zero, -7(s9)
                  lbu          a7, -7(s9)
                  lhu          t4, -27(t2)
                  lbu          a6, -47(t2) #end load_store_instr_stream_1
                  lbu          a3, -3(s9)
                  lb           a7, -9(s9) #end load_store_instr_stream_0
                  la           s8, region_0+696 #start load_store_instr_stream_2
                  la           s0, region_0+939 #start load_store_instr_stream_0
                  lbu          s11, -377(s8)
                  lhu          zero, -215(s0)
                  la           ra, region_0+390 #start load_store_instr_stream_1
                  lb           s10, -255(ra)
                  sb           t2, 651(s8)
                  sb           s0, -122(s0)
                  sd           s6, -123(s0)
                  lb           a6, 119(ra)
                  lbu          t4, -105(s8)
                  lhu          a4, 21(s0)
                  lhu          a2, 538(s8)
                  lbu          sp, 181(ra)
                  lbu          t3, 119(ra)
                  lwu          a3, -83(s0)
                  sh           s0, 590(s8)
                  lbu          t0, 156(ra)
                  lbu          s4, -206(s0)
                  lb           s5, 1182(s8)
                  sb           t4, -47(s8)
                  lhu          t5, 104(ra)
                  lbu          a6, -519(s8)
                  lw           t0, 194(ra) #end load_store_instr_stream_1
                  lbu          a7, 1098(s8) #end load_store_instr_stream_2
                  lbu          tp, 86(s0) #end load_store_instr_stream_0
                  addi         s0, zero, -10 #init loop 0 counter
                  sub          s10, s6, a2
                  sltu         t5, s9, s0
                  sltiu        ra, t0, -556
                  sraiw        a6, s5, 26
                  addi         zero, zero, 0 #init loop 0 limit
main_13_0_t:      c.add        s10, s5
                  slliw        a1, a5, 31
                  c.nop
                  csrrwi       tp, 0x340, 10
                  addi         s0, s0, 2 #update loop 0 counter
                  nop
                  c.ebreak;c.nop;
                  divuw        t1, a6, sp
                  srl          t4, a6, a1
                  auipc        s8, 642795
                  c.beqz       s0, main_13_0_t #branch for loop 0
                  c.subw       a4, s0
                  la           sp, region_0+672 #start riscv_load_store_rand_instr_stream_0
                  sb           t2, 340(sp)
                  sb           s4, -553(sp)
                  addi         t3, s4, 1841
                  lb           a4, -91(sp)
                  sltu         zero, s7, a2
                  rem          s11, a5, a6
                  divu         tp, s5, t1
                  sb           a1, -419(sp)
                  or           s8, a2, a0
                  lhu          s4, -614(sp)
                  lb           s11, 443(sp)
                  sra          s2, zero, t4
                  lh           s2, -606(sp)
                  lh           a6, 1296(sp)
                  lhu          s6, -418(sp)
                  lh           a2, 1068(sp)
                  lbu          a7, 811(sp)
                  slt          s0, s0, s1
                  srliw        t6, a3, 0
                  lb           s8, 636(sp)
                  sb           s3, 209(sp)
                  addiw        a3, zero, 893
                  xor          s6, s5, t5
                  lhu          s10, 1192(sp)
                  lb           gp, 1125(sp) #end riscv_load_store_rand_instr_stream_0
                  la           gp, region_1+196 #start riscv_load_store_hazard_instr_stream_1
                  lbu          s5, 59(gp)
                  lb           t2, 59(gp)
                  lbu          t2, 16(gp)
                  sw           s6, 16(gp)
                  lb           s6, 16(gp)
                  sh           s4, 16(gp)
                  sb           s10, 16(gp)
                  lbu          s3, 16(gp)
                  c.or         s0, a1
                  sh           tp, 16(gp)
                  srliw        a3, s1, 16
                  lh           ra, 16(gp)
                  sw           a3, 16(gp)
                  sb           ra, 16(gp)
                  c.mv         a3, ra
                  lhu          t1, 16(gp)
                  sllw         t0, s6, t3
                  sllw         a6, a1, a5
                  lb           tp, -58(gp)
                  lb           s6, -58(gp)
                  sh           s3, -58(gp)
                  add          a6, t4, zero
                  srlw         a3, s9, a5
                  lhu          a4, -58(gp)
                  lh           s1, 50(gp)
                  sb           t2, 50(gp) #end riscv_load_store_hazard_instr_stream_1
                  la           t2, region_0+353 #start riscv_load_store_hazard_instr_stream_2
                  sb           t1, 1048(t2)
                  sb           t1, 1048(t2)
                  lbu          t1, 1048(t2)
                  lbu          a4, 1048(t2)
                  lb           gp, -118(t2)
                  sb           a0, -118(t2)
                  lbu          s4, -118(t2)
                  lbu          zero, -118(t2)
                  lbu          s0, -118(t2)
                  lbu          t5, -118(t2)
                  sb           a2, -118(t2)
                  lb           t0, -118(t2)
                  lbu          s11, -118(t2)
                  lbu          s3, -118(t2)
                  lbu          a6, -118(t2)
                  mulh         s11, s1, t0
                  lbu          s4, -118(t2)
                  lbu          s11, -118(t2)
                  lb           s2, -118(t2)
                  lhu          zero, -341(t2)
                  lb           a6, -341(t2) #end riscv_load_store_hazard_instr_stream_2
                  mul          a3, tp, a1
                  srlw         s0, ra, s6
                  mulhu        s4, zero, t6
                  div          t2, t1, t1
                  srli         a3, a6, 55
                  csrrw        sp, 0x340, a1
                  c.li         s8, 11
                  divu         s5, s0, s2
                  xori         t5, a0, 1660
                  sllw         s3, s1, t2
                  csrrw        a3, 0x340, s0
                  fence
                  srai         sp, s9, 31
                  c.xor        a1, a3
                  slt          t5, s5, ra
                  mulh         t5, s10, a1
                  subw         t4, a2, t0
                  c.addi16sp   sp, 400
                  and          s1, t1, s8
                  div          t2, s7, s6
                  csrrw        s2, 0x340, s6
                  or           s5, gp, s0
                  c.srli       a4, 27
                  remuw        ra, a7, tp
                  c.sub        a2, a1
                  c.beqz       a3, 43f
                  csrrci       t4, 0x340, 0
                  nop
                  bgeu         t6, s5, 44f
                  divu         s3, t2, a0
                  sltiu        sp, t5, -214
                  c.srli       a3, 1
                  auipc        t1, 661103
                  sltiu        t0, a2, -1433
                  c.addiw      ra, 6
                  ori          a7, s9, 592
                  lui          t5, 183734
                  or           ra, s3, s0
                  srliw        a3, a2, 0
                  subw         t2, a3, s2
                  xor          a6, t0, t2
                  .4byte 0x00100073 # ebreak
                  srlw         t0, s3, a3
43:               addiw        s5, s9, -162
44:               mulhsu       t1, s10, zero
                  c.add        s6, gp
                  c.subw       a3, a3
                  beq          s5, a5, 54f
                  c.sub        a4, s1
                  c.li         t5, 24
                  addiw        t5, s3, 839
                  sltiu        s9, a2, 1121
                  csrrs        sp, 0x340, s7
                  nop
54:               c.srli       s0, 16
                  mul          a3, s4, s0
                  add          t0, a4, t2
                  c.lui        s4, 13
                  c.bnez       a4, 78f
                  divuw        s3, a7, s1
                  lui          t1, 686190
                  add          a7, a1, s8
                  mulhu        t2, gp, s5
                  divw         a7, s9, ra
                  sub          t0, a2, s8
                  c.and        a2, a0
                  remu         a6, t2, a4
                  blt          s4, sp, 78f
                  c.slli       t1, 30
                  rem          gp, s1, s2
                  slli         t4, a4, 20
                  csrrw        s3, 0x340, t4
                  srai         t2, a2, 23
                  c.subw       a3, a0
                  beq          ra, s1, 90f
                  csrrs        tp, 0x340, s8
                  mulw         s2, a1, s9
                  slliw        sp, a3, 28
78:               remuw        a4, sp, t3
                  subw         s6, t3, s7
                  csrrc        s11, 0x340, s11
                  beq          t1, s2, 91f
                  c.addi       a1, 11
                  csrrc        sp, 0x340, s11
                  csrrc        s5, 0x340, t2
                  c.or         s1, a5
                  c.lui        s4, 20
                  c.addiw      a4, -1
                  srlw         s2, a4, a5
                  mulhu        s6, s7, s10
90:               sllw         sp, t5, s1
91:               remw         a2, t0, a1
                  c.srai       a1, 3
                  sraw         a2, s6, s9
                  bltu         a2, s2, 114f
                  slti         a3, a5, 1892
                  sraw         s1, s9, a6
                  sraiw        a7, s4, 13
                  mulh         tp, s1, tp
                  ori          a4, t4, 1914
                  mulhsu       gp, t0, t6
                  c.add        s4, gp
                  subw         gp, a1, a0
                  xori         s6, t3, -1257
                  c.sub        s1, a0
                  srai         s4, gp, 48
                  nop
                  srl          s5, tp, a3
                  addi         s10, ra, -1949
                  srliw        s5, zero, 26
                  addiw        s3, s9, -715
                  remu         s8, a2, s9
                  slli         a7, s4, 14
                  beq          a6, t4, 129f
114:              remw         s0, t1, a2
                  c.nop
                  csrrci       a6, 0x340, 7
                  c.addi4spn   a2, sp, 976
                  bge          s3, a2, 132f
                  rem          a6, s9, t1
                  lui          tp, 964844
                  csrrwi       a1, 0x340, 30
                  addi         a2, a5, 1510
                  xori         gp, tp, -115
                  sraiw        gp, a4, 6
                  sraiw        s5, s10, 26
                  mul          s1, t6, s9
                  csrrs        ra, 0x340, t3
                  csrrc        a2, 0x340, t1
129:              auipc        s2, 638791
                  c.addw       s0, a2
                  c.or         a4, s1
132:              xor          a7, t6, a7
                  bgeu         ra, a7, 136f
                  c.addi4spn   a3, sp, 208
                  bltu         s3, t6, 138f
136:              remu         s10, sp, a5
                  c.addw       s1, a4
138:              c.li         t1, 24
                  addw         t6, ra, tp
                  .4byte 0x00100073 # ebreak
                  or           t5, t4, t0
                  c.addiw      s9, 31
                  c.addi16sp   sp, -16
                  c.nop
                  c.xor        a4, a5
                  c.addi16sp   sp, -16
                  c.and        a2, a4
                  divuw        gp, a0, s9
                  c.addi16sp   sp, 240
                  lui          s8, 293110
                  mulw         s10, a1, ra
                  sra          t2, t4, s2
                  c.nop
                  rem          a7, tp, a7
                  c.addi4spn   s0, sp, 160
                  c.nop
                  csrrwi       gp, 0x340, 28
                  div          s11, s4, s3
                  csrrc        s0, 0x340, s7
                  slli         s1, t0, 40
                  c.bnez       s0, 172f
                  srlw         s1, t3, a3
                  remw         s9, a2, s6
                  c.bnez       a3, 173f
                  c.andi       s1, -1
                  remw         s2, t3, a7
                  remuw        s4, a4, a0
                  addiw        s1, zero, 983
                  fence
                  lui          s5, 845366
                  addi         t2, a1, -1230
172:              divw         s1, s6, a0
173:              sltu         a3, t2, s3
                  auipc        s4, 226320
                  mulhsu       tp, t0, s8
                  srl          s5, a0, s5
                  sltu         s4, zero, t6
                  c.li         t5, -1
                  fence
                  sltiu        s2, t4, 1004
                  sltiu        t4, zero, 695
                  add          a4, t1, t6
                  csrrci       t0, 0x340, 0
                  subw         s8, zero, s4
                  sub          t0, ra, s1
                  sltu         sp, s1, t4
                  sltiu        t2, t5, -333
                  fence.i
                  slli         s1, zero, 25
                  div          s0, sp, s11
                  csrrci       s10, 0x340, 0
                  sraiw        s1, s6, 18
                  c.xor        s1, a1
                  subw         a4, a4, gp
                  sraw         s1, s11, s5
                  addw         t0, a4, ra
                  xori         s11, a4, -1626
                  c.addw       a1, a2
                  rem          sp, tp, a5
                  c.addi16sp   sp, 208
                  xor          t6, s10, s7
                  and          s1, t2, s0
                  c.srli       a4, 2
                  sltiu        s1, t4, 393
                  .4byte 0x00100073 # ebreak
                  c.addiw      tp, -1
                  csrrci       t0, 0x340, 28
                  sltiu        t2, a0, 580
                  c.xor        s1, s0
                  csrrsi       s0, 0x340, 0
                  remu         s9, a6, sp
                  c.mv         s0, a3
                  c.addiw      s8, -1
                  csrrwi       s2, 0x340, 15
                  mulw         t4, t0, a5
                  srli         s5, zero, 31
                  divuw        s8, a2, s7
                  sllw         s10, a0, s9
                  slliw        s5, gp, 12
                  c.li         s0, 13
                  c.and        a4, a5
                  c.srli       a2, 25
                  c.bnez       a4, 231f
                  div          s3, s10, a0
                  andi         zero, a3, 318
                  srlw         t2, s0, s9
                  addiw        s3, a4, -732
                  remw         s8, t4, s8
                  or           s4, s2, s2
                  srai         t1, a3, 17
231:              lui          a2, 592694
                  c.li         t1, 16
                  remw         s11, a2, gp
                  sub          a4, t1, gp
                  andi         gp, gp, -660
                  addw         a6, a4, a2
                  c.or         a3, a2
                  c.addi       gp, -1
                  c.add        sp, t5
                  mul          a2, s0, a7
                  c.add        t3, s0
                  c.or         a3, a3
                  csrrs        zero, 0x340, s2
main_5:           jal          t1, 9f
0:                jal          ra, 12f
1:                c.j          3f
2:                jal          a6, 10f
3:                c.j          13f
4:                jal          ra, 6f
5:                c.j          0b
6:                c.j          2b
7:                c.j          11f
8:                jal          t1, 14f
9:                jal          t1, 8b
10:               jal          t0, 5b
11:               jal          ra, 15f
12:               c.j          7b
13:               c.j          4b
14:               jal          t1, 1b
15:               csrrw        s10, 0x340, a5
                  auipc        a7, 576534
                  c.and        s1, s0
                  slli         s6, t5, 42
                  slli         s0, s0, 53
                  c.beqz       s1, 258f
                  c.srli       a2, 28
                  slliw        a4, a0, 9
                  c.or         s0, a2
                  mulw         s11, a6, t3
                  c.slli       t1, 1
                  sll          tp, s8, s2
                  nop
                  ori          s2, t5, -1068
                  nop
258:              remw         s3, s9, a5
                  bne          s8, t1, 263f
                  addiw        s0, zero, 876
                  sra          tp, ra, ra
                  c.addw       a4, a4
263:              c.nop
                  mulhsu       a1, t3, t6
                  and          s5, s2, a3
                  sllw         a6, a5, s5
                  srli         tp, a4, 9
                  csrrw        sp, 0x340, t0
                  csrrw        t0, 0x340, s2
                  nop
                  c.bnez       s0, 289f
                  addiw        s10, s11, 379
                  c.beqz       s0, 275f
                  bgeu         zero, a5, 291f
275:              c.andi       a2, 10
                  sllw         s4, s6, s8
                  beq          t0, a2, 296f
                  .4byte 0x00100073 # ebreak
                  remu         s2, a4, zero
                  sra          a6, tp, a0
                  bne          a3, s1, 295f
                  ori          s5, s8, -1215
                  addiw        s6, a6, 1831
                  slli         t1, gp, 25
                  blt          sp, s3, 302f
                  slliw        t2, s0, 5
                  mulhsu       t6, a2, t2
                  add          a3, s7, s4
289:              c.srli       a4, 23
                  bne          s7, s10, 292f
291:              sltiu        a3, t1, -1130
292:              blt          a3, a2, 303f
                  mul          t3, t4, s0
                  auipc        s6, 165260
295:              c.sub        s1, a2
296:              c.add        s9, a4
                  csrrci       t3, 0x340, 0
                  c.addi4spn   a1, sp, 944
                  or           s2, sp, a1
                  sra          a7, a6, s10
                  srli         a3, s9, 60
302:              bgeu         a5, t2, 313f
303:              ori          a4, s9, -1269
                  c.ebreak;c.nop;
                  c.addi16sp   sp, 80
                  c.xor        s1, s1
                  csrrci       a6, 0x340, 0
                  c.lui        s10, 26
                  fence
                  beq          zero, s4, 320f
                  sraiw        s0, t5, 4
                  sub          t6, a7, ra
313:              srli         t4, a2, 51
                  auipc        zero, 55968
                  remuw        a7, t4, s1
                  c.ebreak;c.nop;
                  c.or         a4, s0
                  mulhu        a1, a1, a0
                  add          gp, gp, t5
320:              addiw        zero, s10, 1127
                  mulhsu       t4, sp, t5
                  csrrci       tp, 0x340, 16
                  mulw         t3, sp, a5
                  xori         s0, s9, -1209
                  bltu         a4, a3, 344f
                  divuw        s10, t5, s8
                  auipc        t6, 616951
                  c.sub        s0, s1
                  c.andi       a1, -1
                  ori          a2, a7, 565
                  srl          s10, s7, s6
                  srlw         s6, s0, a3
                  bne          tp, s7, 345f
                  sub          s2, s2, s3
                  bne          t3, t0, 345f
                  add          gp, s7, s11
                  c.subw       a4, a3
                  c.addi4spn   s0, sp, 224
                  auipc        t3, 311846
                  srlw         s5, s11, t5
                  sub          t6, s7, zero
                  sub          t6, s11, s5
                  c.ebreak;c.nop;
344:              sllw         gp, ra, a3
345:              remuw        s8, s5, s0
                  c.beqz       s0, 348f
                  srli         ra, t4, 49
348:              mulh         tp, t6, a3
                  c.nop
                  sll          a2, s11, t4
                  mulhsu       gp, s8, zero
                  sll          a7, s1, s8
                  blt          s7, a2, 370f
                  c.xor        a1, a5
                  c.subw       a3, a4
                  c.bnez       a4, 370f
                  c.beqz       a3, 375f
                  bge          s8, ra, 368f
                  bne          gp, gp, 362f
                  mulh         s3, s9, t5
                  c.addi       s8, 1
362:              divu         t2, a0, s5
                  sll          t4, a5, s10
                  sllw         s6, s3, a1
                  or           s0, t1, s4
                  c.bnez       a4, 375f
                  c.addiw      t2, -1
368:              .4byte 0x00100073 # ebreak
                  c.srai       s0, 9
370:              csrrwi       a7, 0x340, 6
                  srli         s8, s11, 46
                  addiw        tp, a7, 1671
                  c.sub        a3, a5
                  c.add        t0, s2
375:              sltu         t6, zero, a2
                  mulh         s2, t6, s7
                  la           t3, sub_1
                  c.addw       a3, a4
                  c.mv         sp, t1
                  addi         t3, t3, -600
                  c.addw       s1, a1
                  xori         sp, s11, -741
                  sra          a3, s7, s11
                  xor          t2, gp, s11
                  divuw        t6, s2, s7
                  bgeu         a7, s9, main_j2 #branch to jump instr
                  c.addiw      t1, 26
main_j2:          jalr         t1, t3, 601 #jump main -> sub_1
                  sra          a6, gp, t5
                  fence.i
                  .4byte 0x00100073 # ebreak
                  nop
                  fence.i
                  c.addi       a1, -1
                  csrrsi       t0, 0x340, 24
                  fence
                  csrrc        s5, 0x340, s0
                  c.addiw      t4, 11
                  .4byte 0x00100073 # ebreak
                  slliw        a2, s3, 21
                  addi         s6, s5, 474
                  c.slli       s3, 13
                  c.xor        a4, a2
                  beq          s0, s9, 411f
                  addi         a6, gp, 1657
                  and          a7, s9, s5
                  slt          ra, a4, a5
                  divu         s8, s3, a0
                  xori         a7, a4, 31
                  c.and        a1, a1
                  ori          s9, s7, 1349
                  remuw        t4, t0, gp
                  c.srai       s0, 3
                  c.addw       a4, a5
                  mulhu        s4, s9, a4
                  divu         a2, a3, s7
                  xor          a6, t6, a5
                  addi         a2, t1, -799
                  .4byte 0x00100073 # ebreak
                  bgeu         a7, t6, 418f
                  c.bnez       a2, 412f
                  remu         t1, a0, ra
411:              xor          t1, t0, s2
412:              sltiu        s3, t6, -1641
                  slti         t1, t1, 1021
                  c.lui        s9, 16
                  srlw         a4, s9, gp
                  divu         a2, s2, t1
                  c.addi4spn   s0, sp, 960
418:              c.addiw      a4, -1
                  c.addw       a1, a4
                  c.beqz       a1, 440f
                  bltu         a6, zero, 435f
                  beq          a2, t0, 440f
                  div          s9, a5, s7
                  mulhu        a2, gp, t5
                  srliw        t3, ra, 29
                  c.or         s1, a2
                  slt          s4, t5, s2
                  nop
                  divu         t5, t1, s3
                  c.beqz       a4, 447f
                  c.bnez       s1, 433f
                  srai         zero, t4, 28
433:              bne          s9, s0, 445f
                  csrrci       s8, 0x340, 0
435:              sll          t4, a0, s4
                  c.addw       a4, a1
                  srai         t1, s6, 57
                  sltiu        s2, t5, -2011
                  c.addi       sp, -1
440:              mul          tp, t2, sp
                  remw         s8, zero, s6
                  c.srli       a2, 15
                  c.sub        s1, s0
                  c.sub        s1, a5
445:              subw         gp, t3, t0
                  xori         s2, ra, 1095
447:              c.li         s3, -1
                  srliw        t0, a4, 22
                  divu         t2, zero, s7
                  or           t5, a3, a7
                  c.bnez       s1, 462f
                  bltu         t0, s11, 462f
                  c.lui        a3, 28
                  add          s3, t0, a1
                  xor          t5, tp, a5
                  subw         t1, a1, t0
                  sll          s6, s2, t6
                  srliw        s2, t5, 11
                  xori         s6, s10, 2018
                  add          s1, s0, s2
                  sub          ra, t6, a0
462:              c.addi       a1, 21
                  srlw         zero, s2, s11
                  nop
                  srl          tp, t6, a1
                  add          s9, s0, a0
                  andi         a3, gp, -708
                  and          s4, s5, s8
                  c.subw       s0, a4
                  blt          s3, t0, 481f
                  remw         ra, s8, s2
                  c.mv         gp, a5
                  divuw        a6, a7, sp
                  .4byte 0x00100073 # ebreak
                  add          tp, tp, tp
                  c.slli       gp, 8
                  xori         s4, a0, 1960
                  add          s2, a5, s11
                  add          s8, s1, s9
                  c.addi       s2, 9
481:              c.srli       a2, 5
                  csrrci       t3, 0x340, 27
                  c.and        a2, a0
                  remu         t5, t2, a4
                  divu         zero, s3, t5
                  bne          t6, s10, 506f
                  fence
                  addw         t0, s7, s2
                  c.or         a4, a3
                  c.xor        a2, a2
                  c.srai       a3, 23
                  srai         s1, s8, 3
                  c.beqz       s0, 504f
                  csrrc        t4, 0x340, t0
                  bge          s9, s6, 505f
                  ori          s4, s5, -420
                  slt          s10, a7, tp
                  xor          tp, tp, s6
                  fence.i
                  remu         s5, a2, s4
                  auipc        s2, 422216
                  c.addiw      s3, 14
                  sllw         ra, s1, a0
504:              c.srai       s0, 11
505:              c.sub        s0, a5
506:              srliw        s9, tp, 10
                  fence
                  c.beqz       s1, 512f
                  csrrci       s9, 0x340, 26
                  c.or         a2, a0
                  c.andi       s1, -1
512:              sll          s4, a1, sp
                  divu         t4, a2, t0
                  sltiu        tp, t5, -1298
                  c.slli       t4, 25
                  bltu         t5, s11, 523f
                  div          a2, a0, s11
                  remuw        s11, gp, s9
                  csrrc        t1, 0x340, a5
                  c.addiw      a7, -1
                  divu         tp, t6, s1
                  andi         s8, a4, 488
523:              nop
                  or           a1, t0, s0
                  xor          t4, s4, s8
                  divw         s5, s10, ra
                  slliw        s11, s1, 20
                  c.srli       a2, 21
                  c.addi16sp   sp, 368
                  csrrwi       t6, 0x340, 26
                  c.lui        a7, 2
                  sllw         a3, s0, sp
                  sraw         gp, s0, s9
                  xori         t5, s3, 365
                  csrrs        tp, 0x340, a1
                  c.bnez       a4, 544f
                  mulhu        t3, s0, t1
                  c.mv         t3, s0
                  blt          s7, ra, 555f
                  remu         t2, t0, t6
                  slli         t2, a5, 39
                  mulw         t1, zero, s8
                  remw         t0, s10, t6
544:              sra          a7, s9, ra
                  c.addi       a7, 4
                  mulw         s10, s0, s6
                  lui          t1, 408559
                  c.xor        a1, a2
                  csrrc        t4, 0x340, s2
                  .4byte 0x00100073 # ebreak
                  sraw         s10, s10, t0
                  nop
                  sra          gp, s9, a1
                  c.slli       s10, 20
555:              remu         t4, s8, zero
                  subw         tp, s4, t4
                  mulw         s4, a3, s4
                  mulh         s11, s1, s10
                  nop
                  srl          s8, a7, t0
                  fence.i
                  srl          s5, t2, gp
                  c.subw       a3, s0
                  slti         t6, a0, -1743
                  c.beqz       a3, 576f
                  addiw        a7, s4, 886
                  mulhsu       s10, tp, t0
                  c.addi       a3, 1
                  auipc        t4, 264717
                  csrrc        t1, 0x340, s7
                  c.subw       a4, a5
                  c.bnez       a2, 591f
                  csrrwi       s8, 0x340, 17
                  c.sub        a3, a0
                  c.addi       a3, 19
576:              srlw         t3, a2, t2
                  addiw        s10, t6, 1855
                  c.addi16sp   sp, -16
                  c.addi4spn   s0, sp, 480
                  csrrc        t6, 0x340, t3
                  c.add        ra, gp
                  csrrwi       tp, 0x340, 6
                  .4byte 0x00100073 # ebreak
                  rem          s5, s3, tp
                  c.addi       t0, 30
                  sra          sp, s5, s7
                  .4byte 0x00100073 # ebreak
                  mul          s8, s7, a3
                  c.lui        s3, 2
                  mulhsu       a4, s0, s10
591:              add          s0, s0, s0
                  xor          t0, s8, s5
                  c.ebreak;c.nop;
                  c.xor        a4, a1
                  slliw        s3, a2, 21
                  csrrs        s6, 0x340, a5
                  c.or         s0, a2
                  sltu         zero, a6, a7
                  sub          s11, s9, s0
                  c.li         s10, 16
                  slli         tp, s11, 15
                  .4byte 0x00100073 # ebreak
                  csrrsi       sp, 0x340, 0
                  c.beqz       a1, 620f
                  beq          zero, sp, 621f
                  c.sub        s1, a0
                  csrrs        t3, 0x340, t5
                  sra          s0, a6, a4
                  or           t6, a2, s1
                  mul          gp, t5, sp
                  csrrwi       tp, 0x340, 31
                  c.or         a4, a5
                  sltiu        t5, t3, 479
                  sll          a2, gp, a5
                  c.add        s1, s4
                  mulhsu       s9, zero, a2
                  srlw         t5, ra, s11
                  sltiu        t6, s0, -885
                  sraw         a1, a7, ra
620:              sraiw        s4, s4, 11
621:              addw         tp, s2, s7
                  c.addiw      t1, 15
                  csrrs        s3, 0x340, s7
                  sltu         s0, a1, tp
                  c.lui        s5, 24
                  remw         s8, zero, a6
                  c.andi       s1, 0
                  auipc        t4, 444573
                  andi         t4, t1, -1216
                  c.and        s0, a3
                  xor          t1, t3, t4
                  fence.i
                  c.slli       s9, 26
                  csrrwi       s11, 0x340, 28
                  .4byte 0x00100073 # ebreak
                  and          s4, t1, t0
                  sltu         zero, s5, s10
                  nop
                  slli         t2, s10, 28
                  sll          s8, s11, a3
                  c.ebreak;c.nop;
                  subw         t4, s7, t5
                  divuw        a2, t2, ra
                  csrrc        s4, 0x340, a7
                  csrrwi       s5, 0x340, 28
                  srlw         t3, a7, a1
                  srli         a6, a4, 37
                  sra          s11, ra, t3
                  sltiu        s4, a4, 1424
                  mulhsu       s0, s10, a5
                  mul          a3, s2, a7
                  csrrci       t0, 0x340, 0
                  sraw         a2, a0, a7
                  sub          a4, a2, t0
                  auipc        t3, 781005
                  sltiu        t5, a3, 765
                  c.addw       s0, a1
                  mulw         a7, s11, a0
                  remu         s6, s9, a4
                  mulw         t0, t6, gp
                  remu         s4, ra, a3
                  csrrs        gp, 0x340, t2
                  c.addi4spn   s1, sp, 800
                  c.and        a1, a2
                  beq          t6, s11, 675f
                  c.bnez       a4, 682f
                  sub          a1, s0, a1
                  c.bnez       s1, 670f
                  csrrs        t2, 0x340, s3
670:              c.mv         t1, a7
                  c.srai       s1, 1
                  and          t6, t0, a5
                  divw         a3, s4, s11
                  csrrs        s9, 0x340, sp
675:              sraw         s11, a7, gp
                  csrrc        a7, 0x340, t0
                  divw         t3, tp, t4
                  c.srli       a3, 4
                  remu         t4, t1, t4
                  c.addiw      a7, 6
                  mulw         a3, a6, gp
682:              c.addi16sp   sp, -16
                  c.srli       s1, 23
                  slliw        sp, gp, 22
                  andi         zero, s11, -473
                  c.add        s10, t5
                  c.addi4spn   a2, sp, 688
                  c.mv         a6, s7
                  bgeu         sp, s9, 706f
                  fence.i
                  c.addw       s1, a3
                  csrrwi       s6, 0x340, 12
                  mulw         t1, s6, s3
                  sllw         t3, s8, t1
                  c.bnez       a4, 714f
                  sllw         gp, s6, a3
                  mul          a2, t6, s9
                  sraw         a7, a6, a1
                  add          s2, t6, t5
                  add          s4, t3, tp
                  c.add        s4, s11
                  bge          t6, s5, 712f
                  addi         t2, s4, -1910
                  c.bnez       s1, 722f
                  bltu         t1, a4, 719f
706:              xori         t0, s8, 1767
                  rem          gp, s3, t4
                  c.srai       a1, 16
                  beq          t5, s9, 723f
                  remuw        gp, s8, s5
                  c.nop
712:              nop
                  ori          tp, a6, -1885
714:              csrrwi       ra, 0x340, 0
                  div          zero, a2, gp
                  lui          s6, 324638
                  mulw         t5, a1, s9
                  slt          t6, a7, t2
719:              csrrwi       s11, 0x340, 29
                  c.addi4spn   s1, sp, 528
                  c.srli       a4, 26
722:              subw         s9, t3, t1
723:              csrrw        gp, 0x340, ra
                  xor          t5, s5, s2
                  bne          s8, s11, 737f
                  c.addi       ra, -1
                  c.bnez       s0, 734f
                  srai         t3, s9, 17
                  add          t4, s4, zero
                  sll          t3, t2, s1
                  csrrc        s11, 0x340, s5
                  or           s0, s7, t1
                  bge          a2, s1, 753f
734:              c.or         a2, s0
                  bge          a6, s8, 738f
                  fence.i
737:              bltu         t5, t4, 741f
738:              sltiu        a3, s0, -729
                  sllw         t1, s3, s3
                  sraiw        a7, a5, 12
741:              mulhu        t0, zero, a6
                  srl          s5, s9, a3
                  remu         s8, a6, sp
                  or           t6, s8, s2
                  c.and        s1, s1
                  c.ebreak;c.nop;
                  csrrs        gp, 0x340, s6
                  c.addw       a1, a1
                  srliw        t5, t4, 9
                  sra          a7, s2, t1
                  c.ebreak;c.nop;
                  c.slli       s2, 1
753:              slli         tp, t4, 60
                  srl          a6, t2, s1
                  slliw        a4, t2, 12
                  csrrs        s2, 0x340, a1
                  srai         s0, s3, 7
                  beq          tp, t1, 766f
                  srai         a3, s7, 43
                  srlw         s0, a5, t3
                  c.addi4spn   a4, sp, 544
                  mulhsu       ra, a7, zero
                  c.subw       a1, a2
                  c.bnez       a2, 767f
                  lui          s5, 1013598
766:              slliw        gp, tp, 11
767:              remw         s4, s5, s8
                  slti         ra, t0, -824
                  srli         a3, s0, 4
                  sltu         s3, a0, a5
                  sllw         tp, s2, t6
                  c.beqz       a2, 790f
                  csrrs        sp, 0x340, s1
                  sra          s8, s0, sp
                  c.li         t4, -1
                  mulh         s10, a6, t1
                  c.srai       s0, 19
                  c.ebreak;c.nop;
                  c.addi16sp   sp, 480
                  xori         t0, a7, 791
                  srai         s8, s10, 50
                  c.li         t6, -1
                  c.mv         s2, s6
                  divuw        s6, t2, a1
                  sra          s0, t1, s0
                  srliw        s10, sp, 17
                  addiw        s0, a1, -203
                  c.addw       a3, a0
                  c.slli       a2, 20
790:              xor          tp, s1, s0
                  divuw        t5, a2, a3
                  csrrs        a3, 0x340, t0
                  c.ebreak;c.nop;
                  addw         s2, s6, s10
                  mulhu        a4, s5, a2
                  c.beqz       a3, 807f
                  and          s10, s6, a0
                  divw         a3, gp, s3
                  or           t4, s4, zero
                  sltiu        ra, s9, 1293
                  srliw        s9, a3, 19
                  remuw        a7, a0, a7
                  divuw        a1, s6, t0
                  csrrwi       tp, 0x340, 23
                  c.and        a1, a0
                  remw         s6, s7, t6
807:              divuw        t4, s11, s3
                  bgeu         t6, s6, 819f
                  slt          sp, s6, a3
                  or           zero, a4, s7
                  c.srli       a2, 9
                  c.subw       a4, a5
                  la           s11, sub_2
                  remu         t2, s4, s2
                  addi         s11, s11, -759
                  c.nop
                  .4byte 0x00100073 # ebreak
                  slti         t4, a4, 803
                  sllw         ra, a1, a1
                  sra          s1, s9, a1
main_j1:          jalr         t1, s11, 760 #jump main -> sub_2
                  csrrwi       s6, 0x340, 27
                  divuw        t5, a7, ra
                  c.lui        s10, 20
                  mul          s3, a3, s5
                  subw         s6, s11, a6
                  csrrc        s3, 0x340, zero
819:              srli         s5, a2, 53
                  blt          s5, s9, 830f
                  xor          sp, sp, sp
                  csrrsi       s0, 0x340, 22
                  c.subw       s0, a2
                  bge          a2, t3, 826f
                  remuw        a6, t3, s7
826:              csrrc        a1, 0x340, a5
                  remw         t3, t1, zero
                  add          a2, s5, s6
                  mul          s10, a6, s7
830:              add          a7, gp, s9
                  srli         t5, t1, 47
                  slliw        s9, s4, 14
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a3, sp, 368
                  bltu         a4, s2, 851f
                  or           a1, s8, s6
                  c.addiw      a2, 17
                  c.addw       a4, a4
                  addiw        s8, s5, -1057
                  c.or         a1, s1
                  c.ebreak;c.nop;
                  beq          s7, s11, 858f
                  csrrw        a7, 0x340, s9
                  divu         a7, s8, t3
                  subw         t1, a7, zero
                  c.beqz       a4, 866f
                  andi         t2, sp, 1153
                  sub          s2, s7, sp
                  c.andi       a1, 0
                  c.subw       a3, a2
851:              srli         s4, a2, 62
                  or           sp, s0, s2
                  mul          s9, s11, a3
                  srlw         ra, s3, s8
                  slliw        t6, a3, 12
                  bgeu         t2, a3, 867f
                  sub          a4, a0, s8
858:              xori         a7, a4, -1949
                  c.beqz       s1, 868f
                  sltu         t2, tp, ra
                  mul          a2, gp, a0
                  rem          a3, a7, a3
                  div          t3, a5, s0
                  c.addi       s8, -1
                  auipc        a4, 8680
866:              csrrsi       t3, 0x340, 0
867:              divuw        s0, t5, t5
868:              subw         s1, s9, a6
                  mulhu        s6, a1, s3
                  c.beqz       a4, 880f
                  addiw        zero, ra, 406
                  bltu         s3, t2, 891f
                  c.and        s1, a0
                  sll          a4, a6, t5
                  sraw         t5, sp, zero
                  slt          a7, s9, s1
                  addw         a3, s2, s7
                  srlw         s1, gp, s5
                  or           s4, s8, s9
880:              rem          gp, a2, a0
                  c.addi16sp   sp, 288
                  ori          ra, a5, -987
                  c.nop
                  sltu         a6, s4, t5
                  csrrc        s6, 0x340, sp
                  srl          s11, s8, s3
                  sub          a2, a7, t2
                  c.lui        t6, 19
                  sltiu        t4, sp, -196
                  c.addi16sp   sp, -16
891:              xor          s6, a1, ra
                  or           s9, t1, gp
                  remuw        t6, t0, s4
                  sltiu        t5, t4, 982
                  c.sub        a2, a1
                  or           a3, a5, s8
                  c.and        s0, a2
                  beq          s11, a7, 915f
                  c.bnez       a2, 910f
                  mulw         t1, s8, t6
                  csrrw        ra, 0x340, a5
                  mulhu        sp, s7, a0
                  and          a4, a0, s8
                  csrrwi       s6, 0x340, 21
                  c.or         a3, a3
                  c.addi       tp, 13
                  c.li         a4, 9
                  xori         s3, gp, 1580
                  add          s11, s2, t2
910:              c.addi4spn   a4, sp, 80
                  divu         s11, s11, zero
                  remu         a4, t5, a7
                  xor          a7, zero, sp
                  and          s9, tp, s11
915:              c.or         a2, a5
                  csrrci       a6, 0x340, 24
                  srl          t5, zero, s0
                  c.addi       s10, 26
                  csrrsi       tp, 0x340, 16
                  xori         s2, zero, 1439
                  slti         ra, a5, -1578
                  c.addi       t0, -1
                  auipc        a3, 986121
                  c.and        a1, s0
                  auipc        s3, 360369
                  c.bnez       a1, 943f
                  sub          sp, a7, s4
                  slti         a1, t5, -1181
                  auipc        zero, 84760
                  or           a7, s0, tp
                  c.addw       a2, a4
                  divu         a2, s11, s2
                  mul          a6, t6, s7
                  bge          t2, t2, 936f
                  csrrwi       t3, 0x340, 19
936:              bgeu         t6, t5, 955f
                  c.addiw      a6, 23
                  srl          s9, sp, s9
                  srai         t3, a0, 20
                  c.srli       a4, 17
                  bgeu         zero, zero, 951f
                  mulhu        s0, zero, t3
943:              sra          a6, a4, a2
                  sltiu        tp, a7, -1731
                  csrrci       a4, 0x340, 0
                  csrrci       s2, 0x340, 0
                  c.sub        a1, a2
                  csrrs        ra, 0x340, t4
                  slt          sp, s6, t1
                  sraw         t3, s7, s9
951:              c.addiw      t4, -1
                  csrrwi       a6, 0x340, 0
                  bne          a5, t1, 968f
                  lui          s6, 783043
955:              c.add        t3, sp
                  srl          sp, ra, a0
                  csrrci       a4, 0x340, 3
                  c.addi16sp   sp, -16
                  mulw         a7, s11, t3
                  c.addiw      s2, 3
                  add          s8, s0, t3
                  srlw         t3, t0, a7
                  sltu         t3, a3, s3
                  divw         a2, s0, a1
                  sltu         sp, zero, a6
                  sra          t4, t0, t3
                  blt          gp, s11, 968f
968:              and          a4, a3, ra
                  la x23, test_done
                  jalr x0, x23, 0
test_done:        
                  li gp, 1
                  ecall
sub_1:            csrrw        s1, 0x340, a6
                  mulh         s6, a1, tp
                  c.srli       a1, 29
                  c.addi16sp   sp, 352
                  addi         a0, a0, -96
                  sra          a3, s10, s0
                  sd           t1, 8(a0)
                  c.add        s11, t0
                  divu         s9, t2, s8
                  srli         s0, sp, 59
                  slt          s6, s8, sp
                  c.addi       a4, 3
                  la           s10, sub_4
                  c.lui        s0, 11
                  sra          s6, a6, s2
                  c.sub        s1, a4
                  or           tp, sp, t6
                  csrrsi       s0, 0x340, 25
                  addi         s10, s10, 909
                  srli         sp, a2, 47
                  bge          a2, tp, sub_1_j4 #branch to jump instr
                  divu         s2, s7, t4
                  sub          s2, t1, gp
sub_1_j4:         jalr         t1, s10, -909 #jump sub_1 -> sub_4
                  sllw         a1, tp, a7
                  add          s9, ra, sp
                  c.xor        a3, s0
                  bne          zero, a0, sub_1_j5 #branch to jump instr
                  xori         sp, s9, -453
                  c.andi       a3, -1
                  divuw        gp, t1, a7
sub_1_j5:         jal          t1, sub_4 #jump sub_1 -> sub_4
                  la           sp, region_1+155 #start riscv_load_store_hazard_instr_stream_0
                  lbu          s0, 1295(sp)
                  lhu          a4, 1295(sp)
                  lbu          ra, 1295(sp)
                  lbu          a3, 1431(sp)
                  lhu          s11, 1167(sp)
                  lhu          t2, 1167(sp)
                  sb           s10, 1167(sp)
                  csrrsi       zero, 0x340, 0
                  lb           s5, 210(sp)
                  sra          s4, tp, s5
                  sb           t3, 210(sp)
                  lbu          s11, 210(sp)
                  lbu          s0, 210(sp)
                  fence
                  lbu          s6, 210(sp)
                  lb           s11, 950(sp)
                  c.lui        gp, 1
                  mulhu        s4, s11, s11
                  lbu          s5, 950(sp)
                  sw           a4, 1245(sp)
                  sd           gp, 1245(sp)
                  lb           zero, 811(sp)
                  csrrwi       s3, 0x340, 13
                  lbu          gp, 648(sp)
                  lbu          t3, 648(sp)
                  lbu          s0, 29(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           s10, region_1+1088 #start load_store_instr_stream_0
                  la           t4, region_0+1306 #start load_store_instr_stream_1
                  sb           s8, 10(t4)
                  sb           s7, 1(t4)
                  lwu          s11, -2(t4)
                  sb           s9, -89(s10)
                  lh           ra, -218(s10)
                  lbu          a6, -69(s10)
                  lh           t5, 14(t4)
                  lbu          s8, -149(s10)
                  lhu          gp, -10(t4)
                  lhu          s9, -14(t4) #end load_store_instr_stream_1
                  lh           a7, 18(s10) #end load_store_instr_stream_0
                  la           s2, region_1+1768 #start riscv_load_store_rand_instr_stream_0
                  addw         s1, t3, s2
                  lw           a3, -12(s2)
                  add          a2, a1, s9
                  xor          s8, s3, ra
                  srl          a7, a5, s6
                  add          s5, t3, s5
                  c.andi       s0, 6
                  lbu          s4, 59(s2)
                  lb           s8, -42(s2)
                  csrrwi       t1, 0x340, 0
                  mulh         gp, t4, a5
                  lbu          s8, 43(s2)
                  lb           t6, 38(s2)
                  sb           t5, -17(s2)
                  sb           t0, 13(s2)
                  srliw        a6, s7, 25
                  sb           s11, -59(s2)
                  c.addi4spn   a1, sp, 704
                  fence
                  xori         s5, tp, -1418
                  addiw        s0, t5, 384
                  lhu          zero, 2(s2)
                  csrrwi       a7, 0x340, 23
                  lb           tp, -23(s2)
                  sh           a2, -14(s2)
                  lwu          a1, -48(s2)
                  sra          a7, a1, s2
                  lbu          s9, -28(s2)
                  lhu          s4, -38(s2)
                  srlw         s1, gp, t1
                  sraw         gp, ra, a6
                  sb           s2, 24(s2)
                  sw           s2, -8(s2)
                  c.and        a3, a1
                  fence
                  lb           s3, -15(s2)
                  sraiw        s8, t6, 12
                  lwu          tp, 64(s2)
                  sd           t0, 40(s2)
                  slti         ra, t4, 574
                  lb           a1, -59(s2)
                  mulhu        a2, t4, ra
                  lbu          gp, -49(s2)
                  lhu          a6, 26(s2)
                  sraw         s5, t4, a4
                  lb           gp, -57(s2)
                  lbu          a2, 13(s2)
                  c.addi16sp   sp, -16
                  sw           a1, 20(s2)
                  lb           s6, -33(s2)
                  lbu          t2, -8(s2) #end riscv_load_store_rand_instr_stream_0
sub_1_1:          jal          t1, 1f
0:                c.j          3f
1:                c.j          7f
2:                c.j          5f
3:                jal          t1, 9f
4:                c.j          10f
5:                c.j          6f
6:                c.j          8f
7:                c.j          0b
8:                c.j          4b
9:                jal          ra, 2b
10:               nop
                  la           t3, region_1+224 #start load_store_instr_stream_1
                  la           a7, region_1+221 #start load_store_instr_stream_2
                  lbu          s3, -101(t3)
                  lbu          a4, 999(a7)
                  lb           s8, 797(a7)
                  lbu          s9, -119(t3)
                  la           t5, region_1+206 #start load_store_instr_stream_0
                  sh           a3, -138(t3)
                  sb           gp, 515(a7)
                  la           s10, region_1+790 #start load_store_instr_stream_3
                  lb           a2, -175(t5)
                  sh           s3, -160(t5)
                  lhu          a2, 16(s10)
                  sb           a0, 184(a7)
                  lh           t1, 0(s10)
                  lb           a3, -104(t5)
                  lbu          a3, 11(s10)
                  lh           t6, -179(a7)
                  lb           tp, 11(s10)
                  lbu          s6, 138(a7)
                  lbu          ra, 121(t5)
                  lh           s3, 180(t3)
                  lbu          t6, -16(s10)
                  ld           t1, 66(t5)
                  sh           zero, -16(s10)
                  sb           s11, -12(a7)
                  lb           t0, -42(t3)
                  sb           t1, -10(s10)
                  lw           s8, -138(t5)
                  lh           s11, 1485(a7)
                  lh           t2, -102(t3)
                  lb           sp, 253(t3) #end load_store_instr_stream_1
                  lh           s1, 6(s10) #end load_store_instr_stream_3
                  lb           t1, 702(a7) #end load_store_instr_stream_2
                  lbu          s3, -5(t5) #end load_store_instr_stream_0
                  la           sp, region_1+782 #start riscv_hazard_instr_stream_0
                  lui          s3, 227920
                  srai         s1, a2, 62
                  c.ebreak;c.nop;
                  sltu         s1, s1, t4
                  lbu          s1, 9(sp)
                  sb           s1, -29(sp)
                  c.mv         a2, t4
                  c.ebreak;c.nop;
                  sh           s1, -62(sp)
                  slt          s1, t4, s5
                  sh           s1, 48(sp)
                  lh           t4, 40(sp)
                  andi         s3, t4, -99
                  slti         t6, a2, 1901
                  sb           s1, 4(sp)
                  andi         t4, t4, 1167
                  sw           s3, -58(sp)
                  xor          t6, t4, t4
                  lb           t6, -46(sp)
                  c.nop
                  c.subw       a2, s1
                  lw           a2, 22(sp)
                  sh           t6, -34(sp)
                  xor          s5, a2, t6
                  divw         a2, a2, s1
                  c.and        a2, s1
                  slliw        a2, s3, 13
                  div          s1, s3, s3
                  ori          a2, t6, -486
                  csrrci       t6, 0x340, 0
                  div          t6, s3, t4
                  c.li         t4, -1
                  sh           a2, 22(sp)
                  fence.i
                  sb           a2, 47(sp) #end riscv_hazard_instr_stream_0
                  addiw        t0, ra, -679
                  c.subw       a4, a2
                  sra          s4, s4, a2
                  or           t2, t4, t5
                  addw         s8, t2, s9
                  subw         t1, a3, s10
                  mulh         a1, sp, s7
                  divw         t5, a4, s11
                  c.lui        t3, 24
                  sra          a6, ra, zero
                  addw         a2, a2, s6
                  c.sub        a3, a5
                  csrrsi       tp, 0x340, 1
                  csrrci       a4, 0x340, 0
                  rem          zero, s11, t5
                  c.subw       a2, s1
                  csrrci       s2, 0x340, 0
                  csrrci       tp, 0x340, 31
                  slliw        s1, s2, 14
                  sraw         s9, s2, s3
                  c.andi       a3, -1
                  auipc        sp, 842607
                  blt          s0, tp, 31f
                  sra          a2, s4, s9
                  bne          zero, a0, 42f
                  divuw        t4, tp, ra
                  divw         s8, s11, s11
                  c.slli       a3, 10
                  mulh         t3, t5, t2
                  nop
                  and          s2, t0, s8
31:               and          a7, t3, t6
                  csrrwi       tp, 0x340, 21
                  sltiu        s4, t1, 254
                  c.li         s8, -1
                  c.sub        a3, a0
                  slti         t3, t4, -13
                  c.or         a3, a0
                  addi         t0, zero, -2047
                  ori          s0, a6, 1058
                  blt          t4, gp, 48f
                  fence
42:               divw         t6, s3, a2
                  remuw        s6, t6, s8
                  c.addi4spn   a1, sp, 176
                  slli         zero, t2, 44
                  c.addiw      t5, 3
                  xori         s2, s0, 469
48:               mulhsu       s9, t3, a1
                  c.lui        s1, 7
                  c.or         s0, a3
                  xor          s0, t4, s0
                  sll          a6, t5, t3
                  divw         s2, a3, a6
                  c.addi4spn   s0, sp, 720
                  c.nop
                  subw         a3, s10, t4
                  fence
                  c.sub        s1, a3
                  c.addi4spn   s0, sp, 352
                  csrrs        t3, 0x340, a0
                  bne          t0, s6, 63f
                  xori         s0, a6, 1423
63:               srliw        s5, t2, 7
                  c.beqz       a2, 65f
65:               div          gp, a3, t0
                  .4byte 0x00100073 # ebreak
                  c.lui        s5, 11
                  bge          a4, s7, 78f
                  c.sub        a3, a3
                  c.addi       a3, -1
                  c.addi16sp   sp, 128
                  srlw         t3, s9, sp
                  srl          a6, zero, t3
                  sraiw        t2, gp, 26
                  beq          a3, a0, 76f
76:               srli         s9, s0, 54
                  sra          t3, s9, t5
78:               xori         s10, gp, -517
                  mulh         s1, s10, t5
                  and          s11, s4, s6
                  sll          s3, sp, s7
                  lui          t6, 397891
                  csrrc        sp, 0x340, a6
                  c.bnez       a4, 99f
                  auipc        tp, 480059
                  bgeu         sp, s10, 94f
                  sub          t1, a1, t0
                  remu         t3, s5, s5
                  lui          t1, 215049
                  ori          s9, s3, -2043
                  sra          s11, t5, s10
                  and          s10, a2, s8
                  srai         t4, a4, 16
94:               srai         a4, s1, 26
                  srliw        t4, s10, 11
                  lui          s9, 866651
                  c.addiw      a4, -1
                  csrrsi       s3, 0x340, 4
99:               c.subw       s1, a3
                  srai         s2, a1, 8
                  c.slli       t0, 21
                  bgeu         s3, a2, 116f
                  auipc        zero, 145832
                  remuw        a2, s3, s7
                  csrrwi       a4, 0x340, 28
                  c.addi16sp   sp, 80
                  slli         s2, t4, 32
                  lui          t4, 182114
                  sra          s11, sp, t0
                  slti         t1, t1, 1525
                  csrrw        t3, 0x340, a2
                  sltiu        s0, t0, -227
                  c.sub        a3, a4
                  blt          s2, t1, 119f
                  c.add        sp, s5
116:              slti         t4, s5, 1796
                  c.addi4spn   s1, sp, 608
                  auipc        a6, 128434
119:              sll          s8, s11, s8
                  c.xor        a1, a4
                  bge          a4, a3, 132f
                  srli         zero, s2, 20
                  bgeu         s10, a7, 143f
                  c.addi       a4, 19
                  slliw        t3, tp, 9
                  c.addw       a4, s1
                  c.add        s11, a2
                  slti         a7, s0, -266
                  add          s4, a5, s6
                  mul          s0, s1, tp
                  ori          t1, a5, -1866
132:              srl          t1, tp, s7
                  sub          s9, s2, s1
                  sraw         t2, s0, a1
                  csrrwi       t1, 0x340, 2
                  div          s11, a2, s3
                  addi         s5, s4, -1845
                  addiw        t6, s3, 1951
                  c.sub        a2, s1
                  csrrwi       a2, 0x340, 15
                  c.and        s1, a2
                  addi         sp, s2, -1992
143:              nop
                  div          t2, s4, a6
                  srliw        ra, ra, 16
                  nop
                  sltu         s2, t6, s4
                  c.subw       a4, a5
                  srl          zero, t3, ra
                  sltu         t3, t3, t2
                  sraw         s9, a6, a7
                  remw         t0, a0, a5
                  sll          s3, zero, t2
                  csrrsi       s9, 0x340, 11
                  slliw        t5, s0, 9
                  fence
                  remuw        s11, a6, t6
                  nop
                  rem          a7, s7, s7
                  divw         t3, a1, a4
                  .4byte 0x00100073 # ebreak
                  c.li         a6, 26
                  csrrci       s6, 0x340, 11
                  or           a7, s8, a2
                  blt          tp, s0, 172f
                  c.li         s9, -1
                  srlw         s3, s5, s0
                  c.beqz       s1, 170f
                  csrrc        s8, 0x340, t5
170:              csrrc        t4, 0x340, a4
                  nop
172:              sraw         s3, a7, tp
                  csrrci       a2, 0x340, 0
                  divw         t3, s10, t2
                  srli         s0, s4, 13
                  auipc        a6, 621983
                  sraw         a3, a5, a3
                  c.ebreak;c.nop;
                  bne          s8, sp, 186f
                  csrrsi       s9, 0x340, 30
                  sra          sp, a2, s6
                  c.nop
                  csrrci       s2, 0x340, 0
                  addi         t3, s0, 6
                  c.or         s0, a3
186:              c.addw       a4, s1
                  c.addiw      gp, -1
                  c.sub        a1, a2
                  srli         s2, tp, 3
                  blt          a5, a0, 193f
                  divu         s2, s9, t2
                  c.addi       tp, 13
193:              c.or         a4, a1
                  c.srli       a2, 26
                  lui          s10, 38245
                  .4byte 0x00100073 # ebreak
                  c.slli       s0, 18
                  auipc        s6, 49945
                  c.or         a1, a4
                  auipc        s0, 953085
                  srl          s10, zero, s10
                  beq          s8, s8, 215f
                  remu         s9, s0, s8
                  lui          a4, 515873
                  c.andi       a2, -1
                  bge          ra, s0, 213f
                  c.srli       a2, 27
                  c.slli       a2, 16
                  c.ebreak;c.nop;
                  c.and        s1, a0
                  lui          s8, 416505
                  add          t0, t4, t4
213:              remu         a4, t6, t0
                  and          ra, zero, a0
215:              fence
                  c.or         s1, a2
                  c.add        a6, s8
                  c.ebreak;c.nop;
                  c.subw       a4, a3
                  or           a6, zero, a2
                  c.addiw      s4, -1
                  beq          s3, gp, 241f
                  divuw        zero, a2, t0
                  xori         s8, tp, -41
                  bgeu         s11, s7, 231f
                  srli         s5, a7, 41
                  c.addw       a2, a1
                  mulw         s3, t1, s7
                  mulhsu       t3, zero, t1
                  c.bnez       a4, 239f
231:              xor          t6, a1, a5
                  srai         gp, s8, 17
                  srliw        t4, t2, 19
                  slli         a3, a4, 53
                  sltiu        t1, t4, 1300
                  sltu         a4, s5, t4
                  bne          a6, s6, 247f
                  add          s3, tp, t3
239:              sraw         s5, a0, a0
                  mulw         t4, t2, a5
241:              c.or         a3, a4
                  bge          t0, a5, 247f
                  ori          zero, s5, -1039
                  divu         a2, a1, s7
                  div          a1, s5, s3
                  bge          tp, s3, 260f
247:              mulw         t6, a3, s3
                  c.xor        s1, s0
                  c.subw       a2, a3
                  ori          a2, zero, -719
                  c.addi16sp   sp, 352
                  sll          a7, a3, s4
                  c.subw       a1, s1
                  ori          t2, a3, 867
                  srliw        s2, s8, 31
                  csrrci       t4, 0x340, 0
                  divu         s10, a5, a1
                  srliw        a7, tp, 2
                  srli         s4, t1, 18
260:              or           t1, s0, a6
                  sll          s1, s8, a7
                  c.andi       a3, 22
                  divuw        a3, s11, a7
                  div          a2, s11, s6
                  bge          ra, s3, 279f
                  c.srli       a1, 7
                  sub          t6, t0, tp
                  c.nop
                  c.addi       s11, 20
                  sllw         gp, s0, t1
                  addiw        sp, a6, 818
                  c.ebreak;c.nop;
                  csrrsi       tp, 0x340, 30
                  blt          t4, t1, 281f
                  fence
                  slti         a2, t5, 742
                  srl          a1, s3, a7
                  add          s0, s11, t5
279:              c.addi16sp   sp, 192
                  .4byte 0x00100073 # ebreak
281:              lui          t2, 201195
                  sub          s10, s7, s1
                  bltu         a6, s10, 294f
                  remuw        t0, gp, s3
                  c.andi       s0, -1
                  c.and        a2, a4
                  sltiu        sp, tp, 772
                  remw         s11, a6, sp
                  mulhsu       a7, gp, t1
                  c.subw       s1, a3
                  mulhsu       tp, t6, a7
                  c.ebreak;c.nop;
                  srai         zero, t5, 47
294:              c.and        a2, a5
                  ld           t1, 8(a0)
                  addi         a0, a0, 96
                  remu         s2, s10, t1
                  srl          s0, s6, s6
                  mulw         t6, t1, gp
                  c.srai       s0, 12
                  c.or         a1, a0
509:              addi x3, x6, 1
509:              jalr x3, x3, 0
sub_2:            csrrsi       t3, 0x340, 22
                  ori          t5, s4, 516
                  sll          sp, t4, gp
                  sltiu        s2, t4, 464
                  sltu         s2, s1, t1
                  addi         a0, a0, -16
                  c.addi16sp   sp, -16
                  sd           t1, 8(a0)
                  mulh         ra, s6, s1
                  xor          s2, s0, a6
                  add          s8, t3, s5
                  xor          a2, s11, a3
                  c.sub        a4, a0
                  c.sub        a2, a1
                  ori          t2, s6, -816
                  sra          zero, sp, a3
                  bltu         s8, t1, 9f
                  fence.i
                  add          ra, t1, s2
                  bltu         a1, t0, 23f
                  remu         zero, s1, t4
9:                c.ebreak;c.nop;
                  c.lui        s8, 11
                  c.li         a6, -1
                  mulw         tp, a5, t4
                  srl          s1, a7, t0
                  remuw        t1, t5, s6
                  c.addw       a4, a1
                  c.ebreak;c.nop;
                  c.and        a4, a1
                  blt          s2, t1, 33f
                  csrrc        s2, 0x340, s9
                  beq          s1, a1, 27f
                  mulhu        a4, t4, s5
                  blt          s7, s10, 25f
23:               addw         t2, a1, t4
                  sltu         t1, t3, s3
25:               slt          tp, s8, zero
                  c.li         s9, -1
27:               add          s6, s3, s2
                  mul          sp, s11, t5
                  divuw        t2, a6, t4
                  andi         t0, zero, -864
                  csrrci       s9, 0x340, 2
                  remu         s6, t1, a0
33:               remuw        s6, s3, s4
                  srai         s3, s2, 5
                  beq          s5, t6, 39f
                  divuw        s9, t1, s5
                  sltu         t3, ra, a6
                  mulhu        t4, a0, s2
39:               remuw        s3, t0, a7
                  c.or         a1, a1
                  c.add        s6, a7
                  sraiw        tp, t5, 21
                  .4byte 0x00100073 # ebreak
                  beq          t1, zero, 59f
                  remu         a3, sp, t2
                  xor          t6, a3, s7
                  srliw        t4, ra, 21
                  addi         s1, t6, -297
                  csrrwi       a3, 0x340, 15
                  and          t4, s0, t4
                  c.addi       a1, 1
                  addiw        s8, a2, 1017
                  blt          s11, s0, 64f
                  div          t6, s7, t1
                  mulh         a1, s0, ra
                  fence
                  c.subw       s1, a5
                  slliw        s1, a6, 14
59:               beq          s7, t5, 61f
                  csrrw        a7, 0x340, s4
61:               mulh         s10, s10, t0
                  csrrwi       a7, 0x340, 1
                  c.ebreak;c.nop;
64:               srli         zero, t0, 49
                  slt          t3, s2, s8
                  add          s5, t1, sp
                  csrrw        s0, 0x340, s3
                  c.ebreak;c.nop;
                  c.li         t1, 14
                  addw         sp, s1, s1
                  c.addi16sp   sp, -16
                  csrrc        gp, 0x340, sp
                  remw         ra, tp, t6
                  mulw         s1, s7, a7
                  rem          s5, a3, s0
                  srlw         a4, s1, sp
                  mul          t3, s8, s7
                  srliw        a4, t5, 8
                  c.subw       a3, s0
                  xori         t1, s3, -1280
                  slli         a6, t0, 41
                  beq          a2, tp, 86f
                  mul          s1, sp, s11
                  c.ebreak;c.nop;
                  bge          a0, a7, 96f
86:               ori          tp, s8, 1547
                  slti         zero, tp, -1853
                  c.li         t6, 16
                  xori         s9, t5, -1744
                  subw         s0, a6, a4
                  sraiw        s3, s10, 4
                  mulhsu       zero, a7, tp
                  sltiu        sp, s2, -143
                  c.add        s10, ra
                  remu         t1, a7, a5
96:               addi         s0, a0, -849
                  sraw         a7, a5, zero
                  mul          a2, a6, s0
                  beq          ra, s2, 113f
                  subw         s9, a1, sp
                  bne          t1, a2, 116f
                  sll          t5, s4, s11
                  srl          s2, a3, a3
                  ori          a4, sp, -1037
                  sllw         zero, s4, a3
                  .4byte 0x00100073 # ebreak
                  and          a1, s2, gp
                  bge          t3, tp, 109f
109:              or           s6, a3, t4
                  and          s5, a1, a3
                  csrrsi       a7, 0x340, 4
                  lui          s6, 177059
113:              c.subw       a2, a1
                  div          t1, a0, s2
                  c.add        a2, a3
116:              sraw         s5, zero, ra
                  bltu         t0, s4, 121f
                  fence
                  remu         s5, t0, t5
                  add          ra, t5, s11
121:              c.slli       a1, 31
                  or           s2, s4, a6
                  mulhsu       t6, s6, s9
                  c.bnez       s1, 138f
                  c.lui        a6, 25
                  c.beqz       s1, 139f
                  auipc        t5, 132530
                  bne          a6, s11, 140f
                  mulhsu       s4, s1, gp
                  auipc        t1, 567794
                  and          zero, a1, s11
                  c.xor        a2, a5
                  addi         s4, s4, 1738
                  mulw         t4, t5, s11
                  c.or         a1, s1
                  addw         s9, s9, t0
                  .4byte 0x00100073 # ebreak
138:              add          s3, sp, a7
139:              sltiu        sp, s10, 1138
140:              sub          s8, s10, s10
                  fence
                  nop
                  fence
                  srliw        sp, t5, 30
                  c.addw       a1, s0
                  sltiu        t0, s7, 1206
                  blt          t3, s4, 165f
                  sub          s11, t5, t0
                  c.ebreak;c.nop;
                  and          sp, a2, a0
                  slti         a6, a0, 1248
                  c.addiw      t2, 1
                  c.slli       a7, 9
                  c.addi4spn   s0, sp, 608
                  or           s5, s2, s6
                  c.srli       a3, 18
                  mul          a7, tp, t2
                  xori         a2, s6, 1236
                  fence.i
                  c.addi       s1, -1
                  c.li         s9, -1
                  sllw         t3, zero, s3
                  slli         sp, a0, 4
                  sllw         s11, a5, a7
165:              c.srai       a2, 1
                  c.or         a1, a2
                  add          s4, t5, s5
                  c.add        a7, a7
                  bltu         a7, a6, 171f
                  c.lui        s1, 21
171:              nop
                  ld           t1, 8(a0)
                  csrrwi       s2, 0x340, 11
                  addi         a0, a0, 16
                  c.ebreak;c.nop;
                  csrrw        t2, 0x340, a7
189:              addi x29, x6, 1
189:              c.jalr x29
sub_4:            .4byte 0x00100073 # ebreak
                  c.addi       a2, -1
                  c.beqz       a5, sub_4_stack_p
                  remuw        a6, s7, s3
                  addw         sp, s9, tp
                  srliw        sp, s1, 27
sub_4_stack_p:    addi         a0, a0, -48
                  addiw        s1, s3, -1670
                  sd           t1, 8(a0)
                  fence.i
                  remw         s10, s7, t1
                  addi         s5, zero, 9 #init loop 1 counter
                  addi         a7, t6, -944
                  remw         s11, tp, a6
                  addi         s10, zero, 18 #init loop 1 limit
                  or           t6, s7, a3
sub_4_74_1_t:     c.sub        a3, a2
                  addi         s5, s5, 2 #update loop 1 counter
                  c.or         a4, s0
                  addi         s4, zero, -2 #init loop 0 counter
                  slliw        ra, s7, 6
                  add          s6, s10, a1
                  c.lui        s0, 28
                  andi         t6, s11, 680
                  csrrwi       t6, 0x340, 5
                  addi         s1, zero, -1 #init loop 0 limit
                  fence.i
                  nop
                  subw         a2, s7, tp
                  c.and        s0, a1
sub_4_74_0_t:     addi         t6, a5, -1065
                  c.xor        s0, a3
                  csrrci       sp, 0x340, 3
                  divw         zero, s5, s9
                  divw         a4, a7, s9
                  addi         s4, s4, 4 #update loop 0 counter
                  auipc        t3, 789189
                  c.addiw      sp, 16
                  xor          t1, a2, t3
                  blt          s4, s1, sub_4_74_0_t #branch for loop 0
                  bltu         s5, s10, sub_4_74_1_t #branch for loop 1
                  c.andi       a1, 2
                  la           s3, region_1+457 #start riscv_load_store_hazard_instr_stream_3
                  sb           t0, -24(s3)
                  lbu          s6, -24(s3)
                  lb           sp, -16(s3)
                  lh           t2, 51(s3)
                  lh           a6, 51(s3)
                  lw           s9, -61(s3)
                  lh           t1, -61(s3)
                  lb           s5, -32(s3)
                  lbu          s1, -32(s3)
                  lb           zero, 10(s3)
                  lbu          s2, -32(s3)
                  lb           t0, -32(s3)
                  mulhu        s8, s8, zero
                  lbu          a4, -32(s3) #end riscv_load_store_hazard_instr_stream_3
                  la           t1, region_1+1164 #start riscv_hazard_instr_stream_14
                  c.add        t6, s5
                  lbu          tp, 804(t1)
                  c.addi       a1, -1
                  sra          a1, t2, s5
                  lw           a1, 672(t1)
                  lb           a3, -98(t1)
                  sb           a1, -1049(t1)
                  sb           a3, -27(t1)
                  addiw        t2, s5, 1196
                  c.addw       a3, a3
                  lbu          t6, -1125(t1)
                  add          tp, t6, tp
                  lbu          s5, -984(t1)
                  sw           t2, -536(t1)
                  sb           s5, -357(t1)
                  csrrci       t6, 0x340, 11
                  divuw        t6, s5, t6
                  c.andi       a1, 20
                  sh           s5, -416(t1)
                  lhu          s5, 468(t1)
                  lb           t6, 11(t1)
                  sb           tp, 505(t1)
                  sb           a3, 317(t1)
                  lh           tp, -958(t1)
                  sb           s5, 135(t1)
                  lb           a3, 327(t1)
                  c.srli       a3, 9
                  lbu          tp, -1037(t1)
                  sb           a3, 519(t1)
                  lb           t6, -799(t1)
                  sra          a3, a3, s5
                  sraiw        a1, s5, 31
                  addiw        tp, a3, 1935
                  sw           a3, 256(t1)
                  srl          tp, tp, a1
                  lbu          t2, 267(t1)
                  lb           a3, 533(t1)
                  lb           a3, -89(t1)
                  lbu          tp, 343(t1)
                  .4byte 0x00100073 # ebreak
                  sb           t2, -219(t1)
                  sb           a3, -26(t1)
                  lbu          a1, -1010(t1)
                  addi         t6, s5, 642
                  lbu          tp, 253(t1)
                  lb           tp, -503(t1) #end riscv_hazard_instr_stream_14
                  la           a4, region_0+332 #start riscv_hazard_instr_stream_10
                  lbu          s1, 1514(a4)
                  lbu          s1, -245(a4)
                  lh           gp, 286(a4)
                  auipc        gp, 702299
                  sb           gp, 373(a4)
                  sraiw        t5, a1, 30
                  mul          t5, a1, s1
                  sb           t5, 820(a4)
                  lbu          a6, -76(a4)
                  sb           a6, 507(a4)
                  srli         a6, t5, 26
                  c.add        a6, s1
                  lhu          s1, 962(a4)
                  sh           a6, -166(a4)
                  lbu          a6, 1068(a4)
                  lbu          s1, 497(a4)
                  lbu          a1, 1077(a4)
                  lb           a6, 537(a4)
                  slli         t5, s11, 30
                  c.srai       s1, 3
                  c.addiw      a1, 10
                  lbu          gp, 1234(a4)
                  lh           t5, 516(a4)
                  c.slli       s1, 6
                  sraiw        gp, s1, 1
                  sw           a6, 104(a4)
                  lbu          s11, 728(a4)
                  csrrs        s11, 0x340, s1
                  sb           gp, 554(a4)
                  lb           s1, 361(a4)
                  lbu          gp, 665(a4)
                  lb           s1, 1493(a4)
                  addiw        s11, s1, 10
                  lh           gp, 454(a4)
                  sra          s11, s11, t5
                  sb           s11, 1154(a4)
                  sb           gp, 171(a4)
                  sb           a6, 1163(a4)
                  lbu          t5, 194(a4)
                  lh           a1, 1456(a4)
                  lb           s1, 1189(a4) #end riscv_hazard_instr_stream_10
                  la           a6, region_0+1083 #start riscv_hazard_instr_stream_2
                  sh           s0, -115(a6)
                  lbu          s8, 222(a6)
                  subw         s0, s4, s0
                  sb           s8, -241(a6)
                  srlw         s4, s6, s8
                  mulw         s8, s2, a1
                  sb           a1, 106(a6)
                  sb           s6, 256(a6)
                  sltiu        a1, s6, -703
                  slti         s4, s8, -678
                  sb           s2, -198(a6)
                  c.addw       a1, a1
                  mulw         s8, s6, s0
                  c.addw       s0, s0
                  lh           s8, -113(a6)
                  sb           a1, -172(a6)
                  lb           s8, 232(a6)
                  sb           s2, 174(a6)
                  nop
                  addw         a1, s2, s6
                  lb           s8, 238(a6)
                  mulhu        s8, s4, s6
                  c.addi       s6, 23
                  sb           s0, 92(a6)
                  lbu          s8, -22(a6)
                  c.ebreak;c.nop;
                  sb           s2, 115(a6)
                  .4byte 0x00100073 # ebreak
                  csrrc        s2, 0x340, a1
                  lw           s2, -47(a6)
                  sb           s8, -202(a6)
                  sltiu        s8, s6, 1572
                  c.sub        s0, s0
                  sw           s4, -147(a6)
                  lh           s4, 157(a6)
                  lbu          s6, -116(a6)
                  .4byte 0x00100073 # ebreak
                  lb           s0, -38(a6)
                  remw         s2, s2, s6
                  lbu          s2, -253(a6)
                  slt          s0, s4, s8
                  lb           s2, -103(a6)
                  srli         s0, a1, 5
                  sub          s2, s2, s6
                  sb           s8, 58(a6)
                  c.xor        a1, a1
                  sh           s2, -69(a6)
                  lh           a1, 3(a6)
                  sb           s2, -28(a6)
                  lhu          s4, 113(a6)
                  lw           s4, 165(a6) #end riscv_hazard_instr_stream_2
                  la           s3, region_1+1154 #start load_store_instr_stream_1
                  sb           a3, -57(s3)
                  lb           t2, 24(s3)
                  lw           zero, 34(s3)
                  sh           a1, -22(s3)
                  la           sp, region_0+723 #start load_store_instr_stream_0
                  lb           s9, 2(s3)
                  lbu          s2, 12(sp)
                  sb           gp, -57(s3)
                  lb           a4, 2(sp)
                  sb           zero, -7(sp)
                  sb           s1, -58(sp)
                  lb           a7, -52(sp)
                  sb           a4, 45(s3)
                  lw           s4, 9(sp)
                  lh           t3, 30(s3) #end load_store_instr_stream_1
                  lb           t3, 47(sp) #end load_store_instr_stream_0
                  la           t1, region_0+1561 #start load_store_instr_stream_1
                  la           s1, region_0+420 #start load_store_instr_stream_0
                  sb           a2, 6(t1)
                  lb           t3, -8(s1)
                  sb           t3, -1(t1)
                  sw           t3, -12(s1)
                  lh           t3, 5(t1)
                  sh           t0, -15(t1)
                  sb           s8, -11(s1)
                  ld           a4, -9(t1)
                  c.lw         a2, 8(s1)
                  lb           t3, -3(t1)
                  lh           s5, 14(s1)
                  lbu          zero, 15(t1)
                  lbu          a6, 1(t1)
                  lb           a7, -13(t1)
                  sb           zero, 5(s1)
                  lhu          a3, 7(t1) #end load_store_instr_stream_1
                  lb           t5, -1(s1) #end load_store_instr_stream_0
sub_4_21:         jal          t1, 14f
0:                jal          s2, 15f
1:                jal          gp, 17f
2:                jal          t1, 18f
3:                jal          a6, 16f
4:                c.j          6f
5:                jal          ra, 3b
6:                c.j          2b
7:                c.j          12f
8:                c.j          4b
9:                jal          t1, 8b
10:               jal          t6, 11f
11:               jal          s5, 7b
12:               jal          t1, 0b
13:               jal          t1, 10b
14:               jal          t3, 1b
15:               c.j          5b
16:               jal          ra, 9b
17:               c.j          13b
18:               c.subw       s1, a4
                  la           sp, region_1+1765 #start riscv_load_store_rand_instr_stream_5
                  sb           a4, -155(sp)
                  c.or         s0, a3
                  lb           zero, -358(sp)
                  sd           s2, -1573(sp)
                  mulw         a6, ra, s9
                  or           s11, s1, s1
                  srli         a2, a6, 21
                  auipc        a7, 609910
                  lbu          s4, -728(sp)
                  lw           t5, -1277(sp)
                  fence
                  srliw        t1, s4, 9
                  lhu          s1, -857(sp)
                  csrrw        s10, 0x340, t5
                  c.srli       a1, 2
                  lbu          t2, -10(sp)
                  fence
                  sb           t1, 176(sp)
                  remuw        t2, tp, s0
                  srlw         s0, t5, s11
                  fence.i
                  c.addw       a2, a2
                  lb           s3, -1535(sp)
                  lh           a2, -931(sp)
                  .4byte 0x00100073 # ebreak
                  and          t2, a6, a4
                  c.andi       a3, -1
                  sub          tp, t3, t6
                  lb           t3, -400(sp)
                  sb           t1, -770(sp) #end riscv_load_store_rand_instr_stream_5
                  la           s9, region_1+927 #start load_store_instr_stream_2
                  la           a3, region_1+811 #start load_store_instr_stream_0
                  lhu          zero, -11(s9)
                  la           tp, region_1+1023 #start load_store_instr_stream_1
                  lbu          ra, 3(a3)
                  lbu          a6, -11(s9)
                  sw           t5, 269(tp)
                  sb           zero, 845(tp)
                  la           gp, region_1+555 #start load_store_instr_stream_3
                  lbu          s4, -6(a3)
                  sh           s1, 7(gp)
                  sh           s7, -15(a3)
                  lbu          t6, 732(gp)
                  ld           t3, -87(tp)
                  sd           t0, -3(a3)
                  sd           ra, -839(tp)
                  lbu          zero, 12(a3)
                  sb           tp, 63(tp)
                  lbu          s11, -119(gp)
                  lbu          a4, 12(a3)
                  sb           t6, -4(a3)
                  lb           t0, 14(s9)
                  sb           a0, -15(a3)
                  sh           s9, 15(s9)
                  sb           s3, 784(gp)
                  sh           tp, 971(tp)
                  lbu          s0, 1130(gp)
                  lbu          a7, 1340(gp)
                  lbu          s0, -393(tp)
                  ld           a2, 717(gp)
                  lbu          a7, 4(a3)
                  sw           t5, 9(s9)
                  lb           s10, -730(tp)
                  lbu          t5, 414(tp) #end load_store_instr_stream_1
                  lhu          t3, -1(s9) #end load_store_instr_stream_2
                  sb           s7, -94(gp) #end load_store_instr_stream_3
                  ld           s3, -3(a3) #end load_store_instr_stream_0
sub_4_16:         jal          t1, 24f
0:                jal          s4, 28f
1:                jal          s9, 13f
2:                c.j          14f
3:                c.j          0b
4:                jal          ra, 30f
5:                c.j          1b
6:                c.j          27f
7:                jal          ra, 10f
8:                c.j          12f
9:                c.j          20f
10:               c.j          22f
11:               c.j          2b
12:               c.j          9b
13:               c.j          23f
14:               c.j          4b
15:               jal          t1, 26f
16:               jal          ra, 11b
17:               jal          a6, 7b
18:               c.j          3b
19:               jal          ra, 17b
20:               c.j          29f
21:               jal          ra, 19b
22:               jal          s10, 18b
23:               jal          s10, 25f
24:               c.j          6b
25:               jal          ra, 16b
26:               jal          ra, 8b
27:               jal          s4, 15b
28:               jal          ra, 5b
29:               c.j          21b
30:               c.srli       s1, 9
                  la           t6, region_0+183 #start load_store_instr_stream_1
                  la           s9, region_1+430 #start load_store_instr_stream_0
                  lb           t2, 38(t6)
                  sb           t2, -12(t6)
                  lh           tp, 48(s9)
                  lh           s6, 59(t6)
                  lbu          s10, 35(s9)
                  sh           s6, 28(s9)
                  lbu          s2, -3(s9)
                  lbu          t1, 24(t6)
                  lh           ra, 11(t6)
                  lw           t1, 2(s9)
                  sb           s4, 22(t6)
                  lb           s0, -27(t6)
                  lb           s8, -27(s9)
                  lh           s6, -17(t6) #end load_store_instr_stream_1
                  lbu          a7, -49(s9) #end load_store_instr_stream_0
sub_4_26:         jal          t1, 18f
0:                jal          ra, 11f
1:                c.j          26f
2:                c.j          6f
3:                c.j          1b
4:                jal          ra, 23f
5:                c.j          15f
6:                c.j          17f
7:                jal          t0, 24f
8:                jal          ra, 5b
9:                jal          t1, 19f
10:               c.j          3b
11:               jal          t0, 21f
12:               jal          ra, 20f
13:               c.j          12b
14:               c.j          25f
15:               c.j          4b
16:               c.j          22f
17:               c.j          14b
18:               jal          ra, 0b
19:               jal          ra, 2b
20:               jal          t1, 28f
21:               c.j          10b
22:               c.j          7b
23:               c.j          27f
24:               jal          a7, 8b
25:               jal          ra, 13b
26:               c.j          16b
27:               jal          ra, 9b
28:               csrrci       s3, 0x340, 25
                  la           s8, region_1+903 #start load_store_instr_stream_1
                  la           a4, region_0+260 #start load_store_instr_stream_0
                  sb           a6, -121(a4)
                  lbu          s2, 35(s8)
                  lb           gp, 240(s8)
                  sb           ra, 104(s8)
                  lb           s9, -249(a4)
                  ld           zero, -143(s8)
                  lb           t5, -127(a4)
                  sh           tp, -181(s8)
                  lb           s11, -17(a4)
                  lbu          s2, -219(a4)
                  c.sw         a3, 64(a4)
                  lb           ra, 211(s8)
                  sb           s9, -173(a4)
                  lb           t3, 59(a4)
                  lb           s2, -25(s8)
                  lbu          a2, -132(a4)
                  lb           s0, -80(s8) #end load_store_instr_stream_1
                  lhu          a3, -152(a4) #end load_store_instr_stream_0
                  la           t6, region_1+650 #start riscv_hazard_instr_stream_12
                  lb           ra, -139(t6)
                  sb           s5, -243(t6)
                  sh           ra, -148(t6)
                  sb           s5, -87(t6)
                  sb           s5, -176(t6)
                  sh           s5, -68(t6)
                  csrrc        s5, 0x340, t5
                  sh           ra, 160(t6)
                  lb           s5, -80(t6)
                  sb           tp, -181(t6)
                  sb           s0, 152(t6)
                  c.or         s0, s0
                  slti         t5, s5, -562
                  lb           s1, 195(t6)
                  lbu          s0, 182(t6)
                  sw           ra, 90(t6)
                  lbu          t5, 3(t6)
                  sh           s1, 122(t6)
                  lbu          ra, -52(t6)
                  andi         s1, t5, 697
                  sb           s1, -180(t6)
                  remw         s5, s1, t5
                  sb           tp, 109(t6)
                  srli         s5, s0, 35
                  sll          t5, s5, s0
                  lbu          ra, 145(t6)
                  lbu          ra, -136(t6)
                  lhu          t5, -28(t6)
                  lbu          t5, -109(t6)
                  lbu          s1, 248(t6)
                  lb           s1, 159(t6)
                  csrrci       s5, 0x340, 0
                  sub          ra, s0, s5
                  slliw        s5, s5, 30
                  sb           ra, -216(t6)
                  sb           s5, 52(t6)
                  rem          s5, tp, s0
                  lbu          s1, 125(t6) #end riscv_hazard_instr_stream_12
                  la           sp, region_0+199 #start riscv_hazard_instr_stream_3
                  lb           t6, 29(sp)
                  sb           t2, 23(sp)
                  lb           t6, 10(sp)
                  sb           t1, 18(sp)
                  lw           a4, -15(sp)
                  c.and        a4, a4
                  c.nop
                  sb           t6, -14(sp)
                  lb           s10, -62(sp)
                  sb           t1, 63(sp)
                  lb           t2, 24(sp)
                  sb           a4, -30(sp)
                  sb           t1, -43(sp)
                  lbu          t6, -59(sp)
                  lb           s10, -33(sp)
                  csrrci       s10, 0x340, 14
                  remu         s10, t6, zero
                  lbu          t2, -17(sp)
                  lhu          t2, 11(sp)
                  nop
                  sllw         t6, t2, t1
                  csrrci       s10, 0x340, 4
                  ori          zero, zero, -1224
                  lb           t6, -34(sp)
                  lbu          t1, -24(sp)
                  sb           t6, -61(sp)
                  lbu          s10, 59(sp)
                  c.subw       a4, a4
                  c.and        a4, a4
                  sb           a4, -60(sp)
                  lb           t2, -33(sp) #end riscv_hazard_instr_stream_3
                  la           a7, region_1+403 #start load_store_instr_stream_1
                  la           t2, region_0+191 #start load_store_instr_stream_0
                  sh           a5, 55(a7)
                  sb           t5, -22(a7)
                  lbu          s9, -50(a7)
                  lhu          zero, 907(t2)
                  lb           s0, 19(a7)
                  lh           t6, 1135(t2)
                  sb           a7, -53(a7)
                  lb           s3, 46(a7)
                  lb           t6, 392(t2)
                  sb           s8, 34(a7) #end load_store_instr_stream_1
                  lb           s8, 1071(t2)
                  lbu          s2, 1182(t2) #end load_store_instr_stream_0
                  addi         s0, zero, -10 #init loop 0 counter
                  c.add        s11, s6
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_69_0_t:     addi         s5, s5, 1839
                  nop
                  sraiw        s1, s0, 21
                  lui          t0, 958508
                  addi         s0, s0, 10 #update loop 0 counter
                  c.xor        a4, s0
                  sltu         t6, a3, s7
                  fence
                  c.bnez       s0, sub_4_69_0_t #branch for loop 0
                  .4byte 0x00100073 # ebreak
                  la           t3, region_1+1968 #start load_store_instr_stream_2
                  la           s2, region_1+1455 #start load_store_instr_stream_1
                  lb           a6, -42(t3)
                  la           t1, region_1+314 #start load_store_instr_stream_0
                  lbu          a7, -58(s2)
                  ld           gp, 0(t3)
                  sd           a0, 41(s2)
                  lh           a2, -5(s2)
                  sb           zero, -13(t1)
                  lhu          a2, 0(t1)
                  lbu          t6, -57(t3)
                  sb           t2, -1(t1)
                  lbu          a1, 31(s2)
                  sb           s1, 48(s2)
                  lbu          a3, 32(s2)
                  lb           a7, -47(t3)
                  lbu          a2, 6(s2)
                  sh           zero, 4(t3)
                  lb           s5, -16(t1)
                  lb           a7, 42(s2)
                  lbu          s6, 30(s2)
                  lbu          s9, 11(t1)
                  lh           t6, -36(t3)
                  lhu          a3, -42(t3) #end load_store_instr_stream_2
                  lbu          t2, -58(s2) #end load_store_instr_stream_1
                  sb           t3, -1(t1) #end load_store_instr_stream_0
                  la           t6, region_1+229 #start riscv_load_store_rand_instr_stream_4
                  lbu          gp, 14(t6)
                  lb           s4, -6(t6)
                  sw           gp, 15(t6)
                  mul          s10, sp, gp
                  .4byte 0x00100073 # ebreak
                  remw         t1, t6, t4
                  sb           s2, 7(t6)
                  mulhsu       a3, s11, gp
                  c.addiw      s6, 12
                  auipc        t4, 708725
                  divw         a7, s9, s11
                  lbu          t2, 12(t6)
                  add          t5, s4, s4
                  lhu          s3, 13(t6)
                  c.mv         a2, s9
                  lb           s6, -8(t6)
                  srli         a2, s9, 49
                  c.xor        s1, s0
                  lh           a3, 13(t6)
                  divw         ra, s4, s11
                  lbu          a1, 8(t6)
                  csrrwi       t3, 0x340, 12
                  c.xor        a4, a3
                  lhu          s4, 5(t6) #end riscv_load_store_rand_instr_stream_4
                  la           ra, region_0+1415 #start riscv_load_store_hazard_instr_stream_11
                  lb           s3, -16(ra)
                  lbu          s2, -8(ra)
                  sb           s1, -5(ra)
                  lb           a3, 6(ra)
                  .4byte 0x00100073 # ebreak
                  sb           tp, 14(ra)
                  c.sub        a4, a0
                  lb           gp, 2(ra)
                  c.ebreak;c.nop;
                  sb           s4, 2(ra)
                  lb           s4, 2(ra)
                  lbu          s9, 10(ra)
                  sltu         a2, t5, t5
                  lb           t0, 10(ra)
                  lbu          a6, -2(ra)
                  lb           s2, -10(ra)
                  lb           s6, -10(ra)
                  lbu          t3, -10(ra)
                  lbu          a4, -10(ra)
                  lb           tp, 8(ra)
                  lbu          s3, 8(ra)
                  lhu          t2, -5(ra)
                  sb           s4, -5(ra) #end riscv_load_store_hazard_instr_stream_11
                  la           t2, region_1+50 #start riscv_load_store_rand_instr_stream_9
                  csrrs        s9, 0x340, s3
                  lb           t4, 233(t2)
                  remuw        s6, a2, a6
                  ori          s8, s1, 1003
                  sb           a0, 229(t2)
                  slli         s11, s6, 63
                  sd           gp, 70(t2)
                  sraiw        a1, t0, 15
                  c.li         t0, -1
                  remu         a4, t2, a0
                  srai         a2, gp, 3
                  srliw        s11, t0, 9
                  remuw        a2, t4, ra
                  lhu          s8, 256(t2)
                  remu         tp, ra, t6
                  sb           a0, 219(t2)
                  lbu          s9, 163(t2)
                  sb           s9, 143(t2)
                  lbu          ra, -15(t2)
                  lw           a1, 82(t2)
                  lbu          s10, 218(t2)
                  mulhsu       s8, a3, gp
                  lb           s4, -30(t2)
                  divw         s4, a3, s11
                  sltiu        s0, s4, -516
                  lbu          a2, 143(t2)
                  c.sub        a4, a5
                  andi         t4, a3, -751
                  sb           s5, 120(t2)
                  xor          s4, a2, gp
                  sra          s10, a6, s8
                  lbu          a6, 213(t2) #end riscv_load_store_rand_instr_stream_9
                  addi         a3, zero, -4 #init loop 0 counter
                  rem          ra, s6, s6
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_70_0_t:     c.and        s0, a1
                  c.addi       t0, -1
                  addi         a3, a3, 1 #update loop 0 counter
                  remw         a7, a5, s8
                  c.bnez       a3, sub_4_70_0_t #branch for loop 0
                  c.addiw      sp, -1
                  addi         s5, zero, -3 #init loop 0 counter
                  auipc        s0, 1012837
                  slt          t4, s6, s10
                  sra          a3, ra, a1
                  addi         t0, zero, 20 #init loop 0 limit
                  sltu         s6, t6, s5
                  srliw        t4, t3, 18
                  divu         s0, s8, s0
                  xori         t6, gp, -518
                  srli         a2, a5, 21
sub_4_64_0_t:     nop
                  mulw         s4, s3, s3
                  csrrsi       t2, 0x340, 0
                  fence.i
                  c.li         t5, -1
                  c.srai       a2, 27
                  c.srai       s0, 3
                  divu         s1, a1, t4
                  and          t2, s6, t0
                  addi         s5, s5, 10 #update loop 0 counter
                  ori          t4, a6, 557
                  c.srai       a1, 3
                  fence
                  c.addi4spn   a3, sp, 320
                  slt          gp, s10, zero
                  c.li         t4, 7
                  bltu         s5, t0, sub_4_64_0_t #branch for loop 0
                  divu         a4, s11, s0
                  la           s10, region_0+1149 #start load_store_instr_stream_0
                  la           tp, region_1+823 #start load_store_instr_stream_1
                  lb           gp, -743(tp)
                  sb           a1, 138(tp)
                  sb           a6, -3(s10)
                  sw           a4, 63(s10)
                  sb           s7, -810(tp)
                  lbu          s8, 782(tp)
                  lh           a6, 45(s10)
                  lb           a2, 0(s10)
                  lhu          ra, -251(tp)
                  lbu          t6, -24(s10)
                  sb           s5, 758(tp)
                  sb           t3, 267(tp)
                  sb           s7, 13(s10)
                  lb           s2, -44(s10)
                  sb           s2, -533(tp)
                  lhu          a1, -469(tp)
                  sb           tp, 2(s10)
                  sh           t6, -649(tp) #end load_store_instr_stream_1
                  lbu          s4, 29(s10) #end load_store_instr_stream_0
                  la           ra, region_1+614 #start riscv_hazard_instr_stream_7
                  andi         s4, s3, 1398
                  sh           s0, 1040(ra)
                  divw         s3, s4, a3
                  sraw         a3, s3, s3
                  lbu          s4, 1237(ra)
                  mulhsu       a3, s0, s4
                  lbu          s3, 856(ra)
                  sh           s0, 454(ra)
                  lb           t5, 607(ra)
                  rem          t5, a3, t5
                  lb           s10, -193(ra)
                  lbu          s4, 737(ra)
                  nop
                  csrrc        s0, 0x340, s3
                  c.srai       s0, 18
                  sub          t5, a3, a3
                  lw           t5, 118(ra)
                  srli         s4, s10, 25
                  lb           s3, 713(ra)
                  c.addw       a3, s0
                  sb           s4, -57(ra)
                  sb           t5, 741(ra)
                  c.xor        a3, s0
                  sltu         s4, s10, t5
                  mulh         a3, a3, s0
                  lb           s0, 868(ra)
                  andi         s0, s0, 1416
                  sh           t5, 1244(ra)
                  srliw        s4, t5, 21
                  sb           t5, -585(ra)
                  add          s4, a3, s0
                  lbu          s4, 964(ra)
                  csrrw        s0, 0x340, s0
                  lb           a3, 559(ra)
                  sub          s4, s10, a3
                  remuw        s10, s0, s3
                  sllw         t5, a3, t5
                  sub          s3, s3, s10
                  sb           a3, -579(ra)
                  sb           t5, 8(ra)
                  xori         t5, a3, -290
                  lb           s10, -605(ra)
                  srliw        s3, a3, 14
                  c.addiw      s3, 20
                  c.mv         t5, s10
                  lbu          s3, 171(ra)
                  auipc        t5, 224198
                  srai         s4, s4, 9
                  andi         s0, a3, -16
                  c.sub        s0, a3
                  sb           s3, 1307(ra) #end riscv_hazard_instr_stream_7
sub_4_18:         jal          t1, 18f
0:                c.j          28f
1:                jal          ra, 23f
2:                c.j          17f
3:                jal          ra, 21f
4:                jal          t1, 15f
5:                jal          a1, 25f
6:                jal          ra, 9f
7:                jal          t1, 14f
8:                jal          ra, 10f
9:                jal          s6, 1b
10:               jal          t1, 24f
11:               c.j          12f
12:               jal          ra, 5b
13:               c.j          19f
14:               jal          tp, 20f
15:               c.j          0b
16:               jal          tp, 2b
17:               c.j          6b
18:               jal          ra, 22f
19:               c.j          8b
20:               c.j          4b
21:               c.j          11b
22:               c.j          3b
23:               c.j          27f
24:               jal          sp, 16b
25:               c.j          13b
26:               jal          ra, 7b
27:               jal          s1, 26b
28:               c.or         a2, a3
                  la           sp, region_0+493 #start load_store_instr_stream_1
                  la           t4, region_0+180 #start load_store_instr_stream_0
                  lb           s10, 453(t4)
                  lhu          t6, 729(sp)
                  lhu          s3, 883(sp)
                  sb           s2, 999(t4)
                  lbu          s3, 795(sp)
                  sb           a4, 957(t4)
                  lbu          a6, -167(t4)
                  sb           t1, 200(sp)
                  lbu          s9, 984(sp)
                  sb           sp, 1119(t4)
                  lwu          s3, 1491(sp)
                  lh           t1, 1124(t4)
                  lb           ra, 294(sp) #end load_store_instr_stream_1
                  lbu          a2, 1431(t4)
                  lhu          t1, -76(t4)
                  sb           s7, 484(t4) #end load_store_instr_stream_0
                  la           sp, region_1+1070 #start riscv_load_store_hazard_instr_stream_15
                  lb           s2, -33(sp)
                  sb           a3, -33(sp)
                  srliw        s11, t3, 2
                  sb           t1, 51(sp)
                  divw         a1, a5, a4
                  lbu          s9, -47(sp)
                  sb           tp, -47(sp)
                  lb           s11, -47(sp)
                  lbu          s8, 13(sp)
                  lb           a6, 13(sp)
                  lbu          s0, 13(sp)
                  lh           a3, -64(sp)
                  sh           s3, 58(sp) #end riscv_load_store_hazard_instr_stream_15
                  la           t2, region_1+1310 #start load_store_instr_stream_0
                  la           a6, region_0+1230 #start load_store_instr_stream_1
                  sb           t3, 103(t2)
                  sb           a5, 33(t2)
                  lh           s1, -58(a6)
                  lbu          s11, -5(a6)
                  sh           s8, -136(t2)
                  sb           a5, 39(a6)
                  lb           a2, -2(a6)
                  lbu          t5, 185(t2)
                  lb           s11, -5(a6)
                  lb           t4, 33(a6) #end load_store_instr_stream_1
                  sb           s10, 159(t2) #end load_store_instr_stream_0
                  la           sp, region_1+826 #start riscv_load_store_rand_instr_stream_8
                  lbu          a3, -184(sp)
                  c.lui        a4, 25
                  andi         s4, s0, -855
                  ld           tp, -154(sp)
                  lb           s4, 163(sp)
                  sraw         t5, t2, zero
                  sllw         s11, a3, t1
                  csrrci       s4, 0x340, 0
                  lbu          t4, 16(sp)
                  sb           t6, -130(sp)
                  remuw        t6, s11, gp
                  lb           t6, -97(sp)
                  remuw        s1, a7, s10
                  sd           gp, 190(sp)
                  sb           s9, -201(sp)
                  csrrsi       zero, 0x340, 0
                  csrrs        t6, 0x340, a3
                  lw           t3, -174(sp)
                  lh           s4, 224(sp)
                  c.li         s1, 16
                  slt          s8, s3, a2
                  sb           s11, -244(sp)
                  c.slli       t4, 24
                  lh           a7, 80(sp)
                  lh           a7, 214(sp)
                  sb           t1, -179(sp)
                  lbu          s6, -216(sp)
                  lbu          s6, -251(sp)
                  lhu          a7, -202(sp)
                  lhu          s6, -80(sp)
                  xori         s9, t1, -1826
                  lb           a1, 113(sp)
                  ori          a4, gp, 1365
                  slti         a2, tp, -1872
                  sb           s11, 250(sp)
                  lb           t3, -195(sp)
                  sb           a5, -112(sp)
                  lbu          s6, -22(sp)
                  sraw         s1, s7, s2
                  c.srli       s1, 20
                  srlw         t1, t0, s3
                  addiw        a3, a3, 1315
                  xori         zero, s6, 1639
                  lui          s5, 366137
                  sh           t2, 156(sp)
                  slt          s9, t5, s7
                  lbu          s1, -243(sp)
                  sh           zero, 242(sp)
                  c.slli       a4, 26
                  lb           zero, 163(sp)
                  csrrw        s4, 0x340, s8
                  sb           gp, -61(sp)
                  lbu          s4, -63(sp)
                  sllw         s10, s8, a2
                  lbu          s10, -181(sp) #end riscv_load_store_rand_instr_stream_8
sub_4_27:         jal          t1, 4f
0:                c.j          1f
1:                jal          ra, 7f
2:                jal          ra, 5f
3:                jal          ra, 12f
4:                c.j          9f
5:                c.j          8f
6:                jal          ra, 13f
7:                c.j          15f
8:                c.j          14f
9:                c.j          3b
10:               c.j          0b
11:               jal          ra, 10b
12:               jal          s8, 6b
13:               c.j          2b
14:               c.j          11b
15:               slliw        t5, a2, 11
                  la           a3, region_1+678 #start load_store_instr_stream_0
                  la           t6, region_0+1302 #start load_store_instr_stream_1
                  lb           a1, 737(a3)
                  lbu          zero, 3(t6)
                  sb           s10, 736(a3)
                  lhu          s2, 374(a3)
                  lbu          sp, -635(a3)
                  lbu          s2, 15(t6)
                  lb           s5, 1152(a3)
                  sb           s2, 950(a3)
                  sb           a3, 5(t6)
                  sb           a4, -13(t6)
                  lbu          t2, -485(a3)
                  lbu          t5, -15(t6)
                  lbu          t5, 7(t6) #end load_store_instr_stream_1
                  lbu          t5, 167(a3) #end load_store_instr_stream_0
                  la           t0, region_0+1118 #start load_store_instr_stream_0
                  la           a7, region_0+1650 #start load_store_instr_stream_1
                  sb           sp, -399(t0)
                  sb           s10, -43(a7)
                  lbu          a6, -47(a7)
                  sh           tp, -36(a7)
                  lbu          sp, 247(t0)
                  ld           s3, -262(t0)
                  lb           s10, -38(a7)
                  sb           sp, 801(t0)
                  lb           s10, 49(a7)
                  lbu          t4, -1(a7) #end load_store_instr_stream_1
                  sb           s5, -516(t0) #end load_store_instr_stream_0
                  la           tp, region_1+1291 #start riscv_hazard_instr_stream_9
                  subw         gp, zero, a1
                  csrrsi       a4, 0x340, 0
                  mulw         zero, zero, gp
                  c.xor        a4, a1
                  sb           s2, 10(tp)
                  sb           a4, -48(tp)
                  remuw        a1, a4, a1
                  remuw        s4, gp, s4
                  add          s4, s4, s2
                  add          zero, zero, zero
                  sb           a1, -9(tp)
                  lhu          s4, -55(tp)
                  c.srli       a4, 21
                  sb           gp, 48(tp)
                  slti         zero, a1, 1659
                  xori         zero, zero, 662
                  sb           a4, -18(tp)
                  remu         s4, a4, s4
                  srli         zero, s2, 46
                  c.or         a1, a1
                  divu         a1, s4, a4
                  c.srli       a1, 2
                  lbu          zero, 42(tp)
                  mul          gp, a4, a4
                  sb           zero, 18(tp)
                  c.li         a4, 19
                  lbu          gp, -22(tp)
                  c.li         gp, 20
                  lh           s4, -15(tp)
                  mul          s4, a1, zero
                  c.addw       a1, a1
                  lh           a4, -61(tp)
                  lhu          a1, 7(tp)
                  lbu          a4, 36(tp) #end riscv_hazard_instr_stream_9
                  la           sp, region_0+1757 #start riscv_load_store_rand_instr_stream_13
                  lbu          a4, 53(sp)
                  sb           s3, -30(sp)
                  sb           a7, 4(sp)
                  slliw        t6, t4, 15
                  slti         a7, s8, -1551
                  csrrsi       s3, 0x340, 0
                  mulw         a3, s1, a1
                  sltiu        s4, zero, -864
                  lh           t5, 41(sp)
                  c.and        a1, a3
                  sub          t1, ra, t0
                  srl          gp, s11, t2
                  lb           gp, 28(sp)
                  srli         t1, t5, 63
                  c.and        s1, a1
                  lb           t0, -18(sp)
                  c.srli       a4, 25
                  srl          s8, a6, s0
                  subw         s8, s4, s7
                  mulh         s5, s1, gp
                  c.addi       t0, 3
                  sb           s0, 50(sp)
                  lbu          s2, -8(sp)
                  lwu          s6, -61(sp)
                  remuw        t0, s6, s1
                  csrrs        s3, 0x340, s6
                  lb           a7, 40(sp)
                  remuw        a4, sp, t1
                  lbu          s6, 61(sp)
                  sw           a7, -29(sp)
                  ld           t3, -29(sp)
                  lb           s2, 27(sp)
                  mulhsu       s3, a0, t4
                  slli         s0, a2, 25
                  c.addw       a3, a5
                  addw         t4, a3, s10
                  lbu          gp, -15(sp)
                  xor          a7, s11, t0
                  c.srai       s1, 6
                  csrrsi       gp, 0x340, 0
                  div          t3, s10, s1
                  subw         a1, a5, tp
                  sb           s5, -30(sp) #end riscv_load_store_rand_instr_stream_13
                  la           sp, region_1+327 #start riscv_load_store_rand_instr_stream_12
                  divuw        s4, a7, t3
                  mul          zero, s9, s2
                  sw           s3, 1117(sp)
                  c.nop
                  fence.i
                  sd           s4, 969(sp)
                  lb           s1, 429(sp)
                  add          t1, s1, a4
                  c.ebreak;c.nop;
                  ori          s5, s11, -1341
                  divu         gp, s4, s0
                  c.srai       a2, 31
                  lh           t3, 521(sp)
                  lbu          t4, 404(sp)
                  lh           s9, 1339(sp)
                  lb           a1, 184(sp)
                  srlw         t6, zero, ra
                  sb           s4, 1530(sp)
                  sb           s1, 1668(sp)
                  lbu          ra, 360(sp)
                  subw         a4, t4, t5
                  lhu          gp, -129(sp)
                  sb           t4, 1605(sp)
                  lb           ra, 226(sp)
                  csrrci       a4, 0x340, 20
                  srl          a4, s7, tp
                  csrrci       a4, 0x340, 0
                  lb           zero, 264(sp)
                  sb           a2, 1505(sp)
                  fence
                  lb           s1, 1000(sp)
                  c.sub        a3, s0
                  lb           gp, 1183(sp)
                  sb           a2, 22(sp)
                  divw         t0, gp, a3
                  slt          s2, a4, s0
                  csrrw        t1, 0x340, s8
                  sb           s9, -165(sp)
                  slli         t4, t6, 43
                  div          t3, s0, t6
                  mulhsu       a4, s2, s10
                  lhu          tp, -57(sp)
                  sltiu        s2, ra, -1348
                  slt          s8, s6, zero
                  lh           a1, 371(sp)
                  sb           ra, 1638(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_1+1675 #start riscv_load_store_hazard_instr_stream_4
                  rem          a4, s10, s3
                  lh           t0, -193(sp)
                  lb           s5, 61(sp)
                  sb           t1, -178(sp)
                  lw           s6, 185(sp)
                  csrrs        ra, 0x340, s11
                  sb           s5, 148(sp)
                  lb           t1, 148(sp)
                  sb           s5, 172(sp)
                  sb           s10, -97(sp)
                  c.subw       a4, a3
                  lhu          gp, -13(sp)
                  mulhu        tp, s0, s0
                  sb           a0, 152(sp)
                  sb           a6, 152(sp)
                  srlw         t4, a1, t2
                  lbu          ra, 134(sp)
                  sb           ra, -59(sp)
                  lbu          t3, -142(sp)
                  lb           t5, -142(sp)
                  sb           t1, -159(sp)
                  lbu          ra, -159(sp)
                  lb           a7, -123(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           t4, region_1+104 #start riscv_load_store_rand_instr_stream_15
                  lb           t0, 145(t4)
                  or           ra, s4, gp
                  lb           s0, -101(t4)
                  lbu          zero, 169(t4)
                  lw           zero, 72(t4)
                  slt          gp, s8, a3
                  sb           a6, 187(t4)
                  c.slli       a2, 6
                  lb           s6, -103(t4)
                  lb           s4, -91(t4)
                  lhu          s0, 118(t4)
                  sb           s1, -31(t4)
                  sw           t4, -40(t4)
                  lbu          t0, 167(t4)
                  lbu          t0, -56(t4)
                  lw           s9, -52(t4)
                  sb           s4, 232(t4)
                  lb           a2, 13(t4)
                  sh           s6, 114(t4)
                  lbu          a6, -42(t4)
                  lbu          s9, 255(t4)
                  sllw         a4, a2, ra
                  csrrwi       sp, 0x340, 2
                  lbu          zero, 171(t4)
                  lbu          s6, 161(t4)
                  sraw         t3, t2, s7
                  c.srli       s1, 25
                  sb           s0, 157(t4)
                  c.srai       a4, 7
                  sh           a1, 254(t4)
                  c.li         s9, 13
                  lh           s4, -50(t4)
                  mulh         s0, t3, tp
                  slti         t0, t6, -867
                  lb           a6, -83(t4) #end riscv_load_store_rand_instr_stream_15
                  la           a2, region_1+77 #start load_store_instr_stream_2
                  sb           tp, 44(a2)
                  la           tp, region_1+1387 #start load_store_instr_stream_3
                  la           s2, region_1+972 #start load_store_instr_stream_1
                  sb           a2, -150(tp)
                  lb           s11, 1(a2)
                  lbu          a1, -794(tp)
                  la           t4, region_1+744 #start load_store_instr_stream_0
                  lw           a1, -4(s2)
                  sh           ra, -915(tp)
                  lb           s0, 842(t4)
                  lbu          zero, 53(a2)
                  sd           sp, 12(s2)
                  sh           t0, 39(a2)
                  lb           a3, -15(s2)
                  sh           a0, -49(a2)
                  lbu          s0, -9(s2)
                  lb           t3, -43(a2)
                  lwu          a7, -12(s2)
                  sw           a2, -511(tp)
                  sb           t1, 62(a2)
                  sw           t0, -36(t4)
                  lbu          t6, 37(a2)
                  lb           a6, -9(s2)
                  lb           s11, 242(tp) #end load_store_instr_stream_3
                  lhu          s3, -11(a2)
                  sb           t4, 52(a2) #end load_store_instr_stream_2
                  lhu          sp, 4(s2)
                  lhu          zero, 8(s2) #end load_store_instr_stream_1
                  sb           ra, -429(t4)
                  lb           s3, -726(t4)
                  lbu          zero, 314(t4) #end load_store_instr_stream_0
                  la           t1, region_1+1370 #start riscv_load_store_rand_instr_stream_7
                  lhu          t2, 474(t1)
                  sh           a0, -958(t1)
                  lbu          a4, 417(t1)
                  c.addiw      t4, -1
                  sb           s8, 13(t1)
                  c.and        a3, a5
                  c.or         a4, a2
                  and          s11, s9, a3
                  mulhsu       s11, s6, gp
                  sb           s5, 413(t1)
                  lbu          a3, -200(t1)
                  lh           a3, -682(t1)
                  c.addi16sp   sp, -16
                  nop
                  mulhsu       a7, t4, a6
                  lbu          t6, -1017(t1)
                  csrrci       t3, 0x340, 21
                  c.subw       a2, s0
                  c.nop
                  add          zero, s10, s1
                  csrrw        t5, 0x340, t4
                  divw         t4, a5, s11
                  lh           s3, -292(t1)
                  c.addiw      t2, -1
                  c.or         a2, s0
                  slti         t0, s7, -1986
                  csrrc        ra, 0x340, s11
                  mulhsu       t0, a6, a5
                  lw           t0, -1150(t1)
                  c.and        a3, a4
                  nop
                  srliw        s9, s2, 31
                  sraiw        t4, a6, 29
                  remw         t6, a0, s10
                  ld           t0, -274(t1) #end riscv_load_store_rand_instr_stream_7
                  la           t1, region_1+561 #start riscv_hazard_instr_stream_13
                  andi         a2, s8, -186
                  addiw        s6, a4, -2013
                  divw         s8, a4, a2
                  c.add        t0, a4
                  lb           tp, -11(t1)
                  sra          s8, tp, tp
                  lb           t0, -52(t1)
                  sb           s8, -55(t1)
                  c.xor        a2, a4
                  addi         a4, t0, -2015
                  slliw        t0, s6, 1
                  ori          s8, a2, -1164
                  fence.i
                  srliw        a4, a2, 0
                  c.or         a2, a4
                  c.li         a4, -1
                  c.andi       a4, -1
                  fence
                  lb           a4, 27(t1)
                  sh           a4, -41(t1)
                  sraiw        s6, a4, 0
                  sb           a2, -12(t1)
                  c.addiw      t0, 0
                  lb           tp, 12(t1)
                  csrrc        a2, 0x340, s8
                  c.add        a4, t0
                  csrrwi       a4, 0x340, 7
                  lbu          a2, 12(t1)
                  lw           tp, 27(t1)
                  lhu          t0, 15(t1) #end riscv_hazard_instr_stream_13
                  la           sp, region_1+131 #start riscv_load_store_hazard_instr_stream_13
                  lhu          a2, 7(sp)
                  lb           a7, 7(sp)
                  lbu          ra, -10(sp)
                  lb           s6, 0(sp)
                  lb           s3, -10(sp)
                  lbu          a6, -10(sp)
                  xor          t0, a4, s9
                  lb           s4, -10(sp)
                  divw         gp, t3, ra
                  lbu          t5, 8(sp)
                  sb           t5, 8(sp)
                  c.mv         t5, t2
                  lb           s0, -6(sp)
                  lb           ra, 4(sp)
                  lb           a1, 4(sp)
                  lbu          t1, -5(sp)
                  lhu          s4, -13(sp)
                  lhu          s3, -13(sp)
                  lb           t2, -13(sp)
                  lbu          s5, 15(sp)
                  lbu          s2, -16(sp)
                  sb           s9, 14(sp) #end riscv_load_store_hazard_instr_stream_13
sub_4_22:         jal          t1, 8f
0:                jal          ra, 2f
1:                c.j          9f
2:                jal          ra, 18f
3:                c.j          10f
4:                c.j          0b
5:                jal          t1, 16f
6:                jal          t1, 1b
7:                c.j          13f
8:                jal          ra, 7b
9:                jal          t1, 15f
10:               jal          ra, 20f
11:               c.j          19f
12:               c.j          5b
13:               jal          tp, 17f
14:               c.j          12b
15:               c.j          3b
16:               jal          ra, 4b
17:               jal          s1, 14b
18:               c.j          11b
19:               jal          ra, 6b
20:               c.slli       sp, 25
                  la           tp, region_1+1326 #start riscv_load_store_rand_instr_stream_10
                  lh           a6, -976(tp)
                  csrrwi       s11, 0x340, 20
                  sb           t1, 502(tp)
                  mulhsu       a2, s8, s0
                  sh           s6, 508(tp)
                  lb           a1, -397(tp)
                  sb           s9, 475(tp)
                  lb           t1, -1007(tp)
                  sb           s8, 651(tp)
                  xor          a7, gp, s7
                  srlw         s5, zero, s5
                  lb           s10, -647(tp)
                  sb           ra, -615(tp)
                  sltiu        s3, a3, 803
                  lb           t0, -1093(tp)
                  slliw        s11, s0, 30
                  c.addi4spn   s1, sp, 784
                  c.addi       t6, 18
                  csrrc        t5, 0x340, a1
                  sw           s3, -1230(tp)
                  divu         s1, s0, s2
                  sll          s10, a2, a5
                  lw           t1, -722(tp)
                  c.add        a2, t5
                  lb           s8, -105(tp)
                  c.slli       a1, 2
                  sh           t6, -600(tp)
                  lb           t4, 153(tp)
                  sb           s5, -1226(tp)
                  lb           s0, -9(tp) #end riscv_load_store_rand_instr_stream_10
                  la           s10, region_1+903 #start riscv_load_store_rand_instr_stream_1
                  lwu          s9, 113(s10)
                  lbu          s3, -217(s10)
                  sb           sp, 146(s10)
                  sllw         t5, a2, a6
                  addw         ra, gp, t3
                  slli         s5, s6, 4
                  c.andi       a1, 29
                  sb           a1, -246(s10)
                  sb           s10, 155(s10)
                  lb           tp, 166(s10)
                  lhu          a7, 75(s10)
                  add          s8, a2, s2
                  slti         a2, t6, 692
                  slti         s0, zero, 554
                  lbu          t0, 26(s10)
                  sb           a7, 48(s10)
                  mul          a4, a2, a5
                  auipc        ra, 1002826
                  sll          s1, t1, s7
                  sh           sp, 55(s10)
                  csrrw        s5, 0x340, s6
                  lb           a6, 20(s10)
                  lbu          a4, -184(s10)
                  lhu          ra, -11(s10)
                  sb           a6, -94(s10)
                  lbu          a1, -29(s10)
                  lbu          s6, -28(s10)
                  lbu          a7, -24(s10)
                  c.lui        s9, 30
                  lbu          s3, 254(s10)
                  sb           t1, 220(s10)
                  remuw        a2, s0, a6
                  sltiu        s3, a4, 690
                  lh           t4, 79(s10)
                  divu         t2, t2, ra
                  div          s3, s2, a5
                  lb           a3, -254(s10)
                  lbu          t1, -14(s10) #end riscv_load_store_rand_instr_stream_1
sub_4_25:         jal          t1, 4f
0:                c.j          5f
1:                jal          ra, 2f
2:                c.j          8f
3:                c.j          7f
4:                c.j          1b
5:                jal          ra, 3b
6:                c.j          0b
7:                jal          gp, 10f
8:                jal          t1, 9f
9:                c.j          6b
10:               ori          s2, a2, 1944
                  la           a3, region_1+1879 #start load_store_instr_stream_2
                  la           a1, region_1+558 #start load_store_instr_stream_1
                  lbu          sp, 197(a1)
                  lb           gp, -1631(a3)
                  ld           t5, 2(a1)
                  sh           t2, 75(a3)
                  la           t6, region_1+347 #start load_store_instr_stream_0
                  lbu          sp, -763(a3)
                  lb           a4, 173(a1)
                  lb           s5, -642(a3)
                  lb           s1, -1209(a3)
                  sb           a2, 1338(t6)
                  sb           a7, -171(a1)
                  lh           tp, -95(t6)
                  lb           s9, 252(a1)
                  lb           zero, -19(a1)
                  lb           s5, -183(t6)
                  lb           s0, -1842(a3)
                  lb           s8, 73(a1)
                  lbu          s0, -74(a3)
                  sb           t2, 1612(t6)
                  lb           s9, -1286(a3)
                  lbu          s0, 63(a1)
                  lb           sp, 223(t6)
                  lbu          s11, -1029(a3) #end load_store_instr_stream_2
                  lb           t3, 181(a1) #end load_store_instr_stream_1
                  sb           s11, 985(t6) #end load_store_instr_stream_0
                  la           a4, region_1+978 #start riscv_load_store_hazard_instr_stream_5
                  lbu          a7, -89(a4)
                  sb           s9, -89(a4)
                  lbu          a1, -89(a4)
                  lbu          t5, -89(a4)
                  srai         s2, a6, 55
                  lbu          t2, -89(a4)
                  sllw         t6, s0, t5
                  divuw        a6, sp, t0
                  sb           t1, -89(a4)
                  c.li         t0, -1
                  sh           s1, -242(a4)
                  lbu          s3, -242(a4)
                  lb           gp, -195(a4)
                  lbu          gp, -134(a4)
                  sb           s0, -134(a4)
                  sw           a0, -134(a4)
                  srl          sp, s7, t2
                  sw           a2, -134(a4)
                  lh           t3, -134(a4)
                  .4byte 0x00100073 # ebreak
                  lb           ra, -134(a4)
                  lh           tp, -134(a4)
                  sh           sp, 14(a4)
                  addi         s4, a2, -1926
                  lwu          s6, 14(a4)
                  lh           sp, 14(a4)
                  lh           s3, 14(a4) #end riscv_load_store_hazard_instr_stream_5
                  la           a3, region_0+529 #start load_store_instr_stream_1
                  la           s11, region_0+1115 #start load_store_instr_stream_2
                  sw           s4, 29(s11)
                  sb           s0, -300(a3)
                  sb           a2, 826(a3)
                  lbu          gp, 164(s11)
                  sh           tp, -201(s11)
                  lb           a7, 128(s11)
                  sb           s2, -416(a3)
                  lbu          a2, -326(a3)
                  la           a1, region_0+724 #start load_store_instr_stream_0
                  sw           t2, 435(a3)
                  lbu          t1, 1286(a3)
                  lh           t1, -161(s11)
                  sb           s1, -57(s11)
                  sb           sp, 865(a1)
                  lb           a7, -164(a3)
                  lb           gp, 321(a1)
                  sh           ra, -53(s11) #end load_store_instr_stream_2
                  sh           s9, 506(a1)
                  lbu          t3, 654(a1)
                  lb           a6, -336(a3)
                  lh           gp, 248(a1)
                  sb           a3, 52(a3) #end load_store_instr_stream_1
                  sb           s7, 1110(a1) #end load_store_instr_stream_0
                  la           s6, region_0+696 #start load_store_instr_stream_1
                  la           a1, region_1+490 #start load_store_instr_stream_0
                  lhu          a6, -2(a1)
                  lbu          s0, 6(a1)
                  lb           ra, -51(s6)
                  sh           s0, 16(a1)
                  sw           tp, -10(a1)
                  lb           s5, 83(s6)
                  sb           s10, 16(a1)
                  lbu          zero, 101(s6)
                  lb           a3, 8(a1)
                  sd           sp, 96(s6)
                  lb           t6, -11(a1)
                  sb           t5, 71(s6) #end load_store_instr_stream_1
                  lb           s5, -7(a1)
                  lbu          s9, 1(a1)
                  sb           zero, 8(a1) #end load_store_instr_stream_0
                  la           sp, region_1+1827 #start riscv_load_store_hazard_instr_stream_2
                  csrrsi       s8, 0x340, 13
                  lhu          s3, -581(sp)
                  lh           s10, -581(sp)
                  lbu          tp, -581(sp)
                  sb           t4, -581(sp)
                  lbu          s9, -581(sp)
                  lhu          t4, -581(sp)
                  lb           t4, -581(sp)
                  sb           a4, -581(sp)
                  sh           t4, -581(sp)
                  lb           t0, -581(sp)
                  lh           s10, -581(sp)
                  lh           a7, -581(sp)
                  sh           a4, -581(sp)
                  sh           t6, -581(sp)
                  c.mv         s3, t0
                  addw         s5, s1, sp
                  sh           ra, -581(sp)
                  sb           a0, -581(sp)
                  c.addi       t2, 30
                  lhu          s2, -581(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           a2, region_1+1037 #start riscv_load_store_rand_instr_stream_14
                  xori         s8, a4, -640
                  ld           a4, -53(a2)
                  mulh         a3, zero, t0
                  add          s2, gp, t4
                  sb           s11, 152(a2)
                  csrrsi       s3, 0x340, 0
                  lh           tp, -95(a2)
                  rem          s11, s11, s9
                  remw         tp, t0, s7
                  subw         s3, sp, s9
                  and          tp, a2, t4
                  csrrsi       t5, 0x340, 31
                  lb           t4, -73(a2)
                  c.addi16sp   sp, -16
                  lhu          t4, -65(a2)
                  sb           t0, -26(a2)
                  lh           s11, -87(a2)
                  mul          t3, a7, s11
                  sh           s7, -3(a2)
                  lbu          a3, 112(a2)
                  c.and        s0, s1
                  c.li         s9, 7
                  c.addi16sp   sp, -16
                  srl          s8, s0, a4
                  sraw         gp, a3, s4
                  slliw        s0, t0, 11
                  lbu          t1, 176(a2)
                  sw           a0, -245(a2)
                  sb           s4, -209(a2)
                  sb           t3, -196(a2)
                  xor          tp, tp, s0
                  auipc        t6, 749931
                  mulh         t0, s11, t5
                  sll          s9, a6, t3
                  csrrsi       s11, 0x340, 14
                  lb           s8, 226(a2)
                  c.sub        a3, a5
                  lb           s4, 200(a2)
                  srliw        t0, a2, 15
                  lbu          t2, -216(a2)
                  c.addi       t4, -1
                  srai         sp, gp, 39
                  lhu          s10, 231(a2)
                  lbu          s11, 210(a2)
                  lbu          t5, 82(a2) #end riscv_load_store_rand_instr_stream_14
                  la           tp, region_1+1105 #start load_store_instr_stream_1
                  sb           s2, 17(tp)
                  la           a1, region_1+1307 #start load_store_instr_stream_0
                  lbu          a6, 60(tp)
                  sw           t6, 51(tp)
                  la           s10, region_1+1717 #start load_store_instr_stream_2
                  sb           a5, 58(s10)
                  sh           s9, 33(tp)
                  sb           a7, 3(a1)
                  ld           t6, 13(a1)
                  lhu          s9, -15(a1)
                  lb           t5, -9(a1)
                  lb           t5, -13(a1)
                  lh           t6, 23(tp)
                  lh           s2, -59(s10)
                  sb           a0, -16(tp)
                  lbu          a4, 54(s10)
                  sb           a0, -12(a1)
                  lbu          a2, 43(tp)
                  sb           s2, -24(s10)
                  sb           sp, -8(a1)
                  lh           s6, -13(tp)
                  lbu          t4, -32(tp)
                  lhu          s0, 1(a1)
                  lhu          t2, 59(tp) #end load_store_instr_stream_1
                  sb           s5, -23(s10) #end load_store_instr_stream_2
                  sh           t4, 3(a1) #end load_store_instr_stream_0
                  la           t4, region_0+1017 #start load_store_instr_stream_0
                  la           s9, region_1+1875 #start load_store_instr_stream_1
                  lh           tp, 3(t4)
                  lbu          a4, -194(s9)
                  lb           a7, -196(s9)
                  lhu          tp, -5(t4)
                  sb           a5, 112(s9)
                  ld           zero, -219(s9)
                  lb           a7, -124(s9) #end load_store_instr_stream_1
                  lh           gp, 3(t4)
                  sb           s10, -16(t4)
                  lbu          s0, 14(t4) #end load_store_instr_stream_0
sub_4_23:         jal          t1, 26f
0:                jal          sp, 24f
1:                c.j          9f
2:                jal          ra, 25f
3:                jal          a4, 27f
4:                c.j          17f
5:                c.j          14f
6:                c.j          7f
7:                jal          ra, 10f
8:                c.j          20f
9:                c.j          15f
10:               c.j          13f
11:               jal          t0, 0b
12:               jal          s10, 2b
13:               jal          ra, 22f
14:               c.j          19f
15:               c.j          18f
16:               c.j          6b
17:               jal          ra, 16b
18:               jal          t1, 12b
19:               jal          t6, 23f
20:               jal          t2, 3b
21:               jal          t0, 28f
22:               c.j          8b
23:               jal          t0, 21b
24:               c.j          1b
25:               jal          s8, 4b
26:               c.j          11b
27:               c.j          5b
28:               c.and        a3, a4
                  addi         s9, zero, -1 #init loop 0 counter
                  and          t4, s4, zero
                  c.nop
                  remu         s1, a3, s2
                  and          s4, s3, s7
                  addi         s8, zero, 8 #init loop 0 limit
                  c.xor        a3, s1
                  csrrwi       a7, 0x340, 31
                  divw         s10, s4, s6
sub_4_72_0_t:     xori         s5, a7, -1350
                  .4byte 0x00100073 # ebreak
                  addi         s9, s9, 9 #update loop 0 counter
                  slliw        a7, s7, 4
                  add          s0, t2, a5
                  or           t5, s2, s7
                  c.addi       s3, 11
                  csrrw        a6, 0x340, zero
                  mul          t4, t4, s8
                  remuw        s5, s9, gp
                  mulhsu       t1, t5, s1
                  beq          s9, s8, sub_4_72_0_t #branch for loop 0
                  addw         a2, a7, s1
                  la           sp, region_0+385 #start riscv_load_store_hazard_instr_stream_8
                  sh           s2, -61(sp)
                  lh           gp, 83(sp)
                  c.nop
                  lh           tp, 137(sp)
                  ld           s6, 63(sp)
                  lbu          t5, -218(sp)
                  sb           a0, 114(sp)
                  lhu          ra, -255(sp)
                  lh           s0, -255(sp)
                  csrrs        t2, 0x340, s5
                  lh           s8, -255(sp)
                  sraiw        s0, t3, 23
                  sb           zero, -207(sp)
                  srli         t3, a3, 5
                  lh           t0, 251(sp)
                  lbu          ra, -216(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           s8, region_1+630 #start riscv_load_store_rand_instr_stream_6
                  sb           ra, -27(s8)
                  lb           a3, -138(s8)
                  sraw         a2, s4, t6
                  divu         s6, a6, s11
                  sraw         a7, a3, t5
                  lbu          a2, 183(s8)
                  sh           s2, -52(s8)
                  divuw        a3, a6, s1
                  lb           t5, -16(s8)
                  subw         s11, s0, s5
                  lbu          t0, -243(s8)
                  lb           s5, 12(s8)
                  sw           t3, 126(s8)
                  lbu          a1, 147(s8)
                  lb           t6, -105(s8)
                  lbu          s6, -127(s8)
                  sb           s8, 163(s8)
                  sll          s6, s0, s3
                  addi         t0, a1, -1881
                  fence.i
                  srliw        a7, t5, 7
                  sltiu        t5, s4, 255
                  mulw         s0, a6, a4
                  lbu          a7, 196(s8)
                  lh           t5, 154(s8)
                  lbu          t3, 160(s8)
                  sb           sp, -218(s8)
                  lb           a4, 5(s8)
                  rem          s11, tp, tp
                  srli         s5, a6, 6
                  lw           t3, -150(s8)
                  lh           s11, -132(s8)
                  sb           s3, 204(s8)
                  .4byte 0x00100073 # ebreak
                  lbu          t2, -171(s8)
                  divuw        a4, a0, s8
                  srli         s2, a4, 59
                  lbu          s6, 127(s8)
                  sb           s10, 79(s8)
                  c.srai       s1, 9
                  lwu          zero, -38(s8)
                  sb           gp, 189(s8)
                  sh           s1, -174(s8)
                  c.slli       s10, 26
                  c.lui        t5, 10
                  sb           s1, 87(s8)
                  remu         s4, t1, s10
                  sb           a7, -196(s8) #end riscv_load_store_rand_instr_stream_6
                  la           s8, region_1+850 #start load_store_instr_stream_0
                  la           a2, region_1+1549 #start load_store_instr_stream_1
                  lbu          sp, 10(a2)
                  lw           tp, -13(a2)
                  lb           s4, 15(s8)
                  sb           a1, -30(s8)
                  sb           ra, 8(a2)
                  la           a6, region_1+59 #start load_store_instr_stream_2
                  lbu          s6, -48(s8)
                  sb           zero, 35(s8)
                  lhu          s9, -13(a2)
                  lb           t0, -58(a6)
                  lbu          s11, -4(a6)
                  sh           a6, 1(a2)
                  sb           a1, -55(a6)
                  lh           t2, 1(a2)
                  lb           s9, -40(a6)
                  lhu          s5, 60(s8)
                  lb           a3, -8(a2)
                  lhu          a1, 44(s8)
                  ld           s2, -3(a6) #end load_store_instr_stream_2
                  lb           gp, 5(a2)
                  lbu          s5, 12(a2) #end load_store_instr_stream_1
                  lb           s6, 57(s8) #end load_store_instr_stream_0
                  la           s5, region_0+1477 #start riscv_hazard_instr_stream_1
                  auipc        s1, 95369
                  c.add        sp, s4
                  lb           s10, 10(s5)
                  div          s4, s0, s4
                  lhu          s1, -1(s5)
                  remw         sp, s4, s4
                  lbu          sp, 61(s5)
                  c.li         s0, 8
                  lbu          s1, -28(s5)
                  c.or         s1, s0
                  lbu          s4, 4(s5)
                  lb           s4, 3(s5)
                  sltu         s4, s1, a6
                  nop
                  c.addi4spn   s1, sp, 80
                  lb           s10, 33(s5)
                  fence
                  sb           s4, -50(s5)
                  .4byte 0x00100073 # ebreak
                  lb           sp, 33(s5)
                  lbu          s0, 16(s5)
                  rem          a6, a6, s0
                  lbu          s1, 20(s5) #end riscv_hazard_instr_stream_1
                  la           t5, region_0+1728 #start load_store_instr_stream_1
                  la           ra, region_1+1234 #start load_store_instr_stream_0
                  sb           t3, -539(ra)
                  lwu          sp, 40(t5)
                  lb           gp, -29(t5)
                  lh           s1, 646(ra)
                  sw           a4, 28(t5)
                  sb           s5, 680(ra)
                  lb           a1, -41(t5)
                  sb           s11, -199(ra)
                  lbu          a7, -17(t5)
                  lb           s6, -35(t5)
                  sh           a1, -574(ra)
                  lb           s10, -1213(ra)
                  sh           a7, 40(t5)
                  sb           t3, -28(t5) #end load_store_instr_stream_1
                  lh           s10, -920(ra)
                  lb           zero, -227(ra) #end load_store_instr_stream_0
                  la           s2, region_1+1616 #start load_store_instr_stream_0
                  la           ra, region_1+822 #start load_store_instr_stream_1
                  sh           s10, -10(s2)
                  lb           a6, 11(s2)
                  sb           s11, 239(ra)
                  sb           s4, 228(ra)
                  lbu          a4, -4(s2)
                  sh           s8, -148(ra)
                  sh           tp, -4(s2)
                  lbu          s8, -47(ra)
                  lb           tp, -7(s2)
                  sb           s9, -11(s2)
                  sb           tp, -41(ra)
                  lb           sp, 235(ra) #end load_store_instr_stream_1
                  lbu          sp, -9(s2)
                  lbu          s5, 1(s2) #end load_store_instr_stream_0
                  la           a6, region_0+1561 #start load_store_instr_stream_0
                  la           t6, region_1+967 #start load_store_instr_stream_1
                  sb           s6, -12(a6)
                  sh           gp, -9(a6)
                  sb           t2, -176(t6)
                  lhu          gp, -133(t6)
                  lb           s4, 14(a6)
                  lw           t5, 249(t6)
                  lb           s3, 115(t6)
                  lb           t1, -224(t6)
                  sd           t4, 15(a6)
                  lbu          a3, 247(t6) #end load_store_instr_stream_1
                  lhu          tp, -1(a6)
                  sb           s9, 14(a6) #end load_store_instr_stream_0
                  la           sp, region_0+1788 #start riscv_load_store_hazard_instr_stream_9
                  lhu          a3, 158(sp)
                  sb           s0, -219(sp)
                  lhu          a4, -168(sp)
                  sb           t1, 97(sp)
                  lbu          t4, 97(sp)
                  sh           a4, 208(sp)
                  sb           s0, 161(sp)
                  ori          t3, s2, 9
                  sb           t3, -21(sp)
                  lhu          s1, -20(sp)
                  lh           ra, 126(sp)
                  lhu          t6, 134(sp)
                  lb           t2, 47(sp)
                  lh           a7, -134(sp)
                  sb           s10, -134(sp)
                  lb           zero, 1(sp)
                  sb           s9, -15(sp) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_0+369 #start load_store_instr_stream_1
                  la           t3, region_0+16 #start load_store_instr_stream_4
                  la           t1, region_0+1773 #start load_store_instr_stream_0
                  la           t6, region_0+1533 #start load_store_instr_stream_3
                  lb           s3, 14(t1)
                  la           a4, region_0+1694 #start load_store_instr_stream_2
                  lh           s1, 209(t6)
                  lh           s11, 1(t1)
                  lhu          t2, 154(a4)
                  lb           a2, -11(sp)
                  lb           a7, -693(a4)
                  lb           t5, -13(t1)
                  lb           s0, -120(t6)
                  sb           s4, 5(t1)
                  sw           sp, -9(t1)
                  sb           a2, 36(t6)
                  lb           s9, -1047(a4)
                  lhu          s2, 101(t6)
                  sb           t5, 16(sp)
                  sb           s3, -14(t1)
                  sb           s10, 120(t3)
                  sb           a2, 48(sp)
                  lb           tp, -11(t3)
                  lb           s0, -6(sp)
                  lb           t2, -2(t1)
                  lbu          ra, 25(t3)
                  lhu          s10, -65(t6)
                  lwu          s5, -9(sp)
                  sb           s8, 175(t3)
                  sh           s5, 32(t3)
                  lb           s6, 4(t1)
                  lbu          s0, -60(sp) #end load_store_instr_stream_1
                  lh           s2, -1538(a4)
                  lbu          s8, -503(a4)
                  lb           s4, -3(t1)
                  lb           s2, -1347(a4) #end load_store_instr_stream_2
                  lb           s2, 210(t3)
                  lh           s0, -63(t6) #end load_store_instr_stream_3
                  lb           t4, 161(t3) #end load_store_instr_stream_4
                  lbu          ra, -14(t1) #end load_store_instr_stream_0
                  la           s6, region_1+1878 #start riscv_hazard_instr_stream_4
                  lbu          gp, -13(s6)
                  .4byte 0x00100073 # ebreak
                  lb           sp, -11(s6)
                  sraiw        tp, sp, 0
                  lb           t2, -16(s6)
                  lb           t2, -2(s6)
                  c.srai       a4, 11
                  divw         zero, gp, gp
                  lhu          a4, -8(s6)
                  sw           gp, 6(s6)
                  sb           a4, -11(s6)
                  lbu          sp, -6(s6)
                  c.addi       a4, -1
                  csrrc        zero, 0x340, a4
                  csrrsi       zero, 0x340, 0
                  c.addw       a4, a4
                  c.addi       sp, 3
                  lh           zero, -6(s6)
                  sh           gp, 16(s6)
                  csrrwi       t2, 0x340, 17
                  sb           a4, 1(s6)
                  lbu          zero, 16(s6)
                  lb           zero, 14(s6)
                  lh           sp, 4(s6)
                  lh           gp, -4(s6)
                  lb           sp, -15(s6)
                  lb           t2, -12(s6)
                  c.slli       sp, 24
                  lbu          tp, -6(s6)
                  sb           gp, 4(s6)
                  sb           tp, -1(s6) #end riscv_hazard_instr_stream_4
                  la           sp, region_1+1094 #start riscv_load_store_rand_instr_stream_2
                  srliw        t6, a4, 28
                  c.and        a1, a4
                  c.ebreak;c.nop;
                  lh           tp, 10(sp)
                  sb           s3, 11(sp)
                  sh           t5, 0(sp)
                  lhu          tp, -6(sp)
                  lb           t5, -8(sp)
                  slli         s0, a0, 62
                  sllw         s11, s6, t2
                  xori         s0, t4, -954
                  add          a2, ra, gp
                  lbu          t1, -13(sp)
                  auipc        s6, 442070
                  subw         s5, a4, s11
                  lb           s4, 3(sp)
                  sltu         s8, gp, s3
                  lh           t2, -8(sp)
                  divw         t6, gp, a4
                  lhu          t3, -8(sp)
                  lbu          zero, 7(sp)
                  csrrc        t3, 0x340, tp
                  csrrci       t1, 0x340, 24
                  srl          t1, a0, a7
                  sh           s6, 8(sp)
                  csrrw        s1, 0x340, s5
                  slli         s9, s9, 5
                  csrrc        s1, 0x340, gp
                  c.xor        a3, a1
                  ld           t5, 10(sp)
                  sb           gp, -15(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t3, region_1+588 #start riscv_load_store_hazard_instr_stream_0
                  sw           t1, 1240(t3)
                  lh           s4, 1240(t3)
                  slti         a4, s1, -1043
                  lhu          s5, 1240(t3)
                  lb           t2, 1240(t3)
                  lbu          a6, -271(t3)
                  sb           a1, -271(t3)
                  sb           a7, -271(t3)
                  lh           gp, 692(t3)
                  sd           s3, 692(t3)
                  sd           a7, 692(t3)
                  sw           t2, 692(t3)
                  lbu          s10, -387(t3)
                  sh           t4, 828(t3)
                  sb           s6, 89(t3)
                  lb           a6, 89(t3)
                  sd           s0, -420(t3)
                  lbu          zero, 1275(t3)
                  sb           a7, 1275(t3) #end riscv_load_store_hazard_instr_stream_0
                  la           s6, region_0+1790 #start riscv_load_store_hazard_instr_stream_1
                  lb           t1, 9(s6)
                  lbu          sp, 9(s6)
                  sb           t2, 9(s6)
                  sh           s11, 14(s6)
                  lbu          s11, 14(s6)
                  sh           s9, 14(s6)
                  divw         s0, s1, a2
                  lb           t5, 14(s6)
                  subw         s4, s2, t3
                  c.addi16sp   sp, 496
                  lhu          a4, -6(s6)
                  lwu          s2, -6(s6)
                  lhu          a7, -6(s6)
                  sd           a1, -6(s6)
                  lwu          s11, -6(s6)
                  sb           a3, -6(s6)
                  lbu          s5, -15(s6)
                  lb           t5, -15(s6)
                  sb           tp, -15(s6)
                  sw           s10, -6(s6)
                  sw           a6, -6(s6)
                  lb           s4, 9(s6)
                  sb           t4, 15(s6) #end riscv_load_store_hazard_instr_stream_1
                  la           gp, region_0+873 #start riscv_hazard_instr_stream_15
                  andi         zero, ra, -1536
                  csrrw        zero, 0x340, t0
                  div          zero, s1, s1
                  sltu         a2, t0, t0
                  auipc        t0, 95872
                  sb           a1, -15(gp)
                  lb           zero, 8(gp)
                  lb           a2, -10(gp)
                  sh           a1, 9(gp)
                  sw           zero, 3(gp)
                  lb           a2, 9(gp)
                  lbu          s1, 10(gp)
                  fence.i
                  div          ra, a2, t0
                  csrrwi       ra, 0x340, 27
                  c.mv         a1, t0
                  slti         s1, zero, -149
                  sh           s1, 13(gp)
                  c.li         a2, 6
                  lh           a2, 1(gp)
                  lhu          t0, -1(gp)
                  mulw         a1, a1, s1
                  mul          a1, s1, s1
                  lb           s1, 16(gp)
                  lb           zero, -7(gp)
                  c.and        a1, s1
                  slt          a2, s1, s1
                  sb           a2, 3(gp)
                  fence.i
                  csrrsi       a1, 0x340, 17
                  lhu          a2, -1(gp)
                  lb           t0, -6(gp)
                  sh           ra, -1(gp)
                  addiw        ra, ra, -1522
                  xori         zero, t0, -181
                  srliw        ra, zero, 14
                  sraw         a1, a2, s1
                  sltu         s1, s1, s1
                  sw           s1, 15(gp)
                  lhu          s1, 13(gp)
                  srliw        t0, t0, 19
                  sh           t0, -11(gp) #end riscv_hazard_instr_stream_15
sub_4_30:         jal          t1, 8f
0:                c.j          2f
1:                c.j          15f
2:                jal          a3, 12f
3:                jal          t3, 5f
4:                jal          sp, 13f
5:                jal          ra, 4b
6:                jal          ra, 14f
7:                c.j          0b
8:                c.j          6b
9:                c.j          1b
10:               c.j          3b
11:               c.j          18f
12:               jal          ra, 16f
13:               c.j          7b
14:               jal          gp, 11b
15:               jal          s10, 17f
16:               jal          ra, 20f
17:               jal          s5, 19f
18:               c.j          9b
19:               c.j          10b
20:               c.srai       a4, 10
                  la           t2, region_0+1921 #start riscv_load_store_hazard_instr_stream_14
                  sb           s11, -1053(t2)
                  lh           s0, -1155(t2)
                  sb           tp, -1155(t2)
                  lb           s1, -1155(t2)
                  lbu          s2, -1469(t2)
                  sb           a3, -963(t2)
                  lbu          a6, -1351(t2)
                  sb           a4, -1029(t2)
                  slti         a6, t6, -1203
                  lb           gp, -1390(t2)
                  lwu          a1, -1305(t2) #end riscv_load_store_hazard_instr_stream_14
                  la           s9, region_1+340 #start riscv_load_store_rand_instr_stream_0
                  sb           s8, 5(s9)
                  lbu          zero, 15(s9)
                  mulw         a6, s7, s6
                  lb           a1, 13(s9)
                  lbu          a3, 35(s9)
                  srl          t5, zero, t3
                  add          a1, t5, s10
                  fence.i
                  c.mv         t4, a5
                  mulw         a4, a1, a4
                  lb           a7, -61(s9)
                  slt          s0, s7, a3
                  c.ebreak;c.nop;
                  lhu          s6, -6(s9)
                  c.nop
                  csrrsi       t1, 0x340, 15
                  divw         gp, t6, a7
                  c.lui        tp, 20
                  nop
                  sltiu        a7, a2, -1343
                  sh           ra, -62(s9)
                  slt          tp, t4, a3
                  xor          a6, s4, s6
                  and          s3, t0, a5
                  divw         s4, t2, s5
                  c.addi16sp   sp, 64
                  mul          s8, a5, s8
                  lh           t3, 62(s9)
                  mul          s4, ra, s9
                  mulhu        t2, t0, t6
                  sb           t4, 22(s9)
                  c.addi16sp   sp, 496
                  lb           s5, -33(s9)
                  sh           a0, -58(s9)
                  lb           s0, 3(s9)
                  lb           s1, -16(s9)
                  divu         s4, s1, s7
                  sb           t3, 5(s9)
                  lb           a3, -59(s9)
                  lb           t2, 17(s9) #end riscv_load_store_rand_instr_stream_0
sub_4_19:         jal          t1, 22f
0:                jal          ra, 11f
1:                jal          ra, 8f
2:                jal          gp, 4f
3:                c.j          19f
4:                jal          ra, 9f
5:                jal          s11, 24f
6:                c.j          23f
7:                jal          ra, 16f
8:                c.j          12f
9:                c.j          0b
10:               c.j          6b
11:               c.j          18f
12:               jal          ra, 10b
13:               c.j          14f
14:               jal          ra, 5b
15:               jal          ra, 21f
16:               jal          ra, 2b
17:               c.j          7b
18:               c.j          13b
19:               jal          t1, 17b
20:               c.j          1b
21:               c.j          20b
22:               jal          ra, 15b
23:               jal          t1, 3b
24:               slliw        gp, t3, 23
                  la           gp, region_0+973 #start riscv_hazard_instr_stream_6
                  addi         s0, s0, -1086
                  xor          s2, s0, s2
                  c.addiw      s0, 14
                  srlw         a3, a3, s2
                  sh           t4, 3(gp)
                  srlw         zero, a1, a1
                  lh           a1, -13(gp)
                  c.srli       s0, 30
                  remw         s0, a1, a3
                  lhu          s0, -1(gp)
                  sb           s2, -16(gp)
                  c.srli       s0, 1
                  ori          a3, s0, 1279
                  lbu          zero, -2(gp)
                  lbu          s2, -8(gp)
                  lb           s2, 4(gp)
                  lw           a1, -5(gp)
                  divu         t4, s0, a1
                  lb           zero, -6(gp)
                  lb           a1, 16(gp)
                  c.lui        s2, 15
                  lb           a1, 14(gp)
                  c.or         a3, s0
                  slliw        t4, a1, 6
                  lbu          a1, 7(gp) #end riscv_hazard_instr_stream_6
                  la           s6, region_1+1595 #start load_store_instr_stream_1
                  sb           s8, -37(s6)
                  la           s8, region_1+0 #start load_store_instr_stream_0
                  la           a2, region_1+1607 #start load_store_instr_stream_2
                  lbu          a4, -4(a2)
                  sb           s1, 14(s8)
                  lb           s11, -15(a2)
                  lh           t4, -1(s6)
                  lb           s5, 3(s8)
                  lbu          s9, 46(s6)
                  lb           sp, 15(s8)
                  lh           s5, 14(s8)
                  lbu          sp, 54(s6)
                  lb           tp, 0(a2)
                  lb           a4, -26(s6)
                  lbu          t4, -16(a2)
                  lhu          s9, 8(s8)
                  sb           s0, 1(s8)
                  sh           t2, -37(s6)
                  lbu          gp, -16(a2)
                  lb           s9, -8(s6)
                  sh           t3, 12(s8)
                  sh           t4, 35(s6)
                  lhu          a3, 2(s8)
                  lbu          s1, 17(s6)
                  lbu          s1, -14(a2)
                  lb           a3, 41(s6) #end load_store_instr_stream_1
                  sb           sp, 14(s8)
                  lb           t5, 11(a2) #end load_store_instr_stream_2
                  sb           s11, 14(s8) #end load_store_instr_stream_0
                  la           sp, region_0+1870 #start riscv_load_store_rand_instr_stream_11
                  csrrc        gp, 0x340, s5
                  lbu          t6, -583(sp)
                  addw         s3, a2, t5
                  c.nop
                  lb           s8, -745(sp)
                  lhu          a7, -1824(sp)
                  addi         t3, t1, -236
                  srai         zero, t5, 46
                  lb           t1, 9(sp)
                  remuw        gp, gp, a7
                  csrrci       s0, 0x340, 4
                  slt          s6, s4, s10
                  sh           a0, -1490(sp)
                  slti         zero, sp, -736
                  divuw        tp, t4, t4
                  andi         t1, s0, 1254
                  sh           ra, -506(sp)
                  lb           zero, -297(sp)
                  and          a6, a1, gp
                  c.or         a2, a1
                  sd           t6, -910(sp)
                  c.xor        s0, a2
                  sraw         tp, a2, s0
                  sraiw        a3, s2, 21
                  lb           zero, -1733(sp)
                  c.and        a1, a0
                  ori          t3, a5, 385
                  sb           s5, -1848(sp)
                  lb           t4, -515(sp)
                  or           t6, t1, s11
                  sub          a3, t2, s4
                  lh           s6, -796(sp)
                  sh           tp, -834(sp)
                  csrrw        t3, 0x340, a4
                  add          tp, s7, s5
                  nop
                  c.ebreak;c.nop;
                  lb           tp, -577(sp) #end riscv_load_store_rand_instr_stream_11
                  addi         a2, zero, 10 #init loop 1 counter
                  sltiu        s6, a1, -1736
                  c.add        t2, s2
                  addi         zero, zero, 0 #init loop 1 limit
sub_4_73_1_t:     addiw        s8, s9, 1037
                  addi         a2, a2, -2 #update loop 1 counter
                  divw         a7, s6, s9
                  add          a7, a3, a2
                  remuw        s9, t3, s10
                  addi         s5, zero, -6 #init loop 0 counter
                  addi         a1, zero, -20 #init loop 0 limit
                  c.srai       s0, 15
sub_4_73_0_t:     c.subw       s1, a1
                  sub          s11, t6, zero
                  addi         s5, s5, -1 #update loop 0 counter
                  c.slli       s8, 28
                  bge          s5, a1, sub_4_73_0_t #branch for loop 0
                  c.beqz       a2, sub_4_73_1_t #branch for loop 1
                  c.addiw      s4, 15
                  addi         a4, zero, 10 #init loop 0 counter
                  csrrwi       s2, 0x340, 1
                  srliw        s5, s4, 4
                  divu         t0, t1, t1
                  c.andi       a2, 4
                  c.addi       ra, -1
                  mul          s4, t1, gp
                  csrrci       t4, 0x340, 26
                  sll          s2, tp, s9
                  fence.i
                  mulw         s11, s6, t4
                  addiw        s11, s7, -1058
                  c.add        s4, t2
                  fence
                  mulw         a3, zero, s10
                  nop
                  c.or         a1, a5
                  c.mv         t2, a6
                  mulhu        s0, ra, s4
                  addi         zero, zero, 0 #init loop 0 limit
                  srl          s3, ra, t1
sub_4_68_0_t:     slti         t1, s3, 673
                  c.srli       s0, 30
                  addi         a4, a4, -10 #update loop 0 counter
                  c.mv         t4, s4
                  c.bnez       a4, sub_4_68_0_t #branch for loop 0
                  csrrw        s9, 0x340, s11
                  addi         a2, zero, -8 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
                  .4byte 0x00100073 # ebreak
                  auipc        a1, 226424
sub_4_67_1_t:     slt          t6, a7, a6
                  addi         a2, a2, 8 #update loop 1 counter
                  mul          a3, a4, a5
                  mulh         t0, s3, t3
                  addi         t3, zero, -4 #init loop 0 counter
                  sllw         sp, zero, a5
                  addi         gp, zero, 8 #init loop 0 limit
                  xori         s4, s1, -1479
                  .4byte 0x00100073 # ebreak
                  addiw        t4, tp, 1914
sub_4_67_0_t:     slt          tp, t5, t2
                  c.addw       a4, a4
                  addi         t3, t3, 4 #update loop 0 counter
                  bltu         t3, gp, sub_4_67_0_t #branch for loop 0
                  srli         t0, s4, 34
                  srl          sp, t0, sp
                  c.beqz       a2, sub_4_67_1_t #branch for loop 1
                  mul          sp, t5, a4
                  addi         s0, zero, -5 #init loop 0 counter
                  c.lui        t6, 27
                  sllw         s4, s2, ra
                  srliw        s10, s6, 24
                  c.lui        a1, 20
                  fence
                  srai         gp, a6, 39
                  mulw         t0, a4, t0
                  sltu         a2, zero, zero
                  csrrsi       a4, 0x340, 0
                  c.slli       t0, 27
                  addi         zero, zero, 0 #init loop 0 limit
                  c.mv         ra, gp
                  srli         s6, a7, 6
                  c.mv         t0, t1
sub_4_65_0_t:     andi         t3, s8, 1406
                  mulhu        t4, t0, ra
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  srliw        s6, t2, 20
                  xor          s11, s1, gp
                  srli         a6, s2, 45
                  addi         s0, s0, 5 #update loop 0 counter
                  c.addiw      t2, -1
                  c.srli       s1, 9
                  sub          tp, t2, a2
                  sltu         t3, s8, a5
                  c.bnez       s0, sub_4_65_0_t #branch for loop 0
                  ori          s11, s11, -1546
                  la           t1, region_0+1808 #start riscv_hazard_instr_stream_5
                  remw         a1, sp, a4
                  c.nop
                  lbu          t5, 44(t1)
                  c.nop
                  lhu          t5, -24(t1)
                  remu         tp, t5, a4
                  srl          a4, t5, a1
                  lb           sp, -63(t1)
                  lb           a1, 30(t1)
                  c.li         sp, 24
                  c.addi4spn   a1, sp, 496
                  lh           s1, 0(t1)
                  mulhu        tp, sp, s1
                  c.xor        s1, a4
                  lb           t5, -43(t1)
                  slli         sp, s1, 50
                  c.andi       a1, 7
                  lw           tp, 60(t1)
                  lbu          a1, -35(t1)
                  xor          a1, a1, a4
                  lh           t5, -42(t1)
                  .4byte 0x00100073 # ebreak
                  sb           tp, -23(t1)
                  sb           a1, 57(t1)
                  sb           sp, -61(t1)
                  lw           tp, 20(t1)
                  and          s1, sp, t5
                  sd           a4, -8(t1)
                  c.addi16sp   sp, 32
                  lb           t5, 18(t1)
                  auipc        sp, 513711
                  nop
                  srlw         tp, a4, tp
                  sb           a1, -23(t1)
                  lhu          sp, 52(t1)
                  sh           sp, -40(t1)
                  slli         a4, s1, 47
                  c.subw       a4, s1
                  c.and        a4, a1
                  lb           tp, 38(t1)
                  lb           t5, -46(t1)
                  lb           t5, -39(t1)
                  c.addi       tp, -1
                  addiw        a4, sp, 741
                  subw         t5, a4, tp
                  sh           a1, -58(t1)
                  lui          tp, 105261
                  lbu          a4, -55(t1)
                  slliw        a4, sp, 7
                  fence
                  xori         t5, t5, -2038
                  lb           s1, -41(t1)
                  lw           sp, 12(t1)
                  c.lui        a4, 13
                  fence.i
                  lbu          t5, 41(t1) #end riscv_hazard_instr_stream_5
                  la           sp, region_0+51 #start riscv_load_store_rand_instr_stream_3
                  c.addiw      s11, 28
                  lb           t4, 228(sp)
                  sb           t6, 21(sp)
                  lbu          s5, -28(sp)
                  slt          t6, t3, tp
                  div          t3, a1, zero
                  lb           s10, -24(sp)
                  sb           s8, -40(sp)
                  c.and        a4, a5
                  c.lui        t4, 17
                  sb           a5, 211(sp)
                  lh           t2, 91(sp)
                  lh           a4, 137(sp)
                  ld           zero, 101(sp)
                  c.add        a2, t3
                  lbu          s5, 166(sp)
                  lb           s5, 182(sp)
                  lb           a2, 90(sp)
                  addiw        a6, s7, 591
                  lhu          a6, 67(sp)
                  div          a4, a1, s3
                  sb           s3, 74(sp)
                  c.xor        a1, a3
                  sub          a1, s9, sp
                  divuw        s3, zero, s7
                  csrrc        s2, 0x340, s5
                  mul          t6, t4, s11
                  slliw        zero, a4, 10
                  sb           s2, 172(sp)
                  lh           zero, 195(sp)
                  srli         t4, s2, 3
                  sra          s8, a4, s2
                  lh           s4, 183(sp)
                  ld           s9, 157(sp)
                  sb           s6, 73(sp)
                  mulhsu       t5, s0, ra
                  sh           t1, 151(sp)
                  add          ra, s0, a7
                  lb           s4, 186(sp)
                  c.lui        a6, 1
                  sb           tp, 81(sp)
                  addi         s5, s1, -560
                  divw         zero, s11, s0
                  lbu          t0, 191(sp)
                  lb           a6, 24(sp) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+1229 #start riscv_load_store_hazard_instr_stream_12
                  lbu          a1, -95(sp)
                  lh           zero, -95(sp)
                  csrrwi       a2, 0x340, 15
                  lhu          t6, -7(sp)
                  csrrci       s3, 0x340, 0
                  lbu          s4, -7(sp)
                  lbu          a7, -7(sp)
                  lhu          t5, -7(sp)
                  mulhu        t2, s10, s10
                  lhu          a6, -7(sp)
                  sb           t2, -7(sp)
                  lwu          s11, -157(sp)
                  lb           s5, 238(sp)
                  sb           s11, 238(sp)
                  sb           t1, 238(sp)
                  lb           t4, 238(sp)
                  lbu          t1, 238(sp)
                  sll          gp, s11, t0
                  addiw        t2, t5, -1399
                  c.lui        tp, 19
                  lbu          s6, 238(sp)
                  sb           a3, 238(sp)
                  lb           t0, 238(sp)
                  lbu          a4, 238(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           ra, region_0+275 #start load_store_instr_stream_1
                  lb           a2, 8(ra)
                  lw           sp, -3(ra)
                  la           s2, region_1+999 #start load_store_instr_stream_0
                  lhu          a1, -13(ra)
                  lb           tp, 7(ra)
                  sb           t3, 15(ra)
                  lb           a2, -6(ra)
                  lb           t4, 50(s2)
                  lw           t0, 49(s2)
                  lb           t3, -9(ra)
                  lhu          s0, -39(s2)
                  lbu          s8, -8(s2)
                  lwu          a4, 5(ra)
                  sb           a4, 44(s2)
                  lb           a6, -3(ra)
                  lhu          s5, -1(ra) #end load_store_instr_stream_1
                  lb           s3, 26(s2) #end load_store_instr_stream_0
                  la           sp, region_0+539 #start riscv_load_store_hazard_instr_stream_7
                  mulh         t5, a4, a6
                  lb           a1, 10(sp)
                  sb           s2, -2(sp)
                  lbu          tp, -2(sp)
                  sub          t1, s8, t6
                  lb           tp, -2(sp)
                  mul          s9, t5, s10
                  sb           s1, 4(sp)
                  lbu          t3, 4(sp)
                  sb           s11, 4(sp)
                  lbu          s4, -7(sp)
                  lhu          t3, -7(sp)
                  lbu          t6, -7(sp)
                  sw           t5, -7(sp)
                  lb           t2, -2(sp)
                  sb           s1, -2(sp)
                  lbu          s9, -2(sp)
                  lbu          t5, -3(sp)
                  sb           t6, 2(sp)
                  lbu          s6, 2(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           a3, region_1+464 #start load_store_instr_stream_4
                  la           a2, region_1+481 #start load_store_instr_stream_1
                  la           t3, region_1+1931 #start load_store_instr_stream_0
                  la           t0, region_1+1682 #start load_store_instr_stream_3
                  la           a1, region_1+1598 #start load_store_instr_stream_2
                  sb           a2, -15(a1)
                  lbu          s10, -60(a1)
                  lbu          s0, 61(a1)
                  lb           t1, -4(t3)
                  lh           t2, -20(a1)
                  lhu          a6, -5(a2)
                  lbu          sp, 92(a3)
                  lhu          s4, -8(t0)
                  sb           s3, -11(a1)
                  lh           t1, -15(t3)
                  lw           s4, -2(a1)
                  sb           s3, 14(t0)
                  lwu          s6, -136(a3)
                  sh           s1, 52(a1)
                  sb           ra, -45(a3)
                  lbu          t6, -1(t0)
                  lb           s5, -48(a1)
                  lb           gp, -16(a2)
                  lb           s1, -5(t0)
                  lh           a7, -14(t0)
                  lbu          t5, 57(a1)
                  sh           s11, 8(t0)
                  lbu          sp, -86(a3)
                  sh           gp, 3(t3)
                  lhu          zero, 24(a1) #end load_store_instr_stream_2
                  lh           sp, -1(a2)
                  lhu          t4, -158(a3)
                  sb           s1, 14(t3)
                  sb           s9, -9(t3)
                  lhu          s3, 13(a2)
                  lhu          s2, -156(a3)
                  sb           a7, 2(t0)
                  lb           s0, -4(a2) #end load_store_instr_stream_1
                  lb           s3, -148(a3) #end load_store_instr_stream_4
                  lbu          t1, -7(t0) #end load_store_instr_stream_3
                  lb           s5, -16(t3) #end load_store_instr_stream_0
sub_4_28:         jal          t1, 11f
0:                jal          ra, 13f
1:                c.j          2f
2:                jal          ra, 0b
3:                jal          t2, 14f
4:                jal          ra, 15f
5:                jal          tp, 8f
6:                c.j          1b
7:                c.j          9f
8:                jal          ra, 12f
9:                jal          ra, 3b
10:               jal          t1, 5b
11:               c.j          6b
12:               c.j          4b
13:               jal          t1, 7b
14:               c.j          10b
15:               c.j          16f
16:               c.j          17f
17:               srl          gp, s6, s7
sub_4_17:         jal          t1, 18f
0:                c.j          13f
1:                c.j          3f
2:                c.j          10f
3:                jal          ra, 2b
4:                c.j          20f
5:                c.j          9f
6:                jal          ra, 16f
7:                c.j          8f
8:                jal          t1, 15f
9:                c.j          19f
10:               c.j          11f
11:               jal          t0, 4b
12:               jal          ra, 23f
13:               jal          ra, 1b
14:               jal          ra, 5b
15:               c.j          21f
16:               c.j          7b
17:               c.j          14b
18:               c.j          22f
19:               jal          t1, 24f
20:               c.j          6b
21:               jal          ra, 12b
22:               jal          ra, 0b
23:               c.j          17b
24:               divuw        t5, s3, s11
                  la           s1, region_0+1889 #start riscv_hazard_instr_stream_11
                  sh           tp, 23(s1)
                  c.xor        a3, a3
                  c.addw       a2, a3
                  c.ebreak;c.nop;
                  or           s8, s8, a3
                  div          gp, gp, tp
                  mulw         tp, s11, a3
                  sraiw        s11, a2, 24
                  andi         a2, a2, 172
                  c.mv         a3, a3
                  lhu          gp, 101(s1)
                  lbu          a3, -80(s1)
                  auipc        s11, 570970
                  c.sub        a3, a3
                  c.andi       a3, -1
                  and          tp, a3, gp
                  c.addiw      s11, 6
                  csrrc        s11, 0x340, gp
                  sh           tp, -69(s1)
                  or           s11, a3, tp
                  lbu          a3, -198(s1)
                  sltiu        tp, s11, 610
                  sb           a2, 37(s1)
                  csrrwi       gp, 0x340, 6
                  slli         tp, gp, 63
                  csrrs        gp, 0x340, s11
                  lbu          s11, -128(s1)
                  csrrsi       a2, 0x340, 0
                  lb           tp, -238(s1)
                  sll          s11, a3, a2
                  lbu          a2, -10(s1)
                  lhu          tp, -211(s1)
                  c.slli       gp, 20
                  mulhu        a3, s8, s8
                  csrrc        a2, 0x340, s8
                  sb           a3, 44(s1) #end riscv_hazard_instr_stream_11
                  la           tp, region_1+100 #start riscv_hazard_instr_stream_0
                  sb           t4, 146(tp)
                  sb           a4, 51(tp)
                  sw           s2, 20(tp)
                  lh           t4, 66(tp)
                  slt          a4, t4, s5
                  lbu          s5, -10(tp)
                  c.ebreak;c.nop;
                  lbu          t4, 49(tp)
                  remuw        s2, t4, a6
                  mulh         s5, t4, a6
                  .4byte 0x00100073 # ebreak
                  divw         a7, t4, a4
                  lbu          a4, 105(tp)
                  subw         a6, s5, s5
                  sb           s5, 82(tp)
                  slli         a6, a7, 57
                  srliw        a7, t4, 17
                  sb           s5, 221(tp)
                  c.subw       a4, a4
                  lbu          a7, 183(tp)
                  srl          a6, a7, s2
                  sh           s5, 200(tp) #end riscv_hazard_instr_stream_0
                  addi         ra, zero, 10 #init loop 0 counter
                  sra          sp, t2, a2
                  slli         s1, s9, 34
                  slti         s5, t0, 1249
                  c.and        a1, a0
                  addw         a7, a0, t2
                  addi         t1, zero, 6 #init loop 0 limit
                  andi         tp, a7, 621
                  c.xor        s1, s0
                  remu         s0, a4, a4
                  c.addi4spn   a2, sp, 352
                  csrrc        s0, 0x340, t2
                  csrrwi       a1, 0x340, 4
sub_4_71_0_t:     ori          t6, t3, -517
                  .4byte 0x00100073 # ebreak
                  csrrw        s8, 0x340, sp
                  mulhu        s11, s4, a2
                  fence.i
                  c.add        s6, s7
                  csrrs        s10, 0x340, s11
                  sraiw        s10, tp, 18
                  c.andi       s1, 5
                  sll          t4, t5, t4
                  addi         ra, ra, -7 #update loop 0 counter
                  srli         s10, sp, 21
                  bge          ra, t1, sub_4_71_0_t #branch for loop 0
                  andi         t2, s6, 154
                  la           s10, region_1+478 #start load_store_instr_stream_2
                  sb           t4, -103(s10)
                  lbu          s0, 182(s10)
                  la           a1, region_1+1145 #start load_store_instr_stream_1
                  lbu          s5, 211(s10)
                  la           gp, region_1+157 #start load_store_instr_stream_0
                  lb           a4, 34(gp)
                  lb           sp, -54(gp)
                  lb           t6, -6(gp)
                  lbu          sp, 155(s10)
                  lhu          a2, 121(a1)
                  lb           sp, 235(s10)
                  sw           s6, -2(s10)
                  sb           sp, -110(a1)
                  lbu          t3, -42(gp)
                  lbu          t0, 120(a1)
                  sh           sp, 15(gp)
                  sh           t3, 94(s10)
                  sb           a0, 60(gp)
                  lbu          s4, -120(s10)
                  lb           s4, 50(gp)
                  lb           ra, 14(a1)
                  lbu          t6, 111(s10) #end load_store_instr_stream_2
                  sb           s5, -202(a1) #end load_store_instr_stream_1
                  lbu          s0, 58(gp) #end load_store_instr_stream_0
                  la           a6, region_0+1065 #start load_store_instr_stream_1
                  lh           a7, -31(a6)
                  la           t2, region_1+1805 #start load_store_instr_stream_0
                  sb           s2, -156(a6)
                  lb           a1, -44(t2)
                  lbu          tp, 64(a6)
                  lbu          a4, -58(a6)
                  lbu          t0, -64(t2)
                  sb           gp, -186(t2)
                  sb           s11, 234(a6)
                  sb           s3, 101(a6)
                  lw           a4, -205(t2)
                  lb           a3, 32(a6)
                  sb           a2, -132(a6)
                  lb           sp, -202(a6) #end load_store_instr_stream_1
                  lb           t4, 6(t2) #end load_store_instr_stream_0
                  addi         a2, zero, -6 #init loop 0 counter
                  c.add        t2, a2
                  c.li         s10, -1
                  slli         a7, a6, 2
                  addiw        t3, sp, -1198
                  auipc        t1, 232994
                  c.xor        a1, s0
                  addi         zero, zero, 0 #init loop 0 limit
                  c.addi       a1, -1
sub_4_66_0_t:     mulw         s5, t2, a1
                  addi         a2, a2, 6 #update loop 0 counter
                  c.or         a3, s1
                  srliw        tp, a4, 23
                  nop
                  sraw         t6, s9, s7
                  ori          s1, t6, -525
                  addiw        t1, a0, -1767
                  addw         s11, s2, s4
                  c.addiw      s6, 2
                  c.bnez       a2, sub_4_66_0_t #branch for loop 0
                  slli         s0, s5, 5
sub_4_29:         jal          t1, 8f
0:                c.j          7f
1:                jal          t1, 0b
2:                c.j          24f
3:                jal          tp, 2b
4:                jal          ra, 13f
5:                c.j          22f
6:                c.j          3b
7:                c.j          14f
8:                c.j          18f
9:                c.j          12f
10:               c.j          15f
11:               jal          ra, 19f
12:               c.j          23f
13:               jal          t1, 25f
14:               jal          ra, 10b
15:               jal          ra, 6b
16:               jal          ra, 11b
17:               jal          s0, 5b
18:               jal          ra, 17b
19:               c.j          1b
20:               c.j          16b
21:               c.j          4b
22:               jal          ra, 9b
23:               c.j          20b
24:               c.j          21b
25:               c.add        ra, s0
                  addi         a3, zero, 9 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
                  c.lui        s3, 8
sub_4_75_1_t:     sub          gp, a6, s3
                  c.srai       s0, 1
                  addi         a3, a3, -9 #update loop 1 counter
                  addi         t1, zero, -7 #init loop 0 counter
                  addi         s1, zero, 2 #init loop 0 limit
                  c.or         s0, a0
sub_4_75_0_t:     c.li         s3, 4
                  addi         t1, t1, 8 #update loop 0 counter
                  addiw        t3, a3, -608
                  bltu         t1, s1, sub_4_75_0_t #branch for loop 0
                  c.bnez       a3, sub_4_75_1_t #branch for loop 1
                  c.addi4spn   a1, sp, 352
                  div          a1, s8, a4
                  srlw         t1, s0, t0
                  remuw        s1, s0, s6
                  or           s11, s4, t4
                  fence.i
                  remw         s6, t3, t6
                  sra          s6, t4, a4
                  srli         t4, t6, 22
                  remw         s0, a5, a0
                  srl          s5, a4, ra
                  c.andi       s1, 20
                  divuw        zero, ra, s10
                  c.mv         t5, a4
                  andi         ra, s2, -453
                  c.bnez       a2, 18f
                  subw         s4, s8, s2
                  divw         t2, a3, a3
                  c.and        s0, a1
18:               or           t0, t4, s6
                  slliw        s3, a5, 15
                  slti         t0, gp, -231
                  c.addw       s0, a5
                  slliw        a1, t5, 2
                  c.srli       a3, 26
                  rem          s2, t6, gp
                  or           a4, s2, t2
                  sraiw        t2, t0, 11
                  nop
                  c.srai       a2, 13
                  bge          s11, s7, 40f
                  sltu         t1, a3, a2
                  ori          gp, t0, -1858
                  srli         a3, s1, 36
                  sllw         s5, sp, a3
                  sraiw        a2, tp, 19
                  divw         s9, s5, s5
                  andi         s3, tp, -586
                  c.andi       a4, 21
                  addw         gp, t0, s0
                  sltiu        s3, tp, -1502
40:               divw         tp, s1, a0
                  c.addi16sp   sp, 208
                  c.subw       a3, a5
                  c.addi       s2, 3
                  mul          s10, s10, t3
                  c.addi16sp   sp, -16
                  sra          s11, s8, s8
                  divu         t5, s0, s11
                  c.or         s0, s1
                  mulhu        a2, t0, a1
                  div          s2, t4, gp
                  mulh         a1, a3, a4
                  sra          ra, s0, s0
                  addiw        s10, a1, -1486
                  c.andi       a2, -1
                  .4byte 0x00100073 # ebreak
                  c.beqz       s1, 68f
                  c.addi16sp   sp, 224
                  sub          s11, s7, s7
                  addw         s2, s10, s5
                  csrrwi       a4, 0x340, 25
                  add          tp, gp, s6
                  mulhsu       s8, a2, zero
                  c.beqz       s1, 73f
                  remw         a2, t0, zero
                  slliw        s11, a6, 5
                  csrrc        s6, 0x340, a0
                  c.slli       a6, 3
68:               divu         t0, s7, s10
                  divw         t2, a3, a6
                  c.addiw      s9, -1
                  addw         t5, t2, a5
                  sltiu        t3, a1, -1438
73:               csrrwi       t5, 0x340, 19
                  lui          t2, 384995
                  srlw         a3, s7, zero
                  srlw         a7, s6, t2
                  sltu         s6, t3, t6
                  srli         s6, s9, 56
                  c.addiw      s11, -1
                  slliw        a3, s7, 18
                  subw         s6, s9, t3
                  slti         zero, t1, -853
                  and          tp, sp, ra
                  c.beqz       a1, 95f
                  slli         a4, s0, 33
                  add          t1, s6, t0
                  c.addiw      t3, 26
                  csrrci       sp, 0x340, 0
                  andi         s2, s9, 445
                  remw         t0, ra, tp
                  remw         s1, tp, s10
                  rem          t2, t2, sp
                  .4byte 0x00100073 # ebreak
                  c.srli       a2, 9
95:               sra          s10, gp, s0
                  bgeu         tp, zero, 110f
                  addw         t2, a5, s10
                  sub          a4, gp, s0
                  nop
                  csrrc        tp, 0x340, a2
                  srlw         t5, t4, ra
                  blt          t3, t6, 116f
                  sra          a3, s11, s8
                  divu         t1, zero, t4
                  ori          s8, s11, 427
                  mulh         s1, s8, t3
                  csrrc        a7, 0x340, s10
                  addiw        s11, t6, 438
                  c.xor        a1, a2
110:              remw         t4, s1, ra
                  srl          s5, t2, s2
                  beq          a7, s4, 127f
                  sllw         t5, gp, tp
                  sll          s2, t3, t3
                  slti         t2, zero, -546
116:              c.mv         s3, a0
                  sll          t0, a6, t5
                  c.subw       a2, s0
                  sll          s11, s1, t1
                  c.or         a1, a1
                  c.mv         a1, a6
                  c.andi       s0, 21
                  c.or         a3, a5
                  c.and        s1, a3
                  remuw        t0, zero, t6
                  csrrwi       t5, 0x340, 26
127:              sraw         t1, tp, s8
                  ori          gp, s4, 586
                  mulw         t1, t5, s3
                  addiw        s9, t0, -1223
                  divw         s4, s10, s2
                  c.srai       a4, 2
                  sraw         s11, a4, zero
                  addi         a3, tp, 710
                  mulw         a2, t6, a1
                  c.bnez       a4, 153f
                  addw         s5, t0, s2
                  srai         a2, s1, 20
                  xori         a2, ra, 113
                  fence.i
                  subw         zero, ra, s0
                  remw         s0, t5, s10
                  xori         s1, s5, -590
                  csrrs        s0, 0x340, a3
                  csrrwi       a4, 0x340, 18
                  divw         t2, s0, a7
                  sllw         t6, s2, gp
                  auipc        s10, 861696
                  c.and        s1, a1
                  srlw         ra, s7, a0
                  c.andi       a1, -1
                  c.and        a3, a1
153:              bge          zero, t6, 171f
                  bge          s2, s9, 172f
                  divuw        s11, a7, zero
                  subw         s4, a7, a2
                  c.or         a3, a0
                  srlw         a3, t0, a7
                  add          t5, a2, s1
                  sllw         ra, s5, s9
                  xori         t2, s2, 1176
                  c.add        ra, t4
                  beq          a0, t3, 178f
                  c.srli       a2, 10
                  c.addi       s1, -1
                  or           a6, a7, ra
                  c.lui        s2, 3
                  fence.i
                  c.addiw      s10, -1
                  csrrci       a4, 0x340, 20
171:              csrrwi       a3, 0x340, 28
172:              .4byte 0x00100073 # ebreak
                  addi         gp, s9, 1549
                  sraw         tp, t3, s3
                  divuw        t0, tp, gp
                  sra          t5, s2, s11
                  c.srai       s1, 2
178:              divw         a3, s1, tp
                  c.subw       s1, a1
                  slliw        a3, s6, 17
                  c.and        s1, a1
                  andi         sp, t0, 869
                  c.addi       a7, 20
                  c.srli       a3, 3
                  srli         s1, sp, 24
                  c.sub        a1, a5
                  csrrs        a6, 0x340, gp
                  c.li         t1, -1
                  sll          s1, t1, s10
                  slti         s8, t2, 1970
                  mulhsu       s4, s2, a4
                  divw         gp, s7, t5
                  csrrw        zero, 0x340, a1
                  csrrci       t5, 0x340, 0
                  sll          a4, s11, s11
                  c.srai       a1, 6
                  c.and        a1, a1
                  remw         tp, tp, s9
                  rem          a1, s4, s8
                  bne          s9, s0, 204f
                  rem          gp, a5, s6
                  c.addi4spn   s0, sp, 560
                  mulhsu       t0, a4, zero
204:              sltu         s11, s8, a6
                  nop
                  .4byte 0x00100073 # ebreak
                  auipc        t4, 479187
                  slt          s3, t0, a5
                  blt          a0, s11, 226f
                  sltu         a4, s8, s10
                  c.subw       s0, s1
                  c.addi       tp, -1
                  csrrw        s2, 0x340, zero
                  c.addi       s6, 25
                  c.mv         s2, s0
                  c.lui        s4, 1
                  remu         a4, a6, a6
                  csrrsi       a2, 0x340, 26
                  c.sub        s0, s1
                  nop
                  beq          gp, t4, 235f
                  srlw         a4, s7, a1
                  c.addw       a3, s0
                  mulhu        sp, s2, s7
                  sltu         ra, ra, s9
226:              mulh         s4, t1, a6
                  sra          a3, s3, s4
                  bltu         t3, a0, 247f
                  blt          a2, t6, 238f
                  bltu         a0, a1, 250f
                  srliw        t4, t2, 11
                  addiw        ra, s5, -601
                  remw         t3, s5, gp
                  fence
235:              c.xor        a2, s1
                  sllw         a1, zero, a2
                  blt          s6, s0, 242f
238:              srai         t2, a5, 48
                  xori         a2, s10, 1332
                  c.addw       a3, a0
                  c.srai       a1, 15
242:              bge          sp, s6, 261f
                  .4byte 0x00100073 # ebreak
                  or           s10, s9, sp
                  subw         s4, t0, s8
                  slliw        s8, a5, 14
247:              bge          s2, t3, 255f
                  bne          a3, t1, 255f
                  c.add        t2, s1
250:              mulw         s8, s11, s10
                  and          a7, gp, s10
                  c.add        tp, a6
                  c.srli       s0, 3
                  c.addw       a4, a0
255:              mul          s0, s5, a6
                  rem          s9, t4, s9
                  c.nop
                  remuw        sp, t2, s4
                  addw         t1, ra, s10
                  subw         s5, a5, s0
261:              auipc        a6, 136862
                  c.srli       a3, 25
                  divuw        a7, t4, t0
                  c.addi4spn   a2, sp, 976
                  sll          t6, s10, s5
                  and          gp, s11, a0
                  add          s10, a2, ra
                  c.andi       a4, -1
                  c.li         s2, 16
                  mulh         t6, a6, s11
                  .4byte 0x00100073 # ebreak
                  csrrwi       a3, 0x340, 16
                  xori         s6, t6, -1792
                  c.add        s10, s7
                  nop
                  bltu         t6, a1, 292f
                  c.beqz       a4, 280f
                  c.addi4spn   a3, sp, 368
                  sra          a2, zero, t1
280:              auipc        ra, 898645
                  ori          a2, a4, 824
                  c.addi4spn   a4, sp, 336
                  andi         s4, t4, 85
                  sltu         t6, a0, t0
                  subw         a1, s6, a0
                  slt          t4, t2, s2
                  addi         s0, t5, 1232
                  rem          t3, a5, a3
                  slti         t2, s10, -1878
                  c.li         a4, 2
                  fence
292:              mulhu        zero, t3, t1
                  remu         a4, s5, s2
                  mulhu        a1, tp, t4
                  c.xor        a1, a1
                  slt          gp, a0, s8
                  csrrs        sp, 0x340, a4
                  mul          s10, t3, gp
                  xor          t4, sp, s6
                  slti         sp, tp, -1772
                  srlw         a1, t3, s7
                  sllw         t5, s1, s2
                  csrrc        s10, 0x340, s0
                  c.addi4spn   a1, sp, 32
                  c.addiw      s3, -1
                  c.beqz       s0, 324f
                  divw         t3, tp, s2
                  bne          t1, s10, 327f
                  andi         a7, a2, -99
                  c.addi16sp   sp, -16
                  c.lui        t6, 28
                  c.addiw      t1, 6
                  csrrc        t6, 0x340, s11
                  xori         t1, a4, -1543
                  c.srli       a1, 31
                  div          s11, t4, a0
                  c.bnez       a3, 319f
                  fence
319:              mul          tp, ra, t0
                  c.xor        s0, a3
                  sll          a4, a7, s6
                  srlw         sp, s1, a6
                  sltiu        t5, s10, 1676
324:              c.add        s2, s7
                  bge          s8, s6, 330f
                  sub          s9, a3, s8
327:              remu         t4, s5, s11
                  csrrs        s3, 0x340, tp
                  or           s6, t5, s3
330:              divw         sp, t5, a0
                  sub          s5, a1, a6
                  srlw         a1, s0, t6
                  divu         s0, s8, s5
                  .4byte 0x00100073 # ebreak
                  c.slli       t6, 14
                  c.srai       s0, 1
                  ori          s6, ra, -1509
                  nop
                  c.li         a2, -1
                  c.addi16sp   sp, 448
                  mulhsu       a6, tp, s4
                  srliw        a7, t0, 28
                  c.srai       a2, 3
                  andi         sp, s3, 2009
                  div          t6, a7, a4
                  ori          s2, s0, -1084
                  c.addiw      a1, -1
                  srli         ra, s4, 53
                  sll          s2, s11, a0
                  c.addiw      t3, -1
                  ori          a6, t0, -1142
                  c.andi       a4, -1
                  c.and        a1, a3
                  srli         a6, s6, 50
                  srai         gp, ra, 21
                  slti         sp, sp, -1307
                  sra          s3, a7, t0
                  csrrci       ra, 0x340, 0
                  c.andi       a1, -1
                  c.srai       a4, 25
                  bne          a2, s8, 372f
                  fence.i
                  mulhsu       s11, s0, s10
                  auipc        ra, 332540
                  c.srai       a3, 3
                  fence.i
                  remu         s6, s11, s4
                  sll          t6, s2, t6
                  auipc        s1, 855891
                  add          a3, a0, a2
                  bltu         a2, a6, 388f
372:              srli         sp, s10, 24
                  c.addiw      s3, -1
                  andi         s6, zero, -68
                  and          a4, s2, a1
                  slliw        s8, sp, 21
                  mulw         t0, a7, t2
                  sraiw        s6, zero, 22
                  sllw         a6, t4, s4
                  c.add        s1, s8
                  c.andi       a1, 31
                  sra          s4, tp, a1
                  slt          t5, s5, s9
                  divw         t5, sp, a3
                  c.lui        s6, 6
                  divuw        s9, a1, a5
                  ori          t3, a3, 1078
388:              srli         s4, s10, 63
                  or           s1, a4, a6
                  bltu         s4, s0, 404f
                  c.andi       a3, 30
                  c.bnez       a1, 407f
                  srai         s5, t5, 14
                  fence
                  lui          t5, 193193
                  sltiu        t4, a0, 1387
                  fence
                  sra          s8, a6, a7
                  c.andi       a4, 16
                  sub          zero, gp, s10
                  bne          t2, s1, 418f
                  mulhsu       t2, t4, t5
                  c.li         t4, -1
404:              c.slli       s4, 25
                  nop
                  bge          a1, s10, 425f
407:              xori         s5, s6, -111
                  c.ebreak;c.nop;
                  addi         s11, zero, -859
                  addiw        s3, s3, -637
                  remu         s8, zero, s8
                  sltu         zero, s3, gp
                  addiw        a7, t1, -253
                  c.and        a4, a2
                  slliw        sp, s3, 14
                  ori          s6, t0, 1595
                  lui          gp, 101167
418:              csrrw        t0, 0x340, a5
                  .4byte 0x00100073 # ebreak
                  c.slli       ra, 13
                  ori          s11, t4, 1561
                  sltu         ra, s6, a3
                  mulhu        t5, s6, t6
                  sllw         zero, t1, s4
425:              blt          ra, a7, 441f
                  csrrw        t0, 0x340, a6
                  c.mv         gp, a2
                  fence
                  c.addi16sp   sp, -16
                  slliw        s3, t3, 19
                  csrrs        s4, 0x340, a3
                  c.bnez       a4, 451f
                  mulhu        t4, a7, t0
                  xori         a2, t0, 634
                  srai         t1, t6, 49
                  srai         s2, s3, 11
                  c.srli       s0, 3
                  c.lui        a4, 9
                  srli         s11, s7, 53
                  c.or         a2, a1
441:              slli         s2, t1, 45
                  c.or         s0, a3
                  c.mv         s6, t0
                  xori         s2, s7, 351
                  srlw         t6, zero, s7
                  slliw        s0, a1, 8
                  xori         a4, s0, 1451
                  ori          t0, s5, 1654
                  auipc        a7, 521402
                  ori          t0, s4, 212
451:              bne          a4, gp, 455f
                  srai         gp, t6, 58
                  csrrci       s8, 0x340, 0
                  c.nop
455:              c.srli       s0, 23
                  slt          t4, a2, a0
                  c.addi4spn   s1, sp, 656
                  addiw        s2, t6, 1223
                  c.lui        t3, 27
                  div          t6, t6, a5
                  csrrci       t2, 0x340, 0
                  slt          t5, t5, s0
                  sraw         s10, t1, s9
                  csrrwi       s4, 0x340, 4
                  srl          s10, gp, a5
                  c.add        sp, s1
                  mulhsu       sp, a7, tp
                  csrrc        t5, 0x340, t6
                  csrrs        t3, 0x340, s3
                  mulhsu       t6, a6, s4
                  c.sub        a4, s1
                  or           t1, s7, t2
                  slti         t3, t3, 243
                  c.bnez       a2, 489f
                  mulhu        a6, s5, t0
                  sub          gp, s9, s7
                  remuw        a4, a3, s10
                  c.ebreak;c.nop;
                  c.addi16sp   sp, 320
                  slliw        s3, t0, 31
                  addw         s11, a5, t4
                  divuw        t2, a2, t5
                  c.srli       a3, 3
                  c.subw       s0, a3
                  srl          s0, a7, s3
                  c.srai       s1, 8
                  c.sub        a1, a2
                  bne          s10, t4, 496f
489:              xori         s5, s2, 81
                  c.add        s6, s2
                  c.subw       s1, s0
                  beq          a0, s9, 502f
                  c.addi       a6, 28
                  bne          a2, s3, 505f
                  csrrwi       zero, 0x340, 30
496:              remu         a2, t6, s3
                  addi         s5, a5, -812
                  srai         a6, t1, 42
                  csrrw        t4, 0x340, ra
                  slli         s0, t2, 26
                  divu         gp, s5, zero
502:              and          s8, sp, t6
                  or           t1, tp, t1
                  mulhsu       t5, a0, t2
505:              csrrs        s4, 0x340, t6
                  addiw        gp, s2, 1792
                  c.addiw      s9, -1
                  slli         s9, s0, 0
                  addw         t0, s8, s3
                  add          gp, zero, t6
                  c.lui        s5, 11
                  addi         ra, ra, 56
                  sraiw        s10, t2, 14
                  c.srai       a4, 24
                  c.nop
                  divu         t5, s4, tp
                  xori         s0, s6, 16
                  sltiu        a1, s4, -1597
                  div          a6, s9, t3
                  bne          ra, t5, 539f
                  c.add        gp, s8
                  divw         s10, t5, ra
                  auipc        t6, 572665
                  sraw         s1, t0, a2
                  slliw        a2, s4, 10
                  xor          s11, s10, sp
                  lui          s4, 148244
                  sllw         s2, a2, s11
                  c.sub        a1, a5
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  slliw        a4, s10, 17
                  sllw         s3, s9, t1
                  c.slli       s8, 2
                  bne          s8, zero, 553f
                  auipc        ra, 275284
                  srl          a4, zero, s9
                  csrrsi       t3, 0x340, 0
539:              andi         t4, t2, 1972
                  xor          s1, a7, a4
                  c.or         s0, a1
                  and          tp, ra, a7
                  sraw         sp, t4, gp
                  bltu         t4, t1, 549f
                  csrrc        t6, 0x340, a0
                  sltiu        s3, a3, -662
                  div          ra, a4, sp
                  add          t4, s0, a0
549:              csrrw        t0, 0x340, a1
                  mulh         a1, gp, s5
                  nop
                  c.andi       a2, -1
553:              bne          a3, t3, 562f
                  c.srai       a4, 1
                  mulhsu       a6, a3, a7
                  c.and        s1, s1
                  csrrw        t1, 0x340, a7
                  mulw         s10, gp, a7
                  csrrw        ra, 0x340, t6
                  mulhsu       t0, gp, gp
                  c.srai       a4, 22
562:              srl          s11, a1, t4
                  add          s9, sp, s1
                  csrrc        gp, 0x340, s0
                  xori         s3, s0, 213
                  csrrwi       s11, 0x340, 0
                  sra          ra, zero, s10
                  andi         a7, t5, 473
                  c.beqz       s0, 583f
                  c.subw       a1, a0
                  bne          s4, t0, 589f
                  auipc        a7, 145650
                  divw         t1, t1, gp
                  bge          t4, t3, 591f
                  blt          a3, a4, 582f
                  c.li         t0, 13
                  c.ebreak;c.nop;
                  andi         s2, a1, -863
                  sltu         s6, s4, ra
                  srlw         s4, t6, a3
                  c.bnez       s0, 585f
582:              addw         s9, s6, zero
583:              .4byte 0x00100073 # ebreak
                  c.srai       s1, 8
585:              sub          s8, s3, a1
                  sll          t2, t4, a3
                  csrrs        s5, 0x340, t3
                  add          a7, s2, a0
589:              addw         t0, t5, s0
                  sra          sp, zero, s11
591:              c.srli       a4, 1
                  addiw        s11, a7, -1728
                  sra          t1, a5, a2
                  c.or         s1, s0
                  c.ebreak;c.nop;
                  csrrc        s4, 0x340, sp
                  mulw         a7, a2, a5
                  c.srai       a2, 28
                  mulhu        ra, a4, s9
                  sraw         t4, s8, gp
                  c.addi16sp   sp, -16
                  c.ebreak;c.nop;
                  c.or         s0, s0
                  remuw        ra, t3, t1
                  mulh         a4, a1, t1
                  csrrci       s2, 0x340, 5
                  srli         a2, s1, 9
                  c.sub        a1, s1
                  c.srai       a3, 9
                  add          t3, s4, s10
                  c.slli       t0, 24
                  bne          s6, a3, 632f
                  sra          t3, t1, s4
                  c.mv         gp, sp
                  andi         s2, a5, -382
                  srli         s5, a0, 59
                  sraw         a4, a1, a6
                  remuw        tp, tp, a6
                  c.mv         sp, s5
                  c.addi4spn   a2, sp, 432
                  c.add        t1, s1
                  csrrci       a4, 0x340, 0
                  c.add        a2, t3
                  divuw        t1, t6, zero
                  c.add        s1, s4
                  srai         t2, t4, 31
                  sra          ra, ra, t0
                  c.mv         t1, s3
                  sra          t4, s1, a1
                  addiw        a3, s2, 854
                  c.addi       tp, -1
632:              csrrsi       a1, 0x340, 0
                  c.nop
                  c.slli       s6, 18
                  sltiu        s1, s3, 749
                  bgeu         t1, a0, 639f
                  remu         s10, s8, t2
                  sll          s6, s2, s3
639:              beq          s5, t6, 653f
                  subw         a2, t2, t2
                  srlw         s1, t2, s2
                  addiw        s1, s4, -1744
                  fence.i
                  addiw        t3, a0, -907
                  remw         a2, s11, a1
                  c.sub        s1, s1
                  srli         gp, s9, 42
                  bge          sp, s10, 665f
                  c.addw       s0, a1
                  c.li         a1, 4
                  mul          s4, s1, ra
                  c.addiw      t1, 7
653:              c.addi4spn   a1, sp, 112
                  divuw        t0, s3, a0
                  addi         s4, t3, 1422
                  c.xor        s0, a3
                  c.and        s0, s1
                  mulh         sp, s10, t2
                  lui          t0, 358228
                  bgeu         a1, tp, 671f
                  c.mv         a4, s9
                  csrrwi       zero, 0x340, 12
                  andi         t6, s2, 1524
                  or           a3, s3, s7
665:              fence
                  div          s2, s11, t5
                  csrrsi       s0, 0x340, 0
                  and          s11, a5, s6
                  mulw         gp, ra, ra
                  csrrw        t6, 0x340, a7
671:              bltu         s11, s9, 689f
                  bne          s9, s10, 684f
                  csrrw        t5, 0x340, t3
                  c.lui        t2, 27
                  mulh         s6, ra, t4
                  c.addi       t1, 17
                  slti         t4, s10, -779
                  srai         t4, a4, 11
                  beq          a2, a3, 690f
                  srlw         t4, s6, gp
                  sra          sp, s11, s4
                  sra          t2, s5, s4
                  c.addi16sp   sp, 224
684:              c.sub        s1, a4
                  c.subw       a2, s0
                  c.srai       s0, 3
                  bgeu         s4, ra, 689f
                  mul          s5, s0, t5
689:              mulhu        s2, a4, zero
690:              slliw        a7, s8, 25
                  sltu         tp, t0, a4
                  c.ebreak;c.nop;
                  xori         s8, zero, 310
                  mulhu        t4, a3, a0
                  c.mv         s5, a5
                  c.xor        a2, s1
                  slli         s6, gp, 49
                  csrrwi       s2, 0x340, 16
                  c.addi16sp   sp, -16
                  c.slli       t1, 16
                  add          a7, t2, s1
                  div          s4, s2, a6
                  c.addiw      s1, 7
                  sll          a3, t1, t0
                  slli         gp, s1, 36
                  sltiu        t3, s6, -310
                  beq          s8, ra, 712f
                  c.addi       s9, -1
                  remu         s2, s4, t0
                  sltiu        s2, s11, 522
                  srlw         s6, a7, a3
712:              mulh         gp, t1, a7
                  mulhu        t2, ra, s0
                  or           t5, s6, t4
                  or           s11, zero, s11
                  mulhsu       zero, a3, a6
                  auipc        a3, 646840
                  mul          a3, t4, a2
                  slliw        t4, s7, 19
                  c.addi       t5, 18
                  c.srli       a4, 22
                  add          tp, a6, t5
                  csrrwi       s3, 0x340, 3
                  and          s3, tp, s2
                  remw         t6, s8, s10
                  c.li         t0, 9
                  sraiw        t2, t2, 25
                  c.addiw      s3, -1
                  c.add        t5, t1
                  xor          s3, s10, s5
                  c.addiw      s8, 10
                  bge          a4, s3, 747f
                  c.nop
                  mulhu        s3, a6, s1
                  sltiu        a3, s1, -1512
                  beq          a5, a6, 754f
                  mul          t0, a1, s11
                  bgeu         t2, t0, 747f
                  divw         ra, s4, a5
                  c.beqz       s0, 751f
                  srl          a7, s11, s1
                  srli         t0, sp, 9
                  slti         s8, a3, 1559
                  remu         s5, s1, s6
                  c.srai       a4, 2
                  sub          gp, s10, s7
747:              c.xor        a1, s1
                  srl          s3, a6, s7
                  bltu         ra, a4, 766f
                  div          gp, t1, a5
751:              nop
                  bge          s9, ra, 756f
                  auipc        a4, 257044
754:              sll          gp, s1, s1
                  remu         t3, s4, s4
756:              divuw        ra, a0, a2
                  add          gp, s9, s9
                  srliw        t0, a3, 7
                  xori         a7, t1, -990
                  csrrsi       t3, 0x340, 0
                  bge          t6, a5, 773f
                  c.bnez       s1, 782f
                  or           s9, gp, s10
                  c.sub        s1, s0
                  mulhu        t2, s11, s7
766:              c.addi       s6, 3
                  c.addi       t3, 23
                  bltu         s3, t0, 778f
                  c.addi       t2, 23
                  c.sub        s0, a3
                  and          a4, s1, t3
                  remw         s0, a5, s1
773:              slt          s1, t4, s4
                  and          t2, tp, a0
                  fence
                  c.mv         t3, s0
                  c.nop
778:              fence.i
                  c.addiw      s6, 30
                  mulh         t1, t6, t6
                  mulw         s2, s2, t0
782:              srl          s6, s1, t3
                  divw         s5, s3, a7
                  csrrwi       a1, 0x340, 20
                  c.mv         a3, t5
                  c.xor        a2, s0
                  xor          s1, s6, ra
                  slli         t2, s10, 22
                  bne          t0, a1, 794f
                  addi         sp, s2, -1264
                  c.add        tp, gp
                  divu         s8, t1, t1
                  add          zero, tp, s9
794:              nop
                  bne          a7, t2, 806f
                  mul          s11, s3, s0
                  beq          a2, zero, 811f
                  mulh         t6, tp, a4
                  remuw        t0, zero, a5
                  bge          tp, t2, 815f
                  auipc        a3, 815092
                  mulhu        s3, s6, s1
                  c.lui        s2, 4
                  bgeu         tp, t4, 823f
                  .4byte 0x00100073 # ebreak
806:              c.addw       s0, a4
                  sll          a4, t1, s4
                  c.bnez       a4, 811f
                  mulhu        t3, s6, a2
                  c.bnez       s0, 812f
811:              sraw         s4, t5, s2
812:              c.addi16sp   sp, -16
                  mulhsu       t3, a6, s11
                  c.slli       a3, 27
815:              c.nop
                  sltiu        t6, s5, -51
                  sra          a4, s9, s5
                  .4byte 0x00100073 # ebreak
                  csrrwi       s11, 0x340, 26
sub_4_31:         jal          t1, 20f
0:                jal          sp, 15f
1:                jal          ra, 4f
2:                jal          ra, 13f
3:                jal          t1, 2b
4:                jal          t1, 0b
5:                c.j          19f
6:                jal          gp, 12f
7:                c.j          16f
8:                jal          s11, 11f
9:                jal          ra, 6b
10:               c.j          17f
11:               c.j          14f
12:               jal          ra, 1b
13:               jal          ra, 5b
14:               c.j          18f
15:               jal          ra, 3b
16:               jal          ra, 10b
17:               c.j          21f
18:               c.j          7b
19:               c.j          8b
20:               jal          s6, 9b
21:               rem          a4, t5, a0
                  srai         t4, s9, 41
                  c.lui        s10, 30
                  slli         s5, t0, 59
823:              xori         s10, s9, 2043
                  c.addi       t5, 27
                  c.addi4spn   a3, sp, 752
                  sltiu        a3, tp, 442
                  c.nop
                  srliw        t0, a6, 6
                  c.srai       a1, 29
                  bge          gp, ra, 844f
                  c.li         t3, -1
                  divw         ra, s10, s0
                  beq          t5, a4, 851f
                  csrrci       t0, 0x340, 1
                  mulw         a4, a5, zero
                  c.srli       a1, 27
                  ori          t6, a3, 280
                  c.and        s1, a0
                  nop
                  c.srli       s0, 30
                  bge          a4, s2, 849f
                  sltiu        s6, t3, 1998
                  mulhu        tp, a2, t4
844:              lui          s1, 311895
                  mulhsu       s6, s8, t1
                  blt          a5, s3, 851f
                  srlw         a6, tp, s10
                  addw         s0, a6, a2
849:              fence.i
                  bltu         s8, t5, 869f
851:              slt          s4, a5, s3
                  fence
                  sllw         t1, s7, s6
                  or           a3, tp, gp
                  srliw        s6, t3, 18
                  add          t5, t3, a0
                  nop
                  c.srai       s0, 26
                  c.beqz       a1, 863f
                  mulhu        s4, t1, t0
                  bgeu         s10, s10, 878f
                  srl          t5, a6, s2
863:              sltiu        a7, s11, -858
                  csrrsi       gp, 0x340, 0
                  c.addi       tp, 3
                  c.addi       t3, 28
                  csrrsi       tp, 0x340, 0
                  sraw         t0, t0, a4
869:              xori         s9, a6, 1089
                  blt          a6, s4, 889f
                  csrrs        s11, 0x340, a0
                  srai         s8, a2, 5
                  andi         a6, s11, -472
                  addiw        zero, s4, -1033
                  csrrci       ra, 0x340, 8
                  blt          t2, s2, 893f
                  divu         tp, s9, t6
878:              slli         s3, a3, 44
                  c.lui        s11, 17
                  sraw         s8, s8, ra
                  c.addw       a4, a1
                  c.addi4spn   a1, sp, 368
                  c.mv         t2, sp
                  subw         a2, s5, gp
                  fence.i
                  csrrci       s6, 0x340, 0
                  c.li         t5, 30
                  srlw         zero, t1, s10
889:              c.beqz       a3, 905f
                  c.bnez       s1, 908f
                  div          t1, s3, s0
                  sltiu        t1, s3, 325
893:              remu         t4, s3, a3
                  c.srli       a3, 13
                  c.bnez       a4, 906f
                  nop
                  addi         s1, t4, 1717
                  bltu         s9, t5, 905f
                  xori         s3, zero, -547
                  c.add        s10, s2
                  sltiu        a1, t2, 754
                  mulh         gp, s10, t1
                  c.addi       t4, 23
                  sllw         a1, t5, s1
905:              and          tp, sp, s4
906:              c.add        s11, t0
                  c.lui        s9, 31
908:              sraiw        s6, a0, 18
                  c.addi       s9, -1
                  c.addi       a4, -1
                  mul          s3, a4, a0
                  xor          sp, s2, s10
                  remu         t3, ra, a6
                  srai         a4, a3, 45
                  mul          s6, s8, s7
                  addiw        s0, a3, -1731
                  lui          t4, 706676
                  csrrw        a3, 0x340, t1
                  divuw        ra, s7, a0
                  csrrci       a2, 0x340, 0
                  addw         s6, s0, a6
                  srliw        s8, s6, 6
                  csrrs        t5, 0x340, s0
                  ori          s9, gp, -521
                  c.and        a2, a2
                  fence.i
                  andi         s4, s0, 1819
                  sltu         t4, s7, t2
                  c.srai       a2, 5
                  csrrc        sp, 0x340, a2
                  add          a7, s5, gp
                  srl          s8, s2, a3
                  c.or         a3, a3
                  slliw        a3, a7, 27
                  sllw         t6, s2, a7
                  c.subw       a4, a4
                  c.mv         a7, t5
                  sllw         s10, s11, s10
                  divuw        ra, t4, a4
                  bge          s10, s9, 954f
                  c.subw       s0, a2
                  c.sub        a4, s0
                  c.mv         sp, s2
                  subw         a1, a3, a2
                  c.addi       t1, 9
                  fence
                  c.add        s10, ra
                  c.addi16sp   sp, 352
                  subw         a6, s3, a4
                  c.slli       a1, 7
                  fence.i
                  sllw         s0, s0, tp
                  rem          sp, s8, s5
954:              sub          a3, s5, s4
                  c.srli       a3, 19
                  c.xor        s0, a1
                  .4byte 0x00100073 # ebreak
                  sub          s5, t2, t5
                  remuw        gp, s11, a3
                  remuw        gp, s0, t2
                  blt          s0, s10, 970f
                  mul          t2, a4, t2
                  c.sub        a4, a4
                  remu         gp, gp, s7
                  slliw        t3, a2, 10
                  sraw         s10, gp, t4
                  c.addi4spn   a3, sp, 400
                  rem          s5, s3, s2
                  c.slli       ra, 22
970:              bge          a4, sp, 978f
                  srl          t4, t1, s3
                  mulhsu       s0, a6, t1
                  xor          t2, t1, t0
                  csrrwi       zero, 0x340, 27
                  bge          gp, zero, 989f
                  c.andi       a4, -1
                  srl          gp, s4, a3
978:              bne          s1, t5, 997f
                  c.beqz       s0, 997f
                  c.beqz       a4, 985f
                  slliw        a4, a5, 5
                  sraw         ra, a2, a1
                  c.addiw      t6, 21
                  csrrc        s10, 0x340, s3
985:              ori          s0, s10, -1505
                  sllw         a6, t5, a4
                  c.slli       a3, 9
                  fence
989:              c.lui        t1, 14
                  nop
                  mulhsu       t6, s10, s9
                  csrrci       s9, 0x340, 0
                  bne          t6, s8, 1012f
                  addiw        sp, s2, 1470
                  srliw        t6, s0, 18
                  sltu         ra, a5, ra
997:              sll          s9, s9, a6
                  blt          tp, s10, 1009f
                  csrrc        s6, 0x340, a1
                  remw         s9, zero, a6
                  sltiu        s2, s3, 1603
                  andi         s5, s7, -1041
                  sraiw        zero, s0, 15
                  sltu         zero, s5, s7
                  addw         a7, sp, a6
                  c.srai       a2, 6
                  c.slli       sp, 7
                  addiw        a3, s10, -40
1009:             remu         a1, a5, s1
                  slli         a3, ra, 48
                  sllw         a6, s1, s5
1012:             divw         a4, a6, a6
                  slli         s3, a0, 61
                  csrrw        s11, 0x340, t3
                  sll          s9, s0, s5
                  beq          s0, s1, 1036f
                  csrrsi       t3, 0x340, 0
                  beq          t5, a3, 1025f
                  sltu         s1, s1, s6
                  and          gp, t6, s3
                  c.bnez       s1, 1025f
                  bge          ra, t0, 1033f
                  .4byte 0x00100073 # ebreak
                  sltu         a7, a3, s0
1025:             sll          s10, t1, s3
                  sltu         s9, zero, s0
                  lui          ra, 286526
                  addw         sp, s2, a0
                  csrrci       s4, 0x340, 0
                  or           a7, t4, s5
                  c.sub        a3, s1
                  andi         sp, s2, -140
1033:             subw         t3, s6, s0
                  c.ebreak;c.nop;
                  rem          t2, s7, a5
1036:             rem          t0, a5, a0
                  csrrc        s6, 0x340, a5
                  addiw        t2, a3, -339
                  c.and        a2, a4
                  remu         t1, a0, s3
                  slti         s3, s2, 504
                  bltu         t2, zero, 1047f
                  c.nop
                  subw         a3, t3, tp
                  c.xor        s1, a5
                  or           s8, t3, s0
1047:             sra          tp, s6, zero
                  lui          s9, 542781
                  mulhsu       a1, t0, zero
                  bgeu         t4, s0, 1069f
                  c.xor        a1, s1
                  bge          s3, s3, 1055f
                  slli         ra, a1, 11
                  subw         s1, s11, s1
1055:             bltu         s3, s2, 1073f
                  csrrs        tp, 0x340, a1
                  srl          a4, ra, ra
                  slt          s4, a1, a7
                  subw         t5, a4, s4
                  sub          a2, s11, a3
                  srl          t5, sp, a2
                  or           s8, s10, s11
                  c.subw       a4, s0
                  sltiu        a4, t2, -18
                  c.addw       a2, a5
                  bge          a3, a3, 1083f
                  c.xor        a4, a1
                  c.addw       a1, a3
1069:             slli         a2, a5, 50
                  sra          a2, sp, s2
                  srli         s0, s10, 44
                  sra          s6, t6, ra
1073:             bltu         a7, s0, 1089f
                  csrrs        t1, 0x340, t5
                  srl          t2, t5, gp
                  sra          t0, a5, tp
                  add          t5, s7, s8
                  slt          a4, s6, s6
                  divw         s4, s1, s8
                  csrrc        t6, 0x340, a6
                  csrrw        s1, 0x340, s4
                  add          t5, t5, s1
1083:             c.andi       s1, -1
                  sltu         s11, t1, s4
                  c.mv         s8, s11
                  remuw        a7, t5, a5
                  divw         s3, zero, a5
                  slli         s1, zero, 8
1089:             c.srai       s1, 28
                  c.ebreak;c.nop;
                  slliw        s11, t4, 11
                  c.add        gp, ra
                  sub          a7, s6, s2
                  srli         a6, t1, 8
                  bge          tp, s5, 1112f
                  addiw        gp, zero, 956
                  csrrc        a7, 0x340, t5
                  c.nop
                  slti         tp, s4, -147
                  srliw        a7, t2, 16
                  c.lui        s9, 31
                  c.and        a3, a3
                  addiw        a6, s4, 560
                  c.and        s0, s1
                  addi         ra, t3, -283
                  bne          a6, t3, 1110f
                  c.add        t6, gp
                  c.srli       a3, 7
                  csrrwi       a7, 0x340, 17
1110:             fence
                  c.add        s2, s10
1112:             slli         ra, s5, 57
                  remu         t5, a0, s8
                  rem          s4, t3, t6
                  c.beqz       a4, 1125f
                  c.ebreak;c.nop;
                  c.srai       a1, 6
                  c.srli       a3, 18
                  ori          s0, tp, -1986
                  c.addw       a3, a3
                  c.add        s2, t1
                  bltu         s0, a3, 1139f
                  addw         s9, t3, a6
                  auipc        s6, 964685
1125:             fence
                  slliw        zero, s8, 31
                  sraw         a3, a0, t3
                  slliw        a2, s9, 27
                  slliw        a2, s7, 0
                  c.addi       s5, 1
                  csrrci       s1, 0x340, 0
                  remu         s8, a0, t4
                  slliw        s6, a1, 27
                  mulh         t6, s8, s0
                  sllw         a4, a5, t3
                  srliw        a6, s4, 13
                  srli         s5, s6, 11
                  c.nop
1139:             c.lui        t2, 2
                  c.and        a2, a3
                  c.li         s4, -1
                  add          t1, s3, s7
                  addiw        a4, tp, -1011
                  c.addi4spn   a4, sp, 800
                  c.ebreak;c.nop;
                  nop
                  or           s4, s11, a0
                  bltu         t6, zero, 1163f
                  addiw        t5, gp, -168
                  fence
                  auipc        s10, 662547
                  mulh         zero, s10, t1
                  bgeu         s4, a7, 1171f
                  xori         t1, a2, -620
                  c.slli       s5, 23
                  c.beqz       a3, 1167f
                  bltu         s8, a2, 1171f
                  slliw        ra, t2, 12
                  c.and        a3, a0
                  lui          s5, 250245
                  bge          a7, s3, 1175f
                  slli         s11, a1, 31
1163:             srai         t3, s7, 37
                  xori         zero, t2, 48
                  divw         s10, s7, s10
                  lui          s4, 291102
1167:             slt          t6, s1, t5
                  c.beqz       a3, 1180f
                  remuw        s0, t0, s11
                  mulhu        s3, t0, a5
1171:             sraw         zero, s8, t0
                  c.sub        s0, a0
                  srlw         s11, a4, s3
                  sub          s6, sp, a5
1175:             mulw         a6, a5, s1
                  c.addi16sp   sp, 96
                  and          s11, a1, t0
                  mulh         s5, a1, tp
                  or           s5, sp, t3
1180:             c.and        a3, a3
                  csrrwi       s4, 0x340, 7
                  slt          s1, zero, s10
                  remw         s6, a2, s4
                  srai         s2, s6, 23
                  c.srli       a1, 30
                  csrrsi       sp, 0x340, 0
                  rem          t3, zero, s3
                  divu         s8, s11, t5
                  add          s8, a2, t0
                  fence
                  csrrci       a1, 0x340, 0
                  srliw        a4, sp, 10
                  sraiw        a7, t4, 3
                  c.and        s0, a0
                  addiw        t4, t1, 144
                  sltu         s10, s1, s5
                  mulh         tp, tp, s10
                  c.bnez       s1, 1213f
                  c.addi4spn   a4, sp, 816
                  c.srai       a4, 7
                  xori         s0, s10, 900
                  c.andi       s1, -1
                  c.nop
                  srai         t0, s10, 40
                  addiw        s5, t6, -740
                  bne          a3, s7, 1208f
                  c.mv         t4, s5
1208:             bne          s11, a0, 1219f
                  c.mv         s6, s3
                  csrrsi       t0, 0x340, 0
                  and          s11, zero, a7
                  c.xor        s0, a5
1213:             sltu         t1, a7, s8
                  sllw         a3, a7, tp
                  sra          s8, a2, a3
                  c.subw       s0, a1
                  andi         sp, s3, 1057
                  subw         a1, s6, t4
1219:             c.li         s3, 10
                  c.addiw      s8, 25
                  srl          t3, s0, t6
                  c.srai       s1, 11
                  srliw        t1, zero, 11
                  remu         a2, s11, a7
                  slliw        a3, s2, 19
                  sll          t0, gp, s2
                  addi         s10, a4, -1014
                  subw         s0, zero, t3
                  beq          gp, sp, 1244f
                  c.xor        a1, a0
                  add          sp, s1, t1
                  remu         gp, a6, t2
                  srl          zero, s0, s5
                  c.sub        s0, s0
                  c.sub        a1, a4
                  xor          s0, a1, t4
                  sltu         s8, s11, s4
                  srai         t0, s8, 59
                  c.addiw      a6, 13
                  c.beqz       a2, 1257f
                  sra          s8, a5, a0
                  ori          t6, s5, -1906
                  ori          s0, s10, -1706
1244:             c.ebreak;c.nop;
                  c.xor        s1, a5
                  srl          t5, a7, a1
                  and          t4, gp, s7
                  c.beqz       a3, 1265f
                  fence
                  auipc        s6, 1042329
                  csrrc        a1, 0x340, a0
                  slti         s8, a2, -401
                  slti         a6, t0, 763
                  remw         t4, t5, a6
                  c.beqz       a3, 1272f
                  c.or         a4, a1
1257:             csrrsi       s4, 0x340, 0
                  bne          a0, t6, 1261f
                  and          s10, t3, s3
                  add          a6, s11, t6
1261:             c.mv         t5, a4
                  c.nop
                  srli         a2, t2, 0
                  c.ebreak;c.nop;
1265:             lui          sp, 287998
                  c.ebreak;c.nop;
                  addw         s5, t2, s6
                  mulw         s11, s9, t1
                  addiw        s5, s4, -998
                  sltu         a1, t1, a7
                  sra          t6, t3, s0
1272:             remu         s4, s3, s1
                  mulh         sp, s10, s2
                  srl          s5, t6, t2
                  .4byte 0x00100073 # ebreak
                  sraiw        t5, s3, 13
                  blt          s11, a2, 1281f
                  sub          tp, a3, s7
                  c.slli       t6, 7
                  slliw        s8, s6, 18
1281:             c.nop
                  csrrc        t1, 0x340, s3
                  ori          zero, s10, -74
                  c.andi       a4, -1
                  ori          s10, s1, 1296
                  c.xor        a3, s0
                  sltiu        a3, tp, -215
                  remu         gp, s6, a2
                  addw         t1, a4, s11
                  bgeu         ra, s8, 1309f
                  mulhu        a2, t4, a4
                  remw         s8, t0, t2
                  c.addi4spn   a4, sp, 816
                  andi         a7, s9, 1752
                  c.add        s2, tp
                  srai         a6, s9, 44
                  divuw        a1, a1, s7
                  slliw        sp, s2, 16
                  srliw        t6, tp, 27
                  sub          ra, a6, s10
                  ori          s5, s3, -224
                  addi         a1, t1, 1526
                  c.nop
                  c.addw       a3, a2
                  remuw        s1, t4, t1
                  c.subw       a1, a3
                  c.lui        s10, 3
                  subw         t0, t5, s9
1309:             sra          s5, sp, sp
                  subw         tp, s2, a0
                  c.bnez       s0, 1329f
                  c.or         s1, s1
                  ori          a3, t3, -1952
                  c.mv         t1, t6
                  c.and        a2, s1
                  slliw        a2, a2, 7
                  c.srai       s0, 3
                  and          t5, zero, s8
                  divu         a6, t0, t6
                  c.srli       s0, 2
                  fence
                  sltiu        a4, t1, -1892
                  nop
                  auipc        zero, 104055
                  csrrw        a6, 0x340, a4
                  c.addi       s2, -1
                  blt          a6, a1, 1339f
                  mul          a4, ra, t2
1329:             csrrsi       s0, 0x340, 0
                  c.subw       a1, a1
                  c.or         s1, a2
                  sll          s2, t1, a7
                  remw         t2, a5, a3
                  csrrs        s2, 0x340, a5
                  addi         gp, a2, -1588
                  ori          s3, s9, 1740
                  bltu         a1, s7, 1352f
                  subw         a6, t0, gp
1339:             bne          a7, t5, 1350f
                  subw         t5, s0, gp
                  and          ra, zero, t2
                  sltu         a4, t2, s5
                  remuw        a6, a2, s0
                  bge          tp, a7, 1360f
                  srai         t1, t1, 38
                  c.bnez       s0, 1360f
                  slli         a2, t6, 42
                  and          zero, t2, gp
                  csrrwi       a4, 0x340, 18
1350:             sllw         a2, t5, a6
                  sll          t5, gp, tp
1352:             or           s9, t2, s0
                  bne          s2, t6, 1367f
                  divuw        t2, s2, s1
                  remu         tp, a7, t4
                  c.and        a4, s0
                  c.andi       a3, -1
                  slt          a6, t3, s5
                  sraiw        a7, s9, 3
1360:             nop
                  c.sub        a4, s0
                  rem          gp, a1, s11
                  mulh         s0, tp, ra
                  sll          s1, a6, a2
                  sub          sp, a7, zero
                  csrrc        s9, 0x340, a4
1367:             sraiw        s8, a7, 10
                  c.slli       s9, 24
                  lui          t2, 604889
                  ori          sp, a7, 1677
                  mulhu        t6, a3, a2
                  c.li         ra, -1
                  addiw        a1, s0, 1280
                  beq          a2, t0, 1392f
                  div          zero, a4, a2
                  c.or         a2, a3
                  mulh         a2, s3, s3
                  div          t0, tp, a1
                  srl          t4, zero, s6
                  divuw        a2, s7, a4
                  c.addi4spn   a1, sp, 608
                  remuw        a7, a6, a1
                  sll          s6, t5, t2
                  srliw        t1, a1, 12
                  srliw        a2, s6, 17
                  srl          s0, s5, t1
                  fence
                  addw         s6, s2, s11
                  nop
                  fence
                  c.li         s10, 0
1392:             csrrw        s6, 0x340, a1
                  c.mv         s8, s4
                  slt          s0, s10, t6
                  bgeu         a6, a2, 1402f
                  remw         sp, s8, s3
                  c.subw       a3, a3
                  c.li         a6, 4
                  csrrw        tp, 0x340, a1
                  bne          tp, s6, 1411f
                  lui          t5, 43423
1402:             c.or         a3, a5
                  fence
                  bne          s2, t5, 1424f
                  c.subw       s0, s0
                  c.lui        s10, 2
                  sraw         s3, s7, zero
                  sll          s4, s5, t1
                  sltiu        a4, s3, 863
                  ori          t3, t6, -1509
1411:             c.srli       a3, 10
                  add          s4, a6, a4
                  bne          s4, ra, 1432f
                  beq          t4, sp, 1423f
                  andi         tp, s5, 153
                  csrrwi       a6, 0x340, 17
                  mulhsu       t4, s2, a6
                  divu         a3, s8, a1
                  addw         s6, a4, a5
                  csrrs        t6, 0x340, s6
                  nop
                  c.addw       s0, a2
1423:             c.or         a3, s0
1424:             csrrs        a1, 0x340, a1
                  c.slli       a4, 6
                  and          s6, s7, sp
                  ori          t6, zero, -2016
                  sra          t1, s2, t4
                  sub          t1, zero, t1
                  sltiu        s8, tp, 564
                  c.addi       gp, -1
1432:             c.srai       s1, 18
                  mulhu        s0, s11, s3
                  c.or         a1, s0
                  nop
                  bge          s5, a5, 1454f
                  remw         s0, a2, a6
                  sra          a4, s7, t1
                  addi         t1, s6, 1917
                  .4byte 0x00100073 # ebreak
                  c.add        s3, s10
                  bgeu         t1, s1, 1456f
                  div          s11, gp, a4
                  or           s0, tp, zero
                  srli         t6, a2, 13
                  or           s1, t0, s2
                  rem          s3, sp, t2
                  csrrsi       t6, 0x340, 0
                  slt          a7, s3, s6
                  mulh         a4, s9, t6
                  xor          t1, s8, a1
                  mulw         a3, zero, s11
                  mulhu        a2, sp, a5
1454:             c.subw       a1, a5
                  c.srli       a4, 25
1456:             ori          s4, s0, 1226
                  c.addi16sp   sp, 368
                  sra          s11, s9, t0
                  bgeu         t4, s5, 1461f
                  mulw         a3, s4, s3
1461:             srlw         s11, s10, s7
                  xori         s10, s8, 962
                  sraiw        s3, a6, 3
                  c.addi       s11, -1
                  c.mv         a2, s4
                  .4byte 0x00100073 # ebreak
                  c.add        a2, s10
                  bgeu         s2, s10, 1487f
                  addi         s10, s11, -1995
                  ori          s8, s1, 1951
                  .4byte 0x00100073 # ebreak
                  blt          t1, gp, 1476f
                  c.lui        t6, 30
                  slliw        s1, t2, 14
                  srliw        a2, t2, 14
1476:             addiw        t2, s2, -382
                  mulhsu       a1, s10, s4
                  slli         t2, t4, 16
                  fence
                  c.mv         a4, s6
                  csrrc        a3, 0x340, a3
                  sll          t1, t5, s1
                  csrrwi       s1, 0x340, 29
                  c.ebreak;c.nop;
                  bge          s0, t4, 1490f
                  blt          t3, a0, 1491f
1487:             sllw         sp, s8, s2
                  sltiu        t3, t4, 1884
                  divw         a7, s10, s5
1490:             c.srai       s0, 5
1491:             auipc        s3, 367740
                  lui          s1, 955453
                  c.addi       t3, -1
                  srai         sp, s7, 2
                  mulhsu       ra, t5, a6
                  fence
                  c.andi       a3, 20
                  srliw        s9, ra, 16
                  c.and        a3, a5
                  add          a2, s11, a3
                  slt          s8, t0, ra
                  auipc        a2, 92317
                  c.xor        s0, a1
                  sraiw        zero, a6, 16
                  andi         a7, s9, 555
                  c.lui        a4, 18
                  c.subw       a4, s1
                  subw         a7, s3, s7
                  sraiw        s2, s7, 31
                  c.mv         s6, a4
                  c.beqz       s1, 1519f
                  c.slli       a4, 8
                  addi         s6, a7, 279
                  bge          a6, s7, 1524f
                  lui          a6, 1000369
                  srlw         a2, a6, t3
                  srliw        s10, s7, 13
                  divu         s2, t1, a6
1519:             c.addiw      gp, -1
                  bltu         t4, t6, 1539f
                  slliw        a7, s5, 20
                  c.addi16sp   sp, 352
                  bltu         t6, tp, 1542f
1524:             mul          s0, s10, t6
                  fence
                  c.addi4spn   a3, sp, 496
                  c.ebreak;c.nop;
                  srliw        s6, s3, 6
                  mulh         a3, t6, a4
                  sltiu        a3, s2, -222
                  add          s4, a5, a5
                  mulhu        a7, a2, a3
                  c.nop
                  sll          t4, a7, t4
                  sra          s1, a1, t4
                  mulhsu       s5, s7, s1
                  c.mv         t0, sp
                  bltu         a1, t6, 1555f
1539:             bge          a7, s0, 1543f
                  lui          s2, 333003
                  c.or         a1, a0
1542:             ori          a7, s4, 1693
1543:             c.slli       t1, 19
                  srai         a2, t1, 36
                  xor          t5, sp, a5
                  c.addw       s0, a1
                  c.ebreak;c.nop;
                  addiw        s8, sp, -1626
                  csrrw        s1, 0x340, a0
                  c.and        a2, a5
                  c.addi16sp   sp, 240
                  c.addiw      s9, 17
                  c.addw       a3, a0
                  subw         s5, tp, a6
1555:             csrrsi       a2, 0x340, 0
                  addw         t5, a6, t1
                  slti         t6, s11, 466
                  c.addi16sp   sp, 80
                  div          t1, s9, a6
                  csrrwi       s6, 0x340, 1
                  mulh         a7, t2, s6
                  sltiu        t2, t4, -746
                  remw         zero, s3, s11
                  c.andi       a3, 7
                  divw         t1, t5, t4
                  remu         t3, s1, s9
                  fence
                  c.subw       a2, s0
                  sraiw        a7, s0, 9
                  c.srai       a1, 3
                  mulhu        t5, s7, t6
                  rem          sp, s8, a3
                  sltu         t6, s8, a5
                  c.bnez       a4, 1592f
                  mulhu        a1, a2, s9
                  remw         sp, s10, s10
                  beq          a2, tp, 1592f
                  csrrci       t4, 0x340, 27
                  sltu         s3, t6, t4
                  mulw         tp, s8, a1
                  c.addi       t5, 30
                  c.lui        t3, 3
                  remu         gp, s3, s2
                  c.addi4spn   a4, sp, 704
                  divuw        a7, a4, t4
                  sll          s8, a2, s0
                  sll          t5, a4, s6
                  or           s3, s3, a7
                  addw         a6, t1, t1
                  mulhu        s8, a7, s5
                  csrrwi       tp, 0x340, 1
1592:             csrrsi       t0, 0x340, 0
                  remuw        sp, s1, sp
                  srli         s11, a2, 18
                  srliw        t0, s2, 15
                  mulhu        a1, s5, zero
                  c.srai       a1, 7
                  andi         a7, t6, 1258
                  lui          ra, 117812
                  sltiu        sp, a5, -1125
                  sltiu        t4, t1, 1677
                  srai         a4, s9, 33
                  sraiw        t6, t1, 10
                  c.srli       a1, 2
                  srli         s10, t0, 3
                  srlw         t1, s2, t3
                  sll          s6, t2, t0
                  bltu         t0, ra, 1617f
                  sll          tp, s10, s5
                  c.addw       a1, a5
                  c.li         a1, 7
                  remuw        s6, t1, tp
                  slli         s11, s9, 17
                  remu         a3, a4, zero
                  blt          s2, s4, 1631f
                  divw         s6, tp, a7
1617:             c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  addw         gp, t5, a3
                  mulhsu       s1, s4, s10
                  lui          sp, 542894
                  c.nop
                  mul          t6, s10, a0
                  auipc        a2, 885142
                  subw         sp, t6, s8
                  c.subw       s0, s1
                  sub          s0, a5, sp
                  fence
                  c.srli       a4, 30
                  slli         a6, s0, 48
1631:             rem          s3, t6, t2
                  slliw        gp, zero, 10
                  csrrc        zero, 0x340, t0
                  auipc        s10, 858473
                  c.mv         a4, tp
                  mulhsu       tp, s0, t5
                  c.li         s6, -1
                  mulhsu       s6, ra, sp
                  c.bnez       a1, 1641f
                  rem          s4, t3, t2
1641:             c.addi       a4, -1
                  remu         t2, t5, a3
                  and          a4, t6, s11
                  bge          s1, a5, 1655f
                  csrrs        s4, 0x340, s11
                  c.lui        a3, 29
                  c.beqz       a3, 1659f
                  bltu         sp, s7, 1651f
                  addi         zero, s2, 1615
                  nop
1651:             subw         t2, s2, tp
                  mulhu        s6, a7, t5
                  ori          s6, s1, 1807
                  fence.i
1655:             c.add        t4, s6
                  slli         a6, s0, 2
                  mulhu        tp, a2, sp
                  auipc        sp, 102250
1659:             auipc        t1, 888061
                  fence
                  sltiu        s1, a0, -1346
                  srai         t4, t0, 24
                  nop
                  xor          s1, gp, ra
                  beq          t5, t3, 1683f
                  csrrci       a4, 0x340, 0
                  bge          a1, s6, 1674f
                  sll          t5, s11, t5
                  xor          s9, s9, t0
                  slt          s5, a3, t2
                  c.addi4spn   a1, sp, 336
                  c.srai       a2, 11
                  remw         s3, s1, s11
1674:             srliw        a6, a1, 12
                  fence.i
                  xori         zero, t6, 1200
                  csrrs        s4, 0x340, tp
                  divu         s6, a6, s1
                  csrrwi       s3, 0x340, 31
                  c.or         a1, a2
                  slt          t5, sp, t5
                  sub          t0, s0, zero
1683:             slliw        a2, ra, 5
                  ori          a6, s2, -1245
                  csrrs        s3, 0x340, s6
                  divw         sp, s1, a6
                  sraw         s11, s4, ra
                  mulhu        t2, ra, t1
                  srlw         t6, t0, s8
                  c.mv         s6, a2
                  sltiu        a1, a4, -910
                  c.andi       s1, 1
                  mulhsu       t1, t1, sp
                  remu         a3, s7, s6
                  beq          s3, s3, 1712f
                  c.mv         s3, s7
                  div          sp, s8, s0
                  csrrs        t5, 0x340, s10
                  c.addw       a2, a0
                  slliw        a6, a0, 2
                  addiw        s8, s6, 1228
                  srl          a4, s4, zero
                  rem          s3, s11, t0
                  c.add        a1, gp
                  sraw         a6, s5, a7
                  c.addi16sp   sp, 48
                  srl          t6, ra, a4
                  c.mv         a4, t1
                  c.bnez       a3, 1729f
                  xor          a4, s11, s0
                  c.addi       t0, 18
1712:             bge          s4, s10, 1730f
                  divu         t6, gp, a2
                  csrrsi       s11, 0x340, 0
                  c.li         s4, 21
                  c.nop
                  and          a1, a4, sp
                  bge          s10, s3, 1735f
                  mulw         s9, t0, zero
                  c.sub        a4, s0
                  c.addiw      t3, -1
                  mulh         s2, zero, a6
                  divu         a6, a4, a4
                  c.add        a7, t3
                  blt          s5, s1, 1740f
                  c.mv         tp, t5
                  sub          sp, s11, a6
                  xori         s2, t2, 1347
1729:             blt          t0, t1, 1748f
1730:             beq          a1, sp, 1735f
                  bgeu         a3, s10, 1735f
                  srliw        t5, s2, 27
                  csrrsi       t4, 0x340, 0
                  rem          zero, a0, t1
1735:             c.nop
                  csrrw        t4, 0x340, s6
                  blt          ra, a1, 1751f
                  and          t2, ra, gp
                  sll          a6, t2, s1
1740:             sra          a1, t3, a0
                  srli         s1, a3, 19
                  lui          s9, 348592
                  c.nop
                  .4byte 0x00100073 # ebreak
                  csrrc        t1, 0x340, gp
                  beq          s7, t5, 1757f
                  c.addi       s0, 17
1748:             c.addiw      t4, -1
                  addiw        s11, t0, 656
                  sll          s5, s8, s9
1751:             nop
                  mulhu        a1, s1, t0
                  c.mv         s5, t2
                  slliw        s4, gp, 18
                  add          s0, a5, t1
                  subw         sp, t5, gp
1757:             sltu         s2, zero, t0
                  c.sub        s1, a0
                  srai         t5, a7, 34
                  addw         gp, t1, t2
                  csrrsi       a1, 0x340, 11
                  c.srai       a3, 7
                  c.xor        a3, a5
                  addw         t2, s0, a2
                  beq          t6, t6, 1773f
                  srliw        a7, s9, 11
                  divu         s5, s4, t0
                  sub          a2, a3, t5
                  c.or         a1, a2
                  sltu         s8, t4, s10
                  ori          sp, t6, 230
                  c.xor        a1, a5
1773:             addiw        t2, ra, -1978
                  bge          ra, s11, 1785f
                  bgeu         s10, s9, 1789f
                  andi         s6, t6, 2041
                  mulhsu       a3, t3, t5
                  and          s5, a5, a7
                  auipc        s6, 435400
                  slli         a7, t5, 63
                  c.addi       s9, -1
                  c.andi       a1, 12
                  mulw         t6, a4, s5
                  and          s9, s8, t0
1785:             csrrsi       t5, 0x340, 17
                  sra          ra, s7, s7
                  csrrsi       a2, 0x340, 0
                  c.addw       a3, a1
1789:             sltu         a6, t6, s0
                  csrrsi       sp, 0x340, 0
                  c.lui        s4, 30
                  srliw        zero, a7, 0
                  remu         zero, a0, t1
                  rem          s3, t5, s10
                  subw         a4, a2, s9
                  and          t4, ra, t2
                  srai         t2, s9, 54
                  divuw        s10, t0, ra
                  divu         s10, s11, s10
                  divw         t2, zero, s11
                  remuw        s0, t1, a3
                  srlw         s9, s7, a2
                  beq          t5, s3, 1808f
                  sub          s2, t1, zero
                  .4byte 0x00100073 # ebreak
                  sltiu        t0, s4, -603
                  sraw         a1, sp, a7
1808:             addi         zero, a4, -1771
                  bge          tp, sp, 1819f
                  csrrsi       s6, 0x340, 0
                  csrrsi       t4, 0x340, 3
                  c.slli       t5, 27
                  beq          zero, sp, 1827f
                  csrrci       a2, 0x340, 21
                  bgeu         zero, a2, 1820f
                  xori         s11, s8, 967
                  c.xor        a2, a5
                  lui          ra, 697648
1819:             beq          s11, s7, 1823f
1820:             slliw        a4, s0, 5
                  csrrci       s4, 0x340, 17
                  slli         sp, s1, 25
1823:             c.add        t2, a4
                  c.nop
                  c.andi       a1, -1
                  sraiw        sp, a3, 9
1827:             srai         a4, a2, 57
                  subw         s1, t4, ra
                  subw         a1, s1, s2
                  srai         gp, s2, 40
                  c.addi       t1, 8
                  nop
                  ori          a4, t5, -891
                  c.addiw      s0, 30
                  divuw        s8, t4, a1
                  c.andi       a1, 2
                  blt          t2, a3, 1847f
                  sll          s3, s9, a3
                  bltu         s10, a2, 1856f
                  add          a2, zero, s1
                  srli         sp, s1, 43
                  sltiu        t3, a0, -711
                  c.and        a1, s1
                  nop
                  srlw         a6, s2, a4
                  c.slli       t0, 25
1847:             slti         s0, zero, 1905
                  c.add        t6, a4
                  andi         a2, ra, 1586
                  srli         t1, s5, 59
                  xor          s5, s4, s11
                  addw         s9, a5, t6
                  c.addi16sp   sp, -16
                  andi         t4, s4, 1904
                  ori          ra, s9, 1882
1856:             ori          s11, t6, -1885
                  srai         t5, sp, 63
                  sll          s10, tp, s4
                  .4byte 0x00100073 # ebreak
                  c.add        a7, s0
                  div          t6, ra, s7
                  mul          t5, zero, a4
                  c.ebreak;c.nop;
                  c.mv         s8, gp
                  bltu         s5, t3, 1882f
                  csrrc        s6, 0x340, a3
                  sll          a3, s5, a2
                  divw         s4, t0, t6
                  csrrwi       s10, 0x340, 14
                  bge          s7, s2, 1874f
                  addw         a4, s3, s1
                  mulhu        t1, s8, a3
                  lui          s0, 384310
1874:             div          s5, a0, gp
                  .4byte 0x00100073 # ebreak
                  andi         zero, t5, 204
                  andi         s11, ra, -810
                  sll          t4, s2, s4
                  slli         sp, gp, 59
                  c.andi       a2, 16
                  mulhsu       t6, t5, s10
1882:             mulhu        a3, a4, s3
                  rem          a3, t3, t5
                  c.andi       s0, 0
                  slli         tp, zero, 52
                  bltu         zero, s2, 1894f
                  nop
                  c.srai       s1, 10
                  add          s5, a3, s3
                  bge          a0, t0, 1904f
                  add          gp, s10, a3
                  srli         s9, ra, 60
                  c.or         a4, a2
1894:             csrrs        s2, 0x340, s2
                  bltu         s3, s9, 1898f
                  c.subw       a3, a0
                  c.subw       s1, s1
1898:             fence
                  c.andi       a2, -1
                  bgeu         s5, a1, 1914f
                  csrrwi       a7, 0x340, 2
                  c.addi16sp   sp, 48
                  slti         a4, t0, -1330
1904:             bgeu         a0, a4, 1922f
                  c.addi       a4, 23
                  c.slli       t5, 18
                  c.or         a4, a4
                  c.mv         s8, a3
                  beq          s6, a0, 1920f
                  c.li         s0, -1
                  xor          s10, a0, t2
                  xor          t3, t5, s7
                  auipc        s2, 696413
1914:             addi         s1, s11, 1052
                  subw         a2, s1, t1
                  csrrsi       a6, 0x340, 0
                  srlw         zero, t2, t5
                  srli         tp, s6, 59
                  csrrsi       sp, 0x340, 21
1920:             bltu         s3, t1, 1935f
                  sra          a6, a5, t3
1922:             addw         t6, tp, a2
                  divuw        s5, s2, t6
                  c.or         s0, a1
                  srai         t4, t5, 40
                  sltiu        s5, a4, -35
                  srli         s10, gp, 43
                  addw         zero, s0, s3
                  sra          t5, a5, t6
                  c.subw       s1, a4
                  c.li         a3, 10
                  blt          t3, s5, 1952f
                  c.addw       a4, a1
                  sllw         ra, s4, tp
1935:             nop
                  c.addw       s1, a2
                  bltu         a1, t1, 1949f
                  or           t1, a0, t0
                  c.ebreak;c.nop;
                  c.sub        a4, a5
                  or           t4, s8, a3
                  sub          t4, a1, gp
                  add          t2, a4, a0
                  c.bnez       s0, 1963f
                  slli         s8, a7, 2
                  rem          t6, s1, tp
                  xori         s1, s8, -1279
                  ori          s6, a2, -593
1949:             beq          s9, t1, 1968f
                  lui          s10, 339699
                  bgeu         s4, s5, 1960f
                  la           a4, region_1+1645 #start riscv_hazard_instr_stream_8
                  lb           a7, -14(a4)
                  lb           s2, 12(a4)
                  remuw        a7, s2, s1
                  c.or         s1, s1
                  c.addi       gp, -1
                  addiw        s6, a7, -1822
                  lb           a7, 16(a4)
                  sb           s8, 0(a4)
                  c.andi       s1, -1
                  or           s6, s2, a7
                  lb           s6, -12(a4)
                  lhu          s6, -11(a4)
                  sb           s6, -11(a4)
                  lb           s1, -16(a4)
                  c.ebreak;c.nop;
                  sllw         s2, s8, s1
                  lbu          s2, -9(a4)
                  lwu          s8, -5(a4)
                  mulw         s6, s6, s2
                  divu         s1, s1, s8
                  sh           s1, 9(a4)
                  sb           gp, 8(a4)
                  lbu          gp, 5(a4)
                  c.addiw      a7, -1
                  c.li         gp, 19
                  sraiw        gp, s8, 8
                  lbu          s2, 4(a4)
                  sb           s2, 16(a4)
                  sh           s6, 7(a4)
                  csrrc        a7, 0x340, s2
                  lb           a7, 10(a4)
                  csrrs        s6, 0x340, s1
                  andi         a7, s6, 1209
                  lbu          s1, 16(a4)
                  mulw         s8, s2, s2
                  csrrwi       s2, 0x340, 2
                  lb           s1, 6(a4)
                  lwu          s6, -5(a4)
                  fence.i
                  remw         s1, s1, a7
                  sb           s2, 10(a4)
                  lb           s8, -6(a4)
                  mulhsu       s2, s8, s2
                  sh           s8, 15(a4)
                  lhu          gp, 15(a4)
                  mulhsu       s1, s1, s1
                  sraw         s2, s8, a7
                  lbu          s2, -6(a4)
                  c.sub        s1, s1
                  divuw        s8, s1, s8
                  addiw        s6, s2, -1075
                  csrrs        s8, 0x340, s8
                  div          s2, a7, gp
                  add          s6, s6, s2
                  c.mv         s8, s2
                  sb           a7, -6(a4)
                  lh           gp, -3(a4) #end riscv_hazard_instr_stream_8
1952:             mulhsu       s0, s11, t0
                  c.addi4spn   a2, sp, 528
                  slliw        t0, s5, 28
                  .4byte 0x00100073 # ebreak
                  bne          t3, s0, 1973f
                  c.addi4spn   s1, sp, 192
                  c.sub        a1, s1
                  mulhu        gp, t3, s3
1960:             divuw        s11, s4, s7
                  c.srai       a4, 8
                  c.and        s1, a1
1963:             csrrc        t0, 0x340, a4
                  c.srli       a3, 6
                  blt          tp, s11, 1967f
                  c.xor        s1, a2
1967:             addi         s9, s8, -109
1968:             divuw        s5, a4, s1
                  slti         t4, s1, 297
                  slli         s9, t6, 1
                  div          a4, ra, t3
                  bgeu         s11, a3, 1988f
1973:             c.mv         s3, t3
                  sllw         a2, s4, a1
                  sraw         s11, s7, s0
                  csrrw        a7, 0x340, t6
                  addi         t3, a3, -1304
                  ori          zero, s6, -279
                  remw         tp, a4, s8
                  sraw         a4, s8, a0
                  c.li         t0, -1
                  sraw         t4, t1, sp
                  mul          t6, zero, s3
                  rem          a7, sp, a6
                  sra          s4, t0, t1
                  slti         t1, t5, -553
                  nop
1988:             sll          s0, t2, zero
                  fence
                  blt          s8, s6, 2001f
                  addiw        s6, ra, 1335
                  c.li         t2, 18
                  c.lui        a4, 6
                  addw         t5, s6, s0
                  fence.i
                  csrrw        ra, 0x340, ra
                  c.andi       a3, 17
                  mulhsu       s0, a2, t6
                  csrrsi       s0, 0x340, 0
                  bgeu         s3, t5, 2014f
2001:             sra          a7, s8, s6
                  or           s10, s8, s11
                  slt          s1, t5, s6
                  remuw        s3, s0, t0
                  c.srli       s0, 23
                  remw         t5, t3, s0
                  bgeu         a4, t6, 2026f
                  div          a4, t6, a2
                  slli         s2, a6, 51
                  sllw         s4, tp, s7
                  blt          s4, t4, 2022f
                  csrrwi       ra, 0x340, 25
                  fence
2014:             sltu         a1, s11, tp
                  mul          a1, s1, s5
                  sub          gp, s10, a4
                  ori          zero, s11, 1092
                  c.addi16sp   sp, 432
                  c.nop
                  c.nop
                  sra          a3, a7, a4
2022:             mulh         s11, a0, s1
                  csrrsi       sp, 0x340, 0
                  nop
                  c.and        s0, a2
2026:             c.addiw      s9, 11
                  csrrw        s3, 0x340, tp
                  c.slli       s9, 16
                  c.srai       a3, 11
                  nop
                  lui          ra, 368859
                  sll          s2, tp, a1
                  mulh         t2, s7, a4
                  fence.i
                  c.mv         t2, s3
                  divu         s11, gp, a2
                  csrrsi       t6, 0x340, 12
                  csrrs        gp, 0x340, s10
                  slli         t6, a0, 16
                  c.ebreak;c.nop;
                  add          t2, tp, gp
                  csrrsi       a3, 0x340, 29
                  srai         t0, t5, 33
                  divu         gp, a4, s3
                  mulh         s10, s3, s8
                  remuw        t1, a3, s3
                  mulw         a3, t5, t0
                  slliw        t2, t1, 25
                  mulhu        t5, t5, s11
                  sltiu        a6, t2, 1470
                  addi         gp, tp, 1477
                  sll          a4, a2, a4
                  c.andi       a4, 3
                  remuw        a1, t1, s9
                  srliw        t5, s3, 15
                  .4byte 0x00100073 # ebreak
                  c.addw       s1, a1
                  c.lui        s0, 5
                  srliw        sp, a2, 31
                  c.add        t1, a4
                  csrrsi       tp, 0x340, 0
                  c.srai       s0, 12
                  blt          a4, s4, 2078f
                  rem          s11, s10, a3
                  nop
                  c.mv         t5, t3
                  c.and        s0, s1
                  c.or         a4, a0
                  sra          a3, a2, t2
                  srai         a6, s1, 29
                  c.mv         tp, t3
                  div          a4, s5, a6
                  slliw        s1, s2, 12
                  c.subw       a4, a2
                  c.nop
                  c.slli       a3, 3
                  blt          a5, zero, 2095f
2078:             fence
                  mulhu        s1, sp, s7
                  xori         t1, s3, 416
                  csrrs        a6, 0x340, s11
                  auipc        t4, 859035
                  remu         s6, a3, sp
                  fence.i
                  c.addiw      s3, -1
                  lui          sp, 958044
                  bltu         a6, a7, 2092f
                  c.srai       a1, 10
                  remuw        t0, s4, t3
                  mulhu        s5, s8, s5
                  c.andi       a4, 31
2092:             blt          a3, s8, 2110f
                  c.subw       a2, a0
                  slliw        s3, t6, 9
2095:             addiw        s10, tp, 348
                  c.ebreak;c.nop;
                  c.or         a4, a2
                  c.sub        a1, s1
                  or           a6, t3, s11
                  .4byte 0x00100073 # ebreak
                  c.beqz       a3, 2108f
                  remw         tp, t2, ra
                  remw         a6, zero, s3
                  lui          a4, 674583
                  sllw         ra, a0, a5
                  c.subw       a3, a0
                  slt          gp, sp, a6
2108:             c.subw       a1, a1
                  mulhsu       t2, a5, s0
2110:             slti         s6, t0, 639
                  srai         s9, a5, 58
                  fence
                  c.sub        a3, s0
                  sll          ra, s3, s10
                  mulw         s3, s11, a6
                  bge          t6, s3, 2131f
                  remu         t2, s11, sp
                  la           s2, region_0+1549 #start load_store_instr_stream_4
                  la           a6, region_0+1710 #start load_store_instr_stream_2
                  lb           t6, -7(a6)
                  la           s3, region_0+519 #start load_store_instr_stream_0
                  sw           s9, -14(a6)
                  lb           s1, 48(s2)
                  lb           t3, 720(s3)
                  la           t4, region_0+1866 #start load_store_instr_stream_1
                  la           t5, region_0+1311 #start load_store_instr_stream_3
                  sb           zero, 29(t4)
                  lbu          s6, 635(s3)
                  sb           s5, 46(s2)
                  sb           s4, -40(s2)
                  lhu          t2, 32(t4)
                  lb           s10, 15(a6)
                  lhu          t0, -27(s2)
                  lhu          a1, -217(t5)
                  lh           t0, 859(s3)
                  lb           t2, 202(t5)
                  lb           a1, -12(s2)
                  lh           a1, 38(t4)
                  lbu          s1, 74(s3)
                  lbu          tp, 50(s2)
                  sb           s8, 28(t5)
                  lb           t6, -8(a6)
                  sh           tp, 107(t5)
                  lbu          gp, 2(a6)
                  lb           a1, 11(t4)
                  sb           s2, 14(s2)
                  lbu          a7, 1242(s3)
                  lb           s4, -9(a6)
                  sb           a0, -64(s2)
                  lbu          zero, 1(a6)
                  sh           s5, 7(s2)
                  lb           s4, 976(s3)
                  lb           t2, 14(t5)
                  lbu          t1, 5(a6)
                  sb           s7, -101(t5)
                  lbu          ra, 138(s3)
                  lbu          s10, 9(a6) #end load_store_instr_stream_2
                  lhu          a3, -57(t5)
                  lw           s10, -21(s2) #end load_store_instr_stream_4
                  sb           s10, -42(t5) #end load_store_instr_stream_3
                  lbu          s0, -10(t4) #end load_store_instr_stream_1
                  lb           s0, 212(s3) #end load_store_instr_stream_0
                  srliw        s8, t1, 11
                  csrrwi       a3, 0x340, 31
                  xori         tp, t1, -431
                  and          tp, a6, s11
                  sraiw        s3, tp, 8
                  .4byte 0x00100073 # ebreak
                  bne          a5, s4, 2138f
                  slt          tp, tp, t0
                  sraiw        a2, a1, 15
                  c.addw       a1, s0
                  divu         t0, a6, gp
                  mulhu        t1, a7, zero
                  sllw         a2, zero, s3
2131:             c.ebreak;c.nop;
                  c.addi4spn   a1, sp, 352
                  mulw         tp, t3, s2
                  c.or         a3, a5
                  c.srai       a2, 29
                  bltu         s7, ra, 2147f
                  auipc        s9, 651562
2138:             ori          s10, s2, -1618
                  bge          s11, a7, 2153f
                  c.addi       gp, 2
                  sraiw        s4, a7, 15
                  c.sub        a3, a0
                  slli         s9, s0, 10
                  sllw         s5, s3, s6
                  mulhsu       t3, s10, s10
                  c.add        s3, a3
2147:             divu         s8, t5, tp
                  andi         t4, s2, 971
                  slli         sp, t4, 33
                  c.beqz       s1, 2159f
                  remuw        s5, a2, zero
                  c.srli       a1, 4
2153:             xor          t5, t2, s6
                  mulhsu       s11, t6, ra
                  ori          s0, t0, -836
                  csrrw        s4, 0x340, a5
                  bge          a3, t3, 2173f
                  c.sub        a2, a2
2159:             c.beqz       a4, 2170f
                  rem          s9, s5, s8
                  slliw        a3, s0, 17
                  mul          t0, a3, a6
                  c.addw       a3, s1
                  c.bnez       a2, 2182f
                  andi         t2, ra, -1444
                  mulhu        s9, a1, s10
                  and          t2, s9, a1
                  c.xor        a3, a2
                  c.srli       a2, 23
2170:             c.li         tp, 29
                  slti         a3, s2, 828
                  mul          s11, sp, s7
2173:             mulhu        a2, sp, s2
                  nop
                  slt          zero, a5, a4
                  c.bnez       a1, 2186f
                  andi         s9, s10, -632
                  c.addw       a3, a1
                  c.addi16sp   sp, -16
                  sra          s3, a5, t6
                  slli         a2, s10, 30
2182:             csrrsi       sp, 0x340, 11
                  csrrwi       t5, 0x340, 0
                  sltu         a6, t4, t6
                  c.addw       a1, s1
2186:             beq          t2, t6, 2198f
                  c.li         t6, 27
                  c.andi       s1, -1
                  srai         t1, a6, 4
                  fence
                  csrrw        a2, 0x340, zero
                  sllw         s2, t6, s0
                  mul          a7, a0, sp
                  fence
                  slt          s5, a1, a4
                  or           t4, t5, s2
                  c.and        a3, a1
2198:             sltiu        t3, a5, -184
                  remu         t4, s3, s2
                  c.andi       a1, 4
                  and          s1, gp, tp
                  divw         a1, t4, s2
                  sub          s0, s4, s11
                  csrrw        s4, 0x340, t5
                  c.addiw      s10, -1
                  remw         s10, s4, s8
                  bltu         t0, s6, 2211f
                  nop
                  csrrc        t5, 0x340, ra
                  c.andi       s1, 11
2211:             sllw         s9, a3, a5
                  xor          zero, t5, s8
                  beq          t6, tp, 2230f
                  sraw         tp, s1, s6
                  c.lui        s5, 10
                  csrrw        a2, 0x340, s3
                  la           t3, region_1+1761 #start riscv_load_store_hazard_instr_stream_10
                  lb           s5, -22(t3)
                  lbu          gp, -22(t3)
                  addiw        a1, s8, 1080
                  lbu          a7, -22(t3)
                  lb           a2, -22(t3)
                  lbu          s3, -22(t3)
                  sb           s0, -22(t3)
                  lb           zero, -22(t3)
                  lbu          a6, -22(t3)
                  remw         a3, sp, s11
                  sb           s8, 22(t3)
                  lbu          s2, 22(t3)
                  sb           a2, 22(t3)
                  nop
                  c.ebreak;c.nop;
                  c.add        sp, s8
                  sb           s4, 22(t3)
                  srl          s8, a3, a1
                  fence.i
                  sb           t3, 22(t3)
                  sb           ra, 22(t3) #end riscv_load_store_hazard_instr_stream_10
                  sra          t0, sp, s2
                  subw         s6, t2, t1
                  divuw        gp, sp, t3
                  and          s8, s2, a0
                  c.bnez       s1, 2235f
                  c.or         a2, a3
                  srl          s5, t4, s8
                  ori          zero, s1, -592
                  addw         s4, s7, t6
                  csrrs        t2, 0x340, s2
                  xor          a3, s6, tp
                  divuw        ra, t4, gp
                  c.xor        s1, s0
2230:             c.mv         t0, gp
                  sra          s1, a3, t4
                  subw         sp, a5, gp
                  csrrsi       s5, 0x340, 18
                  srliw        a2, t3, 13
2235:             rem          a4, gp, a0
                  divw         s8, t3, s2
                  bgeu         a2, gp, 2254f
                  slliw        s2, a7, 19
                  srli         ra, t6, 26
                  sltiu        t2, t1, -1109
                  mulhu        s1, s0, a0
                  c.addi16sp   sp, 128
                  sub          s3, s5, s2
                  addi         t1, a1, -1348
                  c.andi       a3, -1
                  csrrsi       a4, 0x340, 0
                  xor          sp, s10, s9
                  blt          s0, s10, 2263f
                  mulw         a4, s2, a0
                  divw         zero, sp, a5
                  addw         t2, ra, zero
                  c.lui        s11, 16
                  c.xor        a4, a3
2254:             auipc        t6, 213531
                  addiw        t1, t5, 549
                  mulh         a2, t5, t0
                  addw         s3, s3, sp
                  c.srli       a1, 20
                  sllw         s3, zero, gp
                  c.addiw      t2, 22
                  sraiw        s2, s5, 26
                  beq          t4, s10, 2265f
2263:             c.slli       t4, 28
                  c.addw       s1, a2
2265:             sraw         s5, s11, t3
                  or           a4, a3, t6
                  sraw         t3, t6, a2
                  c.beqz       a4, 2276f
                  c.sub        s1, a3
                  bltu         ra, t3, 2289f
                  c.or         a1, a5
                  c.lui        s3, 25
                  add          a4, s6, s10
                  c.xor        a1, a3
                  fence.i
2276:             csrrsi       zero, 0x340, 0
                  andi         s9, a4, 391
                  sll          s10, a2, s0
                  c.addi       s6, 24
                  c.addi       a4, 4
                  bgeu         a7, s6, 2288f
                  csrrc        a7, 0x340, s1
                  sll          a3, s0, tp
                  rem          t6, s6, s11
                  lui          s0, 1013348
                  c.mv         t1, a5
                  mulh         t2, a7, t6
2288:             mul          sp, s7, s6
2289:             srli         s0, s11, 43
                  add          s0, s0, a0
                  lui          s6, 836506
                  divuw        t0, gp, t0
                  c.ebreak;c.nop;
                  xor          s2, a2, s10
                  addw         s9, t5, a3
                  add          t2, a1, s7
                  csrrsi       tp, 0x340, 0
                  divw         t2, t2, a6
                  c.add        s6, s6
                  sraw         t5, tp, s4
                  or           t6, a7, s7
                  or           a1, t2, s9
                  lui          gp, 862717
                  srai         sp, s7, 56
                  sraiw        s10, gp, 3
                  bne          s2, a3, 2308f
                  rem          t3, t2, a3
2308:             csrrci       s5, 0x340, 0
                  slt          a1, a6, t0
                  divw         s0, t5, s6
                  divw         t2, t5, zero
                  sll          s4, t4, a3
                  ori          a7, a6, 503
                  sra          t0, t3, a0
                  fence
                  c.addi16sp   sp, -16
                  nop
                  c.ebreak;c.nop;
                  mulhu        a1, a6, s9
                  c.addw       s1, a2
                  fence
                  csrrs        sp, 0x340, s7
                  addi         t5, a6, -1493
                  c.lui        ra, 1
                  mul          a6, t0, t1
                  divuw        s5, s0, s4
                  srliw        t1, a4, 1
                  c.nop
                  div          a6, t5, t0
                  fence
                  mul          ra, s4, s8
                  c.and        a2, a2
                  divuw        sp, s9, t5
                  addi         t2, s7, 917
                  slli         s8, a1, 63
                  blt          t5, t4, 2354f
                  mulhu        tp, ra, a3
                  fence.i
                  addiw        a6, t0, -1382
                  addiw        s6, s3, 785
                  remuw        s8, s4, s10
                  c.addw       s1, a2
                  c.or         s1, a0
                  sub          t6, a4, s4
                  c.slli       sp, 17
                  sra          tp, s8, a5
                  csrrw        s2, 0x340, a1
                  srai         a3, a0, 30
                  c.or         s0, a4
                  slti         tp, a2, -106
                  csrrsi       s6, 0x340, 0
                  sra          sp, t0, s2
                  xori         a7, a7, 160
2354:             remw         a4, s7, a7
                  sltu         a4, s9, s0
                  c.lui        s2, 6
                  c.and        a2, a3
                  c.subw       a1, a0
                  remuw        t1, t0, tp
                  slti         s8, a7, 79
                  csrrwi       a7, 0x340, 11
                  csrrs        t5, 0x340, a5
                  srlw         a1, s7, a4
                  andi         s11, s7, -1656
                  fence.i
                  divw         s4, gp, a1
                  bltu         t0, t5, 2385f
                  c.and        s0, a5
                  xor          a3, s2, a2
                  sraiw        t5, a2, 11
                  c.addw       s0, a1
                  c.li         a7, 2
                  csrrsi       a1, 0x340, 0
                  slti         s11, s10, -1387
                  bgeu         t0, s10, 2394f
                  div          s0, s5, t5
                  srai         zero, a6, 39
                  divw         s8, s7, a0
                  divw         t4, s11, a4
                  c.addiw      t6, -1
                  divw         t2, s4, sp
                  remw         s3, a0, s11
                  c.addiw      s11, 0
                  beq          s1, s2, 2404f
2385:             c.li         s5, -1
                  srli         ra, a6, 52
                  mulhu        s4, t6, s0
                  c.bnez       a3, 2393f
                  slliw        t4, a1, 19
                  csrrci       gp, 0x340, 27
                  sraw         a3, s2, a3
                  ori          s8, a4, 1990
2393:             csrrsi       tp, 0x340, 0
2394:             fence.i
                  bne          t3, zero, 2399f
                  c.ebreak;c.nop;
                  c.and        a1, a1
                  lui          s6, 557724
2399:             fence.i
                  srl          sp, s10, t5
                  bne          s7, a4, 2420f
                  bne          s10, s4, 2407f
                  andi         s8, t5, -1814
2404:             andi         t1, a2, -165
                  remu         a7, t0, s2
                  xor          a6, s3, sp
2407:             and          s4, t0, t6
                  lui          t2, 178551
                  csrrci       t3, 0x340, 27
                  csrrci       a4, 0x340, 0
                  sll          sp, ra, s0
                  remu         a3, t1, s8
                  c.ebreak;c.nop;
                  srl          t2, t1, a3
                  sltu         sp, s7, t1
                  mulhsu       a2, s5, s7
                  auipc        a1, 1021617
                  sll          a6, gp, s4
                  sraw         a6, t4, t0
2420:             subw         t1, sp, tp
                  auipc        a6, 539465
                  srliw        a7, s1, 8
                  c.xor        a1, s1
                  sraw         a1, s4, s2
                  subw         s4, s11, t4
                  srai         a2, s1, 12
                  xori         a2, s4, 305
                  sraiw        a3, t5, 7
                  nop
                  bge          a7, a7, 2441f
                  div          a2, t3, zero
                  sraw         s8, s10, a2
                  auipc        a2, 379346
                  remuw        t3, s1, a0
                  c.srli       a2, 6
                  lui          s11, 91681
                  c.add        t5, a1
                  rem          t2, ra, s2
                  divw         s6, a2, a6
                  mulw         a4, gp, a6
2441:             mulhsu       sp, tp, a4
                  mul          t0, gp, s11
                  c.addw       a3, a0
                  mul          zero, a5, gp
                  c.beqz       a4, 2462f
                  mulw         a4, t4, a3
                  addi         s8, s11, -1248
                  c.srai       a4, 21
                  sraw         a1, t1, t6
                  bgeu         s0, s3, 2464f
                  auipc        t0, 650009
                  auipc        s1, 735523
                  addiw        a6, zero, 1336
                  divw         a3, s0, s11
                  c.xor        a3, a4
                  remuw        s1, t3, s7
                  bltu         t0, s9, 2468f
                  c.bnez       s0, 2472f
                  sltiu        s8, s2, 1559
                  mul          t5, s11, a7
                  sraiw        s10, tp, 11
2462:             remw         s9, t5, s6
                  bgeu         s2, t3, 2477f
2464:             ori          s10, sp, -1583
                  csrrwi       t6, 0x340, 26
                  divuw        t2, s7, a3
                  sra          t1, t2, zero
2468:             sub          t6, a3, s11
                  mulhsu       s9, t0, a7
                  c.addiw      a7, -1
                  .4byte 0x00100073 # ebreak
2472:             sll          s6, t5, a0
                  mulw         a3, a0, t1
                  srl          a4, t3, t1
                  add          a1, a6, a1
                  c.lui        s10, 1
2477:             sltu         a3, a6, ra
                  mulh         s6, t1, s9
                  c.or         a1, s1
                  add          s6, a4, s5
                  sllw         a6, a2, ra
                  slliw        tp, ra, 20
                  mulw         s10, tp, t0
                  c.addi       a6, -1
                  addiw        t6, s10, 1474
                  c.li         tp, 28
                  c.lui        a1, 5
                  mulhsu       s2, s2, s8
                  c.lui        ra, 1
                  srai         s2, s4, 45
                  add          s10, s6, t2
                  c.add        s5, s4
                  bgeu         s9, a7, 2513f
                  and          s11, tp, s2
                  mul          s4, s6, s2
                  xori         t3, a3, 1848
                  c.li         sp, 17
                  sra          ra, tp, gp
                  div          a6, t1, t2
                  bgeu         a6, s9, 2519f
                  csrrsi       s1, 0x340, 16
                  ori          s4, t5, -1752
                  c.srai       a4, 7
                  mul          t3, a3, gp
                  c.add        t3, t5
                  c.addw       a3, s0
                  slli         s1, a6, 6
                  mulh         s3, a6, t5
                  mulhsu       sp, s4, t2
                  c.mv         t4, s0
                  srlw         a2, tp, a4
                  mulhu        t3, a0, s10
2513:             csrrw        t4, 0x340, t3
                  srai         a4, t1, 15
                  fence.i
                  sltu         a6, t3, sp
                  add          s5, s11, s5
                  csrrw        a3, 0x340, s6
2519:             xori         a4, s8, 282
                  c.srli       a3, 25
                  csrrw        zero, 0x340, a4
                  xori         s1, a5, -1107
                  bltu         s9, s8, 2538f
                  slti         t6, a7, -1568
                  slti         s10, t0, -1861
                  c.or         a1, a1
                  slti         t0, s8, -1230
                  divuw        s11, tp, t1
                  slt          s11, a2, s7
                  bge          s0, s8, 2548f
                  srai         a4, t6, 41
                  csrrsi       s11, 0x340, 0
                  or           t6, t3, a3
                  ori          s3, gp, 1534
                  c.add        t0, s9
                  bgeu         s5, s9, 2547f
                  csrrw        s1, 0x340, a7
2538:             bltu         s9, a0, 2542f
                  fence
                  xor          t1, s2, s2
                  csrrwi       zero, 0x340, 18
2542:             addiw        a2, s10, 1955
                  beq          s0, s2, 2550f
                  c.addi4spn   s1, sp, 224
                  srliw        a7, a5, 14
                  c.subw       a3, a2
2547:             subw         ra, s3, tp
2548:             c.addiw      a3, 21
                  or           a2, s5, t5
2550:             c.mv         t0, s11
                  c.srli       a3, 10
                  lui          t5, 802430
                  slti         tp, zero, 1226
                  csrrs        a4, 0x340, a3
                  c.andi       a2, 23
                  mulw         gp, a4, a6
                  c.andi       a2, 7
                  c.bnez       s1, 2577f
                  c.srli       s0, 13
                  lui          s4, 827020
                  c.nop
                  addiw        sp, s4, -2024
                  c.subw       a4, a3
                  mulw         s5, t3, a6
                  srai         t5, a0, 30
                  blt          s0, a5, 2571f
                  addiw        t6, a6, 51
                  srli         sp, s2, 24
                  mul          s6, s0, tp
                  c.lui        a1, 7
2571:             c.srai       a3, 16
                  blt          zero, a4, 2588f
                  subw         gp, a4, ra
                  srlw         t3, a1, s8
                  slt          s4, a4, a1
                  bgeu         s11, s1, 2587f
2577:             c.lui        tp, 3
                  or           s6, s5, zero
                  rem          s10, t4, s9
                  blt          t2, t5, 2588f
                  c.srai       a2, 1
                  c.addi4spn   s1, sp, 880
                  csrrwi       t2, 0x340, 16
                  csrrc        s10, 0x340, s0
                  c.subw       s0, s0
                  c.srai       s0, 10
2587:             addw         t4, a4, zero
2588:             c.mv         a1, s10
                  remw         s6, a3, t1
                  addiw        tp, gp, -1806
                  andi         t0, t4, 1649
                  c.or         s1, a1
                  c.beqz       a2, 2605f
                  mulhsu       s10, a0, a3
                  slli         s10, s4, 32
                  c.addi       s6, -1
                  c.slli       a1, 29
                  subw         t3, a0, s10
                  sra          s10, s2, s1
                  sraiw        s9, s2, 28
                  divuw        s8, t1, tp
                  csrrw        gp, 0x340, a0
                  c.addw       s0, a5
                  c.addw       s1, s1
2605:             lui          a3, 904413
                  lui          a7, 581624
                  slti         sp, sp, -1130
                  mulh         s0, a1, t0
                  rem          s4, s6, s5
                  csrrwi       s3, 0x340, 4
                  c.ebreak;c.nop;
                  divuw        a1, a5, tp
                  c.srli       a2, 8
                  mulw         zero, s0, t6
                  csrrw        s3, 0x340, s2
                  bge          s10, s0, 2631f
                  c.addw       s1, a0
                  csrrci       s2, 0x340, 0
                  c.addi4spn   a2, sp, 720
                  c.slli       a2, 13
                  xor          a2, tp, a7
                  add          t3, t0, s4
                  c.addiw      a6, -1
                  srli         s0, ra, 47
                  c.sub        a2, a0
                  c.or         a1, s0
                  srlw         t5, sp, zero
                  mulh         gp, a2, zero
                  c.lui        s10, 13
                  mulw         gp, s11, s10
2631:             c.addiw      s4, 12
                  remw         a1, t6, a3
                  remw         t4, s3, a0
                  c.srli       a2, 1
                  mulhsu       sp, s3, t5
                  mulh         s11, t1, zero
                  sltu         s8, s1, a0
                  c.slli       s11, 28
                  c.mv         s0, ra
                  sub          zero, t1, s7
                  c.nop
                  fence.i
                  fence.i
                  sltiu        s1, s10, -983
                  slli         a4, sp, 21
                  divuw        s0, t4, s3
                  c.srli       s0, 31
                  srl          sp, a3, s11
                  and          s0, a3, t6
                  srliw        a1, t1, 17
                  nop
                  c.and        s1, a4
                  divu         sp, s3, s9
                  slli         s8, t0, 58
                  rem          s1, t1, s9
                  mulhsu       ra, a2, s2
                  .4byte 0x00100073 # ebreak
                  sraiw        s8, a7, 13
                  csrrw        s6, 0x340, a7
                  c.beqz       a2, 2663f
                  mulh         a6, s1, t5
                  c.bnez       s1, 2680f
2663:             srai         t0, s1, 23
                  slli         t6, sp, 21
                  fence.i
                  or           t6, t5, t6
                  csrrsi       t2, 0x340, 0
                  csrrsi       s5, 0x340, 26
                  c.lui        ra, 22
                  or           s3, a2, sp
                  bne          t3, a4, 2689f
                  c.addiw      a2, -1
                  csrrci       a1, 0x340, 0
                  divw         t2, s0, gp
                  c.ebreak;c.nop;
                  csrrci       gp, 0x340, 0
                  c.beqz       a2, 2679f
                  fence
2679:             bne          a2, t6, 2689f
2680:             slliw        t0, a6, 19
                  c.slli       gp, 5
                  blt          t1, zero, 2699f
                  ori          s5, a7, -1129
                  nop
                  mulhsu       a3, zero, a1
                  sltu         t2, a6, s10
                  srliw        t0, tp, 6
                  c.andi       s1, -1
2689:             c.ebreak;c.nop;
                  bge          t5, tp, 2699f
                  subw         t0, a1, tp
                  subw         t5, t3, s2
                  mulh         a2, ra, s4
                  divuw        s6, a5, s1
                  divu         t4, t5, a5
                  div          sp, t4, t2
                  xori         s10, zero, 1947
                  csrrc        t4, 0x340, s9
2699:             lui          zero, 745686
                  auipc        t0, 632622
                  bltu         s4, t1, 2705f
                  c.and        a3, a4
                  lui          t6, 240426
                  ori          s0, s4, -688
2705:             xori         t3, t4, 223
                  srli         s10, s11, 52
                  mulhu        t0, a5, s0
                  csrrwi       t0, 0x340, 20
                  srlw         s4, t0, a0
                  c.slli       t2, 5
                  c.addi16sp   sp, 240
                  remu         a7, t3, t0
                  addiw        zero, tp, -1149
                  ori          t6, s9, 113
                  srli         s4, zero, 16
                  c.ebreak;c.nop;
                  c.lui        t6, 7
                  nop
                  sraw         t5, s9, t3
                  bgeu         s7, t2, 2737f
                  bgeu         s3, a7, 2740f
                  subw         s2, s2, t0
                  divuw        gp, s8, t4
                  divuw        s4, s0, t4
                  rem          a3, s3, zero
                  srli         a6, ra, 9
                  csrrci       a3, 0x340, 27
                  c.andi       a4, 7
                  rem          s10, t5, s10
                  c.mv         a6, s3
                  sll          s8, s6, t0
                  c.sub        a3, a0
                  nop
                  srliw        t1, s6, 22
                  lui          a2, 958105
                  remw         s2, zero, s2
2737:             srai         s2, a0, 40
                  sub          t4, ra, s11
                  c.addw       s0, a2
2740:             fence.i
                  c.addi       s5, -1
                  c.addw       s0, s0
                  auipc        s4, 12686
                  csrrwi       s3, 0x340, 31
                  c.li         s2, 22
                  xori         s1, s9, -1738
                  sltu         s8, a3, t1
                  mulw         t3, s8, s9
                  and          a2, t2, a5
                  mulhsu       a2, tp, a2
                  sraw         t6, s3, a0
                  sllw         s10, t4, s3
                  srli         s8, sp, 35
                  c.slli       t3, 3
                  mul          t5, zero, gp
                  bltu         a3, t3, 2761f
                  and          s0, a0, t3
                  divuw        ra, t3, s8
                  c.slli       t5, 31
                  csrrci       t1, 0x340, 19
2761:             remu         s11, t3, tp
                  csrrs        s5, 0x340, t3
                  div          t2, s10, s11
                  c.or         s1, a5
                  srai         s1, a6, 13
                  csrrsi       s8, 0x340, 9
                  addi         s11, gp, -765
                  or           s9, ra, t4
                  c.addi       a4, 14
                  slli         a3, ra, 44
                  bltu         t0, tp, 2788f
                  c.lui        t3, 28
                  nop
                  sub          t0, t0, s10
                  bgeu         s7, s2, 2794f
                  c.ebreak;c.nop;
                  xori         a2, t4, 1785
                  slliw        s1, t6, 23
                  sra          t0, a0, a6
                  csrrci       s9, 0x340, 0
                  c.addiw      s4, 28
                  c.addiw      a3, 7
                  sllw         s0, s9, s11
                  c.and        s0, s1
                  srai         s3, a6, 22
                  c.slli       sp, 7
                  addiw        sp, t1, -1311
2788:             auipc        tp, 291355
                  c.or         a2, a2
                  sraiw        a6, s8, 14
                  divw         s3, s11, s3
                  divuw        s0, s11, s10
                  bge          s5, gp, 2810f
2794:             c.add        s1, s4
                  srl          a3, a4, s8
                  subw         a4, t3, t0
                  bne          s10, t5, 2808f
                  c.lui        s10, 2
                  sll          s0, s11, t4
                  addi         s2, tp, -2020
                  mul          t5, ra, a2
                  srlw         t4, s3, s11
                  blt          t0, s5, 2820f
                  srliw        gp, gp, 28
                  c.addiw      t5, -1
                  sraiw        s8, t3, 30
                  add          s8, sp, t3
2808:             addw         zero, s10, s7
                  slt          s9, t3, a4
2810:             mulw         s3, s6, a3
                  sraiw        ra, s11, 16
                  c.slli       s2, 3
                  bne          s4, a0, 2831f
                  c.addw       a3, a4
                  c.or         s1, a1
                  nop
                  sll          s4, s9, a3
                  beq          t3, t6, 2829f
                  c.andi       a3, 23
2820:             xor          a1, zero, a3
                  slti         s5, t2, 603
                  c.or         a3, a1
                  addiw        t0, s11, 424
                  bgeu         s6, a4, 2838f
                  bltu         s0, s4, 2829f
                  c.lui        t2, 25
                  csrrc        t1, 0x340, s1
                  c.srli       s1, 8
2829:             mulhu        sp, s3, t1
                  bne          s6, a1, 2832f
2831:             remuw        tp, a3, s5
2832:             bge          s10, a3, 2843f
                  sraiw        a7, s0, 16
                  c.addi       sp, 8
                  ori          tp, a7, -502
                  c.mv         a2, s6
                  mulw         t4, s6, s6
2838:             srli         a6, s9, 25
                  c.addw       s1, s1
                  nop
                  mulhu        a1, zero, s7
                  remw         t5, t0, zero
2843:             srl          s6, a1, a7
                  addw         s2, s4, t1
                  sub          t5, t4, s8
                  sra          s0, t0, s2
                  sraw         s5, s4, a7
                  lui          s10, 762603
                  csrrs        a2, 0x340, t3
                  c.sub        s1, a2
                  slliw        s5, s0, 10
                  andi         s3, t3, 514
                  ori          a3, s7, -318
                  csrrci       s11, 0x340, 0
                  slt          a3, a0, zero
                  addi         ra, s11, 335
                  nop
                  c.addiw      s9, -1
                  srliw        s5, s7, 8
                  srlw         a2, a4, a6
                  sraiw        ra, a5, 5
                  c.slli       t4, 14
                  slti         a6, sp, 1517
                  divw         a6, t4, sp
                  add          s1, s8, t3
                  addi         a6, t3, -1886
                  csrrsi       t6, 0x340, 0
                  slli         s4, a3, 10
                  bge          s6, gp, 2879f
                  addiw        a7, ra, -1786
                  csrrc        a6, 0x340, a7
                  c.li         a3, 8
                  c.addw       a1, a1
                  remuw        t1, a3, t3
                  bltu         gp, t0, 2889f
                  mulw         a2, zero, t0
                  bltu         t6, s5, 2897f
                  c.li         t0, -1
2879:             slt          a6, t1, ra
                  c.addi4spn   a4, sp, 704
                  slt          t1, s10, a3
                  mulh         tp, gp, s1
                  sll          a7, s1, t4
                  sra          t1, s4, s11
                  c.bnez       a4, 2890f
                  sraw         t4, a3, a2
                  c.addi4spn   a1, sp, 96
                  mulw         s5, a0, a0
2889:             remu         t6, a6, a6
2890:             divuw        sp, gp, a2
                  c.or         a1, s1
                  sltu         s2, zero, s2
                  .4byte 0x00100073 # ebreak
                  c.xor        a2, a3
                  nop
                  addi         s9, s10, 1745
2897:             c.subw       a2, s1
                  .4byte 0x00100073 # ebreak
                  sltiu        s0, s2, -1797
                  c.nop
                  srliw        t2, t1, 19
                  csrrs        s9, 0x340, s2
                  srliw        s3, s8, 16
                  mulhsu       s9, t5, a7
                  rem          t1, a0, gp
                  csrrs        s4, 0x340, tp
                  srlw         ra, t6, ra
                  addw         a7, s6, s8
                  c.andi       s0, 11
                  csrrc        s11, 0x340, s3
                  c.subw       a3, a0
                  sub          t3, s0, s8
                  c.beqz       a4, 2932f
                  mulw         s11, t0, a7
                  divu         s11, t6, a2
                  beq          t4, a1, 2919f
                  bgeu         s3, sp, 2935f
                  sra          t0, a4, s5
2919:             c.addi16sp   sp, -16
                  slti         s6, s8, 1340
                  sub          s4, a7, s10
                  c.sub        a4, a4
                  sllw         s2, ra, a0
                  sra          t0, t4, t1
                  mul          a6, a6, s9
                  remu         s11, s9, t1
                  bge          a6, a4, 2944f
                  fence.i
                  remuw        s9, sp, s1
                  fence.i
                  divuw        ra, t6, a5
2932:             sraw         s5, s7, gp
                  c.beqz       s1, 2949f
                  rem          s10, t0, t4
2935:             c.nop
                  sllw         t2, s6, s11
                  c.ebreak;c.nop;
                  remuw        s4, t0, s2
                  slliw        a7, gp, 4
                  rem          s0, ra, s0
                  c.ebreak;c.nop;
                  sllw         s11, s1, a1
                  div          s6, s11, s2
2944:             srliw        a4, s9, 9
                  beq          s7, a1, 2953f
                  xor          t3, s3, s1
                  fence
                  nop
2949:             fence.i
                  addiw        sp, t3, 1557
                  divw         s10, s8, s1
                  c.ebreak;c.nop;
2953:             csrrs        t4, 0x340, t5
                  sll          t0, t3, s7
                  xor          t4, zero, s0
                  .4byte 0x00100073 # ebreak
                  lui          s9, 592663
                  slli         s5, t6, 49
                  subw         t0, s1, s3
                  c.addi       a1, -1
                  csrrwi       t3, 0x340, 24
                  xori         sp, s7, -687
                  c.or         a2, a5
                  csrrwi       ra, 0x340, 14
                  c.add        tp, s4
                  c.srli       a3, 13
                  csrrsi       s10, 0x340, 9
                  csrrc        t6, 0x340, s6
                  auipc        sp, 279406
                  c.add        a3, s4
                  csrrc        s1, 0x340, t0
                  srlw         s11, a5, a1
                  c.or         a4, a1
                  csrrsi       t1, 0x340, 12
                  remu         zero, t2, a6
                  sraiw        zero, t2, 11
                  srli         t4, t4, 17
                  c.and        a2, a5
                  sraiw        s8, a4, 25
                  sllw         a7, t2, sp
                  slliw        s11, t3, 3
                  remuw        a6, t5, a3
                  mulhu        t2, s4, ra
                  mul          s9, s2, s11
                  sraw         a6, a1, s9
                  c.bnez       a4, 3004f
                  csrrc        zero, 0x340, zero
                  rem          ra, s10, a5
                  addi         s1, t6, -119
                  divu         ra, t1, a6
                  mulhsu       sp, s6, t5
                  c.or         a1, a1
                  c.beqz       a2, 3007f
                  c.andi       s0, 14
                  sraw         s10, t0, s1
                  c.slli       t5, 7
                  fence.i
                  nop
                  c.bnez       s0, 3014f
                  sltiu        s6, a5, -1365
                  slli         s4, s1, 23
                  mulhsu       a3, a6, a0
                  sra          s4, ra, a4
3004:             xori         tp, t4, -95
                  andi         ra, a5, -269
                  c.srli       s1, 3
3007:             beq          s5, t6, 3022f
                  c.beqz       a3, 3015f
                  srl          ra, zero, s5
                  c.or         a2, a0
                  c.xor        a4, s0
                  bne          t0, a7, 3031f
                  c.srai       a1, 31
3014:             srl          a4, a3, t0
3015:             srai         t3, a5, 13
                  c.subw       a3, s1
                  mulhsu       s1, sp, t4
                  slliw        sp, s5, 18
                  c.mv         s6, a7
                  c.xor        a1, a5
                  c.lui        t3, 28
3022:             csrrc        ra, 0x340, s3
                  slliw        s5, t5, 24
                  ori          s2, t2, -1377
                  srliw        s6, t3, 25
                  c.li         t1, 5
                  c.nop
                  andi         s4, t1, -1294
                  bgeu         zero, a3, 3034f
                  mulhu        s2, a7, a7
3031:             c.or         s1, a3
                  c.mv         s8, a6
                  c.lui        tp, 5
3034:             bgeu         a4, s10, 3038f
                  xor          a4, a0, s11
                  c.mv         t0, a7
                  sub          s1, s7, s1
3038:             mulw         s3, t2, sp
                  div          a4, s7, t4
                  xor          t6, t3, t0
                  mulw         a3, s8, s7
                  csrrci       s0, 0x340, 14
                  c.xor        s1, a4
                  csrrw        ra, 0x340, s11
                  remw         s10, a4, a4
                  beq          s1, gp, 3055f
                  bne          t1, t5, 3059f
                  c.lui        t0, 16
                  c.andi       a4, -1
                  sllw         a6, s9, s5
                  sub          a2, t4, s3
                  blt          t6, a0, 3066f
                  csrrs        s9, 0x340, s5
                  srli         t1, a5, 53
3055:             c.slli       t2, 16
                  c.or         a3, s1
                  csrrsi       t1, 0x340, 24
                  c.ebreak;c.nop;
3059:             andi         t0, t3, 1207
                  bgeu         a4, a7, 3079f
                  mulhu        s10, s5, a1
                  or           t3, t5, t2
                  divu         t4, zero, a2
                  fence
                  c.slli       t2, 5
3066:             bgeu         a7, s3, 3074f
                  fence.i
                  ori          t0, a7, 1884
                  addi         s8, a1, -1987
                  bge          s0, a0, 3087f
                  sub          t4, a4, s9
                  remu         t0, t6, s6
                  andi         s10, a6, 938
3074:             sraw         t5, a7, s7
                  rem          gp, gp, s4
                  c.and        s1, a4
                  srli         t0, t4, 42
                  sraw         t2, sp, s10
3079:             rem          tp, t5, a4
                  c.mv         t1, s8
                  c.beqz       s1, 3095f
                  srai         s4, s4, 15
                  mulhu        s11, a1, a6
                  c.and        a3, a0
                  mul          a4, t0, t2
                  bge          a0, s0, 3089f
3087:             srai         s6, s7, 37
                  c.addw       a1, a4
3089:             slli         t1, ra, 62
                  srli         t6, s10, 30
                  bltu         t6, a5, 3103f
                  la           sp, region_0+1295 #start riscv_load_store_hazard_instr_stream_6
                  mulw         ra, t0, tp
                  sw           s4, -23(sp)
                  lh           s4, -23(sp)
                  sb           t5, -23(sp)
                  lh           ra, -23(sp)
                  lh           a7, -23(sp)
                  ld           s8, -23(sp)
                  sd           s0, -23(sp)
                  sw           s11, -23(sp)
                  lhu          tp, -23(sp)
                  sw           t6, -23(sp)
                  divw         a6, s4, s7
                  lhu          s5, -23(sp)
                  sd           s1, -23(sp)
                  sd           t0, -23(sp)
                  sw           tp, -23(sp)
                  lw           t6, -23(sp) #end riscv_load_store_hazard_instr_stream_6
                  fence
                  divw         t0, t5, s5
                  sltu         a7, s2, a0
3095:             nop
                  c.subw       a4, a4
                  csrrw        s2, 0x340, t1
                  c.xor        a1, a3
                  rem          s6, t6, a0
                  bge          t1, s6, 3107f
                  add          s0, s6, sp
                  srliw        tp, s10, 19
3103:             mulh         a2, t5, s4
                  remuw        a3, t3, a6
                  sra          a2, t5, a1
                  and          a1, t1, t5
3107:             remuw        ra, zero, t2
                  .4byte 0x00100073 # ebreak
                  csrrs        t6, 0x340, s5
                  ori          s4, t3, -1824
                  c.beqz       a4, 3116f
                  fence.i
                  add          s5, s1, a0
                  mulw         a2, ra, s0
                  addi         t0, s0, 506
3116:             remuw        a6, t5, a4
                  rem          s11, a0, a4
                  srl          a4, a7, t5
                  csrrsi       t6, 0x340, 12
                  c.slli       s0, 5
                  sltu         s4, s6, a7
                  nop
                  slt          s3, a2, s11
                  bltu         t4, t6, 3143f
                  c.subw       s0, s0
                  la           s4, region_1+1819 #start load_store_instr_stream_0
                  la           t1, region_0+1626 #start load_store_instr_stream_1
                  lbu          t2, -118(s4)
                  sb           a3, -43(t1)
                  lbu          s3, 97(s4)
                  lb           s8, -57(t1)
                  lb           a7, 3(t1)
                  sb           a6, 28(t1)
                  sb           s10, 178(s4)
                  sb           a2, -19(t1)
                  lb           t4, -49(s4)
                  lbu          s3, -15(t1)
                  lbu          s8, -47(t1)
                  sb           t1, 47(t1) #end load_store_instr_stream_1
                  sb           a1, -98(s4) #end load_store_instr_stream_0
                  c.ebreak;c.nop;
                  c.mv         s8, t6
                  c.slli       t2, 7
                  mulw         s8, zero, ra
                  addiw        t4, a5, 1869
                  mulw         sp, s4, s9
                  addi         ra, zero, -1626
                  lui          a6, 605181
                  csrrsi       t0, 0x340, 0
                  c.srli       s0, 27
                  sraw         t3, s8, s9
                  csrrsi       zero, 0x340, 0
                  sraiw        t2, a7, 5
                  bge          t4, s5, 3156f
                  remw         s4, t0, s7
                  mulh         s10, a6, s1
                  srai         s2, zero, 1
3143:             sllw         s4, s8, a2
                  c.addw       s1, s1
                  c.xor        s1, a1
                  srl          t3, t4, a6
                  c.addiw      ra, 31
                  sub          a7, s11, t5
                  csrrci       s8, 0x340, 11
                  mulhsu       tp, s10, t5
                  c.addi4spn   s1, sp, 896
                  c.addi16sp   sp, -16
                  sltiu        t0, a5, 990
                  bgeu         t1, s3, 3165f
                  div          a1, zero, a5
3156:             bltu         s3, t5, 3171f
                  xor          a6, s7, t6
                  c.srli       a2, 8
                  srliw        a1, t6, 24
                  c.li         t6, 11
                  c.addi16sp   sp, 304
                  divu         a1, s3, t1
                  c.addw       a4, a4
                  divw         s2, s10, s11
3165:             add          s2, t1, tp
                  c.add        t4, t6
                  add          s9, t0, a4
                  remu         a6, zero, a4
                  bge          s8, s0, 3189f
                  c.sub        s1, a2
3171:             c.addi       s9, 4
                  divuw        s11, a4, s8
                  c.ebreak;c.nop;
                  fence
                  rem          s11, t3, s1
                  c.mv         s8, s10
                  c.nop
                  xori         t1, t0, 416
                  mulh         a2, s5, sp
                  addw         s3, s10, a4
                  xori         t5, tp, 484
                  sltiu        s3, s0, -555
                  c.lui        t0, 14
                  csrrw        gp, 0x340, ra
                  addiw        zero, s7, -1962
                  add          tp, t3, t3
                  c.mv         a1, t2
                  fence.i
3189:             mulhsu       a7, a2, s2
                  lui          s2, 403629
                  xor          zero, t2, s0
                  mulh         t3, t4, t1
                  c.or         s0, a3
                  srl          s6, a1, s6
                  mul          s6, t6, a6
                  addw         t2, t0, tp
                  csrrs        s1, 0x340, t1
                  c.mv         t6, t0
                  c.beqz       a3, 3214f
                  addi         s9, gp, -1854
                  blt          t4, t0, 3212f
                  c.bnez       a3, 3204f
                  lui          s8, 460724
3204:             srl          s5, s3, s2
                  csrrci       t1, 0x340, 0
                  sub          s0, t0, a2
                  slti         t5, zero, -1483
                  mulw         a4, s6, a4
                  andi         t3, zero, -1748
                  mulhu        t5, s3, gp
                  divuw        s9, s6, gp
3212:             add          s11, s6, sp
                  fence.i
3214:             c.srli       a4, 10
                  c.addw       a3, a4
                  c.addi       a1, -1
                  blt          s4, s7, 3221f
                  ori          zero, a7, -984
                  c.sub        a4, a4
                  c.sub        a2, a5
3221:             srli         t5, s3, 19
                  mulw         s11, tp, a5
                  lui          t1, 316025
                  slliw        t3, t3, 6
                  csrrci       a7, 0x340, 0
                  and          s10, t3, a6
                  srli         t4, zero, 31
                  xor          tp, s2, s9
                  c.addw       a2, a3
                  srl          s0, s2, s7
                  c.andi       a3, -1
                  c.nop
                  xori         sp, t5, -1496
                  bge          a0, s10, 3252f
                  rem          t2, s5, t3
                  rem          t4, t2, s9
                  beq          tp, a2, 3248f
                  bgeu         s1, s2, 3243f
                  bgeu         s5, a5, 3255f
                  c.addi4spn   s0, sp, 288
                  c.addw       s0, a0
                  fence.i
3243:             remu         ra, s7, s9
                  sra          t5, s4, s8
                  subw         s11, s9, a6
                  lui          zero, 14907
                  ori          a4, t1, -12
3248:             divu         t3, t4, a0
                  sltiu        s1, t2, 1195
                  or           t4, s5, tp
                  nop
3252:             divuw        s10, s0, t0
                  addw         sp, sp, s1
                  subw         t4, t4, t5
3255:             sra          t6, t0, ra
                  c.addi16sp   sp, -16
                  srai         a1, a2, 18
                  and          a7, s8, a6
                  c.addi4spn   a3, sp, 672
                  c.beqz       a4, 3278f
                  xori         s10, a5, 1029
                  c.srli       s0, 16
                  bltu         a2, t0, 3272f
                  divuw        s10, s4, s10
                  c.andi       a1, -1
                  srl          s4, t0, a5
                  c.andi       s1, -1
                  c.xor        a4, a2
                  c.addw       a2, s0
                  c.bnez       a2, 3280f
                  sllw         s9, a5, t4
3272:             mulhsu       s2, s8, t1
                  srai         s9, t5, 41
                  sub          sp, s11, a1
                  sll          a4, t3, a5
                  c.nop
                  ori          s11, s6, -1909
3278:             sltiu        s0, s10, -413
                  xor          t2, s0, s8
3280:             remw         s3, s1, gp
                  slti         s2, s1, -1146
                  subw         t3, a4, s9
                  csrrci       a3, 0x340, 0
                  divuw        s2, t6, s0
                  c.subw       a3, a0
                  sltu         sp, ra, s11
                  remu         ra, t0, gp
                  sllw         tp, t2, s7
                  c.addi       a4, 3
                  bne          tp, t1, 3309f
                  c.nop
                  .4byte 0x00100073 # ebreak
                  beq          a0, s10, 3307f
                  c.ebreak;c.nop;
                  c.subw       s1, a0
                  c.add        s5, a2
                  sra          t0, s3, a4
                  blt          a6, s7, 3302f
                  mulhsu       a4, t3, a4
                  bgeu         t3, s1, 3318f
                  c.mv         s2, a2
3302:             andi         a1, s3, -1686
                  xori         zero, s3, -1024
                  slli         zero, s11, 9
                  xori         s11, t4, 399
                  sltiu        a6, s9, -30
3307:             c.addi16sp   sp, 32
                  sraw         gp, t1, s1
3309:             c.addiw      s10, -1
                  xor          t3, zero, s7
                  c.bnez       s1, 3328f
                  sra          s6, s10, t6
                  divuw        a4, s5, a1
                  mul          s8, a0, t2
                  xor          gp, t4, a3
                  .4byte 0x00100073 # ebreak
                  srliw        t5, s11, 5
3318:             and          t5, s0, t3
                  fence.i
                  ori          a2, a0, 1616
                  c.li         a7, 29
                  divu         a7, s4, s8
                  mul          gp, s10, t3
                  c.beqz       a4, 3343f
                  mul          t1, t4, t2
                  c.add        a2, a1
                  remw         t6, s9, t0
3328:             sltiu        s8, sp, 1664
                  xor          ra, t2, tp
                  sub          s9, t6, a4
                  subw         s8, s1, t3
                  remw         zero, t2, s9
                  bge          ra, gp, 3342f
                  c.beqz       a3, 3349f
                  c.li         t3, 2
                  remuw        a3, a1, s4
                  remu         s10, a6, ra
sub_4_20:         jal          t1, 11f
0:                c.j          6f
1:                c.j          3f
2:                jal          ra, 12f
3:                jal          s9, 10f
4:                jal          ra, 0b
5:                c.j          9f
6:                jal          s0, 2b
7:                c.j          8f
8:                c.j          4b
9:                jal          ra, 7b
10:               jal          ra, 5b
11:               jal          ra, 1b
12:               csrrwi       zero, 0x340, 2
                  c.lui        gp, 14
                  slliw        a7, s8, 24
                  sltu         tp, s2, a2
                  andi         ra, s4, -890
3342:             lui          t2, 669782
3343:             ori          s1, s10, 48
                  lui          a7, 1028850
                  remuw        ra, s3, t6
                  fence.i
                  c.slli       ra, 30
                  sraw         s8, s1, ra
3349:             divu         a6, a1, s6
                  bltu         s9, s9, 3358f
                  c.add        t5, t3
                  srl          a7, a0, t4
                  mulhsu       a2, tp, t1
                  mulw         s3, ra, s11
                  c.andi       a1, -1
                  sub          zero, s4, s9
                  remuw        s6, t2, t1
3358:             csrrsi       ra, 0x340, 0
                  sraiw        t5, gp, 16
                  subw         s9, zero, t1
                  sub          t4, a1, s4
                  c.beqz       a2, 3366f
                  c.addi16sp   sp, -16
                  c.addw       a3, a1
                  fence.i
3366:             nop
                  mulh         a3, s3, s2
                  mul          s1, s4, t6
                  c.mv         s10, ra
                  rem          a1, t0, s1
                  add          s0, t2, s7
                  remuw        s1, s2, ra
                  c.slli       a3, 11
                  c.andi       s1, 21
                  c.addiw      s5, -1
                  bltu         s0, s9, 3393f
                  slt          s0, s11, s10
                  sllw         s9, a6, a1
                  bge          a3, t4, 3394f
                  rem          t1, t1, t1
                  sllw         ra, s11, a4
                  addi         ra, t2, 1813
                  c.xor        a3, a1
                  c.addi4spn   a2, sp, 448
                  c.addi       t1, -1
                  c.addiw      ra, -1
                  bltu         s7, t6, 3391f
                  remuw        s0, sp, s7
                  slliw        ra, a6, 7
                  auipc        zero, 243193
3391:             c.andi       a4, 15
                  csrrs        s9, 0x340, a5
3393:             remw         s11, a4, s0
3394:             slliw        s6, s3, 24
                  addi         s3, a7, 1867
                  slli         s2, a5, 14
                  c.andi       s1, -1
                  slliw        tp, sp, 12
                  c.sub        s0, a2
                  bgeu         s7, tp, 3402f
                  remuw        ra, s9, t2
3402:             subw         t2, s3, s10
                  c.mv         a4, s3
                  csrrsi       t1, 0x340, 4
                  c.sub        a3, s1
                  c.addiw      a4, -1
                  auipc        s10, 244886
                  divuw        t0, a2, a3
                  csrrc        a7, 0x340, s9
                  c.li         a2, 27
                  lui          t3, 319400
                  csrrwi       t5, 0x340, 19
                  remw         t3, a3, zero
                  remu         t3, a6, gp
                  slli         s1, s4, 18
                  .4byte 0x00100073 # ebreak
                  c.beqz       s0, 3431f
                  addw         t2, a6, t3
                  c.addi16sp   sp, 432
                  csrrc        a3, 0x340, gp
                  csrrsi       ra, 0x340, 16
                  divu         sp, t5, s4
                  subw         t2, zero, t5
                  auipc        s6, 74638
                  srli         s2, s3, 21
                  slti         s9, s10, 557
                  c.sub        a1, a5
                  andi         a4, t0, 1691
                  c.srai       s0, 20
                  sub          t5, t3, s11
3431:             c.xor        a4, a1
                  andi         a7, a3, 1533
                  divw         s5, t0, s3
                  lui          s5, 763783
                  c.sub        a3, a2
                  mulw         sp, s2, s9
                  beq          ra, a0, 3455f
                  xor          s2, t0, s10
                  srlw         s5, s2, a3
                  c.subw       s1, a5
                  sllw         a4, s1, t4
                  c.slli       s4, 9
                  sllw         t3, a7, a4
                  c.bnez       a1, 3464f
                  slli         s10, s7, 6
                  bltu         a3, s0, 3456f
                  c.bnez       a1, 3465f
                  csrrw        t1, 0x340, a2
                  csrrsi       t6, 0x340, 0
                  xori         t0, s7, -1904
                  sub          a3, zero, s6
                  csrrc        sp, 0x340, a0
                  slti         s9, t0, -1716
                  srlw         a4, s4, t5
3455:             addw         s2, s2, gp
3456:             c.addi       ra, 16
                  sll          t1, s10, a7
                  xor          s4, s10, a7
                  sraiw        s6, s0, 2
                  fence
                  addw         zero, s11, a2
                  c.xor        a3, a1
                  c.addi4spn   a3, sp, 656
3464:             srliw        s11, ra, 8
3465:             and          s0, s1, t2
                  remuw        s11, s7, s11
                  c.ebreak;c.nop;
                  fence.i
                  mulhu        s8, s1, gp
                  srai         t5, t1, 49
                  blt          t5, s1, 3490f
                  remu         s11, s8, sp
                  remuw        a6, ra, s9
                  c.ebreak;c.nop;
                  mulhsu       t4, a2, a7
                  div          s11, s5, t2
                  slli         s11, t4, 56
                  csrrc        t6, 0x340, s2
                  c.subw       a3, a3
                  div          a4, a4, t4
                  c.slli       a2, 17
                  remuw        t6, s8, t5
                  csrrci       a6, 0x340, 0
                  rem          t5, t4, ra
                  xori         s11, ra, -1635
                  c.li         s9, -1
                  bltu         s6, s11, 3494f
                  c.addi4spn   a3, sp, 464
                  c.or         s1, a4
3490:             srlw         s8, tp, gp
                  srliw        s9, ra, 4
                  remu         gp, tp, tp
                  c.subw       a1, a0
3494:             xori         s9, t0, -102
                  c.addi4spn   a2, sp, 48
                  c.li         t4, 9
                  c.lui        s5, 18
                  andi         s0, a0, 93
                  add          s9, gp, a0
                  c.addi       s10, -1
                  bltu         gp, t3, 3515f
                  divu         s6, s5, a2
                  srai         s11, s4, 11
sub_4_24:         jal          t1, 3f
0:                c.j          13f
1:                c.j          12f
2:                jal          a2, 19f
3:                jal          ra, 5f
4:                c.j          10f
5:                c.j          2b
6:                jal          s6, 11f
7:                c.j          15f
8:                c.j          20f
9:                jal          ra, 7b
10:               c.j          16f
11:               jal          ra, 23f
12:               c.j          21f
13:               c.j          18f
14:               jal          ra, 0b
15:               c.j          14b
16:               jal          tp, 9b
17:               c.j          6b
18:               jal          ra, 8b
19:               c.j          1b
20:               jal          ra, 22f
21:               jal          ra, 4b
22:               c.j          17b
23:               mulh         s5, s2, sp
                  srlw         a2, ra, s7
                  c.add        s1, t0
                  c.subw       a4, a0
                  mulhsu       a2, a5, s7
                  srli         sp, t2, 23
                  srli         a6, a6, 42
                  ori          a6, a2, 944
                  csrrc        tp, 0x340, s4
                  c.srli       a1, 26
                  sllw         a6, t5, s8
                  c.subw       a3, s0
3515:             blt          a5, s4, 3526f
                  divw         s8, a0, sp
                  c.li         t4, -1
                  sraiw        a4, s8, 16
                  slt          t4, gp, s0
                  fence
                  c.addi4spn   a4, sp, 208
                  c.addi16sp   sp, 128
                  csrrc        ra, 0x340, sp
                  sll          a3, s5, t2
                  sll          sp, tp, s7
3526:             sltiu        s6, t6, -787
                  c.add        t2, t6
                  c.srli       a3, 21
                  c.subw       a2, a1
                  addw         s9, a6, s2
                  sraiw        s6, t6, 16
                  blt          a0, s1, 3543f
                  divw         t6, a7, a4
                  c.addw       a4, a4
                  srli         a2, s6, 40
                  nop
                  c.and        a4, a1
                  sra          a4, a4, s7
                  .4byte 0x00100073 # ebreak
                  c.nop
                  and          t3, a3, t2
                  lui          t5, 591282
3543:             c.and        a1, a1
                  or           a7, s9, s9
                  c.addiw      sp, 27
                  sraiw        s8, t5, 29
                  c.xor        a2, a5
                  c.srai       a1, 9
                  sra          t6, s0, a2
                  c.lui        t6, 23
                  slti         t2, a4, 383
                  divw         a4, gp, a0
                  ori          t2, a2, 324
                  c.lui        s9, 22
                  srlw         s8, t1, t4
                  c.srai       a4, 5
                  beq          gp, sp, 3575f
                  c.sub        s1, a4
                  or           a1, s11, t3
                  c.addi16sp   sp, -16
                  auipc        s9, 913331
                  bltu         s2, gp, 3579f
                  mul          s6, s8, s8
                  csrrwi       t4, 0x340, 14
                  c.addi       t0, 14
                  c.srai       a2, 2
                  mulh         s6, t0, gp
                  sra          s11, s6, s9
                  div          gp, t3, s1
                  sltiu        a3, a5, -252
                  c.ebreak;c.nop;
                  csrrw        tp, 0x340, a7
                  c.beqz       s1, 3578f
                  csrrci       s10, 0x340, 21
3575:             bne          t4, s5, 3594f
                  c.addi16sp   sp, -16
                  c.addi4spn   s0, sp, 944
3578:             csrrs        a3, 0x340, s0
3579:             bne          a3, a1, 3582f
                  c.nop
                  or           ra, ra, t3
3582:             slli         t6, s5, 22
                  c.mv         t2, a6
                  divuw        s4, t2, t4
                  c.addi4spn   a3, sp, 304
                  auipc        s10, 625949
                  auipc        s3, 315414
                  addw         s8, gp, tp
                  mulh         s10, s7, a0
                  addiw        a2, a2, 72
                  slt          s6, s10, t4
                  srai         a1, a0, 54
                  srai         t3, t3, 16
3594:             blt          a7, a7, 3606f
                  sltu         t3, t0, s0
                  srliw        s2, s7, 2
                  slt          t3, s7, s2
                  srl          ra, t0, a6
                  sll          tp, sp, s1
                  c.subw       s1, a1
                  sra          tp, a6, a0
                  csrrci       s1, 0x340, 0
                  mulhu        a2, a1, s9
                  srl          t3, s6, s11
                  c.add        s0, a7
3606:             c.beqz       a2, 3622f
                  c.or         a1, a3
                  c.nop
                  c.and        a4, s1
                  sllw         s8, s4, sp
                  fence
                  c.bnez       a2, 3626f
                  csrrc        a4, 0x340, s5
                  fence
                  lui          t5, 812359
                  c.ebreak;c.nop;
                  beq          t3, a2, 3628f
                  or           ra, a0, a7
                  c.or         a4, a4
                  srai         s0, a6, 44
                  mulhsu       sp, t3, t1
3622:             subw         s4, s2, ra
                  and          s1, a0, t4
                  c.andi       a4, 17
                  c.li         s10, -1
3626:             ori          s10, sp, -183
                  bltu         gp, s1, 3644f
3628:             addi         s1, s7, 639
                  mul          sp, s2, t4
                  addw         a6, t2, s6
                  c.srli       s0, 8
                  c.subw       a1, a5
                  bne          sp, t2, 3638f
                  c.slli       s2, 13
                  fence
                  slti         t2, a0, 1236
                  c.or         a2, a1
3638:             c.subw       a4, a3
                  c.add        sp, tp
                  srai         t4, s8, 36
                  sltu         a1, a3, s0
                  c.addw       a3, s1
                  c.addi       tp, -1
3644:             c.ebreak;c.nop;
                  addi         s6, sp, -70
                  bge          a5, a2, 3648f
                  c.sub        s0, s1
3648:             rem          s5, s11, t2
                  mulhu        s1, gp, s0
                  sraw         s2, s7, s5
                  c.bnez       a3, 3671f
                  c.addiw      s2, 31
                  c.nop
                  ori          s9, ra, -1709
                  c.andi       a1, -1
                  sraw         s10, t1, a3
                  c.subw       s0, a3
                  srl          s0, s6, s10
                  sub          a3, s1, t3
                  remuw        s2, t5, zero
                  ori          a4, s6, -1361
                  c.ebreak;c.nop;
                  csrrci       s9, 0x340, 0
                  c.mv         s0, tp
                  csrrw        s10, 0x340, sp
                  srl          t4, s8, s7
                  sll          s9, tp, s2
                  addiw        t2, s0, 900
                  sll          s9, t2, s10
                  c.beqz       a1, 3687f
3671:             fence.i
                  sraiw        s3, a7, 27
                  c.nop
                  c.srli       a4, 10
                  .4byte 0x00100073 # ebreak
                  xori         a6, s7, 336
                  c.addw       s1, a1
                  sub          zero, t6, ra
                  .4byte 0x00100073 # ebreak
                  csrrs        a1, 0x340, tp
                  bge          sp, s7, 3690f
                  mul          t0, gp, a0
                  xor          a4, s6, s5
                  c.srai       a4, 30
                  sltiu        a4, t5, -323
                  srl          s8, s2, t5
3687:             c.nop
                  csrrw        s3, 0x340, t1
                  .4byte 0x00100073 # ebreak
3690:             c.bnez       s1, 3693f
                  c.subw       a4, a4
                  c.slli       a7, 4
3693:             c.and        a3, a3
                  andi         a3, a7, -196
                  csrrs        s2, 0x340, s5
                  c.addi       ra, -1
                  and          zero, a7, s6
                  c.addi16sp   sp, 176
                  c.and        s1, a0
                  or           t0, s4, s10
                  divuw        s10, s7, s0
                  c.add        s4, s0
                  c.or         s0, s1
                  sraiw        gp, s3, 17
                  c.beqz       s0, 3716f
                  slliw        ra, a0, 16
                  sltiu        ra, s2, -610
                  and          sp, a2, t2
                  c.nop
                  auipc        t2, 754550
                  remw         gp, s4, t3
                  c.bnez       a2, 3731f
                  csrrs        t4, 0x340, sp
                  xor          a6, s9, ra
                  fence
3716:             c.addw       a2, s0
                  sllw         a1, zero, a5
                  c.bnez       a1, 3723f
                  c.li         t5, 2
                  bge          t0, s7, 3732f
                  .4byte 0x00100073 # ebreak
                  sraw         s8, a2, gp
3723:             addiw        a2, a7, -1295
                  mulw         t6, a4, s10
                  ori          t3, s9, 811
                  la           t1, region_0+578 #start load_store_instr_stream_0
                  la           t0, region_1+472 #start load_store_instr_stream_1
                  sb           a5, 4(t1)
                  sb           a5, -13(t0)
                  sh           s1, 12(t0)
                  sb           a7, -9(t1)
                  lbu          s2, -9(t0)
                  lb           sp, -11(t1)
                  lb           t4, -15(t0)
                  lbu          a1, -8(t1)
                  sb           zero, -13(t0)
                  lbu          s3, 15(t1)
                  sb           t6, 14(t0)
                  lb           s0, 5(t1)
                  lbu          t2, 13(t0)
                  lb           a7, 13(t1)
                  lbu          t3, 1(t0)
                  lb           t6, -15(t1)
                  lwu          t5, -16(t0)
                  lb           s10, -12(t0) #end load_store_instr_stream_1
                  lh           a6, -12(t1) #end load_store_instr_stream_0
                  c.or         s1, a0
                  rem          t6, s9, s6
                  c.bnez       a2, 3745f
                  c.addi16sp   sp, 128
                  sub          s2, s11, s9
3731:             sltiu        s10, t6, 401
3732:             csrrs        s2, 0x340, s11
                  bge          s9, tp, 3737f
                  sltiu        t5, tp, -669
                  sraw         tp, t3, a4
                  add          t1, a7, gp
3737:             c.li         a3, -1
                  add          t0, t1, a3
                  remu         a2, a5, s4
                  sub          a7, s5, a1
                  or           a2, t6, s3
                  mulhu        t3, s11, ra
                  c.srli       a2, 2
                  div          a1, zero, a4
3745:             csrrs        a6, 0x340, s4
                  lui          s8, 997088
                  srl          ra, a1, t6
                  c.addw       s0, a2
                  xori         a1, t3, 1938
                  mulhsu       a6, s3, s10
                  c.srai       a2, 25
                  nop
                  c.and        a4, a1
                  bne          s4, s3, 3772f
                  c.ebreak;c.nop;
                  slli         t0, a0, 9
                  bltu         s2, s10, 3762f
                  c.bnez       a1, 3769f
                  c.add        a3, s0
                  srlw         t6, a7, a6
                  c.or         a3, a1
3762:             addiw        sp, t4, 382
                  c.ebreak;c.nop;
                  ori          t2, s3, 540
                  c.srai       a2, 9
                  csrrwi       s1, 0x340, 11
                  mulhu        t2, s7, t0
                  c.beqz       s0, 3783f
3769:             beq          a1, s9, 3783f
                  divuw        a7, gp, s2
                  sraiw        t0, gp, 30
3772:             nop
                  c.xor        s1, a0
                  sraw         ra, sp, t0
                  .4byte 0x00100073 # ebreak
                  sub          tp, a5, t4
                  c.xor        a2, s1
                  sra          t0, s11, s0
                  sllw         t0, s6, s11
                  addw         t6, t3, s3
                  c.addi       sp, -1
                  c.srli       a3, 23
3783:             sra          gp, s4, a0
                  bltu         s0, t0, 3799f
                  c.subw       a2, a5
                  and          a7, a0, zero
                  mulh         t3, sp, gp
                  c.lui        s5, 22
                  srl          t0, a0, t1
                  mul          s10, a2, zero
                  c.li         s1, -1
                  divu         t1, s0, s1
                  xor          sp, s7, s9
                  addi         s3, s0, -645
                  addiw        s8, a1, 196
                  srlw         ra, a3, t0
                  fence.i
                  remw         s10, s4, a1
3799:             mulh         ra, s10, s2
                  csrrci       gp, 0x340, 0
                  xor          a7, t5, t6
                  c.add        ra, s7
                  c.mv         s11, s4
                  rem          t4, s0, ra
                  lui          t0, 256986
                  csrrc        s2, 0x340, a0
                  sraw         s10, s8, a6
                  sub          ra, s8, t4
                  fence.i
                  addi         sp, t2, 1778
                  sltiu        t2, a6, -1800
                  srliw        ra, t6, 5
                  c.srli       a1, 31
                  c.addi       s1, 10
                  csrrs        a2, 0x340, s2
                  srlw         a7, t4, s8
                  slti         a1, t3, -945
                  c.lui        s8, 4
                  sll          a1, s6, a1
                  fence.i
                  c.addi       tp, 14
                  divw         s3, s9, a7
                  sraw         s6, s10, s2
                  csrrw        a6, 0x340, a1
                  fence.i
                  divw         a4, s1, a6
                  fence
                  la           s10, sub_5
                  rem          tp, s4, t3
                  addi         s10, s10, -971
                  beq          a3, s11, sub_4_j6 #branch to jump instr
                  sraw         a3, s1, t1
sub_4_j6:         jalr         t1, s10, 972 #jump sub_4 -> sub_5
                  nop
                  c.nop
                  csrrsi       s11, 0x340, 0
                  fence
                  blt          s6, zero, 3843f
                  lui          a3, 417706
                  sltiu        s9, gp, 1090
                  slti         s8, s7, 689
                  addiw        t2, t6, -1529
                  addi         t2, a5, 1640
                  srl          s11, s8, a2
                  addiw        t0, t1, -60
                  srai         t5, t3, 48
                  bge          a4, t6, 3843f
                  or           t6, a1, tp
                  csrrsi       a6, 0x340, 24
                  la           s1, region_1+345 #start load_store_instr_stream_1
                  la           s4, region_0+486 #start load_store_instr_stream_0
                  ld           a7, 39(s1)
                  lb           s10, -59(s4)
                  sb           a4, 38(s1)
                  lbu          t0, -27(s1)
                  sb           a7, 1308(s4)
                  sb           a1, 30(s1)
                  sb           t4, -444(s4)
                  sb           t4, 64(s1) #end load_store_instr_stream_1
                  sb           s0, 662(s4)
                  lb           gp, 618(s4) #end load_store_instr_stream_0
                  srai         a4, t2, 24
                  andi         s10, s8, -667
                  mulh         s3, t2, s7
                  c.addiw      a1, 14
3843:             add          zero, a0, a4
                  lui          s6, 503194
                  c.bnez       a1, 3849f
                  blt          gp, t4, 3860f
                  c.sub        a4, a3
                  fence
3849:             sltiu        a3, s9, 935
                  addw         a3, t3, s4
                  srai         a6, t3, 56
                  c.mv         t1, t0
                  divu         t5, a0, s0
                  addiw        s9, t4, 1120
                  remu         s6, s3, a4
                  ori          a6, a6, -1593
                  andi         t2, a4, -1523
                  c.addi16sp   sp, -16
                  nop
3860:             sraiw        t4, s1, 24
                  c.slli       t2, 14
                  srlw         t0, s8, t3
                  c.addw       a3, a5
                  csrrci       gp, 0x340, 0
                  sltu         t4, a6, a2
                  csrrci       s11, 0x340, 0
                  addiw        s11, a1, 834
                  slli         t0, t4, 56
                  andi         t6, zero, -613
                  remw         a7, t2, s0
                  xori         s11, a3, -183
                  mul          t5, a3, t3
                  csrrc        tp, 0x340, a6
                  c.addw       a1, s1
                  c.beqz       a1, 3889f
                  mul          sp, tp, a3
                  addiw        s6, s5, 983
                  sra          a1, a5, s9
                  c.beqz       s0, 3898f
                  c.ebreak;c.nop;
                  csrrw        t1, 0x340, a3
                  addiw        t3, zero, 1672
                  c.and        s0, s0
                  csrrwi       s11, 0x340, 5
                  srai         s2, t1, 8
                  add          s5, a0, a3
                  bltu         a3, s9, 3905f
                  c.xor        a2, a2
3889:             c.add        t6, s9
                  sraw         s1, s0, s6
                  c.add        s10, t4
                  csrrw        s9, 0x340, a2
                  srliw        t5, a6, 16
                  div          t1, s5, s5
                  sraw         sp, s3, t2
                  auipc        s5, 640556
                  blt          ra, s10, 3908f
3898:             divu         s3, s6, s5
                  auipc        zero, 860830
                  c.addw       s1, a5
                  c.mv         s1, t6
                  divuw        s8, t4, s4
                  remw         a4, t4, s8
                  sraiw        t4, s10, 13
3905:             subw         a4, s0, t0
                  c.or         s1, a5
                  srlw         s10, t2, t1
3908:             slt          a2, a5, ra
                  slti         a6, t3, -1598
                  csrrwi       s2, 0x340, 14
                  sllw         tp, a3, t0
                  c.addw       s1, a4
                  mulw         a7, s2, s10
                  beq          a0, t2, 3932f
                  mulw         ra, t5, s3
                  c.beqz       s0, 3933f
                  nop
                  csrrsi       t3, 0x340, 5
                  csrrs        s8, 0x340, t0
                  nop
                  ori          t1, s0, 494
                  csrrs        t1, 0x340, t3
                  subw         a2, s10, t5
                  c.addi       a3, 2
                  bne          a1, a1, 3935f
                  c.andi       s1, -1
                  sra          a2, s3, a3
                  sraiw        zero, ra, 23
                  sll          t2, s5, zero
                  c.addw       a3, a2
                  divu         a7, a6, s8
3932:             mulhu        t3, t2, a5
3933:             csrrwi       a6, 0x340, 2
                  sllw         zero, t0, a6
3935:             c.addi4spn   s1, sp, 784
                  remu         s6, s0, tp
                  addw         a1, a6, t3
                  c.addi16sp   sp, -16
                  beq          a7, t3, 3947f
                  c.andi       a3, -1
                  c.subw       a2, s1
                  c.subw       s1, a3
                  srlw         tp, a5, a5
                  addw         a6, a5, t0
                  srli         s6, s8, 39
                  divu         a1, tp, sp
3947:             sraw         sp, s10, s1
                  xor          s1, s6, a7
                  c.nop
                  csrrc        a6, 0x340, t5
                  remu         t4, t3, s8
                  c.srai       a1, 2
                  addw         t1, s11, s4
                  auipc        t0, 851045
                  mulhu        tp, a6, a5
                  mulw         t2, a3, s4
                  mulh         a7, a5, tp
                  c.addi4spn   s1, sp, 320
                  c.slli       s10, 9
                  andi         a2, s6, -227
                  csrrw        s9, 0x340, gp
                  slti         a7, t1, 745
                  c.nop
                  addi         s8, s9, 1711
                  c.srli       s0, 13
                  srl          t6, a1, t1
                  ori          ra, gp, 1298
                  mulh         tp, a1, a1
                  or           s4, a7, t3
                  c.subw       a2, a0
                  remu         gp, a1, t6
                  c.slli       a4, 15
                  mulw         t1, sp, t6
                  c.bnez       a4, 3993f
                  srliw        s0, ra, 29
                  fence.i
                  csrrwi       s11, 0x340, 22
                  xori         t0, s5, 1259
                  auipc        t2, 797118
                  remu         zero, a4, a0
                  csrrwi       t0, 0x340, 14
                  sraw         sp, a2, t4
                  rem          s2, s7, a7
                  rem          s11, s5, s5
                  c.nop
                  auipc        s9, 384069
                  slt          a3, s6, a5
                  slti         s10, s7, -1780
                  c.add        sp, a2
                  andi         s2, s8, -1716
                  sll          s3, s0, a0
                  fence.i
3993:             c.mv         a3, a0
                  andi         t5, s3, -471
                  mulhu        t0, s3, s4
                  divw         gp, s4, t5
                  c.or         a1, s0
                  sraw         gp, a3, a6
                  slti         a1, t3, 887
                  sraiw        ra, s3, 18
                  sll          s3, t6, ra
                  csrrwi       a2, 0x340, 28
                  add          t2, t4, s9
                  srai         gp, s3, 40
                  sraw         zero, a3, s6
                  addi         s11, s4, -1485
                  lui          t4, 1032394
                  mulhsu       a3, t5, a4
                  fence.i
                  sltiu        a6, s4, 1408
                  mulhsu       s8, t2, s7
                  beq          t5, s6, 4029f
                  srai         s10, a6, 37
                  c.andi       a2, 18
                  csrrc        tp, 0x340, s10
                  sll          s9, s1, t0
                  rem          ra, s4, s7
                  bgeu         t2, s7, 4037f
                  slt          t2, s6, s7
                  c.addi       t0, 2
                  csrrsi       t4, 0x340, 21
                  divu         t1, a5, a0
                  c.add        s8, s11
                  xori         sp, t3, -1717
                  bge          s4, s1, 4033f
                  sltu         a4, s3, t5
                  addi         tp, t3, 1897
                  xor          ra, ra, a1
4029:             remuw        a6, a3, a3
                  lui          t2, 904732
                  c.slli       t4, 26
                  c.addi       a6, 9
4033:             sra          s9, s8, a0
                  remuw        ra, zero, s6
                  bltu         s10, s1, 4044f
                  c.addw       a1, a3
4037:             mulw         s8, ra, a3
                  mulhu        sp, a4, s11
                  sub          a1, s11, s0
                  c.mv         s3, gp
                  auipc        a4, 587361
                  csrrw        a4, 0x340, s9
                  sra          s9, t1, a4
4044:             csrrw        t6, 0x340, a4
                  .4byte 0x00100073 # ebreak
                  xori         t5, a4, 881
                  c.andi       s1, 6
                  srlw         a4, a6, s8
                  xor          s3, gp, zero
                  xor          a6, a1, s3
                  slti         a1, a4, 775
                  remw         a7, t2, t3
                  mulw         s9, s11, gp
                  c.or         a2, a4
                  addi         s10, t2, 29
                  srli         s1, tp, 34
                  c.srli       a4, 14
                  mulhsu       a7, a7, s0
                  lui          s1, 492454
                  c.srli       a2, 3
                  blt          a1, t3, 4081f
                  beq          t5, s11, 4076f
                  fence.i
                  c.add        s8, s6
                  sra          s2, t2, s8
                  c.and        s0, a1
                  c.mv         t2, s3
                  beq          s1, t1, 4073f
                  div          t6, s0, a1
                  csrrc        a7, 0x340, a4
                  sraw         a1, t1, t6
                  sub          a2, s2, t0
4073:             lui          s5, 50608
                  mulhu        s4, s11, a3
                  mulhu        a2, ra, gp
4076:             beq          s0, a3, 4080f
                  c.srli       s1, 2
                  xor          t5, t5, s0
                  .4byte 0x00100073 # ebreak
4080:             mulhsu       tp, a0, a7
4081:             c.subw       a2, s1
                  fence
                  csrrsi       a2, 0x340, 4
                  div          s4, a1, a3
                  c.li         t6, -1
                  c.mv         s6, s0
                  csrrwi       zero, 0x340, 30
                  xor          a4, s9, s5
                  c.sub        a4, a3
                  beq          s9, t5, 4095f
                  srliw        s0, s8, 20
                  slliw        s0, t6, 24
                  slli         s1, s8, 59
                  c.srli       a1, 11
4095:             xor          t2, t0, s10
                  csrrc        t0, 0x340, s5
                  c.addi4spn   a3, sp, 896
                  blt          t2, s10, 4116f
                  c.addi4spn   a2, sp, 96
                  mulw         a1, zero, a2
                  srlw         a7, a2, s8
                  bge          t2, ra, 4105f
                  c.subw       a1, a4
                  slti         s3, t1, 1567
4105:             add          s5, t1, s10
                  csrrc        s10, 0x340, s5
                  addw         tp, s7, s0
                  c.slli       a1, 2
                  c.or         a2, a2
                  csrrwi       t1, 0x340, 29
                  mulh         s11, zero, t5
                  c.nop
                  sllw         sp, s3, a3
                  c.and        a3, a1
                  addw         t4, t1, a3
4116:             and          s2, s8, s3
                  srai         a7, s9, 18
                  c.subw       a3, a3
                  divw         s3, zero, t1
                  c.addiw      t0, 14
                  remu         s6, s5, s10
                  c.nop
                  c.subw       a3, a2
                  c.sub        a4, s1
                  add          s4, s5, sp
                  div          s4, s6, s10
                  c.xor        a1, a2
                  sll          s1, s5, t2
                  rem          a3, t1, s9
                  srl          t1, ra, s5
                  bltu         s10, t6, 4148f
                  remw         s4, s0, a6
                  nop
                  c.beqz       s1, 4148f
                  c.subw       s1, a3
                  c.add        s0, ra
                  xori         a6, t1, -49
                  csrrc        s6, 0x340, a6
                  xori         t2, s5, -1737
                  csrrs        s2, 0x340, a5
                  sltu         t1, s6, s8
                  div          s5, s8, a1
                  c.xor        s1, a1
                  srli         t2, a0, 29
                  subw         s10, s1, t0
                  remu         a3, s5, s1
                  mulw         t4, t3, t4
4148:             csrrs        s5, 0x340, s5
                  sll          s11, a4, s11
                  slliw        t6, t0, 5
                  sub          tp, a1, ra
                  c.andi       a3, -1
                  c.srli       a2, 30
                  csrrc        s11, 0x340, s2
                  c.addi       t3, 21
                  sll          a2, sp, s8
                  slliw        a2, t2, 9
                  srli         s6, a2, 3
                  c.li         t6, 25
                  bne          s11, s2, 4178f
                  mulhu        t4, zero, s7
                  sraw         s5, s9, s1
                  blt          s5, a7, 4174f
                  c.lui        s2, 9
                  sllw         t0, s1, a4
                  c.andi       a3, 7
                  c.beqz       a4, 4185f
                  c.sub        a4, a5
                  c.add        s11, s5
                  c.mv         tp, s3
                  c.srli       a4, 31
                  c.nop
                  blt          s5, a2, 4177f
4174:             srlw         s6, a5, a5
                  c.nop
                  c.ebreak;c.nop;
4177:             srl          t3, tp, a1
4178:             div          t2, tp, a4
                  srl          t0, s0, s2
                  nop
                  csrrs        sp, 0x340, a7
                  or           a2, a0, t1
                  c.xor        s1, s0
                  csrrsi       ra, 0x340, 0
4185:             andi         a7, s6, 264
                  andi         tp, s1, 7
                  c.addiw      s5, 14
                  c.sub        a4, a4
                  c.subw       a1, a4
                  c.lui        gp, 29
                  csrrwi       s1, 0x340, 12
                  c.srai       a2, 18
                  c.xor        a2, s0
                  auipc        s2, 1044523
                  remu         s1, s6, t2
                  c.ebreak;c.nop;
                  c.addi       ra, 9
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  ld           t1, 8(a0)
                  fence
                  addi         a0, a0, 48
                  sraw         a6, s6, a1
                  srliw        a6, s10, 12
                  mulhsu       s9, a2, s5
7160:             addi x13, x6, 0
7160:             c.jr x13
sub_3:            addi         a0, a0, -40
                  srlw         s8, ra, s0
                  c.slli       a4, 25
                  srlw         s8, t5, s7
                  c.srai       a3, 8
                  c.add        s0, a2
                  sd           t1, 8(a0)
                  c.addi       a1, -1
                  la           t4, region_0+1300 #start riscv_hazard_instr_stream_4
                  andi         s3, s8, -852
                  remw         zero, s8, t1
                  csrrs        s8, 0x340, a4
                  mul          t1, s8, a4
                  sll          zero, s0, zero
                  lwu          a4, -452(t4)
                  lbu          zero, -721(t4)
                  lbu          s8, -66(t4)
                  lbu          a4, -841(t4)
                  lbu          s8, -901(t4)
                  c.and        s0, a4
                  xori         s3, t1, -124
                  lb           s8, 461(t4)
                  sraw         s3, s3, s8
                  remu         t1, s0, a4
                  mul          zero, zero, s3
                  sraw         s8, s3, a4
                  sb           a4, -1210(t4)
                  lh           t1, -628(t4)
                  lbu          t1, -207(t4)
                  sllw         s3, s3, s3
                  sh           s8, -188(t4)
                  fence.i
                  sub          t1, s0, s8
                  lbu          s3, -1161(t4)
                  lb           zero, -728(t4)
                  csrrc        s0, 0x340, s3
                  srl          t1, zero, s3
                  lb           zero, -981(t4)
                  lui          zero, 245169
                  csrrw        s8, 0x340, s3
                  lbu          s0, -55(t4)
                  c.li         t1, 24
                  lb           t1, 421(t4)
                  mulhu        s0, a4, zero
                  lb           s3, -793(t4)
                  sb           s8, -887(t4)
                  lb           s0, -1132(t4)
                  c.addi       s3, 3
                  lbu          s3, -475(t4)
                  csrrci       a4, 0x340, 0
                  srai         t1, t1, 2
                  lbu          a4, -106(t4)
                  srl          s8, s8, zero
                  lbu          a4, 688(t4)
                  lb           s0, -191(t4)
                  sll          t1, s0, zero
                  c.and        a4, s0
                  lhu          zero, -210(t4)
                  auipc        s3, 528443
                  c.addiw      s8, -1
                  lb           s8, -693(t4)
                  rem          t1, s0, t1
                  lh           zero, 172(t4)
                  lb           s3, -720(t4)
                  lb           zero, -299(t4)
                  lbu          a4, -125(t4)
                  lbu          zero, -14(t4) #end riscv_hazard_instr_stream_4
                  la           tp, region_1+529 #start riscv_load_store_rand_instr_stream_5
                  lbu          a2, -2(tp)
                  c.subw       a4, a1
                  sb           t5, -8(tp)
                  lbu          t5, -4(tp)
                  c.srai       s1, 20
                  sh           t3, 3(tp)
                  remuw        zero, a6, s0
                  lbu          t5, -12(tp)
                  lb           s6, 16(tp)
                  addi         a4, s9, 1185
                  csrrwi       a2, 0x340, 20
                  sw           s6, -13(tp)
                  csrrw        sp, 0x340, a6
                  lh           s3, -13(tp)
                  lh           sp, 5(tp)
                  lb           s10, 7(tp)
                  nop
                  lbu          t5, 8(tp)
                  lb           a7, -16(tp)
                  divuw        s9, t5, s2
                  c.andi       s0, -1
                  sw           s3, -13(tp)
                  fence.i
                  c.xor        s0, a4
                  sltiu        a4, s10, 70
                  mulhu        s4, s1, t4
                  remu         t2, s2, a1
                  sraw         t2, t4, a4
                  nop
                  lbu          t1, -16(tp) #end riscv_load_store_rand_instr_stream_5
                  la           s3, region_1+244 #start load_store_instr_stream_4
                  la           s5, region_1+516 #start load_store_instr_stream_2
                  la           t0, region_1+772 #start load_store_instr_stream_3
                  sb           t4, -9(s5)
                  la           tp, region_1+1902 #start load_store_instr_stream_1
                  sb           s6, -3(s3)
                  lbu          t1, 71(tp)
                  la           s10, region_1+155 #start load_store_instr_stream_0
                  lb           s1, -222(t0)
                  lb           s2, 31(s5)
                  sh           t3, -24(tp)
                  lbu          t3, 49(s5)
                  ld           ra, 485(s10)
                  sh           a7, -388(tp)
                  lbu          a3, 101(t0)
                  lb           s11, 8(s3)
                  lbu          a3, -34(s10)
                  sh           sp, -1094(tp)
                  sb           t3, -6(s3)
                  lb           s11, 1308(s10)
                  sb           tp, 44(s5)
                  sb           s11, 7(s3)
                  lbu          t4, 974(s10)
                  sb           t0, 174(s10)
                  lb           sp, -155(t0)
                  lb           s11, -137(t0)
                  lb           s11, -415(tp)
                  ld           a1, 36(t0)
                  sb           s11, 36(s5)
                  lbu          t6, 71(t0)
                  sb           s8, -11(s3)
                  lbu          gp, 1527(s10)
                  lhu          s1, 1731(s10)
                  lw           s0, -36(s5)
                  lbu          t1, -215(t0)
                  lb           s6, 1140(s10)
                  sd           s11, 52(s5) #end load_store_instr_stream_2
                  sb           s2, 690(s10)
                  sb           s3, 146(t0)
                  lhu          zero, 10(s3) #end load_store_instr_stream_4
                  sb           t5, -73(t0) #end load_store_instr_stream_3
                  lbu          s8, -610(tp) #end load_store_instr_stream_1
                  lh           ra, 67(s10) #end load_store_instr_stream_0
                  la           sp, region_0+205 #start riscv_hazard_instr_stream_3
                  csrrs        t5, 0x340, a6
                  lw           t1, 719(sp)
                  remuw        s5, t1, t5
                  c.li         s0, 15
                  srlw         s5, t5, s4
                  lbu          s4, 874(sp)
                  lui          a6, 901275
                  mulw         s5, s0, t1
                  c.li         s0, -1
                  slt          s5, s0, t5
                  c.srli       s0, 30
                  c.xor        s0, s0
                  c.srai       s0, 22
                  lb           s0, 1364(sp)
                  fence
                  c.lui        s0, 18
                  and          s0, t5, s4
                  divw         s5, s4, s4
                  csrrs        s5, 0x340, a6
                  lb           t5, 1558(sp)
                  xori         t5, t1, -481
                  sh           t5, 25(sp)
                  c.addi       t1, 18
                  xori         s5, s0, 1204
                  add          t5, s4, t5
                  mulhu        s4, s4, s4
                  ori          t5, s4, 1140
                  c.addiw      a6, 16
                  srl          t1, t1, s5
                  lhu          s0, 1653(sp)
                  mulhsu       s0, s5, t1
                  rem          a6, t5, s4
                  sb           t5, 992(sp)
                  lbu          a6, 1674(sp)
                  lhu          a6, 129(sp)
                  mulw         t5, s4, a6
                  sb           s5, 1064(sp)
                  nop
                  c.srli       s0, 10
                  sb           a6, 858(sp)
                  sh           s5, 1725(sp)
                  divu         s4, s0, s4
                  lb           t1, 247(sp) #end riscv_hazard_instr_stream_3
                  la           a6, region_1+1483 #start load_store_instr_stream_1
                  la           a3, region_0+71 #start load_store_instr_stream_0
                  lh           t3, -725(a6)
                  sb           gp, 233(a3)
                  sb           s1, -222(a6)
                  lb           s5, 170(a3)
                  lb           zero, 30(a3)
                  sb           t3, 44(a6)
                  lbu          tp, -206(a6)
                  lhu          s1, 491(a6)
                  sd           t2, -71(a3)
                  sb           sp, 178(a3)
                  lb           s4, 218(a3)
                  sh           tp, -19(a6)
                  lbu          a2, -18(a3)
                  lbu          t6, 170(a3)
                  lb           s6, 209(a6) #end load_store_instr_stream_1
                  sb           a4, 139(a3) #end load_store_instr_stream_0
                  la           t4, region_1+1714 #start riscv_load_store_rand_instr_stream_4
                  addiw        s2, s4, -1343
                  lb           s0, -13(t4)
                  auipc        zero, 68954
                  lbu          a7, 9(t4)
                  auipc        a6, 858891
                  c.addi4spn   s1, sp, 384
                  lb           s1, 7(t4)
                  mulw         a2, a3, t0
                  csrrsi       sp, 0x340, 23
                  csrrsi       ra, 0x340, 28
                  and          s5, s3, a3
                  c.addw       a4, a0
                  csrrc        s1, 0x340, t6
                  c.add        s4, s0
                  sw           a6, 10(t4)
                  divuw        t2, tp, s6
                  lbu          s3, -15(t4)
                  lb           a6, 7(t4)
                  sh           ra, 8(t4)
                  lbu          s5, -14(t4)
                  sb           s6, 12(t4)
                  addiw        s0, s9, -965
                  addiw        s11, s1, 698
                  c.xor        s0, a0
                  .4byte 0x00100073 # ebreak
                  c.subw       a3, a1
                  lbu          a7, -13(t4)
                  lhu          zero, -8(t4)
                  srliw        tp, s3, 1
                  lbu          t5, -5(t4)
                  lbu          s5, -9(t4)
                  sb           a3, 14(t4)
                  sb           t2, 13(t4)
                  auipc        a7, 384355
                  lui          a6, 668055
                  c.addi4spn   a2, sp, 112
                  sb           a6, -14(t4)
                  fence.i
                  lb           t3, -9(t4)
                  lb           gp, -7(t4) #end riscv_load_store_rand_instr_stream_4
                  addi         a4, zero, 2 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_3_44_0_t:     xor          t2, ra, s5
                  addi         a4, a4, -2 #update loop 0 counter
                  c.beqz       a4, sub_3_44_0_t #branch for loop 0
                  sll          t2, s6, a3
                  la           t6, region_0+1195 #start riscv_load_store_hazard_instr_stream_6
                  srlw         ra, a6, t1
                  lbu          s11, -24(t6)
                  mulh         s11, s9, s0
                  divuw        t2, a1, t3
                  lb           tp, -24(t6)
                  sraiw        a2, s2, 4
                  divw         s10, gp, a4
                  lbu          a4, -24(t6)
                  sb           s1, -24(t6)
                  sb           t0, -24(t6)
                  sb           t3, -24(t6)
                  lb           t4, -24(t6)
                  sb           a3, -24(t6)
                  lbu          t3, -24(t6)
                  lhu          t5, -3(t6)
                  sb           tp, -3(t6)
                  sw           t4, -3(t6)
                  lh           zero, -3(t6) #end riscv_load_store_hazard_instr_stream_6
                  la           t2, region_1+582 #start load_store_instr_stream_1
                  lb           ra, -18(t2)
                  la           s1, region_1+1073 #start load_store_instr_stream_3
                  la           s2, region_1+212 #start load_store_instr_stream_2
                  la           a3, region_1+1072 #start load_store_instr_stream_0
                  sw           a2, 76(a3)
                  lbu          t1, 7(s2)
                  sb           a4, -40(t2)
                  sb           a2, -7(s2)
                  sh           a0, 230(a3)
                  lb           s10, 208(s1)
                  lbu          t4, 6(s2)
                  lhu          s3, 126(a3)
                  lbu          t5, 16(s1)
                  lbu          s4, -15(s2)
                  lbu          s8, -3(s2)
                  lhu          t4, -2(t2)
                  lbu          ra, -182(a3)
                  lb           a2, 255(a3)
                  lbu          t3, 3(s2)
                  lb           s4, 162(a3)
                  lhu          s3, -14(a3)
                  sb           a0, -3(s2) #end load_store_instr_stream_2
                  lh           s6, 18(t2)
                  lbu          s4, 49(t2)
                  lbu          s11, -156(s1)
                  lbu          t0, 53(t2)
                  lhu          t6, -81(s1)
                  sh           s3, -2(t2)
                  lb           s3, -196(s1)
                  lhu          gp, 14(t2) #end load_store_instr_stream_1
                  lh           t6, -111(s1) #end load_store_instr_stream_3
                  lh           t1, 134(a3) #end load_store_instr_stream_0
                  la           sp, region_0+273 #start riscv_hazard_instr_stream_8
                  lb           s9, 11(sp)
                  sb           s5, -60(sp)
                  c.addi       t1, 30
                  lb           s1, 33(sp)
                  sb           s5, -60(sp)
                  csrrc        t1, 0x340, a1
                  lb           s6, 14(sp)
                  srai         s5, s6, 40
                  addw         s9, s6, s9
                  lb           s1, 23(sp)
                  lh           s6, -5(sp)
                  sra          t1, t1, a1
                  lbu          s5, -35(sp)
                  sb           t1, -26(sp)
                  lbu          s5, -40(sp)
                  lb           s9, -52(sp)
                  sw           s5, 35(sp)
                  sra          s6, a1, s1
                  csrrw        a1, 0x340, s6
                  sb           a1, 10(sp)
                  lhu          a1, 45(sp)
                  lbu          s1, -52(sp)
                  fence.i
                  addiw        a1, s6, 375
                  .4byte 0x00100073 # ebreak
                  sb           s6, -33(sp)
                  lb           a1, 62(sp)
                  remw         t1, s6, s1
                  lw           s6, -33(sp)
                  add          s1, s9, t1
                  c.slli       s9, 28
                  lhu          a1, 15(sp)
                  lbu          t1, -58(sp)
                  lui          s5, 631498
                  c.addi       s6, 10
                  divuw        s6, s9, s5
                  srli         s5, s6, 18
                  c.mv         s9, s6
                  lb           s9, 32(sp)
                  lbu          s1, 22(sp)
                  nop
                  sb           s9, 56(sp)
                  sllw         s9, t1, s6
                  lb           t1, -44(sp) #end riscv_hazard_instr_stream_8
                  la           sp, region_0+738 #start riscv_load_store_rand_instr_stream_8
                  divuw        a6, t0, t6
                  sh           s11, -24(sp)
                  lbu          zero, -63(sp)
                  sb           a3, -36(sp)
                  lb           s5, 64(sp)
                  csrrwi       a2, 0x340, 17
                  lb           s4, 43(sp)
                  or           a4, s11, a5
                  lh           s4, 54(sp)
                  lbu          gp, 63(sp)
                  lh           ra, 28(sp)
                  fence
                  c.add        a2, a6
                  rem          s1, t6, s4
                  lb           t3, -41(sp)
                  c.or         a4, a1
                  csrrc        a7, 0x340, a5
                  lbu          a2, -21(sp)
                  lb           s3, 1(sp)
                  auipc        ra, 958315
                  divw         s10, s7, s8
                  sb           ra, 63(sp)
                  sh           sp, -4(sp)
                  sb           a1, 24(sp)
                  lhu          t3, 6(sp)
                  sb           s3, -37(sp)
                  addi         s4, a3, -653
                  csrrwi       s1, 0x340, 13
                  srai         s3, s6, 44
                  divuw        tp, gp, s3
                  remuw        t0, a6, ra
                  lh           t3, 6(sp)
                  mul          s0, t0, a2
                  slt          t0, ra, t1
                  lb           t4, -33(sp) #end riscv_load_store_rand_instr_stream_8
                  la           s11, region_1+77 #start riscv_load_store_hazard_instr_stream_2
                  sh           s4, -3(s11)
                  sh           t6, -3(s11)
                  mulhsu       zero, s3, t2
                  lhu          t0, -3(s11)
                  lbu          t3, 8(s11)
                  sb           t3, 8(s11)
                  lhu          t5, 15(s11)
                  sw           a3, 15(s11)
                  sb           t5, 4(s11)
                  xor          s10, s3, s3
                  lb           t6, 4(s11)
                  c.xor        a3, a2
                  sb           a6, 4(s11)
                  sb           s2, -12(s11)
                  lhu          s8, 13(s11)
                  slliw        s8, s7, 15
                  sb           s3, -8(s11)
                  lhu          s8, -7(s11) #end riscv_load_store_hazard_instr_stream_2
                  addi         s11, zero, -4 #init loop 0 counter
                  c.mv         s8, t1
                  divw         ra, s4, a2
                  csrrs        t4, 0x340, s0
                  addi         t1, zero, -18 #init loop 0 limit
sub_3_40_0_t:     mulh         s9, s10, s11
                  addi         s11, s11, -7 #update loop 0 counter
                  csrrwi       t0, 0x340, 27
                  mulhsu       t3, s1, t2
                  sraiw        a4, s9, 8
                  bne          s11, t1, sub_3_40_0_t #branch for loop 0
                  srl          t6, a7, s1
                  la           s3, region_1+81 #start riscv_load_store_hazard_instr_stream_9
                  lb           s2, -16(s3)
                  sb           s9, -16(s3)
                  lb           s11, -16(s3)
                  lb           t1, 8(s3)
                  lbu          t0, -3(s3)
                  lh           a3, -11(s3)
                  lh           t1, -11(s3)
                  lbu          gp, 0(s3)
                  lbu          t2, -2(s3)
                  lh           a6, 11(s3)
                  lbu          zero, 11(s3)
                  lbu          s6, 16(s3)
                  c.nop
                  sb           a1, 8(s3)
                  lb           s0, -2(s3)
                  sb           s4, 12(s3) #end riscv_load_store_hazard_instr_stream_9
                  la           s1, region_1+1786 #start load_store_instr_stream_3
                  la           t4, region_1+103 #start load_store_instr_stream_2
                  la           s4, region_1+1167 #start load_store_instr_stream_1
                  sb           s0, -30(t4)
                  sw           s2, -7(t4)
                  la           tp, region_1+174 #start load_store_instr_stream_0
                  lb           a6, -50(t4)
                  lbu          t0, -10(t4)
                  sh           ra, -33(s4)
                  sb           s7, 52(t4)
                  lbu          ra, 15(s1)
                  sh           s11, -33(s4)
                  lb           t6, -2(tp)
                  sd           ra, -10(s1)
                  lbu          t3, -9(s1)
                  lbu          a2, 3(s1)
                  lb           t0, -12(s1) #end load_store_instr_stream_3
                  lb           t3, 21(t4)
                  lb           s9, -16(s4)
                  ld           sp, -55(s4)
                  lbu          t1, 15(tp)
                  lbu          sp, 52(s4)
                  sb           s10, -22(s4)
                  lb           s2, -5(tp)
                  lh           a1, 37(t4)
                  sb           t5, 11(tp)
                  lb           s2, 12(tp)
                  lh           s5, -39(t4)
                  sh           tp, -43(t4)
                  lb           a7, 52(s4)
                  lbu          ra, 22(s4) #end load_store_instr_stream_1
                  lbu          s5, 60(t4) #end load_store_instr_stream_2
                  sb           s6, 6(tp) #end load_store_instr_stream_0
                  la           t1, region_0+1847 #start load_store_instr_stream_1
                  lb           sp, -49(t1)
                  sb           s0, -2(t1)
                  lbu          s6, -56(t1)
                  la           a3, region_1+674 #start load_store_instr_stream_0
                  lwu          s1, -63(t1)
                  lb           s8, 5(a3)
                  lw           t3, 9(t1)
                  lhu          tp, 1(t1)
                  lbu          s6, 3(a3)
                  sb           t2, 44(t1) #end load_store_instr_stream_1
                  lb           a7, -10(a3)
                  lw           a4, -2(a3)
                  sb           zero, 12(a3) #end load_store_instr_stream_0
                  la           s6, region_0+1848 #start riscv_load_store_hazard_instr_stream_3
                  c.addiw      s10, -1
                  sd           a0, 16(s6)
                  sd           a0, 16(s6)
                  lh           t4, 2(s6)
                  sh           s1, 2(s6)
                  lhu          s2, 2(s6)
                  sb           a1, 16(s6)
                  lhu          a1, 10(s6)
                  slt          t0, t2, t4
                  lbu          s2, 9(s6)
                  add          s9, s10, s4
                  lw           s2, 0(s6)
                  sb           sp, 0(s6)
                  lwu          sp, 0(s6)
                  lhu          a4, 0(s6)
                  sw           s4, 0(s6)
                  sb           s11, -2(s6)
                  c.subw       s0, a3
                  sb           s4, -5(s6)
                  lb           tp, -5(s6)
                  lb           s3, 11(s6)
                  lbu          t6, -4(s6)
                  lb           zero, -12(s6)
                  csrrci       zero, 0x340, 0
                  remu         a6, s4, sp
                  sb           s2, -14(s6) #end riscv_load_store_hazard_instr_stream_3
                  la           a7, region_1+1904 #start riscv_hazard_instr_stream_2
                  c.lui        a4, 31
                  sb           s1, -234(a7)
                  lb           s0, -1638(a7)
                  fence
                  sb           tp, -617(a7)
                  lbu          tp, -1166(a7)
                  lb           s0, -1175(a7)
                  lbu          tp, -112(a7)
                  lbu          a4, -1656(a7)
                  lb           t5, -1733(a7)
                  lb           t0, -1705(a7)
                  lb           tp, -966(a7)
                  lbu          t5, -1307(a7)
                  c.addi       s0, -1
                  remw         t5, t0, s1
                  c.andi       a4, 12
                  subw         tp, t0, t5
                  lb           a4, -1846(a7)
                  lwu          s0, -1768(a7)
                  sb           t0, -1425(a7)
                  c.addi       s0, -1
                  c.subw       s1, s1
                  lb           s0, -1623(a7)
                  sh           t0, -850(a7)
                  lb           a4, -847(a7)
                  lbu          s1, -555(a7)
                  lbu          s0, -906(a7)
                  sb           s0, -1791(a7)
                  lh           a4, -904(a7)
                  rem          a4, t0, tp
                  sb           s0, -1318(a7)
                  lbu          t0, 47(a7)
                  lb           t0, -1030(a7)
                  addw         tp, s0, t0
                  sraiw        tp, a4, 3
                  csrrw        tp, 0x340, tp
                  auipc        t5, 805310
                  and          s0, t5, s0
                  c.and        s1, s0
                  auipc        s0, 688615
                  lb           t0, -1357(a7)
                  lbu          t0, -827(a7)
                  c.srai       s1, 18
                  sw           a4, -1104(a7) #end riscv_hazard_instr_stream_2
                  la           sp, region_0+617 #start riscv_load_store_rand_instr_stream_7
                  mul          t4, gp, s6
                  c.srai       s0, 31
                  lb           t3, -18(sp)
                  xor          zero, a2, a7
                  mulhu        t6, s8, s2
                  c.andi       a2, -1
                  c.addw       s0, a4
                  sb           t3, -72(sp)
                  sltiu        s2, gp, 455
                  lwu          s5, 39(sp)
                  andi         t5, ra, 688
                  c.add        a7, a4
                  sh           a1, -145(sp)
                  c.mv         a7, a7
                  lb           gp, 192(sp)
                  lhu          a2, -179(sp)
                  sub          t3, a1, s1
                  mulhsu       s6, ra, a7
                  c.xor        s1, a5
                  sb           s10, -588(sp)
                  c.addi       s11, -1
                  lb           s5, -119(sp)
                  lhu          s4, 681(sp)
                  c.mv         a3, a0
                  remu         a6, t1, s6
                  remw         a3, t5, s10
                  sh           s10, 1221(sp)
                  c.addiw      a7, -1
                  lhu          t3, 749(sp)
                  c.or         s0, a2
                  auipc        t4, 355153
                  sb           s0, 442(sp)
                  subw         zero, s3, t0
                  sb           s5, 10(sp)
                  sb           s9, 862(sp)
                  c.or         a4, a4
                  c.addi       a1, -1
                  c.lui        t3, 19
                  lbu          gp, -252(sp)
                  sb           zero, 909(sp)
                  sh           s7, 817(sp)
                  lb           s5, -134(sp) #end riscv_load_store_rand_instr_stream_7
sub_3_16:         jal          t1, 0f
0:                jal          t1, 15f
1:                jal          ra, 5f
2:                c.j          22f
3:                jal          ra, 14f
4:                jal          s11, 9f
5:                c.j          11f
6:                c.j          10f
7:                c.j          8f
8:                c.j          13f
9:                jal          ra, 1b
10:               c.j          23f
11:               c.j          20f
12:               c.j          3b
13:               c.j          12b
14:               jal          ra, 18f
15:               jal          tp, 2b
16:               jal          a3, 19f
17:               jal          s8, 16b
18:               jal          t0, 6b
19:               jal          ra, 21f
20:               jal          ra, 17b
21:               c.j          24f
22:               c.j          7b
23:               c.j          4b
24:               sll          t6, a6, s8
                  la           t0, region_1+1879 #start load_store_instr_stream_0
                  la           a3, region_1+133 #start load_store_instr_stream_1
                  sh           zero, -913(t0)
                  sb           s7, 8(a3)
                  lhu          sp, -1401(t0)
                  lb           a6, 1(a3)
                  lb           zero, -618(t0)
                  sb           a7, -14(a3)
                  sb           s1, 4(a3)
                  lb           s8, -14(a3)
                  lb           t5, -362(t0)
                  lhu          s5, -67(t0)
                  sw           a5, -13(a3) #end load_store_instr_stream_1
                  lbu          gp, -1157(t0)
                  lbu          t1, -1004(t0) #end load_store_instr_stream_0
                  la           s1, region_1+881 #start riscv_load_store_hazard_instr_stream_8
                  lhu          zero, -21(s1)
                  sw           s8, -21(s1)
                  lw           s4, -21(s1)
                  lhu          ra, 33(s1)
                  sb           a2, 33(s1)
                  c.nop
                  lh           s9, 33(s1)
                  lbu          s0, 10(s1)
                  lb           t0, 10(s1)
                  sb           s10, 10(s1)
                  lbu          sp, 10(s1)
                  lbu          t5, 10(s1)
                  lbu          t6, 10(s1)
                  lhu          zero, -23(s1) #end riscv_load_store_hazard_instr_stream_8
                  la           sp, region_1+1215 #start riscv_load_store_hazard_instr_stream_4
                  sraiw        s6, t1, 28
                  fence
                  lbu          s9, 8(sp)
                  lbu          s3, 16(sp)
                  srl          s11, s11, a1
                  c.xor        s0, s1
                  sb           t5, 16(sp)
                  lbu          a3, 16(sp)
                  lbu          t2, -43(sp)
                  lb           s0, -43(sp)
                  lb           a3, -14(sp)
                  sb           s7, -10(sp)
                  lb           t4, 19(sp)
                  sb           gp, 19(sp)
                  lhu          zero, 19(sp)
                  lhu          s0, 19(sp)
                  lb           s0, -22(sp)
                  lbu          s10, -22(sp)
                  lb           s11, -22(sp) #end riscv_load_store_hazard_instr_stream_4
                  addi         s0, zero, 9 #init loop 0 counter
                  divuw        s5, a5, t4
                  addi         zero, zero, 0 #init loop 0 limit
                  add          t1, zero, s7
sub_3_45_0_t:     c.sub        a4, s1
                  addi         s0, s0, -9 #update loop 0 counter
                  c.beqz       s0, sub_3_45_0_t #branch for loop 0
                  ori          t2, s4, 1249
sub_3_18:         jal          t1, 13f
0:                jal          a1, 11f
1:                c.j          18f
2:                jal          ra, 10f
3:                c.j          17f
4:                jal          t1, 9f
5:                jal          ra, 2b
6:                c.j          12f
7:                jal          t1, 5b
8:                c.j          16f
9:                c.j          3b
10:               jal          t1, 6b
11:               c.j          14f
12:               c.j          15f
13:               c.j          8b
14:               c.j          1b
15:               c.j          0b
16:               jal          ra, 4b
17:               jal          t1, 7b
18:               lui          gp, 984731
                  la           s2, region_0+616 #start load_store_instr_stream_1
                  la           s3, region_1+128 #start load_store_instr_stream_0
                  sb           s4, 593(s2)
                  sh           a3, 64(s3)
                  lbu          tp, -21(s3)
                  lbu          t1, -287(s2)
                  lbu          ra, -20(s3)
                  sb           s5, 902(s2)
                  lbu          gp, 63(s3)
                  lb           tp, 935(s2)
                  lbu          s5, 48(s3)
                  lbu          a6, -67(s2)
                  lbu          a2, 378(s2)
                  sb           a7, 770(s2)
                  sb           s9, 1191(s2)
                  lb           tp, 699(s2)
                  ld           tp, 384(s2) #end load_store_instr_stream_1
                  lbu          s0, 63(s3) #end load_store_instr_stream_0
                  la           sp, region_0+1055 #start riscv_load_store_rand_instr_stream_6
                  lbu          s10, 8(sp)
                  lb           a7, -32(sp)
                  lh           s9, 7(sp)
                  lh           t3, -9(sp)
                  c.sub        a1, a2
                  slt          a2, a7, gp
                  lbu          t5, 12(sp)
                  mulw         t0, s11, s0
                  sltu         s4, t3, s6
                  srlw         t4, s4, sp
                  lhu          a3, 49(sp)
                  csrrci       s10, 0x340, 0
                  lw           t4, 33(sp)
                  sb           a2, 37(sp)
                  mul          s0, t2, s8
                  srl          zero, a1, s2
                  ori          s11, gp, -719
                  lhu          s6, 23(sp)
                  c.li         s11, -1
                  remuw        ra, t0, a2
                  sltiu        t4, a3, -1394
                  lh           t4, 59(sp)
                  c.addiw      t0, 7
                  lbu          t0, -6(sp)
                  sw           t2, -43(sp)
                  csrrwi       a2, 0x340, 6
                  lbu          s2, -27(sp) #end riscv_load_store_rand_instr_stream_6
                  la           s2, region_0+1133 #start riscv_load_store_hazard_instr_stream_1
                  lw           t6, 15(s2)
                  srlw         a1, t6, s1
                  lb           s9, 9(s2)
                  sb           zero, 0(s2)
                  lbu          s4, 0(s2)
                  lb           t3, 0(s2)
                  sb           t1, 0(s2)
                  sb           s10, 0(s2)
                  ld           a7, 11(s2)
                  mul          s5, a4, zero
                  sh           zero, -9(s2)
                  sh           a4, 15(s2)
                  sh           a3, -7(s2)
                  lb           s3, -7(s2)
                  lhu          s11, -7(s2)
                  slt          t2, gp, zero
                  and          zero, a7, s7
                  mulw         s1, s6, t5
                  lhu          a6, -7(s2)
                  c.addi       t2, 1
                  lbu          s0, 0(s2)
                  lh           s5, -3(s2) #end riscv_load_store_hazard_instr_stream_1
                  la           gp, region_1+1156 #start load_store_instr_stream_0
                  lbu          sp, -9(gp)
                  la           t3, region_0+890 #start load_store_instr_stream_1
                  lw           t1, -10(t3)
                  lhu          s5, 10(t3)
                  lb           t1, -13(gp)
                  lbu          s2, -1(t3)
                  sh           s2, -8(gp)
                  lbu          a6, -4(t3)
                  sb           tp, 5(gp)
                  lb           s5, -11(t3)
                  sh           a2, 0(t3) #end load_store_instr_stream_1
                  lh           a6, 14(gp) #end load_store_instr_stream_0
                  la           s1, region_0+1121 #start load_store_instr_stream_0
                  la           s9, region_1+572 #start load_store_instr_stream_1
                  sb           t2, 0(s1)
                  lbu          s2, 37(s9)
                  lhu          s2, 61(s1)
                  lb           t2, 50(s9)
                  lb           t6, 61(s1)
                  lbu          s8, 30(s1)
                  lb           a7, 47(s9)
                  lh           s10, -57(s1)
                  lbu          t4, 54(s1)
                  sb           a2, 42(s9)
                  sw           s4, -13(s1)
                  ld           s6, 12(s9) #end load_store_instr_stream_1
                  sh           a3, 7(s1)
                  sh           s1, -35(s1) #end load_store_instr_stream_0
                  la           s5, region_1+1291 #start load_store_instr_stream_1
                  la           gp, region_1+693 #start load_store_instr_stream_0
                  sb           t1, 6(s5)
                  lbu          a6, 8(s5)
                  lh           s10, 547(gp)
                  lbu          a1, 10(s5)
                  lb           a1, 984(gp)
                  lb           a4, 357(gp)
                  sb           t2, 11(s5)
                  lb           s9, 16(s5)
                  lbu          s2, -294(gp)
                  sb           gp, 1060(gp)
                  sw           t3, 5(s5) #end load_store_instr_stream_1
                  lbu          t1, 352(gp) #end load_store_instr_stream_0
                  la           gp, region_0+339 #start load_store_instr_stream_0
                  la           ra, region_1+1830 #start load_store_instr_stream_1
                  lbu          s4, -410(ra)
                  lb           s1, -63(gp)
                  lbu          s1, -475(ra)
                  lh           t3, 33(gp)
                  lb           sp, 21(ra)
                  lb           s3, -46(gp)
                  sh           s4, -1598(ra)
                  lb           s9, 61(gp)
                  sh           a1, -1076(ra)
                  sh           s11, -43(gp)
                  lbu          s2, 111(ra)
                  lb           s0, 9(gp)
                  sb           a4, -593(ra)
                  lb           t3, -549(ra)
                  sh           s0, -946(ra) #end load_store_instr_stream_1
                  sb           s10, 64(gp) #end load_store_instr_stream_0
                  la           t6, region_1+657 #start riscv_load_store_rand_instr_stream_1
                  remuw        t2, s4, a6
                  lb           s8, 37(t6)
                  lb           t5, 43(t6)
                  sb           s0, 64(t6)
                  lbu          t1, 26(t6)
                  lb           s6, 8(t6)
                  lb           a6, -20(t6)
                  sb           s1, -9(t6)
                  fence
                  c.add        gp, a6
                  lui          s0, 386083
                  divw         s5, a0, a4
                  lh           gp, 43(t6)
                  lbu          tp, 6(t6)
                  and          ra, t2, s3
                  lhu          s9, 1(t6)
                  lbu          s10, -54(t6)
                  csrrc        s10, 0x340, t2
                  andi         t3, s3, -1968
                  c.li         t2, -1
                  lh           a6, -35(t6)
                  lbu          t5, 52(t6)
                  lw           s10, 7(t6)
                  mulhu        s1, s3, s3
                  sb           t1, -22(t6)
                  andi         s5, s3, 414
                  sb           a4, -15(t6)
                  sh           t0, -47(t6)
                  sraiw        a6, a0, 15
                  lb           t4, -6(t6)
                  and          a4, a5, a6
                  c.or         a3, a0
                  sllw         s5, gp, t4
                  lbu          s4, 42(t6)
                  addiw        s11, t5, 848
                  lb           s10, 5(t6) #end riscv_load_store_rand_instr_stream_1
                  la           s4, region_0+1935 #start load_store_instr_stream_0
                  lhu          t3, -15(s4)
                  la           sp, region_0+747 #start load_store_instr_stream_1
                  sh           s8, 1(sp)
                  lbu          tp, 8(s4)
                  lb           t6, 7(s4)
                  lbu          s5, -16(sp)
                  lbu          s2, -4(s4)
                  lb           a1, 12(sp)
                  lb           t4, -8(s4)
                  lhu          zero, -13(sp)
                  lbu          a7, 0(s4)
                  lbu          t1, 16(s4)
                  lb           a7, 10(sp)
                  lw           a3, 5(sp) #end load_store_instr_stream_1
                  lb           s3, 2(s4) #end load_store_instr_stream_0
                  la           a2, region_0+780 #start load_store_instr_stream_1
                  lbu          s11, 37(a2)
                  la           t2, region_1+947 #start load_store_instr_stream_0
                  sb           s11, 353(a2)
                  sh           a4, -179(t2)
                  lbu          s9, -167(a2)
                  lh           s5, 1024(a2)
                  sb           s9, -202(t2)
                  lbu          a6, -439(a2)
                  sb           a4, 188(t2)
                  sb           t1, 1064(a2)
                  lh           sp, 314(a2)
                  sh           a3, 1086(a2)
                  sb           t0, 90(t2)
                  lbu          t5, 33(a2)
                  lb           gp, 977(a2) #end load_store_instr_stream_1
                  sb           s8, 86(t2)
                  sb           s5, 19(t2) #end load_store_instr_stream_0
                  la           sp, region_0+407 #start riscv_hazard_instr_stream_7
                  sltu         s6, t6, zero
                  lbu          t3, -6(sp)
                  c.addw       a2, a4
                  slt          zero, t3, a2
                  srlw         a4, a2, zero
                  fence
                  sh           t6, 3(sp)
                  c.or         a4, a4
                  lb           s6, 4(sp)
                  subw         s6, zero, s6
                  sh           zero, 1(sp)
                  sraw         zero, t3, s6
                  lb           a2, 3(sp)
                  sb           a4, -16(sp)
                  lbu          a2, -4(sp)
                  or           a2, t6, zero
                  addiw        t6, s6, -292
                  addw         zero, zero, a4
                  lb           t3, -2(sp)
                  lb           a4, -2(sp)
                  sub          s6, a2, zero
                  csrrci       s6, 0x340, 0
                  csrrsi       t6, 0x340, 16
                  slt          a2, a4, t6
                  divu         a2, a2, t3
                  lbu          t3, -12(sp)
                  remu         zero, a4, a4
                  lbu          s6, 0(sp)
                  lhu          s6, 7(sp)
                  lb           zero, 0(sp)
                  lbu          t6, 1(sp)
                  xori         a4, s6, 442
                  c.xor        a2, a4
                  lb           t3, 4(sp)
                  c.addiw      s6, -1
                  lb           t6, -12(sp)
                  sb           zero, 1(sp) #end riscv_hazard_instr_stream_7
                  la           s8, region_1+1577 #start load_store_instr_stream_1
                  lhu          t5, -599(s8)
                  la           a1, region_0+111 #start load_store_instr_stream_0
                  lb           ra, -560(s8)
                  lbu          a3, 4(a1)
                  lh           a4, -3(a1)
                  lb           s2, -1567(s8)
                  lw           t0, -3(a1)
                  sb           s10, -1406(s8)
                  sb           zero, 14(a1)
                  lb           s6, -744(s8)
                  lh           s5, 7(a1)
                  sb           s2, -727(s8)
                  lb           s4, -1303(s8)
                  lw           s6, -765(s8) #end load_store_instr_stream_1
                  sb           a3, -2(a1)
                  lhu          s0, -1(a1) #end load_store_instr_stream_0
                  addi         t0, zero, -1 #init loop 0 counter
                  xori         s4, a3, 782
                  c.addi16sp   sp, 176
                  div          t2, s1, s9
                  mulw         gp, a0, ra
                  c.slli       s3, 25
                  addi         tp, zero, 17 #init loop 0 limit
                  nop
                  or           s9, s5, t6
                  csrrci       s0, 0x340, 0
                  c.mv         t4, sp
                  divuw        s3, s6, a5
                  div          s1, t2, s2
sub_3_41_0_t:     lui          t2, 500749
                  and          t6, s0, s7
                  remw         s2, s4, s8
                  remuw        s11, s8, gp
                  c.lui        a3, 28
                  slliw        s9, a1, 14
                  addi         t0, t0, 2 #update loop 0 counter
                  slliw        t3, t4, 24
                  mulw         s0, gp, a0
                  beq          t0, tp, sub_3_41_0_t #branch for loop 0
                  srlw         s3, s10, s11
sub_3_14:         jal          t1, 2f
0:                jal          s9, 4f
1:                c.j          0b
2:                c.j          10f
3:                jal          ra, 8f
4:                jal          ra, 6f
5:                jal          ra, 7f
6:                jal          t1, 12f
7:                jal          s8, 1b
8:                c.j          5b
9:                jal          t6, 11f
10:               c.j          3b
11:               c.j          13f
12:               c.j          9b
13:               csrrci       s10, 0x340, 28
                  la           sp, region_1+1364 #start riscv_load_store_hazard_instr_stream_5
                  lb           a2, -1(sp)
                  lhu          t2, 2(sp)
                  remw         s5, tp, tp
                  c.lwsp       s5, 4(sp)
                  sh           s9, 6(sp)
                  slt          a1, t2, zero
                  lbu          ra, -13(sp)
                  csrrs        t5, 0x340, s4
                  c.swsp       s10, 8(sp)
                  lbu          s1, 11(sp)
                  sb           s7, 11(sp)
                  lb           s1, 11(sp)
                  sb           a1, 13(sp)
                  lui          s3, 640631
                  lbu          t0, 13(sp)
                  andi         a7, t5, -366
                  sb           s7, 15(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           t3, region_0+443 #start load_store_instr_stream_2
                  la           t4, region_0+1052 #start load_store_instr_stream_1
                  sh           s1, 6(t4)
                  la           a1, region_0+1190 #start load_store_instr_stream_4
                  la           ra, region_0+459 #start load_store_instr_stream_0
                  sb           s1, 14(a1)
                  sb           t6, -10(t4)
                  sh           a1, -6(t4)
                  la           a4, region_0+650 #start load_store_instr_stream_3
                  lbu          s9, 3(t4)
                  lbu          a3, -10(a4)
                  sb           s0, -5(t3)
                  lb           a7, 22(ra)
                  lbu          s6, 22(t3)
                  sb           t5, -159(t3)
                  lb           t6, -62(ra)
                  lhu          s1, -59(ra)
                  lhu          t5, 235(t3)
                  lb           s9, -10(a1)
                  lh           s1, -2(a1)
                  lbu          zero, 3(t4)
                  lb           a2, 0(a4)
                  lb           gp, -2(t4)
                  lhu          a7, 59(ra)
                  lh           s3, 6(a1)
                  sh           a7, 0(a4)
                  sb           ra, -17(ra)
                  lb           t5, -74(t3)
                  lb           s11, -7(a1)
                  lbu          sp, 12(ra)
                  lb           s0, 15(a4)
                  sb           s1, -9(a1)
                  lb           a2, -27(t3)
                  lb           t2, -151(t3)
                  lhu          s11, -16(t4) #end load_store_instr_stream_1
                  sb           a7, 168(t3)
                  lbu          s6, -17(ra)
                  sb           a6, 239(t3)
                  sh           gp, 8(a4) #end load_store_instr_stream_3
                  lh           s9, 19(t3) #end load_store_instr_stream_2
                  sh           t3, 4(a1) #end load_store_instr_stream_4
                  lbu          s11, 22(ra) #end load_store_instr_stream_0
                  addi         t0, zero, 5 #init loop 0 counter
                  ori          s11, s8, 1031
                  csrrc        s6, 0x340, s11
                  div          s3, s10, sp
                  srai         a1, s6, 51
                  sll          t4, s11, s3
                  csrrci       a4, 0x340, 3
                  c.and        a4, a1
                  andi         s3, ra, 1519
                  c.andi       s0, -1
                  addi         a3, zero, 14 #init loop 0 limit
                  sltu         s8, t3, a3
                  sltiu        tp, s0, -959
sub_3_46_0_t:     c.nop
                  addi         t0, t0, 1 #update loop 0 counter
                  c.slli       s1, 18
                  sraw         s4, s9, a6
                  c.slli       s5, 25
                  csrrc        t3, 0x340, s2
                  sraw         a7, sp, a6
                  xor          t4, a4, t4
                  xor          t5, a0, s7
                  mulw         t2, s10, zero
                  sltu         s4, s4, s9
                  mulhu        s8, a6, zero
                  bltu         t0, a3, sub_3_46_0_t #branch for loop 0
                  xori         a4, s10, -1975
                  la           sp, region_0+143 #start riscv_load_store_rand_instr_stream_9
                  sb           s0, -41(sp)
                  lhu          tp, -107(sp)
                  lb           t0, -52(sp)
                  lbu          s2, 19(sp)
                  mulhu        zero, s11, s0
                  lb           s8, 108(sp)
                  lbu          s10, -136(sp)
                  lb           a3, -6(sp)
                  lbu          gp, 58(sp)
                  c.xor        a3, a3
                  sb           s8, -110(sp)
                  sb           t5, 196(sp)
                  sb           t4, -28(sp)
                  lbu          zero, -55(sp)
                  lbu          a4, -139(sp)
                  c.nop
                  lhu          s0, 183(sp)
                  addi         t6, a3, 149
                  lb           ra, 216(sp)
                  lb           ra, 109(sp)
                  lwu          t3, -39(sp)
                  lb           t5, 246(sp)
                  lh           t1, 53(sp)
                  c.xor        s0, a0
                  lb           t5, -134(sp)
                  lbu          t1, -3(sp)
                  sraiw        a3, s5, 5
                  lb           a6, -23(sp)
                  divu         s6, a0, a6
                  lb           s5, -82(sp)
                  c.or         a1, s0
                  lb           t3, -60(sp)
                  lbu          t5, -84(sp)
                  c.addiw      s1, -1
                  ld           a4, 201(sp)
                  lhu          s4, -41(sp)
                  lbu          s10, 197(sp)
                  sb           a1, -80(sp)
                  sll          a6, s0, s4
                  c.addi       gp, 29
                  lb           t4, 180(sp) #end riscv_load_store_rand_instr_stream_9
                  la           s5, region_1+1628 #start load_store_instr_stream_1
                  la           a6, region_1+859 #start load_store_instr_stream_0
                  sh           s10, -54(s5)
                  lb           a4, -656(a6)
                  sh           s2, -58(s5)
                  sb           ra, 29(s5)
                  sb           sp, 437(a6)
                  ld           t5, 36(s5)
                  lh           a3, 40(s5)
                  sb           s4, 532(a6)
                  lh           s2, 767(a6)
                  lhu          t0, 26(s5)
                  lh           s6, 42(s5)
                  lb           s11, 383(a6)
                  lh           ra, 711(a6)
                  sb           ra, -45(s5)
                  sb           a4, 398(a6)
                  lhu          a2, 48(s5) #end load_store_instr_stream_1
                  lbu          s10, 1(a6) #end load_store_instr_stream_0
sub_3_17:         jal          t1, 6f
0:                jal          ra, 3f
1:                jal          t1, 15f
2:                c.j          9f
3:                jal          ra, 4f
4:                c.j          8f
5:                c.j          11f
6:                jal          ra, 0b
7:                c.j          1b
8:                jal          ra, 5b
9:                jal          ra, 7b
10:               jal          a6, 17f
11:               jal          s1, 14f
12:               jal          ra, 13f
13:               c.j          2b
14:               jal          s9, 16f
15:               jal          t6, 10b
16:               jal          ra, 12b
17:               or           gp, s1, t3
                  la           s3, region_1+1236 #start load_store_instr_stream_2
                  lbu          s6, -5(s3)
                  ld           s6, 740(s3)
                  la           a1, region_1+854 #start load_store_instr_stream_1
                  ld           t6, -540(s3)
                  la           t4, region_1+419 #start load_store_instr_stream_0
                  lbu          t3, -782(s3)
                  lw           a7, -166(a1)
                  lb           t6, 264(t4)
                  sb           sp, 781(a1)
                  sb           s8, 118(t4)
                  lbu          a2, -1147(s3)
                  sb           s4, -120(t4)
                  lhu          s5, 43(t4)
                  lb           t5, 302(a1)
                  lhu          s5, 698(a1)
                  lb           sp, -417(s3)
                  lb           s1, 1240(t4)
                  lb           tp, -535(a1)
                  lbu          t2, 972(t4)
                  lb           sp, -438(s3)
                  sb           a3, -807(s3)
                  sb           a5, 1315(t4)
                  lh           t2, -372(s3) #end load_store_instr_stream_2
                  lh           s10, -524(a1)
                  sb           t3, 92(a1) #end load_store_instr_stream_1
                  lb           a6, 382(t4) #end load_store_instr_stream_0
                  la           s10, region_1+374 #start riscv_load_store_hazard_instr_stream_7
                  lbu          gp, 19(s10)
                  lh           s3, -24(s10)
                  lh           a6, -58(s10)
                  lb           s6, -28(s10)
                  lb           sp, -28(s10)
                  sb           t6, 1(s10)
                  lb           t4, -9(s10)
                  lb           t5, -9(s10)
                  lb           a7, -9(s10)
                  lbu          s6, -43(s10)
                  lbu          s3, -43(s10)
                  lbu          s8, -43(s10)
                  xori         a1, s8, -1217
                  sb           gp, -43(s10)
                  lbu          s5, -43(s10)
                  lb           a4, -43(s10)
                  lbu          t0, -43(s10)
                  c.slli       s11, 15
                  divuw        s4, sp, t6
                  lb           a2, -43(s10)
                  lbu          gp, -43(s10)
                  sw           a1, 42(s10) #end riscv_load_store_hazard_instr_stream_7
                  la           a1, region_1+593 #start riscv_hazard_instr_stream_0
                  fence
                  c.addw       a3, a4
                  ld           a4, 7(a1)
                  lbu          t2, -14(a1)
                  lbu          a3, 5(a1)
                  and          a4, a2, a2
                  sb           a2, -11(a1)
                  sb           a2, -12(a1)
                  sb           a2, -2(a1)
                  sb           a4, 0(a1)
                  c.slli       t1, 21
                  csrrc        a6, 0x340, a3
                  lhu          t2, -3(a1)
                  sb           a6, -15(a1)
                  lbu          a6, -6(a1)
                  c.addw       a2, a2
                  fence
                  sb           t1, 5(a1)
                  mul          a4, t1, a6
                  lb           a4, 1(a1)
                  lb           t2, -10(a1)
                  slli         t2, t2, 18
                  divw         a6, t1, t1
                  lbu          a6, 10(a1)
                  lb           t2, 10(a1)
                  csrrw        a3, 0x340, a3
                  sb           a2, -10(a1)
                  lb           a2, 13(a1)
                  lhu          t1, -3(a1)
                  lbu          a3, -12(a1)
                  mulw         a4, a3, a6
                  or           a6, a3, a2
                  lb           a6, -7(a1)
                  addw         a3, a4, t2
                  remuw        t1, a6, t2
                  lb           t1, -14(a1)
                  srliw        a2, a3, 28
                  addiw        a3, a3, -1654
                  lbu          t1, -12(a1)
                  sb           a6, 1(a1)
                  lbu          t2, 8(a1)
                  c.srli       a4, 1
                  lhu          a4, -15(a1)
                  lbu          t1, -14(a1)
                  lb           a3, 2(a1)
                  c.addiw      a4, -1
                  c.srli       a2, 31
                  lhu          t1, 7(a1)
                  csrrsi       a3, 0x340, 0
                  sb           a4, -15(a1)
                  divu         a2, a6, a2
                  lbu          t1, -13(a1) #end riscv_hazard_instr_stream_0
sub_3_12:         jal          t1, 15f
0:                jal          sp, 20f
1:                jal          gp, 17f
2:                jal          s11, 12f
3:                c.j          1b
4:                jal          s10, 3b
5:                jal          sp, 18f
6:                jal          t0, 4b
7:                c.j          0b
8:                c.j          10f
9:                jal          t1, 5b
10:               c.j          7b
11:               c.j          6b
12:               c.j          14f
13:               c.j          11b
14:               c.j          13b
15:               jal          sp, 8b
16:               c.j          9b
17:               c.j          16b
18:               jal          ra, 19f
19:               c.j          21f
20:               c.j          2b
21:               rem          s8, gp, s11
sub_3_13:         jal          t1, 9f
0:                jal          t0, 3f
1:                c.j          6f
2:                c.j          5f
3:                c.j          7f
4:                c.j          11f
5:                jal          ra, 1b
6:                c.j          17f
7:                c.j          2b
8:                jal          ra, 4b
9:                c.j          15f
10:               jal          s1, 18f
11:               jal          t4, 14f
12:               jal          s6, 0b
13:               jal          ra, 12b
14:               jal          t1, 10b
15:               jal          ra, 13b
16:               c.j          8b
17:               jal          ra, 16b
18:               c.slli       gp, 19
                  la           sp, region_1+1244 #start riscv_load_store_rand_instr_stream_3
                  sh           s4, 224(sp)
                  srai         t1, gp, 56
                  c.subw       a1, a1
                  c.and        a1, a2
                  lbu          s9, -121(sp)
                  addi         t4, s0, -108
                  lh           gp, -250(sp)
                  nop
                  mulhsu       gp, s1, a6
                  lb           tp, -19(sp)
                  div          a1, t6, s8
                  divw         s8, s10, a7
                  lbu          s0, 54(sp)
                  lb           t1, 33(sp)
                  csrrc        s6, 0x340, a7
                  lb           tp, -213(sp)
                  c.subw       s1, a1
                  lbu          t0, 169(sp)
                  rem          a3, s3, s3
                  lb           t6, -55(sp)
                  lb           t3, -134(sp)
                  lbu          s3, 35(sp)
                  sb           a4, -239(sp)
                  slt          t1, a1, a5
                  lb           tp, -162(sp)
                  sh           a5, -104(sp)
                  lh           s6, 94(sp)
                  sraw         t6, t2, t6
                  subw         t1, t1, a2
                  lb           t1, -251(sp)
                  c.xor        a4, a1
                  rem          t2, s4, a0
                  lb           a7, 177(sp)
                  sb           t0, 191(sp)
                  addw         s2, s8, s8
                  sllw         s5, s2, s5
                  sll          s6, s4, s8
                  subw         ra, a6, t4
                  .4byte 0x00100073 # ebreak
                  sb           a0, -208(sp)
                  lbu          t6, 253(sp)
                  c.add        s2, s10
                  ld           t5, 68(sp)
                  add          s2, a5, a6
                  sb           gp, 153(sp) #end riscv_load_store_rand_instr_stream_3
                  addi         a2, zero, -7 #init loop 0 counter
                  c.nop
                  div          s0, tp, s11
                  c.slli       ra, 14
                  addi         zero, zero, 0 #init loop 0 limit
                  c.subw       s1, a1
                  divu         s2, s6, ra
                  c.ebreak;c.nop;
                  srli         s2, s10, 40
sub_3_42_0_t:     c.addi       a4, -1
                  slliw        a7, s3, 26
                  sub          s11, s9, a4
                  slliw        t4, a7, 13
                  srlw         t3, a4, a1
                  c.andi       a4, -1
                  addi         a2, a2, 7 #update loop 0 counter
                  slti         s1, s8, 737
                  c.bnez       a2, sub_3_42_0_t #branch for loop 0
                  srl          t1, t2, zero
                  addi         a2, zero, -7 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
                  csrrw        ra, 0x340, a7
                  fence.i
sub_3_43_1_t:     addw         s4, a1, t5
                  addi         a2, a2, 7 #update loop 1 counter
                  addi         t0, zero, 4 #init loop 0 counter
                  xori         s9, a6, 183
                  mulhsu       tp, s8, ra
                  addi         t6, zero, 14 #init loop 0 limit
sub_3_43_0_t:     remw         s0, t6, s10
                  nop
                  addi         t0, t0, 8 #update loop 0 counter
                  bltu         t0, t6, sub_3_43_0_t #branch for loop 0
                  c.beqz       a2, sub_3_43_1_t #branch for loop 1
                  fence
                  la           t5, region_1+329 #start riscv_load_store_hazard_instr_stream_0
                  sh           s8, -19(t5)
                  lb           s8, 52(t5)
                  csrrs        a3, 0x340, s10
                  sltu         a1, t5, s6
                  lb           zero, 52(t5)
                  c.nop
                  lbu          s6, 52(t5)
                  lbu          t1, 139(t5)
                  lbu          t2, -37(t5)
                  lbu          s3, -226(t5)
                  lb           t0, -182(t5)
                  lbu          a4, -215(t5)
                  lhu          gp, -215(t5)
                  mulhu        s0, s5, ra
                  lbu          s2, 157(t5)
                  lb           a7, 221(t5)
                  lb           s9, 221(t5)
                  lhu          s2, -7(t5)
                  csrrci       ra, 0x340, 23
                  sh           gp, -7(t5)
                  c.addiw      s11, 11
                  sh           a7, 149(t5)
                  sb           a4, 78(t5)
                  div          s6, s4, ra
                  lb           s0, 52(t5) #end riscv_load_store_hazard_instr_stream_0
                  divu         t4, t5, s2
                  srliw        gp, t1, 30
                  c.ebreak;c.nop;
                  c.and        s1, a5
                  rem          a7, t2, s11
                  c.addi       s1, -1
                  subw         a6, a5, a2
                  csrrci       ra, 0x340, 9
                  c.ebreak;c.nop;
                  c.srli       s1, 18
                  div          a1, a3, sp
                  c.srai       s1, 19
                  sraw         a3, s6, t2
                  c.slli       t1, 18
                  addiw        a2, t1, -1636
                  addi         a1, t1, -884
                  csrrci       s8, 0x340, 0
                  srl          a4, a3, gp
                  ori          sp, a5, -1748
                  xori         a2, t2, 881
                  c.and        a2, a0
                  sra          s6, s8, s0
                  or           t4, tp, gp
                  fence
                  bge          t5, a2, 34f
                  srl          a1, s0, s4
                  ori          a6, a1, 1791
                  beq          sp, s4, 47f
                  bgeu         s1, a5, 34f
                  c.addw       a1, a4
                  srli         s1, a6, 58
                  beq          a7, a7, 44f
                  bltu         s6, s11, 33f
                  la           s6, region_1+215 #start load_store_instr_stream_1
                  la           gp, region_0+712 #start load_store_instr_stream_0
                  lb           s11, 1052(s6)
                  sw           t1, 244(gp)
                  sb           zero, -81(gp)
                  sb           s2, -132(gp)
                  sb           s6, -192(gp)
                  sb           ra, 1211(s6)
                  lh           s0, 999(s6)
                  lh           s10, 1165(s6)
                  sb           a1, 879(s6)
                  lb           tp, 221(gp)
                  lb           a4, 359(s6)
                  lbu          s1, -105(gp)
                  lbu          a3, 491(s6)
                  lbu          t2, -175(gp)
                  sb           a4, -124(gp)
                  lb           t3, -29(s6) #end load_store_instr_stream_1
                  lbu          a2, -100(gp)
                  sb           t2, 129(gp) #end load_store_instr_stream_0
33:               c.addi16sp   sp, 192
34:               sraw         gp, s2, sp
                  c.add        s6, t0
                  c.mv         s11, a2
                  c.slli       s5, 19
                  divw         s5, sp, s3
                  c.srai       a2, 21
                  c.ebreak;c.nop;
                  c.addi4spn   a3, sp, 352
                  csrrci       a2, 0x340, 0
                  csrrw        s9, 0x340, s8
44:               addw         a3, t6, s4
                  rem          a3, s1, s9
                  remu         s5, a1, s0
47:               c.and        s0, a4
                  c.addi4spn   a3, sp, 752
                  beq          t2, gp, 63f
                  mulh         s3, s6, a6
                  c.and        a4, a2
                  divu         tp, a2, s9
                  c.addi16sp   sp, 416
                  c.addw       a3, a2
                  bgeu         sp, s7, 63f
                  sraw         a1, gp, t2
                  srlw         a3, t3, a3
                  srl          s2, a0, a7
                  sraiw        a3, sp, 31
                  divw         a3, a2, s11
                  addw         tp, a5, s11
                  addw         t3, a1, s6
63:               divw         t4, s0, s11
                  bge          s10, ra, 72f
                  c.xor        a2, a2
                  c.li         s1, -1
                  fence.i
                  srl          a1, t2, zero
                  csrrsi       t4, 0x340, 0
                  addi         tp, t4, 146
                  addi         zero, a6, -810
72:               c.addw       a3, a4
                  bge          t3, a0, 79f
                  bltu         s10, s9, 85f
                  rem          a4, a1, tp
                  sra          t2, t1, tp
                  srai         t0, s5, 3
                  c.add        t2, s6
79:               addi         s0, s1, -1993
                  c.addi4spn   s0, sp, 656
                  c.slli       t6, 26
                  sll          t1, gp, s6
                  csrrs        s6, 0x340, t1
                  nop
85:               sra          tp, a7, a2
                  c.addi       s8, 27
                  remuw        a3, sp, a7
                  xor          ra, s5, a5
                  la           t3, region_1+239 #start riscv_hazard_instr_stream_5
                  fence
                  add          a2, t4, a2
                  sub          s8, s6, t4
                  sb           s8, 0(t3)
                  sh           a3, -3(t3)
                  csrrw        a3, 0x340, s6
                  sb           a3, 7(t3)
                  c.lui        ra, 30
                  fence
                  fence
                  lbu          a3, -6(t3)
                  lh           a3, -5(t3)
                  lb           a3, -4(t3)
                  slli         a3, a2, 50
                  sb           a3, 1(t3)
                  csrrc        a3, 0x340, ra
                  divuw        s6, a2, t4
                  srli         ra, t4, 18
                  c.and        a2, a3
                  divuw        s6, a2, ra
                  lb           t4, -10(t3)
                  c.addiw      s6, 1
                  lh           s8, 5(t3)
                  lh           a3, -13(t3)
                  lui          ra, 256151
                  lbu          s6, -12(t3) #end riscv_hazard_instr_stream_5
                  slti         t2, s9, 737
                  srl          s2, a1, s1
                  remuw        t6, t3, t3
                  c.mv         a1, t3
                  c.and        a4, a3
                  sraiw        s11, sp, 19
                  divu         a4, s11, t0
                  slliw        t2, ra, 19
                  c.beqz       s0, 116f
                  lui          s1, 520979
                  csrrw        t2, 0x340, s1
                  c.bnez       s1, 108f
                  c.or         a1, s1
                  and          t1, ra, a0
                  or           sp, s8, t5
                  c.addi       s2, -1
                  mulhsu       s2, s10, a6
                  srliw        s6, t3, 20
                  csrrwi       s3, 0x340, 0
108:              srliw        a7, t5, 23
                  c.addw       a3, s1
                  srl          s1, a3, s4
                  fence
                  bgeu         a7, s1, 118f
                  divu         a7, s11, a3
                  csrrs        a2, 0x340, t0
                  c.subw       a3, a3
116:              bne          t6, s6, 122f
                  addw         t4, s2, s9
118:              csrrci       s6, 0x340, 0
                  andi         t3, s3, 999
                  slli         a4, a6, 14
                  mulh         t1, s1, s6
122:              srlw         s3, a1, s4
                  divw         a7, s6, t0
                  .4byte 0x00100073 # ebreak
                  sll          sp, s9, s10
                  c.srli       a4, 10
                  remw         zero, s9, s2
                  c.add        ra, t3
                  fence.i
                  xor          zero, s1, a6
                  c.addiw      s11, 19
                  addiw        ra, s10, 1794
                  bne          a0, s4, 147f
                  divw         s4, a3, a3
                  slliw        t4, s4, 13
                  sraiw        t3, gp, 20
                  subw         a3, t5, t3
                  c.ebreak;c.nop;
                  c.srli       a3, 14
                  fence.i
                  csrrc        s8, 0x340, s10
                  .4byte 0x00100073 # ebreak
                  sraw         s11, t2, s1
                  mulw         s8, t5, s0
                  slliw        s3, sp, 7
                  c.srli       a1, 5
147:              c.xor        a3, a2
                  bltu         a3, t6, 166f
                  addw         t4, s5, s5
                  srliw        t6, s6, 31
                  mulhsu       s2, a4, a7
                  ori          s10, ra, 757
                  mul          t6, s4, s10
                  xori         tp, s6, 555
                  c.bnez       a1, 172f
                  srliw        gp, s11, 6
                  divu         t0, s0, gp
                  xor          sp, t2, s1
                  add          ra, s5, zero
                  divu         s3, sp, s8
                  addi         s9, zero, -750
                  bltu         t6, s6, 180f
                  c.addiw      s4, 7
                  sllw         s8, s8, t2
                  bge          zero, t3, 177f
166:              c.lui        t2, 11
                  c.andi       a2, -1
                  c.addi16sp   sp, 480
                  sllw         s0, zero, tp
                  csrrw        s1, 0x340, s8
                  bge          s7, s3, 173f
172:              rem          s10, a5, a1
173:              c.beqz       a4, 181f
                  mulhu        a6, s9, s0
                  bgeu         s1, s1, 179f
                  mulh         s2, a7, s9
177:              fence
                  c.addi       s2, -1
179:              sra          t4, s9, a2
180:              fence
181:              fence
                  c.xor        a2, a1
                  c.srli       a4, 26
                  ori          a1, zero, -1467
                  remw         t5, s3, t0
                  sraiw        t2, a0, 17
                  sllw         t4, s1, t6
                  c.sub        s1, s0
                  c.addiw      a2, 29
                  csrrw        sp, 0x340, ra
                  mulhu        tp, gp, s11
                  c.addiw      t3, 2
                  srai         t4, t1, 33
                  c.addi4spn   a2, sp, 480
                  c.subw       a3, a3
                  xor          s8, a7, s1
                  and          a6, s10, ra
                  c.slli       s6, 26
                  andi         gp, s4, 1053
                  divw         a3, gp, s0
                  fence.i
                  addw         t0, gp, a1
                  remuw        s3, s5, s11
                  subw         s1, t6, t6
                  c.and        a4, a4
                  c.bnez       a4, 220f
                  c.lui        t5, 31
                  sraw         s0, t4, ra
                  remuw        s5, t3, a2
                  c.or         s0, a1
                  andi         a4, s2, -360
                  rem          t4, a2, s2
                  .4byte 0x00100073 # ebreak
                  divw         zero, a1, a7
                  c.andi       a1, 15
                  c.slli       a3, 8
                  addw         s3, s4, ra
                  bge          sp, a0, 221f
                  and          s8, t3, s10
220:              c.addw       a4, s0
221:              bne          t3, s1, 228f
                  c.and        a2, s1
                  c.and        a3, a3
                  srlw         t2, tp, s10
                  fence
                  bgeu         t4, s0, 246f
                  slli         s4, a3, 10
228:              c.addiw      s9, -1
                  or           a3, s5, s6
                  div          s0, a2, t2
                  c.srli       a3, 24
                  slti         tp, s9, 1670
                  c.nop
                  sraiw        s4, sp, 24
                  mulhu        gp, t6, sp
                  beq          s9, t3, 253f
                  slti         zero, s8, 857
                  c.addi16sp   sp, -16
                  csrrs        s10, 0x340, s2
                  sra          sp, t3, t1
                  c.addiw      s11, 28
                  sra          s6, a1, ra
                  mulhsu       s0, s2, tp
                  sll          t1, a1, t6
                  c.addw       a3, a4
246:              divu         t4, a2, s8
                  srlw         a4, ra, s0
                  c.li         tp, -1
                  sll          s6, tp, a2
                  csrrc        s0, 0x340, a6
                  divu         a3, t0, s7
                  c.beqz       s0, 267f
253:              add          t5, a4, s8
                  addw         s4, t0, t3
                  fence
                  c.srli       a4, 24
                  c.srai       s0, 30
                  c.addi       s0, 5
                  bne          t0, s9, 264f
                  c.srai       a3, 2
                  c.addw       a1, a2
                  slti         s10, s3, 340
                  sll          t2, s10, s0
264:              fence
                  andi         sp, s7, 1641
                  mul          a1, s2, a1
267:              c.mv         a3, s5
                  c.ebreak;c.nop;
                  sub          a2, s10, a2
                  csrrc        s0, 0x340, t1
                  c.andi       s1, 18
                  c.ebreak;c.nop;
                  mulh         s0, t3, a6
                  fence
                  c.li         t4, 8
                  slli         a4, t6, 15
                  sltu         s2, s3, tp
                  c.addw       a4, a0
                  mulw         s5, a2, s1
                  auipc        s11, 557728
                  srlw         t0, t2, s0
                  lui          s0, 824479
                  xori         s8, zero, -709
                  fence
                  remw         s2, s3, a1
                  .4byte 0x00100073 # ebreak
                  sra          a3, gp, t5
                  remuw        s0, s9, t1
                  mul          a7, a7, a2
                  sltu         s3, a1, t2
                  bne          t1, s3, 305f
                  sltu         s4, s9, s2
                  c.subw       a2, a3
                  c.lui        s10, 28
                  c.subw       a3, a0
                  sraiw        t0, t3, 4
                  lui          t2, 380118
                  slli         t0, ra, 63
                  fence
                  csrrs        s4, 0x340, s7
                  c.andi       s1, 5
                  remu         a4, t0, s10
                  bge          a6, t4, 317f
                  srli         s1, a5, 28
305:              slli         s1, s0, 10
                  srl          a7, ra, a3
                  mulhsu       s0, a5, t3
                  mulh         a2, t5, t3
                  slliw        a1, s2, 8
                  srli         t0, t3, 43
                  fence.i
                  divuw        s3, s8, a0
                  c.addw       a1, a5
                  divuw        t1, s7, t4
                  c.bnez       a1, 327f
                  remu         a6, t2, tp
317:              nop
                  c.addiw      a6, 23
                  slli         s9, a4, 27
                  blt          a0, s5, 334f
                  sltu         a3, s6, s6
                  sra          s5, a7, s6
                  c.slli       t6, 12
                  and          s8, t6, a4
                  c.slli       t6, 16
                  slt          s5, s5, s8
327:              or           s11, tp, t2
                  xori         a6, a0, 1199
                  sub          t5, t4, s6
                  c.addw       a1, a3
                  mulhsu       ra, t6, s6
                  c.ebreak;c.nop;
                  addi         s6, s0, 442
334:              bltu         a6, a3, 344f
                  c.srai       a2, 22
                  mulhsu       t3, s2, s4
                  add          t5, t1, a3
                  sub          s8, s1, t3
                  beq          a3, s3, 352f
                  sllw         t3, a4, a0
                  c.and        s0, a0
                  sltiu        s9, t0, -1084
                  divuw        s2, a6, s0
344:              and          s10, s9, t4
                  add          sp, a0, a2
                  andi         s0, ra, -1100
                  mul          s2, a3, t6
                  srai         s5, s6, 13
                  c.srai       a1, 20
                  srlw         t2, t3, a2
                  bge          s2, s10, 366f
352:              slt          s6, t5, t0
                  c.subw       a4, a1
                  csrrc        tp, 0x340, t2
                  sub          sp, s9, s6
                  c.addi4spn   s0, sp, 960
                  srlw         t3, t3, s10
                  csrrs        s11, 0x340, gp
                  c.beqz       a2, 377f
                  sraiw        s9, a3, 14
                  sraw         s5, t3, ra
                  c.andi       a2, -1
                  c.mv         t5, sp
                  c.mv         a3, a4
                  rem          t4, a7, t5
366:              sraiw        a7, a2, 7
                  c.addi       tp, -1
                  srli         s4, a1, 53
                  beq          s2, s0, 383f
                  subw         s4, t4, t4
                  xori         a1, s0, 1741
                  mulhu        a4, s7, t0
                  remu         a6, s5, t3
                  mulw         t2, a2, zero
                  sub          t4, t1, s0
                  c.addiw      t3, -1
377:              sltu         t1, a4, s0
                  rem          s4, s0, t2
                  csrrs        s2, 0x340, t3
                  andi         a6, t6, -1808
                  srli         t5, sp, 10
                  c.addiw      t3, 9
383:              c.li         a6, -1
                  csrrc        t6, 0x340, ra
                  bge          t2, s5, 391f
                  c.addi4spn   a4, sp, 384
                  c.addiw      a1, 12
                  or           s5, t0, tp
                  sraw         a4, a1, s6
                  remw         t0, s4, t5
391:              csrrw        t0, 0x340, a0
                  divw         s8, a3, a1
                  csrrs        s8, 0x340, gp
                  srliw        s1, t2, 26
                  ori          sp, s7, 471
                  sllw         t1, t2, a3
                  rem          s6, a6, t4
                  divuw        a2, s8, a4
                  c.add        t4, t0
                  la           sp, region_1+1633 #start riscv_load_store_rand_instr_stream_2
                  ori          s0, t6, -822
                  c.nop
                  mulhu        t6, a1, a3
                  slt          a7, t5, a4
                  sltiu        s4, s11, 1333
                  sb           a3, 213(sp)
                  c.subw       a2, a5
                  sb           a1, 52(sp)
                  mulhu        s5, zero, tp
                  lh           t4, -11(sp)
                  sllw         t5, tp, s3
                  c.srai       s1, 14
                  sb           s10, 158(sp)
                  sb           a4, -228(sp)
                  div          zero, t6, s10
                  lbu          a4, -208(sp)
                  lbu          s8, 126(sp)
                  lb           s9, -184(sp)
                  srlw         t1, s9, s6
                  lw           s4, 95(sp)
                  srliw        t2, s1, 17
                  srliw        s11, ra, 11
                  mulw         zero, s7, a7
                  lbu          gp, -109(sp)
                  slliw        t6, s2, 6
                  sb           a5, -48(sp)
                  sb           t1, 203(sp)
                  c.srli       a4, 31
                  sb           gp, 125(sp)
                  slli         t1, s0, 38
                  c.xor        a3, s0
                  c.slli       a4, 3
                  lh           a2, 163(sp)
                  c.lui        s11, 29
                  c.srai       s0, 11
                  lb           tp, -196(sp)
                  mulhsu       gp, s8, s3
                  c.add        s6, s10
                  c.addiw      a6, 6
                  sb           t4, -172(sp)
                  c.srai       a3, 24
                  sb           zero, 240(sp) #end riscv_load_store_rand_instr_stream_2
                  add          zero, a1, zero
                  sraiw        s3, s7, 1
                  bne          t2, gp, 407f
                  remu         t6, t1, t2
                  c.bnez       a1, 424f
                  c.mv         s9, s8
                  c.srli       a1, 16
407:              bne          a3, s8, 410f
                  c.nop
                  auipc        t1, 628107
410:              c.mv         t4, gp
                  srl          gp, s11, t0
                  and          t0, t2, a5
                  andi         a3, t4, -1863
                  remw         t1, a0, t1
                  addw         t6, a1, sp
                  and          a2, ra, t2
                  csrrs        a2, 0x340, t3
                  subw         s6, t0, a1
                  c.slli       t6, 4
                  c.addiw      a4, 4
                  bltu         s9, s9, 435f
                  xori         t5, a4, 1112
                  sra          sp, t6, t2
424:              csrrsi       a6, 0x340, 0
                  remw         t1, s5, zero
                  c.xor        a3, a4
                  xori         s10, s11, -667
                  subw         t0, a5, ra
                  csrrs        tp, 0x340, t0
                  divuw        t6, t1, a0
                  mulh         gp, s6, a5
                  c.ebreak;c.nop;
                  sra          sp, t5, s9
                  fence
435:              srli         s1, t2, 30
                  c.addw       a2, a5
                  c.subw       a3, a0
                  add          a1, zero, a6
                  slti         s10, ra, -1886
                  remuw        a4, s8, sp
                  c.sub        a4, a0
                  c.addiw      s2, -1
                  sraw         t5, t6, t4
                  srlw         s10, gp, s7
                  mulhsu       gp, s3, s8
                  rem          s1, a7, ra
                  beq          s8, s4, 453f
                  divu         t3, s11, t1
                  srliw        tp, s1, 13
                  auipc        s1, 310325
                  c.srli       s0, 14
                  slliw        s5, s4, 28
453:              bge          a2, t5, 461f
                  sraw         t5, s9, sp
                  sra          t2, s9, t1
                  csrrc        s9, 0x340, s1
                  c.addiw      a7, -1
                  c.slli       ra, 5
                  add          s3, a3, a4
                  sltiu        a6, s3, 785
461:              srai         s3, tp, 46
                  addiw        ra, gp, 1705
                  and          s9, s7, t4
                  beq          t2, a3, 482f
                  divu         s8, s9, a1
                  srl          s3, s2, s3
                  csrrs        tp, 0x340, s4
                  c.slli       a3, 26
                  c.subw       a2, a2
                  bne          a1, a7, 476f
                  fence
                  bge          t1, s1, 480f
                  lui          s10, 634699
                  divuw        s9, s8, t6
                  sllw         s1, a2, s10
476:              sub          s10, gp, s5
                  divuw        t2, s10, t6
                  csrrsi       s6, 0x340, 10
                  c.nop
480:              c.addi4spn   a1, sp, 944
                  ori          sp, a1, -573
482:              slt          ra, a3, sp
                  srli         a1, a7, 36
                  srliw        s10, s6, 24
                  .4byte 0x00100073 # ebreak
                  bge          t3, t1, 488f
                  lui          s0, 22829
488:              slti         t4, s1, -36
                  c.beqz       a4, 500f
                  sraw         t6, a5, a5
                  rem          gp, t0, s1
                  c.or         a3, a5
                  srli         t2, a3, 57
                  bne          sp, s8, 502f
                  csrrw        a1, 0x340, t0
                  sllw         s3, gp, s5
                  c.bnez       a4, 516f
                  fence.i
                  bge          a7, s7, 507f
500:              nop
                  c.ebreak;c.nop;
502:              addiw        s2, s1, -137
                  sra          s6, a0, gp
                  mulw         s6, a7, s2
                  srai         a1, a0, 61
                  beq          s10, s8, 526f
507:              mul          s9, t1, a4
                  slt          tp, a0, a6
                  sraiw        t1, t2, 29
                  c.andi       s1, -1
                  csrrc        s4, 0x340, t2
                  xor          a4, t1, t0
                  beq          a5, ra, 517f
                  c.li         s4, 9
                  c.srli       a4, 14
516:              c.addi4spn   a1, sp, 544
517:              c.beqz       a1, 534f
                  slliw        t2, a3, 5
                  bge          s11, s3, 526f
                  c.mv         a4, s7
                  mulw         t1, t6, a3
                  srli         s11, s1, 14
                  csrrsi       t1, 0x340, 0
                  slli         a1, s11, 33
                  c.li         t0, 3
526:              fence
                  auipc        t5, 850842
                  c.andi       a3, 17
                  mulhsu       tp, a2, a0
                  srliw        s11, t3, 11
                  srl          s1, tp, s1
                  divu         sp, sp, a0
                  bltu         s10, a7, 550f
534:              c.addiw      t6, 29
                  addw         a4, a2, t4
                  c.sub        a1, s1
                  add          t3, s11, sp
                  slt          s2, s4, t4
                  addiw        a2, s8, 820
                  and          t2, t0, a3
                  remu         s4, t3, s0
                  srli         s4, sp, 10
                  xor          tp, s8, gp
                  and          t6, t1, a6
                  divuw        s4, t3, a1
                  mulw         a1, s2, a4
                  c.or         a2, a2
                  addw         s8, s3, a2
                  bne          t2, s3, 555f
550:              c.srai       a1, 18
                  la           s6, region_0+212 #start load_store_instr_stream_1
                  la           s4, region_1+132 #start load_store_instr_stream_0
                  lb           s1, -24(s6)
                  sb           a5, -58(s6)
                  lb           s3, 58(s6)
                  lb           t1, 55(s6)
                  lbu          gp, 1380(s4)
                  sh           zero, 40(s6)
                  sb           a6, 36(s6)
                  sb           t3, 854(s4)
                  sd           gp, 428(s4)
                  sb           s1, 1153(s4)
                  lbu          s1, 1183(s4)
                  sb           a1, 6(s6) #end load_store_instr_stream_1
                  lbu          s11, 473(s4) #end load_store_instr_stream_0
                  slt          s2, t0, s0
                  csrrw        ra, 0x340, s7
                  c.bnez       a3, 554f
554:              srai         a6, a1, 5
555:              ori          s10, s7, 1194
                  c.addi16sp   sp, -16
                  and          s2, a6, t3
                  c.bnez       a1, 578f
                  slt          t3, a5, s0
                  divw         t3, s0, s3
                  rem          s9, s5, gp
                  and          s9, s0, a2
                  remu         a3, a3, t5
                  fence
                  c.slli       t4, 13
                  srlw         tp, zero, s8
                  csrrsi       s0, 0x340, 0
                  beq          a4, s9, 583f
                  slliw        t3, sp, 1
                  mul          s0, sp, s2
                  addw         ra, a7, t2
                  mulw         s5, s3, t4
                  csrrwi       s2, 0x340, 23
                  fence.i
                  lui          t3, 992210
                  add          t5, s8, t6
                  or           s8, zero, gp
578:              c.srai       s0, 12
                  slt          t2, t3, a5
                  csrrsi       s8, 0x340, 0
                  c.sub        s1, a0
                  bgeu         s6, a2, 588f
583:              xor          a3, s7, t1
                  bne          t5, t1, 592f
                  c.mv         t3, s0
                  mulhsu       s9, s8, a6
                  c.srli       a1, 29
588:              c.or         s0, a3
                  xor          a4, s9, s0
                  fence.i
                  nop
592:              srlw         a2, zero, s3
                  bge          s0, gp, 607f
                  c.add        s2, s4
                  c.addw       a3, a5
                  addi         t4, a3, -1486
                  slt          a1, gp, s3
                  srl          t6, tp, a2
                  c.mv         s4, s5
                  c.bnez       a2, 619f
                  bne          t3, a1, 605f
                  and          s9, zero, s3
                  sra          a4, s6, s3
                  ori          a7, t2, 660
605:              beq          s9, ra, 617f
                  addw         a2, s11, gp
607:              c.sub        s0, a2
                  slt          sp, s7, t2
                  fence
                  c.sub        s1, a4
                  sub          a3, ra, t6
                  c.lui        s6, 11
                  andi         s5, a1, -1719
                  c.beqz       a3, 620f
sub_3_15:         jal          t1, 1f
0:                jal          ra, 12f
1:                c.j          13f
2:                c.j          0b
3:                jal          ra, 4f
4:                c.j          6f
5:                c.j          14f
6:                jal          ra, 8f
7:                jal          sp, 2b
8:                jal          ra, 10f
9:                jal          ra, 3b
10:               jal          t1, 5b
11:               jal          ra, 9b
12:               jal          s11, 11b
13:               c.j          7b
14:               sub          s9, a6, zero
                  beq          s2, t6, 616f
616:              subw         s8, s8, t1
617:              c.li         tp, -1
                  csrrwi       t0, 0x340, 28
619:              c.add        t6, s5
620:              divw         t3, a7, s9
                  and          s2, s0, s0
                  mulhu        s11, a2, t1
                  rem          a4, s5, t6
                  c.addi       t6, -1
                  remuw        s4, s6, t4
                  remu         gp, s4, t3
                  beq          s9, a7, 647f
                  srl          a2, s2, t6
                  divw         a3, t2, a5
                  xor          sp, t3, s2
                  sltiu        s10, a1, 892
                  c.subw       a2, a0
                  c.addi16sp   sp, 320
                  csrrsi       s2, 0x340, 18
                  slli         t1, s5, 30
                  ori          s2, s5, 1556
                  divu         t0, t0, t3
                  c.addiw      s10, 21
                  mulhsu       s4, s11, a6
                  mulhsu       sp, a3, s9
                  c.bnez       a1, 652f
                  div          t5, ra, gp
                  remu         a6, s2, s6
                  bgeu         s10, t0, 647f
                  addiw        a6, ra, 139
                  remw         s5, sp, s10
647:              c.srai       s0, 26
                  ori          zero, zero, 2011
                  slliw        a7, s9, 12
                  .4byte 0x00100073 # ebreak
                  csrrw        s11, 0x340, s10
652:              mulhu        tp, a3, s8
                  divu         s0, t2, sp
                  csrrwi       a1, 0x340, 1
                  c.addiw      t0, 17
                  c.or         s1, s1
                  c.addw       a1, s1
                  c.xor        s0, s0
                  csrrsi       t5, 0x340, 0
                  srlw         t3, s10, t6
                  slli         t1, a2, 40
                  csrrc        a1, 0x340, a2
                  remw         s6, a5, s2
                  csrrwi       t5, 0x340, 13
                  subw         t5, t5, t4
                  csrrwi       a7, 0x340, 5
                  sraw         t6, t3, t3
                  bge          a1, s3, 682f
                  c.or         s1, a5
                  c.andi       a4, -1
                  srai         s2, s9, 5
                  remw         s9, tp, sp
                  c.bnez       s1, 678f
                  blt          zero, t2, 682f
                  c.mv         s2, a5
                  bgeu         t3, s8, 689f
                  xor          t3, s10, zero
678:              remw         s10, t6, s6
                  nop
                  beq          a5, s4, 697f
                  divu         a4, s3, t2
682:              nop
                  c.nop
                  c.lui        t3, 28
                  c.add        s3, a3
                  bltu         t2, tp, 700f
                  ori          t5, s7, -1720
                  rem          t6, s2, gp
689:              c.subw       a3, a3
                  c.add        s8, s5
                  c.sub        a3, s0
                  c.lui        tp, 9
                  nop
                  divu         a3, t4, t4
                  beq          t1, t2, 713f
                  bltu         t2, s4, 704f
697:              c.li         t0, -1
                  andi         ra, a6, 1446
                  c.xor        s0, a2
700:              bne          a4, t3, 714f
                  c.sub        a1, a5
                  c.sub        a3, a2
                  csrrs        s4, 0x340, tp
704:              sub          t1, s9, a1
                  c.add        t4, t1
                  xori         s9, a2, 563
                  bltu         s5, s3, 725f
                  slliw        a1, t2, 28
                  sraw         t2, zero, a2
                  beq          a3, s10, 718f
                  c.addiw      t5, 4
                  c.bnez       a3, 729f
713:              xori         s5, s1, 49
714:              bge          a6, s6, 724f
                  subw         sp, a5, a4
                  srl          s11, s1, s3
                  c.addi       a7, -1
718:              bltu         ra, a7, 720f
                  c.nop
                  la           a7, region_0+901 #start riscv_hazard_instr_stream_1
                  lb           a3, -15(a7)
                  lbu          s2, 8(a7)
                  lb           s2, -1(a7)
                  csrrc        s10, 0x340, a3
                  lb           s3, -10(a7)
                  lb           s10, 0(a7)
                  sh           s2, 13(a7)
                  lbu          s8, 14(a7)
                  lw           s3, -13(a7)
                  lbu          s10, 6(a7)
                  lbu          s8, 3(a7)
                  lw           a1, 7(a7)
                  sb           s3, 10(a7)
                  rem          s3, s3, a1
                  sd           s10, -5(a7)
                  .4byte 0x00100073 # ebreak
                  c.nop
                  mulhsu       s3, s3, a1
                  lb           s10, 2(a7)
                  fence
                  c.xor        a3, a3
                  lbu          s8, 8(a7)
                  lb           s2, 0(a7)
                  lb           a3, -14(a7)
                  c.addiw      s2, -1
                  and          s10, s8, s3
                  lhu          a1, 1(a7)
                  xor          s2, s2, a1
                  mul          a3, s8, s10
                  sb           s10, 9(a7)
                  sb           s10, -7(a7)
                  sb           s3, 4(a7)
                  sh           s10, -3(a7)
                  lhu          a1, -13(a7)
                  add          s10, s3, a1
                  c.addw       a1, a3
                  lhu          s8, -13(a7)
                  sb           s2, 6(a7)
                  lh           s3, -13(a7)
                  lw           s8, 3(a7) #end riscv_hazard_instr_stream_1
720:              subw         t5, t6, t1
                  c.add        a2, gp
                  c.addi16sp   sp, 192
                  beq          t5, t0, 730f
724:              fence
725:              csrrsi       s8, 0x340, 0
                  c.li         gp, 29
                  mulh         s6, s9, a0
                  slti         s9, t2, -1305
729:              auipc        s0, 461307
730:              andi         t2, a4, -189
                  c.nop
                  bltu         a3, a6, 738f
                  add          s3, s2, t2
                  fence.i
                  beq          t2, t4, 741f
                  c.srai       s1, 26
                  c.and        s0, s1
738:              c.ebreak;c.nop;
                  slti         s3, zero, -1469
                  csrrci       s2, 0x340, 9
741:              mulh         s6, t3, t6
                  lui          zero, 877486
                  slli         s9, s2, 13
                  sraw         s2, s8, a0
                  sub          s11, s4, gp
                  c.or         a4, a4
                  andi         a6, s9, 1031
                  c.nop
                  fence.i
                  sraiw        ra, t3, 7
                  andi         t3, s5, -1352
                  fence.i
                  beq          t6, t0, 765f
                  csrrs        zero, 0x340, s6
                  c.lui        a3, 13
                  mulh         t6, a4, t1
                  andi         s10, s1, -812
                  csrrci       gp, 0x340, 0
                  sub          s4, s9, a0
                  andi         s8, a0, -230
                  divw         a6, s4, tp
                  sltu         s4, tp, a0
                  div          zero, a3, a1
                  add          s1, t3, a7
765:              beq          t2, t6, 770f
                  c.beqz       s0, 772f
                  srli         a3, a5, 44
                  andi         a7, s0, 655
                  csrrw        a2, 0x340, s1
770:              c.add        t0, s7
                  c.addw       s0, s0
772:              remw         gp, a5, t2
                  csrrwi       tp, 0x340, 29
                  csrrc        a4, 0x340, s7
                  fence.i
                  mulhsu       s10, s9, zero
                  sra          t1, a7, s8
                  divuw        tp, t1, s6
                  c.andi       s1, 17
                  sra          s11, ra, s2
                  c.ebreak;c.nop;
                  csrrw        t0, 0x340, ra
                  srl          t4, a5, a2
                  xori         s1, s11, -1908
                  c.andi       a2, -1
                  bne          s4, tp, 801f
                  lui          a2, 382171
                  nop
                  ori          a1, t2, -1023
                  c.xor        a4, s1
                  andi         s0, s3, -1393
                  srlw         t6, gp, s7
                  c.or         s0, a4
                  remw         a7, ra, a2
                  addiw        t4, s5, 1546
                  add          tp, s4, zero
                  div          t3, t2, s10
                  mul          t1, s1, a6
                  csrrs        zero, 0x340, t2
                  subw         s0, s2, a2
801:              beq          t5, s10, 815f
                  mulw         a3, t2, a5
                  remuw        t2, t1, s9
                  srliw        a2, t4, 4
                  xor          s4, s1, a2
                  c.or         s0, a5
                  csrrs        s9, 0x340, a3
                  mulw         s6, zero, t5
                  srli         sp, a0, 39
                  la           a6, region_1+753 #start load_store_instr_stream_0
                  la           s5, region_1+1166 #start load_store_instr_stream_2
                  la           sp, region_1+1129 #start load_store_instr_stream_1
                  lbu          a2, 229(s5)
                  lbu          t1, -205(a6)
                  lb           t4, 253(s5)
                  lwu          s1, -193(sp)
                  sb           s11, -146(a6)
                  lb           t1, -53(a6)
                  sd           s3, 223(sp)
                  sh           s10, -196(s5)
                  lh           t3, -29(a6)
                  sb           t4, 224(sp)
                  lbu          s4, -65(s5)
                  lbu          s2, -120(a6)
                  lb           s1, -251(s5)
                  lbu          t1, -137(sp)
                  sh           t0, 31(sp)
                  lb           t1, -197(s5)
                  lb           t4, -230(a6)
                  lb           s4, 190(a6)
                  lw           s9, -94(s5)
                  lbu          zero, 99(sp)
                  lhu          t5, 93(a6)
                  sh           s9, 192(s5)
                  lb           tp, -146(a6)
                  sh           gp, 49(sp)
                  lbu          a2, 14(sp) #end load_store_instr_stream_1
                  lbu          t5, 199(s5) #end load_store_instr_stream_2
                  lb           s9, -156(a6) #end load_store_instr_stream_0
                  andi         t2, a0, -368
                  .4byte 0x00100073 # ebreak
                  c.addiw      a2, 27
                  srl          s5, ra, t6
                  rem          zero, a4, tp
815:              sraiw        t4, a1, 20
                  c.sub        s1, a0
                  c.add        t2, t6
                  c.ebreak;c.nop;
                  or           s4, s11, s1
                  c.bnez       a4, 840f
                  c.ebreak;c.nop;
                  addi         s9, a4, -518
                  xori         t2, s6, 1535
                  slt          tp, s0, s8
                  sll          s0, a2, a6
                  addiw        s2, t6, 559
                  c.lui        t2, 20
                  fence
                  remu         s4, s6, s3
                  c.andi       s0, -1
                  ori          zero, a0, 249
                  csrrsi       a6, 0x340, 29
                  rem          a6, t3, t3
                  sltu         s0, t2, s0
                  c.addi4spn   a4, sp, 192
                  lui          s0, 58701
                  ori          a7, s6, -1018
                  c.andi       a3, -1
                  sll          t5, s4, a3
840:              sra          sp, sp, t6
                  c.slli       s5, 15
                  c.sub        a1, s0
                  c.srai       a1, 17
                  xori         s11, tp, -1233
                  sub          s0, s3, s2
                  and          t5, s6, s6
                  sltu         a1, t6, a1
                  bge          s8, t1, 859f
                  slt          gp, s11, s10
                  auipc        ra, 15353
                  xori         s9, s3, -895
                  nop
                  mulw         s2, t0, s4
                  bne          gp, t6, 868f
                  c.srai       a2, 18
                  subw         s6, t4, zero
                  subw         sp, s1, s3
                  srai         a6, a0, 26
859:              bge          a3, s1, 867f
                  c.li         a1, 7
                  c.addi4spn   a2, sp, 752
                  sll          s11, s2, s9
                  sraiw        tp, ra, 1
                  div          sp, t5, s11
                  nop
                  c.andi       s1, 31
867:              or           s8, zero, t2
868:              c.srai       a2, 30
                  srlw         s10, s3, a5
                  c.ebreak;c.nop;
                  c.addi       s4, 6
                  mulw         t1, s11, a5
                  c.and        a4, s0
                  fence
                  .4byte 0x00100073 # ebreak
                  mulhsu       t0, s5, a3
                  remu         sp, s8, zero
                  c.mv         a1, t6
                  c.mv         ra, t4
                  xor          s11, s11, s7
                  add          a3, a2, s8
                  csrrw        tp, 0x340, a6
                  bgeu         a2, a5, 890f
                  add          s5, a7, s6
                  remw         zero, t3, s11
                  divw         a1, a0, a5
                  c.add        s2, sp
                  mulhsu       t6, sp, t1
                  slliw        s5, s5, 0
890:              remu         s2, a0, t4
                  srai         s10, t6, 49
                  c.srli       a4, 27
                  c.slli       s3, 6
                  c.addi       gp, -1
                  mulhu        t5, zero, a0
                  remuw        t6, t6, t3
                  slti         s9, s4, -1486
                  sub          tp, t0, zero
                  remuw        tp, s2, t4
                  fence
                  remu         t1, t3, s6
                  divu         a3, s7, sp
                  csrrci       t6, 0x340, 0
                  c.sub        a2, s1
                  csrrwi       t5, 0x340, 9
                  andi         t2, s8, 1114
                  csrrsi       sp, 0x340, 29
                  addw         s9, a7, s9
                  c.addi       s1, -1
                  bltu         t1, t4, 918f
                  csrrw        s11, 0x340, s1
                  bgeu         s3, zero, 922f
sub_3_11:         jal          t1, 11f
0:                jal          t1, 10f
1:                c.j          3f
2:                c.j          12f
3:                jal          t1, 0b
4:                jal          ra, 7f
5:                c.j          14f
6:                jal          sp, 2b
7:                c.j          1b
8:                c.j          5b
9:                jal          ra, 8b
10:               c.j          13f
11:               jal          t1, 6b
12:               c.j          4b
13:               jal          ra, 9b
14:               fence.i
                  .4byte 0x00100073 # ebreak
                  add          s8, a6, s0
                  c.slli       t1, 6
                  divw         a4, s2, t4
                  sltu         s2, t3, s1
918:              divw         gp, a1, s7
                  csrrwi       sp, 0x340, 24
                  srli         sp, sp, 57
                  csrrc        zero, 0x340, t2
922:              slliw        s8, s0, 2
                  and          s6, s7, a2
                  c.addi4spn   s0, sp, 688
                  fence
                  rem          a2, t3, s10
                  c.srli       a4, 2
                  csrrs        sp, 0x340, a6
                  bne          s4, s7, 947f
                  fence
                  sra          t3, sp, s8
                  or           s10, s7, a1
                  rem          s3, s5, t2
                  nop
                  addw         s0, s11, gp
                  mulh         t0, t5, s9
                  c.addi4spn   s0, sp, 832
                  c.or         a4, a3
                  .4byte 0x00100073 # ebreak
                  blt          s8, a2, 954f
                  remuw        s0, t0, a5
                  slti         s2, s8, -900
                  c.beqz       s1, 961f
                  srli         s9, s3, 51
                  c.xor        a1, a2
                  divu         a1, s5, t5
947:              srli         t6, zero, 61
                  blt          a2, s4, 961f
                  or           s9, a0, t3
                  lui          t6, 778196
                  c.nop
                  sraw         s4, t3, sp
                  remuw        s5, sp, s2
954:              xori         a7, a0, 339
                  srli         s6, tp, 32
                  rem          s2, s7, a7
                  sltiu        zero, s9, -439
                  slt          t6, t0, s10
                  sltu         t3, s0, s2
                  csrrs        s1, 0x340, t4
961:              auipc        s6, 621824
                  srlw         tp, t2, t2
                  slli         tp, a1, 28
                  nop
                  mulhsu       sp, s8, s5
                  mulhu        a6, zero, a5
                  bne          s5, s10, 970f
                  remuw        tp, a3, s0
                  nop
970:              mul          a7, t0, s5
                  .4byte 0x00100073 # ebreak
                  ori          t3, t3, 1271
                  c.sub        a2, a0
                  c.addi4spn   s1, sp, 880
                  remu         t3, t5, a6
                  c.or         a4, s1
                  c.andi       s1, 26
                  blt          gp, s4, 986f
                  srai         s2, a4, 63
                  c.addiw      t0, -1
                  c.addi4spn   s0, sp, 448
                  sub          a1, a7, s6
                  csrrci       s1, 0x340, 11
                  divu         t3, t2, s2
                  csrrw        a6, 0x340, s0
986:              and          s5, a1, a7
                  bltu         tp, s10, 1007f
                  bge          a7, s3, 1002f
                  bge          s1, zero, 1006f
                  c.add        sp, a6
                  sraw         a4, s8, a3
                  mulw         a3, gp, a3
                  c.ebreak;c.nop;
                  beq          a4, a1, 1011f
                  sll          tp, s7, s5
                  srai         s6, s2, 3
                  c.beqz       a4, 1003f
                  sub          tp, s10, a5
                  c.addi4spn   a1, sp, 160
                  csrrsi       s5, 0x340, 19
                  auipc        a4, 948860
1002:             bge          a5, s10, 1008f
1003:             srli         s0, a6, 44
                  mulh         s3, s11, s1
                  c.bnez       a3, 1006f
1006:             remuw        a6, s2, t4
1007:             c.addiw      tp, -1
1008:             sraw         t0, a3, t6
                  sra          t0, t5, s10
                  sub          s11, a6, sp
1011:             c.lui        tp, 28
                  ori          s2, s11, -1033
                  sllw         a4, s8, t0
                  xor          a4, a7, a1
                  addi         t3, a2, 1380
                  slti         a7, s1, 1741
                  c.beqz       a2, 1036f
                  xor          a4, s0, ra
                  c.add        a4, s9
                  sra          t0, a6, t0
                  sub          s0, a2, t0
                  c.addi       s6, -1
                  xori         s1, s2, -19
                  c.addiw      t1, 13
                  c.or         a1, s1
                  add          t0, tp, t3
                  slliw        s0, s0, 16
                  sraw         a1, sp, s0
                  csrrsi       s3, 0x340, 26
                  bgeu         s8, zero, 1036f
                  and          t3, a5, a4
                  slli         a1, s2, 23
                  and          s8, s8, gp
                  andi         a7, t4, -648
                  srliw        t0, a3, 22
1036:             c.nop
                  addiw        s3, t2, -1602
                  mulw         s11, a5, a0
                  c.beqz       a2, 1047f
                  srli         s5, ra, 54
                  c.beqz       a1, 1045f
                  remuw        s2, a4, s5
                  sraiw        sp, s0, 5
                  and          t2, a2, s8
1045:             mulw         a6, t0, s2
                  mulhsu       a6, a2, s4
1047:             c.xor        a3, a4
                  c.lui        s9, 14
                  c.srli       a2, 14
                  fence.i
                  csrrc        t0, 0x340, s3
                  csrrw        s5, 0x340, s7
                  bltu         s5, s10, 1055f
                  sraw         a4, s8, a3
1055:             c.addiw      a2, 3
                  csrrwi       s9, 0x340, 1
                  srai         t4, s9, 28
                  addw         sp, a4, s6
                  .4byte 0x00100073 # ebreak
                  sraw         s5, t6, t0
                  xori         t2, s2, 1332
                  c.addi16sp   sp, 368
                  c.li         s9, -1
                  bltu         a7, s1, 1084f
                  c.srai       a4, 3
                  rem          t6, t1, s1
                  slli         s0, t4, 41
                  fence
                  bltu         a6, s4, 1080f
                  sraiw        t0, ra, 30
                  xori         gp, a3, 203
                  c.addiw      a3, 31
                  sraiw        t6, a3, 16
                  addw         gp, a7, a4
                  c.srli       a2, 30
                  csrrwi       sp, 0x340, 6
                  mulh         t0, gp, a4
                  nop
                  andi         a2, a2, -345
1080:             slli         t3, t1, 24
                  addiw        s5, a2, 802
                  slti         t5, s9, 743
                  sraw         a4, tp, t3
1084:             sraw         s1, tp, s2
                  remu         gp, s5, s9
                  c.subw       a3, s0
                  addw         s3, a2, s2
                  fence.i
                  c.andi       a2, -1
                  or           gp, s5, s8
                  auipc        s4, 906520
                  sll          tp, gp, tp
                  sra          s0, a2, s7
                  slliw        zero, s9, 13
                  sltiu        t1, a4, -2044
                  srli         s9, s1, 25
                  xor          s3, s11, t1
                  ori          a6, s2, -301
                  divuw        sp, s2, gp
                  rem          t3, a5, a2
                  divu         a1, a2, s7
                  bne          a3, a7, 1108f
                  auipc        a3, 347653
                  divw         t6, s2, a3
                  c.andi       a1, -1
                  add          s11, s1, t2
                  c.addi16sp   sp, -16
1108:             .4byte 0x00100073 # ebreak
                  srlw         t6, s7, a5
                  c.ebreak;c.nop;
                  srliw        a2, zero, 19
                  c.andi       s0, 18
                  csrrs        a2, 0x340, a1
                  c.andi       s0, 14
                  addi         s0, a1, 1816
                  c.subw       s0, s0
                  c.addi       a7, -1
                  slti         s11, a5, -1379
                  c.mv         s3, a3
                  fence
                  sraiw        s11, s8, 16
                  sraw         s4, a5, a0
                  lui          a6, 687587
                  bge          a5, s6, 1136f
                  c.slli       a4, 8
                  c.addi       s1, -1
                  c.lui        a2, 2
                  c.xor        a1, a4
                  mulw         s2, s0, zero
                  c.addw       a2, a1
                  divuw        t0, a4, t6
                  ori          t6, s9, 227
                  srlw         s2, t5, t4
                  remw         s6, t1, a2
                  addiw        t5, a0, -1935
1136:             srlw         t0, s8, t4
                  remuw        s6, t0, s2
                  c.addi       s11, 7
                  nop
                  addiw        s1, s7, -1736
                  sub          zero, t5, s6
                  fence.i
                  remu         t5, a4, s4
                  auipc        a6, 353347
                  rem          a1, a5, s7
                  c.add        s4, t2
                  c.addi4spn   s0, sp, 464
                  csrrw        t0, 0x340, sp
                  c.bnez       a4, 1159f
                  lui          sp, 189009
                  srlw         ra, a0, s3
                  c.nop
                  and          sp, t0, s4
                  srli         a3, t1, 0
                  srlw         a7, a5, a3
                  ori          a7, t6, -1033
                  c.addi4spn   s1, sp, 192
                  slliw        s4, s3, 16
1159:             c.srli       s1, 25
                  srli         gp, s1, 22
                  addi         t1, ra, 1455
                  c.lui        t1, 12
                  bltu         gp, t0, 1181f
                  divu         a3, a4, s5
                  c.li         s1, 2
                  c.addi       t2, 16
                  mulw         a2, a2, gp
                  lui          s9, 278686
                  c.beqz       s1, 1175f
                  mulhsu       s4, s5, sp
                  c.xor        a2, s1
                  or           t4, s4, a2
                  c.andi       s1, -1
                  mulw         s0, ra, s5
1175:             beq          a4, s4, 1181f
                  slt          a1, t4, a6
                  addw         t1, t4, s3
                  c.subw       a2, a4
                  sllw         s2, s11, s0
                  and          t2, a1, t6
1181:             or           a6, t4, a1
                  c.beqz       a2, 1195f
                  srai         t5, t3, 27
                  c.subw       a1, a3
                  bltu         t1, t1, 1189f
                  c.addi       gp, 27
                  c.or         a2, a2
                  sraiw        t5, s2, 31
1189:             srl          a3, t0, ra
                  divu         s10, s6, a0
                  csrrw        a3, 0x340, t0
                  c.xor        a3, a5
                  ori          s3, a2, -917
                  c.and        a1, a4
1195:             c.beqz       a4, 1209f
                  c.andi       s0, -1
                  div          tp, t5, s4
                  remuw        sp, t5, t4
                  c.mv         t1, t5
                  addi         s2, s0, -1128
                  c.srli       a3, 31
                  c.addi       t3, -1
                  remuw        t3, s10, s0
                  c.or         s1, s1
                  srliw        s3, a6, 19
                  remuw        sp, t3, t1
                  c.nop
                  c.addw       a2, a3
1209:             andi         s8, t4, -1493
                  c.ebreak;c.nop;
                  sltu         s1, t1, t1
                  srai         t0, s1, 55
                  csrrw        s3, 0x340, t4
                  c.add        a7, a1
                  srai         t0, a4, 32
                  div          tp, s1, s7
                  c.add        s5, a3
                  div          s2, a3, s7
                  srl          t6, s10, s3
                  c.and        a1, a5
                  rem          t6, s4, s8
                  sraiw        t6, sp, 28
                  csrrsi       t5, 0x340, 12
                  divw         t6, sp, s1
                  lui          t2, 1020451
                  c.addi4spn   a3, sp, 48
                  c.li         s4, 10
                  ori          t4, s7, 567
                  divw         t0, s5, s0
                  c.add        s3, t0
                  add          s2, s2, t2
                  beq          a5, t5, 1250f
                  beq          zero, gp, 1240f
                  csrrc        s6, 0x340, t5
                  c.ebreak;c.nop;
                  blt          a4, s3, 1244f
                  and          t0, s10, a1
                  srli         zero, t3, 10
                  sltiu        gp, a6, -1869
1240:             sltu         a2, gp, t1
                  c.ebreak;c.nop;
                  sltu         s9, s10, t6
                  mulhu        t4, s3, a3
1244:             divu         t6, t5, a2
                  c.xor        a4, a0
                  sltiu        sp, t6, 2008
                  c.andi       s0, -1
                  bgeu         t5, t4, 1256f
                  c.addiw      s9, 28
1250:             sll          a3, t3, a2
                  c.and        s0, a1
                  c.addi4spn   a1, sp, 368
                  mul          s5, sp, s6
                  c.addi16sp   sp, 48
                  c.lui        s11, 4
1256:             mulhu        t3, a4, s6
                  c.addiw      s4, 4
                  csrrsi       s8, 0x340, 19
                  c.addi4spn   s1, sp, 432
                  slli         s5, t1, 33
                  c.srai       a3, 10
                  slt          a1, s8, a6
                  mul          gp, t5, t6
                  sltu         a4, s6, a3
                  srli         sp, s8, 49
                  c.ebreak;c.nop;
                  sub          s8, t0, t1
                  mulhu        s2, s2, a5
                  fence
                  addw         s9, s2, t3
                  csrrwi       t1, 0x340, 13
                  csrrs        t1, 0x340, a0
                  c.xor        a4, a2
                  ori          s8, a3, -1871
                  div          ra, s3, s8
                  c.subw       a1, a4
                  ori          t5, s3, -2032
                  rem          a7, s8, s9
                  mulhsu       a6, s8, s3
                  c.slli       t0, 20
                  csrrs        s3, 0x340, t6
                  remw         t1, a5, s5
                  nop
                  mulhsu       t5, a7, s0
                  c.xor        s1, a5
                  c.addi4spn   a4, sp, 656
                  addw         s2, t1, a7
                  c.subw       a1, s1
                  c.ebreak;c.nop;
                  c.addw       a2, a5
                  c.ebreak;c.nop;
                  sll          t1, a1, s1
                  sub          zero, a1, a5
                  c.sub        a2, a0
                  beq          s8, s5, 1298f
                  slliw        t5, s7, 24
                  subw         s2, t2, s4
1298:             csrrsi       s10, 0x340, 0
                  rem          t6, t0, t4
                  remuw        t4, t5, t5
                  c.sub        a4, a0
                  c.addiw      a6, 31
                  addi         a4, s4, -846
                  c.and        s0, a0
                  c.addi4spn   s0, sp, 480
                  divw         s0, s7, s10
                  c.li         a3, -1
                  auipc        s5, 559366
                  and          t5, t5, s6
                  xor          s2, t0, t6
                  mulhu        s8, zero, t3
                  csrrw        t4, 0x340, tp
                  bne          s3, ra, 1321f
                  sraiw        ra, t6, 13
                  mulh         sp, a0, zero
                  div          t0, zero, s7
                  srai         s11, t2, 45
                  bge          a3, t4, 1338f
                  sraiw        a1, t1, 7
                  c.xor        a2, a4
1321:             mulhu        t3, a0, s4
                  c.srli       s1, 22
                  sraw         t3, t5, a6
                  c.or         a1, s0
                  bgeu         a5, t1, 1339f
                  mulw         s1, zero, t1
                  rem          t1, t6, s7
                  la           t6, region_0+54 #start riscv_load_store_rand_instr_stream_0
                  sub          s11, s11, s4
                  lb           a3, -5(t6)
                  mul          tp, tp, s4
                  c.srai       a1, 21
                  lbu          a3, -35(t6)
                  mulw         a3, s9, a3
                  lbu          zero, 54(t6)
                  lb           a2, 185(t6)
                  c.subw       a4, a4
                  csrrs        s6, 0x340, ra
                  lw           a6, 146(t6)
                  lh           a7, -40(t6)
                  fence.i
                  lb           s4, 145(t6)
                  sw           ra, 66(t6)
                  c.xor        a3, a1
                  srlw         t5, s9, a0
                  c.addw       a3, s1
                  sb           zero, 10(t6)
                  auipc        tp, 835058
                  lbu          s10, 131(t6)
                  sb           s4, 121(t6)
                  divu         s6, sp, a1
                  div          s6, t6, t4
                  fence.i
                  lhu          s3, 64(t6)
                  c.li         s9, 19
                  rem          t5, s7, a7
                  lb           gp, 55(t6)
                  lbu          s1, 112(t6)
                  c.and        s1, s1
                  mul          a7, t5, a1
                  remuw        s5, tp, zero
                  sb           a7, 175(t6)
                  csrrs        gp, 0x340, s8
                  lw           t5, 134(t6) #end riscv_load_store_rand_instr_stream_0
                  c.srli       a1, 27
                  slli         a7, s9, 36
                  c.addi16sp   sp, -16
                  slti         s8, t3, 783
                  sra          ra, a4, s7
                  divu         s3, gp, t2
                  bge          a0, a1, 1339f
                  addi         t1, t5, 369
                  sllw         s3, a3, a6
                  subw         t2, a0, t2
1338:             c.addi4spn   a2, sp, 592
1339:             c.or         a1, a2
                  slti         zero, t5, -19
                  and          gp, s3, s10
                  remw         s3, ra, ra
                  c.xor        a3, a2
                  blt          a7, s0, 1359f
                  divu         s1, s3, a0
                  c.addiw      t1, -1
                  mulhsu       a4, t6, t5
                  sraw         s11, s8, ra
                  c.andi       a2, -1
                  c.addiw      s2, -1
                  csrrci       a3, 0x340, 0
                  remu         t0, s9, a3
                  mulhu        t2, t6, s6
                  divw         a3, gp, s5
                  mul          ra, t0, t3
                  rem          gp, a6, s11
                  xori         s11, t4, 709
                  bge          s5, s7, 1375f
1359:             c.or         a4, a0
                  srl          s1, gp, s0
                  c.lui        ra, 26
                  sub          t1, s11, a6
                  addw         s9, t6, s1
                  c.xor        a1, s1
                  mulw         a4, t4, s10
                  divuw        a7, s9, s8
                  csrrw        s11, 0x340, t2
                  c.beqz       s0, 1382f
                  c.sub        s0, s0
                  ori          s1, a0, 1195
                  .4byte 0x00100073 # ebreak
                  c.addiw      ra, -1
                  c.beqz       a2, 1387f
                  c.beqz       a2, 1391f
1375:             c.or         s0, s1
                  srlw         t4, t3, t5
                  c.addi16sp   sp, 400
                  divw         sp, s5, a2
                  slli         t3, s9, 34
                  c.nop
                  c.slli       gp, 7
1382:             slti         s5, t3, 19
                  srai         gp, a5, 33
                  c.addi4spn   a2, sp, 528
                  sraw         s5, t0, s10
                  rem          s1, a5, a6
1387:             c.addi16sp   sp, 128
                  mul          a6, s11, t3
                  srai         zero, s5, 3
                  bltu         zero, t4, 1398f
1391:             mulhu        a3, t6, tp
                  sub          a7, s2, s8
                  csrrs        a4, 0x340, s3
                  c.xor        s1, a0
                  auipc        t6, 352259
                  c.or         a2, a5
                  la           sp, region_0+824 #start riscv_hazard_instr_stream_6
                  sb           t0, 35(sp)
                  sb           s11, 238(sp)
                  sh           t0, -12(sp)
                  sb           t0, -145(sp)
                  div          a4, a4, a4
                  srlw         a2, s4, s11
                  slti         s4, a2, 30
                  mulh         a4, a2, a3
                  srai         a2, s4, 0
                  c.and        a2, a3
                  srai         a2, a2, 19
                  csrrwi       a2, 0x340, 3
                  sb           a2, 49(sp)
                  srlw         s4, a4, t0
                  slli         a3, t0, 16
                  srli         s11, a3, 57
                  and          a4, s11, s11
                  c.addi       a4, -1
                  mulh         s4, t0, a2
                  lhu          s4, -82(sp)
                  mulhsu       s11, t0, s4
                  sb           s11, 171(sp)
                  lwu          t0, -168(sp)
                  addiw        t0, a3, -1019
                  c.lui        t0, 17
                  lhu          a3, -20(sp)
                  c.li         t0, -1
                  lb           s11, 213(sp)
                  sllw         t0, a2, a4
                  subw         t0, a2, a4
                  c.nop
                  c.li         s11, -1
                  lbu          a4, -166(sp)
                  sb           s4, -85(sp) #end riscv_hazard_instr_stream_6
                  sraiw        t2, zero, 14
1398:             c.addiw      s0, -1
                  c.xor        a3, a5
                  c.and        s0, s1
sub_3_19:         jal          t1, 9f
0:                jal          s6, 11f
1:                jal          ra, 5f
2:                c.j          4f
3:                c.j          10f
4:                jal          t1, 0b
5:                jal          s1, 2b
6:                c.j          8f
7:                c.j          6b
8:                c.j          3b
9:                c.j          1b
10:               c.j          12f
11:               jal          t6, 7b
12:               c.j          13f
13:               xori         s4, a0, 2036
                  bne          s0, a2, 1403f
                  blt          s0, s2, 1408f
1403:             fence.i
                  csrrsi       s5, 0x340, 8
                  c.xor        a1, a1
                  c.lui        t6, 16
                  bltu         s2, gp, 1426f
1408:             sraiw        zero, s10, 19
                  remu         ra, a7, s0
                  sra          t4, s0, zero
                  addi         t4, s1, -1056
                  csrrc        s0, 0x340, a6
                  srliw        gp, t5, 30
                  bgeu         a4, t1, 1415f
1415:             srli         sp, s8, 55
                  c.lui        a6, 24
                  subw         s10, a6, a7
                  c.addiw      s5, -1
                  addw         t1, a0, t2
                  mul          t5, a6, a2
                  csrrsi       t0, 0x340, 10
                  c.addi4spn   s1, sp, 464
                  xori         a4, s11, 40
                  c.li         a4, 11
                  bge          t0, ra, 1439f
1426:             remw         s6, s0, t2
                  c.addiw      tp, 8
                  c.lui        tp, 23
                  addiw        a3, t0, -1678
                  rem          sp, a5, tp
                  c.srai       s1, 22
                  c.subw       s0, a0
                  ori          ra, s0, 2007
                  c.nop
                  csrrw        a1, 0x340, s5
                  auipc        s8, 220375
                  c.andi       s1, -1
                  c.xor        a3, a4
1439:             csrrw        t5, 0x340, a5
                  remw         s8, t1, s6
                  c.bnez       a2, 1452f
                  c.addi4spn   a4, sp, 544
                  beq          t6, s1, 1463f
                  mulh         a4, a3, a2
                  c.slli       a1, 9
                  c.addi16sp   sp, 16
                  mulh         a2, t3, t2
                  sub          s0, a6, s5
                  csrrc        a1, 0x340, a3
                  csrrc        t1, 0x340, s8
                  c.bnez       s0, 1457f
1452:             andi         t6, s9, 1260
                  bltu         s5, s6, 1468f
                  bne          s7, s9, 1458f
                  c.ebreak;c.nop;
                  subw         a3, a4, a2
1457:             xori         s3, s9, 1344
1458:             beq          s9, a7, 1466f
                  lui          t6, 753771
                  auipc        t1, 838964
                  slliw        a3, a4, 15
                  xor          s8, t0, ra
1463:             divu         a3, t6, s8
                  csrrsi       tp, 0x340, 0
                  and          t1, zero, s7
1466:             c.ebreak;c.nop;
                  slt          a6, t6, s10
1468:             sltiu        s1, s5, 650
                  addw         tp, sp, a1
                  c.addi16sp   sp, 16
                  subw         s10, a2, gp
                  c.add        a2, t3
                  slliw        s1, a1, 15
                  slt          a4, s5, t6
                  mul          t6, s0, sp
                  bgeu         s5, s3, 1494f
                  srliw        t2, zero, 14
                  c.mv         a4, s2
                  bltu         s0, s4, 1493f
                  blt          s3, t6, 1499f
                  c.xor        s0, a1
                  c.andi       a1, 20
                  srlw         a1, s10, s5
                  mulh         t1, s8, s3
                  srai         a3, t3, 56
                  c.li         t6, 19
                  c.add        s8, s2
                  c.or         s0, a5
                  c.mv         a6, s2
                  rem          s4, s4, a7
                  addi         t0, s10, 845
                  slt          t6, a7, a3
1493:             mulh         sp, s8, t2
1494:             c.li         gp, 20
                  addi         t3, a4, -540
                  csrrci       s1, 0x340, 0
                  c.subw       s0, a2
                  xor          s0, s6, t2
1499:             srlw         s4, a1, a0
                  c.or         a1, a4
                  xori         zero, gp, -1498
                  lui          gp, 304840
                  sllw         t1, s4, ra
                  c.li         a6, 21
                  c.srai       a3, 26
                  add          s1, s11, s8
                  divuw        tp, t4, a1
                  addi         tp, s4, -1161
                  csrrwi       t4, 0x340, 8
                  c.sub        a4, a3
                  add          s8, a0, s3
                  srl          s1, s9, a1
                  divuw        tp, a6, t2
                  div          t5, s1, ra
                  fence
                  sra          a1, a2, t5
                  remuw        s11, s4, s9
                  ori          s1, gp, 455
                  la           sp, region_0+1217 #start riscv_hazard_instr_stream_9
                  sraiw        a2, a4, 5
                  mulhsu       s8, a2, a2
                  addiw        t1, a4, 129
                  lb           s5, 656(sp)
                  sb           a2, 760(sp)
                  srai         a4, a4, 62
                  addi         t1, t4, 131
                  c.srli       a2, 13
                  c.addw       a4, a4
                  lbu          a4, -504(sp)
                  c.or         a2, a4
                  lb           a4, -597(sp)
                  sll          t4, s8, t1
                  c.xor        a4, a2
                  addiw        t4, a2, 449
                  sltu         s5, t1, s5
                  sb           t4, -31(sp)
                  lui          t4, 22836
                  sw           t1, -1057(sp)
                  sb           t4, -666(sp)
                  or           s8, t4, s5
                  addw         a2, t4, a2
                  and          t4, s8, s8
                  remw         t1, a2, a2
                  sb           a2, -560(sp)
                  add          t4, s5, a4
                  sb           a2, -380(sp)
                  c.nop
                  auipc        a4, 678885
                  lbu          a4, -218(sp)
                  and          s8, s5, t4
                  c.subw       a2, a2
                  lbu          s8, -350(sp) #end riscv_hazard_instr_stream_9
                  addi         t5, s10, -837
                  c.andi       a4, -1
                  c.addw       s0, a3
                  csrrci       t5, 0x340, 26
                  slliw        a2, s11, 0
                  bge          t0, s0, 1530f
                  c.bnez       a2, 1526f
1526:             sllw         t1, gp, t1
                  c.xor        a4, a2
                  sltu         a1, t6, t2
                  sra          t3, s6, a7
1530:             bgeu         a5, s8, 1547f
                  bgeu         t1, sp, 1533f
                  c.addiw      a1, -1
1533:             .4byte 0x00100073 # ebreak
                  c.andi       s1, -1
                  c.li         gp, -1
                  srl          a1, gp, a3
                  rem          s3, ra, zero
                  divu         s6, a5, s2
                  div          t6, t3, a4
                  auipc        t5, 931259
                  bltu         s0, a4, 1555f
                  bltu         sp, s1, 1554f
                  c.srli       s0, 29
                  srai         s2, s7, 31
                  lui          sp, 721675
                  csrrwi       s10, 0x340, 11
1547:             mulh         a3, a5, t6
                  slti         tp, a6, 512
                  remu         s6, t4, s3
                  c.add        t0, t2
                  sltiu        t6, gp, 309
                  c.ebreak;c.nop;
                  divw         t5, s0, a0
1554:             slli         s5, gp, 20
1555:             c.li         a7, 15
                  sraw         a2, a6, s5
                  sllw         t2, s3, a4
                  srliw        t3, a1, 11
                  c.add        s2, s3
                  slt          a7, tp, t3
                  fence
                  srlw         s3, a2, a3
                  auipc        s1, 164741
                  blt          t5, t0, 1570f
                  c.addiw      s8, 5
                  sra          ra, t4, s11
                  c.addi16sp   sp, 352
                  c.bnez       s0, 1574f
                  xor          t0, a2, a2
1570:             slti         t0, t5, -1932
                  remuw        s4, s4, t0
                  mulw         gp, s9, s5
                  c.addi       t4, -1
1574:             c.srli       s1, 10
                  bne          s2, s2, 1592f
                  c.or         a2, s1
                  sltu         a1, s1, a0
                  divu         t0, a3, t1
                  c.srli       a4, 12
                  fence
                  addw         s4, s11, a2
                  sraw         sp, tp, s9
                  c.andi       a2, -1
                  csrrwi       s2, 0x340, 30
                  subw         s9, t3, s3
                  c.xor        a1, a4
                  csrrsi       gp, 0x340, 7
                  sraw         a4, a4, s8
                  sraiw        a2, s10, 26
                  c.or         s0, a0
                  c.addi       s2, -1
1592:             srai         s4, tp, 48
                  c.addi       s2, -1
                  mulh         t2, a1, s4
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  slt          a1, a5, a7
                  fence
                  div          tp, t3, s7
                  xori         t5, s10, 89
                  bgeu         t5, a0, 1621f
                  c.xor        a3, a1
                  nop
                  sltu         t0, t4, a1
                  sub          a4, s1, s8
                  c.beqz       a1, 1614f
                  div          tp, s8, a6
                  sub          t5, s11, s10
                  .4byte 0x00100073 # ebreak
                  sraw         s4, a2, t6
                  mulhu        s2, a4, s7
                  blt          a5, t1, 1622f
                  andi         s5, zero, -1357
1614:             beq          zero, t2, 1622f
                  c.xor        s0, s1
                  csrrc        t1, 0x340, t0
                  mul          a6, s11, sp
                  c.subw       s1, a1
                  c.add        a3, s7
                  ori          s9, s3, 412
1621:             sltu         t3, a6, t2
1622:             srli         t4, s4, 63
                  slliw        a2, s7, 31
                  xori         s6, s2, 518
                  subw         t6, a4, t4
                  addi         s9, t6, 1872
                  xor          t5, a3, s3
                  or           a7, s1, t6
                  c.xor        a2, a1
                  csrrw        t3, 0x340, t0
                  blt          s2, s2, 1634f
                  c.or         s1, a3
                  sraiw        t4, t3, 8
1634:             c.li         a3, 15
                  c.addiw      a4, -1
                  c.nop
                  nop
                  sltu         gp, a7, s10
                  bne          s10, tp, 1644f
                  c.addi       s10, 12
                  srl          a4, s6, a3
                  c.mv         s0, a0
                  csrrsi       t5, 0x340, 0
1644:             sll          s1, t5, a4
                  mulhsu       a6, tp, t0
                  subw         t4, s7, s8
                  andi         tp, s11, 1842
                  c.srai       a3, 25
                  remuw        s6, s11, ra
                  blt          t1, s9, 1657f
                  c.lui        a1, 12
                  blt          a5, t4, 1660f
                  c.addiw      s4, -1
                  auipc        t4, 935170
                  c.or         s0, s1
                  csrrsi       t0, 0x340, 23
1657:             c.mv         tp, s5
                  slliw        a3, t0, 27
                  or           s2, t1, sp
1660:             remu         s2, zero, t4
                  c.beqz       a4, 1675f
                  c.bnez       a2, 1675f
                  sltiu        a3, a3, 1990
                  c.xor        s1, a4
                  srliw        s9, s6, 3
                  divuw        t6, s0, t5
                  lui          s2, 142452
                  xor          s4, s6, s4
                  slliw        t1, ra, 17
                  remuw        s4, s8, t1
                  divu         s6, t4, s1
                  addw         s2, s0, s10
                  csrrwi       t5, 0x340, 25
                  mulw         s11, t1, s5
1675:             sltu         a1, t0, s2
                  ori          a4, a1, -1031
                  c.li         a3, -1
                  auipc        tp, 193981
                  c.ebreak;c.nop;
                  csrrc        a7, 0x340, s2
                  divu         s2, sp, s5
                  bltu         a3, s10, 1700f
                  mul          s4, s9, t4
                  addiw        s0, t1, -731
                  sub          a6, t5, s6
                  sra          a1, a4, t4
                  sllw         s8, s4, a1
                  c.subw       a2, a4
                  auipc        s8, 300740
                  nop
                  slli         sp, t6, 48
                  c.li         s9, -1
                  sraw         ra, a1, s5
                  c.addi16sp   sp, 384
                  c.nop
                  slt          t6, a1, gp
                  srl          s1, t6, tp
                  c.srli       a3, 31
                  add          t0, zero, a1
1700:             sraiw        t1, s9, 16
                  c.lui        a3, 18
                  sraiw        s5, s7, 19
                  srli         s8, t5, 33
                  c.subw       a3, s0
                  sra          s10, s3, a3
                  .4byte 0x00100073 # ebreak
                  c.sub        s0, s1
                  subw         s1, a0, a3
                  c.subw       s0, a0
                  slt          tp, ra, zero
                  srliw        s4, t2, 15
                  lui          tp, 521276
                  divw         ra, t3, s4
                  sraiw        t5, s6, 19
                  bge          t2, ra, 1723f
                  addi         zero, t4, -1490
                  bge          a7, s6, 1723f
                  c.xor        a2, a1
                  .4byte 0x00100073 # ebreak
                  beq          a4, s9, 1737f
                  c.lui        s1, 25
                  c.mv         s10, s11
1723:             csrrs        s10, 0x340, a5
                  slli         t6, s1, 63
                  add          a2, tp, a1
                  mul          zero, s0, t1
                  or           a3, s3, t2
                  c.slli       a6, 19
                  divuw        t3, s7, s4
                  c.ebreak;c.nop;
                  srli         s8, t5, 4
                  fence.i
                  slli         a1, s1, 42
                  c.and        s1, a1
                  srli         a6, s8, 24
                  c.bnez       a1, 1737f
1737:             csrrs        s0, 0x340, a2
                  remu         t6, s2, s4
                  .4byte 0x00100073 # ebreak
                  nop
                  divu         a7, s1, a7
                  .4byte 0x00100073 # ebreak
                  c.addiw      a7, 29
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  c.and        s0, a0
                  c.slli       a1, 13
                  fence
                  c.addiw      a6, -1
                  lui          a6, 358514
                  xori         sp, a1, -203
                  c.add        s3, gp
                  bge          a3, tp, 1773f
                  sra          a4, a3, gp
                  sub          s9, s9, s2
                  lui          a1, 389478
                  auipc        a4, 320870
                  c.sub        a4, a0
                  mulw         s11, zero, s5
                  lui          s0, 141280
                  c.xor        a3, a3
                  xori         s3, s1, 119
                  xori         t4, sp, 284
                  .4byte 0x00100073 # ebreak
                  csrrwi       zero, 0x340, 25
                  sra          t6, a6, s0
                  bne          ra, s9, 1773f
                  add          a4, s0, a7
                  divw         a1, a5, ra
                  c.addiw      a3, -1
                  blt          s2, s10, 1789f
                  csrrw        a4, 0x340, s3
1773:             slti         ra, t5, 747
                  or           t4, s11, t3
                  c.addi16sp   sp, 160
                  bgeu         s0, s3, 1784f
                  mulhu        a7, a5, a6
                  bne          tp, s10, 1783f
                  c.addi       tp, -1
                  csrrci       a4, 0x340, 9
                  sra          s8, t1, a3
                  addw         a1, t1, s4
1783:             c.xor        a2, a3
1784:             csrrc        t3, 0x340, a0
                  sra          t4, s0, s8
                  c.andi       a4, 12
                  c.slli       a1, 11
                  xor          s8, tp, s4
1789:             c.ebreak;c.nop;
                  ori          t4, t1, 928
                  slt          s2, t5, a4
                  slli         a1, ra, 33
                  sra          a7, a0, a2
                  c.srli       s0, 6
                  or           a7, s7, sp
                  addiw        t4, s1, -544
                  mulw         a3, gp, sp
                  c.addi4spn   s1, sp, 144
                  rem          s6, s5, gp
                  csrrwi       ra, 0x340, 22
                  bgeu         a2, a4, 1816f
                  sraiw        s9, a4, 23
                  sra          s6, a3, s11
                  sll          a7, zero, s4
                  beq          a7, gp, 1818f
                  c.ebreak;c.nop;
                  csrrc        a3, 0x340, gp
                  c.addi       s8, 25
                  c.addi       s0, 16
                  bltu         t4, s2, 1830f
                  c.mv         s3, s6
                  lui          s9, 552162
                  mulw         a2, t0, a2
                  csrrc        s5, 0x340, a1
                  addw         t2, s4, s5
1816:             c.srli       a2, 1
                  csrrci       s1, 0x340, 1
1818:             sltiu        a7, a3, -1052
                  slti         s2, tp, 1082
                  c.addi4spn   a4, sp, 96
                  mulh         a3, sp, s5
                  c.subw       a3, a4
                  c.ebreak;c.nop;
                  mulhsu       ra, a3, t4
                  remu         t5, s5, a2
                  beq          a6, t3, 1840f
                  mulhu        s1, zero, t1
                  srli         t1, t1, 27
                  bne          t2, t2, 1848f
1830:             add          zero, s11, t6
                  sll          s0, s9, s6
                  divu         a7, t5, t3
                  srl          s6, gp, s8
                  div          tp, s3, t1
                  mulhu        s8, ra, t2
                  c.addi       a1, -1
                  c.ebreak;c.nop;
                  bgeu         t6, t0, 1840f
                  sraw         a7, s4, ra
1840:             lui          s10, 649619
                  addiw        s0, a5, 1441
                  slli         t2, a7, 46
                  bltu         s9, a5, 1857f
                  csrrc        t2, 0x340, s1
                  slt          t6, tp, s1
                  add          zero, a7, zero
                  c.xor        a1, s1
1848:             divw         t3, s6, sp
                  c.andi       a3, -1
                  mulh         t0, a5, s3
                  nop
                  sll          t5, s1, s1
                  subw         ra, s5, a6
                  c.andi       s1, -1
                  c.add        s0, s6
                  remw         s6, a4, s0
1857:             divuw        s10, t5, s2
                  srl          s4, a5, s10
                  csrrwi       s11, 0x340, 3
                  remw         a4, s11, t3
                  c.xor        a2, a2
                  nop
                  div          s0, s1, s7
                  mulhu        s6, s11, t6
                  csrrsi       s4, 0x340, 4
                  fence
                  subw         s9, a1, s0
                  andi         s6, s2, -1007
                  ori          s2, s0, 1930
                  andi         sp, ra, 2044
                  sll          t1, a5, a4
                  bgeu         t6, a0, 1878f
                  sltiu        a4, a7, 504
                  mulhu        tp, s8, a5
                  slti         t2, s7, -2005
                  sltiu        t1, s7, -1396
                  xor          sp, a5, tp
1878:             ori          t0, s6, -1293
                  csrrs        zero, 0x340, t0
                  addw         t4, s10, a3
                  divw         s8, a4, s5
                  c.beqz       a3, 1900f
                  c.slli       ra, 19
                  csrrs        a6, 0x340, s11
sub_3_10:         jal          t1, 11f
0:                c.j          10f
1:                jal          ra, 4f
2:                c.j          8f
3:                jal          sp, 5f
4:                jal          ra, 9f
5:                c.j          1b
6:                jal          ra, 0b
7:                jal          tp, 6b
8:                jal          ra, 3b
9:                c.j          7b
10:               c.j          12f
11:               c.j          2b
12:               csrrsi       a2, 0x340, 24
                  slti         s9, sp, -424
                  fence.i
                  c.subw       s1, a0
                  rem          s0, s0, s6
                  remw         s11, a6, a1
                  bgeu         t4, s0, 1896f
                  sll          a3, s7, s6
                  xori         a7, s2, -886
                  c.nop
                  mulhsu       s2, t2, sp
                  rem          t0, a6, s1
1896:             blt          t4, zero, 1910f
                  c.subw       a4, a1
                  c.mv         a2, s7
                  remw         a7, a2, s10
1900:             addiw        s5, zero, 1628
                  c.addi16sp   sp, 16
                  srl          s10, t6, a4
                  and          s1, s10, s11
                  slliw        t0, s5, 31
                  mulhu        ra, a1, s5
                  srl          s2, a2, s1
                  divw         s8, s3, t0
                  auipc        s10, 606954
                  fence.i
1910:             srliw        s10, a6, 30
                  or           s0, zero, s0
                  srl          t5, a3, s3
                  csrrc        a2, 0x340, a1
                  xor          s9, t1, t4
                  xor          sp, s11, s4
                  c.li         t6, -1
                  c.subw       s1, a3
                  .4byte 0x00100073 # ebreak
                  xor          ra, a1, s2
                  c.lui        a3, 14
                  andi         t3, a3, -2003
                  sll          a2, s8, t4
                  sltiu        a1, t6, -661
                  mulhsu       s6, gp, s8
                  c.addw       s1, s0
                  remuw        t6, zero, t5
                  c.mv         t5, a4
                  ori          a1, a4, 1269
                  srai         gp, s2, 29
                  c.sub        a4, a1
                  ori          t0, ra, 490
                  c.li         s9, 18
                  rem          s8, s9, t4
                  sub          t3, t2, t6
                  subw         zero, t2, a5
                  csrrc        t1, 0x340, s1
                  csrrw        zero, 0x340, s0
                  sub          t4, t3, s8
                  c.srai       a4, 9
                  mulhu        s3, t1, gp
                  c.ebreak;c.nop;
                  divw         s5, t0, s9
                  ori          s3, s5, -330
                  lui          sp, 498593
                  csrrsi       t0, 0x340, 0
                  c.srai       a4, 1
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  mulh         ra, sp, a1
                  c.add        s6, t3
                  mulw         a4, a1, a4
                  c.nop
                  csrrsi       t2, 0x340, 0
                  sra          zero, s8, tp
                  addiw        s11, a7, 383
                  c.li         s8, -1
                  c.srli       a4, 23
                  srli         s2, t6, 6
                  mulhsu       s10, a1, s9
                  xor          a4, s10, s8
                  csrrw        s2, 0x340, s6
                  divw         s0, t3, s3
                  fence
                  srlw         t1, a5, s5
                  c.ebreak;c.nop;
                  andi         tp, a3, 1641
                  slt          t3, s2, t1
                  c.nop
                  sra          s0, a5, ra
                  rem          gp, a7, a4
                  addw         ra, a5, a5
                  c.srai       a3, 3
                  mul          s3, sp, a4
                  c.sub        a3, a4
                  divu         a4, s7, t2
                  c.addw       s0, s0
                  srlw         s9, s5, s3
                  c.mv         s6, s6
                  srlw         sp, a6, a3
                  srliw        s0, t1, 0
                  addiw        a3, a4, 1047
                  andi         a7, tp, 1019
                  sra          a1, a4, a4
                  sll          t4, a1, t3
                  c.add        s1, s4
                  addw         a1, a4, gp
                  c.addi4spn   a1, sp, 640
                  c.xor        a4, a1
                  or           a6, s6, gp
                  remuw        t6, a3, t4
                  srlw         sp, a6, s6
                  andi         s6, a3, -1090
                  c.addi16sp   sp, 192
                  sub          s2, s8, tp
                  csrrw        a4, 0x340, t4
                  sll          a3, t0, s3
                  sraw         s9, a5, a1
                  fence.i
                  csrrwi       tp, 0x340, 29
                  c.nop
                  c.subw       s0, a4
                  c.nop
                  sll          a6, s9, s6
                  bge          a2, a6, 2012f
                  slti         s9, a6, -875
                  blt          a7, s11, 2018f
                  div          t0, a5, a5
                  sll          s3, tp, a3
                  c.nop
                  srli         t0, a6, 28
                  csrrsi       s5, 0x340, 0
2012:             addw         a6, s9, s6
                  c.li         s6, -1
                  mulw         a6, a4, s3
                  remu         t4, s7, s5
                  remu         t0, a3, s8
                  c.addi4spn   s1, sp, 368
2018:             c.or         s1, a1
                  c.or         a3, a1
                  divuw        t0, a5, a7
                  slliw        t1, t1, 18
                  sllw         a1, s9, t3
                  divw         s4, s1, tp
                  div          s2, a5, a1
                  c.addiw      s11, -1
                  slt          s4, s4, s3
                  sraw         zero, a1, t5
                  blt          zero, a1, 2036f
                  or           s11, s2, s5
                  c.srli       a4, 21
                  c.mv         a2, s8
                  or           s2, s3, t0
                  fence
                  addi         s3, a2, -887
                  beq          s8, t5, 2052f
2036:             c.addw       s0, a5
                  c.bnez       a1, 2048f
                  c.nop
                  bgeu         a5, s6, 2042f
                  c.li         s8, -1
                  beq          s1, t1, 2045f
2042:             div          ra, s4, t5
                  .4byte 0x00100073 # ebreak
                  c.add        s2, s9
2045:             c.slli       t6, 10
                  c.subw       a2, a0
                  ori          t6, s8, 162
2048:             bltu         s0, s9, 2055f
                  c.addiw      a3, -1
                  xor          s11, a7, a6
                  addw         t0, t5, t6
2052:             c.slli       s2, 1
                  fence.i
                  c.sub        a4, a4
2055:             sub          t4, a0, a1
                  c.srai       s1, 3
                  mulhsu       s4, sp, sp
                  c.addi       s3, -1
                  srl          s5, t1, t6
                  mulhu        s9, t0, ra
                  .4byte 0x00100073 # ebreak
                  remu         t1, s11, s0
                  c.addi       a1, -1
                  c.ebreak;c.nop;
                  sllw         a7, a6, s11
                  add          s3, s0, s5
                  srli         a6, s10, 12
                  fence
                  srai         s6, t3, 61
                  bge          s5, s7, 2084f
                  c.li         s2, 2
                  csrrwi       t2, 0x340, 24
                  lui          s1, 692387
                  srlw         s1, s9, s7
                  srai         a7, s5, 34
                  bge          a4, s6, 2086f
                  c.nop
                  auipc        s10, 479915
                  divw         t0, t1, a6
                  and          a6, a4, t4
                  sraw         zero, t0, s10
                  mulw         a4, s4, s9
                  div          s5, tp, s4
2084:             sllw         tp, t2, a2
                  c.addi16sp   sp, 464
2086:             addi         a6, s0, 1841
                  lui          s5, 883021
                  slli         gp, t1, 27
                  rem          t1, a6, a1
                  bge          s2, t6, 2094f
                  rem          t1, a1, a2
                  sll          t6, a0, a3
                  bge          a4, ra, 2094f
2094:             slliw        t2, a4, 6
                  sll          a2, a7, ra
                  slt          tp, t4, a3
                  sllw         t1, a7, a0
                  lui          t3, 621806
                  bgeu         a2, s9, 2106f
                  csrrs        t4, 0x340, t3
                  xor          t4, s1, a4
                  c.addi16sp   sp, -16
                  c.andi       a1, -1
                  c.addi16sp   sp, 16
                  c.addiw      t4, 30
2106:             mulhu        s9, s4, s8
                  srliw        s3, s8, 6
                  c.ebreak;c.nop;
                  sraiw        s10, s3, 19
                  ori          a1, t6, 284
                  slliw        a2, a5, 26
                  c.srli       a2, 30
                  c.srli       s0, 16
                  c.add        s4, a1
                  sltu         zero, gp, tp
                  bne          a2, a7, 2122f
                  slti         s9, s11, -639
                  divuw        a4, a3, s2
                  c.lui        ra, 30
                  addiw        s2, s5, -427
                  c.andi       a3, -1
2122:             mulh         t2, s6, a6
                  xor          s0, t6, a6
                  divw         s11, s9, a0
                  div          t1, a6, t6
                  csrrc        tp, 0x340, zero
                  bgeu         ra, a3, 2146f
                  srlw         zero, zero, t3
                  divuw        s5, s8, s2
                  c.srli       s1, 20
                  c.lui        s6, 20
                  sraw         s10, a7, s0
                  mulhu        s5, s11, t1
                  sll          a4, s6, a6
                  andi         s6, s6, 220
                  add          t3, a5, t6
                  sraw         gp, t1, s9
                  divw         tp, a5, s0
                  mul          t0, zero, s3
                  lui          t5, 916781
                  lui          s1, 36669
                  mul          s10, s1, s8
                  bgeu         ra, zero, 2145f
                  bge          t5, a6, 2150f
2145:             csrrc        s5, 0x340, t3
2146:             sltu         t3, ra, a5
                  c.addi       t1, -1
                  addw         a3, t1, ra
                  c.or         s0, a2
2150:             sub          s5, s7, ra
                  rem          a4, t1, a0
                  c.addi16sp   sp, 112
                  divw         t2, a2, s7
                  rem          a2, s2, t3
                  srl          sp, t1, a1
                  c.beqz       a1, 2170f
                  auipc        a4, 682314
                  divuw        s2, a5, a3
                  c.addi16sp   sp, 432
                  .4byte 0x00100073 # ebreak
                  mul          t2, s7, t3
                  rem          a7, gp, s5
                  c.beqz       s1, 2171f
                  c.mv         sp, a5
                  slt          s0, a2, s11
                  srlw         gp, t2, ra
                  c.mv         gp, s11
                  addiw        a7, a0, -2012
                  subw         s1, s11, s0
2170:             xor          s10, a4, s11
2171:             add          s11, t0, s5
                  c.mv         s10, s1
                  sll          a2, t4, s4
                  .4byte 0x00100073 # ebreak
                  sll          t3, ra, ra
                  blt          t6, s9, 2186f
                  c.beqz       a1, 2194f
                  srli         t3, ra, 11
                  subw         s9, t4, s10
                  srai         a4, a7, 37
                  div          gp, s0, s6
                  sraw         zero, tp, s10
                  srlw         s9, a2, s6
                  slliw        s10, t6, 0
                  c.lui        t3, 30
2186:             sltiu        s4, a4, 690
                  c.bnez       s1, 2201f
                  remu         a1, a1, t0
                  srlw         tp, a0, a5
                  csrrsi       a7, 0x340, 6
                  srlw         t5, s8, s8
                  c.add        a2, t1
                  mulhu        t1, tp, s9
2194:             or           s5, a0, t1
                  ori          sp, zero, 2006
                  fence
                  subw         s1, a7, s1
                  bge          a3, t6, 2215f
                  srlw         t1, s8, ra
                  remw         zero, s1, a3
2201:             c.addi       a4, -1
                  sltiu        t1, s5, -992
                  c.mv         t4, a1
                  mulh         t4, s2, t5
                  sub          t3, s10, s10
                  ori          zero, ra, 606
                  slli         s4, a2, 17
                  bge          gp, s1, 2211f
                  addw         s11, s9, s5
                  mulh         a6, t6, s1
2211:             andi         a2, zero, 1995
                  srl          s6, t6, s4
                  mulhsu       s6, t5, zero
                  slliw        s4, a1, 5
2215:             csrrs        s5, 0x340, t5
                  slli         gp, t0, 25
                  c.li         sp, -1
                  c.mv         s8, gp
                  addw         s4, t4, s4
                  c.srai       a3, 26
                  ori          s5, a1, -639
                  csrrci       s8, 0x340, 0
                  csrrw        t6, 0x340, s1
                  sltu         s5, s1, s11
                  divw         t4, t1, s1
                  csrrs        s9, 0x340, s11
                  sraiw        s6, t0, 6
                  mulhu        t5, s6, s6
                  csrrc        t3, 0x340, s11
                  add          s3, sp, a2
                  mulhu        t3, a2, a2
                  beq          a2, a6, 2252f
                  c.sub        a3, a2
                  remu         gp, s9, t5
                  c.and        a1, s0
                  csrrsi       sp, 0x340, 7
                  srliw        t6, a1, 15
                  divu         a4, gp, s2
                  c.addi       s8, 13
                  c.addiw      s4, 22
                  srliw        t6, s7, 20
                  srliw        a1, s11, 15
                  sltu         a2, s6, t5
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  bge          s9, t5, 2260f
                  c.addiw      t3, -1
                  divuw        s3, a6, a6
                  sltu         ra, t2, t5
                  slt          t2, s10, s9
                  c.nop
2252:             csrrci       s0, 0x340, 0
                  divw         gp, s10, s11
                  divu         t5, a7, zero
                  subw         t0, t3, s2
                  c.and        a2, a3
                  c.bnez       a1, 2262f
                  and          gp, s10, s3
                  c.subw       a3, s1
2260:             c.slli       a7, 31
                  bne          sp, zero, 2269f
2262:             c.nop
                  lui          tp, 468406
                  c.xor        a1, s1
                  divu         a7, a6, t3
                  c.ebreak;c.nop;
                  c.beqz       a2, 2281f
                  sraw         s6, s0, a7
2269:             srlw         s8, a0, s7
                  divuw        s5, s8, a0
                  or           s9, s5, t4
                  c.addiw      t5, -1
                  xor          s3, s11, s8
                  divw         a1, zero, s10
                  divu         s1, s7, a4
                  sltiu        a7, a4, 1086
                  c.mv         s11, a1
                  c.beqz       s0, 2286f
                  auipc        s1, 250997
                  c.mv         s10, a3
2281:             ori          s3, t5, 1602
                  csrrc        ra, 0x340, s8
                  addiw        s3, s7, -168
                  csrrw        s9, 0x340, sp
                  divu         s4, a6, a5
2286:             remu         sp, s9, s7
                  c.bnez       s1, 2307f
                  csrrs        zero, 0x340, t2
                  srli         s4, sp, 56
                  sub          t0, s2, a6
                  rem          s9, s8, s8
                  c.beqz       a4, 2304f
                  addw         sp, a2, a0
                  lui          a7, 943554
                  subw         a2, t1, gp
                  srl          ra, s2, s10
                  blt          t3, t1, 2315f
                  csrrc        sp, 0x340, a4
                  mulhsu       t5, s1, tp
                  srlw         s4, a7, a0
                  mul          a7, s4, s3
                  sltu         s1, s6, s2
                  divw         t4, a2, s10
2304:             slliw        a1, t3, 26
                  addi         s11, s4, -644
                  auipc        s9, 336058
2307:             remw         s10, s7, s7
                  sll          zero, s2, a5
                  csrrs        t3, 0x340, s11
                  bne          s0, a5, 2318f
                  bne          zero, s8, 2322f
                  c.slli       a4, 21
                  mulw         t0, t6, s7
                  div          sp, t2, a7
2315:             lui          zero, 816157
                  xor          zero, t6, a0
                  csrrw        s9, 0x340, t6
2318:             auipc        s2, 134529
                  lui          a1, 773953
                  sltiu        a4, a3, 1639
                  mulhsu       t5, a5, t2
2322:             c.addi4spn   a4, sp, 176
                  csrrs        ra, 0x340, s9
                  c.sub        a1, s0
                  csrrwi       s10, 0x340, 20
                  fence
                  c.mv         s1, t5
                  remw         t3, s7, t4
                  sraw         a1, a4, sp
                  divuw        s0, a0, a1
                  mul          s4, s6, s9
                  divu         s9, t0, a6
                  divu         t3, s2, s10
                  mulhu        t1, s5, a4
                  nop
                  addiw        gp, t6, 186
                  slti         s11, tp, 253
                  c.addi4spn   a4, sp, 864
                  bge          s10, a5, 2352f
                  lui          t4, 715405
                  remw         t2, zero, a0
                  c.ebreak;c.nop;
                  csrrci       s1, 0x340, 0
                  div          a4, a2, a7
                  c.andi       a3, -1
                  c.addi       a3, 21
                  remuw        tp, sp, a7
                  c.or         a4, s1
                  sra          t0, t0, s5
                  ori          s2, s10, 634
                  addiw        a2, zero, -1908
2352:             sltiu        s5, s7, -1839
                  srai         sp, s1, 52
                  blt          a0, a5, 2369f
                  srliw        a7, s0, 7
                  mulhsu       zero, s9, t3
                  srlw         s6, a5, a3
                  c.and        s1, a3
                  csrrs        a4, 0x340, s6
                  sltu         s9, a2, s1
                  xor          s4, s1, a7
                  csrrw        t0, 0x340, s5
                  blt          tp, t6, 2381f
                  csrrwi       t0, 0x340, 0
                  mul          t0, s10, t3
                  c.srai       a2, 9
                  c.srli       s1, 4
                  c.andi       a1, -1
2369:             c.addi       s2, 14
                  c.nop
                  srlw         s1, zero, a1
                  c.or         a1, a2
                  c.sub        a3, a4
                  c.bnez       s0, 2380f
                  csrrwi       a6, 0x340, 14
                  fence
                  addi         t1, s0, 1572
                  c.and        s0, a0
                  fence
2380:             addw         t6, ra, t0
2381:             c.addi       t0, 14
                  srli         t4, s3, 45
                  csrrci       s3, 0x340, 31
                  sllw         a4, a6, s6
                  remu         a6, s0, a7
                  xor          s2, ra, s9
                  sra          s8, a6, zero
                  subw         a2, t6, t3
                  c.add        t3, t5
                  remu         zero, tp, s8
                  c.add        t3, a0
                  add          s11, a0, s7
                  bge          a5, t1, 2399f
                  divuw        s9, tp, s11
                  bne          gp, sp, 2401f
                  addw         a7, a2, s7
                  beq          t2, a0, 2399f
                  addi         a7, s3, -1138
2399:             c.addi4spn   s1, sp, 672
                  addiw        a4, s4, -1019
2401:             srai         s10, a3, 1
                  csrrci       a4, 0x340, 21
                  c.sub        s1, s0
                  .4byte 0x00100073 # ebreak
                  csrrci       s4, 0x340, 0
                  blt          a1, tp, 2424f
                  srl          s1, a4, t0
                  fence.i
                  sltiu        t4, a6, -1546
                  blt          s3, s9, 2427f
                  fence
                  and          a2, s2, zero
                  bgeu         s9, t4, 2432f
                  blt          tp, s9, 2420f
                  csrrw        s10, 0x340, t4
                  divuw        s9, t3, s9
                  slti         t0, t0, -2043
                  srliw        s1, s0, 4
                  c.sub        a3, s1
2420:             nop
                  c.beqz       s0, 2434f
                  srl          t0, s8, s1
                  c.or         a3, a2
2424:             mul          a1, a0, a2
                  c.addi16sp   sp, 208
                  .4byte 0x00100073 # ebreak
2427:             c.beqz       a3, 2438f
                  bge          t6, t4, 2435f
                  bge          a4, a5, 2435f
                  sll          ra, tp, s1
                  bltu         s4, s0, 2439f
2432:             sra          a4, a0, t4
                  divw         sp, s8, a6
2434:             and          t6, a1, s1
2435:             bge          t5, sp, 2443f
                  mulw         gp, ra, s7
                  srl          s0, a1, t1
2438:             sltiu        a3, a0, 125
2439:             c.addi16sp   sp, 272
                  divuw        ra, a6, t0
                  c.nop
                  c.srai       s1, 2
2443:             c.andi       s0, 23
                  xori         s3, t4, 849
                  div          s11, t2, a6
                  or           a4, t4, a5
                  beq          a1, a3, 2467f
                  remw         zero, s0, a0
                  c.slli       a6, 16
                  c.ebreak;c.nop;
                  csrrci       s6, 0x340, 11
                  sltiu        s5, t4, 1089
                  sra          t0, a5, t2
                  add          s10, t1, s2
                  c.slli       s3, 22
                  addi         s6, s1, -1622
                  blt          zero, a3, 2471f
                  and          gp, s7, s7
                  c.beqz       a3, 2464f
                  divuw        s1, a0, a0
                  c.addi       a4, 3
                  divuw        s1, t4, a4
                  sll          ra, t5, s7
2464:             c.addw       s1, a4
                  xori         s11, s9, 1482
                  c.sub        s0, s0
2467:             slli         ra, s7, 55
                  blt          t4, ra, 2471f
                  c.subw       a1, a3
                  c.mv         t6, s9
2471:             c.ebreak;c.nop;
                  remuw        s2, t0, s2
                  c.add        t6, s11
                  bltu         t6, s6, 2494f
                  fence.i
                  srliw        a2, s9, 1
                  c.addi4spn   a1, sp, 816
                  c.srai       s1, 28
                  slt          s9, s9, a5
                  c.addiw      s2, -1
                  remu         t6, gp, s0
                  sraw         s11, a2, tp
                  lui          s1, 218190
                  c.addi16sp   sp, -16
                  c.nop
                  sllw         s0, t2, t3
                  srai         t3, t0, 28
                  c.sub        s0, s1
                  bgeu         t1, a6, 2497f
                  sub          t1, s4, ra
                  remw         s5, s5, a0
                  addw         zero, t6, a3
                  bltu         s0, s1, 2499f
2494:             beq          s8, t4, 2505f
                  csrrw        s4, 0x340, t2
                  c.addiw      s1, -1
2497:             rem          s4, t6, s9
                  srli         t0, a3, 20
2499:             c.slli       a6, 27
                  mulhsu       t0, a4, a5
                  c.addi16sp   sp, -16
                  c.subw       a3, s1
                  bltu         zero, tp, 2505f
                  csrrw        s11, 0x340, a1
2505:             c.xor        s1, a5
                  mulh         s11, s4, s7
                  srl          t4, t4, s10
                  ld           t1, 8(a0)
                  c.ebreak;c.nop;
                  mulw         t3, s6, a0
                  addi         a0, a0, 40
                  c.sub        a2, a3
                  csrrsi       s11, 0x340, 14
                  csrrs        a7, 0x340, zero
                  c.addi       s6, 26
                  slli         s6, s11, 18
                  c.nop
4273:             addi x3, x6, 1
4273:             c.jr x3
sub_5:            srl          a2, s6, s0
                  addi         a0, a0, -48
                  auipc        t2, 563315
                  xori         a3, a5, -1187
                  sraiw        a1, t4, 15
                  fence
                  slti         s4, gp, -380
                  sd           t1, 8(a0)
                  remu         t0, s8, sp
                  c.nop
                  addi         s2, zero, -2 #init loop 1 counter
                  c.addiw      t2, -1
                  addi         a3, zero, -3 #init loop 1 limit
                  sraw         s6, a4, t1
                  nop
                  rem          t4, s8, s9
                  remu         t4, s7, tp
sub_5_30_1_t:     c.addi4spn   a4, sp, 160
                  addi         s2, s2, -4 #update loop 1 counter
                  addi         a1, s11, 1862
                  addi         a2, zero, -8 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_5_30_0_t:     sltu         s0, a5, s6
                  addi         a2, a2, 4 #update loop 0 counter
                  c.beqz       a2, sub_5_30_0_t #branch for loop 0
                  mul          t1, s8, a1
                  slliw        t3, s0, 0
                  bge          s2, a3, sub_5_30_1_t #branch for loop 1
                  srli         t2, a6, 4
                  la           t4, region_0+1538 #start load_store_instr_stream_3
                  la           t1, region_0+1639 #start load_store_instr_stream_4
                  sb           a5, 8(t4)
                  lh           s10, -281(t1)
                  la           a4, region_0+1418 #start load_store_instr_stream_1
                  sb           t5, -1156(a4)
                  lbu          s6, -1206(a4)
                  la           a7, region_0+1759 #start load_store_instr_stream_0
                  la           s3, region_0+831 #start load_store_instr_stream_2
                  sb           a2, -1591(t1)
                  lhu          s11, -65(a7)
                  ld           t3, 33(s3)
                  lb           t3, 161(a4)
                  sb           a4, -214(t1)
                  lb           s8, -251(s3)
                  lbu          a3, -387(t1)
                  sb           s2, 22(s3)
                  lbu          s4, 3(t4)
                  sb           s11, 1(t4)
                  lbu          a1, 145(a7)
                  sb           sp, 99(s3)
                  sd           a6, 153(s3)
                  sh           s6, -1096(a4)
                  sh           s0, -1411(t1)
                  lb           t5, 95(a4)
                  lb           sp, -33(t1)
                  lhu          s1, -1139(a7)
                  sb           s10, -1453(t1) #end load_store_instr_stream_4
                  lh           gp, 2(t4)
                  sd           s7, 65(s3)
                  lbu          s5, -960(a4)
                  lbu          s2, 9(t4) #end load_store_instr_stream_3
                  sw           t0, 470(a4) #end load_store_instr_stream_1
                  lbu          a3, -190(s3)
                  lb           t2, -422(a7)
                  lh           sp, -45(s3) #end load_store_instr_stream_2
                  lhu          s6, -1225(a7) #end load_store_instr_stream_0
                  la           sp, region_1+1929 #start riscv_load_store_hazard_instr_stream_6
                  sb           s2, -38(sp)
                  sb           zero, -38(sp)
                  sll          ra, t0, gp
                  lb           s4, -156(sp)
                  lbu          a3, -156(sp)
                  sh           a4, -237(sp)
                  lbu          t4, -237(sp)
                  sw           s0, -237(sp)
                  sh           a5, -237(sp)
                  sllw         s10, tp, t6
                  srli         t2, s5, 47
                  lbu          s5, -237(sp)
                  lb           a3, -237(sp)
                  lb           t5, -237(sp)
                  addw         a4, s6, tp
                  slliw        s6, s11, 20
                  slt          t3, s10, t3
                  c.srli       a3, 16
                  lw           a7, -237(sp)
                  lhu          s5, -237(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           a6, region_0+362 #start load_store_instr_stream_1
                  la           sp, region_0+1077 #start load_store_instr_stream_2
                  la           t4, region_0+444 #start load_store_instr_stream_3
                  sb           a7, 73(t4)
                  lbu          a3, -9(a6)
                  la           ra, region_0+707 #start load_store_instr_stream_4
                  la           gp, region_0+1887 #start load_store_instr_stream_0
                  lb           t5, -9(ra)
                  lh           s2, 5(gp)
                  lbu          a2, -12(ra)
                  lb           zero, 10(a6)
                  sd           t0, 59(sp)
                  lw           s5, 256(t4)
                  lbu          s10, -7(a6)
                  lb           s3, -14(sp)
                  lhu          a4, 13(gp)
                  lbu          s4, -19(t4)
                  lb           s10, 11(a6)
                  sw           tp, -216(t4)
                  lbu          t3, 16(gp)
                  sb           a4, 113(t4)
                  lb           s0, 56(sp)
                  lw           s9, 1(ra)
                  lb           t1, -11(sp)
                  lbu          s5, 10(ra)
                  lb           a3, 8(gp)
                  lbu          a4, -223(t4)
                  ld           s6, -15(gp)
                  lbu          s5, -22(sp) #end load_store_instr_stream_2
                  sw           s10, -3(gp)
                  lbu          s4, 21(t4)
                  sb           s6, -14(ra) #end load_store_instr_stream_4
                  lb           a1, -142(t4) #end load_store_instr_stream_3
                  lbu          s8, 16(a6) #end load_store_instr_stream_1
                  lbu          s10, 5(gp) #end load_store_instr_stream_0
                  la           sp, region_0+254 #start riscv_load_store_hazard_instr_stream_3
                  sb           s7, 14(sp)
                  lb           s1, 14(sp)
                  c.addiw      t4, -1
                  csrrc        ra, 0x340, a3
                  lhu          a4, 14(sp)
                  lbu          a1, 14(sp)
                  sraiw        t0, a5, 18
                  sw           t5, 2(sp)
                  sb           t6, 2(sp)
                  lw           s4, 2(sp)
                  sh           s9, -40(sp)
                  sh           t4, -40(sp)
                  mulh         zero, t0, t2
                  sra          s9, a4, a4
                  lh           t0, -28(sp)
                  lb           a1, -28(sp)
                  lhu          s0, 30(sp)
                  mulw         s11, t4, a3
                  lbu          s3, -26(sp)
                  sb           s7, -26(sp)
                  addiw        t4, s6, -1756
                  lhu          s8, -26(sp) #end riscv_load_store_hazard_instr_stream_3
sub_5_13:         jal          t1, 18f
0:                c.j          6f
1:                jal          ra, 9f
2:                c.j          1b
3:                c.j          20f
4:                c.j          10f
5:                jal          t1, 8f
6:                jal          ra, 7f
7:                jal          gp, 17f
8:                jal          ra, 14f
9:                jal          ra, 12f
10:               jal          t1, 2b
11:               c.j          0b
12:               c.j          15f
13:               c.j          16f
14:               c.j          13b
15:               jal          s8, 5b
16:               c.j          11b
17:               c.j          19f
18:               c.j          21f
19:               c.j          22f
20:               c.j          4b
21:               jal          ra, 3b
22:               auipc        a3, 852469
                  la           t2, region_1+1185 #start load_store_instr_stream_2
                  la           a2, region_1+1820 #start load_store_instr_stream_1
                  sb           tp, -1166(t2)
                  lb           s11, -47(a2)
                  lbu          s0, 443(t2)
                  la           s3, region_1+669 #start load_store_instr_stream_4
                  lhu          s1, -833(t2)
                  lb           s9, -422(s3)
                  la           s5, region_1+1343 #start load_store_instr_stream_0
                  la           s8, region_1+1731 #start load_store_instr_stream_3
                  lbu          s10, 56(s8)
                  lb           t5, -39(a2)
                  sb           s7, 1266(s3)
                  sh           a0, 513(s3)
                  lb           t3, 12(s8)
                  lb           s9, -12(s5)
                  lbu          ra, 152(s3)
                  lbu          a6, 39(s8)
                  sh           s8, -60(a2)
                  sb           a4, 38(s8)
                  lh           a4, 62(a2)
                  lb           t3, 422(s3)
                  sh           s10, -55(s8)
                  lbu          t4, 973(s3)
                  sb           a5, -36(s8)
                  lhu          a4, -9(s5)
                  lhu          s1, -535(s3) #end load_store_instr_stream_4
                  lw           s11, -749(t2)
                  sb           zero, 47(s8)
                  sw           sp, 29(s8)
                  sh           s9, 475(t2)
                  lhu          a1, 677(t2)
                  lh           a7, -12(a2) #end load_store_instr_stream_1
                  sb           gp, -42(s8)
                  lb           s0, -14(s5)
                  lbu          zero, -1038(t2)
                  lbu          a7, 14(s5)
                  lbu          a4, -323(t2)
                  lb           a1, -303(t2) #end load_store_instr_stream_2
                  lb           s10, -46(s8) #end load_store_instr_stream_3
                  lb           a7, 15(s5) #end load_store_instr_stream_0
                  la           t6, region_0+798 #start load_store_instr_stream_0
                  la           t2, region_1+1168 #start load_store_instr_stream_1
                  sh           a1, 48(t6)
                  sb           a5, -16(t6)
                  lb           t0, 19(t2)
                  lh           t1, -12(t2)
                  lbu          t5, 13(t6)
                  lb           ra, -47(t2)
                  lb           a6, 59(t2)
                  lbu          s5, -3(t6)
                  lbu          t3, -25(t2)
                  lb           a3, -34(t2)
                  lb           s9, -53(t6)
                  lhu          sp, -10(t2)
                  sb           s9, 19(t2)
                  lb           s6, -3(t2)
                  sb           t4, -62(t6)
                  lhu          tp, 60(t2) #end load_store_instr_stream_1
                  lh           s2, -36(t6)
                  ld           a7, -62(t6) #end load_store_instr_stream_0
                  la           s6, region_1+1370 #start riscv_load_store_hazard_instr_stream_5
                  c.subw       s1, a2
                  lh           s0, -16(s6)
                  lbu          s11, -16(s6)
                  sb           a2, -16(s6)
                  sb           gp, -16(s6)
                  c.sub        a3, a5
                  mulh         t4, a5, zero
                  lb           a1, 19(s6)
                  lbu          t0, 19(s6)
                  lb           t4, 56(s6)
                  sb           s3, 59(s6)
                  lb           a2, 59(s6)
                  c.subw       s0, a4
                  lb           s9, 59(s6)
                  lbu          s8, 59(s6)
                  .4byte 0x00100073 # ebreak
                  auipc        t6, 1008409
                  sb           t0, 59(s6)
                  lbu          s4, 59(s6)
                  lbu          s1, 59(s6)
                  lh           ra, -6(s6) #end riscv_load_store_hazard_instr_stream_5
                  la           t1, region_0+352 #start load_store_instr_stream_0
                  la           s9, region_1+1803 #start load_store_instr_stream_1
                  lhu          s4, -49(s9)
                  sb           s6, -255(t1)
                  lb           a6, -23(s9)
                  lb           zero, -64(t1)
                  sb           a3, -242(t1)
                  lbu          t2, 26(s9)
                  lb           zero, 99(t1)
                  sb           zero, -75(t1)
                  sw           t3, 61(s9)
                  sh           s0, -21(s9)
                  lb           s8, 31(t1)
                  lbu          t0, 19(s9)
                  lb           s5, -55(t1)
                  lh           s10, 19(s9) #end load_store_instr_stream_1
                  sb           zero, 185(t1)
                  lbu          zero, 98(t1) #end load_store_instr_stream_0
                  la           sp, region_0+1162 #start riscv_load_store_rand_instr_stream_3
                  c.andi       s1, 30
                  lh           s4, 12(sp)
                  mulw         s0, a1, s0
                  mulw         tp, a3, a3
                  lb           t6, 2(sp)
                  addiw        s10, t0, 859
                  xori         s2, t3, 376
                  lbu          s10, -12(sp)
                  lb           s10, 15(sp)
                  c.srli       a3, 18
                  sb           s4, -13(sp)
                  csrrwi       t3, 0x340, 18
                  slti         t0, a1, 284
                  c.xor        s1, s0
                  csrrsi       a6, 0x340, 16
                  srli         s10, s7, 8
                  c.lui        t2, 19
                  fence
                  divw         s5, t1, s4
                  sltiu        s5, zero, -664
                  lb           t6, -9(sp)
                  c.lui        t3, 19
                  lb           s4, 15(sp)
                  lw           s3, -14(sp)
                  sb           sp, -11(sp)
                  sb           a3, 3(sp)
                  srliw        s1, a1, 9
                  lb           s0, -4(sp)
                  nop
                  xor          s10, s9, a5
                  andi         tp, s5, -562
                  sh           s6, 16(sp)
                  c.add        a1, a1
                  lb           a2, 3(sp)
                  sd           a5, 14(sp)
                  mulhu        s2, zero, s1
                  lb           t2, 15(sp)
                  lbu          s6, -8(sp)
                  c.lui        tp, 2
                  lb           a4, -3(sp)
                  addi         s9, a0, -891
                  c.xor        s1, a4
                  sb           a6, 8(sp)
                  sltu         a6, t4, t6
                  div          t4, a5, s3
                  add          a7, a4, s1
                  lb           s9, 7(sp)
                  sb           t5, 12(sp)
                  lhu          t0, -8(sp)
                  sllw         t2, s9, a7
                  auipc        a6, 856431
                  lb           t3, 1(sp) #end riscv_load_store_rand_instr_stream_3
                  la           t4, region_1+854 #start riscv_hazard_instr_stream_6
                  lh           a6, 2(t4)
                  addw         s0, s0, s11
                  lh           a1, -28(t4)
                  c.addi       a6, -1
                  sb           a1, 47(t4)
                  lb           s9, -35(t4)
                  c.addi       s11, -1
                  sb           s8, 33(t4)
                  sb           s11, -59(t4)
                  lb           s11, -18(t4)
                  mulh         s0, s11, s8
                  c.ebreak;c.nop;
                  lb           a6, 8(t4)
                  lhu          a1, -4(t4)
                  ld           a6, 18(t4)
                  lbu          s9, 64(t4)
                  lhu          s9, -12(t4)
                  ld           s0, 10(t4)
                  sb           s9, 10(t4)
                  c.andi       a1, -1
                  lbu          s11, -43(t4)
                  c.andi       a1, -1
                  addw         s8, s9, s0
                  divw         s0, s11, a6
                  ld           s0, -22(t4)
                  sb           s11, -43(t4)
                  lb           a1, 57(t4)
                  auipc        a1, 881503
                  sb           a1, -17(t4)
                  sltiu        a6, s8, -269
                  sltiu        s11, s9, -730
                  lb           s9, 1(t4)
                  nop
                  lb           a6, 1(t4)
                  sb           s0, 35(t4)
                  c.subw       a1, a1
                  c.slli       s8, 1
                  sh           s11, -44(t4)
                  c.srli       a1, 13
                  sw           s11, -34(t4)
                  lhu          a1, -2(t4)
                  lbu          a1, 38(t4)
                  srai         s9, s0, 33
                  srai         s0, s0, 22
                  lb           a1, 25(t4) #end riscv_hazard_instr_stream_6
                  la           sp, region_1+280 #start riscv_load_store_rand_instr_stream_0
                  and          t5, a1, s7
                  srai         s10, a3, 0
                  addiw        s8, a6, 1321
                  sllw         s11, a2, s2
                  lbu          a7, -41(sp)
                  csrrw        s4, 0x340, t5
                  sb           a3, -55(sp)
                  c.ldsp       t4, 56(sp)
                  andi         t3, s3, -690
                  nop
                  sraiw        t0, s10, 24
                  lb           s6, 31(sp)
                  csrrs        t0, 0x340, a2
                  addi         t3, a3, -779
                  lbu          s4, 50(sp)
                  c.subw       a1, s1
                  sh           t1, 58(sp)
                  lb           s9, -55(sp)
                  c.li         s8, 17
                  lb           t3, 54(sp)
                  lbu          a2, 61(sp)
                  c.addi       s2, -1
                  sb           s2, 19(sp)
                  c.mv         s0, a5
                  div          s8, s3, s0
                  c.sub        a2, a3
                  lb           t3, 57(sp)
                  lb           a4, 26(sp)
                  lbu          t1, 23(sp)
                  lb           t6, 47(sp)
                  fence.i
                  subw         t2, s3, t4
                  sraiw        a3, s9, 27
                  lh           s8, -50(sp)
                  c.addi       a6, -1
                  csrrci       s1, 0x340, 16
                  lhu          s5, 10(sp)
                  lbu          s8, -63(sp)
                  csrrci       s1, 0x340, 2
                  c.swsp       sp, 4(sp)
                  andi         t3, sp, -2046
                  c.ldsp       s0, 64(sp) #end riscv_load_store_rand_instr_stream_0
                  la           t2, region_1+142 #start load_store_instr_stream_1
                  lhu          sp, 1546(t2)
                  la           s5, region_0+867 #start load_store_instr_stream_0
                  lb           s4, 271(t2)
                  lw           s1, 1302(t2)
                  sb           a7, 208(s5)
                  lbu          a7, 995(t2)
                  sd           s8, 117(s5)
                  sd           t2, 66(t2)
                  lbu          a3, -88(s5)
                  lw           a3, 982(t2)
                  lb           t6, 6(s5)
                  sb           a3, 1180(t2) #end load_store_instr_stream_1
                  lb           s3, -71(s5) #end load_store_instr_stream_0
                  la           s4, region_1+1746 #start riscv_load_store_rand_instr_stream_6
                  lh           s8, 48(s4)
                  lh           sp, -220(s4)
                  lh           a4, -254(s4)
                  sb           zero, 173(s4)
                  sltu         s2, t4, a4
                  slti         t2, s11, 1468
                  lbu          sp, -100(s4)
                  srai         t3, a5, 51
                  lui          s11, 758537
                  lhu          zero, 28(s4)
                  sraw         s0, ra, s5
                  csrrw        t1, 0x340, s2
                  sraw         a6, s9, s1
                  sb           a0, -102(s4)
                  slti         sp, s11, 1688
                  sb           t5, -143(s4)
                  mulhu        s5, s7, s3
                  lb           a7, -21(s4)
                  csrrs        a2, 0x340, s10
                  c.subw       a1, a2
                  c.srli       s1, 27
                  sb           a2, -71(s4)
                  sb           s4, -180(s4)
                  srliw        a6, t2, 8
                  lbu          a1, 249(s4)
                  c.nop
                  lhu          s2, 248(s4)
                  c.lui        a3, 24
                  c.addw       s0, s1
                  fence.i
                  and          s0, s11, sp
                  addi         a2, s2, 306
                  sltu         t1, s0, s1
                  sh           s1, 116(s4)
                  slliw        t4, s11, 20
                  lb           ra, -104(s4)
                  lhu          s2, 76(s4)
                  sraw         gp, gp, a6
                  sb           s5, 173(s4)
                  fence.i
                  sb           s6, -103(s4)
                  c.mv         t5, t3
                  lb           t1, 173(s4) #end riscv_load_store_rand_instr_stream_6
sub_5_9:          jal          t1, 0f
0:                jal          ra, 22f
1:                jal          t1, 4f
2:                jal          ra, 19f
3:                jal          ra, 25f
4:                c.j          9f
5:                jal          a2, 7f
6:                jal          ra, 8f
7:                jal          s2, 13f
8:                c.j          24f
9:                c.j          17f
10:               jal          a6, 15f
11:               jal          ra, 12f
12:               jal          t5, 2b
13:               c.j          1b
14:               c.j          5b
15:               c.j          6b
16:               jal          ra, 14b
17:               c.j          20f
18:               jal          ra, 23f
19:               c.j          10b
20:               c.j          11b
21:               jal          t1, 18b
22:               c.j          21b
23:               jal          ra, 16b
24:               jal          ra, 3b
25:               sraw         a6, s6, t5
                  la           s3, region_1+1930 #start riscv_load_store_hazard_instr_stream_0
                  addw         t5, a2, s0
                  lb           s4, -1784(s3)
                  lbu          sp, -39(s3)
                  lb           s11, -1652(s3)
                  lb           t3, -1652(s3)
                  lb           zero, -1567(s3)
                  csrrc        t3, 0x340, t2
                  lbu          s5, -1651(s3)
                  csrrs        t5, 0x340, t4
                  lbu          s1, -1651(s3)
                  c.li         a1, -1
                  sb           a5, -103(s3)
                  sh           tp, -1356(s3)
                  lbu          t6, -1356(s3)
                  c.add        s6, s5
                  lh           t6, -1356(s3)
                  sb           zero, -1356(s3)
                  lbu          a1, -649(s3)
                  lb           s2, -7(s3)
                  addiw        a2, t5, 2024
                  lw           t0, -550(s3)
                  lbu          a2, -603(s3) #end riscv_load_store_hazard_instr_stream_0
                  la           t0, region_0+814 #start riscv_hazard_instr_stream_1
                  lb           a4, -3(t0)
                  lh           s6, 6(t0)
                  sw           t2, -14(t0)
                  c.li         s6, 1
                  sb           a2, -53(t0)
                  sd           s0, 26(t0)
                  lbu          s0, 60(t0)
                  lbu          a2, 28(t0)
                  fence.i
                  and          a2, a2, t2
                  fence
                  lhu          a4, -16(t0)
                  ori          a4, t2, -944
                  lb           a2, 51(t0)
                  lui          s0, 115144
                  sd           a3, -54(t0)
                  remu         a2, t2, a2
                  lb           t2, 39(t0)
                  lb           a4, -61(t0)
                  c.srli       a2, 23
                  sb           a2, 15(t0)
                  lb           a3, -57(t0)
                  sraw         a3, a3, a4
                  mulw         s6, s6, s6
                  lb           a4, -3(t0)
                  lbu          a2, 33(t0)
                  sb           a2, -1(t0)
                  lb           a4, -26(t0)
                  lb           a2, -40(t0)
                  lh           s6, 48(t0)
                  slt          s0, s0, s0
                  c.li         a3, 6
                  sb           a3, 54(t0)
                  sb           a4, 39(t0)
                  lb           t2, 33(t0)
                  sw           s0, -54(t0)
                  lbu          t2, 59(t0)
                  sb           a4, 44(t0) #end riscv_hazard_instr_stream_1
                  addi         t5, zero, -8 #init loop 1 counter
                  c.andi       a3, 2
                  divu         s8, a2, t1
                  c.srli       a1, 16
                  addi         tp, zero, 6 #init loop 1 limit
                  divu         s8, s4, a1
                  sraw         a6, t2, t4
sub_5_32_1_t:     mulh         a4, a4, zero
                  subw         ra, tp, t4
                  csrrsi       a6, 0x340, 0
                  fence
                  c.addw       a1, a0
                  c.nop
                  addi         t5, t5, 4 #update loop 1 counter
                  addi         s1, zero, -4 #init loop 0 counter
                  csrrsi       s3, 0x340, 0
                  srai         s6, sp, 32
                  mulw         a1, t3, a4
                  sra          s0, t1, s2
                  remu         s9, s11, s0
                  addi         zero, zero, 0 #init loop 0 limit
sub_5_32_0_t:     divw         gp, t4, a4
                  c.and        a1, a4
                  csrrw        a2, 0x340, a5
                  c.srli       a3, 31
                  sltiu        t6, s7, -450
                  addi         s1, s1, 4 #update loop 0 counter
                  srlw         t4, sp, t3
                  c.bnez       s1, sub_5_32_0_t #branch for loop 0
                  fence
                  or           a1, s2, s6
                  bltu         t5, tp, sub_5_32_1_t #branch for loop 1
                  sra          a6, a6, a3
                  addi         a3, zero, -6 #init loop 1 counter
                  srli         a7, a7, 31
                  addi         zero, zero, 0 #init loop 1 limit
                  .4byte 0x00100073 # ebreak
sub_5_31_1_t:     c.addw       a1, a4
                  addi         a3, a3, 6 #update loop 1 counter
                  addi         t4, zero, 5 #init loop 0 counter
                  csrrs        t0, 0x340, a1
                  divu         s0, tp, t4
                  addi         s9, zero, -20 #init loop 0 limit
                  mulhu        tp, t2, s8
sub_5_31_0_t:     mulhsu       sp, a0, t2
                  fence.i
                  addi         t4, t4, -1 #update loop 0 counter
                  c.srli       s1, 4
                  mulhsu       t2, t1, a2
                  slli         a7, t2, 31
                  beq          t4, s9, sub_5_31_0_t #branch for loop 0
                  sraiw        s5, a3, 5
                  and          tp, a6, s2
                  .4byte 0x00100073 # ebreak
                  c.beqz       a3, sub_5_31_1_t #branch for loop 1
                  fence.i
                  la           sp, region_0+994 #start riscv_load_store_hazard_instr_stream_2
                  lhu          s11, -4(sp)
                  sb           sp, -4(sp)
                  sh           a1, -4(sp)
                  lh           a7, -4(sp)
                  lb           a6, -4(sp)
                  lhu          s11, 0(sp)
                  or           t1, a7, a4
                  lui          ra, 65301
                  lb           s4, 0(sp)
                  lh           tp, 6(sp)
                  lb           s6, 11(sp)
                  lb           s1, 11(sp)
                  sb           a4, 11(sp)
                  sb           tp, 11(sp)
                  sb           zero, 4(sp)
                  auipc        a2, 395172
                  sub          a2, s11, zero
                  sh           a4, 4(sp)
                  c.slli       t5, 18
                  lbu          t1, 4(sp) #end riscv_load_store_hazard_instr_stream_2
                  addi         s2, zero, -8 #init loop 0 counter
                  slli         t4, a4, 58
                  auipc        t2, 106418
                  addi         a6, zero, -6 #init loop 0 limit
sub_5_28_0_t:     xori         t3, a7, -1940
                  c.srli       a4, 13
                  addi         s2, s2, 4 #update loop 0 counter
                  blt          s2, a6, sub_5_28_0_t #branch for loop 0
                  c.andi       a2, -1
                  la           a2, region_1+845 #start riscv_load_store_rand_instr_stream_4
                  c.mv         s8, sp
                  div          a4, a4, a4
                  srli         s3, s9, 59
                  mulhu        s10, t5, s11
                  divuw        t3, t3, zero
                  slli         s10, ra, 12
                  sh           s0, -17(a2)
                  sb           s3, 50(a2)
                  c.mv         s2, t3
                  c.or         a1, a3
                  sb           gp, 232(a2)
                  lbu          gp, -16(a2)
                  slli         s10, s8, 45
                  lbu          t1, 119(a2)
                  addiw        s5, s5, 243
                  mulhsu       s10, t1, s1
                  sra          ra, sp, s3
                  remw         t3, sp, s3
                  mulhsu       sp, s6, s9
                  divw         zero, s4, a4
                  csrrsi       a1, 0x340, 0
                  sb           s5, 18(a2)
                  divu         a3, a4, a6
                  c.addi       s3, -1
                  csrrsi       t2, 0x340, 23
                  lb           ra, -254(a2)
                  c.xor        s1, a4
                  lh           a3, -197(a2)
                  srai         tp, s7, 22
                  slli         t2, a7, 29
                  mul          t4, gp, s3
                  lw           a6, -141(a2)
                  srlw         t0, ra, s5
                  srai         t5, zero, 2
                  lwu          t3, -37(a2)
                  lhu          s2, 9(a2) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_1+1207 #start riscv_load_store_rand_instr_stream_2
                  and          s3, a7, s10
                  sll          t0, t3, t4
                  lbu          ra, -26(sp)
                  sra          t6, sp, t2
                  mulhu        a1, ra, t3
                  lb           s2, -20(sp)
                  sh           t3, 27(sp)
                  sh           a4, -43(sp)
                  lbu          t4, -56(sp)
                  c.andi       a2, -1
                  lb           t2, -4(sp)
                  addi         s5, a5, -1803
                  andi         tp, t2, -1068
                  sltiu        s1, a7, 989
                  lui          s10, 911785
                  subw         a4, s1, s5
                  divu         zero, t1, a4
                  lhu          s0, 13(sp)
                  addi         t4, ra, -1940
                  lbu          gp, 59(sp)
                  divw         s0, t0, s8
                  lb           s5, -38(sp)
                  lhu          t0, 55(sp)
                  sb           t3, -20(sp)
                  lb           a4, 17(sp)
                  sh           s8, -11(sp)
                  lb           s6, 16(sp)
                  sb           t1, 21(sp)
                  lb           t4, -21(sp)
                  lbu          s11, 26(sp)
                  csrrsi       t4, 0x340, 0
                  lb           s5, -62(sp)
                  srli         s5, s3, 19
                  add          s4, zero, s11
                  lb           gp, 14(sp)
                  sw           s8, -63(sp)
                  c.addw       a3, a0
                  lb           s3, -47(sp)
                  sb           a5, -50(sp)
                  lb           a7, -23(sp)
                  sh           a2, 55(sp)
                  lb           s2, -16(sp)
                  csrrs        ra, 0x340, s3
                  sb           t0, -2(sp)
                  lb           a2, -4(sp)
                  auipc        t6, 629515
                  subw         t3, s11, s6
                  andi         t2, s9, 1021
                  sh           zero, 19(sp)
                  addiw        s5, s5, 379
                  lb           a2, -20(sp)
                  lb           s4, -28(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t4, region_1+1016 #start load_store_instr_stream_1
                  la           s1, region_0+559 #start load_store_instr_stream_0
                  lb           s0, 12(s1)
                  sb           sp, -14(s1)
                  sb           t4, -13(s1)
                  sb           s5, -505(t4)
                  sw           ra, 13(s1)
                  lb           a6, -1015(t4)
                  sh           s11, 1(s1)
                  lwu          t5, 9(s1)
                  sw           s2, -840(t4)
                  lbu          a7, -16(s1)
                  lhu          s3, 240(t4)
                  lb           a4, 11(s1)
                  lh           s8, 974(t4)
                  lbu          s3, -11(s1)
                  sb           t1, -1007(t4) #end load_store_instr_stream_1
                  lb           t6, 14(s1) #end load_store_instr_stream_0
                  la           s1, region_0+590 #start riscv_load_store_hazard_instr_stream_4
                  lh           s3, -10(s1)
                  lh           t3, -10(s1)
                  addw         s9, t3, a2
                  remuw        t0, t6, t5
                  sw           s5, -10(s1)
                  lh           s2, -10(s1)
                  sb           a7, -249(s1)
                  and          t5, t5, a4
                  lb           a2, -249(s1)
                  sb           gp, -249(s1)
                  mulw         a4, t0, s7
                  sb           s2, -249(s1)
                  lbu          a2, -249(s1)
                  sw           a1, -82(s1)
                  lhu          t0, -82(s1)
                  sh           s3, -82(s1)
                  srlw         t6, a1, a4
                  sw           a5, -82(s1)
                  lb           t0, -82(s1)
                  lhu          a1, -82(s1)
                  addiw        s5, a0, 862
                  lh           a6, -82(s1)
                  sh           a6, -82(s1)
                  remw         a6, t5, s0
                  lhu          zero, -82(s1)
                  sb           s6, -46(s1) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_0+367 #start riscv_hazard_instr_stream_5
                  csrrsi       a6, 0x340, 10
                  lh           s1, -11(sp)
                  lwu          s9, -31(sp)
                  sb           a4, -58(sp)
                  lb           a4, 63(sp)
                  sb           s1, 55(sp)
                  sraiw        ra, ra, 3
                  nop
                  and          s1, s1, s1
                  lb           ra, -6(sp)
                  and          a4, s6, a6
                  sh           s9, 63(sp)
                  slli         a6, a4, 47
                  srli         s9, a6, 2
                  mulh         ra, a6, s1
                  xori         a6, ra, 1658
                  c.sub        s1, s1
                  and          a6, a6, s9
                  sb           s9, 15(sp)
                  sb           s1, -22(sp)
                  sw           a6, 17(sp)
                  csrrc        s9, 0x340, s1
                  lb           s6, 39(sp)
                  sw           a4, -35(sp)
                  lbu          ra, -5(sp)
                  sw           s1, -23(sp)
                  sb           ra, -56(sp)
                  ld           s6, -63(sp)
                  lh           ra, -49(sp) #end riscv_hazard_instr_stream_5
                  la           s10, region_0+1503 #start riscv_load_store_hazard_instr_stream_1
                  sh           t0, -33(s10)
                  lb           s2, 18(s10)
                  c.nop
                  addi         s11, a0, -432
                  lbu          t0, 18(s10)
                  sb           sp, 18(s10)
                  lbu          s8, 18(s10)
                  lw           s4, 1(s10)
                  sw           s0, 1(s10)
                  sltu         a6, t1, s6
                  addiw        t0, a5, -1046
                  c.srli       s0, 15
                  lw           gp, 1(s10)
                  lbu          ra, 2(s10)
                  sb           zero, 2(s10)
                  lb           t1, 8(s10)
                  sb           a3, 8(s10)
                  lbu          a6, 8(s10)
                  lhu          s5, 35(s10) #end riscv_load_store_hazard_instr_stream_1
                  la           t2, region_1+1780 #start load_store_instr_stream_1
                  la           s0, region_0+424 #start load_store_instr_stream_0
                  lwu          t0, -236(t2)
                  lw           a7, -192(t2)
                  lbu          t4, -138(t2)
                  sb           s9, 218(t2)
                  lbu          s5, -15(s0)
                  lb           s3, 159(t2)
                  lbu          a4, -41(t2)
                  sb           s0, 15(s0)
                  sb           s2, -12(s0)
                  lbu          s2, -46(t2)
                  sb           a3, -13(s0)
                  lh           a4, 42(t2)
                  lb           s8, 43(t2)
                  lw           a7, 4(s0)
                  lbu          s3, -9(s0)
                  sb           a0, -183(t2) #end load_store_instr_stream_1
                  lw           t6, -12(s0) #end load_store_instr_stream_0
                  la           sp, region_1+875 #start riscv_hazard_instr_stream_4
                  sraw         a1, a1, t0
                  lb           a7, 4(sp)
                  lh           s0, 1(sp)
                  csrrs        a1, 0x340, a1
                  sh           s0, 15(sp)
                  mulh         t0, a2, a1
                  lb           s0, 4(sp)
                  remu         t0, t0, t0
                  divw         a2, s0, s9
                  sllw         t0, s0, a2
                  ld           s0, 13(sp)
                  c.or         s0, a2
                  sraiw        s9, t0, 21
                  lhu          s0, 15(sp)
                  sb           s9, 4(sp)
                  lbu          a2, 2(sp)
                  lui          a1, 665706
                  lb           a7, 6(sp)
                  csrrc        a2, 0x340, s0
                  slt          a2, a2, t0
                  lw           s0, 5(sp)
                  srl          s0, s0, s9
                  lbu          a7, 14(sp)
                  addiw        s0, a1, 718
                  lb           s0, 4(sp)
                  csrrwi       a7, 0x340, 3
                  rem          a2, a7, t0
                  sb           a2, 6(sp)
                  lwu          s0, -11(sp)
                  lw           t0, 5(sp)
                  lbu          s9, -13(sp)
                  lb           t0, 12(sp)
                  sllw         t0, a2, t0
                  lb           s0, 9(sp)
                  lbu          s0, 6(sp)
                  .4byte 0x00100073 # ebreak
                  csrrci       t0, 0x340, 7
                  nop
                  lb           s9, -13(sp)
                  csrrwi       a7, 0x340, 22
                  lb           s0, 7(sp)
                  sb           a1, -2(sp)
                  fence.i
                  sltu         a7, t0, a7
                  lb           a7, -4(sp)
                  remu         a1, a7, t0
                  addi         s0, s0, 951
                  c.ebreak;c.nop;
                  lb           s9, -14(sp)
                  lbu          s0, 14(sp)
                  sb           t0, 6(sp)
                  sb           s0, -16(sp)
                  csrrsi       s9, 0x340, 0
                  sh           a2, 5(sp) #end riscv_hazard_instr_stream_4
                  la           s9, region_1+495 #start riscv_hazard_instr_stream_2
                  lb           a4, 60(s9)
                  c.addw       a4, a4
                  lbu          a2, -38(s9)
                  sh           t3, -61(s9)
                  srl          t1, t1, t3
                  lhu          a2, -1(s9)
                  addi         t3, a2, 527
                  div          a4, a2, a4
                  csrrs        t3, 0x340, t1
                  c.addi       a2, -1
                  csrrc        t1, 0x340, a2
                  lb           t1, -28(s9)
                  sb           t1, -56(s9)
                  csrrw        s3, 0x340, t3
                  lhu          a2, 31(s9)
                  mulhsu       a4, a2, t3
                  c.li         a2, -1
                  sb           a4, -50(s9)
                  lbu          a2, -37(s9)
                  csrrsi       a4, 0x340, 28
                  sb           t1, 63(s9)
                  xor          s11, t1, t1
                  c.sub        a2, a2
                  lb           t1, -20(s9)
                  lbu          s11, 46(s9)
                  c.slli       s11, 28
                  fence.i
                  remuw        a2, t1, s11
                  sb           t3, 38(s9)
                  divu         t3, a2, s3
                  lhu          s11, 43(s9)
                  lb           a4, 40(s9)
                  lb           t1, 60(s9)
                  lh           t1, -45(s9)
                  c.subw       a2, a4
                  sb           a4, 55(s9)
                  remw         s11, a2, s11
                  csrrwi       s3, 0x340, 16
                  sraiw        s11, t3, 22
                  sub          a2, s3, a4
                  lbu          a2, 48(s9)
                  sb           s3, -30(s9)
                  sub          a2, t3, t3
                  mul          a2, a4, s11
                  c.lui        s11, 4
                  lui          a2, 803172
                  lb           s11, 50(s9)
                  lh           s11, 7(s9)
                  .4byte 0x00100073 # ebreak
                  lw           a4, -11(s9)
                  addiw        t1, s3, -235
                  sllw         t3, s3, t3
                  lbu          t3, 18(s9)
                  sb           t3, 24(s9)
                  lui          s11, 19888
                  lbu          s3, -1(s9)
                  sb           a4, -63(s9) #end riscv_hazard_instr_stream_2
                  la           tp, region_1+639 #start riscv_hazard_instr_stream_3
                  lbu          t5, 50(tp)
                  lh           s10, -199(tp)
                  addiw        s10, a4, -447
                  add          a4, t5, s10
                  c.or         a4, a2
                  c.subw       s0, a4
                  c.sub        a2, s0
                  lb           a2, -468(tp)
                  c.mv         a2, t2
                  sb           a4, -298(tp)
                  rem          t5, t5, t5
                  addi         t2, t2, 1997
                  mulhu        a4, a4, a2
                  xor          s0, s10, s0
                  div          a2, s0, t2
                  c.nop
                  sh           a4, 23(tp)
                  sw           t2, 1193(tp)
                  .4byte 0x00100073 # ebreak
                  slti         s0, t5, -688
                  sraw         s0, a2, a2
                  lb           a2, 158(tp)
                  lb           a4, 340(tp)
                  addw         s10, s0, t5
                  csrrw        a2, 0x340, t2
                  sll          a2, a4, t5
                  sb           a4, 966(tp)
                  lbu          a2, 1266(tp)
                  nop
                  c.and        a2, a4
                  sd           s0, 665(tp)
                  sll          s0, s0, a4
                  csrrsi       a4, 0x340, 0
                  csrrsi       t5, 0x340, 0
                  csrrwi       a2, 0x340, 6
                  lbu          a4, -626(tp) #end riscv_hazard_instr_stream_3
sub_5_11:         jal          t1, 19f
0:                jal          ra, 15f
1:                jal          t1, 3f
2:                c.j          6f
3:                c.j          21f
4:                c.j          16f
5:                jal          t0, 9f
6:                jal          ra, 24f
7:                jal          t1, 4b
8:                jal          ra, 5b
9:                c.j          22f
10:               jal          ra, 1b
11:               jal          ra, 8b
12:               jal          t1, 25f
13:               c.j          11b
14:               jal          s1, 12b
15:               c.j          10b
16:               jal          t0, 13b
17:               jal          ra, 18f
18:               c.j          2b
19:               jal          a6, 20f
20:               c.j          0b
21:               c.j          7b
22:               jal          t1, 23f
23:               c.j          17b
24:               jal          ra, 14b
25:               addiw        t2, s5, 1538
                  la           s8, region_0+127 #start load_store_instr_stream_1
                  la           a1, region_0+769 #start load_store_instr_stream_2
                  la           t6, region_0+1311 #start load_store_instr_stream_0
                  sb           s1, 16(s8)
                  sh           a3, 15(t6)
                  sw           s8, -31(s8)
                  lbu          s1, 47(s8)
                  sb           zero, 2(t6)
                  sb           t5, -2(a1)
                  sb           tp, 39(s8)
                  sb           a1, -9(t6)
                  lb           tp, 16(a1)
                  lbu          t0, 13(t6)
                  lbu          s1, 8(s8)
                  lh           s5, -1(a1)
                  lb           sp, 7(s8)
                  lb           zero, 6(a1)
                  lb           ra, 8(t6)
                  lbu          s4, -14(s8)
                  sb           s6, -41(s8)
                  sb           s6, -2(s8) #end load_store_instr_stream_1
                  sw           a5, -1(a1) #end load_store_instr_stream_2
                  sb           t6, -10(t6) #end load_store_instr_stream_0
                  la           ra, region_1+746 #start load_store_instr_stream_4
                  la           a7, region_1+1789 #start load_store_instr_stream_1
                  lb           t1, 4(ra)
                  la           a1, region_1+1139 #start load_store_instr_stream_2
                  la           a2, region_1+1952 #start load_store_instr_stream_0
                  lb           s4, -880(a7)
                  sh           a4, -16(a2)
                  la           sp, region_1+627 #start load_store_instr_stream_3
                  sb           s1, 7(a1)
                  lbu          s8, 970(sp)
                  sb           tp, 0(a1)
                  lb           s11, -656(a7)
                  sb           s3, 1(ra)
                  sb           s2, 1072(sp)
                  lh           t3, 10(a2)
                  lb           t3, 61(a1)
                  sb           sp, -540(sp)
                  sw           s3, 2(ra)
                  lbu          t5, 5(a7)
                  lhu          a3, -10(ra)
                  lbu          s2, -1246(a7)
                  lbu          s6, -9(a2)
                  sw           a2, -14(ra)
                  sb           s6, -8(a2)
                  lb           s4, 1(ra)
                  lbu          t2, 618(sp)
                  lh           s6, 16(ra) #end load_store_instr_stream_4
                  lhu          zero, -16(a2)
                  sb           s3, 1048(sp)
                  lbu          s5, -52(a1)
                  lb           s10, 1(a2)
                  lbu          a6, -1762(a7)
                  sh           zero, 511(sp)
                  sb           s11, -38(a1)
                  lhu          s9, -9(a1)
                  lb           s9, 14(a2)
                  lb           s4, 1372(sp)
                  lbu          s9, 8(a1) #end load_store_instr_stream_2
                  lb           a4, 392(sp) #end load_store_instr_stream_3
                  sb           s3, -1236(a7) #end load_store_instr_stream_1
                  lb           s4, -11(a2)
                  lb           s5, -3(a2) #end load_store_instr_stream_0
                  la           gp, region_0+127 #start riscv_load_store_rand_instr_stream_1
                  mulhu        s8, tp, a1
                  lhu          t0, -11(gp)
                  c.subw       s1, a2
                  addiw        s6, s10, 1319
                  lb           zero, -5(gp)
                  sb           a5, 13(gp)
                  andi         s1, s6, -655
                  lhu          sp, -11(gp)
                  lhu          s8, -1(gp)
                  lbu          a7, 10(gp)
                  lhu          t5, 11(gp)
                  sb           t0, -14(gp)
                  fence
                  rem          s5, a3, s7
                  sb           a2, 6(gp)
                  lb           a2, -14(gp)
                  lh           t4, -15(gp)
                  lb           s0, 14(gp)
                  sb           s7, 16(gp)
                  lhu          t2, 13(gp)
                  lb           a4, -7(gp)
                  andi         a6, tp, 190
                  sh           t2, -3(gp)
                  sb           tp, -6(gp)
                  lb           s6, -1(gp)
                  srliw        t4, a2, 30
                  lb           t0, -2(gp)
                  sh           a6, -7(gp)
                  lb           s8, -16(gp)
                  lbu          s8, -14(gp)
                  xor          a1, s6, s11
                  sh           zero, -5(gp)
                  sb           s9, 8(gp)
                  lb           s11, -13(gp)
                  lw           s3, 9(gp)
                  remuw        s3, t3, t5
                  sb           a0, -9(gp)
                  lbu          s3, -8(gp) #end riscv_load_store_rand_instr_stream_1
                  la           s6, region_0+385 #start load_store_instr_stream_3
                  sh           a5, -63(s6)
                  la           s2, region_0+802 #start load_store_instr_stream_2
                  la           t5, region_0+57 #start load_store_instr_stream_1
                  lhu          a7, -220(s2)
                  lbu          ra, -14(t5)
                  la           s0, region_0+1908 #start load_store_instr_stream_0
                  la           gp, region_0+883 #start load_store_instr_stream_4
                  lb           s11, 9(s0)
                  lbu          a1, 740(s2)
                  lb           s8, 6(t5)
                  sb           a1, 177(s2)
                  lbu          a4, -164(gp)
                  lb           t0, 38(s6)
                  lh           t6, 6(s0)
                  lh           t1, 1064(s2)
                  lbu          a2, -139(s2)
                  lbu          t2, 0(t5)
                  lh           ra, 33(s6)
                  lb           a4, 46(s6)
                  lb           t1, -6(t5)
                  sb           tp, -732(s2)
                  lb           a2, 39(s0)
                  sb           s6, -9(s0)
                  lbu          s10, -57(s0)
                  sh           s3, -9(gp)
                  lbu          t1, -113(gp)
                  sb           t6, -53(s6)
                  lb           s3, -16(s6)
                  sh           zero, -22(s0)
                  lbu          a6, -3(s0)
                  lb           tp, -50(s6)
                  lb           t3, 392(s2) #end load_store_instr_stream_2
                  lbu          s1, -15(t5)
                  lbu          zero, 38(s6) #end load_store_instr_stream_3
                  lbu          zero, -36(gp)
                  lh           t3, 3(t5)
                  lbu          a1, -24(gp)
                  lb           t4, 0(s0)
                  sw           gp, -191(gp)
                  lwu          t6, -1(t5) #end load_store_instr_stream_1
                  lb           t6, -130(gp) #end load_store_instr_stream_4
                  lh           t6, -18(s0) #end load_store_instr_stream_0
sub_5_10:         jal          t1, 2f
0:                c.j          10f
1:                jal          t1, 0b
2:                jal          ra, 9f
3:                jal          a3, 8f
4:                c.j          3b
5:                c.j          4b
6:                jal          t1, 7f
7:                jal          ra, 1b
8:                c.j          6b
9:                c.j          5b
10:               srli         zero, sp, 7
                  la           sp, region_0+192 #start load_store_instr_stream_1
                  la           ra, region_1+405 #start load_store_instr_stream_0
                  lbu          zero, 368(ra)
                  sb           s10, 94(sp)
                  lh           s4, 747(ra)
                  lb           a3, 433(sp)
                  lhu          tp, -23(ra)
                  lb           s8, 452(ra)
                  lbu          s3, 851(sp)
                  lb           s9, 1131(ra)
                  lb           s11, 489(sp)
                  lb           s3, 227(ra)
                  lb           s2, 285(sp)
                  sb           s10, 948(ra)
                  lb           s4, 1415(sp)
                  lw           s6, -116(sp) #end load_store_instr_stream_1
                  lhu          s6, 49(ra) #end load_store_instr_stream_0
                  addi         s10, zero, -8 #init loop 0 counter
                  divu         ra, zero, a1
                  addi         t5, zero, 8 #init loop 0 limit
                  c.subw       a3, a0
sub_5_29_0_t:     c.li         t4, -1
                  addi         s10, s10, 8 #update loop 0 counter
                  bne          s10, t5, sub_5_29_0_t #branch for loop 0
                  c.subw       a4, a3
                  xor          a6, s7, t2
                  sltu         s1, a7, t4
                  c.beqz       s1, 7f
                  c.slli       t2, 18
                  .4byte 0x00100073 # ebreak
                  lui          a1, 187922
                  c.andi       a4, 27
7:                subw         s5, s10, s6
                  c.xor        s0, a0
                  sltu         t3, s11, t0
                  div          s6, s8, s8
                  sraiw        s6, s4, 14
                  c.add        t2, s3
                  c.slli       s1, 23
                  c.addw       a2, s0
                  div          tp, t4, a7
                  c.ebreak;c.nop;
                  sraw         s3, t2, s4
                  nop
                  bne          s1, s11, 26f
                  sra          s10, a3, s1
                  mulhsu       s5, a0, t0
                  srai         t5, a2, 6
                  c.addi4spn   s0, sp, 384
                  c.srli       s1, 9
                  lui          a1, 772569
26:               c.addi4spn   a4, sp, 688
                  bgeu         t3, ra, 37f
                  auipc        s4, 841151
                  xor          a6, s11, sp
                  addi         a3, tp, 164
                  slti         s5, t0, 160
                  bltu         a7, a5, 41f
                  c.nop
                  addw         s6, a2, a2
                  c.addi       a2, 6
                  csrrci       a1, 0x340, 0
37:               addiw        t4, t2, 891
                  sraw         t4, s8, s9
                  sltiu        ra, a1, -1130
                  srlw         gp, gp, t0
41:               addi         s4, s9, 1602
                  remu         t5, s7, a6
                  c.and        s0, a0
                  c.addw       s0, a4
                  c.addi4spn   a4, sp, 64
                  csrrwi       gp, 0x340, 19
                  c.mv         t6, s0
                  mulhu        t1, a3, s7
                  c.beqz       a3, 51f
                  nop
51:               srlw         t6, zero, a0
                  rem          a3, a5, a0
                  c.addi       a3, 7
                  csrrs        ra, 0x340, zero
                  mulh         s6, t5, s3
                  sllw         t5, s1, s7
                  remw         s0, s4, a4
                  mulhsu       t1, ra, a3
                  sll          s1, s1, s0
                  slliw        t1, a0, 21
sub_5_8:          jal          t1, 5f
0:                jal          ra, 11f
1:                jal          ra, 19f
2:                c.j          13f
3:                c.j          14f
4:                c.j          8f
5:                jal          ra, 6f
6:                c.j          9f
7:                c.j          1b
8:                c.j          7b
9:                c.j          0b
10:               jal          gp, 2b
11:               c.j          3b
12:               jal          a2, 10b
13:               c.j          20f
14:               c.j          16f
15:               jal          a4, 12b
16:               c.j          18f
17:               jal          ra, 4b
18:               c.j          17b
19:               c.j          15b
20:               sltiu        t6, t0, 2022
                  slliw        t4, s1, 17
                  csrrci       a7, 0x340, 0
                  bltu         s10, t2, 65f
                  c.ebreak;c.nop;
65:               csrrsi       t6, 0x340, 1
                  ori          s3, a4, -1587
                  c.sub        a2, s0
                  bge          s3, sp, 73f
                  srlw         s0, t5, s0
                  csrrci       s2, 0x340, 0
                  bltu         a2, sp, 81f
                  sll          s0, s10, ra
73:               slliw        t3, t4, 19
                  csrrci       s10, 0x340, 17
                  slliw        s11, gp, 30
                  mulhsu       s9, s5, a3
                  c.add        s9, a5
                  fence
                  divuw        ra, s10, t5
                  addw         t4, a1, s6
81:               divu         s11, s7, t3
                  ori          t4, s4, -243
                  fence.i
                  c.addi16sp   sp, -16
                  and          t3, t0, a6
                  c.xor        s1, a3
                  bgeu         zero, s0, 107f
                  andi         a2, s6, -50
                  rem          t5, a4, s1
                  mulhu        ra, zero, tp
                  xor          s3, tp, tp
                  c.addi       ra, -1
                  c.sub        a1, s0
                  auipc        s6, 398124
                  csrrwi       s4, 0x340, 28
                  beq          tp, a6, 100f
                  csrrc        a1, 0x340, s3
                  c.sub        a4, s0
                  csrrs        s2, 0x340, s6
100:              c.addi16sp   sp, 320
                  remuw        a1, a1, a4
                  addi         s5, a7, -114
                  c.li         a6, -1
                  srli         t4, a3, 43
                  srl          s11, s8, s0
                  csrrc        s2, 0x340, a7
107:              c.addiw      a1, 2
                  c.nop
                  rem          t3, t0, a6
                  c.addiw      t6, -1
                  c.andi       s0, -1
                  mul          sp, zero, a3
                  c.andi       s1, 1
                  mulhu        t5, s0, s3
                  sllw         zero, s10, a3
                  c.bnez       a3, 135f
                  or           zero, s6, t0
                  c.lui        s11, 1
                  remw         zero, t1, ra
                  xori         ra, a0, -1815
                  slliw        a6, s3, 19
                  fence
                  c.li         s4, -1
                  mulhu        t5, a6, ra
                  mulhsu       gp, a1, s8
                  divu         tp, a3, a0
                  c.add        a1, s9
                  sll          s9, a1, a2
                  sraw         a1, a2, t0
                  sllw         s11, s7, s10
                  divu         t6, s4, t1
                  div          t0, s0, s11
                  xori         s10, a4, 1779
                  csrrw        a6, 0x340, s3
135:              sltu         s4, a5, a3
                  mulh         gp, t2, s3
                  beq          s2, s8, 139f
                  c.subw       a2, a4
139:              xori         a3, t3, 40
                  c.addi16sp   sp, 32
                  auipc        a4, 974701
                  slliw        t2, s2, 7
                  csrrci       t1, 0x340, 1
                  c.bnez       a4, 157f
                  c.ebreak;c.nop;
                  sraw         s8, gp, ra
                  remu         s8, s2, s4
                  c.srai       a4, 26
                  fence
                  remuw        t0, s7, ra
                  andi         s1, a5, -962
                  addw         s2, s0, s0
                  rem          t2, s6, s1
                  ori          a1, s11, -270
                  or           t5, s1, s7
                  csrrw        zero, 0x340, t6
157:              or           s9, s10, t6
                  c.nop
                  remu         ra, a5, s5
                  c.addi       a1, 18
                  andi         t1, s3, 1798
                  c.addi       s1, 31
                  slt          t0, s0, s2
                  .4byte 0x00100073 # ebreak
                  ori          t6, a7, -1861
                  c.addw       a4, a3
                  and          a3, s11, gp
                  c.addi4spn   s1, sp, 576
                  c.addiw      gp, -1
                  sll          t5, t3, a5
                  mulw         s4, a3, s11
                  c.bnez       a4, 185f
                  sraiw        tp, s10, 4
                  sllw         s8, s1, s10
                  c.add        t2, t3
                  beq          t2, s7, 178f
                  c.li         t2, -1
178:              sub          s2, s1, s8
                  addw         t6, tp, t4
                  c.li         sp, -1
                  c.nop
                  rem          t4, ra, t0
                  mulhu        tp, s4, s2
                  divw         t4, s6, s0
185:              lui          a4, 361880
                  nop
                  csrrwi       t4, 0x340, 29
                  beq          t2, sp, 197f
                  c.addi16sp   sp, -16
                  addw         zero, s4, a1
                  c.addi       t0, 28
                  c.addi16sp   sp, 352
                  bgeu         t2, s4, 212f
                  c.srai       s1, 26
                  srai         s2, s3, 38
                  c.bnez       a4, 211f
197:              c.addi16sp   sp, 320
                  div          s11, s11, a6
                  c.addi       a3, 9
                  sraiw        zero, s11, 14
                  mulhsu       s3, s3, s3
                  c.mv         gp, s4
                  c.addi       a7, -1
                  c.srli       s0, 5
                  c.srai       s1, 23
                  srliw        sp, t3, 1
                  bgeu         t6, sp, 223f
                  bgeu         a0, s1, 219f
                  sllw         sp, sp, a3
                  ori          s2, s1, -1614
211:              or           s10, s9, a4
212:              mulhu        a7, a5, a2
                  c.sub        a1, a2
                  bgeu         s2, t4, 233f
                  srl          s5, tp, s0
                  addw         s3, a2, a5
                  subw         a2, a5, s2
                  c.ebreak;c.nop;
219:              sltu         gp, t2, ra
                  fence
                  c.or         a4, a4
                  srlw         t4, t0, tp
223:              nop
                  remw         s1, s8, a4
                  c.add        t5, a7
                  sraw         a2, s5, a3
                  xor          t2, a1, t1
                  sraw         t3, s0, a5
                  c.addw       a1, a2
                  bne          s8, s10, 231f
231:              divu         t2, s9, sp
                  addiw        s1, ra, 766
233:              addw         zero, a1, a7
                  c.addi4spn   a3, sp, 992
                  c.xor        a2, a4
                  mulw         s8, a0, tp
                  divu         t3, a1, s9
                  sllw         a6, zero, s11
                  auipc        ra, 781000
                  srli         a3, gp, 4
                  c.bnez       a3, 259f
                  addiw        s3, s3, 1832
                  slt          s11, s0, tp
                  sltiu        t2, s2, 575
                  addi         a6, s3, -991
                  sraw         t1, s0, ra
                  slt          a1, sp, s2
                  fence.i
                  c.mv         s8, a3
                  fence
                  slti         a4, t3, -719
                  c.bnez       s0, 264f
                  divw         ra, a6, t6
                  or           s5, s7, a6
                  srli         a6, s2, 17
                  c.xor        a1, s1
                  sltiu        tp, s8, -907
                  srai         s2, t3, 7
259:              divuw        sp, s5, a6
                  .4byte 0x00100073 # ebreak
                  c.addi       a7, 26
                  div          s9, tp, s4
                  and          a3, tp, a1
264:              remw         zero, zero, t1
                  c.subw       s1, a3
                  divuw        sp, s2, s3
                  sraiw        sp, s11, 23
                  csrrs        t6, 0x340, s5
                  c.sub        s0, a4
                  c.slli       a7, 14
                  remu         s0, sp, t3
                  andi         tp, a1, -2029
                  mulhu        s8, s2, a6
                  bne          s0, t1, 288f
                  c.ebreak;c.nop;
                  divw         t0, ra, s3
                  c.bnez       a3, 282f
                  andi         zero, sp, 1134
                  andi         ra, s1, 109
                  bgeu         a5, s2, 296f
                  lui          a2, 246928
282:              auipc        s9, 30386
                  csrrc        s2, 0x340, t3
                  c.li         s8, -1
                  c.addi       a1, -1
                  srliw        s1, s3, 7
                  sltu         a3, a1, s1
288:              divu         t0, t5, s11
                  rem          sp, s1, tp
                  bgeu         s2, s2, 295f
                  srl          s3, a1, s8
                  beq          a1, a1, 293f
293:              slt          gp, t6, s10
                  divuw        s4, s4, s2
295:              c.beqz       s0, 296f
296:              add          s2, a1, s2
                  c.slli       a3, 1
                  remu         a6, s0, a5
                  sub          tp, t3, s7
                  fence
                  c.addi4spn   s0, sp, 528
                  c.addi       gp, -1
                  bne          a1, t5, 322f
                  sra          t4, a3, s8
                  or           a4, sp, t1
                  divu         a4, tp, a2
                  srai         s3, s8, 59
                  addiw        t0, t6, -740
                  addiw        s1, a5, -1248
                  c.andi       s1, -1
                  csrrci       a1, 0x340, 8
                  lui          zero, 822781
                  srliw        a7, zero, 15
                  sraiw        s6, zero, 4
                  c.addw       a2, a3
                  remuw        a2, a2, t6
                  c.beqz       a3, 319f
                  slt          gp, t6, t4
319:              c.andi       a3, -1
                  sll          tp, ra, t1
                  sraw         s0, t6, a5
322:              bge          t6, tp, 337f
                  c.andi       a4, -1
                  c.srai       s1, 10
                  c.addi       t4, 6
                  srl          t1, t2, sp
                  csrrc        t4, 0x340, t6
                  srlw         t3, t4, s10
                  c.and        a4, a2
                  mul          t0, t5, s0
                  beq          s1, s6, 336f
                  and          s5, t3, s3
                  csrrsi       a4, 0x340, 2
                  c.addw       a3, a5
                  slt          sp, t3, a4
336:              slt          s0, a5, a1
337:              mulhu        a2, s8, tp
                  sltiu        s5, s11, -1396
                  srai         t0, a7, 56
                  slliw        s4, a5, 31
                  srl          a3, a0, s10
                  c.subw       a4, a4
                  sll          t1, s11, t4
                  bltu         zero, s9, 351f
                  divuw        s9, t6, a5
                  c.srli       a3, 11
                  srli         s5, t6, 16
                  srli         s1, s9, 16
                  slti         t4, a7, -1486
                  or           a4, s7, a7
351:              mul          s0, a4, s2
                  c.and        a2, s0
                  sraiw        t5, t5, 13
                  c.addw       a4, s1
                  addiw        t0, gp, -2021
                  c.andi       a2, 18
                  srai         s5, t0, 18
                  csrrsi       s3, 0x340, 5
                  c.lui        s4, 10
                  c.addi4spn   s1, sp, 464
                  csrrs        ra, 0x340, t5
                  sraw         s8, s1, a3
                  and          t5, sp, t4
                  csrrsi       s4, 0x340, 0
                  csrrci       tp, 0x340, 26
                  blt          a4, s5, 375f
                  sraw         t6, a1, t3
                  srai         t1, a7, 45
                  srli         s9, s4, 58
                  slli         s1, s8, 36
                  slt          a2, s7, a4
                  lui          ra, 746294
                  subw         a7, t2, t0
                  subw         s1, t6, a4
375:              sltiu        a7, a3, 785
                  srl          s1, gp, a2
                  csrrc        s10, 0x340, s10
                  c.srai       s1, 18
                  c.addi16sp   sp, -16
                  c.addiw      t3, 15
                  c.srai       s0, 6
                  csrrci       t6, 0x340, 0
                  c.addi4spn   a2, sp, 160
                  slt          a3, a1, s6
                  c.lui        s11, 10
                  c.sub        a3, s0
                  c.sub        a2, a5
                  lui          t2, 398297
                  c.xor        a2, a4
                  c.addw       s0, s1
                  fence.i
                  remw         s5, t2, a3
                  andi         a1, t3, 2015
                  c.addi       a1, 12
                  csrrw        a6, 0x340, tp
                  c.addiw      s2, 21
                  c.addi4spn   a4, sp, 176
                  c.beqz       a3, 403f
                  srai         s2, gp, 32
                  csrrw        s4, 0x340, sp
                  slt          s2, sp, s3
                  srli         a1, a0, 48
403:              beq          s4, s9, 422f
                  srlw         t3, t5, s9
                  sllw         t5, tp, t1
                  c.or         s0, a4
                  csrrw        s2, 0x340, s4
                  slli         t1, s3, 0
                  xori         s10, s8, 1004
                  c.xor        s0, a1
                  div          t4, t3, tp
                  c.slli       s2, 10
                  srliw        tp, s4, 19
                  c.nop
                  remuw        tp, t2, t1
                  slli         sp, tp, 3
                  srl          s9, t4, s8
                  lui          s1, 546832
                  mul          t2, a4, s2
                  csrrsi       zero, 0x340, 6
                  slliw        s6, sp, 1
422:              remw         a6, tp, s8
                  mulhu        a6, tp, s9
                  slti         sp, a3, -1574
                  .4byte 0x00100073 # ebreak
                  rem          s8, s4, t0
                  csrrci       t1, 0x340, 0
                  auipc        s11, 928746
                  rem          ra, t0, a1
                  c.xor        s1, a5
                  auipc        s9, 1047359
                  divw         t4, t3, t0
                  mulw         t4, t1, t6
                  or           s10, zero, t1
                  csrrci       s11, 0x340, 0
                  c.addw       s0, a2
                  xori         t4, t6, -536
                  xori         t3, t6, 2026
                  c.lui        a1, 28
                  csrrc        t0, 0x340, t1
                  add          gp, t2, a6
                  divu         s6, a7, a7
                  sll          s4, tp, t0
                  div          s6, gp, s3
                  addiw        t4, s4, 120
                  blt          a4, gp, 459f
                  bgeu         s11, tp, 461f
                  c.sub        s0, s1
                  c.nop
                  ori          t5, t4, -583
                  c.mv         gp, s5
                  csrrc        t0, 0x340, s10
                  beq          sp, s7, 465f
                  remuw        s11, t5, a4
                  divw         s6, zero, a7
                  c.slli       a6, 20
                  c.and        a2, a0
                  srlw         s6, a2, a4
459:              csrrwi       s8, 0x340, 21
                  c.bnez       a4, 476f
461:              srli         a4, t5, 52
                  c.beqz       a1, 464f
                  srli         a3, zero, 28
464:              c.addi4spn   s1, sp, 1008
465:              divu         ra, s0, s7
                  mul          s11, s5, s8
                  mulw         s4, a4, a2
                  c.addiw      a4, 2
                  xori         t6, a7, -1167
                  mulw         t1, a5, a4
                  c.mv         s0, a2
                  bgeu         a1, sp, 476f
                  mulhsu       a1, a2, gp
                  sraiw        a2, gp, 7
                  c.andi       s0, -1
476:              sll          t1, s2, ra
                  csrrwi       a2, 0x340, 25
                  .4byte 0x00100073 # ebreak
                  xor          s8, s11, a2
                  c.add        a3, s8
                  sub          a4, t2, t5
                  sra          t5, s8, s9
                  slli         t3, a2, 11
                  sllw         s4, s1, gp
                  sltu         s10, zero, a1
                  csrrs        gp, 0x340, s0
                  c.andi       a1, -1
                  auipc        a6, 116854
                  divu         a3, a5, t6
                  and          t3, t5, a3
                  sltu         s1, t3, gp
                  bltu         ra, tp, 510f
                  or           t0, t2, t3
                  slti         t1, t2, 793
                  sub          ra, t6, t1
                  c.srai       a3, 2
                  nop
                  fence
                  divuw        t1, s2, t3
                  sllw         a1, a6, a3
                  divuw        t4, t4, a3
                  bge          t5, sp, 518f
                  c.sub        a3, s1
                  bne          s11, s10, 506f
                  c.xor        a3, a3
506:              c.beqz       a1, 526f
                  subw         s9, a3, s5
                  fence
                  c.beqz       a1, 522f
510:              sltiu        a3, t5, 1818
                  c.addi4spn   s1, sp, 336
                  slliw        a3, s4, 28
                  bne          s6, s2, 532f
                  srlw         s6, ra, s7
                  srlw         s2, t6, s1
                  csrrsi       t6, 0x340, 0
                  c.beqz       s1, 528f
518:              c.andi       a1, -1
                  c.andi       a4, -1
                  remu         t5, s11, s6
                  fence.i
522:              mulhsu       t2, t5, s11
                  divu         s4, a3, a6
                  sraiw        t3, a5, 17
                  csrrw        a2, 0x340, t0
526:              csrrci       t3, 0x340, 9
                  c.beqz       a3, 528f
528:              remw         sp, t1, a2
                  c.srli       s1, 28
                  divuw        a3, s7, sp
                  bltu         s8, s0, 536f
532:              csrrw        s4, 0x340, s1
                  c.addi16sp   sp, -16
                  sltiu        s10, s5, 1282
                  c.addi16sp   sp, -16
536:              c.sub        a3, s1
                  xor          s11, s9, s1
                  bge          t0, s6, 548f
                  csrrwi       a4, 0x340, 31
                  srl          s11, t5, t1
                  subw         s0, s6, a7
                  add          t1, s3, a0
                  c.srai       s1, 4
                  remw         s6, s10, s7
                  srl          s9, a2, a4
                  c.or         a2, a1
                  csrrc        s4, 0x340, a3
548:              c.beqz       a1, 557f
                  sraiw        t5, t6, 11
                  c.slli       a4, 10
                  c.xor        a1, a1
                  c.addw       a1, a0
                  sraiw        tp, s5, 30
                  slti         t4, s5, 876
                  slt          sp, s5, tp
                  remuw        a4, s4, s10
557:              c.addi4spn   s0, sp, 656
                  c.lui        t4, 24
                  .4byte 0x00100073 # ebreak
                  divw         tp, s8, s1
                  srl          t4, s2, t3
                  srlw         t5, t4, s5
                  sub          s8, t5, t6
                  divuw        s1, s0, ra
                  csrrc        s11, 0x340, t4
                  c.slli       s11, 3
                  c.ebreak;c.nop;
                  c.add        s2, s11
                  sra          t5, s5, t0
                  srlw         t4, a4, ra
sub_5_7:          jal          t1, 6f
0:                jal          ra, 3f
1:                jal          ra, 4f
2:                c.j          1b
3:                jal          ra, 9f
4:                jal          ra, 7f
5:                c.j          8f
6:                c.j          5b
7:                jal          ra, 10f
8:                c.j          0b
9:                c.j          2b
10:               srliw        a3, t5, 22
                  sltu         ra, a5, a1
                  slt          s8, a6, s6
                  mulhsu       s10, s11, t4
                  c.ebreak;c.nop;
                  or           gp, s0, s8
                  csrrs        t0, 0x340, s11
                  c.srai       s0, 2
                  c.slli       a2, 16
                  xori         zero, t4, -1825
                  addi         s1, t4, 1561
                  divuw        a7, s5, s3
                  c.srli       s0, 14
                  c.and        a4, a5
                  ori          tp, a6, 1631
                  c.ebreak;c.nop;
                  c.srai       s1, 11
                  remw         t5, tp, t1
                  c.slli       t0, 1
                  add          t5, s0, sp
                  srai         a2, s3, 7
                  srai         s10, a3, 29
                  sltu         s5, s8, s8
                  or           t5, t4, t3
                  and          s6, t5, a5
                  .4byte 0x00100073 # ebreak
                  sraw         s6, s6, t6
                  add          s1, s2, a1
                  rem          s3, s5, t5
                  slti         s8, s2, 120
                  c.bnez       a4, 602f
                  c.lui        s5, 28
602:              fence
                  c.addi16sp   sp, -16
                  sra          sp, a5, a3
                  c.srli       s0, 25
                  c.srai       a1, 23
                  c.nop
                  sltiu        s1, s2, 262
                  mul          s10, s10, zero
                  c.sub        a3, a5
                  nop
                  addiw        t6, s5, 1195
                  sraiw        ra, s9, 5
                  remw         s2, a4, t3
                  mul          s5, t4, sp
                  sltiu        s0, a0, 437
                  slt          zero, s5, s3
                  divw         a2, s7, t3
                  c.lui        a6, 19
                  addi         s1, a7, 526
                  andi         zero, s1, 648
                  mulhsu       s11, a5, t0
                  fence.i
                  c.mv         a6, a0
                  c.or         a4, a5
                  divu         s10, a3, t2
                  sllw         s6, ra, s3
                  xor          s10, ra, s10
                  sll          t6, ra, t5
                  csrrc        t5, 0x340, s3
                  xori         t3, s2, 1485
                  c.addi       t4, -1
                  csrrwi       t1, 0x340, 4
                  c.li         s5, 30
                  mul          a1, t4, s11
                  srli         a3, s9, 25
                  csrrc        a3, 0x340, s7
                  slliw        t0, t2, 6
                  c.addi16sp   sp, 80
                  and          s1, a2, t1
                  slliw        gp, ra, 20
                  auipc        s11, 372662
                  addiw        s6, a5, -146
                  csrrc        t2, 0x340, a3
                  addw         a6, s4, s2
                  sraw         a3, s11, t2
                  c.subw       a4, a4
                  slliw        s3, s8, 5
                  and          s6, ra, t0
                  remuw        s8, s5, a5
                  srlw         s6, t2, s10
                  c.nop
                  slliw        a6, t3, 16
                  subw         t6, s6, s6
                  mul          t6, ra, s7
                  slt          a6, a0, s11
                  mulhsu       s3, s4, sp
                  c.srli       s0, 6
                  srai         t1, t6, 48
                  nop
                  mulw         a3, s7, s9
                  srl          zero, t5, s4
                  c.li         s10, -1
sub_5_12:         jal          t1, 15f
0:                jal          a2, 16f
1:                jal          ra, 9f
2:                jal          ra, 6f
3:                c.j          5f
4:                c.j          13f
5:                jal          ra, 8f
6:                jal          ra, 1b
7:                jal          t1, 11f
8:                jal          t1, 0b
9:                jal          sp, 3b
10:               c.j          4b
11:               c.j          14f
12:               c.j          7b
13:               c.j          12b
14:               jal          ra, 2b
15:               jal          ra, 10b
16:               c.li         s10, 30
                  c.li         s8, 28
                  remuw        a3, tp, tp
                  slli         a2, gp, 5
                  blt          a2, tp, 668f
668:              sraw         tp, t6, s3
                  c.xor        s1, s0
                  beq          a7, zero, 675f
                  c.ebreak;c.nop;
                  subw         zero, s9, a4
                  bne          a3, a7, 683f
                  nop
675:              remuw        ra, tp, a1
                  slti         t1, s4, -1527
                  c.addiw      sp, 10
                  andi         gp, a0, 479
                  c.addw       s1, s1
                  remu         s5, t2, t2
                  c.bnez       s0, 682f
682:              srlw         a6, t4, a3
683:              sraiw        s5, s6, 18
                  rem          a2, s10, s7
                  c.addi       s8, -1
                  csrrci       a2, 0x340, 28
                  add          t2, a2, t4
                  lui          tp, 439887
                  sll          s10, sp, t1
                  c.andi       s1, -1
                  srai         a1, s11, 37
                  sll          s5, s4, t0
                  c.and        a3, s0
                  addw         t5, a4, a1
                  and          s4, s3, s10
                  add          a7, a4, t4
                  nop
                  c.andi       a3, -1
                  divu         a3, a1, t3
                  c.addi       t5, 11
                  and          s2, tp, a0
                  bne          s0, s5, 718f
                  c.slli       s4, 29
                  c.and        a1, a3
                  c.addi       s6, 26
                  srai         sp, s4, 26
                  srliw        s5, s1, 15
                  c.lui        t0, 18
                  andi         a1, s8, 1541
                  sra          s1, a5, s9
                  divuw        t0, s3, s6
                  c.xor        a3, a2
                  auipc        s10, 256694
                  sub          t1, s11, sp
                  beq          s4, s8, 733f
                  sllw         s6, s9, s1
                  remuw        ra, a3, a6
718:              c.srai       a1, 4
                  c.and        a4, a2
                  c.srli       a3, 28
                  srli         t4, s5, 0
                  c.addi16sp   sp, -16
                  and          t0, ra, t4
                  xor          a1, s1, s10
                  slt          t2, a5, s5
                  c.or         a4, a0
                  mulw         s2, a7, s0
                  ori          s2, a4, -1355
                  divw         t5, s5, a0
                  slt          a3, t5, t4
                  c.xor        s0, s0
                  addw         s4, a7, t0
733:              divw         s4, t4, t6
                  c.addiw      ra, -1
                  slli         a3, s7, 28
                  c.srli       s0, 7
                  slt          tp, s10, t4
                  remw         s4, ra, a3
                  sraiw        s3, s6, 26
                  csrrc        sp, 0x340, s8
                  c.slli       s9, 2
                  divuw        s10, a2, s10
                  or           s9, t0, s8
                  sltiu        s3, s11, -201
                  c.slli       s11, 16
                  remuw        a4, a3, s0
                  beq          a5, a7, 761f
                  bge          t2, t1, 757f
                  c.xor        a4, a1
                  sraw         t0, a1, s7
                  slti         t5, a3, 1202
                  c.li         t4, -1
                  bne          s7, a7, 758f
                  sltiu        t3, t3, -1241
                  sraiw        s0, zero, 14
                  and          s9, tp, s6
757:              c.ebreak;c.nop;
758:              sllw         s9, s6, s1
                  c.srai       a4, 23
                  addw         t1, t6, t3
761:              auipc        t4, 1031339
                  c.bnez       a1, 771f
                  c.add        s0, a7
                  slliw        a1, t2, 18
                  sra          gp, s5, t0
                  c.li         s3, -1
                  c.add        t5, t3
                  .4byte 0x00100073 # ebreak
                  beq          a5, s10, 789f
                  srliw        a4, s6, 29
771:              blt          s6, a1, 782f
                  subw         gp, tp, a3
                  slti         s1, s7, -1104
                  sltu         t2, s7, s8
                  nop
                  c.xor        a4, a0
                  c.andi       a3, 5
                  div          s0, s3, a1
                  remw         s5, s4, t2
                  beq          s0, zero, 781f
781:              c.subw       a2, a2
782:              csrrci       s0, 0x340, 0
                  c.andi       s1, -1
                  remuw        a2, t2, s1
                  sllw         t6, a0, a3
                  sllw         t0, s11, t4
                  c.and        a1, a3
                  rem          a1, s8, s4
789:              c.addw       a2, s1
                  c.addi16sp   sp, -16
                  c.addiw      a3, -1
                  csrrsi       s2, 0x340, 2
                  rem          s6, s4, sp
                  .4byte 0x00100073 # ebreak
                  addiw        s2, t2, 1735
                  xor          sp, s11, ra
                  remu         t6, a4, s2
                  c.nop
                  remuw        s9, t0, gp
                  srliw        ra, a6, 24
                  auipc        t1, 473374
                  sraiw        a6, a2, 30
                  slliw        s8, t6, 12
                  sraiw        s9, t3, 30
                  srai         s1, s1, 51
                  mulhsu       s5, s10, s3
                  c.add        s2, a4
                  csrrs        s4, 0x340, a4
                  rem          a3, ra, s1
                  c.mv         s9, a6
                  remw         s8, a2, a7
                  bge          t1, s3, 813f
813:              divu         s11, a5, a5
                  mulw         s1, s3, a6
                  c.slli       t1, 14
                  .4byte 0x00100073 # ebreak
                  csrrw        a4, 0x340, s11
                  or           t0, t5, a3
                  srai         t3, s2, 29
                  nop
                  nop
                  blt          t0, gp, 832f
                  lui          s2, 353942
                  bgeu         s1, t6, 828f
                  srli         t0, s3, 16
                  c.mv         a6, s3
                  c.nop
828:              bge          gp, t0, 840f
                  div          a4, a3, s4
                  c.li         t6, -1
                  c.and        a4, a4
832:              c.addi16sp   sp, -16
                  c.slli       tp, 25
                  sltiu        tp, t0, 282
                  c.or         s0, a4
                  srai         t4, a4, 55
                  c.add        a3, s9
                  fence
                  divuw        s8, s11, a1
840:              rem          a2, t2, s3
                  addw         t5, zero, t3
                  slliw        s11, gp, 8
                  sub          tp, s10, ra
                  c.ebreak;c.nop;
                  sltu         s9, s0, t5
                  lui          s5, 898064
                  srai         t2, ra, 2
                  srai         zero, t2, 63
                  c.beqz       a2, 854f
                  c.ebreak;c.nop;
                  mul          t5, t3, zero
                  c.sub        s0, s0
                  c.addiw      a4, -1
854:              addw         s10, t3, s9
                  c.xor        s1, a2
                  sltiu        s4, s4, 604
                  beq          s7, a4, 876f
                  csrrs        s10, 0x340, s11
                  divu         s10, s0, t6
                  c.srli       a3, 2
                  div          s6, t5, s8
                  and          s0, sp, a7
                  fence.i
                  remuw        t4, a4, s9
                  bne          s10, s7, 870f
                  sllw         t4, t3, s0
                  c.li         a2, 13
                  c.bnez       s0, 873f
                  c.srai       a2, 31
870:              blt          a5, tp, 889f
                  slliw        s2, s2, 27
                  c.addiw      t6, -1
873:              lui          s2, 454612
                  c.bnez       a3, 876f
                  srliw        s3, sp, 28
876:              c.bnez       s0, 891f
                  mulh         a2, t4, a3
                  c.srli       a4, 3
                  csrrci       s0, 0x340, 4
                  mulw         s10, s9, ra
                  c.addi16sp   sp, 192
                  lui          tp, 613227
                  srlw         s3, tp, t4
                  auipc        t0, 1009291
                  add          s11, t2, t4
                  fence
                  bgeu         s4, s1, 889f
                  beq          t5, s1, 901f
889:              ori          a2, t5, 177
                  csrrc        a6, 0x340, a3
891:              bge          s8, s5, 901f
                  sltu         s1, a5, s0
                  divw         t2, s9, tp
                  c.srai       a2, 8
                  sraw         s4, a2, a5
                  addiw        t3, a4, 83
                  ori          a2, t3, -1716
                  srl          t2, t6, s3
                  sra          t1, t2, s3
                  lui          t2, 457714
901:              c.srai       a2, 7
                  fence.i
                  csrrsi       s9, 0x340, 5
                  c.xor        a1, s0
                  .4byte 0x00100073 # ebreak
                  beq          t1, s7, 908f
                  c.slli       a4, 6
908:              addiw        t4, s1, 707
                  c.xor        s1, s0
                  csrrwi       s0, 0x340, 5
                  add          tp, gp, sp
                  c.addi4spn   a3, sp, 224
                  fence.i
                  fence.i
                  c.slli       t2, 29
                  c.addi       s8, -1
                  mulhu        t2, t2, sp
                  subw         s1, t6, s11
                  mulhsu       sp, t6, sp
                  csrrs        s10, 0x340, s8
                  addiw        s8, a3, -917
                  remw         t2, s10, s9
                  bge          s9, s0, 939f
                  c.nop
                  bge          s1, a2, 938f
                  ori          s1, t2, -356
                  slli         t5, s9, 36
                  and          tp, s8, s5
                  c.mv         s5, t1
                  c.addi4spn   s0, sp, 544
                  addi         t1, a4, 1176
                  lui          a3, 281079
                  la           sp, region_0+1351 #start riscv_load_store_rand_instr_stream_5
                  c.ebreak;c.nop;
                  lbu          a4, -405(sp)
                  lhu          a7, -1195(sp)
                  lw           s1, -1067(sp)
                  sraw         t0, t6, tp
                  lb           a6, 69(sp)
                  c.andi       a2, -1
                  sh           a4, -281(sp)
                  and          a1, s11, a7
                  c.xor        a2, a3
                  c.addi       a4, 16
                  lbu          a2, 74(sp)
                  lb           a4, -700(sp)
                  c.addiw      s8, 11
                  srl          gp, s2, t5
                  csrrc        t2, 0x340, a0
                  mulw         gp, s2, a1
                  c.li         a7, -1
                  addi         s5, s0, -228
                  lbu          s3, 128(sp)
                  or           t6, t6, a5
                  c.srai       s1, 1
                  andi         t4, a1, -196
                  mulw         zero, t1, t5
                  c.srai       a3, 6
                  remu         a4, zero, s7
                  lb           s11, 430(sp)
                  xori         s1, s10, -2047
                  c.nop
                  csrrw        t4, 0x340, a5
                  div          s4, a3, s4
                  mulw         a2, a1, sp
                  lh           s1, 383(sp)
                  lbu          a6, -118(sp)
                  sltu         zero, a2, t1
                  lb           t1, -638(sp)
                  sw           a1, -1083(sp)
                  andi         a1, a7, 2017
                  lhu          s8, -73(sp)
                  sb           s4, -264(sp)
                  or           ra, s11, a3
                  lb           a7, -188(sp)
                  sb           tp, -194(sp) #end riscv_load_store_rand_instr_stream_5
                  c.li         a7, -1
                  xor          s6, s11, s11
                  sltiu        tp, a0, 683
                  sltiu        a1, t1, -1897
                  sub          s4, sp, t2
938:              fence.i
939:              c.add        t4, s2
                  div          s0, t1, a3
                  xor          a3, s8, tp
                  addw         tp, s5, s2
                  srlw         s6, s9, a7
                  c.addw       s0, a3
                  c.addi       ra, 27
                  csrrc        t1, 0x340, s3
                  slt          t5, s4, a3
                  sllw         s0, s2, gp
                  srlw         s10, t2, a3
                  addi         s9, s3, 662
                  mulw         a3, sp, t2
                  c.addi16sp   sp, 240
                  xori         s9, t0, 1370
                  srliw        s10, a4, 11
                  slliw        tp, s2, 22
                  c.addw       a3, a3
                  mul          a3, t2, a0
                  beq          a7, t2, 977f
                  div          a7, gp, t2
                  sllw         t1, t1, s10
                  srli         t6, t4, 39
                  c.addi4spn   a1, sp, 288
                  bltu         s1, s1, 964f
964:              csrrsi       t2, 0x340, 3
                  and          zero, a3, s10
                  c.sub        a2, a2
                  sltu         a7, ra, gp
                  csrrs        s11, 0x340, a5
                  csrrc        s1, 0x340, gp
                  blt          s7, a2, 972f
                  c.bnez       a2, 978f
972:              addi         ra, t1, -1765
                  remuw        t0, a3, a3
                  blt          zero, zero, 993f
                  srliw        s9, sp, 9
                  div          a2, s11, t2
977:              mul          s3, t2, s5
978:              sltu         ra, a2, s0
                  csrrc        t3, 0x340, a4
                  srlw         t0, s5, a0
                  xori         s8, tp, -907
                  c.subw       a4, s0
                  mulhsu       t6, a4, s5
                  srli         sp, tp, 15
                  lui          t4, 92272
                  slti         a4, a7, 1232
                  lui          zero, 164047
                  c.sub        a1, a3
                  c.xor        a3, s1
                  fence.i
                  nop
                  div          t5, s10, a6
993:              csrrw        a6, 0x340, zero
                  mulh         s6, a7, a2
                  c.xor        a2, a4
                  xor          sp, a2, tp
                  add          tp, gp, s1
                  c.addiw      s3, -1
                  srai         a7, a2, 63
                  andi         a3, s4, 2037
                  divu         s0, a7, t5
                  auipc        sp, 903978
                  c.addi16sp   sp, -16
                  csrrs        t6, 0x340, s5
                  c.addi4spn   a2, sp, 848
                  srai         sp, s9, 58
                  c.lui        a2, 5
                  mulw         s3, a5, s6
                  subw         s4, s9, t3
                  blt          s10, a5, 1019f
                  andi         t6, t4, -566
                  addw         t4, a5, s9
                  mulw         s5, s10, s7
                  bge          zero, s10, 1019f
                  slliw        s9, s6, 25
                  c.or         s0, a3
                  mulh         t0, t1, s4
                  mulw         sp, s11, s1
1019:             and          t3, s9, s3
                  and          a6, sp, tp
                  mulhsu       s1, gp, s1
                  xor          t3, a0, s5
                  c.ebreak;c.nop;
                  and          s0, s9, ra
                  bge          t4, s11, 1029f
                  remuw        a6, a0, a7
                  c.beqz       a2, 1043f
                  and          a7, s5, s8
1029:             addi         s8, a5, -425
                  sllw         s4, t5, sp
                  c.and        a3, a1
                  c.srai       a4, 19
                  srliw        s0, s3, 24
                  c.srai       s0, 24
                  csrrw        tp, 0x340, t1
                  slt          a1, t2, a4
                  bltu         a6, s11, 1056f
                  subw         s5, sp, ra
                  csrrci       ra, 0x340, 0
                  srai         s8, t1, 24
                  csrrwi       ra, 0x340, 29
                  c.subw       a1, a5
1043:             srli         zero, a5, 26
                  auipc        a1, 525290
                  sraw         s2, t6, s2
                  divu         s0, t4, a2
                  c.nop
                  c.bnez       a2, 1049f
1049:             srai         s3, a6, 3
                  c.and        s0, a4
                  addw         t0, a1, a6
                  c.addiw      t6, -1
                  csrrw        t0, 0x340, t4
                  c.srai       a3, 10
                  beq          s7, s11, 1075f
1056:             c.li         s1, -1
                  c.bnez       a2, 1062f
                  mulhu        a4, s0, s1
                  lui          t6, 648406
                  mulw         a6, gp, t2
                  mulhu        sp, s1, s5
1062:             sll          s8, s8, s8
                  srliw        s2, t0, 23
                  c.bnez       a4, 1071f
                  c.addiw      s4, 8
                  csrrsi       a7, 0x340, 5
                  c.and        s1, s0
                  slli         sp, t2, 16
                  c.nop
                  mulhu        t3, a6, zero
1071:             sraiw        a4, s6, 26
                  srlw         ra, a5, s6
                  csrrc        a3, 0x340, sp
                  mulhu        s10, s9, s10
1075:             c.bnez       a1, 1080f
                  la           t5, region_0+733 #start riscv_hazard_instr_stream_0
                  srai         zero, a3, 24
                  divu         s6, zero, a3
                  sra          ra, a6, zero
                  c.addw       s1, s1
                  divu         a3, s1, s1
                  sb           a3, -6(t5)
                  lh           a3, 9(t5)
                  remuw        a6, zero, a3
                  remuw        zero, s1, a3
                  lh           zero, -9(t5)
                  sh           a3, 15(t5)
                  sh           zero, -13(t5)
                  lbu          a6, 10(t5)
                  sub          ra, ra, s6
                  addw         zero, zero, ra
                  c.xor        s1, s1
                  sb           ra, 3(t5)
                  sltu         ra, a6, a6
                  srai         a6, a6, 28
                  sll          zero, a6, a3
                  lb           zero, 3(t5)
                  auipc        ra, 261403
                  c.subw       s1, s1
                  lb           ra, -8(t5)
                  c.subw       a3, a3
                  sb           s6, -2(t5)
                  lb           s1, 7(t5)
                  lh           ra, -15(t5)
                  lh           ra, -7(t5)
                  lbu          zero, -10(t5)
                  lb           s6, 2(t5)
                  sb           s6, 4(t5)
                  c.and        a3, a3
                  subw         ra, s6, a6
                  sub          ra, a6, zero
                  lbu          s6, -15(t5)
                  lh           a6, 13(t5)
                  c.srli       s1, 8
                  sd           s1, 11(t5)
                  rem          s1, s6, ra
                  sh           s6, 3(t5)
                  c.slli       ra, 28
                  slt          zero, s6, s1
                  remw         zero, ra, a3
                  sb           zero, 0(t5)
                  sra          a3, s1, a6
                  fence.i
                  sb           s1, -8(t5)
                  lbu          ra, -10(t5)
                  slt          s1, a6, zero
                  lb           zero, -16(t5)
                  lbu          a3, 10(t5)
                  sh           s6, 7(t5)
                  sb           ra, -8(t5) #end riscv_hazard_instr_stream_0
                  bne          gp, s3, 1086f
                  sraiw        t3, a7, 16
                  c.subw       s0, a1
                  csrrw        s6, 0x340, t3
1080:             c.sub        s0, a3
                  c.slli       t4, 30
                  and          s8, ra, s0
                  sltiu        t5, a1, -41
                  slliw        tp, a6, 7
                  auipc        tp, 1018624
1086:             c.addi       a7, -1
                  divw         s4, t1, s5
                  c.or         a1, a0
                  csrrw        a7, 0x340, a3
                  c.addi4spn   a3, sp, 992
                  csrrsi       gp, 0x340, 0
                  mulhsu       a2, zero, a2
                  sraw         s8, t6, a1
                  c.nop
                  srl          sp, t6, a0
                  rem          gp, s5, tp
                  sllw         t3, zero, s9
                  c.srai       s0, 25
                  c.srai       s0, 5
                  fence
                  csrrs        s11, 0x340, t2
                  c.li         s10, 24
                  csrrc        a4, 0x340, a6
                  andi         s11, tp, -586
                  csrrci       a2, 0x340, 0
                  bltu         sp, zero, 1121f
                  auipc        s10, 1005130
                  bltu         s5, zero, 1119f
                  sraw         s9, s2, a0
                  c.nop
                  bge          zero, a2, 1112f
1112:             slt          t2, s8, a7
                  or           s6, s7, a4
                  remuw        s4, s2, sp
                  c.mv         a7, t1
                  remuw        s9, t0, ra
                  sraw         sp, s5, t4
                  sra          a7, a4, a4
1119:             c.andi       s0, 17
                  slt          a1, a2, a7
1121:             c.or         a2, s0
                  srliw        s5, a4, 15
                  sltiu        t0, t6, -67
                  addi         t2, s10, -271
                  csrrsi       t5, 0x340, 1
                  sllw         t5, t4, gp
                  c.xor        a2, a4
                  add          t0, t6, s6
                  c.add        a6, s11
                  ori          s6, gp, 52
                  slti         t6, zero, 1515
                  csrrsi       tp, 0x340, 0
                  slti         s9, s2, -968
                  c.sub        a1, a2
                  sraiw        ra, t6, 22
                  c.xor        s1, s0
                  fence.i
                  and          t2, sp, s11
                  addw         s6, a3, t5
                  and          t3, t2, s3
                  sraw         a1, s3, ra
                  sltiu        s3, a7, -1030
                  bne          s1, s6, 1144f
1144:             remw         a6, t5, t1
                  slliw        a3, tp, 0
                  slli         s11, t5, 9
                  c.subw       a4, s0
                  c.bnez       s1, 1150f
                  csrrwi       t2, 0x340, 17
1150:             bltu         a3, s9, 1169f
                  sraw         s10, s9, s11
                  c.addiw      s11, 23
                  ori          a6, sp, -1477
                  and          t4, s5, a4
                  csrrci       s6, 0x340, 20
                  srlw         s10, gp, a0
                  c.lui        s2, 28
                  c.addiw      s10, -1
                  c.add        a3, t4
                  sltu         sp, s4, zero
                  csrrs        a3, 0x340, s2
                  divuw        t2, s7, s2
                  mulw         tp, a4, s6
                  c.addiw      t1, 7
                  divuw        a7, a6, gp
                  mulw         gp, s7, a4
                  c.bnez       a1, 1172f
                  c.add        a3, a0
1169:             csrrci       gp, 0x340, 0
                  andi         a6, t6, -1777
                  beq          t1, s4, 1173f
1172:             c.add        t5, t1
1173:             c.lui        ra, 18
                  slli         a7, t3, 23
                  or           t6, s3, s1
                  srlw         tp, a7, a6
                  srlw         s4, t4, s11
                  fence.i
                  srlw         s8, a2, a6
                  bgeu         t4, zero, 1193f
                  sll          s5, t6, gp
                  sll          a7, s6, a4
                  add          t5, sp, s7
                  blt          s1, t6, 1202f
                  c.slli       sp, 7
                  divw         t3, t5, s5
                  bne          s4, zero, 1189f
                  c.lui        s5, 9
1189:             c.nop
                  c.xor        s1, a3
                  c.andi       s0, -1
                  bge          a0, t1, 1208f
1193:             c.bnez       a4, 1203f
                  subw         t5, s3, s8
                  sraiw        t4, ra, 9
                  c.addi4spn   a1, sp, 864
                  c.li         gp, -1
                  sraw         s9, sp, ra
                  c.addiw      s5, 1
                  slti         s3, ra, 530
                  slt          a4, s9, t1
1202:             srl          t0, a0, s4
1203:             addw         t2, s10, a7
                  csrrci       t1, 0x340, 0
                  sraiw        s8, s3, 10
                  c.srli       a4, 15
                  bge          ra, t3, 1219f
1208:             auipc        t1, 945790
                  c.andi       a2, -1
                  c.addi       t3, -1
                  or           sp, a2, a5
                  or           s1, s9, a4
                  srl          ra, t1, zero
                  srliw        a6, a3, 12
                  div          a4, t2, s1
                  sltu         tp, zero, a7
                  addi         ra, s4, -90
                  c.ebreak;c.nop;
1219:             c.li         ra, 16
                  c.nop
                  fence.i
                  mulw         t4, a6, gp
                  lui          s10, 829556
                  c.srai       a3, 21
                  beq          gp, a3, 1227f
                  slliw        a4, a6, 29
1227:             fence
                  srl          a4, t1, s9
                  c.lui        s6, 31
                  csrrs        a7, 0x340, s6
                  mulw         a2, s10, s7
                  c.and        a4, a1
                  nop
                  c.addi16sp   sp, -16
                  csrrci       s1, 0x340, 0
                  c.srai       a2, 5
                  srai         s11, t4, 49
                  sltu         s10, s11, s0
                  remu         t2, zero, s9
                  c.mv         a2, s2
                  add          t3, s4, s10
                  sltu         a3, s11, s8
                  auipc        s1, 232053
                  fence.i
                  c.lui        s0, 25
                  srli         t1, t4, 41
                  ori          s0, a0, 1250
                  auipc        t3, 943631
                  rem          a7, s4, gp
                  remw         a3, s2, s9
                  auipc        t3, 708767
                  srl          s9, t6, t6
                  sltiu        zero, t5, 793
                  csrrci       s4, 0x340, 12
                  xori         a7, t6, -2031
                  bltu         s1, s3, 1269f
                  mulhu        s1, t6, s11
                  csrrwi       s3, 0x340, 19
                  sra          s4, sp, gp
                  sub          a1, s7, a4
                  bgeu         t6, s2, 1275f
                  sra          s4, a6, a6
                  remuw        s5, t0, t3
                  c.mv         s4, t2
                  sllw         s1, s10, s3
                  c.xor        a1, a3
                  csrrci       s2, 0x340, 0
                  bgeu         a3, a5, 1277f
1269:             c.beqz       s1, 1276f
                  xori         t2, s3, -1661
                  csrrc        tp, 0x340, gp
                  lui          a6, 219085
                  c.addw       s0, a3
                  c.sub        s1, a0
1275:             slti         s4, s6, 951
1276:             c.and        a3, a1
1277:             srliw        s0, t0, 28
                  srai         s5, s5, 23
                  c.xor        a3, a5
                  slliw        a6, t1, 20
                  slt          s5, t5, a4
                  c.bnez       a3, 1283f
1283:             c.srai       a3, 8
                  andi         t1, s6, 1022
                  c.srai       a2, 27
                  csrrc        t1, 0x340, s11
                  sraiw        ra, t1, 30
                  fence
                  ori          s4, ra, -1696
                  c.nop
                  sll          sp, a7, s10
                  xor          s5, s0, t5
                  addw         s6, a0, t0
                  c.addi16sp   sp, 384
                  divw         t2, s7, t2
                  mul          a6, t4, t1
                  remuw        s4, sp, a7
                  c.add        s1, s8
                  c.beqz       a4, 1311f
                  remw         gp, t0, s9
                  slt          t5, s5, t1
                  or           s3, t0, s8
                  c.srli       s0, 15
                  csrrc        s2, 0x340, a4
                  bltu         s9, zero, 1310f
                  c.beqz       a4, 1316f
                  slt          s0, t0, a5
                  sra          s2, s1, a2
                  c.andi       s1, -1
1310:             srai         gp, t1, 36
1311:             c.addi16sp   sp, -16
                  slt          tp, a5, a5
                  or           s10, ra, s10
                  divu         a3, t1, a4
                  addi         sp, a4, 1731
1316:             c.or         a3, a0
                  addiw        t5, a0, 1760
                  bne          a6, s1, 1332f
                  c.li         a7, -1
                  auipc        s11, 174351
                  .4byte 0x00100073 # ebreak
                  csrrc        s11, 0x340, t0
                  sllw         sp, t5, s8
                  srlw         s0, a3, t1
                  srl          zero, s4, a7
                  c.and        a3, a2
                  bge          a5, s5, 1346f
                  div          s0, gp, a3
                  csrrs        a2, 0x340, tp
                  divw         a2, s0, sp
                  sllw         a1, t0, t0
1332:             ori          s8, t4, 999
                  mulw         a3, s4, a2
                  mulh         t0, s0, t1
                  remuw        t5, a7, tp
                  add          s9, a0, s11
                  sltu         s9, a7, s8
                  sllw         a4, gp, t2
                  sll          ra, gp, tp
                  mulw         a6, t6, t3
                  sub          s8, s5, t4
                  slliw        ra, a3, 7
                  c.srai       s0, 13
                  slli         t0, t1, 59
                  div          a3, s10, sp
1346:             c.beqz       s1, 1355f
                  c.addw       a4, a5
                  ori          s8, s10, 243
                  auipc        t2, 203111
                  divuw        ra, s4, s1
                  xor          a3, ra, sp
                  divu         t3, a3, t3
                  xori         tp, s11, -1430
                  c.ebreak;c.nop;
1355:             mulh         s1, zero, s9
                  divw         s2, s5, t1
                  remu         a7, a4, a7
                  c.slli       s8, 16
                  addiw        s0, s0, 223
                  csrrs        s4, 0x340, s0
                  csrrwi       sp, 0x340, 29
                  mulw         s4, s4, gp
                  addi         zero, s1, 1995
                  divw         s3, s7, s5
                  c.addi4spn   a3, sp, 928
                  bgeu         s5, sp, 1379f
                  csrrs        t2, 0x340, s7
                  div          a7, t5, sp
                  c.add        t2, s5
                  divu         t4, t5, s4
                  mulh         t2, s0, a6
                  divw         s1, s9, t5
                  mulh         ra, s1, a1
                  c.nop
                  mulh         gp, s11, s4
                  c.addi4spn   a4, sp, 592
                  div          s8, t0, t6
                  sll          s1, a0, s1
1379:             sraw         s1, a6, gp
                  srai         a7, t2, 37
                  c.bnez       a3, 1386f
                  addi         t2, a5, -1178
                  csrrs        a2, 0x340, t1
                  divw         sp, a0, s7
                  c.or         a3, a5
1386:             srlw         a4, t2, s4
                  remuw        a7, t3, a1
                  c.li         s2, -1
                  bgeu         s0, s6, 1407f
                  sltiu        s11, t2, 1847
                  c.nop
                  c.addiw      t4, -1
                  c.slli       tp, 25
                  c.addi4spn   s0, sp, 928
                  c.addi4spn   s1, sp, 816
                  bge          t3, sp, 1398f
                  bge          a2, a7, 1417f
1398:             csrrc        gp, 0x340, s2
                  srl          a2, s1, a6
                  c.beqz       a1, 1401f
1401:             c.nop
                  c.andi       a4, -1
                  sraiw        t2, s7, 0
                  c.add        s1, s9
                  lui          s10, 603489
                  rem          ra, s8, s1
1407:             and          t4, s5, s0
                  .4byte 0x00100073 # ebreak
                  ori          t5, s5, 575
                  c.subw       a1, a3
                  andi         s10, s2, -1759
                  c.addiw      s10, -1
                  mulw         a3, t6, s5
                  bgeu         t1, a2, 1425f
                  sraiw        t2, s11, 1
                  .4byte 0x00100073 # ebreak
1417:             subw         t1, s8, s9
                  c.ebreak;c.nop;
                  divw         t2, a2, a5
                  beq          gp, s7, 1422f
                  nop
1422:             c.and        a3, s0
                  c.subw       a4, s0
                  c.or         s1, s0
1425:             div          a4, a5, s10
                  sub          t0, tp, t5
                  c.andi       a3, -1
                  divuw        s5, a6, s0
                  auipc        t6, 437611
                  srl          gp, sp, gp
                  c.bnez       a2, 1435f
                  csrrc        t2, 0x340, s7
                  c.add        a7, s4
                  rem          t4, a2, s2
1435:             srai         s0, tp, 39
                  bne          zero, tp, 1452f
                  mulh         gp, s11, a3
                  mulh         t4, t4, s0
                  srai         t2, t0, 8
                  c.addi4spn   s0, sp, 304
                  rem          a4, gp, sp
                  sltu         t1, a3, t6
                  c.ebreak;c.nop;
                  c.li         t3, -1
                  sraiw        s11, t6, 9
                  sllw         s5, s2, a3
                  c.addiw      sp, 16
                  c.sub        a3, a0
                  c.addw       a3, a3
                  divuw        s0, s1, t1
                  xori         t5, s4, 276
1452:             c.ebreak;c.nop;
                  csrrw        a4, 0x340, s11
                  c.addi4spn   a3, sp, 544
                  c.addw       a3, a4
                  remuw        a6, s10, s5
                  c.or         s0, a3
                  remuw        gp, s8, a5
                  xori         s11, a3, 1042
                  fence
                  rem          t0, t6, s4
                  c.srli       s1, 17
                  mulhu        a2, t0, ra
                  c.ebreak;c.nop;
                  bgeu         s7, s8, 1466f
1466:             c.sub        a3, s0
                  c.nop
                  sub          tp, t1, s1
                  sll          zero, sp, s0
                  c.lui        tp, 31
                  c.bnez       a4, 1490f
                  remuw        s0, s5, sp
                  c.or         a1, a2
                  srliw        sp, s0, 22
                  ori          s6, a7, 1872
                  mulh         s6, a3, a2
                  blt          tp, t6, 1486f
                  rem          a3, a6, a7
                  remw         s2, t1, s6
                  c.addi16sp   sp, -16
                  c.addw       a4, a4
                  lui          s8, 48750
                  remw         sp, t0, a3
                  mulhsu       t1, zero, t0
                  srai         gp, s9, 8
1486:             c.lui        s6, 3
                  c.addi16sp   sp, 128
                  c.andi       s1, -1
                  beq          s3, t4, 1494f
1490:             csrrwi       t5, 0x340, 0
                  c.subw       a4, a4
                  addiw        s2, t1, -1224
                  slti         a1, zero, -1474
1494:             csrrci       t5, 0x340, 10
                  c.xor        a4, a3
                  divw         s11, t4, s7
                  sltiu        gp, t1, 938
                  subw         a2, sp, gp
                  csrrci       zero, 0x340, 9
                  c.lui        s4, 2
                  c.addiw      t3, -1
                  csrrs        s6, 0x340, t0
                  c.nop
                  fence
                  beq          a7, t1, 1521f
                  c.add        s6, s11
                  mulhsu       s6, t6, t0
                  sraw         t4, a6, s1
                  add          s2, s7, s8
                  sra          sp, s5, a5
                  c.and        a3, s0
                  mulhu        s3, a7, t1
                  add          a7, a1, t1
                  csrrsi       a1, 0x340, 25
                  mulw         s4, t5, t2
                  andi         zero, t4, 1494
                  remw         ra, tp, zero
                  srli         a4, a1, 63
                  .4byte 0x00100073 # ebreak
                  sraiw        t6, s6, 7
1521:             divw         t4, tp, s11
                  c.mv         gp, s10
                  sub          ra, s1, s2
                  addw         zero, s7, t1
                  csrrs        s2, 0x340, s5
                  remw         t5, sp, zero
                  c.subw       a2, a5
                  rem          t4, t4, sp
                  beq          t5, s3, 1531f
                  c.mv         t3, s8
1531:             or           gp, a4, s3
                  c.ebreak;c.nop;
                  andi         s3, s8, -1251
                  beq          zero, a6, 1553f
                  c.addi       a1, 26
                  ori          t2, a7, -189
                  c.andi       a4, 3
                  c.and        s1, a4
                  remu         a6, a6, s2
                  fence.i
                  slti         s2, s4, 799
                  andi         t3, a4, -1840
                  divuw        a6, a1, sp
                  bge          a0, tp, 1557f
                  srliw        s0, s3, 2
                  mulhsu       t6, a7, t3
                  csrrc        s6, 0x340, t3
                  nop
                  c.addi16sp   sp, 368
                  remu         s0, s8, a0
                  srli         s8, s3, 14
                  csrrwi       s3, 0x340, 29
1553:             mulhu        t1, tp, s11
                  csrrci       s8, 0x340, 0
                  slli         s0, s5, 0
                  .4byte 0x00100073 # ebreak
1557:             ori          s1, a5, 1877
                  csrrci       zero, 0x340, 0
                  divuw        a2, a6, s3
                  slli         sp, a0, 21
                  c.addi4spn   s1, sp, 304
                  slli         sp, a7, 3
                  xor          t4, t1, s2
                  fence
                  c.addi       a1, -1
                  divu         s11, ra, sp
                  c.or         s0, a2
                  bge          a6, a2, 1570f
                  blt          t3, t0, 1579f
1570:             mulw         s4, s6, gp
                  c.bnez       a1, 1576f
                  mulw         s4, a2, a2
                  addw         t6, a5, s3
                  bge          tp, t2, 1589f
                  ori          t0, a3, 950
1576:             c.andi       a1, -1
                  addiw        t6, t5, -64
                  csrrci       t2, 0x340, 0
1579:             c.or         a3, a2
                  c.sub        a4, s0
                  sllw         s1, s11, zero
                  c.li         s10, 19
                  c.addi4spn   s0, sp, 720
                  fence
                  c.addi       s11, -1
                  c.xor        s0, s0
                  c.addi4spn   a4, sp, 896
                  ori          s6, s11, -731
1589:             bne          a1, a2, 1590f
1590:             csrrw        a4, 0x340, a6
                  c.beqz       s1, 1607f
                  sraiw        tp, ra, 4
                  csrrci       a3, 0x340, 4
                  slti         s6, s10, 1374
                  divw         s0, s7, s3
                  c.add        a2, a5
                  c.addi       t4, 30
                  bltu         s4, a7, 1612f
                  or           t2, t3, s8
                  addiw        s0, a3, 1112
                  slti         a4, a4, 1424
                  nop
                  fence
                  c.andi       s1, -1
                  nop
                  c.and        s0, s1
1607:             fence
                  fence.i
                  csrrsi       sp, 0x340, 0
                  remuw        a7, s3, gp
                  divw         sp, s6, s8
1612:             slli         s9, s1, 46
                  addiw        zero, gp, 2004
                  srlw         a6, s4, s8
                  fence.i
                  addw         s0, s3, tp
                  csrrwi       s4, 0x340, 11
                  c.addi       a6, -1
                  csrrc        s0, 0x340, t6
                  sraw         s8, s3, ra
                  c.addi4spn   a4, sp, 320
                  fence
                  csrrw        s0, 0x340, s2
                  sub          s10, zero, t6
                  c.ebreak;c.nop;
                  srai         s0, a1, 59
                  la           s6, region_1+780 #start load_store_instr_stream_1
                  la           s11, region_1+510 #start load_store_instr_stream_2
                  lw           s10, 48(s6)
                  la           t1, region_1+1720 #start load_store_instr_stream_0
                  lw           t4, -24(s6)
                  lbu          tp, 565(s11)
                  lbu          a3, -832(t1)
                  sb           s7, -1319(t1)
                  lhu          s9, -128(s11)
                  lbu          sp, -47(s6)
                  lwu          a3, -20(s6)
                  lb           t6, 615(s11)
                  lb           s5, -33(s6)
                  lhu          t0, 506(s11)
                  lb           s8, -31(s6)
                  lbu          t6, 1013(s11)
                  sb           t4, 19(s6)
                  lbu          t0, -1423(t1)
                  sb           s11, 1301(s11)
                  lb           t4, -51(s6)
                  lwu          a2, 112(t1)
                  sb           s11, -1559(t1)
                  lb           t0, -509(s11)
                  sb           t5, -262(s11)
                  sb           s0, 18(s6)
                  sb           s10, 799(s11) #end load_store_instr_stream_2
                  lb           t4, 1(s6) #end load_store_instr_stream_1
                  sb           gp, -1348(t1) #end load_store_instr_stream_0
                  blt          s3, t4, 1628f
1628:             csrrs        gp, 0x340, s11
                  c.li         a7, 29
                  csrrwi       t5, 0x340, 11
                  c.li         s6, 23
                  srlw         a4, gp, a7
                  .4byte 0x00100073 # ebreak
                  remu         gp, t1, t6
                  divuw        s3, s2, tp
                  c.addi4spn   a1, sp, 992
                  sraw         gp, s9, s2
                  csrrci       zero, 0x340, 21
                  c.addi4spn   s0, sp, 192
                  c.nop
                  c.addi       t6, -1
                  add          s6, s8, t4
                  beq          s3, ra, 1648f
                  mul          t5, s10, t5
                  ori          t5, s10, 1501
                  c.mv         sp, ra
                  c.beqz       a1, 1659f
1648:             nop
                  remuw        ra, a0, sp
                  mulhu        s9, s10, s9
                  sllw         a1, s3, s4
                  sltu         gp, s10, s4
                  c.addi       t2, -1
                  csrrsi       s6, 0x340, 14
                  csrrwi       a3, 0x340, 17
                  la           s3, region_0+1221 #start load_store_instr_stream_1
                  la           t0, region_1+1224 #start load_store_instr_stream_0
                  lb           s1, -44(s3)
                  lbu          sp, -1165(t0)
                  sb           t1, 10(s3)
                  sb           s9, -497(t0)
                  lbu          s5, -743(t0)
                  lb           a3, 773(t0)
                  sh           t3, 29(s3)
                  lb           s1, 27(s3)
                  lbu          s10, -60(s3)
                  lhu          s6, -430(t0)
                  sb           s10, 280(t0)
                  lb           a1, -40(s3) #end load_store_instr_stream_1
                  lbu          s8, -779(t0) #end load_store_instr_stream_0
                  c.addw       s1, a3
                  lui          a6, 793275
                  csrrw        s1, 0x340, s11
1659:             bltu         t5, tp, 1664f
                  bgeu         a6, s9, 1680f
                  slti         s10, s10, 183
                  bltu         s7, s5, 1673f
                  sra          s6, a2, gp
1664:             subw         s4, s8, s6
                  subw         t5, a5, a2
                  c.nop
                  remw         s9, s2, s4
                  c.beqz       s1, 1669f
1669:             slti         s11, a1, 65
                  sll          s4, tp, a2
                  srliw        s11, s7, 31
                  c.addi4spn   a4, sp, 608
1673:             c.addi       s3, -1
                  bne          t1, s9, 1693f
                  div          gp, t3, a4
                  slli         a4, t1, 34
                  remu         zero, s6, s1
                  divw         s3, s4, ra
                  srlw         s8, a0, t6
1680:             divw         s2, s9, ra
                  srai         sp, sp, 15
                  .4byte 0x00100073 # ebreak
                  sllw         s10, t1, a4
                  c.and        a2, a1
                  divu         s3, t1, t2
                  rem          a6, s3, sp
                  c.addi       t1, -1
                  sraiw        ra, a5, 7
                  beq          sp, a0, 1708f
                  addi         s10, t3, -665
                  c.andi       a3, 17
                  addi         a7, s11, -1868
1693:             c.beqz       s1, 1711f
                  lui          a3, 485833
                  bgeu         a5, tp, 1705f
                  mulhsu       t4, s11, t2
                  c.add        t5, t1
                  c.add        ra, s7
                  c.bnez       s1, 1703f
                  remw         s4, s10, a4
                  slliw        t5, s7, 19
                  addw         gp, a7, a6
1703:             .4byte 0x00100073 # ebreak
                  sub          s4, a5, s1
1705:             ori          zero, a2, -662
                  c.addw       a3, a4
                  fence.i
1708:             c.ebreak;c.nop;
                  srl          t5, t6, t0
                  c.addi4spn   a3, sp, 528
1711:             xor          a6, a5, tp
                  mulw         ra, s0, t5
                  sub          t5, a2, a0
                  bne          s2, zero, 1729f
                  c.sub        a1, a4
                  ori          t6, t3, 565
                  slliw        gp, a0, 22
                  csrrc        zero, 0x340, a4
                  srli         s4, ra, 62
                  mulhsu       s4, tp, s9
                  sll          t6, t6, a3
                  c.or         a1, a4
                  sllw         a1, s9, zero
                  and          a2, s0, s9
                  slti         zero, a5, 1189
                  auipc        ra, 189730
                  mulhsu       tp, a6, s0
                  c.addiw      t4, -1
1729:             c.srai       s0, 31
                  addi         s5, t6, -1635
                  nop
                  mulhsu       s1, t3, a3
                  lui          t5, 378171
                  srai         s3, s9, 33
                  bge          t4, s3, 1737f
                  ori          s3, a2, 1916
1737:             mulhsu       a2, t1, a0
                  remu         s4, a5, sp
                  c.andi       a2, -1
                  c.slli       s0, 2
                  ori          gp, tp, 616
                  mulh         a2, s10, s1
                  blt          t1, s5, 1752f
                  srliw        sp, zero, 29
                  fence
                  sltu         t4, t2, s2
                  mulhsu       zero, s8, tp
                  c.or         a1, a0
                  mulhu        t4, s5, s4
                  c.addi16sp   sp, -16
                  csrrsi       s11, 0x340, 13
1752:             sll          s0, tp, s5
                  blt          zero, s7, 1755f
                  sll          a4, t0, a6
1755:             xor          s8, a7, s5
                  srliw        tp, a3, 22
                  srl          gp, a6, s5
                  srlw         t5, a5, t2
                  xor          a2, a5, a7
                  c.subw       a2, s0
                  slli         t3, t3, 8
                  c.xor        a3, a5
                  ori          a1, a6, -99
                  addi         a4, s8, -317
                  csrrw        s8, 0x340, s7
                  fence.i
                  c.slli       a7, 27
                  slliw        t3, t4, 27
                  auipc        s3, 200941
                  beq          zero, gp, 1783f
                  c.addiw      a3, -1
                  sra          a6, t4, s6
                  c.srai       s1, 1
                  csrrci       s4, 0x340, 22
                  slti         s0, s6, 1512
                  sub          s1, s1, s6
                  ori          s6, s6, -759
                  srli         zero, s6, 42
                  lui          t6, 600586
                  nop
                  or           a4, s7, tp
                  blt          t5, t0, 1787f
1783:             c.lui        ra, 2
                  c.srai       a4, 27
                  csrrw        a3, 0x340, tp
                  sra          a2, s3, a6
1787:             sllw         a6, a3, s1
                  c.addi16sp   sp, -16
                  c.lui        gp, 18
                  addw         t4, s5, s9
                  c.srli       a3, 10
                  c.nop
                  fence.i
                  sltiu        a4, s3, -1309
                  sll          t1, t2, a5
                  remw         s4, t5, s11
                  mulhu        t3, gp, s0
                  xori         s10, s8, 1513
                  c.addi       s5, -1
                  lui          t0, 200882
                  c.bnez       s0, 1817f
                  c.nop
                  csrrc        t0, 0x340, t5
                  srlw         a4, a3, a2
                  srai         s8, s4, 0
                  mulw         sp, zero, a3
                  add          t5, s11, ra
                  c.sub        a3, s0
                  addw         t3, t0, t2
                  c.and        s0, a0
                  bne          s0, a1, 1820f
                  divw         s6, s3, s0
                  c.lui        a4, 22
                  rem          tp, zero, s7
                  srlw         t3, a6, s3
                  c.or         s0, s0
1817:             fence.i
                  sub          s5, s0, s3
                  and          zero, t3, ra
1820:             c.or         a4, a1
                  sll          gp, t2, a6
                  subw         s3, ra, s10
                  mulhsu       s5, s1, s1
                  csrrwi       s8, 0x340, 22
                  sltiu        s10, ra, 1670
                  bltu         s1, s6, 1833f
                  c.addi4spn   s0, sp, 144
                  blt          s1, s6, 1838f
                  mulhu        t6, s7, t6
                  c.subw       a2, a3
                  sub          gp, t1, a7
                  slti         a2, s8, -198
1833:             csrrsi       a1, 0x340, 24
                  csrrwi       s10, 0x340, 7
                  beq          s4, zero, 1854f
                  bge          t1, s5, 1838f
                  fence
1838:             bgeu         gp, s9, 1851f
                  nop
                  c.addi16sp   sp, 112
                  c.or         a1, a2
                  divw         a1, t2, s5
                  c.srai       a2, 6
                  subw         s5, s1, a6
                  mul          s3, a1, t4
                  auipc        s3, 93804
                  srliw        a1, ra, 6
                  auipc        s6, 1031181
                  srl          s6, zero, ra
                  c.bnez       a3, 1852f
1851:             c.sub        a1, a2
1852:             srl          t1, t5, s8
                  bltu         ra, s1, 1858f
1854:             ori          s1, a5, -501
                  srliw        zero, a3, 26
                  c.addi4spn   a1, sp, 288
                  csrrsi       sp, 0x340, 0
1858:             sll          a4, t2, s1
                  c.mv         s0, s6
                  ld           t1, 8(a0)
                  or           s3, s7, a5
                  andi         zero, s9, 1811
                  addi         t0, a2, 528
                  addi         a0, a0, 48
                  sub          t0, a1, t1
                  srl          s11, gp, t6
                  c.addi16sp   sp, 352
3272:             addi x14, x6, 1
3272:             c.jr x14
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
                  addi x15, x15, -4
                  sd  x10, (x15)
                  add x10, x15, zero
                  addi x10, x10, -256
                  sd  x1, 8(x10)
                  sd  x2, 16(x10)
                  sd  x3, 24(x10)
                  sd  x4, 32(x10)
                  sd  x5, 40(x10)
                  sd  x6, 48(x10)
                  sd  x7, 56(x10)
                  sd  x8, 64(x10)
                  sd  x9, 72(x10)
                  sd  x10, 80(x10)
                  sd  x11, 88(x10)
                  sd  x12, 96(x10)
                  sd  x13, 104(x10)
                  sd  x14, 112(x10)
                  sd  x15, 120(x10)
                  sd  x16, 128(x10)
                  sd  x17, 136(x10)
                  sd  x18, 144(x10)
                  sd  x19, 152(x10)
                  sd  x20, 160(x10)
                  sd  x21, 168(x10)
                  sd  x22, 176(x10)
                  sd  x23, 184(x10)
                  sd  x24, 192(x10)
                  sd  x25, 200(x10)
                  sd  x26, 208(x10)
                  sd  x27, 216(x10)
                  sd  x28, 224(x10)
                  sd  x29, 232(x10)
                  sd  x30, 240(x10)
                  sd  x31, 248(x10)
                  add x15, x10, zero
                  csrr x11, 0x300 # MSTATUS
                  csrr x11, 0x342 # MCAUSE
                  srli x11, x11, 63
                  bne x11, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x11, 0x341 # MEPC
                  csrr x11, 0x342 # MCAUSE
                  li x8, 0x3 # BREAKPOINT
                  beq x11, x8, ebreak_handler
                  li x8, 0x8 # ECALL_UMODE
                  beq x11, x8, ecall_handler
                  li x8, 0x9 # ECALL_SMODE
                  beq x11, x8, ecall_handler
                  li x8, 0xb # ECALL_MMODE
                  beq x11, x8, ecall_handler
                  li x8, 0x1
                  beq x11, x8, instr_fault_handler
                  li x8, 0x5
                  beq x11, x8, load_fault_handler
                  li x8, 0x7
                  beq x11, x8, store_fault_handler
                  li x8, 0xc
                  beq x11, x8, pt_fault_handler
                  li x8, 0xd
                  beq x11, x8, pt_fault_handler
                  li x8, 0xf
                  beq x11, x8, pt_fault_handler
                  li x8, 0x2 # ILLEGAL_INSTRUCTION
                  beq x11, x8, illegal_instr_handler
                  csrr x8, 0x343 # MTVAL
                  1: la x23, test_done
                  jalr x1, x23, 0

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
                  la x23, write_tohost
                  jalr x0, x23, 0

instr_fault_handler:
                  add x10, x15, zero
                  ld  x1, 8(x10)
                  ld  x2, 16(x10)
                  ld  x3, 24(x10)
                  ld  x4, 32(x10)
                  ld  x5, 40(x10)
                  ld  x6, 48(x10)
                  ld  x7, 56(x10)
                  ld  x8, 64(x10)
                  ld  x9, 72(x10)
                  ld  x10, 80(x10)
                  ld  x11, 88(x10)
                  ld  x12, 96(x10)
                  ld  x13, 104(x10)
                  ld  x14, 112(x10)
                  ld  x15, 120(x10)
                  ld  x16, 128(x10)
                  ld  x17, 136(x10)
                  ld  x18, 144(x10)
                  ld  x19, 152(x10)
                  ld  x20, 160(x10)
                  ld  x21, 168(x10)
                  ld  x22, 176(x10)
                  ld  x23, 184(x10)
                  ld  x24, 192(x10)
                  ld  x25, 200(x10)
                  ld  x26, 208(x10)
                  ld  x27, 216(x10)
                  ld  x28, 224(x10)
                  ld  x29, 232(x10)
                  ld  x30, 240(x10)
                  ld  x31, 248(x10)
                  addi x10, x10, 256
                  add x15, x10, zero
                  ld  x10, (x15)
                  addi x15, x15, 4
                  mret

load_fault_handler:
                  add x10, x15, zero
                  ld  x1, 8(x10)
                  ld  x2, 16(x10)
                  ld  x3, 24(x10)
                  ld  x4, 32(x10)
                  ld  x5, 40(x10)
                  ld  x6, 48(x10)
                  ld  x7, 56(x10)
                  ld  x8, 64(x10)
                  ld  x9, 72(x10)
                  ld  x10, 80(x10)
                  ld  x11, 88(x10)
                  ld  x12, 96(x10)
                  ld  x13, 104(x10)
                  ld  x14, 112(x10)
                  ld  x15, 120(x10)
                  ld  x16, 128(x10)
                  ld  x17, 136(x10)
                  ld  x18, 144(x10)
                  ld  x19, 152(x10)
                  ld  x20, 160(x10)
                  ld  x21, 168(x10)
                  ld  x22, 176(x10)
                  ld  x23, 184(x10)
                  ld  x24, 192(x10)
                  ld  x25, 200(x10)
                  ld  x26, 208(x10)
                  ld  x27, 216(x10)
                  ld  x28, 224(x10)
                  ld  x29, 232(x10)
                  ld  x30, 240(x10)
                  ld  x31, 248(x10)
                  addi x10, x10, 256
                  add x15, x10, zero
                  ld  x10, (x15)
                  addi x15, x15, 4
                  mret

store_fault_handler:
                  add x10, x15, zero
                  ld  x1, 8(x10)
                  ld  x2, 16(x10)
                  ld  x3, 24(x10)
                  ld  x4, 32(x10)
                  ld  x5, 40(x10)
                  ld  x6, 48(x10)
                  ld  x7, 56(x10)
                  ld  x8, 64(x10)
                  ld  x9, 72(x10)
                  ld  x10, 80(x10)
                  ld  x11, 88(x10)
                  ld  x12, 96(x10)
                  ld  x13, 104(x10)
                  ld  x14, 112(x10)
                  ld  x15, 120(x10)
                  ld  x16, 128(x10)
                  ld  x17, 136(x10)
                  ld  x18, 144(x10)
                  ld  x19, 152(x10)
                  ld  x20, 160(x10)
                  ld  x21, 168(x10)
                  ld  x22, 176(x10)
                  ld  x23, 184(x10)
                  ld  x24, 192(x10)
                  ld  x25, 200(x10)
                  ld  x26, 208(x10)
                  ld  x27, 216(x10)
                  ld  x28, 224(x10)
                  ld  x29, 232(x10)
                  ld  x30, 240(x10)
                  ld  x31, 248(x10)
                  addi x10, x10, 256
                  add x15, x10, zero
                  ld  x10, (x15)
                  addi x15, x15, 4
                  mret

ebreak_handler:   
                  csrr  x11, 0x341
                  addi  x11, x11, 4
                  csrw  0x341, x11
                  add x10, x15, zero
                  ld  x1, 8(x10)
                  ld  x2, 16(x10)
                  ld  x3, 24(x10)
                  ld  x4, 32(x10)
                  ld  x5, 40(x10)
                  ld  x6, 48(x10)
                  ld  x7, 56(x10)
                  ld  x8, 64(x10)
                  ld  x9, 72(x10)
                  ld  x10, 80(x10)
                  ld  x11, 88(x10)
                  ld  x12, 96(x10)
                  ld  x13, 104(x10)
                  ld  x14, 112(x10)
                  ld  x15, 120(x10)
                  ld  x16, 128(x10)
                  ld  x17, 136(x10)
                  ld  x18, 144(x10)
                  ld  x19, 152(x10)
                  ld  x20, 160(x10)
                  ld  x21, 168(x10)
                  ld  x22, 176(x10)
                  ld  x23, 184(x10)
                  ld  x24, 192(x10)
                  ld  x25, 200(x10)
                  ld  x26, 208(x10)
                  ld  x27, 216(x10)
                  ld  x28, 224(x10)
                  ld  x29, 232(x10)
                  ld  x30, 240(x10)
                  ld  x31, 248(x10)
                  addi x10, x10, 256
                  add x15, x10, zero
                  ld  x10, (x15)
                  addi x15, x15, 4
                  mret

illegal_instr_handler:
                  csrr  x11, 0x341
                  addi  x11, x11, 4
                  csrw  0x341, x11
                  add x10, x15, zero
                  ld  x1, 8(x10)
                  ld  x2, 16(x10)
                  ld  x3, 24(x10)
                  ld  x4, 32(x10)
                  ld  x5, 40(x10)
                  ld  x6, 48(x10)
                  ld  x7, 56(x10)
                  ld  x8, 64(x10)
                  ld  x9, 72(x10)
                  ld  x10, 80(x10)
                  ld  x11, 88(x10)
                  ld  x12, 96(x10)
                  ld  x13, 104(x10)
                  ld  x14, 112(x10)
                  ld  x15, 120(x10)
                  ld  x16, 128(x10)
                  ld  x17, 136(x10)
                  ld  x18, 144(x10)
                  ld  x19, 152(x10)
                  ld  x20, 160(x10)
                  ld  x21, 168(x10)
                  ld  x22, 176(x10)
                  ld  x23, 184(x10)
                  ld  x24, 192(x10)
                  ld  x25, 200(x10)
                  ld  x26, 208(x10)
                  ld  x27, 216(x10)
                  ld  x28, 224(x10)
                  ld  x29, 232(x10)
                  ld  x30, 240(x10)
                  ld  x31, 248(x10)
                  addi x10, x10, 256
                  add x15, x10, zero
                  ld  x10, (x15)
                  addi x15, x15, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x11, 0x300 # MSTATUS;
                  csrr  x11, 0x304 # MIE;
                  csrr  x11, 0x344 # MIP;
                  csrrc x11, 0x344, x11 # MIP;
                  add x10, x15, zero
                  ld  x1, 8(x10)
                  ld  x2, 16(x10)
                  ld  x3, 24(x10)
                  ld  x4, 32(x10)
                  ld  x5, 40(x10)
                  ld  x6, 48(x10)
                  ld  x7, 56(x10)
                  ld  x8, 64(x10)
                  ld  x9, 72(x10)
                  ld  x10, 80(x10)
                  ld  x11, 88(x10)
                  ld  x12, 96(x10)
                  ld  x13, 104(x10)
                  ld  x14, 112(x10)
                  ld  x15, 120(x10)
                  ld  x16, 128(x10)
                  ld  x17, 136(x10)
                  ld  x18, 144(x10)
                  ld  x19, 152(x10)
                  ld  x20, 160(x10)
                  ld  x21, 168(x10)
                  ld  x22, 176(x10)
                  ld  x23, 184(x10)
                  ld  x24, 192(x10)
                  ld  x25, 200(x10)
                  ld  x26, 208(x10)
                  ld  x27, 216(x10)
                  ld  x28, 224(x10)
                  ld  x29, 232(x10)
                  ld  x30, 240(x10)
                  ld  x31, 248(x10)
                  addi x10, x10, 256
                  add x15, x10, zero
                  ld  x10, (x15)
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
