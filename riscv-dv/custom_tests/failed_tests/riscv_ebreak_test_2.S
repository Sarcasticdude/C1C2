.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x5, h0_start
jalr x0, x5, 0
h0_start:
                  li x31, 0x8000000000001105
                  csrw 0x301, x31
kernel_sp:        
                  la x23, kernel_stack_end

trap_vec_init:    
                  la x31, mtvec_handler
                  ori x31, x31, 1
                  csrw 0x305, x31 # MTVEC

mepc_setup:       
                  la x31, init
                  csrw 0x341, x31

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x31, 0x1800
                  csrw 0x300, x31 # MSTATUS
                  li x31, 0x0
                  csrw 0x304, x31 # MIE
                  mret
init:             
                  li x0, 0xf306b780
                  li x1, 0xf4c2821f
                  li x2, 0x1
                  li x3, 0xe
                  li x4, 0x6
                  li x5, 0xf8f66829
                  li x6, 0x80000000
                  li x7, 0x80000000
                  li x8, 0xf7015d9f
                  li x9, 0xf7c7d4ee
                  li x10, 0xd
                  li x11, 0x7a353199
                  li x12, 0x3
                  li x13, 0x3fd556fb
                  li x14, 0xf
                  li x15, 0x0
                  li x16, 0x84d2bdd2
                  li x17, 0x67d578eb
                  li x18, 0xb
                  li x19, 0x6
                  li x21, 0x80000000
                  li x22, 0x80000000
                  li x24, 0x80000000
                  li x25, 0xac6d51c3
                  li x26, 0xf7fe41bb
                  li x27, 0xfde1c4a8
                  li x28, 0xa
                  li x29, 0x0
                  li x30, 0x2
                  li x31, 0xf74b4917
                  la x20, user_stack_end
main:             addi         s1, zero, 7 #init loop 0 counter
                  addi         ra, zero, -3 #init loop 0 limit
main_61_0_t:      xor          t2, s5, t3
                  slliw        t1, t6, 9
                  addi         s1, s1, -10 #update loop 0 counter
                  bne          s1, ra, main_61_0_t #branch for loop 0
                  c.andi       a3, -1
main_24:          jal          s6, 1f
0:                jal          t1, 5f
1:                c.j          8f
2:                jal          ra, 11f
3:                jal          a0, 13f
4:                jal          ra, 3b
5:                jal          t1, 7f
6:                jal          ra, 0b
7:                c.j          10f
8:                c.j          2b
9:                c.j          4b
10:               jal          ra, 9b
11:               jal          s8, 12f
12:               c.j          6b
13:               c.srli       a3, 15
                  la           s0, region_0+1064 #start load_store_instr_stream_1
                  la           s5, region_1+1417 #start load_store_instr_stream_0
                  lbu          a3, 15(s0)
                  lh           zero, 71(s5)
                  lb           a7, -10(s0)
                  lbu          a6, -256(s5)
                  lbu          s1, -9(s0)
                  sb           a7, 134(s5)
                  c.lw         a1, 4(s0)
                  lb           s3, -15(s0) #end load_store_instr_stream_1
                  lb           a7, 2(s5)
                  sb           a0, -38(s5) #end load_store_instr_stream_0
                  la           t3, region_1+1021 #start load_store_instr_stream_1
                  la           s0, region_1+917 #start load_store_instr_stream_2
                  la           s6, region_1+1366 #start load_store_instr_stream_0
                  ld           t5, 675(t3)
                  lb           a2, 211(s0)
                  lb           s2, 1(s6)
                  lb           a7, 205(s0)
                  lh           s8, -281(t3)
                  lb           a2, 9(s6)
                  lbu          s3, 756(t3)
                  lb           t4, -11(s6)
                  lb           s9, -810(t3)
                  lb           a3, -13(s6)
                  lh           gp, -147(s0)
                  lbu          t6, -11(s6)
                  lb           ra, -16(s6)
                  lb           s11, 240(s0)
                  lh           a6, -87(t3) #end load_store_instr_stream_1
                  lb           sp, -106(s0)
                  lb           a3, -191(s0) #end load_store_instr_stream_2
                  lb           t2, 15(s6)
                  lb           a7, 16(s6) #end load_store_instr_stream_0
                  la           s5, region_0+1005 #start load_store_instr_stream_1
                  la           a7, region_0+895 #start load_store_instr_stream_0
                  la           a3, region_0+1091 #start load_store_instr_stream_3
                  la           s3, region_0+190 #start load_store_instr_stream_2
                  sb           s7, -5(a3)
                  lbu          t4, -14(a7)
                  lbu          a6, -4(s3)
                  sb           gp, -6(a3)
                  sb           sp, 2(s5)
                  sb           a4, -27(s3)
                  lb           a5, -59(s3)
                  sb           s3, -10(s5)
                  lbu          sp, -21(s3)
                  lbu          t3, -64(a7)
                  lb           ra, -19(s3)
                  lbu          tp, 12(a3)
                  sb           ra, -2(s5)
                  lbu          s8, 11(a3)
                  lb           s9, -55(s3)
                  lb           s11, 43(s3)
                  lb           t3, 12(a7)
                  sb           t4, 10(a3)
                  sb           s8, 16(s5)
                  lhu          s0, -36(s3)
                  lhu          t4, 16(s3) #end load_store_instr_stream_2
                  lb           t3, -12(s5)
                  lb           s9, -12(a7)
                  lbu          a1, -5(a3) #end load_store_instr_stream_3
                  lbu          a5, -12(s5) #end load_store_instr_stream_1
                  ld           sp, 9(a7) #end load_store_instr_stream_0
                  la           t3, region_1+1357 #start riscv_hazard_instr_stream_10
                  sh           t5, -5(t3)
                  lhu          a3, -15(t3)
                  lhu          t5, -7(t3)
                  c.mv         a3, s11
                  slli         a3, s2, 18
                  c.lui        s11, 29
                  sll          s9, a3, s2
                  slt          s9, s2, s9
                  lb           s9, -7(t3)
                  c.slli       s11, 7
                  c.andi       a3, 17
                  lhu          s11, -15(t3)
                  remu         s9, s1, s11
                  fence
                  divu         s2, t5, a3
                  fence.i
                  addiw        s2, s2, -1244
                  remuw        s2, t5, s1
                  csrrs        a3, 0x340, a3
                  c.and        s1, s1
                  mul          t5, s9, s9
                  sllw         s1, t5, s2
                  lbu          s1, -7(t3)
                  lbu          s11, 12(t3)
                  sra          s2, s1, s1
                  ori          s11, s9, 861
                  sb           t5, -2(t3)
                  lwu          s2, 3(t3)
                  srai         a3, s9, 52
                  sb           s1, 2(t3)
                  lb           t5, 0(t3)
                  csrrw        s9, 0x340, s1
                  c.ebreak;c.nop;
                  c.sub        s1, s1
                  lb           t5, 16(t3)
                  xori         a3, t5, 133
                  lbu          s1, 6(t3)
                  rem          s11, s11, a3
                  or           t5, s1, s1
                  sw           s11, -5(t3) #end riscv_hazard_instr_stream_10
                  la           a1, region_0+1676 #start load_store_instr_stream_1
                  la           ra, region_1+1276 #start load_store_instr_stream_0
                  sb           s8, -93(a1)
                  lhu          zero, 226(a1)
                  lb           tp, 69(ra)
                  sb           ra, 178(a1)
                  lb           t1, 202(ra)
                  lbu          gp, -73(a1)
                  lhu          a6, -22(ra)
                  sh           s0, -52(a1)
                  lb           s6, -157(ra)
                  lw           a2, 152(ra)
                  lb           s8, 69(a1)
                  lbu          s5, 103(ra)
                  lbu          a6, -237(a1)
                  sh           s8, -184(ra)
                  lbu          s0, 85(a1) #end load_store_instr_stream_1
                  lb           tp, -69(ra) #end load_store_instr_stream_0
                  la           s5, region_1+743 #start riscv_load_store_hazard_instr_stream_8
                  lh           a7, 51(s5)
                  lb           s0, 51(s5)
                  lb           s1, 22(s5)
                  lbu          a3, 38(s5)
                  lhu          t6, 19(s5)
                  sb           t3, -6(s5)
                  lb           a4, -6(s5)
                  lbu          sp, -40(s5)
                  sb           s9, -40(s5)
                  or           s6, s7, s6
                  lb           a4, -40(s5)
                  xori         gp, ra, 1526
                  lb           a0, -40(s5)
                  .4byte 0x00100073 # ebreak
                  sb           s11, -22(s5)
                  lhu          t2, 21(s5)
                  c.srli       a0, 16
                  lw           s10, 21(s5)
                  lh           t2, 21(s5)
                  and          s0, s3, t4
                  lw           zero, 21(s5)
                  lw           s9, 61(s5)
                  lb           s2, -2(s5)
                  sb           s7, 60(s5)
                  fence
                  and          a4, tp, s2
                  sb           t4, 60(s5) #end riscv_load_store_hazard_instr_stream_8
                  la           sp, region_0+580 #start riscv_hazard_instr_stream_1
                  c.add        a1, t2
                  sh           a1, 598(sp)
                  srl          t2, t1, a1
                  lbu          s2, -457(sp)
                  c.srai       a5, 16
                  .4byte 0x00100073 # ebreak
                  slt          t2, s2, s0
                  c.srli       a5, 16
                  lbu          t1, 1157(sp)
                  sb           s0, 945(sp)
                  sllw         t2, a1, s0
                  ld           s0, 1356(sp)
                  sub          t2, t1, s0
                  lhu          s2, -50(sp)
                  lhu          a1, -330(sp)
                  fence.i
                  sb           t2, 1131(sp)
                  c.xor        s0, s0
                  lbu          s0, 45(sp)
                  slti         t1, s0, -1421
                  lw           t1, 172(sp)
                  lbu          t2, 909(sp)
                  sb           s2, -109(sp)
                  xor          s2, a1, a5
                  lh           a1, 1018(sp)
                  div          a1, a1, s2
                  lb           t2, 1359(sp)
                  srai         t1, t1, 34
                  sltu         s0, s0, t2
                  c.addi       a1, -1
                  div          s2, a5, s0
                  ori          t1, s2, -1174
                  srlw         t1, a1, t2
                  lbu          t1, 466(sp)
                  ld           a1, 60(sp)
                  c.addiw      s0, -1
                  c.srai       a5, 17
                  srl          t1, s2, a1
                  sb           a5, -447(sp) #end riscv_hazard_instr_stream_1
                  la           t6, region_0+147 #start load_store_instr_stream_0
                  la           a4, region_0+1307 #start load_store_instr_stream_1
                  lhu          sp, 7(a4)
                  lbu          a2, 3(t6)
                  lbu          ra, 2(a4)
                  la           s11, region_0+1949 #start load_store_instr_stream_2
                  lhu          a1, -3(a4)
                  sb           s1, -62(s11)
                  la           a5, region_0+700 #start load_store_instr_stream_3
                  lb           t2, -2(t6)
                  lb           s5, -19(a5)
                  lh           zero, 10(a5)
                  lbu          t4, -4(s11)
                  lbu          t4, 1(a4)
                  lb           s6, 16(a4)
                  sh           s1, 192(a5)
                  lbu          s2, -159(a5)
                  lb           a0, -2(t6)
                  lhu          t4, 70(a5)
                  sb           tp, 16(s11)
                  lbu          gp, -2(a4)
                  lb           a2, -23(s11)
                  sb           gp, -46(s11)
                  sb           s6, -2(t6)
                  sh           a3, -1(a4)
                  lhu          a7, 0(a5) #end load_store_instr_stream_3
                  sb           s0, 10(t6)
                  lb           s1, -10(s11) #end load_store_instr_stream_2
                  lb           s8, 7(a4) #end load_store_instr_stream_1
                  lb           a3, 9(t6) #end load_store_instr_stream_0
                  la           tp, region_1+948 #start riscv_hazard_instr_stream_7
                  c.srai       a1, 1
                  slliw        a0, sp, 22
                  lb           a7, 911(tp)
                  lhu          a0, -624(tp)
                  sb           a1, -119(tp)
                  sltu         s2, sp, sp
                  slli         a0, s1, 30
                  csrrw        a7, 0x340, a7
                  lb           s2, 21(tp)
                  slliw        a0, a0, 24
                  auipc        sp, 834570
                  lbu          a1, 738(tp)
                  c.lui        a0, 20
                  c.nop
                  sb           a7, -375(tp)
                  lbu          s1, -527(tp)
                  sb           sp, -167(tp)
                  lb           a0, 208(tp)
                  addi         a1, a7, -1444
                  lbu          a0, 283(tp)
                  lbu          s1, -577(tp)
                  lw           a0, -20(tp)
                  c.srli       a0, 11
                  sh           a0, 274(tp)
                  lbu          s2, -687(tp)
                  lbu          a7, -635(tp)
                  srliw        sp, a0, 14
                  c.addw       s1, a0
                  sb           sp, 320(tp)
                  lb           a0, 832(tp)
                  sb           a0, -687(tp)
                  lb           s1, 703(tp)
                  fence.i
                  sb           a1, 171(tp)
                  sb           a1, 923(tp)
                  sb           a7, 248(tp)
                  lb           s1, 966(tp)
                  divuw        sp, a0, sp
                  sd           a0, -948(tp)
                  sw           s2, 252(tp)
                  c.addiw      a7, 0
                  sltiu        s2, a7, -904
                  lbu          a0, -135(tp) #end riscv_hazard_instr_stream_7
                  la           t6, region_0+1011 #start load_store_instr_stream_0
                  lbu          s9, 27(t6)
                  sb           s9, -64(t6)
                  sd           s3, -59(t6)
                  la           t5, region_0+1389 #start load_store_instr_stream_2
                  la           s0, region_0+1592 #start load_store_instr_stream_1
                  lb           s2, 8(t5)
                  lh           t1, 10(s0)
                  sb           s1, -13(t6)
                  lbu          sp, -12(t6)
                  lbu          s8, 0(t5)
                  lbu          zero, -12(s0)
                  lbu          s11, 6(t6)
                  lbu          tp, -12(t5)
                  lh           a6, 10(s0)
                  sb           tp, -44(t6)
                  sh           t0, -45(t6)
                  sb           a0, 4(t5)
                  lh           a4, 6(s0)
                  sw           a5, 15(t5)
                  sd           a2, 3(t5)
                  lbu          s5, -11(t5) #end load_store_instr_stream_2
                  lhu          ra, -14(s0)
                  lb           gp, -20(t6)
                  sw           s7, -8(s0) #end load_store_instr_stream_1
                  lb           gp, -49(t6) #end load_store_instr_stream_0
                  la           gp, region_1+848 #start load_store_instr_stream_0
                  la           t6, region_0+732 #start load_store_instr_stream_1
                  lbu          t2, 11(t6)
                  sh           t0, 26(gp)
                  sh           t1, 54(t6)
                  lb           sp, 41(gp)
                  sb           s3, 52(t6)
                  lb           t3, 28(t6)
                  lb           a7, 23(gp)
                  sb           tp, 37(t6)
                  lh           s6, 28(gp)
                  sb           a2, -4(t6) #end load_store_instr_stream_1
                  lb           s3, -22(gp) #end load_store_instr_stream_0
main_19:          jal          s6, 7f
0:                jal          s10, 10f
1:                jal          ra, 9f
2:                c.j          1b
3:                c.j          6f
4:                jal          ra, 8f
5:                jal          t6, 0b
6:                jal          a2, 2b
7:                jal          t1, 4b
8:                jal          t1, 3b
9:                jal          t6, 5b
10:               or           a5, s6, tp
                  addi         a1, zero, -8 #init loop 0 counter
                  slli         s5, s10, 11
                  addi         zero, zero, 0 #init loop 0 limit
                  csrrci       a0, 0x340, 2
                  addw         a0, a0, a6
                  fence
                  slli         t4, s1, 31
                  xor          a3, s6, zero
                  sub          s2, a1, ra
                  c.addiw      s9, -1
                  sraw         t5, t6, sp
                  c.addw       s1, a3
main_53_0_t:      c.and        a5, a1
                  srl          s3, zero, s5
                  addi         a1, a1, 8 #update loop 0 counter
                  divw         t2, s6, s11
                  or           a4, tp, s4
                  sltu         t2, ra, sp
                  .4byte 0x00100073 # ebreak
                  srli         gp, tp, 31
                  c.mv         gp, t6
                  c.beqz       a1, main_53_0_t #branch for loop 0
                  csrrwi       s0, 0x340, 30
main_16:          jal          s6, 0f
0:                c.j          1f
1:                c.j          5f
2:                jal          ra, 11f
3:                c.j          12f
4:                jal          a5, 7f
5:                jal          ra, 10f
6:                c.j          9f
7:                c.j          3b
8:                c.j          13f
9:                jal          ra, 2b
10:               c.j          4b
11:               c.j          8b
12:               jal          ra, 6b
13:               mulh         s0, s5, s7
main_25:          jal          s6, 4f
0:                c.j          1f
1:                jal          gp, 30f
2:                jal          ra, 18f
3:                c.j          9f
4:                jal          t3, 6f
5:                c.j          27f
6:                jal          ra, 2b
7:                jal          ra, 22f
8:                c.j          3b
9:                c.j          13f
10:               c.j          29f
11:               c.j          16f
12:               c.j          0b
13:               jal          t1, 21f
14:               jal          ra, 20f
15:               jal          ra, 28f
16:               jal          t3, 17f
17:               jal          ra, 24f
18:               jal          t2, 15b
19:               jal          a7, 14b
20:               jal          s1, 26f
21:               jal          ra, 25f
22:               jal          ra, 19b
23:               jal          sp, 7b
24:               c.j          10b
25:               jal          t6, 11b
26:               jal          ra, 5b
27:               jal          ra, 12b
28:               jal          tp, 8b
29:               jal          s9, 23b
30:               csrrc        s5, 0x340, s0
                  la           sp, region_1+890 #start riscv_load_store_rand_instr_stream_12
                  c.or         a2, s0
                  lbu          a6, -2(sp)
                  lbu          t4, 13(sp)
                  lb           a6, 0(sp)
                  c.or         a5, a2
                  xor          t5, s10, s1
                  lbu          gp, 13(sp)
                  lbu          gp, 13(sp)
                  slliw        s2, a3, 15
                  lb           a4, -5(sp)
                  lbu          s10, 15(sp)
                  sb           zero, 11(sp)
                  lw           tp, -2(sp)
                  sraiw        s8, t2, 28
                  lb           s8, 10(sp)
                  lbu          s9, -15(sp)
                  lb           tp, 15(sp)
                  lb           t5, -11(sp)
                  lw           a4, -6(sp)
                  lbu          a1, 3(sp)
                  c.srai       s0, 13
                  sraiw        a3, s10, 27
                  slli         a0, s0, 0
                  addw         zero, s11, t0
                  mulhu        ra, t0, a6
                  sb           s11, -1(sp)
                  lhu          ra, -10(sp)
                  c.slli       a3, 7
                  lbu          t2, -11(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_0+140 #start riscv_load_store_rand_instr_stream_1
                  lh           zero, -76(sp)
                  sb           a1, 1197(sp)
                  nop
                  mulh         s2, s9, s9
                  c.and        a1, s1
                  lw           tp, 368(sp)
                  sraw         s3, a6, a4
                  lh           t6, 1334(sp)
                  sb           s0, 533(sp)
                  srli         s11, ra, 17
                  div          s2, a6, t3
                  lwu          t4, 68(sp)
                  lb           s10, -75(sp)
                  c.or         a2, a2
                  srai         gp, t0, 60
                  addi         zero, tp, -1773
                  lbu          t6, 1301(sp)
                  c.or         a1, a1
                  sll          s10, s1, t0
                  lb           a6, 17(sp)
                  lbu          s1, 1018(sp)
                  divw         a0, s7, t4
                  addi         t1, t5, -744
                  subw         s8, s6, s3
                  divu         a6, s7, t2
                  .4byte 0x00100073 # ebreak
                  lb           a5, 567(sp)
                  sb           a3, 495(sp)
                  c.srai       a4, 13
                  lbu          a5, 1030(sp) #end riscv_load_store_rand_instr_stream_1
                  la           s8, region_1+1617 #start riscv_load_store_hazard_instr_stream_2
                  lbu          t3, -2(s8)
                  sh           t0, 9(s8)
                  lhu          a5, 9(s8)
                  sb           t5, 9(s8)
                  lb           s5, 9(s8)
                  lbu          ra, 9(s8)
                  sh           s3, 9(s8)
                  lhu          a5, 9(s8)
                  lbu          t3, 4(s8)
                  sraiw        a2, t3, 16
                  sub          a3, ra, t3
                  sb           s8, 16(s8)
                  sb           a7, 16(s8)
                  lbu          s2, -5(s8)
                  lbu          tp, -5(s8)
                  sb           s5, -14(s8)
                  lbu          t6, -14(s8)
                  ori          t1, gp, -1541
                  sb           s2, 1(s8)
                  lh           s6, 1(s8)
                  sh           a0, 1(s8) #end riscv_load_store_hazard_instr_stream_2
main_22:          jal          s6, 4f
0:                jal          ra, 26f
1:                jal          ra, 0b
2:                jal          s3, 20f
3:                c.j          18f
4:                c.j          25f
5:                jal          t1, 24f
6:                jal          s10, 13f
7:                jal          t1, 22f
8:                c.j          6b
9:                c.j          7b
10:               c.j          14f
11:               jal          a5, 1b
12:               jal          ra, 15f
13:               jal          s1, 9b
14:               c.j          8b
15:               c.j          17f
16:               c.j          19f
17:               c.j          3b
18:               c.j          11b
19:               jal          t1, 12b
20:               jal          s2, 27f
21:               c.j          16b
22:               c.j          5b
23:               jal          ra, 2b
24:               jal          t4, 23b
25:               jal          t3, 21b
26:               jal          sp, 10b
27:               c.or         a0, a4
                  la           sp, region_0+1860 #start riscv_hazard_instr_stream_2
                  sll          s2, s3, a2
                  c.swsp       a2, 48(sp)
                  slli         t4, a2, 42
                  divuw        a0, a1, a0
                  c.addw       a0, a1
                  c.srli       a1, 22
                  sb           a0, -49(sp)
                  csrrsi       s2, 0x340, 0
                  sw           a0, -8(sp)
                  lhu          t4, 26(sp)
                  mulw         t4, a1, s3
                  sb           s2, -35(sp)
                  .4byte 0x00100073 # ebreak
                  c.lwsp       a2, 8(sp)
                  mulhu        s2, a0, a1
                  c.addi       s3, -1
                  c.ebreak;c.nop;
                  divuw        s2, a1, a2
                  sb           a0, 21(sp)
                  lb           a0, -11(sp)
                  c.lwsp       a2, 16(sp)
                  nop
                  sraiw        a0, t4, 11
                  sra          s2, a0, a2
                  lbu          t4, -25(sp)
                  sb           s3, 17(sp)
                  mulhsu       a1, s2, t4
                  slli         a1, a0, 29
                  c.addi       t4, -1
                  slliw        s2, a1, 16
                  remw         a0, t4, t4
                  lhu          s3, -64(sp)
                  c.ebreak;c.nop;
                  lhu          a1, -44(sp)
                  and          s2, t4, s3
                  srlw         a0, a1, a1
                  c.subw       a0, a1
                  sll          a2, t4, a2
                  sh           a0, -40(sp)
                  lb           s2, -20(sp)
                  sh           t4, -64(sp)
                  addw         s3, a2, s2
                  sraiw        a1, a0, 11
                  lb           a0, -18(sp)
                  lh           t4, -36(sp) #end riscv_hazard_instr_stream_2
                  la           a3, region_0+810 #start load_store_instr_stream_2
                  la           s8, region_0+1973 #start load_store_instr_stream_1
                  lwu          t5, -1109(s8)
                  la           s10, region_0+1199 #start load_store_instr_stream_3
                  la           s1, region_0+801 #start load_store_instr_stream_0
                  lbu          tp, -9(a3)
                  sb           a0, -10(s10)
                  lb           tp, 1(s10)
                  lhu          t4, 15(s10)
                  sd           a5, -509(s8)
                  lb           gp, 41(s1)
                  lbu          s0, 17(a3)
                  lb           t1, -2(s10)
                  lb           t4, 12(a3)
                  lbu          s11, -10(s10)
                  lb           zero, -3(s10)
                  lb           a0, -132(s1)
                  lb           tp, -806(s8)
                  sb           s10, 30(s1)
                  lb           t3, -6(s10)
                  sh           s9, 11(s10)
                  sd           a6, -241(s1)
                  lb           s2, -4(s10)
                  lbu          s2, -1079(s8)
                  lbu          t5, -1390(s8)
                  sw           ra, -529(s8)
                  sb           ra, -84(s1)
                  sb           s9, -5(a3)
                  sb           a1, -12(s10) #end load_store_instr_stream_3
                  sd           s10, -589(s8)
                  lb           t5, -1322(s8)
                  lb           tp, -57(s1)
                  sb           s1, 20(a3) #end load_store_instr_stream_2
                  sh           zero, 9(s8) #end load_store_instr_stream_1
                  lb           a1, -220(s1) #end load_store_instr_stream_0
                  la           a3, region_1+1630 #start riscv_load_store_hazard_instr_stream_4
                  sb           t0, 15(a3)
                  lb           s6, -15(a3)
                  remuw        a6, s4, sp
                  sb           t2, -15(a3)
                  lbu          s8, -11(a3)
                  remuw        s0, t6, s9
                  lwu          ra, -14(a3)
                  lb           t1, -12(a3)
                  lhu          sp, -12(a3)
                  lb           a1, -12(a3)
                  lb           gp, -15(a3)
                  sb           ra, 9(a3)
                  lb           a6, -13(a3)
                  lb           zero, 5(a3)
                  sb           a7, 8(a3)
                  sh           s7, -12(a3) #end riscv_load_store_hazard_instr_stream_4
                  la           a2, region_1+1284 #start load_store_instr_stream_0
                  la           s2, region_0+554 #start load_store_instr_stream_1
                  lbu          a4, -11(s2)
                  lhu          t5, 8(s2)
                  lbu          t5, -10(a2)
                  lb           gp, 2(a2)
                  lbu          s9, -5(s2)
                  sh           t1, 16(s2)
                  lbu          a0, 10(a2)
                  lbu          t3, 6(a2)
                  sb           s5, -5(s2) #end load_store_instr_stream_1
                  c.lw         a1, 8(a2) #end load_store_instr_stream_0
                  la           ra, region_1+734 #start load_store_instr_stream_1
                  la           a7, region_1+599 #start load_store_instr_stream_2
                  la           s0, region_1+183 #start load_store_instr_stream_0
                  sw           s1, -3(a7)
                  sb           s4, -24(s0)
                  lb           gp, 11(a7)
                  lh           t4, 0(ra)
                  lb           t4, -16(a7)
                  lh           t4, -43(s0)
                  lh           tp, 156(ra)
                  lhu          a4, -1(a7)
                  sb           s5, 107(ra)
                  sb           t2, -32(s0)
                  lw           t3, -11(s0)
                  sb           a3, 42(s0)
                  sb           s3, 2(a7)
                  lbu          s8, -24(s0)
                  lb           t2, -16(a7)
                  lh           t2, 7(a7)
                  lb           a2, 11(ra)
                  lbu          s5, -5(a7)
                  sb           a0, -3(s0)
                  sb           a4, -12(a7) #end load_store_instr_stream_2
                  lwu          sp, -14(ra) #end load_store_instr_stream_1
                  lb           s9, 22(s0) #end load_store_instr_stream_0
                  la           a0, region_1+1547 #start load_store_instr_stream_1
                  la           s11, region_0+377 #start load_store_instr_stream_0
                  lb           tp, -64(a0)
                  lbu          t4, -250(s11)
                  sb           s5, 39(a0)
                  sb           a5, -140(s11)
                  lbu          s10, -67(s11)
                  sb           a6, -8(a0)
                  lh           t4, -129(s11)
                  lh           tp, 27(a0)
                  sh           t1, 41(a0)
                  sb           s9, -200(s11)
                  lh           t4, -41(a0)
                  sb           s10, -49(a0)
                  sb           t5, 11(s11)
                  sb           a1, 58(s11)
                  lb           t5, -28(a0)
                  lbu          s10, -188(s11)
                  sb           t0, -58(a0) #end load_store_instr_stream_1
                  lbu          a7, 120(s11)
                  lb           a2, 238(s11) #end load_store_instr_stream_0
                  addi         s11, zero, -2 #init loop 1 counter
                  and          s8, zero, s10
                  c.lui        s8, 19
                  addi         a4, zero, -10 #init loop 1 limit
main_56_1_t:      c.li         s10, -1
                  c.subw       a5, a2
                  addi         s11, s11, -9 #update loop 1 counter
                  addi         gp, zero, -10 #init loop 0 counter
                  slti         a0, t1, -226
                  addi         tp, zero, -11 #init loop 0 limit
main_56_0_t:      c.mv         a2, a3
                  c.srli       a3, 11
                  sll          a0, t0, a1
                  addi         gp, gp, -4 #update loop 0 counter
                  bge          gp, tp, main_56_0_t #branch for loop 0
                  bge          s11, a4, main_56_1_t #branch for loop 1
                  c.addi4spn   a2, sp, 944
                  la           s9, region_1+1225 #start riscv_load_store_hazard_instr_stream_10
                  c.sub        s1, a1
                  lb           t3, 41(s9)
                  lh           tp, 41(s9)
                  sb           s11, -34(s9)
                  lhu          s10, 51(s9)
                  sll          sp, s6, s8
                  fence.i
                  sb           a7, -4(s9)
                  sb           t1, -53(s9)
                  sra          ra, s1, zero
                  sh           s6, -11(s9)
                  csrrci       s6, 0x340, 23
                  lb           s10, -12(s9)
                  mul          s2, a3, s8
                  sb           t5, 60(s9)
                  rem          a1, s7, s9
                  lhu          a6, 5(s9) #end riscv_load_store_hazard_instr_stream_10
                  la           sp, region_0+3 #start riscv_load_store_hazard_instr_stream_5
                  mulhsu       ra, t4, t4
                  lhu          t5, 99(sp)
                  lwu          t1, 85(sp)
                  lhu          s5, 187(sp)
                  c.srli       a2, 20
                  lh           a2, 131(sp)
                  lbu          a2, 204(sp)
                  lbu          t6, 156(sp)
                  sb           t6, 242(sp)
                  lbu          s3, 242(sp)
                  lb           a6, 78(sp)
                  lbu          s0, 78(sp)
                  divu         t2, t3, s3
                  lbu          t5, 78(sp)
                  lb           a2, 78(sp) #end riscv_load_store_hazard_instr_stream_5
                  addi         s10, zero, 3 #init loop 1 counter
                  addi         s11, zero, 7 #init loop 1 limit
                  csrrci       s5, 0x340, 14
main_59_1_t:      c.sub        s1, a5
                  addi         s10, s10, 5 #update loop 1 counter
                  addi         t2, zero, 5 #init loop 0 counter
                  c.srai       a2, 25
                  addi         sp, zero, 3 #init loop 0 limit
main_59_0_t:      mulw         gp, a6, s3
                  andi         s8, s8, -1332
                  mulw         tp, ra, t2
                  addi         t2, t2, -1 #update loop 0 counter
                  bgeu         t2, sp, main_59_0_t #branch for loop 0
                  blt          s10, s11, main_59_1_t #branch for loop 1
                  sraw         a3, zero, s6
main_17:          jal          s6, 18f
0:                jal          ra, 2f
1:                jal          ra, 13f
2:                c.j          7f
3:                jal          gp, 4f
4:                c.j          12f
5:                jal          a1, 14f
6:                c.j          16f
7:                jal          ra, 20f
8:                jal          ra, 6b
9:                c.j          1b
10:               jal          ra, 9b
11:               c.j          0b
12:               jal          ra, 11b
13:               jal          ra, 15f
14:               c.j          3b
15:               c.j          8b
16:               jal          ra, 17f
17:               jal          ra, 19f
18:               c.j          10b
19:               jal          ra, 5b
20:               and          s9, s2, t1
                  la           a2, region_1+721 #start riscv_hazard_instr_stream_8
                  xori         t6, t1, -1883
                  lbu          a0, 158(a2)
                  lh           t1, 51(a2)
                  lbu          t6, -48(a2)
                  lb           t1, -151(a2)
                  c.mv         s0, a0
                  ori          s9, a0, 118
                  divw         s0, t6, s0
                  lh           s0, -71(a2)
                  andi         s0, t6, 1896
                  csrrci       t1, 0x340, 0
                  srai         t1, s9, 52
                  lhu          t6, 245(a2)
                  sb           t1, -209(a2)
                  c.sub        s0, s0
                  sb           s0, -196(a2)
                  addi         t1, t1, 1973
                  sb           t1, 172(a2)
                  csrrci       t1, 0x340, 0
                  add          t6, s9, t1
                  and          t6, t6, t1
                  lh           t6, -5(a2)
                  lb           a5, 180(a2)
                  lbu          t1, -92(a2)
                  sll          a0, s9, t1
                  lb           t1, 184(a2)
                  lbu          a5, -243(a2)
                  sllw         t1, s0, a5
                  csrrsi       a5, 0x340, 23
                  and          s9, s9, a5
                  mulhu        t1, s0, a0
                  lh           a0, -19(a2)
                  lb           a0, -57(a2)
                  lb           t1, -6(a2)
                  c.srli       a5, 16
                  sb           t6, 58(a2)
                  lh           a0, 177(a2)
                  sb           a0, -107(a2)
                  lb           s0, -212(a2)
                  ori          s9, t6, -557
                  sb           a5, -43(a2)
                  c.addw       s0, s0
                  lbu          s0, -94(a2)
                  subw         s0, t6, a5
                  sb           s9, -130(a2)
                  lh           s0, -35(a2)
                  sraiw        s9, t6, 31
                  sw           a5, 19(a2)
                  lb           t6, -228(a2)
                  sh           a0, 213(a2)
                  remu         s9, s9, t6
                  lbu          a5, 84(a2) #end riscv_hazard_instr_stream_8
                  la           a4, region_1+783 #start load_store_instr_stream_0
                  la           s3, region_1+522 #start load_store_instr_stream_1
                  lbu          a6, -19(a4)
                  lbu          s9, -127(s3)
                  la           a3, region_1+1552 #start load_store_instr_stream_4
                  lh           ra, -52(a3)
                  la           t4, region_1+1712 #start load_store_instr_stream_2
                  la           s11, region_1+37 #start load_store_instr_stream_3
                  lbu          ra, -3(s11)
                  sh           t2, 516(s3)
                  lb           a5, 26(a4)
                  lbu          a1, 157(a4)
                  lhu          t3, 142(t4)
                  sb           t6, 30(a4)
                  sh           a0, -2(t4)
                  lhu          s6, -8(a3)
                  lh           s9, -13(s11)
                  sb           s5, -248(s3)
                  sh           t3, -228(s3)
                  sb           a0, -77(a3)
                  lbu          s2, 36(a4)
                  sb           a0, 250(s11)
                  lbu          a2, 443(s3)
                  lb           t1, -59(a3)
                  lbu          a5, -209(s3)
                  lhu          t5, 162(t4)
                  lwu          t1, -184(t4)
                  lhu          s9, 59(s11)
                  sb           t3, -251(a3)
                  lb           a1, 49(a4)
                  sh           s8, 202(t4)
                  sb           t1, 213(s11)
                  sb           a6, 56(a3)
                  lb           zero, 10(a4)
                  lb           s0, 125(a3)
                  lb           a1, 143(s11)
                  sb           s3, 208(a4)
                  lb           t5, 1452(s3)
                  lb           t2, 74(a3) #end load_store_instr_stream_4
                  lb           s10, 629(s3) #end load_store_instr_stream_1
                  lb           a6, -94(t4) #end load_store_instr_stream_2
                  lhu          a7, 181(s11) #end load_store_instr_stream_3
                  sb           s3, -34(a4) #end load_store_instr_stream_0
                  addi         a2, zero, 3 #init loop 1 counter
                  lui          a6, 770585
                  fence
                  addi         zero, zero, 0 #init loop 1 limit
                  srlw         a1, a5, a2
                  c.slli       s11, 7
                  sub          s5, s6, t2
main_60_1_t:      sltu         a4, t4, a7
                  c.xor        a3, s0
                  addi         a2, a2, -3 #update loop 1 counter
                  remw         s3, a7, s10
                  lui          s11, 999311
                  addi         a5, zero, -9 #init loop 0 counter
                  andi         gp, gp, 1196
                  fence.i
                  srl          t2, ra, s9
                  addi         s9, zero, -7 #init loop 0 limit
                  andi         s0, t0, 693
                  sra          s8, gp, s5
                  .4byte 0x00100073 # ebreak
                  slti         t5, zero, -451
main_60_0_t:      c.lui        s1, 2
                  c.lui        ra, 14
                  csrrs        s11, 0x340, s9
                  c.srai       a3, 28
                  addi         a5, a5, 8 #update loop 0 counter
                  auipc        a7, 282654
                  blt          a5, s9, main_60_0_t #branch for loop 0
                  c.beqz       a2, main_60_1_t #branch for loop 1
                  remw         a1, a2, t3
main_23:          jal          s6, 29f
0:                c.j          12f
1:                c.j          27f
2:                c.j          5f
3:                c.j          30f
4:                jal          t1, 17f
5:                c.j          25f
6:                c.j          16f
7:                jal          t1, 23f
8:                c.j          4b
9:                jal          ra, 2b
10:               c.j          6b
11:               c.j          1b
12:               c.j          7b
13:               c.j          11b
14:               jal          s1, 10b
15:               jal          ra, 26f
16:               jal          t1, 3b
17:               jal          ra, 14b
18:               jal          t1, 8b
19:               jal          ra, 24f
20:               c.j          15b
21:               c.j          18b
22:               c.j          0b
23:               c.j          20b
24:               jal          ra, 21b
25:               jal          ra, 13b
26:               c.j          9b
27:               c.j          28f
28:               c.j          19b
29:               c.j          22b
30:               slt          s1, t0, a6
                  la           t6, region_0+1701 #start riscv_load_store_hazard_instr_stream_11
                  sb           t6, -76(t6)
                  lbu          s5, -76(t6)
                  lbu          a6, -76(t6)
                  lbu          a4, -76(t6)
                  lb           zero, -76(t6)
                  lbu          a4, -76(t6)
                  sb           sp, -76(t6)
                  sb           a1, -76(t6)
                  lbu          t4, 112(t6)
                  sb           a0, 112(t6)
                  slli         t1, a3, 43
                  csrrci       t4, 0x340, 19
                  lbu          s1, 112(t6)
                  sb           tp, 112(t6)
                  lbu          zero, 112(t6)
                  andi         s6, a4, -530
                  xor          s10, zero, t0
                  sb           a1, 112(t6)
                  lb           t5, 112(t6) #end riscv_load_store_hazard_instr_stream_11
                  la           tp, region_1+881 #start riscv_hazard_instr_stream_3
                  lb           a0, -220(tp)
                  c.addi       a2, -1
                  mulhsu       s6, s6, a0
                  sb           a7, 35(tp)
                  sltiu        a7, a0, -1244
                  divu         a7, s6, s2
                  lwu          a2, 119(tp)
                  mulhu        s6, a0, a7
                  c.and        a2, a2
                  lb           a0, 188(tp)
                  sltiu        a0, s6, 186
                  lb           s2, -21(tp)
                  c.srai       a0, 27
                  sb           a0, -36(tp)
                  sb           t2, 34(tp)
                  addi         s6, a2, 90
                  sb           a2, 26(tp)
                  c.mv         a2, s6
                  sw           a7, 155(tp)
                  slti         t2, s2, 403
                  lbu          a2, -58(tp)
                  c.nop
                  slt          a7, s2, a0
                  auipc        s2, 546491
                  sll          a7, s2, s2
                  c.ebreak;c.nop;
                  c.slli       a0, 21
                  lbu          t2, -174(tp)
                  lb           s6, -214(tp)
                  sb           a7, -180(tp)
                  lb           a7, 4(tp)
                  c.add        a7, t2
                  sb           s6, -11(tp)
                  sb           a2, -120(tp)
                  rem          a2, a7, s6
                  remu         s6, a7, t2
                  lbu          s6, 28(tp) #end riscv_hazard_instr_stream_3
                  la           sp, region_1+557 #start riscv_load_store_rand_instr_stream_10
                  lb           s6, 1066(sp)
                  lb           s11, 1031(sp)
                  lhu          t5, 79(sp)
                  csrrsi       s8, 0x340, 22
                  sb           a1, 782(sp)
                  sb           t2, 925(sp)
                  csrrci       s3, 0x340, 0
                  lbu          a4, -408(sp)
                  srai         a5, t4, 50
                  sb           a1, 1199(sp)
                  lbu          a3, 673(sp)
                  lb           a2, 663(sp)
                  sw           t1, 1363(sp)
                  xori         t3, t2, -1480
                  lb           a7, -360(sp)
                  remw         t2, s3, ra
                  lb           tp, -463(sp)
                  lbu          a7, 957(sp)
                  xor          tp, s2, s9
                  fence
                  mulw         s9, s0, s1
                  sb           t2, 351(sp)
                  lb           s3, 78(sp)
                  csrrw        s9, 0x340, s7
                  lui          zero, 336465
                  lh           s11, 371(sp)
                  sb           s1, 293(sp)
                  c.sub        a3, a2
                  sub          t1, tp, t4
                  sb           zero, 246(sp) #end riscv_load_store_rand_instr_stream_10
                  addi         a4, zero, -10 #init loop 0 counter
                  sra          s6, t6, t3
                  sraiw        s2, a5, 29
                  c.andi       s0, -1
                  sub          t6, s0, a4
                  c.addw       a1, a2
                  divw         a6, t0, t3
                  addi         a3, zero, -6 #init loop 0 limit
                  mulh         t6, a4, t1
main_54_0_t:      ori          s5, s1, 1086
                  remu         a6, s5, tp
                  c.srli       s0, 20
                  andi         tp, s6, 1460
                  addi         s5, a3, -581
                  addi         a4, a4, 10 #update loop 0 counter
                  csrrs        s11, 0x340, s7
                  csrrwi       s11, 0x340, 29
                  csrrci       sp, 0x340, 29
                  sraw         s11, s5, sp
                  blt          a4, a3, main_54_0_t #branch for loop 0
                  and          a0, s0, ra
                  la           sp, region_0+177 #start riscv_load_store_rand_instr_stream_3
                  lwu          a6, -1(sp)
                  sub          a0, s1, t6
                  lb           s1, 30(sp)
                  remu         t4, a6, t6
                  auipc        t6, 599941
                  lb           a5, -4(sp)
                  and          s6, t3, a3
                  lbu          a5, 33(sp)
                  sll          t5, s0, t6
                  rem          s11, s4, a5
                  lbu          a2, 46(sp)
                  sb           gp, 16(sp)
                  lb           s3, 29(sp)
                  c.andi       a5, 5
                  sb           s11, 52(sp)
                  slt          a5, a3, tp
                  lbu          s8, 22(sp)
                  sb           a5, -54(sp)
                  sb           a3, 60(sp)
                  sd           sp, 7(sp)
                  csrrs        t6, 0x340, a3
                  srlw         s11, s1, t3
                  sb           ra, 62(sp)
                  sh           s5, 5(sp)
                  lb           a3, 64(sp)
                  slt          a2, a0, a2
                  lb           s9, -18(sp)
                  lbu          ra, 19(sp) #end riscv_load_store_rand_instr_stream_3
                  la           a4, region_1+269 #start load_store_instr_stream_1
                  la           sp, region_0+830 #start load_store_instr_stream_0
                  lhu          zero, -117(a4)
                  lbu          tp, 370(a4)
                  sb           gp, 63(sp)
                  lb           s8, 117(sp)
                  lw           s9, 1059(a4)
                  lbu          s11, 1668(a4)
                  lbu          s6, -77(sp)
                  lhu          a3, 1421(a4)
                  lhu          a5, 194(sp)
                  lh           s0, 1505(a4)
                  lb           t5, -49(sp)
                  lbu          s9, 15(sp)
                  lb           a1, 418(a4) #end load_store_instr_stream_1
                  lw           ra, -154(sp) #end load_store_instr_stream_0
main_13:          jal          s6, 8f
0:                jal          ra, 10f
1:                c.j          6f
2:                c.j          16f
3:                jal          ra, 17f
4:                c.j          11f
5:                c.j          9f
6:                jal          ra, 14f
7:                c.j          12f
8:                c.j          15f
9:                c.j          13f
10:               jal          ra, 18f
11:               jal          ra, 0b
12:               jal          t1, 3b
13:               jal          tp, 4b
14:               jal          ra, 2b
15:               jal          a4, 7b
16:               c.j          5b
17:               c.j          1b
18:               csrrc        gp, 0x340, s2
                  la           s5, region_0+1008 #start load_store_instr_stream_1
                  la           s8, region_1+1138 #start load_store_instr_stream_0
                  lb           t3, -5(s5)
                  sb           gp, -10(s5)
                  lw           zero, 142(s8)
                  lh           a7, -10(s5)
                  lbu          s10, 239(s8)
                  sh           a1, -4(s5)
                  lhu          s2, 28(s8)
                  sb           tp, -15(s5)
                  lbu          t2, -60(s8)
                  lh           sp, -8(s5)
                  sb           a2, 2(s5)
                  lb           a0, 203(s8)
                  sb           s3, 15(s5)
                  lbu          tp, -156(s8)
                  lb           s10, 1(s5)
                  lbu          tp, 11(s5) #end load_store_instr_stream_1
                  lhu          t6, 36(s8) #end load_store_instr_stream_0
                  la           s11, region_0+453 #start riscv_load_store_rand_instr_stream_11
                  sltiu        t2, s4, 1375
                  csrrci       a7, 0x340, 9
                  srl          s3, s2, gp
                  divuw        s8, s6, a1
                  sb           t0, 102(s11)
                  csrrci       s9, 0x340, 0
                  srl          t3, a0, gp
                  lb           a2, 1100(s11)
                  sltu         a2, sp, sp
                  c.srai       a2, 23
                  c.addi       t6, -1
                  rem          t5, s2, s3
                  lb           zero, 518(s11)
                  srli         a5, s10, 12
                  c.subw       a3, a3
                  csrrci       s10, 0x340, 18
                  sb           sp, 372(s11)
                  lb           a6, -83(s11)
                  lhu          s5, -129(s11)
                  addw         a0, a4, t3
                  c.addw       a3, a3
                  subw         a1, ra, ra
                  lbu          t5, 394(s11)
                  c.subw       a3, a4
                  sh           s0, -331(s11)
                  remu         gp, a7, a4
                  lbu          t4, 496(s11)
                  sh           tp, 829(s11)
                  csrrwi       t6, 0x340, 4
                  sraiw        a6, s9, 12
                  sb           a6, 725(s11) #end riscv_load_store_rand_instr_stream_11
                  la           t6, region_1+1918 #start load_store_instr_stream_2
                  la           s3, region_1+1535 #start load_store_instr_stream_3
                  la           a1, region_1+1575 #start load_store_instr_stream_1
                  la           a6, region_1+1920 #start load_store_instr_stream_0
                  lb           t2, -603(t6)
                  sb           t3, -1376(a1)
                  lb           ra, -78(a6)
                  lh           s11, -84(a6)
                  lb           t4, -4(s3)
                  la           a4, region_1+1833 #start load_store_instr_stream_4
                  lbu          a7, -1363(t6)
                  sb           s8, -535(t6)
                  lh           s10, -1016(t6)
                  lbu          a3, 2(s3)
                  sb           s10, -316(a1)
                  lh           s5, -63(a4)
                  lwu          a3, -1041(a4)
                  sh           s10, -1108(t6)
                  lb           gp, -366(a4)
                  lhu          tp, -2(t6)
                  lbu          a2, -195(a6)
                  lbu          t2, -1047(a1)
                  lbu          zero, -269(t6)
                  sb           ra, 35(a6)
                  lhu          ra, -138(a6)
                  lhu          a5, -1(s3)
                  lbu          ra, 186(a1)
                  lbu          a2, -1089(a4)
                  lhu          t1, -867(a4)
                  lbu          s0, -746(a4)
                  lbu          gp, -421(t6) #end load_store_instr_stream_2
                  sh           a1, -567(a1)
                  lbu          t3, -226(a6)
                  sb           a0, -1(s3)
                  lb           ra, -1367(a4) #end load_store_instr_stream_4
                  lw           s5, 13(a1) #end load_store_instr_stream_1
                  sb           tp, 13(s3) #end load_store_instr_stream_3
                  sb           gp, -55(a6) #end load_store_instr_stream_0
main_15:          jal          s6, 10f
0:                jal          gp, 3f
1:                c.j          14f
2:                jal          a1, 20f
3:                c.j          15f
4:                c.j          12f
5:                c.j          11f
6:                c.j          18f
7:                jal          gp, 19f
8:                jal          ra, 22f
9:                c.j          13f
10:               c.j          6b
11:               jal          ra, 2b
12:               c.j          8b
13:               jal          a2, 0b
14:               c.j          16f
15:               c.j          1b
16:               jal          t1, 4b
17:               jal          ra, 9b
18:               jal          tp, 21f
19:               jal          ra, 17b
20:               jal          ra, 7b
21:               jal          ra, 5b
22:               c.nop
                  la           s3, region_1+800 #start riscv_load_store_rand_instr_stream_5
                  lb           s10, -796(s3)
                  add          gp, s9, s9
                  lb           a1, -653(s3)
                  c.ebreak;c.nop;
                  csrrci       t6, 0x340, 17
                  sltiu        zero, a3, -448
                  subw         s8, a3, ra
                  slt          t2, t0, t5
                  lbu          gp, -681(s3)
                  c.li         sp, -1
                  c.addi       s5, -1
                  slli         a6, t5, 53
                  sll          s0, t6, a0
                  sub          a5, s11, zero
                  lh           tp, -262(s3)
                  sraiw        ra, s2, 28
                  lui          s1, 669046
                  c.slli       s9, 16
                  subw         t2, t5, t2
                  or           s10, t5, s11
                  lb           a1, 773(s3)
                  csrrc        s2, 0x340, a0
                  slti         t6, s3, 2018
                  lw           s2, -780(s3)
                  sltiu        s5, gp, -400
                  divuw        zero, tp, a4
                  fence
                  lhu          gp, 214(s3)
                  lb           tp, -781(s3)
                  subw         s9, a7, a4
                  sh           s10, 974(s3)
                  c.andi       a1, -1
                  c.addi       s0, -1
                  csrrc        s10, 0x340, a7
                  fence.i
                  divw         s0, a0, tp
                  c.addi16sp   sp, 80
                  lhu          a2, 906(s3) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_1+1239 #start riscv_hazard_instr_stream_0
                  lbu          a2, -10(sp)
                  lb           s1, 8(sp)
                  sb           a1, 12(sp)
                  lb           a1, 9(sp)
                  sraw         a7, a1, a1
                  lh           a7, -9(sp)
                  mulh         s1, a7, a7
                  lbu          s2, -8(sp)
                  lb           s2, 10(sp)
                  .4byte 0x00100073 # ebreak
                  divw         s2, a2, s2
                  lh           a7, -13(sp)
                  csrrw        s2, 0x340, a7
                  slli         a2, s1, 18
                  lbu          zero, -11(sp)
                  mulw         s2, s1, a2
                  csrrsi       a7, 0x340, 0
                  sb           a2, 7(sp)
                  rem          zero, a7, s2
                  slt          s2, s1, zero
                  lb           s1, -4(sp)
                  sb           a2, -9(sp) #end riscv_hazard_instr_stream_0
                  la           sp, region_0+1730 #start riscv_load_store_rand_instr_stream_6
                  xor          a1, s7, t0
                  lhu          a1, -54(sp)
                  lbu          s2, 42(sp)
                  lb           s1, 12(sp)
                  lb           tp, -55(sp)
                  lbu          t3, 28(sp)
                  slt          s11, s6, ra
                  c.srai       a3, 1
                  mulw         s8, t6, s0
                  srliw        s11, t5, 12
                  lbu          a1, -59(sp)
                  slliw        t1, t0, 31
                  lb           t2, 48(sp)
                  lbu          s10, 27(sp)
                  lbu          zero, 40(sp)
                  sw           a2, 10(sp)
                  srli         s10, t2, 46
                  lb           a1, 33(sp)
                  c.li         s3, 13
                  andi         ra, s5, 1479
                  c.nop
                  lbu          tp, -35(sp)
                  lb           s8, 0(sp)
                  lh           a2, -52(sp)
                  ori          s11, s10, 2019
                  sb           s0, -8(sp)
                  c.subw       a0, a0
                  lbu          a0, -14(sp)
                  c.ebreak;c.nop;
                  lh           a4, -40(sp)
                  lh           t4, -8(sp)
                  sb           s1, -61(sp)
                  sh           s2, 32(sp)
                  srlw         s5, a7, t2
                  lb           a4, 9(sp) #end riscv_load_store_rand_instr_stream_6
                  la           t3, region_0+34 #start riscv_hazard_instr_stream_4
                  lh           a7, 176(t3)
                  or           sp, s3, s3
                  sb           a4, 133(t3)
                  sh           t6, 84(t3)
                  lbu          s2, 213(t3)
                  lb           sp, 149(t3)
                  mulw         a7, a4, a4
                  c.sub        a4, a4
                  lui          sp, 920844
                  lb           sp, 129(t3)
                  srl          s2, s2, s3
                  lbu          s3, 213(t3)
                  lb           a4, 199(t3)
                  lbu          s2, 158(t3)
                  sltiu        s2, sp, 29
                  sb           a7, -31(t3)
                  sub          a7, t6, s3
                  sb           s3, 206(t3)
                  lb           a4, 207(t3)
                  c.srai       a4, 2
                  .4byte 0x00100073 # ebreak
                  lhu          sp, 0(t3)
                  csrrsi       sp, 0x340, 0
                  lbu          a7, 213(t3)
                  c.lui        a4, 13
                  lb           t6, 130(t3)
                  sb           s2, 188(t3)
                  lb           a7, 187(t3)
                  c.slli       s2, 8
                  csrrwi       s2, 0x340, 15
                  lh           t6, -24(t3)
                  subw         s3, t6, a7
                  sllw         s2, t6, s2
                  c.andi       a4, -1
                  lb           a7, -29(t3)
                  sh           a4, -26(t3)
                  sb           a7, 160(t3)
                  or           s2, t6, t6
                  .4byte 0x00100073 # ebreak
                  lb           sp, 25(t3)
                  lb           s2, 165(t3)
                  lw           t6, -34(t3)
                  sraw         a7, sp, s3
                  addiw        sp, sp, 1905
                  sb           s2, 154(t3)
                  lb           s3, 216(t3) #end riscv_hazard_instr_stream_4
                  la           s3, region_1+1267 #start riscv_load_store_rand_instr_stream_4
                  slliw        tp, a3, 30
                  lh           s11, -935(s3)
                  sb           sp, -1257(s3)
                  slt          ra, a1, a0
                  lhu          a4, -103(s3)
                  div          a2, t4, s0
                  srli         s8, t1, 29
                  mulhu        s8, sp, t6
                  lbu          ra, 490(s3)
                  lb           s6, 72(s3)
                  c.addi4spn   a3, sp, 528
                  addw         a5, s2, zero
                  .4byte 0x00100073 # ebreak
                  remu         s6, ra, s6
                  c.srai       s1, 25
                  fence
                  lhu          sp, 31(s3)
                  slli         ra, s3, 53
                  sllw         zero, sp, a3
                  and          a4, s8, zero
                  sb           s1, 210(s3)
                  lb           s1, 426(s3)
                  c.addiw      t1, -1
                  xor          ra, s6, a0
                  sraw         s0, gp, s6
                  csrrsi       a5, 0x340, 30
                  srliw        s5, s10, 2
                  fence.i
                  lb           s8, -824(s3)
                  sltiu        tp, a4, 1856
                  lb           s2, 609(s3) #end riscv_load_store_rand_instr_stream_4
                  la           s6, region_0+1989 #start riscv_hazard_instr_stream_9
                  slti         s9, s5, -737
                  c.addiw      s1, 1
                  sd           s1, -93(s6)
                  lbu          s5, -215(s6)
                  divu         s9, s5, t5
                  sh           t5, -135(s6)
                  lb           s5, 9(s6)
                  remuw        sp, s1, a2
                  ld           a2, -5(s6)
                  lh           t5, -75(s6)
                  sh           a2, -229(s6)
                  lbu          s5, -248(s6)
                  remu         sp, t5, s9
                  lbu          s5, -98(s6)
                  sh           sp, -41(s6)
                  lb           sp, -4(s6)
                  lbu          sp, -68(s6)
                  lhu          a2, -215(s6)
                  sh           t5, -103(s6)
                  sb           a2, -172(s6)
                  c.subw       s1, s1
                  lbu          t5, 1(s6)
                  lbu          t5, -145(s6)
                  addi         s9, s1, 473
                  sb           t5, -83(s6)
                  sub          a2, s1, s1
                  sb           s1, -191(s6)
                  lb           t5, -64(s6)
                  sraiw        sp, s5, 16
                  lbu          s9, -171(s6)
                  lb           s9, -20(s6)
                  c.mv         s5, sp
                  lbu          a2, -141(s6)
                  remuw        s1, s1, s1
                  divw         t5, a2, a2
                  xor          s9, s1, s1
                  lhu          sp, -69(s6)
                  lh           s9, -183(s6)
                  sb           a2, -242(s6)
                  lh           s5, -77(s6)
                  sb           s5, -97(s6)
                  fence
                  sb           s1, -42(s6)
                  lh           s9, -199(s6) #end riscv_hazard_instr_stream_9
                  la           s9, region_0+453 #start load_store_instr_stream_1
                  la           s1, region_0+471 #start load_store_instr_stream_0
                  la           sp, region_0+815 #start load_store_instr_stream_3
                  lb           s0, -2(s1)
                  lb           s6, -9(s1)
                  lw           ra, 15(s9)
                  la           t2, region_0+1545 #start load_store_instr_stream_4
                  lb           a6, 49(sp)
                  la           a1, region_0+1889 #start load_store_instr_stream_2
                  lhu          s6, 131(sp)
                  lbu          s10, 10(s1)
                  lb           t5, 34(sp)
                  lbu          s6, 12(a1)
                  sb           t1, 102(sp)
                  lbu          gp, -3(s9)
                  sb           a5, -61(sp)
                  sb           sp, -14(s1)
                  lh           t4, -5(s1)
                  sb           a5, -3(s9)
                  lh           s5, -221(sp)
                  lbu          a2, 208(t2)
                  sb           gp, 166(t2)
                  sb           t1, -1(t2)
                  sb           a2, 15(s9)
                  sb           a7, 5(s1)
                  lb           t4, 176(t2)
                  sh           zero, -217(t2)
                  sb           s6, 2(s9)
                  sh           s0, -11(a1)
                  lb           s8, 74(t2)
                  lb           a6, -138(sp)
                  lh           a4, 13(s9)
                  lb           a0, -220(t2)
                  lbu          t6, 10(s1)
                  sb           s3, 4(a1)
                  sb           a7, -5(a1)
                  sh           s5, -7(s9)
                  sb           s2, 88(t2)
                  lbu          s8, -9(a1)
                  lbu          s5, 14(s9)
                  sb           s8, -228(sp)
                  lb           s3, -10(a1) #end load_store_instr_stream_2
                  lhu          a6, -109(t2)
                  lb           s11, -14(s1)
                  sb           s0, 80(sp)
                  sb           a4, -94(t2) #end load_store_instr_stream_4
                  lhu          t6, 15(s9)
                  lb           s3, -3(s9) #end load_store_instr_stream_1
                  lbu          gp, 244(sp) #end load_store_instr_stream_3
                  sb           s6, 6(s1) #end load_store_instr_stream_0
                  la           t4, region_1+964 #start riscv_load_store_hazard_instr_stream_9
                  lw           s1, 12(t4)
                  lbu          s10, 1(t4)
                  lb           t1, 1(t4)
                  sh           s6, 2(t4)
                  sb           tp, 2(t4)
                  lh           s0, 2(t4)
                  sb           s9, 2(t4)
                  c.srai       a0, 26
                  sb           a4, 2(t4)
                  sb           s8, 2(t4)
                  auipc        sp, 72572
                  slli         t1, a6, 60
                  lh           t2, 2(t4)
                  sraiw        s3, tp, 19
                  sh           zero, 2(t4)
                  sb           s2, 2(t4)
                  lh           s11, 2(t4)
                  lh           s2, 2(t4)
                  or           t3, t4, s4
                  sb           s8, 2(t4) #end riscv_load_store_hazard_instr_stream_9
main_14:          jal          s6, 1f
0:                c.j          6f
1:                jal          t5, 0b
2:                c.j          7f
3:                jal          a0, 5f
4:                jal          ra, 10f
5:                jal          tp, 9f
6:                jal          ra, 2b
7:                c.j          8f
8:                c.j          3b
9:                c.j          4b
10:               srlw         t1, s8, tp
                  la           t3, region_1+1035 #start load_store_instr_stream_1
                  la           gp, region_1+86 #start load_store_instr_stream_0
                  lbu          a1, -156(t3)
                  lb           a7, 859(gp)
                  lb           tp, 49(t3)
                  lbu          a5, 1211(gp)
                  lhu          s8, 1772(gp)
                  lwu          s3, -211(t3)
                  lb           zero, 152(t3)
                  lb           a3, -118(t3)
                  sb           t5, 96(t3)
                  lhu          a4, -76(gp)
                  lbu          a5, 627(gp)
                  lbu          a3, -128(t3)
                  lhu          s6, 227(t3) #end load_store_instr_stream_1
                  lb           s5, 1789(gp)
                  lb           a5, -27(gp)
                  sb           t0, 1540(gp) #end load_store_instr_stream_0
                  la           sp, region_1+1742 #start riscv_load_store_rand_instr_stream_8
                  csrrwi       t6, 0x340, 23
                  c.li         t6, -1
                  csrrw        s9, 0x340, s2
                  lb           s8, -1689(sp)
                  divu         s3, s10, a2
                  lbu          a2, -1169(sp)
                  csrrsi       a0, 0x340, 27
                  lb           zero, -993(sp)
                  srl          t1, sp, t3
                  c.srai       a3, 26
                  lh           t2, -1340(sp)
                  sw           t6, -362(sp)
                  sb           ra, 133(sp)
                  lb           ra, -1387(sp)
                  sb           gp, -1155(sp)
                  lhu          ra, -1520(sp)
                  sw           t1, -1398(sp)
                  sraiw        s5, t1, 29
                  lwu          a2, -270(sp)
                  nop
                  and          t2, a4, s0
                  c.and        a1, a0
                  lbu          a5, -1152(sp)
                  lw           a0, -686(sp)
                  srai         t3, a7, 33
                  remw         a3, s8, t6
                  divuw        s1, zero, tp
                  div          s6, s8, ra
                  lb           ra, -1544(sp) #end riscv_load_store_rand_instr_stream_8
                  la           a6, region_1+1664 #start riscv_load_store_rand_instr_stream_2
                  or           a2, a4, a7
                  csrrci       tp, 0x340, 27
                  mulw         a0, t4, t2
                  c.li         t2, -1
                  slliw        s5, tp, 29
                  sw           a6, -16(a6)
                  lh           gp, 2(a6)
                  sb           gp, 1(a6)
                  lbu          s0, 16(a6)
                  sb           s9, -13(a6)
                  lb           s2, 13(a6)
                  sb           a1, 1(a6)
                  c.srli       a4, 17
                  mulhsu       s2, s2, sp
                  lbu          s0, 10(a6)
                  sb           t6, 11(a6)
                  c.srai       a3, 5
                  sw           s8, -16(a6)
                  subw         a4, s9, a3
                  c.sub        a1, a0
                  lw           s2, -12(a6)
                  andi         s2, s0, 1710
                  srlw         t1, t4, s11
                  srai         t5, t5, 14
                  slliw        a5, t6, 28
                  nop
                  div          s8, s1, s1
                  remuw        t1, sp, gp
                  andi         s10, gp, -835
                  xori         t5, a5, 908
                  addi         zero, t2, -529
                  sb           a2, -11(a6)
                  lh           t1, 6(a6)
                  c.andi       a5, -1
                  sb           a4, 14(a6)
                  sb           t4, 4(a6)
                  c.and        a3, s0
                  ori          t2, s9, 1412
                  lbu          sp, 3(a6)
                  c.ebreak;c.nop;
                  fence.i
                  c.and        a5, s0
                  addi         s11, a0, 1576
                  c.or         a0, a0
                  lbu          a4, 5(a6)
                  lhu          s11, -12(a6) #end riscv_load_store_rand_instr_stream_2
                  la           t1, region_0+1181 #start riscv_hazard_instr_stream_12
                  c.addw       a3, a3
                  sb           s8, -16(t1)
                  c.nop
                  csrrs        a0, 0x340, s1
                  sllw         s0, s8, a0
                  lb           zero, 33(t1)
                  lwu          s0, 51(t1)
                  c.srai       s1, 8
                  sb           s0, -6(t1)
                  sb           a3, -18(t1)
                  divw         s0, a3, s1
                  csrrw        s0, 0x340, a3
                  lhu          a0, -5(t1)
                  lb           a0, -38(t1)
                  sb           s0, -46(t1)
                  sh           s1, 45(t1)
                  srai         a3, s0, 3
                  sb           s1, 28(t1)
                  lbu          s1, 15(t1)
                  sb           a3, 31(t1)
                  srai         s1, zero, 12
                  .4byte 0x00100073 # ebreak
                  andi         s8, s1, -53
                  lbu          a0, 28(t1)
                  rem          a3, a0, a3
                  c.srai       a3, 14
                  sll          zero, s8, s0
                  sb           a0, -54(t1)
                  sb           zero, -41(t1) #end riscv_hazard_instr_stream_12
                  la           ra, region_0+81 #start load_store_instr_stream_1
                  lbu          a4, 1420(ra)
                  la           s11, region_1+556 #start load_store_instr_stream_0
                  lh           tp, 1145(ra)
                  lb           a7, 19(s11)
                  sh           a5, -6(s11)
                  sb           t4, -19(s11)
                  sb           a0, 9(s11)
                  lbu          t1, -61(s11)
                  lbu          s2, 1413(ra)
                  lbu          s6, -17(s11)
                  lbu          t1, 1772(ra)
                  lb           tp, 44(s11)
                  sb           s8, -27(s11)
                  lb           s6, 31(s11)
                  lb           a1, 194(ra)
                  lb           t5, 1449(ra) #end load_store_instr_stream_1
                  lhu          a0, -40(s11) #end load_store_instr_stream_0
                  la           t5, region_1+177 #start riscv_hazard_instr_stream_5
                  ld           t2, -1(t5)
                  mulhsu       tp, s10, t2
                  sltu         t6, t2, t2
                  slti         tp, tp, 133
                  lhu          s10, -15(t5)
                  lh           t6, -3(t5)
                  srli         t2, t6, 20
                  fence
                  sb           s10, -10(t5)
                  sb           t6, -11(t5)
                  sb           s9, -8(t5)
                  ori          s9, t2, -924
                  sraw         s10, s10, t2
                  mulhsu       t2, s10, s9
                  lbu          t6, -7(t5)
                  c.srli       a4, 17
                  sraiw        s10, s9, 12
                  slti         t2, s10, 490
                  lb           s9, 7(t5)
                  lhu          t6, -5(t5)
                  lb           t2, -2(t5)
                  lb           s9, -11(t5)
                  divw         s10, a4, t2
                  addw         s10, a4, s10
                  remw         s9, t6, t6
                  lb           s9, -11(t5)
                  mulw         s9, s10, s10
                  lhu          s9, 7(t5)
                  lhu          s9, 5(t5)
                  sb           s10, 2(t5)
                  lb           t2, 8(t5)
                  slli         tp, a4, 46
                  lbu          t2, -10(t5)
                  subw         s9, t2, s10
                  c.addi       t6, 29
                  nop
                  nop
                  lhu          a4, 13(t5)
                  sb           t6, 13(t5) #end riscv_hazard_instr_stream_5
                  la           s11, region_0+635 #start load_store_instr_stream_0
                  sb           a2, 1(s11)
                  lbu          a0, 13(s11)
                  la           s2, region_0+411 #start load_store_instr_stream_1
                  lb           tp, -204(s2)
                  sb           t5, 11(s11)
                  lbu          s8, 12(s11)
                  lbu          sp, -62(s2)
                  sh           s4, 15(s11)
                  lb           gp, 12(s2)
                  sh           s11, 85(s2)
                  lw           t3, -155(s2) #end load_store_instr_stream_1
                  lh           a6, -13(s11) #end load_store_instr_stream_0
                  la           a4, region_1+1727 #start riscv_load_store_hazard_instr_stream_7
                  lb           t1, 14(a4)
                  lbu          t2, -255(a4)
                  lhu          a1, -255(a4)
                  c.mv         s0, t1
                  lbu          s5, -492(a4)
                  lb           a3, -492(a4)
                  lb           t2, -832(a4)
                  lb           s0, -832(a4)
                  sb           s7, -308(a4)
                  sb           gp, 148(a4)
                  lb           a0, 148(a4)
                  lb           s3, 148(a4)
                  lb           s2, 148(a4)
                  sb           sp, -1112(a4)
                  sb           t0, -1112(a4)
                  lbu          s11, -1112(a4)
                  sb           s11, -1112(a4)
                  sb           t3, -783(a4)
                  sb           a2, -1466(a4)
                  csrrci       s2, 0x340, 12
                  sb           gp, -1466(a4)
                  c.addw       a2, s0
                  lbu          a7, -1466(a4) #end riscv_load_store_hazard_instr_stream_7
                  la           a4, region_1+447 #start load_store_instr_stream_1
                  la           s11, region_0+18 #start load_store_instr_stream_0
                  lh           t3, 42(s11)
                  lbu          s8, -244(a4)
                  sh           tp, -73(a4)
                  sb           t6, 697(s11)
                  lb           a5, 1935(s11)
                  lhu          s1, 754(s11)
                  lhu          t4, 996(s11)
                  sb           s11, 132(a4)
                  lbu          a6, 1151(s11)
                  lhu          t3, 576(s11)
                  sh           t1, -67(a4)
                  lbu          a5, -164(a4)
                  sb           ra, -134(a4) #end load_store_instr_stream_1
                  sb           a6, 577(s11) #end load_store_instr_stream_0
main_18:          jal          s6, 13f
0:                jal          t1, 5f
1:                c.j          7f
2:                jal          a5, 12f
3:                c.j          2b
4:                jal          s6, 16f
5:                jal          tp, 10f
6:                c.j          17f
7:                c.j          3b
8:                jal          ra, 15f
9:                c.j          11f
10:               c.j          14f
11:               c.j          0b
12:               jal          ra, 4b
13:               jal          t1, 1b
14:               c.j          6b
15:               c.j          9b
16:               c.j          8b
17:               slli         s9, s2, 32
                  la           t5, region_0+1093 #start load_store_instr_stream_1
                  lhu          t3, 63(t5)
                  la           a2, region_1+557 #start load_store_instr_stream_0
                  lb           t6, -3(t5)
                  lh           s2, 169(a2)
                  sb           s2, -1(t5)
                  lh           a1, 45(t5)
                  lbu          s9, 204(a2)
                  lbu          a7, -38(t5)
                  lhu          a4, 161(a2)
                  sb           a4, 54(t5)
                  sb           s3, 40(t5)
                  lbu          a0, -72(a2)
                  lb           a1, -17(t5)
                  sb           s4, 22(t5) #end load_store_instr_stream_1
                  lh           s6, 205(a2) #end load_store_instr_stream_0
                  la           sp, region_0+1656 #start riscv_load_store_hazard_instr_stream_1
                  sb           s4, 2(sp)
                  c.nop
                  lh           zero, 2(sp)
                  sllw         s1, s1, s10
                  lbu          s6, 1(sp)
                  lbu          s9, 14(sp)
                  lb           s5, 10(sp)
                  sb           sp, 3(sp)
                  lb           s10, 9(sp)
                  ori          s10, s11, 642
                  c.xor        a5, a3
                  srl          a0, t0, tp
                  lbu          s9, 1(sp)
                  lbu          a3, 1(sp)
                  lb           s11, 1(sp)
                  remuw        s0, a2, s8
                  lb           s0, 1(sp)
                  lhu          t3, -4(sp)
                  lb           t2, -4(sp)
                  lb           s9, -4(sp) #end riscv_load_store_hazard_instr_stream_1
main_20:          jal          s6, 24f
0:                jal          ra, 7f
1:                c.j          16f
2:                jal          ra, 25f
3:                c.j          1b
4:                c.j          6f
5:                jal          s1, 15f
6:                jal          ra, 21f
7:                jal          ra, 20f
8:                jal          t1, 14f
9:                c.j          13f
10:               jal          t1, 26f
11:               c.j          17f
12:               c.j          10b
13:               c.j          2b
14:               jal          ra, 18f
15:               c.j          8b
16:               c.j          5b
17:               jal          ra, 23f
18:               jal          ra, 12b
19:               jal          t1, 9b
20:               jal          sp, 4b
21:               c.j          3b
22:               jal          t1, 0b
23:               jal          ra, 19b
24:               c.j          11b
25:               c.j          22b
26:               jal          ra, 27f
27:               remw         s1, t1, gp
main_21:          jal          s6, 10f
0:                jal          t1, 9f
1:                c.j          5f
2:                jal          ra, 12f
3:                jal          s6, 11f
4:                c.j          2b
5:                c.j          3b
6:                jal          ra, 4b
7:                jal          ra, 0b
8:                c.j          1b
9:                jal          t1, 8b
10:               c.j          7b
11:               jal          a1, 6b
12:               c.sub        s1, a1
                  la           t2, region_0+1173 #start load_store_instr_stream_1
                  lb           s8, 46(t2)
                  la           a1, region_1+913 #start load_store_instr_stream_0
                  sh           gp, 27(a1)
                  lb           a6, 16(t2)
                  lb           sp, 15(t2)
                  sb           a3, -52(a1)
                  lb           gp, 29(a1)
                  ld           gp, -53(t2)
                  lb           s10, 18(t2)
                  lb           a5, 64(a1)
                  sb           s6, 6(t2)
                  sh           s5, -35(a1)
                  lb           ra, -62(a1)
                  sb           a5, -12(t2)
                  lb           t5, -29(a1)
                  sh           a1, 29(t2)
                  lbu          a2, 1(a1)
                  sb           s8, -8(a1)
                  sb           a0, -8(t2) #end load_store_instr_stream_1
                  lb           s8, -12(a1) #end load_store_instr_stream_0
                  la           s10, region_1+1250 #start load_store_instr_stream_1
                  lb           t2, 67(s10)
                  la           t4, region_0+1674 #start load_store_instr_stream_0
                  lb           t3, 247(s10)
                  lb           s9, 64(t4)
                  lb           a0, -256(s10)
                  sb           t5, 53(t4)
                  lhu          gp, -74(s10)
                  sb           sp, 1(t4)
                  lbu          t2, -79(s10)
                  lb           s1, -116(s10)
                  lbu          t5, 141(s10)
                  sb           a1, 8(t4)
                  lbu          s2, 204(s10)
                  lbu          s6, 211(s10)
                  lb           t3, -56(t4)
                  lb           s5, 15(s10) #end load_store_instr_stream_1
                  sb           s2, 21(t4) #end load_store_instr_stream_0
                  la           s9, region_0+229 #start riscv_load_store_rand_instr_stream_7
                  auipc        t6, 394661
                  sh           t4, 677(s9)
                  lbu          s6, 444(s9)
                  addw         t6, s3, t0
                  lbu          s8, 628(s9)
                  sb           a1, 1118(s9)
                  or           t6, a4, s10
                  sb           t5, 517(s9)
                  addi         a0, a6, -1171
                  sb           t2, 264(s9)
                  lhu          gp, 571(s9)
                  lbu          a5, 1206(s9)
                  lb           s1, 798(s9)
                  lb           a7, 1308(s9)
                  sb           t5, 288(s9)
                  srl          t5, a6, s8
                  sb           s10, 1076(s9)
                  lbu          t4, 848(s9)
                  lbu          s2, 1690(s9)
                  c.subw       a5, s0
                  andi         ra, s3, -1577
                  mul          t3, t6, a1
                  xori         s1, t2, 1599
                  mulhsu       t1, a3, t3
                  lhu          ra, 1717(s9)
                  and          t3, sp, s4
                  ld           gp, 147(s9)
                  andi         s11, a0, -1178
                  lb           a7, 484(s9)
                  sb           a6, -194(s9)
                  lbu          s10, -177(s9)
                  sb           s3, -124(s9) #end riscv_load_store_rand_instr_stream_7
                  la           s1, region_0+1727 #start load_store_instr_stream_2
                  la           t1, region_0+254 #start load_store_instr_stream_1
                  la           t5, region_0+746 #start load_store_instr_stream_0
                  sw           s4, 910(t1)
                  lh           t4, -47(s1)
                  lb           a0, -48(s1)
                  lh           s10, -15(s1)
                  lbu          s2, -577(t5)
                  sd           a0, 946(t1)
                  sb           t2, 485(t5)
                  lb           tp, 1630(t1)
                  sb           t6, -40(s1)
                  lb           s10, 1742(t1)
                  lb           gp, 1127(t5)
                  lb           gp, -239(t1)
                  sd           a2, -31(s1)
                  sb           s7, -475(t5)
                  lbu          s6, 1605(t1)
                  lbu          s9, 88(t5)
                  lbu          t4, 1290(t1)
                  sb           s3, 363(t5)
                  lbu          a0, 1057(t1)
                  lb           a7, -64(s1)
                  lb           a1, 52(s1)
                  sb           t3, 1254(t1)
                  lhu          t6, 17(s1) #end load_store_instr_stream_2
                  lb           s3, -159(t5)
                  sb           s7, 1017(t1) #end load_store_instr_stream_1
                  lh           a4, 74(t5)
                  lh           t3, 558(t5)
                  sb           s10, 655(t5) #end load_store_instr_stream_0
                  addi         a4, zero, 10 #init loop 0 counter
                  csrrc        s8, 0x340, a1
                  slliw        a5, s6, 9
                  add          a2, a4, zero
                  addi         zero, zero, 0 #init loop 0 limit
                  sra          a6, s5, a1
main_55_0_t:      divuw        s5, a4, a0
                  csrrwi       t2, 0x340, 30
                  c.ebreak;c.nop;
                  mul          s0, s2, s4
                  andi         a1, a2, 1428
                  c.mv         s1, t2
                  sltiu        a0, s8, -1113
                  add          a7, s7, a3
                  sraiw        t2, s11, 20
                  .4byte 0x00100073 # ebreak
                  c.srai       a1, 31
                  addi         a4, a4, -10 #update loop 0 counter
                  c.addiw      t6, -1
                  c.slli       a3, 28
                  mulhsu       a2, s10, s5
                  remuw        s1, t2, s3
                  addiw        s0, t2, -1147
                  c.mv         tp, t6
                  csrrsi       t6, 0x340, 0
                  xori         t6, s5, 144
                  c.beqz       a4, main_55_0_t #branch for loop 0
                  c.mv         a5, gp
                  la           gp, region_0+1544 #start riscv_load_store_hazard_instr_stream_0
                  remw         t5, s9, s11
                  lb           t6, -253(gp)
                  lbu          tp, -253(gp)
                  sb           t6, -253(gp)
                  srai         a1, a7, 7
                  lbu          a5, -253(gp)
                  divu         t2, s6, s9
                  sb           s0, -253(gp)
                  lb           t3, -253(gp)
                  lbu          s3, -253(gp)
                  lb           a1, -253(gp)
                  .4byte 0x00100073 # ebreak
                  lb           a4, -253(gp)
                  c.slli       a1, 28
                  sb           t1, -253(gp)
                  lbu          a2, -253(gp)
                  lbu          s11, -253(gp) #end riscv_load_store_hazard_instr_stream_0
                  or           a0, a3, s0
                  c.addiw      a5, 25
                  sra          s9, s0, s1
                  c.srai       a4, 23
                  sra          a2, a1, s9
                  mulw         t2, s9, t4
                  sraiw        t2, s1, 4
                  fence
                  addiw        ra, t5, 1401
                  bltu         a3, a3, 21f
                  csrrsi       s8, 0x340, 0
                  c.add        t3, s0
                  remu         s2, t5, ra
                  remw         a5, s11, t6
                  srl          a1, t3, s9
                  srliw        t5, s5, 17
                  mulhu        s0, s2, a2
                  divu         s2, sp, a1
                  srlw         zero, gp, s8
                  addw         s5, a7, a1
                  sllw         s6, t0, a7
21:               c.srli       a3, 26
                  bgeu         s9, sp, 32f
                  c.srli       a5, 26
                  divu         t5, s0, s11
                  c.beqz       s0, 41f
                  c.srai       a0, 17
                  c.xor        s1, a2
                  c.li         a3, 13
                  addw         a4, s3, s1
                  sltu         a0, s0, s8
                  c.subw       a2, s0
32:               div          t6, s3, a4
                  addiw        sp, zero, -739
                  c.addi       a2, 3
                  blt          a7, a4, 41f
                  srliw        a5, s7, 17
                  sltiu        tp, t2, 542
                  c.bnez       s1, 40f
                  bge          s4, a4, 47f
40:               xori         a4, a5, 339
41:               slti         a7, zero, 593
                  sra          tp, t6, s6
                  c.lui        t2, 18
                  c.li         a2, -1
                  beq          t6, a4, 49f
                  c.mv         t5, s7
47:               addi         s11, a0, -365
                  c.addw       a1, a0
49:               lui          s9, 165190
                  c.addi       s8, 26
                  csrrs        s3, 0x340, t1
                  addi         t4, s7, -1233
                  c.sub        a0, a1
                  sraiw        t5, a0, 18
                  or           s1, t5, a0
                  c.addw       s1, a0
                  sltu         a4, a7, tp
                  sltu         a2, a0, t5
                  sllw         a2, ra, zero
                  sraw         a7, a2, a3
                  csrrs        s8, 0x340, s7
                  and          a0, a2, sp
                  mulh         a5, zero, a0
                  c.addw       a0, s0
                  .4byte 0x00100073 # ebreak
                  xor          a5, s1, s1
                  csrrs        s11, 0x340, tp
                  srliw        a2, a4, 0
                  c.bnez       a0, 73f
                  remu         ra, s6, s9
                  c.slli       t4, 4
                  csrrc        s3, 0x340, a7
73:               c.slli       a4, 29
                  ori          s3, a6, -1979
                  sltiu        s5, s5, 1861
                  mulhu        t5, ra, t2
                  bge          gp, a1, 80f
                  add          a4, s7, s4
                  csrrsi       t3, 0x340, 8
80:               srliw        tp, t0, 7
                  csrrci       sp, 0x340, 11
                  bge          a2, s6, 83f
83:               slliw        t6, s9, 15
                  add          ra, t2, a7
                  bgeu         sp, t3, 89f
                  div          gp, a7, gp
                  csrrc        t6, 0x340, s3
                  sltu         t2, a3, t3
89:               c.srli       s0, 19
                  divu         a6, s6, s10
                  c.subw       a2, a5
                  addw         gp, s8, s8
                  lui          ra, 404588
                  c.addw       a0, a2
                  c.srli       a0, 4
                  c.addi16sp   sp, 208
                  lui          a5, 474031
                  c.beqz       a5, 113f
                  lui          s11, 516602
                  srai         a6, s4, 30
                  subw         s3, s5, tp
                  addiw        a3, a4, 684
                  c.addiw      s11, -1
                  c.addi16sp   sp, -16
                  c.nop
                  sub          s8, s9, tp
                  c.bnez       a2, 111f
                  sub          s2, ra, s11
                  slti         s1, s1, 1295
                  slli         t2, zero, 1
111:              c.and        a0, a4
                  addi         s1, a3, 598
113:              c.addi4spn   a3, sp, 688
                  srliw        a0, a2, 15
                  c.sub        a1, a1
                  addi         t6, t4, -398
                  la           t2, region_1+153 #start riscv_load_store_hazard_instr_stream_12
                  lbu          s1, 1342(t2)
                  lbu          ra, -96(t2)
                  lbu          ra, -96(t2)
                  div          t5, sp, s2
                  csrrci       a1, 0x340, 1
                  lbu          a7, -96(t2)
                  sb           a0, -14(t2)
                  sb           s3, -14(t2)
                  lb           a1, -14(t2)
                  csrrwi       gp, 0x340, 11
                  sb           t5, -14(t2)
                  slt          a4, s8, s5
                  lbu          s2, 1659(t2)
                  lb           zero, 1700(t2)
                  lbu          tp, 846(t2)
                  sb           a2, 846(t2)
                  lbu          zero, 846(t2)
                  sh           ra, 425(t2)
                  and          s1, a0, s9
                  lw           t5, 643(t2)
                  lhu          t4, 643(t2)
                  lbu          s8, 704(t2) #end riscv_load_store_hazard_instr_stream_12
                  c.sub        a0, a0
                  slt          t2, t0, s0
                  c.slli       a5, 24
                  srli         tp, s2, 45
                  sub          a0, a0, s4
                  sllw         t5, s5, s6
                  beq          a4, s0, 142f
                  subw         s5, a5, a6
                  bge          a3, tp, 131f
                  bge          t1, s3, 131f
                  slliw        s10, ra, 4
                  slti         t5, s2, 1085
                  srliw        zero, t5, 25
                  rem          a1, s0, s7
131:              sltu         a0, s3, a2
                  c.beqz       a4, 145f
                  c.addi       tp, 3
                  c.ebreak;c.nop;
                  csrrw        s11, 0x340, a6
                  xori         sp, s0, -531
                  c.li         a3, 19
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  csrrw        t3, 0x340, sp
                  or           s8, t4, t4
142:              mulw         a3, s3, tp
                  divu         gp, s1, a2
                  sllw         sp, a0, t4
145:              sub          gp, a2, a0
                  csrrwi       t2, 0x340, 4
                  csrrwi       gp, 0x340, 22
                  c.beqz       a2, 150f
                  srai         a7, sp, 50
150:              c.slli       t3, 30
                  csrrs        sp, 0x340, a0
                  csrrsi       a1, 0x340, 25
                  bne          t4, s3, 163f
                  c.addw       a5, a0
                  c.addw       s1, a3
                  sltiu        s9, a2, -1824
                  divuw        ra, s6, s1
                  addi         zero, a4, -468
                  mulh         s6, t0, t3
                  c.addiw      t1, -1
                  slti         a0, t2, 1355
                  ori          s0, t1, -444
163:              blt          ra, s6, 168f
                  srai         s6, s11, 11
                  srai         sp, tp, 61
                  mulhsu       s9, a2, t3
                  c.and        s1, a3
168:              sllw         a7, a2, a5
                  sraiw        s11, s2, 0
                  remw         ra, a7, t2
                  c.slli       s3, 27
                  c.li         t5, -1
                  srli         t5, t5, 45
                  csrrsi       s2, 0x340, 25
                  xori         s6, a1, 292
                  c.subw       a0, a0
                  c.bnez       s1, 187f
                  mulh         t3, ra, s5
                  sll          s11, s6, t3
                  sllw         ra, s1, a7
                  remuw        s1, a0, s8
                  remw         zero, t1, ra
                  csrrsi       ra, 0x340, 13
                  c.lui        a3, 6
                  ori          a7, a7, -1737
                  sraw         a7, a2, t0
187:              slliw        s6, s5, 2
                  mulh         a3, sp, ra
                  c.sub        a5, a1
                  c.li         t3, 20
                  srliw        s11, a5, 29
                  srlw         a0, s4, a1
                  sllw         s11, sp, a7
                  mulw         a2, a3, a3
                  c.slli       ra, 14
                  beq          a7, t4, 198f
                  rem          t3, s5, a6
198:              c.srli       a4, 27
                  csrrci       sp, 0x340, 14
                  sltiu        s2, a5, -1788
                  slliw        s5, s11, 2
                  c.bnez       a0, 220f
                  c.mv         a7, s5
                  c.sub        a4, s1
                  remw         s6, s0, t6
                  bne          ra, s9, 214f
                  slli         s9, a3, 20
                  add          a2, s11, t6
                  blt          a6, a4, 229f
                  srliw        t1, s7, 0
                  c.mv         a5, s8
                  remuw        s6, s5, a7
                  .4byte 0x00100073 # ebreak
214:              addiw        a2, a3, 1433
                  sltiu        s0, s7, -1224
                  and          a4, t1, t1
                  andi         s6, t1, -654
                  c.addi4spn   a1, sp, 336
                  beq          s11, s1, 231f
220:              xor          zero, s6, tp
                  c.nop
                  c.subw       a0, a5
                  srlw         a4, s0, s0
                  slliw        s8, ra, 27
                  sllw         t4, a6, a0
                  sltiu        a1, a1, 329
                  slli         s10, s11, 38
                  divuw        t6, a0, a0
229:              xor          t4, s3, a2
                  bge          t5, s9, 244f
231:              rem          t3, sp, s3
                  c.beqz       s1, 252f
                  addw         t5, a5, a7
                  fence.i
                  fence.i
                  srli         t3, t2, 25
                  c.add        t2, a1
                  sraw         sp, a1, a6
                  srl          s8, gp, s10
                  div          s0, s1, s4
                  slt          zero, sp, s1
                  andi         t2, gp, 811
                  sltiu        s9, zero, -1634
244:              c.subw       s1, a2
                  sraw         sp, t4, t1
                  c.mv         ra, t2
                  c.ebreak;c.nop;
                  c.and        s1, a5
                  addi         t6, t1, -992
                  slti         s3, t3, 667
                  c.sub        a1, a4
252:              slt          s0, a6, s10
                  sraw         t1, a2, s2
                  divw         s10, t5, s9
                  mulhsu       a6, s0, t6
                  ori          s11, t2, -568
                  csrrs        sp, 0x340, a2
                  c.nop
                  add          s2, a6, s3
                  c.srli       a5, 6
                  csrrs        s1, 0x340, s10
                  c.nop
                  srli         a2, zero, 33
                  bge          zero, s2, 283f
                  sub          zero, zero, a6
                  .4byte 0x00100073 # ebreak
                  xor          s1, s7, t0
                  srl          a7, s4, s9
                  slt          a5, a6, a3
                  sll          a0, a0, s1
                  c.addi4spn   a2, sp, 704
                  csrrc        s11, 0x340, t6
                  xori         a2, t0, -756
                  fence.i
                  bge          s10, s0, 291f
                  fence
                  c.li         t1, -1
                  c.addi       a2, -1
                  c.addiw      s11, -1
                  div          s10, gp, tp
                  c.add        t2, t0
                  c.and        a4, a3
283:              slliw        s0, a4, 31
                  sltu         t4, t5, s0
                  mulhsu       s10, a3, s7
                  csrrsi       ra, 0x340, 0
                  div          zero, t2, t4
                  divuw        sp, a3, s11
                  c.subw       a0, a1
                  c.xor        a1, a2
291:              sraw         s9, s6, s10
                  fence
                  or           a2, s3, a6
                  slti         a6, s2, -1510
                  c.subw       a0, a2
                  sll          s5, a0, t6
                  srai         t1, t2, 19
                  beq          s2, a4, 299f
299:              addi         a4, s4, -2040
                  divu         t6, s5, gp
                  slliw        sp, s4, 14
                  auipc        gp, 369107
                  beq          a6, a5, 309f
                  divuw        a4, s7, a6
                  c.and        a3, a4
                  beq          a1, s10, 316f
                  subw         s10, t6, t4
                  c.ebreak;c.nop;
309:              sllw         a4, s6, t0
                  c.slli       tp, 30
                  andi         sp, a5, -812
                  csrrs        a2, 0x340, s5
                  subw         s8, s2, s9
                  slti         a5, ra, -908
                  slti         t4, a7, 1939
316:              c.and        a5, a5
                  blt          a1, a4, 320f
                  div          a4, zero, s7
                  c.addi4spn   s1, sp, 80
320:              c.addi16sp   sp, 96
                  c.addi16sp   sp, -16
                  remu         a5, zero, t4
                  c.sub        a5, a0
                  c.nop
                  csrrci       a1, 0x340, 0
                  sllw         t5, s2, zero
                  srliw        zero, t1, 4
                  csrrwi       a4, 0x340, 9
                  and          s2, s1, tp
                  c.addi16sp   sp, 32
                  div          s10, s1, tp
                  c.subw       a1, s0
                  c.add        t3, s9
                  c.and        a0, s1
                  c.sub        s1, a0
                  divw         s5, s0, s1
                  srl          s9, s8, a1
                  fence.i
                  c.addi16sp   sp, -16
                  c.addi4spn   a1, sp, 592
                  mulh         s9, a6, t5
                  slli         s2, s0, 47
                  c.add        s6, a1
                  sub          a6, t5, t5
                  c.or         a5, a3
                  bltu         s0, s9, 361f
                  xori         s6, t1, -171
                  c.addi16sp   sp, -16
                  divu         t3, t1, t6
                  bltu         t3, tp, 369f
                  c.addi       s6, 30
                  mulhu        s1, a5, s0
                  sraw         s2, gp, s7
                  csrrwi       t3, 0x340, 30
                  remw         t4, s7, a5
                  mulw         sp, s9, s1
                  csrrsi       zero, 0x340, 0
                  slli         a5, zero, 58
                  c.andi       s0, -1
                  mulh         s8, t0, s6
361:              mulw         s0, gp, t5
                  blt          s4, sp, 375f
                  addi         s11, a5, 217
                  csrrc        zero, 0x340, s11
                  bgeu         s2, a7, 381f
                  divw         sp, a3, a0
                  slliw        tp, a5, 15
                  remuw        s10, t6, s8
369:              c.or         a5, a3
                  addw         s3, s0, s1
                  sltiu        t4, s6, 1467
                  c.addi4spn   s1, sp, 368
                  c.srli       s1, 4
                  subw         s1, s3, a0
375:              sraw         s5, t4, a7
                  csrrwi       t2, 0x340, 17
                  csrrc        tp, 0x340, s3
                  divw         s1, t4, a6
                  sltiu        s5, a0, 334
                  div          ra, zero, t0
381:              sraw         a4, s0, s2
                  csrrc        t1, 0x340, s10
                  auipc        s5, 253897
                  slti         zero, t4, -241
                  csrrsi       s5, 0x340, 0
                  c.nop
                  c.slli       a0, 31
                  srliw        s0, t5, 2
                  mulw         s8, t3, a2
                  c.li         s1, -1
                  remuw        gp, a6, gp
                  mulhu        s10, s8, gp
                  c.andi       a0, -1
                  csrrwi       s0, 0x340, 30
                  srai         gp, gp, 12
                  c.xor        a2, a5
                  c.sub        a0, a0
                  fence.i
                  csrrw        t1, 0x340, sp
                  divu         t4, t5, t6
                  mulh         t4, s0, tp
                  srli         a2, a5, 22
                  c.srai       a1, 8
                  c.andi       a4, 29
                  c.bnez       a4, 419f
                  bgeu         a0, a4, 410f
                  sltu         a2, t2, a7
                  c.srli       s0, 16
                  mulhsu       s2, s5, t0
410:              srlw         a7, t5, ra
                  remu         t1, sp, a3
                  srl          a3, s0, s2
                  srlw         s3, s6, t4
                  addiw        s6, a0, 906
                  slt          s11, ra, s7
                  c.addi       a3, -1
                  bne          a4, sp, 429f
                  c.ebreak;c.nop;
419:              csrrw        zero, 0x340, a5
                  mulw         gp, a5, a7
                  xori         zero, s10, 1967
                  srliw        s3, ra, 27
                  srai         t1, zero, 28
                  mulw         s10, a1, zero
                  addw         a3, s11, t2
                  and          a1, t2, a1
                  sltiu        zero, s2, -795
                  andi         s0, t5, -1842
429:              auipc        s3, 417077
                  csrrsi       s6, 0x340, 29
                  fence.i
                  srl          a3, t4, zero
                  beq          s0, t0, 443f
                  srl          s9, s0, a3
                  bge          a1, t4, 440f
                  rem          s6, a1, s8
                  slli         a3, s6, 19
                  c.sub        a2, a4
                  div          t3, a2, a3
440:              mulhu        tp, t5, s0
                  csrrs        s1, 0x340, a2
                  c.addi16sp   sp, -16
443:              slti         s9, a0, 1558
                  xor          a5, t5, s10
                  div          s10, s9, a7
                  sra          s9, s9, s5
                  addw         s5, s5, s5
                  slliw        gp, s3, 6
                  bltu         a0, s5, 469f
                  slliw        zero, t0, 23
                  mulw         a4, s6, s2
                  addi         t6, zero, 10 #init loop 0 counter
                  fence.i
                  addi         t4, zero, 9 #init loop 0 limit
                  c.slli       t3, 20
                  mulhu        tp, t4, t2
main_52_0_t:      c.andi       a3, 11
                  andi         s1, s2, -1367
                  addi         t6, t6, -7 #update loop 0 counter
                  bgeu         t6, t4, main_52_0_t #branch for loop 0
                  xori         s0, t1, 1517
                  csrrs        a5, 0x340, s9
                  mulw         a5, a0, s0
                  sraw         t5, s4, tp
                  csrrs        s10, 0x340, sp
                  .4byte 0x00100073 # ebreak
                  sll          a1, s10, s6
                  sll          t4, sp, t5
                  mul          t2, s1, s9
                  c.nop
                  sll          tp, t5, s8
                  slt          t2, a1, t2
                  add          s5, a1, s1
                  divw         a0, s11, s3
                  mulhu        s1, s8, a7
                  c.and        a3, a5
                  addw         s8, t4, s2
                  sra          a0, gp, t1
469:              divuw        a7, s0, t5
                  bne          tp, tp, 480f
                  c.addw       a5, s0
                  nop
                  mulh         t3, ra, t0
                  csrrsi       ra, 0x340, 0
                  xor          a6, t6, gp
                  c.or         s0, a3
                  nop
                  xori         a2, s4, 1161
                  sub          sp, gp, a2
480:              c.andi       s1, 20
                  c.ebreak;c.nop;
                  c.li         s2, 23
                  addiw        t5, s1, 1684
                  csrrci       t5, 0x340, 18
                  c.xor        a5, a2
                  sraiw        s6, s9, 23
                  c.sub        a1, a0
                  csrrci       a5, 0x340, 0
                  divu         ra, t3, s9
                  bgeu         t3, t5, 498f
                  c.srli       a3, 21
                  xori         gp, s3, 2027
                  nop
                  c.addw       s0, a2
                  sllw         s9, gp, a0
                  addi         tp, s4, -280
                  addw         t3, s3, t3
498:              sraw         s1, a5, s9
                  slliw        t2, t5, 31
                  blt          sp, a2, 519f
                  xori         t6, ra, -1649
                  sltiu        a7, s11, 1288
                  mulh         a3, t0, s2
                  mulhsu       a3, t0, s2
                  fence.i
                  lui          a2, 53351
                  slliw        t5, zero, 5
                  ori          a1, a0, 106
                  xor          s1, s8, s0
                  c.addw       s0, a5
                  mul          s1, s4, s11
                  nop
                  sltiu        ra, s8, 828
                  c.xor        s1, a4
                  c.or         a2, a2
                  srlw         s1, a6, s5
                  c.addw       a2, s1
                  srli         a5, s10, 57
519:              c.bnez       a2, 523f
                  mulw         a2, s5, a5
                  csrrci       s1, 0x340, 20
                  beq          s4, a6, 526f
523:              bgeu         s11, a7, 535f
                  ori          s11, t2, 286
                  c.lui        a7, 9
526:              addiw        t1, a5, 1850
                  srai         a7, a5, 28
                  sllw         a2, s3, tp
                  slliw        s10, s11, 13
                  c.and        a1, a0
                  c.andi       a2, -1
                  c.andi       a0, -1
                  c.mv         s5, a2
                  c.add        s6, s9
535:              sub          zero, a6, ra
                  bgeu         t1, a4, 538f
                  c.sub        a3, a1
538:              csrrci       sp, 0x340, 0
                  blt          s7, t1, 543f
                  addw         s1, a7, s11
                  sllw         s10, zero, a5
                  subw         a6, s3, s1
543:              or           tp, s9, s9
                  or           t6, sp, ra
                  rem          s2, t1, t3
                  c.beqz       a5, 562f
                  rem          a2, s0, s7
                  xor          ra, t2, a7
                  srl          zero, s11, s4
                  srli         t3, s9, 36
                  slti         a3, s5, 989
                  srai         ra, zero, 58
                  c.sub        s0, a5
                  nop
                  fence
                  fence.i
                  and          zero, a5, s10
                  or           s6, zero, s6
                  mul          s0, sp, t4
                  c.ebreak;c.nop;
                  sltiu        a3, s7, 1971
562:              srlw         s10, zero, s3
                  srl          sp, gp, t6
                  c.or         a4, a3
                  sltiu        t1, s4, 1370
                  csrrwi       s8, 0x340, 29
                  sraiw        s2, s2, 21
                  bgeu         t3, gp, 586f
                  .4byte 0x00100073 # ebreak
                  csrrsi       ra, 0x340, 12
                  c.ebreak;c.nop;
                  nop
                  mulhu        s5, a4, t1
                  c.ebreak;c.nop;
                  sllw         tp, s5, t5
                  c.addi       t1, 11
                  sra          s11, t2, a0
                  lui          s11, 388589
                  c.addiw      a2, 28
                  rem          a7, s2, s9
                  slliw        s11, a4, 22
                  csrrw        s8, 0x340, t4
                  srli         gp, t2, 58
                  c.srli       a5, 26
                  csrrc        tp, 0x340, a6
586:              srli         s6, s10, 26
                  remw         a7, s10, zero
                  c.addi4spn   a1, sp, 112
                  c.nop
                  ori          s11, t3, 1634
                  bltu         ra, a0, 593f
                  slt          ra, a1, a4
593:              c.lui        s8, 1
                  mul          a3, t5, s6
                  mulhsu       s3, t1, t3
                  and          a6, a7, a1
                  c.lui        s10, 9
                  bltu         t5, s4, 600f
                  addiw        s9, s8, 680
600:              c.li         ra, -1
                  c.ebreak;c.nop;
                  slt          s3, t6, a3
                  nop
                  or           ra, s9, s3
                  sltu         a0, a0, a5
                  sub          zero, s4, s3
                  slliw        ra, s7, 28
                  sltiu        s10, s7, -411
                  remuw        s11, tp, ra
                  c.slli       s8, 16
                  sll          t6, s0, s1
                  bltu         s7, a3, 618f
                  bltu         a2, s11, 633f
                  c.andi       s0, 21
                  remw         tp, s5, s9
                  fence
                  addiw        t4, t6, -1554
618:              c.subw       s0, a5
                  csrrsi       t2, 0x340, 0
                  bgeu         t6, gp, 625f
                  srli         s6, s10, 30
                  c.addi16sp   sp, 112
                  csrrwi       a6, 0x340, 31
                  slti         a2, a0, 455
625:              fence
                  remw         t3, s3, a0
                  addw         a5, s0, s7
                  slti         a1, gp, 500
                  sub          t4, t3, s5
                  add          gp, a3, sp
                  c.beqz       a1, 639f
                  fence
633:              c.beqz       a1, 637f
                  remu         s5, a4, gp
                  mulhu        s3, a1, t0
                  srlw         ra, t5, a0
637:              remuw        a5, s0, a4
                  sltiu        t4, a1, 538
639:              bge          zero, t6, 658f
                  sltiu        t3, t2, 1343
                  csrrw        zero, 0x340, t2
                  csrrc        t4, 0x340, s6
                  c.nop
                  c.beqz       a5, 657f
                  addiw        a4, s3, 1378
                  srai         t4, s9, 46
                  bltu         zero, t5, 657f
                  bge          a2, t5, 656f
                  bne          t6, s11, 655f
                  c.lui        a6, 2
                  or           a6, t5, s10
                  csrrsi       a4, 0x340, 0
                  c.xor        a0, a1
                  subw         t5, s11, a1
655:              bne          t1, a4, 674f
656:              bltu         zero, t5, 672f
657:              addi         t5, s2, -152
658:              csrrwi       s0, 0x340, 8
                  .4byte 0x00100073 # ebreak
                  srlw         sp, a3, a6
                  divu         s6, t3, s5
                  csrrw        s5, 0x340, a1
                  csrrsi       s2, 0x340, 29
                  csrrwi       gp, 0x340, 2
                  srlw         s5, s1, s3
                  srli         t2, zero, 12
                  mulw         s9, a1, t1
                  rem          s3, t4, t1
                  divw         a5, a7, t0
                  bgeu         sp, s2, 672f
                  bge          t1, a7, 691f
672:              c.bnez       a2, 676f
                  fence
674:              csrrs        sp, 0x340, t4
                  csrrs        t6, 0x340, s1
676:              and          t4, t3, s6
                  c.lui        s11, 28
                  divu         a6, tp, a7
                  blt          s7, s0, 682f
                  c.lui        ra, 7
                  fence
682:              c.or         a2, a4
                  div          s1, t0, t5
                  c.andi       a4, -1
                  sraiw        s6, a1, 25
                  div          s5, s10, s8
                  csrrsi       a4, 0x340, 7
                  addiw        s1, a6, 601
                  or           a6, ra, a7
                  bgeu         a6, t2, 700f
691:              div          zero, t6, a4
                  addi         zero, s10, -662
                  srli         t5, zero, 27
                  slliw        a0, ra, 3
                  c.lui        gp, 8
                  c.lui        t4, 16
                  slliw        a6, sp, 6
                  bne          a6, s2, 703f
                  mulhsu       a6, s5, t4
700:              rem          s2, t0, sp
                  sltu         s2, s11, s3
                  remu         s3, t1, t5
703:              remw         s1, s8, s2
                  bne          a7, s3, 716f
                  srl          t1, s8, ra
                  c.li         ra, -1
                  fence
                  fence.i
                  mulhu        t5, a4, gp
                  remuw        a3, sp, s2
                  c.addi       tp, -1
                  addi         tp, a2, 828
                  c.mv         t5, s8
                  sraiw        zero, sp, 15
                  csrrci       s0, 0x340, 19
716:              c.xor        a0, a5
                  c.addi4spn   s0, sp, 752
                  c.andi       a4, 22
                  c.ebreak;c.nop;
                  c.bnez       a4, 722f
                  srl          s9, tp, a3
722:              beq          a0, t1, 732f
                  slt          a0, s5, s6
                  c.bnez       a4, 740f
                  c.mv         a0, t2
                  bgeu         t1, ra, 738f
                  csrrs        s2, 0x340, a1
                  c.addi16sp   sp, 32
                  nop
                  rem          gp, a1, s5
                  c.slli       a6, 29
732:              sra          s9, a4, t4
                  addi         t4, t0, 2041
                  bgeu         a2, sp, 738f
                  c.nop
                  csrrci       t6, 0x340, 0
                  div          gp, gp, s6
738:              remu         s9, a1, t0
                  c.bnez       s1, 754f
740:              .4byte 0x00100073 # ebreak
                  c.bnez       a4, 755f
                  mulw         a0, t1, s11
                  auipc        s11, 202576
                  nop
                  c.srai       a2, 10
                  csrrci       sp, 0x340, 0
                  slli         t2, tp, 0
                  c.beqz       a0, 754f
                  c.addi4spn   a4, sp, 240
                  sll          a6, t6, zero
                  sraw         s8, a2, zero
                  csrrs        s1, 0x340, a2
                  div          s10, s1, s6
754:              and          t5, s6, s6
755:              slli         a7, a4, 40
                  c.srai       s1, 2
                  c.add        a6, t5
                  c.addi16sp   sp, 80
                  slti         a6, s11, 1831
                  sraiw        s5, t1, 19
                  c.beqz       a2, 781f
                  c.srli       a2, 2
                  sll          tp, a7, s1
                  remw         a1, s6, s11
                  srliw        s11, gp, 24
                  addiw        s5, s7, -45
                  auipc        a7, 632863
                  c.subw       s0, s1
                  or           t4, s6, a4
                  c.addi       a0, 1
                  c.nop
                  subw         t1, s9, s10
                  c.mv         s1, s2
                  srliw        t2, a4, 18
                  remuw        t4, s1, t3
                  csrrsi       s3, 0x340, 0
                  remuw        t6, ra, s5
                  sraiw        s10, s4, 7
                  fence.i
                  c.addi16sp   sp, 256
781:              mul          s9, a3, zero
                  addiw        s10, s8, 1536
                  bne          t6, s0, 791f
                  bltu         s4, t6, 788f
                  andi         t6, t6, 8
                  remw         s8, a7, t4
                  xori         zero, a0, 1838
788:              nop
                  mulw         s0, a1, s4
                  c.beqz       a4, 791f
791:              slliw        t5, s7, 4
                  srlw         zero, t0, t1
                  c.sub        a2, a3
                  c.and        a4, a1
                  c.addw       a1, a4
                  c.li         s8, -1
                  mul          s0, a7, a5
                  c.mv         t6, s11
                  addw         s8, s6, a4
                  remuw        a6, s1, a3
                  addiw        s10, s2, 244
                  c.li         s10, -1
                  subw         a1, t3, s3
                  sltu         a6, zero, sp
                  c.srli       s1, 17
                  c.mv         t5, a2
                  xor          a2, s3, t1
                  andi         t6, sp, 1023
                  bltu         a2, t0, 827f
                  divu         zero, s0, gp
                  slli         a0, s4, 62
                  c.slli       s1, 22
                  c.addw       a2, a0
                  blt          s1, s6, 816f
                  andi         s8, a4, -763
816:              divu         s11, ra, a3
                  or           t2, s2, tp
                  c.srli       a1, 10
                  c.addiw      a0, -1
                  mulhu        t1, s4, gp
                  subw         sp, a6, gp
                  csrrci       s5, 0x340, 21
                  and          t1, s3, ra
                  beq          s6, ra, 829f
                  andi         t3, t2, -2036
                  mulhu        a2, tp, s6
827:              divu         gp, t2, a2
                  bltu         s1, tp, 830f
829:              mulh         t4, a4, t0
830:              slliw        s1, ra, 0
                  .4byte 0x00100073 # ebreak
                  sra          s3, t4, a5
                  blt          s10, s2, 853f
                  remw         s6, a1, zero
                  divuw        s10, zero, t6
                  c.addw       a5, a1
                  bne          a1, t0, 838f
838:              div          s2, s3, a4
                  srliw        s0, s4, 29
                  c.addi16sp   sp, 96
                  slt          a5, a4, gp
                  slt          gp, s1, s8
                  srl          s2, s9, a1
                  srlw         s8, t1, a3
                  c.or         s1, a3
                  mulhu        s5, s0, ra
                  bltu         a5, a7, 851f
                  c.and        s1, s1
                  xor          t5, s2, s7
                  csrrw        zero, 0x340, s6
851:              csrrci       a4, 0x340, 0
                  remu         zero, t2, s4
853:              slti         a4, s3, 1277
                  fence
                  beq          a2, a7, 860f
                  srai         zero, s9, 49
                  c.nop
                  lui          a4, 661809
                  c.srai       a5, 30
860:              sll          t5, a0, a6
                  xor          s1, t3, s2
                  csrrci       s1, 0x340, 0
                  c.slli       s9, 5
                  mulw         s0, zero, a3
                  andi         s0, s0, -1039
                  sllw         a1, s1, a7
                  c.addw       a4, a0
                  ori          t4, a2, 1105
                  blt          a2, sp, 881f
                  and          s8, s7, tp
                  c.beqz       a1, 890f
                  blt          s10, s10, 890f
                  auipc        t5, 262293
                  fence
                  sltiu        s2, gp, 629
                  addiw        t6, a1, 270
                  c.li         sp, 21
                  sraw         t4, ra, s4
                  slt          gp, a1, s6
                  sllw         a4, tp, t6
881:              c.addi       s9, 14
                  sllw         t6, t5, gp
                  fence.i
                  andi         t4, t5, -429
                  srl          a1, a1, t3
                  srl          s3, a6, a7
                  srliw        s3, a5, 6
                  c.and        s1, s1
                  sra          t1, t6, s2
890:              c.xor        a1, a3
                  c.addw       a3, s1
                  fence.i
                  beq          s5, s0, 907f
                  csrrwi       s6, 0x340, 31
                  c.slli       sp, 30
                  nop
                  sllw         s10, s0, t1
                  divu         s3, s8, s5
                  sltiu        a3, t6, -1634
                  divu         a0, a5, a1
                  addiw        a4, a3, -1675
                  sraw         s9, gp, s7
                  c.bnez       a3, 906f
                  slli         s9, s1, 9
                  c.lui        a0, 28
906:              c.addw       a3, a2
907:              slli         sp, s11, 3
                  slt          s5, t3, t5
                  mulh         s1, s11, sp
                  addi         gp, zero, 0 #init loop 1 counter
                  c.addi16sp   sp, -16
                  nop
                  addi         s10, zero, 10 #init loop 1 limit
                  srli         a5, s7, 39
                  sra          s11, a1, a3
main_57_1_t:      remu         t5, t0, t0
                  addi         gp, gp, 5 #update loop 1 counter
                  divu         sp, s5, t1
                  sraiw        a1, a6, 13
                  addi         a2, zero, -5 #init loop 0 counter
                  c.add        sp, a6
                  sraw         s2, s11, s8
                  addi         zero, zero, 0 #init loop 0 limit
                  lui          s2, 551574
                  ori          t4, a6, 1735
                  c.addw       s0, s1
main_57_0_t:      c.nop
                  div          a0, s8, s5
                  sraw         t3, s4, a1
                  addi         a2, a2, 5 #update loop 0 counter
                  c.beqz       a2, main_57_0_t #branch for loop 0
                  sraiw        t4, s6, 15
                  divu         a7, a3, s11
                  mulhsu       s5, a3, s9
                  sll          a6, t4, t6
                  subw         s0, a6, s8
                  srl          tp, t2, gp
                  c.srli       s0, 15
                  c.srli       a4, 9
                  beq          gp, s10, main_57_1_t #branch for loop 1
                  divu         ra, s10, ra
                  rem          a7, s6, s11
                  xori         t4, tp, 1507
                  divuw        zero, gp, s2
                  c.addi       s10, -1
                  bltu         sp, zero, 930f
                  mul          tp, t0, s2
                  c.addi4spn   a4, sp, 240
                  sub          s3, a0, t1
                  c.or         a3, a5
                  mulhu        t2, s10, ra
                  lui          s5, 580034
                  c.subw       a3, a3
                  bne          s7, ra, 941f
                  c.andi       a4, -1
                  sub          s0, zero, a6
                  csrrs        a4, 0x340, s10
                  c.beqz       a4, 946f
                  remu         s2, t0, a1
                  c.xor        a4, a1
                  c.li         s1, -1
930:              fence
                  c.addiw      s1, -1
                  srai         s11, s11, 60
                  or           s2, s1, s2
                  slli         a6, tp, 18
                  mulh         s3, t5, a1
                  srliw        s9, a5, 11
                  c.subw       s1, a5
                  fence
                  subw         t6, a0, s3
                  add          a1, s3, s6
941:              remw         s10, tp, t1
                  c.add        a7, s2
                  remw         t2, a1, s8
                  fence
                  c.addiw      t1, -1
946:              sub          s8, a2, a1
                  sll          s8, s0, t3
                  sll          a5, t3, s6
                  csrrw        a7, 0x340, a5
                  lui          a3, 593588
                  c.addiw      s8, -1
                  srli         sp, tp, 20
                  sltu         sp, a4, s5
                  sll          s3, s3, s9
                  auipc        t5, 1003975
                  c.or         a2, a5
                  c.srai       s0, 14
                  divw         s8, s9, a0
                  csrrw        t4, 0x340, a3
                  c.srli       a2, 6
                  sltiu        s8, s11, -869
                  remuw        s6, sp, s0
                  c.addiw      s5, -1
                  mulh         s11, s9, t5
                  csrrwi       a0, 0x340, 22
                  srli         t5, a1, 5
                  fence
                  c.addi16sp   sp, -16
                  csrrci       t6, 0x340, 23
                  slli         a5, a3, 35
                  c.slli       s3, 3
                  csrrc        sp, 0x340, a2
                  sraiw        s6, a3, 15
                  auipc        s10, 513788
                  andi         sp, t5, -763
                  xor          t5, s9, t1
                  sltu         a4, s5, a0
                  c.bnez       s0, 988f
                  divuw        a7, sp, a4
                  beq          s9, s11, 995f
                  c.beqz       a1, 986f
                  xor          s3, a6, a3
                  addi         s9, t1, 327
                  sraw         s6, a7, t2
                  div          gp, s1, t4
986:              divu         a1, t3, a3
                  csrrci       t3, 0x340, 0
988:              srl          s6, t2, t1
                  srai         t4, tp, 63
                  div          s8, t6, s10
                  mulh         t2, gp, s8
                  subw         s6, s6, t3
                  slliw        s2, a2, 0
                  c.slli       s6, 11
995:              add          gp, a5, t2
                  divu         t3, ra, t1
                  or           zero, s8, s4
                  csrrci       a2, 0x340, 0
                  xor          a3, a7, tp
                  csrrc        t6, 0x340, a0
                  rem          s2, s1, s9
                  mulhu        s11, tp, a2
                  csrrsi       a1, 0x340, 22
                  c.andi       a3, -1
                  remu         tp, s4, s11
                  c.ebreak;c.nop;
                  c.addi       s11, 11
                  mulhu        t4, a6, s7
                  sll          t4, s3, a5
                  la           a7, sub_1
                  rem          s6, s4, s2
                  slli         s8, s5, 36
                  .4byte 0x00100073 # ebreak
                  csrrsi       s3, 0x340, 0
                  addi         a7, a7, -419
                  c.addi4spn   a4, sp, 64
                  bltu         s5, t1, main_j2 #branch to jump instr
                  mulhsu       sp, a0, zero
                  subw         a3, s10, a1
                  srli         s5, a3, 2
                  addiw        t4, a7, 1840
main_j2:          jalr         s6, a7, 420 #jump main -> sub_1
                  srlw         a5, a1, s3
                  sllw         s10, gp, a5
                  sraw         a1, t6, t4
                  add          sp, t6, a0
                  andi         t5, t2, -167
                  remw         a5, a1, s3
                  xori         s8, s5, 1076
                  c.andi       s0, -1
                  mulh         t1, zero, tp
                  mulw         t6, t6, s11
                  csrrwi       a1, 0x340, 16
                  c.andi       s0, 29
                  .4byte 0x00100073 # ebreak
                  fence.i
                  bne          s6, s5, 1036f
                  nop
                  c.or         a3, a3
                  and          s11, a0, a4
                  bge          zero, s10, 1035f
                  sllw         a7, a6, s10
                  bge          t5, t1, 1031f
                  addiw        ra, t6, -916
1031:             csrrw        s1, 0x340, s0
                  c.li         t2, -1
                  c.subw       a1, a1
                  addw         ra, a5, tp
1035:             divuw        sp, s6, a4
1036:             srlw         a6, s9, s4
                  sra          gp, a3, t3
                  fence
                  srli         a7, s8, 50
                  sub          gp, zero, s4
                  divu         gp, t1, s4
                  c.sub        a3, a5
                  srai         t2, s3, 43
                  and          t6, s5, t4
                  sra          t5, s6, a7
                  c.addiw      t5, 27
                  c.sub        a4, a2
                  c.or         a4, s0
                  blt          a4, s2, 1059f
                  c.li         s0, -1
                  c.add        tp, ra
                  subw         t3, s6, ra
                  c.mv         gp, t4
                  c.addiw      s11, 17
                  or           s0, ra, s3
                  c.and        a3, s0
                  csrrw        a5, 0x340, s0
                  c.ebreak;c.nop;
1059:             sraw         a4, ra, s7
                  remuw        sp, s11, a2
                  srliw        s6, sp, 23
                  csrrs        sp, 0x340, s9
                  blt          t1, s2, 1067f
                  c.addiw      t5, -1
                  lui          a3, 1039519
                  subw         a2, t2, s3
1067:             c.and        a2, s0
                  c.add        s5, s4
                  c.and        a3, a0
                  c.bnez       a4, 1076f
                  srai         s9, sp, 1
                  rem          t2, gp, s10
                  divuw        a4, t2, s10
                  c.addi4spn   a2, sp, 432
                  sltu         a0, s0, a1
1076:             addw         t2, t0, t5
                  slliw        s1, s2, 0
                  sltiu        s8, s10, -1399
                  andi         tp, t4, -501
                  csrrw        t1, 0x340, s4
                  c.subw       s0, a2
                  divuw        t2, s8, s7
                  c.slli       a3, 3
                  mulw         t3, s11, a5
                  divu         t5, t4, a0
                  sltiu        sp, s4, -1783
                  csrrci       s1, 0x340, 0
                  c.sub        a4, a1
                  srl          tp, t0, gp
                  ori          t6, ra, -1954
                  c.lui        s3, 27
                  mul          gp, t6, s0
                  sub          a2, t1, s7
                  bge          t5, a1, 1100f
                  csrrsi       s1, 0x340, 0
                  remw         t6, zero, a7
                  csrrs        t3, 0x340, a0
                  bge          gp, s8, 1114f
                  c.slli       s8, 30
1100:             fence.i
                  sltiu        zero, s10, 1992
                  csrrs        t3, 0x340, a1
                  c.mv         a2, a6
                  lui          zero, 930706
                  c.addi       t1, -1
                  sllw         s3, s10, s11
                  c.addw       a4, a1
                  c.andi       s1, -1
                  csrrw        t3, 0x340, t6
                  slt          s0, t1, gp
                  c.srai       s1, 15
                  bgeu         s0, ra, 1116f
                  c.xor        a0, a5
1114:             mul          a2, a0, s10
                  c.srli       a2, 3
1116:             mul          t6, s7, zero
                  remw         s9, t5, t1
                  la           a7, region_0+446 #start load_store_instr_stream_4
                  la           s6, region_0+1083 #start load_store_instr_stream_0
                  la           s3, region_0+1389 #start load_store_instr_stream_3
                  la           t1, region_0+1848 #start load_store_instr_stream_1
                  lbu          a0, -9(a7)
                  la           s0, region_0+385 #start load_store_instr_stream_2
                  lb           t5, 5(s3)
                  lh           a5, -4(a7)
                  lhu          s5, -313(s0)
                  lb           a4, -239(s6)
                  lh           t2, 39(s3)
                  lh           a0, -31(s3)
                  sh           s3, -8(t1)
                  lb           t4, -2(s6)
                  sb           a6, 816(s0)
                  lb           tp, 6(a7)
                  sh           s8, 39(s3)
                  lbu          t4, -250(s0)
                  lb           tp, 57(t1)
                  lhu          s11, 0(a7)
                  sb           s11, -45(t1)
                  sb           a3, -5(a7)
                  sb           t2, 1082(s0)
                  lhu          s1, -49(s6)
                  lw           t4, -187(s6)
                  lbu          sp, -93(s0)
                  lbu          gp, 15(a7)
                  lhu          s10, 1(s3)
                  lwu          s11, 631(s0)
                  sb           a0, 1(t1)
                  lb           ra, 291(s0)
                  sw           t0, -44(t1)
                  lb           a6, 64(s3)
                  sb           ra, 0(a7)
                  lh           a4, -217(s6)
                  lbu          sp, 18(s3) #end load_store_instr_stream_3
                  sw           t0, 339(s0)
                  lhu          t2, -26(t1) #end load_store_instr_stream_1
                  lh           s5, 1013(s0)
                  sb           s10, 8(a7) #end load_store_instr_stream_4
                  sb           s4, 88(s6)
                  sb           gp, 1189(s0) #end load_store_instr_stream_2
                  lhu          zero, 239(s6) #end load_store_instr_stream_0
                  div          ra, s9, a0
                  sll          s0, s8, ra
                  or           a0, ra, a2
                  lui          a0, 595739
                  slliw        s10, s8, 13
                  c.andi       a2, -1
                  csrrc        s0, 0x340, s4
                  c.addi4spn   a3, sp, 912
                  c.beqz       s1, 1134f
                  and          ra, s0, s9
                  sraw         s8, a1, s3
                  slliw        a0, s4, 3
                  sra          a0, t1, tp
                  mulhu        ra, t6, s1
                  xor          tp, zero, sp
                  nop
1134:             ori          a3, s0, 1066
                  bge          a3, a7, 1137f
                  beq          a7, t1, 1140f
1137:             c.addiw      t6, 26
                  srli         t4, zero, 52
                  rem          s6, t6, s4
1140:             csrrc        s3, 0x340, a4
                  csrrs        a4, 0x340, s0
                  xor          s0, a4, a2
                  addw         a1, s4, s1
                  rem          a5, a0, s10
                  sltiu        s8, s5, -397
                  c.bnez       a3, 1158f
                  sltu         a7, s3, a3
                  c.lui        ra, 29
                  c.bnez       a1, 1159f
                  srl          t1, s5, s3
                  csrrwi       a7, 0x340, 16
                  divuw        s5, t3, a4
                  c.bnez       s1, 1168f
                  mulhsu       a1, t3, s4
                  sraiw        a3, a3, 11
                  csrrwi       s11, 0x340, 30
                  c.addi4spn   s1, sp, 848
1158:             fence
1159:             slliw        s8, s3, 27
                  divuw        gp, a7, t5
                  csrrwi       s2, 0x340, 31
                  c.andi       a1, -1
                  c.addiw      s5, 30
                  slli         a6, s6, 39
                  fence.i
                  sraw         gp, s2, s4
                  srli         s1, s11, 21
1168:             slliw        sp, s3, 10
                  csrrc        a5, 0x340, s4
                  c.add        s0, a3
                  c.nop
                  rem          s8, s9, s8
                  addiw        gp, zero, 351
                  sra          a3, a7, t3
                  c.xor        a0, a2
                  c.subw       a0, a2
                  c.nop
                  divw         s6, t0, s6
                  remuw        a3, t0, t6
                  c.addi16sp   sp, 160
                  slti         t5, t4, 472
                  .4byte 0x00100073 # ebreak
                  nop
                  divw         s1, a6, s5
                  csrrci       t4, 0x340, 0
                  c.ebreak;c.nop;
                  add          s3, t0, a5
                  sllw         t5, s0, a1
                  sraiw        s6, s5, 6
                  blt          s0, tp, 1206f
                  andi         a3, t4, 1102
                  divuw        gp, a4, a6
                  c.addi16sp   sp, 160
                  srai         s6, a2, 52
                  csrrc        t5, 0x340, a4
                  sll          a0, t5, a0
                  xori         gp, ra, -1971
                  ori          t3, s8, -1228
                  slli         a0, t4, 62
                  bltu         a2, a0, 1204f
                  c.addiw      s8, -1
                  remuw        s11, a3, s8
                  sra          a5, a4, s4
1204:             lui          t6, 967146
                  sraw         s9, a2, s5
1206:             csrrci       t5, 0x340, 0
                  c.xor        a4, s1
                  c.addw       a2, a3
                  xor          a0, t4, tp
                  andi         t1, s11, -653
                  auipc        gp, 101412
                  c.addiw      ra, 27
                  sltu         a2, s1, a1
                  c.add        a4, a0
                  csrrs        t1, 0x340, t6
                  c.xor        a0, s0
                  csrrwi       s3, 0x340, 26
                  sll          sp, a1, t5
                  c.sub        a2, a2
                  remw         s11, t1, a5
                  c.lui        t2, 25
                  c.srai       s0, 26
                  c.mv         t3, s9
                  subw         s5, t2, s1
                  c.addi4spn   a0, sp, 336
                  mulhsu       zero, s2, gp
                  c.beqz       a2, 1231f
                  addw         s11, gp, t4
                  sraiw        s6, s11, 29
                  c.subw       a3, a5
1231:             mulhu        t3, t0, s4
                  c.or         a2, a1
                  csrrci       a2, 0x340, 0
                  c.bnez       a0, 1242f
                  csrrsi       gp, 0x340, 0
                  srli         a6, a0, 48
                  fence
                  c.nop
                  sub          a3, t4, s2
                  sub          s5, s4, tp
                  c.li         t6, 19
1242:             xor          t5, s10, a7
                  remuw        t5, tp, a0
                  c.slli       t5, 24
                  fence
                  fence
                  c.srai       a1, 12
                  c.addiw      s8, 26
                  nop
                  srliw        a4, ra, 27
                  bltu         s6, ra, 1253f
                  addw         sp, a5, a2
1253:             sraw         a6, t1, a1
                  ori          t6, t5, 929
                  sllw         s3, sp, zero
                  mulh         t3, t3, a7
                  mulhu        a1, a2, a5
                  divw         zero, s5, sp
                  csrrsi       s1, 0x340, 0
                  c.addiw      a5, 21
                  mulhu        s2, a7, s0
                  srliw        a5, s7, 20
                  beq          s8, s11, 1268f
                  addw         t1, a2, s11
                  ori          a3, s9, -532
                  remuw        a1, s11, ra
                  srai         s1, a1, 13
1268:             bgeu         s9, sp, 1278f
                  c.or         a5, a5
                  csrrsi       s5, 0x340, 2
                  c.beqz       a3, 1277f
                  c.andi       a2, 25
                  slliw        s3, a2, 11
                  sllw         t5, sp, a3
                  c.sub        a4, a3
                  blt          t5, tp, 1288f
1277:             and          s8, a7, a1
1278:             c.or         a3, a0
                  c.or         a1, a2
                  and          a7, s1, s6
                  sll          sp, t0, s4
                  c.xor        a4, s0
                  xori         tp, s7, 1847
                  sraw         a5, t2, s2
                  addw         a0, s0, gp
                  auipc        a2, 3020
                  c.andi       s0, -1
1288:             mulh         a6, s6, s11
                  csrrsi       a5, 0x340, 26
                  srliw        s2, sp, 14
                  .4byte 0x00100073 # ebreak
                  c.andi       s1, 2
                  andi         s5, zero, -1661
                  c.srai       a3, 21
                  sraw         t4, s3, t1
                  mulw         a3, zero, s4
                  sll          s0, s6, t4
                  mulhsu       t5, s10, t1
                  auipc        s8, 758864
                  c.mv         t2, s8
                  slliw        s0, t6, 22
                  sltiu        zero, tp, 2038
                  nop
                  c.addi       gp, 24
                  sraw         a7, a3, ra
                  mulhu        zero, t2, sp
                  c.srli       a3, 6
                  divuw        s10, s10, a3
                  slliw        sp, a6, 23
                  sub          s6, a1, a5
                  srliw        sp, s9, 1
                  divu         a5, a5, s8
                  srlw         t4, s11, s6
                  subw         s5, a5, a5
                  sraw         a1, ra, t3
                  fence.i
                  c.nop
                  c.addi16sp   sp, -16
                  sraw         s9, a7, t3
                  c.or         a2, a0
                  c.or         a2, s1
                  mulhsu       a5, tp, a0
                  divuw        t3, a0, s8
                  slt          gp, s10, a3
                  c.bnez       a2, 1327f
                  divw         s6, s6, s11
1327:             c.addi4spn   a0, sp, 896
                  csrrc        t3, 0x340, s5
                  srlw         s6, s11, s6
                  sub          a1, t6, sp
                  c.andi       a0, -1
                  c.subw       a0, s0
                  c.addi       ra, 6
                  sltu         s0, a0, s6
                  div          a6, s3, a7
                  div          zero, s11, a2
                  c.addw       a1, s0
                  c.addi       t1, 12
                  c.slli       s8, 10
                  ori          s2, a4, -1679
                  c.slli       a4, 3
                  c.ebreak;c.nop;
                  csrrci       sp, 0x340, 20
                  csrrw        a5, 0x340, ra
                  slt          a7, s7, s1
                  nop
                  slliw        a2, t2, 5
                  divu         a2, sp, s10
                  xori         a3, s7, 177
                  c.srli       s1, 19
                  c.xor        s0, a2
                  c.addi4spn   s1, sp, 992
                  srl          s8, tp, a4
                  c.and        a5, a5
                  mulw         t4, ra, s7
                  bgeu         s11, s6, 1374f
                  lui          t5, 995156
                  fence
                  srl          a2, s10, a3
                  addw         t1, a5, s1
                  c.addi       tp, 11
                  remuw        s8, t5, s10
                  csrrs        s1, 0x340, t0
                  bge          a5, ra, 1369f
                  addw         a3, s3, s0
                  c.addi4spn   a0, sp, 928
                  beq          t1, t6, 1380f
                  csrrs        a2, 0x340, s3
1369:             c.and        a0, a3
                  .4byte 0x00100073 # ebreak
                  csrrs        tp, 0x340, a4
                  la           a5, sub_3
                  c.nop
                  addi         a5, a5, 161
                  or           s9, s9, s8
                  bltu         s7, s7, main_j1 #branch to jump instr
                  or           gp, s2, a0
main_j1:          jalr         s6, a5, -161 #jump main -> sub_3
                  srl          t6, s4, t2
                  slli         tp, t6, 5
                  bgeu         a4, s0, 1378f
                  divuw        t4, s5, s0
1374:             c.srli       a0, 8
                  divw         ra, s9, t0
                  rem          sp, s8, gp
                  c.sub        s1, s1
1378:             c.srai       a2, 14
                  srl          a0, a2, s4
1380:             bge          s8, a1, 1399f
                  bltu         s11, a4, 1385f
                  bltu         a3, t1, 1402f
                  c.lui        t6, 12
                  fence.i
1385:             add          t3, s4, sp
                  subw         a6, t3, zero
                  c.slli       t2, 25
                  c.ebreak;c.nop;
                  c.and        a5, a2
                  divuw        a4, gp, t0
                  xori         s11, tp, -20
                  srli         s1, a5, 5
                  sll          t4, a7, t2
                  csrrsi       s3, 0x340, 22
                  sltiu        s9, t0, -629
                  sllw         s1, s4, s10
                  c.addi16sp   sp, 208
                  slti         zero, a4, 1076
1399:             c.srai       s0, 26
                  mulw         a5, ra, s5
                  addiw        s11, a6, 1952
1402:             sll          s10, s6, tp
                  slti         t2, a3, -336
                  srai         a2, s3, 0
                  c.addi16sp   sp, -16
                  ori          a7, t0, 2032
                  c.sub        a1, a0
                  sltiu        s11, a5, -1572
                  sraw         s5, a6, t0
                  csrrwi       s0, 0x340, 17
                  mulw         zero, t0, s5
                  addiw        s1, a2, -956
                  add          s8, t6, a2
                  sra          s2, t5, zero
                  csrrc        gp, 0x340, s10
                  nop
                  srai         zero, s3, 51
                  or           s6, t5, tp
                  csrrs        a1, 0x340, a5
                  c.ebreak;c.nop;
                  mul          a6, a1, s11
                  c.ebreak;c.nop;
                  bltu         s0, t5, 1431f
                  addiw        a1, t4, 1306
                  subw         s10, a2, t3
                  addiw        s6, a7, 149
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  c.sub        a1, a2
                  div          a0, s9, t1
1431:             xor          t5, s8, s9
                  csrrci       a1, 0x340, 31
                  c.li         t2, 14
                  mulhsu       s5, t4, s7
                  sub          a7, a6, sp
                  beq          s6, t3, 1452f
                  slt          a1, t6, s10
                  srl          s8, s6, s7
                  csrrsi       gp, 0x340, 1
                  c.slli       t5, 11
                  remu         zero, t0, a0
                  remu         a1, sp, a4
                  sub          s3, sp, ra
                  blt          gp, s6, 1463f
                  c.and        a3, a1
                  c.srai       a3, 28
                  c.add        t5, ra
                  divu         t1, t3, s9
                  sll          a3, s11, s11
                  bltu         t5, s4, 1462f
                  add          ra, a0, s4
1452:             sraw         a3, a1, a2
                  sra          a4, s5, a1
                  bgeu         a7, s6, 1456f
                  slti         s8, a3, -1816
1456:             sraw         a7, a5, t4
                  c.subw       a5, a4
                  addw         a0, s11, sp
                  remw         t1, sp, s9
                  divu         t2, t4, s1
                  sra          t3, s8, t2
1462:             sll          a3, tp, a3
1463:             xori         s1, s10, 1383
                  c.addi       t3, 20
                  c.xor        a2, a4
                  c.lui        s0, 4
                  c.add        t5, s5
                  sll          s6, a3, s6
                  div          t3, a5, a2
                  subw         a2, s0, s8
                  c.add        s1, a1
                  or           t4, s6, t1
                  mulhsu       a0, a3, ra
                  csrrwi       t4, 0x340, 12
                  bne          t4, t0, 1495f
                  c.nop
                  .4byte 0x00100073 # ebreak
                  remu         s2, a6, a3
                  c.addiw      t5, 22
                  add          t5, s4, a0
                  sraiw        s9, s2, 20
                  and          a6, s2, s2
                  slt          a2, ra, s8
                  c.nop
                  beq          a7, s11, 1495f
                  c.srai       a4, 17
                  c.li         s11, 10
                  sraw         sp, s8, s1
                  sll          a3, s6, s10
                  remuw        t3, a2, a1
                  slli         a2, s8, 48
                  srl          t3, s8, a1
                  c.srai       a4, 1
                  add          s1, s8, s8
1495:             divu         a2, s8, a5
                  c.bnez       a2, 1506f
                  srai         gp, a3, 34
                  c.lui        s2, 27
                  c.addi16sp   sp, 112
                  sraiw        tp, a6, 12
                  .4byte 0x00100073 # ebreak
                  beq          sp, s2, 1516f
                  srliw        a1, s0, 3
                  bltu         zero, s4, 1507f
                  or           a0, a7, zero
1506:             csrrs        sp, 0x340, ra
1507:             divw         t1, s9, t4
                  div          a1, s4, s1
                  sltu         a6, t3, t3
                  c.srli       a3, 8
                  c.addi       s9, -1
                  sll          a3, a1, sp
                  c.lui        ra, 1
                  srlw         t4, s1, ra
                  mulhu        a7, t3, s0
1516:             sraiw        t5, s4, 18
                  xor          s1, t2, gp
                  srli         zero, t2, 48
                  c.addi16sp   sp, -16
                  bgeu         a4, t6, 1524f
                  c.bnez       a0, 1522f
1522:             xori         a6, t6, -374
                  sltiu        gp, a7, -1843
1524:             slli         t6, a2, 27
                  sllw         t4, zero, s2
                  remu         t3, s2, s7
                  c.xor        a4, s1
                  fence.i
                  mul          t5, s0, s3
                  xor          t6, t6, t5
                  fence.i
                  lui          s5, 810657
                  divu         s11, ra, s6
                  bge          s7, t2, 1549f
                  c.addw       a3, a2
                  c.and        a4, a1
                  or           tp, a3, a6
                  mulhsu       s9, s4, a6
                  csrrci       a4, 0x340, 0
                  csrrc        tp, 0x340, a5
                  sra          s10, s10, t6
                  xor          t3, t2, a6
                  fence
                  c.addiw      a1, -1
                  andi         s3, s1, 669
                  .4byte 0x00100073 # ebreak
                  c.srai       a2, 19
                  c.addw       a4, s0
1549:             c.srai       a5, 11
                  sll          t5, s9, a3
                  mulh         s8, t1, s7
                  csrrsi       a2, 0x340, 20
                  csrrs        a6, 0x340, t3
                  srlw         a0, ra, s5
                  c.li         ra, -1
                  bgeu         t2, s6, 1562f
                  sra          t1, a3, a7
                  sub          s9, gp, s2
                  c.sub        a5, a0
                  xor          a3, t1, s1
                  c.li         s9, 25
1562:             auipc        a4, 567344
                  fence
                  mulhu        t3, s9, t2
                  csrrs        t1, 0x340, tp
                  add          s5, tp, s3
                  c.nop
                  srai         t4, t2, 12
                  c.and        a0, s1
                  mulh         s8, a4, zero
                  c.subw       s1, a5
                  bne          a3, tp, 1582f
                  mulhsu       gp, a2, gp
                  nop
                  c.addi       s0, -1
                  srl          s9, a1, zero
                  slliw        t3, s5, 21
                  c.andi       a2, 8
                  bne          t4, s10, 1581f
                  sraw         t1, a7, tp
1581:             c.addi16sp   sp, -16
1582:             c.andi       a1, -1
                  c.addi       s9, -1
                  c.and        a2, a4
                  c.addw       a2, a1
                  slti         a4, a7, -1359
                  fence.i
                  c.or         s1, a3
                  c.addiw      gp, 17
                  c.add        s1, s1
                  sraw         ra, t2, s9
                  csrrc        t1, 0x340, t3
                  csrrwi       zero, 0x340, 24
                  lui          s1, 584398
                  c.bnez       a2, 1598f
                  bne          a7, s0, 1615f
                  slliw        s0, s1, 13
1598:             divw         a2, s7, s7
                  csrrwi       t2, 0x340, 18
                  csrrw        s5, 0x340, t2
                  remu         t6, s10, t1
                  srli         s0, a1, 17
                  c.bnez       s1, 1617f
                  add          s0, s7, s11
                  bltu         a7, s7, 1609f
                  ori          s8, t0, 695
                  srliw        t1, s1, 1
                  c.addiw      s5, 24
1609:             xor          a5, ra, a4
                  addiw        zero, ra, -1997
                  remu         a4, s0, s5
                  srai         a2, t3, 21
                  remw         t5, a0, s5
                  c.addiw      a6, -1
1615:             c.srai       s1, 9
                  mulhsu       a4, a0, s3
1617:             divuw        a7, a3, gp
                  c.mv         s2, t0
                  c.addw       s0, a4
                  c.addi16sp   sp, 288
                  mul          t4, t3, tp
                  sltiu        zero, s2, 1601
                  rem          t4, a3, ra
                  slliw        t2, s0, 21
                  mul          sp, a6, s0
                  srai         a7, s2, 57
                  xor          s11, s11, s2
                  csrrw        s1, 0x340, zero
                  srli         t2, a2, 60
                  c.subw       a4, a4
                  fence.i
                  and          a0, a3, tp
                  sub          s3, t3, a3
                  beq          s9, a6, 1638f
                  srli         s8, a4, 35
                  remw         s5, zero, s1
                  bltu         s3, s4, 1641f
1638:             fence.i
                  srlw         s0, t5, s11
                  c.and        a2, a4
1641:             c.srli       s0, 22
                  andi         s3, a1, 2014
                  c.xor        a0, a0
                  c.addiw      s6, 7
                  mul          ra, t2, s9
                  sltu         a4, t5, a3
                  srai         s9, a6, 17
                  c.or         a2, a5
                  c.ebreak;c.nop;
                  bltu         s10, a5, 1662f
                  add          a5, s9, ra
                  c.addiw      s0, -1
                  mulhu        a3, t3, a6
                  c.addi       s1, -1
                  sraw         s2, s1, s11
                  .4byte 0x00100073 # ebreak
                  sraiw        t6, ra, 28
                  c.srli       a2, 24
                  sllw         t6, ra, a0
                  bgeu         s5, s5, 1666f
                  beq          s1, sp, 1681f
1662:             sll          a1, sp, ra
                  csrrs        zero, 0x340, sp
                  sltu         t2, s8, s6
                  c.slli       s5, 30
1666:             fence
                  divuw        sp, s2, s6
                  c.li         t2, 17
                  mulhsu       t5, s4, sp
                  c.li         tp, 19
                  c.li         s3, 10
                  nop
                  c.ebreak;c.nop;
                  c.xor        a3, a5
                  csrrci       t1, 0x340, 12
                  mul          a4, s3, s11
                  add          s10, a3, zero
                  addi         s6, s3, -733
                  bltu         s0, a6, 1699f
                  sllw         t3, s0, a3
1681:             sub          s3, s0, t0
                  add          a5, zero, t3
                  c.addiw      tp, 20
                  c.mv         tp, s9
                  rem          gp, tp, a4
                  xor          s3, a2, s10
                  c.bnez       s1, 1695f
                  c.addi       s1, 6
                  c.lui        s8, 4
                  xor          t6, a1, a5
                  c.subw       a3, a2
                  c.ebreak;c.nop;
                  c.beqz       a2, 1711f
                  divw         a2, a0, s9
1695:             c.beqz       s0, 1697f
                  addi         s10, a3, 1078
1697:             addiw        s10, s4, 982
                  mulhu        a4, a4, t5
1699:             blt          t5, s8, 1712f
                  mul          s0, ra, ra
                  .4byte 0x00100073 # ebreak
                  sraiw        s5, a3, 29
                  mulhsu       a5, t0, s0
                  mulw         t1, s1, a6
                  csrrsi       a4, 0x340, 23
                  mulhsu       tp, ra, t1
                  c.and        a5, s0
                  fence.i
                  sraw         s3, s5, ra
                  c.mv         sp, t0
1711:             slli         s8, s0, 28
1712:             fence.i
                  nop
                  div          zero, t2, t5
                  srli         ra, a0, 34
                  c.add        s5, a2
                  remuw        t6, sp, t2
                  divuw        a4, s2, s6
                  sraiw        a2, s2, 0
                  srai         s0, s0, 49
                  c.ebreak;c.nop;
                  mulhsu       a6, s8, s2
                  add          s9, sp, s5
                  csrrsi       a6, 0x340, 17
                  slt          ra, a6, s4
                  c.beqz       s1, 1728f
                  xori         a0, s3, -153
1728:             csrrs        s8, 0x340, s11
                  c.addw       s1, a0
                  beq          a2, a5, 1740f
                  blt          t2, s3, 1735f
                  divuw        a4, s6, s9
                  mul          a3, a3, a5
                  beq          zero, s1, 1735f
1735:             divuw        a4, a0, t4
                  sra          s0, s8, a2
                  slti         t2, s2, 122
                  sraw         t2, s8, s2
                  sraw         sp, a6, tp
1740:             mulh         a2, s6, t6
                  c.or         a0, a3
                  fence
                  c.addiw      t5, -1
                  csrrsi       t6, 0x340, 0
                  srl          s5, s11, s5
                  c.srli       a3, 14
                  remw         s10, t2, t1
                  remuw        tp, s2, s9
                  mulw         s3, tp, t4
                  sllw         s10, s2, zero
                  c.and        a4, a2
                  andi         t2, t2, 1259
                  sraiw        t5, sp, 1
                  beq          tp, a2, 1759f
                  c.andi       a1, 1
                  sll          sp, sp, t5
                  c.addi       gp, -1
                  slliw        sp, s3, 17
1759:             c.add        s8, s1
                  xor          a6, t1, gp
                  csrrc        ra, 0x340, t1
                  sltu         s1, s6, zero
                  c.slli       t6, 9
                  xori         a0, s8, 598
                  add          s11, s9, s6
                  slti         t2, t0, 1681
                  bltu         tp, a6, 1772f
                  mulw         a7, zero, s11
                  remuw        t2, t4, t1
                  c.subw       s0, a3
                  slli         s5, t1, 18
1772:             c.addi4spn   s1, sp, 608
                  sll          s6, s6, s2
                  c.li         s8, -1
                  rem          t5, zero, a1
                  bltu         a3, a3, 1786f
                  c.addiw      t1, -1
                  srl          a7, t2, a4
                  csrrci       s11, 0x340, 0
                  c.mv         a5, s11
                  c.lui        s9, 29
                  c.addi4spn   s1, sp, 560
                  beq          a0, gp, 1795f
                  rem          a7, a7, s9
                  c.xor        a0, a4
1786:             c.addi4spn   a1, sp, 144
                  c.or         s1, a0
                  fence
                  nop
                  sub          t5, s3, ra
                  c.add        s0, ra
                  srliw        s0, a5, 4
                  c.srli       a3, 9
                  divw         s5, a0, a2
1795:             add          a2, gp, a6
                  c.andi       s1, -1
                  sub          a3, a6, s2
                  divu         a3, t5, a6
                  andi         a1, s3, 1308
                  divw         t1, ra, s11
                  xor          a0, tp, a2
                  c.beqz       a5, 1810f
                  blt          a7, a7, 1819f
                  c.subw       a5, a5
                  csrrc        s6, 0x340, t1
                  sub          t4, s1, s8
                  mulw         a2, a1, a0
                  addiw        s8, a0, 1217
                  csrrw        tp, 0x340, a2
1810:             remuw        s11, s8, tp
                  sraiw        t3, a4, 28
                  c.or         a5, a4
                  divu         s0, t6, s10
                  c.addi16sp   sp, -16
                  xori         s0, t0, -695
                  add          t1, s7, s8
                  c.addi16sp   sp, -16
                  bne          t0, s8, 1837f
1819:             c.lui        s9, 14
                  remw         t6, t2, t2
                  sll          tp, s9, t4
                  c.addiw      a2, 23
                  c.beqz       a5, 1839f
                  remw         s11, s1, zero
                  remu         s5, tp, a5
                  ori          s2, tp, -1970
                  c.addi16sp   sp, -16
                  bltu         s1, s9, 1834f
                  sltu         a7, zero, s1
                  remw         a2, t3, s0
                  slliw        tp, a3, 1
                  and          a7, s2, s7
                  rem          zero, t5, t3
1834:             addiw        a1, s3, 1821
                  c.addi4spn   a4, sp, 352
                  sll          s11, a2, a2
1837:             subw         tp, s3, a4
                  c.srli       a0, 26
1839:             c.slli       a3, 13
                  div          sp, t6, s5
                  subw         t6, a7, t1
                  divuw        s1, s3, s9
                  c.srli       a2, 21
                  mulw         t5, t4, s4
                  divuw        a3, ra, ra
                  addi         zero, s9, 463
                  bltu         s4, sp, 1851f
                  or           s1, zero, a7
                  c.addi       ra, 26
                  sub          t1, t1, sp
1851:             remw         a1, s7, t0
                  c.addw       a2, a1
                  addi         s11, a7, -592
                  div          t5, a4, a7
                  mulh         t6, t2, t3
                  c.sub        a0, s0
                  c.add        s5, a2
                  c.sub        s1, a3
                  c.srai       s1, 10
                  addiw        t5, s5, -697
                  c.addiw      t2, 20
                  slliw        t5, ra, 21
                  sltiu        s5, a0, -197
                  andi         a2, a5, 364
                  bne          gp, s9, 1870f
                  csrrwi       t5, 0x340, 23
                  divuw        a6, s7, zero
                  c.beqz       a1, 1872f
                  sltu         s0, a6, s9
1870:             sraw         sp, s1, s2
                  slt          t3, gp, s0
1872:             andi         a0, s6, 623
                  xor          t5, s4, s4
                  .4byte 0x00100073 # ebreak
                  srl          a0, ra, a1
                  slt          ra, a7, t0
                  bne          s11, t4, 1887f
                  sltiu        a5, s0, 54
                  xor          s8, a7, t3
                  sraiw        zero, zero, 28
                  slli         s2, a2, 53
                  add          s6, t0, s10
                  sraiw        s6, gp, 0
                  addw         s9, s1, gp
                  csrrs        a2, 0x340, a3
                  c.lui        s10, 28
1887:             c.addi16sp   sp, -16
                  c.ebreak;c.nop;
                  c.srli       a0, 20
                  c.addi4spn   a5, sp, 288
                  fence.i
                  slti         s5, t5, -1698
                  csrrwi       ra, 0x340, 16
                  rem          tp, a0, s11
                  c.bnez       a2, 1903f
                  c.subw       a3, a0
                  c.addi4spn   s1, sp, 208
                  csrrs        a7, 0x340, s11
                  mulh         a6, a4, a0
                  slti         a3, ra, -1134
                  andi         s11, s6, -1817
                  srai         a1, s3, 52
1903:             divu         tp, a1, s10
                  ori          t2, t5, 79
                  c.subw       a2, a0
                  mulhu        a6, s8, s1
                  slliw        s10, a1, 24
                  andi         s1, a5, -576
                  .4byte 0x00100073 # ebreak
                  c.slli       sp, 19
                  addi         a1, a2, 1255
                  c.li         s11, 27
                  csrrci       a3, 0x340, 0
                  fence.i
                  c.slli       a1, 12
                  sraiw        a4, t3, 29
                  nop
                  c.and        s1, a1
                  rem          ra, s2, s7
                  ori          t6, s4, 743
                  srl          s0, s11, zero
                  div          a1, t1, s7
                  xori         s10, t2, -23
                  c.li         a4, -1
                  bltu         t2, s3, 1941f
                  addw         s5, a7, t4
                  xor          s5, s2, a6
                  remw         s10, s3, zero
                  nop
                  mulw         a2, s0, t0
                  csrrs        s9, 0x340, s10
                  sra          a1, a4, s3
                  addw         s5, s11, a6
                  divuw        s6, gp, s10
                  subw         ra, ra, a0
                  c.subw       a2, s1
                  remu         s6, s3, s5
                  and          a3, s1, t5
                  bge          s2, a2, 1959f
                  c.bnez       a3, 1941f
1941:             srai         gp, s11, 9
                  c.slli       sp, 16
                  mulhu        tp, s9, a3
                  bne          a6, s10, 1946f
                  fence.i
1946:             divw         t1, t1, ra
                  bltu         s8, a2, 1949f
                  mulw         s5, a4, s4
1949:             div          a7, s6, t3
                  addw         a7, s4, zero
                  fence.i
                  srli         a3, tp, 60
                  remu         t6, s8, a0
                  c.addi4spn   a2, sp, 48
                  bne          s1, s5, 1961f
                  c.srli       s0, 27
                  c.or         a2, a4
                  c.addw       a1, a5
1959:             c.andi       a2, -1
                  c.ebreak;c.nop;
1961:             fence.i
                  sraiw        t5, s7, 2
                  srlw         s8, zero, tp
                  sra          tp, t1, zero
                  sraiw        t2, t2, 3
                  divu         s6, t4, t0
                  c.xor        a1, a5
                  slli         a5, a3, 60
                  c.beqz       a3, 1982f
                  c.mv         t5, t6
                  mul          s1, a0, a4
                  mulw         t3, a6, tp
                  csrrci       a6, 0x340, 12
                  c.bnez       a5, 1976f
                  rem          s9, s1, t1
1976:             c.addiw      a4, 15
                  csrrsi       s10, 0x340, 3
                  lui          t1, 91609
                  c.or         a2, a4
                  c.addi       s3, -1
                  divu         s2, s11, s5
1982:             addw         gp, s4, t2
                  addw         s9, s0, s2
                  bltu         s5, s3, 1996f
                  c.addiw      s1, -1
                  c.subw       a0, a4
                  csrrci       s6, 0x340, 25
                  c.bnez       a1, 2006f
                  bne          s4, s0, 1999f
                  auipc        ra, 184580
                  bgeu         ra, ra, 1995f
                  c.addiw      s6, 7
                  slt          a4, ra, t6
                  srli         s0, a0, 15
1995:             addi         t6, a2, -2011
1996:             addw         zero, s0, s9
                  c.add        t6, s1
                  c.and        a0, a1
1999:             mul          a4, a6, tp
                  c.or         a2, a5
                  c.srli       a2, 31
                  lui          t6, 1023642
                  c.addi16sp   sp, 400
                  ori          t2, s4, -1202
                  srl          s2, s1, t3
2006:             sll          a0, s10, s0
                  bge          t2, t5, 2027f
                  c.xor        a2, s1
                  srliw        t5, s11, 25
                  sll          a0, t4, a7
                  c.add        a7, a3
                  bne          t6, gp, 2028f
                  sllw         a2, t4, t6
                  csrrsi       gp, 0x340, 0
                  csrrci       a5, 0x340, 23
                  remuw        a2, t3, t3
                  c.sub        a4, a2
                  remw         a4, a5, s1
                  c.sub        s1, a1
                  csrrw        t2, 0x340, ra
                  addi         t1, a1, 1287
                  c.li         s5, -1
                  c.nop
                  c.or         a4, a5
                  c.lui        a5, 9
                  sraw         gp, s0, a3
2027:             c.mv         s9, a2
2028:             csrrwi       a6, 0x340, 13
                  srlw         s2, s9, s4
                  divu         s11, s2, s10
                  c.addi       t4, -1
                  and          a2, s5, t1
                  fence.i
                  c.xor        a0, s1
                  addi         a3, zero, 270
                  c.addw       a4, s1
                  remu         t2, a1, t5
                  fence
                  bgeu         s10, s11, 2047f
                  remw         s3, sp, s1
                  c.nop
                  c.mv         t4, sp
                  c.subw       a3, s1
                  addi         a4, s7, 573
                  bge          a4, s6, 2057f
                  c.slli       s3, 9
2047:             fence
                  lui          s9, 9069
                  mul          s3, s2, ra
                  slti         s10, s2, -44
                  c.mv         a5, s1
                  c.andi       a4, -1
                  csrrci       sp, 0x340, 0
                  c.xor        s0, s1
                  nop
                  srai         t3, t6, 39
2057:             c.nop
                  c.andi       a4, 25
                  sub          gp, a4, tp
                  mulw         a1, ra, zero
                  addiw        s10, s8, 1996
                  slt          s8, s8, a0
                  addi         s3, zero, -1168
                  beq          s2, s11, 2079f
                  c.li         t3, 17
                  subw         t1, s7, s2
                  srli         t4, t0, 61
                  nop
                  sltiu        s1, s11, -441
                  or           t3, s7, s6
                  c.li         t4, 28
                  and          s5, s7, s9
                  slliw        s6, s2, 27
                  remw         ra, t2, t3
                  slliw        tp, t3, 22
                  remu         t3, s6, s3
                  csrrwi       a7, 0x340, 14
                  ori          zero, s2, 1097
2079:             bltu         s11, s1, 2083f
                  c.mv         s6, t5
                  csrrc        a7, 0x340, sp
                  csrrw        a7, 0x340, a0
2083:             mulhsu       s5, sp, s8
                  c.addi       s8, 21
                  csrrci       t5, 0x340, 28
                  bge          t5, t2, 2100f
                  srlw         t1, a5, t5
                  srai         s5, a7, 46
                  remuw        t6, t2, s5
                  c.addw       a2, a2
                  csrrci       s5, 0x340, 12
                  addw         sp, a1, a5
                  blt          s11, s4, 2112f
                  csrrci       a5, 0x340, 0
                  bltu         t2, ra, 2105f
                  csrrci       s11, 0x340, 0
                  mulhsu       a4, t4, a4
                  sltu         s3, tp, a0
                  c.srli       a2, 7
2100:             c.addiw      s9, -1
                  csrrw        s8, 0x340, a1
                  c.add        s9, t2
                  mulw         a0, s11, s11
                  fence
2105:             c.andi       a1, -1
                  csrrsi       t1, 0x340, 12
                  c.subw       s1, a1
                  mulw         tp, a3, s4
                  c.nop
                  c.xor        a2, s0
                  csrrs        a5, 0x340, a3
2112:             remu         a5, s11, s8
                  c.nop
                  remw         t2, s3, zero
                  rem          t3, a7, a4
                  addw         s0, s5, s6
                  ori          s10, a4, -1422
                  nop
                  csrrsi       a7, 0x340, 0
                  mulhsu       a2, tp, s6
                  xor          tp, s4, s5
                  divw         t6, zero, s10
                  sraw         gp, t6, s10
                  c.bnez       a1, 2143f
                  .4byte 0x00100073 # ebreak
                  c.li         a6, -1
                  c.or         a1, s1
                  remw         t4, a3, sp
                  auipc        s3, 1034076
                  subw         a1, t0, s7
                  slli         a5, t4, 27
                  addiw        s3, s0, -37
                  ori          a6, ra, -788
                  csrrw        s3, 0x340, ra
                  c.srai       a0, 23
                  divuw        s9, ra, s8
                  c.addi16sp   sp, -16
                  divuw        s5, a4, t4
                  mulw         a7, ra, a4
                  .4byte 0x00100073 # ebreak
                  c.addi       a3, 2
                  slt          zero, a5, s11
2143:             c.or         a4, a2
                  c.srai       a1, 30
                  andi         s6, s7, 656
                  c.bnez       a3, 2151f
                  c.slli       a0, 6
                  div          gp, a7, ra
                  mulh         t1, t5, ra
                  add          s5, s11, a1
2151:             c.nop
                  .4byte 0x00100073 # ebreak
                  srl          zero, a1, s0
                  c.bnez       a2, 2157f
                  sllw         t3, s10, t2
                  divw         a2, t6, a2
2157:             blt          a0, s4, 2177f
                  and          a2, s10, a1
                  auipc        s1, 407901
                  fence.i
                  slliw        a2, s0, 6
                  remw         a0, sp, a5
                  bge          a1, t0, 2182f
                  bltu         s4, a0, 2180f
                  c.addi16sp   sp, 224
                  addw         s10, zero, s11
                  csrrs        s2, 0x340, s3
                  mul          s1, a4, zero
                  c.addi       s11, -1
                  divuw        s6, a2, t3
                  c.addi16sp   sp, -16
                  mulhsu       s10, s2, t0
                  subw         t4, sp, a4
                  add          a7, ra, s3
                  remw         s1, a3, t3
                  sub          s9, s0, s6
2177:             c.addw       s1, a3
                  lui          s1, 460598
                  c.andi       a0, -1
2180:             c.bnez       a0, 2200f
                  c.andi       s0, -1
2182:             c.addi       sp, -1
                  c.and        a2, a4
                  fence
                  xor          a3, t3, s3
                  c.addi16sp   sp, -16
                  nop
                  mulh         s1, t1, a5
                  bne          s7, ra, 2207f
                  andi         t1, t4, -1049
                  c.lui        ra, 24
                  c.slli       t6, 26
                  c.lui        s11, 21
                  addw         a0, s5, tp
                  c.andi       a3, 13
                  xor          t2, s7, s7
                  slli         t5, sp, 1
                  srliw        s8, tp, 19
                  addw         s9, gp, a5
2200:             slliw        a3, s5, 12
                  sra          t2, s4, a1
                  add          ra, t2, s8
                  subw         s2, s1, a2
                  sraw         s10, s10, s3
                  remw         s6, a0, t0
                  c.srai       s1, 1
2207:             bgeu         s10, a0, 2210f
                  remu         sp, s10, ra
                  addi         a3, gp, 532
2210:             c.slli       s9, 27
                  remu         a1, a2, s4
                  c.mv         a4, s4
                  add          t1, zero, s6
                  c.or         a1, a4
                  c.mv         a0, a5
                  csrrwi       s8, 0x340, 0
                  sll          a6, s4, s7
                  c.beqz       s0, 2222f
                  bltu         s7, s11, 2229f
                  srliw        tp, t2, 16
                  sll          s6, gp, gp
2222:             or           s9, a1, sp
                  addi         t6, a6, -1836
                  nop
                  divuw        a6, a3, s9
                  c.xor        s1, a4
                  xori         s11, s8, 1009
                  sltu         s10, s2, s9
2229:             c.nop
                  subw         sp, t1, a6
                  c.or         a3, a3
                  c.and        a1, a3
                  beq          t4, t0, 2245f
                  c.srli       s1, 12
                  c.addw       a1, a1
                  c.bnez       a3, 2248f
                  c.addw       a5, a4
                  addw         t5, t5, a7
                  bge          a5, a1, 2252f
                  sub          a3, s1, s7
                  fence
                  div          a4, s5, s9
                  slti         ra, a1, -167
                  c.slli       t3, 17
2245:             or           s3, t5, ra
                  c.subw       a4, a5
                  srlw         s10, tp, s7
2248:             srl          s6, a1, t6
                  div          t2, s11, ra
                  srl          s2, t5, t3
                  sll          a7, s9, t4
2252:             bltu         a6, a7, 2262f
                  csrrc        a0, 0x340, a6
                  remw         s1, s5, zero
                  c.beqz       s1, 2265f
                  c.andi       a3, -1
                  srlw         s1, a0, s9
                  xori         tp, a0, -1842
                  c.andi       s0, 14
                  c.ebreak;c.nop;
                  slliw        s10, s0, 11
2262:             lui          a0, 731488
                  csrrci       a2, 0x340, 25
                  add          s9, t4, tp
2265:             auipc        t5, 987631
                  mulh         zero, s4, s5
                  nop
                  remuw        zero, t1, a2
                  mulw         s8, s11, tp
                  c.beqz       a4, 2274f
                  remu         a3, s5, s6
                  csrrsi       s5, 0x340, 16
                  c.addi16sp   sp, -16
2274:             sll          sp, t4, zero
                  csrrci       s5, 0x340, 21
                  divuw        a4, a5, t0
                  srliw        tp, s9, 25
                  srliw        a6, a4, 2
                  c.xor        s0, a1
                  c.srli       a3, 31
                  c.beqz       a4, 2282f
2282:             addiw        t3, t0, -1919
                  bne          t6, a7, 2288f
                  slliw        sp, t2, 25
                  divu         s9, s9, ra
                  blt          sp, t4, 2302f
                  c.andi       s1, 6
2288:             c.mv         a2, s7
                  sltiu        t3, t5, -373
                  c.addi       t2, -1
                  c.addw       a1, a5
                  c.srli       s0, 22
                  remuw        a7, t1, s7
                  slliw        s6, tp, 20
                  sra          s1, t3, s8
                  bne          t1, t6, 2300f
                  c.srli       a4, 8
                  or           s8, s3, s9
                  csrrw        a4, 0x340, s10
2300:             addiw        s2, s8, 853
                  csrrwi       gp, 0x340, 27
2302:             csrrs        a6, 0x340, sp
                  la           s0, sub_2
                  or           s9, a5, a7
                  xor          a0, a5, a3
                  c.addi16sp   sp, -16
                  xor          s1, s1, sp
                  mulw         a3, s10, a4
                  addi         s0, s0, 844
                  addi         s5, a4, -344
                  and          a2, s1, gp
                  csrrsi       s5, 0x340, 0
                  bltu         t5, a1, main_j4 #branch to jump instr
                  c.or         a0, a5
                  sllw         s3, a6, s9
main_j4:          jalr         s6, s0, -844 #jump main -> sub_2
                  sraiw        a7, tp, 16
                  add          a3, t5, s5
                  remw         s0, t6, ra
                  div          a3, a1, sp
                  sra          s0, s11, a7
                  csrrs        a2, 0x340, zero
                  bltu         t3, t1, 2317f
                  c.mv         s2, s5
                  c.and        a4, a5
                  remw         a3, sp, s6
                  srli         ra, t0, 40
                  addw         tp, s1, zero
                  c.sub        a2, a0
                  remu         s2, s1, a4
2317:             bge          t6, tp, 2325f
                  mulhu        t1, s6, t1
                  sraiw        s6, t3, 12
                  blt          a7, zero, 2322f
                  csrrci       t4, 0x340, 0
2322:             csrrci       a6, 0x340, 10
                  sra          a1, s10, s8
                  bgeu         a6, a6, 2329f
2325:             c.andi       s1, -1
                  fence.i
                  c.slli       t5, 14
                  srai         s1, s11, 55
2329:             csrrsi       s2, 0x340, 0
                  beq          t3, s10, 2332f
                  csrrc        a5, 0x340, a0
2332:             andi         sp, t5, -441
                  c.srli       a2, 26
                  bltu         s2, a1, 2338f
                  bge          sp, gp, 2350f
                  c.or         a5, a3
                  c.xor        a1, a1
2338:             sltiu        a0, a1, -972
                  sltiu        a0, s8, -4
                  sraw         tp, s0, s10
                  c.xor        s1, a2
                  c.addiw      t6, 12
                  mul          t1, s8, a6
                  bge          a2, s6, 2350f
                  srliw        a2, a6, 5
                  srl          sp, s3, t3
                  div          a2, a1, a1
                  c.add        t4, a0
                  c.xor        s1, a5
2350:             addiw        s5, s7, -76
                  andi         ra, s2, 1159
                  rem          t1, gp, s0
                  bne          t4, a6, 2359f
                  addiw        s6, t6, -1154
                  divuw        a2, ra, s2
                  or           sp, gp, a0
                  sll          a5, s4, s11
                  or           t3, s9, a7
2359:             addi         s1, s2, -1804
                  sll          t6, t0, s3
                  csrrw        tp, 0x340, s2
                  csrrs        a7, 0x340, a6
                  csrrci       tp, 0x340, 14
                  bltu         a4, s11, 2383f
                  fence
                  csrrci       zero, 0x340, 27
                  srlw         s11, s0, ra
                  remuw        a2, s11, a4
                  bge          a3, t1, 2371f
                  sll          a5, a5, s8
2371:             c.mv         a2, t6
                  c.addi16sp   sp, -16
                  remuw        s11, tp, a4
                  .4byte 0x00100073 # ebreak
                  c.bnez       a2, 2389f
                  remu         ra, a7, t6
                  addiw        s10, t1, 1980
                  fence.i
                  csrrc        s5, 0x340, s7
                  csrrs        zero, 0x340, a3
                  c.lui        tp, 20
                  bge          a3, t1, 2386f
2383:             srai         a3, s1, 38
                  srl          t6, s2, s10
                  remw         s0, a7, s5
2386:             mulhsu       s11, s2, s10
                  c.bnez       a5, 2407f
                  c.nop
2389:             mulh         s9, zero, t6
                  mulhsu       s3, t2, t5
                  c.addi4spn   a4, sp, 112
                  and          sp, a2, s9
                  sra          sp, t6, a1
                  sltu         s2, s8, s3
                  subw         s1, s2, t6
                  fence.i
                  sltu         t6, a6, s10
                  and          ra, a0, tp
                  bne          s4, s7, 2418f
                  remuw        t3, s10, a1
                  c.xor        a3, a3
                  c.li         a5, 14
                  divw         a5, a4, s11
                  sltiu        t3, a0, 1473
                  slli         a1, a3, 59
                  and          a4, sp, sp
2407:             bgeu         a6, s1, 2426f
                  c.addw       a1, a1
                  divuw        s8, s0, t2
                  c.beqz       a2, 2418f
                  c.addi4spn   a3, sp, 240
                  c.addi4spn   a2, sp, 400
                  blt          t6, t0, 2415f
                  divuw        s1, s9, a3
2415:             nop
                  nop
                  c.addi       s1, 2
2418:             mulh         t2, a1, t3
                  c.srli       a3, 8
                  c.add        a6, t2
                  slt          s2, a3, t0
                  c.addi16sp   sp, -16
                  rem          s5, tp, s3
                  nop
                  csrrci       a0, 0x340, 31
2426:             remw         ra, s10, a4
                  div          s0, t1, s5
                  addiw        s3, a5, -979
                  blt          s4, a3, 2447f
                  subw         s3, s5, t5
                  csrrs        s3, 0x340, t3
                  slli         a3, a3, 35
                  csrrwi       s10, 0x340, 20
                  xor          s2, s9, a1
                  ori          a3, t4, 1745
                  mulhu        s9, s7, s0
                  csrrsi       sp, 0x340, 17
                  bne          s7, s4, 2451f
                  c.addw       s0, s1
                  c.lui        t1, 23
                  bltu         t1, s5, 2446f
                  c.or         a3, s0
                  slliw        s1, s10, 10
                  bgeu         a0, a6, 2450f
                  c.addi4spn   a2, sp, 272
2446:             bltu         s11, s4, 2456f
2447:             divw         s6, t1, zero
                  fence
                  slt          a2, s11, a2
2450:             sraw         t2, s10, s10
2451:             c.andi       s1, -1
                  bne          s2, s6, 2464f
                  c.xor        a3, a2
                  srli         s2, gp, 18
                  sltiu        s10, t2, -556
2456:             ori          zero, a2, 518
                  .4byte 0x00100073 # ebreak
                  c.slli       a4, 26
                  c.addi16sp   sp, 464
                  srlw         a0, s8, t6
                  divu         s1, a7, ra
                  divuw        sp, s3, s9
                  c.subw       s1, a3
2464:             bne          t2, zero, 2467f
                  .4byte 0x00100073 # ebreak
                  srliw        t2, a1, 23
2467:             fence
                  xori         a3, zero, 1957
                  sraw         tp, zero, t3
                  lui          s3, 701499
                  c.addi16sp   sp, 448
                  sub          a4, t5, zero
                  divw         t1, s1, s9
                  srai         ra, a4, 31
                  csrrsi       zero, 0x340, 9
                  xor          ra, a0, s3
                  c.mv         s0, s5
                  andi         t4, s7, -1039
                  bltu         sp, a2, 2484f
                  c.addi4spn   a5, sp, 224
                  nop
                  c.srai       s1, 25
                  divw         s10, a2, zero
2484:             mulhsu       a0, t6, a7
                  slti         t6, a2, 551
                  csrrci       s11, 0x340, 2
                  c.slli       sp, 16
                  andi         gp, gp, -753
                  sll          gp, a2, s10
                  c.addiw      s6, 7
                  mulw         zero, sp, a2
                  fence
                  srliw        s1, t3, 8
                  or           a3, s10, s5
                  c.addiw      a2, -1
                  divw         a7, t4, t3
                  sllw         s3, s10, s10
                  slli         t5, t5, 5
                  csrrc        t4, 0x340, s3
                  or           a7, a1, s2
                  c.subw       s1, a4
                  slliw        s3, s6, 30
                  sraw         gp, s4, t1
                  divuw        a0, s3, ra
                  addi         t2, a3, -229
                  rem          zero, s11, s8
                  bgeu         a2, s0, 2508f
2508:             remw         a4, t6, s8
                  divuw        sp, t1, t5
                  divw         a1, t3, s10
                  remu         s0, s1, sp
                  c.li         s11, -1
                  c.ebreak;c.nop;
                  c.subw       s1, a3
                  la           a7, region_0+1316 #start riscv_load_store_rand_instr_stream_0
                  lb           tp, 9(a7)
                  lbu          a1, 14(a7)
                  sb           t5, -3(a7)
                  sb           t4, -13(a7)
                  lb           t4, 7(a7)
                  lh           t4, -10(a7)
                  lh           a5, 2(a7)
                  c.add        s5, a0
                  sraw         s2, s5, s3
                  remuw        a4, a1, s10
                  lw           s3, -12(a7)
                  lbu          a0, 10(a7)
                  lbu          s5, 10(a7)
                  lbu          s9, -13(a7)
                  lui          a3, 1042323
                  sraw         t3, a1, t3
                  csrrsi       s6, 0x340, 24
                  lwu          a4, -4(a7)
                  addi         ra, tp, 1868
                  sb           s10, 8(a7)
                  sh           t4, 8(a7)
                  lh           t6, 16(a7)
                  sb           s3, -8(a7)
                  addw         s2, t5, gp
                  lh           s3, 0(a7)
                  lbu          t2, -11(a7)
                  sh           a0, 2(a7)
                  lbu          ra, -1(a7)
                  sw           tp, -8(a7)
                  lb           tp, 3(a7)
                  lb           tp, -5(a7)
                  csrrw        s5, 0x340, a1
                  fence
                  lwu          a5, -12(a7)
                  lh           s0, -12(a7)
                  xori         t3, t2, 1352
                  lbu          t3, -11(a7)
                  xori         gp, a2, 890
                  sb           t0, 7(a7)
                  addiw        t3, t6, -499
                  and          ra, a0, s8
                  nop
                  srai         s1, t6, 2
                  lbu          a2, 8(a7)
                  lh           s9, -6(a7) #end riscv_load_store_rand_instr_stream_0
                  c.andi       a4, 27
                  divuw        t2, zero, sp
                  andi         a1, a5, 1595
                  mulhu        s2, a2, s7
                  sub          s5, t2, s2
                  c.add        a0, a3
                  c.addi4spn   a4, sp, 304
                  slli         t3, s5, 24
                  mulh         t5, t4, t6
                  slt          s9, sp, s6
                  fence
                  blt          zero, t0, 2540f
                  mul          s11, t3, zero
                  sra          s9, tp, s3
                  sraw         t2, t0, s9
                  c.addiw      a5, 1
                  slli         a5, a3, 48
                  xor          s6, s1, sp
                  c.mv         s6, a7
                  remw         s2, s5, s11
                  c.bnez       a4, 2547f
                  c.andi       s0, -1
                  addw         s2, ra, s7
                  nop
                  remuw        tp, a5, sp
2540:             sraiw        a1, tp, 22
                  rem          ra, a1, t1
                  sltiu        sp, t6, -1069
                  csrrci       gp, 0x340, 0
                  csrrci       s1, 0x340, 0
                  csrrs        zero, 0x340, a3
                  addw         a5, sp, a5
2547:             divw         t2, s6, s2
                  divuw        a7, s8, s5
                  mulhu        t2, a3, a1
                  c.bnez       s1, 2552f
                  c.and        a0, s0
2552:             slli         s8, a5, 31
                  c.addi16sp   sp, 160
                  csrrc        t5, 0x340, ra
                  remw         t3, sp, a7
                  c.addw       a1, a2
                  c.lui        s3, 12
                  c.addi16sp   sp, -16
                  ori          s0, t1, 976
                  c.lui        s8, 17
                  c.sub        a2, a0
                  addiw        s9, a0, -95
                  sltiu        a6, a1, 1890
                  c.ebreak;c.nop;
                  c.and        s0, a4
                  mul          zero, sp, a6
                  c.nop
                  srli         t5, ra, 38
                  c.addw       a0, a1
                  c.addi4spn   s0, sp, 848
                  c.subw       a4, s0
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  remuw        a6, s10, a3
                  c.nop
                  remu         t2, t6, ra
                  divuw        t5, s9, s0
                  mulhsu       gp, s11, s6
                  csrrc        t6, 0x340, t3
                  sltiu        t6, s5, -1737
                  c.bnez       a3, 2591f
                  c.sub        a5, a0
                  .4byte 0x00100073 # ebreak
                  divw         ra, zero, t3
                  srli         s8, s4, 38
                  srliw        a6, t4, 25
                  sub          s9, t3, s5
                  srli         a2, gp, 44
                  auipc        sp, 144800
                  addw         t2, t2, t0
2591:             fence
                  beq          s1, t5, 2596f
                  fence
                  addiw        s3, a4, -1052
                  mulh         a1, a2, t6
2596:             andi         s8, t2, -1542
                  csrrwi       a0, 0x340, 10
                  c.xor        a2, a0
                  beq          sp, s9, 2619f
                  slt          t3, s5, t5
                  addi         ra, t2, 1257
                  addi         tp, s11, -876
                  bne          s6, s10, 2619f
                  xori         ra, a0, 1419
                  sllw         s5, a7, t6
                  c.addi16sp   sp, -16
                  c.and        a4, a1
                  beq          a2, s8, 2614f
                  c.srli       s0, 1
                  sll          s2, s11, t2
                  c.slli       s9, 17
                  fence.i
                  remuw        tp, t4, a4
2614:             sllw         a4, ra, a2
                  .4byte 0x00100073 # ebreak
                  c.lui        ra, 27
                  c.lui        t6, 20
                  sraw         t5, s0, t6
2619:             bne          s8, t2, 2623f
                  c.addi4spn   a2, sp, 384
                  beq          s9, tp, 2625f
                  bne          a0, a2, 2637f
2623:             c.add        a5, a7
                  addi         t1, s4, -266
2625:             slli         t5, ra, 60
                  sub          s1, t2, a7
                  mulw         t4, s5, gp
                  c.beqz       a4, 2636f
                  mul          a7, t1, a7
                  remw         s8, ra, t0
                  sraw         t6, a6, s7
                  c.add        t6, a4
                  remuw        a5, a3, t6
                  sltiu        tp, t2, -1491
                  nop
2636:             .4byte 0x00100073 # ebreak
2637:             xori         s6, s10, -1948
                  auipc        ra, 699920
                  c.addw       a1, a3
                  addiw        tp, s3, -1388
                  c.nop
                  csrrw        a6, 0x340, s7
                  csrrci       t2, 0x340, 0
                  c.li         a2, -1
                  xor          tp, a5, ra
                  c.add        s9, a4
                  remu         a7, a5, a3
                  csrrsi       zero, 0x340, 1
                  subw         a4, sp, t6
                  c.xor        a0, s1
                  and          a3, a2, a4
                  sraiw        t6, s3, 3
                  bltu         a5, s7, 2669f
                  csrrw        sp, 0x340, a6
                  div          a2, t0, s6
                  c.addi16sp   sp, 272
                  la           t3, region_0+977 #start load_store_instr_stream_1
                  sb           tp, 167(t3)
                  la           s5, region_1+1082 #start load_store_instr_stream_0
                  sh           zero, -10(s5)
                  lh           a7, -16(s5)
                  lbu          ra, -857(t3)
                  sw           s7, -121(t3)
                  sb           s10, -864(t3)
                  lb           t5, 3(s5)
                  sb           a6, -352(t3)
                  lbu          s3, 13(s5)
                  lhu          a5, -959(t3) #end load_store_instr_stream_1
                  lb           s10, 11(s5) #end load_store_instr_stream_0
                  c.addiw      s2, 25
                  nop
                  c.slli       s6, 11
                  c.addw       a4, a3
                  csrrs        t4, 0x340, gp
                  divuw        ra, s7, s8
                  sraw         s10, a2, a1
                  csrrci       a4, 0x340, 0
                  sraiw        a6, a5, 14
                  mulhsu       a6, a4, s10
                  fence
                  c.addi16sp   sp, -16
2669:             csrrw        s3, 0x340, t1
                  c.andi       a5, -1
                  csrrwi       s6, 0x340, 22
                  c.and        s1, a0
                  .4byte 0x00100073 # ebreak
                  sltiu        s8, t1, -1544
                  ori          s8, a7, -1405
                  divw         a5, a1, tp
                  c.addi16sp   sp, 176
                  srai         a7, a5, 20
                  xori         ra, a7, -1362
                  c.or         a5, a3
                  srlw         tp, s1, t0
                  mulw         s2, zero, a6
                  lui          t3, 339558
                  ori          s9, a7, 1502
                  c.andi       a1, -1
                  sraw         a4, a1, s0
                  remuw        ra, s11, t3
                  srli         s11, t1, 51
                  srai         zero, t1, 22
                  csrrsi       tp, 0x340, 0
                  c.add        t5, s6
                  c.sub        a0, s0
                  fence
                  c.subw       a5, s1
                  c.addiw      gp, 9
                  div          t5, a4, s7
                  sllw         gp, t4, a0
                  sraw         zero, s8, a6
                  srli         a4, tp, 46
                  andi         t3, a4, -1549
                  c.ebreak;c.nop;
                  beq          s11, s4, 2704f
                  srai         tp, a3, 55
2704:             nop
                  c.slli       a6, 13
                  bltu         gp, s8, 2716f
                  lui          a4, 50186
                  sraiw        a4, s3, 4
                  csrrw        t4, 0x340, s5
                  sub          zero, t6, t5
                  subw         a5, t2, t1
                  c.sub        a5, s0
                  slli         t3, s0, 6
                  subw         a6, s6, a3
                  c.andi       a2, 25
2716:             c.subw       a3, a1
                  xor          gp, tp, t1
                  subw         a7, t3, s7
                  addiw        s3, a2, -1679
                  divuw        t2, s11, a3
                  sll          s11, a4, t6
                  c.or         a5, s1
                  c.sub        a1, a2
                  .4byte 0x00100073 # ebreak
                  divuw        s6, s9, s3
                  mul          s1, ra, s1
                  srliw        gp, a1, 27
                  xori         t4, s11, -605
                  csrrs        a5, 0x340, a7
                  fence
                  srai         a5, gp, 23
                  srliw        a0, t3, 0
                  divuw        s11, s11, tp
                  .4byte 0x00100073 # ebreak
                  sll          gp, s7, a2
                  nop
                  slliw        zero, s5, 4
                  c.add        a7, t6
                  bgeu         a0, s11, 2751f
                  remuw        t2, s5, a0
                  lui          t4, 204913
                  c.mv         a2, a2
                  divu         a2, t2, s9
                  mulhu        sp, a4, a3
                  fence
                  csrrci       s9, 0x340, 0
                  mulh         s8, t0, gp
                  sltiu        a5, a3, 894
                  csrrci       a7, 0x340, 10
                  lui          a1, 356863
2751:             csrrw        s2, 0x340, a7
                  mul          sp, t1, t1
                  addw         a0, tp, a1
                  sltiu        sp, tp, -1053
                  add          a2, s11, a4
                  c.srli       a1, 2
                  c.lui        a7, 5
                  sub          t2, zero, s3
                  sllw         zero, s6, a6
                  bltu         s7, tp, 2774f
                  csrrsi       s0, 0x340, 26
                  c.mv         s1, a0
                  sll          s11, s6, gp
                  ori          a0, t1, 983
                  divuw        ra, s5, t1
                  c.addi       s11, -1
                  sllw         a2, s11, s6
                  sll          a6, t4, gp
                  srl          s8, a6, s1
                  c.addi16sp   sp, -16
                  mulh         t2, s4, s8
                  sllw         a7, s5, s4
                  sltiu        s5, s5, -1750
2774:             c.addw       s1, s1
                  ori          a3, t3, 1063
                  c.lui        a1, 3
                  sll          t1, a6, a0
                  bne          gp, t1, 2794f
                  slliw        s3, s10, 29
                  slti         s8, t2, -931
                  sllw         a1, a4, s4
                  c.subw       s0, a2
                  c.add        s11, s8
                  mulh         ra, a4, s2
                  slt          t2, t5, s8
                  csrrs        a5, 0x340, a7
                  remu         s3, t0, a5
                  addi         s6, a0, 647
                  slt          a5, s1, t4
                  divu         s8, s5, t0
                  bltu         t3, s3, 2801f
                  mul          t1, s4, s4
                  divuw        zero, zero, t0
                  la           sp, region_0+1283 #start riscv_load_store_rand_instr_stream_9
                  nop
                  srl          gp, s8, a0
                  mul          t6, s1, t5
                  fence.i
                  lhu          a6, 7(sp)
                  xori         a2, a7, -628
                  c.and        a5, a4
                  sb           t6, 0(sp)
                  srai         t3, a3, 28
                  sh           a3, 13(sp)
                  ld           s5, 13(sp)
                  mul          zero, s10, a2
                  lb           s1, 16(sp)
                  lb           zero, -12(sp)
                  lbu          t3, 4(sp)
                  remuw        a6, a0, zero
                  div          gp, s5, gp
                  csrrsi       a4, 0x340, 9
                  fence
                  sra          t3, a2, t1
                  addi         a4, s7, 376
                  sb           s5, -8(sp)
                  .4byte 0x00100073 # ebreak
                  and          s3, a0, s0
                  csrrs        gp, 0x340, a6
                  srl          s6, t3, t1
                  c.li         s6, -1
                  nop
                  lb           s1, 3(sp)
                  lb           a4, 6(sp)
                  mulh         a3, a5, s5
                  lb           t4, -1(sp)
                  divw         a1, tp, t2
                  c.sub        a3, s0
                  slli         a3, a4, 50
                  sb           s7, -10(sp)
                  sw           t3, 5(sp)
                  c.ebreak;c.nop;
                  lb           t6, 9(sp)
                  lh           t3, -11(sp)
                  c.subw       a0, a4
                  lbu          s6, 10(sp)
                  sb           s10, 6(sp)
                  lw           s6, -15(sp) #end riscv_load_store_rand_instr_stream_9
2794:             c.bnez       a2, 2798f
                  sltiu        a2, a7, -840
                  and          a2, t2, t5
                  c.addi4spn   a5, sp, 864
2798:             and          a1, a5, a0
                  la           gp, region_1+1852 #start riscv_load_store_hazard_instr_stream_3
                  lh           t6, -22(gp)
                  lhu          s3, 26(gp)
                  sh           t4, 26(gp)
                  sh           s7, -64(gp)
                  sb           s9, -64(gp)
                  lh           a5, -64(gp)
                  lhu          tp, -64(gp)
                  lb           a0, -64(gp)
                  lhu          t3, -64(gp)
                  lbu          a3, 53(gp)
                  sb           a5, -61(gp)
                  ori          a5, ra, -1991
                  sb           s1, -61(gp)
                  lbu          s11, -61(gp)
                  sb           s4, -37(gp)
                  lbu          s9, -37(gp)
                  lbu          zero, -37(gp)
                  lb           a7, -37(gp)
                  lbu          s5, -37(gp)
                  sb           a7, -37(gp) #end riscv_load_store_hazard_instr_stream_3
                  and          s10, t1, a4
                  c.addi16sp   sp, 64
2801:             c.lui        t3, 20
                  addiw        t3, t4, 700
                  addiw        a2, t0, -1080
                  srli         a3, a3, 12
                  c.and        a5, a0
                  bltu         s4, a4, 2826f
                  nop
                  srliw        gp, a6, 31
                  andi         gp, zero, -881
                  auipc        s10, 267847
                  addi         s6, tp, -1721
                  remuw        s11, t5, s9
                  fence
                  fence.i
                  csrrsi       s8, 0x340, 0
                  c.lui        s11, 3
                  c.addi       a4, 30
                  srli         t1, a1, 56
                  .4byte 0x00100073 # ebreak
                  divw         t4, sp, s11
                  remuw        a7, tp, s7
                  .4byte 0x00100073 # ebreak
                  mulhu        s9, s5, s11
                  ori          s6, s7, -1455
                  csrrc        a4, 0x340, t5
2826:             sra          s3, t1, a5
                  addw         s6, s11, a2
                  lui          s6, 812253
                  mulh         a6, a4, a4
                  sra          ra, s8, gp
                  mul          a3, a2, ra
                  bge          a0, s3, 2837f
                  addi         t1, zero, 4 #init loop 0 counter
                  c.subw       a4, a3
                  divu         t5, gp, s7
                  c.srli       s0, 5
                  c.subw       s1, a3
                  addi         a0, zero, -4 #init loop 0 limit
                  csrrwi       s0, 0x340, 24
                  c.srai       s1, 1
                  srai         s10, s4, 15
main_58_0_t:      nop
                  fence.i
                  addi         t1, t1, -2 #update loop 0 counter
                  sraiw        t6, a0, 15
                  beq          t1, a0, main_58_0_t #branch for loop 0
                  c.addw       a5, a1
                  c.ebreak;c.nop;
                  c.and        a2, a3
                  remw         s8, s1, a5
                  sra          s2, s10, t4
2837:             c.add        a0, s4
                  csrrsi       t5, 0x340, 16
                  remw         a0, sp, s3
                  subw         zero, s10, s9
                  divu         t5, t2, s9
                  mulhu        a2, ra, a6
                  mulh         s8, sp, gp
                  srlw         a0, a1, ra
                  slti         t5, t3, 770
                  auipc        t3, 415768
                  divu         s3, s7, t6
                  c.mv         t4, sp
                  csrrs        s2, 0x340, gp
                  c.andi       s0, -1
                  fence
                  sub          ra, t1, t0
                  or           t1, s11, s10
                  c.andi       a1, 24
                  divw         zero, a0, s1
                  subw         s0, s10, s4
                  beq          a1, a3, 2862f
                  csrrsi       tp, 0x340, 0
                  mulh         a0, a5, s4
                  c.sub        a2, a0
                  ori          sp, t1, 954
2862:             slt          s6, sp, a6
                  c.addi16sp   sp, -16
                  c.addi4spn   a2, sp, 1008
                  c.beqz       a2, 2881f
                  c.xor        a5, a5
                  c.subw       s0, s0
                  addiw        a7, sp, 1340
                  c.addi       a3, -1
                  bltu         a4, t6, 2889f
                  bge          s1, a7, 2873f
                  mulh         s10, s10, a3
2873:             fence
                  c.subw       s0, a5
                  sraiw        s5, gp, 15
                  c.nop
                  csrrsi       s11, 0x340, 0
                  andi         s5, tp, 181
                  c.addw       a0, a1
                  c.addw       s1, s1
2881:             srl          a3, s5, a3
                  divu         a5, t3, s6
                  slliw        t4, t3, 13
                  add          a2, s3, s2
                  and          t4, t3, s0
                  divuw        a4, ra, zero
                  addi         zero, a1, 1586
                  xori         s10, tp, 1365
2889:             rem          a0, s7, a7
                  fence.i
                  csrrs        t4, 0x340, t4
                  c.bnez       a4, 2910f
                  divu         s9, s10, s7
                  la           s9, region_0+5 #start riscv_hazard_instr_stream_11
                  slliw        s8, a0, 14
                  sb           s1, 4(s9)
                  lb           a2, 1(s9)
                  or           s1, s8, s1
                  c.and        s0, a2
                  srai         t3, s0, 37
                  c.slli       a0, 3
                  c.addw       a2, s0
                  lb           a0, -4(s9)
                  lh           a2, 15(s9)
                  divuw        s8, a0, s1
                  srl          a0, s8, s1
                  lw           s0, 7(s9)
                  divu         s0, s8, s8
                  lb           a0, -2(s9)
                  lb           t3, 3(s9)
                  andi         s1, a0, 760
                  c.xor        s0, a2
                  sb           s8, 0(s9)
                  .4byte 0x00100073 # ebreak
                  lb           s0, 12(s9)
                  xori         s8, s0, 1642
                  sb           s0, -5(s9)
                  mulh         a0, s1, a2
                  sb           s8, 10(s9)
                  csrrc        s8, 0x340, s0
                  rem          t3, a0, s8
                  mulhu        s1, s0, a0
                  mulh         s0, s1, s1
                  remu         a0, a0, t3
                  sra          t3, t3, t3
                  lbu          s8, 9(s9) #end riscv_hazard_instr_stream_11
                  c.add        sp, s5
                  beq          a4, a7, 2897f
                  divuw        t6, s1, s9
2897:             csrrw        s2, 0x340, s2
                  addi         s0, s4, -1739
                  c.bnez       a2, 2905f
                  c.and        a4, a0
                  c.addiw      a6, -1
                  bne          gp, s2, 2903f
2903:             slti         a1, tp, 962
                  andi         a4, a4, -798
2905:             c.xor        a0, a0
                  slliw        sp, s5, 13
                  c.bnez       a2, 2915f
                  c.beqz       a1, 2918f
                  c.xor        a1, s0
2910:             srliw        t1, s4, 10
                  csrrc        t2, 0x340, a0
                  div          s2, a7, tp
                  srai         sp, gp, 34
                  c.srai       a5, 23
2915:             bltu         a0, s4, 2923f
                  sraw         t4, t3, a7
                  c.addw       a0, s0
2918:             sraw         t2, t1, a3
                  addw         s1, s0, s11
                  srl          a2, t6, t6
                  srliw        ra, a7, 7
                  mulhu        s11, a2, a6
2923:             mulhsu       a7, s0, zero
                  csrrsi       a5, 0x340, 0
                  remw         a3, a0, sp
                  sra          a7, t2, s3
                  srliw        ra, t6, 29
                  bge          a4, a6, 2932f
                  c.xor        a0, s1
                  mulhu        t1, a6, t2
                  auipc        tp, 194448
2932:             slli         s9, t1, 18
                  bge          t0, t6, 2948f
                  srl          s1, s0, a2
                  c.slli       a7, 16
                  c.add        a0, tp
                  c.and        a0, a1
                  c.and        a1, a3
                  mulw         a0, s9, a3
                  c.li         t1, 1
                  c.nop
                  nop
                  csrrsi       t1, 0x340, 9
                  xori         s2, s0, -929
                  c.srai       s0, 6
                  divw         t3, sp, a0
                  srliw        t2, s8, 15
2948:             srlw         t5, s2, t1
                  fence
                  sub          s9, a3, a6
                  xori         s0, tp, -242
                  c.addi16sp   sp, 304
                  xori         s1, a7, 509
                  c.addi16sp   sp, -16
                  or           ra, t3, a1
                  c.srli       a5, 31
                  c.slli       a6, 14
                  divu         a1, s5, tp
                  remuw        t2, s0, a0
                  nop
                  slti         a2, t5, 237
                  c.srai       a3, 20
                  c.bnez       a5, 2973f
                  sra          s10, a4, s10
                  add          s11, s8, t5
                  slti         a5, t3, -1646
                  csrrci       s6, 0x340, 20
                  srl          tp, s2, s2
                  csrrs        a5, 0x340, s0
                  sra          s1, a3, t0
                  sllw         sp, a2, a1
                  sltiu        s9, a1, 2029
2973:             c.addiw      s9, -1
                  srl          s8, s11, s9
                  slli         ra, a3, 35
                  c.bnez       a0, 2996f
                  c.and        a3, s0
                  c.and        a1, a4
                  div          a1, s9, s2
                  add          s10, zero, tp
                  slli         ra, a2, 11
                  c.and        a1, a4
                  sub          a7, s6, s11
                  mulhsu       a1, t4, t6
                  mulh         tp, a6, t5
                  divw         a0, sp, s9
                  c.subw       s1, a0
                  c.addw       s0, a2
                  auipc        tp, 670412
                  fence
                  bgeu         zero, tp, 3010f
                  remu         sp, s2, t0
                  ori          a7, a7, 942
                  mul          s3, sp, s8
                  mul          s0, s1, a7
2996:             c.bnez       a3, 2999f
                  c.srli       s1, 31
                  c.lui        t3, 2
2999:             slliw        t6, a1, 3
                  c.nop
                  c.li         a0, 9
                  and          s2, ra, a1
                  bltu         s2, s2, 3005f
                  c.nop
3005:             divuw        s9, t0, s1
                  addi         a4, a0, 513
                  c.lui        t5, 22
                  divuw        s3, a2, s5
                  srliw        s10, a7, 23
3010:             bltu         s6, a2, 3022f
                  divw         s11, s6, a4
                  bgeu         a2, s1, 3016f
                  rem          s10, s8, a1
                  c.sub        a5, a5
                  or           t2, gp, s4
3016:             c.addi4spn   a1, sp, 32
                  srl          a7, s3, a5
                  c.xor        a4, s1
                  csrrw        t2, 0x340, a0
                  c.addw       a3, s1
                  fence
3022:             csrrw        s6, 0x340, a1
                  csrrwi       ra, 0x340, 10
                  c.addi16sp   sp, 112
                  andi         a4, zero, -30
                  c.and        s0, a0
                  nop
                  c.or         a3, a0
                  srai         ra, s10, 18
                  srlw         s3, a4, s10
                  xori         zero, s11, 1343
                  fence
                  lui          s9, 861392
                  lui          ra, 758468
                  sltu         s8, a2, s4
                  c.bnez       s1, 3040f
                  slliw        s3, s4, 10
                  srai         sp, ra, 39
                  addiw        s10, t5, -1343
3040:             c.addi4spn   a4, sp, 832
                  srai         a4, s6, 62
                  add          a0, a3, a7
                  c.slli       s8, 10
                  sltiu        t1, t1, 1020
                  divuw        ra, t6, s6
                  c.srli       a2, 19
                  bne          t1, t2, 3053f
                  c.addi16sp   sp, -16
                  sra          t3, sp, t6
                  csrrsi       ra, 0x340, 0
                  c.lui        t3, 5
                  c.addiw      s9, 0
3053:             csrrw        t6, 0x340, a2
                  xori         t6, ra, 977
                  c.lui        t3, 2
                  csrrsi       a6, 0x340, 0
                  c.srli       a5, 10
                  srli         a6, t2, 1
                  mulhsu       a4, tp, t5
                  xori         gp, gp, 1408
                  c.and        a1, a4
                  c.li         s1, 0
                  srl          s2, t5, s10
                  c.lui        t2, 6
                  srai         a1, ra, 63
                  rem          t6, a7, s1
                  remu         s5, t0, s1
                  addiw        t5, t3, 1229
                  slli         a0, a3, 58
                  srai         s8, t6, 39
                  c.addiw      a0, 7
                  fence.i
                  bltu         t0, gp, 3086f
                  csrrw        t2, 0x340, zero
                  add          s3, t5, s10
                  div          s11, t1, s3
                  mul          tp, s0, a5
                  sltiu        t2, a7, 693
                  c.srli       a2, 29
                  sra          sp, ra, gp
                  beq          gp, sp, 3089f
                  srli         t1, a0, 56
                  c.xor        a2, s0
                  srli         t3, sp, 32
                  c.lui        s5, 9
3086:             mulh         a1, a7, s11
                  divuw        a1, t5, s7
                  divu         gp, s11, s6
3089:             csrrwi       a7, 0x340, 10
                  slliw        a2, a3, 21
                  mulhu        a3, t1, t6
                  csrrw        t3, 0x340, a5
                  c.slli       a6, 9
                  c.addiw      t5, 0
                  csrrs        ra, 0x340, t4
                  sllw         ra, s3, t2
                  xori         a2, t5, 342
                  mulhu        a0, s5, s8
                  srliw        t4, tp, 14
                  remw         s11, s2, a1
                  csrrc        a2, 0x340, a5
                  bge          s6, s4, 3121f
                  c.addi4spn   s0, sp, 608
                  bge          a0, t6, 3122f
                  mulhu        s6, a0, s6
                  addiw        gp, a6, -1575
                  srlw         t5, t5, s0
                  andi         a0, a5, 1605
                  remw         zero, s9, s4
                  srlw         s1, s9, t3
                  sll          s8, tp, a0
                  srli         t5, s4, 61
                  fence
                  fence
                  sltu         t3, t1, s9
                  csrrw        a1, 0x340, a3
                  sra          s5, t6, sp
                  and          t5, s2, a4
                  bne          s5, a3, 3123f
                  sub          zero, s11, s7
3121:             c.beqz       a2, 3127f
3122:             beq          s3, ra, 3134f
3123:             bge          tp, a5, 3135f
                  addw         ra, s6, t2
                  c.mv         a4, s1
                  remuw        t5, s4, s8
3127:             c.bnez       a5, 3143f
                  bltu         s0, s1, 3133f
                  csrrw        t4, 0x340, t2
                  mul          s5, t5, t4
                  c.subw       a0, a0
                  c.or         a0, s1
3133:             add          zero, s4, s7
3134:             mulh         zero, a2, a3
3135:             c.bnez       a5, 3137f
                  c.xor        s0, a3
3137:             lui          s3, 6415
                  c.sub        s0, a3
                  csrrci       t2, 0x340, 0
                  slli         a5, t6, 9
                  mulhu        a4, a4, gp
                  divu         a0, s9, a3
3143:             c.lui        s1, 20
                  sllw         s11, s4, s11
                  add          s3, ra, a1
                  c.srai       a0, 24
                  slt          t6, s7, t1
                  csrrwi       s6, 0x340, 2
                  add          s0, t3, a2
                  c.and        a4, a5
                  ori          s11, a2, -421
                  remu         a0, t6, s10
                  mul          s9, t0, t0
                  xori         a6, s3, -1853
                  ori          s2, a1, -291
                  andi         t3, s11, -611
                  divu         t1, a6, t1
                  c.addiw      s3, -1
                  sub          a3, t2, s3
                  bne          s5, a2, 3176f
                  c.subw       s1, a4
                  beq          s0, s0, 3182f
                  beq          a5, zero, 3165f
                  srli         a4, s8, 16
3165:             csrrc        s8, 0x340, a5
                  sltiu        t5, t4, -1217
                  srl          a5, sp, gp
                  mulhu        a2, s3, a0
                  c.beqz       a0, 3174f
                  c.subw       a1, a2
                  c.mv         a5, s3
                  addiw        t6, a7, -302
                  c.and        a0, s1
3174:             remu         s3, s8, t3
                  c.subw       a0, a5
3176:             remu         s3, s8, s0
                  c.mv         s6, s5
                  c.addi       s2, -1
                  c.addi16sp   sp, 208
                  c.srai       a1, 24
                  xori         s3, s9, -1255
3182:             c.addi4spn   s0, sp, 160
                  sraiw        a1, gp, 29
                  c.addi4spn   a0, sp, 912
                  add          s0, t2, a3
                  beq          a0, s9, 3188f
                  sraiw        s11, a0, 8
3188:             slli         sp, s6, 10
                  c.andi       s1, 10
                  c.srli       a5, 11
                  csrrs        s2, 0x340, s0
                  fence
                  add          t4, a0, a2
                  la           s0, sub_3
                  srl          s11, ra, t6
                  add          gp, s0, s4
                  addi         s0, s0, -95
                  c.nop
main_j3:          jalr         s6, s0, 96 #jump main -> sub_3
                  andi         a5, tp, 836
                  lui          s10, 463096
                  slt          s1, s0, s2
                  divw         a6, t0, a2
                  la           sp, region_1+555 #start riscv_load_store_hazard_instr_stream_6
                  lbu          t6, 658(sp)
                  sub          ra, s3, a7
                  lbu          zero, 229(sp)
                  slt          t1, s10, tp
                  mulhu        a0, t2, sp
                  lh           a7, 229(sp)
                  andi         ra, s3, -1179
                  csrrwi       a7, 0x340, 15
                  lb           a5, 1412(sp)
                  slliw        zero, ra, 13
                  lhu          t6, 1027(sp)
                  sh           a5, 969(sp)
                  lb           a7, -517(sp)
                  sb           s11, 142(sp)
                  nop
                  sh           t1, 1119(sp)
                  lb           ra, 940(sp) #end riscv_load_store_hazard_instr_stream_6
                  csrrsi       a6, 0x340, 22
                  c.addw       s0, a2
                  subw         s9, tp, ra
                  c.addw       s0, a3
                  mul          zero, t5, a1
                  c.sub        s1, a4
                  subw         ra, a7, s5
                  andi         s11, a1, -779
                  c.srli       a0, 15
                  c.mv         s11, s7
                  add          zero, s11, a5
                  srliw        t1, s3, 13
                  csrrci       s11, 0x340, 12
                  xor          t4, a3, s6
                  mulhsu       a6, s8, a1
                  c.andi       a0, 8
                  fence.i
                  srlw         ra, a4, s2
                  c.addi16sp   sp, 128
                  bgeu         t1, sp, 3219f
                  srl          s6, s5, s4
                  ori          s11, s7, -1128
                  c.nop
3219:             c.sub        a4, s1
                  bgeu         s1, gp, 3228f
                  divw         s9, a4, sp
                  c.addi16sp   sp, 16
                  bge          a7, t6, 3229f
                  c.srai       s0, 15
                  c.andi       a4, -1
                  or           t1, gp, s11
                  c.ebreak;c.nop;
3228:             beq          t4, s1, 3231f
3229:             or           s1, gp, t3
                  slt          s9, gp, s1
3231:             xor          s11, s5, zero
                  csrrci       a0, 0x340, 25
                  c.li         t1, -1
                  srlw         s10, sp, t1
                  sraiw        gp, s2, 20
                  auipc        a1, 237
                  fence.i
                  xori         t3, gp, -1253
                  c.add        t5, t4
                  fence
                  sra          s0, s3, s8
                  c.andi       a0, 13
                  csrrsi       a2, 0x340, 8
                  srl          s5, a6, s10
                  mulhsu       s10, a2, a4
                  sltu         s2, s10, a4
                  c.li         a4, 7
                  slli         sp, s2, 54
                  c.mv         s9, t1
                  remu         a4, a7, s11
                  slt          a5, tp, a0
                  xor          t6, a6, gp
                  csrrw        s3, 0x340, t0
                  csrrs        t3, 0x340, s1
                  nop
                  remu         s9, t2, a5
                  c.ebreak;c.nop;
                  addw         t6, tp, zero
                  c.bnez       a1, 3263f
                  c.sub        a4, s1
                  csrrs        s0, 0x340, t3
                  andi         s8, s8, 1056
3263:             addiw        t6, s2, 803
                  divuw        s5, ra, a2
                  c.slli       s6, 17
                  c.lui        t5, 21
                  mulhsu       a5, a1, a7
                  bne          t0, s8, 3272f
                  c.srai       a2, 22
                  rem          ra, s0, tp
                  csrrw        a1, 0x340, a3
3272:             c.addw       a5, a1
                  sub          s9, zero, ra
                  sub          t6, t0, gp
                  srlw         s1, tp, s3
                  remw         t6, zero, s9
                  csrrci       s9, 0x340, 0
                  c.or         a1, s1
                  csrrs        s3, 0x340, t3
                  xori         s2, s2, -530
                  c.addi16sp   sp, 352
                  sltu         a7, s1, gp
                  sltiu        a0, s0, -52
                  div          a7, s3, t2
                  sltu         s9, sp, a5
                  la           sp, region_0+33 #start riscv_hazard_instr_stream_6
                  addw         s1, t2, t6
                  divw         s8, t2, s9
                  lb           s1, 593(sp)
                  csrrwi       t2, 0x340, 31
                  or           t6, s8, s5
                  lbu          s8, 328(sp)
                  divu         t6, s1, s9
                  sb           t2, 661(sp)
                  divw         t6, s1, t6
                  lbu          s5, 728(sp)
                  lbu          s9, 784(sp)
                  c.xor        s1, s1
                  lb           s1, 1792(sp)
                  c.mv         t6, s9
                  sllw         s5, t2, s8
                  mul          s8, s5, s1
                  c.addiw      s8, -1
                  slli         t6, t6, 51
                  mulhu        s9, t2, s8
                  addiw        t6, s9, -1774
                  lbu          s5, 1774(sp)
                  lb           t2, 331(sp)
                  lbu          s8, 1725(sp)
                  lw           s1, 915(sp)
                  slliw        s8, t2, 30
                  lhu          t2, 295(sp)
                  csrrsi       t2, 0x340, 0
                  c.add        t2, s1
                  sll          t2, t2, s9
                  sb           s5, 473(sp)
                  fence
                  nop
                  addw         s8, s5, s1
                  c.xor        s1, s1
                  c.slli       s5, 3
                  mul          s5, s1, s5
                  andi         s9, s1, -874
                  lh           s9, 571(sp)
                  srl          t6, s8, s1
                  mulw         t6, s9, t6
                  csrrc        s5, 0x340, t2
                  csrrw        t6, 0x340, s5
                  addi         t6, s8, -963
                  lbu          s9, 1248(sp) #end riscv_hazard_instr_stream_6
                  xori         t3, s1, 2009
                  remu         t1, t2, t3
                  beq          t5, a1, 3303f
                  divu         s1, a3, a5
                  addi         s8, s5, -1268
                  slli         a6, a6, 52
                  and          s3, a4, zero
                  bgeu         s3, a1, 3313f
                  c.mv         tp, t3
                  blt          s6, sp, 3305f
                  or           a4, a3, a5
                  blt          s11, zero, 3307f
                  c.addi16sp   sp, 128
                  sub          a7, a7, s6
                  c.addiw      s1, 16
                  mul          a1, s3, t4
                  or           a5, sp, s5
3303:             c.addi16sp   sp, 448
                  slliw        s0, ra, 22
3305:             nop
                  bgeu         s5, zero, 3307f
3307:             csrrc        s1, 0x340, s6
                  addw         t1, a7, s3
                  remu         sp, s6, ra
                  lui          zero, 754607
                  c.addi4spn   s0, sp, 432
                  slli         s9, a6, 33
3313:             addiw        ra, sp, 1089
                  c.srli       a2, 11
                  c.slli       s6, 7
                  divu         a5, zero, ra
                  csrrc        a3, 0x340, a3
                  slli         gp, a2, 9
                  slti         ra, s10, 139
                  slt          t5, zero, a7
                  add          tp, s1, a6
                  sraiw        a3, s5, 8
                  csrrwi       a2, 0x340, 18
                  rem          t2, s4, s8
                  bne          s9, a0, 3339f
                  divu         s2, s5, a7
                  slt          s11, s0, t2
                  andi         s3, t4, 855
                  c.lui        s11, 1
                  sub          t3, t2, s0
                  remw         a7, s4, a6
                  .4byte 0x00100073 # ebreak
                  subw         s1, tp, s11
                  csrrci       s5, 0x340, 9
                  c.bnez       a3, 3345f
                  div          s6, s3, s11
                  csrrci       zero, 0x340, 0
                  subw         t3, s3, t0
3339:             csrrci       t3, 0x340, 0
                  c.srai       a1, 29
                  xor          s5, t6, tp
                  c.andi       a2, 25
                  c.andi       a5, 31
                  c.addi       a2, -1
3345:             c.nop
                  bne          s8, a5, 3359f
                  lui          tp, 192088
                  and          a7, s7, s6
                  lui          s9, 184372
                  mulh         t2, s0, t1
                  srl          t2, s4, ra
                  addiw        s0, s4, -1658
                  div          s11, t3, a7
                  c.addi       s5, -1
                  addiw        tp, t4, 1606
                  remw         a6, s9, a6
                  csrrw        t4, 0x340, s0
                  c.addw       a5, s1
3359:             slliw        t4, a6, 9
                  c.nop
                  xor          t1, s11, s8
                  c.addi       gp, 3
                  srai         s1, s2, 32
                  sll          s9, sp, t2
                  c.addw       a0, s0
                  c.beqz       a2, 3377f
                  c.addi16sp   sp, -16
                  div          a5, s11, t2
                  xor          a3, a5, t3
                  bltu         a1, s5, 3373f
                  c.bnez       a5, 3376f
                  remu         s10, s8, s1
3373:             srlw         t1, s4, t3
                  c.addi4spn   a1, sp, 704
                  csrrc        t1, 0x340, s10
3376:             c.add        s5, t6
3377:             remuw        s3, t2, s1
                  la x5, test_done
                  jalr x0, x5, 0
test_done:        
                  li gp, 1
                  ecall
sub_4:            bgeu         t4, s5, sub_4_stack_p
sub_4_stack_p:    addi         s4, s4, -64
                  divw         s8, zero, t1
                  sraiw        ra, s8, 4
                  addiw        t2, t1, 888
                  sd           s6, 8(s4)
                  fence
                  c.addi4spn   a5, sp, 960
                  la           ra, region_0+1542 #start riscv_load_store_rand_instr_stream_0
                  c.subw       a2, s0
                  c.andi       s0, -1
                  sll          s5, s5, s0
                  c.sub        s1, s1
                  c.srai       a0, 16
                  lbu          sp, -16(ra)
                  lb           t4, 165(ra)
                  lbu          s9, 157(ra)
                  c.add        a3, t1
                  lbu          t4, 38(ra)
                  remu         s1, s8, t4
                  sb           s6, 221(ra)
                  csrrc        a7, 0x340, s6
                  lbu          a6, -177(ra)
                  lbu          s6, -31(ra)
                  lhu          a4, -152(ra)
                  slti         s8, ra, -1430
                  divuw        t2, a6, t6
                  c.or         a2, a0
                  mulh         s2, s3, s0
                  lb           a7, 78(ra)
                  .4byte 0x00100073 # ebreak
                  srl          s11, sp, a2
                  lbu          t1, -73(ra)
                  lb           a7, 9(ra)
                  c.li         t3, -1
                  sraiw        t3, t0, 24
                  c.nop
                  divuw        a1, s0, s1
                  lh           t5, -32(ra)
                  mulh         s2, a5, s8
                  sb           s8, -61(ra)
                  csrrci       a1, 0x340, 0
                  c.addi16sp   sp, 80
                  lb           s0, 104(ra)
                  lbu          a6, -149(ra)
                  sb           s6, 43(ra)
                  c.nop
                  lh           a4, -184(ra)
                  c.ebreak;c.nop;
                  xori         a4, t3, 946
                  c.mv         tp, ra
                  lbu          t4, -109(ra)
                  fence
                  csrrc        a3, 0x340, s6
                  rem          t3, t4, s1
                  lbu          zero, 152(ra)
                  slliw        a2, s8, 25
                  lwu          a7, -158(ra)
                  lb           s9, 106(ra) #end riscv_load_store_rand_instr_stream_0
                  la           t6, region_0+182 #start riscv_hazard_instr_stream_0
                  lbu          ra, -5(t6)
                  lhu          ra, -8(t6)
                  sh           a6, -10(t6)
                  fence
                  lh           s6, 12(t6)
                  sb           s11, -11(t6)
                  sb           s6, -1(t6)
                  div          s6, a1, s11
                  lw           s3, 10(t6)
                  lb           ra, -13(t6)
                  sltu         a1, ra, ra
                  lbu          s3, -1(t6)
                  lb           ra, -10(t6)
                  lb           s3, 9(t6)
                  sltiu        a1, s11, -56
                  sh           s11, 8(t6)
                  sraiw        ra, ra, 5
                  and          s11, s11, s3
                  lbu          ra, -1(t6)
                  csrrwi       s6, 0x340, 30
                  srliw        a6, a6, 8
                  lb           a1, 5(t6)
                  sw           a6, -2(t6)
                  divu         a6, ra, s11
                  sb           a1, 7(t6)
                  sllw         a1, s11, s3
                  sb           s11, 7(t6)
                  lbu          s6, 16(t6)
                  lb           s3, 5(t6)
                  sh           a1, 4(t6)
                  lhu          ra, 12(t6)
                  sb           ra, -3(t6)
                  sra          ra, s6, ra
                  sh           s3, 16(t6)
                  lbu          ra, -1(t6)
                  lw           a1, 10(t6)
                  sh           a1, 4(t6)
                  lb           s3, -1(t6)
                  lbu          s3, 7(t6)
                  sb           a1, 8(t6) #end riscv_hazard_instr_stream_0
                  la           a1, region_0+1049 #start load_store_instr_stream_1
                  la           t3, region_1+809 #start load_store_instr_stream_0
                  lb           t4, 5(t3)
                  lbu          a4, 4(t3)
                  lbu          a4, 14(t3)
                  sb           zero, -6(a1)
                  lh           s8, 5(t3)
                  lbu          a4, 12(t3)
                  lb           s6, 12(a1)
                  sd           a3, 7(a1)
                  lb           sp, -5(t3)
                  lh           s11, -5(a1)
                  lb           t2, -13(t3)
                  lbu          t4, 8(t3)
                  sb           a4, 4(a1) #end load_store_instr_stream_1
                  lb           gp, -11(t3) #end load_store_instr_stream_0
sub_4_1:          jal          s6, 11f
0:                c.j          18f
1:                jal          s9, 0b
2:                jal          ra, 12f
3:                jal          s6, 17f
4:                jal          ra, 21f
5:                c.j          15f
6:                c.j          7f
7:                jal          t1, 1b
8:                jal          ra, 3b
9:                jal          t1, 19f
10:               jal          t1, 5b
11:               jal          ra, 4b
12:               c.j          16f
13:               jal          t1, 22f
14:               c.j          2b
15:               jal          ra, 14b
16:               jal          t1, 9b
17:               c.j          13b
18:               c.j          20f
19:               c.j          6b
20:               jal          gp, 8b
21:               jal          t1, 10b
22:               ori          ra, tp, -237
                  la           sp, region_1+1082 #start riscv_load_store_hazard_instr_stream_0
                  divu         s9, s2, a3
                  lb           s1, 185(sp)
                  lbu          t4, 83(sp)
                  lbu          s0, 83(sp)
                  lbu          s2, 83(sp)
                  lb           tp, 83(sp)
                  sb           gp, 83(sp)
                  slliw        t3, t3, 8
                  lb           ra, 83(sp)
                  lb           a0, 83(sp)
                  mulhsu       s3, tp, tp
                  lb           a7, 83(sp)
                  mulw         t1, a6, s5
                  lb           a3, 83(sp)
                  lbu          t6, 83(sp) #end riscv_load_store_hazard_instr_stream_0
                  c.addiw      s5, -1
                  addw         a1, a6, a1
                  beq          a0, a2, 18f
                  c.mv         s3, t0
                  slt          a6, s5, s9
                  srliw        gp, a0, 29
                  bne          zero, s11, 7f
7:                c.addi4spn   a3, sp, 112
                  c.ebreak;c.nop;
                  fence.i
                  srli         a4, a1, 52
                  mulhu        s10, t6, sp
                  .4byte 0x00100073 # ebreak
                  c.beqz       a5, 17f
                  c.xor        a3, s1
                  c.srli       a4, 27
                  c.mv         t3, sp
17:               mulhu        a2, a0, a4
18:               add          s5, t1, a7
                  c.addw       s0, a1
                  c.srli       a0, 11
                  c.addi16sp   sp, 320
                  c.addiw      t2, 28
                  addi         s2, t4, 932
                  bltu         s8, t1, 30f
                  addiw        s5, a3, -506
                  sltu         s8, s9, a4
                  divuw        tp, t1, s5
                  remw         s6, t3, s3
                  mulh         a3, a0, s1
30:               fence
                  c.li         a0, 19
                  c.bnez       a1, 38f
                  andi         sp, a6, -1982
                  csrrc        tp, 0x340, tp
                  or           s8, s10, t4
                  sraiw        s2, t4, 5
                  c.sub        a3, a1
38:               sltu         a3, s7, a6
                  slti         a7, a0, -1631
                  c.addi4spn   a5, sp, 560
                  fence
                  slliw        a6, a1, 2
                  c.or         a1, a3
                  csrrci       a3, 0x340, 0
                  srliw        a5, s6, 27
                  mulw         s6, tp, s2
                  mulh         a4, a7, a2
                  divuw        t4, sp, t2
                  srl          a0, zero, a2
                  remuw        a0, a5, s8
                  mulh         a5, s0, t5
                  bgeu         t4, a1, 55f
                  c.add        s3, t0
                  srl          a4, t1, ra
55:               c.lui        a4, 9
                  c.beqz       a2, 67f
                  mulhsu       a3, t4, a2
                  c.addw       a0, a0
                  csrrw        zero, 0x340, t2
                  c.mv         s6, t6
                  div          ra, tp, zero
                  sltu         a5, s2, s2
                  c.addi16sp   sp, 176
                  fence.i
                  csrrsi       sp, 0x340, 0
                  sraiw        a1, s7, 6
67:               fence
                  c.xor        s0, a2
                  csrrwi       tp, 0x340, 12
                  c.and        a2, s0
                  csrrci       s2, 0x340, 0
                  beq          t4, a2, 86f
                  c.or         s0, a0
                  or           ra, sp, zero
                  sraiw        t6, t3, 1
                  nop
                  add          zero, gp, s10
                  fence.i
                  c.addi       ra, 6
                  andi         t6, a4, -1468
                  xor          s3, t5, s0
                  c.beqz       a5, 97f
                  divu         a4, t1, a4
                  rem          t1, s2, t1
                  sraw         a4, a1, gp
86:               auipc        s11, 232494
                  c.add        a5, ra
                  remw         s9, s8, t1
                  c.addiw      a1, 28
                  c.addi       a1, 9
                  sllw         t4, t2, s9
                  srli         a0, tp, 56
                  mulhsu       s5, sp, s6
                  addi         ra, s3, -400
                  bltu         s7, a0, 100f
                  c.subw       a3, a1
97:               csrrsi       s0, 0x340, 0
                  bltu         a0, a4, 103f
                  c.ebreak;c.nop;
100:              rem          gp, a3, s11
                  remuw        s1, a6, a1
                  csrrci       tp, 0x340, 11
103:              addw         a3, s7, t0
                  or           s6, sp, t4
                  blt          s6, zero, 111f
                  lui          sp, 254833
                  auipc        s6, 481496
                  c.beqz       s1, 121f
                  c.andi       a5, 0
                  csrrsi       gp, 0x340, 0
111:              c.mv         t1, sp
                  c.srli       a4, 16
                  .4byte 0x00100073 # ebreak
                  c.slli       a3, 5
                  srai         t4, s4, 57
                  csrrs        s3, 0x340, s1
                  c.bnez       a4, 133f
                  sll          t2, a4, s5
                  c.subw       s0, a3
                  add          a3, s11, s6
121:              ori          a4, zero, 707
                  csrrw        t2, 0x340, t2
                  c.srli       a3, 17
                  lui          t3, 113647
                  remu         a0, s6, t5
                  andi         a4, sp, 1976
                  c.li         a3, 3
                  divw         t4, s11, s4
                  csrrw        t5, 0x340, t0
                  c.sub        a2, a2
                  and          s3, s0, s11
                  bgeu         a4, t2, 141f
133:              auipc        s3, 625697
                  srliw        a2, s11, 30
                  c.nop
                  mulw         s1, t5, s10
                  andi         a3, a0, 70
                  c.nop
                  srlw         sp, s8, s11
                  c.nop
141:              and          t2, t5, s1
                  and          a6, a4, t4
                  c.add        a2, t1
                  bge          gp, sp, 151f
                  c.andi       s1, -1
                  xor          ra, t6, a3
                  mulhsu       s11, zero, s8
                  mulhu        t1, gp, a3
                  sltiu        a1, a1, 342
                  lui          t4, 301194
151:              bge          s1, s10, 162f
                  c.addi       t1, 25
                  slt          sp, a5, a2
                  xor          a4, s9, t6
                  c.lui        tp, 6
                  bge          s5, a4, 176f
                  csrrwi       t2, 0x340, 23
                  mulh         s9, s3, s3
                  c.bnez       a1, 169f
                  slliw        s6, t2, 27
                  c.or         a2, a3
162:              remu         s10, s3, s9
                  bne          s0, a0, 182f
                  mulh         a5, a1, t1
                  csrrs        t5, 0x340, tp
                  sub          t4, t0, a4
                  nop
                  c.addw       a2, a3
169:              sub          s11, zero, t6
                  c.bnez       a3, 189f
                  mulhu        a0, a1, s8
                  c.slli       s3, 8
                  c.slli       a2, 15
                  mulhsu       a2, a1, t1
                  remuw        s9, s11, gp
176:              sltiu        s10, s9, -1354
                  lui          s0, 763310
                  la           t3, region_1+1474 #start load_store_instr_stream_1
                  la           a4, region_1+80 #start load_store_instr_stream_0
                  lb           s3, 54(t3)
                  lbu          s1, 18(a4)
                  sw           zero, 30(t3)
                  sb           t6, -44(t3)
                  sb           s5, -45(a4)
                  lb           t1, -61(a4)
                  sb           s9, 21(t3)
                  lh           sp, -60(a4)
                  c.lw         a5, 44(a4)
                  lbu          a0, -27(a4)
                  sb           s11, -52(t3) #end load_store_instr_stream_1
                  sb           t2, -24(a4) #end load_store_instr_stream_0
                  bne          a0, t6, 189f
                  rem          s8, a6, s9
                  csrrci       s2, 0x340, 0
                  xori         t6, gp, 1314
182:              c.addw       a2, a1
                  bge          s2, a0, 191f
                  subw         ra, sp, tp
                  c.li         t1, 10
                  sraiw        tp, t6, 27
                  slt          s2, t4, s7
                  bgeu         sp, s2, 197f
189:              remw         a4, gp, t5
                  andi         a1, tp, -1973
191:              xor          s3, a3, t3
                  and          a1, s11, s0
                  .4byte 0x00100073 # ebreak
                  c.subw       s1, a4
                  remw         a4, s4, a5
                  c.addw       a4, a5
197:              bne          s3, s5, 206f
                  addi         zero, gp, 2045
                  mul          a4, t0, s3
                  c.addi       a7, -1
                  sub          a0, a4, a5
                  sub          t1, a0, s4
                  sltiu        s5, s4, -1044
                  remuw        a5, a5, a6
                  slli         t5, a3, 38
206:              srli         a1, s1, 27
                  .4byte 0x00100073 # ebreak
                  c.or         a2, a5
                  bgeu         s7, zero, 227f
                  csrrsi       s6, 0x340, 17
                  xor          t5, a4, a4
                  c.addw       a1, s0
                  sllw         s1, t2, s6
                  c.or         a4, a0
                  slliw        s5, s1, 11
                  srl          t4, t1, zero
                  remu         a4, t3, a2
                  c.addw       a1, a5
                  fence
                  c.lui        t4, 26
                  c.addw       a5, a3
                  sllw         s1, t5, a7
                  sub          s1, ra, a4
                  srlw         gp, t2, a6
                  rem          s8, a2, zero
                  slti         a7, a0, -968
227:              bgeu         ra, s11, 241f
                  c.li         s3, -1
                  nop
                  c.bnez       s1, 241f
                  mulhu        a7, a1, t1
                  nop
                  mul          ra, t1, s7
                  addi         sp, sp, -404
                  xor          a7, a3, a1
                  addw         t4, gp, a4
                  or           s9, s0, s2
                  remuw        s1, a2, t0
                  c.addi       a0, -1
                  fence
241:              mulw         t5, sp, sp
                  add          s9, s1, a6
                  srliw        a5, a2, 23
                  bge          a0, s11, 263f
                  c.bnez       s0, 261f
                  bltu         a0, t1, 262f
                  c.beqz       a4, 263f
                  slliw        ra, t4, 0
                  nop
                  andi         t3, zero, 312
                  c.addi4spn   s0, sp, 448
                  sraw         s0, s0, t6
                  mulhsu       s6, ra, ra
                  c.addi       s11, -1
                  srliw        a2, t5, 14
                  bgeu         t5, s0, 268f
                  c.nop
                  sltu         t2, t2, a1
                  c.srli       a2, 27
                  csrrwi       s10, 0x340, 22
261:              c.add        s10, a6
262:              c.or         a1, a3
263:              addw         s3, s3, a6
                  xori         s1, a1, 1161
                  slli         t4, zero, 1
                  andi         a5, a1, -1703
                  srl          a0, s8, gp
268:              remu         s0, gp, s3
                  c.addw       s0, s0
                  remw         a4, s9, s0
                  ld           s6, 8(s4)
                  sra          s11, zero, s10
                  fence
                  csrrsi       a2, 0x340, 0
                  c.addi16sp   sp, 480
                  addi         s4, s4, 64
                  csrrci       sp, 0x340, 1
                  c.lui        t6, 28
449:              addi x4, x22, 0
449:              c.jalr x4
sub_2:            addi         s4, s4, -88
                  sd           s6, 8(s4)
                  divuw        s9, s5, a4
                  c.ebreak;c.nop;
                  sllw         s8, s1, s6
                  rem          t6, s6, s4
                  mulhu        t6, a0, t5
                  bgeu         t5, t5, sub_2_j5 #branch to jump instr
                  c.addiw      s9, -1
                  sltiu        a1, a1, 33
                  nop
                  slli         t4, a2, 40
                  c.andi       a1, -1
                  c.andi       a5, 15
                  srai         s8, s1, 13
sub_2_j5:         jal          s6, sub_5 #jump sub_2 -> sub_5
                  srl          gp, t3, t2
                  srliw        s2, s4, 2
                  srai         t1, s5, 28
                  .4byte 0x00100073 # ebreak
                  c.srli       a4, 24
                  sltiu        s2, s7, 1502
                  c.nop
                  c.li         s2, 14
                  slt          t6, a4, ra
                  blt          a6, a4, 15f
                  c.and        a2, a2
                  slliw        sp, a7, 23
                  rem          s6, t0, a0
                  c.andi       a4, 11
                  c.add        s9, a7
15:               c.sub        a4, a4
                  sra          a7, a7, s1
                  c.srai       s0, 7
                  srli         s5, t3, 59
                  csrrs        gp, 0x340, a1
                  srai         t1, zero, 34
                  bge          a0, a6, 25f
                  nop
                  .4byte 0x00100073 # ebreak
                  divw         s9, ra, t4
25:               c.sub        a4, a2
                  divu         t6, s4, t2
                  blt          tp, zero, 36f
                  c.subw       a3, a2
                  beq          t6, s1, 34f
                  c.and        a4, a4
                  or           a3, gp, t5
                  sltu         a3, t0, s4
                  c.beqz       s1, 50f
34:               c.addi16sp   sp, 432
                  remuw        ra, s8, s3
36:               sllw         t6, zero, s9
                  slt          a3, a5, s2
                  slt          s0, s5, t3
                  c.lui        a4, 25
                  sltiu        t1, a2, 1037
                  c.ebreak;c.nop;
                  c.lui        s10, 8
                  srli         a1, s1, 41
                  c.sub        a4, a0
                  sraw         s11, t2, s3
                  lui          a2, 1019005
                  bne          a4, sp, 54f
                  sub          s0, sp, a4
                  addiw        a0, s5, 819
50:               c.mv         s3, t5
                  beq          a7, s1, 58f
                  c.nop
                  c.li         s3, 27
54:               divu         s6, s6, s6
                  csrrc        a5, 0x340, s5
                  mulhsu       a4, a1, s1
                  c.subw       a3, a5
58:               c.addiw      s0, -1
                  ld           s6, 8(s4)
                  sub          s2, t0, s2
                  sraiw        t2, s2, 27
                  remw         tp, s7, s4
                  addi         s4, s4, 88
                  csrrc        a1, 0x340, a4
                  slli         s2, s1, 37
                  or           s2, tp, t3
83:               addi x1, x22, 0
83:               c.jalr x1
sub_5:            addi         s4, s4, -32
                  sd           s6, 8(s4)
                  c.subw       a5, a2
                  csrrwi       s1, 0x340, 22
                  csrrw        t5, 0x340, s7
                  c.andi       a3, 21
                  mulw         tp, t4, ra
                  bge          s3, ra, 7f
                  fence
                  csrrw        s11, 0x340, a7
                  sll          s0, a0, a6
                  and          a3, t3, a7
7:                sll          a5, s7, s0
                  mulhsu       t2, t1, t0
                  srli         s0, s10, 58
                  sub          t3, t4, s4
                  srl          t1, s10, s6
                  csrrwi       a7, 0x340, 19
                  sllw         a5, a6, a5
                  c.addi       ra, 2
                  c.xor        s0, a0
                  addi         a6, t1, 16
                  bgeu         a4, t0, 21f
                  srlw         s0, s3, a0
                  remw         t5, zero, ra
                  addiw        s3, s10, 1676
21:               fence.i
                  c.add        a7, a6
                  csrrc        t1, 0x340, a0
                  andi         t4, t3, -951
                  fence.i
                  or           s3, ra, s0
                  bgeu         a4, s7, 39f
                  sltu         t3, a4, sp
                  mulhsu       t6, t6, t4
                  c.andi       a3, -1
                  c.addi4spn   a0, sp, 704
                  slliw        s11, s9, 21
                  slt          a0, t0, a4
                  subw         s0, s9, tp
                  mulhsu       a5, t1, s4
                  c.slli       sp, 8
                  sll          s2, sp, tp
                  csrrwi       a0, 0x340, 15
39:               sltu         s5, s10, a4
                  c.addi       gp, -1
                  xor          a4, s1, s10
                  fence
                  fence
                  c.ebreak;c.nop;
                  mulhsu       sp, t4, s3
                  auipc        t4, 796782
                  c.addw       a2, a3
                  mulh         s10, s0, s7
                  srli         s0, t3, 44
                  blt          s7, a7, 69f
                  fence
                  c.or         a3, a1
                  csrrci       a6, 0x340, 0
                  slli         t2, s11, 52
                  sraw         a7, a0, t2
                  blt          t1, tp, 66f
                  csrrs        a0, 0x340, a3
                  mulhu        zero, a4, s1
                  c.addw       a5, a0
                  c.addiw      gp, 14
                  c.xor        a5, a4
                  c.andi       s0, 28
                  c.or         s0, a5
                  c.lui        t2, 18
                  divw         s11, t2, zero
66:               c.li         t5, -1
                  c.slli       s6, 15
                  mulhsu       a6, a2, s3
69:               slti         a3, t1, 437
                  c.beqz       s1, 82f
                  c.addiw      s6, -1
                  blt          t0, s8, 74f
                  divuw        s6, s4, t1
74:               c.li         s6, 0
                  csrrw        t1, 0x340, s4
                  auipc        a0, 826654
                  sub          s1, t1, t1
                  fence.i
                  div          a7, a0, a0
                  slti         t4, s5, 427
                  slli         t3, a0, 19
82:               c.add        t1, a2
                  c.subw       a0, a0
                  or           s2, s5, s3
                  fence.i
                  slli         t4, s1, 7
                  and          s5, a3, s10
                  csrrwi       s5, 0x340, 23
                  slli         a0, s5, 18
                  c.addiw      t5, 20
                  mulh         s1, s10, t3
                  mulw         s11, s1, s11
                  srlw         a1, a3, t2
                  mulw         s11, s11, t1
                  fence.i
                  andi         s0, gp, 182
                  c.xor        a3, a3
                  mulhu        s5, t0, s5
                  divu         s9, t5, a2
                  divuw        s11, gp, t0
                  c.lui        a2, 3
                  c.sub        a0, a2
                  bge          a2, ra, 109f
                  srai         t2, t6, 51
                  c.or         a2, a0
                  c.ebreak;c.nop;
                  csrrs        t1, 0x340, s1
                  mulhu        s6, t0, s0
109:              c.subw       a0, a4
                  sllw         t5, t4, t1
                  csrrci       a7, 0x340, 0
                  c.sub        a1, a0
                  srl          t5, t1, t3
                  remw         a3, s1, a6
                  blt          t3, a4, 116f
116:              c.lui        gp, 2
                  sub          a6, s10, s0
                  remuw        a6, s8, s9
                  c.addi4spn   a5, sp, 208
                  csrrsi       tp, 0x340, 0
                  c.bnez       a1, 125f
                  c.bnez       a5, 125f
                  .4byte 0x00100073 # ebreak
                  sraiw        a6, t0, 2
125:              mulhsu       a2, s10, sp
                  c.or         s0, s0
                  fence.i
                  ld           s6, 8(s4)
                  srl          s3, gp, ra
                  addi         s4, s4, 32
                  auipc        s1, 366799
137:              addi x19, x22, 1
137:              c.jr x19
sub_3:            divw         s1, s6, t5
                  rem          a4, s2, s1
                  c.xor        a0, a5
                  div          zero, tp, s6
                  csrrwi       a6, 0x340, 9
                  addi         s4, s4, -120
                  addiw        t6, t6, -436
                  mulhsu       s8, s10, a7
                  sd           s6, 8(s4)
                  nop
                  srai         t4, a1, 20
                  addi         s10, a1, -889
                  c.lui        tp, 3
                  bge          s1, t1, sub_3_j6 #branch to jump instr
                  c.li         t2, -1
                  lui          t3, 631170
                  fence.i
                  xor          s3, s7, ra
                  c.sub        a2, a5
sub_3_j6:         jal          s6, sub_4 #jump sub_3 -> sub_4
                  c.nop
                  csrrci       s3, 0x340, 0
                  remuw        zero, a4, t2
                  lui          s9, 1033917
                  c.or         a0, s1
                  bne          t3, gp, 20f
                  sltu         ra, s2, gp
                  c.addw       a5, a4
                  addw         sp, a4, gp
                  add          a2, t1, s0
                  c.bnez       a2, 24f
                  remw         sp, ra, s1
                  csrrsi       a4, 0x340, 21
                  add          s5, a4, s0
                  addi         gp, t3, -167
                  c.bnez       a0, 30f
                  remuw        a4, s6, a6
                  ori          a4, s2, 1479
                  addi         s3, s9, 382
                  c.slli       s1, 12
20:               srli         t2, t3, 52
                  mul          t5, a5, s5
                  fence.i
                  bltu         a2, t0, 30f
24:               divuw        a3, t6, s7
                  csrrsi       a0, 0x340, 0
                  rem          s3, a7, tp
                  subw         t5, t2, t0
                  nop
                  .4byte 0x00100073 # ebreak
30:               or           s2, t6, s1
                  slliw        s5, a0, 21
                  srl          s8, t0, ra
                  divu         a2, ra, t6
                  srliw        s2, t1, 11
                  csrrci       a3, 0x340, 0
                  mul          s11, t2, t4
                  sub          sp, s0, a0
                  srlw         sp, zero, s5
                  csrrw        tp, 0x340, a2
                  ld           s6, 8(s4)
                  addi         s4, s4, 120
                  addi         t6, tp, 464
63:               addi x2, x22, 1
63:               c.jalr x2
sub_1:            c.mv         s5, a5
                  beq          t4, s9, sub_1_stack_p
                  c.lui        s3, 14
                  nop
                  rem          t5, s6, t2
                  andi         s1, a6, 1917
                  remu         s11, t4, s8
sub_1_stack_p:    addi         s4, s4, -120
                  c.addi       t5, 3
                  sd           s6, 8(s4)
                  srlw         ra, t6, t1
                  srlw         a4, a5, a5
                  la           s6, region_1+1331 #start load_store_instr_stream_1
                  la           a2, region_1+1582 #start load_store_instr_stream_0
                  lw           s1, 166(a2)
                  lbu          gp, -37(s6)
                  lh           t4, 190(a2)
                  lb           zero, 18(s6)
                  lb           ra, 58(s6)
                  lhu          s5, 228(a2)
                  lw           zero, 210(a2)
                  sh           ra, 180(a2)
                  sb           t3, -62(s6)
                  lh           s11, -86(a2)
                  lhu          s8, 15(s6) #end load_store_instr_stream_1
                  lb           a5, 211(a2)
                  lhu          t2, -126(a2) #end load_store_instr_stream_0
                  la           gp, region_0+1051 #start riscv_load_store_rand_instr_stream_20
                  sb           a2, 17(gp)
                  sllw         t6, a2, t4
                  sb           t1, 9(gp)
                  lbu          t6, 15(gp)
                  c.slli       tp, 21
                  lhu          t5, 53(gp)
                  addi         a3, ra, -855
                  lbu          a5, 45(gp)
                  lb           t6, -16(gp)
                  sb           a2, -35(gp)
                  lb           s9, 16(gp)
                  lui          tp, 397564
                  lbu          s5, 51(gp)
                  lb           t2, -64(gp)
                  csrrs        s8, 0x340, t3
                  lbu          sp, -54(gp)
                  srai         s5, s4, 9
                  addw         t3, a6, a5
                  srlw         s10, t5, a6
                  .4byte 0x00100073 # ebreak
                  andi         s6, t0, 570
                  sra          t2, s2, gp
                  lbu          t5, -26(gp) #end riscv_load_store_rand_instr_stream_20
                  la           gp, region_1+309 #start riscv_hazard_instr_stream_2
                  csrrsi       s8, 0x340, 14
                  mulw         t4, t6, t4
                  divu         a4, t3, a4
                  sb           a4, 300(gp)
                  sh           s8, 1287(gp)
                  csrrc        t6, 0x340, a0
                  csrrsi       s8, 0x340, 13
                  c.li         t3, 6
                  sll          t3, a0, a4
                  lb           s8, 1213(gp)
                  lb           a4, 196(gp)
                  sb           s8, 986(gp)
                  csrrs        t3, 0x340, a0
                  remu         t3, t3, a4
                  c.and        a0, a0
                  addw         t6, a0, a4
                  mulhsu       s8, t4, a4
                  lbu          t4, -8(gp)
                  c.sub        a0, a0
                  lbu          t6, 1642(gp)
                  sh           s8, -277(gp)
                  fence
                  sraw         s8, t4, a4
                  rem          t4, t4, t3
                  lb           t3, 339(gp)
                  remw         t6, t4, t3
                  lb           a4, 1664(gp)
                  subw         t3, t6, a4
                  lui          t4, 782511
                  c.and        a4, a4
                  sraw         t6, t3, t6
                  c.or         a4, a4
                  c.lui        a4, 21
                  c.andi       a4, 22
                  c.mv         t4, a0
                  c.ebreak;c.nop;
                  sb           t3, 1253(gp)
                  and          a4, t3, s8
                  srai         t3, t6, 61
                  lhu          a4, 369(gp)
                  c.sub        a0, a4
                  sh           t4, -219(gp)
                  sb           a0, 1018(gp) #end riscv_hazard_instr_stream_2
                  la           sp, region_0+1046 #start riscv_load_store_rand_instr_stream_11
                  sb           s3, -213(sp)
                  remuw        ra, t4, t2
                  c.addiw      t1, -1
                  lhu          s5, -18(sp)
                  or           a1, t6, a6
                  sb           zero, -752(sp)
                  lhu          a2, -442(sp)
                  mulhsu       a1, a5, s5
                  csrrci       tp, 0x340, 0
                  sb           s0, 865(sp)
                  ld           t4, -334(sp)
                  lh           a5, -200(sp)
                  lb           s8, -511(sp)
                  c.sub        a2, a2
                  sll          ra, t3, s5
                  add          t4, a2, sp
                  csrrc        ra, 0x340, a0
                  sb           s6, -951(sp)
                  ori          a4, s11, -2001
                  csrrsi       zero, 0x340, 0
                  sh           a5, -56(sp)
                  lbu          s3, -125(sp)
                  c.addi       s1, 1
                  lb           a4, 348(sp)
                  lb           s6, 619(sp)
                  xor          a7, s11, a7
                  lbu          zero, 118(sp) #end riscv_load_store_rand_instr_stream_11
                  la           s5, region_1+1485 #start riscv_load_store_rand_instr_stream_15
                  lw           t1, 11(s5)
                  lb           s8, -8(s5)
                  lwu          s11, -13(s5)
                  c.addi16sp   sp, -16
                  sb           t3, -16(s5)
                  c.addiw      t3, -1
                  lb           t5, 4(s5)
                  c.sub        a3, a3
                  sb           a5, 6(s5)
                  lb           a4, 1(s5)
                  csrrwi       gp, 0x340, 0
                  lbu          a1, 16(s5)
                  lh           s10, -7(s5)
                  auipc        s2, 3863
                  lbu          s6, -5(s5)
                  sb           zero, -16(s5)
                  srli         s9, s9, 38
                  sb           a7, -4(s5)
                  divu         s1, s0, s3
                  addiw        a2, s5, -300
                  lb           s2, -2(s5)
                  sh           a3, -13(s5)
                  mulhu        a7, t3, t1
                  lh           t6, -1(s5)
                  lb           s11, -14(s5)
                  xor          s1, s6, ra
                  mulw         a1, s7, s3
                  sh           s2, -13(s5)
                  lb           a2, -6(s5)
                  lbu          s10, -7(s5)
                  lui          t1, 869803
                  lh           s8, 3(s5)
                  c.nop
                  sub          a7, a1, t6
                  lbu          t4, -9(s5)
                  sb           s1, 0(s5)
                  lhu          a7, 1(s5)
                  sh           s11, -13(s5) #end riscv_load_store_rand_instr_stream_15
                  la           a5, region_1+931 #start riscv_load_store_hazard_instr_stream_3
                  sb           tp, 207(a5)
                  lbu          t5, 797(a5)
                  sw           a5, 245(a5)
                  lb           a3, 666(a5)
                  c.addi       gp, 2
                  lb           t1, -633(a5)
                  lbu          s11, 405(a5)
                  lb           ra, 948(a5)
                  sb           s0, 948(a5)
                  slli         t3, sp, 18
                  srlw         t6, s10, a4
                  sb           a2, 719(a5)
                  lbu          gp, 719(a5)
                  lbu          gp, -480(a5)
                  lbu          t6, -84(a5)
                  lb           s10, 616(a5)
                  c.lui        ra, 16
                  slt          t4, s0, ra
                  mul          s10, a3, s6
                  sh           ra, -109(a5) #end riscv_load_store_hazard_instr_stream_3
sub_1_39:         jal          s6, 5f
0:                c.j          1f
1:                jal          ra, 6f
2:                c.j          7f
3:                c.j          21f
4:                jal          ra, 26f
5:                jal          gp, 2b
6:                jal          ra, 23f
7:                jal          t1, 20f
8:                jal          ra, 18f
9:                c.j          28f
10:               jal          ra, 0b
11:               jal          s9, 24f
12:               c.j          3b
13:               jal          sp, 8b
14:               c.j          29f
15:               c.j          14b
16:               c.j          13b
17:               jal          sp, 11b
18:               jal          ra, 17b
19:               c.j          15b
20:               jal          ra, 4b
21:               c.j          19b
22:               jal          ra, 10b
23:               c.j          25f
24:               jal          ra, 12b
25:               c.j          16b
26:               jal          s2, 27f
27:               c.j          9b
28:               jal          ra, 22b
29:               slti         s6, t5, -1044
                  la           t3, region_0+681 #start riscv_hazard_instr_stream_10
                  lbu          a7, 22(t3)
                  lb           a7, 37(t3)
                  lbu          a1, 24(t3)
                  sb           a7, -9(t3)
                  mulw         a7, ra, a7
                  ori          a1, s1, 1563
                  xor          t5, s11, a7
                  c.lui        a7, 16
                  sh           a7, -23(t3)
                  addw         s11, a7, s1
                  lbu          s11, -45(t3)
                  fence
                  xor          a7, a7, s1
                  c.andi       s1, -1
                  remu         a1, a1, a1
                  divw         s11, a7, s1
                  srliw        s11, a7, 12
                  nop
                  slt          a7, t5, a7
                  lh           s11, 5(t3)
                  lw           a1, 63(t3)
                  sb           ra, -42(t3)
                  csrrs        t5, 0x340, a7
                  lhu          s11, 21(t3)
                  sb           a7, -64(t3)
                  nop
                  sb           s11, 4(t3)
                  lb           a1, 55(t3)
                  nop
                  lhu          ra, 57(t3)
                  c.add        s1, t5
                  sb           t5, -48(t3)
                  sb           s1, 18(t3)
                  c.addw       s1, s1
                  slliw        s11, t5, 12
                  lbu          ra, 46(t3)
                  c.mv         ra, t5
                  sraw         a1, s11, s11
                  mulhu        s1, t5, s1
                  addw         a7, a1, ra
                  lb           s1, -54(t3)
                  lh           a1, -21(t3)
                  lbu          t5, 15(t3)
                  sh           a7, 61(t3)
                  sb           a7, -5(t3)
                  c.addiw      a7, 6
                  lbu          t5, 4(t3)
                  c.li         s11, -1
                  c.and        a1, s1
                  sh           s1, 11(t3)
                  lbu          s1, 50(t3)
                  lb           a1, 44(t3)
                  sb           a1, -4(t3)
                  lbu          s1, 40(t3)
                  and          ra, s1, a1
                  lbu          s11, 36(t3)
                  c.nop
                  sh           s1, 49(t3) #end riscv_hazard_instr_stream_10
                  la           a2, region_0+1383 #start riscv_hazard_instr_stream_14
                  sb           a7, 90(a2)
                  c.addi       s2, -1
                  and          t5, t5, s2
                  lbu          s2, 100(a2)
                  sb           a4, -570(a2)
                  mulhu        s2, t5, t5
                  sb           s2, -533(a2)
                  lbu          a7, 198(a2)
                  sb           a5, -935(a2)
                  c.lui        a5, 23
                  sra          a7, t5, a4
                  lbu          a4, -436(a2)
                  c.and        a5, a4
                  lui          t5, 469161
                  sb           t3, -1068(a2)
                  c.addiw      a4, 26
                  mulh         a5, a7, a5
                  sllw         a5, a4, a5
                  lw           a5, -1043(a2)
                  sh           a5, -473(a2)
                  sw           a7, -1003(a2)
                  slli         a4, t3, 32
                  mul          s2, t5, a7
                  sb           a7, -1090(a2)
                  lb           a5, -337(a2)
                  c.andi       a4, -1
                  slt          t5, a7, s2
                  lb           a4, -1218(a2)
                  c.subw       a5, a4
                  lbu          a7, -150(a2)
                  and          a4, a4, a5
                  lh           a7, -875(a2)
                  lb           a7, -1254(a2)
                  sb           s2, -28(a2)
                  lhu          t5, -145(a2)
                  c.andi       a5, -1
                  sh           a7, -965(a2)
                  sb           a4, 342(a2)
                  sh           a5, 253(a2)
                  lbu          t3, 142(a2)
                  c.or         a4, a4
                  slti         a7, a5, -1005
                  c.mv         s2, a5
                  c.andi       a5, -1
                  lbu          t5, -678(a2)
                  c.mv         a5, a4
                  sb           t5, 71(a2)
                  lbu          t3, -859(a2)
                  c.add        t3, t5
                  remuw        a7, a7, t5
                  c.sub        a4, a5
                  c.xor        a5, a4
                  lbu          t5, -972(a2) #end riscv_hazard_instr_stream_14
sub_1_25:         jal          s6, 17f
0:                c.j          14f
1:                jal          ra, 0b
2:                jal          ra, 10f
3:                c.j          12f
4:                jal          ra, 11f
5:                c.j          9f
6:                jal          gp, 1b
7:                c.j          13f
8:                jal          a5, 5b
9:                c.j          19f
10:               jal          ra, 15f
11:               jal          ra, 16f
12:               c.j          8b
13:               c.j          18f
14:               c.j          4b
15:               c.j          3b
16:               jal          t1, 2b
17:               jal          tp, 7b
18:               c.j          6b
19:               sraiw        t6, t5, 3
                  la           ra, region_1+1078 #start riscv_load_store_hazard_instr_stream_6
                  ld           t3, 82(ra)
                  sb           gp, 82(ra)
                  sh           t5, 82(ra)
                  sw           sp, 82(ra)
                  sb           a5, 82(ra)
                  sb           s8, 82(ra)
                  ld           a7, 82(ra)
                  sb           t2, 82(ra)
                  lhu          s3, -40(ra)
                  c.addw       a0, a1
                  sh           s10, -40(ra)
                  sh           tp, -40(ra)
                  lb           s1, 235(ra)
                  lbu          t3, 235(ra)
                  lui          tp, 983996
                  c.subw       a4, a3
                  lb           gp, -233(ra)
                  c.lui        s0, 26
                  sb           ra, -233(ra)
                  lb           s5, -233(ra)
                  c.sub        a2, a5
                  lbu          t2, -233(ra) #end riscv_load_store_hazard_instr_stream_6
                  la           s10, region_0+1154 #start riscv_load_store_rand_instr_stream_18
                  lbu          a4, -16(s10)
                  c.addi16sp   sp, 496
                  c.subw       a4, s0
                  sb           a7, -73(s10)
                  sra          t6, t1, t4
                  sb           a6, -101(s10)
                  lw           t4, -134(s10)
                  sltiu        s0, s4, -1594
                  csrrc        s0, 0x340, s7
                  addiw        s1, a1, 1503
                  mulh         a2, zero, s4
                  addw         a3, t4, s6
                  c.srli       a0, 28
                  c.nop
                  csrrc        a3, 0x340, a4
                  srli         t1, a1, 30
                  sltu         a3, s10, sp
                  addi         a2, s5, 1636
                  c.lui        t4, 2
                  c.mv         s1, sp
                  sltiu        t2, zero, 722
                  lhu          s3, 208(s10)
                  fence.i
                  xor          s9, tp, s1
                  lbu          s0, 209(s10)
                  c.slli       gp, 8
                  .4byte 0x00100073 # ebreak
                  sh           tp, 82(s10)
                  divuw        s6, s11, ra
                  sh           t0, -256(s10)
                  c.xor        a5, a2
                  sh           s5, -236(s10)
                  lbu          sp, -75(s10)
                  mul          s5, s3, s7
                  lh           s6, 238(s10)
                  remu         s11, a3, s8
                  lbu          a1, 162(s10)
                  sb           tp, -115(s10) #end riscv_load_store_rand_instr_stream_18
                  la           sp, region_0+1150 #start riscv_load_store_rand_instr_stream_6
                  lbu          ra, 19(sp)
                  sh           s4, -12(sp)
                  sb           s0, 64(sp)
                  c.addi       ra, 1
                  srliw        a2, s1, 10
                  remuw        a1, gp, t0
                  c.and        a3, a2
                  lbu          ra, -55(sp)
                  csrrwi       a2, 0x340, 21
                  lhu          s0, -44(sp)
                  c.addi       a3, -1
                  lb           s1, 11(sp)
                  ld           a2, -14(sp)
                  sraw         t6, s1, s2
                  mulw         ra, t2, t4
                  lb           s3, 5(sp)
                  lw           zero, 42(sp)
                  lb           t3, -27(sp)
                  lh           a3, 0(sp)
                  sll          s2, a5, tp
                  lb           tp, -37(sp)
                  lb           s6, -45(sp)
                  sb           t3, -49(sp)
                  lb           a2, -57(sp)
                  c.xor        a1, a2
                  lbu          s1, -7(sp) #end riscv_load_store_rand_instr_stream_6
                  addi         sp, zero, 1 #init loop 0 counter
                  c.xor        s1, s1
                  c.li         s1, 15
                  fence
                  addi         s11, zero, -13 #init loop 0 limit
                  sltu         a2, s11, s4
sub_1_109_0_t:    addiw        tp, t6, -1831
                  c.addi       s9, -1
                  addi         sp, sp, -7 #update loop 0 counter
                  remw         s1, t6, t6
                  sub          s1, s8, a2
                  bne          sp, s11, sub_1_109_0_t #branch for loop 0
                  remu         s0, a1, t3
                  la           t2, region_1+1814 #start riscv_hazard_instr_stream_11
                  c.add        t6, s3
                  lb           a4, 1(t2)
                  lbu          a1, -25(t2)
                  sll          a1, a4, a1
                  addi         s2, a1, -1424
                  andi         a4, a0, 253
                  lb           a0, -3(t2)
                  csrrwi       t6, 0x340, 30
                  auipc        a1, 237207
                  divuw        s2, a1, a4
                  lbu          a1, -33(t2)
                  lbu          a1, 42(t2)
                  srliw        a4, t6, 13
                  addiw        t6, s3, 307
                  sd           a0, 2(t2)
                  csrrwi       a1, 0x340, 4
                  remuw        a4, a4, a0
                  sb           a0, -23(t2)
                  sh           a4, 46(t2)
                  c.lui        t6, 13
                  sw           a0, -30(t2)
                  lwu          t6, 2(t2)
                  sb           s3, 34(t2)
                  lb           a4, 11(t2)
                  slti         a0, t6, 1125
                  sra          a0, a0, a4
                  lbu          a1, -5(t2)
                  srliw        a1, s2, 22
                  c.mv         a0, s3
                  lbu          s3, 64(t2)
                  sh           s3, -28(t2) #end riscv_hazard_instr_stream_11
sub_1_38:         jal          s6, 5f
0:                jal          t1, 1f
1:                c.j          10f
2:                c.j          9f
3:                c.j          7f
4:                jal          t1, 14f
5:                jal          t4, 2b
6:                jal          s3, 0b
7:                c.j          8f
8:                c.j          12f
9:                jal          t1, 13f
10:               jal          gp, 4b
11:               jal          t1, 6b
12:               jal          ra, 11b
13:               c.j          3b
14:               c.addi4spn   s1, sp, 480
                  la           s6, region_1+1297 #start load_store_instr_stream_1
                  la           s5, region_1+953 #start load_store_instr_stream_0
                  lb           t1, -316(s6)
                  lb           s1, 724(s5)
                  sb           t1, 824(s5)
                  sb           a7, 316(s6)
                  sb           s6, 48(s5)
                  lb           s8, -1259(s6)
                  lhu          s9, -903(s6)
                  sb           a7, -718(s5)
                  lb           t1, 307(s5)
                  lbu          a7, 293(s6) #end load_store_instr_stream_1
                  lb           tp, -901(s5)
                  lb           s1, -895(s5)
                  lb           a2, -874(s5)
                  lb           ra, 606(s5) #end load_store_instr_stream_0
                  la           s1, region_0+1237 #start riscv_load_store_rand_instr_stream_10
                  lb           a2, 16(s1)
                  sb           a1, 2(s1)
                  sra          a5, a5, s8
                  c.slli       t5, 28
                  sb           s5, -14(s1)
                  sb           s10, -14(s1)
                  lb           a1, 35(s1)
                  sll          t4, zero, t1
                  sb           a7, 10(s1)
                  csrrsi       a1, 0x340, 0
                  c.addi4spn   a4, sp, 224
                  lb           t1, -16(s1)
                  c.srai       a2, 14
                  lui          t5, 876259
                  lbu          a3, 7(s1)
                  lb           a4, -8(s1)
                  fence
                  lbu          a3, 13(s1)
                  add          s0, a2, t3
                  lhu          a4, 9(s1)
                  csrrsi       s3, 0x340, 27
                  lb           ra, -46(s1)
                  sb           s10, -6(s1)
                  lbu          a2, 36(s1)
                  ld           s0, -37(s1)
                  lb           tp, 46(s1)
                  sb           s6, -30(s1)
                  lw           zero, 19(s1)
                  c.xor        a1, a0
                  c.lui        s2, 16
                  lbu          a7, -43(s1)
                  lbu          t1, 60(s1) #end riscv_load_store_rand_instr_stream_10
                  la           a7, region_1+974 #start load_store_instr_stream_0
                  la           s6, region_0+557 #start load_store_instr_stream_1
                  lbu          ra, 221(a7)
                  lhu          a2, 159(s6)
                  lbu          s5, 47(a7)
                  lhu          s5, 61(s6)
                  sb           t4, 167(a7)
                  lb           s11, 13(s6)
                  lbu          s1, -106(a7)
                  lbu          a6, 202(a7)
                  lb           s10, -99(a7)
                  lhu          a3, -185(s6)
                  sb           s6, 35(a7)
                  lb           a4, 92(a7)
                  lhu          s3, 3(s6)
                  lbu          t6, -176(s6) #end load_store_instr_stream_1
                  lb           s0, 137(a7) #end load_store_instr_stream_0
                  la           a2, region_1+1687 #start riscv_hazard_instr_stream_1
                  srlw         a6, t2, a1
                  lb           ra, 8(a2)
                  c.lui        s6, 29
                  sltiu        t2, t1, -437
                  lhu          a6, 7(a2)
                  sltiu        a6, a6, -1604
                  mul          ra, t2, a6
                  lbu          t1, -12(a2)
                  lb           s6, -16(a2)
                  sb           ra, 8(a2)
                  sltu         a6, ra, s6
                  sb           s6, -13(a2)
                  divw         a6, a1, a6
                  lbu          t1, 6(a2)
                  sb           s6, -9(a2)
                  sb           ra, 0(a2)
                  c.srai       a1, 11
                  addw         a1, t1, a6
                  lbu          a1, 9(a2)
                  sraw         t2, a6, t1
                  ld           t1, -15(a2)
                  c.or         a1, a1
                  lb           a1, 0(a2)
                  lw           s6, 1(a2)
                  lb           t1, -14(a2)
                  sb           s6, 12(a2)
                  lbu          a6, 12(a2)
                  addw         a1, a1, ra
                  slt          s6, a1, a6
                  sb           s6, -14(a2)
                  lb           ra, -11(a2)
                  sb           t1, 5(a2)
                  lh           t1, 5(a2)
                  mulh         a6, t2, t1
                  sd           s6, 9(a2)
                  sub          a6, a6, t2
                  lbu          a6, 12(a2)
                  lb           s6, 3(a2)
                  lhu          a6, 1(a2)
                  lb           a6, -7(a2) #end riscv_hazard_instr_stream_1
                  la           sp, region_1+1407 #start riscv_hazard_instr_stream_23
                  csrrw        a1, 0x340, s2
                  lb           zero, 10(sp)
                  c.xor        a1, a1
                  lbu          t1, 152(sp)
                  sh           zero, -211(sp)
                  lb           s2, 44(sp)
                  lb           a1, -204(sp)
                  sb           a7, 122(sp)
                  slti         a1, zero, 1086
                  c.andi       a1, -1
                  sll          a1, a1, a5
                  lbu          s2, 116(sp)
                  sll          s2, a7, t1
                  lbu          a1, 198(sp)
                  csrrwi       t1, 0x340, 21
                  sb           a5, 234(sp)
                  csrrci       a7, 0x340, 0
                  lw           a5, -227(sp)
                  lb           a5, -217(sp)
                  ori          zero, t1, 805
                  lb           s2, 171(sp)
                  ori          a5, s2, 946
                  lhu          a7, -181(sp)
                  lh           zero, -43(sp)
                  sltu         zero, s2, t1
                  lb           a5, 122(sp)
                  lh           a7, -97(sp) #end riscv_hazard_instr_stream_23
sub_1_33:         jal          s6, 2f
0:                c.j          15f
1:                c.j          18f
2:                jal          a2, 3f
3:                c.j          19f
4:                jal          ra, 20f
5:                c.j          14f
6:                jal          s3, 4b
7:                jal          ra, 22f
8:                jal          t1, 12f
9:                c.j          8b
10:               jal          s5, 9b
11:               c.j          21f
12:               jal          sp, 17f
13:               c.j          16f
14:               c.j          10b
15:               c.j          1b
16:               jal          gp, 5b
17:               jal          t1, 7b
18:               jal          ra, 13b
19:               jal          ra, 11b
20:               c.j          0b
21:               c.j          6b
22:               remw         s9, gp, s9
                  la           sp, region_1+419 #start riscv_load_store_hazard_instr_stream_4
                  lwu          s6, 765(sp)
                  addi         zero, a4, -1526
                  lbu          a0, 240(sp)
                  c.nop
                  lb           t1, 1262(sp)
                  xori         gp, s10, -545
                  lb           a7, 1480(sp)
                  lbu          a5, 707(sp)
                  c.nop
                  lb           t2, 754(sp)
                  addi         s1, s9, 1441
                  sb           zero, 754(sp)
                  sb           a1, 754(sp)
                  sltiu        a0, s7, 399
                  lhu          s0, 703(sp)
                  or           s11, a5, gp
                  lb           t6, 270(sp) #end riscv_load_store_hazard_instr_stream_4
sub_1_30:         jal          s6, 7f
0:                c.j          1f
1:                c.j          4f
2:                jal          a4, 5f
3:                c.j          0b
4:                c.j          9f
5:                jal          ra, 3b
6:                c.j          2b
7:                jal          t5, 15f
8:                jal          t1, 11f
9:                jal          ra, 14f
10:               jal          gp, 16f
11:               jal          t1, 13f
12:               jal          ra, 8b
13:               jal          ra, 6b
14:               c.j          10b
15:               c.j          12b
16:               add          s8, tp, s0
                  la           a0, region_1+1795 #start riscv_hazard_instr_stream_20
                  .4byte 0x00100073 # ebreak
                  csrrci       t4, 0x340, 0
                  lbu          t6, 52(a0)
                  lhu          t6, 5(a0)
                  sb           a4, -58(a0)
                  lbu          t4, -37(a0)
                  sw           a4, 113(a0)
                  csrrw        a4, 0x340, s3
                  divuw        s10, t4, s3
                  slliw        s3, s10, 16
                  sub          s10, t4, a4
                  remu         t4, a4, s3
                  lhu          t6, 113(a0)
                  ori          a4, s10, -974
                  lbu          a4, -182(a0)
                  csrrwi       t4, 0x340, 21
                  mul          s3, t1, t4
                  sb           t4, -32(a0)
                  lwu          a4, 45(a0)
                  srli         t1, s3, 54
                  ld           a4, 13(a0)
                  lw           s10, 33(a0)
                  sb           t6, -116(a0)
                  mulh         s10, s3, s10
                  lbu          t4, -90(a0)
                  sb           t1, 55(a0)
                  sb           t6, -76(a0)
                  lwu          a4, 77(a0)
                  sb           s10, -30(a0)
                  sb           a4, -80(a0)
                  lh           a4, 9(a0)
                  lh           t6, 59(a0)
                  sb           t4, -119(a0)
                  mulhsu       s3, a4, s3
                  remu         s3, t4, a4
                  lbu          t1, 36(a0)
                  sb           s3, -234(a0)
                  lb           s10, -110(a0)
                  lb           t6, -78(a0)
                  lbu          t1, 97(a0)
                  lb           s3, -244(a0)
                  nop
                  lw           t1, 5(a0)
                  addw         t4, a4, s3
                  lh           s10, -39(a0) #end riscv_hazard_instr_stream_20
sub_1_42:         jal          s6, 7f
0:                c.j          15f
1:                c.j          0b
2:                jal          t1, 5f
3:                jal          a5, 11f
4:                jal          ra, 14f
5:                c.j          1b
6:                jal          a1, 8f
7:                jal          tp, 6b
8:                c.j          10f
9:                c.j          2b
10:               jal          ra, 16f
11:               c.j          13f
12:               c.j          17f
13:               jal          tp, 4b
14:               c.j          9b
15:               jal          t1, 12b
16:               c.j          3b
17:               remu         a1, t5, s0
                  la           a4, region_0+591 #start riscv_load_store_rand_instr_stream_1
                  c.mv         tp, s2
                  srai         s0, s8, 4
                  add          tp, s0, a7
                  mulh         t5, t4, s5
                  addw         s2, s8, s2
                  lb           sp, -188(a4)
                  srlw         a5, a6, s4
                  lbu          a0, 101(a4)
                  csrrc        s3, 0x340, t2
                  lb           s5, -84(a4)
                  lui          s10, 418714
                  remu         a2, s10, gp
                  csrrc        t2, 0x340, a5
                  add          a5, t4, s1
                  sltu         gp, a7, s1
                  and          s2, ra, t3
                  lb           a6, -188(a4)
                  lhu          s9, 195(a4)
                  sh           t3, 251(a4)
                  lhu          s9, -225(a4)
                  lbu          t2, 182(a4)
                  c.sub        a2, a5
                  srliw        a5, t5, 7
                  .4byte 0x00100073 # ebreak
                  c.lui        s3, 31
                  c.add        a5, t5
                  slt          t1, s4, s0
                  c.and        s1, s1
                  lb           s3, -63(a4)
                  sraiw        s3, a4, 14
                  sb           a4, 228(a4)
                  lb           a0, 177(a4)
                  sraiw        s8, s1, 16
                  sb           s6, 244(a4) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+1966 #start riscv_load_store_rand_instr_stream_23
                  rem          t4, s8, a7
                  srai         a4, zero, 60
                  sltu         a1, t4, t5
                  xori         t2, t5, -792
                  lhu          gp, -16(sp)
                  lb           a3, -11(sp)
                  sw           s10, 2(sp)
                  c.addw       a4, s0
                  sd           a1, 2(sp)
                  sb           s1, 2(sp)
                  sh           gp, 2(sp)
                  c.nop
                  sll          a1, s0, a1
                  sb           s11, 3(sp)
                  lb           s2, -5(sp)
                  csrrwi       t5, 0x340, 4
                  lbu          a6, 11(sp)
                  slliw        s10, s1, 17
                  lb           s5, -4(sp)
                  fence
                  srli         t5, t1, 25
                  sb           s3, -3(sp)
                  divw         t4, t0, a3
                  lhu          s6, -16(sp)
                  addi         s0, s0, -1979
                  sb           a4, -16(sp)
                  ld           a6, 2(sp)
                  div          s8, s4, s7
                  c.or         a4, a5
                  xori         a2, s8, 1526
                  c.li         t6, -1
                  sb           sp, -1(sp)
                  c.lui        tp, 25
                  remu         tp, t1, tp
                  sw           ra, -6(sp)
                  add          s6, t5, s3
                  csrrs        zero, 0x340, t6
                  add          a5, a4, sp
                  sb           s11, -1(sp)
                  lh           s3, 10(sp)
                  addw         t4, t5, t4
                  subw         gp, gp, a4
                  sw           s2, -14(sp)
                  lhu          a5, -12(sp) #end riscv_load_store_rand_instr_stream_23
                  la           tp, region_0+1101 #start riscv_load_store_hazard_instr_stream_11
                  lhu          t6, -163(tp)
                  lw           s8, 51(tp)
                  sw           t3, -29(tp)
                  sb           a4, 106(tp)
                  sb           s1, 106(tp)
                  c.or         a1, a5
                  sb           t0, 106(tp)
                  lbu          a3, 106(tp)
                  lb           s3, -52(tp)
                  lhu          s5, 7(tp)
                  lb           s8, -142(tp)
                  lbu          sp, 41(tp)
                  lb           t3, -159(tp) #end riscv_load_store_hazard_instr_stream_11
                  la           t3, region_0+1539 #start load_store_instr_stream_1
                  la           tp, region_1+1544 #start load_store_instr_stream_0
                  lb           a1, 247(t3)
                  sh           a2, 63(t3)
                  lb           t5, 126(t3)
                  sb           t3, -79(tp)
                  sb           a0, 183(t3)
                  lbu          zero, 185(tp)
                  sb           ra, -78(t3)
                  lb           sp, -223(tp)
                  lhu          a1, 187(t3)
                  lhu          gp, -18(tp)
                  lb           a5, 135(tp)
                  lb           a1, 15(t3)
                  sb           s9, 218(tp)
                  lbu          t6, -254(t3) #end load_store_instr_stream_1
                  sb           s5, 51(tp) #end load_store_instr_stream_0
                  la           t1, region_0+323 #start riscv_load_store_hazard_instr_stream_0
                  sb           a5, -177(t1)
                  lb           a3, 81(t1)
                  subw         s9, a3, a0
                  nop
                  lbu          a2, -80(t1)
                  sb           s1, 180(t1)
                  sd           s11, 69(t1)
                  sb           s6, 170(t1)
                  sb           tp, 139(t1)
                  c.sub        s1, a1
                  lb           zero, -72(t1)
                  lbu          sp, -72(t1)
                  lhu          sp, -57(t1)
                  lb           a5, -138(t1)
                  lwu          s3, 45(t1)
                  sd           s7, 45(t1)
                  lbu          a4, -190(t1)
                  lb           s3, -136(t1)
                  lbu          t2, 59(t1)
                  ori          a2, t4, 1216
                  c.subw       a3, s1
                  lh           t5, 59(t1)
                  lbu          a6, 185(t1)
                  lb           s5, -223(t1)
                  rem          s2, s8, s1
                  sw           s0, 45(t1) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+982 #start riscv_load_store_hazard_instr_stream_23
                  c.srai       a0, 17
                  lbu          s8, -810(sp)
                  sb           t5, -810(sp)
                  lw           tp, -810(sp)
                  auipc        a3, 849378
                  lb           s10, 417(sp)
                  sb           s10, 417(sp)
                  csrrs        t5, 0x340, a4
                  sb           s1, 417(sp)
                  and          t1, t6, s7
                  lb           s2, 417(sp)
                  lbu          t3, 417(sp)
                  lbu          a4, 417(sp)
                  lbu          a4, 417(sp)
                  sb           s4, 417(sp)
                  lhu          t1, 774(sp)
                  sb           a3, 774(sp)
                  sh           t2, 116(sp)
                  ori          zero, t3, 1966
                  sb           s9, 116(sp)
                  lb           s8, 116(sp)
                  c.sub        s0, a2
                  sh           t5, 116(sp)
                  lbu          s2, 116(sp)
                  sb           a3, -767(sp)
                  lbu          a1, 7(sp) #end riscv_load_store_hazard_instr_stream_23
                  la           ra, region_1+1440 #start riscv_load_store_hazard_instr_stream_15
                  srl          t3, s3, a5
                  sb           ra, 146(ra)
                  lb           a2, 139(ra)
                  lbu          a0, 139(ra)
                  lbu          t2, 139(ra)
                  lbu          t5, -75(ra)
                  lhu          tp, -114(ra)
                  lhu          a2, -114(ra)
                  csrrsi       a0, 0x340, 0
                  lhu          t1, 118(ra)
                  sb           t0, -99(ra)
                  lw           a3, -152(ra)
                  c.addw       a2, s0
                  lbu          zero, -152(ra) #end riscv_load_store_hazard_instr_stream_15
                  addi         s1, zero, 3 #init loop 0 counter
                  srli         t3, t0, 45
                  nop
                  slli         a5, ra, 41
                  c.srai       a2, 9
                  divuw        gp, s8, zero
                  csrrci       tp, 0x340, 12
                  c.srli       a5, 27
                  csrrw        a0, 0x340, s7
                  divuw        a7, s9, s10
                  c.addw       a4, a2
                  addi         t6, zero, -15 #init loop 0 limit
                  xor          t3, s2, sp
                  c.andi       s0, 7
sub_1_98_0_t:     mulhsu       a7, s4, s10
                  addi         s1, s1, -6 #update loop 0 counter
                  remuw        t3, gp, t2
                  mulhsu       t1, s10, s4
                  bge          s1, t6, sub_1_98_0_t #branch for loop 0
                  slt          s8, a3, a0
                  la           s0, region_0+1330 #start load_store_instr_stream_1
                  lbu          a4, 10(s0)
                  la           sp, region_1+882 #start load_store_instr_stream_0
                  sb           a6, 696(sp)
                  sb           t5, -5(s0)
                  lh           s2, 8(s0)
                  lb           gp, 356(sp)
                  sh           s8, -8(s0)
                  lb           a1, -55(sp)
                  lbu          gp, 5(s0)
                  lbu          a1, 866(sp)
                  lbu          s2, 13(s0)
                  lbu          gp, 199(sp)
                  lbu          zero, -15(s0) #end load_store_instr_stream_1
                  sb           gp, -343(sp) #end load_store_instr_stream_0
                  la           t5, region_0+1410 #start load_store_instr_stream_0
                  lb           t2, 27(t5)
                  lbu          zero, 19(t5)
                  la           s3, region_1+309 #start load_store_instr_stream_1
                  sb           s1, -64(t5)
                  sb           s1, 49(t5)
                  lbu          tp, 16(s3)
                  sw           gp, -1(s3)
                  lbu          s10, -32(t5)
                  sb           s10, -9(s3)
                  sw           t1, 3(s3)
                  sb           a6, 1(t5)
                  lbu          a6, 2(s3)
                  sd           a6, -13(s3)
                  lb           s1, -55(t5)
                  lb           s11, 9(s3) #end load_store_instr_stream_1
                  lb           tp, 30(t5)
                  sb           s3, -38(t5) #end load_store_instr_stream_0
                  la           sp, region_0+625 #start riscv_load_store_rand_instr_stream_8
                  srlw         t4, s2, zero
                  addiw        a7, a2, 909
                  csrrci       s2, 0x340, 0
                  sw           a2, -1(sp)
                  sb           a3, 7(sp)
                  sh           a7, 5(sp)
                  lbu          a6, 8(sp)
                  xori         t6, t3, -1030
                  lb           a1, -4(sp)
                  lb           a4, -5(sp)
                  c.subw       a4, a5
                  srli         a3, t6, 48
                  c.addi       a2, -1
                  lbu          ra, 7(sp)
                  lb           a1, 1(sp)
                  lh           zero, 7(sp)
                  mulhu        t5, s6, a7
                  .4byte 0x00100073 # ebreak
                  lh           gp, -13(sp)
                  c.li         a6, 2
                  xori         s1, s1, -1077
                  lh           s0, -15(sp)
                  csrrs        s0, 0x340, zero
                  sb           a5, -8(sp)
                  lbu          a2, -6(sp)
                  lb           a1, -11(sp)
                  c.addi       s10, 25
                  c.lui        s10, 23
                  lbu          s5, 4(sp)
                  sw           ra, -9(sp)
                  sltiu        zero, s6, 1302
                  c.li         tp, 14
                  c.subw       s0, a4
                  lb           zero, 1(sp)
                  fence.i
                  lb           tp, -12(sp)
                  c.xor        a1, s1
                  lb           s0, 8(sp)
                  sb           s0, -10(sp)
                  ld           a7, -1(sp)
                  lw           s0, 7(sp)
                  lhu          s6, 13(sp)
                  lbu          a6, 15(sp)
                  lb           t3, -13(sp)
                  lhu          a2, -5(sp)
                  sh           a7, -13(sp) #end riscv_load_store_rand_instr_stream_8
                  la           s10, region_0+585 #start riscv_hazard_instr_stream_18
                  sh           a4, 757(s10)
                  lhu          s2, 1267(s10)
                  lb           s5, -536(s10)
                  lb           a4, 94(s10)
                  lb           t6, -194(s10)
                  xor          a4, s9, a4
                  c.add        t6, s2
                  sra          a4, s9, s9
                  xori         s9, t6, -1351
                  srliw        t6, s2, 29
                  mulhsu       a4, a4, s5
                  sd           s5, 455(s10)
                  slliw        s5, s9, 11
                  sltiu        s5, t6, -1932
                  sb           s9, 1226(s10)
                  sb           s9, 1018(s10)
                  c.add        t6, t6
                  sb           s9, 559(s10)
                  lwu          s5, -281(s10)
                  lw           a4, 435(s10)
                  .4byte 0x00100073 # ebreak
                  sh           t6, -415(s10)
                  lbu          s9, -160(s10)
                  sb           t6, -529(s10)
                  lh           t6, -425(s10) #end riscv_hazard_instr_stream_18
                  la           a7, region_0+641 #start riscv_hazard_instr_stream_22
                  slt          s1, t4, t4
                  lbu          ra, 52(a7)
                  add          a6, a6, s10
                  auipc        a2, 944676
                  rem          ra, s10, a6
                  csrrci       t4, 0x340, 12
                  lwu          a2, -33(a7)
                  slli         a6, s10, 37
                  c.lui        a2, 15
                  c.nop
                  slliw        s1, t4, 11
                  lbu          s10, 14(a7)
                  c.ebreak;c.nop;
                  lb           a2, -23(a7)
                  mul          s1, s1, a2
                  div          a6, a6, s1
                  slli         s10, t4, 17
                  lh           s10, -29(a7)
                  sh           t4, 7(a7)
                  slt          a6, s1, s1
                  subw         s10, s1, t4
                  lb           t4, -6(a7)
                  or           a2, ra, s10
                  and          t4, ra, s1
                  sh           s1, 5(a7)
                  divu         a2, s1, t4
                  csrrs        s1, 0x340, ra
                  srai         a6, t4, 39
                  addw         ra, a6, a2
                  sub          a2, ra, a6
                  lhu          ra, 49(a7)
                  rem          ra, t4, t4
                  addw         ra, a6, s1
                  sh           a2, -51(a7)
                  lb           t4, 53(a7)
                  sb           ra, -15(a7) #end riscv_hazard_instr_stream_22
                  la           s0, region_1+1072 #start load_store_instr_stream_4
                  la           a6, region_1+264 #start load_store_instr_stream_0
                  la           a5, region_1+515 #start load_store_instr_stream_2
                  la           t5, region_1+936 #start load_store_instr_stream_3
                  sh           s6, 13(a5)
                  sb           sp, 3(a6)
                  lb           s5, 4(s0)
                  sb           s6, -14(a5)
                  la           a3, region_1+779 #start load_store_instr_stream_1
                  lb           a4, 5(a3)
                  lhu          t4, 7(a5)
                  sh           s7, 0(s0)
                  lhu          t3, 2(a6)
                  lh           s1, -28(t5)
                  lbu          s3, -2(a3)
                  lw           s1, 12(t5)
                  lb           t2, 9(s0)
                  lbu          s11, 4(a3)
                  lhu          a2, -64(t5)
                  lb           s8, 11(a3)
                  lb           t4, 7(t5)
                  lb           gp, -14(a5)
                  lw           s8, 16(a6)
                  lb           t4, 5(a6)
                  lbu          s6, 0(a5)
                  lb           s5, 2(a3)
                  lh           t4, 7(a3)
                  sb           s9, -12(a5)
                  lb           s9, -42(t5)
                  lb           t4, 6(a5)
                  lbu          a4, -11(a6)
                  lbu          t2, -9(t5)
                  lwu          s9, 13(a3) #end load_store_instr_stream_1
                  lb           a4, -3(s0)
                  sw           t5, 8(s0)
                  lw           s11, 13(a5)
                  lbu          gp, -1(s0) #end load_store_instr_stream_4
                  lb           s10, -41(t5) #end load_store_instr_stream_3
                  lb           t6, -13(a5) #end load_store_instr_stream_2
                  lb           s11, 3(a6) #end load_store_instr_stream_0
                  la           sp, region_1+1522 #start riscv_load_store_rand_instr_stream_12
                  lbu          a7, -17(sp)
                  sll          a2, tp, s8
                  lb           s9, -56(sp)
                  c.addi       a3, -1
                  sb           tp, -223(sp)
                  lbu          s1, 224(sp)
                  sh           t4, 176(sp)
                  csrrsi       t2, 0x340, 0
                  c.mv         t1, s9
                  c.addiw      t5, -1
                  lbu          t2, 239(sp)
                  mulhsu       ra, a4, a2
                  and          a7, t3, t1
                  c.addi       t1, -1
                  lbu          t4, -41(sp)
                  sraiw        gp, sp, 23
                  c.xor        a2, a4
                  mulhu        a0, s6, s11
                  sw           t3, -134(sp)
                  divu         a3, s11, s6
                  csrrci       ra, 0x340, 0
                  lui          t2, 677597
                  c.slli       t5, 9
                  fence.i
                  c.nop
                  sb           t3, 208(sp)
                  c.add        s1, s3
                  sb           ra, -150(sp)
                  lhu          s11, 232(sp)
                  subw         t6, t2, a1
                  sb           tp, -185(sp)
                  mulhsu       s5, s11, t2
                  lbu          s10, -60(sp)
                  c.addi       a0, -1
                  lh           a5, -6(sp)
                  c.li         tp, 27
                  sh           a2, -188(sp)
                  sb           zero, 193(sp)
                  lbu          gp, 100(sp)
                  lhu          t3, 132(sp)
                  lbu          s3, 28(sp)
                  c.add        a1, a0
                  ld           ra, 118(sp)
                  mul          tp, t1, s1
                  rem          gp, s3, s8
                  mulhsu       gp, s8, t0
                  sb           t1, -109(sp)
                  lbu          t3, -57(sp)
                  sw           t2, 110(sp)
                  csrrsi       s6, 0x340, 18
                  divu         a7, s4, ra
                  lbu          t4, 11(sp)
                  sb           s10, -59(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_1+538 #start riscv_load_store_hazard_instr_stream_21
                  sw           a2, -22(sp)
                  lbu          t4, 119(sp)
                  lb           tp, 119(sp)
                  lbu          s5, 208(sp)
                  srl          t4, t1, s9
                  sltu         s0, s0, ra
                  c.lui        s10, 25
                  srli         a6, a5, 14
                  fence.i
                  lbu          s6, -259(sp)
                  lw           s0, 26(sp)
                  lbu          t4, 26(sp)
                  lb           a5, 551(sp)
                  sb           a5, 1208(sp)
                  lh           gp, -260(sp) #end riscv_load_store_hazard_instr_stream_21
                  addi         a5, zero, -6 #init loop 1 counter
                  addi         t5, zero, -10 #init loop 1 limit
sub_1_107_1_t:    remuw        tp, t5, tp
                  addi         a5, a5, -4 #update loop 1 counter
                  sra          s3, s10, a5
                  c.andi       a3, -1
                  addi         a4, zero, -5 #init loop 0 counter
                  ori          t4, s6, 264
                  addi         zero, zero, 0 #init loop 0 limit
sub_1_107_0_t:    slti         s10, s8, -821
                  c.lui        a1, 18
                  addi         a4, a4, 5 #update loop 0 counter
                  c.beqz       a4, sub_1_107_0_t #branch for loop 0
                  bne          a5, t5, sub_1_107_1_t #branch for loop 1
                  c.xor        s1, s1
                  la           sp, region_1+1747 #start riscv_hazard_instr_stream_19
                  lh           a5, 11(sp)
                  divuw        a7, s11, s5
                  csrrci       s5, 0x340, 0
                  remu         s5, a1, a7
                  lb           a7, -2(sp)
                  c.and        a5, a1
                  slli         a7, a1, 31
                  or           s5, a1, a7
                  lbu          t6, -8(sp)
                  srlw         s5, t6, a5
                  fence
                  c.sub        a5, a1
                  slli         t6, a7, 0
                  andi         a5, s5, -1695
                  lb           a5, -2(sp)
                  c.andi       a5, -1
                  c.slli       s5, 18
                  rem          a5, t6, a5
                  c.addw       a1, a1
                  lbu          t6, -2(sp)
                  xori         a5, t6, 1128
                  lbu          a5, 3(sp)
                  c.addiw      s11, -1
                  remu         s11, s5, a5
                  remu         a1, t6, t6
                  lbu          a1, -14(sp)
                  fence
                  sb           a5, -7(sp)
                  c.subw       a1, a1
                  sllw         a5, s5, t6
                  remw         a5, a5, s11
                  csrrc        s5, 0x340, s5
                  sb           a5, 12(sp)
                  lbu          t6, 0(sp) #end riscv_hazard_instr_stream_19
                  la           s1, region_1+1062 #start load_store_instr_stream_0
                  lb           t2, 59(s1)
                  la           a2, region_0+218 #start load_store_instr_stream_1
                  lh           s2, 8(s1)
                  lb           s6, 9(s1)
                  lhu          tp, 64(s1)
                  lh           t6, 6(a2)
                  sh           t5, -62(s1)
                  lb           zero, -20(s1)
                  lhu          t3, 16(a2)
                  lbu          s6, 5(a2)
                  sb           t0, 49(s1)
                  sb           t4, 11(a2)
                  lbu          ra, -19(s1)
                  lb           s6, 13(a2) #end load_store_instr_stream_1
                  sb           sp, 26(s1) #end load_store_instr_stream_0
                  la           t2, region_0+1367 #start riscv_load_store_rand_instr_stream_21
                  nop
                  lbu          zero, -168(t2)
                  sllw         a7, t3, s4
                  csrrw        a0, 0x340, t3
                  lbu          tp, -36(t2)
                  sb           s5, 234(t2)
                  srliw        gp, s11, 28
                  mulhsu       t1, a0, s7
                  lb           a6, 68(t2)
                  c.srli       a5, 7
                  sb           t3, -240(t2)
                  c.xor        s0, a1
                  sllw         s0, a4, a0
                  mulhu        s0, s0, s8
                  sb           a3, -3(t2)
                  c.andi       s0, 10
                  sraw         a6, a6, tp
                  c.add        a3, s0
                  csrrs        s2, 0x340, sp
                  remw         s0, s0, s7
                  c.mv         s11, a2
                  divw         s5, s7, a3
                  ld           s8, 17(t2)
                  lbu          t3, 180(t2)
                  lb           t6, -245(t2)
                  csrrc        t4, 0x340, t6
                  c.andi       a2, -1
                  lbu          a3, -58(t2)
                  c.xor        a3, s1
                  lbu          t5, 12(t2)
                  or           a0, t1, s10
                  sb           a7, 152(t2)
                  sb           a5, 55(t2)
                  c.and        a2, a1
                  lh           zero, 49(t2)
                  lbu          a3, 45(t2)
                  csrrc        t1, 0x340, a1
                  c.li         a3, -1
                  lb           s10, -54(t2)
                  sll          zero, s8, tp
                  lb           s0, -101(t2)
                  c.add        a3, a0
                  and          s1, s1, a4
                  c.add        a7, t4
                  sraiw        a3, a6, 22
                  lb           zero, -200(t2)
                  lb           tp, 120(t2)
                  c.addiw      t6, -1
                  lh           t4, 115(t2) #end riscv_load_store_rand_instr_stream_21
                  la           s2, region_1+1316 #start riscv_load_store_rand_instr_stream_14
                  lh           t5, 6(s2)
                  c.ebreak;c.nop;
                  lbu          sp, 5(s2)
                  sb           t0, -5(s2)
                  lhu          a4, -14(s2)
                  sra          ra, t5, t5
                  c.xor        a3, a5
                  srl          s3, s0, s7
                  sb           s4, -14(s2)
                  sltiu        a3, t5, -557
                  lb           s11, 2(s2)
                  addiw        ra, tp, -2020
                  addw         a0, a1, gp
                  add          s0, a0, s3
                  lhu          gp, -8(s2)
                  sltu         a7, a5, zero
                  sw           s4, -16(s2)
                  ld           s8, 4(s2)
                  sh           a0, -8(s2)
                  c.slli       a6, 1
                  .4byte 0x00100073 # ebreak
                  c.li         a0, -1
                  lb           a1, -3(s2)
                  sb           tp, 0(s2)
                  mulh         a1, s10, a7
                  lb           t5, -11(s2)
                  lb           a7, -4(s2)
                  lh           t2, 16(s2)
                  c.sub        a4, a1
                  sllw         s6, tp, zero
                  slli         t6, a2, 35
                  sub          t2, zero, t4
                  srlw         t2, s6, s0
                  auipc        a6, 214197
                  sb           t1, 2(s2)
                  sltu         ra, s10, tp
                  c.li         a3, 24
                  c.addi       a3, 6
                  mul          a0, t5, s8
                  srl          a2, zero, s9
                  .4byte 0x00100073 # ebreak
                  sh           s8, -14(s2)
                  ori          ra, tp, -1568
                  srli         s3, s8, 57
                  mul          sp, s9, a6
                  lbu          s11, -13(s2)
                  sraiw        s9, zero, 29
                  lbu          t3, -2(s2)
                  addi         a2, t1, 1741
                  lbu          s6, 15(s2) #end riscv_load_store_rand_instr_stream_14
sub_1_26:         jal          s6, 5f
0:                c.j          6f
1:                c.j          21f
2:                jal          sp, 11f
3:                jal          t1, 14f
4:                c.j          3b
5:                c.j          20f
6:                jal          ra, 13f
7:                c.j          15f
8:                jal          ra, 9f
9:                c.j          1b
10:               jal          tp, 0b
11:               jal          sp, 10b
12:               jal          ra, 17f
13:               jal          gp, 7b
14:               c.j          19f
15:               c.j          8b
16:               c.j          2b
17:               c.j          16b
18:               jal          t1, 12b
19:               c.j          18b
20:               c.j          4b
21:               div          sp, s11, s5
                  la           a5, region_1+868 #start load_store_instr_stream_0
                  lw           s2, -12(a5)
                  la           a4, region_1+1120 #start load_store_instr_stream_1
                  la           tp, region_1+625 #start load_store_instr_stream_2
                  la           s5, region_1+1451 #start load_store_instr_stream_4
                  lb           t6, -3(a5)
                  sb           gp, -1(a4)
                  sb           a1, -13(a4)
                  lb           s8, 380(s5)
                  sb           gp, 1184(tp)
                  lb           s6, -3(a4)
                  sb           s9, 247(s5)
                  sh           s1, -12(a4)
                  la           a1, region_1+47 #start load_store_instr_stream_3
                  sh           s2, -10(a5)
                  lb           s3, -1237(s5)
                  lh           s3, 14(a4)
                  lbu          s9, -1268(s5)
                  lb           t1, 3(a1)
                  lb           gp, -434(s5)
                  lh           a3, 10(a4)
                  c.sw         a1, 16(a5)
                  lbu          a3, -559(s5)
                  lb           sp, -3(a5)
                  lbu          s3, 7(a5)
                  lb           s1, 44(a1)
                  lhu          s3, 31(a1)
                  lbu          t2, -517(tp)
                  sb           a7, 584(tp)
                  lh           gp, 29(a1)
                  sh           a7, 10(a5)
                  lh           t3, 203(s5)
                  lb           s8, -10(a4)
                  sh           t3, 53(a1)
                  lb           a0, -592(tp)
                  sh           t5, 12(a4)
                  lbu          s6, 5(a4) #end load_store_instr_stream_1
                  sb           s2, 1202(tp) #end load_store_instr_stream_2
                  sb           t3, -1232(s5)
                  lbu          a0, -28(a1)
                  lb           s9, 42(a1)
                  lb           a2, 7(a1)
                  lb           s3, -28(a1) #end load_store_instr_stream_3
                  lbu          t3, 71(s5) #end load_store_instr_stream_4
                  lb           s10, 10(a5) #end load_store_instr_stream_0
                  la           s11, region_1+1845 #start load_store_instr_stream_1
                  la           a2, region_0+571 #start load_store_instr_stream_0
                  sb           t2, 67(s11)
                  sb           s8, 66(a2)
                  lbu          s8, 18(s11)
                  lb           t6, -129(a2)
                  lbu          a4, 93(a2)
                  sh           a1, 139(s11)
                  lbu          s5, -106(a2)
                  lbu          t5, -222(s11)
                  lh           s1, 25(a2)
                  lhu          a7, -29(s11)
                  sh           t5, -97(a2)
                  lbu          a3, -202(a2)
                  lb           s3, -10(a2)
                  lbu          s8, 58(s11)
                  lh           a0, 83(s11) #end load_store_instr_stream_1
                  sb           ra, 118(a2) #end load_store_instr_stream_0
sub_1_29:         jal          s6, 5f
0:                jal          t1, 1f
1:                c.j          16f
2:                jal          ra, 4f
3:                jal          ra, 10f
4:                c.j          15f
5:                c.j          13f
6:                jal          ra, 20f
7:                jal          a2, 8f
8:                jal          ra, 6b
9:                c.j          11f
10:               c.j          19f
11:               jal          t1, 18f
12:               c.j          0b
13:               jal          ra, 2b
14:               c.j          7b
15:               c.j          17f
16:               jal          t1, 14b
17:               jal          gp, 3b
18:               c.j          12b
19:               jal          t1, 9b
20:               divw         s11, t1, s1
                  la           s0, region_0+1480 #start riscv_load_store_hazard_instr_stream_18
                  lh           a3, -48(s0)
                  lwu          a2, -48(s0)
                  lh           s6, -48(s0)
                  lh           t3, -48(s0)
                  divw         s1, a7, t5
                  ld           t1, -48(s0)
                  lb           tp, -48(s0)
                  lhu          a4, -58(s0)
                  lbu          a4, 41(s0)
                  lh           s3, -44(s0)
                  lh           a5, -44(s0)
                  lbu          a1, 50(s0)
                  sb           s3, -17(s0)
                  lbu          gp, 31(s0)
                  sh           zero, -6(s0) #end riscv_load_store_hazard_instr_stream_18
sub_1_47:         jal          s6, 3f
0:                jal          ra, 1f
1:                jal          ra, 12f
2:                jal          ra, 25f
3:                jal          ra, 20f
4:                jal          t1, 21f
5:                c.j          4b
6:                jal          ra, 17f
7:                jal          sp, 27f
8:                c.j          15f
9:                c.j          6b
10:               c.j          22f
11:               c.j          26f
12:               jal          t1, 23f
13:               c.j          0b
14:               c.j          7b
15:               c.j          18f
16:               jal          ra, 11b
17:               c.j          2b
18:               c.j          14b
19:               jal          a2, 9b
20:               jal          ra, 5b
21:               c.j          24f
22:               jal          ra, 13b
23:               c.j          16b
24:               jal          ra, 10b
25:               jal          s10, 8b
26:               c.j          19b
27:               slli         a6, t1, 45
                  la           sp, region_1+1339 #start riscv_load_store_hazard_instr_stream_8
                  mulhsu       s11, s9, t2
                  sb           s5, -66(sp)
                  sb           t5, -716(sp)
                  addw         a6, s10, a5
                  subw         a1, tp, t1
                  slliw        tp, ra, 24
                  lbu          t2, -1082(sp)
                  ld           s8, 317(sp)
                  sb           s6, 476(sp)
                  sb           t3, 476(sp)
                  lb           a3, -294(sp)
                  lb           a4, -294(sp)
                  lbu          a3, -1220(sp)
                  lbu          t2, -804(sp)
                  lbu          s6, -567(sp)
                  lw           a7, -567(sp)
                  subw         a1, a1, s2
                  lw           t2, -1259(sp)
                  lb           a0, 399(sp)
                  lhu          s10, -323(sp)
                  xor          t2, t2, ra
                  sh           s5, -323(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           s10, region_1+1339 #start riscv_load_store_rand_instr_stream_0
                  sb           a4, -32(s10)
                  slt          ra, s8, a6
                  addw         s8, t6, s7
                  divu         t5, s11, s7
                  sb           t5, 56(s10)
                  c.lui        t6, 8
                  sh           s9, 15(s10)
                  lbu          a0, 56(s10)
                  lwu          zero, -3(s10)
                  c.ebreak;c.nop;
                  sll          s0, s8, t1
                  srl          tp, zero, sp
                  c.mv         s9, gp
                  csrrci       sp, 0x340, 10
                  lb           a5, 11(s10)
                  sltu         s1, s10, a6
                  subw         a7, a5, s2
                  lbu          s11, -60(s10)
                  mulw         s3, s11, s6
                  fence.i
                  c.nop
                  lbu          a1, -4(s10)
                  c.srai       a2, 13
                  lb           a3, -49(s10)
                  mulh         t6, s2, a4
                  divu         t4, s9, gp
                  srl          t6, s4, tp
                  c.nop
                  mulhsu       s8, a7, s5
                  lb           a6, 57(s10)
                  sw           tp, -55(s10)
                  c.slli       s1, 23
                  lbu          tp, -10(s10)
                  lb           a4, 24(s10)
                  auipc        a5, 681165
                  auipc        a2, 991093
                  addi         s3, tp, 704
                  sb           s2, -9(s10)
                  lbu          a5, -41(s10)
                  c.srai       s0, 29
                  lhu          a6, 51(s10)
                  ld           s3, -51(s10)
                  sb           t3, -54(s10)
                  sh           zero, 23(s10)
                  sraw         t1, t1, s11
                  lb           a0, 6(s10)
                  slli         tp, s11, 22
                  lb           t4, -34(s10)
                  fence.i
                  lw           a4, 21(s10)
                  lb           t5, -2(s10)
                  lbu          a4, 7(s10)
                  sb           a5, 46(s10)
                  lb           t3, -26(s10)
                  lbu          a1, 51(s10)
                  lb           s5, 48(s10) #end riscv_load_store_rand_instr_stream_0
sub_1_43:         jal          s6, 14f
0:                c.j          15f
1:                c.j          16f
2:                jal          ra, 18f
3:                jal          ra, 12f
4:                jal          tp, 9f
5:                jal          t1, 17f
6:                c.j          4b
7:                jal          t1, 11f
8:                c.j          10f
9:                c.j          7b
10:               jal          ra, 2b
11:               jal          t1, 3b
12:               jal          t1, 5b
13:               c.j          8b
14:               jal          ra, 6b
15:               jal          t1, 1b
16:               c.j          13b
17:               jal          ra, 0b
18:               c.ebreak;c.nop;
                  addi         a7, zero, -10 #init loop 0 counter
                  srli         t3, t2, 30
                  sllw         s0, a5, tp
                  addi         s5, zero, -19 #init loop 0 limit
                  c.addw       a1, a4
sub_1_97_0_t:     c.lui        t2, 30
                  addi         a7, a7, -9 #update loop 0 counter
                  csrrci       zero, 0x340, 18
                  csrrs        t3, 0x340, s6
                  sra          a3, s4, s7
                  c.srli       s0, 16
                  mul          s1, sp, s1
                  srai         s2, t3, 21
                  addi         t2, s9, -1631
                  bne          a7, s5, sub_1_97_0_t #branch for loop 0
                  divuw        a3, s11, a3
                  addi         s10, zero, -7 #init loop 1 counter
                  divu         a5, a5, zero
                  c.li         t4, 9
                  addi         a0, zero, -8 #init loop 1 limit
sub_1_104_1_t:    xor          t3, a4, s10
                  c.add        s3, s3
                  fence.i
                  srlw         tp, a3, sp
                  addi         s10, s10, -3 #update loop 1 counter
                  addi         a7, zero, 8 #init loop 0 counter
                  c.srai       s1, 10
                  srli         a5, t6, 8
                  addi         s2, zero, 5 #init loop 0 limit
sub_1_104_0_t:    c.subw       a3, a1
                  csrrsi       a4, 0x340, 0
                  addi         a7, a7, -3 #update loop 0 counter
                  c.nop
                  bgeu         a7, s2, sub_1_104_0_t #branch for loop 0
                  csrrc        s9, 0x340, s9
                  bge          s10, a0, sub_1_104_1_t #branch for loop 1
                  c.slli       a4, 3
                  la           t4, region_0+1576 #start riscv_hazard_instr_stream_15
                  lbu          t3, 10(t4)
                  sw           a3, 8(t4)
                  sb           gp, -1(t4)
                  addi         t6, gp, -1270
                  lh           t6, 14(t4)
                  sb           t3, 15(t4)
                  sraw         a3, t3, a0
                  auipc        t3, 612962
                  xor          a0, t6, t6
                  lbu          a5, -13(t4)
                  lbu          t3, -3(t4)
                  sb           t3, -1(t4)
                  andi         a3, t6, -1567
                  sw           t6, -16(t4)
                  c.addw       a0, a0
                  sb           a5, 13(t4)
                  lbu          gp, -3(t4)
                  sb           a3, -7(t4)
                  sb           t6, -6(t4)
                  lb           a0, -3(t4)
                  c.and        a5, a5
                  .4byte 0x00100073 # ebreak
                  c.nop
                  mulw         a5, gp, a3
                  csrrwi       a5, 0x340, 11
                  lbu          a3, 14(t4)
                  c.slli       a0, 10
                  divu         t6, a0, t6
                  sb           a0, 13(t4)
                  sb           a5, 4(t4)
                  csrrw        a5, 0x340, a3
                  csrrwi       a0, 0x340, 19
                  addw         a5, t3, gp
                  srl          gp, a0, t6
                  auipc        gp, 634668
                  lb           gp, 2(t4)
                  c.addi       t6, 30
                  subw         a3, t3, a3
                  sb           t3, -3(t4)
                  fence.i
                  lh           a0, 6(t4)
                  lw           a5, 4(t4)
                  lb           t3, 9(t4)
                  remw         a0, t6, a5
                  .4byte 0x00100073 # ebreak
                  mulhsu       a0, a5, a0
                  divw         gp, gp, t3
                  sb           a0, -2(t4)
                  sh           a3, -4(t4)
                  mulh         t3, t6, a3
                  csrrsi       a5, 0x340, 0
                  sw           t6, -4(t4)
                  csrrsi       a0, 0x340, 27
                  lhu          a5, 2(t4)
                  xori         a3, a3, 489
                  c.sub        a5, a0
                  sb           gp, 13(t4) #end riscv_hazard_instr_stream_15
                  la           sp, region_0+1440 #start riscv_load_store_rand_instr_stream_16
                  lb           a0, -199(sp)
                  lbu          a4, 145(sp)
                  lw           t5, -156(sp)
                  lbu          s6, -111(sp)
                  lbu          a3, -135(sp)
                  lhu          gp, 22(sp)
                  sltiu        a6, t1, -645
                  lbu          s6, -226(sp)
                  sb           s6, -105(sp)
                  lui          a5, 1028078
                  sh           t3, 190(sp)
                  sb           s11, -205(sp)
                  srli         t2, a3, 10
                  sb           s10, -143(sp)
                  lhu          a2, -154(sp)
                  lb           ra, 142(sp)
                  lb           s9, 11(sp)
                  lbu          s3, 213(sp)
                  add          s8, a3, t3
                  lw           ra, -20(sp)
                  c.subw       a0, a1
                  sb           sp, 245(sp)
                  lhu          a6, -86(sp)
                  sh           tp, -6(sp)
                  sb           t0, -67(sp)
                  c.sub        a1, a1
                  sb           s11, 196(sp)
                  sb           s8, -137(sp)
                  sb           sp, -193(sp)
                  divw         a0, s4, s8
                  or           a1, s8, s7
                  nop
                  srlw         gp, s11, ra
                  sb           t1, 167(sp) #end riscv_load_store_rand_instr_stream_16
                  la           s3, region_0+1428 #start load_store_instr_stream_1
                  sh           s8, -14(s3)
                  la           t2, region_1+383 #start load_store_instr_stream_0
                  lb           s0, 2(t2)
                  lb           t4, 16(t2)
                  lb           ra, 4(s3)
                  lb           s1, 11(s3)
                  lbu          a3, -11(t2)
                  lb           t6, 1(s3)
                  sb           t3, -16(t2)
                  lb           s9, -10(t2)
                  lbu          s5, -7(s3)
                  sb           t2, -16(t2)
                  lb           t6, -9(s3) #end load_store_instr_stream_1
                  sb           a5, 3(t2)
                  sb           t1, 10(t2) #end load_store_instr_stream_0
                  la           s2, region_1+1162 #start riscv_hazard_instr_stream_13
                  sh           s1, 60(s2)
                  divu         a6, s10, s10
                  sb           s9, 3(s2)
                  c.addi4spn   a5, sp, 864
                  srl          s10, a5, s10
                  sb           s9, 1(s2)
                  add          sp, s10, s10
                  slli         a6, s10, 40
                  sh           s9, 18(s2)
                  lbu          s9, 24(s2)
                  csrrw        sp, 0x340, a5
                  c.xor        a5, s1
                  csrrw        s10, 0x340, sp
                  sb           s10, -45(s2)
                  csrrsi       a6, 0x340, 3
                  divuw        s10, s1, a5
                  lwu          a5, -2(s2)
                  andi         sp, a5, 1933
                  mulw         a5, a6, sp
                  sra          s10, s1, a6
                  sll          sp, a6, sp
                  addiw        s9, s10, 714
                  lbu          a6, 2(s2)
                  sra          sp, s9, a6
                  sh           s1, 8(s2)
                  c.li         s1, 12
                  sll          s1, sp, a6
                  fence
                  sb           s1, 37(s2)
                  auipc        a5, 638952
                  c.addi       a5, -1
                  csrrc        sp, 0x340, s10
                  lh           a5, -4(s2)
                  lbu          a6, -59(s2)
                  addw         a6, a6, sp
                  addiw        s1, s9, 1855
                  sb           s1, 17(s2) #end riscv_hazard_instr_stream_13
                  la           t5, region_0+501 #start load_store_instr_stream_0
                  la           t2, region_0+1296 #start load_store_instr_stream_1
                  lb           tp, -155(t5)
                  lbu          a5, -214(t5)
                  sh           ra, -254(t2)
                  lb           a7, 71(t2)
                  sb           s7, 56(t5)
                  lb           a2, -141(t2)
                  lbu          s8, -221(t2)
                  lb           s10, 168(t2)
                  lbu          t6, -98(t5)
                  lbu          a0, 108(t5)
                  lb           s2, 162(t5)
                  sh           s6, -116(t2) #end load_store_instr_stream_1
                  lbu          a3, 143(t5) #end load_store_instr_stream_0
sub_1_31:         jal          s6, 11f
0:                jal          a6, 12f
1:                c.j          10f
2:                c.j          5f
3:                c.j          8f
4:                jal          ra, 7f
5:                jal          s9, 13f
6:                c.j          3b
7:                jal          t1, 1b
8:                jal          t1, 2b
9:                c.j          0b
10:               jal          t1, 14f
11:               jal          tp, 6b
12:               jal          t1, 4b
13:               jal          a3, 9b
14:               subw         a5, s9, s9
                  la           s5, region_1+118 #start load_store_instr_stream_3
                  la           t1, region_1+788 #start load_store_instr_stream_0
                  la           a5, region_1+1033 #start load_store_instr_stream_2
                  lhu          gp, -2(s5)
                  la           s9, region_1+43 #start load_store_instr_stream_1
                  lbu          a0, 137(t1)
                  la           sp, region_1+1589 #start load_store_instr_stream_4
                  sh           s8, -9(a5)
                  lbu          t3, -7(s5)
                  lbu          a6, 63(s9)
                  sb           s10, 3(s5)
                  lb           a3, -16(s9)
                  sb           a3, 35(sp)
                  lb           a6, 15(s5)
                  sb           ra, -160(sp)
                  sb           s10, -12(s5)
                  lb           s1, 192(sp)
                  lb           gp, 8(a5)
                  sb           a6, 0(s9)
                  sb           t0, -118(sp)
                  lb           a1, 242(t1)
                  lbu          t5, 10(s5) #end load_store_instr_stream_3
                  lh           t5, -13(a5)
                  lbu          a4, 19(s9)
                  lh           a1, -11(a5)
                  lb           s6, -28(s9)
                  lbu          t2, 12(sp)
                  lbu          s8, 10(t1)
                  lbu          s3, 40(sp)
                  sd           a4, 61(s9)
                  lb           s8, -247(t1)
                  sb           s4, 8(a5) #end load_store_instr_stream_2
                  sw           tp, 21(s9)
                  sb           t5, -36(s9)
                  lh           gp, -13(sp) #end load_store_instr_stream_4
                  lw           s2, -31(s9) #end load_store_instr_stream_1
                  sb           ra, 67(t1) #end load_store_instr_stream_0
                  addi         s6, zero, -1 #init loop 1 counter
                  addi         s0, zero, 6 #init loop 1 limit
sub_1_111_1_t:    c.and        a2, s0
                  addi         s6, s6, 3 #update loop 1 counter
                  addi         a1, zero, 9 #init loop 0 counter
                  addi         tp, zero, 0 #init loop 0 limit
sub_1_111_0_t:    xori         s11, zero, 73
                  addi         a1, a1, -2 #update loop 0 counter
                  bge          a1, tp, sub_1_111_0_t #branch for loop 0
                  blt          s6, s0, sub_1_111_1_t #branch for loop 1
                  mulhu        s11, s6, s3
                  la           t1, region_0+1219 #start riscv_load_store_hazard_instr_stream_2
                  auipc        a6, 148089
                  lbu          t3, 466(t1)
                  lbu          a2, 466(t1)
                  lh           s6, 391(t1)
                  c.ebreak;c.nop;
                  sb           gp, 391(t1)
                  sh           t5, 391(t1)
                  lb           tp, 391(t1)
                  lb           a3, 391(t1)
                  lh           s11, 119(t1)
                  lb           s6, 119(t1)
                  divw         a5, a7, sp
                  csrrci       a3, 0x340, 30
                  lbu          zero, 15(t1)
                  sd           a3, -907(t1)
                  sw           a2, 485(t1)
                  lhu          s0, 485(t1)
                  xor          s6, t5, t3
                  slti         t4, a2, -634
                  lh           s5, 485(t1) #end riscv_load_store_hazard_instr_stream_2
                  addi         t2, zero, 10 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  addi         a4, zero, 17 #init loop 0 limit
sub_1_110_0_t:    c.nop
                  addi         t2, t2, 1 #update loop 0 counter
                  blt          t2, a4, sub_1_110_0_t #branch for loop 0
                  fence
                  la           a5, region_0+767 #start load_store_instr_stream_1
                  la           a7, region_1+673 #start load_store_instr_stream_0
                  lb           a4, 460(a7)
                  lbu          s9, -376(a7)
                  lw           t5, 25(a5)
                  lb           s11, 66(a5)
                  lbu          t5, 968(a7)
                  lbu          s8, -613(a7)
                  sb           s5, 234(a5)
                  sb           a4, 805(a7)
                  sh           t5, 201(a5)
                  lwu          s8, -103(a5) #end load_store_instr_stream_1
                  ld           t4, 1159(a7) #end load_store_instr_stream_0
                  la           a1, region_1+962 #start load_store_instr_stream_1
                  la           s10, region_1+871 #start load_store_instr_stream_3
                  lbu          t5, 35(a1)
                  lw           tp, 13(s10)
                  lb           a3, -15(s10)
                  lbu          a4, -2(s10)
                  la           t4, region_1+366 #start load_store_instr_stream_0
                  sw           s2, -38(a1)
                  sb           s9, -85(a1)
                  la           a6, region_1+1901 #start load_store_instr_stream_2
                  lbu          s11, -49(t4)
                  la           s3, region_1+1594 #start load_store_instr_stream_4
                  sb           a3, 5(s10)
                  sw           a0, 66(a1)
                  lbu          t6, 13(s10)
                  lhu          t2, -676(s3)
                  sb           s9, -111(a6)
                  sb           a4, 11(s10)
                  lb           t1, -589(s3)
                  sh           t4, -203(a6)
                  sb           s4, 5(s10)
                  sb           tp, 62(s3)
                  sb           s1, -154(a6)
                  lb           ra, 0(s10)
                  lbu          s2, 206(a1)
                  lb           s1, 12(s10)
                  lb           sp, 240(t4)
                  lbu          a3, -127(t4)
                  lbu          s8, -97(t4)
                  lbu          tp, -14(a6)
                  lbu          s8, 57(t4)
                  lbu          s6, -305(s3)
                  sd           s11, 22(a1)
                  lhu          t6, -104(a1) #end load_store_instr_stream_1
                  lb           a7, -165(s3)
                  lbu          a0, 1(s10) #end load_store_instr_stream_3
                  lb           s0, -1156(s3)
                  sb           t0, 26(a6) #end load_store_instr_stream_2
                  lb           gp, -925(s3) #end load_store_instr_stream_4
                  lbu          gp, -255(t4) #end load_store_instr_stream_0
                  la           ra, region_0+1263 #start riscv_load_store_hazard_instr_stream_22
                  sb           s11, 49(ra)
                  mul          t5, s7, s5
                  sh           s8, 49(ra)
                  lb           s0, -186(ra)
                  lb           s10, -186(ra)
                  lbu          zero, -186(ra)
                  lbu          gp, -96(ra)
                  srliw        s0, a4, 2
                  lbu          gp, 51(ra)
                  lw           t4, -175(ra)
                  lh           t3, 177(ra)
                  lw           a2, 177(ra)
                  lh           a2, -209(ra) #end riscv_load_store_hazard_instr_stream_22
                  la           s11, region_0+645 #start load_store_instr_stream_1
                  sh           s6, -415(s11)
                  la           t4, region_1+692 #start load_store_instr_stream_0
                  lbu          a1, 492(s11)
                  lbu          s1, -49(t4)
                  lb           s0, 588(s11)
                  lh           a0, -121(s11)
                  lhu          s3, 154(t4)
                  sb           a1, -256(t4)
                  lb           t3, -247(t4)
                  lbu          a0, 238(t4)
                  lb           s1, 447(s11)
                  lbu          a5, 41(t4)
                  lbu          s9, -328(s11) #end load_store_instr_stream_1
                  lb           t3, 213(t4)
                  sh           t6, -198(t4)
                  lbu          t1, -61(t4) #end load_store_instr_stream_0
                  la           sp, region_1+506 #start riscv_load_store_hazard_instr_stream_17
                  sh           gp, 2(sp)
                  sw           t2, 14(sp)
                  xori         s1, s2, -873
                  ld           t3, -2(sp)
                  csrrc        s8, 0x340, a1
                  c.or         s0, a2
                  lbu          ra, -16(sp)
                  sw           gp, 6(sp)
                  lhu          a6, 2(sp)
                  lbu          a4, 3(sp)
                  lbu          s0, 4(sp)
                  lh           s0, 4(sp)
                  lbu          a7, -3(sp)
                  sb           ra, -3(sp)
                  lbu          zero, 3(sp)
                  lbu          t2, 13(sp)
                  c.ebreak;c.nop;
                  mul          a4, t6, s6
                  lbu          a3, -1(sp)
                  sb           s7, -1(sp)
                  lb           a6, 5(sp)
                  lb           a3, -13(sp)
                  sb           tp, -13(sp)
                  lb           ra, 16(sp)
                  lbu          a3, 14(sp) #end riscv_load_store_hazard_instr_stream_17
                  la           sp, region_0+953 #start riscv_hazard_instr_stream_16
                  sb           s1, -208(sp)
                  c.nop
                  add          s3, s3, s3
                  sb           s3, 6(sp)
                  sub          s3, s1, s3
                  remuw        s3, s3, gp
                  remw         a1, a1, s2
                  srai         s3, a1, 16
                  lb           s1, -159(sp)
                  c.lui        ra, 27
                  xor          gp, s2, s1
                  lbu          ra, -59(sp)
                  xor          a1, s2, ra
                  lbu          s1, 28(sp)
                  lui          s3, 865561
                  mulh         s1, gp, s2
                  c.addw       s1, s1
                  lhu          gp, -131(sp)
                  sh           s1, -99(sp)
                  sb           gp, 150(sp)
                  c.slli       s3, 4
                  srliw        s3, s2, 6
                  csrrw        a1, 0x340, gp
                  rem          gp, s2, gp
                  c.slli       a1, 27
                  lh           s3, -191(sp)
                  sra          a1, a1, a1
                  lbu          s1, -12(sp)
                  sh           gp, 209(sp)
                  lbu          s2, 148(sp)
                  sllw         ra, s1, s1
                  nop
                  mulh         s2, s1, a1
                  or           s3, gp, a1
                  slli         a1, s3, 51
                  sb           s1, 68(sp)
                  c.addw       a1, s1
                  srli         a1, ra, 21
                  c.srai       a1, 22
                  sb           a1, 72(sp)
                  lb           a1, -5(sp)
                  lbu          s2, 10(sp)
                  lbu          a1, 78(sp) #end riscv_hazard_instr_stream_16
                  la           s3, region_0+1861 #start riscv_hazard_instr_stream_4
                  mulw         a2, a2, a1
                  c.add        s2, s2
                  c.and        a2, a3
                  c.sub        a2, a1
                  nop
                  lbu          a1, -3(s3)
                  lb           zero, 30(s3)
                  div          a3, a2, s2
                  mulhu        s2, zero, a2
                  sb           a3, -33(s3)
                  lbu          a3, 63(s3)
                  lbu          zero, -64(s3)
                  remw         a3, zero, zero
                  fence
                  add          a1, a1, a1
                  lbu          zero, -42(s3)
                  lb           s11, 14(s3)
                  lbu          a3, 56(s3)
                  lb           a1, -43(s3)
                  or           s11, a3, a3
                  lb           a1, 4(s3)
                  c.li         s2, -1
                  lh           s11, 37(s3)
                  addi         a1, s2, 364
                  addiw        s2, a2, -623
                  csrrw        a3, 0x340, s11
                  lbu          a2, 15(s3)
                  sb           a3, 12(s3)
                  sb           a2, -4(s3)
                  c.srai       a2, 8
                  sraw         a2, s11, s2
                  divw         a2, s11, a2
                  xori         a2, a3, 967
                  sh           s2, 49(s3)
                  sraw         zero, a1, s11
                  slli         a1, a1, 40
                  csrrc        s11, 0x340, s11
                  mulhu        s11, a2, s2
                  c.sub        a3, a3
                  lhu          s11, 31(s3)
                  lh           s2, -59(s3)
                  mulhu        s2, a3, a1
                  c.and        a2, a1
                  sh           s2, -9(s3)
                  fence.i
                  lbu          a2, -14(s3)
                  sw           zero, -13(s3)
                  lbu          a1, -38(s3)
                  sd           s2, 11(s3)
                  sb           zero, 4(s3)
                  fence
                  csrrwi       a2, 0x340, 16
                  subw         s2, zero, s11
                  lbu          zero, -63(s3)
                  sb           a1, 43(s3) #end riscv_hazard_instr_stream_4
                  la           a0, region_1+143 #start load_store_instr_stream_0
                  la           t6, region_1+505 #start load_store_instr_stream_3
                  lhu          a7, 55(a0)
                  la           ra, region_1+452 #start load_store_instr_stream_1
                  la           a2, region_1+793 #start load_store_instr_stream_2
                  lhu          sp, -23(a0)
                  lbu          s9, -27(ra)
                  lbu          a6, 27(a0)
                  lw           s9, -4(ra)
                  sb           s7, 22(ra)
                  lbu          t3, 97(t6)
                  lhu          s9, -197(a2)
                  lwu          s2, 39(t6)
                  lh           s2, 17(a0)
                  lb           s11, 22(a0)
                  lh           t4, 149(a2)
                  sb           s9, -154(t6)
                  lbu          t5, 6(ra)
                  sd           tp, 167(a2)
                  lbu          s2, -16(a0)
                  lh           s0, 50(ra)
                  sh           a5, 205(t6)
                  lbu          s10, 54(a2)
                  lb           t4, 102(t6)
                  sb           t3, -37(a0)
                  sb           s11, 187(t6)
                  lbu          a3, -21(a0)
                  lhu          s1, 54(ra)
                  sb           t2, 14(ra)
                  sb           a2, -16(a0)
                  lb           a4, 31(ra)
                  lbu          s8, 47(ra) #end load_store_instr_stream_1
                  lbu          s5, 109(t6) #end load_store_instr_stream_3
                  lb           a6, 149(a2) #end load_store_instr_stream_2
                  sh           gp, 37(a0) #end load_store_instr_stream_0
                  la           ra, region_1+1969 #start riscv_load_store_rand_instr_stream_19
                  lwu          sp, -193(ra)
                  lbu          s6, -62(ra)
                  lw           s2, -117(ra)
                  c.lui        a2, 12
                  slli         zero, a0, 50
                  lbu          zero, -16(ra)
                  sb           a5, -72(ra)
                  nop
                  c.add        s8, gp
                  slliw        a2, a2, 6
                  sh           t1, 23(ra)
                  sb           tp, -176(ra)
                  c.addi16sp   sp, -16
                  lbu          zero, -9(ra)
                  sw           t4, -197(ra)
                  lb           a2, -228(ra)
                  lb           s5, -188(ra)
                  lhu          a3, 19(ra)
                  lb           a6, -191(ra)
                  lbu          t5, -100(ra)
                  lb           s3, -143(ra)
                  lb           gp, -102(ra)
                  c.and        a2, a5
                  nop
                  lbu          t2, -12(ra)
                  lbu          s1, -68(ra)
                  c.slli       s0, 3
                  c.slli       t4, 21
                  lhu          s0, -219(ra)
                  sb           a1, -191(ra)
                  addw         t5, s5, s10
                  sraiw        gp, a3, 7
                  sltu         sp, s8, ra
                  c.andi       a5, -1
                  sb           s7, -75(ra)
                  addw         t4, s6, s4
                  mulhu        s1, s9, a1
                  lbu          s1, -192(ra)
                  auipc        t5, 851558
                  c.mv         a7, a7
                  c.srai       a0, 5
                  c.andi       s1, -1
                  c.addi       t1, 29
                  add          tp, a7, s0
                  sw           t4, -237(ra)
                  c.srai       a5, 2
                  c.slli       s9, 18
                  lbu          t5, -28(ra)
                  lh           s5, -11(ra) #end riscv_load_store_rand_instr_stream_19
                  la           s2, region_0+1934 #start load_store_instr_stream_0
                  la           a6, region_0+741 #start load_store_instr_stream_1
                  sb           zero, -19(s2)
                  sb           s11, -51(s2)
                  lbu          sp, 59(s2)
                  sb           s3, -4(a6)
                  lhu          gp, -34(s2)
                  lbu          gp, 13(a6)
                  lbu          s0, -8(a6)
                  lb           a5, -21(s2)
                  ld           a1, 2(s2)
                  lhu          s1, -11(a6)
                  lhu          ra, 7(a6)
                  lbu          a7, 10(a6) #end load_store_instr_stream_1
                  sb           sp, 25(s2) #end load_store_instr_stream_0
                  la           sp, region_0+1016 #start riscv_load_store_rand_instr_stream_22
                  sb           t4, 209(sp)
                  lbu          a3, 38(sp)
                  sb           sp, 155(sp)
                  mulhsu       gp, tp, t2
                  sb           s10, -197(sp)
                  lh           t6, -30(sp)
                  lbu          s2, -121(sp)
                  lh           s10, 30(sp)
                  slliw        a5, t4, 30
                  lhu          s0, -156(sp)
                  c.andi       s1, 5
                  lhu          t3, 62(sp)
                  div          a7, a2, sp
                  lb           a6, -141(sp)
                  sb           s8, -106(sp)
                  lh           s8, -194(sp)
                  sw           t1, -64(sp)
                  lb           s0, -45(sp)
                  and          t3, t6, t4
                  lb           t3, 110(sp)
                  c.slli       s6, 7
                  c.lwsp       t4, 92(sp)
                  lb           s3, -113(sp)
                  xor          s1, s11, t1
                  lbu          s8, 31(sp)
                  slli         a3, s6, 52
                  lb           t5, -85(sp)
                  lbu          t2, -151(sp)
                  sb           a4, 5(sp)
                  lwu          s1, -224(sp)
                  lbu          s5, 173(sp)
                  sb           s8, -51(sp)
                  fence.i
                  lb           tp, 173(sp)
                  c.sdsp       zero, 32(sp)
                  lbu          a3, -235(sp)
                  lbu          a0, 101(sp)
                  sb           a0, 157(sp)
                  sra          tp, t2, s7
                  lbu          a0, -239(sp) #end riscv_load_store_rand_instr_stream_22
                  la           s8, region_0+272 #start load_store_instr_stream_0
                  la           tp, region_1+157 #start load_store_instr_stream_1
                  sw           s6, -4(s8)
                  sb           s7, 344(tp)
                  lbu          s3, 20(tp)
                  sb           s4, -1(s8)
                  sb           a1, 6(s8)
                  sd           a3, 0(s8)
                  lb           t4, 613(tp)
                  lw           sp, 1715(tp)
                  sb           a2, -15(s8)
                  lwu          s0, 523(tp) #end load_store_instr_stream_1
                  lh           t1, -4(s8)
                  sh           s10, -4(s8)
                  lbu          s0, 13(s8)
                  lb           ra, -2(s8)
                  lb           t4, -10(s8) #end load_store_instr_stream_0
                  addi         a7, zero, 8 #init loop 1 counter
                  rem          s8, ra, t2
                  addiw        t1, a7, -373
                  addi         t2, zero, 15 #init loop 1 limit
                  remuw        a3, t0, t3
                  sll          a3, sp, t1
                  c.xor        a4, s1
                  fence.i
sub_1_103_1_t:    addi         a0, a0, -1810
                  and          gp, s9, s4
                  addi         a7, a7, 7 #update loop 1 counter
                  mulhu        zero, a7, s0
                  c.andi       a2, 5
                  addi         s0, zero, -1 #init loop 0 counter
                  csrrwi       ra, 0x340, 22
                  addi         t4, zero, 7 #init loop 0 limit
                  mulhu        s9, a0, a1
                  andi         gp, zero, -1375
sub_1_103_0_t:    sltu         a4, sp, s9
                  remw         a4, gp, s1
                  c.ebreak;c.nop;
                  sub          s8, t0, zero
                  addi         s0, s0, 3 #update loop 0 counter
                  c.ebreak;c.nop;
                  blt          s0, t4, sub_1_103_0_t #branch for loop 0
                  c.lui        s1, 23
                  sltu         t5, a1, t0
                  c.subw       s1, a2
                  divuw        s6, a1, s8
                  bne          a7, t2, sub_1_103_1_t #branch for loop 1
                  remw         a0, s5, a5
                  la           tp, region_1+1137 #start load_store_instr_stream_4
                  la           a6, region_1+938 #start load_store_instr_stream_1
                  la           s2, region_1+674 #start load_store_instr_stream_2
                  la           s5, region_1+1546 #start load_store_instr_stream_3
                  lb           t3, -5(s5)
                  sb           a4, -15(tp)
                  la           a1, region_1+1655 #start load_store_instr_stream_0
                  lbu          t2, 0(tp)
                  lb           t1, -2(tp)
                  lw           a4, -635(a1)
                  lbu          a5, 252(a1)
                  lbu          s0, 2(a6)
                  lb           t5, 11(s5)
                  lw           s6, -14(s5)
                  sb           a5, 2(a6)
                  lb           s1, 897(s2)
                  lbu          gp, 10(tp)
                  lbu          a4, 12(tp)
                  lb           s11, 12(tp)
                  lhu          a5, -8(a6)
                  sb           s11, 8(s5)
                  sb           s7, -1038(a1)
                  lb           a0, 565(s2)
                  lb           t6, 1(a6)
                  sb           s6, 419(s2)
                  lh           a0, 16(s5)
                  lbu          s3, 8(tp) #end load_store_instr_stream_4
                  sb           s4, 1173(s2)
                  lbu          s0, -33(a6)
                  sh           s3, 1260(s2)
                  sb           a5, -12(s5)
                  sh           t0, 14(a6)
                  lbu          s8, -5(a6)
                  sh           t0, 4(s5)
                  sb           a4, 15(s5)
                  lhu          t3, -230(s2)
                  lh           a0, -1025(a1)
                  lbu          s0, -11(s5)
                  sb           zero, 49(a6)
                  sh           s10, -573(a1)
                  sb           t4, 15(s5) #end load_store_instr_stream_3
                  lbu          s0, 35(a6) #end load_store_instr_stream_1
                  lbu          t1, -590(s2) #end load_store_instr_stream_2
                  sh           t6, -307(a1) #end load_store_instr_stream_0
sub_1_34:         jal          s6, 14f
0:                c.j          5f
1:                jal          ra, 9f
2:                jal          ra, 12f
3:                jal          s6, 2b
4:                jal          ra, 18f
5:                c.j          17f
6:                jal          t1, 15f
7:                jal          ra, 6b
8:                jal          t1, 3b
9:                jal          t1, 10f
10:               jal          s8, 7b
11:               jal          a1, 8b
12:               jal          ra, 1b
13:               c.j          11b
14:               c.j          13b
15:               c.j          0b
16:               jal          ra, 4b
17:               c.j          16b
18:               jal          t1, 19f
19:               divu         s0, t1, a4
                  la           sp, region_0+1868 #start riscv_hazard_instr_stream_21
                  sb           a2, 10(sp)
                  lb           s0, -6(sp)
                  srai         s0, zero, 61
                  sb           tp, 7(sp)
                  c.subw       a2, s0
                  lbu          s5, 1(sp)
                  lb           s0, 9(sp)
                  sb           s0, -15(sp)
                  lb           zero, 15(sp)
                  remuw        s5, s5, tp
                  slti         t1, t1, -171
                  sub          tp, zero, t1
                  lh           s0, -12(sp)
                  ld           t1, 4(sp)
                  lbu          tp, -13(sp)
                  sb           s5, -12(sp)
                  lbu          zero, 5(sp)
                  srai         zero, t1, 63
                  addiw        t1, tp, -236
                  and          s5, t1, t1
                  c.lwsp       s5, 8(sp)
                  sb           s0, 1(sp)
                  sub          a2, zero, s5
                  remw         tp, t1, s0
                  c.addw       a2, s0
                  addw         s5, a2, s5
                  sb           zero, -7(sp)
                  lh           t1, -14(sp)
                  csrrs        tp, 0x340, a2
                  auipc        t1, 956799
                  lwu          t1, -12(sp)
                  or           zero, t1, t1
                  c.slli       s5, 28
                  lbu          s5, -6(sp) #end riscv_hazard_instr_stream_21
                  la           sp, region_1+1483 #start riscv_hazard_instr_stream_8
                  csrrw        a7, 0x340, t3
                  sb           ra, -242(sp)
                  mulw         a3, a3, t2
                  sh           a7, 13(sp)
                  lh           a3, -245(sp)
                  lb           t3, 210(sp)
                  ld           a3, -131(sp)
                  slt          s5, s5, t2
                  sraw         a3, ra, a3
                  sh           a3, -129(sp)
                  lb           ra, -196(sp)
                  or           t3, t2, t3
                  sll          ra, t2, t2
                  c.lui        s5, 27
                  or           s5, s5, ra
                  lh           a3, -183(sp)
                  csrrc        a7, 0x340, a3
                  c.andi       a3, -1
                  sb           a7, 142(sp)
                  csrrc        a7, 0x340, a7
                  lh           s5, -161(sp)
                  sh           s5, 161(sp)
                  mulhu        a7, t3, t2
                  auipc        s5, 412207
                  mul          a7, t3, a7
                  c.nop
                  sw           ra, 177(sp)
                  mulhu        ra, s5, s5
                  divuw        a3, s5, t3
                  lbu          t2, 201(sp)
                  slti         t3, ra, -2036
                  lb           t2, 6(sp) #end riscv_hazard_instr_stream_8
sub_1_35:         jal          s6, 2f
0:                c.j          4f
1:                jal          ra, 3f
2:                jal          a7, 8f
3:                c.j          7f
4:                jal          ra, 9f
5:                c.j          6f
6:                jal          t1, 10f
7:                jal          ra, 0b
8:                jal          t1, 1b
9:                jal          ra, 5b
10:               rem          gp, a4, a1
                  la           sp, region_0+1445 #start riscv_hazard_instr_stream_7
                  or           s3, a1, t1
                  lhu          s3, -1119(sp)
                  sb           s10, -1062(sp)
                  sb           s3, -1043(sp)
                  slliw        t1, s10, 0
                  c.slli       tp, 26
                  srai         a1, s3, 57
                  or           s10, zero, s10
                  ld           s3, -605(sp)
                  auipc        a1, 191657
                  sll          s3, tp, s10
                  lbu          s10, 374(sp)
                  lw           s10, -721(sp)
                  mulhsu       tp, zero, a1
                  sb           a1, -290(sp)
                  addw         tp, t1, zero
                  lbu          s3, -1020(sp)
                  slti         zero, tp, -450
                  sb           s10, 86(sp)
                  remu         a1, t1, zero
                  lb           s10, -517(sp)
                  c.subw       a1, a1
                  sraw         zero, zero, zero
                  csrrc        t1, 0x340, s10
                  lui          s3, 844917
                  slliw        zero, s10, 19
                  csrrc        zero, 0x340, tp
                  lw           a1, -137(sp)
                  c.srai       a1, 23
                  sb           tp, 249(sp)
                  lh           tp, -415(sp)
                  mul          a1, t1, a1
                  ld           a1, -45(sp)
                  lbu          tp, -398(sp)
                  xori         t1, s10, 1492
                  sb           s10, 406(sp)
                  csrrwi       s10, 0x340, 13
                  addi         zero, a1, -1237
                  lh           s10, -1143(sp)
                  sraw         s10, a1, s3
                  sh           a1, -927(sp)
                  lbu          s3, -1103(sp)
                  lwu          s3, -1013(sp)
                  srli         a1, t1, 10
                  sll          tp, zero, s10
                  xori         tp, zero, -731
                  lh           a1, -295(sp)
                  lhu          s3, -163(sp)
                  sb           zero, -980(sp)
                  c.or         a1, a1
                  lbu          s10, -876(sp)
                  mulhsu       a1, zero, tp
                  slti         s3, s3, -271
                  sb           zero, -232(sp)
                  sh           s3, 519(sp)
                  c.subw       a1, a1
                  sb           s3, -516(sp) #end riscv_hazard_instr_stream_7
                  addi         a5, zero, -10 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_1_108_0_t:    c.andi       a3, -1
                  addi         a5, a5, 5 #update loop 0 counter
                  c.bnez       a5, sub_1_108_0_t #branch for loop 0
                  mulw         s9, s9, t3
                  la           sp, region_0+1588 #start riscv_load_store_rand_instr_stream_9
                  c.ebreak;c.nop;
                  sltu         t5, a5, s7
                  slliw        s8, a6, 22
                  lb           a2, 17(sp)
                  lbu          s2, 39(sp)
                  sb           gp, -35(sp)
                  csrrw        s1, 0x340, t5
                  sb           tp, -49(sp)
                  c.srai       a1, 11
                  c.srai       a4, 15
                  sll          s0, s9, s11
                  sraiw        a1, a7, 2
                  lb           s10, -45(sp)
                  sh           a2, 38(sp)
                  lbu          s0, -15(sp)
                  lb           a4, 6(sp)
                  remw         a3, s9, t4
                  sb           a7, 15(sp)
                  c.xor        a5, s1
                  sra          t5, t6, gp
                  sb           t6, -10(sp)
                  lbu          s11, -38(sp)
                  lbu          gp, -15(sp)
                  ori          zero, sp, 479
                  mulhsu       a5, a1, s9
                  andi         s5, t2, 1976
                  sraiw        s3, a5, 9
                  lui          s1, 167127
                  lh           a7, -62(sp)
                  ld           t5, 20(sp)
                  c.andi       a5, 17
                  sltiu        tp, a1, 98
                  c.swsp       t6, 56(sp)
                  addw         s6, s8, s1
                  c.lwsp       a6, 8(sp)
                  slli         s8, ra, 21
                  lh           t4, 38(sp)
                  sb           s4, 43(sp)
                  nop
                  sb           s1, -7(sp)
                  c.srli       a3, 15
                  c.swsp       s5, 56(sp)
                  sb           t5, -32(sp)
                  sub          a3, t2, s7
                  sra          a1, a6, t1
                  lbu          s0, -21(sp)
                  lb           t3, -1(sp)
                  sb           ra, -31(sp) #end riscv_load_store_rand_instr_stream_9
sub_1_32:         jal          s6, 4f
0:                c.j          25f
1:                c.j          14f
2:                c.j          6f
3:                jal          t1, 16f
4:                jal          ra, 21f
5:                jal          t1, 1b
6:                jal          ra, 3b
7:                jal          t1, 0b
8:                jal          t1, 5b
9:                jal          a0, 20f
10:               c.j          19f
11:               jal          s6, 10b
12:               c.j          13f
13:               c.j          15f
14:               c.j          22f
15:               c.j          23f
16:               c.j          12b
17:               c.j          11b
18:               jal          t1, 24f
19:               c.j          9b
20:               c.j          2b
21:               c.j          17b
22:               jal          ra, 18b
23:               c.j          8b
24:               c.j          7b
25:               c.add        s5, s5
                  la           t5, region_0+512 #start riscv_hazard_instr_stream_0
                  c.srai       s1, 8
                  sraw         a7, a7, s6
                  c.addi       a2, 1
                  lb           a1, -25(t5)
                  c.ebreak;c.nop;
                  addiw        a1, a7, -1262
                  srliw        s1, a2, 6
                  nop
                  lb           s1, 14(t5)
                  div          a2, a2, a1
                  c.subw       a1, a2
                  srliw        a1, t1, 27
                  add          a2, t1, s6
                  lbu          t1, 3(t5)
                  csrrs        t1, 0x340, a2
                  csrrwi       a2, 0x340, 15
                  xor          a7, a1, s1
                  c.sub        s1, a2
                  xor          a2, s6, a7
                  c.andi       s1, -1
                  c.add        s1, s6
                  remw         s1, s1, t1
                  c.addi       a7, -1
                  c.ebreak;c.nop;
                  sb           s6, 57(t5)
                  sraw         a1, s1, a2
                  lbu          a7, 28(t5)
                  sllw         a2, a1, a2
                  sltu         s1, a7, a1
                  lb           a2, 17(t5)
                  lbu          a2, -19(t5)
                  lb           a1, -13(t5)
                  c.sub        s1, a1
                  csrrw        a7, 0x340, s6
                  c.xor        a1, a2
                  remu         t1, a2, s1
                  sd           a1, 16(t5)
                  lb           a1, 9(t5) #end riscv_hazard_instr_stream_0
                  la           s9, region_1+1955 #start load_store_instr_stream_1
                  la           t4, region_0+1873 #start load_store_instr_stream_0
                  lbu          a5, -111(s9)
                  lb           t1, -8(t4)
                  lbu          zero, -198(s9)
                  lbu          t3, -7(t4)
                  lh           ra, -5(t4)
                  lb           zero, -88(s9)
                  lb           s0, 4(t4)
                  lbu          a5, 9(t4)
                  sb           t5, -103(s9)
                  sb           a5, -6(t4)
                  lbu          s11, 2(s9) #end load_store_instr_stream_1
                  sb           t0, -6(t4) #end load_store_instr_stream_0
                  la           sp, region_0+496 #start riscv_load_store_hazard_instr_stream_1
                  lb           s5, -7(sp)
                  lb           t3, -7(sp)
                  and          a3, t4, sp
                  c.li         a2, 21
                  lb           zero, -7(sp)
                  lb           t5, 3(sp)
                  sb           t2, 3(sp)
                  c.lwsp       a3, 4(sp)
                  c.ebreak;c.nop;
                  lb           t2, 1(sp)
                  c.ldsp       a7, 0(sp)
                  c.ldsp       t3, 8(sp)
                  c.sdsp       s11, 8(sp)
                  c.sdsp       t4, 8(sp)
                  sh           a4, -8(sp)
                  divuw        a7, s1, a0
                  sb           s6, -7(sp)
                  c.sdsp       t5, 16(sp)
                  c.sdsp       s7, 16(sp)
                  csrrwi       s3, 0x340, 16
                  ori          s11, t2, -1034
                  c.lwsp       tp, 12(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           s8, region_0+307 #start riscv_load_store_hazard_instr_stream_10
                  divuw        s1, s3, s0
                  lbu          t2, -70(s8)
                  sb           t0, -233(s8)
                  lb           gp, -132(s8)
                  mulh         t5, s5, t1
                  lh           s3, 65(s8)
                  sb           ra, -246(s8)
                  lbu          t2, -246(s8)
                  lbu          tp, -52(s8)
                  sllw         s2, sp, tp
                  addiw        a6, t6, -742
                  lw           tp, -207(s8)
                  c.xor        a4, s1
                  lw           t2, -207(s8)
                  csrrci       s11, 0x340, 12
                  addiw        t3, s0, -169
                  lb           t5, 88(s8) #end riscv_load_store_hazard_instr_stream_10
sub_1_45:         jal          s6, 0f
0:                c.j          1f
1:                c.j          8f
2:                jal          t1, 7f
3:                jal          t1, 9f
4:                c.j          3b
5:                jal          a2, 10f
6:                c.j          5b
7:                jal          ra, 4b
8:                c.j          2b
9:                c.j          6b
10:               srai         a4, t6, 3
                  la           sp, region_1+1409 #start load_store_instr_stream_2
                  lb           s5, -34(sp)
                  la           s8, region_1+1303 #start load_store_instr_stream_0
                  lbu          a6, 27(sp)
                  la           gp, region_1+217 #start load_store_instr_stream_1
                  lb           s2, -75(sp)
                  lbu          s9, -8(s8)
                  lh           s6, 329(gp)
                  lbu          a6, -188(sp)
                  lb           s3, 1598(gp)
                  lbu          t3, -10(s8)
                  lb           s2, 156(sp)
                  sb           s6, 1078(gp)
                  lbu          a5, 730(gp)
                  lh           a0, -15(s8)
                  lw           s1, -245(sp)
                  sb           a3, 13(s8)
                  lbu          a4, -36(sp)
                  sb           s0, 197(sp)
                  sb           s7, -4(s8)
                  lb           s10, 378(gp)
                  lhu          a7, 127(gp)
                  lb           s6, -20(gp)
                  sb           a2, 58(sp) #end load_store_instr_stream_2
                  lbu          s11, -33(gp) #end load_store_instr_stream_1
                  lh           s0, -9(s8) #end load_store_instr_stream_0
                  la           s2, region_0+556 #start riscv_load_store_hazard_instr_stream_20
                  lb           t2, 1(s2)
                  c.xor        s1, a0
                  sb           t2, 1(s2)
                  c.addi       s9, 26
                  remu         a7, s0, s6
                  lb           t1, 1(s2)
                  lb           a1, 1(s2)
                  andi         a0, a1, -1358
                  lb           t5, 1(s2)
                  sb           a6, 1(s2)
                  sb           a7, 1(s2)
                  sb           t1, 1(s2)
                  sd           s9, 4(s2)
                  c.add        s3, t5
                  lb           a3, 4(s2) #end riscv_load_store_hazard_instr_stream_20
sub_1_40:         jal          s6, 6f
0:                jal          ra, 4f
1:                c.j          14f
2:                jal          ra, 13f
3:                jal          t1, 24f
4:                jal          ra, 7f
5:                jal          t1, 1b
6:                jal          ra, 20f
7:                jal          ra, 19f
8:                jal          s2, 2b
9:                jal          ra, 15f
10:               jal          sp, 12f
11:               c.j          10b
12:               jal          t1, 5b
13:               c.j          3b
14:               c.j          18f
15:               jal          t1, 8b
16:               jal          t5, 11b
17:               jal          t2, 9b
18:               c.j          23f
19:               jal          ra, 16b
20:               c.j          21f
21:               jal          t1, 0b
22:               c.j          17b
23:               jal          ra, 22b
24:               sllw         s6, zero, t2
sub_1_37:         jal          s6, 8f
0:                c.j          3f
1:                c.j          16f
2:                jal          s9, 7f
3:                c.j          15f
4:                jal          ra, 18f
5:                c.j          1b
6:                jal          ra, 4b
7:                jal          ra, 9f
8:                c.j          13f
9:                jal          ra, 0b
10:               jal          t1, 2b
11:               c.j          5b
12:               jal          ra, 11b
13:               c.j          10b
14:               jal          ra, 12b
15:               c.j          17f
16:               jal          t1, 6b
17:               c.j          14b
18:               jal          s8, 19f
19:               sltiu        s11, s1, -390
                  la           a3, region_1+1556 #start riscv_load_store_rand_instr_stream_17
                  lh           a1, 48(a3)
                  c.mv         ra, s5
                  addi         t5, t6, 310
                  lb           t5, 165(a3)
                  auipc        a6, 775322
                  lb           s8, -70(a3)
                  sb           s6, -174(a3)
                  remuw        t6, a0, a7
                  sraw         t3, a5, s9
                  srai         gp, a4, 33
                  sraw         gp, s7, zero
                  lb           s5, -26(a3)
                  lbu          t2, -31(a3)
                  slli         s0, t1, 46
                  csrrci       s10, 0x340, 0
                  c.addi4spn   a0, sp, 912
                  sb           s10, 74(a3)
                  lhu          s9, 248(a3)
                  lb           a2, -210(a3)
                  lb           s3, 118(a3)
                  lhu          t6, -22(a3)
                  lb           sp, 41(a3)
                  lhu          ra, -38(a3)
                  lb           a6, 226(a3)
                  lbu          s2, 218(a3)
                  lb           s0, -210(a3)
                  lb           a1, 35(a3)
                  lbu          zero, -3(a3)
                  lwu          s6, 164(a3)
                  lb           a4, -67(a3)
                  sb           s1, -152(a3)
                  sh           s1, -230(a3)
                  lw           tp, -216(a3)
                  srai         s11, t2, 35
                  c.addw       a1, s0
                  ld           t4, -52(a3)
                  sb           s4, -47(a3)
                  sb           a0, -13(a3)
                  c.mv         a7, t5
                  divw         a5, s8, s7
                  c.add        s10, sp
                  c.and        a5, a4
                  lh           s9, 226(a3)
                  c.srai       a1, 29
                  lbu          s8, -231(a3)
                  sd           s11, -68(a3)
                  sb           t3, 185(a3) #end riscv_load_store_rand_instr_stream_17
                  la           s10, region_0+1071 #start load_store_instr_stream_0
                  la           t1, region_1+1089 #start load_store_instr_stream_1
                  lb           a1, 11(s10)
                  sb           t3, -170(t1)
                  lbu          sp, -742(t1)
                  lb           a7, -106(s10)
                  lb           s3, 720(t1)
                  lbu          a1, 88(s10)
                  lbu          s5, 18(s10)
                  sb           t4, 206(s10)
                  lbu          a7, 700(t1)
                  lbu          a5, -209(s10)
                  lh           a4, 197(t1)
                  lbu          s6, 26(s10)
                  lbu          a5, 59(s10)
                  lbu          sp, 828(t1) #end load_store_instr_stream_1
                  lbu          gp, 150(s10) #end load_store_instr_stream_0
                  la           t4, region_0+1955 #start riscv_hazard_instr_stream_9
                  lbu          a0, -30(t4)
                  lb           a5, -36(t4)
                  c.addi       s1, -1
                  c.addi       sp, 6
                  add          a0, a2, s0
                  lh           s1, -221(t4)
                  lb           a0, -10(t4)
                  slt          a0, a0, s1
                  divw         s0, sp, a5
                  div          s1, sp, a5
                  c.ebreak;c.nop;
                  csrrc        a2, 0x340, sp
                  lhu          s0, -47(t4)
                  lbu          s0, -242(t4)
                  lb           a2, -233(t4)
                  srli         sp, a5, 42
                  divw         a0, a2, a2
                  addi         a5, a2, 608
                  slli         a0, s1, 61
                  lbu          a0, -150(t4)
                  addi         a0, a2, -1510
                  lb           sp, 23(t4)
                  fence
                  sh           sp, -135(t4)
                  lb           s1, -223(t4)
                  csrrs        sp, 0x340, s1
                  ld           a2, -115(t4)
                  sll          s0, a0, a2
                  srli         s0, sp, 41
                  divuw        a5, s0, sp
                  lhu          a2, 19(t4)
                  lh           s1, 43(t4)
                  lb           s1, -207(t4)
                  lb           a0, -144(t4)
                  remw         s0, a0, a0
                  addw         sp, a0, a5
                  lb           a0, 26(t4)
                  sb           s1, -198(t4)
                  lb           a5, -240(t4)
                  srai         a2, a0, 41
                  srliw        s1, sp, 0
                  sraiw        a0, a2, 22
                  lh           s0, -193(t4)
                  srl          s0, a5, sp
                  mulhu        a0, s1, sp
                  lwu          a2, -75(t4)
                  c.addiw      a5, 6
                  mul          a2, s0, a0
                  sh           a2, -97(t4)
                  lw           sp, -23(t4) #end riscv_hazard_instr_stream_9
                  la           s3, region_0+489 #start load_store_instr_stream_2
                  la           ra, region_0+891 #start load_store_instr_stream_1
                  la           s2, region_0+204 #start load_store_instr_stream_0
                  sb           tp, 19(s2)
                  lbu          s1, 254(s3)
                  sb           t3, -60(ra)
                  lb           a6, 207(s3)
                  sb           a1, 31(s2)
                  lh           a6, -169(ra)
                  lb           t1, -478(ra)
                  lb           s6, -50(s3)
                  lb           a5, 933(ra)
                  sb           t4, 22(s2)
                  lbu          t6, -18(s3)
                  lb           zero, -500(ra)
                  sb           ra, -51(s2)
                  lbu          s5, 198(s3)
                  sb           s1, 673(ra)
                  lb           a0, -19(s3) #end load_store_instr_stream_2
                  sb           s5, -1(s2)
                  sh           s3, -48(s2)
                  sh           a2, 1059(ra) #end load_store_instr_stream_1
                  lb           a2, 1(s2)
                  lhu          a2, 52(s2) #end load_store_instr_stream_0
                  la           tp, region_1+889 #start riscv_load_store_hazard_instr_stream_16
                  lw           s1, -369(tp)
                  ld           t4, -369(tp)
                  c.ebreak;c.nop;
                  lbu          t2, -369(tp)
                  ld           s8, -369(tp)
                  lb           s5, -618(tp)
                  lbu          t4, -618(tp)
                  lh           s5, -505(tp)
                  lb           a5, -505(tp)
                  lbu          t1, 537(tp)
                  sh           s8, 537(tp)
                  sb           s5, 537(tp)
                  auipc        a1, 939105
                  lbu          ra, 537(tp)
                  c.xor        a0, a1
                  sb           t1, 537(tp)
                  sb           s7, -311(tp)
                  c.mv         a1, s6
                  lb           t1, -654(tp)
                  sb           a1, -654(tp) #end riscv_load_store_hazard_instr_stream_16
                  la           t1, region_0+117 #start load_store_instr_stream_0
                  sb           s9, 5(t1)
                  lb           a5, 5(t1)
                  la           tp, region_1+1785 #start load_store_instr_stream_1
                  lbu          a0, 0(t1)
                  lb           t2, -622(tp)
                  sh           a6, 15(t1)
                  lbu          s3, -1584(tp)
                  lbu          a6, -1162(tp)
                  sb           t6, 1(t1)
                  lb           a3, -736(tp)
                  sw           s7, -1077(tp) #end load_store_instr_stream_1
                  sh           s8, 15(t1)
                  lbu          t4, 14(t1) #end load_store_instr_stream_0
                  la           s10, region_1+1000 #start riscv_hazard_instr_stream_5
                  andi         s8, t1, 1719
                  csrrsi       a1, 0x340, 0
                  xori         s1, s9, 579
                  srliw        s9, s9, 16
                  sb           a1, 99(s10)
                  sh           s8, -94(s10)
                  lhu          zero, 32(s10)
                  sllw         zero, zero, a1
                  lh           s1, -254(s10)
                  lh           s1, 64(s10)
                  mul          t1, zero, s9
                  lb           t1, -169(s10)
                  sb           t1, 222(s10)
                  remu         s9, zero, zero
                  slliw        zero, s9, 25
                  lw           a1, 208(s10)
                  lh           a1, -238(s10)
                  lhu          a1, -250(s10)
                  sw           a1, -128(s10)
                  sb           s1, -51(s10)
                  lbu          s1, 193(s10)
                  remu         s9, t1, s8
                  ori          s8, s9, 345
                  c.addiw      s9, -1
                  sb           zero, 250(s10)
                  and          t1, zero, s1
                  addi         t1, t1, 1849
                  sb           s8, -211(s10)
                  xori         t1, zero, 658
                  c.srli       s1, 10
                  xor          zero, t1, zero
                  lb           zero, -168(s10) #end riscv_hazard_instr_stream_5
                  la           s5, region_0+820 #start riscv_load_store_hazard_instr_stream_13
                  sw           tp, 32(s5)
                  lh           s6, 32(s5)
                  lhu          t4, 32(s5)
                  lw           ra, 32(s5)
                  lh           a5, 32(s5)
                  sb           a2, 32(s5)
                  srai         s10, a7, 55
                  lh           t5, 32(s5)
                  sb           s2, 32(s5)
                  lh           a5, 32(s5)
                  sltiu        a6, t4, 1467
                  sw           t5, 32(s5)
                  lbu          a4, 32(s5)
                  sltu         s0, s4, ra
                  lhu          t5, 32(s5)
                  lbu          ra, 32(s5)
                  lhu          a4, 32(s5)
                  sw           t5, 32(s5)
                  lh           a2, 32(s5)
                  sra          a3, a4, a0
                  lh           ra, 32(s5)
                  mul          s3, t2, s9
                  lb           a0, 32(s5)
                  sh           a1, 32(s5)
                  lbu          a7, 32(s5) #end riscv_load_store_hazard_instr_stream_13
                  la           sp, region_1+894 #start riscv_load_store_rand_instr_stream_3
                  slt          s3, s7, zero
                  c.mv         t2, t0
                  c.nop
                  sh           t6, -232(sp)
                  slliw        t5, a3, 19
                  lbu          s6, 8(sp)
                  sb           sp, 243(sp)
                  lb           a1, -136(sp)
                  srliw        a4, t4, 30
                  lb           a3, 45(sp)
                  ld           a6, 202(sp)
                  sb           ra, 71(sp)
                  lbu          t3, 0(sp)
                  lbu          s9, 162(sp)
                  lb           ra, -8(sp)
                  sb           s4, 172(sp)
                  srliw        a6, a6, 1
                  lb           a3, -41(sp)
                  lbu          s1, -23(sp)
                  c.lui        t5, 21
                  c.subw       a1, a5
                  lb           t3, -34(sp)
                  nop
                  sb           s5, -85(sp)
                  lbu          s3, 221(sp)
                  lb           s0, -34(sp)
                  addiw        a5, t6, -50
                  lb           s5, 3(sp)
                  lbu          ra, 49(sp)
                  lb           t1, -164(sp)
                  sb           s11, 21(sp)
                  sb           s9, -153(sp)
                  sb           t2, -31(sp)
                  lb           tp, 68(sp)
                  lbu          a7, -207(sp)
                  lbu          s8, -225(sp)
                  rem          a6, s2, s9
                  lbu          t1, -215(sp)
                  lb           t4, -226(sp)
                  sb           gp, -192(sp) #end riscv_load_store_rand_instr_stream_3
sub_1_46:         jal          s6, 1f
0:                c.j          19f
1:                c.j          8f
2:                jal          ra, 24f
3:                c.j          13f
4:                jal          ra, 9f
5:                jal          ra, 12f
6:                jal          t1, 14f
7:                jal          t1, 23f
8:                c.j          11f
9:                c.j          21f
10:               c.j          15f
11:               c.j          16f
12:               jal          ra, 22f
13:               jal          t1, 0b
14:               jal          t1, 10b
15:               jal          ra, 20f
16:               c.j          17f
17:               c.j          5b
18:               jal          ra, 3b
19:               c.j          25f
20:               c.j          4b
21:               jal          ra, 2b
22:               jal          ra, 6b
23:               jal          ra, 18b
24:               jal          ra, 7b
25:               or           zero, a2, a2
                  la           sp, region_1+285 #start riscv_load_store_hazard_instr_stream_7
                  lb           s9, 1326(sp)
                  c.or         a0, a1
                  lbu          a7, 1326(sp)
                  lb           s3, 1326(sp)
                  addi         a4, s7, 456
                  lbu          gp, 1326(sp)
                  lbu          s6, 1326(sp)
                  lb           s10, 1326(sp)
                  lb           a3, 1326(sp)
                  add          a0, s11, s4
                  lbu          a3, 1326(sp)
                  auipc        zero, 615053
                  sraiw        s3, a1, 31
                  sb           t6, 1326(sp)
                  sb           t4, 1326(sp)
                  lb           gp, 1326(sp)
                  sltiu        t6, a7, -1345
                  lb           a5, 1326(sp)
                  lb           s0, 1326(sp)
                  lbu          t6, 1326(sp)
                  sb           s1, 1326(sp)
                  sb           t2, 1326(sp)
                  sb           a4, 1326(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_0+464 #start load_store_instr_stream_3
                  la           a7, region_0+1169 #start load_store_instr_stream_0
                  la           s6, region_0+444 #start load_store_instr_stream_2
                  lh           s1, -14(s6)
                  la           tp, region_0+650 #start load_store_instr_stream_4
                  la           ra, region_0+1337 #start load_store_instr_stream_1
                  sw           t1, 623(ra)
                  lbu          t1, -11(tp)
                  lh           s1, 230(sp)
                  lbu          t2, 14(s6)
                  lbu          a0, -249(sp)
                  lbu          s10, -1060(a7)
                  lb           s3, 6(s6)
                  lh           t5, 250(sp)
                  sb           ra, 10(sp)
                  lb           t3, -6(s6)
                  lb           a3, -60(ra)
                  sb           s3, 13(tp)
                  sb           t1, 11(tp)
                  lbu          s10, -3(tp)
                  sb           tp, 255(sp)
                  sb           a5, -457(ra)
                  sw           s4, -1117(a7)
                  sb           a4, -13(tp)
                  sb           a3, 368(a7)
                  sb           a4, -314(ra)
                  lbu          t5, 602(a7)
                  lbu          t4, -412(ra)
                  sb           s0, 8(tp)
                  sb           s3, 12(tp)
                  lbu          s0, -3(s6)
                  lb           s0, -1331(ra)
                  lw           t4, -77(a7)
                  lb           t1, 0(tp)
                  sb           t6, -142(sp)
                  sb           a7, -13(s6)
                  sb           s11, 9(tp) #end load_store_instr_stream_4
                  lbu          s11, -574(a7)
                  lbu          a2, 554(a7)
                  lbu          a0, 11(s6)
                  sw           s0, -545(ra)
                  lbu          t1, 11(sp)
                  sb           a4, -288(ra) #end load_store_instr_stream_1
                  lb           s11, 5(s6) #end load_store_instr_stream_2
                  sb           a2, -123(sp) #end load_store_instr_stream_3
                  sb           s3, -944(a7)
                  lb           s3, -585(a7)
                  lw           a4, 707(a7) #end load_store_instr_stream_0
                  la           s3, region_1+929 #start load_store_instr_stream_1
                  la           t2, region_1+198 #start load_store_instr_stream_0
                  la           t4, region_1+1639 #start load_store_instr_stream_2
                  la           s0, region_1+1846 #start load_store_instr_stream_3
                  lb           a6, -53(t4)
                  lbu          gp, 224(s3)
                  lh           s9, 7(t4)
                  sb           t0, 1679(t2)
                  sh           s3, 804(t2)
                  ld           s1, 111(s3)
                  lb           tp, 1397(t2)
                  sb           t4, -10(t4)
                  lhu          t3, 680(t2)
                  sb           s1, -51(s0)
                  sh           s3, 43(t4)
                  lb           ra, -158(s3)
                  lbu          a0, 26(s0)
                  sd           t0, 135(s3)
                  sb           a2, 2(t4)
                  lbu          t1, 320(t2)
                  lb           s1, 61(s0)
                  lb           gp, 107(t2)
                  lbu          a1, 41(s0)
                  lhu          a7, 13(t4)
                  lbu          s6, 49(s0) #end load_store_instr_stream_3
                  lbu          t5, 539(t2)
                  sb           ra, -67(t2)
                  lh           t3, -25(t4) #end load_store_instr_stream_2
                  sb           a3, 118(s3) #end load_store_instr_stream_1
                  lh           tp, 846(t2) #end load_store_instr_stream_0
                  addi         sp, zero, 4 #init loop 1 counter
                  sub          a7, a6, ra
                  addi         tp, zero, 18 #init loop 1 limit
                  c.mv         t3, s8
                  srliw        a1, t1, 27
                  csrrwi       s6, 0x340, 18
                  sub          s2, a4, zero
                  srliw        s1, zero, 18
                  sraiw        s11, a1, 4
                  c.and        s1, a3
                  lui          s9, 562211
                  addi         s8, s10, 111
                  srai         t3, s3, 32
                  c.and        s1, a0
sub_1_113_1_t:    c.and        a0, a1
                  div          s2, a6, sp
                  addi         sp, sp, 7 #update loop 1 counter
                  addi         t5, zero, 1 #init loop 0 counter
                  divuw        t6, a7, s2
                  srai         t2, t4, 19
                  addi         a3, zero, 15 #init loop 0 limit
                  csrrc        t3, 0x340, a3
sub_1_113_0_t:    mulw         gp, a1, t5
                  divw         t6, t3, a2
                  addw         zero, s6, t3
                  srlw         t4, tp, t1
                  addi         t5, t5, 10 #update loop 0 counter
                  mulh         a5, s6, s6
                  csrrc        a1, 0x340, s1
                  blt          t5, a3, sub_1_113_0_t #branch for loop 0
                  mulhu        t6, t2, t3
                  c.addiw      s11, -1
                  bne          sp, tp, sub_1_113_1_t #branch for loop 1
                  c.srli       a0, 24
                  la           a1, region_1+1909 #start riscv_hazard_instr_stream_6
                  nop
                  sb           s11, 15(a1)
                  sb           t2, 0(a1)
                  lbu          t6, -6(a1)
                  srlw         zero, s1, zero
                  lb           s2, -6(a1)
                  lbu          s2, -3(a1)
                  sb           s2, 15(a1)
                  sra          s2, s1, t2
                  lhu          s2, 9(a1)
                  lb           t6, -16(a1)
                  lw           t2, -13(a1)
                  sb           s11, -8(a1)
                  mulh         s1, t2, t2
                  sb           s11, -15(a1)
                  lb           s2, -1(a1)
                  sllw         s11, t6, t6
                  xor          zero, s11, s2
                  csrrsi       s11, 0x340, 0
                  lbu          t2, -12(a1)
                  xor          zero, s11, s1
                  lb           s2, 16(a1)
                  mulw         t2, zero, zero
                  lw           zero, 3(a1)
                  xor          s1, zero, zero
                  lh           t6, 11(a1)
                  csrrci       t2, 0x340, 0
                  lb           t2, -6(a1)
                  lbu          s2, 15(a1)
                  c.srli       s1, 23
                  lbu          zero, 1(a1)
                  slt          s1, s1, t2
                  andi         s11, s2, 62
                  sub          s11, s1, t2
                  divu         zero, s1, t2
                  c.srli       s1, 13
                  lb           s1, 14(a1) #end riscv_hazard_instr_stream_6
sub_1_36:         jal          s6, 0f
0:                jal          t1, 12f
1:                jal          gp, 8f
2:                jal          ra, 1b
3:                c.j          11f
4:                jal          t3, 10f
5:                c.j          2b
6:                c.j          5b
7:                jal          t1, 9f
8:                c.j          15f
9:                jal          t1, 13f
10:               c.j          19f
11:               c.j          6b
12:               jal          ra, 18f
13:               c.j          14f
14:               c.j          17f
15:               jal          tp, 16f
16:               c.j          7b
17:               c.j          20f
18:               jal          a5, 4b
19:               jal          t1, 3b
20:               csrrs        tp, 0x340, zero
                  la           s11, region_1+345 #start load_store_instr_stream_0
                  la           t1, region_0+1044 #start load_store_instr_stream_1
                  sh           s8, 51(s11)
                  lbu          s0, 902(t1)
                  lbu          ra, 12(s11)
                  lb           s1, 924(t1)
                  ld           gp, -1028(t1)
                  sb           s2, 20(s11)
                  lb           s6, 606(t1)
                  sd           s4, 508(t1)
                  lb           t4, 54(s11)
                  lbu          s1, -521(t1)
                  lb           a2, -543(t1)
                  lb           ra, 919(t1)
                  lbu          a7, 528(t1)
                  lb           t6, -349(t1) #end load_store_instr_stream_1
                  lhu          s8, -55(s11) #end load_store_instr_stream_0
                  la           sp, region_1+444 #start riscv_load_store_hazard_instr_stream_14
                  lb           tp, 15(sp)
                  lbu          s5, 15(sp)
                  lb           a5, 15(sp)
                  lb           ra, 15(sp)
                  lb           s1, 15(sp)
                  lb           t5, 15(sp)
                  sb           s2, 15(sp)
                  mulhu        t6, t6, a1
                  sb           a4, 15(sp)
                  sb           a6, 15(sp)
                  sb           t6, 15(sp)
                  lbu          a6, 15(sp)
                  lb           t1, 15(sp)
                  sb           a3, 15(sp)
                  fence
                  sb           s11, 15(sp)
                  lbu          a5, 15(sp)
                  lb           t2, 15(sp)
                  lb           a5, 15(sp)
                  lb           t4, 15(sp) #end riscv_load_store_hazard_instr_stream_14
sub_1_27:         jal          s6, 7f
0:                c.j          21f
1:                jal          ra, 18f
2:                c.j          11f
3:                c.j          2b
4:                c.j          0b
5:                jal          s10, 16f
6:                c.j          23f
7:                jal          t1, 14f
8:                jal          s1, 6b
9:                jal          ra, 20f
10:               jal          ra, 8b
11:               jal          ra, 19f
12:               jal          s3, 10b
13:               jal          a6, 12b
14:               c.j          15f
15:               c.j          22f
16:               jal          ra, 13b
17:               c.j          4b
18:               c.j          5b
19:               jal          a6, 9b
20:               jal          sp, 17b
21:               c.j          1b
22:               c.j          3b
23:               csrrci       s3, 0x340, 26
                  la           s2, region_1+1500 #start riscv_load_store_hazard_instr_stream_5
                  lb           a6, 13(s2)
                  lhu          zero, -12(s2)
                  sb           ra, -8(s2)
                  lbu          a4, 3(s2)
                  csrrs        t2, 0x340, a6
                  lbu          a1, 3(s2)
                  lb           t3, -3(s2)
                  lhu          t1, -10(s2)
                  lb           s1, -10(s2)
                  sb           s2, -10(s2)
                  sb           a1, -13(s2)
                  lb           sp, -15(s2)
                  lb           t3, -15(s2)
                  lb           a5, -15(s2)
                  sb           ra, -15(s2)
                  lhu          s0, -10(s2)
                  sb           s7, -10(s2)
                  lhu          s6, 14(s2) #end riscv_load_store_hazard_instr_stream_5
                  la           a2, region_0+1818 #start riscv_load_store_hazard_instr_stream_9
                  remuw        t4, s5, s9
                  sh           s1, 52(a2)
                  lb           tp, -4(a2)
                  divu         a6, t4, s0
                  lb           sp, 9(a2)
                  sb           t1, 9(a2)
                  divu         tp, s11, t6
                  csrrci       ra, 0x340, 0
                  subw         gp, s8, a3
                  lbu          a7, 9(a2)
                  lbu          s2, 9(a2)
                  sb           s8, -11(a2)
                  lb           a4, -11(a2)
                  remw         s0, s10, s10
                  lb           a4, -11(a2)
                  slti         s0, t5, 1432
                  lbu          s5, -11(a2) #end riscv_load_store_hazard_instr_stream_9
                  la           s1, region_0+1939 #start load_store_instr_stream_2
                  la           s5, region_0+236 #start load_store_instr_stream_1
                  lb           t6, 1658(s5)
                  lb           a7, -8(s1)
                  la           a4, region_0+1744 #start load_store_instr_stream_0
                  sh           tp, -1(s1)
                  lb           t2, 1270(s5)
                  lbu          s3, 12(s1)
                  lhu          t6, -5(s1)
                  sb           s0, 1291(s5)
                  lb           s3, 15(s1)
                  lbu          s6, -227(a4)
                  lh           t2, -190(a4)
                  lbu          s3, 251(s5)
                  c.sw         a5, 48(a4)
                  lbu          t1, 12(s1)
                  sb           t4, -171(a4)
                  sh           sp, -196(a4)
                  lb           t2, -172(s5)
                  lb           zero, 47(a4)
                  lbu          s6, 110(a4)
                  lh           zero, 874(s5)
                  lbu          a0, -214(a4)
                  lbu          sp, -6(s1)
                  sb           t6, 119(s5)
                  sb           a7, -194(a4)
                  lbu          t6, 689(s5) #end load_store_instr_stream_1
                  sb           s0, 2(s1) #end load_store_instr_stream_2
                  lh           zero, -166(a4) #end load_store_instr_stream_0
                  la           t4, region_1+1447 #start load_store_instr_stream_2
                  la           ra, region_1+1917 #start load_store_instr_stream_1
                  la           t3, region_1+1439 #start load_store_instr_stream_0
                  lw           s1, -345(ra)
                  lh           t5, -451(ra)
                  lb           t2, 7(t4)
                  lbu          s1, 15(t3)
                  lbu          a3, -1881(ra)
                  sb           s0, -1604(ra)
                  lb           t6, 15(t4)
                  lbu          s1, -1(t3)
                  lbu          s9, -1071(ra)
                  sw           s1, -3(t4)
                  lb           s3, -14(t3)
                  lbu          s9, -10(t3)
                  lbu          tp, -9(t4)
                  sb           a6, -138(ra)
                  sh           a3, 13(t4)
                  lbu          a5, -1915(ra)
                  lb           s2, -314(ra)
                  sh           gp, 13(t4)
                  lh           s5, -15(t3)
                  sb           a6, 2(t4) #end load_store_instr_stream_2
                  lb           s11, -962(ra) #end load_store_instr_stream_1
                  lbu          s2, 2(t3) #end load_store_instr_stream_0
                  addi         t1, zero, 1 #init loop 1 counter
                  sllw         a4, t0, s7
                  addi         a7, zero, 11 #init loop 1 limit
                  c.lui        t4, 24
sub_1_106_1_t:    c.lui        ra, 23
                  csrrs        ra, 0x340, s1
                  remu         a5, s11, t6
                  addi         t1, t1, 1 #update loop 1 counter
                  c.addi4spn   a4, sp, 80
                  remuw        s11, a7, s5
                  addi         a0, zero, 2 #init loop 0 counter
                  addi         s2, zero, 14 #init loop 0 limit
                  c.mv         s6, t5
                  c.addi       t3, -1
                  sub          ra, gp, s11
                  c.addiw      a4, 16
sub_1_106_0_t:    addw         s1, s8, sp
                  lui          gp, 868733
                  andi         t3, s7, -1896
                  mulw         s5, zero, t0
                  xor          a5, t5, t2
                  auipc        t4, 1022783
                  mulw         s3, a3, s9
                  c.addi16sp   sp, 48
                  c.andi       a1, 28
                  c.mv         t6, s2
                  addi         a0, a0, 2 #update loop 0 counter
                  c.srli       s0, 3
                  bltu         a0, s2, sub_1_106_0_t #branch for loop 0
                  nop
                  bltu         t1, a7, sub_1_106_1_t #branch for loop 1
                  c.addw       s1, a2
                  la           s5, region_0+1092 #start load_store_instr_stream_0
                  la           t4, region_1+971 #start load_store_instr_stream_1
                  lbu          s2, -9(s5)
                  lb           a3, 54(t4)
                  lbu          t1, -23(t4)
                  sb           a7, 14(s5)
                  sh           ra, 99(t4)
                  lb           s11, 15(s5)
                  lh           s0, -125(t4)
                  lb           s10, 6(s5)
                  sh           a7, 14(s5)
                  lbu          t6, 13(s5)
                  sh           s0, -57(t4)
                  lhu          t6, -135(t4)
                  sh           a7, 2(s5)
                  lbu          s9, 230(t4) #end load_store_instr_stream_1
                  sw           ra, -12(s5)
                  lbu          zero, 5(s5) #end load_store_instr_stream_0
                  la           a4, region_0+1354 #start load_store_instr_stream_1
                  sw           t5, 282(a4)
                  la           t3, region_1+323 #start load_store_instr_stream_0
                  lbu          t2, 601(a4)
                  sb           t2, 304(t3)
                  lhu          sp, 202(a4)
                  lb           s9, 371(a4)
                  lbu          a0, 900(t3)
                  sh           zero, -24(a4)
                  lh           s6, 715(t3)
                  lb           s9, -536(a4)
                  sb           t5, -581(a4)
                  lb           t6, 961(t3)
                  lb           t5, -51(a4) #end load_store_instr_stream_1
                  sb           a4, 1018(t3)
                  lbu          s3, 68(t3)
                  lb           a0, 1528(t3)
                  lbu          gp, -264(t3) #end load_store_instr_stream_0
sub_1_41:         jal          s6, 11f
0:                jal          sp, 9f
1:                jal          sp, 12f
2:                c.j          15f
3:                c.j          4f
4:                jal          ra, 6f
5:                jal          ra, 13f
6:                jal          t2, 7f
7:                c.j          14f
8:                c.j          1b
9:                c.j          8b
10:               jal          gp, 5b
11:               c.j          10b
12:               c.j          2b
13:               c.j          3b
14:               c.j          0b
15:               c.addi16sp   sp, -16
                  la           sp, region_0+45 #start riscv_load_store_rand_instr_stream_13
                  lh           t4, -9(sp)
                  c.srli       a3, 23
                  andi         a2, s7, -1801
                  c.addi       s6, -1
                  lb           a1, -13(sp)
                  divu         s1, t2, t0
                  sb           a4, -9(sp)
                  mulhu        a1, sp, s11
                  lb           s5, 14(sp)
                  lb           s6, 16(sp)
                  sb           t5, -16(sp)
                  lhu          s10, -15(sp)
                  lbu          s6, 13(sp)
                  addw         gp, s9, s3
                  sb           ra, 16(sp)
                  c.mv         t3, s5
                  lb           s0, 9(sp)
                  add          s9, s5, a2
                  csrrs        a4, 0x340, s5
                  sb           zero, -11(sp)
                  xor          s0, t1, a1
                  mulhsu       s1, a0, zero
                  sltu         t6, a6, t3
                  sb           t6, -1(sp)
                  srliw        gp, a3, 18
                  sraiw        a5, a7, 6
                  csrrci       s6, 0x340, 12
                  subw         s5, s6, a1
                  sll          a5, a3, s1
                  csrrw        a2, 0x340, s5
                  sb           s6, 2(sp)
                  c.subw       a3, s1
                  lb           a3, 3(sp)
                  mulw         a5, a4, s10
                  srai         a0, s9, 17
                  sb           a2, -4(sp)
                  c.lui        t5, 12
                  sb           a4, 2(sp)
                  lbu          s3, -4(sp)
                  lbu          a2, 7(sp)
                  sb           zero, 16(sp)
                  lhu          s11, 5(sp)
                  lb           s9, 0(sp)
                  sb           s6, 6(sp)
                  c.or         s1, s1
                  sb           s11, -14(sp)
                  c.subw       a1, a5
                  lb           a0, 12(sp)
                  addiw        a4, tp, 445
                  sh           s0, -1(sp)
                  lbu          a1, -10(sp)
                  lb           gp, -4(sp)
                  sh           s8, 11(sp) #end riscv_load_store_rand_instr_stream_13
                  la           t1, region_0+704 #start load_store_instr_stream_0
                  la           s9, region_0+1415 #start load_store_instr_stream_3
                  la           ra, region_0+631 #start load_store_instr_stream_1
                  la           a0, region_0+1609 #start load_store_instr_stream_4
                  lb           t4, -78(ra)
                  lb           gp, -55(s9)
                  la           a1, region_0+1875 #start load_store_instr_stream_2
                  sh           t3, 71(ra)
                  lb           zero, 21(a0)
                  sh           t3, -1309(s9)
                  lbu          s0, 114(a0)
                  sh           t0, -761(s9)
                  lbu          s1, 238(a0)
                  lbu          zero, -196(a0)
                  lbu          a4, 17(t1)
                  sb           a5, -130(ra)
                  lbu          a3, 82(a1)
                  lb           s0, -51(t1)
                  lb           s5, -133(ra)
                  lb           s10, -215(a0)
                  lb           t2, -122(a1)
                  sb           a0, -216(ra)
                  sb           s1, 116(a0)
                  sb           s8, -275(s9)
                  lb           t4, -170(a1)
                  sb           s5, -200(a1)
                  sw           t0, -387(s9)
                  lbu          a4, 228(ra)
                  lw           gp, 235(a0)
                  lbu          tp, 235(s9)
                  lbu          gp, 187(ra)
                  lb           a3, 100(a1) #end load_store_instr_stream_2
                  sb           s0, -56(a0)
                  sb           s11, -27(t1)
                  sb           gp, 160(ra)
                  sb           a0, -96(a0)
                  sb           t2, -27(t1)
                  lbu          a5, 142(ra) #end load_store_instr_stream_1
                  lbu          a3, 61(a0) #end load_store_instr_stream_4
                  lb           s5, -1147(s9) #end load_store_instr_stream_3
                  lb           a7, -2(t1) #end load_store_instr_stream_0
                  la           tp, region_1+762 #start load_store_instr_stream_1
                  sw           a7, -2(tp)
                  sh           a1, -50(tp)
                  la           s3, region_0+1572 #start load_store_instr_stream_0
                  lb           s9, -8(s3)
                  lbu          a1, 15(s3)
                  lbu          t3, 11(tp)
                  sb           a4, 10(s3)
                  lbu          t1, 28(tp)
                  lb           t4, 63(tp)
                  lb           s9, -59(tp) #end load_store_instr_stream_1
                  sb           s4, -11(s3)
                  lh           gp, 14(s3)
                  sb           s8, -5(s3) #end load_store_instr_stream_0
                  la           sp, region_1+1383 #start riscv_load_store_hazard_instr_stream_12
                  sb           s3, -96(sp)
                  c.or         a2, a1
                  sh           s5, 203(sp)
                  lbu          a6, 203(sp)
                  lh           a3, 203(sp)
                  lb           a2, -105(sp)
                  .4byte 0x00100073 # ebreak
                  sh           a0, -105(sp)
                  lhu          s3, 75(sp)
                  sb           a6, 203(sp)
                  lb           s10, 203(sp)
                  lh           s2, 203(sp)
                  lbu          s8, 193(sp)
                  c.andi       a5, -1
                  sltu         t3, zero, t4
                  lbu          a2, -205(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           tp, region_1+1210 #start riscv_load_store_rand_instr_stream_5
                  c.add        s1, s10
                  srlw         s5, s7, t2
                  .4byte 0x00100073 # ebreak
                  sraiw        a1, sp, 22
                  csrrw        t3, 0x340, a4
                  mulw         a5, a4, s2
                  rem          s8, t6, s3
                  lbu          a5, -1(tp)
                  srlw         t1, a2, s2
                  sb           sp, 8(tp)
                  c.andi       a4, -1
                  lb           t2, 15(tp)
                  nop
                  lhu          s9, -16(tp)
                  srlw         a5, a0, a6
                  c.li         a0, -1
                  c.srai       a3, 6
                  lbu          s2, -10(tp)
                  c.nop
                  lh           a5, -4(tp)
                  remw         sp, s6, s7
                  lb           s9, 5(tp)
                  sb           a7, -4(tp)
                  sb           s8, 0(tp)
                  c.addi       s9, -1
                  lhu          s8, 4(tp)
                  sb           s2, 10(tp)
                  andi         s10, t1, 1484
                  addw         sp, t1, a5
                  lbu          a3, 11(tp) #end riscv_load_store_rand_instr_stream_5
                  la           t1, region_0+1990 #start load_store_instr_stream_0
                  lh           s5, -482(t1)
                  la           s9, region_1+994 #start load_store_instr_stream_1
                  lbu          s3, -531(t1)
                  lbu          t3, -3(s9)
                  lw           s10, -1538(t1)
                  sb           a7, -7(s9)
                  sd           s5, -10(s9)
                  sd           s0, -1718(t1)
                  lh           a7, -14(s9)
                  lbu          a3, -5(s9)
                  lh           s11, 14(s9)
                  lb           s3, -1904(t1)
                  lbu          a5, 5(s9)
                  sb           a2, -1073(t1)
                  sb           t6, -11(s9) #end load_store_instr_stream_1
                  lh           s3, -470(t1)
                  lb           zero, -1803(t1) #end load_store_instr_stream_0
                  la           s2, region_1+1725 #start riscv_hazard_instr_stream_3
                  sb           s8, -16(s2)
                  subw         s11, zero, s1
                  lh           s8, -5(s2)
                  remw         s1, a2, s1
                  sb           s11, 4(s2)
                  lb           a2, 5(s2)
                  sb           s8, -3(s2)
                  sltiu        zero, s1, 1676
                  fence.i
                  lb           s1, 2(s2)
                  sh           s11, 3(s2)
                  slliw        a7, s1, 5
                  srlw         a2, a2, s11
                  lwu          s1, 3(s2)
                  lbu          a7, -7(s2)
                  sb           a7, -1(s2)
                  lb           s8, 11(s2)
                  sh           s11, 5(s2)
                  div          s11, s8, s1
                  lb           a2, 4(s2)
                  sb           a7, 8(s2)
                  ori          s11, s8, -1621
                  lb           s1, -2(s2)
                  add          s8, s8, s11
                  lwu          zero, 11(s2)
                  sw           a2, 11(s2)
                  sh           a7, -13(s2)
                  lb           s11, -2(s2)
                  lb           a7, 2(s2)
                  c.mv         s8, a2
                  c.or         a2, a2
                  sb           s8, 2(s2)
                  lbu          s11, 8(s2) #end riscv_hazard_instr_stream_3
                  la           s2, region_0+686 #start riscv_load_store_rand_instr_stream_4
                  csrrsi       a6, 0x340, 0
                  div          a3, a4, t5
                  srlw         zero, a4, t6
                  c.srai       a0, 20
                  lbu          t4, 14(s2)
                  sb           s1, 16(s2)
                  sra          t6, a0, t5
                  sh           s1, 6(s2)
                  fence.i
                  lhu          s0, 4(s2)
                  lb           s9, 10(s2)
                  c.xor        a1, s0
                  sltiu        a1, s11, -1666
                  c.subw       a2, a0
                  lhu          t1, 0(s2)
                  sb           gp, -7(s2)
                  c.addi4spn   s0, sp, 320
                  sb           a5, -7(s2)
                  lhu          s0, -4(s2)
                  or           t5, s6, a0
                  sb           t3, 5(s2)
                  lbu          ra, -7(s2)
                  lhu          sp, 0(s2)
                  lhu          a4, 14(s2)
                  csrrwi       ra, 0x340, 10
                  and          t3, a1, t6
                  addiw        a2, a0, -1729
                  remuw        t3, zero, a0
                  lh           t5, 10(s2)
                  slti         a0, a6, -94
                  lbu          t3, 8(s2)
                  lhu          a4, 4(s2)
                  lh           t4, 2(s2)
                  sraw         a7, a3, s3
                  andi         s11, a3, 632
                  c.slli       a7, 1
                  sb           ra, -15(s2)
                  lbu          s8, 13(s2)
                  sb           t4, -16(s2)
                  lb           t4, -3(s2)
                  mulh         s10, zero, s2
                  sb           t5, -1(s2)
                  mulhu        t5, a3, t0
                  c.mv         t5, a6
                  lb           s6, 13(s2) #end riscv_load_store_rand_instr_stream_4
                  addi         a0, zero, 4 #init loop 0 counter
                  c.slli       a5, 27
                  addi         t6, zero, 11 #init loop 0 limit
                  c.sub        a4, s1
                  andi         a5, s10, -725
sub_1_96_0_t:     c.or         a5, s1
                  .4byte 0x00100073 # ebreak
                  addiw        s2, t6, -42
                  slt          a5, a5, s11
                  addi         a0, a0, 8 #update loop 0 counter
                  sra          s10, s6, s7
                  sltu         tp, s2, a3
                  bltu         a0, t6, sub_1_96_0_t #branch for loop 0
                  csrrs        t1, 0x340, s4
                  la           sp, region_0+1425 #start load_store_instr_stream_0
                  lb           t5, 8(sp)
                  la           s9, region_0+849 #start load_store_instr_stream_2
                  lhu          t5, -5(s9)
                  la           a2, region_0+1771 #start load_store_instr_stream_1
                  sb           s7, -15(sp)
                  lhu          a5, -1255(a2)
                  lbu          a1, 192(a2)
                  lbu          s5, -15(s9)
                  sb           gp, 14(s9)
                  lb           s3, 15(sp)
                  sb           s4, 155(a2)
                  lh           s1, 9(s9)
                  lbu          s1, -11(s9)
                  lbu          a1, -884(a2)
                  lb           s8, 8(sp)
                  sh           s10, 5(s9)
                  lh           a0, -15(s9)
                  lb           s11, 16(sp)
                  lw           t6, -1411(a2)
                  lwu          s2, -1267(a2)
                  lb           s1, -1332(a2) #end load_store_instr_stream_1
                  lb           a0, -8(sp)
                  lb           s8, -8(s9)
                  sb           a7, -6(s9)
                  lbu          ra, -12(sp)
                  lh           a0, 7(s9) #end load_store_instr_stream_2
                  sb           t5, 4(sp)
                  lh           s0, 5(sp) #end load_store_instr_stream_0
                  la           s9, region_0+1271 #start riscv_load_store_rand_instr_stream_2
                  lb           a3, 11(s9)
                  lbu          a3, -58(s9)
                  lbu          t3, -60(s9)
                  lhu          t3, 7(s9)
                  sh           s9, 43(s9)
                  sb           s10, 47(s9)
                  subw         s10, s3, s4
                  lbu          s10, -63(s9)
                  xor          t1, t4, s9
                  c.add        tp, a0
                  slli         a2, s0, 41
                  lbu          a2, 62(s9)
                  lbu          a4, -11(s9)
                  lb           s10, -64(s9)
                  lwu          t4, 9(s9)
                  c.sub        a5, a0
                  .4byte 0x00100073 # ebreak
                  csrrci       a3, 0x340, 3
                  lbu          s1, 62(s9)
                  lw           a7, 13(s9)
                  sw           t2, -27(s9)
                  sb           zero, -16(s9)
                  lh           gp, -39(s9)
                  c.addiw      s10, 12
                  lb           a7, -38(s9)
                  auipc        a0, 471073
                  mulh         ra, t2, s8
                  sh           a0, -45(s9)
                  sh           t4, 43(s9)
                  sb           a5, -59(s9)
                  lb           a7, -60(s9)
                  lb           s1, 61(s9)
                  lbu          a4, 27(s9)
                  lb           ra, -38(s9)
                  mul          t4, a7, s9
                  sh           a6, 19(s9)
                  sra          t2, s10, s2
                  sh           t3, 15(s9)
                  sb           s5, -60(s9)
                  sb           t0, 43(s9)
                  lb           tp, -8(s9) #end riscv_load_store_rand_instr_stream_2
                  la           t1, region_0+1935 #start load_store_instr_stream_1
                  la           a7, region_0+21 #start load_store_instr_stream_0
                  sb           s10, 200(a7)
                  sb           s3, 2(t1)
                  lbu          s6, 16(t1)
                  lbu          t3, -8(t1)
                  la           a0, region_0+1861 #start load_store_instr_stream_2
                  lw           t2, -3(t1)
                  lb           ra, -52(a0)
                  lbu          t5, 213(a7)
                  sh           s7, -21(a0)
                  sh           t3, -57(a0)
                  lhu          s8, -5(t1)
                  sb           s5, 6(t1)
                  lb           a5, -16(a0)
                  sb           s7, 10(t1)
                  sh           a6, 61(a0)
                  lbu          s1, 239(a7)
                  sb           a5, 0(t1)
                  sb           gp, 5(t1)
                  sb           tp, 32(a7)
                  lb           ra, -50(a0)
                  lbu          s8, -1(t1) #end load_store_instr_stream_1
                  lbu          s1, 44(a0) #end load_store_instr_stream_2
                  lb           tp, 194(a7) #end load_store_instr_stream_0
                  la           t4, region_0+970 #start load_store_instr_stream_1
                  lbu          s10, 177(t4)
                  la           t5, region_0+987 #start load_store_instr_stream_2
                  sb           t4, 0(t5)
                  la           a3, region_0+819 #start load_store_instr_stream_0
                  sw           a2, 5(t5)
                  lb           t2, -227(t4)
                  sh           zero, 5(t5)
                  sw           s7, 917(a3)
                  sb           s9, 8(t5)
                  sb           t4, 3(t5)
                  sb           s4, -139(t4)
                  sb           s4, -10(t5)
                  lbu          s3, 330(a3)
                  sb           t6, -87(t4)
                  lbu          a1, -93(t4)
                  lb           ra, -8(t5)
                  lbu          gp, 3(t5)
                  sh           t3, -405(a3)
                  lw           t1, 13(t5)
                  lb           ra, -252(t4)
                  sb           s9, -698(a3)
                  lbu          a6, 142(t4)
                  sh           t6, -215(a3)
                  lhu          s3, -34(t4) #end load_store_instr_stream_1
                  lbu          a4, -3(t5) #end load_store_instr_stream_2
                  lb           ra, 1168(a3) #end load_store_instr_stream_0
                  la           t1, region_1+529 #start riscv_hazard_instr_stream_17
                  sb           s6, 32(t1)
                  c.subw       a5, a0
                  srli         s6, tp, 46
                  lbu          gp, -62(t1)
                  csrrs        s6, 0x340, gp
                  lh           a0, 55(t1)
                  c.li         t3, 31
                  lbu          a0, -6(t1)
                  c.and        a0, a0
                  lhu          t3, 47(t1)
                  lbu          a0, 50(t1)
                  remuw        tp, gp, a0
                  lbu          gp, -5(t1)
                  lb           tp, 22(t1)
                  lb           gp, -38(t1)
                  lw           t3, -13(t1)
                  fence
                  lbu          t3, -29(t1)
                  lb           t3, -15(t1)
                  lwu          a5, 7(t1)
                  lb           tp, 5(t1)
                  c.and        a0, a5
                  addi         a5, s6, -522
                  lbu          a0, -42(t1)
                  lbu          a5, -18(t1)
                  andi         a5, tp, -389
                  sb           a5, 50(t1)
                  srli         tp, tp, 51
                  remu         a0, t3, a5
                  c.li         gp, -1
                  sra          s6, t3, a5
                  c.sub        a5, a0
                  remu         t3, a5, s6
                  lbu          t3, -37(t1)
                  lb           s6, -58(t1) #end riscv_hazard_instr_stream_17
                  la           t3, region_1+1134 #start load_store_instr_stream_0
                  lb           s1, 169(t3)
                  sb           s7, -2(t3)
                  la           a2, region_0+121 #start load_store_instr_stream_1
                  lwu          s2, -254(t3)
                  lb           t2, -71(a2)
                  lb           a7, -162(t3)
                  lb           tp, 410(a2)
                  sh           s1, -212(t3)
                  lb           gp, 514(a2)
                  sw           t5, 343(a2)
                  lh           gp, 110(t3)
                  lbu          s9, 93(a2) #end load_store_instr_stream_1
                  lb           t2, -65(t3) #end load_store_instr_stream_0
                  addi         a3, zero, -5 #init loop 0 counter
                  divw         a7, ra, a6
                  c.li         t2, 13
                  addi         gp, zero, -4 #init loop 0 limit
                  sltiu        t6, t1, 90
                  csrrs        ra, 0x340, s4
                  rem          a7, t0, t6
                  csrrwi       a1, 0x340, 9
sub_1_102_0_t:    mulhsu       a0, a3, a3
                  addi         a3, a3, 7 #update loop 0 counter
                  divuw        s10, a4, t5
                  c.srai       a0, 24
                  c.addiw      s11, 7
                  blt          a3, gp, sub_1_102_0_t #branch for loop 0
                  srl          s1, t2, s8
                  c.sub        a5, s0
                  div          tp, a7, s9
                  c.addw       a2, a5
                  divu         a4, a5, a6
                  sltu         t4, s3, t0
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a0, sp, 48
                  srliw        ra, a5, 14
                  addiw        a3, s4, -417
                  auipc        t1, 267720
                  blt          t2, s3, 24f
                  c.addi16sp   sp, -16
                  mulh         t1, a1, a5
                  or           s6, a3, t2
                  fence.i
                  sllw         a7, t6, t4
                  fence
                  sltiu        a2, s1, -2042
                  slti         s5, t6, 485
                  divuw        t2, t6, a0
                  srai         s3, s2, 12
                  slli         s2, s6, 22
                  fence
                  xor          s6, t6, tp
24:               blt          a1, sp, 43f
                  c.beqz       s0, 32f
                  mulhsu       s2, s11, a7
                  sub          s8, s8, t6
                  c.xor        a5, s1
                  divuw        a4, s4, a6
                  remu         s10, zero, gp
                  c.xor        a0, a1
32:               andi         a2, s8, 824
                  srliw        t2, a6, 19
                  c.slli       t2, 2
                  mulhsu       sp, t0, tp
                  csrrci       t2, 0x340, 0
                  ori          s1, s9, 1328
                  slliw        t2, a7, 16
                  divw         a6, t6, s3
                  srl          s0, a7, s10
                  c.addw       s1, a5
                  c.mv         s3, a6
43:               bge          sp, t1, 46f
                  addw         a6, a7, gp
                  c.srli       a2, 28
46:               slti         s0, a1, 1545
                  bne          s6, a0, 63f
                  fence
                  div          t5, gp, s1
                  sltiu        s0, s7, 1480
                  lui          a7, 153752
                  addiw        s3, t0, -1917
                  lui          a4, 396323
                  bge          ra, a4, 67f
                  sltu         s1, t6, s11
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a1, sp, 144
                  divw         s5, tp, t4
                  sllw         s5, sp, s10
                  sraiw        a0, s8, 27
                  mulhsu       s5, zero, a1
                  ori          a7, a1, -248
63:               slliw        sp, t6, 6
                  csrrci       s9, 0x340, 0
                  subw         t2, a3, t0
                  mulh         a6, s2, s7
67:               ori          ra, s2, -1175
                  c.srai       s0, 22
                  mul          a1, sp, s3
                  c.or         a2, a2
                  mulh         s9, s4, sp
                  bltu         t6, a7, 88f
                  blt          s6, t5, 86f
                  div          t1, t3, sp
                  csrrw        t1, 0x340, s4
                  csrrw        a7, 0x340, a0
                  srl          a3, t4, gp
                  csrrci       s3, 0x340, 22
                  sraiw        a5, s4, 24
                  sll          s1, s8, t0
                  c.xor        a4, a3
                  c.addiw      s8, -1
                  c.addi16sp   sp, 176
                  beq          s10, t4, 95f
                  c.xor        a0, a5
86:               c.nop
                  subw         gp, s1, t2
88:               c.sub        a0, a2
                  addiw        t4, sp, -1436
                  slti         t6, gp, 48
                  c.srli       a2, 20
                  c.slli       s2, 21
                  fence.i
                  bne          t4, s5, 95f
95:               and          zero, ra, a0
                  csrrs        t5, 0x340, s9
                  c.addi       sp, 17
                  c.slli       ra, 12
                  bne          t4, a6, 101f
                  c.ebreak;c.nop;
101:              add          s6, t0, s8
                  c.bnez       a4, 111f
                  remw         t5, a2, s3
                  c.addi       s8, -1
                  c.addiw      a6, 27
                  andi         t3, t5, -1962
                  sltu         a3, t3, t6
                  fence.i
                  divw         a7, ra, s9
                  divuw        s9, a4, gp
111:              srli         a5, a7, 21
                  .4byte 0x00100073 # ebreak
                  blt          t3, t5, 133f
                  sra          t1, s5, a4
                  c.addiw      tp, -1
                  c.or         a3, a3
                  srl          t4, s6, a3
                  c.addi       tp, 12
                  sra          zero, a7, t1
                  csrrs        a7, 0x340, s5
                  srliw        sp, a5, 22
                  c.or         a3, a1
                  c.add        a3, s11
                  subw         s0, a4, t2
                  slli         a4, gp, 27
                  div          ra, a1, s0
                  c.and        a4, a3
                  c.addi4spn   a2, sp, 976
                  slliw        t5, a3, 16
                  remu         s5, s3, tp
                  mulhu        t6, t0, t3
                  c.lui        s11, 15
133:              remw         t2, s10, t4
                  slli         a1, a0, 34
                  sraw         t3, s11, s7
                  ori          s2, s4, 777
                  c.lui        s11, 14
                  srai         gp, a7, 5
                  mulhu        ra, s2, s5
                  c.bnez       a5, 150f
                  csrrsi       t1, 0x340, 2
                  remu         s3, a1, s2
                  csrrci       a6, 0x340, 0
                  csrrw        a4, 0x340, s6
                  c.srli       a0, 23
                  div          s3, s7, s3
                  csrrw        a6, 0x340, s3
                  sraiw        s6, gp, 25
                  slti         s11, tp, 675
150:              c.srli       s0, 11
                  c.nop
                  c.mv         a5, t0
                  subw         s6, s1, t4
                  div          t1, a0, s2
                  c.subw       a4, s1
                  lui          a0, 510184
                  bne          s0, sp, 174f
                  srli         t3, s4, 54
                  c.addi16sp   sp, 288
                  divw         gp, t3, t2
                  csrrs        t6, 0x340, tp
                  andi         t4, a7, 1358
                  c.andi       a5, -1
                  bgeu         t5, t2, 169f
                  andi         s8, a0, 1726
                  bgeu         t3, a6, 182f
                  mulw         a4, a2, s11
                  addw         t3, s9, t6
169:              mulhsu       a3, gp, ra
                  la           s10, region_1+183 #start load_store_instr_stream_0
                  la           t2, region_0+372 #start load_store_instr_stream_1
                  lb           tp, 40(s10)
                  sb           a2, -201(t2)
                  lhu          a1, -19(s10)
                  lbu          gp, 48(t2)
                  sb           a2, -52(s10)
                  lb           s1, 873(t2)
                  sb           s4, 5(s10)
                  lb           s8, -62(s10)
                  sb           a5, 60(s10)
                  lhu          s11, 3(s10)
                  lbu          s5, 767(t2)
                  lbu          t4, -47(s10)
                  sb           t0, 850(t2)
                  sb           a7, -34(s10)
                  sh           s8, -270(t2)
                  lbu          sp, 1085(t2) #end load_store_instr_stream_1
                  lbu          s1, -17(s10) #end load_store_instr_stream_0
                  fence.i
                  remw         a4, s11, s11
                  add          a1, sp, s6
                  andi         sp, s2, 820
174:              addw         s3, t0, t6
                  addiw        s5, s2, -1456
                  or           s10, a1, a0
                  csrrsi       s3, 0x340, 0
                  c.lui        a6, 31
                  c.srai       s1, 3
                  sllw         s10, gp, s1
                  sltu         a3, t5, s10
182:              srliw        gp, t4, 31
                  srl          a5, t5, t5
                  c.add        gp, s11
                  c.slli       a5, 23
                  remw         s3, sp, t5
                  c.add        a2, s1
                  mul          s0, s2, s7
                  remuw        s11, t4, a5
                  c.srai       a4, 16
                  fence.i
                  bltu         s11, s3, 196f
                  mulhu        t1, s4, a3
                  sraw         a3, a4, tp
                  fence.i
196:              divu         sp, ra, s2
                  srl          a7, sp, t0
                  c.addi16sp   sp, 80
                  srliw        a0, t4, 21
                  csrrc        t5, 0x340, s4
                  auipc        s10, 596873
                  c.addi4spn   s1, sp, 832
                  subw         a4, a3, t5
                  sub          gp, s0, s0
                  c.srli       a5, 26
                  c.ebreak;c.nop;
                  slt          a1, t4, ra
                  addw         s10, s2, s3
                  c.slli       sp, 23
                  remw         a2, s7, zero
                  mul          tp, zero, a0
                  slli         a4, s1, 62
                  c.addi4spn   a3, sp, 288
                  bgeu         s6, a5, 227f
                  c.xor        s1, a5
                  slli         t2, sp, 28
                  srliw        s0, a3, 30
                  blt          a6, tp, 236f
                  csrrs        t2, 0x340, s11
                  sllw         s11, a1, t2
                  beq          s5, t2, 225f
                  c.nop
                  remuw        sp, ra, s11
                  fence
225:              remuw        a2, ra, s3
                  srai         s3, s2, 6
227:              slliw        s2, t5, 31
                  divw         a3, s1, a4
                  la           a1, region_1+1214 #start load_store_instr_stream_1
                  la           sp, region_1+1857 #start load_store_instr_stream_0
                  sb           s8, 6(sp)
                  sb           s3, -10(a1)
                  sw           s2, 59(sp)
                  lh           t1, 0(a1)
                  lb           s10, -35(sp)
                  lb           s11, 11(a1)
                  lbu          a7, 6(sp)
                  lb           a5, 3(a1)
                  sb           t0, 26(sp)
                  lhu          a4, 21(sp)
                  sb           s7, -13(a1)
                  lb           a7, -11(a1)
                  lbu          s2, 44(sp)
                  lb           tp, 0(a1) #end load_store_instr_stream_1
                  sb           s9, -20(sp) #end load_store_instr_stream_0
                  .4byte 0x00100073 # ebreak
                  addi         s10, s2, 974
                  c.mv         t3, gp
                  beq          zero, gp, 241f
                  remu         a1, a2, s3
                  blt          s7, zero, 249f
                  divw         s10, sp, ra
236:              sltu         s11, a4, t6
                  c.addi4spn   a2, sp, 496
                  beq          a6, s9, 254f
                  sll          t3, s8, s9
                  sraiw        s0, s8, 7
241:              c.addi       a3, -1
                  csrrs        s3, 0x340, t0
                  csrrwi       tp, 0x340, 2
                  lui          t4, 736188
                  subw         s9, t6, a7
                  csrrsi       a7, 0x340, 0
                  ori          zero, a6, 1811
                  or           t6, zero, gp
249:              c.bnez       a5, 264f
                  div          s11, t5, ra
                  sll          sp, s6, s6
                  fence
                  srliw        t1, a7, 14
254:              slli         s9, s10, 50
                  csrrc        t1, 0x340, a6
                  srai         s9, t0, 42
                  addiw        s10, s5, -180
                  sltu         s8, s4, s6
                  c.or         a2, a1
                  srai         s2, s1, 55
                  srli         s6, tp, 44
                  c.andi       a2, -1
                  c.srli       a2, 28
264:              .4byte 0x00100073 # ebreak
                  and          a2, a1, s11
                  bne          a4, s4, 279f
                  srli         t3, s9, 8
                  csrrsi       a5, 0x340, 6
                  c.lui        s6, 11
                  and          s5, t2, s1
                  sltu         s2, a6, t0
                  c.beqz       a5, 283f
                  fence.i
                  fence
                  sltu         t3, t5, s11
                  sllw         s10, a5, t1
                  or           tp, gp, s6
                  c.addi       s10, -1
279:              c.slli       a2, 30
                  addw         a6, s7, s11
                  srai         t6, tp, 32
                  rem          a7, t0, t4
283:              addi         tp, gp, -674
                  nop
                  bgeu         s10, t1, 296f
                  sraw         a3, a0, a4
                  mulhu        s10, a5, gp
                  csrrci       ra, 0x340, 22
                  mulhsu       gp, s8, tp
                  srai         a6, t3, 23
                  xori         s0, s11, 1657
                  sraw         a3, t2, s5
                  c.li         t4, -1
                  srlw         s11, t4, t5
                  mulhsu       a1, s2, s9
296:              csrrci       t2, 0x340, 15
                  csrrsi       t5, 0x340, 0
                  slli         a2, gp, 59
                  csrrc        a0, 0x340, s5
                  lui          a3, 679424
                  mulhsu       s5, s4, t3
                  c.ebreak;c.nop;
                  c.beqz       s0, 320f
                  addi         s6, a6, 1658
                  c.addw       a0, a0
                  c.beqz       s1, 318f
                  c.srai       a4, 14
                  sltiu        gp, a7, -555
                  sra          sp, a1, s2
                  bne          s1, s6, 326f
                  c.add        a7, a3
                  c.beqz       a3, 331f
                  c.and        a5, s1
                  c.ebreak;c.nop;
                  bne          s2, s7, 330f
                  divu         a5, gp, s11
                  c.lui        a3, 14
318:              sltiu        tp, t0, -1206
                  c.slli       s5, 9
320:              mul          a0, s0, s0
                  subw         s9, a4, t1
                  slliw        s6, s8, 26
                  c.beqz       a4, 343f
                  .4byte 0x00100073 # ebreak
                  remu         t4, sp, a0
326:              c.addiw      s5, -1
                  addi         tp, t5, 80
                  c.add        t6, a0
                  c.beqz       a2, 345f
330:              c.lui        ra, 3
331:              auipc        a7, 98797
                  c.mv         t5, s3
                  rem          sp, s5, s6
                  c.and        a0, a4
                  div          s9, t5, s0
                  sltu         a4, s1, s2
                  sllw         s11, a3, t1
                  c.srai       a4, 25
                  c.subw       s0, s1
                  xor          a4, a7, s5
                  c.addi4spn   a2, sp, 704
                  bgeu         a3, s4, 344f
343:              fence
344:              slliw        a6, t2, 1
345:              srliw        t6, s4, 22
                  csrrw        s5, 0x340, s9
                  c.andi       a0, 12
                  mul          s0, t1, tp
                  c.addw       a0, a3
                  addiw        t5, a7, -1988
                  xor          gp, sp, s11
                  divw         a3, t4, sp
                  sllw         a3, s10, t3
                  c.mv         s11, t1
                  div          sp, s1, s5
                  fence.i
                  srl          gp, s11, gp
                  divw         a2, t4, s9
                  c.li         a1, -1
                  add          t3, t2, s5
                  bne          s2, s9, 374f
                  bne          s7, s7, 366f
                  blt          sp, s10, 374f
                  c.ebreak;c.nop;
                  addiw        s11, s3, -1867
366:              c.srai       a5, 21
                  c.nop
                  blt          a5, t0, 384f
                  c.mv         s5, t1
                  csrrs        s1, 0x340, a2
                  c.and        a3, s1
                  fence
                  sltiu        a3, s6, -1619
374:              c.addi16sp   sp, -16
                  andi         a7, s6, 804
                  auipc        t1, 325176
                  c.add        s11, t4
                  rem          t3, t6, s11
                  beq          s9, a4, 388f
                  bne          a6, s4, 389f
                  slliw        gp, a0, 2
                  andi         s0, gp, -667
                  andi         s2, s11, 962
384:              and          gp, a2, t2
                  c.or         a2, a2
                  csrrwi       s5, 0x340, 1
                  csrrs        t6, 0x340, a5
388:              divuw        t4, a3, ra
389:              mulhsu       s3, a2, a7
                  sub          s9, t5, s2
                  bgeu         s5, gp, 392f
392:              c.srli       a0, 10
                  c.subw       a3, a2
                  remu         t1, s4, s1
                  srai         ra, a6, 43
                  c.beqz       a0, 414f
                  divw         tp, gp, t5
                  bltu         t3, s8, 411f
                  fence
                  c.beqz       a3, 404f
                  srlw         s10, s4, s5
                  mul          s11, ra, a3
                  c.nop
404:              c.nop
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, -16
                  c.mv         s3, s4
                  srai         t4, t0, 24
                  addiw        s11, s2, 205
                  c.bnez       s0, 413f
411:              subw         s0, s9, t0
                  srl          s10, t5, s1
413:              bne          s6, a7, 426f
414:              remu         t3, s5, s9
                  csrrsi       ra, 0x340, 29
                  c.subw       a0, a1
                  sraw         zero, s11, s10
                  c.beqz       a3, 435f
                  c.beqz       a0, 434f
                  divuw        a1, a4, s1
                  c.lui        a0, 18
                  sltu         s1, s5, t0
                  mul          a0, t5, s7
                  add          t1, s10, a0
                  and          t5, s8, a5
426:              c.subw       a2, s0
                  c.or         a5, a3
                  csrrci       s9, 0x340, 18
                  remuw        a1, a6, t2
                  divu         s2, t2, a5
                  or           t5, tp, t2
                  c.mv         a2, t5
                  remu         ra, s0, s8
434:              srl          s0, gp, a2
435:              bne          ra, t5, 447f
                  slt          s0, ra, t3
                  la           a5, region_0+817 #start riscv_load_store_rand_instr_stream_7
                  lb           s5, 12(a5)
                  auipc        tp, 34348
                  c.mv         t4, tp
                  lbu          a1, -8(a5)
                  lhu          t1, 5(a5)
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  sb           a3, 6(a5)
                  sw           s9, -1(a5)
                  divuw        t2, s3, a4
                  lbu          sp, 9(a5)
                  lbu          s1, 12(a5)
                  sh           a5, 1(a5)
                  lb           a0, -5(a5)
                  lb           a7, -14(a5)
                  csrrs        s0, 0x340, t1
                  lb           t6, 7(a5)
                  sw           ra, -9(a5)
                  lbu          sp, -4(a5)
                  sraiw        s2, t5, 11
                  lb           s1, 10(a5)
                  ori          s11, t3, 359
                  c.li         t1, -1
                  addw         s6, a4, tp
                  lbu          tp, 16(a5)
                  sltiu        tp, a3, -714
                  lh           t5, 1(a5)
                  nop
                  lb           tp, -10(a5)
                  c.mv         s8, t1
                  slti         s0, s10, 424
                  sb           t6, -16(a5)
                  divw         a4, t6, s4
                  c.add        t5, gp
                  addw         tp, s2, gp
                  sw           s4, 3(a5)
                  remuw        a1, zero, s10
                  sh           a3, -13(a5)
                  fence
                  xor          t2, a4, t4
                  slt          t3, s1, a0
                  c.sub        a0, s0
                  lb           t6, -12(a5)
                  lb           a7, -13(a5)
                  srli         a6, t1, 33
                  lh           t1, 13(a5)
                  c.lui        t2, 17
                  lbu          a6, 4(a5)
                  lb           s6, 2(a5)
                  c.xor        s0, s0
                  add          s9, zero, ra
                  lb           a2, 0(a5) #end riscv_load_store_rand_instr_stream_7
                  bge          s11, s0, 448f
                  srai         s10, t2, 7
                  add          ra, a7, s6
                  c.andi       a4, -1
                  addiw        a6, a7, -2013
                  lui          s2, 71843
                  c.or         a4, s0
                  remu         a2, s5, a0
                  addw         s1, a5, a4
                  c.sub        a0, a3
447:              andi         t2, gp, 1704
448:              csrrw        tp, 0x340, t1
                  c.lui        gp, 31
                  sltiu        tp, a5, -1424
                  c.mv         s0, s0
                  fence
                  mulhsu       s6, a2, s1
                  csrrci       zero, 0x340, 21
                  remuw        s10, s5, a0
                  c.beqz       a4, 467f
                  bgeu         s11, a4, 462f
                  mulh         a7, s4, a6
                  csrrci       s5, 0x340, 31
                  fence.i
                  c.xor        a5, s1
462:              c.subw       a3, s1
                  add          s11, s5, a2
                  sllw         t2, a0, s10
                  c.add        s11, a6
                  slli         a3, s3, 46
467:              remuw        gp, a1, gp
                  divw         a5, s10, t5
                  sraw         t4, t0, t1
                  c.sub        a2, a5
                  addi         a4, s5, 241
                  c.or         a1, a5
                  mul          sp, s0, a2
                  lui          t3, 452510
                  blt          tp, a6, 492f
                  sub          s9, s11, t5
                  rem          t5, a4, t6
                  c.or         a4, s0
                  csrrsi       s0, 0x340, 23
                  slti         t6, a6, -166
                  slti         t3, s11, 1907
                  c.add        s10, s9
                  divu         sp, a0, s0
                  srli         s5, s9, 55
                  srai         s1, zero, 50
                  sraw         a7, a5, s6
                  bge          zero, s9, 501f
                  c.addi       ra, -1
                  blt          t0, t6, 502f
                  srli         t5, s3, 32
                  c.or         s0, s0
492:              addw         a5, a5, ra
                  sraw         s11, t0, s2
                  sra          tp, s10, s0
                  srlw         s10, t6, s1
                  csrrw        s11, 0x340, ra
                  c.or         a5, s1
                  lui          gp, 348645
                  mulw         zero, ra, a0
                  c.andi       a5, 17
501:              c.mv         t2, s2
502:              srai         tp, s10, 34
                  srl          t5, t1, s4
                  remw         a3, zero, a5
                  c.li         a1, -1
                  fence.i
                  remu         t4, t6, s1
                  c.subw       a5, a3
                  or           a3, t5, a6
                  csrrw        sp, 0x340, s0
                  mulh         s0, a5, a6
                  xori         a6, a4, -1749
                  c.lui        s2, 23
                  bgeu         sp, a2, 521f
                  srai         s9, t1, 20
                  beq          a5, s10, 532f
                  mulhsu       s11, t2, t1
                  csrrwi       s2, 0x340, 13
                  and          s3, zero, a2
                  bne          a1, s1, 530f
521:              mulh         s5, sp, ra
                  auipc        s3, 320175
                  add          s3, a0, s9
                  c.slli       s5, 20
                  fence.i
                  c.subw       a1, a5
                  and          a6, a5, t3
                  divuw        s0, a7, a4
                  sra          s9, s10, s3
530:              auipc        a6, 773195
                  srlw         a0, t1, s4
532:              bgeu         s6, a2, 549f
                  lui          gp, 932916
                  addw         a4, s2, a1
                  xori         s11, a6, 683
                  .4byte 0x00100073 # ebreak
                  sra          s8, s8, t5
                  rem          zero, s1, s11
                  addi         ra, s11, 1440
                  c.andi       a0, -1
                  sra          s10, s8, a3
                  nop
                  slti         tp, a1, 1006
                  xor          a4, s9, t6
                  c.addiw      a7, -1
                  slti         s10, a3, -1335
                  csrrwi       s8, 0x340, 11
                  xori         a5, s8, -862
549:              or           t2, t1, a1
                  xor          s10, s1, s5
                  fence.i
                  srl          t1, a2, a7
                  c.beqz       a0, 572f
                  c.slli       a1, 11
                  mulh         a5, t5, s6
                  c.addi       t4, 31
                  csrrs        gp, 0x340, a0
                  divu         a6, s4, tp
                  csrrsi       a3, 0x340, 15
                  csrrwi       t4, 0x340, 5
                  c.beqz       a0, 572f
                  bge          s8, s5, 573f
                  fence.i
                  csrrci       a5, 0x340, 0
                  c.andi       a5, 0
                  c.and        a3, a1
                  c.and        a0, a4
                  c.nop
                  mulhu        t1, s6, gp
                  srlw         gp, a6, a1
                  auipc        s9, 470048
572:              bge          a5, a2, 575f
573:              mulw         t5, a3, s6
                  sraw         a6, a7, tp
575:              or           s3, t0, s1
                  mulh         s1, a2, a1
                  c.xor        a3, a3
                  divuw        t2, zero, s6
                  c.subw       s0, a0
                  srl          t3, s5, gp
                  addi         t2, a3, -253
                  divu         a6, s8, s11
                  c.addi16sp   sp, 400
                  xori         s2, s0, -2013
                  andi         s3, t1, 1090
                  c.andi       a5, 12
                  bge          s7, s11, 607f
                  c.nop
                  slt          tp, gp, s6
                  csrrw        a4, 0x340, t4
                  c.addi4spn   a4, sp, 496
                  c.srai       a5, 28
                  sraiw        sp, s2, 25
                  addiw        s0, a4, 2039
                  c.or         a0, s0
                  andi         gp, s7, 1292
                  bltu         s8, ra, 610f
                  sltiu        s5, gp, 574
                  csrrs        a0, 0x340, s9
                  and          a3, t0, s4
                  c.or         a2, s1
                  c.beqz       s0, 617f
                  c.addi       s9, -1
                  c.subw       a4, a1
                  mul          s2, a0, t4
                  c.ebreak;c.nop;
607:              ori          a1, t5, -673
                  addi         t2, s10, 1535
                  fence.i
610:              slti         a6, a4, 1869
                  srlw         zero, a0, sp
                  sraiw        t4, s4, 5
                  c.srai       a4, 1
                  c.addi       t1, -1
                  srli         t2, s0, 8
                  sub          gp, a1, a3
617:              c.addi16sp   sp, -16
                  subw         ra, s6, s9
                  srai         s11, s3, 56
                  c.xor        s1, s0
                  sra          a6, t6, s8
                  c.add        a7, a2
                  csrrwi       tp, 0x340, 28
                  c.xor        a2, a4
                  c.li         t4, 1
                  srl          a7, t5, s4
                  c.li         a2, 27
                  remw         a4, a7, t3
                  .4byte 0x00100073 # ebreak
                  c.or         a3, a5
                  divuw        a4, a6, t1
                  csrrci       s6, 0x340, 0
                  csrrw        t2, 0x340, s8
                  slli         a4, a5, 1
                  bltu         a3, s2, 646f
                  c.slli       a4, 6
                  ori          t3, sp, -984
                  sub          ra, t3, s2
                  slti         a1, s11, 1109
                  c.addi       s3, 27
                  slli         s11, a1, 52
                  remu         a7, gp, t2
                  bltu         a2, s8, 644f
644:              subw         gp, s3, a7
                  blt          a1, a2, 661f
646:              xori         s1, tp, -1214
                  csrrsi       s3, 0x340, 0
                  divu         a7, zero, a6
                  mulhu        a3, s10, a2
                  divu         a3, t3, s10
                  mulhu        s2, t6, a5
                  remw         zero, s7, t0
                  sub          a7, ra, t3
                  mul          s3, t6, s3
                  c.add        s5, s4
                  addiw        a3, a5, -716
                  xori         t1, s5, 876
                  slli         a7, s11, 36
                  c.xor        a2, a2
                  addw         a5, t5, s1
661:              c.slli       s1, 4
                  bge          s10, a5, 680f
                  sraiw        s3, s2, 25
                  mulhsu       t3, s8, s7
                  srl          a5, s5, t4
                  addw         s2, a7, s6
                  c.andi       a0, 11
                  csrrci       a6, 0x340, 0
                  c.nop
                  sllw         s1, t3, s5
                  c.andi       a4, -1
                  c.add        s6, s10
                  c.beqz       s0, 677f
                  c.slli       t2, 11
                  divuw        sp, gp, a4
                  sraiw        s1, s10, 9
677:              ori          t3, a5, -1058
                  remw         a1, a3, a6
                  c.addi       t2, 5
680:              fence.i
                  sltu         s1, t5, s3
                  c.addw       s1, a5
                  ori          s3, a4, 842
                  c.add        a3, s1
                  subw         a6, a2, a7
                  c.bnez       a2, 688f
                  addiw        s2, tp, 68
688:              c.ebreak;c.nop;
                  mulhu        t4, t1, s9
                  lui          a6, 470058
                  addi         a0, a0, -1219
                  divuw        a7, sp, t2
                  c.or         a5, a5
                  sraw         s0, t0, a3
                  c.add        s2, s4
                  srl          a0, tp, a5
                  addw         s1, s0, s0
                  c.srli       a3, 16
                  addiw        a3, t3, 1750
                  srl          s0, s10, a7
                  c.srli       a0, 28
                  mulw         s11, s3, t2
                  c.andi       a3, 15
                  divw         s1, s0, t6
                  c.and        s0, a5
                  srliw        s11, zero, 16
                  c.add        s6, s9
                  bne          s2, a2, 712f
                  csrrs        s11, 0x340, t2
                  c.and        s0, a3
                  c.addiw      s6, 16
712:              rem          gp, a6, s2
                  sraiw        s5, t6, 10
                  remuw        gp, t6, t2
                  c.slli       s10, 28
                  c.add        s8, s8
                  bge          a6, a0, 726f
                  c.addi4spn   a5, sp, 400
                  ori          s0, s9, 177
                  subw         s11, s6, a0
                  mulhu        tp, a2, t1
                  .4byte 0x00100073 # ebreak
                  slti         a1, s10, 733
                  divuw        gp, a2, s10
                  c.sub        s1, a5
726:              csrrsi       a0, 0x340, 16
                  lui          t3, 72695
                  andi         s3, s5, 165
                  csrrw        sp, 0x340, t4
                  csrrc        t2, 0x340, gp
                  divu         t1, t5, tp
                  c.ebreak;c.nop;
                  beq          s5, s0, 746f
                  c.ebreak;c.nop;
                  fence
                  sltiu        s3, a3, 335
                  c.srai       a1, 22
                  div          s5, a2, a1
                  divu         sp, a0, s1
                  slt          a3, zero, a5
                  bne          t1, t3, 753f
                  c.xor        s0, a0
                  csrrsi       zero, 0x340, 3
                  slt          a3, a4, gp
                  sltiu        a1, a0, -1582
746:              mulhu        a3, t1, t5
                  mulh         a6, t4, sp
                  slti         t3, s11, 1558
                  c.or         a4, a1
                  addiw        s6, s10, 415
                  slli         s1, a5, 48
                  rem          s8, t3, a5
753:              addw         t4, t6, a0
                  add          s8, s6, a5
                  andi         sp, t3, -623
                  mulh         a4, a2, t5
                  bltu         a2, a1, 773f
                  c.li         s8, 23
                  divw         s6, a6, t0
                  mulhu        a0, s10, t3
                  c.and        s0, a2
                  c.addi       s3, 22
                  c.li         a7, -1
                  srai         tp, s2, 62
                  sraw         t3, t3, t5
                  xor          s6, a6, s3
                  c.addi4spn   a1, sp, 880
                  c.slli       sp, 6
                  mulh         a6, s6, s11
                  mulhsu       a4, a6, t1
                  nop
                  fence
773:              ori          t1, s7, -1657
                  c.or         a3, a0
                  c.addi4spn   a1, sp, 288
                  c.nop
                  srai         t6, t1, 29
                  remuw        a4, a7, a2
                  srlw         t6, t2, tp
                  c.ebreak;c.nop;
                  c.beqz       a2, 796f
                  c.srli       s1, 9
                  lui          a7, 733643
                  srl          s1, s0, s4
                  c.andi       a0, 25
                  addw         s3, s4, gp
                  c.srai       s1, 13
                  csrrc        a2, 0x340, a4
                  c.sub        a1, a3
                  mulhu        a5, s2, t3
                  srlw         sp, t0, a5
                  beq          gp, t2, 808f
                  remuw        t2, tp, s5
                  csrrci       s5, 0x340, 0
                  auipc        t5, 758681
796:              c.beqz       s1, 812f
                  c.or         s1, a0
                  fence.i
                  sll          t4, a0, s2
                  sub          t4, s7, a6
                  c.sub        a2, s1
                  bne          s7, sp, 819f
                  div          a2, a4, s6
                  nop
                  remw         s3, t5, s4
                  c.srai       a5, 1
                  csrrwi       gp, 0x340, 4
808:              sll          s6, t6, s8
                  nop
                  sltiu        t3, t1, -1779
                  slt          a4, t0, gp
812:              divu         s9, s5, s4
                  bgeu         a2, sp, 818f
                  c.ebreak;c.nop;
                  div          a4, s3, s4
                  c.lui        s10, 23
                  slli         t5, tp, 48
818:              bgeu         sp, s6, 832f
819:              c.beqz       a0, 826f
                  csrrc        s5, 0x340, s6
                  or           t2, sp, ra
                  xori         a7, sp, 1203
                  c.bnez       a2, 832f
                  divuw        s2, s8, s11
                  andi         s11, a4, -263
826:              c.addi       t5, 26
                  bltu         sp, s9, 840f
                  srl          a2, zero, s11
                  bne          s4, s2, 839f
                  c.or         a1, a2
                  c.li         s2, 29
832:              remu         a1, sp, t5
                  c.addi16sp   sp, -16
                  csrrc        s3, 0x340, a5
                  sltu         s0, s9, s10
                  remu         s3, s2, s1
                  mulhsu       a3, a4, tp
                  c.addw       a0, a3
839:              bgeu         t5, s9, 852f
840:              csrrw        t5, 0x340, gp
                  bgeu         s3, s4, 845f
                  slti         a0, a4, 324
                  c.srli       a1, 9
                  c.addi16sp   sp, 192
845:              bgeu         a2, t4, 847f
                  sra          gp, t6, s8
847:              divuw        s3, s0, gp
                  c.or         a4, a4
                  div          a6, gp, a0
                  bgeu         s3, a7, 866f
                  addi         s8, gp, -1988
852:              addw         t5, s1, t2
                  addiw        t1, a0, -405
                  csrrs        t2, 0x340, t2
                  addi         a7, t0, -1093
                  bgeu         t2, a0, 871f
                  c.addw       a2, a5
                  c.addw       a1, a1
                  c.addiw      gp, 30
                  xori         a7, t2, -40
                  c.addi16sp   sp, -16
                  beq          a5, s2, 882f
                  nop
                  sllw         gp, a2, t4
                  fence.i
866:              srl          a6, s8, s0
                  add          s1, a0, a3
                  rem          s9, s1, t0
                  nop
                  c.srli       s0, 1
871:              csrrw        s2, 0x340, s2
                  srliw        s0, a4, 13
                  rem          zero, a2, a3
                  c.mv         s11, s0
                  sraiw        s5, zero, 14
                  csrrc        gp, 0x340, s11
                  csrrci       tp, 0x340, 0
                  c.andi       a4, 20
                  or           a2, s9, a5
                  c.nop
                  c.ebreak;c.nop;
882:              subw         zero, s5, ra
                  c.addiw      t6, 27
                  fence
                  bgeu         s5, s6, 890f
                  csrrs        t4, 0x340, s5
                  addi         t4, a2, -2010
                  remw         gp, t4, a3
                  sraiw        a6, t5, 31
890:              mul          a5, s3, s7
                  c.addi4spn   s0, sp, 496
                  auipc        a6, 773856
                  csrrc        a0, 0x340, zero
                  c.lui        a0, 26
                  fence.i
                  c.addi       a3, 12
                  lui          s2, 154920
                  csrrwi       a2, 0x340, 14
                  remuw        a5, t4, s2
                  sub          t1, s5, s11
                  bge          s1, zero, 912f
                  c.addi       s2, -1
                  fence
                  auipc        s11, 442004
                  c.addi4spn   a1, sp, 640
                  divuw        s2, s3, a3
                  and          a0, a6, s10
                  c.addiw      s3, -1
                  slli         s8, t2, 33
                  c.ebreak;c.nop;
                  rem          t3, t3, sp
912:              bne          s1, s1, 929f
                  c.srai       a1, 5
                  sltu         s8, t3, sp
                  addw         a3, s10, s0
                  mulhu        a2, s3, sp
                  c.addiw      a6, 6
                  .4byte 0x00100073 # ebreak
                  srli         t5, s2, 38
                  c.addi4spn   s0, sp, 336
                  sra          s2, tp, a4
                  rem          a7, t1, sp
                  sltiu        a4, s10, 1515
                  slti         gp, a4, -992
                  srlw         s0, ra, t6
                  srliw        zero, s11, 5
                  bne          s10, zero, 944f
                  c.nop
929:              sraiw        tp, a1, 16
                  xori         s0, gp, -207
                  mulw         t5, t6, s11
                  srliw        s2, s3, 31
                  sra          ra, a7, s2
                  c.addi4spn   s1, sp, 208
                  mul          s9, s11, a0
                  c.or         a5, a3
                  c.srli       a3, 9
                  slli         t3, t1, 14
                  sll          t4, a5, s2
                  beq          a1, t2, 952f
                  c.addw       a5, s0
                  c.and        a0, a4
                  mulw         a7, t3, s6
944:              srai         sp, a5, 21
                  blt          zero, s11, 958f
                  andi         t3, s6, 1206
                  csrrsi       s2, 0x340, 0
                  div          a2, a4, s0
                  c.addi       a5, -1
                  c.nop
                  bge          t4, a4, 967f
952:              c.beqz       s1, 970f
                  remw         zero, t2, s3
                  beq          s10, s4, 965f
                  c.srli       a5, 13
                  srli         sp, s1, 51
                  c.nop
958:              .4byte 0x00100073 # ebreak
                  addiw        s5, t6, -1254
                  mul          a4, s2, s7
                  or           ra, t6, s11
                  addw         s6, s8, gp
                  c.subw       a5, a5
                  xori         s5, a1, -639
965:              addi         a5, t1, -925
                  c.nop
967:              sll          t4, t1, s0
                  csrrwi       tp, 0x340, 17
                  c.beqz       a2, 972f
970:              div          a6, a4, t0
                  c.add        s1, t6
972:              srli         s10, zero, 26
                  sltu         a6, s4, t2
                  srli         t6, s6, 41
                  c.bnez       a3, 985f
                  mulhu        t3, t0, t6
                  csrrw        a0, 0x340, t2
                  mulhu        s2, a4, t6
                  bne          s8, s4, 992f
                  c.ebreak;c.nop;
                  c.or         a3, s0
                  mulhu        t4, s7, sp
                  divu         a1, t1, t1
                  bgeu         s11, zero, 998f
985:              subw         s11, s10, s1
                  divu         a5, s4, t1
                  srl          a5, a4, s10
                  sll          a3, a3, t1
                  c.addiw      a1, 2
                  srlw         sp, t5, a3
                  subw         s5, t2, t6
992:              sub          tp, s6, t1
                  fence.i
                  c.li         a0, 11
                  sltiu        a2, s1, -1871
                  c.addiw      s0, 30
                  c.or         s0, a1
998:              sraiw        ra, a2, 7
                  c.srli       a4, 8
                  slti         s2, a3, -782
                  csrrci       s11, 0x340, 0
                  srlw         a2, a6, t4
                  sllw         s11, zero, t6
                  remuw        t2, t0, a7
                  c.subw       s1, a1
                  bge          s8, t0, 1019f
                  addiw        zero, a4, 186
                  srliw        s11, s4, 22
                  c.or         a2, a2
                  sltiu        s9, s8, 1994
                  c.lui        a0, 31
                  srli         t5, t3, 35
                  divuw        zero, a4, s3
                  srli         t3, t6, 58
                  c.beqz       a5, 1024f
                  c.or         a1, a0
                  slli         t1, a2, 39
                  c.subw       a4, a5
1019:             c.beqz       a0, 1038f
                  c.add        t6, s1
                  csrrw        a0, 0x340, s2
                  mul          s8, t0, s6
                  bltu         t6, a3, 1032f
1024:             ori          gp, s10, 703
                  slt          t6, t4, s5
                  blt          t2, t6, 1030f
                  bne          a3, t1, 1038f
                  c.addi       a4, 3
                  c.beqz       a0, 1045f
1030:             addw         t5, s11, s6
                  c.sub        s1, a1
1032:             c.beqz       a1, 1047f
                  c.mv         s8, s6
                  divuw        s6, t3, a3
                  sub          a1, a4, t2
                  c.addi16sp   sp, 288
                  srlw         s6, gp, t3
1038:             sltiu        t1, s9, 96
                  divuw        tp, zero, a7
                  c.beqz       a3, 1041f
1041:             c.sub        a1, a3
                  nop
                  remw         a3, a7, s11
                  sub          a2, ra, s8
1045:             blt          a7, s4, 1058f
                  c.lui        t4, 8
1047:             slt          t4, a7, t0
                  c.addw       a4, a1
                  andi         a2, tp, -375
                  srli         t4, t3, 43
                  sltiu        s9, ra, 1889
                  c.srli       a5, 20
                  or           ra, s7, gp
                  div          t4, s10, t5
                  mulw         a3, a7, a1
                  bltu         s6, s11, 1072f
                  csrrwi       s0, 0x340, 4
1058:             c.bnez       a4, 1065f
                  subw         ra, s10, s2
                  slti         a1, s3, 1230
                  c.addi4spn   a3, sp, 16
                  addi         s8, t6, 652
                  c.ebreak;c.nop;
                  sraw         t1, ra, s7
1065:             c.mv         t2, t4
                  remu         zero, s2, a0
                  divw         s2, a1, sp
                  sub          s3, t6, t4
                  srai         s11, a3, 1
                  sraiw        t5, t5, 11
                  srl          s6, ra, tp
1072:             addi         s2, a5, -1282
                  mul          a6, a4, a2
                  slli         a3, a2, 57
                  c.ebreak;c.nop;
                  subw         s6, gp, a6
                  c.subw       a2, a3
                  .4byte 0x00100073 # ebreak
                  ori          t3, zero, 575
                  remu         a4, a2, s7
                  divw         a2, a0, s6
                  mulhu        a3, s8, s1
                  xori         t6, t4, -901
                  ori          a6, ra, 1730
                  c.sub        a5, a3
                  mul          t1, s9, s9
                  sraw         t2, gp, s5
                  c.add        ra, s6
                  srliw        a0, gp, 13
                  srlw         t3, sp, a6
                  c.subw       a3, a0
                  divu         s9, tp, s10
                  div          s5, t2, s0
                  sub          s8, t6, a7
                  mulhsu       sp, a5, t0
                  srliw        s0, t2, 0
                  c.xor        a0, a2
                  fence.i
                  c.li         s11, -1
                  slti         a5, t6, 618
                  c.xor        a0, a3
                  bgeu         t1, t3, 1117f
                  c.and        a4, a1
                  c.srli       a1, 23
                  bge          zero, s10, 1124f
                  remu         ra, a4, s4
                  csrrci       s5, 0x340, 25
                  add          a0, a6, s2
                  csrrc        t5, 0x340, t1
                  bne          a5, a0, 1114f
                  addi         a3, gp, 789
                  c.addiw      gp, 31
                  c.bnez       a5, 1133f
1114:             xori         t4, s8, 1241
                  fence.i
                  addiw        a2, a6, -1490
1117:             sltu         s5, a4, t0
                  c.bnez       a4, 1135f
                  c.ebreak;c.nop;
                  fence
                  csrrci       s1, 0x340, 0
                  c.addi4spn   a4, sp, 240
                  srli         s3, t6, 35
1124:             c.addiw      t6, 22
                  sraw         a7, zero, ra
                  remu         t6, a0, s4
                  c.addiw      t2, 17
                  bgeu         s8, s8, 1141f
                  and          sp, s5, s7
                  addiw        s9, s8, -1202
                  sllw         s1, zero, s2
                  sraw         s3, t0, t3
1133:             c.srli       s0, 10
                  slt          t4, s8, tp
1135:             addi         s2, s5, 553
                  slti         a4, t6, -1265
                  c.and        a4, a2
                  addw         a4, a0, t3
                  lui          s2, 947227
                  c.lui        a2, 8
1141:             c.addi16sp   sp, -16
                  c.slli       tp, 23
                  csrrc        sp, 0x340, a5
                  bge          t6, t1, 1160f
                  c.nop
                  csrrsi       a1, 0x340, 10
                  fence
                  .4byte 0x00100073 # ebreak
                  c.and        a3, a1
                  srai         zero, a3, 50
                  bne          a0, t3, 1169f
                  srlw         s5, s1, a1
                  c.addi       a7, -1
                  andi         s10, s0, 1021
                  addiw        s11, t5, 1806
                  srli         a7, s8, 25
                  and          t4, s11, t6
                  andi         a4, s11, 2024
                  slli         s0, a0, 55
1160:             c.li         a0, 8
                  lui          s0, 432331
                  rem          s5, s8, t1
                  c.sub        a2, s1
                  c.slli       t3, 21
                  fence
                  sll          a2, s9, tp
                  addi         a1, zero, 9 #init loop 0 counter
                  c.or         a3, a5
                  csrrwi       t2, 0x340, 17
                  c.addi4spn   a2, sp, 672
                  addi         zero, zero, 0 #init loop 0 limit
                  ori          s0, s4, -1621
                  divuw        t1, s0, gp
sub_1_112_0_t:    mulw         a7, t4, a3
                  or           sp, a6, ra
                  mul          s11, a0, a5
                  srlw         t4, sp, s0
                  auipc        t2, 1000203
                  c.or         s1, a1
                  addi         a1, a1, -9 #update loop 0 counter
                  srl          s11, t5, a2
                  c.xor        a2, s0
                  and          s9, s1, a6
                  c.sub        a5, a1
                  addw         a7, ra, a0
                  xor          sp, zero, a0
                  remw         a4, a5, t3
                  csrrwi       t4, 0x340, 1
                  c.sub        s1, s0
                  slliw        a6, a0, 6
                  c.beqz       a1, sub_1_112_0_t #branch for loop 0
                  csrrc        s5, 0x340, t1
                  divuw        t1, ra, a3
                  c.and        a4, a5
1169:             c.subw       a4, a0
                  divu         s5, t3, s8
                  divu         t1, s7, sp
                  remw         s1, s10, a4
                  fence.i
                  c.and        a5, a1
                  auipc        gp, 137819
                  c.or         a2, s1
                  divw         t2, t5, gp
                  c.nop
                  csrrwi       a4, 0x340, 21
                  c.subw       a5, a5
                  mulh         ra, t4, s9
                  fence
                  rem          sp, t5, a1
                  fence.i
                  sltu         s9, a3, a5
                  mulw         s9, s0, t5
                  c.addi16sp   sp, -16
                  bge          sp, t4, 1200f
                  srlw         t2, a7, a4
                  mul          t3, s2, sp
                  sra          t6, a5, s5
                  csrrsi       t6, 0x340, 0
                  sltu         s11, a0, s4
                  csrrci       t2, 0x340, 0
                  c.beqz       s0, 1211f
                  rem          ra, t1, t4
                  srliw        s6, a4, 31
                  bltu         a5, tp, 1205f
                  andi         t2, s5, -1583
1200:             lui          a3, 146698
                  and          s2, s7, a3
                  csrrci       a2, 0x340, 27
                  and          ra, zero, t0
                  slliw        s8, s11, 15
1205:             sltiu        a6, a6, -629
                  csrrwi       ra, 0x340, 10
                  slt          s1, a3, a7
                  sltiu        a6, s6, -1123
                  c.addiw      a7, 9
                  c.sub        a0, s0
1211:             c.nop
                  c.lui        t6, 15
                  bgeu         t1, ra, 1215f
                  bgeu         s6, t6, 1230f
1215:             remu         t2, s1, a2
                  srli         s10, s3, 12
                  beq          a2, a3, 1228f
                  .4byte 0x00100073 # ebreak
                  c.srai       a5, 18
                  c.li         s8, 3
                  auipc        s10, 455015
                  sraiw        a2, s4, 29
                  remu         a3, t1, t4
                  bne          t1, a0, 1225f
1225:             remw         t1, a3, ra
                  bge          s5, a2, 1237f
                  bltu         a0, t3, 1236f
1228:             mulw         s2, a5, a0
                  csrrwi       t3, 0x340, 26
1230:             c.srli       a5, 9
                  c.nop
                  srl          a1, ra, t3
                  c.andi       a5, 8
                  srlw         a1, s2, s7
                  addw         ra, sp, t0
1236:             addw         zero, s3, t5
1237:             c.mv         s0, a3
                  xor          t2, t1, sp
                  addw         t5, s5, t5
                  bltu         a7, a7, 1244f
                  sraiw        sp, t4, 13
                  srli         gp, a7, 35
                  auipc        a2, 513335
1244:             or           a2, sp, s1
                  divuw        t4, t0, a1
                  bltu         a2, t5, 1255f
                  c.srai       s0, 26
                  csrrw        s9, 0x340, a2
                  divu         s3, s1, s3
                  add          tp, s0, s6
                  mulhu        a7, t0, a3
                  andi         s3, s10, -1519
                  csrrwi       t5, 0x340, 9
                  lui          t1, 987060
1255:             slli         a3, a6, 44
                  fence
                  divuw        t6, a2, s2
                  c.slli       t6, 19
                  remu         a2, t3, s5
                  divw         a5, s2, a1
                  mulhu        gp, s2, t0
                  srlw         t3, gp, s9
                  c.add        s5, t6
                  slt          zero, sp, a2
                  mul          a5, t3, ra
                  fence
                  c.srli       a4, 29
                  slt          s2, zero, s6
                  c.or         s1, a4
                  fence.i
                  mul          a1, s8, t5
                  rem          sp, t0, s10
                  sltiu        s2, a2, -1904
                  slli         s0, s6, 49
                  mulhsu       s0, t3, zero
                  lui          a2, 291074
                  sra          s3, s0, a2
                  csrrw        sp, 0x340, tp
                  subw         a1, zero, s9
                  mulw         s2, a1, t5
                  sltu         a4, t1, s6
                  sltu         s11, s1, a3
                  bne          t5, t0, 1299f
                  c.addiw      t6, 15
                  c.add        tp, s3
                  fence
                  srli         s9, a6, 56
                  c.addw       a5, a2
                  lui          a1, 47072
                  addw         t4, a4, a0
                  mul          tp, sp, s6
                  mulw         t5, gp, a4
                  xor          tp, tp, s6
                  sll          a7, s6, s11
                  fence.i
                  c.beqz       a4, 1309f
                  mulhsu       a0, s3, t5
                  c.li         s2, -1
1299:             slliw        s5, t6, 4
                  c.subw       s0, a1
                  fence.i
                  slt          a4, s0, s5
                  fence.i
                  slt          a6, s9, a7
                  c.sub        s0, a1
                  sra          gp, sp, t3
                  csrrsi       s1, 0x340, 10
                  c.li         s6, 14
1309:             slliw        t2, t0, 29
                  sraiw        t6, s4, 6
                  srlw         s9, s7, s8
                  c.or         a3, a5
                  fence
                  fence
                  rem          s6, t0, t2
                  sub          s3, s2, t5
                  srlw         a2, s5, s1
                  c.nop
                  xor          s9, s6, s11
                  slt          a4, t5, s8
                  csrrc        s9, 0x340, a4
                  bge          zero, t5, 1333f
                  slliw        zero, s7, 5
                  c.addi16sp   sp, -16
                  srliw        a5, s11, 0
                  slt          t3, a3, a0
                  c.addi       s11, -1
                  slt          s10, s8, s7
                  remw         zero, s5, t5
                  mulw         s1, s2, s10
                  sltu         t4, tp, a7
                  sra          t6, s11, s9
1333:             c.addiw      t5, 8
                  c.addi       a3, -1
                  c.subw       a4, s1
                  c.addi4spn   s1, sp, 832
                  c.andi       a5, 30
                  csrrs        gp, 0x340, t4
                  rem          ra, s8, a4
                  c.srli       a3, 15
                  addi         ra, a5, 1806
                  csrrw        s0, 0x340, s7
                  c.addi       t5, -1
                  c.lui        t4, 19
                  lui          a3, 441445
                  fence.i
                  c.bnez       s1, 1357f
                  c.nop
                  c.subw       a1, a3
                  blt          s5, s1, 1364f
                  .4byte 0x00100073 # ebreak
                  slliw        a7, a2, 16
                  remuw        a2, ra, tp
                  csrrci       s2, 0x340, 29
                  c.or         s1, a4
                  c.xor        s0, a3
1357:             sra          t2, s4, t6
                  srli         ra, t3, 37
                  auipc        t3, 864242
                  .4byte 0x00100073 # ebreak
                  sub          t4, s7, s11
                  c.addi       s8, 26
                  c.ebreak;c.nop;
1364:             srlw         sp, sp, s0
                  csrrci       t4, 0x340, 14
                  sll          sp, a2, t5
                  c.addi       t1, -1
                  rem          gp, a5, s11
                  slliw        t2, s2, 21
                  csrrci       tp, 0x340, 2
                  divuw        a3, ra, sp
                  srliw        t6, s1, 22
                  divuw        a7, s5, t5
                  csrrwi       s6, 0x340, 21
                  subw         t5, s10, s3
                  slti         s3, a2, -642
                  fence.i
                  c.andi       s0, -1
                  c.addi4spn   s0, sp, 80
                  c.sub        a2, a5
                  c.addw       a3, a1
                  sltiu        s8, a4, -1695
                  sub          sp, s8, s5
                  sltu         t1, t2, a5
                  fence
                  c.add        a2, tp
                  xori         a3, t5, 1393
                  c.srli       s0, 3
                  mulhsu       a5, s2, s11
                  c.subw       s0, a2
                  remuw        s2, tp, t0
                  addi         a7, a0, -744
                  c.addiw      a5, 8
                  sub          t2, s5, s11
                  c.mv         t6, t4
                  beq          s0, t6, 1401f
                  c.ebreak;c.nop;
                  srliw        t1, t3, 21
                  fence
                  c.ebreak;c.nop;
1401:             c.addiw      s6, -1
                  beq          s1, a2, 1415f
                  divu         s10, s9, t3
                  sllw         gp, s2, s11
                  c.ebreak;c.nop;
                  xor          a1, s6, s3
                  remuw        s11, gp, t3
                  addi         a6, zero, -9 #init loop 1 counter
                  addi         t4, zero, 11 #init loop 1 limit
sub_1_100_1_t:    c.addiw      s3, -1
                  addi         a6, a6, 6 #update loop 1 counter
                  addi         s2, zero, 4 #init loop 0 counter
                  addi         s9, zero, 14 #init loop 0 limit
sub_1_100_0_t:    c.xor        a2, a2
                  c.ebreak;c.nop;
                  addi         s2, s2, 10 #update loop 0 counter
                  bne          s2, s9, sub_1_100_0_t #branch for loop 0
                  bltu         a6, t4, sub_1_100_1_t #branch for loop 1
                  fence
                  addiw        a7, a6, -469
                  csrrs        t1, 0x340, t1
                  slt          a3, s9, gp
                  bltu         s3, t1, 1428f
                  fence.i
                  c.or         a5, a5
                  c.and        a1, a4
1415:             div          a6, a6, a2
                  blt          s0, s5, 1429f
                  mulhu        t6, s3, s4
                  bltu         s11, t1, 1433f
                  lui          a4, 510623
                  srlw         s0, t6, s1
                  csrrci       s2, 0x340, 0
                  divuw        gp, s8, a3
                  c.and        a5, a5
                  srli         s1, s3, 63
                  c.beqz       a4, 1428f
                  fence
                  mulw         ra, s11, ra
1428:             c.addi16sp   sp, -16
1429:             divuw        a0, a4, s9
                  beq          s5, s6, 1443f
                  addi         s3, gp, -473
                  c.andi       s1, -1
1433:             addi         t1, a0, 1469
                  or           s9, t2, a4
                  la           t2, region_0+1734 #start load_store_instr_stream_0
                  la           ra, region_1+1431 #start load_store_instr_stream_1
                  lb           s1, 53(t2)
                  sd           a6, -39(ra)
                  sb           a0, 225(t2)
                  lbu          a2, -18(ra)
                  lbu          s11, 6(ra)
                  sh           a2, 29(ra)
                  lbu          a3, 144(t2)
                  lbu          t3, -211(t2)
                  lbu          s1, 221(t2)
                  lb           s1, -7(t2)
                  sb           a1, -233(t2)
                  lb           s0, 20(ra)
                  lh           gp, 31(ra) #end load_store_instr_stream_1
                  sb           t2, 27(t2)
                  lb           sp, 133(t2) #end load_store_instr_stream_0
                  csrrw        a2, 0x340, s4
                  sub          a1, s4, t0
                  c.mv         s0, s3
                  slli         s9, gp, 59
                  c.lui        a6, 27
                  bge          zero, t4, 1457f
                  sra          a6, t4, s5
                  nop
1443:             mul          s0, zero, ra
                  mulh         t2, s6, a2
                  c.andi       a5, 14
                  remw         t6, zero, s5
                  addw         s10, ra, a2
                  c.mv         t6, s2
                  divu         s1, a1, ra
                  c.and        a5, a0
                  c.lui        a5, 26
                  c.addi4spn   a3, sp, 272
                  slti         a7, t0, 1607
                  ori          s9, s4, 531
                  c.addi       s2, 2
                  sltu         gp, gp, s7
1457:             csrrw        a3, 0x340, ra
                  lui          zero, 659957
                  c.xor        a0, a0
                  c.addiw      a0, -1
                  addi         t6, t3, 737
                  fence
                  addw         s11, s10, a6
                  c.addi16sp   sp, -16
                  fence.i
                  remu         s1, t4, s10
                  bltu         s7, t0, 1486f
                  c.bnez       a5, 1484f
                  c.beqz       s0, 1487f
                  csrrwi       t3, 0x340, 0
                  srlw         s11, a4, tp
                  c.ebreak;c.nop;
                  slli         a5, a6, 32
                  c.nop
                  srl          t2, t5, s9
                  ori          a6, s0, -929
                  bge          s9, s9, 1486f
                  divw         a1, s8, s3
                  csrrwi       a6, 0x340, 20
                  mul          s9, gp, s0
                  slli         s1, a6, 36
                  c.subw       a1, s0
                  ori          s5, s5, -1471
1484:             csrrw        s8, 0x340, a0
                  csrrw        s1, 0x340, a6
1486:             sllw         s8, a5, s4
1487:             c.bnez       a0, 1503f
                  and          t2, t2, zero
                  srli         s3, s8, 57
                  sltiu        s6, t2, 107
                  c.sub        s0, a3
                  c.or         a0, a5
                  c.or         a3, s0
                  sra          a1, tp, a2
                  csrrsi       t1, 0x340, 0
                  c.bnez       a1, 1509f
                  c.or         a5, a4
                  c.andi       s1, -1
                  beq          s5, a7, 1511f
                  slliw        t3, tp, 4
                  rem          sp, zero, s0
                  xor          a0, sp, a7
1503:             bltu         t2, a7, 1506f
                  andi         a7, s11, -1481
                  c.slli       tp, 18
1506:             srl          a2, s1, tp
                  blt          s7, t1, 1514f
                  slt          s5, s4, a7
1509:             c.lui        a4, 1
                  c.bnez       a0, 1527f
1511:             lui          s5, 228391
                  c.xor        a3, a3
                  csrrc        a4, 0x340, s0
1514:             xori         a7, t0, -1175
                  beq          s7, t4, 1530f
                  srli         a6, zero, 21
                  c.beqz       a4, 1522f
                  nop
                  c.addw       a2, a4
                  c.or         a0, a2
                  c.lui        t1, 8
1522:             c.add        tp, s7
                  slli         s2, t4, 7
                  beq          s9, s6, 1535f
                  bgeu         a3, t3, 1541f
                  csrrci       sp, 0x340, 0
1527:             srai         s6, t0, 47
                  c.or         s1, a5
                  mulhsu       tp, t3, a1
1530:             c.addiw      s3, 28
                  sraiw        ra, ra, 11
                  sltu         s5, ra, t2
                  c.beqz       a0, 1537f
                  slliw        s3, a4, 26
1535:             fence.i
                  csrrci       a2, 0x340, 0
1537:             c.mv         t3, a7
                  c.addi4spn   a4, sp, 944
                  bne          a7, s7, 1559f
                  sltu         a4, t4, zero
1541:             blt          s11, s6, 1554f
                  c.addi16sp   sp, 192
                  c.bnez       s1, 1552f
                  subw         s5, a0, a2
                  rem          a5, t3, s0
                  or           t6, zero, t0
                  mulh         t1, t4, tp
                  sra          a5, t4, a3
                  c.and        a5, a0
                  csrrwi       a5, 0x340, 21
                  c.beqz       a2, 1567f
1552:             c.sub        a1, a1
                  bgeu         s10, a5, 1567f
1554:             bltu         t3, s10, 1567f
                  c.lui        a7, 9
                  andi         zero, s10, 564
                  c.ebreak;c.nop;
                  lui          s0, 409115
1559:             slt          tp, s0, s8
                  c.addi16sp   sp, 496
                  c.addw       a0, a1
                  sllw         s6, s11, s1
                  remu         a0, a1, s6
                  slt          s3, t0, s9
                  bne          a3, s4, 1569f
                  bge          t5, a3, 1567f
1567:             div          ra, a5, tp
                  srlw         s8, sp, s10
1569:             addiw        a4, s9, -1807
                  csrrs        a6, 0x340, a7
                  c.bnez       a1, 1582f
                  csrrw        a7, 0x340, t0
                  addw         a3, gp, a7
                  c.subw       a3, a2
                  c.add        t5, t0
                  c.slli       a6, 17
                  csrrc        a4, 0x340, s2
                  csrrci       sp, 0x340, 0
                  fence
                  mul          s1, s6, a0
                  sraw         s6, t3, gp
1582:             c.addiw      s10, 29
                  ori          t2, s7, 1906
                  c.andi       a2, 20
                  bltu         zero, t3, 1596f
                  c.addi16sp   sp, 80
                  csrrc        t1, 0x340, t3
                  slliw        a6, t2, 22
                  lui          a4, 42408
                  srai         t3, zero, 21
                  c.addi       s0, -1
                  c.mv         s3, sp
                  srai         s3, t4, 57
                  slliw        sp, a1, 28
                  c.sub        a5, a0
1596:             c.addi4spn   s0, sp, 368
                  rem          s11, a5, s6
                  srlw         ra, s2, t4
                  divuw        s10, sp, t2
                  c.srai       a3, 17
                  sllw         zero, a5, ra
                  addi         t3, a6, 1558
                  csrrc        s5, 0x340, sp
                  sraw         t6, a0, t6
                  xori         ra, a2, -1872
                  srli         a4, s3, 60
                  subw         s8, s5, ra
                  bne          s8, a4, 1623f
                  csrrw        s3, 0x340, s2
                  bge          s5, s10, 1620f
                  bge          a4, a6, 1613f
                  c.addi4spn   a1, sp, 896
1613:             .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 336
                  nop
                  csrrs        a1, 0x340, a2
                  fence.i
                  mulhsu       t6, tp, tp
                  c.ebreak;c.nop;
1620:             subw         a3, s10, a6
                  c.li         s2, 30
                  rem          a7, s8, sp
1623:             subw         a7, s2, t0
                  blt          gp, a7, 1635f
                  srl          a0, t6, a3
                  c.bnez       a5, 1636f
                  srli         sp, s0, 48
                  slli         a2, t1, 24
                  and          s5, tp, s8
                  mulhsu       s11, s9, s11
                  c.addi16sp   sp, 16
                  c.xor        a5, s1
                  or           a6, s7, a7
                  lui          tp, 950961
1635:             slliw        t4, s10, 5
1636:             mulhsu       s2, t1, t6
                  c.andi       a5, 29
                  addiw        ra, sp, 60
                  c.addiw      a0, 11
                  fence
                  rem          a6, s4, a6
                  divu         t1, s4, s9
                  csrrs        a7, 0x340, s10
                  c.ebreak;c.nop;
                  divu         ra, zero, tp
                  c.or         s0, s0
                  c.addw       a4, s1
                  sub          a5, gp, s11
                  mulh         s1, t5, t4
                  remu         a0, s8, zero
                  c.xor        a4, a0
                  c.add        a1, a6
                  div          t4, a5, a7
                  srli         a2, a2, 9
                  remuw        a4, s11, a0
                  bne          t0, s4, 1667f
                  rem          t3, a5, s3
                  xori         t1, t1, 1680
                  sltiu        s10, a7, 1455
                  divu         t2, s8, t1
                  c.slli       t6, 29
                  c.slli       a3, 26
                  c.sub        a1, a3
                  sraw         sp, a6, s11
                  bne          s5, s5, 1666f
1666:             srl          ra, a0, t1
1667:             csrrw        s3, 0x340, s0
                  fence.i
                  bgeu         t3, t4, 1672f
                  c.sub        a1, a3
                  slt          a6, ra, gp
1672:             xor          s9, s11, t2
                  c.and        a3, a5
                  c.addi4spn   a0, sp, 896
                  rem          s10, s4, a2
                  c.lui        s11, 24
                  lui          s10, 336126
                  c.addi4spn   s0, sp, 928
                  srl          a1, gp, t6
                  c.lui        s9, 7
                  div          a6, s9, t3
                  slti         a6, t4, -1557
                  c.or         s1, a4
                  xori         s2, s10, 680
                  srai         t2, s5, 3
                  sllw         t1, s11, s5
                  auipc        a6, 403325
                  c.addw       a3, s0
                  slti         s2, a2, 1773
                  addi         a4, s9, -408
                  mulw         gp, s0, s0
                  srl          a1, s5, a0
                  c.addiw      s2, 30
                  remu         t5, s7, t2
                  c.srai       s0, 3
                  c.addi16sp   sp, 32
                  c.mv         s9, a4
                  c.lui        s10, 5
                  c.addi       s8, 4
                  c.addw       a5, a1
                  mulhu        s1, a2, a6
                  csrrc        s6, 0x340, a5
                  csrrs        ra, 0x340, s10
                  xori         t3, s7, 865
                  c.xor        a0, a4
                  mulw         tp, s0, t5
                  c.li         s9, 30
                  c.addw       s1, a1
                  c.nop
                  addi         t2, s1, -809
                  c.addi16sp   sp, -16
                  xor          s8, a3, s2
                  c.bnez       a0, 1717f
                  c.li         a7, -1
                  c.addw       s1, s0
                  slliw        a7, tp, 29
1717:             csrrw        s2, 0x340, t6
                  sra          a4, a4, s2
                  slti         ra, a1, 1279
                  lui          s8, 587756
                  divuw        t3, t2, s7
                  csrrwi       a5, 0x340, 25
                  c.beqz       a0, 1743f
                  c.addiw      a2, -1
                  srai         a0, a0, 16
                  addi         s8, s6, -781
                  slli         s11, s1, 42
                  divw         a6, a5, s0
                  divw         zero, a4, s8
                  ori          s3, s2, 364
                  sraiw        s11, a5, 24
                  sra          s1, a3, s3
                  sraiw        ra, s0, 31
                  beq          a6, sp, 1741f
                  mulw         a0, s3, a2
                  addw         s10, gp, t3
                  sraw         s0, s9, t6
                  xori         a6, s3, 1961
                  xori         tp, sp, -1636
                  sub          zero, t3, a5
1741:             sllw         sp, s2, a6
                  c.xor        a5, s0
1743:             sltu         s3, a6, t2
                  csrrc        t1, 0x340, a4
                  csrrc        s2, 0x340, t3
                  bge          s1, t2, 1759f
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 288
                  c.mv         a0, a6
                  c.beqz       a1, 1755f
                  subw         s0, gp, t4
                  bltu         zero, sp, 1761f
                  c.xor        s1, a0
                  sraw         a1, t3, a5
1755:             addw         s6, zero, a0
                  and          a2, a2, a3
                  slliw        s8, s7, 14
                  c.beqz       a5, 1776f
1759:             xor          t4, t2, s5
                  sltiu        s8, s2, -355
1761:             sltu         s2, s4, t6
                  xori         t6, s0, -23
                  rem          a6, s10, s6
                  c.addi4spn   a3, sp, 96
                  mul          s0, s5, s8
                  c.addi       t6, -1
                  csrrw        s3, 0x340, t0
                  mulhsu       a3, a0, s6
                  remuw        s3, s0, s5
                  c.srli       s0, 8
                  c.addiw      s11, -1
                  divuw        a3, gp, tp
                  xor          gp, a1, a6
                  slt          s6, t5, s4
                  c.srai       a0, 11
1776:             mulh         a2, t0, s5
                  sltu         s8, t5, s3
                  csrrc        s9, 0x340, a2
                  fence
                  bge          s7, a4, 1797f
                  and          s6, a1, s0
                  c.andi       s1, 22
                  c.nop
                  srliw        s0, t2, 14
                  add          s2, s10, gp
                  sltu         a2, t5, t3
                  mulw         t5, t0, s4
                  rem          a2, a4, a2
                  slt          a3, s7, t4
                  c.nop
                  fence.i
                  c.addiw      s11, 0
                  srlw         tp, s2, s10
                  addiw        gp, s8, 492
                  sraiw        s2, a4, 8
                  srlw         sp, a5, s6
1797:             c.add        s5, tp
                  c.ebreak;c.nop;
                  beq          tp, t5, 1818f
                  sub          s0, t0, s1
                  srliw        s11, t1, 20
                  blt          s9, gp, 1818f
                  remu         a4, a5, t5
                  c.sub        a2, s0
                  sra          a3, s8, s1
                  .4byte 0x00100073 # ebreak
                  andi         a3, t0, 1869
                  srli         s6, s5, 4
                  addi         s9, a6, 572
                  c.andi       s0, -1
                  c.addi       sp, 16
                  c.slli       s9, 16
                  c.lui        t3, 4
                  beq          s5, gp, 1829f
                  subw         s2, s7, s9
                  srliw        a5, s8, 19
                  sra          t3, s11, sp
1818:             or           ra, s2, s4
                  blt          zero, a5, 1834f
                  c.subw       a1, s1
                  xori         a2, gp, -581
                  c.lui        a6, 16
                  mulh         t4, t3, s5
                  slliw        t6, ra, 24
                  csrrsi       t3, 0x340, 11
                  csrrc        s3, 0x340, s5
                  csrrc        zero, 0x340, s1
                  ori          s6, t6, -254
1829:             fence
                  c.add        s11, a5
                  c.and        s1, a1
                  c.nop
                  mulw         t3, t2, s1
1834:             remu         a1, s6, s7
                  remu         a6, s5, a3
                  mulhu        t1, a4, a1
                  c.addw       s0, a4
                  rem          a2, ra, s3
                  c.mv         s5, a0
                  beq          a0, a6, 1853f
                  mulw         gp, s4, s1
                  c.or         a0, a2
                  bltu         a7, zero, 1857f
                  lui          t4, 843302
                  sra          s6, zero, tp
                  sltu         s5, a4, gp
                  csrrs        s10, 0x340, s10
                  remw         sp, t6, tp
                  c.add        a6, sp
                  csrrwi       a5, 0x340, 21
                  slt          tp, a0, t5
                  c.and        a2, a5
1853:             c.subw       a3, s1
                  csrrsi       s11, 0x340, 31
                  remw         gp, a5, a7
                  remw         tp, s2, a6
1857:             addiw        a5, s1, -267
                  c.beqz       a5, 1862f
                  lui          a0, 572281
                  srlw         s1, a3, sp
                  fence.i
1862:             beq          a2, a2, 1875f
                  c.addw       s0, a0
                  bge          tp, t1, 1880f
                  beq          a3, t5, 1867f
                  addw         a2, a3, tp
1867:             c.andi       a3, -1
                  mulhu        a7, s5, t3
                  csrrci       a7, 0x340, 23
                  slt          s1, gp, zero
                  mul          a2, s9, t1
                  or           s3, t3, tp
                  mulh         a6, s11, zero
                  mul          a2, s1, a7
1875:             sub          s2, s11, zero
                  mul          s8, s1, t6
                  nop
                  slt          s2, t2, t3
                  sltu         zero, sp, t6
1880:             c.andi       s0, -1
                  divuw        s6, a1, a4
                  mul          a3, a0, s0
                  srlw         t2, a7, s10
                  slti         a2, t1, -1523
                  addiw        s3, tp, -2041
                  csrrw        t1, 0x340, t5
                  c.srli       a4, 4
                  sraw         ra, s5, s7
                  divu         t3, s3, s3
                  fence.i
                  bltu         s3, s9, 1900f
                  c.addw       a2, a1
                  slt          s2, t5, a6
                  slti         a5, sp, 1700
                  sub          s1, s3, t0
                  sll          s3, a1, s4
                  remu         s8, ra, gp
                  slli         a2, t2, 3
                  c.slli       s6, 18
1900:             and          s0, s4, s5
                  c.srai       s0, 29
                  xori         s3, t5, 797
                  csrrsi       a0, 0x340, 0
                  c.mv         a5, a1
                  auipc        s2, 970253
                  sllw         t1, gp, a6
                  addiw        t6, s6, 1241
                  c.mv         a7, s10
                  slliw        a2, t5, 5
                  bge          a4, ra, 1927f
                  mulhsu       s0, t1, t3
                  c.addw       s0, s0
                  beq          s8, sp, 1929f
                  slli         t2, a5, 26
                  csrrs        t2, 0x340, s11
                  c.ebreak;c.nop;
                  slti         a5, ra, 1375
                  slli         s5, ra, 19
                  bltu         s7, t4, 1930f
                  fence
                  sraw         s3, zero, tp
                  rem          a1, a3, t2
                  c.bnez       a2, 1939f
                  c.addi16sp   sp, 208
                  divw         s11, t3, s11
                  csrrci       s6, 0x340, 11
1927:             srlw         a7, a5, s6
                  c.sub        a2, a1
1929:             c.and        a5, a1
1930:             c.nop
                  divu         a6, s9, t1
                  divu         tp, a6, s1
                  slti         t2, a4, 1136
                  sltiu        a4, a0, 229
                  c.sub        a4, a4
                  nop
                  xori         s5, gp, 1104
                  sra          a7, sp, t4
1939:             srlw         gp, ra, t0
                  add          t4, a5, s0
                  c.xor        a1, a2
                  auipc        a3, 766148
                  c.slli       s2, 7
                  c.addi16sp   sp, 384
                  c.addiw      t5, -1
                  srliw        t6, s4, 28
                  remw         s10, s7, gp
                  auipc        s9, 730833
                  sraw         a1, s9, s4
                  srlw         s8, gp, t1
                  srlw         a7, s5, s1
                  c.sub        s1, a1
                  srlw         a4, s3, t4
                  xori         t5, s2, 1114
                  beq          s7, a0, 1967f
                  c.andi       a1, -1
                  srli         s2, t2, 15
                  addw         a4, s11, s3
                  csrrsi       a0, 0x340, 0
                  sraiw        s2, t4, 9
                  sllw         s10, a2, s10
                  c.beqz       a2, 1975f
                  divw         t3, t2, t2
                  lui          t6, 88754
                  c.ebreak;c.nop;
                  csrrc        a3, 0x340, a4
1967:             xor          s11, s3, s3
                  c.srai       s0, 8
                  divuw        a6, a7, zero
                  fence.i
                  srlw         a1, t4, tp
                  addw         sp, a5, a2
                  srai         gp, zero, 47
                  sltu         s1, t0, a1
1975:             c.sub        a5, s1
                  fence
                  sltu         t5, ra, s9
                  sraiw        t4, gp, 18
                  bne          a7, s7, 1997f
                  sra          s6, t0, s10
                  sra          a5, t3, t6
                  or           s2, ra, t1
                  ori          a6, t3, 452
                  slti         s1, s3, -168
                  addiw        s1, gp, -542
                  rem          sp, tp, sp
                  divw         t3, a4, a2
                  sub          s2, s11, a6
                  c.addw       a3, a4
                  add          sp, a5, s7
                  sra          a0, a5, s2
                  divu         a2, t0, a2
                  slliw        t4, a5, 15
                  csrrwi       s9, 0x340, 16
                  c.bnez       s0, 2005f
                  slliw        a2, s1, 13
1997:             srl          t2, s2, s4
                  fence
                  c.and        a2, a3
                  srli         tp, a0, 44
                  c.sub        s1, a3
                  xori         ra, a1, 1118
                  and          zero, s9, t3
                  c.addi       t1, 6
2005:             mulhsu       a0, tp, a2
                  csrrwi       a7, 0x340, 29
                  c.addiw      s8, 14
                  c.sub        a1, a0
                  c.subw       a0, a5
                  slliw        s2, s7, 17
                  andi         t6, tp, 1025
                  c.andi       a2, -1
                  c.beqz       s1, 2026f
                  remuw        s2, a6, s0
                  divw         a7, t2, sp
                  srliw        t4, a3, 6
                  remuw        s9, a2, s9
                  mulhu        gp, t4, ra
                  fence.i
                  csrrwi       t5, 0x340, 5
                  csrrs        a7, 0x340, tp
                  and          a4, t5, s11
                  bne          tp, a0, 2038f
                  c.sub        a2, a4
                  bge          gp, s7, 2041f
2026:             xori         t2, a6, -931
                  sub          a4, s0, t2
                  c.nop
                  mulhsu       a7, s8, s5
                  c.andi       s0, -1
                  c.nop
                  csrrsi       t2, 0x340, 0
                  fence.i
                  srlw         s0, gp, a1
                  srli         t1, a1, 20
                  c.srai       s1, 5
                  c.addi       s2, 6
2038:             sub          t1, gp, ra
                  c.addw       a3, a0
                  remu         a3, a3, a4
2041:             ori          a0, s4, 973
                  or           a4, a5, t1
                  slti         a4, s4, -851
                  blt          s4, ra, 2057f
                  divw         t3, a5, sp
                  mulw         sp, tp, t6
                  c.li         s11, -1
                  add          s0, a1, s0
                  .4byte 0x00100073 # ebreak
                  divuw        tp, s10, s0
                  subw         a7, s11, s3
                  bltu         a0, t5, 2068f
                  c.srai       a5, 15
                  rem          s0, t6, t2
                  bltu         a4, s9, 2071f
                  remw         a5, t1, s6
2057:             c.addw       s1, a4
                  c.srai       a2, 22
                  sra          zero, a6, s10
                  remu         a7, s8, s3
                  or           a1, zero, t0
                  rem          s5, a2, t2
                  c.sub        a2, a3
                  mulw         a6, t6, ra
                  c.addiw      gp, 29
                  add          s2, zero, a6
                  csrrw        s10, 0x340, a5
2068:             mulw         s8, t1, t5
                  c.addiw      a6, 19
                  xori         a6, sp, -1857
2071:             mul          a6, a3, zero
                  c.addi16sp   sp, -16
                  andi         s1, t6, 120
                  ori          t3, s0, -111
                  srai         s3, s4, 42
                  c.li         tp, 29
                  c.slli       s2, 8
                  c.nop
                  sra          zero, sp, a1
                  addw         zero, t0, s4
                  ori          s0, s8, 899
                  c.andi       a4, -1
                  rem          t2, s1, t4
                  fence.i
                  c.li         a1, -1
                  srlw         ra, s6, t6
                  c.mv         s9, a3
                  mulhu        zero, t5, a7
                  c.li         s10, -1
                  lui          a5, 510538
                  slt          sp, a0, s0
                  srl          t6, s9, tp
                  blt          s9, s1, 2102f
                  c.andi       a5, -1
                  auipc        a3, 565677
                  csrrsi       s10, 0x340, 0
                  c.add        s11, s3
                  slti         t1, s7, -1373
                  addiw        s0, s2, -298
                  xori         a0, sp, -1019
                  bgeu         s3, t0, 2114f
2102:             divw         a7, s9, a4
                  mulhu        a4, a2, tp
                  nop
                  xori         s3, s2, 168
                  sraw         t6, s5, s3
                  slli         s1, s7, 37
                  bltu         t0, s4, 2112f
                  addiw        t4, s6, -1828
                  remw         a6, s9, a2
                  sltu         t3, s11, s11
2112:             c.mv         tp, ra
                  csrrsi       s1, 0x340, 25
2114:             bne          a0, s3, 2117f
                  csrrw        a5, 0x340, s6
                  mulhsu       s0, a6, a4
2117:             add          t1, a3, s11
                  add          a0, a2, gp
                  c.srai       a3, 15
                  c.lui        s9, 25
                  csrrc        a2, 0x340, gp
                  mulhu        a5, sp, s1
                  c.addi       t3, 9
                  slti         a6, zero, -181
                  rem          zero, s10, s6
                  c.andi       s0, -1
                  c.slli       a5, 26
                  c.or         a2, a3
                  sraiw        t5, tp, 17
                  bgeu         t1, zero, 2141f
                  subw         a7, t3, a6
                  c.li         s6, 12
                  andi         t1, a4, -350
                  c.mv         t2, t4
                  div          t4, s1, a2
                  blt          a4, t5, 2156f
                  mulh         s8, a4, s8
                  ori          a6, a6, -1992
                  srlw         a6, zero, s2
                  addi         t6, t6, 508
2141:             xori         a7, a3, 760
                  srli         s9, s2, 63
                  c.addi       s10, -1
                  bge          a3, t3, 2159f
                  div          t6, s11, a1
                  c.subw       a4, a0
                  subw         s2, s6, t2
                  divw         ra, tp, t5
                  slt          tp, a5, t0
                  c.ebreak;c.nop;
                  andi         t1, s2, 24
                  c.addi       s9, -1
                  beq          t2, a3, 2157f
                  bne          zero, t4, 2155f
2155:             bgeu         sp, t3, 2172f
2156:             slt          a1, s0, s3
2157:             srl          zero, s10, s1
                  c.srli       s1, 23
2159:             mulw         a3, sp, t2
                  ori          a5, t2, -382
                  c.subw       a2, a1
                  c.slli       s9, 2
                  slliw        a0, a6, 8
                  c.nop
                  .4byte 0x00100073 # ebreak
                  remuw        a4, a5, a2
                  c.add        a6, a5
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  add          a7, t2, a7
                  mulh         a7, t5, a1
2172:             bne          s6, s11, 2186f
                  beq          a3, s7, 2186f
                  bge          s0, s1, 2190f
                  sraiw        a3, t4, 23
                  srai         s9, a1, 21
                  ori          s2, t6, 1228
                  sraw         s2, s10, a3
                  c.ebreak;c.nop;
                  sraw         s0, t5, s6
                  c.addw       a5, a4
                  c.li         s5, -1
                  c.addw       a1, s1
                  andi         t6, s1, -855
                  xor          t5, a0, gp
2186:             divuw        t6, s9, a2
                  remu         a7, tp, t4
                  mulw         tp, t2, sp
                  beq          t3, s4, 2206f
2190:             sllw         t5, s7, s0
                  nop
                  c.lui        ra, 24
                  csrrci       s5, 0x340, 0
                  c.xor        a5, a5
                  c.addi16sp   sp, -16
                  bne          t1, s11, 2208f
                  c.lui        a7, 28
                  c.mv         s3, a1
                  remuw        s10, s1, a6
                  addw         s5, a2, a7
                  srliw        zero, ra, 29
                  c.beqz       s0, 2209f
                  c.andi       a4, -1
                  bgeu         t6, s9, 2215f
                  bne          t3, a1, 2207f
2206:             divuw        gp, t1, t2
2207:             c.lui        s11, 19
2208:             c.sub        a5, s1
2209:             csrrw        a4, 0x340, t5
                  divu         s3, s3, t6
                  lui          t6, 582961
                  bge          a3, s1, 2221f
                  c.li         a1, -1
                  sub          t1, t2, ra
2215:             c.subw       a0, a5
                  srliw        zero, tp, 29
                  div          t2, s6, t4
                  c.slli       s8, 1
                  c.ebreak;c.nop;
                  auipc        s1, 991493
2221:             xori         t3, a4, -1881
                  c.addw       s1, a0
                  srli         t1, a5, 15
                  remw         a7, a3, s1
                  bltu         t6, t2, 2230f
                  remw         t3, gp, s11
                  sltu         s3, gp, a4
                  csrrwi       t1, 0x340, 17
                  addw         s5, t5, s9
2230:             c.sub        a3, a3
                  c.or         a4, s1
                  c.or         a3, a3
                  c.xor        a1, a5
                  c.and        a1, a5
                  bne          s6, t2, 2246f
                  csrrci       a4, 0x340, 22
                  c.addi       s5, 22
                  bge          a4, s11, 2257f
                  csrrsi       t6, 0x340, 0
                  divu         t6, t5, t4
                  c.xor        a5, a5
                  c.or         s0, a0
                  c.bnez       a0, 2245f
                  .4byte 0x00100073 # ebreak
2245:             srli         a2, s5, 42
2246:             sltu         t2, t0, s6
                  c.sub        a0, s0
                  c.addiw      s1, -1
                  xori         t2, s9, -5
                  c.addi16sp   sp, -16
                  srli         s11, t2, 12
                  c.and        a2, a0
                  addi         t4, s2, 1853
                  c.xor        a3, a5
                  c.or         a4, a0
                  bltu         a7, t3, 2269f
2257:             and          t4, ra, a7
                  mulw         t5, s4, t5
                  sraw         s3, s4, s4
                  sra          a5, gp, zero
                  bge          a7, t1, 2276f
                  sll          s9, a3, s9
                  xor          s1, a7, ra
                  lui          a2, 848946
                  mulhsu       a1, s7, a1
                  remw         t6, t0, s1
                  csrrwi       sp, 0x340, 6
                  nop
2269:             c.add        t6, t1
                  fence
                  xori         s10, s10, 503
                  sllw         a1, a3, s2
                  c.srai       a3, 1
                  c.add        s1, a1
                  srliw        t1, zero, 6
2276:             auipc        s1, 802499
                  blt          s8, s3, 2293f
                  sub          s8, s7, a4
                  c.bnez       a0, 2293f
                  srai         zero, s7, 53
                  c.slli       a7, 21
                  c.lui        ra, 26
                  remuw        a5, s1, t3
                  c.xor        a2, s0
                  srlw         t4, t4, t5
                  c.slli       t1, 4
                  slliw        a0, a4, 31
                  c.xor        a4, a2
                  xor          s3, s5, a2
                  csrrsi       s11, 0x340, 0
                  c.sub        a0, a4
                  c.srli       a5, 17
2293:             c.sub        a4, s0
                  divu         s1, s5, a7
                  sraw         s0, t1, zero
                  .4byte 0x00100073 # ebreak
                  c.srli       a0, 29
                  csrrw        zero, 0x340, s8
                  addiw        zero, s8, -1383
                  c.mv         t4, s0
                  beq          zero, t3, 2317f
                  c.nop
                  remu         s10, t3, a6
                  bltu         zero, t0, 2308f
                  fence
                  bge          t5, s2, 2322f
                  c.ebreak;c.nop;
2308:             c.xor        s1, a3
                  c.andi       s0, -1
                  c.sub        a3, a2
                  csrrwi       t2, 0x340, 6
                  sra          a0, ra, s5
                  c.addi16sp   sp, 208
                  xori         sp, s5, 1369
                  divw         t6, a1, t6
                  bgeu         sp, s5, 2325f
2317:             sll          gp, s5, s0
                  mulhu        a0, a5, t5
                  divuw        gp, tp, t2
                  c.addi16sp   sp, -16
                  add          t6, s5, gp
2322:             divuw        a7, s9, sp
                  c.subw       a4, s1
                  remu         s8, t0, zero
2325:             c.addw       a4, a4
                  c.bnez       s0, 2343f
                  csrrc        a4, 0x340, a2
                  mulh         t4, a2, s5
                  slliw        t3, t0, 13
                  remw         s5, a3, gp
                  remu         t6, a6, t3
                  srai         s2, a7, 28
                  auipc        gp, 63039
                  subw         a2, s4, s4
                  auipc        s1, 142082
                  c.or         a1, a2
                  div          a2, t2, a5
                  remw         t5, t0, s2
                  c.slli       s8, 29
                  c.srai       a2, 26
                  sub          sp, gp, t2
                  srli         a7, t5, 61
2343:             mulh         a6, sp, t2
                  beq          s11, sp, 2364f
                  csrrw        gp, 0x340, tp
                  mulh         a6, s1, s1
                  sllw         a6, s5, a6
                  c.addi       a0, 22
                  addw         sp, s1, a3
                  remu         a6, a3, s6
                  c.addiw      s2, 11
                  csrrsi       zero, 0x340, 0
                  xor          t4, t0, t2
                  lui          t2, 608003
                  srl          a2, a3, tp
                  remw         s10, a3, tp
                  slli         s0, t6, 53
                  slti         t3, tp, 507
                  slti         tp, s4, 1580
                  srl          t1, a4, t2
                  addw         a4, zero, t4
                  c.add        s10, a2
                  bne          s10, gp, 2373f
2364:             csrrci       s3, 0x340, 21
                  subw         sp, s5, t5
                  csrrwi       s9, 0x340, 4
                  c.add        s9, a4
                  bgeu         s7, s5, 2372f
                  c.li         t3, -1
                  addiw        t2, a6, -1236
                  xori         t2, s2, 30
2372:             or           t6, s8, s7
2373:             mulhsu       s6, s4, a0
                  csrrci       s11, 0x340, 8
                  srliw        a5, zero, 19
                  c.nop
                  sub          tp, t0, s10
                  sub          t2, s9, a6
                  andi         s9, t6, -2034
                  c.lui        s3, 25
                  c.add        s2, s10
                  csrrci       a7, 0x340, 0
                  c.addi       a6, 27
                  addiw        gp, t6, -409
                  bgeu         s6, tp, 2396f
                  csrrci       s9, 0x340, 27
                  sraiw        s0, s0, 24
                  or           s1, s6, s2
                  mulh         s1, s8, s1
                  slt          a5, a6, s1
                  div          t1, s1, s11
                  csrrc        zero, 0x340, a2
                  c.addiw      s3, 7
                  lui          s2, 562477
                  beq          ra, a7, 2407f
2396:             slt          t6, a3, ra
                  csrrci       a0, 0x340, 22
                  csrrw        a3, 0x340, t1
                  c.subw       a0, a5
                  remuw        t5, t1, s10
                  slliw        a3, t2, 8
                  c.addi4spn   a5, sp, 448
                  fence.i
                  csrrw        s8, 0x340, t5
                  remuw        s8, tp, a6
                  c.addiw      t2, 1
2407:             fence
                  c.slli       tp, 18
                  c.srai       s0, 19
                  auipc        ra, 479696
                  fence.i
                  c.li         s8, 0
                  csrrc        s0, 0x340, a1
                  c.slli       a5, 15
                  addi         s6, a5, -606
                  c.ebreak;c.nop;
                  sltiu        t4, sp, 1227
                  c.li         a5, -1
                  sll          a0, t2, t3
                  xori         tp, s2, -1648
                  addi         t5, t0, 6
                  mulw         s2, zero, t6
                  subw         gp, s10, t2
                  divuw        s6, t5, a2
                  remw         zero, s5, a6
                  slli         s11, s11, 29
                  addw         a1, s8, s6
                  srliw        a7, t5, 9
                  fence.i
                  csrrwi       t6, 0x340, 20
                  c.xor        a0, a4
                  srliw        zero, t4, 1
                  rem          s11, s3, a7
                  addw         a7, a7, t4
                  c.bnez       a5, 2436f
2436:             slli         a1, a0, 53
                  c.addi16sp   sp, -16
                  mulw         s2, a3, a3
                  c.subw       a1, a5
                  c.addi16sp   sp, 48
                  remu         s11, s10, a0
                  blt          gp, a1, 2453f
                  c.andi       a5, 23
                  c.add        tp, s4
                  ori          s10, a4, 1689
                  sltu         s6, t5, zero
                  c.addw       a4, a4
                  mul          zero, s0, a7
                  beq          t3, s6, 2462f
                  bgeu         s8, a1, 2463f
                  divu         a7, a7, a5
                  sltu         t5, a7, a1
2453:             srli         s11, ra, 24
                  fence.i
                  andi         s3, a4, -125
                  c.beqz       a5, 2474f
                  c.li         s8, 13
                  c.addi16sp   sp, -16
                  andi         s8, sp, 1510
                  c.subw       a2, a1
                  c.nop
2462:             bgeu         s9, s1, 2465f
2463:             mulhu        a0, a1, a2
                  c.addw       s0, a0
2465:             addi         a1, sp, 1167
                  c.li         s0, -1
                  blt          t0, a4, 2476f
                  c.addi4spn   a5, sp, 16
                  c.ebreak;c.nop;
                  beq          t5, s9, 2477f
                  blt          t5, a4, 2487f
                  mul          s9, s6, s8
                  c.or         s0, a0
2474:             mulhu        ra, a1, s10
                  c.sub        a5, s0
2476:             divw         a3, s1, t1
2477:             srli         t5, tp, 44
                  slli         a6, s11, 50
                  c.slli       a0, 1
                  ori          s2, gp, 1912
                  slli         s2, s10, 38
                  bltu         t1, tp, 2497f
                  csrrwi       t6, 0x340, 11
                  srli         t2, a2, 54
                  sraiw        s9, s3, 24
                  divuw        gp, t6, t2
2487:             and          a7, t1, s9
                  c.ebreak;c.nop;
                  c.nop
                  csrrc        t1, 0x340, a6
                  or           t3, s2, zero
                  c.xor        a2, s0
                  csrrc        a1, 0x340, a4
                  csrrsi       a6, 0x340, 0
                  csrrwi       s5, 0x340, 24
                  c.bnez       a5, 2507f
2497:             csrrs        a0, 0x340, s8
                  c.addi4spn   a3, sp, 992
                  srlw         s8, sp, a4
                  fence.i
                  blt          s9, a4, 2518f
                  csrrs        a6, 0x340, t6
                  mul          a6, s0, s11
                  bgeu         t1, a7, 2517f
                  slliw        zero, s8, 6
                  c.addi4spn   s1, sp, 592
2507:             .4byte 0x00100073 # ebreak
                  sraw         t5, s11, t3
                  fence.i
                  slt          s9, s11, t2
                  .4byte 0x00100073 # ebreak
                  slliw        tp, s1, 17
                  csrrc        s9, 0x340, s6
                  divw         a7, gp, s2
                  and          s3, s4, s7
                  andi         a6, a3, 557
2517:             mulw         s6, a7, t6
2518:             addi         s9, t6, 218
                  auipc        gp, 1016041
                  fence
                  and          tp, s1, zero
                  bltu         s11, t2, 2541f
                  auipc        t5, 998865
                  add          t6, a2, a3
                  c.addi16sp   sp, 448
                  bltu         a0, s9, 2531f
                  auipc        s2, 590617
                  csrrci       tp, 0x340, 30
                  divw         a5, t0, t2
                  slli         zero, t1, 58
2531:             sllw         a0, zero, sp
                  blt          s6, t2, 2534f
                  c.li         t1, -1
2534:             c.xor        s1, a1
                  rem          a6, a6, t5
                  csrrwi       s8, 0x340, 20
                  addiw        s5, t1, 979
                  sraw         t3, tp, gp
                  srliw        s0, s4, 9
                  beq          ra, s2, 2556f
2541:             div          t6, s4, t3
                  add          a5, s4, a3
                  bltu         t3, s5, 2552f
                  srlw         s9, s1, a7
                  or           a2, s7, s10
                  bne          a7, s3, 2558f
                  srai         s0, s10, 4
                  fence.i
                  ori          sp, a2, 1822
                  csrrc        s1, 0x340, ra
                  bgeu         s2, zero, 2555f
2552:             sll          s9, a4, s6
                  c.slli       t5, 6
                  c.lui        s1, 27
2555:             auipc        gp, 85654
2556:             addiw        tp, s5, -368
                  auipc        ra, 458902
2558:             srai         s1, s11, 61
                  c.addiw      s6, -1
                  c.srai       a4, 14
                  c.srai       s1, 22
                  fence
                  xori         a6, t3, -1604
                  auipc        a6, 841097
                  srliw        a6, zero, 14
                  sltu         a5, a7, zero
                  c.slli       t4, 16
                  subw         s11, t5, t6
                  sltu         t6, a4, s5
                  c.bnez       a0, 2581f
                  beq          s1, t5, 2584f
                  c.subw       a0, a4
                  slliw        a7, s6, 15
                  c.addw       a3, a4
                  c.li         s9, 30
                  slt          gp, s4, t3
                  blt          s4, a7, 2594f
                  c.mv         t1, t6
                  srli         a5, t5, 33
                  c.addi       s11, 3
2581:             auipc        s3, 637061
                  and          s11, t2, t4
                  slliw        a0, sp, 24
2584:             sub          t2, t2, t5
                  mulh         s0, t4, s7
                  xor          s0, s0, a6
                  andi         a1, a1, 373
                  c.addiw      a5, 12
                  fence
                  c.srli       a1, 28
                  c.li         a7, -1
                  c.ebreak;c.nop;
                  sraw         s8, a3, s2
2594:             sll          tp, t6, t4
                  mulw         s6, tp, a3
                  csrrw        s1, 0x340, zero
                  blt          s5, ra, 2613f
                  divw         a7, s2, s8
                  sra          tp, zero, s1
                  c.slli       s10, 30
                  addi         a2, t0, -1099
                  csrrc        zero, 0x340, s8
                  slt          tp, a7, a7
                  divw         a2, a7, s2
                  sra          gp, s3, t0
                  srli         t5, a5, 40
                  and          s5, a7, t5
                  xori         gp, a5, -80
                  sll          t2, tp, t4
                  c.mv         t1, tp
                  srl          t4, s11, s8
                  c.srai       s0, 27
2613:             or           t6, s5, a4
                  c.addi4spn   a2, sp, 896
                  slt          a3, t0, s0
                  c.srli       a3, 29
                  remuw        a5, a3, a0
                  xori         a7, a1, -50
                  remw         t2, t3, s9
                  srli         t1, s9, 28
                  c.addi       a1, -1
                  srliw        t1, s0, 16
                  and          a1, s1, s5
                  sltu         t4, s1, a5
                  slti         a3, t4, -266
                  sltu         t1, tp, a3
                  divw         t5, s10, s2
                  rem          s5, a4, s10
                  remu         a2, t5, s8
                  c.addi4spn   a1, sp, 64
                  rem          ra, s7, ra
                  slli         a5, a1, 22
                  and          t6, t3, s4
                  c.addiw      s6, -1
                  csrrwi       s3, 0x340, 29
                  c.mv         t2, s1
                  csrrci       t5, 0x340, 0
                  bgeu         tp, t2, 2656f
                  csrrs        s6, 0x340, t6
                  divw         a2, s11, t6
                  mulhu        sp, sp, t4
                  addi         a5, a6, 1389
                  csrrc        tp, 0x340, t1
                  c.li         t5, -1
                  ori          s0, s4, 1695
                  mulh         s11, s2, a3
                  remu         s3, zero, s3
                  csrrw        t2, 0x340, s9
                  c.or         a0, a4
                  remuw        a5, tp, s6
                  mulhsu       s9, t4, a6
                  or           t5, s8, s3
                  sraiw        t5, s11, 29
                  divu         s3, gp, a3
                  remw         t1, t6, t3
2656:             c.mv         tp, gp
                  c.addi4spn   a2, sp, 128
                  slt          sp, s6, s4
                  or           s8, s10, s6
                  csrrc        t6, 0x340, ra
                  remuw        s8, s0, a6
                  andi         ra, t3, 156
                  srliw        a2, a3, 7
                  div          t6, gp, a7
                  fence.i
                  c.addw       a0, a0
                  divuw        a4, t6, a4
                  bltu         s6, s4, 2684f
                  remu         a1, t3, s0
                  blt          t0, s10, 2685f
                  xori         a3, t2, 2021
                  c.subw       a2, a1
                  c.li         s1, 0
                  sra          a7, s5, a5
                  addw         a1, s1, t1
                  blt          a5, s8, 2693f
                  c.srli       a4, 14
                  bltu         a3, s4, 2689f
                  sltiu        s8, s4, 1149
                  c.or         a4, a0
                  beq          s10, sp, 2685f
                  srai         s2, a4, 22
                  c.srli       a0, 30
2684:             csrrci       a3, 0x340, 0
2685:             sraw         t1, s3, s3
                  mul          t2, gp, s7
                  andi         s0, t5, -1785
                  mulhsu       s2, a6, zero
2689:             c.and        a2, s1
                  fence
                  subw         s11, a7, a5
                  slliw        t3, zero, 30
2693:             nop
                  c.bnez       s1, 2697f
                  c.nop
                  andi         s1, a7, 663
2697:             sra          a2, s3, a7
                  srlw         s11, a5, t4
                  addw         t5, t2, a1
                  c.add        a0, s8
                  ori          s10, tp, -70
                  c.li         s10, -1
                  xor          s1, tp, s3
                  addw         ra, s10, t5
                  addw         s9, s10, s5
                  and          t3, s7, ra
                  sllw         t6, a1, s9
                  fence
                  addiw        a7, a3, 1018
                  c.beqz       a5, 2723f
                  c.mv         gp, a3
                  sltu         t6, t4, s7
                  c.nop
                  srl          t5, a1, s8
                  remw         s11, a2, zero
                  rem          gp, a7, s2
                  remu         tp, a6, t1
                  .4byte 0x00100073 # ebreak
                  csrrwi       s8, 0x340, 11
                  sraw         s1, a4, a5
                  sllw         a7, t3, s3
                  sll          t2, s7, ra
2723:             or           ra, s9, a4
                  csrrsi       s11, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  csrrw        s11, 0x340, a5
                  csrrw        s10, 0x340, tp
                  slti         t3, a3, 1565
                  c.nop
                  c.li         t5, 0
                  slt          t1, a7, s2
                  srl          sp, ra, sp
                  lui          a7, 78367
                  csrrci       a1, 0x340, 22
                  c.mv         ra, s11
                  .4byte 0x00100073 # ebreak
                  srlw         t3, a5, s7
                  csrrwi       t5, 0x340, 2
                  bltu         gp, s8, 2755f
                  ori          ra, s6, -1278
                  sra          sp, t5, t2
                  and          zero, s3, s3
                  addiw        s5, gp, 834
                  lui          s8, 280025
                  divuw        gp, s11, s9
                  c.addiw      a1, 22
                  srai         s3, sp, 32
                  c.slli       t1, 10
                  c.addi       s1, -1
                  subw         a3, s1, s7
                  srli         a3, tp, 45
                  xori         s10, a2, -1853
                  sltu         tp, s11, a3
                  addw         a4, t4, a1
2755:             sltiu        ra, a5, 731
                  c.srli       a0, 21
                  divw         s9, s10, s8
                  sltu         tp, t2, s8
                  divw         t3, a3, s4
                  or           a7, t4, t1
                  csrrs        t4, 0x340, t5
                  remu         t1, s10, a4
                  sub          s8, s2, s4
                  lui          t4, 998689
                  srli         a5, t5, 15
                  c.lui        s2, 19
sub_1_28:         jal          s6, 0f
0:                c.j          2f
1:                c.j          10f
2:                jal          t1, 6f
3:                c.j          4f
4:                c.j          5f
5:                jal          t1, 9f
6:                c.j          12f
7:                c.j          1b
8:                jal          ra, 7b
9:                c.j          14f
10:               c.j          11f
11:               c.j          3b
12:               jal          t6, 13f
13:               jal          t5, 8b
14:               c.add        ra, s9
                  slt          s0, a0, t4
                  fence
                  c.and        a2, a4
                  xori         t2, gp, 705
                  rem          zero, a2, s0
                  c.addi16sp   sp, -16
                  sllw         t5, t0, tp
                  sraiw        a1, a1, 23
                  sltu         zero, t0, t3
                  c.addiw      s0, 5
                  remu         s2, s8, s3
                  remu         t4, a2, sp
                  c.bnez       a5, 2788f
                  blt          s4, t0, 2781f
2781:             c.srli       a5, 3
                  csrrwi       t4, 0x340, 19
                  .4byte 0x00100073 # ebreak
                  srl          a3, s6, zero
                  ori          t5, a1, 1593
                  addi         s5, a0, 1026
                  beq          s2, s5, 2807f
2788:             divuw        t4, s4, s7
                  slli         s11, s10, 3
                  c.addi4spn   a5, sp, 48
                  mulhu        s8, s1, a1
                  ori          s8, a3, -817
                  c.and        s1, a5
                  remuw        a0, t0, sp
                  add          a7, t3, s8
                  sltiu        ra, s6, 1950
                  .4byte 0x00100073 # ebreak
                  c.beqz       a3, 2803f
                  bgeu         tp, a1, 2818f
                  fence.i
                  slliw        a0, t3, 15
                  subw         t3, s10, s11
2803:             c.slli       s2, 30
                  fence
                  and          s2, s2, s7
                  remu         a1, a1, s9
2807:             c.add        s11, s0
                  c.bnez       a1, 2821f
                  slt          s0, s11, s10
                  c.subw       a1, a3
                  sraw         a4, s8, t1
                  c.andi       a5, 1
                  addi         t2, a3, -291
                  mulhsu       s1, a7, t6
                  c.addi16sp   sp, 400
                  sllw         s6, s10, ra
                  bge          t4, s4, 2832f
2818:             remu         a5, s8, t0
                  divuw        s3, a2, a6
                  c.bnez       a1, 2834f
2821:             srliw        s5, s8, 25
                  c.addi4spn   a0, sp, 160
                  mul          sp, t6, t3
                  remu         s10, a1, a1
                  nop
                  remuw        s8, a1, s8
                  c.xor        s1, a0
                  c.nop
                  remuw        tp, ra, a4
                  bgeu         s7, s11, 2841f
                  bgeu         s0, zero, 2838f
2832:             sllw         tp, s5, s0
                  addiw        a4, ra, 921
2834:             mulw         gp, s1, t4
                  xori         a4, s4, 407
                  c.addi4spn   s0, sp, 32
                  srlw         ra, s10, t2
2838:             slli         a2, t0, 45
                  c.subw       a4, s0
                  bne          s0, t2, 2853f
2841:             srli         t5, tp, 13
                  c.bnez       a2, 2852f
                  addi         a4, zero, -9 #init loop 0 counter
                  csrrs        t2, 0x340, s5
                  and          s6, s6, t6
                  addi         zero, zero, 0 #init loop 0 limit
                  c.sub        s1, a5
sub_1_101_0_t:    mulhsu       t2, gp, a3
                  xori         s2, s4, 1033
                  addi         a4, a4, 1 #update loop 0 counter
                  .4byte 0x00100073 # ebreak
                  srlw         s9, s3, s11
                  c.beqz       a4, sub_1_101_0_t #branch for loop 0
                  .4byte 0x00100073 # ebreak
                  sllw         a3, t3, t4
                  c.addi4spn   a5, sp, 48
                  mulh         s0, zero, s10
                  ori          tp, t5, 577
                  c.li         t5, 22
                  bltu         s4, tp, 2862f
                  remuw        s1, a2, s11
                  c.addi       a5, 12
                  c.srli       s1, 4
2852:             c.addi       s8, 16
2853:             c.sub        a5, s1
                  csrrci       tp, 0x340, 0
                  fence.i
                  ori          s10, s3, -376
                  sraiw        a0, s4, 0
                  srli         a5, a4, 22
                  bgeu         s8, t1, 2878f
                  sraiw        a6, t6, 18
                  c.addiw      s10, 28
2862:             divu         s10, zero, s8
                  sltiu        a6, t6, -994
                  c.ebreak;c.nop;
                  remw         s10, sp, a3
                  ori          sp, t4, -1786
                  bne          s7, s1, 2887f
                  c.srli       a0, 24
                  sllw         s2, t1, t6
                  c.srli       a3, 2
                  div          sp, s3, a7
                  divuw        t2, t3, t6
                  lui          t3, 31682
                  add          s9, t0, t0
                  c.addiw      sp, 19
                  c.li         a6, -1
                  c.addiw      a2, -1
2878:             bgeu         t3, s6, 2895f
                  c.srai       a5, 2
                  subw         a7, s8, s10
                  mulh         t2, s5, a6
                  xori         s6, s7, -449
                  srliw        a0, s11, 4
                  addiw        s11, t3, -1538
                  sra          tp, zero, a6
                  sraiw        t2, a7, 31
2887:             addi         t2, s10, 1056
                  lui          zero, 64248
                  c.and        a5, s1
                  bgeu         zero, sp, 2891f
2891:             c.ebreak;c.nop;
                  c.slli       t2, 21
                  rem          s2, t5, s3
                  div          a3, a3, zero
2895:             add          s8, gp, s0
                  srlw         a5, gp, s11
                  mul          a0, s4, ra
                  sraiw        s11, s8, 14
                  fence
                  blt          gp, a2, 2911f
                  xor          t1, sp, t5
                  bne          t5, s9, 2914f
                  c.addi       s8, -1
                  slt          gp, s7, t3
                  mulw         t2, a5, a6
                  sub          a1, a1, t6
                  mulhu        a1, a2, gp
                  csrrci       a3, 0x340, 0
                  remuw        a3, tp, a3
                  c.addi       s11, -1
2911:             c.andi       a5, 12
                  srai         ra, a2, 14
                  andi         s0, t1, 283
2914:             mulhu        s6, t1, s0
                  sll          a0, a7, t5
                  csrrwi       gp, 0x340, 28
                  c.and        a3, a1
                  divuw        a0, gp, s6
                  c.beqz       a3, 2935f
                  remuw        zero, s4, s4
                  slliw        s6, t6, 14
                  beq          tp, s8, 2939f
                  rem          t3, a5, sp
                  ori          a1, t2, 356
                  c.add        t5, s9
                  fence
                  fence
                  rem          a1, tp, s3
                  sltu         sp, s0, ra
                  auipc        zero, 650678
                  csrrw        a5, 0x340, t2
                  csrrc        t4, 0x340, s6
                  addiw        t4, s3, -1867
                  la           ra, region_1+641 #start load_store_instr_stream_0
                  lhu          t5, 343(ra)
                  lb           t5, -51(ra)
                  lb           gp, 604(ra)
                  la           t6, region_0+416 #start load_store_instr_stream_1
                  lb           s11, -5(t6)
                  sb           s8, 380(ra)
                  sb           s10, -72(t6)
                  lbu          a4, -42(t6)
                  sb           s5, 63(t6)
                  lb           a3, 1221(ra)
                  lbu          a6, -233(t6)
                  sh           s9, 27(ra)
                  lbu          s10, -249(t6)
                  lb           tp, 1042(ra)
                  lbu          a5, -339(ra)
                  lb           s8, 99(t6)
                  lb           t4, 95(t6)
                  lb           sp, -85(t6)
                  lb           s8, 1230(ra)
                  sd           a7, -184(t6) #end load_store_instr_stream_1
                  lb           t1, 1317(ra) #end load_store_instr_stream_0
                  bltu         s7, tp, 2941f
2935:             remu         t6, s4, t2
                  rem          s3, t1, a3
                  mulhsu       s10, a6, sp
                  sll          sp, t5, a6
2939:             c.addiw      a7, 9
                  c.addi16sp   sp, 160
2941:             divuw        a0, s1, s11
                  divuw        t5, t3, ra
                  sltiu        s0, zero, 1381
                  slliw        t4, t5, 20
                  slti         tp, s10, 144
                  c.mv         a6, sp
                  or           s6, a2, s4
                  mulh         s5, s6, a1
                  remw         s2, t4, s11
                  c.addi4spn   a2, sp, 416
                  bltu         s1, a4, 2964f
                  sltiu        a3, t5, -1037
                  auipc        s3, 765465
                  srai         s6, s2, 11
                  c.li         a0, 31
                  csrrwi       t3, 0x340, 19
                  lui          t5, 15519
                  bne          t2, s3, 2962f
                  blt          a5, s7, 2972f
                  andi         a3, a4, -1655
                  c.srai       s1, 18
2962:             fence
                  mul          s3, s2, a0
2964:             remu         a6, a1, s3
                  csrrw        s1, 0x340, a3
                  c.bnez       a1, 2981f
                  div          a2, t4, s10
                  xori         tp, t4, -1020
                  c.addw       s1, a4
                  c.addi16sp   sp, -16
                  srai         a1, t4, 47
2972:             fence.i
                  nop
                  sltu         ra, a6, s0
                  lui          s8, 730015
                  c.slli       a6, 17
                  xor          ra, a7, gp
                  divu         s8, s1, a2
                  sra          s10, a3, a1
                  slli         a3, gp, 6
2981:             bne          a3, s0, 2986f
                  c.beqz       a1, 2991f
                  addw         a2, a2, a3
                  beq          t4, a7, 2994f
                  slli         a1, a7, 32
2986:             mulw         a0, s8, tp
                  addi         s0, zero, -4 #init loop 1 counter
                  addi         tp, zero, -9 #init loop 1 limit
                  subw         t1, gp, sp
sub_1_99_1_t:     sltiu        a2, s11, 1873
                  addi         s0, s0, -5 #update loop 1 counter
                  addi         ra, zero, -5 #init loop 0 counter
                  addi         t3, zero, -17 #init loop 0 limit
                  remw         t2, s4, a0
                  mul          gp, t2, ra
sub_1_99_0_t:     c.addiw      t2, 19
                  srai         a0, t0, 34
                  addi         ra, ra, -10 #update loop 0 counter
                  bge          ra, t3, sub_1_99_0_t #branch for loop 0
                  nop
                  bne          s0, tp, sub_1_99_1_t #branch for loop 1
                  rem          a2, t5, s9
                  remu         ra, s9, s9
                  xori         s11, t0, 1018
                  sraiw        a2, t6, 3
                  csrrw        a4, 0x340, s3
2991:             sll          s0, s2, a3
                  addw         a7, a4, s8
                  mul          a5, t6, a3
2994:             csrrs        tp, 0x340, a1
                  c.addw       a4, a0
                  c.addi4spn   s1, sp, 608
                  ori          t4, a7, 1263
                  csrrc        s11, 0x340, s8
                  sltu         tp, t5, a1
                  c.bnez       a3, 3015f
                  c.addw       a5, a4
                  csrrs        s6, 0x340, s4
                  ori          s10, s7, -762
                  c.mv         a4, t3
                  c.lui        a7, 31
                  sraw         t4, t4, a5
                  and          a7, t5, a4
                  c.addw       s0, a5
                  c.addiw      t2, 11
                  remu         s1, a1, a3
                  srai         zero, a1, 37
                  andi         s6, s11, -548
                  c.addi       tp, 28
                  remu         s11, s5, a1
3015:             c.srai       a3, 27
                  slt          a1, s7, zero
                  c.addw       a2, a1
                  slt          s0, t5, s7
                  c.addi16sp   sp, 384
                  sltu         a1, zero, s8
                  divw         a3, s7, a6
                  c.nop
                  csrrci       s9, 0x340, 27
                  add          s9, a6, s2
                  c.ebreak;c.nop;
                  rem          s0, a0, s3
                  divu         a3, s8, s0
                  remuw        s11, a4, t2
                  sra          s8, t5, ra
                  remuw        a2, s2, t3
                  srlw         s3, sp, sp
                  srli         a4, tp, 39
                  xori         t6, t3, -141
                  or           s1, a2, s7
                  mulh         t5, t0, zero
                  c.beqz       a2, 3038f
                  beq          a5, s3, 3048f
3038:             slliw        s9, a7, 7
                  c.lui        s5, 21
                  sra          a3, a4, a0
                  c.li         t4, 25
                  c.sub        a1, a2
                  xor          gp, s7, a0
                  fence
                  remuw        t3, t5, a2
                  c.xor        a0, a1
                  .4byte 0x00100073 # ebreak
3048:             xor          s5, s10, s10
                  c.addi       s0, 28
                  sra          a7, s9, sp
                  srlw         tp, t3, t4
                  srlw         a3, s1, s11
                  slti         ra, a1, 890
                  remu         t4, a5, t5
                  addiw        t1, a7, -1857
                  mulhsu       a7, s8, t4
                  rem          s10, a5, s1
                  c.addi16sp   sp, -16
                  csrrw        tp, 0x340, s9
                  remu         t3, t2, ra
                  sltu         t6, t5, t1
                  fence.i
                  csrrs        t2, 0x340, s9
                  div          sp, ra, t0
                  and          sp, t3, t0
                  beq          s0, s0, 3075f
                  addiw        zero, t2, -802
                  c.xor        a3, a2
                  xori         t6, s5, -100
                  c.addi       a6, -1
                  bge          t3, a7, 3087f
                  c.slli       t3, 30
                  csrrs        s5, 0x340, a5
                  sllw         s1, s1, t1
3075:             c.mv         s1, s5
                  nop
                  csrrs        a1, 0x340, zero
                  rem          sp, a7, t1
                  div          tp, a5, s6
                  slt          s3, s4, s10
                  remw         zero, s3, s3
                  csrrsi       s0, 0x340, 29
                  csrrci       tp, 0x340, 4
                  c.andi       a5, -1
                  c.addi4spn   s1, sp, 480
                  andi         a7, zero, 1568
3087:             sub          ra, t3, s2
                  xori         t6, sp, -84
                  divu         s5, a6, s0
                  c.addw       a1, a5
                  c.addi16sp   sp, -16
                  mulhu        a6, s8, a7
                  xori         t5, s4, -1312
                  sraiw        s10, t3, 26
                  sraw         a3, t3, s4
                  c.addi4spn   a4, sp, 64
                  slti         t2, t1, 196
                  remw         s1, a4, s4
                  sllw         s5, a2, s2
                  c.addi4spn   a2, sp, 96
                  c.xor        a0, s0
                  la           s1, region_1+800 #start load_store_instr_stream_0
                  sh           t4, -50(s1)
                  la           t3, region_0+825 #start load_store_instr_stream_1
                  sb           t3, -1(s1)
                  sb           a5, -5(t3)
                  lb           a4, -44(s1)
                  lb           s0, 10(t3)
                  lhu          a1, -24(s1)
                  lbu          t5, 9(t3)
                  lbu          s3, -9(t3)
                  sh           t4, 60(s1)
                  lb           s10, -12(t3) #end load_store_instr_stream_1
                  sb           a0, 42(s1)
                  sb           a7, 43(s1)
                  lb           a7, 31(s1) #end load_store_instr_stream_0
                  srliw        s11, zero, 2
                  csrrs        gp, 0x340, a3
                  c.addi       s8, 19
                  add          a1, a0, s0
                  ori          s10, t0, 847
                  slliw        s6, t1, 31
                  c.li         tp, -1
                  c.nop
                  c.bnez       s1, 3126f
                  divu         a3, s9, s2
                  subw         gp, a1, t3
                  srli         t3, s7, 33
                  andi         a4, tp, 1328
                  rem          tp, t4, s6
                  rem          s3, t6, a1
                  c.andi       a0, -1
                  and          s10, t3, tp
                  ori          s6, tp, -647
                  c.bnez       a4, 3136f
                  c.bnez       a2, 3134f
                  slti         s2, t4, 839
                  mulw         t2, t6, a1
                  beq          a5, s2, 3137f
                  c.lui        t3, 9
3126:             slli         a0, zero, 3
                  and          a7, a1, a4
                  c.subw       a1, s0
                  c.nop
                  sll          s2, a4, t3
                  csrrwi       t3, 0x340, 20
                  remuw        t2, a7, t3
                  remw         sp, s8, zero
3134:             c.srai       a4, 18
                  blt          zero, s4, 3153f
3136:             c.beqz       a4, 3147f
3137:             csrrci       a4, 0x340, 0
                  sraiw        sp, s0, 22
                  slli         t3, a7, 40
                  mul          zero, s7, s10
                  add          a0, a6, s5
                  srai         s9, t3, 0
                  slli         a3, s6, 19
                  fence.i
                  xori         t4, a3, 518
                  srlw         t6, s3, s10
3147:             beq          s10, s8, 3150f
                  c.lui        a2, 22
                  sraiw        t4, s4, 15
3150:             remu         t3, a3, a1
                  or           zero, s5, s10
                  srliw        s3, sp, 8
3153:             sraw         s2, t0, s11
                  divuw        ra, zero, s11
                  addi         t6, t6, 1232
                  remu         t4, s11, a0
                  c.or         s0, a0
                  slti         s11, s1, 1670
                  remw         t5, t4, a6
                  or           ra, a1, t3
                  c.ebreak;c.nop;
                  srai         t3, t0, 59
                  c.addiw      a5, -1
                  c.nop
                  c.lui        t4, 18
                  bne          tp, s6, 3170f
                  c.andi       a2, -1
                  csrrw        t4, 0x340, s0
                  divw         a5, t2, t6
3170:             subw         a2, s0, tp
                  srai         ra, s4, 52
                  sraw         t3, s1, s2
                  slli         s3, t1, 40
                  c.addw       a4, s0
                  addiw        s10, t3, 1842
                  csrrs        a4, 0x340, a5
                  subw         s0, a3, s4
                  xori         ra, t5, 182
                  c.addw       a4, s0
                  c.beqz       s0, 3194f
                  c.add        t4, a0
                  csrrs        zero, 0x340, t5
                  blt          s2, t4, 3196f
                  div          s2, s9, t4
                  c.subw       a2, s0
                  c.or         a2, a4
                  c.beqz       a0, 3203f
                  add          tp, gp, t3
                  srli         a1, s7, 42
                  c.xor        a5, a2
                  c.addw       a4, a2
                  mul          s5, a0, ra
                  c.addw       a4, s1
3194:             xor          sp, a6, tp
                  rem          ra, s9, t1
3196:             addi         t1, a2, 673
                  sra          a3, a5, t4
                  sraiw        ra, a1, 26
                  sra          a4, sp, s5
                  sltu         s9, t6, a2
                  c.addiw      t4, 13
                  srlw         sp, s3, s3
3203:             divuw        a2, a6, s10
                  beq          s6, s7, 3220f
                  auipc        s1, 234216
                  .4byte 0x00100073 # ebreak
                  sra          s2, s6, s1
                  c.subw       a1, s1
                  remuw        t4, s10, s7
                  c.ebreak;c.nop;
                  srli         s5, s5, 3
                  blt          s9, s3, 3213f
3213:             slt          t3, t4, t5
                  c.addi4spn   a2, sp, 416
                  c.andi       s0, 21
                  mulhsu       s5, a2, a2
                  mulh         s0, ra, s9
                  csrrsi       s2, 0x340, 6
                  mulh         s2, ra, s6
3220:             c.and        a3, a0
                  fence.i
                  mulhu        s11, s6, a1
                  remu         a0, tp, s0
                  .4byte 0x00100073 # ebreak
                  c.add        t1, t0
                  subw         a5, s10, a7
                  c.addw       s1, s1
                  fence
                  slti         s8, sp, -1361
                  divu         s1, s6, s5
                  c.or         a0, a0
                  rem          sp, a2, t0
                  remu         s2, s7, a5
                  bge          s0, t3, 3246f
                  csrrsi       a5, 0x340, 20
                  add          a0, s0, sp
                  csrrc        a3, 0x340, s7
                  srlw         a7, gp, t3
                  c.or         a5, a5
                  c.xor        a3, a1
                  nop
                  c.xor        a2, a5
                  blt          s7, a1, 3252f
                  bne          a0, t3, 3257f
                  c.mv         s2, a4
3246:             remuw        s9, s9, s9
                  fence.i
                  slt          sp, s2, gp
                  csrrwi       s6, 0x340, 6
                  remw         s11, a2, t0
                  sraw         a7, s1, a3
3252:             c.addi4spn   a2, sp, 848
                  c.andi       a2, 24
                  divuw        s8, t1, a1
                  c.and        a2, a0
                  and          s3, t3, s8
3257:             beq          gp, a2, 3276f
                  srl          t5, s8, t1
                  sraw         s9, t5, t6
                  c.or         a0, a3
                  srli         t5, a5, 20
                  bltu         t6, t6, 3275f
                  div          s10, tp, sp
                  srl          tp, t6, a3
                  srlw         s5, a1, s9
                  c.addi16sp   sp, -16
                  sra          t1, s3, a1
                  remuw        t5, s5, a5
                  bne          s8, t1, 3273f
                  divu         t4, a5, a0
                  c.add        a5, s1
                  c.nop
3273:             c.andi       a3, 5
                  div          a0, a4, a6
3275:             c.srli       a2, 12
3276:             slt          a1, t2, t2
                  subw         t3, t3, t1
                  add          zero, a6, a5
                  xori         t5, a5, 1042
                  c.or         a5, a2
                  c.bnez       a3, 3297f
                  srliw        s8, s5, 7
                  addw         s8, s3, zero
                  sltiu        tp, a1, -137
                  c.mv         t1, gp
                  slt          s11, zero, sp
                  c.li         t6, 21
                  sltiu        a1, ra, 1583
                  bne          t2, s1, 3294f
                  sltiu        zero, a6, -1243
                  csrrwi       s1, 0x340, 3
                  sltiu        s1, s4, -958
                  srliw        t1, s3, 30
3294:             bltu         t1, s11, 3296f
                  c.nop
3296:             fence.i
3297:             c.beqz       a5, 3315f
                  sraiw        a0, s1, 23
                  c.nop
                  subw         t1, zero, s4
                  nop
                  mul          s5, gp, a0
                  c.beqz       a4, 3310f
                  andi         t5, s1, 1668
                  srai         zero, a4, 28
                  divw         t3, sp, sp
                  c.xor        a5, a5
                  slli         s9, a3, 21
                  slliw        s0, s6, 17
3310:             c.addi       s0, 16
                  c.bnez       a3, 3322f
                  slt          a0, gp, gp
                  rem          a3, gp, a0
                  remw         a3, gp, s6
3315:             subw         s0, s10, a2
                  c.addiw      s9, -1
                  mulhsu       gp, tp, tp
                  remu         a5, t5, a2
                  srlw         t5, a2, gp
                  xor          a5, a7, a1
                  .4byte 0x00100073 # ebreak
3322:             bltu         gp, s4, 3325f
                  c.and        a3, a5
                  csrrsi       sp, 0x340, 25
3325:             csrrs        s1, 0x340, a0
                  blt          s7, t0, 3335f
                  addw         t2, t6, s1
                  c.add        a2, s3
                  c.addi4spn   a2, sp, 16
                  c.ebreak;c.nop;
                  fence
                  c.srai       s1, 8
                  nop
                  slli         s5, s10, 40
3335:             srliw        t5, s8, 10
                  remu         sp, s1, gp
                  sltiu        s8, a2, -847
                  slliw        a4, t2, 27
                  mulhu        s11, s3, s6
                  c.addw       a5, a1
                  c.and        a1, s1
                  remw         a0, s2, t1
                  c.srai       a2, 17
                  srlw         s9, t6, t4
                  addiw        a6, s5, -483
                  c.addw       a0, a2
                  divuw        s2, s6, s2
                  addiw        s1, t1, -1192
                  slt          s6, a1, s8
                  fence.i
                  xor          gp, s9, s10
                  srli         s2, t0, 43
                  xori         s9, t5, -879
                  bne          s9, s8, 3358f
                  add          a1, a0, s7
                  sltu         a1, s7, t5
                  c.srli       a3, 25
3358:             srliw        t1, a5, 30
                  c.beqz       a1, 3372f
                  srliw        gp, t0, 14
                  c.addi4spn   a0, sp, 96
                  sll          a5, a2, s5
                  addiw        a3, s8, 1989
                  remuw        s11, t4, t3
                  c.beqz       a0, 3382f
                  auipc        a5, 544995
                  xori         a6, a6, -1285
                  srli         a3, gp, 16
                  csrrc        a6, 0x340, t0
                  xor          a3, sp, s0
                  c.sub        s0, a0
3372:             sll          t6, s6, a3
                  div          a6, a2, zero
                  beq          t1, t5, 3384f
                  mul          t1, gp, s6
                  fence
                  csrrc        a6, 0x340, s11
                  srai         s6, s6, 46
                  sltiu        a0, a3, 836
                  div          a3, s6, s3
                  c.beqz       a2, 3396f
3382:             srliw        t5, a7, 27
                  c.nop
3384:             slli         a3, gp, 10
                  sltiu        a6, a3, 1475
                  sltiu        t5, t4, -1021
                  remw         t6, s7, t2
                  xori         a0, a6, 72
                  addi         s5, s5, -1107
                  auipc        zero, 430318
                  c.lui        s1, 25
                  mulw         a7, s8, t5
                  c.nop
                  c.add        a1, tp
                  c.addi16sp   sp, -16
3396:             sll          t6, gp, ra
                  csrrwi       t3, 0x340, 17
                  .4byte 0x00100073 # ebreak
                  c.addiw      s8, 7
                  divu         s3, t1, zero
                  xor          a6, a1, a0
                  addiw        gp, t4, -591
                  sraiw        s1, s0, 30
                  srliw        sp, t3, 15
                  c.ebreak;c.nop;
                  mul          a5, ra, a2
                  mulw         sp, t5, s4
                  bne          a6, a5, 3419f
                  beq          s10, a1, 3420f
                  divu         t6, s7, a7
                  slliw        zero, a1, 21
                  beq          t0, zero, 3428f
                  bgeu         s4, a3, 3433f
                  bltu         a3, t2, 3429f
                  csrrw        s2, 0x340, s2
                  divuw        a1, a0, t2
                  c.andi       s0, -1
                  or           s10, t0, a2
3419:             blt          a3, s11, 3436f
3420:             divuw        s1, a3, s5
                  div          a3, a6, tp
                  c.addi16sp   sp, 288
                  sltu         s1, s5, t3
                  c.ebreak;c.nop;
                  c.addi       a1, -1
                  c.slli       s8, 23
                  addiw        s2, s10, -1388
3428:             ori          s10, sp, 762
3429:             bne          s10, a6, 3446f
                  remu         sp, tp, gp
                  c.or         a4, a0
                  mul          s3, zero, t5
3433:             c.srai       a2, 4
                  sub          gp, a7, t5
                  c.or         a2, s1
3436:             csrrs        s1, 0x340, s2
                  srai         a0, s10, 46
                  remu         zero, a2, s0
                  div          t3, s5, a7
                  csrrs        t4, 0x340, s9
                  remw         a4, a6, s7
                  and          t1, a4, t5
                  sraw         a2, a7, t2
                  sraw         s10, s7, ra
                  bge          s7, tp, 3462f
3446:             remuw        s2, s7, tp
                  mulhsu       s11, s0, s5
                  and          ra, a6, s10
                  andi         s8, ra, -264
                  sraw         a5, t0, a6
                  csrrc        zero, 0x340, s0
                  c.ebreak;c.nop;
                  c.nop
                  sll          t3, s10, t4
                  csrrw        a2, 0x340, t5
                  csrrs        ra, 0x340, tp
                  beq          sp, s9, 3460f
                  blt          s0, t3, 3473f
                  add          a5, t0, s11
3460:             srl          ra, t1, a3
                  xori         s1, s3, 378
3462:             remu         a3, s5, s5
                  c.addi       t5, -1
                  slliw        a3, s5, 5
                  c.slli       a2, 12
                  c.addiw      t4, 7
                  mulw         sp, a0, t4
                  fence
                  c.lui        a1, 13
                  addw         a2, s6, a6
                  bge          s11, gp, 3475f
                  c.slli       sp, 27
3473:             sltiu        t5, sp, 1943
                  mulhu        t6, a2, s0
3475:             c.subw       a2, a4
                  and          a7, t4, a0
                  divw         s11, a7, s10
                  sllw         zero, s2, a2
                  addi         a7, s10, 1541
                  fence
                  csrrc        t6, 0x340, s9
                  beq          s1, s11, 3483f
3483:             csrrc        s2, 0x340, t6
                  csrrci       s8, 0x340, 0
                  divuw        s10, sp, a6
                  div          a4, a1, s6
                  lui          s9, 849965
                  c.li         tp, 29
                  srli         gp, s3, 6
                  mulhu        t2, t4, tp
                  and          s2, a5, t4
                  beq          s1, gp, 3508f
                  bge          s6, a6, 3511f
                  mulhsu       zero, s5, s3
                  bltu         a7, t1, 3505f
                  fence.i
                  slliw        s3, tp, 12
                  fence
                  div          a3, a1, s11
                  c.nop
                  c.add        t5, gp
                  and          s3, t1, s9
                  c.addi       a6, -1
                  c.lui        a2, 27
3505:             addw         gp, a3, t3
                  sub          s3, t1, sp
                  c.nop
3508:             sllw         tp, a6, s3
                  and          s2, gp, a0
                  and          t3, a4, zero
3511:             c.addi       a5, -1
                  srl          tp, t0, t4
                  csrrci       s3, 0x340, 0
                  c.nop
                  bltu         s7, tp, 3524f
                  sllw         a7, t2, a1
                  subw         s11, a6, s10
                  addi         a1, t4, -1581
                  beq          s2, s8, 3521f
                  srliw        s1, a6, 31
3521:             fence
                  csrrs        t2, 0x340, s10
                  c.add        t1, t3
3524:             slti         t4, t0, -204
                  sraw         gp, a4, a7
                  bne          s3, a6, 3542f
                  auipc        a3, 708335
                  addw         a5, t4, s0
                  c.addi16sp   sp, -16
                  addi         s11, s5, -1231
                  c.or         a3, a5
                  auipc        t5, 904487
                  blt          a7, a6, 3542f
                  remu         s5, t0, a6
                  csrrw        a0, 0x340, a6
                  mulhu        t5, t2, s8
                  add          s0, a2, gp
                  mulh         s9, tp, gp
                  .4byte 0x00100073 # ebreak
                  xor          s8, t0, t5
                  c.add        a0, t6
3542:             slt          t2, s1, a5
                  add          a2, a1, t4
                  fence.i
                  addi         s11, s11, 503
                  c.or         a2, a3
                  c.subw       s1, a4
                  csrrw        a5, 0x340, s6
                  auipc        a5, 472237
                  addi         tp, a5, 915
                  c.beqz       s0, 3562f
                  bltu         s8, s3, 3556f
                  remu         s11, a3, s11
                  mulhsu       s2, s4, s7
                  rem          a1, s6, a6
3556:             bltu         s8, sp, 3569f
                  c.addi4spn   a5, sp, 48
                  sll          a3, s7, s10
                  slliw        a0, t3, 26
                  bne          a2, t6, 3565f
                  and          s0, ra, s4
3562:             c.and        a0, s0
                  mulhu        s5, a2, a5
                  c.addiw      t3, 3
3565:             subw         s1, t4, a1
                  blt          s2, t4, 3573f
                  mulhsu       s8, s6, a4
                  slti         s5, a6, 65
3569:             add          s6, a4, zero
                  c.addi       a6, -1
                  c.bnez       a1, 3584f
                  add          sp, s6, t4
3573:             slti         a0, a5, 1412
                  blt          a3, t0, 3594f
                  c.srai       s0, 9
                  c.and        a2, a3
                  c.nop
                  c.bnez       a5, 3592f
                  c.addi4spn   s1, sp, 144
                  bge          t5, a7, 3592f
                  srai         a5, a7, 6
                  or           a6, s6, zero
                  and          a0, s5, s7
3584:             c.addw       a0, a1
                  mulw         a5, s1, s11
                  csrrsi       s0, 0x340, 0
                  sraw         t5, s0, s10
                  mulhu        ra, sp, a3
                  sltu         s11, s1, s7
                  c.srli       a5, 2
                  c.add        a1, t1
3592:             addw         s5, s3, s7
                  lui          gp, 912915
3594:             slti         t1, s10, 853
                  c.and        a5, s0
                  c.addiw      t1, -1
                  c.li         a3, -1
                  add          t2, zero, s9
                  srlw         t3, a6, t2
                  c.slli       s3, 5
                  andi         t4, s6, 788
                  xori         zero, s3, 441
                  c.bnez       a1, 3616f
                  srl          s6, s6, t3
                  srl          t4, t3, tp
                  c.addw       a3, a5
                  mulh         a5, s3, s4
                  c.addw       a5, a2
                  c.sub        a4, a5
                  mulw         t5, a7, t3
                  sltiu        a3, a1, -985
                  csrrw        tp, 0x340, s0
                  add          t3, a0, s8
                  c.li         gp, 17
                  c.addi16sp   sp, 368
3616:             c.addw       a0, s0
                  sllw         zero, a0, ra
                  .4byte 0x00100073 # ebreak
                  csrrsi       t3, 0x340, 0
                  mulh         a3, t3, ra
                  c.andi       s1, -1
                  mul          s9, gp, s2
                  c.addi4spn   a1, sp, 160
                  csrrw        s5, 0x340, a7
                  slli         sp, a1, 36
                  la           tp, region_1+1468 #start load_store_instr_stream_1
                  sb           s1, 255(tp)
                  la           a5, region_0+1051 #start load_store_instr_stream_0
                  lb           a1, -690(a5)
                  lbu          a4, -426(a5)
                  sh           a5, 687(a5)
                  sh           s1, 817(a5)
                  sb           s8, -814(tp)
                  lb           a6, -1379(tp)
                  lhu          gp, 573(a5)
                  sb           s6, -1273(tp)
                  lhu          a0, 809(a5)
                  sb           a6, 70(a5)
                  lbu          ra, -295(tp)
                  lb           t2, -729(tp) #end load_store_instr_stream_1
                  lw           sp, 525(a5)
                  lb           zero, 16(a5)
                  lh           a2, -237(a5) #end load_store_instr_stream_0
                  c.nop
                  c.bnez       a3, 3646f
                  c.addw       a1, a1
                  csrrwi       t5, 0x340, 16
                  fence
                  c.srai       a2, 21
                  sltiu        s2, ra, 898
                  mulhsu       t6, t3, a6
                  mulh         t5, sp, zero
                  ori          t6, t5, -1665
                  c.subw       a1, s1
                  nop
                  mulw         a5, t5, zero
                  srliw        a1, s5, 26
                  remu         s2, s0, a0
                  mul          t6, s8, s8
                  c.nop
                  sll          ra, s7, a0
                  c.or         a4, a0
                  mulh         sp, tp, gp
3646:             fence
                  bgeu         a3, t5, 3663f
                  sll          s11, t2, s0
                  or           t4, s6, ra
                  auipc        s0, 590273
                  c.bnez       a5, 3667f
                  c.li         s3, 22
                  c.addi4spn   a4, sp, 848
                  c.andi       a0, -1
                  srai         s8, s3, 43
                  bge          a7, gp, 3671f
                  blt          gp, a1, 3668f
                  addi         a7, zero, 1510
                  slli         s2, s8, 21
                  sltu         a4, a6, s9
                  slliw        a3, tp, 22
                  .4byte 0x00100073 # ebreak
3663:             mulhu        ra, t1, a1
                  auipc        a6, 840428
                  remuw        a1, s2, s1
                  bgeu         tp, s7, 3679f
3667:             bgeu         a0, s6, 3678f
3668:             andi         a6, a5, -300
                  c.lui        ra, 2
                  csrrwi       s10, 0x340, 12
3671:             c.andi       a0, -1
                  mul          s10, a2, a1
                  csrrsi       t3, 0x340, 0
                  c.addi4spn   a5, sp, 624
                  srl          t5, t2, a6
                  c.addi16sp   sp, -16
                  sraw         tp, s2, t0
3678:             csrrci       a2, 0x340, 6
3679:             mul          s8, a7, sp
                  c.srli       s0, 15
                  c.addw       s0, s1
                  c.subw       a0, s1
                  slliw        s6, s10, 2
                  xori         a6, s10, -282
                  srai         gp, s2, 14
                  c.srai       s1, 20
                  c.addi16sp   sp, -16
                  sltiu        t2, s7, 91
                  andi         s9, sp, 1809
                  xori         a5, s9, -1669
                  mul          s2, t1, s9
                  fence
                  c.li         a5, 8
                  and          s10, a1, a4
                  slli         a4, t3, 63
                  c.andi       s0, 31
                  subw         ra, ra, a5
                  c.addiw      a1, 20
                  add          a5, s3, s6
                  c.or         a3, a5
                  addw         t1, t0, a6
                  mulw         a3, a5, s1
                  or           s1, a7, tp
                  xor          a1, s0, s1
                  c.bnez       a1, 3708f
                  srli         s0, t0, 13
                  c.srai       a4, 18
3708:             c.srli       a3, 5
                  srli         a6, a1, 7
                  c.andi       a2, -1
                  c.addi       s10, -1
                  fence.i
                  c.add        s9, t3
                  mul          t5, a3, s0
                  sra          a3, s9, a5
                  c.li         s5, 29
                  c.addw       a5, a4
                  csrrwi       s5, 0x340, 18
                  c.nop
                  c.xor        a2, a5
                  bne          a3, s2, 3732f
                  beq          s10, s8, 3738f
                  remu         s8, ra, s2
                  slt          t1, a2, t4
                  divu         t5, s11, a5
                  slliw        s6, s2, 17
                  xori         s5, a0, -978
                  c.srai       s0, 1
                  csrrci       ra, 0x340, 0
                  remu         sp, s3, a7
                  addi         t3, s2, 2036
3732:             xori         sp, t2, 909
                  c.bnez       a0, 3744f
                  c.addi4spn   s0, sp, 352
                  c.addiw      a4, -1
                  c.ebreak;c.nop;
                  c.li         s11, -1
3738:             c.addi4spn   a2, sp, 304
                  srai         sp, s10, 12
                  sraiw        s1, s11, 0
                  c.beqz       a0, 3746f
                  andi         zero, sp, -1816
                  auipc        s0, 330091
3744:             sraiw        s3, s6, 14
                  mulh         a6, s0, s3
3746:             fence.i
                  remw         t2, a6, t5
                  mulh         s6, s3, tp
                  bltu         sp, t5, 3762f
                  sll          s9, s6, tp
                  srl          sp, a4, t1
                  add          s8, a5, t2
                  slti         a5, a6, 777
                  divuw        s8, t0, s0
                  sll          t3, s0, s3
                  add          s5, a6, t0
                  and          a7, ra, s6
                  c.subw       a2, a0
                  slliw        gp, a6, 17
                  srl          t5, s5, a4
                  c.addi       t5, 31
3762:             div          ra, t0, a6
                  add          gp, s6, s5
                  addi         t2, s11, 1286
                  c.ebreak;c.nop;
                  csrrci       a4, 0x340, 0
                  c.addw       s0, a3
                  sltu         s2, a7, ra
                  mul          a7, a0, s9
                  subw         t2, a1, t3
                  c.sub        s0, a3
                  divu         s9, s1, a6
                  addw         s1, t0, s9
                  srlw         s2, t1, a7
                  div          t2, t3, a7
                  .4byte 0x00100073 # ebreak
                  addi         gp, s10, -215
                  rem          s3, t5, t1
                  c.addi16sp   sp, 384
                  c.bnez       a4, 3792f
                  c.xor        a0, s0
                  c.or         a3, a2
                  mulw         s6, t4, tp
                  beq          s8, gp, 3786f
                  c.andi       a1, -1
3786:             csrrw        a0, 0x340, s11
                  srai         a3, s11, 41
                  nop
                  sraw         a5, ra, s6
                  mul          gp, gp, a0
                  c.nop
3792:             c.subw       a3, a3
                  c.xor        a1, a0
                  csrrwi       a5, 0x340, 27
                  divw         a4, s3, s0
                  nop
                  bgeu         a3, s1, 3806f
                  c.bnez       a5, 3811f
                  c.or         a5, a3
                  sltu         ra, s7, s8
                  csrrci       a2, 0x340, 24
                  c.or         a4, a4
                  sraiw        t5, ra, 17
                  c.addi16sp   sp, 144
                  remw         zero, s2, a6
3806:             or           s6, a4, a3
                  c.and        a4, a3
                  srai         a4, s7, 51
                  sltu         t6, a7, a3
                  csrrci       s5, 0x340, 0
3811:             c.bnez       a4, 3826f
                  srai         tp, t0, 29
                  sra          s2, a5, t0
                  csrrc        ra, 0x340, a6
                  srlw         zero, t4, a0
                  mulw         s6, tp, a6
                  slliw        sp, a0, 29
                  mulh         s11, a5, a5
                  c.slli       s8, 11
                  csrrs        zero, 0x340, a5
                  or           sp, s9, s7
                  remuw        a5, a4, s6
                  fence
                  sltiu        t6, s1, -300
                  sllw         a5, t4, a3
3826:             sraiw        t4, s6, 23
                  fence
                  csrrw        a5, 0x340, s4
                  div          a6, s1, gp
                  mul          a3, s9, a0
                  divw         s5, t4, a6
                  addi         a6, a7, -1871
                  div          t5, s11, s0
                  c.slli       s10, 1
                  fence
                  subw         a6, a1, s9
                  bne          t6, t1, 3838f
3838:             add          a2, t5, a0
                  sraw         t2, t2, s10
                  c.xor        s0, a2
                  nop
                  c.srli       s0, 28
                  fence
                  bge          ra, tp, 3860f
                  c.beqz       a0, 3849f
                  c.nop
                  sra          a6, s1, t4
                  slti         t2, t2, -1065
3849:             srl          zero, s4, t4
                  csrrw        ra, 0x340, t2
                  c.xor        s1, a1
                  .4byte 0x00100073 # ebreak
                  csrrw        s11, 0x340, s4
                  mulhsu       s8, s1, a5
                  slliw        s10, ra, 30
                  c.addi       t1, 2
                  bne          s8, s9, 3868f
                  bne          s11, s11, 3871f
                  c.addi       a1, 17
3860:             beq          s0, a1, 3876f
                  divu         zero, s11, t0
                  divu         s2, s8, s7
                  csrrci       a3, 0x340, 10
                  c.xor        a5, s0
                  srliw        s5, s4, 29
                  addi         s10, t0, 1552
                  c.xor        a3, s0
3868:             xor          t1, t4, s6
                  bne          zero, t3, 3889f
                  .4byte 0x00100073 # ebreak
3871:             csrrwi       a7, 0x340, 18
                  srliw        a2, t0, 17
                  c.slli       s3, 11
                  csrrci       zero, 0x340, 0
                  remuw        a1, zero, t6
3876:             divw         tp, s6, s10
                  mul          a5, a5, a7
                  rem          s10, s0, a6
                  c.srli       a0, 5
                  divw         gp, s5, a7
                  c.slli       s3, 10
                  slt          t3, a1, s7
                  c.addi16sp   sp, -16
                  c.srai       s1, 2
                  mulhu        a1, a6, ra
                  xor          sp, a5, s8
                  c.xor        a4, s1
                  remuw        a7, a5, s8
3889:             srl          t3, a1, s10
                  add          s8, a1, a3
                  fence
                  remw         t5, t2, s8
                  bgeu         a7, s10, 3908f
                  fence
                  c.and        s0, a4
                  c.or         s1, a5
                  c.li         a0, 13
                  sraiw        s0, sp, 26
                  auipc        t4, 263557
                  c.sub        a2, a2
                  rem          t6, sp, sp
                  c.xor        a5, s1
                  add          s6, s5, s2
                  andi         a4, a5, -1372
                  fence
                  blt          ra, s8, 3915f
                  auipc        t3, 168616
3908:             fence.i
                  csrrw        t5, 0x340, a3
                  c.bnez       a0, 3927f
                  xori         a5, s5, -136
                  sraw         t2, a7, a7
                  addw         a5, t2, gp
                  c.subw       s1, a0
3915:             mulhu        s9, a3, a6
                  sltiu        s2, t3, 1745
                  csrrc        a0, 0x340, sp
                  or           s1, s0, s8
                  c.and        a2, s1
                  divu         s0, t5, a4
                  slli         t4, gp, 62
                  c.li         t4, 3
                  srlw         s0, t3, a7
                  csrrsi       a7, 0x340, 0
                  remu         a1, s10, a0
                  auipc        s0, 402626
3927:             slli         tp, s10, 48
                  csrrw        t6, 0x340, s6
                  c.beqz       s1, 3947f
                  slli         a6, s10, 40
                  sraw         a0, t1, a1
                  slt          s9, zero, sp
                  nop
                  slli         t4, t6, 31
                  c.ebreak;c.nop;
                  div          a3, t6, t6
                  mulh         t1, s8, a1
                  slt          ra, a2, ra
                  or           s1, t6, s8
                  .4byte 0x00100073 # ebreak
                  mulhsu       a1, t1, t4
                  remu         t5, s3, t0
                  divu         t5, s3, gp
                  fence.i
                  auipc        a7, 906369
                  slti         s11, zero, -1548
3947:             rem          a0, zero, t5
                  addw         ra, s7, a4
                  c.or         a3, a5
                  nop
                  csrrw        t2, 0x340, s1
                  csrrw        a5, 0x340, ra
                  xori         a4, s7, 1375
                  c.srli       s1, 1
                  divuw        s6, s11, t4
                  c.mv         s8, a0
                  xor          t3, ra, s9
                  divuw        s6, t4, a7
                  c.bnez       a3, 3978f
                  c.beqz       a3, 3967f
                  c.nop
                  c.slli       s0, 25
                  sllw         a5, a1, zero
                  mulhu        t4, s9, a5
                  bge          ra, s3, 3979f
                  srliw        t6, s10, 20
3967:             and          t5, s10, a0
                  sltu         s1, s6, a4
                  mulh         sp, a6, s10
                  divw         zero, a6, a4
                  c.beqz       a1, 3975f
                  auipc        t5, 1005300
                  c.or         a3, a4
                  beq          a5, s7, 3990f
3975:             divuw        s0, s1, ra
                  srliw        t6, s0, 8
                  slli         sp, ra, 1
3978:             c.srai       a0, 26
3979:             sraw         t1, a6, s11
                  sllw         t2, t1, s4
                  c.subw       s1, a4
                  srl          s11, t3, gp
                  remuw        a5, a0, a1
                  slliw        t5, t6, 30
                  ori          a1, t2, 903
                  c.and        a0, s1
                  auipc        a7, 941615
                  fence.i
                  c.subw       a2, a4
3990:             c.mv         s0, s10
                  c.addi4spn   s1, sp, 288
                  csrrc        a5, 0x340, gp
                  slliw        gp, t3, 18
                  remw         a2, s10, t0
                  addiw        a4, s6, -88
                  c.srai       s0, 11
                  add          s11, s6, a6
                  sraiw        zero, s7, 3
                  c.addi16sp   sp, 80
                  c.beqz       a2, 4010f
                  c.addiw      sp, -1
                  subw         ra, a2, a6
                  csrrci       s9, 0x340, 1
                  c.beqz       a3, 4017f
                  rem          t1, a0, t0
                  mulhsu       t1, s7, s6
                  bgeu         tp, gp, 4024f
                  c.slli       s9, 15
                  c.andi       a0, 4
4010:             remuw        sp, t1, s3
                  srai         s5, s10, 47
                  div          s3, s3, s1
                  .4byte 0x00100073 # ebreak
                  c.bnez       a5, 4032f
                  mulw         s6, t5, sp
                  csrrwi       t4, 0x340, 5
4017:             c.andi       a0, 16
                  mulhsu       t1, a0, s6
                  mul          t6, a3, t5
                  csrrc        t2, 0x340, s7
                  c.ebreak;c.nop;
                  slti         s0, s6, 501
                  c.bnez       s1, 4039f
4024:             csrrc        s11, 0x340, a5
                  bgeu         s9, ra, 4042f
                  mul          a6, s1, ra
                  c.andi       a5, 9
                  lui          s0, 322646
                  sub          s11, s2, s7
                  mulh         s10, s11, t0
                  mul          s6, a4, s1
4032:             .4byte 0x00100073 # ebreak
                  slt          a5, a2, a6
                  c.addiw      tp, -1
                  remw         a4, s3, zero
                  c.sub        a2, a3
                  slti         a2, tp, 94
                  beq          a0, t1, 4047f
4039:             c.addw       a1, s1
                  add          zero, sp, t3
                  sraiw        s8, t5, 20
4042:             sraw         s10, a1, s3
                  addi         s3, ra, 656
                  lui          s5, 793991
                  c.li         t4, 9
                  mulhu        a0, t6, zero
4047:             sra          t1, s8, s2
                  fence
                  slli         s10, t0, 26
                  slt          gp, a4, t6
                  c.li         s10, 1
                  remu         s11, a7, t0
                  mulw         a7, t1, a7
                  c.or         a4, a4
                  c.beqz       a0, 4056f
4056:             sraw         a2, s11, t6
                  srl          s3, t3, tp
                  mulw         s6, s3, gp
                  c.bnez       a0, 4075f
                  c.or         a4, s1
                  c.and        a3, a3
                  xor          t6, a6, s0
                  xori         s2, a5, -689
                  subw         ra, t5, s4
                  beq          a6, a1, 4076f
                  and          s2, t0, a5
                  remu         a7, s5, s9
                  c.andi       s1, -1
                  addi         s11, gp, 1917
                  csrrw        sp, 0x340, s0
                  csrrci       zero, 0x340, 0
                  c.sub        a2, a3
                  addw         s3, s3, t5
                  mulhsu       t6, t5, s7
4075:             remuw        s2, a5, t1
4076:             c.add        a1, s3
                  mulw         t1, s3, t6
                  csrrsi       t6, 0x340, 0
                  addw         zero, s0, t4
                  csrrwi       s0, 0x340, 10
                  sltiu        t1, t1, -525
                  mulh         ra, t1, t6
                  c.addi16sp   sp, 96
                  mulhu        a0, a5, t3
                  divuw        t6, zero, s10
                  csrrci       a6, 0x340, 0
                  divuw        s0, s10, zero
                  lui          s10, 104634
                  remuw        t6, s10, s3
                  .4byte 0x00100073 # ebreak
                  c.and        s1, a5
                  c.mv         t3, t4
                  mulh         a2, a1, a7
                  mulh         a1, a4, s8
                  srli         s0, t5, 26
                  bne          a6, tp, 4107f
                  c.nop
                  c.add        a3, sp
                  srliw        t4, s3, 25
                  mul          t5, s9, s1
                  auipc        s10, 141751
                  sraiw        t1, zero, 14
                  c.slli       s9, 21
                  sraw         a6, s3, s6
                  bne          a3, t0, 4118f
                  sraiw        sp, t0, 12
4107:             slt          t6, s2, s7
                  csrrci       t5, 0x340, 0
                  and          a6, s11, s11
                  srlw         a7, s1, a3
                  ori          gp, ra, -164
                  remu         t2, t2, s0
                  bgeu         t4, s1, 4122f
                  c.addw       a1, a3
                  bltu         s1, s1, 4128f
                  divw         a2, t3, a2
                  c.addi4spn   s1, sp, 896
4118:             slliw        s3, sp, 18
                  slt          s1, tp, tp
                  divu         tp, a0, sp
                  divw         t1, s9, s5
4122:             remuw        a2, a7, sp
                  csrrwi       s3, 0x340, 6
                  csrrci       t6, 0x340, 21
                  fence.i
                  andi         zero, s11, -1986
                  c.nop
4128:             beq          t0, s10, 4140f
                  xori         s9, a6, -688
                  bge          t5, t6, 4134f
                  andi         s8, a2, 1929
                  div          t5, s6, sp
                  addiw        a2, a0, 138
4134:             bgeu         gp, a1, 4150f
                  or           zero, s8, tp
                  c.addi4spn   a5, sp, 720
                  blt          s8, s6, 4140f
                  c.addi4spn   a4, sp, 16
                  c.mv         s8, a4
4140:             addiw        t3, a7, -1333
                  c.lui        s1, 10
                  bge          a3, tp, 4161f
                  div          a1, tp, a7
                  subw         a5, a6, s10
                  c.andi       a5, -1
                  mul          tp, a4, a7
                  c.mv         t4, t5
                  c.or         a3, s0
                  slli         ra, gp, 53
4150:             remuw        sp, t6, a3
                  sll          sp, t6, s6
                  c.or         s1, a4
                  lui          t5, 573729
                  mulh         s10, a2, t1
                  bltu         ra, t4, 4171f
                  srliw        a5, a5, 6
                  andi         a2, a5, -2005
                  c.addi4spn   a4, sp, 752
                  fence
                  divu         s0, t1, s1
4161:             slt          a3, s1, s6
                  remu         s10, t3, s7
                  andi         t5, s8, -1919
                  srai         t6, t3, 45
                  csrrs        a1, 0x340, a4
                  c.mv         sp, s7
                  bltu         s6, s4, 4172f
                  csrrs        a0, 0x340, s3
                  slli         s8, a2, 59
                  beq          s5, t6, 4183f
4171:             c.lui        tp, 27
4172:             and          s9, a4, tp
                  c.add        a1, a2
                  c.andi       a5, -1
                  csrrw        a6, 0x340, t4
                  divu         t4, zero, t3
                  remu         tp, s6, tp
                  c.addi       s11, -1
                  srl          tp, s6, a6
                  srl          s3, t1, s8
                  div          s9, sp, s3
                  c.xor        a2, a1
4183:             csrrsi       t5, 0x340, 0
                  srl          s9, t3, a2
                  addw         tp, zero, s7
                  csrrsi       t2, 0x340, 17
                  csrrs        sp, 0x340, tp
                  fence
                  mulh         t4, s8, t2
                  c.srli       a1, 14
                  add          a1, t1, a2
                  c.srai       a4, 24
                  csrrci       s1, 0x340, 2
                  remw         s11, a1, s2
                  csrrsi       a7, 0x340, 0
                  c.mv         s10, ra
                  add          a7, a2, s11
                  c.li         s0, 12
                  c.srai       a2, 29
                  srlw         tp, a7, s2
                  fence
                  rem          a7, zero, a0
                  mulh         t6, s11, s8
                  auipc        a1, 434546
                  c.xor        s1, a3
                  divuw        s10, a1, gp
                  slli         a2, s10, 52
                  bge          s10, sp, 4223f
                  subw         s11, a5, t5
                  c.srai       a2, 3
                  c.xor        s1, a0
                  remuw        a5, sp, a7
                  c.slli       tp, 10
                  bgeu         zero, t5, 4224f
                  sll          t6, s1, a1
                  c.srai       s1, 27
                  fence.i
                  c.sub        a5, a2
                  slti         t1, a7, -675
                  c.addi16sp   sp, 240
                  csrrs        a3, 0x340, a5
                  auipc        s10, 704569
4223:             divu         s3, s1, s1
4224:             addiw        t6, a1, -1375
                  c.add        a7, s8
                  srliw        t1, a6, 30
                  fence.i
                  c.li         a0, 13
                  slli         t6, ra, 41
                  csrrc        s1, 0x340, t5
                  csrrsi       t3, 0x340, 0
                  addi         a0, t5, -1694
                  ori          t5, a3, 276
                  and          gp, gp, a0
                  c.addw       a5, a3
                  xori         zero, t5, -266
                  addiw        s3, t6, 1554
                  rem          a6, s3, a0
                  c.bnez       a4, 4241f
                  sub          tp, s6, t5
4241:             c.and        a4, a5
                  csrrci       s1, 0x340, 30
                  addi         s9, t1, -394
                  nop
                  csrrci       a6, 0x340, 0
                  c.andi       a4, -1
                  c.nop
                  mulh         s2, s1, s5
                  sll          t4, s0, a0
                  divw         t2, ra, s3
                  slt          sp, s0, s4
                  nop
                  fence
                  srliw        ra, t2, 30
                  xori         a3, s0, -261
                  ori          s8, tp, -281
                  rem          a5, t0, s1
                  xori         s2, s4, -1997
                  addiw        a3, a1, 1245
                  divw         t4, t4, t0
                  bge          s11, ra, 4272f
                  c.andi       a5, -1
                  c.nop
                  csrrwi       s2, 0x340, 2
                  remu         s1, s9, t1
                  sraiw        a1, s0, 9
                  c.and        a5, a5
                  slli         s5, ra, 4
                  addw         a3, t4, a1
                  nop
                  csrrc        ra, 0x340, t5
4272:             srl          s10, zero, gp
                  mul          s9, s9, a5
                  c.or         a2, a4
                  sra          t1, s11, a1
                  addiw        a4, t5, 615
                  auipc        s2, 1047169
                  auipc        t4, 545677
                  addi         a7, zero, 5 #init loop 0 counter
                  fence.i
                  c.and        a4, a1
                  xor          zero, t1, t4
                  c.andi       a0, 14
                  addi         a5, zero, -13 #init loop 0 limit
                  c.subw       a1, a1
                  c.mv         t4, s0
sub_1_105_0_t:    xor          gp, a6, s4
                  csrrc        a4, 0x340, t5
                  addw         t1, s0, t0
                  c.xor        a4, a0
                  slliw        s2, s2, 24
                  addi         a7, a7, -4 #update loop 0 counter
                  slliw        s0, s3, 28
                  xori         t2, s5, 174
                  c.addi4spn   a2, sp, 544
                  mul          a3, s0, tp
                  sllw         a0, t5, s3
                  c.addi16sp   sp, -16
                  sub          a1, a6, s9
                  mul          a6, a2, s0
                  bge          a7, a5, sub_1_105_0_t #branch for loop 0
                  csrrc        s3, 0x340, t6
                  sltu         s8, a7, s5
                  c.addi16sp   sp, -16
                  or           t3, a7, t2
                  csrrs        a6, 0x340, s5
                  div          s11, s7, s1
                  fence
                  sll          t6, s4, a1
                  fence.i
                  c.add        a2, ra
                  bltu         t3, t5, 4302f
                  csrrsi       a5, 0x340, 25
                  sra          s6, s0, s0
                  bge          s2, a1, 4308f
                  bgeu         a4, s11, 4296f
                  subw         s0, a1, t1
                  remu         s1, a1, sp
                  c.subw       a5, s1
4296:             addiw        t5, s5, 403
                  c.bnez       a1, 4310f
                  srli         t4, t2, 6
                  divu         s5, t1, s4
                  c.beqz       a1, 4315f
                  c.addi       t1, 30
4302:             bltu         gp, s8, 4322f
                  divu         t3, ra, s2
                  divw         t5, t3, t1
                  csrrci       zero, 0x340, 14
                  sub          s11, sp, t2
                  c.addi       s2, -1
4308:             c.ebreak;c.nop;
                  addw         a1, s5, t0
4310:             mulhu        s8, t5, a1
                  c.mv         a2, a1
                  sltiu        t2, s11, -730
                  divuw        s8, s2, a7
                  rem          a7, t6, tp
4315:             addw         a3, a0, s1
                  c.addi       a0, -1
                  c.andi       a3, -1
                  auipc        zero, 187893
                  csrrs        zero, 0x340, t3
                  c.or         s0, a3
                  sraiw        t5, ra, 28
4322:             c.addi16sp   sp, 416
                  bgeu         t5, s10, 4330f
                  div          s1, a1, t1
                  beq          t2, a2, 4341f
                  c.beqz       a4, 4330f
                  divw         s11, ra, ra
                  c.sub        s0, s0
                  c.add        s2, s6
4330:             mulw         a2, t3, a0
                  xori         s0, tp, -316
                  c.li         a7, -1
                  slliw        t4, s9, 21
                  bne          a5, s4, 4354f
                  remuw        t5, s5, a0
                  c.add        gp, a2
                  c.addi4spn   a3, sp, 544
                  blt          a1, t6, 4355f
                  addw         s3, a5, s10
                  auipc        t6, 11191
4341:             addi         a2, a2, 1731
                  c.beqz       a5, 4354f
                  nop
                  sraw         a2, tp, zero
                  blt          ra, t3, 4360f
                  c.srli       s1, 11
                  c.addi       t2, 11
                  bne          a3, a6, 4357f
                  beq          a2, s8, 4353f
                  mulh         a5, sp, sp
                  bgeu         s3, s9, 4367f
                  c.andi       s0, -1
4353:             subw         a0, a2, s6
4354:             blt          t3, t3, 4365f
4355:             c.add        t6, s7
                  divw         a1, a2, t0
4357:             divu         s8, t0, t4
                  and          s11, t0, a3
                  c.srli       a4, 12
4360:             c.li         a2, -1
                  sll          gp, s0, s0
                  remuw        a0, gp, a1
                  slliw        a7, t4, 16
                  rem          s3, s6, a5
4365:             c.and        a3, s0
                  c.ebreak;c.nop;
4367:             bge          s2, t5, 4384f
                  divw         s1, a6, t3
                  c.addi       s10, -1
                  remu         s3, a0, t3
                  xor          t6, s9, t1
                  c.addw       s1, a1
                  blt          t6, s10, 4386f
                  c.bnez       a5, 4389f
                  bne          t4, t5, 4394f
                  c.lui        a1, 6
                  slliw        s1, a3, 19
                  sll          a3, t0, zero
                  c.addi16sp   sp, -16
                  slli         t6, zero, 32
                  addiw        a0, ra, -993
                  mulhsu       t1, a4, t5
                  c.addi16sp   sp, 48
4384:             csrrwi       a1, 0x340, 13
                  c.addw       a3, a3
4386:             rem          t5, s0, a4
                  c.addi16sp   sp, -16
                  c.ebreak;c.nop;
4389:             div          ra, s11, sp
                  mulhsu       a0, t6, a0
                  c.addi4spn   s0, sp, 720
                  c.slli       t6, 9
                  ori          a0, t0, 952
4394:             srl          s1, s0, a7
                  remuw        t1, s0, t2
                  nop
                  sltu         a3, a1, ra
                  c.xor        a1, a4
                  sub          a5, a2, a3
                  bne          zero, t6, 4416f
                  div          sp, sp, s10
                  srliw        t4, tp, 3
                  remu         t3, s7, t3
                  csrrs        a7, 0x340, ra
                  beq          s10, s4, 4410f
                  c.srli       a5, 27
                  divw         s10, t2, a7
                  remu         s5, sp, t2
                  c.subw       a5, a0
4410:             subw         s2, a0, a5
                  c.mv         a0, a1
                  fence.i
                  csrrw        s0, 0x340, a2
                  srai         ra, s8, 44
                  mulhsu       a4, a6, ra
4416:             fence.i
                  la           t6, region_0+1578 #start riscv_hazard_instr_stream_12
                  lb           s0, 238(t6)
                  lw           s6, -182(t6)
                  lb           a5, 255(t6)
                  lbu          s6, -24(t6)
                  csrrc        a5, 0x340, a5
                  c.slli       s5, 28
                  mul          s6, a6, s6
                  csrrci       s0, 0x340, 7
                  lbu          s6, -242(t6)
                  lbu          s0, -118(t6)
                  addi         s5, s5, 1078
                  csrrsi       a5, 0x340, 0
                  lbu          a6, 112(t6)
                  lb           a5, -147(t6)
                  lb           a6, -40(t6)
                  c.li         a0, -1
                  sb           a6, 189(t6)
                  csrrc        a6, 0x340, a5
                  sh           s0, 114(t6)
                  lh           s6, 108(t6)
                  lbu          a0, -111(t6)
                  sraiw        a5, a6, 31
                  lbu          s5, 107(t6)
                  sllw         s5, s0, s6
                  lwu          a0, 206(t6)
                  sw           s6, -14(t6)
                  lbu          s5, -73(t6)
                  lbu          s6, -165(t6)
                  lbu          s6, -102(t6)
                  lb           s0, -83(t6)
                  slti         s5, s0, 234
                  sb           s0, 199(t6)
                  sub          a5, a0, s0
                  lh           s5, -104(t6)
                  c.andi       s0, 14
                  mulw         a5, a6, a6
                  lb           s0, -256(t6)
                  c.add        a0, a0
                  div          s0, a5, s5
                  add          a6, a0, a6
                  lhu          s0, -244(t6)
                  lbu          a0, -230(t6) #end riscv_hazard_instr_stream_12
                  addi         t2, t0, -502
                  sltu         a1, s10, ra
                  fence.i
                  c.add        s11, s10
                  sll          a3, t1, a3
                  mulh         s5, t1, t4
                  addiw        zero, t3, 807
                  slliw        a6, s11, 11
                  c.li         a5, 25
                  c.andi       a1, 3
                  c.srli       a4, 20
                  slli         s10, a7, 4
                  c.and        a3, s0
                  andi         a6, s8, 1360
                  beq          t2, a2, 4440f
                  c.andi       s1, 15
                  mulhu        s5, s11, sp
                  sraw         s11, s1, t2
                  andi         t4, sp, -845
                  .4byte 0x00100073 # ebreak
                  or           a0, s9, s6
                  subw         s11, a2, t6
                  sllw         s9, s2, t2
4440:             fence.i
                  sra          s6, s6, a7
                  addiw        s1, a3, 492
                  auipc        s6, 19866
                  c.add        s10, gp
                  srlw         s10, s7, t5
                  xor          t1, a6, t2
                  c.add        s11, a5
                  csrrwi       a6, 0x340, 30
                  remu         s1, a0, a0
                  c.xor        a2, a5
                  c.ebreak;c.nop;
                  or           s1, gp, gp
                  c.and        a4, a2
                  rem          a1, t2, s9
                  andi         s0, a2, -728
                  mul          gp, s10, s0
                  andi         sp, a1, -1191
                  c.beqz       a0, 4471f
                  addi         s1, s0, 733
                  add          tp, s8, s5
                  nop
                  beq          s5, a0, 4476f
                  beq          s9, tp, 4474f
                  addw         a4, t4, t1
                  and          s10, s9, a3
                  c.add        gp, s9
                  csrrsi       s6, 0x340, 5
                  beq          a7, a1, 4475f
                  c.xor        a3, a1
                  c.addi16sp   sp, 368
4471:             c.addi16sp   sp, -16
                  c.nop
                  c.addw       a1, a4
4474:             and          s1, a1, a2
4475:             add          s3, t2, a1
4476:             c.andi       s0, 0
                  slliw        a2, t4, 17
                  or           a3, t2, a5
                  bgeu         s0, s10, 4490f
                  srliw        ra, a1, 13
                  mulh         t6, s9, t0
                  mulhu        s10, s0, s4
                  c.addi4spn   a4, sp, 352
                  sltu         s5, s4, t1
                  divu         s10, t5, s2
                  mulhsu       a2, t0, a7
                  divw         zero, s2, a7
                  c.srai       a4, 12
                  xori         s8, a2, -1780
4490:             mulh         gp, t4, t2
                  mulhsu       t5, a0, s8
                  lui          sp, 919493
                  addi         a3, t1, 442
                  srliw        a0, a7, 9
                  c.xor        a1, a3
                  and          a6, s0, ra
                  divw         s5, a3, t6
                  mulhsu       ra, a3, sp
                  c.or         a5, s0
                  fence
                  c.addi4spn   a5, sp, 176
                  sllw         a7, a7, gp
                  sll          s5, zero, tp
                  mulhsu       s0, a6, s3
                  and          s10, zero, s2
                  slt          t4, a5, a6
                  c.add        s5, s5
                  blt          sp, t5, 4518f
                  divu         gp, tp, s11
                  c.bnez       a1, 4526f
                  blt          s2, a5, 4512f
4512:             bge          a7, a4, 4530f
                  csrrc        t6, 0x340, a2
                  divw         a3, a6, sp
                  c.bnez       a1, 4517f
                  sra          s2, t5, t6
4517:             slli         s3, t0, 38
4518:             srli         sp, s3, 49
                  rem          s1, tp, a1
                  rem          t4, s8, s4
                  remw         t5, gp, gp
                  sltiu        a1, s1, -1434
                  beq          s0, a6, 4526f
                  sltu         t4, s2, t0
                  bne          a4, s6, 4538f
4526:             addw         s5, sp, tp
                  bltu         a6, a1, 4540f
                  or           ra, sp, s3
                  csrrci       a3, 0x340, 0
4530:             c.slli       t2, 29
                  c.addw       a1, a1
                  sra          s10, a2, s10
                  sll          s0, s4, t4
                  c.ebreak;c.nop;
                  sllw         s1, s7, s9
                  sltu         tp, a0, sp
                  csrrw        a3, 0x340, s0
4538:             slti         s1, a7, 1625
                  sra          zero, s10, zero
4540:             mul          zero, s2, t1
                  srai         s1, a6, 62
                  c.addiw      t3, 7
                  bne          t2, a3, 4544f
4544:             c.addiw      s2, -1
                  divu         t3, a2, s6
                  slti         s11, s3, 601
                  c.bnez       a2, 4561f
                  slti         a2, s10, -1779
                  srai         s9, t5, 50
                  remw         a1, s6, t3
                  bne          s10, a2, 4556f
                  srliw        zero, a0, 25
                  rem          t5, t4, a1
                  c.srli       s0, 5
                  add          s2, s10, a2
4556:             nop
                  csrrwi       a0, 0x340, 26
                  sll          a1, a1, a0
                  c.or         a5, s0
                  csrrs        t3, 0x340, t3
4561:             c.slli       s0, 31
                  sltu         gp, t3, a2
                  sll          a0, ra, a6
                  ori          gp, t0, -663
                  divu         s3, s5, a5
                  and          gp, t3, s5
                  divu         a4, s6, t3
                  c.bnez       a4, 4585f
                  c.and        s0, a4
                  bltu         s4, a0, 4573f
                  c.srai       a3, 7
                  addi         a7, a4, 1635
4573:             remuw        a2, t6, ra
                  sltu         a7, a6, s10
                  mulhu        t6, t2, s11
                  c.xor        a2, a2
                  addiw        s6, s11, 309
                  remuw        s0, a0, tp
                  c.addiw      t3, 24
                  slt          s0, t3, t5
                  divw         s2, t4, t0
                  c.addiw      s10, 27
                  beq          s7, s10, 4599f
                  c.add        t4, s2
4585:             sraw         tp, a4, s10
                  addw         t6, s5, s3
                  slti         sp, s8, -1758
                  and          a1, s1, s0
                  c.addw       a1, a3
                  beq          s2, s8, 4603f
                  csrrsi       a4, 0x340, 9
                  fence
                  c.lui        s10, 17
                  beq          zero, s2, 4613f
                  csrrwi       tp, 0x340, 20
                  nop
                  c.ebreak;c.nop;
                  c.srai       s1, 13
4599:             c.beqz       a4, 4617f
                  c.add        t6, s4
                  mulw         a0, ra, s9
                  mulhsu       a7, tp, t2
4603:             bge          t0, t2, 4616f
                  c.srai       a1, 13
                  c.mv         t1, a0
                  c.and        a3, a5
                  bge          tp, t4, 4614f
                  sraw         t4, t6, s4
                  c.nop
                  c.ebreak;c.nop;
                  srai         s9, t4, 62
                  srai         a7, s3, 8
4613:             slt          a4, t3, t5
4614:             and          a6, s9, s8
                  c.andi       a0, 11
4616:             andi         a6, gp, 1699
4617:             mulhsu       s11, s5, s5
                  remw         s2, t0, t4
                  c.ebreak;c.nop;
                  srlw         a7, s2, tp
                  mul          sp, gp, a7
                  c.lui        a3, 16
                  c.addi4spn   a2, sp, 800
                  rem          s10, ra, a7
                  csrrw        ra, 0x340, gp
                  mul          a5, s8, s3
                  c.bnez       s1, 4643f
                  and          s1, a1, s5
                  .4byte 0x00100073 # ebreak
                  remw         a0, s3, a5
                  c.ebreak;c.nop;
                  sllw         a6, s3, a5
                  c.addi4spn   a1, sp, 176
                  c.li         t5, -1
                  c.bnez       a4, 4648f
                  slti         s1, s11, 950
                  mulw         a7, s11, ra
                  sll          s1, a5, a6
                  bne          s1, s11, 4655f
                  slli         t5, sp, 49
                  lui          gp, 939679
                  c.subw       a0, a1
4643:             addw         a0, s7, a6
                  bne          a4, s11, 4648f
                  mulhu        t2, s11, s10
                  sra          s2, a4, tp
                  csrrw        t3, 0x340, t0
4648:             sll          t1, a6, s4
                  srl          t2, s7, a3
                  add          s10, s10, a6
                  c.addi16sp   sp, 288
                  csrrwi       a4, 0x340, 8
                  mulhsu       s2, s4, s2
                  c.srli       a5, 3
4655:             c.srai       a2, 5
                  c.and        a4, a3
                  divw         a3, t3, a3
                  c.ebreak;c.nop;
                  sltu         ra, tp, t6
                  mulw         s0, s1, s11
                  csrrs        s9, 0x340, s10
                  bge          a6, sp, 4666f
                  xor          a3, s2, a2
                  slli         t2, t5, 18
                  sltu         zero, s8, t2
4666:             srl          s11, t3, s1
                  slti         a6, s3, -1682
                  srliw        a5, s8, 3
                  sraw         a3, s6, s11
                  csrrs        s10, 0x340, s4
                  blt          s0, a0, 4684f
                  remu         a7, s7, s5
                  c.and        a4, a4
                  subw         t5, s7, s0
                  c.addi       a1, -1
                  mulhu        s9, s0, t3
                  mul          a6, a6, t6
                  slti         s9, tp, 1124
                  c.add        a3, a4
                  mulhu        s8, s8, s0
                  and          ra, t5, t3
                  c.srai       a4, 8
                  remw         a2, ra, ra
4684:             addw         t2, t0, t5
                  c.subw       a0, a3
                  divu         s11, a0, gp
                  sllw         s1, s4, t0
                  c.li         t2, -1
                  xor          tp, s5, t6
                  c.addi       s2, -1
                  c.mv         t2, s8
                  divu         a4, s8, a1
                  rem          a6, a6, gp
                  .4byte 0x00100073 # ebreak
                  c.nop
                  xor          s6, zero, t5
                  fence.i
                  remw         tp, s2, tp
                  slliw        zero, zero, 20
                  c.mv         s10, a7
                  bgeu         a7, t6, 4712f
                  ori          t2, a6, -950
                  bltu         s11, t1, 4712f
                  csrrc        sp, 0x340, t6
                  div          t5, a0, t3
                  srliw        t1, ra, 24
                  divw         t5, s11, s7
                  srai         a7, a2, 59
                  bgeu         s11, s11, 4720f
                  slti         s5, t0, -901
                  fence
4712:             remu         s8, a3, tp
                  rem          s10, s2, a5
                  c.addi       t4, 30
                  xori         s3, s11, 771
                  add          t6, t0, s5
                  fence
                  c.mv         s8, s5
                  la           a2, region_0+1627 #start riscv_load_store_hazard_instr_stream_19
                  lbu          a3, -15(a2)
                  lw           a1, -15(a2)
                  csrrc        s10, 0x340, t1
                  sb           s4, -15(a2)
                  lb           ra, 14(a2)
                  csrrsi       t5, 0x340, 26
                  addw         t1, a6, s0
                  lb           t1, -15(a2)
                  sh           s5, -15(a2)
                  lbu          t2, 13(a2)
                  lbu          t1, -15(a2)
                  lhu          a3, -15(a2)
                  sh           a1, -15(a2)
                  andi         sp, s0, -1909
                  lhu          t4, -15(a2)
                  sw           t0, -15(a2) #end riscv_load_store_hazard_instr_stream_19
                  subw         a6, a0, s5
4720:             bne          a4, s5, 4735f
                  mulh         a3, s10, a1
                  sllw         s11, s10, s5
                  c.li         s10, 9
                  xor          sp, t4, s7
                  c.or         s1, a4
                  remu         a5, s0, t5
                  divw         s5, a5, s4
                  sltiu        t6, t0, 1640
                  sra          s2, zero, s10
                  c.sub        a1, a0
                  c.beqz       s1, 4746f
                  srliw        a3, sp, 8
                  c.mv         s6, s11
                  slti         a5, s10, -1883
4735:             c.sub        s1, a0
                  c.add        s8, s1
                  bgeu         s6, a6, 4747f
                  andi         t5, t3, 1350
                  c.slli       s9, 20
                  srl          a7, s4, s5
                  srliw        zero, t1, 10
                  fence.i
                  mulhsu       a3, a2, a0
                  csrrsi       t3, 0x340, 0
                  sllw         a1, zero, s3
4746:             rem          zero, s2, s0
4747:             .4byte 0x00100073 # ebreak
                  sub          t2, zero, s3
                  slti         s1, s6, -552
                  divu         s5, s7, s5
                  srai         a5, s3, 52
                  slliw        s8, t0, 13
                  xori         t3, gp, 1333
                  lui          a7, 510157
                  c.slli       a2, 31
                  c.addi       sp, -1
                  .4byte 0x00100073 # ebreak
                  mulw         sp, a3, a0
                  srlw         t4, s8, t6
                  remw         a6, s10, a5
                  srlw         zero, t6, a2
                  add          s6, gp, t4
                  bge          zero, a1, 4779f
                  mul          t5, a0, t3
                  c.nop
                  andi         s5, a7, -1553
                  c.addi4spn   s1, sp, 864
                  xori         gp, t4, 1037
                  beq          a2, s0, 4778f
                  bltu         s4, a7, 4787f
                  c.addi       t6, -1
                  rem          s5, t2, s7
                  sraw         s11, a6, a7
                  c.xor        a0, s1
                  sub          t2, s3, s7
                  csrrsi       s10, 0x340, 0
                  slt          s3, a5, t5
4778:             c.or         a5, a0
4779:             remw         s0, t4, s0
                  xori         t4, a6, -1397
                  srliw        a3, a7, 29
                  srl          a0, a5, ra
                  bne          a5, s3, 4795f
                  slliw        a4, a7, 21
                  csrrc        a5, 0x340, s7
                  slliw        gp, a1, 30
4787:             c.add        a4, a4
                  bltu         zero, s4, 4790f
                  sltu         a4, gp, s8
4790:             auipc        t5, 997814
                  srai         t2, s2, 38
                  c.addi       a6, 18
                  divw         t6, a1, a6
                  sub          a6, a2, s6
4795:             nop
                  add          t6, s7, s9
                  srliw        s10, t5, 7
                  nop
                  divw         t3, s10, tp
                  remw         a4, s2, s5
                  sltu         gp, t6, s6
                  c.addiw      a4, 7
                  slli         s1, gp, 27
                  mul          s8, a1, tp
                  c.beqz       a5, 4816f
                  csrrci       a4, 0x340, 16
                  c.li         ra, 23
                  sra          s1, s7, tp
                  c.beqz       a2, 4829f
                  add          t6, zero, gp
                  c.sub        s0, s1
                  divuw        t6, t2, s4
                  remu         a5, tp, t4
                  subw         a3, s4, s2
                  addiw        s9, t4, 163
4816:             srlw         t2, a7, a6
                  c.addi16sp   sp, -16
                  mulhu        t1, t4, s2
                  c.srli       a4, 21
                  csrrwi       s5, 0x340, 27
                  c.xor        a1, s1
                  csrrwi       sp, 0x340, 1
                  c.beqz       s0, 4833f
                  c.mv         gp, s1
                  or           s11, tp, a4
                  subw         s2, a4, s6
                  remw         s1, a2, s7
                  and          ra, t4, sp
4829:             c.beqz       s1, 4845f
                  or           s3, t3, a5
                  c.sub        a5, a0
                  c.li         a5, -1
4833:             bne          s11, t0, 4848f
                  mul          s6, a6, a5
                  srli         ra, t4, 27
                  c.srai       a3, 19
                  fence.i
                  c.srai       a5, 2
                  csrrw        t1, 0x340, s8
                  add          t1, tp, a1
                  fence
                  csrrci       a1, 0x340, 5
                  nop
                  c.slli       t3, 3
4845:             andi         t6, s0, 185
                  c.mv         t2, a5
                  c.add        tp, s5
4848:             c.addi16sp   sp, 416
                  mulh         a4, s4, s10
                  mulhu        s9, t1, s2
                  lui          a0, 796712
                  slliw        s5, s9, 7
                  c.ebreak;c.nop;
                  sltiu        a5, t6, -889
                  sra          a0, s2, gp
                  nop
                  mulh         tp, s9, s10
                  csrrw        s3, 0x340, s4
                  c.srli       a3, 25
                  addi         s2, a5, 795
                  csrrw        a2, 0x340, a7
                  c.addw       a3, s1
                  c.mv         a5, s9
                  csrrs        s11, 0x340, a0
                  csrrc        gp, 0x340, t0
                  c.xor        a5, s1
                  sraiw        s9, a0, 14
                  sra          s2, a6, t0
                  addiw        s1, s11, 470
                  csrrw        t3, 0x340, s2
                  c.addi16sp   sp, -16
                  bltu         t0, a0, 4885f
                  c.beqz       s1, 4875f
                  c.lui        a3, 18
4875:             fence.i
                  divu         gp, t4, s1
                  c.srai       s0, 9
                  addiw        a4, s11, 1290
                  add          t3, s7, t5
                  sltiu        t4, t3, -740
                  c.addi       t4, 10
                  sub          sp, s5, s3
                  lui          s8, 44323
                  srliw        a2, a1, 13
4885:             remu         s1, s9, s0
                  srli         zero, s1, 9
                  c.addw       a0, a2
                  bltu         t6, a4, 4904f
                  sraiw        s1, a0, 18
                  mul          a3, a2, ra
                  srliw        a1, s10, 25
                  addw         a5, a6, zero
                  andi         a1, s11, -1436
                  addiw        s10, t2, -1073
                  .4byte 0x00100073 # ebreak
                  fence.i
                  bge          s7, s3, 4902f
                  beq          s8, tp, 4911f
                  c.addi16sp   sp, -16
                  mulw         zero, t2, t4
                  c.and        a5, a4
4902:             c.nop
                  mulw         t3, t5, t2
4904:             xor          s6, a0, ra
                  subw         s0, sp, s4
                  and          s3, a1, a3
                  c.xor        a4, a5
                  c.addi       ra, -1
                  csrrs        tp, 0x340, t3
                  sra          a6, sp, s5
4911:             .4byte 0x00100073 # ebreak
                  c.andi       a1, 8
                  mulw         t6, t5, s2
                  sraw         s6, s0, a3
                  remuw        t2, s10, s11
                  and          t2, s1, ra
                  c.srli       a5, 19
                  addw         t1, a0, a0
                  andi         s2, s5, -1684
                  xor          sp, s8, s5
                  sllw         s8, s3, t1
                  ori          a1, a2, -46
                  nop
                  addi         t2, sp, -344
                  c.srli       s1, 30
                  c.beqz       a4, 4939f
                  beq          s6, a5, 4938f
                  csrrwi       tp, 0x340, 27
                  bltu         tp, t1, 4930f
4930:             bgeu         a1, s11, 4949f
                  c.sub        a1, s0
                  mulhu        s1, t5, a5
                  mulw         s5, a2, t3
                  xori         s8, s9, -1619
                  divw         gp, a2, s10
                  sub          t6, t0, tp
                  .4byte 0x00100073 # ebreak
4938:             and          sp, s6, ra
4939:             or           t3, a5, s5
                  c.andi       a4, 3
                  c.add        t3, ra
                  sraw         t5, t2, ra
                  slt          tp, s9, s5
                  andi         t2, s6, -1765
                  slliw        t4, t6, 0
                  sltu         s8, a0, ra
                  and          a6, a2, s7
                  c.addi       a4, -1
4949:             sub          a1, a0, ra
                  fence.i
                  c.addw       a5, a4
                  divu         t6, sp, a4
                  csrrwi       s1, 0x340, 22
                  beq          s7, a2, 4966f
                  bgeu         zero, s1, 4972f
                  beq          gp, s4, 4969f
                  c.subw       a0, a4
                  csrrs        t1, 0x340, s1
                  c.ebreak;c.nop;
                  sraiw        gp, s10, 17
                  mul          tp, s2, zero
                  addiw        a6, t4, 2037
                  c.li         a5, 16
                  addw         ra, s0, s1
                  csrrw        s8, 0x340, t0
4966:             xori         t6, tp, -1361
                  sraw         tp, s10, a6
                  auipc        s3, 317283
4969:             sraw         a2, s1, t3
                  .4byte 0x00100073 # ebreak
                  sra          s3, s0, s8
4972:             remuw        a6, gp, s8
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a5, sp, 944
                  lui          s2, 451804
                  c.ebreak;c.nop;
                  addw         s3, s2, t2
                  sub          a7, a6, zero
                  add          s9, s6, s7
                  srai         a5, s6, 20
                  c.addi       s1, -1
                  bge          s7, t4, 4992f
                  c.srai       a2, 19
                  c.bnez       s0, 4989f
                  csrrci       s3, 0x340, 23
                  mulhsu       s6, tp, s8
                  c.xor        a4, a3
4989:             mulw         s0, s7, s1
                  c.srli       a4, 26
                  mulhu        sp, t1, t4
4992:             div          t2, a1, a3
                  csrrsi       s9, 0x340, 2
                  bgeu         s8, a5, 5012f
                  c.slli       s9, 14
                  slt          a7, a0, s3
                  add          a2, a3, sp
                  csrrci       t3, 0x340, 0
                  c.andi       a3, -1
                  csrrc        s6, 0x340, t1
                  blt          s3, t6, 5021f
                  rem          gp, a3, t0
                  c.andi       a5, -1
                  sra          s2, s3, a1
                  c.addi16sp   sp, -16
                  csrrci       a0, 0x340, 25
                  sltu         zero, t4, s4
                  sra          a0, s0, s9
                  sraiw        s1, s11, 24
                  slti         a4, gp, 1633
                  beq          sp, s5, 5028f
5012:             sraiw        a1, s5, 15
                  sltiu        t6, s11, -1116
                  mulh         a0, t1, a7
                  sraiw        s3, s11, 2
                  addi         t4, t0, -603
                  csrrwi       s6, 0x340, 31
                  blt          tp, ra, 5033f
                  c.nop
sub_1_44:         jal          s6, 11f
0:                c.j          8f
1:                c.j          14f
2:                c.j          19f
3:                jal          a7, 9f
4:                c.j          23f
5:                c.j          20f
6:                c.j          13f
7:                jal          t1, 16f
8:                c.j          22f
9:                jal          ra, 15f
10:               jal          a7, 12f
11:               jal          ra, 4b
12:               c.j          0b
13:               jal          t1, 17f
14:               c.j          18f
15:               jal          a2, 24f
16:               jal          t1, 21f
17:               jal          t1, 7b
18:               jal          t1, 6b
19:               c.j          3b
20:               jal          t1, 10b
21:               jal          t3, 2b
22:               c.j          25f
23:               c.j          1b
24:               jal          ra, 5b
25:               c.xor        a5, a2
                  bltu         s6, s6, 5024f
5021:             mulw         t5, a1, a7
                  remw         a5, s0, s4
                  nop
5024:             xor          ra, s5, zero
                  sll          a2, a7, s2
                  fence
                  csrrw        t5, 0x340, t5
5028:             xori         tp, t1, -1484
                  add          a3, a1, t6
                  addi         a7, tp, -1730
                  lui          tp, 625022
                  c.nop
5033:             mulh         t5, a3, s8
                  slti         t4, s4, 423
                  sltu         tp, t2, a2
                  csrrwi       t4, 0x340, 26
                  sltiu        t1, t2, 1733
                  fence.i
                  xor          t4, s5, s0
                  sllw         zero, s4, a3
                  fence.i
                  c.or         s0, a4
                  c.sub        s0, a1
                  nop
                  c.subw       a4, a1
                  mulhsu       ra, s4, a1
                  sraiw        t4, s1, 31
                  divu         t6, ra, a3
                  auipc        s6, 1024229
                  srlw         ra, t1, sp
                  sll          s11, s3, tp
                  csrrc        s2, 0x340, s5
                  slti         t6, sp, -1980
                  c.subw       a4, a3
                  sll          tp, s8, s2
                  mulhsu       gp, a3, a0
                  divuw        s9, s11, t6
                  c.andi       a0, 17
                  subw         ra, t4, t0
                  csrrwi       s2, 0x340, 16
                  srli         a2, s8, 44
                  subw         t1, t1, a4
                  divu         t5, s1, zero
                  c.lui        s9, 16
                  slliw        a7, s1, 2
                  slliw        a2, s11, 7
                  slliw        s11, zero, 19
                  c.srli       a5, 29
                  c.subw       a2, a3
                  blt          a1, zero, 5081f
                  slti         zero, a6, 81
                  and          s0, a6, a7
                  remuw        s9, s3, s9
                  mul          gp, s0, gp
                  blt          a6, t5, 5082f
                  .4byte 0x00100073 # ebreak
                  mulhu        s10, a7, s4
                  csrrci       a2, 0x340, 29
                  slli         a6, t6, 0
                  c.addiw      t5, 1
5081:             and          ra, s3, zero
5082:             bltu         a6, s5, 5096f
                  csrrs        s3, 0x340, sp
                  c.andi       s1, 8
                  lui          t4, 179297
                  auipc        s11, 317826
                  c.addi       t2, 30
                  mulw         a4, ra, a6
                  divw         a7, s2, s10
                  c.slli       s11, 15
                  divu         t2, gp, tp
                  mul          a6, t6, s3
                  fence.i
                  remuw        s9, s8, s3
                  c.add        a4, t6
5096:             .4byte 0x00100073 # ebreak
                  remw         a5, t5, a3
                  ori          s5, a0, -763
                  c.or         a3, a5
                  subw         a5, s7, s9
                  c.sub        s0, a0
                  c.add        s3, t0
                  sllw         a7, a4, zero
                  c.nop
                  sltu         s1, a0, s3
                  c.mv         t2, a1
                  c.andi       a0, -1
                  mulhu        t2, s5, a3
                  slliw        tp, s6, 20
                  blt          s0, t2, 5121f
                  andi         s8, sp, -1769
                  xori         zero, tp, 1030
                  sraiw        s3, s9, 16
                  auipc        s10, 283198
                  mulhu        a6, a7, s9
                  addiw        a0, t0, 225
                  blt          t6, a4, 5133f
                  xori         s5, a7, 447
                  csrrci       t5, 0x340, 0
                  bne          a1, s9, 5123f
5121:             c.add        a3, t6
                  xor          t4, a3, t2
5123:             addiw        s0, s10, 11
                  c.andi       a5, -1
                  srlw         s10, ra, a1
                  c.addi       a2, -1
                  sllw         t3, s4, t5
                  c.subw       s1, a4
                  c.mv         gp, t2
                  c.addiw      s11, -1
                  c.andi       a5, -1
                  c.lui        gp, 13
5133:             c.lui        s11, 18
                  c.addi       a3, -1
                  or           t1, s7, t3
                  bgeu         s1, t3, 5152f
                  csrrc        a3, 0x340, a2
                  and          s0, a6, t5
                  xori         s0, t1, -749
                  c.addi4spn   a2, sp, 656
                  bge          s5, t4, 5150f
                  c.and        a1, a0
                  csrrw        gp, 0x340, s2
                  c.lui        s2, 18
                  c.andi       s1, 21
                  .4byte 0x00100073 # ebreak
                  csrrs        tp, 0x340, t2
                  addw         a5, t3, s0
                  or           s0, a6, t2
5150:             bltu         t5, t5, 5154f
                  addiw        t6, s7, 770
5152:             mulhsu       s10, ra, t4
                  srliw        s10, a1, 22
5154:             srli         s0, s7, 52
                  remu         s9, s9, s10
                  mulhsu       a0, t4, a3
                  remuw        t3, s11, s1
                  c.andi       s1, -1
                  sltiu        s1, t4, 889
                  c.addiw      s1, -1
                  sll          sp, a0, s10
                  bge          s4, t5, 5181f
                  remw         t3, s11, t4
                  csrrc        sp, 0x340, tp
                  c.addi       t3, 1
                  srai         a4, t1, 32
                  slt          zero, zero, s5
                  blt          ra, t6, 5183f
                  sra          t1, s1, t6
                  slli         gp, a6, 26
                  sllw         t6, t3, t6
                  nop
                  sub          t5, s8, t3
                  nop
                  remu         tp, s11, t4
                  sll          ra, zero, t5
                  .4byte 0x00100073 # ebreak
                  div          t1, s6, s2
                  csrrwi       s10, 0x340, 27
                  addiw        a0, s9, -167
5181:             c.nop
                  csrrwi       s5, 0x340, 19
5183:             c.addw       a5, s0
                  c.add        a3, t5
                  remu         s10, s3, s11
                  sllw         gp, a3, s8
                  divu         s5, a3, t6
                  srai         s5, t2, 18
                  xori         gp, a7, -916
                  slti         t4, s11, -669
                  fence.i
                  mulhu        sp, tp, a7
                  sltu         s2, s1, a1
                  sraiw        gp, s7, 23
                  divu         t2, ra, s11
                  c.addi4spn   a3, sp, 1008
                  srliw        s1, sp, 8
                  fence
                  addiw        s0, s1, -1799
                  csrrwi       s5, 0x340, 3
                  mul          zero, s3, gp
                  srli         a4, a2, 12
                  auipc        a5, 622446
                  nop
                  c.add        s9, a5
                  sltu         s1, s1, sp
                  fence.i
                  remuw        s0, sp, a1
                  csrrsi       s0, 0x340, 0
                  c.mv         s3, a7
                  divuw        s3, sp, a2
                  c.addiw      sp, 4
                  slt          gp, t2, t5
                  c.or         a5, s1
                  sll          s6, gp, s3
                  c.nop
                  srliw        sp, s9, 29
                  slliw        s1, s7, 11
                  mul          t1, tp, s8
                  c.addiw      t2, 6
                  ori          s0, s10, -1141
                  c.bnez       a5, 5239f
                  c.subw       a3, a2
                  lui          s10, 240152
                  divuw        s8, gp, a7
                  sub          s0, s2, t0
                  csrrc        a5, 0x340, t6
                  divu         a1, s0, a1
                  mulhu        a2, t3, s1
                  sraiw        s3, s4, 5
                  c.beqz       a2, 5243f
                  xor          s3, sp, t4
                  fence
                  c.xor        a0, s0
                  c.andi       a1, 4
                  c.or         a1, a3
                  fence.i
                  remw         sp, a6, a6
5239:             c.sub        s1, s0
                  addiw        s6, s7, 1313
                  bgeu         t1, s9, 5254f
                  div          s10, t6, t4
5243:             subw         gp, sp, t1
                  blt          a2, s7, 5262f
                  slliw        s1, gp, 0
                  c.addw       a3, s1
                  addw         t2, a7, a4
                  sraiw        a7, zero, 8
                  slli         a0, s9, 58
                  csrrci       sp, 0x340, 23
                  c.addi16sp   sp, -16
                  mul          t6, s8, s1
                  auipc        t2, 970867
5254:             add          tp, s0, s7
                  blt          a0, sp, 5270f
                  andi         t3, sp, -1525
                  sltiu        zero, t6, -914
                  c.nop
                  blt          s5, s11, 5275f
                  subw         s10, t1, s10
                  slti         t6, a5, 714
5262:             csrrs        s9, 0x340, s0
                  csrrc        a4, 0x340, t2
                  c.slli       s10, 24
                  xori         t4, t4, -643
                  c.add        t6, a5
                  sub          tp, sp, gp
                  nop
                  c.li         a3, -1
5270:             c.addiw      a2, -1
                  slt          s11, a7, zero
                  divw         s11, zero, t1
                  c.srli       a0, 9
                  nop
5275:             auipc        sp, 807523
                  nop
                  srliw        t4, t3, 22
                  c.nop
                  mulw         s5, t1, t4
                  lui          zero, 152425
                  fence
                  slliw        t4, s5, 2
                  c.or         a5, a2
                  c.xor        a3, a0
                  slliw        s10, a3, 17
                  .4byte 0x00100073 # ebreak
                  csrrc        a3, 0x340, a0
                  c.ebreak;c.nop;
                  addiw        a5, a7, -365
                  c.bnez       a2, 5293f
                  remuw        sp, s1, t4
                  mul          t2, s5, s3
5293:             sll          s0, a0, s8
                  rem          s8, s6, t3
                  csrrw        zero, 0x340, t2
                  xor          s8, t5, s8
                  slli         ra, s10, 43
                  add          a6, s8, zero
                  xor          s6, t2, s8
                  c.addi       s0, 8
                  addw         s9, s7, s2
                  c.subw       a1, a0
                  sraiw        a1, s2, 29
                  sll          a4, s1, sp
                  c.ebreak;c.nop;
                  bgeu         gp, s5, 5322f
                  rem          s10, t3, s10
                  remu         a3, s3, s9
                  csrrw        t2, 0x340, s2
                  subw         s11, a2, s8
                  mulw         t1, t0, a1
                  slliw        sp, s10, 18
                  csrrs        s0, 0x340, a2
                  c.addi       s9, -1
                  addi         s5, s0, 1196
                  csrrsi       s1, 0x340, 20
                  c.sub        s0, a3
                  srai         a5, a6, 30
                  slliw        a5, t2, 8
                  xor          t1, s1, s0
                  csrrc        s9, 0x340, s10
5322:             divu         t6, zero, a4
                  addiw        sp, a7, 1378
                  c.addiw      t4, 31
                  ori          s1, a3, -1175
                  nop
                  div          a5, tp, tp
                  sltiu        s1, s9, 240
                  srl          sp, a1, a7
                  sub          s6, a1, s0
                  remu         s0, s1, t2
                  c.addi4spn   s1, sp, 384
                  la           t2, region_0+1947 #start load_store_instr_stream_3
                  la           t5, region_0+177 #start load_store_instr_stream_2
                  la           t1, region_0+380 #start load_store_instr_stream_0
                  sh           ra, 59(t5)
                  lb           a1, -38(t1)
                  ld           s8, 23(t5)
                  sd           t2, -803(t2)
                  lbu          a1, 30(t2)
                  la           gp, region_0+1369 #start load_store_instr_stream_1
                  ld           s11, -1571(t2)
                  ld           a4, -57(t5)
                  sb           a0, 0(gp)
                  sb           gp, 1519(t1)
                  sb           s9, 12(gp)
                  lhu          s3, 35(t5)
                  sb           ra, 692(t1)
                  lb           s9, 1259(t1)
                  sb           gp, 12(t5)
                  lb           s8, -35(t5)
                  lb           a7, 10(gp)
                  sh           t6, -661(t2)
                  lb           s2, 927(t1)
                  sb           a5, 391(t1)
                  lbu          s11, 13(gp)
                  sb           s4, -42(t5)
                  lbu          a1, -330(t2)
                  lb           s11, 357(t1)
                  sb           t2, -16(gp)
                  sb           a3, 301(t1)
                  sb           s7, -12(gp)
                  lh           a0, 57(t5)
                  lh           s2, -1277(t2)
                  lh           sp, -13(t5)
                  lbu          zero, 849(t1)
                  lb           zero, 1(gp) #end load_store_instr_stream_1
                  lb           zero, 34(t2) #end load_store_instr_stream_3
                  lw           s10, -29(t5) #end load_store_instr_stream_2
                  lb           s0, 271(t1) #end load_store_instr_stream_0
                  ori          zero, s0, -488
                  mulw         s5, t6, s10
                  sraw         s10, t1, tp
                  c.li         t4, 20
                  c.addiw      t3, -1
                  csrrwi       t4, 0x340, 7
                  csrrsi       a0, 0x340, 0
                  sltiu        a6, ra, -731
                  addiw        t4, s2, -749
                  subw         s5, a4, t3
                  c.xor        a3, a3
                  ori          t1, s11, -87
                  sll          gp, s3, t0
                  lui          s0, 942332
                  csrrci       t4, 0x340, 15
                  mulh         a4, t2, s4
                  c.or         s0, s1
                  addw         s10, s4, s5
                  c.xor        a3, a2
                  c.subw       a4, a3
                  c.ebreak;c.nop;
                  c.addi       s5, -1
                  mulw         s5, s11, t4
                  sltu         sp, s8, t6
                  mulhsu       a1, s11, ra
                  c.srli       s1, 6
                  c.srli       a4, 13
                  or           t6, t4, s0
                  c.addiw      t5, -1
                  c.addw       s1, a2
                  div          a0, tp, a0
                  sra          a4, t1, s8
                  sllw         a7, s9, zero
                  c.subw       a3, s1
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, -16
                  ori          t1, ra, -662
                  sub          t5, t1, ra
                  subw         s0, s1, s9
                  add          gp, s11, zero
                  subw         t5, zero, s3
                  c.andi       s1, -1
                  bne          sp, s10, 5380f
                  remw         s5, a7, a7
                  csrrc        s3, 0x340, s3
                  srlw         gp, a5, t6
                  subw         s2, a4, a3
5380:             bgeu         a7, s5, 5400f
                  srai         s11, a3, 49
                  .4byte 0x00100073 # ebreak
                  divuw        s8, s3, a6
                  srlw         s11, a6, a1
                  sll          s2, s1, a5
                  c.srli       a5, 23
                  c.li         s11, -1
                  c.lui        s11, 27
                  sllw         a0, t0, s9
                  beq          zero, s4, 5400f
                  slli         a5, a1, 9
                  nop
                  c.xor        a3, a5
                  rem          ra, s1, a5
                  c.andi       a0, 31
                  divw         gp, s4, s4
                  addiw        sp, s0, -1933
                  c.lui        a0, 25
                  mulw         t4, s10, s7
5400:             auipc        s2, 593021
                  beq          s7, t6, 5414f
                  andi         s5, zero, 125
                  c.xor        a4, a3
                  addi         a6, s11, 1425
                  lui          zero, 951497
                  mulhsu       s2, s1, s7
                  mulhsu       a4, a5, a1
                  csrrsi       gp, 0x340, 0
                  c.xor        a4, a0
                  c.li         t6, 26
                  c.nop
                  sraw         s5, t3, t6
                  add          ra, gp, s1
5414:             bne          s1, s1, 5425f
                  slt          s11, t4, t0
                  srl          zero, s5, s4
                  divw         gp, t0, t4
                  sllw         t5, s6, t1
                  divw         s10, a2, a7
                  srli         t2, t3, 48
                  bge          a5, a0, 5432f
                  slt          a5, a6, a5
                  add          a7, a5, s6
                  bne          a1, s1, 5425f
5425:             slliw        tp, s2, 5
                  ori          s1, s0, 559
                  bltu         a5, s4, 5438f
                  beq          gp, s11, 5441f
                  srai         s9, t3, 20
                  mulh         t4, s9, s10
                  csrrc        a2, 0x340, s11
5432:             c.bnez       a5, 5445f
                  rem          t1, gp, t1
                  c.ebreak;c.nop;
                  andi         a2, s11, 870
                  sllw         s6, t3, a7
                  slli         s8, gp, 20
5438:             c.lui        s5, 29
                  c.sub        s0, a1
                  divw         s6, s1, t3
5441:             slliw        s9, s10, 4
                  addw         a7, t4, t6
                  fence
                  mul          s9, t0, t6
5445:             csrrw        a7, 0x340, s7
                  auipc        s3, 800860
                  srlw         t5, t1, tp
                  csrrci       a4, 0x340, 20
                  csrrsi       a1, 0x340, 27
                  srl          s3, s1, t0
                  c.addi       s5, 28
                  divu         s1, tp, t2
                  c.addi4spn   a1, sp, 560
                  add          s10, t2, s2
                  c.addi16sp   sp, -16
                  mulhu        s11, gp, t1
                  srai         s9, tp, 50
                  srlw         a6, s3, s8
                  xor          t6, s0, s10
                  divuw        zero, t5, s0
                  srlw         a7, t3, tp
                  srliw        sp, a2, 0
                  c.addiw      s10, -1
                  srl          a4, a4, s1
                  mul          a2, s0, a0
                  andi         sp, a4, -165
                  c.xor        s0, a3
                  blt          s8, s5, 5477f
                  divuw        s1, tp, tp
                  srai         a0, t1, 16
                  c.addi16sp   sp, -16
                  mulhu        s2, s8, s9
                  xor          s9, t6, t6
                  remw         s5, t0, s2
                  sltiu        t1, s6, 510
                  lui          s3, 604346
5477:             ori          t5, t6, 171
                  and          t4, s7, s0
                  c.slli       a4, 3
                  srli         gp, s1, 37
                  sub          t2, s9, t4
                  c.lui        s6, 27
                  c.andi       a2, 17
                  addi         s1, s3, 1482
                  csrrc        s9, 0x340, a4
                  c.xor        a5, s1
                  c.xor        a0, a5
                  sltu         zero, a1, s7
                  add          t2, s3, a3
                  sltu         tp, s2, ra
                  bne          a2, s5, 5505f
                  sllw         t1, a5, a6
                  slliw        t6, s2, 17
                  ori          t6, s10, 1071
                  c.sub        a0, a3
                  c.andi       s0, -1
                  c.or         a1, a1
                  mulhsu       t5, ra, a1
                  c.andi       a5, -1
                  csrrc        s5, 0x340, a7
                  .4byte 0x00100073 # ebreak
                  and          a5, s6, sp
                  c.andi       a2, 30
                  bltu         s0, gp, 5520f
5505:             bge          ra, gp, 5507f
                  srliw        s3, s2, 4
5507:             remuw        t3, t1, a0
                  c.lui        a0, 2
                  csrrsi       t1, 0x340, 30
                  c.slli       a7, 29
                  slti         s3, s7, 421
                  addiw        s9, a2, -630
                  .4byte 0x00100073 # ebreak
                  sub          t1, a2, a2
                  lui          s3, 182840
                  srliw        sp, zero, 26
                  c.slli       a2, 22
                  csrrw        s3, 0x340, s0
                  c.addi4spn   s0, sp, 400
5520:             c.and        a4, a0
                  c.ebreak;c.nop;
                  bgeu         t3, t2, 5538f
sub_1_24:         jal          s6, 1f
0:                c.j          9f
1:                c.j          2f
2:                c.j          6f
3:                c.j          12f
4:                c.j          7f
5:                c.j          3b
6:                c.j          0b
7:                c.j          10f
8:                jal          t1, 11f
9:                jal          sp, 4b
10:               jal          ra, 8b
11:               jal          t1, 5b
12:               c.addi       s2, 16
                  addi         gp, s10, 1416
                  .4byte 0x00100073 # ebreak
                  slliw        a5, s4, 30
                  bne          a1, a7, 5535f
                  c.bnez       a2, 5544f
                  c.nop
                  remu         tp, gp, s3
                  remu         t6, a1, a3
                  c.addi16sp   sp, -16
                  sub          t6, t3, t3
                  mulhu        t3, s6, a6
                  add          s5, s3, t1
5535:             srliw        s0, t6, 4
                  csrrs        s2, 0x340, a2
                  subw         s3, s10, ra
5538:             c.addi16sp   sp, 48
                  sll          t6, a3, s7
                  slti         t6, s7, 1563
                  csrrci       a2, 0x340, 16
                  sll          s1, s0, t3
                  c.or         a3, s1
5544:             c.slli       a7, 8
                  c.addiw      t5, 31
                  mulhsu       tp, tp, s8
                  sra          a6, t2, s1
                  c.srli       a0, 11
                  c.lui        a2, 23
                  andi         a4, a5, 1413
                  .4byte 0x00100073 # ebreak
                  c.addw       a1, a4
                  slliw        ra, t1, 18
                  bne          s6, a0, 5558f
                  c.subw       a0, a1
                  bltu         t0, t1, 5563f
                  c.lui        s3, 13
5558:             c.srli       a2, 30
                  andi         a4, s5, 1778
                  blt          s10, s8, 5571f
                  fence
                  c.beqz       a5, 5566f
5563:             blt          s4, s4, 5580f
                  slliw        ra, a4, 5
                  c.or         a2, a1
5566:             c.xor        s1, s1
                  c.li         s9, 5
                  xori         sp, s8, -874
                  mul          t3, s3, gp
                  c.ebreak;c.nop;
5571:             c.sub        a2, a2
                  auipc        a4, 4886
                  c.addi16sp   sp, 208
                  remuw        s8, s11, a7
                  remuw        a3, t0, s10
                  csrrw        zero, 0x340, tp
                  remw         a7, a4, ra
                  sra          t2, s0, a6
                  c.mv         t3, s5
5580:             c.beqz       a1, 5595f
                  sltu         tp, a0, tp
                  or           gp, zero, s0
                  mulhu        s8, a1, s6
                  slliw        sp, t1, 19
                  srliw        a6, t2, 3
                  bltu         a4, s8, 5601f
                  bne          ra, a3, 5596f
                  c.ebreak;c.nop;
                  beq          s2, t4, 5606f
                  csrrci       t1, 0x340, 0
                  rem          s5, a0, gp
                  bne          a3, s5, 5611f
                  c.or         s1, s0
                  slliw        t4, gp, 5
5595:             fence.i
5596:             sraw         sp, a4, gp
                  c.addi       s1, 24
                  sraiw        s0, tp, 0
                  srliw        s5, a1, 21
                  or           s5, a0, a5
5601:             blt          t4, t5, 5610f
                  c.beqz       a0, 5618f
                  c.xor        a1, a5
                  remuw        t6, a1, zero
                  c.andi       a4, 14
5606:             c.addi16sp   sp, 448
                  fence
                  c.xor        a3, a0
                  c.ebreak;c.nop;
5610:             fence.i
5611:             csrrwi       s9, 0x340, 1
                  lui          s0, 645435
                  csrrw        ra, 0x340, a4
                  remuw        s6, t2, s11
                  c.or         a3, a1
                  csrrwi       a6, 0x340, 4
                  mul          a6, a6, a4
5618:             mulhu        s8, s1, gp
                  rem          s8, t1, s9
                  nop
                  csrrci       a1, 0x340, 20
                  c.addi16sp   sp, 64
                  div          a6, t2, a0
                  ori          t3, s8, 239
                  subw         t4, s1, a4
                  srl          s0, s10, s9
                  andi         tp, t6, -1047
                  c.li         s6, -1
                  and          a4, s11, s7
                  csrrs        gp, 0x340, ra
                  c.and        a1, a4
                  srl          s9, t0, s5
                  slli         a1, t1, 18
                  sraiw        s8, a0, 30
                  c.addi16sp   sp, -16
                  divu         a2, s3, s11
                  sub          s5, a0, t2
                  sltu         s8, s2, s7
                  srliw        t1, tp, 21
                  andi         zero, s6, -1762
                  div          s10, a2, t3
                  fence.i
                  srl          a7, a4, a4
                  mulhsu       s11, t0, sp
                  c.or         s0, s0
                  divw         s1, s4, a7
                  auipc        t1, 180868
                  mulh         s11, zero, s11
                  addi         s0, a7, 1139
                  csrrc        s11, 0x340, a0
                  auipc        s1, 108602
                  beq          ra, s5, 5668f
                  c.addi       ra, 30
                  bge          a3, s2, 5670f
                  blt          a6, a7, 5669f
                  div          tp, t5, t4
                  sltiu        s8, t2, 1574
                  la           s2, region_1+1563 #start load_store_instr_stream_0
                  lhu          gp, -9(s2)
                  la           s5, region_1+121 #start load_store_instr_stream_2
                  la           tp, region_1+1557 #start load_store_instr_stream_1
                  sb           ra, 1590(s5)
                  lb           s9, 16(s2)
                  sh           t4, -17(tp)
                  lbu          a7, 6(s2)
                  lb           zero, -2(s2)
                  lbu          s9, 1646(s5)
                  lhu          a0, 15(s2)
                  lbu          s3, 52(tp)
                  lb           s10, 1594(s5)
                  sb           t6, 5(s2)
                  lb           a3, 1800(s5)
                  lhu          zero, -49(tp)
                  lh           t2, 7(tp)
                  lbu          t1, 22(tp) #end load_store_instr_stream_1
                  lb           s8, 14(s2)
                  lh           s3, 1183(s5) #end load_store_instr_stream_2
                  sb           s1, -16(s2) #end load_store_instr_stream_0
                  or           tp, sp, s11
                  c.addi       t5, 18
                  c.addi       a2, 19
                  mul          a2, ra, a0
                  slliw        a7, a1, 27
                  csrrci       a3, 0x340, 0
                  div          s8, s5, t4
                  c.add        s2, a0
                  c.srli       a3, 25
                  c.ebreak;c.nop;
5668:             c.addiw      s10, 29
5669:             divw         s1, t5, s8
5670:             sraw         s0, zero, t0
                  csrrc        a6, 0x340, s8
                  and          a7, t1, s11
                  .4byte 0x00100073 # ebreak
                  srliw        a7, s2, 27
                  div          tp, gp, ra
                  divw         tp, a0, a6
                  sra          t4, gp, a1
                  sltiu        gp, a2, -1346
                  beq          t4, s8, 5692f
                  ori          gp, zero, 1861
                  mulhsu       s0, s9, s10
                  sltiu        zero, s7, 721
                  c.addi16sp   sp, -16
                  c.nop
                  remuw        s6, zero, t3
                  c.slli       ra, 27
                  srlw         a3, s5, t1
                  bge          t5, s1, 5701f
                  slt          a6, s4, s4
                  divu         t1, a7, t2
                  bne          s0, t1, 5707f
5692:             c.and        s0, a4
                  c.li         a1, 10
                  and          a3, a4, a5
                  slti         s6, zero, 925
                  lui          s6, 842678
                  fence
                  csrrsi       a6, 0x340, 19
                  csrrwi       a6, 0x340, 0
                  lui          t2, 48541
5701:             xori         a7, s9, -1868
                  c.addi16sp   sp, -16
                  divw         s1, s5, s4
                  c.bnez       a2, 5708f
                  mulhu        t3, t2, s4
                  auipc        a0, 525032
5707:             rem          s8, t5, s10
5708:             csrrw        a7, 0x340, s8
                  sub          zero, s9, s2
                  srl          a4, t5, s9
                  c.nop
                  c.beqz       a3, 5714f
                  srlw         a4, t3, ra
5714:             sllw         s8, t1, t5
                  c.bnez       a1, 5726f
                  c.add        sp, a7
                  mulh         s5, s4, a6
                  c.li         s9, -1
                  csrrci       s0, 0x340, 11
                  bne          ra, a6, 5740f
                  ori          a2, a2, 129
                  sltu         s6, s4, s3
                  srli         t6, a0, 11
                  lui          gp, 382328
                  bge          a5, a0, 5726f
5726:             csrrw        t3, 0x340, s6
                  csrrsi       s5, 0x340, 0
                  srli         s9, s9, 47
                  addiw        t1, t2, 1798
                  sltiu        tp, tp, -7
                  remu         s10, a1, s8
                  addiw        s10, a5, -1682
                  mul          a6, t2, s8
                  sraw         gp, a2, a7
                  sub          a1, a3, s2
                  csrrw        ra, 0x340, t4
                  sltiu        a3, t2, 82
                  sltu         s2, s11, a2
                  c.srli       a5, 10
5740:             c.ebreak;c.nop;
                  c.or         s1, a0
                  srli         s8, a4, 29
                  xori         a3, s6, 795
                  csrrsi       s3, 0x340, 0
                  c.srli       a3, 28
                  csrrci       s1, 0x340, 0
                  srai         sp, s7, 37
                  c.li         a2, 19
                  sraw         a1, zero, s0
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  xor          gp, s3, a7
                  c.addw       a5, a0
                  sllw         s11, t5, ra
                  c.subw       s0, s0
                  c.mv         a2, gp
                  sraw         a1, s5, s1
                  la           a3, region_1+260 #start load_store_instr_stream_2
                  la           ra, region_1+1991 #start load_store_instr_stream_1
                  la           s9, region_1+114 #start load_store_instr_stream_0
                  lh           sp, 0(s9)
                  lb           tp, -1050(ra)
                  lb           a0, -1386(ra)
                  lbu          tp, 1420(a3)
                  lbu          t2, -1173(ra)
                  lb           s5, -1440(ra)
                  lb           s0, 363(a3)
                  lhu          s2, -967(ra)
                  lh           t2, 926(a3)
                  lh           s1, 12(s9)
                  sb           gp, -708(ra)
                  lbu          sp, 0(s9)
                  lb           a6, 746(a3)
                  lbu          t4, -1688(ra)
                  lbu          t6, 778(a3)
                  lb           a5, -1104(ra)
                  lb           s6, -1(s9)
                  sh           ra, 926(a3)
                  sh           t5, -1947(ra)
                  lbu          s11, 1198(a3) #end load_store_instr_stream_2
                  lwu          s2, -487(ra) #end load_store_instr_stream_1
                  sb           s3, -8(s9) #end load_store_instr_stream_0
                  bgeu         a2, s4, 5769f
                  c.add        s1, s7
                  remw         s0, ra, a0
                  c.bnez       a3, 5766f
                  remu         s1, ra, tp
                  c.srli       a0, 9
                  beq          a2, zero, 5767f
                  sub          s6, a7, t0
5766:             beq          s2, tp, 5773f
5767:             ori          t6, t4, 1052
                  c.sub        a3, s1
5769:             c.andi       s1, -1
                  lui          a5, 64632
                  c.slli       a7, 30
                  csrrs        zero, 0x340, t6
5773:             bgeu         s3, s11, 5786f
                  subw         a2, s8, t2
                  c.beqz       a3, 5787f
                  div          s6, a6, gp
                  c.li         s11, -1
                  csrrw        a4, 0x340, a0
                  bgeu         a2, ra, 5792f
                  addw         s1, t2, gp
                  c.addi16sp   sp, 192
                  c.addiw      gp, -1
                  sltu         t1, t1, a3
                  div          a5, s4, s8
                  addw         t2, s8, s9
5786:             slliw        s1, s6, 4
5787:             mulw         a0, s5, sp
                  andi         s3, t2, -406
                  c.mv         t4, s11
                  bltu         tp, t6, 5808f
                  auipc        t5, 613881
5792:             mulw         s10, t5, t6
                  slliw        gp, s5, 0
                  csrrsi       a1, 0x340, 0
                  csrrsi       s3, 0x340, 0
                  and          s8, s8, t1
                  addw         s10, s10, s2
                  sub          a6, a6, tp
                  c.subw       a2, a0
                  c.mv         t4, s9
                  c.srli       a0, 19
                  ori          t5, a6, -127
                  srl          t5, gp, s0
                  sllw         s1, s11, s10
                  srli         t6, t2, 35
                  c.srli       s0, 9
                  subw         t1, t1, s6
5808:             blt          t0, s2, 5818f
                  and          a3, a4, s8
                  c.andi       a3, 20
                  csrrwi       a2, 0x340, 29
                  ori          s10, t5, -877
                  c.nop
                  nop
                  subw         s9, s11, a2
                  bgeu         a7, t4, 5835f
                  c.andi       a3, 25
5818:             csrrc        t1, 0x340, a7
                  xor          a7, s5, a7
                  c.subw       a1, s0
                  add          a4, t3, t1
                  c.subw       a4, a1
                  sraiw        a5, a6, 2
                  srai         s1, a3, 18
                  slt          t5, t1, s0
                  sra          gp, t3, t0
                  add          a4, t6, t3
                  c.srai       s0, 26
                  c.lui        t5, 28
                  div          s8, t2, a1
                  or           zero, gp, s4
                  sraw         t5, s7, s11
                  divu         a7, a3, s2
                  csrrwi       s3, 0x340, 6
5835:             sltu         t1, t6, s2
                  sllw         a2, a0, s11
                  mulh         a6, s8, s11
                  fence
                  srl          s6, s7, ra
                  csrrwi       a6, 0x340, 1
                  c.xor        a4, a5
                  slliw        tp, zero, 8
                  andi         a4, sp, -158
                  c.xor        a4, s1
                  bge          s8, s11, 5850f
                  c.xor        a1, a0
                  sraw         t6, tp, t2
                  xor          a4, sp, ra
                  c.xor        a5, a0
5850:             subw         t1, s6, a4
                  c.or         a4, a5
                  csrrsi       a4, 0x340, 0
                  remw         t2, s9, t0
                  c.and        a3, a5
                  srai         a1, s0, 53
                  add          t2, s0, sp
                  csrrw        a7, 0x340, a1
                  slli         t3, s3, 41
                  mulh         s9, tp, ra
                  c.and        a5, a5
                  csrrc        gp, 0x340, a4
                  slt          s6, s4, s0
                  c.beqz       a1, 5872f
                  bltu         tp, zero, 5868f
                  csrrc        a1, 0x340, s7
                  c.mv         a6, s10
                  sll          a0, t5, sp
5868:             xori         s11, t3, -1908
                  c.andi       a2, 20
                  c.and        a2, a5
                  .4byte 0x00100073 # ebreak
5872:             c.addi4spn   a2, sp, 832
                  auipc        sp, 697442
                  sltiu        sp, s6, -1910
                  bne          s6, tp, 5885f
                  c.sub        s0, a3
                  remw         a1, t3, s11
                  c.ebreak;c.nop;
                  nop
                  c.ebreak;c.nop;
                  addiw        zero, s6, -114
                  xor          tp, t0, s8
                  c.sub        a5, a1
                  xor          s10, s4, t4
5885:             c.addi4spn   a5, sp, 784
                  .4byte 0x00100073 # ebreak
                  c.nop
                  slti         t6, s4, 842
                  sraiw        t5, ra, 17
                  addiw        s10, t0, 992
                  c.srli       a3, 4
                  sraw         a2, a0, s7
                  beq          tp, t6, 5906f
                  xori         s9, a6, -1553
                  csrrc        a3, 0x340, t0
                  bgeu         t1, t0, 5912f
                  remu         s11, t6, a5
                  bge          s6, tp, 5909f
                  bge          s8, a1, 5912f
                  and          a4, t6, s6
                  beq          s8, s2, 5916f
                  c.nop
                  csrrsi       ra, 0x340, 7
                  c.li         a5, 20
                  c.slli       s9, 7
5906:             c.srai       a2, 3
                  csrrs        a6, 0x340, a3
                  andi         a5, t3, 1562
5909:             rem          t5, t2, s2
                  srli         s2, a5, 15
                  slti         a3, t0, 304
5912:             c.addw       a0, a3
                  srli         a2, t6, 56
                  lui          a7, 4491
                  and          a7, a1, a4
5916:             srl          t4, s0, a2
                  remuw        sp, t3, a6
                  slliw        a1, t3, 20
                  c.nop
                  sub          gp, t2, t1
                  subw         s5, a4, t1
                  c.lui        a1, 25
                  c.subw       a4, a3
                  slt          a2, a6, s5
                  fence.i
                  slli         t3, s7, 17
                  srl          a3, t2, s8
                  lui          s10, 713300
                  xor          s1, s1, t6
                  c.li         s3, -1
                  mulhu        a3, s0, s2
                  blt          t3, a2, 5936f
                  c.sub        a2, a4
                  bgeu         a7, t3, 5951f
                  sllw         t4, s4, s3
5936:             remw         gp, a5, t3
                  nop
                  slt          s6, a7, t4
                  sub          t5, s0, a4
                  remu         t2, sp, s4
                  sltu         ra, zero, a7
                  mul          s9, s4, t2
                  c.addiw      s5, 11
                  c.srli       a4, 29
                  slli         t4, s4, 39
                  remw         s1, s1, t2
                  sll          ra, t3, s2
                  divuw        s1, tp, a0
                  remuw        s11, s7, a5
                  c.add        a1, ra
5951:             sub          a6, sp, s10
                  sltiu        s0, s9, -1260
                  srai         t1, a6, 62
                  c.mv         gp, tp
                  mulh         gp, t2, s10
                  c.andi       a3, 22
                  srl          s11, s10, a1
                  slliw        a6, a2, 14
                  c.mv         t4, s1
                  andi         a1, t3, 1435
                  c.mv         a4, s6
                  c.lui        a7, 20
                  c.addw       a3, a0
                  addw         s8, t0, a1
                  remu         s3, a0, s7
                  remu         t1, ra, a3
                  divw         sp, s1, a0
                  c.srai       a1, 16
                  divuw        gp, s6, s8
                  sraiw        t6, s4, 24
                  blt          s1, s8, 5985f
                  c.addiw      s5, -1
                  auipc        a0, 866002
                  srl          s0, a5, sp
                  sub          a4, t6, s7
                  c.lui        t1, 4
                  sub          s10, s4, s9
                  fence.i
                  c.subw       a5, a2
                  c.mv         tp, a7
                  csrrs        t2, 0x340, t5
                  csrrc        s11, 0x340, gp
                  .4byte 0x00100073 # ebreak
                  srli         a5, s0, 44
5985:             srai         s1, s2, 21
                  remw         s0, s4, s11
                  or           s0, t3, t3
                  c.beqz       a5, 6000f
                  c.xor        a0, s0
                  c.bnez       a2, 6005f
                  addiw        t2, t6, 912
                  lui          s0, 143353
                  c.subw       a5, a3
                  .4byte 0x00100073 # ebreak
                  slti         zero, tp, 538
                  c.addi16sp   sp, -16
                  c.beqz       a0, 6017f
                  csrrw        gp, 0x340, s8
                  or           t1, gp, s7
6000:             csrrci       s1, 0x340, 0
                  sraiw        sp, s9, 14
                  c.addw       a3, a3
                  c.li         a6, -1
                  remuw        ra, a3, a6
6005:             ori          t6, gp, 678
                  subw         s0, a3, s7
                  c.slli       s2, 10
                  lui          zero, 497917
                  sraw         a4, a2, s6
                  sltu         s0, gp, a4
                  beq          t6, t4, 6022f
                  csrrci       gp, 0x340, 29
                  ori          gp, s9, -1417
                  subw         a2, s10, s9
                  csrrc        tp, 0x340, t3
                  divw         t3, a7, sp
6017:             mulhu        a0, a0, a6
                  c.ebreak;c.nop;
                  fence
                  divw         ra, a2, s6
                  c.ebreak;c.nop;
6022:             sraiw        t6, s4, 20
                  subw         sp, a1, t5
                  bge          s9, t3, 6040f
                  c.mv         s10, a5
                  divw         a3, a7, t1
                  srli         t6, s10, 42
                  c.addi       a2, -1
                  csrrw        t4, 0x340, a0
                  xori         s8, a2, -968
                  csrrwi       a1, 0x340, 19
                  csrrsi       zero, 0x340, 0
                  add          t3, s3, t0
                  xor          t1, a1, s8
                  addw         s10, a4, a5
                  divu         a2, a6, a0
                  divu         a4, a5, s3
                  ori          t6, sp, -1817
                  slt          s10, s11, a7
6040:             c.addi4spn   a5, sp, 816
                  sltiu        s6, a6, -1324
                  slliw        t1, a1, 9
                  c.andi       a2, -1
                  csrrci       s11, 0x340, 5
                  slti         t3, s9, -1633
                  c.xor        a4, a5
                  divw         s9, s11, a6
                  or           s2, gp, s8
                  sll          gp, s9, s4
                  csrrc        a7, 0x340, a6
                  c.beqz       a2, 6064f
                  c.addi16sp   sp, -16
                  sll          s3, t1, s8
                  mul          s1, s10, s11
                  divu         a0, a6, t6
                  subw         s2, s10, s6
                  c.and        a0, a4
                  divu         a6, ra, t6
                  mulhu        gp, s4, t1
                  sll          a0, t5, t2
                  c.addiw      a2, -1
                  c.mv         t3, s1
                  sraiw        t2, a2, 12
6064:             c.and        a0, a5
                  c.addiw      tp, -1
                  xori         s2, s6, 1492
                  div          s11, a7, s10
                  c.andi       a5, 16
                  csrrci       s5, 0x340, 26
                  c.or         s0, a2
                  addw         ra, sp, t1
                  sltiu        s2, t2, 1940
                  csrrsi       t3, 0x340, 0
                  mulhsu       tp, a2, s4
                  sltu         s8, s5, t5
                  and          t4, tp, t0
                  addi         tp, tp, -2002
                  c.bnez       a2, 6091f
                  addw         t2, a6, t2
                  c.slli       t6, 25
                  csrrc        s10, 0x340, a3
                  mulhsu       s9, a4, gp
                  c.bnez       a3, 6101f
                  remw         a1, t5, tp
                  c.xor        a2, s1
                  remu         a0, t5, a3
                  c.nop
                  c.xor        s0, a1
                  csrrwi       t3, 0x340, 22
                  bge          s5, a0, 6106f
6091:             csrrs        s2, 0x340, gp
                  beq          s2, t6, 6095f
                  c.addiw      t6, -1
                  csrrc        s9, 0x340, a5
6095:             c.addi4spn   a2, sp, 976
                  c.or         a5, a1
                  mulw         ra, s6, s7
                  slliw        a5, a0, 11
                  divuw        s10, a5, s3
                  sraw         t2, a7, t3
6101:             slliw        a6, s1, 9
                  or           s2, tp, s11
                  div          a4, s11, t4
                  c.subw       a5, a0
                  blt          s11, t2, 6112f
6106:             blt          t0, s8, 6107f
6107:             c.nop
                  or           s6, s3, sp
                  sltiu        s8, a3, 608
                  sraiw        a4, tp, 23
                  bge          a2, t4, 6127f
6112:             c.andi       a1, 6
                  sra          s11, s8, t2
                  csrrc        s2, 0x340, zero
                  bltu         a0, s9, 6132f
                  div          ra, tp, sp
                  sll          ra, a6, s3
                  divu         s8, s3, tp
                  csrrs        t6, 0x340, s9
                  slt          t4, t2, t1
                  c.addi4spn   a1, sp, 720
                  c.slli       tp, 14
                  c.addw       a4, a0
                  c.nop
                  addiw        ra, s0, 1927
                  c.andi       a0, 28
6127:             divuw        a3, t1, s8
                  c.andi       a1, -1
                  mulw         t2, sp, t3
                  csrrci       tp, 0x340, 0
                  c.and        s0, s1
6132:             c.addw       a2, s0
                  c.xor        s0, s1
                  srli         t6, a4, 12
                  srli         a2, a6, 59
                  slli         a0, a2, 55
                  ld           s6, 8(s4)
                  divw         t2, s2, t2
                  div          a2, sp, s3
                  addi         s4, s4, 120
                  xor          s5, s2, t6
                  divuw        s11, s9, a1
                  c.srli       s1, 21
                  auipc        s3, 154593
                  sllw         t6, a3, a6
                  div          s10, a6, s8
10594:            addi x12, x22, 1
10594:            c.jalr x12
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
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf
.section .region_1,"aw",@progbits;
region_1:
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf, 0xd0d1d2d3, 0xd4d5d6d7, 0xd8d9dadb, 0xdcdddedf
.word 0xe0e1e2e3, 0xe4e5e6e7, 0xe8e9eaeb, 0xecedeeef, 0xf0f1f2f3, 0xf4f5f6f7, 0xf8f9fafb, 0xfcfdfeff
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
.word 0x40414243, 0x44454647, 0x48494a4b, 0x4c4d4e4f, 0x50515253, 0x54555657, 0x58595a5b, 0x5c5d5e5f
.word 0x60616263, 0x64656667, 0x68696a6b, 0x6c6d6e6f, 0x70717273, 0x74757677, 0x78797a7b, 0x7c7d7e7f
.word 0x80818283, 0x84858687, 0x88898a8b, 0x8c8d8e8f, 0x90919293, 0x94959697, 0x98999a9b, 0x9c9d9e9f
.word 0xa0a1a2a3, 0xa4a5a6a7, 0xa8a9aaab, 0xacadaeaf, 0xb0b1b2b3, 0xb4b5b6b7, 0xb8b9babb, 0xbcbdbebf
.word 0xc0c1c2c3, 0xc4c5c6c7, 0xc8c9cacb, 0xcccdcecf
.section .amo_0,"aw",@progbits;
amo_0:
.word 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f, 0x10111213, 0x14151617, 0x18191a1b, 0x1c1d1e1f
.word 0x20212223, 0x24252627, 0x28292a2b, 0x2c2d2e2f, 0x30313233, 0x34353637, 0x38393a3b, 0x3c3d3e3f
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
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_2:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_3:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_4:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_5:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_6:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_7:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_8:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_9:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_10:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_11:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_12:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_13:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_14:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

mmode_intr_vector_15:
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x342 # MCAUSE
                  srli x31, x31, 0x3f
                  beqz x31, 1f
                  j mmode_intr_handler
                  1: la x5, test_done
                  jalr x0, x5, 0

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
                  addi x23, x23, -4
                  sd  x20, (x23)
                  add x20, x23, zero
                  addi x20, x20, -256
                  sd  x1, 8(x20)
                  sd  x2, 16(x20)
                  sd  x3, 24(x20)
                  sd  x4, 32(x20)
                  sd  x5, 40(x20)
                  sd  x6, 48(x20)
                  sd  x7, 56(x20)
                  sd  x8, 64(x20)
                  sd  x9, 72(x20)
                  sd  x10, 80(x20)
                  sd  x11, 88(x20)
                  sd  x12, 96(x20)
                  sd  x13, 104(x20)
                  sd  x14, 112(x20)
                  sd  x15, 120(x20)
                  sd  x16, 128(x20)
                  sd  x17, 136(x20)
                  sd  x18, 144(x20)
                  sd  x19, 152(x20)
                  sd  x20, 160(x20)
                  sd  x21, 168(x20)
                  sd  x22, 176(x20)
                  sd  x23, 184(x20)
                  sd  x24, 192(x20)
                  sd  x25, 200(x20)
                  sd  x26, 208(x20)
                  sd  x27, 216(x20)
                  sd  x28, 224(x20)
                  sd  x29, 232(x20)
                  sd  x30, 240(x20)
                  sd  x31, 248(x20)
                  add x23, x20, zero
                  csrr x31, 0x341 # MEPC
                  csrr x31, 0x342 # MCAUSE
                  li x15, 0x3 # BREAKPOINT
                  beq x31, x15, ebreak_handler
                  li x15, 0x8 # ECALL_UMODE
                  beq x31, x15, ecall_handler
                  li x15, 0x9 # ECALL_SMODE
                  beq x31, x15, ecall_handler
                  li x15, 0xb # ECALL_MMODE
                  beq x31, x15, ecall_handler
                  li x15, 0x1
                  beq x31, x15, instr_fault_handler
                  li x15, 0x5
                  beq x31, x15, load_fault_handler
                  li x15, 0x7
                  beq x31, x15, store_fault_handler
                  li x15, 0xc
                  beq x31, x15, pt_fault_handler
                  li x15, 0xd
                  beq x31, x15, pt_fault_handler
                  li x15, 0xf
                  beq x31, x15, pt_fault_handler
                  li x15, 0x2 # ILLEGAL_INSTRUCTION
                  beq x31, x15, illegal_instr_handler
                  csrr x15, 0x343 # MTVAL
                  1: la x5, test_done
                  jalr x1, x5, 0

ecall_handler:    
                  la x31, _start
                  sd x0, 0(x31)
                  sd x1, 8(x31)
                  sd x2, 16(x31)
                  sd x3, 24(x31)
                  sd x4, 32(x31)
                  sd x5, 40(x31)
                  sd x6, 48(x31)
                  sd x7, 56(x31)
                  sd x8, 64(x31)
                  sd x9, 72(x31)
                  sd x10, 80(x31)
                  sd x11, 88(x31)
                  sd x12, 96(x31)
                  sd x13, 104(x31)
                  sd x14, 112(x31)
                  sd x15, 120(x31)
                  sd x16, 128(x31)
                  sd x17, 136(x31)
                  sd x18, 144(x31)
                  sd x19, 152(x31)
                  sd x20, 160(x31)
                  sd x21, 168(x31)
                  sd x22, 176(x31)
                  sd x23, 184(x31)
                  sd x24, 192(x31)
                  sd x25, 200(x31)
                  sd x26, 208(x31)
                  sd x27, 216(x31)
                  sd x28, 224(x31)
                  sd x29, 232(x31)
                  sd x30, 240(x31)
                  sd x31, 248(x31)
                  la x5, write_tohost
                  jalr x0, x5, 0

instr_fault_handler:
                  add x20, x23, zero
                  ld  x1, 8(x20)
                  ld  x2, 16(x20)
                  ld  x3, 24(x20)
                  ld  x4, 32(x20)
                  ld  x5, 40(x20)
                  ld  x6, 48(x20)
                  ld  x7, 56(x20)
                  ld  x8, 64(x20)
                  ld  x9, 72(x20)
                  ld  x10, 80(x20)
                  ld  x11, 88(x20)
                  ld  x12, 96(x20)
                  ld  x13, 104(x20)
                  ld  x14, 112(x20)
                  ld  x15, 120(x20)
                  ld  x16, 128(x20)
                  ld  x17, 136(x20)
                  ld  x18, 144(x20)
                  ld  x19, 152(x20)
                  ld  x20, 160(x20)
                  ld  x21, 168(x20)
                  ld  x22, 176(x20)
                  ld  x23, 184(x20)
                  ld  x24, 192(x20)
                  ld  x25, 200(x20)
                  ld  x26, 208(x20)
                  ld  x27, 216(x20)
                  ld  x28, 224(x20)
                  ld  x29, 232(x20)
                  ld  x30, 240(x20)
                  ld  x31, 248(x20)
                  addi x20, x20, 256
                  add x23, x20, zero
                  ld  x20, (x23)
                  addi x23, x23, 4
                  mret

load_fault_handler:
                  add x20, x23, zero
                  ld  x1, 8(x20)
                  ld  x2, 16(x20)
                  ld  x3, 24(x20)
                  ld  x4, 32(x20)
                  ld  x5, 40(x20)
                  ld  x6, 48(x20)
                  ld  x7, 56(x20)
                  ld  x8, 64(x20)
                  ld  x9, 72(x20)
                  ld  x10, 80(x20)
                  ld  x11, 88(x20)
                  ld  x12, 96(x20)
                  ld  x13, 104(x20)
                  ld  x14, 112(x20)
                  ld  x15, 120(x20)
                  ld  x16, 128(x20)
                  ld  x17, 136(x20)
                  ld  x18, 144(x20)
                  ld  x19, 152(x20)
                  ld  x20, 160(x20)
                  ld  x21, 168(x20)
                  ld  x22, 176(x20)
                  ld  x23, 184(x20)
                  ld  x24, 192(x20)
                  ld  x25, 200(x20)
                  ld  x26, 208(x20)
                  ld  x27, 216(x20)
                  ld  x28, 224(x20)
                  ld  x29, 232(x20)
                  ld  x30, 240(x20)
                  ld  x31, 248(x20)
                  addi x20, x20, 256
                  add x23, x20, zero
                  ld  x20, (x23)
                  addi x23, x23, 4
                  mret

store_fault_handler:
                  add x20, x23, zero
                  ld  x1, 8(x20)
                  ld  x2, 16(x20)
                  ld  x3, 24(x20)
                  ld  x4, 32(x20)
                  ld  x5, 40(x20)
                  ld  x6, 48(x20)
                  ld  x7, 56(x20)
                  ld  x8, 64(x20)
                  ld  x9, 72(x20)
                  ld  x10, 80(x20)
                  ld  x11, 88(x20)
                  ld  x12, 96(x20)
                  ld  x13, 104(x20)
                  ld  x14, 112(x20)
                  ld  x15, 120(x20)
                  ld  x16, 128(x20)
                  ld  x17, 136(x20)
                  ld  x18, 144(x20)
                  ld  x19, 152(x20)
                  ld  x20, 160(x20)
                  ld  x21, 168(x20)
                  ld  x22, 176(x20)
                  ld  x23, 184(x20)
                  ld  x24, 192(x20)
                  ld  x25, 200(x20)
                  ld  x26, 208(x20)
                  ld  x27, 216(x20)
                  ld  x28, 224(x20)
                  ld  x29, 232(x20)
                  ld  x30, 240(x20)
                  ld  x31, 248(x20)
                  addi x20, x20, 256
                  add x23, x20, zero
                  ld  x20, (x23)
                  addi x23, x23, 4
                  mret

ebreak_handler:   
                  csrr  x31, 0x341
                  addi  x31, x31, 4
                  csrw  0x341, x31
                  add x20, x23, zero
                  ld  x1, 8(x20)
                  ld  x2, 16(x20)
                  ld  x3, 24(x20)
                  ld  x4, 32(x20)
                  ld  x5, 40(x20)
                  ld  x6, 48(x20)
                  ld  x7, 56(x20)
                  ld  x8, 64(x20)
                  ld  x9, 72(x20)
                  ld  x10, 80(x20)
                  ld  x11, 88(x20)
                  ld  x12, 96(x20)
                  ld  x13, 104(x20)
                  ld  x14, 112(x20)
                  ld  x15, 120(x20)
                  ld  x16, 128(x20)
                  ld  x17, 136(x20)
                  ld  x18, 144(x20)
                  ld  x19, 152(x20)
                  ld  x20, 160(x20)
                  ld  x21, 168(x20)
                  ld  x22, 176(x20)
                  ld  x23, 184(x20)
                  ld  x24, 192(x20)
                  ld  x25, 200(x20)
                  ld  x26, 208(x20)
                  ld  x27, 216(x20)
                  ld  x28, 224(x20)
                  ld  x29, 232(x20)
                  ld  x30, 240(x20)
                  ld  x31, 248(x20)
                  addi x20, x20, 256
                  add x23, x20, zero
                  ld  x20, (x23)
                  addi x23, x23, 4
                  mret

illegal_instr_handler:
                  csrr  x31, 0x341
                  addi  x31, x31, 4
                  csrw  0x341, x31
                  add x20, x23, zero
                  ld  x1, 8(x20)
                  ld  x2, 16(x20)
                  ld  x3, 24(x20)
                  ld  x4, 32(x20)
                  ld  x5, 40(x20)
                  ld  x6, 48(x20)
                  ld  x7, 56(x20)
                  ld  x8, 64(x20)
                  ld  x9, 72(x20)
                  ld  x10, 80(x20)
                  ld  x11, 88(x20)
                  ld  x12, 96(x20)
                  ld  x13, 104(x20)
                  ld  x14, 112(x20)
                  ld  x15, 120(x20)
                  ld  x16, 128(x20)
                  ld  x17, 136(x20)
                  ld  x18, 144(x20)
                  ld  x19, 152(x20)
                  ld  x20, 160(x20)
                  ld  x21, 168(x20)
                  ld  x22, 176(x20)
                  ld  x23, 184(x20)
                  ld  x24, 192(x20)
                  ld  x25, 200(x20)
                  ld  x26, 208(x20)
                  ld  x27, 216(x20)
                  ld  x28, 224(x20)
                  ld  x29, 232(x20)
                  ld  x30, 240(x20)
                  ld  x31, 248(x20)
                  addi x20, x20, 256
                  add x23, x20, zero
                  ld  x20, (x23)
                  addi x23, x23, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x31, 0x300 # MSTATUS;
                  csrr  x31, 0x304 # MIE;
                  csrr  x31, 0x344 # MIP;
                  csrrc x31, 0x344, x31 # MIP;
                  add x20, x23, zero
                  ld  x1, 8(x20)
                  ld  x2, 16(x20)
                  ld  x3, 24(x20)
                  ld  x4, 32(x20)
                  ld  x5, 40(x20)
                  ld  x6, 48(x20)
                  ld  x7, 56(x20)
                  ld  x8, 64(x20)
                  ld  x9, 72(x20)
                  ld  x10, 80(x20)
                  ld  x11, 88(x20)
                  ld  x12, 96(x20)
                  ld  x13, 104(x20)
                  ld  x14, 112(x20)
                  ld  x15, 120(x20)
                  ld  x16, 128(x20)
                  ld  x17, 136(x20)
                  ld  x18, 144(x20)
                  ld  x19, 152(x20)
                  ld  x20, 160(x20)
                  ld  x21, 168(x20)
                  ld  x22, 176(x20)
                  ld  x23, 184(x20)
                  ld  x24, 192(x20)
                  ld  x25, 200(x20)
                  ld  x26, 208(x20)
                  ld  x27, 216(x20)
                  ld  x28, 224(x20)
                  ld  x29, 232(x20)
                  ld  x30, 240(x20)
                  ld  x31, 248(x20)
                  addi x20, x20, 256
                  add x23, x20, zero
                  ld  x20, (x23)
                  addi x23, x23, 4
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
