.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x26, h0_start
jalr x0, x26, 0
h0_start:
                  li x14, 0x8000000000001105
                  csrw 0x301, x14
kernel_sp:        
                  la x30, kernel_stack_end

trap_vec_init:    
                  la x14, mtvec_handler
                  ori x14, x14, 0
                  csrw 0x305, x14 # MTVEC

mepc_setup:       
                  la x14, init
                  csrw 0x341, x14

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x14, 0x1800
                  csrw 0x300, x14 # MSTATUS
                  li x14, 0x0
                  csrw 0x304, x14 # MIE
                  mret
init:             
                  li x0, 0xf92481d3
                  li x1, 0x80000000
                  li x2, 0x7b3273e
                  li x3, 0xffc84860
                  li x4, 0x18633393
                  li x5, 0x8da5be34
                  li x6, 0xf4dfee33
                  li x8, 0xc
                  li x9, 0x0
                  li x10, 0x82b2db20
                  li x11, 0x0
                  li x12, 0x80000000
                  li x13, 0x80000000
                  li x14, 0x0
                  li x15, 0x0
                  li x16, 0x0
                  li x17, 0x80000000
                  li x18, 0x3649015c
                  li x19, 0xab2f1f13
                  li x20, 0x80000000
                  li x21, 0x9
                  li x22, 0xe56256c1
                  li x23, 0x46be17f7
                  li x24, 0x0
                  li x25, 0x80000000
                  li x26, 0x80000000
                  li x27, 0xbcb284b1
                  li x28, 0x1347519b
                  li x29, 0xe
                  li x31, 0xfdf26bfd
                  la x7, user_stack_end
main:             la           t1, region_0+868 #start riscv_hazard_instr_stream_12
                  sb           a0, -111(t1)
                  lb           a5, -39(t1)
                  lbu          s1, -110(t1)
                  srai         t3, s1, 10
                  c.lui        a4, 3
                  remu         t3, a0, a4
                  c.subw       s1, a4
                  lbu          a5, 19(t1)
                  lb           a5, 9(t1)
                  add          t3, t3, s1
                  lb           s1, -211(t1)
                  lbu          t3, -145(t1)
                  ld           a0, 92(t1)
                  mulhsu       t3, a5, a4
                  sb           a0, 179(t1)
                  sltiu        t3, a4, 1723
                  lbu          a1, 183(t1)
                  mul          a0, s1, a5
                  c.xor        a1, s1
                  add          a0, a5, a5
                  sb           s1, 223(t1)
                  c.sub        s1, a1
                  lui          a4, 227254
                  lbu          a0, -245(t1)
                  lb           a5, -26(t1)
                  srai         t3, a1, 33
                  lb           a0, 87(t1)
                  sw           a4, -64(t1)
                  lb           s1, 126(t1)
                  divw         a5, a0, a1
                  addiw        a0, a5, -208
                  lbu          a1, -71(t1)
                  srli         a5, a5, 34
                  sraw         a1, a0, a4
                  sb           a5, -57(t1)
                  lb           a4, 145(t1)
                  sb           a5, -187(t1)
                  lui          a1, 347633
                  mulw         a0, s1, s1
                  c.add        a0, a5
                  sb           a4, -177(t1)
                  lui          a0, 222539
                  c.and        s1, a0
                  srliw        t3, a1, 7
                  lbu          a1, 118(t1)
                  ori          a1, t3, 1806
                  subw         s1, t3, s1
                  sraw         t3, s1, s1
                  srli         s1, a0, 26
                  sh           s1, -34(t1)
                  srliw        a4, t3, 24
                  lh           a5, -222(t1)
                  lbu          a0, 67(t1)
                  sra          s1, a1, a4
                  divu         a4, a4, s1
                  lw           a5, 132(t1) #end riscv_hazard_instr_stream_12
main_48:          jal          s4, 1f
0:                jal          gp, 17f
1:                jal          ra, 5f
2:                c.j          13f
3:                jal          t1, 2b
4:                jal          t1, 16f
5:                c.j          9f
6:                c.j          20f
7:                jal          ra, 21f
8:                c.j          11f
9:                jal          t0, 18f
10:               c.j          3b
11:               jal          t1, 7b
12:               c.j          8b
13:               c.j          12b
14:               c.j          6b
15:               c.j          0b
16:               jal          ra, 10b
17:               c.j          19f
18:               jal          ra, 15b
19:               jal          ra, 14b
20:               c.j          4b
21:               mul          a7, a7, tp
                  la           sp, region_1+803 #start riscv_load_store_rand_instr_stream_5
                  divw         t6, s9, sp
                  slliw        t1, gp, 19
                  c.mv         t3, gp
                  remu         t0, s5, s0
                  sb           t0, 1028(sp)
                  c.addi       a7, 19
                  c.lui        s7, 11
                  andi         s3, s8, 1526
                  addw         a5, s2, a3
                  sh           s2, 503(sp)
                  and          ra, t6, t3
                  remuw        t0, a2, s9
                  lb           a5, -117(sp)
                  sh           s10, 567(sp)
                  lb           s7, -410(sp)
                  c.srai       a5, 19
                  sb           s6, -629(sp)
                  sh           s2, -283(sp)
                  addi         a7, a4, -1178
                  srliw        t0, s1, 3
                  sb           s0, 916(sp)
                  sb           s9, 40(sp)
                  lbu          s2, 156(sp)
                  mul          s3, t5, gp
                  lh           t4, -581(sp)
                  lbu          a2, -629(sp)
                  c.subw       a5, a0
                  lhu          tp, -369(sp)
                  sub          ra, s11, s9
                  slti         tp, ra, 932
                  lb           gp, -556(sp)
                  remuw        s7, t6, a7
                  mulh         a5, a5, t2
                  lbu          ra, 90(sp)
                  divw         a4, a2, s6
                  lb           s6, 646(sp)
                  sb           t0, 292(sp)
                  srai         s11, a5, 55
                  mulhsu       t6, a0, s4
                  sraiw        t3, s4, 30
                  sw           tp, 605(sp)
                  sra          s2, s4, a7
                  remu         s7, s1, s7
                  sh           s5, 715(sp)
                  divuw        tp, t5, zero
                  lw           a1, -111(sp)
                  sra          a4, a7, s7
                  lbu          gp, -611(sp)
                  divu         s0, a3, a2
                  srli         a6, ra, 27
                  lbu          a5, 968(sp) #end riscv_load_store_rand_instr_stream_5
                  la           s6, amo_0+56 #start riscv_lr_sc_instr_stream_7
                  lr.w.aq       gp, (s6)
                  divu         s3, ra, t6
                  sc.d.aq       a3, a2, (s6) #end riscv_lr_sc_instr_stream_7
                  la           s6, region_1+887 #start riscv_hazard_instr_stream_15
                  sh           s7, -9(s6)
                  lb           t6, 46(s6)
                  lui          t4, 794063
                  sra          a1, t4, t6
                  divuw        a7, a1, tp
                  lui          a7, 318514
                  lhu          a7, 51(s6)
                  c.addi       t6, -1
                  lbu          t4, 60(s6)
                  sb           tp, -58(s6)
                  c.addw       a1, a1
                  remuw        a7, s7, tp
                  addw         tp, s7, t4
                  c.addiw      s7, 12
                  sub          tp, a1, t4
                  lbu          a7, -43(s6)
                  lw           a1, 53(s6)
                  sh           t4, 27(s6)
                  sh           tp, -45(s6)
                  sb           a7, 46(s6)
                  lh           t6, -53(s6)
                  mulhsu       s7, s7, t6
                  remu         a1, s7, s7
                  c.mv         t4, a1
                  mulhu        a7, tp, t6
                  lh           tp, -33(s6)
                  nop
                  lbu          a1, -15(s6)
                  lb           s7, 0(s6)
                  c.addw       a1, a1
                  lb           a7, 13(s6)
                  auipc        a7, 780561
                  sllw         a1, tp, t6
                  sub          a1, a1, tp
                  lb           a1, -4(s6)
                  lh           a7, -9(s6)
                  c.li         s7, 26
                  srli         s7, a7, 49
                  srai         a7, s7, 1
                  sllw         a1, a7, s7
                  lb           t6, 40(s6)
                  divuw        tp, t4, t6
                  sllw         t4, t4, t4
                  divu         t4, s7, tp
                  mulw         a7, tp, a7
                  remuw        t6, s7, t4
                  lbu          t6, 8(s6) #end riscv_hazard_instr_stream_15
                  la           s5, region_1+1176 #start riscv_hazard_instr_stream_8
                  mulw         s0, s3, a5
                  lbu          a1, 2(s5)
                  lh           s9, 4(s5)
                  c.sub        a1, s0
                  sb           s0, -5(s5)
                  sb           s9, 11(s5)
                  lhu          s9, 10(s5)
                  sb           a5, 15(s5)
                  sb           t1, 7(s5)
                  lhu          s0, -2(s5)
                  nop
                  lw           a5, -12(s5)
                  mulhu        s0, t1, s9
                  srai         s9, s0, 9
                  c.or         a5, s0
                  c.srai       a5, 20
                  mulw         a5, a1, t1
                  sh           s0, -2(s5)
                  add          a1, a5, s9
                  sb           s9, -5(s5)
                  lh           a5, -6(s5)
                  remw         t1, t1, s0
                  addi         a5, a5, 1232
                  lh           a1, -8(s5)
                  sllw         a1, t1, a5
                  lb           s9, 1(s5)
                  lhu          s3, 6(s5)
                  sb           a5, -9(s5)
                  sb           a1, 14(s5)
                  sll          t1, s3, a1
                  lbu          s0, -1(s5)
                  srai         a5, a1, 33
                  c.srai       s0, 19
                  lb           s9, -15(s5)
                  slti         s0, t1, 374
                  srlw         s9, a5, a1
                  addiw        s0, a5, 1681
                  mulhu        a1, s3, t1
                  c.addiw      a1, 3
                  ori          a5, t1, 271
                  lb           s9, 10(s5) #end riscv_hazard_instr_stream_8
                  la           t3, amo_0+16 #start riscv_amo_instr_stream_7
                  la           s6, amo_0+48
                  la           a2, amo_0+8
                  la           s11, amo_0+56
                  amoadd.w.rl   a0, sp, (s11)
                  sra          s5, s4, ra
                  c.li         s8, -1
                  amoxor.d      a5, t3, (t3)
                  amoxor.d.aq   sp, s10, (a2)
                  sllw         a6, s10, s8
                  ori          zero, t6, -1713
                  c.lui        a7, 8
                  amoswap.d.aq  s4, t4, (a2)
                  nop
                  amomin.w      t6, s8, (a2)
                  amoswap.w     t1, t6, (s11) #end riscv_amo_instr_stream_7
                  la           s1, region_1+1616 #start riscv_load_store_hazard_instr_stream_11
                  lh           s2, -1272(s1)
                  sw           a4, -1272(s1)
                  c.addiw      s2, -1
                  mulhsu       s2, s10, a5
                  lwu          t3, -1272(s1)
                  sb           gp, -1272(s1)
                  sb           s0, 221(s1)
                  c.add        t0, a5
                  lb           t0, 221(s1)
                  lh           s0, -442(s1)
                  lhu          tp, -442(s1)
                  sb           a7, -442(s1)
                  sb           s2, -1234(s1)
                  lbu          s7, -1234(s1)
                  lb           zero, -1234(s1) #end riscv_load_store_hazard_instr_stream_11
                  la           s11, amo_0+56 #start riscv_amo_instr_stream_6
                  sltu         t1, s5, s9
                  amoswap.d     a6, a7, (s11) #end riscv_amo_instr_stream_6
main_36:          jal          s4, 25f
0:                c.j          8f
1:                jal          ra, 3f
2:                c.j          19f
3:                c.j          6f
4:                c.j          7f
5:                c.j          9f
6:                jal          gp, 0b
7:                c.j          28f
8:                c.j          26f
9:                c.j          14f
10:               c.j          12f
11:               c.j          15f
12:               c.j          13f
13:               c.j          17f
14:               jal          ra, 4b
15:               c.j          10b
16:               jal          ra, 29f
17:               c.j          2b
18:               c.j          5b
19:               jal          sp, 21f
20:               c.j          27f
21:               c.j          18b
22:               c.j          24f
23:               c.j          30f
24:               c.j          16b
25:               jal          ra, 20b
26:               c.j          23b
27:               c.j          22b
28:               c.j          1b
29:               c.j          11b
30:               divuw        a3, t4, tp
                  la           a5, region_1+84 #start riscv_load_store_hazard_instr_stream_17
                  sb           sp, -29(a5)
                  sb           a7, -29(a5)
                  lbu          s8, -29(a5)
                  lb           s4, -29(a5)
                  sb           gp, 2(a5)
                  lbu          gp, 2(a5)
                  c.addi4spn   a0, sp, 48
                  lh           s6, 2(a5)
                  lhu          s11, 2(a5)
                  lb           s8, 163(a5)
                  lbu          s6, 163(a5)
                  lb           a6, 163(a5)
                  lbu          tp, 163(a5)
                  lbu          s8, 163(a5)
                  lbu          a1, 163(a5)
                  lbu          s7, 163(a5)
                  lb           s7, 163(a5)
                  lb           s3, 163(a5)
                  lbu          s1, 101(a5)
                  sb           a6, 101(a5) #end riscv_load_store_hazard_instr_stream_17
main_37:          jal          s4, 12f
0:                jal          t1, 9f
1:                c.j          10f
2:                c.j          5f
3:                c.j          7f
4:                c.j          14f
5:                c.j          13f
6:                c.j          0b
7:                c.j          2b
8:                c.j          1b
9:                c.j          3b
10:               c.j          4b
11:               c.j          8b
12:               jal          ra, 6b
13:               jal          ra, 11b
14:               subw         a4, s3, t2
                  la           s8, region_1+412 #start load_store_instr_stream_4
                  la           t6, region_1+1000 #start load_store_instr_stream_1
                  la           t1, region_1+91 #start load_store_instr_stream_0
                  sb           s9, -286(s8)
                  la           a0, region_1+354 #start load_store_instr_stream_3
                  sb           s4, 289(s8)
                  sb           s3, -7(a0)
                  lb           s4, 1(t6)
                  lbu          a3, -13(t1)
                  sb           s7, -13(t6)
                  la           s6, region_1+424 #start load_store_instr_stream_2
                  sb           a4, 19(a0)
                  sb           s7, -2(t1)
                  lwu          zero, -242(a0)
                  sb           a4, 715(s8)
                  lb           a7, 9(t6)
                  lbu          a1, -169(s6)
                  lbu          s2, -211(a0)
                  lb           a5, 3(t6)
                  sb           s10, -165(a0)
                  lw           s4, 9(t1)
                  sb           s0, -121(a0)
                  lbu          s2, -233(a0)
                  lb           a3, 12(t6)
                  lbu          zero, -16(t1)
                  lb           sp, 127(a0)
                  lbu          s4, 77(s8)
                  lb           s2, 7(s6)
                  sb           t1, 0(t6)
                  sh           s10, 84(s6)
                  sb           s1, -13(t1)
                  lb           s2, -3(t6)
                  sb           zero, 237(s6)
                  lb           t3, 205(a0)
                  lh           s2, -100(s8)
                  sb           t1, -13(t1)
                  sw           t6, -134(a0) #end load_store_instr_stream_3
                  sb           t4, 10(t1)
                  lbu          s7, 16(t1)
                  lb           s3, 12(t1)
                  lb           s9, -67(s6)
                  lh           s1, -2(t6) #end load_store_instr_stream_1
                  lbu          a2, 211(s8) #end load_store_instr_stream_4
                  sb           a1, -70(s6)
                  lh           s2, 206(s6) #end load_store_instr_stream_2
                  lh           s7, 7(t1) #end load_store_instr_stream_0
                  la           sp, region_0+839 #start riscv_load_store_hazard_instr_stream_3
                  auipc        s9, 826811
                  sb           tp, -92(sp)
                  lb           s1, -92(sp)
                  lb           t1, -92(sp)
                  sb           s7, -92(sp)
                  lb           s1, 120(sp)
                  c.sub        a5, s0
                  sb           a1, 120(sp)
                  lbu          t6, -86(sp)
                  lb           s9, -168(sp)
                  lbu          t4, -168(sp)
                  lbu          s11, -168(sp)
                  sb           s11, 134(sp)
                  sb           s0, 224(sp)
                  lbu          zero, 200(sp)
                  addw         s4, zero, a5
                  c.and        a3, a4
                  add          s0, a0, s3
                  c.lui        t4, 1
                  sb           sp, 200(sp)
                  lb           t4, -118(sp)
                  sb           t6, -118(sp)
                  lb           a7, -118(sp)
                  lb           s7, -24(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           s4, region_0+515 #start riscv_load_store_rand_instr_stream_16
                  lbu          a6, 1(s4)
                  c.or         a0, a2
                  sllw         t3, s8, s11
                  addi         s0, sp, 200
                  c.xor        a2, s0
                  mulhsu       s9, s4, a3
                  srlw         s3, a0, a5
                  xor          a7, s0, t1
                  mulw         a5, s5, a2
                  slti         t6, t0, 1531
                  c.lui        a4, 1
                  c.addi4spn   a1, sp, 896
                  mulhsu       t1, t4, a0
                  sb           s10, 5(s4)
                  c.and        a5, a1
                  lbu          zero, 4(s4)
                  c.andi       a3, -1
                  c.add        a4, a5
                  sraiw        s11, s1, 0
                  lbu          a6, 12(s4)
                  lb           t3, -6(s4)
                  sll          ra, a7, t1
                  lb           t0, 15(s4)
                  sb           t4, -16(s4)
                  lbu          gp, 12(s4)
                  sb           t3, 12(s4)
                  srl          zero, gp, t0
                  lbu          s5, -12(s4)
                  or           gp, t2, ra
                  xori         s3, a5, -1356
                  lb           s9, 13(s4)
                  c.and        a3, a4
                  lbu          zero, -4(s4)
                  sb           s8, 9(s4)
                  divu         s6, zero, sp
                  lhu          a2, 13(s4)
                  lbu          t6, -16(s4)
                  lb           s7, -12(s4)
                  srai         a0, s10, 33
                  divu         t6, a2, s9
                  ori          s6, t5, -660
                  srliw        s2, s8, 1
                  c.or         a1, s0
                  lui          s8, 140
                  subw         a3, s2, a5
                  sh           t4, 7(s4) #end riscv_load_store_rand_instr_stream_16
                  la           t0, region_1+106 #start load_store_instr_stream_2
                  la           s1, region_1+235 #start load_store_instr_stream_1
                  lb           tp, 133(t0)
                  la           s5, region_1+243 #start load_store_instr_stream_0
                  lb           a0, -198(s1)
                  lb           t6, 407(t0)
                  la           a1, region_1+577 #start load_store_instr_stream_3
                  sb           a7, 30(s5)
                  lb           a2, -283(a1)
                  sw           a3, -235(s1)
                  lhu          gp, -36(t0)
                  sw           a3, 9(s5)
                  lb           s9, 196(s1)
                  sb           ra, 369(t0)
                  lb           t3, 24(s5)
                  lb           t1, 505(a1)
                  sb           s6, 752(t0)
                  lbu          tp, 649(a1)
                  lhu          t4, 642(t0)
                  lbu          ra, -14(s5)
                  lb           s3, 1566(t0)
                  lhu          a3, -37(a1)
                  lhu          s3, -81(s1)
                  sh           s1, 445(a1)
                  lb           t6, 54(s1)
                  lbu          s9, -51(s5)
                  lb           a3, 562(t0)
                  sb           a3, 1022(a1)
                  lbu          t1, -37(s5)
                  sb           s10, 896(a1) #end load_store_instr_stream_3
                  lbu          t6, 1409(t0)
                  sh           s8, -31(s5)
                  sh           t1, 135(s1)
                  lbu          s9, 727(t0) #end load_store_instr_stream_2
                  lbu          s7, 60(s5)
                  sb           s4, -68(s1) #end load_store_instr_stream_1
                  sb           a5, -40(s5) #end load_store_instr_stream_0
main_33:          jal          s4, 9f
0:                jal          ra, 10f
1:                c.j          11f
2:                c.j          15f
3:                c.j          20f
4:                c.j          19f
5:                c.j          2b
6:                jal          s0, 13f
7:                jal          a1, 5b
8:                c.j          17f
9:                c.j          8b
10:               jal          ra, 25f
11:               c.j          24f
12:               c.j          27f
13:               jal          ra, 23f
14:               c.j          4b
15:               c.j          6b
16:               jal          ra, 12b
17:               jal          s2, 0b
18:               jal          t4, 3b
19:               jal          s9, 26f
20:               jal          ra, 7b
21:               c.j          22f
22:               c.j          14b
23:               jal          ra, 16b
24:               jal          ra, 21b
25:               c.j          1b
26:               jal          t1, 18b
27:               divuw        a3, ra, t6
                  la           s0, region_0+56 #start load_store_instr_stream_0
                  la           t3, region_1+511 #start load_store_instr_stream_1
                  lh           s3, -16(s0)
                  lb           a3, 106(s0)
                  lhu          t6, 39(t3)
                  lh           s6, -43(t3)
                  lbu          a2, 51(t3)
                  sw           a6, -12(s0)
                  lbu          s1, 22(t3)
                  lbu          s2, 18(t3)
                  lb           t4, 31(s0)
                  lbu          a1, -60(t3)
                  lbu          a6, -15(s0)
                  lhu          t4, 210(s0)
                  lb           sp, -4(s0)
                  lb           a0, 51(t3) #end load_store_instr_stream_1
                  lhu          a6, 146(s0) #end load_store_instr_stream_0
                  la           t4, region_1+1235 #start riscv_hazard_instr_stream_5
                  addi         t1, s0, -2048
                  lh           t6, -5(t4)
                  c.xor        s0, a0
                  sb           t0, -220(t4)
                  lb           t0, -248(t4)
                  lhu          a0, 17(t4)
                  ori          sp, s0, 1658
                  c.subw       a0, a0
                  sh           a0, -13(t4)
                  lb           t1, 183(t4)
                  lb           sp, -195(t4)
                  lbu          a0, -254(t4)
                  c.addw       a0, a0
                  lb           t6, 70(t4)
                  sb           t0, 38(t4)
                  lb           a0, -95(t4)
                  c.srai       a0, 22
                  sb           sp, 8(t4)
                  mulh         a0, sp, sp
                  mulw         a0, t0, a0
                  sb           sp, -57(t4)
                  lb           t6, -35(t4)
                  remu         t6, sp, sp
                  c.addi4spn   s0, sp, 96
                  lhu          t0, -159(t4)
                  lb           a0, -164(t4)
                  lb           s0, -18(t4)
                  sra          a0, a0, s0
                  lhu          t1, -185(t4)
                  c.addi4spn   s0, sp, 208
                  lbu          s0, -34(t4)
                  lbu          t6, 86(t4) #end riscv_hazard_instr_stream_5
                  la           s0, region_0+308 #start riscv_hazard_instr_stream_10
                  lbu          ra, -81(s0)
                  slli         t0, s4, 15
                  lui          s4, 119333
                  slt          t0, t4, a4
                  mulhsu       t0, t0, t0
                  xor          t0, t4, t4
                  c.li         s4, -1
                  and          s9, ra, t0
                  nop
                  c.subw       a4, a4
                  sd           s4, 140(s0)
                  mul          t0, s9, ra
                  sh           a4, -178(s0)
                  c.srli       a4, 28
                  lbu          a4, 62(s0)
                  c.slli       ra, 16
                  addiw        s9, t4, 517
                  srliw        a4, s4, 8
                  lhu          t0, 240(s0)
                  c.mv         t4, t4
                  sb           s4, -215(s0)
                  srli         ra, s4, 2
                  sltiu        s9, t0, -1966
                  lb           a4, -65(s0)
                  add          t0, ra, s9
                  c.andi       a4, 20
                  xor          t4, s4, s4
                  lhu          s4, -174(s0)
                  lbu          t0, -165(s0)
                  sb           t0, -157(s0) #end riscv_hazard_instr_stream_10
                  la           sp, region_1+1494 #start riscv_load_store_hazard_instr_stream_5
                  lb           s6, 89(sp)
                  sb           s1, 89(sp)
                  lb           s4, -253(sp)
                  sb           t1, -253(sp)
                  sb           t4, -253(sp)
                  sb           s6, 143(sp)
                  lb           a4, -61(sp)
                  lb           a2, 13(sp)
                  sb           t4, -11(sp)
                  lb           a7, -11(sp)
                  lbu          t6, -11(sp)
                  c.sub        a2, s1
                  lbu          gp, 75(sp)
                  lbu          a7, 75(sp)
                  sb           tp, -159(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           s0, region_0+404 #start riscv_load_store_hazard_instr_stream_9
                  lbu          gp, 2(s0)
                  sb           s9, -14(s0)
                  sb           s10, -15(s0)
                  lb           s9, -15(s0)
                  lb           s7, 14(s0)
                  lbu          t0, -15(s0)
                  sb           s1, 11(s0)
                  lb           s1, -3(s0)
                  div          t4, tp, s2
                  sb           a4, -3(s0)
                  sb           t1, 11(s0)
                  lbu          tp, 11(s0)
                  lb           s9, 13(s0)
                  lbu          tp, -15(s0)
                  sb           a0, -15(s0)
                  sb           a3, -9(s0)
                  sb           s2, -9(s0)
                  lbu          a2, -13(s0)
                  lw           tp, 12(s0)
                  lbu          s9, 12(s0)
                  lhu          s5, -16(s0) #end riscv_load_store_hazard_instr_stream_9
main_39:          jal          s4, 4f
0:                jal          ra, 10f
1:                c.j          2f
2:                jal          s0, 9f
3:                c.j          5f
4:                c.j          8f
5:                jal          ra, 6f
6:                c.j          11f
7:                jal          t1, 1b
8:                c.j          7b
9:                jal          t1, 0b
10:               c.j          3b
11:               sll          t3, zero, ra
                  addi         a0, zero, 3 #init loop 1 counter
                  sra          s8, t4, t0
                  rem          ra, s0, s10
                  addi         t4, zero, -18 #init loop 1 limit
                  c.lui        s4, 16
main_96_1_t:      xori         t3, t6, -1591
                  addi         a0, a0, -7 #update loop 1 counter
                  addi         s6, zero, 6 #init loop 0 counter
                  mulhu        a3, s7, tp
                  addi         a4, zero, -10 #init loop 0 limit
                  srliw        zero, s9, 18
main_96_0_t:      remu         tp, s5, a5
                  addi         s6, s6, -3 #update loop 0 counter
                  sraiw        s3, t6, 21
                  sraw         ra, a6, tp
                  bge          s6, a4, main_96_0_t #branch for loop 0
                  bne          a0, t4, main_96_1_t #branch for loop 1
                  mulh         s11, gp, t0
main_41:          jal          s4, 2f
0:                jal          t0, 11f
1:                jal          t1, 14f
2:                jal          ra, 17f
3:                c.j          16f
4:                c.j          8f
5:                jal          ra, 6f
6:                jal          ra, 18f
7:                c.j          5b
8:                c.j          15f
9:                c.j          7b
10:               jal          t1, 9b
11:               jal          ra, 10b
12:               c.j          3b
13:               c.j          1b
14:               c.j          4b
15:               jal          ra, 0b
16:               jal          a4, 13b
17:               c.j          12b
18:               c.mv         t0, t0
                  la           tp, amo_0+32 #start riscv_lr_sc_instr_stream_6
                  c.add        t0, a1
                  andi         s11, t1, 693
                  lr.d.aq       t1, (tp)
                  divu         a1, s1, s4
                  c.addiw      t3, -1
                  addi         s9, a2, 1600
                  slli         s1, a5, 4
                  sc.w          a6, a5, (tp) #end riscv_lr_sc_instr_stream_6
                  la           a0, region_1+632 #start load_store_instr_stream_1
                  sb           a6, 205(a0)
                  la           s1, region_0+1082 #start load_store_instr_stream_0
                  lbu          t0, -21(s1)
                  lbu          ra, -3(s1)
                  lb           tp, 157(a0)
                  sb           a3, -65(a0)
                  sb           t4, 126(a0)
                  lbu          zero, 16(s1)
                  lbu          gp, 35(a0)
                  sb           ra, -45(s1)
                  lhu          sp, -116(a0)
                  sw           t5, 26(s1)
                  lb           t6, 62(s1)
                  lb           a3, 199(a0) #end load_store_instr_stream_1
                  sb           gp, -11(s1) #end load_store_instr_stream_0
                  la           tp, amo_0+8 #start riscv_lr_sc_instr_stream_12
                  srliw        s4, t0, 12
                  c.and        a3, a4
                  sll          gp, s11, a2
                  c.addi4spn   a0, sp, 560
                  c.mv         s6, s1
                  lr.w          t3, (tp)
                  remuw        a1, s4, sp
                  c.nop
                  c.and        a3, s1
                  srl          a4, a5, a7
                  srai         s8, t1, 55
                  c.slli       a1, 3
                  slti         s11, t5, -1579
                  sc.d.rl       t3, s3, (tp) #end riscv_lr_sc_instr_stream_12
                  la           a7, amo_0+0 #start riscv_amo_instr_stream_5
                  la           s5, amo_0+40
                  la           s4, amo_0+48
                  la           sp, amo_0+24
                  amoadd.d.rl   a3, s0, (a7)
                  subw         s6, a4, s3
                  amominu.d     a5, s7, (sp)
                  amominu.w     t6, t1, (s4)
                  amoand.w      a2, a5, (s4)
                  amoxor.d.aq   a4, t3, (s5)
                  amoand.w.aq   a0, a5, (sp)
                  amoand.w.rl   s11, s5, (a7)
                  amomin.d.aq   a2, s4, (a7)
                  amoor.d       s8, a2, (s5)
                  amomaxu.w.rl  a1, s3, (s4) #end riscv_amo_instr_stream_5
                  la           t0, region_0+425 #start load_store_instr_stream_0
                  la           s7, region_0+1138 #start load_store_instr_stream_1
                  lb           s11, -12(s7)
                  sb           s11, 53(t0)
                  sb           a6, -58(t0)
                  sw           zero, -18(s7)
                  lh           a0, 19(t0)
                  lh           a2, -60(s7)
                  lb           t6, 43(s7)
                  ld           a6, 31(t0)
                  lbu          s6, 62(t0)
                  lb           s1, -43(t0)
                  sb           s0, -21(s7) #end load_store_instr_stream_1
                  lb           s0, -52(t0)
                  sb           s10, 38(t0) #end load_store_instr_stream_0
                  la           ra, region_0+872 #start riscv_load_store_rand_instr_stream_0
                  lbu          a7, -73(ra)
                  srliw        a7, s5, 21
                  c.addiw      s6, -1
                  divu         s11, s3, t2
                  srliw        a6, a3, 17
                  lui          tp, 386228
                  mul          s3, a4, ra
                  lhu          sp, -186(ra)
                  remuw        a2, a0, zero
                  div          zero, t1, s4
                  mulhu        t0, s1, s0
                  lb           t6, 102(ra)
                  sb           s5, 5(ra)
                  c.and        a4, s1
                  lh           a5, 70(ra)
                  sb           a4, 84(ra)
                  and          t3, sp, sp
                  c.add        t3, s4
                  mulhsu       t6, tp, s0
                  c.srli       a0, 29
                  lh           s7, -170(ra)
                  sw           t5, 64(ra)
                  sraw         s7, s5, s7
                  sb           s11, -183(ra)
                  lhu          s2, -10(ra)
                  mulh         sp, t2, s3
                  c.addiw      t3, 26
                  sraiw        s8, tp, 17
                  c.addw       a1, a0
                  c.addw       a0, a1
                  mulh         t6, a1, t5
                  remu         a6, s11, a0
                  sraw         t0, tp, s5
                  sub          t3, a3, a3
                  lbu          gp, -69(ra)
                  sb           a6, -1(ra)
                  sb           ra, 26(ra)
                  remw         a2, s10, s3
                  sb           t5, 27(ra)
                  srlw         s7, s11, a0
                  lh           s8, -20(ra)
                  lb           a0, 49(ra) #end riscv_load_store_rand_instr_stream_0
                  addi         a0, zero, -4 #init loop 0 counter
                  xori         a4, t5, 814
                  remw         a4, a5, s1
                  c.srli       a1, 4
                  sll          a6, s9, zero
                  addi         zero, zero, 0 #init loop 0 limit
                  remw         s5, s11, a6
main_101_0_t:     remw         sp, a0, s3
                  c.or         a3, a0
                  addi         a0, a0, 4 #update loop 0 counter
                  c.addi16sp   sp, -16
                  c.nop
                  nop
                  sraiw        s2, t4, 18
                  c.bnez       a0, main_101_0_t #branch for loop 0
                  addw         s7, a0, s1
                  la           s5, region_1+649 #start riscv_load_store_rand_instr_stream_13
                  add          gp, tp, s8
                  auipc        s11, 662128
                  rem          a2, a2, a3
                  divuw        a4, s5, s10
                  sb           s6, -94(s5)
                  remw         a1, s4, s6
                  c.addiw      a7, -1
                  sltiu        s3, ra, -1346
                  sra          s7, a1, s2
                  sb           a7, 150(s5)
                  lbu          s7, -194(s5)
                  sh           s10, -227(s5)
                  and          a5, t3, a3
                  auipc        a5, 238923
                  divuw        t1, s11, t4
                  divu         t1, s8, a5
                  divw         a2, t1, t2
                  sb           s2, -26(s5)
                  mul          t4, t5, a5
                  lb           t1, 160(s5)
                  lbu          sp, -182(s5)
                  lhu          t3, -137(s5)
                  sraw         a3, t4, a3
                  addiw        s2, s8, 513
                  divu         s8, a0, s7
                  lb           sp, 157(s5)
                  lb           a0, 63(s5)
                  c.addi16sp   sp, 224
                  sh           a2, -183(s5) #end riscv_load_store_rand_instr_stream_13
                  la           s9, region_1+1458 #start load_store_instr_stream_0
                  la           s4, region_1+4 #start load_store_instr_stream_1
                  la           s5, region_1+318 #start load_store_instr_stream_3
                  lbu          s8, -224(s5)
                  lb           a6, 53(s9)
                  la           gp, region_1+1164 #start load_store_instr_stream_2
                  sb           t6, -26(s9)
                  sb           t5, -736(gp)
                  lb           a3, 40(s5)
                  lh           a1, 22(s4)
                  lbu          s2, 60(s5)
                  sb           sp, -201(s9)
                  lbu          ra, 199(s9)
                  sh           a2, 58(s4)
                  lh           s3, -366(gp)
                  ld           s6, -34(s9)
                  lbu          t0, -12(s9)
                  lb           a4, 6(s4)
                  sh           s6, 128(s9)
                  sh           s1, 222(gp)
                  lb           a5, 481(s5)
                  lb           zero, 45(s4)
                  lbu          t3, -167(s5)
                  sw           a5, -476(gp)
                  lbu          zero, 937(s5)
                  sw           a0, 0(s4) #end load_store_instr_stream_1
                  sb           tp, 647(s5)
                  lhu          a3, -892(gp) #end load_store_instr_stream_2
                  sb           sp, -37(s9)
                  lb           s1, 424(s5) #end load_store_instr_stream_3
                  sb           ra, -165(s9) #end load_store_instr_stream_0
                  la           gp, region_1+622 #start load_store_instr_stream_0
                  la           a3, region_0+610 #start load_store_instr_stream_1
                  lbu          a1, 73(a3)
                  lb           tp, -63(gp)
                  sb           a4, -12(gp)
                  lbu          t4, -137(a3)
                  sb           a0, -38(gp)
                  lb           s5, 21(gp)
                  lb           a4, 5(gp)
                  lb           s9, 33(gp)
                  lb           t3, 209(a3)
                  sw           s6, -238(a3)
                  lb           t3, 27(a3) #end load_store_instr_stream_1
                  lb           t3, -35(gp)
                  lb           s9, 56(gp) #end load_store_instr_stream_0
                  la           tp, region_0+1935 #start riscv_hazard_instr_stream_6
                  lb           a7, 48(tp)
                  sb           a2, -34(tp)
                  mulw         a3, a2, a7
                  sraw         a7, a2, s7
                  c.srli       a2, 18
                  nop
                  lbu          s7, -56(tp)
                  lh           a7, -7(tp)
                  c.sub        a1, a2
                  c.li         s7, -1
                  sh           a2, -19(tp)
                  slli         a2, a3, 25
                  addi         a7, a3, 410
                  mulw         s3, a1, a1
                  lbu          s3, 32(tp)
                  lbu          s7, -28(tp)
                  lb           s7, 43(tp)
                  sb           a2, 0(tp)
                  lhu          a7, -53(tp)
                  c.addw       a1, a1
                  mulw         a7, a7, a2
                  lb           s7, -62(tp)
                  lhu          s7, 3(tp)
                  lb           a3, 48(tp)
                  divu         a2, a7, a7
                  slli         a7, a2, 43
                  lw           a7, -15(tp)
                  c.nop
                  lhu          a3, -31(tp)
                  lbu          a1, -61(tp)
                  lbu          a3, 24(tp)
                  lh           a7, -33(tp)
                  sh           a2, 15(tp)
                  lb           a1, -40(tp)
                  c.lui        a3, 28
                  lwu          a1, -23(tp)
                  nop
                  lbu          s7, -12(tp)
                  lbu          s3, 10(tp) #end riscv_hazard_instr_stream_6
                  la           tp, region_0+9 #start load_store_instr_stream_0
                  sb           t3, 14(tp)
                  lw           s7, -5(tp)
                  la           sp, region_1+23 #start load_store_instr_stream_1
                  lbu          a5, 6(sp)
                  sh           a5, 3(tp)
                  sh           a0, 13(sp)
                  sb           t0, -2(tp)
                  sw           a3, 3(tp)
                  lb           a2, 8(sp)
                  lb           s7, 2(tp)
                  sb           sp, -14(sp)
                  sb           t0, 2(tp)
                  sb           a7, -2(sp) #end load_store_instr_stream_1
                  lbu          t6, 2(tp)
                  lbu          t3, 2(tp) #end load_store_instr_stream_0
                  la           s2, region_0+1338 #start load_store_instr_stream_2
                  la           gp, region_0+471 #start load_store_instr_stream_3
                  sw           t5, 5(gp)
                  la           s7, region_0+805 #start load_store_instr_stream_0
                  lbu          t3, 7(s2)
                  lbu          a6, 11(s2)
                  lb           t1, -5(s2)
                  lbu          s1, -14(gp)
                  lb           a4, 15(s2)
                  sb           s8, -14(gp)
                  sb           a2, 8(s7)
                  la           s3, region_0+975 #start load_store_instr_stream_1
                  sd           s9, 11(s7)
                  lb           a7, -4(gp)
                  sb           a3, -8(s7)
                  lh           s11, 1(gp)
                  lb           a3, -3(gp)
                  lb           zero, 14(s3)
                  lb           s6, 12(gp)
                  sh           a4, 2(s2)
                  lbu          a2, 10(s2)
                  sb           s11, 3(s7)
                  lh           s5, 6(s2)
                  sb           a0, -5(s3)
                  sb           t4, -5(s3)
                  sd           s6, 11(s7)
                  lbu          a0, 14(s7)
                  lw           s0, -2(s2)
                  sh           a0, 11(gp)
                  lb           t0, 2(s7)
                  lb           s8, 4(gp)
                  lb           a6, -10(s7)
                  sb           s8, -11(s3)
                  lb           ra, 5(s7)
                  sb           t6, -15(s2) #end load_store_instr_stream_2
                  sb           a6, 1(s3) #end load_store_instr_stream_1
                  lbu          a7, -2(gp) #end load_store_instr_stream_3
                  lbu          tp, 6(s7) #end load_store_instr_stream_0
                  la           a0, region_1+1487 #start riscv_load_store_hazard_instr_stream_15
                  lbu          sp, -3(a0)
                  lh           s5, -3(a0)
                  lw           s3, -3(a0)
                  sw           zero, -3(a0)
                  lh           zero, -3(a0)
                  lh           gp, -3(a0)
                  sb           a7, -3(a0)
                  lbu          t4, -3(a0)
                  sb           sp, -3(a0)
                  ori          s3, a1, 1511
                  srl          s7, s5, s0
                  lw           s9, -3(a0)
                  lw           t6, -3(a0)
                  remuw        s3, t4, s2
                  sw           s7, -3(a0)
                  lh           s7, -3(a0)
                  sb           ra, -3(a0)
                  lw           t6, -3(a0)
                  lw           t4, -3(a0)
                  sh           s8, -3(a0)
                  lhu          s0, -3(a0) #end riscv_load_store_hazard_instr_stream_15
main_40:          jal          s4, 8f
0:                c.j          23f
1:                jal          ra, 10f
2:                jal          ra, 1b
3:                c.j          2b
4:                c.j          12f
5:                c.j          9f
6:                c.j          16f
7:                c.j          18f
8:                jal          ra, 22f
9:                jal          ra, 20f
10:               jal          ra, 7b
11:               jal          ra, 0b
12:               jal          sp, 6b
13:               jal          ra, 5b
14:               c.j          21f
15:               c.j          3b
16:               c.j          14b
17:               c.j          19f
18:               c.j          17b
19:               jal          ra, 11b
20:               jal          ra, 15b
21:               c.j          13b
22:               jal          ra, 4b
23:               c.mv         gp, a7
                  la           a2, region_1+44 #start load_store_instr_stream_1
                  la           s0, region_1+714 #start load_store_instr_stream_0
                  sh           a2, 252(s0)
                  sb           s6, -26(a2)
                  lbu          s5, 477(s0)
                  lhu          a0, -2(a2)
                  lb           s9, 61(a2)
                  lb           s4, -671(s0)
                  sb           a3, 9(a2)
                  sb           zero, 46(a2)
                  lh           s1, -14(a2)
                  lbu          zero, 472(s0)
                  lbu          a7, 46(a2)
                  lb           a3, 13(a2) #end load_store_instr_stream_1
                  sh           s4, 810(s0) #end load_store_instr_stream_0
                  la           s7, region_0+1195 #start riscv_hazard_instr_stream_18
                  lbu          s8, -16(s7)
                  lb           zero, 17(s7)
                  ld           s11, -43(s7)
                  lbu          a5, -37(s7)
                  mulw         s8, s8, zero
                  sltu         s11, a5, a5
                  sb           sp, -11(s7)
                  auipc        s0, 556001
                  c.or         s0, s0
                  sd           zero, 37(s7)
                  lb           zero, 4(s7)
                  sb           a5, 47(s7)
                  lh           s0, -41(s7)
                  c.subw       s0, a5
                  remw         sp, zero, zero
                  lb           s0, -7(s7)
                  lb           zero, -61(s7)
                  sw           zero, 9(s7)
                  sb           zero, 3(s7)
                  remuw        zero, s8, s11
                  sw           s11, -31(s7)
                  sltu         s8, sp, s8
                  slti         s8, a5, -288
                  xor          a5, sp, a5
                  nop
                  c.and        s0, s0
                  sb           s8, -32(s7)
                  c.lui        a5, 24
                  lbu          sp, 8(s7)
                  srai         sp, s8, 58
                  sub          s8, sp, s0
                  mulh         sp, s0, s8
                  divu         a5, sp, a5
                  lh           s8, 15(s7)
                  sub          s11, s0, sp
                  and          s0, s0, sp
                  divw         s0, s11, s11
                  sd           zero, -27(s7)
                  lb           sp, -30(s7)
                  andi         s11, s8, -268
                  remw         sp, s8, a5
                  c.andi       a5, 4
                  addi         zero, s0, -1025
                  lb           sp, 50(s7)
                  srl          s0, s11, zero
                  addiw        zero, s8, 541
                  c.xor        s0, a5
                  c.xor        a5, s0
                  c.slli       a5, 6
                  sllw         s8, s0, s0
                  sb           s0, -50(s7) #end riscv_hazard_instr_stream_18
                  la           t6, region_0+1468 #start riscv_load_store_rand_instr_stream_8
                  sb           s0, -697(t6)
                  lb           t0, -914(t6)
                  sb           t3, 125(t6)
                  c.slli       s1, 13
                  slliw        s3, a5, 4
                  c.sub        a2, a5
                  lbu          s3, 397(t6)
                  lbu          gp, 471(t6)
                  remu         s0, t4, t5
                  c.srli       a3, 10
                  sll          a7, t1, s1
                  add          sp, t5, t0
                  slliw        s2, a4, 9
                  mulw         ra, s9, s6
                  mul          s11, s7, s3
                  lh           a4, 330(t6)
                  lh           t3, -682(t6)
                  add          a7, s0, s1
                  c.or         s1, a2
                  ori          s0, t5, -584
                  slliw        gp, t2, 12
                  lh           zero, -440(t6)
                  lhu          a5, -192(t6)
                  lbu          ra, 223(t6)
                  sd           gp, -348(t6)
                  c.lui        a6, 17
                  lbu          t3, -1057(t6) #end riscv_load_store_rand_instr_stream_8
                  la           s3, region_1+734 #start load_store_instr_stream_1
                  la           a1, region_0+1617 #start load_store_instr_stream_0
                  lhu          t4, -1109(a1)
                  lb           a0, 465(s3)
                  lb           t3, -916(a1)
                  lbu          tp, 1026(s3)
                  lbu          s4, -515(s3)
                  lb           t0, -1058(a1)
                  sh           s8, 874(s3)
                  lw           t6, -670(s3)
                  sb           t5, -966(a1)
                  sw           t5, -634(s3)
                  lw           a7, 614(s3)
                  lb           s11, -1282(a1)
                  sh           s5, -1099(a1)
                  sb           s1, 106(a1)
                  lhu          s8, -51(a1)
                  lbu          a0, 669(s3) #end load_store_instr_stream_1
                  sb           t1, -133(a1) #end load_store_instr_stream_0
                  la           s6, region_1+1878 #start load_store_instr_stream_1
                  lbu          t1, 45(s6)
                  la           a6, region_0+561 #start load_store_instr_stream_0
                  lh           s5, 15(a6)
                  lbu          s7, -12(a6)
                  sb           a6, -12(a6)
                  sb           s8, 9(s6)
                  sb           t5, -32(s6)
                  lbu          t1, -4(a6)
                  lb           a4, -4(a6)
                  lh           ra, -13(a6)
                  lbu          sp, 13(a6)
                  lbu          s8, -184(s6)
                  lb           a2, -12(a6)
                  lw           s3, -138(s6) #end load_store_instr_stream_1
                  sb           s5, 10(a6)
                  sb           t6, 2(a6) #end load_store_instr_stream_0
                  la           s11, region_0+876 #start load_store_instr_stream_0
                  la           s7, region_1+1237 #start load_store_instr_stream_1
                  lbu          a7, 14(s11)
                  lw           s1, -1(s7)
                  lbu          a0, 4(s7)
                  lh           a5, 18(s11)
                  lb           s3, 6(s7)
                  lbu          s6, -1(s7)
                  lhu          s9, 9(s7)
                  lbu          tp, 57(s11)
                  lh           s8, 15(s7)
                  sh           s10, -8(s11)
                  lb           a7, -10(s7)
                  lbu          a0, -2(s7) #end load_store_instr_stream_1
                  sb           t2, 59(s11) #end load_store_instr_stream_0
                  la           s6, amo_0+24 #start riscv_amo_instr_stream_9
                  amomax.d.aq   a4, t4, (s6) #end riscv_amo_instr_stream_9
                  la           a7, region_0+279 #start riscv_load_store_rand_instr_stream_7
                  srlw         ra, a1, s8
                  lb           s3, -16(a7)
                  srlw         s3, t2, a4
                  c.lui        t6, 13
                  lb           a5, -14(a7)
                  lbu          tp, 10(a7)
                  lb           s7, 10(a7)
                  lb           s11, -14(a7)
                  lh           a4, -5(a7)
                  c.sub        s0, a1
                  slliw        s3, a3, 0
                  lwu          gp, -7(a7)
                  lh           zero, 15(a7)
                  lui          tp, 456892
                  sb           sp, -8(a7)
                  lb           a2, 0(a7)
                  divuw        s0, a7, gp
                  mulhsu       s2, t1, t4
                  sh           a2, -1(a7)
                  lwu          sp, 1(a7)
                  lbu          t3, -1(a7)
                  mulw         s11, t0, t0
                  andi         t1, s1, -1327
                  mulhu        s5, s3, sp
                  mulhsu       s7, s0, t5
                  lb           tp, -8(a7)
                  lb           s5, 14(a7)
                  lbu          sp, -16(a7) #end riscv_load_store_rand_instr_stream_7
                  addi         s8, zero, 9 #init loop 1 counter
                  c.sub        a4, a0
                  slti         t3, tp, -1664
                  nop
                  addi         s7, zero, 6 #init loop 1 limit
main_93_1_t:      auipc        a0, 627835
                  c.slli       s4, 1
                  c.nop
                  addi         s8, s8, -4 #update loop 1 counter
                  c.addiw      a0, 8
                  and          s0, a7, a7
                  sraw         s11, s1, s10
                  mulhsu       t4, a3, s2
                  addi         a5, zero, 6 #init loop 0 counter
                  rem          ra, t3, s8
                  sltiu        a1, s9, -1192
                  srai         s0, a3, 0
                  addi         zero, zero, 0 #init loop 0 limit
                  auipc        t6, 358373
                  mulh         sp, tp, t2
                  sll          a3, zero, s8
                  addw         s3, t1, zero
                  andi         t1, a5, 1479
                  c.nop
main_93_0_t:      xor          s3, t0, s5
                  c.srli       s1, 20
                  addi         a5, a5, -6 #update loop 0 counter
                  c.bnez       a5, main_93_0_t #branch for loop 0
                  c.li         a0, 14
                  bgeu         s8, s7, main_93_1_t #branch for loop 1
                  slliw        a2, a7, 24
main_43:          jal          s4, 17f
0:                c.j          10f
1:                c.j          7f
2:                c.j          13f
3:                c.j          8f
4:                c.j          19f
5:                jal          s5, 16f
6:                c.j          18f
7:                c.j          2b
8:                jal          ra, 15f
9:                jal          s6, 12f
10:               c.j          4b
11:               c.j          14f
12:               jal          a7, 6b
13:               c.j          11b
14:               jal          t1, 5b
15:               jal          t1, 0b
16:               jal          s2, 3b
17:               jal          a3, 9b
18:               jal          ra, 1b
19:               srl          s5, t0, a4
                  la           s3, region_0+1627 #start load_store_instr_stream_1
                  la           s8, region_0+1622 #start load_store_instr_stream_0
                  lhu          s0, -154(s8)
                  lb           ra, -71(s8)
                  sb           a5, 10(s3)
                  lbu          a1, 9(s3)
                  lbu          s7, -105(s8)
                  lb           a2, 15(s3)
                  lbu          tp, -68(s8)
                  lhu          zero, 13(s3)
                  lbu          t1, -1(s3)
                  sh           s5, 232(s8)
                  sb           a5, -13(s3)
                  sb           s1, -1(s3)
                  sb           t4, 215(s8)
                  lb           s7, 5(s3)
                  lbu          t0, -4(s3)
                  sh           s5, 1(s3) #end load_store_instr_stream_1
                  lhu          a6, -154(s8) #end load_store_instr_stream_0
                  la           tp, amo_0+8 #start riscv_amo_instr_stream_2
                  la           a5, amo_0+8
                  amominu.w.rl  a7, t2, (a5)
                  divw         s0, s4, t4
                  and          s4, s8, t0
                  amominu.d.aq  s0, zero, (tp) #end riscv_amo_instr_stream_2
                  la           s6, amo_0+48 #start riscv_lr_sc_instr_stream_8
                  lr.d.rl       s9, (s6)
                  sc.w.aq       t1, s0, (s6) #end riscv_lr_sc_instr_stream_8
                  la           a7, region_0+1353 #start load_store_instr_stream_1
                  lbu          a3, 297(a7)
                  la           s7, region_1+1858 #start load_store_instr_stream_0
                  lhu          tp, -4(s7)
                  lb           t0, -13(s7)
                  lbu          t0, -748(a7)
                  lhu          t6, 16(s7)
                  lh           s9, -661(a7)
                  lbu          s1, 308(a7)
                  lw           a1, -6(s7)
                  lbu          a3, -594(a7)
                  lbu          sp, 8(s7)
                  lb           s0, -692(a7) #end load_store_instr_stream_1
                  sw           a2, -6(s7)
                  lbu          a2, -13(s7) #end load_store_instr_stream_0
                  addi         tp, zero, 8 #init loop 0 counter
                  c.lui        a5, 8
                  sll          s4, a2, t5
                  c.li         s1, -1
                  addi         t6, zero, 4 #init loop 0 limit
main_94_0_t:      addw         t0, a0, t6
                  div          s8, s11, a7
                  c.srli       a3, 7
                  c.or         a5, a5
                  addi         tp, tp, -4 #update loop 0 counter
                  div          zero, zero, ra
                  sltiu        a0, a3, -1328
                  rem          zero, a0, s10
                  srai         sp, sp, 47
                  slt          s0, s9, t1
                  div          s7, a7, s8
                  slt          a7, t4, t2
                  c.mv         sp, s8
                  ori          s5, a6, -163
                  mulhsu       sp, a7, a7
                  subw         a2, s9, sp
                  mulhsu       a0, a3, s4
                  addi         t1, t3, 1471
                  c.xor        a4, a3
                  slt          s4, zero, a4
                  c.xor        a1, s1
                  ori          s1, a2, 484
                  beq          tp, t6, main_94_0_t #branch for loop 0
                  addw         t1, a2, s10
                  la           s9, region_0+1371 #start load_store_instr_stream_0
                  la           s6, region_0+1863 #start load_store_instr_stream_1
                  sb           s1, -24(s9)
                  lb           sp, -15(s6)
                  sw           t2, 41(s6)
                  sb           s0, -5(s6)
                  sb           zero, 2(s6)
                  lbu          s3, -44(s6)
                  lh           t4, -25(s9)
                  lw           gp, 17(s6)
                  lbu          t1, -35(s9)
                  lb           s5, -36(s9)
                  lh           a6, -59(s6) #end load_store_instr_stream_1
                  sb           a4, -30(s9) #end load_store_instr_stream_0
                  la           s11, region_1+1823 #start riscv_load_store_hazard_instr_stream_0
                  lb           s5, 5(s11)
                  lw           s1, 5(s11)
                  sb           a5, 8(s11)
                  sb           gp, 14(s11)
                  lb           s9, 14(s11)
                  sltu         sp, s0, s9
                  lb           s4, 14(s11)
                  c.andi       a1, 15
                  lbu          a4, 14(s11)
                  lui          a7, 981785
                  lbu          a3, 14(s11)
                  c.subw       a1, a0
                  sb           s8, 14(s11)
                  lbu          t1, -2(s11)
                  lbu          zero, -2(s11)
                  sb           t6, -2(s11)
                  sb           a7, -2(s11)
                  lbu          t1, -2(s11)
                  lb           tp, -2(s11) #end riscv_load_store_hazard_instr_stream_0
main_47:          jal          s4, 3f
0:                jal          ra, 4f
1:                jal          ra, 24f
2:                c.j          14f
3:                c.j          6f
4:                c.j          21f
5:                jal          a6, 22f
6:                c.j          11f
7:                c.j          13f
8:                c.j          2b
9:                c.j          23f
10:               jal          ra, 26f
11:               jal          t1, 5b
12:               jal          s5, 16f
13:               jal          ra, 19f
14:               c.j          12b
15:               jal          ra, 18f
16:               jal          ra, 1b
17:               jal          ra, 0b
18:               c.j          27f
19:               c.j          25f
20:               c.j          10b
21:               jal          gp, 8b
22:               c.j          9b
23:               jal          t1, 7b
24:               jal          ra, 20b
25:               c.j          17b
26:               jal          ra, 15b
27:               mulhu        t0, a3, s11
                  la           t0, region_1+284 #start load_store_instr_stream_1
                  lb           s9, -62(t0)
                  la           s6, region_0+783 #start load_store_instr_stream_0
                  sd           s2, -87(s6)
                  sb           a6, 59(t0)
                  sb           s9, 132(s6)
                  lhu          a1, -18(t0)
                  lh           s3, -16(t0)
                  lbu          s8, 226(s6)
                  sb           t4, -42(t0)
                  sb           a5, 1(t0)
                  sh           zero, -147(s6)
                  lb           a0, 58(t0)
                  lbu          a1, 240(s6)
                  lb           a4, 3(t0)
                  sb           a0, -98(s6)
                  lbu          a4, 4(t0) #end load_store_instr_stream_1
                  lb           s9, 48(s6)
                  sb           ra, -195(s6)
                  lb           tp, -186(s6) #end load_store_instr_stream_0
                  la           t1, region_0+1583 #start riscv_hazard_instr_stream_17
                  lb           a6, 216(t1)
                  lbu          a1, 44(t1)
                  sb           s0, -156(t1)
                  lb           sp, -136(t1)
                  subw         s0, a6, a6
                  lb           a1, -198(t1)
                  rem          s0, s0, s0
                  lh           sp, -17(t1)
                  lbu          s0, -76(t1)
                  c.nop
                  rem          a3, a3, a2
                  remuw        s0, a3, a3
                  sb           sp, 178(t1)
                  div          a1, a3, a1
                  sb           sp, 26(t1)
                  lb           a6, 140(t1)
                  mulhsu       a1, sp, a1
                  sb           a2, -105(t1)
                  lbu          s0, 222(t1)
                  sb           a2, -242(t1)
                  srlw         s0, sp, a6
                  slt          s0, a2, sp
                  sb           a6, -182(t1)
                  sb           a6, -193(t1)
                  c.lui        a2, 24
                  c.addw       a2, s0
                  c.lui        a3, 5
                  lbu          a1, 116(t1)
                  lbu          a1, -216(t1)
                  lbu          a3, -136(t1)
                  sb           s0, -56(t1)
                  lbu          a1, -38(t1)
                  sb           a1, 208(t1)
                  lb           s0, 60(t1)
                  sb           a2, -104(t1)
                  sb           sp, 207(t1) #end riscv_hazard_instr_stream_17
                  la           s7, region_1+1973 #start load_store_instr_stream_1
                  la           s1, region_0+1997 #start load_store_instr_stream_0
                  lwu          gp, -29(s7)
                  sb           a7, 25(s7)
                  lb           a5, -3(s7)
                  lb           s3, -46(s7)
                  lbu          s3, -16(s7)
                  lhu          a0, 7(s7)
                  lbu          tp, -4(s1)
                  lwu          s5, -5(s1)
                  sb           t3, 2(s1)
                  lwu          a2, -13(s7)
                  sb           ra, -10(s1)
                  lbu          t1, 18(s7)
                  lbu          tp, -4(s1)
                  sh           s2, 9(s7) #end load_store_instr_stream_1
                  lbu          ra, 1(s1)
                  sb           ra, -8(s1)
                  sb           s10, -9(s1) #end load_store_instr_stream_0
                  la           a0, region_0+1373 #start riscv_load_store_rand_instr_stream_1
                  lb           t0, -54(a0)
                  sb           s9, 41(a0)
                  sb           s3, -15(a0)
                  c.addi16sp   sp, 368
                  lbu          sp, -21(a0)
                  lbu          zero, 33(a0)
                  mul          sp, gp, a3
                  add          sp, a2, s6
                  lh           s5, 43(a0)
                  sb           t4, -59(a0)
                  lbu          s1, -12(a0)
                  sll          s1, a1, sp
                  c.andi       s1, -1
                  div          t6, s0, t6
                  lb           t0, 16(a0)
                  lb           t1, 22(a0)
                  addi         a7, s8, -1072
                  sub          s6, s6, tp
                  sb           a2, 23(a0)
                  sb           s3, -52(a0)
                  lhu          s11, -47(a0)
                  lb           tp, 18(a0)
                  lb           sp, 46(a0)
                  c.addi4spn   a3, sp, 704
                  addw         a7, a4, a7
                  c.slli       t4, 1
                  lbu          ra, -21(a0)
                  sraw         zero, sp, s8
                  addw         t0, gp, s9
                  lh           s5, -49(a0)
                  c.xor        s1, s0
                  sltu         s11, s3, a2
                  lb           s6, -50(a0)
                  sra          t6, a4, s2
                  lbu          a6, 11(a0)
                  sb           a5, 17(a0)
                  lhu          s5, 51(a0)
                  lbu          ra, -36(a0)
                  c.and        a2, a2
                  c.subw       a4, a0
                  or           tp, t3, sp
                  add          s5, t5, s3
                  c.andi       a5, 0
                  lb           a2, 21(a0)
                  sh           s2, 15(a0)
                  divu         t0, s2, a6
                  lbu          a2, 12(a0) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+518 #start riscv_hazard_instr_stream_2
                  srai         s1, s7, 19
                  lbu          a3, -15(sp)
                  sw           s6, 2(sp)
                  lbu          s6, -3(sp)
                  lbu          a3, 3(sp)
                  lbu          s6, 3(sp)
                  mul          s6, t6, s7
                  lh           a3, -12(sp)
                  lhu          a3, 0(sp)
                  lb           s1, 16(sp)
                  c.and        s1, s1
                  sw           s7, 6(sp)
                  sll          a3, s8, s7
                  divu         s6, s6, s7
                  lb           s8, 7(sp)
                  mulw         a3, s8, s1
                  c.addw       s1, s1
                  remuw        t6, s6, a3
                  lb           a3, -8(sp)
                  sraiw        s8, t6, 9
                  c.addiw      t6, 15
                  sub          a3, a3, s6
                  nop
                  sb           a3, 3(sp)
                  lb           t6, -16(sp)
                  and          s1, t6, s7
                  lh           a3, 6(sp)
                  lh           s6, 10(sp)
                  mul          a3, s8, a3
                  sb           s6, 5(sp)
                  addw         a3, s1, t6
                  lhu          s1, 6(sp)
                  lb           s8, -3(sp)
                  sb           s1, -9(sp)
                  sraw         t6, s1, s1
                  sb           s1, 13(sp)
                  slti         s8, t6, -401
                  c.xor        s1, a3
                  lb           t6, -15(sp)
                  sb           t6, 7(sp)
                  sb           s8, -1(sp)
                  sh           s8, -2(sp)
                  c.subw       a3, a3
                  sw           a3, 6(sp) #end riscv_hazard_instr_stream_2
                  la           sp, region_0+1237 #start riscv_load_store_rand_instr_stream_11
                  c.nop
                  slti         s6, a6, -1672
                  srai         s8, s2, 18
                  c.li         s7, -1
                  sb           a1, -6(sp)
                  lh           a1, 1(sp)
                  c.addi       s3, 3
                  lb           s11, -15(sp)
                  lbu          a0, 6(sp)
                  mulh         t1, t5, t1
                  lhu          t6, 13(sp)
                  sb           s3, 9(sp)
                  lbu          s4, 12(sp)
                  c.and        a0, a3
                  lbu          t1, 4(sp)
                  addiw        s4, t0, 1588
                  c.slli       a2, 12
                  rem          a6, s6, a4
                  c.addw       s1, s0
                  remu         s9, t6, s0
                  mul          a6, t3, t0
                  c.mv         s0, t1
                  lb           s0, -14(sp)
                  lb           zero, -8(sp)
                  sb           t2, -12(sp)
                  lhu          s3, -15(sp) #end riscv_load_store_rand_instr_stream_11
                  addi         a0, zero, 9 #init loop 0 counter
                  addi         a2, zero, -6 #init loop 0 limit
main_99_0_t:      addw         s2, tp, t5
                  mul          ra, s6, a6
                  sltiu        tp, s6, 1623
                  addi         a0, a0, -5 #update loop 0 counter
                  xor          s0, zero, zero
                  bge          a0, a2, main_99_0_t #branch for loop 0
                  divw         t6, s3, zero
                  la           a6, region_1+1830 #start riscv_load_store_rand_instr_stream_9
                  lw           s5, -1430(a6)
                  lbu          s9, -1025(a6)
                  lbu          t0, -163(a6)
                  sb           t4, -975(a6)
                  lb           a5, -1673(a6)
                  sh           t2, -1644(a6)
                  lb           s1, -871(a6)
                  sb           t2, -1512(a6)
                  lb           s4, -1088(a6)
                  addi         sp, t4, -962
                  sb           zero, -1310(a6)
                  slliw        s7, s10, 2
                  div          t1, a3, tp
                  sh           a4, 74(a6)
                  slliw        a3, s1, 25
                  lhu          t3, -484(a6)
                  sb           a1, -1081(a6)
                  lb           gp, -1083(a6)
                  lb           tp, -1529(a6)
                  lbu          s7, -1797(a6)
                  sb           sp, -1767(a6)
                  divu         tp, s6, s5
                  sh           ra, -614(a6)
                  c.andi       a5, -1
                  lb           a5, -1685(a6)
                  sb           s11, -801(a6)
                  lb           t3, -177(a6)
                  lhu          a7, -1290(a6)
                  sll          a2, s8, t0
                  lb           s6, -72(a6)
                  srliw        t4, zero, 29
                  lbu          a5, -1222(a6)
                  sh           s8, -1116(a6)
                  sb           a1, -1157(a6)
                  sb           t4, -1138(a6)
                  lwu          s1, -238(a6)
                  slti         ra, s2, 2040
                  divw         gp, s6, t5
                  slliw        a0, s1, 11
                  sb           a7, -1396(a6)
                  c.nop
                  nop
                  add          a0, s7, a3
                  sh           a4, -1644(a6) #end riscv_load_store_rand_instr_stream_9
                  la           a1, region_1+1991 #start load_store_instr_stream_4
                  la           t3, region_1+10 #start load_store_instr_stream_3
                  la           a0, region_1+1368 #start load_store_instr_stream_0
                  la           s2, region_1+1829 #start load_store_instr_stream_1
                  ld           t6, 152(a0)
                  lb           s5, 6(s2)
                  sb           s3, -14(s2)
                  lb           sp, -10(s2)
                  lb           tp, 8(s2)
                  la           s7, region_1+872 #start load_store_instr_stream_2
                  lb           sp, -1(s7)
                  sb           s3, -55(a1)
                  sw           s11, 36(s7)
                  sh           t1, 76(a0)
                  lb           s9, -17(a1)
                  lh           a5, -206(a0)
                  lbu          s9, -29(a1)
                  sh           s2, 50(t3)
                  sb           a3, 11(s7)
                  lb           t6, 199(t3)
                  sb           s0, -16(s2)
                  lwu          a5, -80(a0)
                  lbu          t4, 34(s7)
                  sb           a0, -29(a1)
                  lbu          s0, 6(s2)
                  lw           s8, 78(t3)
                  sb           t4, 47(t3)
                  lb           ra, -47(s7)
                  sh           s2, 132(t3)
                  sb           a5, -241(a0)
                  sb           t4, 7(s2)
                  lwu          s4, 142(t3)
                  lbu          gp, -30(a1)
                  lw           a3, 60(s7)
                  lb           a6, 215(t3)
                  lbu          zero, -4(s2)
                  sb           t2, -28(a1)
                  sb           a1, 225(a0)
                  lbu          s5, 61(a0)
                  lb           s8, 16(s2)
                  sh           a6, 36(a0)
                  lb           zero, -7(s2) #end load_store_instr_stream_1
                  lhu          s11, -17(a1) #end load_store_instr_stream_4
                  sb           gp, -21(s7)
                  lb           t6, -63(s7) #end load_store_instr_stream_2
                  sb           t0, 180(t3) #end load_store_instr_stream_3
                  lb           s11, -16(a0) #end load_store_instr_stream_0
                  addi         s2, zero, 6 #init loop 1 counter
                  c.addi4spn   s1, sp, 128
                  sltu         a3, a6, s1
                  srlw         ra, t4, a2
                  addi         a5, zero, 18 #init loop 1 limit
main_103_1_t:     c.or         s1, a0
                  c.addi4spn   s1, sp, 832
                  sraiw        t3, a3, 1
                  slt          t1, a6, t0
                  addi         s2, s2, 4 #update loop 1 counter
                  addi         t6, zero, -9 #init loop 0 counter
                  mul          s3, s1, s5
                  remu         s6, ra, s0
                  addi         a1, zero, 5 #init loop 0 limit
                  sll          s9, tp, s3
main_103_0_t:     or           s0, s11, a4
                  remw         s11, s8, a1
                  c.and        a2, a4
                  addiw        s9, a3, 346
                  addi         t6, t6, 6 #update loop 0 counter
                  c.lui        t4, 18
                  sraw         s11, s3, s5
                  divuw        s1, s4, s7
                  blt          t6, a1, main_103_0_t #branch for loop 0
                  sltu         a0, s6, a5
                  c.srli       a2, 17
                  c.addi16sp   sp, 400
                  sltu         s8, s1, s0
                  slli         s1, s0, 43
                  sll          a2, s1, s2
                  beq          s2, a5, main_103_1_t #branch for loop 1
                  addi         a0, t2, 409
                  la           s9, region_1+889 #start riscv_load_store_rand_instr_stream_14
                  nop
                  xor          s1, a7, t4
                  addiw        s5, t5, -1912
                  ld           t3, 111(s9)
                  c.addi16sp   sp, 400
                  lb           s6, 114(s9)
                  ld           a5, 167(s9)
                  lbu          t4, 224(s9)
                  sra          t4, t3, s7
                  slt          s1, t3, t5
                  lbu          s4, -68(s9)
                  lb           a0, 27(s9)
                  c.andi       s0, -1
                  slt          s11, s7, s1
                  c.addi4spn   a4, sp, 800
                  c.lui        gp, 29
                  remu         s6, s10, ra
                  c.andi       a5, -1
                  sb           a3, 181(s9)
                  sb           s9, -247(s9)
                  addiw        s8, a6, 1654
                  lh           sp, -205(s9)
                  sh           sp, 23(s9)
                  xori         tp, s5, 208
                  mulw         t4, ra, s1
                  lbu          gp, -172(s9)
                  sb           zero, 225(s9)
                  lbu          zero, -43(s9)
                  addiw        s8, s8, 1877
                  lbu          s11, 122(s9)
                  c.addi16sp   sp, 64
                  remw         a7, s4, ra
                  c.add        s2, a7
                  lbu          a7, -174(s9)
                  c.add        t6, s9
                  c.addi       t4, 9
                  c.srai       a3, 18
                  c.xor        a5, s1
                  remw         a3, s10, s7
                  srliw        tp, t3, 1
                  lbu          t1, 0(s9)
                  sb           a3, 77(s9)
                  sb           ra, 8(s9)
                  lb           s11, 66(s9)
                  lbu          t1, 100(s9)
                  lb           s2, -158(s9)
                  lw           a5, -201(s9)
                  sb           s9, 22(s9)
                  addi         t0, s2, -1117
                  ld           a0, 247(s9) #end riscv_load_store_rand_instr_stream_14
                  la           tp, region_1+705 #start riscv_load_store_rand_instr_stream_3
                  lbu          s0, -8(tp)
                  sraiw        s4, a5, 10
                  c.and        a5, a2
                  sb           ra, 32(tp)
                  sb           t6, 38(tp)
                  lh           a5, -19(tp)
                  c.li         s5, 3
                  sb           t3, 2(tp)
                  sb           t2, 52(tp)
                  c.srai       a0, 10
                  lbu          gp, 51(tp)
                  srlw         s11, zero, s5
                  lw           s3, -61(tp)
                  c.and        a0, a0
                  remu         t3, s5, s10
                  slt          t3, a4, t1
                  lbu          a4, 52(tp)
                  lhu          t0, 57(tp)
                  sb           s5, -60(tp)
                  sh           s11, 33(tp)
                  divw         gp, a0, a0
                  lb           a2, 63(tp)
                  sltu         t4, s0, a6
                  mulhu        a3, sp, s11
                  c.lui        t3, 17
                  srlw         s5, s4, s9
                  lb           t3, -44(tp)
                  srliw        t6, a0, 11
                  ld           t1, -33(tp)
                  c.mv         a2, gp
                  mul          s6, sp, s5
                  remw         a4, t3, zero
                  lb           a3, -12(tp)
                  sllw         t1, t4, a2
                  xor          a5, s0, a1
                  divw         s11, gp, t1
                  sub          a4, s4, t2
                  remuw        s6, a5, gp
                  lw           t6, -25(tp) #end riscv_load_store_rand_instr_stream_3
main_34:          jal          s4, 0f
0:                jal          t3, 1f
1:                c.j          11f
2:                c.j          6f
3:                c.j          5f
4:                c.j          9f
5:                c.j          4b
6:                jal          a3, 8f
7:                jal          ra, 10f
8:                c.j          12f
9:                c.j          2b
10:               c.j          3b
11:               c.j          7b
12:               slli         s1, gp, 51
main_45:          jal          s4, 8f
0:                c.j          9f
1:                c.j          7f
2:                c.j          10f
3:                c.j          4f
4:                jal          ra, 6f
5:                c.j          1b
6:                c.j          2b
7:                c.j          11f
8:                c.j          0b
9:                jal          ra, 3b
10:               jal          tp, 12f
11:               jal          ra, 13f
12:               c.j          5b
13:               c.j          14f
14:               c.addw       s1, s0
                  la           sp, region_1+1603 #start riscv_hazard_instr_stream_16
                  sraiw        s9, s3, 12
                  remuw        zero, s9, s3
                  srai         zero, s3, 48
                  mulhsu       s8, s3, a6
                  c.srli       a4, 5
                  sra          a4, a4, a4
                  sb           a6, 28(sp)
                  slti         s8, a6, -87
                  sb           zero, -26(sp)
                  rem          a6, s9, s8
                  c.add        a6, s3
                  sb           s8, 36(sp)
                  sh           s9, 23(sp)
                  xor          s9, s9, s9
                  lui          s8, 1024025
                  lbu          a6, -48(sp)
                  c.sub        a4, a4
                  xori         s8, s9, -184
                  sh           s8, -55(sp)
                  lbu          a6, -21(sp)
                  slli         a4, zero, 5
                  sh           a6, -5(sp)
                  lwu          zero, -59(sp)
                  sb           s8, 12(sp)
                  xori         s3, s3, -758
                  slti         s9, a6, -976
                  c.li         s3, -1
                  mulh         s3, s9, zero
                  add          a4, s3, s3
                  lbu          zero, -20(sp) #end riscv_hazard_instr_stream_16
                  la           s9, region_0+206 #start riscv_hazard_instr_stream_0
                  lh           zero, 116(s9)
                  lb           t1, -89(s9)
                  sltiu        t0, s11, 1914
                  subw         a4, t0, a5
                  lb           zero, 37(s9)
                  c.subw       a5, a4
                  mulhu        t1, t1, s11
                  lbu          t1, 179(s9)
                  slt          a5, s11, t1
                  c.addi       s11, 8
                  mul          zero, t0, t1
                  remuw        a5, s11, a5
                  lb           a4, 175(s9)
                  sh           s11, 130(s9)
                  lb           a4, -206(s9)
                  c.li         a4, 17
                  sb           s11, -99(s9)
                  slti         a5, zero, -1421
                  sh           a5, 146(s9)
                  sb           s11, -145(s9)
                  sw           a4, 246(s9)
                  c.and        a5, a5
                  sraiw        a5, t0, 14
                  c.addiw      t0, 14
                  ori          zero, a4, 673
                  or           t1, t1, t1
                  c.srli       a5, 7
                  lbu          a4, -155(s9) #end riscv_hazard_instr_stream_0
                  la           t0, region_1+42 #start riscv_hazard_instr_stream_14
                  lbu          a1, 961(t0)
                  sw           s1, 530(t0)
                  lbu          a0, 907(t0)
                  c.addw       a4, a1
                  c.andi       a4, -1
                  lbu          ra, 252(t0)
                  lb           a1, 419(t0)
                  sllw         ra, s8, s8
                  sllw         s1, a0, a4
                  lb           s1, 452(t0)
                  addiw        a1, s1, -1285
                  auipc        ra, 73249
                  sw           s8, 1138(t0)
                  lhu          s8, 1006(t0)
                  lb           s1, 1687(t0)
                  sb           s8, 1755(t0)
                  lb           a1, 220(t0)
                  divu         a1, a4, a0
                  mul          a4, s8, s1
                  sd           s8, 38(t0)
                  c.or         s1, a1
                  ori          ra, s8, 681
                  srli         ra, a1, 36
                  andi         s1, a1, 687
                  lb           a4, 1954(t0)
                  lbu          ra, 789(t0)
                  sb           ra, 1388(t0)
                  sh           a4, -32(t0)
                  lb           s1, 447(t0)
                  ori          s8, a0, -1941
                  sb           ra, 1757(t0)
                  or           a0, ra, s8
                  sllw         s1, s8, a4
                  sb           a1, -36(t0)
                  sb           a1, 1167(t0)
                  srai         s1, ra, 41
                  sb           s8, 1787(t0)
                  lbu          s1, 9(t0)
                  sb           a0, 992(t0)
                  sh           ra, 642(t0)
                  lb           a4, 1512(t0) #end riscv_hazard_instr_stream_14
                  la           s8, region_0+1175 #start load_store_instr_stream_1
                  lbu          s11, -1124(s8)
                  la           a0, region_1+1207 #start load_store_instr_stream_0
                  lb           ra, 32(s8)
                  lb           s4, -73(a0)
                  sb           t3, -106(s8)
                  lbu          s7, -238(s8)
                  lb           a6, 218(a0)
                  lhu          s9, -949(s8)
                  lbu          a2, -32(a0)
                  lb           s4, 198(a0)
                  lhu          gp, -35(s8)
                  lb           a1, -754(s8)
                  sh           s5, -303(s8)
                  lb           t3, -210(a0)
                  sb           t2, -433(s8)
                  lb           a4, -194(a0)
                  lbu          s7, -217(a0)
                  lwu          s5, -351(s8) #end load_store_instr_stream_1
                  sb           t6, 19(a0) #end load_store_instr_stream_0
                  addi         a4, zero, 4 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
main_90_1_t:      c.sub        a5, s0
                  div          t1, s9, tp
                  addi         a4, a4, -4 #update loop 1 counter
                  c.mv         s8, a6
                  addi         s9, zero, -4 #init loop 0 counter
                  c.and        a2, a0
                  srai         t3, s1, 13
                  addi         a0, zero, 7 #init loop 0 limit
main_90_0_t:      c.li         tp, -1
                  divu         s11, s7, a7
                  addi         s9, s9, 6 #update loop 0 counter
                  bltu         s9, a0, main_90_0_t #branch for loop 0
                  c.beqz       a4, main_90_1_t #branch for loop 1
                  c.addi       tp, 29
                  la           s4, region_1+1040 #start load_store_instr_stream_2
                  la           t4, region_1+1055 #start load_store_instr_stream_1
                  lw           t0, 13(t4)
                  la           s9, region_1+790 #start load_store_instr_stream_3
                  lb           tp, 1(s4)
                  sh           a6, 6(s9)
                  la           s11, region_1+1820 #start load_store_instr_stream_0
                  lbu          s1, 7(s4)
                  sb           s4, 163(s4)
                  lb           a5, -4(s9)
                  lbu          gp, 16(t4)
                  sb           s9, -13(s11)
                  sb           s9, -5(t4)
                  lbu          a7, 80(s4)
                  sh           t6, 0(s11)
                  lbu          s1, 177(s4)
                  sd           t0, 12(s11)
                  sb           a2, 12(t4)
                  lw           ra, -11(t4)
                  lwu          a7, 232(s4)
                  lb           s0, -42(s4)
                  sw           a0, 13(t4)
                  lb           a1, 57(s4)
                  lb           a1, 12(s9)
                  sb           t1, -1(t4)
                  sd           t2, -6(s9)
                  lbu          t3, 16(t4)
                  sh           a5, 6(s11)
                  sh           tp, 6(s9) #end load_store_instr_stream_3
                  lw           s3, 9(t4) #end load_store_instr_stream_1
                  lbu          a4, -109(s4) #end load_store_instr_stream_2
                  sh           tp, -4(s11) #end load_store_instr_stream_0
                  addi         a3, zero, 6 #init loop 0 counter
                  add          s5, t1, a2
                  addi         s3, zero, -18 #init loop 0 limit
                  c.sub        a5, s0
                  c.addi4spn   a1, sp, 672
                  c.slli       a6, 6
                  add          a2, a7, s9
                  srai         s6, a3, 5
main_102_0_t:     sltu         gp, t0, s11
                  addi         a3, a3, -8 #update loop 0 counter
                  c.add        tp, s4
                  remuw        t1, s11, t6
                  c.addw       a0, a0
                  sraiw        s8, t5, 10
                  c.sub        a2, s1
                  c.addi       ra, -1
                  c.andi       s1, 19
                  c.srli       a1, 22
                  c.subw       a0, a1
                  bne          a3, s3, main_102_0_t #branch for loop 0
                  nop
                  la           s8, amo_0+56 #start riscv_lr_sc_instr_stream_11
                  lr.w.rl       s5, (s8)
                  rem          s2, a7, a4
                  sc.d.rl       s11, s8, (s8) #end riscv_lr_sc_instr_stream_11
main_49:          jal          s4, 3f
0:                jal          t1, 12f
1:                jal          ra, 16f
2:                jal          t1, 20f
3:                jal          t1, 13f
4:                jal          ra, 23f
5:                jal          t1, 22f
6:                c.j          10f
7:                c.j          14f
8:                jal          a1, 5b
9:                c.j          18f
10:               c.j          11f
11:               jal          ra, 21f
12:               jal          a7, 7b
13:               c.j          2b
14:               c.j          8b
15:               c.j          6b
16:               jal          t1, 24f
17:               jal          ra, 9b
18:               c.j          4b
19:               c.j          1b
20:               jal          ra, 0b
21:               jal          ra, 17b
22:               c.j          15b
23:               jal          ra, 19b
24:               sll          t3, a7, s8
                  la           s1, region_1+442 #start riscv_load_store_hazard_instr_stream_7
                  lbu          t6, -60(s1)
                  lb           sp, -238(s1)
                  lbu          s6, -238(s1)
                  slliw        tp, t5, 8
                  sb           s3, -211(s1)
                  lbu          a0, -220(s1)
                  mulh         a0, s6, s2
                  lbu          t1, 243(s1)
                  sb           ra, 243(s1)
                  lb           s7, 249(s1)
                  lb           ra, 209(s1)
                  lbu          t4, -131(s1)
                  lbu          a4, 121(s1)
                  lb           zero, -189(s1)
                  addi         gp, a4, 32
                  lbu          t6, -189(s1)
                  lb           tp, -189(s1)
                  sb           a1, -189(s1)
                  sb           s6, 93(s1)
                  lbu          t4, -187(s1)
                  c.li         a0, 20
                  sb           a1, -187(s1) #end riscv_load_store_hazard_instr_stream_7
                  la           a1, amo_0+24 #start riscv_lr_sc_instr_stream_9
                  c.slli       a5, 27
                  c.subw       a3, s1
                  c.mv         s5, t1
                  srai         ra, a1, 53
                  nop
                  lr.w.rl       t1, (a1)
                  sra          ra, a0, a4
                  c.addi       s11, -1
                  c.li         s3, 12
                  sraiw        s6, t4, 0
                  sc.d.aq       t6, tp, (a1) #end riscv_lr_sc_instr_stream_9
                  la           sp, region_0+558 #start riscv_load_store_hazard_instr_stream_1
                  addi         a2, zero, -231
                  lhu          t1, 6(sp)
                  lbu          s4, 6(sp)
                  sb           t2, 6(sp)
                  c.and        a0, a2
                  sb           s0, 6(sp)
                  lbu          t0, 6(sp)
                  c.lui        t3, 9
                  lhu          a1, 6(sp)
                  sraiw        s5, s6, 30
                  sb           s7, 6(sp)
                  sh           s4, 6(sp)
                  lw           s2, 6(sp)
                  lw           t4, 6(sp)
                  lbu          a1, 6(sp)
                  sw           s1, 6(sp)
                  sb           a0, 6(sp)
                  c.addiw      s3, -1
                  srlw         tp, s8, s11
                  sh           a1, 6(sp)
                  lhu          s11, 6(sp)
                  lb           a0, 6(sp)
                  lb           s7, 6(sp)
                  lh           zero, 6(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           a3, region_0+1552 #start riscv_load_store_hazard_instr_stream_18
                  lb           a0, -987(a3)
                  sra          a1, a6, a4
                  lbu          a1, -201(a3)
                  subw         s8, t2, a2
                  lb           a4, -163(a3)
                  sltiu        s4, a6, -828
                  sb           a7, -163(a3)
                  lbu          a4, -253(a3)
                  add          s8, t5, ra
                  lbu          tp, -253(a3)
                  sb           t5, -711(a3)
                  sb           zero, -711(a3)
                  lb           t6, -1179(a3)
                  ld           s1, -1464(a3) #end riscv_load_store_hazard_instr_stream_18
                  la           gp, amo_0+48 #start riscv_lr_sc_instr_stream_10
                  c.add        s4, s1
                  c.srai       a4, 9
                  lr.w          ra, (gp)
                  andi         a2, s3, 1639
                  srai         s8, a5, 34
                  sltiu        tp, s5, -1372
                  sraiw        s1, a5, 23
                  or           t6, a5, s1
                  c.and        a2, a4
                  remu         a6, s9, t6
                  sltiu        ra, t5, -1551
                  c.addi       a7, 2
                  divu         a1, t5, zero
                  ori          t6, s7, 22
                  sub          s1, a7, a4
                  c.addi16sp   sp, 464
                  sc.d          t6, a1, (gp) #end riscv_lr_sc_instr_stream_10
                  la           sp, region_1+1520 #start riscv_load_store_rand_instr_stream_6
                  sb           t1, 205(sp)
                  ori          a5, s5, 1016
                  lh           t3, 244(sp)
                  div          s0, ra, a5
                  c.sub        a4, a5
                  remu         a3, tp, a5
                  subw         t0, s0, a2
                  c.swsp       tp, 76(sp)
                  lbu          a3, 79(sp)
                  lbu          s0, -227(sp)
                  c.sdsp       s3, 160(sp)
                  lbu          gp, 226(sp)
                  c.xor        a0, s0
                  c.sub        a3, a4
                  srai         t4, sp, 43
                  c.ldsp       a7, 192(sp)
                  c.subw       a2, a0
                  sh           a0, 164(sp)
                  mulh         t3, a0, s8
                  sh           a2, 246(sp)
                  slt          a0, s6, s8
                  remuw        gp, s2, t2
                  or           s4, t0, a4
                  sb           a0, -157(sp)
                  lbu          s2, -223(sp)
                  addiw        a3, s9, -492
                  c.subw       s0, a3
                  srli         a1, s7, 12
                  sraw         s8, sp, t1
                  sb           a2, 101(sp)
                  lui          ra, 373795
                  slti         gp, a7, 1754
                  c.li         s7, 29
                  srl          a7, t3, a3
                  divu         a1, s4, t6
                  divw         a1, a5, a3
                  sb           t2, 253(sp)
                  lb           a6, 37(sp)
                  sraw         t1, s7, s7
                  sw           a7, -204(sp)
                  lbu          tp, 199(sp)
                  lbu          zero, -105(sp)
                  nop
                  lbu          s2, 211(sp)
                  lbu          a3, 77(sp)
                  sh           t5, -144(sp)
                  mulh         t1, s9, t6
                  sb           t0, 87(sp)
                  sb           a0, 237(sp)
                  c.sdsp       a4, 80(sp) #end riscv_load_store_rand_instr_stream_6
main_42:          jal          s4, 0f
0:                jal          t1, 5f
1:                jal          tp, 12f
2:                jal          t1, 4f
3:                c.j          7f
4:                c.j          6f
5:                jal          ra, 9f
6:                c.j          10f
7:                c.j          14f
8:                c.j          1b
9:                jal          ra, 8b
10:               jal          ra, 11f
11:               jal          ra, 3b
12:               jal          ra, 13f
13:               jal          t1, 2b
14:               c.srli       a4, 1
                  addi         a2, zero, 7 #init loop 1 counter
                  addi         s8, zero, 7 #init loop 1 limit
                  c.and        a4, a5
main_91_1_t:      mul          a0, a0, a4
                  addi         a2, a2, -6 #update loop 1 counter
                  xori         t6, t4, 243
                  addi         t1, zero, 7 #init loop 0 counter
                  slliw        t3, a4, 25
                  addi         s4, zero, 7 #init loop 0 limit
main_91_0_t:      slti         a3, s3, -1170
                  addi         t1, t1, -6 #update loop 0 counter
                  bgeu         t1, s4, main_91_0_t #branch for loop 0
                  bgeu         a2, s8, main_91_1_t #branch for loop 1
                  addw         a3, t6, s5
                  la           sp, region_1+494 #start riscv_load_store_rand_instr_stream_4
                  addw         zero, s8, s5
                  sb           a4, 115(sp)
                  lbu          a5, -167(sp)
                  lbu          a7, -7(sp)
                  srliw        zero, s10, 9
                  lb           s6, 50(sp)
                  c.or         a1, s1
                  sb           t2, 69(sp)
                  lb           s0, -2(sp)
                  sb           a1, 63(sp)
                  addiw        s5, a1, 1172
                  lui          s0, 952485
                  c.sub        a5, s0
                  sra          a6, s4, s5
                  c.lui        s8, 3
                  c.sub        s0, a3
                  srai         s1, a3, 58
                  lb           s3, -181(sp)
                  lbu          a4, 137(sp)
                  lh           a7, 86(sp)
                  srl          s7, sp, a2
                  lb           t4, -205(sp)
                  lbu          a2, -64(sp)
                  c.mv         ra, s11
                  lh           ra, 176(sp)
                  divuw        zero, ra, s9
                  sb           t1, 64(sp)
                  lbu          s9, -57(sp)
                  sh           s0, -60(sp)
                  lh           a7, 24(sp)
                  sh           a6, -222(sp)
                  c.nop
                  lb           s5, 141(sp)
                  mul          t1, t5, zero
                  sb           s5, -120(sp)
                  lhu          s3, -188(sp) #end riscv_load_store_rand_instr_stream_4
                  la           s0, amo_0+0 #start riscv_amo_instr_stream_12
                  la           gp, amo_0+24
                  amoand.d      s11, a0, (gp)
                  amoxor.d.aq   s2, s9, (s0)
                  sllw         s8, a5, s1
                  addi         zero, t4, 693
                  sra          s2, s0, sp
                  srai         t0, zero, 25
                  amoand.d.aq   s8, tp, (s0)
                  amomin.d.aq   tp, zero, (gp) #end riscv_amo_instr_stream_12
                  la           t6, region_0+1167 #start load_store_instr_stream_2
                  lb           a6, 149(t6)
                  la           s2, region_0+1439 #start load_store_instr_stream_1
                  la           s11, region_0+163 #start load_store_instr_stream_0
                  lbu          t4, -167(t6)
                  lbu          t3, -1213(s2)
                  lb           s5, 128(s11)
                  lwu          s4, 49(t6)
                  lh           ra, 107(t6)
                  lb           tp, -110(s11)
                  sh           s7, 135(s11)
                  sb           a7, -1029(s2)
                  lbu          s3, 114(t6)
                  sb           t1, 152(t6)
                  sb           a3, 139(s11)
                  lhu          tp, -637(s2)
                  lbu          ra, 66(s11)
                  lhu          ra, -373(s2)
                  lbu          s9, -1040(s2)
                  sb           gp, -1059(s2) #end load_store_instr_stream_1
                  sb           zero, 92(s11)
                  lb           ra, -122(s11)
                  lb           gp, 151(t6)
                  lb           tp, 72(t6) #end load_store_instr_stream_2
                  lb           t0, -36(s11)
                  lb           tp, 18(s11)
                  lh           t4, -81(s11) #end load_store_instr_stream_0
                  addi         t6, zero, 3 #init loop 0 counter
                  c.addi4spn   a1, sp, 144
                  addi         a2, zero, 20 #init loop 0 limit
                  add          s7, t6, s1
main_100_0_t:     c.nop
                  addi         t6, t6, 8 #update loop 0 counter
                  srlw         a6, gp, t5
                  blt          t6, a2, main_100_0_t #branch for loop 0
                  mulw         s7, s8, s9
                  la           a6, region_1+543 #start load_store_instr_stream_0
                  la           s8, region_1+1757 #start load_store_instr_stream_2
                  lhu          zero, -3(s8)
                  lbu          sp, -12(s8)
                  la           tp, region_1+338 #start load_store_instr_stream_3
                  la           t1, region_1+116 #start load_store_instr_stream_1
                  sh           t0, 1(a6)
                  lbu          a7, 12(a6)
                  lbu          a7, -6(a6)
                  lbu          s1, -3(t1)
                  sb           tp, -8(tp)
                  lbu          sp, -4(a6)
                  sb           gp, -15(t1)
                  ld           a2, 14(tp)
                  lb           s6, 13(s8)
                  sb           t5, -9(s8)
                  sb           gp, 14(a6)
                  lb           a3, 12(a6)
                  lb           a3, 43(t1)
                  lb           a7, 22(t1)
                  lw           s4, -8(t1)
                  sb           a7, -7(tp)
                  lh           s7, 32(t1)
                  sb           a0, -9(tp)
                  lbu          s4, 4(s8) #end load_store_instr_stream_2
                  sb           t0, 16(tp)
                  lbu          s3, 7(a6)
                  lbu          a3, -17(t1)
                  sw           ra, 12(t1)
                  lb           a5, 12(a6)
                  lb           a5, 4(tp) #end load_store_instr_stream_3
                  sd           s7, -15(a6)
                  sb           gp, -51(t1) #end load_store_instr_stream_1
                  lhu          s6, -13(a6) #end load_store_instr_stream_0
                  la           s8, region_0+1501 #start riscv_hazard_instr_stream_11
                  lb           a2, -292(s8)
                  c.subw       a2, a2
                  c.srli       a2, 6
                  lbu          zero, 108(s8)
                  srliw        t4, a2, 11
                  addw         a2, gp, t4
                  lbu          gp, -965(s8)
                  lb           s3, 40(s8)
                  remuw        zero, zero, a2
                  c.addiw      t4, -1
                  c.srai       a2, 5
                  srai         t4, gp, 40
                  ori          t4, t4, 873
                  auipc        gp, 650038
                  lb           gp, -386(s8)
                  lb           t4, 292(s8)
                  srliw        a2, t6, 3
                  lb           a2, -1220(s8)
                  lb           a2, -321(s8)
                  slt          gp, gp, zero
                  c.nop
                  or           a2, zero, gp
                  sb           s3, -914(s8)
                  divu         t4, zero, t6
                  remw         s3, gp, a2
                  c.subw       a2, a2
                  c.slli       a2, 5
                  sb           gp, -480(s8)
                  addw         a2, t4, s3
                  lbu          zero, 333(s8)
                  c.sub        a2, a2
                  c.subw       a2, a2
                  sll          t6, zero, zero
                  sll          gp, a2, gp
                  c.li         gp, -1
                  sb           s3, -779(s8)
                  c.addi       a2, -1
                  rem          gp, a2, s3
                  subw         gp, t6, s3
                  lb           t4, -142(s8)
                  sh           a2, -509(s8)
                  lh           zero, 93(s8)
                  lhu          t6, -923(s8) #end riscv_hazard_instr_stream_11
                  la           a5, region_0+1880 #start load_store_instr_stream_1
                  la           s7, region_1+723 #start load_store_instr_stream_0
                  sb           s8, -8(s7)
                  sh           tp, 36(a5)
                  lb           a3, 16(s7)
                  lh           s2, -28(a5)
                  sw           a6, -15(s7)
                  lb           a0, 53(a5)
                  sb           ra, -38(a5)
                  lwu          t6, 64(a5)
                  lbu          zero, 16(s7)
                  lbu          a1, -3(a5)
                  lbu          s2, 16(s7)
                  lb           s6, -13(a5)
                  sb           zero, 3(a5)
                  lhu          sp, 7(s7)
                  lw           a3, -20(a5)
                  lb           a6, 33(a5) #end load_store_instr_stream_1
                  lw           s5, 1(s7)
                  lb           s11, 10(s7)
                  sb           ra, -1(s7) #end load_store_instr_stream_0
                  la           s11, amo_0+32 #start riscv_lr_sc_instr_stream_1
                  slli         s2, s11, 58
                  add          a2, a1, s7
                  lr.d.rl       t3, (s11)
                  lui          s3, 565171
                  c.add        s2, t1
                  sc.w          t1, s0, (s11) #end riscv_lr_sc_instr_stream_1
                  la           s0, amo_0+56 #start riscv_lr_sc_instr_stream_4
                  remw         a5, s3, a2
                  lr.d.aq       t3, (s0)
                  srliw        s5, s7, 17
                  slli         a7, a0, 35
                  mulh         s8, s5, t1
                  c.nop
                  rem          s5, t4, t4
                  sll          tp, sp, t0
                  addi         t4, t4, -1934
                  divw         tp, ra, s10
                  c.mv         s4, t2
                  slli         a2, a7, 23
                  or           t3, t1, a0
                  sc.d          gp, ra, (s0) #end riscv_lr_sc_instr_stream_4
main_38:          jal          s4, 23f
0:                jal          t4, 2f
1:                c.j          13f
2:                c.j          8f
3:                jal          ra, 12f
4:                jal          t0, 10f
5:                jal          a3, 0b
6:                c.j          16f
7:                jal          ra, 6b
8:                jal          s5, 4b
9:                jal          s2, 20f
10:               jal          ra, 1b
11:               jal          a6, 15f
12:               c.j          19f
13:               jal          t1, 9b
14:               jal          ra, 22f
15:               c.j          24f
16:               c.j          18f
17:               jal          t1, 3b
18:               jal          t0, 14b
19:               c.j          11b
20:               c.j          21f
21:               jal          ra, 17b
22:               jal          gp, 5b
23:               c.j          7b
24:               c.subw       s1, s1
                  la           sp, amo_0+24 #start riscv_lr_sc_instr_stream_2
                  srl          s3, s0, t1
                  c.sub        s0, s1
                  c.lui        t1, 22
                  c.mv         a1, t0
                  c.lui        a0, 5
                  c.lui        s0, 13
                  lr.w.aq       a2, (sp)
                  c.addi       s0, 25
                  c.srli       a4, 4
                  sc.w.aq       t1, s7, (sp) #end riscv_lr_sc_instr_stream_2
                  la           t6, amo_0+48 #start riscv_lr_sc_instr_stream_0
                  lr.w.rl       zero, (t6)
                  c.addw       a4, a3
                  sltu         t0, a4, ra
                  divuw        t1, a0, t5
                  or           s0, s0, t4
                  sub          s8, s6, zero
                  auipc        t4, 1015965
                  mul          s5, s9, a5
                  sc.d.aq       a6, s5, (t6) #end riscv_lr_sc_instr_stream_0
                  la           a4, amo_0+8 #start riscv_amo_instr_stream_1
                  amomax.w.aq   t1, s8, (a4)
                  mulhu        s9, a7, a6
                  amoor.d       t3, tp, (a4)
                  amoswap.d.aq  s4, s7, (a4) #end riscv_amo_instr_stream_1
                  la           s11, region_1+543 #start riscv_load_store_hazard_instr_stream_4
                  lb           a6, -30(s11)
                  lb           gp, 36(s11)
                  lbu          ra, -23(s11)
                  lh           a6, -13(s11)
                  lbu          t1, -13(s11)
                  addi         t1, tp, -87
                  lb           tp, -13(s11)
                  c.addi16sp   sp, 496
                  lhu          t3, -53(s11)
                  lbu          s6, -53(s11)
                  lh           a1, -53(s11)
                  lbu          sp, -53(s11)
                  lbu          s6, 38(s11)
                  remw         s1, s9, a6
                  lb           s4, 53(s11)
                  lbu          tp, 21(s11)
                  lbu          a0, 46(s11)
                  lb           s4, 53(s11)
                  add          tp, s1, t5
                  srlw         a7, a0, s8
                  lb           s7, -4(s11)
                  lb           s1, -4(s11)
                  c.andi       s1, 15
                  lbu          a4, -4(s11)
                  lbu          a6, -4(s11) #end riscv_load_store_hazard_instr_stream_4
                  la           s2, region_1+631 #start load_store_instr_stream_1
                  la           s1, region_0+1956 #start load_store_instr_stream_0
                  sb           t4, 12(s1)
                  lb           ra, 8(s2)
                  sb           tp, 7(s1)
                  lbu          s3, 1(s2)
                  lbu          t6, -13(s1)
                  lb           s5, -6(s1)
                  sb           s9, 5(s1)
                  sw           sp, -7(s2)
                  sh           t6, -10(s1)
                  lh           a0, -2(s1)
                  sb           gp, -4(s2)
                  sb           s8, 9(s1)
                  lb           t1, -11(s2)
                  lbu          a2, 1(s1)
                  lbu          a0, 4(s2) #end load_store_instr_stream_1
                  sb           s2, -6(s1) #end load_store_instr_stream_0
main_46:          jal          s4, 0f
0:                jal          a0, 14f
1:                jal          ra, 6f
2:                c.j          16f
3:                c.j          9f
4:                c.j          10f
5:                jal          ra, 4b
6:                c.j          7f
7:                jal          t0, 8f
8:                jal          a6, 3b
9:                c.j          17f
10:               c.j          18f
11:               c.j          12f
12:               jal          gp, 5b
13:               c.j          2b
14:               jal          a5, 15f
15:               jal          t1, 1b
16:               c.j          11b
17:               c.j          13b
18:               and          t6, a2, s7
                  la           t3, region_1+280 #start riscv_load_store_rand_instr_stream_15
                  c.slli       s4, 21
                  and          a3, s11, zero
                  lh           a3, 58(t3)
                  remuw        a2, s1, s0
                  lb           zero, -211(t3)
                  lh           s5, -234(t3)
                  sb           t3, -67(t3)
                  sb           a6, 213(t3)
                  sh           s4, -70(t3)
                  c.and        a5, a0
                  sb           s0, 49(t3)
                  c.slli       t4, 20
                  div          sp, s11, s7
                  lbu          t0, -221(t3)
                  sraiw        a2, t4, 31
                  lbu          s6, 241(t3)
                  lw           a2, -200(t3)
                  lhu          s7, -10(t3)
                  remw         ra, s5, ra
                  subw         t4, s8, s0
                  c.addw       s1, s1
                  xor          s2, t2, a3
                  sb           s6, -61(t3)
                  sh           s8, 90(t3)
                  c.mv         ra, t1
                  srli         s2, s4, 25
                  sb           s5, -179(t3)
                  addi         a0, gp, 1301
                  lwu          s11, -24(t3)
                  rem          s2, gp, a0
                  ld           s6, -192(t3)
                  sd           a5, 136(t3)
                  lhu          t4, 4(t3)
                  mulw         s2, s2, a0
                  lbu          ra, 245(t3)
                  lh           gp, -50(t3)
                  lbu          a0, -120(t3)
                  lh           t4, -190(t3)
                  c.srai       s0, 30
                  remuw        a7, ra, t4
                  lbu          t4, -38(t3)
                  xori         t1, gp, -390
                  c.srli       a2, 8
                  sraw         a2, s0, t0
                  ld           t6, 248(t3)
                  sltiu        s11, a2, 838
                  addw         t1, t6, a1
                  sraw         tp, s4, tp
                  lb           a2, 135(t3)
                  lbu          s0, 35(t3)
                  c.mv         s3, s11
                  divw         a7, t4, s1
                  sll          a4, a7, a0
                  c.li         a4, -1
                  lhu          s11, -148(t3)
                  lhu          tp, 246(t3) #end riscv_load_store_rand_instr_stream_15
                  la           t6, region_1+888 #start load_store_instr_stream_1
                  la           s3, region_0+714 #start load_store_instr_stream_0
                  lhu          s11, 208(s3)
                  lw           a4, 148(t6)
                  sb           t4, -138(s3)
                  sb           s0, -121(s3)
                  sb           a0, -78(s3)
                  lbu          a1, 139(s3)
                  lbu          s0, -95(t6)
                  lb           a5, -153(t6)
                  sb           s3, 154(s3)
                  ld           gp, -256(t6)
                  sw           t3, 100(t6)
                  lb           s0, 195(t6)
                  lb           s8, -11(s3)
                  lbu          a3, -107(t6) #end load_store_instr_stream_1
                  sb           s2, -78(s3) #end load_store_instr_stream_0
                  addi         t4, zero, 2 #init loop 0 counter
                  addi         s0, zero, 0 #init loop 0 limit
main_95_0_t:      remw         a1, gp, a4
                  addi         t4, t4, -9 #update loop 0 counter
                  bge          t4, s0, main_95_0_t #branch for loop 0
                  lui          t3, 842538
                  la           sp, region_1+752 #start riscv_hazard_instr_stream_1
                  lb           ra, 781(sp)
                  lb           ra, 609(sp)
                  lb           a4, 761(sp)
                  lbu          t3, 839(sp)
                  c.addi       t3, 31
                  srliw        ra, a7, 25
                  lbu          t3, 1214(sp)
                  sll          a7, a7, a4
                  divu         a7, a7, a3
                  lh           a3, 1042(sp)
                  c.add        t3, a4
                  lb           a7, -601(sp)
                  srlw         t3, t6, ra
                  srlw         a3, ra, t6
                  slliw        a4, t3, 6
                  c.addiw      a3, -1
                  c.mv         a3, a3
                  sll          a4, a3, ra
                  remw         ra, t6, a7
                  sb           a4, 500(sp)
                  c.mv         ra, t6
                  c.xor        a4, a3
                  c.mv         t6, t6
                  lhu          a7, -134(sp)
                  ld           a3, -656(sp)
                  sh           t3, -234(sp)
                  lh           t6, 754(sp)
                  andi         t3, a4, -1902
                  srli         a7, t3, 32
                  lhu          t3, -498(sp)
                  lbu          a4, -1(sp) #end riscv_hazard_instr_stream_1
                  la           a5, amo_0+16 #start riscv_amo_instr_stream_4
                  la           ra, amo_0+40
                  c.srai       a3, 20
                  addiw        s5, t1, -557
                  srli         s1, s11, 38
                  amominu.w     t4, a4, (ra)
                  amoand.d      t1, s3, (ra)
                  amominu.d.rl  t3, s9, (ra)
                  amoand.w      sp, s10, (ra)
                  amominu.w     a6, s10, (a5) #end riscv_amo_instr_stream_4
                  la           gp, region_1+1250 #start load_store_instr_stream_1
                  lb           t6, -25(gp)
                  la           t3, region_0+935 #start load_store_instr_stream_0
                  lbu          s6, 124(t3)
                  lbu          s8, 43(gp)
                  lbu          s11, -186(t3)
                  lb           a4, 23(gp)
                  lw           s0, -79(t3)
                  lbu          s11, 118(t3)
                  sb           a1, 15(gp)
                  lhu          s1, 12(gp) #end load_store_instr_stream_1
                  sb           t2, -30(t3) #end load_store_instr_stream_0
                  la           tp, amo_0+16 #start riscv_amo_instr_stream_13
                  la           t3, amo_0+24
                  la           a3, amo_0+48
                  amoor.d.rl    a2, ra, (tp)
                  amoadd.d.aq   a7, a7, (tp)
                  amoadd.d.aq   t6, s10, (tp)
                  amoxor.d      t4, t0, (a3)
                  amomin.d.aq   zero, t4, (tp)
                  amoadd.w      a0, a5, (a3)
                  amoand.d.rl   a0, s10, (a3)
                  amoand.d.rl   t0, a4, (t3)
                  amoor.w.aq    a2, t5, (a3)
                  amoadd.w.rl   t4, a2, (a3) #end riscv_amo_instr_stream_13
                  la           s6, amo_0+40 #start riscv_lr_sc_instr_stream_13
                  andi         gp, gp, 1411
                  c.srli       s0, 7
                  remu         ra, s7, a0
                  c.addi16sp   sp, -16
                  lr.w.rl       s11, (s6)
                  sc.d.rl       a5, s5, (s6) #end riscv_lr_sc_instr_stream_13
                  la           ra, region_0+1522 #start riscv_load_store_hazard_instr_stream_8
                  slti         s0, s1, 1535
                  sll          t1, s8, a3
                  lb           s5, -25(ra)
                  lbu          s0, -204(ra)
                  lbu          a2, -137(ra)
                  sb           s5, -137(ra)
                  sb           t4, -137(ra)
                  mulhsu       a6, a5, s10
                  lb           a1, -19(ra)
                  sb           t2, -229(ra)
                  lb           a6, -229(ra)
                  sb           zero, -229(ra)
                  lb           sp, -229(ra)
                  lbu          s3, -229(ra) #end riscv_load_store_hazard_instr_stream_8
                  la           s1, region_0+1845 #start load_store_instr_stream_1
                  la           t1, region_0+902 #start load_store_instr_stream_0
                  la           s5, region_0+1947 #start load_store_instr_stream_3
                  la           sp, region_0+1905 #start load_store_instr_stream_2
                  lbu          a2, -82(sp)
                  lbu          t0, 133(t1)
                  lwu          s2, -27(s5)
                  lb           s9, -298(sp)
                  lbu          a6, -25(s5)
                  sb           t2, -23(s1)
                  lb           t6, -99(t1)
                  ld           s11, -462(t1)
                  la           a7, region_0+846 #start load_store_instr_stream_4
                  sb           a1, -784(sp)
                  lh           a1, -54(a7)
                  lb           gp, -4(a7)
                  sb           tp, 27(a7)
                  lb           tp, -36(s5)
                  lb           s2, -34(a7)
                  lw           ra, -65(s1)
                  sh           s4, -27(s5)
                  lbu          a0, 310(t1)
                  lbu          s0, 3(s5)
                  lbu          gp, -1482(sp)
                  lh           s4, 64(a7)
                  sb           t4, -18(t1)
                  lbu          t3, 4(a7)
                  sh           t3, -65(s1)
                  sb           sp, 617(t1)
                  lbu          s8, -1043(sp)
                  sh           a0, 31(s5)
                  lh           s11, -40(a7)
                  lhu          ra, 788(t1)
                  lhu          a0, -127(s1)
                  lbu          zero, -1628(sp)
                  lhu          a1, -795(sp)
                  lbu          zero, -45(a7)
                  sb           t3, -75(s1) #end load_store_instr_stream_1
                  lbu          a3, -4(s5)
                  sb           ra, -861(t1)
                  sh           a6, -135(sp)
                  lbu          s11, 12(s5)
                  sb           a3, 49(s5) #end load_store_instr_stream_3
                  lbu          s7, -1157(sp)
                  sh           s11, -48(a7) #end load_store_instr_stream_4
                  sb           t1, -712(sp) #end load_store_instr_stream_2
                  lw           s8, 134(t1) #end load_store_instr_stream_0
                  la           sp, region_1+1893 #start riscv_hazard_instr_stream_4
                  lh           a1, -807(sp)
                  srliw        s2, a1, 27
                  c.srai       a1, 9
                  lbu          t3, -328(sp)
                  lb           t3, -630(sp)
                  lbu          s0, -1072(sp)
                  lbu          a1, -112(sp)
                  c.mv         a5, a5
                  lhu          t3, -27(sp)
                  divu         s0, t3, t3
                  c.addw       s0, s0
                  sb           s0, -1632(sp)
                  sh           a5, -11(sp)
                  ld           s5, -261(sp)
                  sltiu        a5, s0, -2038
                  lbu          a1, -1756(sp)
                  c.andi       a1, 9
                  mul          s5, s0, s0
                  lbu          s5, -1090(sp)
                  nop
                  sh           s5, -49(sp)
                  lb           s2, -1206(sp)
                  lb           s2, -472(sp)
                  lbu          s0, -496(sp)
                  sb           s0, -1328(sp)
                  srliw        s2, s5, 11
                  lb           a1, -804(sp)
                  lb           a1, -1785(sp)
                  lh           s0, 17(sp)
                  sh           a5, -337(sp)
                  sb           s2, -338(sp)
                  sh           s5, -603(sp)
                  lbu          a5, -349(sp) #end riscv_hazard_instr_stream_4
                  la           s1, region_0+1146 #start load_store_instr_stream_1
                  la           a7, region_1+903 #start load_store_instr_stream_0
                  lh           a5, -65(a7)
                  lbu          a1, -4(s1)
                  lb           a0, 76(a7)
                  lb           a6, -11(s1)
                  lh           zero, -121(a7)
                  lbu          sp, -15(s1)
                  lbu          a6, 110(a7)
                  lhu          s8, -14(s1)
                  lhu          sp, 43(a7)
                  lb           s9, 75(a7)
                  lb           gp, -13(s1)
                  sh           a3, 71(a7)
                  sw           gp, 101(a7)
                  lbu          s2, -12(s1)
                  lh           s4, 227(a7)
                  lb           s9, 11(s1) #end load_store_instr_stream_1
                  lb           a0, -36(a7) #end load_store_instr_stream_0
                  la           gp, amo_0+8 #start riscv_amo_instr_stream_8
                  la           s3, amo_0+40
                  la           s9, amo_0+48
                  amomin.d      s5, s8, (gp)
                  amominu.d     s6, s1, (s9)
                  amoor.w.aq    s11, s11, (s9)
                  amoadd.d.rl   t0, a7, (gp) #end riscv_amo_instr_stream_8
                  la           a5, region_1+825 #start load_store_instr_stream_0
                  la           s9, region_1+128 #start load_store_instr_stream_1
                  lb           s7, 115(a5)
                  lb           t1, -105(s9)
                  sb           a7, 245(s9)
                  sh           zero, -207(a5)
                  sb           tp, 179(s9)
                  sb           t1, 20(a5)
                  lhu          sp, 213(a5)
                  lh           sp, -43(a5)
                  lb           s2, 226(s9)
                  lb           s0, 17(s9)
                  lbu          gp, -112(a5)
                  sb           sp, 19(s9)
                  lb           t6, 97(a5)
                  lb           a6, 147(s9)
                  sb           zero, 139(s9)
                  sb           a0, 108(a5)
                  lbu          s7, 255(s9)
                  lbu          sp, 161(s9) #end load_store_instr_stream_1
                  sh           s6, 75(a5) #end load_store_instr_stream_0
                  la           sp, region_1+461 #start riscv_load_store_rand_instr_stream_17
                  addw         a0, zero, a1
                  sraiw        a3, a5, 2
                  sh           zero, 13(sp)
                  c.nop
                  c.mv         a5, s5
                  sltiu        t3, a5, -1696
                  c.lui        s9, 4
                  sh           t5, -59(sp)
                  addiw        ra, s3, 1407
                  lh           t1, -29(sp)
                  c.srli       a3, 15
                  c.or         s0, s0
                  sll          s3, t4, s3
                  c.and        a1, s1
                  remu         s5, s11, s1
                  divu         t6, t1, a1
                  sb           s7, 54(sp)
                  lbu          a1, -46(sp)
                  srlw         s4, t4, s1
                  sb           s2, 0(sp)
                  c.addiw      s8, -1
                  c.andi       a2, 25
                  c.srli       a2, 20
                  and          s5, s1, t1
                  sb           t4, -54(sp)
                  sltiu        s0, t3, -272
                  lb           a2, -33(sp)
                  sb           s6, 18(sp)
                  div          t4, a0, s1
                  c.andi       a1, -1
                  sra          a4, a0, t2
                  lbu          s5, -59(sp)
                  c.andi       a2, 6
                  c.addw       a2, a0
                  sh           t5, 29(sp) #end riscv_load_store_rand_instr_stream_17
                  la           sp, region_0+1304 #start riscv_load_store_hazard_instr_stream_6
                  lh           s6, -12(sp)
                  lb           t4, -12(sp)
                  c.and        a0, a0
                  sw           zero, -16(sp)
                  ld           s11, -16(sp)
                  sb           t5, -16(sp)
                  remu         s0, t1, t1
                  lbu          a5, 3(sp)
                  lbu          s4, -10(sp)
                  sb           ra, -10(sp)
                  sh           a7, -10(sp)
                  sltu         a4, a2, a7
                  lbu          a5, -10(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           a7, region_0+1820 #start load_store_instr_stream_0
                  sb           a1, 83(a7)
                  sw           s0, -1564(a7)
                  la           t1, region_0+1496 #start load_store_instr_stream_1
                  lb           t3, 0(t1)
                  lb           a2, -439(a7)
                  lb           a4, -537(a7)
                  sb           a6, -1115(a7)
                  lbu          s7, -7(t1)
                  sb           a6, -1403(a7)
                  sb           s2, 6(t1)
                  lbu          a6, -402(a7)
                  lb           s2, -4(t1)
                  lb           s11, 15(t1) #end load_store_instr_stream_1
                  sb           a7, -1420(a7) #end load_store_instr_stream_0
                  la           gp, region_0+364 #start riscv_load_store_rand_instr_stream_12
                  sh           a4, 480(gp)
                  mulhu        s0, a5, s1
                  sra          s8, s4, a0
                  divuw        s6, gp, s11
                  c.subw       a1, a0
                  lb           t6, 1007(gp)
                  lbu          t3, 367(gp)
                  lui          s11, 890863
                  divuw        zero, s3, tp
                  divuw        a0, s3, t2
                  lbu          tp, 369(gp)
                  c.and        a5, s0
                  sw           s6, 1436(gp)
                  c.xor        a3, a5
                  srliw        t4, s3, 23
                  lb           s9, 1404(gp)
                  mul          s4, zero, t3
                  c.srli       a3, 24
                  sw           ra, 56(gp)
                  sltu         sp, t1, t3
                  lb           t3, -200(gp)
                  mul          a3, t0, s5
                  c.lui        t4, 29
                  sll          a4, a5, s2
                  c.slli       s8, 3
                  lb           sp, 931(gp)
                  srliw        s11, a0, 21
                  sltiu        s0, ra, -946
                  and          a4, s7, s0
                  addw         a2, s4, a6
                  lh           s6, 196(gp)
                  sb           s10, 1630(gp)
                  slliw        t4, a7, 11
                  sb           s6, 1280(gp)
                  sra          s0, a7, t0
                  sb           s2, 578(gp)
                  sb           t0, 487(gp)
                  lbu          s9, 235(gp)
                  lb           tp, 115(gp) #end riscv_load_store_rand_instr_stream_12
                  la           gp, region_0+618 #start riscv_load_store_hazard_instr_stream_14
                  sb           a1, 183(gp)
                  sb           sp, 183(gp)
                  lh           s2, -164(gp)
                  sh           s8, 84(gp)
                  lbu          s3, 84(gp)
                  lbu          s3, -149(gp)
                  lb           s6, -149(gp)
                  lbu          a0, 245(gp)
                  lb           a6, -94(gp)
                  lb           s0, -94(gp)
                  lhu          a5, -94(gp)
                  lbu          t3, -94(gp)
                  ori          sp, t5, -1732
                  sb           s3, -161(gp)
                  sb           sp, 165(gp)
                  sb           a7, 165(gp)
                  sb           t6, 165(gp)
                  sb           ra, 165(gp)
                  lbu          tp, 165(gp)
                  lbu          t4, 165(gp)
                  lb           a2, -238(gp) #end riscv_load_store_hazard_instr_stream_14
                  la           t0, region_0+1209 #start riscv_hazard_instr_stream_9
                  sh           s4, -1(t0)
                  c.nop
                  lw           sp, 3(t0)
                  lw           a4, 3(t0)
                  lb           sp, 1(t0)
                  sb           s0, 16(t0)
                  lhu          s0, -13(t0)
                  lb           zero, 1(t0)
                  or           zero, s4, a4
                  mulhu        s0, sp, s0
                  lb           s4, 11(t0)
                  lbu          a4, 4(t0)
                  slli         sp, s4, 53
                  lh           a4, 9(t0)
                  c.slli       sp, 13
                  lb           tp, -6(t0)
                  sb           sp, 2(t0)
                  lhu          tp, -1(t0)
                  lbu          zero, -11(t0)
                  lbu          zero, 8(t0)
                  div          a4, zero, zero
                  sh           zero, -7(t0)
                  sb           sp, 13(t0)
                  sb           zero, 4(t0)
                  lh           s4, -3(t0)
                  lbu          s4, -14(t0)
                  lb           s0, 7(t0)
                  lb           s0, 6(t0)
                  or           zero, sp, tp
                  lb           s4, -13(t0)
                  xor          s4, s0, zero
                  lbu          zero, -11(t0)
                  remuw        tp, tp, a4
                  andi         tp, tp, 1603
                  lh           sp, -11(t0)
                  lb           s4, -4(t0)
                  lbu          a4, 8(t0) #end riscv_hazard_instr_stream_9
                  la           sp, region_0+1223 #start riscv_hazard_instr_stream_13
                  lui          a1, 149584
                  sb           tp, 22(sp)
                  lb           s11, -63(sp)
                  slli         a1, s11, 18
                  remuw        s11, s11, tp
                  addi         a1, a1, -1091
                  c.addi       t0, -1
                  addw         tp, s11, s4
                  or           t0, a5, tp
                  sb           s4, 17(sp)
                  remw         tp, t0, a1
                  and          a1, s11, tp
                  srlw         a1, s11, tp
                  sll          s4, a5, t0
                  c.xor        a1, a1
                  sb           t0, -49(sp)
                  lh           s11, -39(sp)
                  sb           tp, -54(sp)
                  lb           s11, -34(sp)
                  c.addiw      a1, 18
                  mulw         s4, a5, s4
                  lbu          a1, -30(sp)
                  slti         tp, a5, -948
                  sb           t0, -57(sp)
                  srli         a5, s4, 24
                  lb           s11, -60(sp)
                  lhu          tp, -29(sp)
                  slli         s4, a5, 47
                  mulw         s11, a5, t0
                  sub          s4, s4, s4
                  sra          tp, s4, tp
                  nop
                  lbu          a1, -32(sp)
                  sb           tp, 51(sp) #end riscv_hazard_instr_stream_13
                  la           s11, region_1+1824 #start load_store_instr_stream_1
                  la           s8, region_0+701 #start load_store_instr_stream_0
                  sb           s10, 53(s11)
                  sh           s3, -173(s8)
                  lbu          s6, 145(s8)
                  lbu          t1, 175(s8)
                  sb           gp, -35(s11)
                  ld           s3, 8(s11)
                  lbu          a4, 61(s11)
                  lhu          a2, 75(s8)
                  sb           s4, -37(s11)
                  lb           t1, -62(s11)
                  lbu          t1, -103(s8)
                  sb           a0, -57(s11)
                  lb           sp, -11(s11)
                  lbu          t1, 104(s8)
                  lbu          a3, 41(s11)
                  sb           t0, 59(s11) #end load_store_instr_stream_1
                  sb           s4, -126(s8) #end load_store_instr_stream_0
                  la           a0, region_0+1026 #start riscv_load_store_rand_instr_stream_2
                  srli         s6, ra, 23
                  div          s4, t2, s0
                  lb           s8, -191(a0)
                  lbu          a2, -256(a0)
                  c.andi       a1, 9
                  c.subw       a4, s0
                  lhu          tp, -112(a0)
                  rem          a4, a1, s1
                  sh           s10, -212(a0)
                  srli         a7, t3, 50
                  lhu          a5, -70(a0)
                  sb           a2, -155(a0)
                  remw         s7, a0, s4
                  lbu          s9, -107(a0)
                  sw           s2, -178(a0)
                  lb           s7, -33(a0)
                  lbu          ra, 117(a0)
                  lbu          a7, -145(a0)
                  divw         t0, t3, s11
                  lbu          zero, -137(a0)
                  c.add        s6, ra
                  lhu          a4, -208(a0)
                  lb           s4, 88(a0)
                  lb           s6, 255(a0)
                  sb           t0, 224(a0)
                  sllw         s7, t0, gp
                  sb           s8, -227(a0)
                  addi         s6, s10, -889
                  and          a6, a7, s2
                  lbu          zero, -249(a0)
                  c.andi       a2, -1
                  sraiw        s7, s8, 18
                  lbu          t3, 185(a0)
                  xor          tp, s7, t4
                  sd           t1, 102(a0)
                  lb           a4, 90(a0)
                  lwu          tp, 102(a0)
                  lbu          a5, 65(a0)
                  sb           a3, -23(a0)
                  c.andi       a3, 27
                  lui          a6, 293894
                  sraw         s7, s4, t2
                  lb           s8, -186(a0)
                  ori          s3, s3, 755
                  lb           zero, 128(a0)
                  c.add        a2, s0
                  lh           t3, 10(a0)
                  sb           ra, -85(a0) #end riscv_load_store_rand_instr_stream_2
main_50:          jal          s4, 17f
0:                jal          ra, 14f
1:                c.j          3f
2:                c.j          18f
3:                c.j          4f
4:                c.j          16f
5:                c.j          0b
6:                jal          t1, 10f
7:                jal          t1, 8f
8:                c.j          2b
9:                c.j          1b
10:               jal          ra, 12f
11:               jal          ra, 13f
12:               jal          a1, 19f
13:               c.j          5b
14:               jal          ra, 7b
15:               jal          t1, 9b
16:               jal          s7, 11b
17:               c.j          15b
18:               jal          t1, 6b
19:               divuw        s9, a2, t3
                  la           sp, region_0+136 #start riscv_load_store_hazard_instr_stream_13
                  c.swsp       t3, 12(sp)
                  c.lwsp       s11, 12(sp)
                  c.swsp       ra, 12(sp)
                  sw           a1, -12(sp)
                  lbu          a5, 5(sp)
                  lw           tp, -4(sp)
                  sb           s1, 15(sp)
                  lh           zero, 6(sp)
                  sw           s10, -4(sp)
                  sb           s8, -16(sp)
                  lh           t3, -16(sp)
                  sltu         a2, a5, s1
                  or           gp, a5, s0
                  lbu          s4, -16(sp)
                  sh           t6, -12(sp)
                  lhu          s1, -12(sp)
                  sb           s6, 15(sp)
                  lhu          zero, 2(sp)
                  sb           t3, 9(sp)
                  lb           zero, 9(sp) #end riscv_load_store_hazard_instr_stream_13
main_51:          jal          s4, 13f
0:                jal          t0, 9f
1:                jal          ra, 20f
2:                c.j          11f
3:                jal          t0, 10f
4:                c.j          18f
5:                jal          ra, 7f
6:                jal          t4, 21f
7:                jal          ra, 16f
8:                jal          ra, 26f
9:                jal          a0, 3b
10:               c.j          14f
11:               jal          ra, 27f
12:               c.j          23f
13:               c.j          15f
14:               c.j          5b
15:               jal          t1, 4b
16:               c.j          24f
17:               jal          t1, 29f
18:               jal          t1, 22f
19:               c.j          1b
20:               jal          ra, 28f
21:               c.j          0b
22:               c.j          12b
23:               c.j          25f
24:               jal          ra, 2b
25:               c.j          19b
26:               c.j          17b
27:               c.j          8b
28:               jal          ra, 6b
29:               remuw        a1, s4, s7
                  la           a5, amo_0+16 #start riscv_amo_instr_stream_3
                  la           a6, amo_0+8
                  amoswap.w.aq  tp, zero, (a5)
                  sraiw        sp, s4, 10
                  c.nop
                  amoadd.d.aq   t3, gp, (a5) #end riscv_amo_instr_stream_3
                  la           a7, region_1+1516 #start load_store_instr_stream_0
                  la           a2, region_0+234 #start load_store_instr_stream_1
                  sb           s6, -743(a7)
                  lhu          t6, 32(a2)
                  lw           t6, 22(a2)
                  lbu          a5, -63(a2)
                  sb           s3, -51(a2)
                  sb           a2, -730(a7)
                  lbu          s5, 29(a2)
                  sb           s10, -809(a7)
                  sb           t1, -1385(a7)
                  lbu          s9, 15(a2)
                  sb           t3, 467(a7)
                  lb           s6, -479(a7)
                  lb           a0, 3(a2)
                  sw           s9, 22(a2) #end load_store_instr_stream_1
                  sb           a6, -811(a7)
                  lb           a0, -407(a7)
                  sw           s3, -800(a7) #end load_store_instr_stream_0
                  la           a2, region_0+1192 #start load_store_instr_stream_3
                  lbu          t0, -201(a2)
                  la           a6, region_0+735 #start load_store_instr_stream_1
                  lb           sp, 230(a2)
                  lh           a4, 22(a2)
                  lb           s6, -230(a6)
                  sb           s3, 175(a2)
                  la           s8, region_0+1522 #start load_store_instr_stream_2
                  sw           s4, -204(a2)
                  lb           s11, 225(a6)
                  la           s5, region_0+244 #start load_store_instr_stream_0
                  lbu          s9, 99(s8)
                  sb           t2, 98(s8)
                  lb           s2, -248(a6)
                  lb           ra, -142(a6)
                  sb           a7, 23(s5)
                  lbu          s3, -109(a2)
                  lbu          sp, -164(s8)
                  sh           a1, 250(a2)
                  sb           s11, -204(a6)
                  sd           a1, -52(s5)
                  lb           tp, 252(a6)
                  lbu          zero, -1(a6)
                  sb           tp, 18(a6)
                  lbu          sp, 49(s5)
                  sb           t6, 6(s5)
                  sb           t1, 31(a2)
                  sb           s2, -23(s5)
                  lb           a3, -1(s5)
                  lb           s3, 52(s8)
                  lb           a0, -179(a2) #end load_store_instr_stream_3
                  sw           a2, -46(s8) #end load_store_instr_stream_2
                  lb           s4, 253(a6) #end load_store_instr_stream_1
                  lbu          a0, -63(s5)
                  lh           s1, -50(s5) #end load_store_instr_stream_0
                  addi         s1, zero, -9 #init loop 1 counter
                  sll          s2, s4, sp
                  sra          s3, s10, a4
                  c.or         s0, a5
                  divw         zero, s9, s8
                  c.srai       a3, 2
                  addi         sp, zero, 9 #init loop 1 limit
main_97_1_t:      slti         zero, s2, 1970
                  c.srai       a3, 2
                  addi         s1, s1, 2 #update loop 1 counter
                  nop
                  sll          s6, s4, t0
                  addi         s4, zero, 8 #init loop 0 counter
                  addi         a2, zero, -11 #init loop 0 limit
                  remuw        s8, s8, t5
                  srl          a7, a5, s0
main_97_0_t:      andi         a4, s0, 130
                  c.addi       s5, -1
                  addi         s4, s4, -5 #update loop 0 counter
                  add          a7, sp, s8
                  bge          s4, a2, main_97_0_t #branch for loop 0
                  bltu         s1, sp, main_97_1_t #branch for loop 1
                  slliw        s6, a7, 26
                  la           s2, amo_0+56 #start riscv_lr_sc_instr_stream_3
                  slli         a4, t3, 7
                  lui          t4, 390455
                  sll          zero, t3, s9
                  lui          t6, 654368
                  sra          a7, a1, s2
                  auipc        a2, 268851
                  lr.w          a0, (s2)
                  sltiu        zero, tp, 1977
                  xori         s1, s5, 1566
                  sllw         a5, t2, a7
                  lui          s0, 384412
                  sraiw        t4, s5, 26
                  mulw         s9, s6, tp
                  mul          ra, s1, t4
                  c.addi4spn   s1, sp, 848
                  c.subw       a0, a4
                  sc.d.aq       s11, a7, (s2) #end riscv_lr_sc_instr_stream_3
                  la           sp, region_1+1661 #start riscv_load_store_hazard_instr_stream_2
                  lbu          a2, 238(sp)
                  lbu          s4, 238(sp)
                  lb           t3, 0(sp)
                  sb           a5, -172(sp)
                  lb           s6, -144(sp)
                  lb           a3, 162(sp)
                  lh           s5, 159(sp)
                  sw           a4, 123(sp)
                  c.andi       a0, 7
                  lwu          s6, 123(sp)
                  sb           s0, 76(sp)
                  lbu          zero, 76(sp)
                  divw         s8, t3, s3
                  sra          t4, t1, a1
                  divw         a1, s5, t4
                  lbu          t4, 6(sp)
                  lbu          s11, 6(sp)
                  lbu          ra, -23(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           a7, region_0+1892 #start load_store_instr_stream_1
                  sb           ra, -179(a7)
                  la           t6, region_0+1661 #start load_store_instr_stream_0
                  sb           a6, -178(a7)
                  lhu          t1, -1(t6)
                  lbu          zero, 5(t6)
                  sb           t0, -14(t6)
                  sb           s0, -91(a7)
                  sb           t3, -10(t6)
                  lh           a4, 9(t6)
                  lbu          s9, -200(a7)
                  lbu          zero, -4(t6)
                  lb           s5, -60(a7)
                  sb           zero, 1(t6)
                  lb           s4, 11(t6)
                  lb           s8, -167(a7)
                  lhu          s0, -84(a7) #end load_store_instr_stream_1
                  lbu          a3, 0(t6) #end load_store_instr_stream_0
                  srlw         t4, s9, ra
                  c.slli       t1, 4
                  remu         a6, t6, t5
                  c.addi       s4, 6
                  srl          s6, s1, a0
                  nop
                  divuw        t0, zero, t6
                  addiw        zero, s3, 999
                  c.addi16sp   sp, 432
                  c.srai       a0, 25
                  remu         a0, s6, s3
                  bne          s11, s8, 28f
                  c.addi       a0, 23
                  c.add        t6, t0
                  c.add        tp, s7
                  rem          s5, s9, t1
                  c.addi16sp   sp, -16
                  srlw         a5, s11, s9
                  slli         t3, t0, 52
                  remu         s0, s5, s9
                  c.beqz       a3, 21f
21:               c.addi4spn   s0, sp, 576
                  sllw         sp, gp, a7
                  addiw        s8, t3, -847
                  and          s4, a3, t4
                  lui          a4, 222807
                  srliw        s3, a6, 13
                  c.and        s0, a1
28:               bge          a5, t5, 32f
                  lui          a1, 840022
                  sub          t1, s5, a1
                  addw         a6, s3, sp
32:               c.and        s1, s0
                  sllw         a3, s3, a3
                  sraw         t3, a6, s8
                  srlw         gp, a4, zero
                  c.addiw      s3, -1
                  c.lui        s7, 19
                  lui          s1, 637003
                  sra          ra, s2, ra
                  c.beqz       a5, 49f
                  c.mv         s6, s5
                  c.subw       a5, a1
                  c.addi16sp   sp, -16
                  and          s7, a0, t1
                  mulhsu       s0, s5, a7
                  c.or         a3, s1
                  c.bnez       a0, 64f
                  c.addiw      gp, 25
49:               c.mv         s1, ra
                  c.addi16sp   sp, 272
                  sllw         s7, a7, a0
                  and          t3, s8, sp
                  c.beqz       a5, 55f
                  sll          t1, t1, a7
55:               c.nop
                  sll          t3, a7, s7
                  sll          a5, a3, a6
                  lui          s1, 819472
                  xori         t1, a4, -48
                  srliw        s2, s5, 5
                  addi         s0, a2, 651
                  c.addiw      t1, -1
                  sraw         a2, s11, t3
64:               srai         s9, t4, 22
                  addw         t3, a7, t6
                  mulhu        a0, s11, s2
                  bge          t4, s11, 76f
                  divw         tp, s7, s9
                  blt          s4, t0, 83f
                  srai         s6, t2, 19
                  andi         s9, s1, 1444
                  div          a5, t4, t4
                  sll          s11, a4, s2
                  divuw        a6, s11, s7
                  nop
76:               addiw        t0, zero, 347
                  ori          tp, s7, -237
                  c.or         a3, a3
                  addw         s3, s8, s2
                  sraw         s2, s9, a3
                  srliw        t4, s4, 6
                  bgeu         a5, s3, 86f
83:               c.srli       a1, 6
                  c.addi16sp   sp, -16
                  bltu         tp, t1, 105f
86:               sltu         a0, s3, s2
                  c.add        s5, a1
                  addi         a3, s2, 381
                  slli         t1, a6, 3
                  srli         t1, a3, 38
                  c.andi       a5, 11
                  srliw        t4, s10, 10
                  remu         s0, t3, s6
                  c.and        a3, a0
                  xor          s7, a4, s9
                  sra          a2, s8, t5
                  c.xor        a0, s1
                  c.nop
                  mulhu        t6, t1, s11
                  srli         a3, a4, 6
                  sub          s8, t6, ra
                  slli         s5, s0, 1
                  mul          s9, s10, a1
                  mulw         t3, t5, t6
105:              c.sub        a4, a0
                  c.subw       a4, s1
                  c.lui        s2, 30
                  auipc        a3, 777026
                  div          a7, a3, t3
                  mulh         s2, s11, t1
                  c.subw       s1, s1
                  c.and        a2, a2
                  beq          t2, t6, 114f
114:              c.addw       a5, s0
                  remuw        t1, s2, t6
                  slli         s4, s0, 39
                  bne          s1, t0, 127f
                  slliw        s2, a1, 21
                  bltu         s11, t6, 133f
                  slliw        s9, s11, 12
                  c.nop
                  addiw        ra, a6, 1000
                  xori         t4, t4, 1223
                  c.mv         s9, s6
                  bltu         a4, a0, 129f
                  nop
127:              add          sp, a1, s0
                  beq          t2, zero, 143f
129:              c.lui        s8, 23
                  xori         a1, a6, 1094
                  bgeu         a2, a2, 147f
                  bgeu         s3, a0, 138f
133:              c.addi       a4, -1
                  sra          sp, a1, s4
                  c.beqz       a0, 145f
                  sllw         s7, s6, a6
                  srli         ra, t0, 59
138:              remuw        t4, sp, ra
                  beq          s0, sp, 148f
                  addiw        s6, s4, 554
                  addi         ra, a5, -1409
                  nop
143:              srliw        t6, s10, 23
                  c.subw       a1, a2
145:              c.and        s1, s0
                  blt          s3, sp, 152f
147:              c.andi       a2, -1
148:              c.srai       s0, 4
                  bne          s2, zero, 153f
                  divw         t3, t4, t4
                  lui          s0, 456693
152:              c.addi4spn   a0, sp, 448
153:              c.xor        a4, s1
                  div          t0, a2, s2
                  c.beqz       a3, 156f
156:              c.lui        a1, 30
                  remu         sp, sp, s10
                  c.lui        s7, 23
                  addi         t0, s11, 1204
                  remw         a4, s3, s5
                  c.addi       a0, -1
                  c.li         s2, 10
                  mulhu        t3, a5, t6
                  and          a0, t3, a4
                  srli         a3, ra, 45
                  mulhsu       a2, t4, t2
                  c.addi4spn   a4, sp, 496
                  sll          ra, t0, tp
                  slt          a7, gp, s0
                  bgeu         s5, s10, 173f
                  c.and        a4, a1
                  remuw        s9, s7, a5
173:              srli         a5, zero, 56
                  slt          s9, a5, zero
                  beq          t5, a2, 184f
                  subw         s1, s4, a5
                  mulhsu       s9, a6, s4
                  c.beqz       s0, 198f
                  divu         a7, tp, t6
                  ori          zero, a1, -924
                  xori         s8, s6, -412
                  remu         sp, sp, s8
                  nop
184:              mulhsu       ra, s3, s11
                  c.lui        s0, 5
                  c.srai       a0, 14
                  remw         tp, a7, a4
                  c.addiw      s3, -1
                  ori          t6, a7, 1876
                  c.addiw      s9, 26
                  mulhu        a4, s5, ra
                  bltu         s10, a6, 211f
                  sltu         zero, t2, s1
                  c.mv         a7, t2
                  ori          sp, s11, -990
                  mul          a6, tp, s9
                  mulhu        a7, s1, t1
198:              remw         a0, a6, s5
                  c.addiw      a2, -1
                  mulh         t0, a4, s4
                  c.subw       s0, a3
                  c.and        s0, a3
                  nop
                  beq          a3, gp, 210f
                  beq          t2, a6, 219f
                  slli         sp, t0, 5
                  c.nop
                  bltu         zero, s8, 218f
                  c.or         a1, a5
210:              c.xor        a3, a4
211:              c.srai       a4, 13
                  mulhu        s8, a4, t2
                  bge          s8, s10, 217f
                  subw         a6, s2, s5
                  mulh         t0, s6, tp
                  subw         s0, a1, s1
217:              c.addi       a0, 21
218:              c.subw       s1, s0
219:              sll          gp, t6, s7
                  remw         t3, s10, s7
                  auipc        a7, 167818
                  remuw        a5, a5, t4
                  mulh         a7, a6, s8
                  and          t0, t6, t0
                  mulw         t4, t5, s11
                  add          zero, s8, a7
                  addw         s5, s5, a2
                  c.slli       a6, 17
                  c.srai       a4, 18
                  c.addw       a3, a0
                  mul          s4, s5, sp
                  c.li         t1, 27
                  c.addi16sp   sp, 64
                  c.bnez       a5, 243f
                  slliw        tp, a4, 11
                  c.or         s1, a0
                  c.addi16sp   sp, 32
                  la           a6, amo_0+16 #start riscv_amo_instr_stream_10
                  amoor.d.rl    s11, a1, (a6) #end riscv_amo_instr_stream_10
                  srlw         s0, a6, t4
                  srli         a4, s4, 41
                  addi         zero, a0, 916
                  lui          s4, 835967
                  slt          a7, s0, t4
243:              c.srai       s1, 12
                  slli         a1, s9, 4
                  c.mv         a6, a2
                  sraw         a2, t6, a7
                  c.bnez       a3, 251f
                  mulw         s9, s2, a5
                  srl          a7, s11, t0
                  mulhu        a3, ra, a0
251:              addw         ra, t5, gp
                  bne          a6, t2, 255f
                  mulhsu       t0, a3, s3
                  bltu         s9, s11, 268f
255:              sraiw        t0, s11, 10
                  c.li         a3, 22
                  sllw         s2, s4, s8
                  sraw         a1, a2, s2
                  c.bnez       a4, 275f
                  divuw        a2, a6, s10
                  c.addw       a5, s1
                  srl          s1, t1, a2
                  c.mv         s1, s1
                  c.li         s2, 16
                  c.mv         a4, tp
                  mulhsu       s2, a0, s0
                  xori         s9, s2, 787
268:              sub          a0, s8, ra
                  c.addw       a4, a4
                  srliw        a5, s11, 23
                  remu         s7, t4, t2
                  c.or         a1, s1
                  divw         s8, s0, tp
                  srai         s3, a4, 27
275:              c.addi4spn   a2, sp, 304
                  bgeu         t3, s10, 291f
                  auipc        s0, 271734
                  mulhu        a4, sp, a6
                  sub          t6, s2, s1
                  c.srli       a4, 31
                  slt          a5, t1, t0
                  and          s8, a4, s1
                  c.or         s1, a2
                  srli         t3, s7, 23
                  c.addi4spn   a1, sp, 48
                  c.subw       s1, s1
                  c.or         a2, a1
                  remuw        ra, a2, s1
                  subw         a0, t2, t6
                  c.xor        a4, s1
291:              divw         s0, a6, s1
                  c.addiw      s1, 24
                  divuw        a3, t5, s10
                  c.or         a4, a4
                  c.andi       a2, -1
                  srai         t1, t6, 7
                  ori          t1, a6, -1987
                  c.addiw      s1, 16
                  c.xor        a0, a3
                  mulh         tp, a1, t1
                  sra          a6, t3, a5
                  c.li         t4, -1
                  remu         s1, a5, s11
                  slliw        a0, s11, 27
                  andi         t4, s3, 1547
                  c.lui        a7, 25
                  add          t3, zero, t1
                  c.subw       a3, s0
                  c.add        tp, s4
                  c.addw       s0, s0
                  srli         ra, a2, 28
                  sll          sp, s9, s7
                  c.mv         a3, s1
                  sllw         s11, s10, tp
                  c.subw       a1, a1
                  c.addi       s1, 18
                  div          gp, t0, tp
                  c.addi4spn   s0, sp, 128
                  or           zero, t2, a7
                  xori         a0, a7, 1714
                  c.addw       a5, a2
                  rem          a1, s10, t3
                  bne          t5, ra, 342f
                  c.and        a4, a3
                  c.li         s11, -1
                  c.subw       a1, a4
                  c.bnez       a5, 333f
                  div          t0, a0, a7
                  c.andi       s1, 3
                  srliw        tp, t3, 31
                  remu         s6, t1, s10
                  subw         s4, s1, zero
333:              c.srai       a1, 26
                  slli         t4, s0, 19
                  add          s5, s11, s1
                  sltu         a0, a3, t1
                  sltu         s5, a7, a5
                  or           sp, s8, a4
                  sraiw        a1, a4, 4
                  c.mv         s8, a7
                  c.bnez       a3, 345f
342:              mul          s7, s6, zero
                  c.addi       a0, -1
                  mulhu        s7, s5, a0
345:              beq          a6, a7, 347f
                  c.and        a1, a3
347:              c.slli       s6, 31
                  c.addiw      gp, -1
                  mul          t1, s8, gp
                  blt          s2, a5, 367f
                  sltu         a0, s0, s8
                  bne          s5, s9, 358f
                  c.mv         s0, a3
                  c.sub        a2, s0
                  c.add        s6, a4
                  andi         a4, sp, -1200
                  divuw        a4, a0, s4
358:              c.addw       a1, a2
                  sraiw        a7, t3, 3
                  nop
                  remu         a2, t2, gp
                  addw         zero, tp, a3
                  xori         s3, a3, -411
                  beq          t3, t5, 373f
                  remuw        s4, s0, s9
                  bgeu         a0, s2, 367f
367:              sra          a6, a7, a2
                  blt          a4, t0, 378f
                  c.addi4spn   a5, sp, 384
                  remu         a3, s10, t5
                  c.xor        s0, a5
                  c.nop
373:              addw         a1, a6, tp
                  subw         s3, t4, a0
                  divuw        s9, a1, s1
                  and          s0, a5, t1
                  sraw         a4, t5, tp
378:              c.li         s9, -1
                  sub          a5, sp, a4
                  mulhsu       zero, gp, a0
                  c.addi       t3, -1
                  bne          s4, s2, 383f
383:              xori         s11, t4, -5
                  remu         a5, t6, s11
                  srai         ra, ra, 31
                  xori         t6, s9, 1088
                  sllw         a2, t1, t0
                  c.and        a2, a1
                  c.subw       a1, a2
                  c.slli       t4, 22
                  bgeu         s9, a4, 405f
                  c.subw       s1, s1
                  bgeu         s0, s8, 413f
                  remuw        s5, s3, a6
                  bltu         a7, s4, 399f
                  remw         sp, s2, t2
                  sltu         a0, s5, a6
                  xori         a0, s4, -1080
399:              c.or         a3, a5
                  srli         s0, a6, 43
                  c.andi       a2, 7
                  c.add        t3, a2
                  slli         s2, a4, 41
                  or           s8, s9, s5
405:              or           a7, t1, gp
                  sraiw        s3, a5, 11
                  c.sub        s0, a0
                  c.lui        s8, 28
                  c.xor        a4, a3
                  remw         t0, t0, tp
                  c.beqz       a5, 415f
                  subw         a4, a4, s3
413:              c.subw       a2, a0
                  andi         s7, zero, 486
415:              c.sub        a0, a4
                  nop
                  xor          a1, s0, t4
                  addiw        sp, a7, -981
                  sraiw        t1, s11, 4
                  c.srli       a3, 13
                  srli         t1, a4, 3
                  bgeu         s0, t5, 431f
                  srlw         s9, a3, a6
                  andi         t0, s2, -481
                  lui          s2, 932110
                  slt          s2, s4, a5
                  slliw        a0, s1, 1
                  c.li         a0, -1
                  c.bnez       a1, 449f
                  c.andi       a2, -1
431:              sub          a0, a3, a3
                  xor          a0, a0, s4
                  beq          s2, t0, 434f
434:              slliw        a4, s6, 28
                  addiw        tp, sp, 1026
                  and          tp, a6, gp
                  andi         s11, s8, 1524
                  div          a4, s4, a2
                  c.li         a0, -1
                  c.andi       a4, 29
                  c.lui        a7, 13
                  c.addi16sp   sp, 496
                  andi         a0, a2, -219
                  c.addw       a0, a2
                  addw         s7, s4, zero
                  sllw         a3, a6, a7
                  addi         s8, a6, -1571
                  srl          t1, t3, a4
449:              srliw        a1, t5, 28
                  sll          gp, ra, sp
                  subw         s6, s2, t0
                  or           t3, a4, a5
                  blt          a3, sp, 463f
                  and          a1, s6, t6
                  c.lui        gp, 23
                  c.srli       a2, 3
                  remu         s5, t0, a3
                  mul          s9, gp, a4
                  subw         s7, sp, t0
                  addiw        a0, t5, -1673
                  c.subw       a0, s1
                  remuw        s11, s8, s8
463:              divw         s1, tp, s7
                  bgeu         a6, ra, 474f
                  c.beqz       a3, 474f
                  c.srli       a4, 11
                  blt          ra, s11, 484f
                  ori          sp, s2, 964
                  slti         a3, s3, -329
                  c.lui        s1, 20
                  srli         a1, s0, 27
                  mulh         s4, a7, s3
                  c.addw       a3, a2
474:              blt          a6, tp, 488f
                  c.andi       a2, -1
                  c.xor        a3, a5
                  sll          a1, s11, s5
                  auipc        a0, 957952
                  addw         t3, ra, t2
                  sll          s11, t3, tp
                  bgeu         s10, s3, 485f
                  c.li         s2, -1
                  sll          t4, s0, ra
484:              c.lui        a5, 26
485:              c.lui        t0, 23
                  mulw         sp, s9, zero
                  beq          s4, a3, 493f
488:              c.add        a1, s4
                  beq          a3, t2, 490f
490:              c.lui        s11, 7
                  srlw         a4, sp, a7
                  c.lui        t6, 5
493:              addiw        s8, s7, 1230
                  sltu         ra, t5, t0
                  sltu         a6, s7, tp
                  sra          s8, ra, s9
                  c.xor        a2, s1
                  andi         a1, s0, 900
                  ori          ra, ra, -1143
                  andi         t0, sp, -829
                  xori         a2, s8, -1652
                  c.or         a0, s0
                  bne          t2, tp, 522f
                  c.li         s8, 9
                  c.beqz       a3, 522f
                  nop
                  c.addi4spn   s1, sp, 336
                  auipc        a4, 758346
                  bltu         s9, s6, 518f
                  subw         s6, sp, zero
                  andi         s7, s2, 1842
                  srli         zero, t6, 37
                  slti         s9, s5, 1760
                  c.sub        s1, a1
                  sllw         s4, t2, tp
                  sll          s7, a0, a7
                  sraw         a7, gp, s10
518:              mulhsu       a1, a0, s2
                  divu         s2, t4, s0
                  mulh         s9, t4, s11
                  div          s0, a5, a5
522:              bgeu         tp, ra, 531f
                  add          s5, sp, s8
                  ori          a7, a4, 984
                  sraw         s6, t3, t3
                  bne          a6, a6, 535f
main_35:          jal          s4, 10f
0:                c.j          4f
1:                c.j          8f
2:                c.j          5f
3:                jal          ra, 6f
4:                c.j          12f
5:                c.j          11f
6:                c.j          9f
7:                jal          ra, 0b
8:                c.j          2b
9:                c.j          1b
10:               jal          t1, 7b
11:               jal          ra, 13f
12:               jal          ra, 3b
13:               c.nop
                  sllw         s7, a7, a2
                  c.mv         a6, s11
                  divu         s8, a5, a3
                  slt          s0, t4, s5
531:              divu         s9, t1, s0
                  c.nop
                  xor          zero, ra, a4
                  or           s5, s9, t3
535:              sllw         s7, a1, a2
                  c.and        a1, a0
                  bltu         t4, t6, 543f
                  slli         s5, s0, 6
                  and          s1, a0, s1
                  bge          a7, a4, 544f
                  remuw        a4, zero, s11
                  c.addi4spn   a4, sp, 96
543:              mulh         tp, zero, sp
544:              slliw        s0, tp, 9
                  c.addi16sp   sp, 64
                  nop
                  addw         s2, ra, a2
                  divuw        t4, s7, s4
                  c.nop
                  nop
                  c.subw       a4, a1
                  srai         a2, s1, 46
                  mulw         s1, gp, s3
                  c.subw       a1, s0
                  srli         ra, s10, 33
                  srli         a0, s0, 55
                  srliw        s3, s10, 31
                  divw         tp, t4, ra
                  srl          a6, t6, s0
                  ori          t4, s11, 1291
                  slli         a2, t0, 37
                  and          ra, s8, a2
                  addw         s8, s3, s0
                  mulh         t3, gp, t2
                  bge          sp, t3, 569f
                  addw         a6, ra, s5
                  bne          s0, t3, 570f
                  divw         s7, s1, a4
569:              sltu         s0, a6, sp
570:              addw         s11, zero, s1
                  sll          a5, t1, t5
                  add          gp, s4, a1
                  sllw         s4, sp, a4
                  addi         t3, tp, -1163
                  bne          t5, t0, 595f
                  remu         t4, s2, a3
                  xor          s7, tp, sp
                  c.xor        a3, a1
                  sraw         s0, a1, t3
                  c.slli       t0, 16
                  beq          t1, s8, 596f
                  c.bnez       s0, 588f
                  bge          a7, ra, 603f
                  andi         ra, a7, 83
                  c.xor        a0, s1
                  c.bnez       a5, 600f
                  srl          a0, a0, t5
588:              mul          t1, a4, s8
                  c.addi16sp   sp, 304
                  c.slli       t0, 21
                  c.addi       t0, 1
                  c.addiw      t3, -1
                  addw         zero, s3, t1
                  sub          s4, sp, t4
595:              divu         s11, tp, a1
596:              srliw        s7, gp, 20
                  c.sub        a0, a2
                  srli         t4, s10, 53
                  bne          s9, a4, 600f
600:              slt          s2, t1, a6
                  bltu         tp, gp, 611f
                  remw         a0, a1, s2
603:              sraw         a7, gp, a4
                  add          s3, s11, t6
                  c.addi16sp   sp, 128
                  srlw         s9, t5, s1
                  addw         s9, a5, s6
                  c.li         a3, 8
                  add          s6, s2, a3
                  sra          sp, s4, t2
611:              c.li         t6, -1
                  c.or         s0, a3
                  srai         gp, t6, 22
                  sltiu        s5, s6, 690
                  c.andi       s1, -1
                  lui          ra, 225326
                  subw         s8, a3, ra
                  sltiu        t4, s10, 370
                  mulhsu       t1, s6, s4
                  srli         sp, s11, 42
                  divuw        t3, sp, s2
                  addi         a4, s11, 1790
                  sraw         s3, t3, s9
                  sub          s8, s3, t6
                  divw         ra, t4, s9
                  c.bnez       a4, 636f
                  c.and        s0, a2
                  mul          a5, t6, a6
                  sll          gp, s6, sp
                  mulhu        a5, s1, zero
                  divuw        gp, a6, t0
                  c.add        ra, gp
                  sltu         a3, s6, s6
                  remu         s4, a0, s1
                  srai         a4, s6, 7
636:              andi         s0, t1, 435
                  sllw         a3, s3, s11
                  blt          sp, s5, 642f
                  slt          ra, a7, t5
                  c.li         a2, -1
                  c.subw       a0, a0
642:              c.add        a7, a5
                  mulw         a4, s1, a0
                  c.beqz       a4, 658f
                  sraw         a5, s7, s6
                  c.srai       a0, 3
                  c.and        s0, a3
                  c.beqz       s0, 654f
                  c.lui        s11, 22
                  c.slli       gp, 1
                  rem          s7, t6, s1
                  slt          t3, s1, a0
                  remu         s9, t6, a6
654:              srai         a5, s3, 20
                  mulhu        s6, s10, a2
                  c.andi       a0, -1
                  srli         a5, s9, 54
658:              addiw        s4, t5, 954
                  srli         a1, a2, 37
                  sra          s9, s3, t0
                  mulhu        s11, t0, a1
                  c.nop
                  c.bnez       a5, 677f
                  slliw        s6, s11, 3
                  c.nop
                  c.nop
                  mulw         s11, t0, sp
                  c.beqz       s0, 669f
669:              sraw         tp, t1, t2
                  subw         t3, ra, a6
                  divw         t1, s8, a2
                  mulhsu       t1, t5, s0
                  c.li         a7, -1
                  c.xor        a4, a3
                  mulw         a7, s6, a5
                  sltiu        s11, a7, 1219
677:              addw         s4, a7, sp
                  c.addw       a2, a3
                  c.addw       a1, a2
                  c.slli       s2, 4
                  c.nop
                  srai         s8, gp, 20
                  sltiu        t1, t6, 903
                  mulw         a0, t4, t2
                  add          a5, a7, s2
                  c.li         a5, -1
                  la           a7, region_1+742 #start riscv_load_store_rand_instr_stream_18
                  lbu          s0, -22(a7)
                  lb           gp, -154(a7)
                  sb           a7, 153(a7)
                  lbu          a1, -70(a7)
                  lw           s6, 154(a7)
                  sb           s7, -91(a7)
                  sb           s6, -59(a7)
                  c.srai       a4, 31
                  xor          sp, t3, a1
                  sb           s4, -190(a7)
                  lbu          t3, -152(a7)
                  c.addi16sp   sp, -16
                  lbu          s1, 103(a7)
                  c.srai       a4, 17
                  c.andi       a5, 16
                  lh           s8, 144(a7)
                  mulh         s5, t3, s2
                  sraiw        s3, sp, 18
                  sh           t4, -46(a7)
                  mulh         t6, s0, t1
                  divw         tp, sp, a0
                  c.nop
                  lbu          tp, -116(a7)
                  sb           t0, -159(a7)
                  sra          s0, s11, s11
                  lb           a0, -103(a7)
                  sb           s5, 46(a7)
                  sub          s6, zero, sp
                  and          s8, t2, zero
                  lbu          t0, -249(a7)
                  c.andi       a5, 0
                  remu         s3, s10, zero
                  sb           a3, -160(a7)
                  sb           s8, 123(a7)
                  c.addi16sp   sp, -16
                  lb           a5, 229(a7)
                  sb           t3, -53(a7)
                  c.srai       a1, 21
                  sb           s5, -51(a7)
                  c.add        a3, gp
                  lbu          t4, 116(a7)
                  sb           a2, -254(a7)
                  lbu          s1, -230(a7)
                  lbu          s6, -253(a7) #end riscv_load_store_rand_instr_stream_18
                  rem          t3, a5, t2
                  mulhu        s0, sp, a3
                  sltiu        s3, s2, -1409
                  srli         a6, s6, 56
                  remu         sp, t0, gp
                  c.li         a1, -1
                  sub          sp, s0, s8
                  c.bnez       a0, 703f
                  sltiu        t1, s2, 787
                  slli         zero, s11, 11
                  c.lui        s5, 18
                  c.beqz       s0, 702f
                  srlw         s1, t0, t5
                  c.or         a4, a1
                  srl          t0, s2, a3
702:              c.bnez       a1, 719f
703:              c.or         a1, a0
                  rem          s11, a4, a2
                  sltiu        s4, s2, 1163
                  sllw         s1, a2, a2
                  blt          t0, a6, 711f
                  divw         s11, t6, a0
                  slt          s7, a3, s6
                  srl          sp, s11, a1
711:              c.and        a4, a5
                  c.and        s1, s1
                  blt          s0, tp, 729f
                  slli         gp, s8, 52
                  c.addi4spn   a3, sp, 320
                  or           s6, s0, a3
                  srlw         a0, s7, a5
                  c.bnez       a5, 728f
719:              slli         ra, a1, 49
                  divuw        a1, s10, s11
                  c.srli       a2, 12
                  ori          s0, s1, 803
                  remuw        s1, s8, s9
                  bne          s11, ra, 726f
                  c.addw       s0, a2
726:              slti         s2, t6, -766
                  bgeu         t0, gp, 728f
728:              slli         t6, s9, 25
729:              addiw        s4, s2, -1752
                  slti         s0, s0, -1770
                  c.or         s1, a1
                  c.bnez       s0, 741f
                  addi         gp, a2, -73
                  sltu         a7, zero, t0
                  c.or         a3, a0
                  and          gp, a6, a6
                  slliw        gp, s9, 20
                  mulhsu       a6, s11, s4
                  mulhsu       s8, s0, a1
                  c.and        a5, s1
741:              sraiw        a1, a5, 17
                  div          s1, t1, s6
                  c.mv         t1, s4
                  bltu         gp, ra, 745f
745:              c.add        s2, s7
                  srl          a7, tp, a6
                  bge          ra, s8, 767f
                  c.add        ra, a3
                  auipc        a1, 109732
                  mul          a3, s1, t2
                  sra          t4, s11, t4
                  slli         s3, a6, 37
                  srl          a0, t5, a3
                  blt          a7, zero, 763f
                  slt          a6, a3, t0
                  mulhsu       s9, s0, gp
                  sllw         s3, s6, s6
                  c.mv         t4, t2
                  c.srli       a3, 4
                  nop
                  c.addi       s6, 26
                  or           a3, t0, s1
763:              mulw         s6, zero, t0
                  c.bnez       a4, 770f
                  bgeu         t2, s2, 785f
                  c.add        t4, s0
767:              sllw         a3, s8, a2
                  srai         t0, ra, 58
                  bne          gp, sp, 775f
770:              bltu         s7, sp, 787f
                  sll          a5, ra, t4
                  c.xor        a1, a4
                  mulhsu       s3, s4, t6
                  beq          s7, s1, 778f
775:              srliw        a2, s8, 1
                  lui          s0, 824860
                  c.or         a4, a5
778:              lui          a0, 241820
                  sra          a1, t1, tp
                  remw         tp, gp, zero
                  xori         a6, t2, 1062
                  srliw        t6, s2, 13
                  bge          gp, s3, 784f
784:              srliw        a0, ra, 11
785:              sll          gp, s0, s3
                  remu         s8, s1, t3
787:              auipc        a7, 243976
                  c.andi       a4, -1
                  c.beqz       s0, 798f
                  c.sub        a0, a5
                  c.or         a3, s1
                  addi         t1, a2, -633
                  sllw         a2, s7, s0
                  c.beqz       a4, 808f
                  mulhsu       s8, s1, s1
                  c.nop
                  bgeu         a6, t4, 811f
798:              c.addi4spn   a0, sp, 784
                  c.addi16sp   sp, -16
                  mulhu        t6, zero, a7
                  divu         s7, s5, s1
                  addi         s5, s11, -1223
                  remw         t3, s1, a6
                  sllw         a4, s3, t1
                  sraw         a5, s2, s11
                  mulhu        s6, sp, ra
                  mulh         s4, s10, a5
808:              c.li         tp, -1
                  xor          gp, a7, t1
                  bne          a3, s5, 814f
811:              sra          ra, ra, s6
                  slti         ra, s10, -1617
                  mul          s4, s11, a5
814:              nop
                  c.slli       s5, 24
                  bgeu         t3, s6, 826f
                  divu         s4, tp, s5
                  mulh         t6, s1, s4
                  xori         t0, sp, 1533
                  sra          ra, s0, a6
                  and          a0, t4, t5
                  nop
                  c.lui        s5, 15
                  c.addw       a0, a3
                  c.subw       a4, a2
826:              mulh         a1, t0, tp
                  c.addw       s1, a4
                  ori          a5, t4, -1883
                  c.lui        a0, 7
                  c.li         s7, 25
                  sll          gp, a3, a1
                  slt          sp, sp, s4
                  nop
                  c.and        a1, a2
                  bne          t6, s1, 837f
                  sraiw        a3, a0, 5
837:              mul          s9, s7, t2
                  srai         s7, s6, 15
                  blt          s1, t6, 855f
                  sub          s2, s10, a4
                  mulw         ra, s3, a0
                  c.and        a5, a3
                  c.li         t0, 26
                  addiw        s0, s2, 648
                  xori         s11, sp, 1960
                  c.beqz       s1, 863f
                  c.addiw      s6, 24
                  subw         t4, tp, s6
                  sll          s3, a5, s9
                  xori         s4, a0, -1692
                  c.lui        s1, 8
                  sraw         s8, a4, s2
                  beq          s4, t3, 867f
                  c.and        a1, a1
855:              and          s0, s4, t0
                  srai         gp, s0, 38
                  addiw        a1, tp, -1133
                  bltu         a1, t0, 877f
                  c.and        a5, a2
                  slti         t4, s11, 1732
                  xor          s9, zero, t5
                  xori         s3, s10, 950
863:              c.addw       s1, a4
                  c.beqz       s0, 868f
                  or           gp, s9, tp
                  srliw        s8, a7, 0
867:              c.subw       a5, s0
868:              c.beqz       a2, 871f
                  mul          ra, a4, s2
                  srlw         s2, a3, s0
871:              xori         a4, s11, -1095
                  nop
                  and          s2, s8, ra
                  c.slli       a6, 30
                  c.bnez       a1, 879f
                  beq          s9, t3, 891f
877:              divuw        s4, a5, a5
                  c.lui        s3, 15
879:              c.beqz       a4, 889f
                  sraw         t1, t5, sp
                  divu         a1, s8, s0
                  c.and        a1, a4
                  mul          a4, ra, s4
                  c.and        a5, s0
                  c.li         s9, -1
                  divw         t0, t3, s7
                  slti         s4, tp, 756
                  srl          s2, s11, t5
889:              or           a5, tp, t1
                  mulh         a0, t3, t1
891:              nop
                  c.add        a7, a1
                  or           a1, a6, t5
                  bgeu         s10, a1, 903f
                  c.subw       a3, s1
                  auipc        t1, 13918
                  slt          t3, t5, s0
                  and          s9, a2, s11
                  sub          t1, zero, sp
                  c.and        a1, s0
                  sltu         ra, s11, a6
                  beq          a1, t0, 912f
903:              auipc        s11, 542920
                  c.sub        s1, a2
                  bgeu         ra, t4, 909f
                  c.addi       tp, 11
                  div          zero, t4, t6
                  c.sub        a3, s1
909:              sllw         ra, s5, s11
                  sltiu        ra, s6, -114
                  sub          tp, ra, s10
912:              mul          a6, ra, s8
                  sltiu        a3, s9, 1438
                  beq          a6, s6, 920f
                  srliw        s1, s4, 17
                  c.addi       s2, -1
                  lui          s0, 335599
                  c.andi       s0, 26
                  c.srai       a1, 8
920:              subw         s8, ra, a5
                  bge          s6, t6, 930f
                  div          s9, a6, a0
                  c.and        a1, a2
                  sub          a4, s4, t2
                  ori          a1, s5, 269
                  c.or         a1, a3
                  sltiu        a2, t6, -1993
                  div          a4, t0, gp
                  srlw         a4, s5, sp
930:              sltiu        t3, s4, -1213
                  c.beqz       s0, 951f
                  sll          a6, a6, sp
                  addw         a1, t6, s4
                  xor          s0, t6, s11
                  mulw         zero, t3, s7
                  c.li         a4, -1
                  beq          a5, s6, 943f
                  bltu         s9, a4, 948f
                  c.addw       a1, a3
                  srl          s6, zero, s7
                  xori         s9, t1, -1247
                  sra          zero, t4, a3
943:              remw         a6, zero, s1
                  c.bnez       s1, 959f
                  la           t4, region_0+209 #start riscv_load_store_hazard_instr_stream_16
                  lb           s11, -64(t4)
                  c.andi       a0, 14
                  sb           s0, -64(t4)
                  sb           s0, -46(t4)
                  sb           t1, -46(t4)
                  sb           s7, -46(t4)
                  lb           s1, -46(t4)
                  lb           a3, -46(t4)
                  lb           a6, -46(t4)
                  lb           s6, -46(t4)
                  lb           a1, 30(t4)
                  lb           t6, 30(t4)
                  lb           tp, 30(t4)
                  lb           t1, 0(t4)
                  xori         s1, s11, 1457
                  sb           gp, 0(t4)
                  sb           a0, 0(t4)
                  c.addi4spn   a3, sp, 496
                  sb           s11, 0(t4)
                  lbu          a5, 56(t4)
                  lb           s5, 6(t4)
                  sb           a1, 6(t4) #end riscv_load_store_hazard_instr_stream_16
                  sraiw        a3, a1, 26
                  auipc        a4, 293692
                  c.addi       a2, 11
948:              sllw         sp, a0, s1
                  remuw        a4, t3, ra
                  blt          a1, t3, 964f
951:              srai         s11, s4, 16
                  sll          a6, a4, t6
                  c.srai       s0, 9
                  nop
                  beq          t1, a6, 969f
                  div          a3, t5, t2
                  remw         t0, zero, t5
                  andi         ra, a3, 93
959:              mulhu        t4, t4, ra
                  srai         a5, t0, 42
                  lui          s2, 664568
                  addiw        gp, s11, -604
                  xori         s5, a0, 1294
964:              bne          a2, a4, 973f
                  sub          zero, ra, s2
                  divu         s5, tp, a0
                  c.addi       s8, -1
                  remw         s0, s5, a7
969:              sub          s3, t3, t1
                  c.addi4spn   s1, sp, 752
                  srai         gp, t4, 39
                  remu         a2, a1, s2
973:              rem          s1, a3, tp
                  srai         s7, a6, 35
                  addiw        s0, s6, 916
                  slti         zero, gp, -1774
                  mul          s11, tp, a2
                  beq          s2, t1, 997f
                  bltu         a6, s9, 985f
                  mulw         a6, zero, t1
                  c.addw       s0, a0
                  divuw        a4, s7, tp
                  c.li         s4, -1
                  slt          a7, a3, s2
985:              c.subw       a5, s1
                  slli         s4, a1, 10
                  mul          s4, s5, s11
                  c.srli       a1, 7
                  remw         sp, a6, t5
                  and          a1, a4, sp
                  lui          ra, 428999
                  xori         a5, t5, -1935
                  c.addi       s3, 9
                  c.andi       a3, 5
                  and          ra, a7, t4
                  c.addi       tp, -1
997:              bltu         a3, a1, 1013f
                  sra          s7, t0, s1
                  c.li         ra, 18
                  sllw         s2, a7, zero
                  mul          a2, a3, a2
                  slli         t4, tp, 12
                  bge          s0, t4, 1012f
                  slli         a5, s6, 60
                  c.srai       a5, 2
                  xor          s3, s11, tp
                  nop
                  nop
                  lui          a6, 290081
                  sll          s11, t2, a3
                  nop
1012:             c.beqz       a3, 1013f
1013:             c.addiw      s5, -1
                  addi         a5, a5, -1720
                  mulw         s8, s5, s8
                  c.or         s0, a5
                  sraiw        a4, t0, 20
                  c.addi       t4, -1
                  mulhu        s0, t2, a7
                  c.srai       a5, 2
                  remu         gp, s5, t1
                  mul          a1, t3, s4
                  sllw         s9, s4, s10
                  divw         a4, zero, tp
                  mulw         s1, s4, a3
                  slli         a1, a3, 40
                  sltiu        ra, s6, -1915
                  remuw        a0, a7, a2
                  ori          s0, s6, 875
                  slti         s8, a2, -824
                  srai         t1, t5, 18
                  bne          t0, s5, 1052f
                  lui          a3, 306962
                  c.addiw      a6, -1
                  c.nop
                  bne          a2, s5, 1046f
                  divu         t3, a5, gp
                  c.slli       a1, 17
                  or           gp, a4, a3
                  bge          s6, t5, 1044f
                  addiw        s2, t2, -1850
                  divu         t4, a6, zero
                  c.bnez       s1, 1053f
1044:             sll          s5, a1, a6
                  c.xor        s1, a1
1046:             or           a2, a5, t3
                  c.srai       a0, 11
                  srliw        a6, a6, 3
                  slliw        s5, t4, 9
                  lui          a0, 305812
                  xor          a6, a0, a5
1052:             c.srli       s0, 2
1053:             sraiw        a4, sp, 24
                  sraw         zero, s11, a6
                  sll          s3, s3, tp
                  c.bnez       a0, 1073f
                  c.add        s0, a4
                  mulhsu       t4, a2, s8
                  addi         s0, t5, 1215
                  subw         s0, sp, s4
                  srliw        t0, t3, 22
                  nop
                  lui          a7, 30977
                  c.addi4spn   a1, sp, 16
                  sllw         s3, a1, tp
                  c.addiw      a7, 20
                  addw         s11, a4, a4
                  addw         ra, s7, t1
                  srliw        a7, s8, 31
                  auipc        s1, 908792
                  sraw         zero, s9, s2
                  c.srai       s1, 3
1073:             c.xor        a4, a0
                  srlw         t3, ra, a2
                  addiw        t6, a4, 1237
                  c.xor        a2, a5
                  addi         sp, a0, -682
                  mulhsu       t1, t6, s7
                  c.mv         s3, a3
                  srli         s6, s0, 35
                  remw         tp, t6, t6
                  c.beqz       s1, 1083f
1083:             addw         gp, s10, a4
                  sltu         a6, s7, s2
                  xor          a3, s4, s6
                  remw         tp, a7, s1
                  c.addw       s0, a2
                  sllw         a2, t0, t5
                  c.andi       s1, 8
                  c.add        a7, a5
                  c.or         s0, a5
                  mulhsu       s6, a5, a0
                  c.andi       s1, -1
                  mulw         zero, zero, t4
                  and          a3, zero, s9
                  slti         a5, a6, 1521
                  c.andi       a2, 14
                  srlw         s2, t6, t2
                  mulw         s4, t2, s0
                  c.nop
                  addi         s0, s9, -346
                  slli         t0, t2, 10
                  addiw        gp, s5, 1976
                  c.and        a1, s1
                  c.addi4spn   a1, sp, 96
                  add          s6, s9, t1
                  srliw        a6, a0, 6
                  srliw        t6, t0, 14
                  c.li         a3, 2
                  c.nop
                  c.addi16sp   sp, 96
                  xori         t3, t5, 2035
                  blt          tp, t0, 1117f
                  auipc        s6, 990506
                  and          s2, a0, a7
                  bltu         t6, a3, 1133f
1117:             or           t1, sp, s3
                  sraw         s5, s10, a3
                  c.xor        a4, a0
                  divuw        t0, a4, a0
                  or           s6, a7, t2
                  ori          s7, s4, -979
                  divw         tp, zero, gp
                  remuw        tp, t2, s9
                  addw         s4, s11, t3
                  divu         s9, s4, s6
                  sub          a3, t2, t3
                  addi         s6, s6, -1505
                  sllw         s9, a0, a5
                  and          t6, t4, gp
                  or           t3, a1, s9
                  c.and        a0, a0
1133:             sllw         a1, gp, t2
                  c.addi       a5, -1
                  c.addi       t3, 6
                  c.addi       t4, -1
                  and          s7, s9, t0
                  sltiu        t4, s5, -1458
                  subw         s9, a0, a2
                  c.or         s0, a5
                  auipc        gp, 355134
                  divuw        s8, t1, s6
                  add          a7, ra, ra
                  c.addw       a2, a0
                  xori         a1, s7, -737
                  c.addiw      tp, 23
                  c.li         s1, 16
                  bltu         t4, s4, 1150f
                  c.slli       t6, 8
1150:             remuw        a6, a5, tp
                  xori         t4, t4, 1917
                  c.lui        a2, 3
                  mul          a4, t4, zero
                  c.addi       s4, -1
                  rem          s3, ra, a0
                  auipc        s9, 478586
                  mulw         gp, t5, t1
                  srli         a3, s3, 26
                  addw         s7, s5, t0
                  xori         s3, t4, 1024
                  remuw        a3, s3, a0
                  addiw        sp, s9, 765
                  sra          a3, t1, s8
                  c.and        s1, a5
                  c.slli       s3, 20
                  c.addi4spn   a4, sp, 320
                  c.srli       a4, 31
                  c.subw       a2, a0
                  srlw         zero, a4, s1
                  or           a0, a4, a2
                  c.srai       a5, 26
                  divw         a0, a7, a4
                  c.addw       a5, s0
                  c.lui        a0, 29
                  divu         t1, s4, tp
                  c.sub        a2, a4
                  c.addi4spn   a1, sp, 496
                  c.sub        a2, a1
                  sltiu        a2, s7, -220
                  bne          t1, a2, 1186f
                  c.lui        t4, 25
                  mulh         a4, t5, t1
                  c.li         s4, -1
                  rem          a5, gp, a6
                  c.nop
1186:             c.mv         a3, s0
                  slt          tp, s6, a7
                  addiw        t1, a2, 612
                  c.srai       a1, 1
                  c.or         a5, a5
                  mul          a3, t1, s7
                  or           tp, s0, t5
                  divw         a3, a3, a7
                  slli         a4, a5, 58
                  slli         t1, t2, 18
                  c.srai       s1, 28
                  c.andi       a1, 16
                  subw         a3, a4, t3
                  c.xor        a1, a0
                  addiw        s0, s6, -1387
                  sltu         sp, a2, t3
                  c.xor        a5, a0
                  c.addw       s1, s1
                  sub          a2, s0, a6
                  c.lui        gp, 20
                  blt          t0, t6, 1209f
                  bne          a0, s2, 1211f
                  andi         a1, s7, 1377
1209:             c.addw       a4, a5
                  divuw        t1, a4, t0
1211:             and          a6, gp, gp
                  c.add        s0, s10
                  addw         s1, t1, a7
                  c.srli       a1, 7
                  rem          t4, t3, s6
                  remuw        a5, a3, sp
                  slti         a7, s5, -1434
                  c.mv         a5, s11
                  rem          s5, sp, sp
                  sltiu        s5, a7, 1781
                  srai         t3, s8, 25
                  c.beqz       a3, 1226f
                  addi         s1, t4, -1784
                  slt          t3, s9, t1
                  mulhsu       gp, a6, a1
1226:             add          t0, s2, a3
                  mul          s3, s0, s0
                  add          s1, t4, t5
                  sltiu        tp, a6, 1894
                  c.add        s1, t4
                  divuw        t6, a4, t5
                  divuw        sp, t5, a7
                  c.add        ra, s9
                  c.sub        a5, s1
                  xor          ra, s0, s4
                  bgeu         a0, t1, 1250f
                  c.lui        s4, 9
                  remu         a5, t2, s5
                  remu         s2, s8, tp
                  c.add        a6, s4
                  srli         a3, s7, 52
                  c.srai       a0, 28
                  rem          t3, a6, t5
                  sraiw        s8, s1, 8
                  add          a1, s7, t6
                  sraiw        s11, tp, 22
                  xori         a0, a6, -1942
                  mulhsu       a2, a7, t1
                  srl          a1, t6, s1
1250:             mul          a5, s10, tp
                  bge          s9, s0, 1252f
1252:             c.andi       a3, 20
                  addiw        sp, s2, 704
                  c.nop
                  sraiw        t4, s5, 31
                  c.subw       a2, a0
                  addiw        t4, s5, 1199
                  auipc        a6, 929037
                  sub          ra, s3, s11
                  c.addi16sp   sp, -16
                  sraw         s2, s6, a6
                  beq          t6, t1, 1266f
                  c.li         tp, -1
                  mulw         gp, a0, a1
                  c.bnez       a4, 1274f
1266:             sltiu        s2, tp, 646
                  sraiw        s6, t0, 20
                  c.nop
                  c.subw       a1, s1
                  sll          s0, tp, tp
                  c.addw       a1, a0
                  slt          t4, s9, s2
                  or           s3, t0, ra
1274:             remu         a0, t5, s10
                  lui          s11, 492068
                  bltu         s7, a2, 1285f
                  auipc        a4, 360251
                  ori          a6, zero, -974
                  c.or         a1, a2
                  slli         s0, t4, 35
                  slliw        s4, s5, 19
                  xori         s11, s10, -1104
                  beq          t2, a2, 1293f
                  c.addi       tp, 4
1285:             c.nop
                  bgeu         a0, t2, 1290f
                  c.lui        a4, 23
                  auipc        s2, 701894
                  mulh         t0, t1, s11
1290:             c.xor        a3, a2
                  blt          t6, a5, 1295f
                  remu         s4, sp, s3
1293:             div          a0, t3, a3
                  mulhsu       tp, s3, a3
1295:             remw         a1, s0, a3
                  xor          a3, s7, s7
                  mul          s1, t3, s4
                  srliw        s3, a3, 10
                  c.xor        a1, s1
                  divu         s6, s9, t6
                  la           sp, region_0+1332 #start riscv_load_store_hazard_instr_stream_12
                  lbu          s4, -25(sp)
                  lhu          a6, -36(sp)
                  lh           t6, -36(sp)
                  lbu          s9, 59(sp)
                  lb           tp, -12(sp)
                  lhu          t0, 30(sp)
                  sh           s2, 30(sp)
                  ld           a6, -52(sp)
                  sb           zero, 62(sp)
                  ld           s11, 44(sp)
                  c.swsp       t1, 44(sp)
                  lwu          s5, 44(sp)
                  ld           s7, 44(sp)
                  lb           s3, 58(sp)
                  lbu          s7, 58(sp)
                  c.addw       a1, a0
                  sb           a6, -47(sp)
                  lb           a5, -47(sp)
                  sw           t0, -32(sp) #end riscv_load_store_hazard_instr_stream_12
                  slti         a5, s3, -1002
                  c.or         a5, a5
                  c.addi       gp, -1
                  add          s3, s0, a7
                  c.addi4spn   a1, sp, 384
                  c.add        a5, t0
                  srai         sp, a6, 24
                  xor          s3, s11, s9
                  c.add        a6, ra
                  c.addi4spn   a5, sp, 448
                  sltiu        tp, a4, -251
                  remu         t0, a1, zero
                  remw         a1, ra, s10
                  c.addiw      s5, 15
                  xori         t3, s2, 646
                  subw         s7, s6, t6
                  c.addw       a3, a2
                  beq          a0, a2, 1321f
                  c.nop
                  addi         a7, t3, -212
1321:             c.bnez       a4, 1325f
                  c.addi       gp, -1
                  sltiu        a7, gp, -1778
                  and          a1, t6, a3
1325:             divu         t6, a1, s10
                  c.bnez       a3, 1341f
                  bgeu         s6, t3, 1328f
1328:             remw         s4, a2, a3
                  bne          t4, s6, 1346f
                  lui          sp, 963685
                  srl          s3, zero, a3
                  sraiw        sp, a3, 24
                  c.nop
                  c.addi4spn   a5, sp, 640
                  mul          s3, s1, a3
                  c.slli       s4, 21
                  sra          a5, s11, ra
                  mulhsu       t6, s1, s11
                  c.srai       a1, 23
                  sltu         s3, a0, gp
1341:             c.sub        a1, s1
                  c.or         s0, a0
                  auipc        t3, 1016320
                  c.nop
                  c.subw       a4, a1
1346:             c.sub        a5, a2
                  nop
                  c.addi16sp   sp, -16
                  srliw        a2, gp, 27
                  c.subw       a3, a5
                  andi         a7, a7, -1267
                  divw         s6, s3, t4
                  c.addi16sp   sp, 48
                  c.addi16sp   sp, -16
                  beq          t1, t2, 1364f
                  c.addi16sp   sp, -16
                  ori          t1, s1, -1026
                  mulh         s7, a3, a2
                  mulh         s5, t1, s9
                  c.bnez       s1, 1364f
                  and          a5, t4, s8
                  c.addi4spn   a4, sp, 240
                  sraw         s8, s7, a0
1364:             rem          s4, s2, s0
                  c.addi16sp   sp, -16
                  srli         t3, a0, 3
                  addiw        s5, a0, 839
                  ori          s11, ra, -1774
                  c.andi       a2, 29
                  nop
                  addi         zero, s1, 1264
                  slti         t4, s2, 595
                  lui          tp, 540411
                  slli         s6, gp, 33
                  rem          zero, a6, s0
                  srli         s8, t3, 36
                  c.addi4spn   a2, sp, 448
                  sltu         t0, s9, t6
                  c.srli       a5, 23
                  srai         zero, t4, 0
                  mulh         zero, zero, sp
                  auipc        t3, 157605
                  srli         ra, s7, 14
                  addi         a7, s0, -1266
                  sraiw        s0, s9, 28
                  sllw         s0, s1, a6
                  nop
                  addw         t3, t5, sp
                  remu         ra, t0, s1
                  c.and        s0, s1
                  c.addi       s11, 8
                  bge          gp, a3, 1398f
                  addi         a7, t6, 1533
                  sra          sp, s8, t2
                  sltiu        a5, a6, -781
                  c.addw       a3, a4
                  remw         s2, sp, ra
1398:             sub          s11, a7, t2
                  srli         tp, t0, 44
                  mul          sp, ra, s7
                  divw         sp, zero, a3
                  sraw         tp, a7, gp
                  sltiu        s8, sp, -67
                  subw         s0, a5, a3
                  addw         s6, t2, sp
                  addiw        a3, a4, -604
                  c.addiw      s1, -1
                  srl          s8, a0, s11
                  andi         s1, t1, 1595
                  c.addi       a6, 31
                  andi         t0, s11, 1052
                  c.srai       a4, 26
                  xori         zero, a6, -1894
                  divw         a6, a3, s9
                  addw         ra, a6, s1
                  c.subw       a0, a3
                  c.mv         sp, s7
                  beq          a4, zero, 1424f
                  c.addi4spn   a4, sp, 544
                  sll          a3, tp, a0
                  auipc        zero, 864569
                  srliw        t1, s3, 31
                  c.lui        a4, 15
1424:             slli         s6, s2, 26
                  ori          a3, s4, -421
                  divu         t3, s3, t5
                  c.nop
                  rem          s0, s3, s11
                  bne          tp, s7, 1446f
                  c.beqz       a4, 1431f
1431:             slt          ra, s3, a5
                  sraw         t4, s5, t4
                  mulhu        s9, s8, sp
                  srli         a7, s0, 60
                  add          s8, s6, t4
                  bge          s3, s4, 1445f
                  xori         tp, a4, -67
                  srliw        gp, s2, 29
                  sltu         s6, t0, ra
                  remw         gp, gp, t2
                  sra          s7, t6, s11
                  srlw         s6, a6, a4
                  sraiw        t1, s3, 3
                  slliw        s2, s8, 24
1445:             sll          t3, t4, t5
1446:             slli         a3, t4, 15
                  mulhsu       t1, s1, t3
                  c.lui        ra, 17
                  remu         s9, s10, tp
                  rem          t3, s2, t5
                  srli         s6, s10, 38
                  c.subw       s0, s0
                  bgeu         ra, a4, 1472f
                  rem          a2, s6, a6
                  srli         tp, s9, 15
                  srl          a4, s9, zero
                  bltu         a7, s8, 1458f
1458:             sltu         s0, a6, s0
                  c.xor        a1, a0
                  c.subw       a1, a5
                  addi         s7, s10, -907
                  c.slli       s0, 22
                  c.slli       gp, 28
                  c.addi       s5, 10
                  sraw         s9, a3, a0
                  c.or         s1, a1
                  slliw        a5, a4, 2
                  beq          t6, t2, 1488f
                  remuw        sp, a7, t1
                  addiw        a5, s11, 1983
                  sraiw        a5, a2, 21
1472:             srli         a3, s6, 46
                  sraw         t1, s9, tp
                  mulw         s2, a1, s9
                  mulhsu       a6, s11, a1
                  remu         zero, t2, s0
                  sraiw        s6, s8, 12
                  slliw        a5, a3, 7
                  sraw         s9, s3, s5
                  c.li         s3, -1
                  mul          sp, t2, a0
                  bne          ra, tp, 1486f
                  srli         s4, t5, 59
                  slt          s11, t2, t6
                  srlw         s2, s9, t4
1486:             add          a6, gp, t6
                  c.sub        s0, a1
1488:             c.nop
                  divuw        s8, ra, a0
                  addw         s3, t4, ra
                  div          s8, s7, s6
                  c.sub        a0, a2
                  sraiw        s0, a0, 8
                  srliw        sp, t4, 16
                  ori          s3, t5, -572
                  c.addw       a5, a2
                  sltu         a5, gp, t6
                  c.beqz       a4, 1508f
                  remw         a0, a5, a5
                  mulhu        zero, s8, s2
                  c.addi4spn   a4, sp, 368
                  beq          zero, s8, 1504f
                  c.addw       s1, s0
1504:             c.or         a4, a5
                  divuw        s6, a4, s10
                  andi         t4, t0, 1728
                  and          a6, s11, a7
1508:             srl          a5, t2, s7
                  addw         s4, s3, s4
                  beq          s8, t1, 1516f
                  c.addi16sp   sp, 320
                  div          a2, s4, a7
                  mulhsu       t1, s5, t2
                  or           gp, a2, s11
                  and          a2, a6, s0
1516:             c.and        a2, a2
                  srai         s2, s5, 37
                  slli         sp, s2, 33
                  and          zero, t5, a0
                  divuw        gp, s7, t2
                  sll          a1, s8, t6
                  sraiw        a4, s0, 9
                  remw         a7, s10, ra
                  c.mv         s9, a6
                  srai         s5, t0, 13
                  sra          s6, s4, s4
                  bltu         t0, s9, 1547f
                  c.nop
                  c.nop
                  c.bnez       a4, 1539f
                  mul          s8, t6, t2
                  bltu         t2, tp, 1546f
                  divuw        s0, a4, s7
                  c.add        s4, t0
                  remw         a5, t6, a4
                  divuw        s9, zero, s4
                  c.addi4spn   s0, sp, 528
                  ori          a0, s10, 353
1539:             remu         s5, a4, s6
                  auipc        s4, 763514
                  divuw        zero, a1, s9
                  slti         s1, a4, 555
                  c.addiw      gp, -1
                  sraw         tp, s11, a3
                  c.andi       a1, 25
1546:             addiw        s8, t1, 126
1547:             c.sub        s0, a3
                  sraiw        t0, a0, 3
                  beq          a3, gp, 1559f
                  auipc        a6, 463867
                  c.xor        a2, a0
                  add          s11, gp, a6
                  divw         zero, a1, tp
                  c.addi16sp   sp, -16
                  c.slli       a1, 19
                  lui          gp, 994585
                  div          s4, s7, zero
                  addw         s8, t1, t0
1559:             c.srai       s1, 15
                  bgeu         s6, ra, 1574f
                  bge          s5, t6, 1577f
                  c.andi       a3, -1
                  addi         a5, t2, 1143
                  remuw        s3, tp, t2
                  sltiu        s3, a4, 1385
                  beq          t6, s5, 1580f
                  c.addi16sp   sp, -16
                  c.addi4spn   s1, sp, 576
                  andi         s0, a4, 148
                  bne          a7, t6, 1579f
                  c.srli       a5, 9
                  add          s7, a5, s8
                  sltiu        a5, s11, -563
1574:             or           a5, a2, s2
                  c.beqz       s1, 1585f
                  bgeu         a5, a0, 1580f
1577:             addi         zero, s11, -992
                  mulhsu       a5, a6, t5
1579:             c.srai       a2, 26
1580:             subw         s2, s1, t2
                  c.addw       a0, a0
                  c.or         s0, a0
                  srli         t4, a1, 15
                  addiw        sp, s7, 236
1585:             c.add        s2, s11
                  ori          t1, a3, -1961
                  c.addi16sp   sp, 240
                  mulw         gp, a1, s7
                  subw         s11, t0, a1
                  ori          s6, s3, 662
                  bge          a0, tp, 1593f
                  srli         a7, s1, 56
1593:             ori          s5, s7, 1067
                  sraiw        a1, s7, 9
                  c.and        a2, a5
                  sll          zero, s9, a6
                  slliw        ra, t6, 29
                  c.slli       s5, 23
                  xori         s6, a3, -2034
                  c.li         a3, -1
                  c.add        s11, s10
                  add          s7, s9, t1
                  nop
                  bltu         a6, t5, 1610f
                  slt          t4, t6, tp
                  slt          a1, t5, t2
                  sraw         tp, t2, a1
                  mul          s1, s10, s5
                  c.li         ra, -1
1610:             c.or         s0, s1
                  auipc        s5, 469547
                  divw         s3, sp, s10
                  lui          ra, 364659
                  beq          s9, s8, 1634f
                  sra          t6, a3, s3
                  c.addi4spn   a3, sp, 928
                  or           s2, t6, ra
                  c.addiw      s11, 24
                  sllw         tp, s5, s8
                  bgeu         s1, t2, 1624f
                  remuw        a5, gp, t6
                  srai         s5, s8, 20
                  c.and        a4, a4
1624:             c.beqz       s0, 1627f
                  c.beqz       s0, 1634f
                  sraiw        t1, tp, 31
1627:             xori         s6, s10, -729
                  mul          a7, s2, gp
                  slliw        s1, s7, 21
                  srl          s0, s8, s2
                  divw         s6, t3, s10
                  sraiw        s1, a7, 8
                  c.add        s11, t5
1634:             c.and        a3, a1
                  addw         ra, tp, a2
                  srli         s6, t3, 2
                  mulw         s5, a2, t2
                  divu         a3, t6, a3
                  c.or         a3, a4
                  xor          t0, s4, a1
                  c.and        s0, a3
                  bne          t3, s0, 1646f
                  mul          a1, a2, a3
                  ori          s4, zero, -1322
                  slt          tp, s10, s9
1646:             c.nop
                  beq          t3, s5, 1651f
                  sllw         tp, s8, a7
                  srli         zero, sp, 32
                  mulhu        s8, s1, s4
1651:             blt          a6, s9, 1665f
                  c.li         a3, -1
                  c.addiw      tp, -1
                  ori          sp, a2, -1592
                  c.nop
                  bne          s8, s7, 1671f
                  or           t3, t0, a7
                  subw         s11, t3, t6
                  c.andi       a5, -1
                  c.addw       a0, s0
                  c.addiw      s4, 11
                  sll          s11, a5, gp
                  or           a3, a2, ra
                  c.nop
1665:             mulw         s7, a7, t2
                  beq          a7, a1, 1667f
1667:             c.addi       s5, -1
                  sra          gp, s11, a7
                  sub          ra, s1, s0
                  add          a3, t1, a5
1671:             nop
                  c.srli       a2, 1
                  c.beqz       s0, 1679f
                  c.lui        a0, 12
                  sraw         t3, t2, gp
                  xor          s11, s5, s11
                  slli         gp, s1, 1
                  nop
1679:             addw         s5, gp, sp
                  sltu         a0, s1, a0
                  c.addw       a3, a2
                  sub          t3, tp, s9
                  c.lui        t3, 13
                  c.and        s0, a5
                  slli         a2, s4, 25
                  c.addiw      s6, -1
                  slliw        t0, sp, 18
                  sra          s4, a2, s1
                  sub          a5, a0, s5
                  bltu         a6, t5, 1699f
                  andi         a6, s8, -1085
                  srai         s9, s10, 49
                  c.and        a5, s0
                  c.addw       a5, a3
                  and          s1, s11, s4
                  remuw        s0, tp, t6
                  c.addi4spn   a2, sp, 464
                  c.nop
1699:             sll          s2, s7, s2
                  c.bnez       s1, 1710f
                  remw         zero, a7, s3
                  sllw         a3, s3, s1
                  c.nop
                  slt          ra, s7, s2
                  c.addi16sp   sp, -16
                  bge          ra, t6, 1726f
                  beq          gp, s11, 1713f
                  sub          a5, s4, t5
                  la           s4, region_0+286 #start load_store_instr_stream_1
                  la           tp, region_1+811 #start load_store_instr_stream_0
                  lbu          s11, 1079(s4)
                  lbu          t3, -19(tp)
                  lh           sp, 84(s4)
                  sb           s9, 54(tp)
                  sh           t0, -7(tp)
                  lhu          a7, -5(tp)
                  sw           s5, 862(s4)
                  lbu          s7, 483(s4)
                  lh           s1, -52(s4)
                  sb           s8, 1149(s4)
                  lwu          sp, 61(tp)
                  lb           a6, 67(s4)
                  sb           t3, 994(s4)
                  sb           t6, -22(tp)
                  lw           t1, 1418(s4)
                  lbu          a3, 993(s4) #end load_store_instr_stream_1
                  lbu          zero, 58(tp) #end load_store_instr_stream_0
                  c.li         s0, -1
1710:             srlw         tp, s9, s7
                  c.srai       a2, 21
                  sub          t6, s11, s1
1713:             srl          s3, t2, t6
                  c.xor        a2, a4
                  c.slli       t1, 16
                  bne          t3, t5, 1730f
                  xor          s1, zero, sp
                  c.addi       s6, 14
                  remu         a0, t1, tp
                  la           sp, region_1+1381 #start riscv_load_store_rand_instr_stream_10
                  remu         t1, s5, ra
                  c.sub        a4, s0
                  lbu          s8, -64(sp)
                  lb           s9, -22(sp)
                  lhu          s7, 13(sp)
                  lwu          s6, -21(sp)
                  lb           a2, 28(sp)
                  sra          a2, a3, zero
                  c.add        s2, s10
                  c.sub        a1, a3
                  sb           s9, 8(sp)
                  lhu          s7, 29(sp)
                  sraiw        s4, a3, 1
                  nop
                  lhu          s1, 25(sp)
                  lb           s2, -30(sp)
                  lwu          s2, -21(sp)
                  sraw         s5, ra, s10
                  c.addiw      gp, 21
                  xor          tp, sp, s0
                  lh           gp, 61(sp)
                  sraw         s3, s5, a0
                  nop
                  sub          s11, a6, a1
                  sb           s9, -30(sp)
                  lb           ra, 4(sp)
                  lb           a5, 24(sp)
                  lb           a3, -20(sp)
                  or           zero, gp, s7
                  lbu          t1, -30(sp)
                  nop
                  srlw         zero, s8, s0
                  lbu          t6, 50(sp)
                  lbu          a4, -48(sp)
                  lb           a6, -50(sp)
                  slliw        s6, sp, 29
                  lb           a6, 49(sp)
                  c.andi       s0, 11
                  sb           t6, 32(sp)
                  lb           a5, 34(sp)
                  srai         a0, a1, 52
                  rem          ra, s7, a5
                  lui          s11, 435111
                  c.and        s1, s1
                  sb           s3, -62(sp)
                  sb           s3, -10(sp)
                  lh           s5, -43(sp)
                  and          s8, sp, s9
                  sra          a4, t6, a1
                  lui          s4, 186542
                  sb           a1, 4(sp)
                  addw         t1, a5, a2
                  lbu          s1, 54(sp)
                  c.addw       a3, a0
                  andi         s0, s0, -891
                  sb           t4, -42(sp) #end riscv_load_store_rand_instr_stream_10
                  c.xor        a2, a3
                  srliw        a4, s7, 12
                  c.srai       a1, 5
                  bltu         a0, a5, 1727f
                  c.addi16sp   sp, -16
                  sub          a6, a6, s11
1726:             sra          ra, a1, t5
1727:             c.srli       a1, 28
                  mulw         s0, a7, a2
                  srl          a5, s5, t2
1730:             slt          s1, t3, s3
                  sraiw        s0, a7, 13
                  c.srli       a2, 29
                  and          s1, s6, gp
                  c.addi4spn   a2, sp, 832
                  c.srli       a5, 31
                  c.addiw      a3, 4
                  c.slli       t6, 1
                  c.addi4spn   a5, sp, 688
                  mulw         a5, gp, t0
                  remuw        a1, a3, a7
                  bne          t1, s6, 1742f
1742:             mulhu        s11, s1, s2
                  and          a7, s2, s5
                  c.addi16sp   sp, 368
                  c.srli       a5, 1
                  sltiu        s5, s7, -745
                  sraw         a0, t4, t6
                  addw         s4, t3, a6
                  c.addi16sp   sp, 448
                  c.xor        a2, a1
                  c.srai       a0, 8
                  addw         t6, ra, a0
                  beq          s7, s7, 1770f
                  c.andi       s0, -1
                  mul          a2, ra, s7
                  mulw         s7, s1, s8
                  rem          s6, t2, a0
                  andi         a4, ra, 149
                  srli         ra, gp, 1
                  addi         zero, s2, 1902
                  c.addi16sp   sp, -16
                  rem          a5, t1, s7
                  c.lui        a3, 4
                  srliw        zero, a0, 5
                  la           ra, amo_0+8 #start riscv_lr_sc_instr_stream_5
                  srliw        s7, t2, 23
                  sllw         t4, t3, t1
                  c.or         a1, a3
                  c.andi       a2, 14
                  lr.w          gp, (ra)
                  c.addi16sp   sp, 112
                  sc.w.aq       a4, s0, (ra) #end riscv_lr_sc_instr_stream_5
                  xor          a7, a2, s5
                  beq          s3, t0, 1785f
                  or           s6, s9, tp
                  srl          s2, s5, s3
                  and          t3, a3, s9
1770:             ori          a6, s7, 134
                  c.addi4spn   a3, sp, 480
                  add          s11, s10, s3
                  c.srli       s0, 14
                  sub          s9, s1, t3
                  rem          a5, s5, tp
                  c.slli       s8, 12
                  mulh         t3, s7, a1
                  rem          s0, s11, t1
                  subw         s2, s10, sp
                  bge          s0, t4, 1781f
1781:             c.addi       t1, -1
                  slli         s8, t5, 34
                  sllw         a0, a1, a3
                  sllw         s3, s3, ra
1785:             srlw         s4, sp, a3
                  div          s8, tp, s5
                  srliw        s9, t3, 20
                  sllw         a1, s7, s3
                  and          ra, s9, t1
                  c.addi16sp   sp, -16
                  add          s11, s1, t5
                  c.srli       a5, 16
                  subw         s9, ra, s3
                  c.subw       a2, a5
                  divuw        s11, a3, t4
                  addiw        t6, s1, -389
                  sra          a0, sp, s5
                  srlw         a2, a5, zero
                  srliw        t4, s9, 2
                  srl          s5, s4, t5
                  c.bnez       s0, 1815f
                  srli         a1, s0, 33
                  remu         t6, s2, a3
                  xor          a7, a5, a7
                  mulw         s8, zero, s2
                  bgeu         a3, s6, 1822f
                  slti         s9, a7, 1130
                  sraw         sp, sp, s1
                  mul          t3, zero, s7
                  bgeu         s6, ra, 1827f
                  remuw        t6, s5, a7
                  sltu         zero, s4, s6
                  c.subw       a5, a5
                  div          s4, a3, s4
1815:             c.slli       s7, 27
                  srai         s7, s1, 63
                  remuw        a6, s10, s11
                  mulhsu       s8, s1, s10
                  c.andi       a4, -1
                  c.srai       a5, 30
                  c.nop
1822:             sltu         s9, a1, s3
                  srlw         s11, s7, s3
                  remu         t0, s10, s5
                  c.andi       a5, 15
                  sltiu        a5, a2, 573
1827:             or           a4, s4, s9
                  bgeu         s2, a3, 1838f
                  addi         s2, a5, 1458
                  mul          s1, s11, t1
                  mulw         a2, a4, s6
                  bne          a1, a6, 1841f
                  srliw        a6, t5, 10
                  rem          s4, a6, a0
                  addi         a1, a1, -40
                  beq          s11, s4, 1840f
                  c.addiw      a5, -1
1838:             srl          a2, tp, gp
                  or           t0, a4, a1
1840:             sltiu        t6, s5, -850
1841:             c.subw       a0, s0
                  c.srli       s1, 27
                  slti         s5, a7, -1545
                  c.subw       a2, a1
                  c.srli       a3, 15
                  bltu         s1, t2, 1866f
                  add          s9, a6, s8
                  blt          zero, a2, 1857f
                  xori         t0, s5, -1764
                  beq          zero, s7, 1860f
                  sra          t3, tp, a3
                  bltu         t3, a0, 1856f
                  c.srli       a2, 11
                  srl          gp, s4, a5
                  and          t3, s6, t2
1856:             mulw         zero, a4, tp
1857:             bgeu         tp, s3, 1863f
                  divuw        s1, a6, s4
                  subw         s5, zero, s7
1860:             addi         a4, zero, 87
                  mulhsu       s2, s7, s2
                  slli         a2, s1, 47
1863:             srliw        t3, t2, 21
                  c.subw       s0, a4
                  srai         sp, t2, 59
1866:             blt          tp, t3, 1872f
                  mulh         s6, t5, t4
                  andi         s1, tp, -1682
                  c.lui        gp, 14
                  c.addw       a4, a0
                  c.bnez       a2, 1885f
1872:             sllw         a0, tp, s3
                  sub          s1, a0, t1
                  c.xor        a2, a2
                  addw         gp, s2, s0
                  c.addi4spn   a1, sp, 128
                  c.or         s1, a4
                  srl          s1, s0, s6
                  sraiw        t1, a0, 11
                  srli         sp, zero, 14
                  xor          s0, a1, t2
                  srai         s8, s1, 14
                  bge          t4, a3, 1892f
                  srlw         a4, t3, s0
1885:             c.addi       t0, 30
                  c.li         a2, -1
                  sltiu        s5, a5, -1765
                  lui          a1, 416663
                  add          t3, s7, a2
                  auipc        s3, 874814
                  c.srai       a0, 11
1892:             srlw         gp, s6, sp
                  c.addi16sp   sp, 496
                  c.addi16sp   sp, -16
                  c.srli       a0, 12
                  c.li         s8, 31
                  mulhu        t1, s3, t2
                  and          s0, t1, s9
                  sltiu        t0, s8, -328
                  c.mv         s6, t0
                  lui          s11, 82176
                  div          a6, ra, s2
                  c.nop
                  or           a2, sp, s4
                  c.lui        t0, 5
                  andi         a4, s8, -1686
                  sraiw        s6, a5, 26
                  srliw        s11, t5, 31
                  slli         t0, s6, 4
                  andi         s4, t3, 1817
                  c.sub        a2, a1
                  bgeu         s10, a1, 1916f
                  divu         s8, s9, s0
                  c.srai       s0, 15
                  sltu         s4, t6, a4
1916:             slti         t1, s2, -856
                  la           s0, amo_0+48 #start riscv_amo_instr_stream_11
                  amoadd.d.rl   a4, sp, (s0)
                  srliw        s8, s11, 7
                  amoor.d.aq    t0, a3, (s0) #end riscv_amo_instr_stream_11
                  sltiu        s11, s5, 578
                  bne          zero, t2, 1938f
                  c.and        a2, a3
                  rem          sp, s11, s3
                  divuw        a5, s1, a4
                  c.srai       s1, 11
                  c.subw       a3, s1
                  remu         a2, s7, s1
                  subw         s3, s10, a0
                  c.li         s3, 13
                  c.mv         a2, s0
                  sraiw        s7, s1, 7
                  slti         s7, t5, 628
                  srlw         s3, s7, s4
                  mulw         s5, zero, s7
                  bgeu         t0, s0, 1938f
                  c.beqz       a3, 1943f
                  sll          a5, s8, a2
                  mulw         a7, a0, zero
                  addw         a6, s10, s2
                  and          t6, t6, a0
1938:             c.srli       a3, 28
                  slliw        s0, t4, 2
                  bge          gp, s9, 1957f
                  c.bnez       s0, 1957f
                  bge          sp, ra, 1943f
1943:             blt          s0, a5, 1962f
                  divw         t3, a3, s11
                  srai         s1, s3, 11
                  c.xor        a4, s1
                  c.lui        s6, 25
                  xor          a2, a2, t1
                  beq          a0, a5, 1966f
                  c.mv         s1, ra
                  mulh         s1, s0, s7
                  addiw        zero, a1, -1732
                  or           sp, t2, t0
                  sraiw        a6, t3, 22
                  mul          s3, s4, s8
                  sltu         t4, gp, t3
1957:             c.addi16sp   sp, 160
                  divuw        s1, s8, s8
                  ori          a1, a5, 419
                  c.beqz       s0, 1963f
                  rem          a7, a7, sp
1962:             bgeu         tp, t0, 1976f
1963:             sllw         s1, a3, a7
                  mulhu        a4, s2, s2
                  xori         a0, sp, 1991
1966:             rem          s11, a3, a0
                  c.sub        a5, s0
                  sraiw        s8, zero, 9
                  mulw         ra, zero, a4
                  c.xor        a1, a2
                  c.subw       a5, a3
                  mulhsu       s3, t0, s6
                  srli         a1, a3, 12
                  c.addi16sp   sp, -16
                  or           t6, s11, a7
1976:             divuw        a1, a0, t2
                  c.lui        a7, 17
                  slti         s4, s6, 817
                  c.nop
                  bge          t3, a3, 1990f
                  slliw        zero, s10, 12
                  slliw        s1, a4, 12
                  and          sp, zero, s4
                  sltu         zero, gp, a2
                  rem          s7, s9, t4
                  c.srli       a0, 1
                  addiw        t6, a5, -1504
                  divu         t6, s11, tp
                  addw         gp, a4, t6
1990:             c.and        a4, a2
                  bltu         a3, t5, 2000f
                  c.add        a1, s8
                  mulhsu       a3, gp, s4
                  srliw        a0, s7, 7
                  andi         a6, s6, 1159
                  c.sub        a2, a1
                  sraiw        tp, s4, 26
                  bltu         t2, s1, 2000f
                  mul          t6, a0, ra
2000:             div          tp, a1, t2
                  remw         a4, tp, a1
                  c.add        ra, a1
                  c.xor        a1, a0
                  srl          s7, s6, t0
                  nop
                  c.addi16sp   sp, -16
                  c.sub        s0, a0
                  div          t0, t6, s2
                  c.nop
                  c.or         s0, a3
                  or           a0, a7, s1
                  srliw        t1, t2, 14
                  c.addi4spn   a3, sp, 1008
                  andi         zero, a4, 524
                  subw         s6, a3, s5
                  c.addi       s3, 8
                  remw         s7, t1, gp
                  remw         s3, s7, t5
                  c.nop
                  addi         t4, s11, -69
                  lui          s2, 775643
                  xori         a2, ra, 874
                  c.addw       a2, a0
                  addi         a7, t4, 392
                  rem          t6, s1, a7
                  c.subw       s0, a3
                  sra          a2, t6, a1
                  addi         s0, a2, 1608
                  srl          t1, a4, s9
                  addi         a0, t6, 1096
                  c.lui        a5, 18
                  sll          s1, sp, a2
                  rem          t1, s1, a7
                  mulhsu       tp, a6, a7
                  auipc        s0, 543622
                  sll          a7, s2, s1
                  c.or         a0, a4
                  sltiu        s9, a7, -705
                  div          a0, s11, s1
                  c.and        s0, a3
                  sraw         a5, gp, a3
                  sltu         t3, s4, s9
                  sltu         a0, t3, s11
                  c.nop
                  lui          t0, 797065
                  c.addiw      t3, 23
                  auipc        ra, 822080
                  mulh         t0, tp, s1
                  sltiu        tp, t6, 1210
                  mulh         a7, t4, s4
                  c.srai       s1, 6
                  divuw        t3, ra, zero
                  blt          a1, t2, 2057f
                  subw         t3, s8, a3
main_44:          jal          s4, 2f
0:                c.j          10f
1:                c.j          7f
2:                c.j          9f
3:                jal          ra, 5f
4:                c.j          8f
5:                jal          a6, 6f
6:                c.j          1b
7:                jal          ra, 0b
8:                jal          a7, 3b
9:                c.j          4b
10:               sltiu        t4, s4, -435
                  andi         t1, t4, -1674
                  srlw         a0, gp, s3
2057:             srlw         a0, s6, s9
                  auipc        gp, 234711
                  c.bnez       a0, 2063f
                  c.lui        s5, 26
                  nop
                  xor          t6, a7, gp
2063:             mulh         t6, a7, s0
                  mulhsu       t1, t2, a4
                  subw         a4, s6, t2
                  mulhsu       s4, s1, s11
                  subw         ra, t2, t0
                  c.srli       s1, 1
                  subw         s4, t4, a7
                  c.bnez       a5, 2084f
                  xori         a1, s4, -1005
                  c.sub        a1, a4
                  sra          ra, s9, t6
                  c.srai       a1, 24
                  div          s1, a3, s7
                  sll          a6, a2, a7
                  sra          s6, s2, tp
                  mulh         s9, a6, s4
                  c.srai       s1, 6
                  divw         t4, t6, t6
                  beq          a1, s4, 2082f
2082:             mulh         s11, s3, a0
                  slli         t4, t6, 49
2084:             nop
                  slti         zero, s4, -620
                  divuw        zero, a1, zero
                  addiw        a5, s3, 1944
                  srai         s9, s10, 61
                  c.srai       a0, 12
                  c.addiw      ra, 28
                  srlw         a2, a3, s6
                  c.subw       a0, s1
                  auipc        t1, 835804
                  sraiw        s11, s11, 1
                  xor          s8, s6, t0
                  c.addi       a5, -1
                  divu         t4, t6, s9
                  divuw        a1, gp, a5
                  ori          s9, s10, 630
                  slliw        a4, s0, 1
                  ori          a7, a3, -598
                  slliw        t4, s8, 18
                  addiw        s7, t2, -642
                  c.beqz       a0, 2119f
                  sraw         a3, a5, s11
                  c.subw       s0, a2
                  div          s11, s4, a2
                  c.srli       a1, 20
                  remw         t0, s6, t5
                  divuw        t6, s9, a5
                  beq          ra, s10, 2112f
2112:             srai         a0, s0, 1
                  divw         sp, a4, s7
                  divu         a3, tp, gp
                  sraw         s2, a5, ra
                  c.srai       a3, 23
                  remu         s6, t1, s2
                  srl          s11, s0, s10
2119:             bltu         ra, s10, 2128f
                  xor          t6, gp, s4
                  sll          ra, s10, a2
                  c.xor        a5, a4
                  beq          t2, s4, 2137f
                  sltiu        s4, t4, 29
                  slli         t4, s7, 33
                  add          a6, sp, a5
                  sraiw        a5, a3, 28
2128:             c.sub        a0, a3
                  subw         s7, t2, t4
                  bne          t2, tp, 2145f
                  xori         s11, a0, -1375
                  mul          s0, s6, gp
                  mul          t0, a4, t4
                  remuw        s0, s2, zero
                  or           a7, tp, t6
                  auipc        a5, 789270
2137:             c.or         a3, a1
                  c.li         s7, -1
                  lui          s7, 972507
                  srlw         s5, s3, a4
                  mulhsu       a4, a4, t0
                  c.sub        s1, a0
                  c.addw       s1, a3
                  srl          s8, ra, a3
2145:             c.srai       a3, 4
                  xor          sp, s2, tp
                  c.mv         s7, s10
                  sltiu        zero, s3, 1848
                  remu         s1, s5, s9
                  c.or         a0, a0
                  slti         t0, gp, 1762
                  c.srli       a5, 30
                  c.lui        t0, 23
                  c.mv         a4, sp
                  c.nop
                  addi         t1, t4, 900
                  srliw        a2, s2, 9
                  div          t0, gp, gp
                  sub          zero, ra, a3
                  sra          s3, s2, t0
                  c.lui        t3, 31
                  c.addi4spn   s0, sp, 352
                  bgeu         t3, s6, 2169f
                  c.addw       a0, a2
                  rem          a5, t1, ra
                  lui          s3, 701825
                  mulw         a0, a0, s4
                  sra          s9, t0, a5
2169:             add          s2, s10, a3
                  srl          a7, t2, sp
                  srlw         s0, a5, t0
                  remw         s9, ra, a3
                  bne          a0, a2, 2174f
2174:             blt          a3, s6, 2178f
                  beq          s1, s11, 2179f
                  c.addi16sp   sp, -16
                  andi         s2, a7, -1198
2178:             mulhu        tp, a0, a6
2179:             xori         s1, t5, -757
                  c.srai       s0, 10
                  sra          t3, s4, s10
                  mulw         a7, t5, zero
                  addi         s9, t0, -513
                  c.subw       a4, a5
                  remuw        t0, ra, sp
                  divuw        s0, s10, t0
                  mulw         s9, sp, a5
                  srl          t4, t1, a7
                  c.srai       a5, 3
                  bltu         s0, s11, 2207f
                  nop
                  c.xor        a4, a1
                  sraiw        s6, s8, 0
                  mulhu        a6, a7, t4
                  addiw        ra, ra, 1710
                  divuw        s2, tp, a0
                  sub          s8, s0, s1
                  or           s2, s2, t6
                  bge          s9, t0, 2208f
                  divuw        gp, a7, sp
                  beq          s8, a7, 2207f
                  srli         a7, t4, 57
                  div          s8, a3, s10
                  srliw        s8, s6, 26
                  slti         s0, s5, -1809
                  mulhu        s9, a5, a6
2207:             nop
2208:             c.srai       a0, 20
                  c.srli       a2, 1
                  slti         s2, s10, 411
                  c.and        a0, a5
                  remw         s8, ra, s2
                  c.mv         s6, s6
                  add          s8, s10, a3
                  slliw        s9, t3, 24
                  beq          gp, s2, 2220f
                  c.srli       s1, 1
                  srl          tp, a0, t5
                  c.and        a5, a3
2220:             c.bnez       a5, 2229f
                  c.bnez       a4, 2222f
2222:             or           t4, s2, s11
                  sltu         a1, sp, a7
                  slliw        zero, s11, 0
                  srlw         s3, a2, a0
                  sltiu        s11, a1, 1302
                  c.xor        a0, a0
                  addiw        t6, ra, -2014
2229:             srli         s7, s10, 42
                  c.nop
                  c.sub        a3, s1
                  c.slli       s0, 15
                  sll          s11, a6, s11
                  c.slli       t4, 12
                  slli         s2, s4, 9
                  c.add        a7, t2
                  c.addi4spn   a2, sp, 240
                  srliw        s1, s10, 3
                  c.addw       a5, a4
                  srli         s4, t2, 24
                  sltiu        t1, s7, -1345
                  auipc        s3, 974513
                  addiw        s1, tp, -473
                  mulhsu       tp, a5, tp
                  ori          a4, s0, 1362
                  xor          s4, sp, a3
                  c.subw       s1, a2
                  sltu         s11, tp, t4
                  sraiw        a4, a5, 13
                  c.slli       s6, 27
                  remw         gp, s6, t4
                  divu         t6, a2, s6
                  auipc        s3, 638529
                  srliw        s8, a3, 20
                  slliw        a2, s2, 31
                  srai         s11, s9, 39
                  c.addw       a2, s0
                  c.add        sp, s11
                  mul          s11, a7, s0
                  beq          zero, t6, 2270f
                  remw         a7, s9, a4
                  c.add        s8, s2
                  bgeu         s1, s2, 2283f
                  rem          sp, s2, t1
                  andi         a2, s5, -1849
                  c.or         a1, a1
                  auipc        a5, 316102
                  c.li         s5, -1
                  auipc        a6, 573842
2270:             srliw        t1, sp, 28
                  auipc        tp, 424440
                  c.addiw      gp, -1
                  sub          a5, s9, tp
                  c.bnez       s0, 2278f
                  sltiu        a0, s5, -90
                  divw         a0, t3, t6
                  sltu         gp, t3, t4
2278:             c.srai       a1, 2
                  add          ra, a0, s8
                  sll          gp, a7, a1
                  remu         s5, a4, t1
                  srl          s4, t1, t3
2283:             addw         sp, a7, a7
                  c.addiw      s9, -1
                  bgeu         s9, gp, 2294f
                  xori         t0, a2, -1599
                  sltu         a0, t2, tp
                  ori          a5, s4, 1765
                  slli         t3, t0, 63
                  addw         t1, t4, s10
                  srai         s8, a6, 0
                  c.xor        a2, a0
                  c.addi16sp   sp, 240
2294:             c.slli       t4, 24
                  addiw        a6, s7, 2038
                  xori         a4, s9, 580
                  c.lui        s1, 9
                  c.srli       a3, 28
                  srlw         s5, gp, t1
                  la           a5, sub_2
                  addi         a5, a5, 1016
                  slt          zero, s7, s10
                  rem          a0, t1, t2
main_j1:          jalr         s4, a5, -1016 #jump main -> sub_2
                  sltu         s2, s5, a0
                  slli         t3, t1, 19
                  slti         a3, s1, -1002
                  slti         sp, s4, 1520
                  c.nop
                  rem          zero, t4, s1
                  slliw        a0, s3, 15
                  c.xor        a3, a2
                  add          s11, t3, s11
                  add          s9, a7, s3
                  srl          s1, a4, sp
                  beq          s2, a5, 2322f
                  andi         a2, s2, -1923
                  mulhsu       a6, s4, s10
                  srl          a2, s5, s2
                  bltu         s6, s6, 2314f
                  add          s3, t3, t5
                  nop
                  lui          a1, 538631
2314:             bgeu         tp, t6, 2324f
                  c.lui        a0, 13
                  c.srli       a4, 28
                  divuw        s3, s5, a0
                  beq          a1, gp, 2335f
                  mul          s1, s3, s2
                  sub          s6, s0, t6
                  sraw         s8, t6, s7
2322:             srliw        s0, a5, 27
                  sra          a5, sp, s10
2324:             c.xor        a1, s0
                  ori          a1, t5, -940
                  c.slli       s4, 8
                  blt          sp, s5, 2328f
2328:             mulw         s3, s4, s6
                  bne          a1, s1, 2349f
                  remuw        s4, t2, s3
                  lui          s0, 349688
                  sll          s1, sp, t4
                  bne          s1, ra, 2342f
                  srai         gp, s0, 36
2335:             beq          a5, s5, 2354f
                  bge          a1, s8, 2342f
                  lui          s9, 477132
                  c.subw       a2, s0
                  c.and        a1, s0
                  c.srli       a5, 16
                  sraw         a0, a2, a2
2342:             slt          a3, a5, s7
                  c.xor        s1, a4
                  divuw        gp, t5, s1
                  bgeu         s2, s8, 2359f
                  sraw         a4, s9, t0
                  bltu         s11, a6, 2350f
                  addi         t3, s3, -1690
2349:             slt          a4, a4, s3
2350:             srai         sp, zero, 52
                  c.and        a0, s0
                  c.subw       a0, a0
                  remuw        s1, a3, s10
2354:             bge          a5, s6, 2364f
                  slliw        t1, s7, 11
                  bne          s9, s5, 2370f
                  sllw         a0, a4, t2
                  slti         t1, s0, 216
2359:             sra          t4, s0, t5
                  sltu         a6, s3, s5
                  divu         s2, t1, t4
                  bge          ra, t3, 2364f
                  lui          a3, 296567
2364:             c.sub        a2, s0
                  srliw        a6, s8, 1
                  bne          t6, s5, 2375f
                  bge          a0, s0, 2381f
                  mulh         s6, tp, s0
                  srli         s7, a1, 37
2370:             divw         gp, a2, t1
                  nop
                  c.beqz       a1, 2387f
                  srliw        a6, s7, 25
                  c.srai       a1, 22
2375:             mulw         a5, s1, s3
                  c.li         a0, 2
                  bltu         s10, t2, 2386f
                  bltu         s6, s7, 2382f
                  c.addiw      sp, -1
                  bgeu         s8, s7, 2399f
2381:             remw         a2, tp, a6
2382:             c.addw       a1, a0
                  slti         a4, a6, -1341
                  beq          a5, a6, 2398f
                  beq          s8, s9, 2389f
2386:             slt          s11, s9, s1
2387:             divuw        s4, t2, t6
                  c.xor        a2, s1
2389:             srlw         t1, t0, zero
                  c.srai       s1, 26
                  slliw        tp, t2, 13
                  bge          s7, s11, 2408f
                  lui          a5, 887024
                  c.li         gp, -1
                  srl          sp, s4, s6
                  div          s6, a4, s9
                  bne          s1, t1, 2407f
2398:             slliw        ra, sp, 22
2399:             addi         s0, a2, -1957
                  remw         a4, s10, a4
                  srai         a5, a2, 46
                  c.slli       tp, 25
                  addi         t4, s4, 1028
                  bgeu         s2, a3, 2408f
                  or           t0, a5, s9
                  c.add        s6, s1
2407:             blt          t6, a1, 2408f
2408:             remuw        a5, a4, s6
                  srai         s4, t5, 13
                  mulh         t6, t5, a2
                  c.xor        a5, a2
                  c.li         tp, -1
                  subw         t0, zero, s7
                  xor          s0, s4, s7
                  andi         a3, s4, 956
                  c.addiw      s1, -1
                  c.and        s0, a4
                  xor          a4, sp, gp
                  sra          s3, s5, tp
                  c.li         s1, -1
                  sll          a2, tp, s9
                  srliw        ra, t6, 28
                  c.addiw      ra, 12
                  srliw        s9, sp, 5
                  mulhu        sp, sp, t0
                  addi         a3, t3, 1055
                  div          s7, a4, t2
                  c.addi       t3, -1
                  lui          s1, 1017100
                  bltu         t6, s3, 2447f
                  sltu         a0, s6, s1
                  c.li         a6, -1
                  srlw         s3, s11, tp
                  c.addiw      s7, -1
                  mulh         s0, ra, t0
                  c.add        s5, a0
                  sub          a3, t2, a1
                  mulh         a0, a3, s4
                  c.subw       a0, a4
                  srl          s4, s3, s10
                  subw         s8, t5, zero
                  c.subw       a3, a2
                  remw         s0, a5, s3
                  c.sub        s0, s1
                  blt          t6, a2, 2446f
2446:             andi         t6, a6, 1591
2447:             sltu         s8, t5, a6
                  rem          s4, a7, t1
                  beq          s6, s11, 2453f
                  srl          s5, s11, tp
                  c.lui        a3, 8
                  c.srli       a2, 16
2453:             srl          sp, s11, a3
                  bltu         s8, s4, 2463f
                  c.subw       a5, s0
                  c.and        a3, a2
                  sll          s7, a4, s6
                  c.srli       a2, 8
                  c.or         a1, a1
                  srai         t4, t1, 22
                  slti         s11, sp, 1132
                  divuw        s6, a3, s4
2463:             c.addi16sp   sp, 112
                  c.lui        s8, 5
                  addw         s7, ra, t5
                  divu         a4, s7, t0
                  c.addi       t1, 20
                  sltu         t1, a0, t2
                  mul          t4, t5, s8
                  lui          a7, 687101
                  srai         a2, s1, 3
                  c.srai       s1, 21
                  slti         a4, s3, -600
                  bne          s3, zero, 2480f
                  addi         t6, t6, 619
                  sra          t3, a3, s11
                  c.andi       a5, 29
                  addiw        s7, a0, -1652
                  c.srli       s1, 17
2480:             andi         a3, t4, -467
                  c.lui        s11, 11
                  slli         s6, a1, 43
                  sltiu        s7, s9, 533
                  c.addi16sp   sp, -16
                  or           t6, a3, sp
                  remw         t3, s6, s0
                  c.and        a4, a0
                  slt          t4, s9, s1
                  c.or         a3, a3
                  ori          t3, a1, 98
                  c.li         sp, 0
                  mul          s3, s0, sp
                  slliw        t1, a5, 0
                  c.addi       t3, -1
                  remw         t4, s8, s2
                  and          s2, s8, t3
                  srl          a2, a0, s7
                  subw         s1, t0, a1
                  divw         s6, t3, s11
                  nop
                  addiw        sp, a0, 527
                  c.mv         s5, a4
                  c.bnez       a4, 2523f
                  srl          a2, zero, a0
                  c.bnez       a4, 2519f
                  blt          s1, s4, 2508f
                  sllw         a2, a5, s2
2508:             sll          sp, s6, s4
                  lui          a0, 474409
                  c.beqz       a4, 2511f
2511:             c.or         a3, s1
                  bne          ra, s0, 2522f
                  subw         a6, s4, t0
                  or           a7, s10, a7
                  and          gp, t6, tp
                  c.lui        a6, 30
                  sraw         ra, s10, s0
                  andi         t1, zero, -1165
2519:             srl          t6, a2, a1
                  c.addi       s2, 29
                  c.xor        a3, s0
2522:             c.srai       a0, 17
2523:             remw         gp, s2, a6
                  mulhu        a3, sp, t3
                  c.beqz       a1, 2535f
                  c.subw       a4, a1
                  slli         a0, s3, 57
                  sltiu        a2, a4, -869
                  bgeu         tp, a2, 2538f
                  andi         gp, s9, 266
                  c.lui        s7, 7
                  c.bnez       a0, 2538f
                  sraiw        tp, a7, 26
                  addw         t3, ra, s0
2535:             sllw         a5, s7, t1
                  sraiw        a2, t4, 19
                  c.mv         t6, t0
2538:             sltu         a2, s5, a3
                  mul          t4, s7, t4
                  rem          s8, s11, a0
                  lui          s8, 408922
                  sll          s6, t2, t1
                  beq          s6, t3, 2547f
                  slti         s0, gp, -1640
                  srl          a7, t0, s10
                  c.beqz       a5, 2549f
2547:             srl          a4, tp, t1
                  slli         t6, t3, 16
2549:             sra          t6, s7, s5
                  slli         s4, s8, 18
                  sll          sp, a0, s5
                  nop
                  c.sub        a2, s0
                  c.lui        a7, 31
                  slt          zero, t0, a4
                  mul          s1, s3, t1
                  c.sub        a4, a2
                  c.nop
                  addiw        a1, s2, -1267
                  auipc        s4, 539160
                  c.sub        s0, a2
                  c.subw       a0, a3
                  mulw         gp, s7, a2
                  addiw        s4, t4, 140
                  addw         ra, s8, t2
                  c.nop
                  remuw        s8, s0, a0
                  c.addi       s1, -1
                  c.bnez       a0, 2589f
                  c.beqz       a0, 2587f
                  bge          a5, a1, 2577f
                  mulhu        s2, tp, s5
                  subw         t1, t3, t5
                  c.srli       a4, 18
                  bge          s0, a2, 2585f
                  rem          a1, s1, s5
2577:             ori          t1, gp, -1580
                  remuw        a3, gp, s8
                  c.slli       t0, 7
                  divu         ra, s0, s11
                  div          a2, a4, ra
                  mulhu        a0, t3, tp
                  xor          a6, t1, a0
                  beq          a4, s3, 2593f
2585:             lui          s8, 350014
                  sraw         t6, s5, t0
2587:             c.or         s1, s1
                  blt          t5, a3, 2598f
2589:             c.li         s4, -1
                  bltu         s3, s6, 2596f
                  mulhsu       a2, s1, t4
                  sub          a4, ra, t5
2593:             c.lui        a1, 31
                  c.li         s4, -1
                  divw         a6, sp, a5
2596:             addiw        t6, s1, -896
                  srlw         tp, s4, s8
2598:             sll          t0, t0, t0
                  bltu         s5, a4, 2608f
                  c.add        s5, t4
                  sra          a3, gp, zero
                  and          a5, t6, s8
                  c.addiw      s5, 17
                  beq          s11, s3, 2621f
                  c.add        s1, a4
                  c.xor        a4, a1
                  c.or         a3, a2
2608:             slliw        sp, t4, 2
                  sraw         a7, s8, s7
                  xor          sp, t1, zero
                  mulhu        a6, t1, s2
                  andi         a5, t4, 1142
                  c.srli       a2, 21
                  c.beqz       a3, 2618f
                  blt          t5, s11, 2621f
                  addiw        tp, s11, -1297
                  c.nop
2618:             mulhu        tp, gp, s4
                  blt          a3, a2, 2633f
                  addi         sp, s10, -228
2621:             srai         t6, s1, 5
                  c.addi       t6, -1
                  add          t3, t4, s1
                  ori          a4, s8, 462
                  c.xor        a5, a4
                  slliw        tp, a6, 14
                  xor          t0, a5, s0
                  xor          t4, a5, s8
                  c.subw       a2, s1
                  c.addi       s6, 13
                  or           a4, t0, s1
                  sltiu        t0, t1, -953
2633:             and          a6, s9, t4
                  srai         t6, s0, 60
                  andi         a1, s2, 223
                  srai         s0, s5, 33
                  auipc        a1, 686257
                  remw         t3, s7, a0
                  sraiw        a7, s4, 19
                  c.or         a3, a2
                  mulw         a4, s2, t1
                  xor          t0, t4, s5
                  c.bnez       a1, 2659f
                  srliw        s1, zero, 12
                  mulhu        tp, tp, s4
                  c.xor        s1, a1
                  slt          s7, s2, t5
                  c.addw       a5, s0
                  srai         s8, t3, 27
                  c.addw       a2, s0
                  mulhu        s8, s9, s4
                  nop
                  lui          s2, 346968
                  c.and        s1, s1
                  andi         t6, t5, -133
                  bgeu         t6, a6, 2660f
                  mulh         a7, gp, t6
                  c.xor        s1, a2
2659:             sub          a2, a1, t5
2660:             andi         t6, t0, -1462
                  srliw        a4, a0, 23
                  ori          t6, zero, 43
                  and          s4, gp, a3
                  c.xor        a1, a3
                  c.li         a2, 15
                  add          tp, s2, s10
                  c.andi       s0, 29
                  c.addi       sp, 15
                  addi         sp, t1, -158
                  slti         a3, a1, -939
                  bltu         s6, a0, 2674f
                  and          a1, s7, s5
                  beq          sp, t2, 2677f
2674:             ori          a7, zero, 1823
                  sltiu        s4, a1, -13
                  auipc        a3, 788679
2677:             bgeu         t6, s9, 2678f
2678:             subw         s1, t4, s10
                  slti         s8, t6, -262
                  nop
                  bge          s0, a4, 2695f
                  or           s4, a7, a3
                  c.subw       a5, s0
                  mul          t0, s8, gp
                  sraiw        ra, s1, 7
                  mulhu        tp, a3, s9
                  mulhsu       zero, a1, a3
                  divu         s3, a7, a1
                  nop
                  subw         a5, a5, a1
                  subw         t4, a2, t5
                  xor          a3, a2, a7
                  c.srai       a4, 24
                  c.subw       a3, a4
2695:             sub          s2, s5, s11
                  mulw         ra, s4, a2
                  mulh         s2, s5, a2
                  bltu         t0, t4, 2704f
                  c.addi4spn   a5, sp, 688
                  sll          a1, zero, s9
                  xori         t1, s9, -52
                  divuw        a7, s9, a6
                  xori         a2, t1, -344
2704:             c.slli       s2, 13
                  mul          sp, a0, s8
                  remuw        t0, s7, s11
                  c.or         s1, a3
                  addiw        s6, a5, 1302
                  c.slli       t3, 29
                  srli         a5, a0, 41
                  mulhsu       s8, t5, tp
                  slliw        a2, s1, 15
                  sltu         t3, ra, a2
                  c.addi       a2, -1
                  c.and        s1, a4
                  remw         a7, t6, s3
                  c.beqz       a3, 2721f
                  c.li         ra, 3
                  c.subw       a5, a4
                  c.slli       s9, 22
2721:             div          sp, a4, a0
                  subw         s5, sp, a3
                  c.srai       s0, 3
                  divu         t6, s6, tp
                  c.add        a1, s0
                  c.and        a3, s1
                  bge          s0, t6, 2736f
                  c.li         a6, 4
                  sraw         t1, s2, a7
                  c.add        a4, a1
                  sub          a4, t4, tp
                  c.li         tp, -1
                  slt          t4, sp, t3
                  c.andi       a5, -1
                  remuw        a5, zero, a7
2736:             lui          s6, 459435
                  divuw        s2, s7, s9
                  c.mv         s6, gp
                  or           gp, t4, s2
                  srlw         a6, a0, a2
                  c.xor        a4, a0
                  beq          t4, s0, 2746f
                  sra          sp, gp, t4
                  mulw         a0, a5, a1
                  sra          s5, t6, gp
2746:             add          a2, a1, a4
                  sub          s5, t3, s0
                  addw         s5, t2, t4
                  c.xor        a4, a5
                  slliw        a6, a0, 27
                  c.li         a7, -1
                  c.subw       s0, a2
                  divw         a7, zero, a3
                  c.addi       t0, 6
                  div          s0, a7, t3
                  c.add        a7, a2
                  addw         a4, s1, t3
                  c.addi       t0, 4
                  srli         a2, zero, 12
                  add          ra, sp, s11
                  lui          s7, 81496
                  c.beqz       a0, 2782f
                  add          t1, a2, s11
                  srai         t1, a5, 24
                  srli         t1, s5, 61
                  mulhu        a5, sp, s6
                  c.addi16sp   sp, -16
                  c.srli       a2, 9
                  sraw         t6, a4, t0
                  ori          t0, ra, -2041
                  xor          a2, t0, s11
                  c.andi       a2, -1
                  mul          s7, a4, a1
                  mulh         s4, t6, t2
                  or           sp, s1, a1
                  or           s6, a5, s9
                  c.lui        a7, 24
                  srliw        a2, s8, 3
                  sraw         zero, gp, t5
                  bgeu         a6, s7, 2795f
                  divu         sp, s2, a5
2782:             divuw        s5, a0, s0
                  and          s5, t0, s9
                  c.srli       a5, 20
                  lui          tp, 565721
                  xor          t6, t5, s3
                  blt          ra, a2, 2788f
2788:             divuw        a7, tp, t1
                  c.srai       a4, 5
                  mulw         a0, t5, s9
                  remu         sp, a7, s1
                  c.srli       a0, 28
                  remu         s5, s11, a7
                  c.sub        a1, a3
2795:             auipc        s2, 893192
                  srl          t1, s9, t4
                  ori          s11, s5, -1844
                  c.andi       a3, 17
                  c.li         a1, -1
                  c.subw       a3, a3
                  c.and        s1, a2
                  c.add        s1, a7
                  c.andi       a2, -1
                  sltiu        s5, t2, -1886
                  auipc        s11, 610293
                  c.sub        a3, a4
                  c.sub        s1, s0
                  bge          a4, a6, 2822f
                  remuw        s2, s3, a2
                  c.and        a3, a5
                  sraiw        a1, a4, 18
                  c.srai       s1, 7
                  c.addw       a4, a5
                  mulw         ra, tp, a5
                  add          s1, a7, s2
                  mulhu        s5, gp, s6
                  slli         t3, s6, 33
                  c.sub        a2, s1
                  c.sub        a3, s0
                  c.xor        a3, a4
                  xori         s2, zero, -584
2822:             mul          s8, t6, s6
                  rem          s7, a1, a5
                  addiw        s9, t3, 1645
                  srlw         s3, a5, s4
                  addw         s11, zero, t5
                  bge          a3, a3, 2847f
                  bltu         a1, s6, 2837f
                  c.or         a2, a1
                  remu         a1, a1, sp
                  subw         s0, s10, s11
                  slli         s11, t3, 44
                  slt          t1, t0, t5
                  c.andi       a0, -1
                  srli         tp, a3, 30
                  remuw        a1, s3, t4
2837:             or           s2, t3, t0
                  xor          tp, tp, gp
                  sllw         a1, s7, a5
                  c.sub        s1, a0
                  beq          s8, a2, 2860f
                  c.bnez       a2, 2859f
                  bge          s8, a3, 2844f
2844:             bgeu         s10, s2, 2846f
                  mulw         s8, a0, t1
2846:             sltu         s7, t5, t6
2847:             c.addi4spn   a2, sp, 896
                  bne          t6, t4, 2858f
                  c.lui        t1, 22
                  addi         a7, a6, -924
                  rem          gp, t5, s8
                  c.add        a3, s6
                  bltu         a4, tp, 2859f
                  div          tp, s6, s4
                  c.and        a5, s1
                  slliw        a1, s0, 17
                  mul          s4, t3, t1
2858:             c.addiw      a1, -1
2859:             addi         s0, a2, -612
2860:             bgeu         t6, s7, 2861f
2861:             slt          s11, t5, a3
                  sraw         a4, sp, s4
                  add          ra, a2, s4
                  c.mv         s3, a5
                  c.lui        s4, 20
                  c.subw       a4, a3
                  c.or         a3, a3
                  blt          a7, t3, 2869f
2869:             c.mv         gp, a4
                  slti         s5, a6, 729
                  addi         s4, t2, -1942
                  c.andi       a0, -1
                  mulhsu       t6, t4, a2
                  c.subw       a3, a4
                  mulhu        a4, s11, t1
                  c.xor        a4, a2
                  auipc        gp, 964046
                  srlw         s1, t1, s1
                  bgeu         s7, t0, 2883f
                  sltu         a4, t6, t1
                  srl          t0, s7, ra
                  divuw        s1, s6, sp
2883:             c.bnez       a0, 2902f
                  c.andi       a2, -1
                  c.bnez       a3, 2888f
                  sraw         a7, a2, s2
                  c.beqz       a0, 2893f
2888:             sll          s1, s9, s4
                  or           s11, a0, a1
                  and          a6, s4, a0
                  sltu         sp, a4, sp
                  div          zero, a6, a5
2893:             c.add        s2, a2
                  addw         zero, a1, zero
                  bltu         a6, s6, 2899f
                  sltu         t4, a3, t2
                  c.srai       a1, 10
                  c.addi4spn   a0, sp, 288
2899:             c.srai       a3, 20
                  beq          s7, s11, 2904f
                  xori         a2, zero, 1521
2902:             sltu         t0, s11, s5
                  bge          s3, s11, 2917f
2904:             blt          ra, a5, 2921f
                  remuw        s4, a6, zero
                  xori         a2, s9, 1115
                  slli         a3, zero, 43
                  remu         s6, s5, gp
                  ori          a0, s11, 951
                  divuw        t0, a7, a6
                  divw         a6, s9, t4
                  c.xor        s1, s0
                  beq          t2, a0, 2917f
                  rem          sp, t3, a3
                  ori          s1, s4, -79
                  c.nop
2917:             addiw        t1, s2, -1262
                  sub          s4, tp, s10
                  ori          s9, s0, 1043
                  c.addi16sp   sp, 400
2921:             blt          t1, ra, 2941f
                  divw         zero, a6, a6
                  c.xor        a3, s0
                  addw         a5, a4, a4
                  remuw        ra, s3, ra
                  mulw         s3, sp, s7
                  slt          a1, tp, a2
                  sll          a0, a5, s8
                  c.addi16sp   sp, 384
                  divu         t1, s8, ra
                  sra          s8, a7, sp
                  mulw         s8, s10, s10
                  slli         a1, a1, 31
                  c.addiw      tp, 10
                  sra          gp, t6, s1
                  c.sub        a4, a1
                  c.add        s1, s9
                  srlw         zero, s5, t4
                  c.addw       a0, a2
                  bne          a4, a2, 2954f
2941:             slt          a3, a0, zero
                  or           t1, s3, s3
                  addiw        t0, s3, 824
                  srliw        s11, a3, 27
                  slliw        s5, a7, 4
                  c.andi       a4, 0
                  c.srli       a2, 26
                  c.subw       a1, a1
                  mulh         t1, zero, s6
                  remu         s7, s1, t1
                  addiw        t4, s6, 1280
                  remu         sp, s4, s1
                  slti         s8, s1, 1638
2954:             andi         a6, a4, -1867
                  divw         s0, s11, t5
                  sraw         tp, s9, a2
                  c.mv         t1, ra
                  srl          t1, t2, a3
                  sra          s3, ra, s9
                  c.lui        a1, 10
                  addi         s6, s7, -163
                  lui          s1, 850457
                  srli         zero, s0, 10
                  c.srai       a1, 24
                  sraiw        s7, a5, 3
                  slti         s2, a1, -1949
                  andi         a6, ra, 488
                  remuw        s8, s0, s9
                  c.srli       a1, 10
                  remu         a4, s1, a1
                  remuw        s8, zero, s0
                  subw         a2, tp, a1
                  srli         s11, a2, 48
                  xor          s1, s1, a5
                  and          t1, a4, s6
                  remuw        t6, a7, s11
                  remuw        s6, zero, s8
                  addi         ra, s4, -1786
                  subw         s8, a4, s5
                  nop
                  blt          a5, zero, 2991f
                  and          a0, s5, s0
                  ori          s5, a3, 277
                  mulw         sp, a7, t6
                  mul          t6, s6, s7
                  slliw        s11, s6, 11
                  c.nop
                  addw         s1, t1, s2
                  addiw        s4, s2, 1164
                  mulhu        s6, s4, a7
2991:             div          t1, s11, s11
                  bgeu         s1, s6, 3007f
                  xori         s3, a6, 137
                  srai         s8, t0, 23
                  addi         s7, t3, -569
                  c.srai       a1, 28
                  sltiu        s1, tp, -1006
                  addi         tp, s5, -1990
                  c.nop
                  sra          a1, s2, t3
                  sltiu        s0, a2, 692
                  lui          t4, 725969
                  c.sub        a5, a3
                  slli         t1, s6, 15
                  mulhsu       s6, s5, a5
                  slt          t6, sp, t3
3007:             c.sub        s1, s1
                  andi         gp, s4, 811
                  and          zero, sp, t0
                  xori         t6, s1, -477
                  c.or         a5, a0
                  mul          s9, a4, s5
                  remw         s11, s10, s11
                  mulw         t0, t5, s11
                  lui          gp, 415190
                  sltiu        s2, a7, -1150
                  divw         a1, zero, a1
                  sltu         t1, s1, a7
                  mulw         t0, a0, s11
                  c.nop
                  div          s2, s10, t4
                  c.andi       a2, -1
                  slliw        s5, s9, 0
                  divuw        s7, t2, gp
                  addi         t6, s3, 701
                  srlw         s7, s0, a4
                  c.bnez       a4, 3037f
                  rem          a7, s3, a3
                  bltu         tp, s10, 3031f
                  beq          s7, sp, 3036f
3031:             c.addi4spn   a4, sp, 384
                  div          t3, a1, s9
                  slliw        s9, a6, 7
                  c.slli       s11, 21
                  auipc        s4, 84554
3036:             bne          gp, ra, 3037f
3037:             c.or         a5, a0
                  c.xor        s1, s1
                  addw         a4, a2, a0
                  divw         t3, t4, a1
                  srlw         s9, s6, t4
                  divw         a1, a4, t6
                  sraw         a3, a7, a7
                  add          a3, a5, a2
                  sltiu        zero, t3, 1421
                  srl          s4, a0, s11
                  lui          zero, 340196
                  sraiw        s3, sp, 29
                  slt          a2, a2, gp
                  ori          a7, s10, 1737
                  la           a1, sub_1
                  addi         a1, a1, 436
                  beq          s5, a1, main_j2 #branch to jump instr
                  c.srli       s1, 3
                  remu         s8, t5, s11
                  c.nop
                  auipc        zero, 67220
                  c.addi16sp   sp, -16
main_j2:          jalr         s4, a1, -435 #jump main -> sub_1
                  c.sub        a2, a2
                  c.mv         s0, t1
                  c.and        s1, a3
                  srlw         a7, s2, s11
                  slti         zero, s4, -150
                  c.nop
                  sltu         s6, s9, s7
                  srliw        s5, a5, 24
                  mulw         a6, a4, s7
                  mul          gp, t3, t5
                  bgeu         s11, t3, 3077f
                  slliw        a2, a0, 21
                  c.andi       a1, -1
                  slt          zero, s1, s8
                  c.beqz       s0, 3074f
                  divw         a5, s1, s1
                  mul          s8, s0, s5
                  c.addw       s1, a5
                  sraiw        s1, t6, 1
                  c.sub        a3, a1
                  srliw        s4, a2, 25
                  remuw        gp, t2, a4
                  addi         tp, a2, 213
3074:             mulw         a3, s8, a5
                  srli         s6, t1, 19
                  addiw        s11, gp, -1440
3077:             bne          s3, a4, 3081f
                  c.addi4spn   s0, sp, 656
                  srl          t3, s11, sp
                  c.or         a1, a4
3081:             bne          a5, gp, 3090f
                  bgeu         s1, s11, 3096f
                  c.bnez       a5, 3092f
                  nop
                  remuw        a5, s4, a5
                  mulh         a7, s11, t5
                  c.srai       s1, 12
                  c.nop
                  divw         a6, ra, t0
3090:             div          a3, t5, zero
                  and          t0, a0, gp
3092:             c.subw       a5, a5
                  bgeu         a4, zero, 3103f
                  or           s4, a7, gp
                  c.srai       a1, 2
3096:             slti         tp, s2, -1733
                  bge          a1, tp, 3106f
                  remw         t0, tp, a7
                  sltiu        gp, s5, -1386
                  sltiu        a7, t0, -722
                  bge          s7, s6, 3121f
                  nop
3103:             sra          s3, s11, t1
                  bge          t2, s9, 3121f
                  sraiw        a3, s9, 31
3106:             srlw         s4, s4, zero
                  c.lui        s7, 12
                  slt          gp, t2, s9
                  c.subw       a2, s0
                  slli         gp, s9, 17
                  srlw         a6, s2, s7
                  remw         s11, a6, s10
                  xori         a3, t6, 686
                  c.addi       t4, 18
                  srli         t6, s1, 41
                  bge          s10, sp, 3119f
                  ori          ra, s9, 1395
                  c.beqz       a2, 3122f
3119:             add          t1, s10, t0
                  divw         a7, a0, s7
3121:             mulw         s7, t3, s11
3122:             sra          s3, s3, a4
                  c.addi4spn   a4, sp, 160
                  c.addi       s9, 15
                  remw         zero, zero, t4
                  addiw        s3, s1, -1561
                  sraw         sp, s5, s4
                  sraw         s1, s11, a1
                  and          s2, s2, t4
                  addw         gp, s6, s1
                  xori         tp, t3, 731
                  ori          sp, t5, 673
                  nop
                  c.addw       a2, a3
                  mulhsu       a7, t3, gp
                  c.addiw      a3, -1
                  c.slli       a2, 30
                  c.slli       sp, 10
                  sltiu        a0, t6, 516
                  mulhu        s8, ra, s9
                  slti         a4, tp, 1368
                  divuw        s3, t5, a5
                  slliw        a4, a7, 17
                  sllw         t1, s0, a0
                  c.sub        a5, a1
                  srl          s11, a1, tp
                  la           a7, region_0+864 #start riscv_hazard_instr_stream_3
                  lbu          s0, 23(a7)
                  lb           s9, -11(a7)
                  sb           s4, 33(a7)
                  lb           s9, -43(a7)
                  lb           s0, -21(a7)
                  divw         s0, zero, s9
                  lbu          s0, -33(a7)
                  lb           s6, 5(a7)
                  c.addw       s0, s0
                  lbu          zero, -2(a7)
                  c.sub        s0, a1
                  lbu          s0, 21(a7)
                  sw           s4, 48(a7)
                  lhu          s6, -54(a7)
                  lbu          s9, 49(a7)
                  sb           a1, 5(a7)
                  lb           zero, -13(a7)
                  sw           zero, 28(a7)
                  lbu          s9, -48(a7)
                  div          s9, a1, s4
                  lb           s6, -10(a7)
                  sw           zero, -16(a7)
                  lb           a1, -35(a7)
                  slli         a1, s0, 28
                  c.addiw      s0, 10
                  sltu         s6, s6, s6
                  c.or         a1, a1
                  remw         zero, s0, s6
                  lhu          s6, -38(a7)
                  remu         a1, s4, s6
                  sh           s6, -6(a7)
                  sra          a1, s6, s0
                  lwu          s0, 64(a7)
                  c.lui        s6, 8
                  sb           s4, -1(a7)
                  lb           s6, 62(a7)
                  c.addi       s0, 26
                  c.nop
                  lh           s9, -50(a7)
                  sb           zero, 1(a7)
                  lbu          s6, 38(a7)
                  lhu          a1, -22(a7)
                  lbu          s4, 7(a7)
                  sb           s4, 57(a7) #end riscv_hazard_instr_stream_3
                  c.sub        a2, a5
                  c.li         a5, 14
                  slt          a0, gp, t0
                  or           s4, a4, tp
                  c.sub        a2, s1
                  c.lui        a3, 30
                  mul          s1, t3, s10
                  add          t4, s0, a5
                  slti         tp, a5, 420
                  srai         s6, a5, 19
                  addiw        t3, zero, -1111
                  c.srli       s1, 5
                  c.nop
                  srai         tp, s7, 2
                  divu         tp, s5, s10
                  c.add        t3, t5
                  c.subw       a3, a4
                  bne          t5, s7, 3181f
                  bne          a3, s3, 3174f
                  sllw         s0, gp, t5
                  addw         s4, a3, a7
                  slti         s4, s1, -1695
                  subw         a4, s2, a2
                  addw         t3, s9, a0
                  sra          s1, t2, tp
                  or           s2, s8, t3
                  c.addi4spn   a2, sp, 960
3174:             c.bnez       a1, 3191f
                  addi         sp, zero, 1757
                  c.srai       a5, 14
                  beq          a0, a6, 3191f
                  bltu         a4, tp, 3184f
                  c.lui        a0, 20
                  c.sub        a2, a0
3181:             mulh         a5, t0, t1
                  c.and        a5, a1
                  slti         t0, s0, -852
3184:             mul          a2, s0, a5
                  c.or         a2, a5
                  bge          s8, t6, 3192f
                  c.bnez       a3, 3191f
                  sllw         ra, s1, a7
                  c.addi       t3, -1
                  slt          a6, s8, s7
3191:             srli         a2, s4, 7
3192:             div          sp, s9, tp
                  c.or         a2, a1
                  c.sub        a2, a0
                  bgeu         t4, a0, 3205f
                  mulhu        s8, a1, s5
                  slliw        s1, s3, 7
                  c.or         a3, a2
                  c.and        a0, a5
                  sltu         s9, s9, s5
                  remuw        s3, a6, sp
                  andi         s1, sp, -846
                  c.srai       s1, 20
                  c.bnez       a5, 3210f
3205:             c.or         a3, a0
                  nop
                  auipc        t6, 320117
                  xor          a5, t4, t6
                  c.mv         a6, t5
3210:             mulh         t1, t5, a5
                  andi         s5, sp, 1682
                  or           a4, gp, a2
                  slti         s3, gp, -1074
                  auipc        a5, 385525
                  or           t1, t2, a5
                  remu         s1, a0, t5
                  remw         s6, ra, s4
                  la           s4, region_0+329 #start load_store_instr_stream_1
                  lb           tp, 1524(s4)
                  la           a7, region_0+72 #start load_store_instr_stream_0
                  sb           s1, 129(a7)
                  sb           t1, -199(s4)
                  lb           s5, 1727(a7)
                  sb           a4, 1066(s4)
                  sw           t1, -20(a7)
                  sb           t4, 1561(s4)
                  lb           a1, 683(a7)
                  lb           s6, 713(s4)
                  lh           t0, 1649(s4)
                  lbu          s2, 525(a7)
                  lb           a5, 1261(s4)
                  lbu          t6, 1693(a7)
                  lhu          gp, 605(s4) #end load_store_instr_stream_1
                  lb           s2, 1779(a7) #end load_store_instr_stream_0
                  ori          a7, t1, -687
                  c.srli       s0, 23
                  c.slli       s4, 10
                  srl          t0, s4, t5
                  c.li         s7, -1
                  slt          sp, s4, a4
                  c.addiw      t0, 15
                  nop
                  slliw        gp, tp, 15
                  mulh         a4, s3, s4
                  ori          t4, a5, -315
                  remw         s1, s5, a3
                  beq          t6, s6, 3240f
                  sra          a6, a2, s4
                  sraiw        s5, t2, 27
                  remw         t0, s11, sp
                  divw         s3, s4, s0
                  xor          tp, s5, s7
                  xor          t1, s7, a7
                  c.sub        a5, a1
                  c.add        s0, t4
                  auipc        s1, 894958
3240:             c.beqz       a1, 3254f
                  sltu         s9, s3, s6
                  srli         t3, a5, 45
                  c.add        a5, s3
                  sll          s7, a3, t0
                  c.or         a4, s1
                  addi         a4, sp, -1264
                  or           a3, s5, s0
                  c.addiw      s8, 23
                  subw         a7, t2, t2
                  c.add        s3, a6
                  remu         t6, s2, s7
                  bne          a4, t3, 3267f
                  remu         tp, t3, s0
3254:             bge          s7, gp, 3273f
                  blt          a1, t3, 3257f
                  sltu         t4, t5, s5
3257:             sraiw        s2, a3, 14
                  addw         s9, a5, s7
                  and          s3, a4, s2
                  addiw        t4, sp, -1696
                  sll          a5, s7, s0
                  andi         t1, a6, -400
                  c.srai       a2, 9
                  bltu         t6, a3, 3273f
                  c.add        s2, tp
                  c.addiw      a7, 27
3267:             c.slli       t4, 16
                  bne          s9, s10, 3288f
                  divuw        a6, s11, a0
                  and          s8, t3, tp
                  c.add        s6, ra
                  c.srli       a5, 28
3273:             c.addi4spn   a5, sp, 32
                  bge          a6, s10, 3294f
                  c.li         s5, -1
                  addiw        a0, a5, -572
                  sll          a2, sp, ra
                  divuw        s7, s4, a1
                  mulhsu       s4, a4, sp
                  srai         s3, s11, 61
                  c.slli       tp, 15
                  c.addi4spn   a4, sp, 208
                  beq          a5, a7, 3284f
3284:             nop
                  and          a6, a0, a5
                  xori         a3, s3, 1948
                  c.li         a0, -1
3288:             c.add        s1, t5
                  c.mv         t6, a3
                  c.slli       a3, 2
                  c.xor        s1, a1
                  c.addi4spn   s1, sp, 336
                  slti         a6, a7, 1420
3294:             sraiw        t4, t3, 0
                  remw         a1, s6, s2
                  c.lui        t4, 29
                  c.andi       a2, -1
                  c.mv         s7, t0
                  c.li         t6, -1
                  addi         gp, a4, -1624
                  c.addi       s0, 2
                  c.lui        s5, 23
                  remuw        zero, zero, sp
                  c.slli       t0, 4
                  c.addi4spn   a5, sp, 48
                  bge          a7, tp, 3307f
3307:             add          a4, t4, s7
                  mulhu        a3, s2, gp
                  bltu         s0, a0, 3325f
                  addiw        sp, s5, 658
                  c.beqz       s1, 3312f
3312:             c.addiw      s7, -1
                  sra          s1, gp, a1
                  sltu         t6, s9, a7
                  slliw        s4, a4, 18
                  c.addi4spn   a3, sp, 304
                  lui          a4, 879999
                  mul          t1, a3, a3
                  sra          s2, s8, zero
                  c.mv         s4, gp
                  c.nop
                  c.andi       a1, 11
                  c.srai       a4, 13
                  slliw        a3, a4, 0
3325:             mul          a1, s8, a3
                  c.lui        t4, 14
                  slliw        a2, zero, 5
                  c.srli       a1, 15
                  div          a2, a3, a5
                  divu         sp, t4, s4
                  xor          a0, a5, s7
                  bge          a0, s2, 3336f
                  c.bnez       a1, 3342f
                  c.srai       s0, 5
                  sra          sp, t6, t2
3336:             divw         a3, a5, t1
                  srliw        t4, ra, 13
                  c.xor        a0, a1
                  slli         sp, a4, 21
                  c.and        a1, a5
                  beq          a2, a0, 3345f
3342:             add          s8, a5, sp
                  rem          t1, a0, s0
                  addi         a4, zero, 2 #init loop 0 counter
                  c.mv         s4, s7
                  srliw        s2, t2, 3
                  addi         s11, zero, 5 #init loop 0 limit
                  or           sp, s1, s4
main_92_0_t:      sltu         tp, s3, zero
                  andi         t4, t3, 1131
                  slli         a5, t1, 1
                  addi         a4, a4, 10 #update loop 0 counter
                  c.add        s3, a4
                  bltu         a4, s11, main_92_0_t #branch for loop 0
                  nop
                  sra          s4, gp, s2
3345:             lui          s4, 335516
                  remu         zero, s7, a3
                  remuw        s11, s1, s5
                  c.slli       t0, 31
                  nop
                  sltu         t0, s3, zero
                  srlw         s4, s1, a0
                  remuw        s2, a0, a4
                  sra          a6, a7, s2
                  c.or         s0, a2
                  c.add        a5, t3
                  addiw        s5, s2, -362
                  divw         a1, s3, gp
                  or           a2, a7, a4
                  bltu         a4, t0, 3363f
                  c.or         a3, a3
                  mul          a3, s7, a6
                  sub          ra, s7, s11
3363:             c.add        s0, t6
                  slt          t0, s11, s11
                  c.addi4spn   a1, sp, 704
                  add          a7, ra, t0
                  blt          a7, zero, 3377f
                  bgeu         s11, s2, 3382f
                  remuw        a7, s10, t5
                  bltu         s4, s2, 3379f
                  mul          t1, gp, s10
                  sll          s2, t6, s5
                  sll          a7, t5, t5
                  c.and        a1, a3
                  subw         t0, s8, a0
                  c.bnez       a2, 3380f
3377:             mulhu        a0, s8, s8
                  c.addiw      a4, 10
3379:             mulw         a3, t1, s10
3380:             srliw        s6, t2, 9
                  c.subw       a1, a5
3382:             mulh         s11, t5, s8
                  mulh         s4, t4, gp
                  c.li         a4, 0
                  sra          a1, s8, ra
                  and          a7, s11, t4
                  slti         s6, s5, -212
                  bltu         a0, s0, 3402f
                  xori         s3, a0, 1622
                  rem          t1, a5, sp
                  beq          s9, a1, 3400f
                  c.mv         t1, s1
                  remuw        s5, t0, s2
                  lui          t6, 65714
                  c.addi       a5, 3
                  c.mv         t1, s0
                  c.add        s5, s2
                  beq          t2, s10, 3402f
                  sll          s1, a0, gp
3400:             mulhu        s4, s3, a3
                  c.sub        s1, s0
3402:             addi         t0, a6, 383
                  c.srli       a5, 5
                  sltiu        a7, t1, -1712
                  divu         tp, s9, t2
                  sltiu        a3, a7, 1250
                  c.addi       s5, -1
                  lui          a0, 415396
                  rem          t1, a3, s10
                  sraiw        s8, t3, 12
                  c.or         a3, a0
                  remw         tp, ra, s4
                  c.nop
                  mulhsu       s4, s9, s3
                  c.lui        s9, 30
                  c.lui        t4, 10
                  mulhsu       s11, t6, gp
                  mulh         s6, t3, a4
                  slti         s1, a1, -82
                  rem          s3, s5, s8
                  or           a7, s6, a2
                  sraiw        s0, a0, 6
                  beq          s6, s6, 3432f
                  xor          t1, a6, a6
                  slliw        gp, s11, 3
                  sraw         s5, a2, gp
                  ori          tp, t0, -1754
                  slliw        a5, tp, 9
                  sll          s9, s4, s8
                  c.xor        a2, a0
                  c.xor        a5, a1
3432:             mulhsu       a5, a3, a2
                  slt          s4, t6, t4
                  sraw         t4, s1, s6
                  c.addi4spn   a2, sp, 688
                  c.bnez       a0, 3445f
                  slt          s5, ra, s10
                  c.bnez       a4, 3439f
3439:             mulhu        t1, t3, t1
                  slli         t1, s5, 61
                  c.bnez       a3, 3451f
                  xor          s4, t5, s8
                  add          t6, s8, a2
                  ori          t3, a6, 793
3445:             remuw        s3, a5, s5
                  sll          t4, s9, s4
                  remw         a0, t0, a3
                  remu         t0, a3, gp
                  sra          s2, s7, a0
                  srai         a3, a6, 37
3451:             blt          s6, t0, 3461f
                  addiw        a3, s6, -952
                  div          s5, t2, t6
                  sll          s9, t6, s2
                  rem          a1, t1, s5
                  c.addi16sp   sp, 304
                  nop
                  bge          t1, s4, 3462f
                  mulw         a3, ra, s0
                  divuw        a3, s8, t2
3461:             sra          t3, s9, a4
3462:             slt          s3, s1, s6
                  c.addw       a1, a0
                  c.or         s0, s0
                  bltu         s4, a2, 3485f
                  c.addi16sp   sp, 256
                  c.nop
                  sraw         t0, s11, t5
                  sraiw        t0, s10, 16
                  remu         a7, ra, a2
                  subw         t1, gp, a5
                  c.addw       a1, a1
                  bne          t0, ra, 3487f
                  divu         t4, a2, a6
                  addiw        ra, s9, -1574
                  c.addi       s1, -1
                  slt          t1, t1, a2
                  beq          a3, a4, 3484f
                  srl          tp, t6, t6
                  add          s11, s2, s3
                  bne          s7, a0, 3498f
                  slli         s3, s9, 40
                  c.beqz       s0, 3489f
3484:             slliw        sp, s0, 31
3485:             slti         zero, s0, -601
                  sraiw        t4, t4, 12
3487:             srliw        s1, ra, 19
                  la           s3, region_1+794 #start riscv_load_store_hazard_instr_stream_10
                  lbu          a5, 85(s3)
                  sb           a1, 85(s3)
                  mulh         s8, s7, s5
                  rem          zero, a7, ra
                  sb           a6, 85(s3)
                  srai         a6, a3, 56
                  sllw         sp, t3, t3
                  lbu          sp, 85(s3)
                  lbu          a6, 85(s3)
                  lb           a5, 85(s3)
                  lbu          s4, 85(s3)
                  slt          a1, s10, a0
                  c.addiw      t6, 11
                  lb           s4, 85(s3)
                  lbu          s7, 85(s3)
                  lb           gp, 85(s3)
                  sb           a1, 85(s3)
                  sb           s9, 85(s3)
                  lbu          a3, 85(s3)
                  lb           s1, 85(s3)
                  sltu         a3, s7, t5
                  lbu          t4, 85(s3)
                  lbu          sp, 85(s3) #end riscv_load_store_hazard_instr_stream_10
                  mul          a4, a1, s1
3489:             remu         s2, s11, t3
                  srl          s9, s8, tp
                  srai         s0, s10, 26
                  rem          sp, s9, s6
                  and          sp, s11, tp
                  mulh         s9, ra, s9
                  c.srli       a4, 30
                  addi         t6, s6, -521
                  c.mv         t6, s0
3498:             bge          t4, ra, 3517f
                  c.lui        t3, 16
                  srai         s11, t1, 28
                  sltiu        a1, a3, 1402
                  c.andi       a1, 3
                  c.srai       a0, 23
                  slli         a4, t5, 60
                  auipc        a3, 560970
                  slli         s7, t5, 49
                  bne          s6, s1, 3510f
                  srliw        a6, s7, 5
                  c.beqz       s0, 3525f
3510:             divw         s3, t5, a1
                  mulhsu       a6, gp, s11
                  sraw         s1, s9, s7
                  add          s4, a7, a0
                  c.srli       a3, 26
                  c.xor        s1, s1
                  c.addi4spn   a0, sp, 704
3517:             and          s7, a3, a6
                  c.mv         a0, s2
                  c.addw       a1, a0
                  c.lui        s3, 23
                  sra          ra, s10, ra
                  slli         a4, t2, 18
                  c.li         a0, 24
                  c.slli       s6, 4
3525:             mulh         s6, s11, zero
                  divuw        a1, t1, s1
                  c.and        a4, s1
                  beq          s11, s10, 3530f
                  srliw        s1, ra, 7
3530:             c.li         t4, 18
                  c.andi       a4, -1
                  srli         a1, t5, 54
                  divw         a6, t3, s11
                  remw         s4, s2, tp
                  c.addi16sp   sp, 336
                  slt          a5, s5, s1
                  remw         a6, ra, s4
                  c.beqz       s1, 3544f
                  c.slli       t3, 6
                  and          a3, t2, a0
                  c.addi4spn   a2, sp, 464
                  mulhsu       a7, t4, s8
                  mulw         s4, zero, t0
3544:             remw         s0, s10, s11
                  ori          t3, s4, 915
                  c.lui        s7, 2
                  addiw        a6, s7, 1157
                  add          t4, s3, s3
                  sllw         a7, t0, a1
                  slli         s4, s8, 53
                  sraw         s4, t0, ra
                  lui          s2, 865581
                  slt          s3, t5, s10
                  addi         s1, zero, 96
                  lui          ra, 278904
                  sll          zero, a7, sp
                  c.add        s4, t2
                  c.addiw      s9, 10
                  c.and        a2, s0
                  mulhsu       s9, t5, a4
                  or           s5, t3, sp
                  remuw        t6, s8, s2
                  c.nop
                  bltu         sp, s2, 3581f
                  c.bnez       a3, 3580f
                  c.slli       t4, 9
                  or           a2, s5, gp
                  lui          ra, 496469
                  andi         t1, s2, 760
                  bgeu         t2, s8, 3579f
                  c.srli       a2, 18
                  and          sp, s6, zero
                  sra          zero, tp, a0
                  xori         s2, a5, 334
                  c.li         s5, 30
                  srl          t3, s2, ra
                  beq          s3, s5, 3578f
3578:             remuw        s7, s9, sp
3579:             srlw         s0, a5, s11
3580:             remu         a1, a6, s5
3581:             mulhu        s3, a1, a0
                  bgeu         s9, a4, 3586f
                  beq          s8, ra, 3587f
                  sllw         a1, a0, t6
                  slliw        a4, s6, 2
3586:             slti         s7, a1, -1275
3587:             c.or         a1, a0
                  c.beqz       s0, 3589f
3589:             sll          a2, s8, a1
                  c.slli       s1, 9
                  sraw         t0, a7, t6
                  c.li         tp, 5
                  srli         s3, t2, 16
                  bltu         a0, s5, 3604f
                  sub          s6, s9, s5
                  and          t3, t2, s7
                  bne          a6, a0, 3617f
                  c.andi       a0, 25
                  bne          a2, t6, 3613f
                  c.addiw      tp, 29
                  c.xor        a1, s1
                  xori         a5, zero, 400
                  nop
3604:             sltiu        a7, a7, 1641
                  c.addw       a4, a1
                  sltu         sp, t1, s0
                  c.addi       a2, 27
                  c.andi       a2, -1
                  sraiw        s8, t0, 0
                  sltiu        sp, a2, -1215
                  sltiu        ra, t1, -1828
                  srli         tp, s5, 39
3613:             xor          a5, ra, a1
                  c.lui        s2, 22
                  beq          sp, sp, 3619f
                  bltu         t4, tp, 3625f
3617:             c.add        a7, t3
                  c.addw       a2, a2
3619:             c.beqz       a0, 3623f
                  bge          s10, zero, 3629f
                  c.srli       a2, 8
                  sra          s5, s3, t1
3623:             srli         a2, tp, 15
                  mulw         s3, t4, s11
3625:             sltu         a4, s6, zero
                  ori          t6, s11, -1282
                  add          s6, s2, gp
                  c.lui        a3, 5
3629:             divw         a3, s1, t1
                  sltu         s7, s0, s2
                  bne          tp, a0, 3637f
                  c.beqz       a2, 3649f
                  sraw         a6, a2, a1
                  sltu         t4, a2, gp
                  lui          a6, 289337
                  addw         s8, s1, s8
3637:             c.slli       s6, 5
                  slliw        s2, sp, 1
                  c.addi16sp   sp, 240
                  c.beqz       a0, 3650f
                  c.or         a5, s1
                  c.li         t4, 6
                  divu         t3, gp, gp
                  addw         zero, s4, sp
                  slt          a5, a6, s0
                  c.srli       a0, 30
                  sllw         a4, s2, s6
                  srai         s11, a2, 40
3649:             xori         t0, s5, 621
3650:             c.srli       a0, 15
                  c.xor        a2, a2
                  subw         tp, s8, t6
                  sub          a1, a5, s8
                  add          s5, a4, ra
                  c.subw       a4, a0
                  c.slli       a3, 9
                  srlw         zero, a0, s3
                  srliw        ra, t2, 3
                  c.subw       a4, s1
                  sltu         a6, s11, t0
                  sub          a0, s0, s7
                  sraw         s1, s0, a6
                  mulhsu       sp, t0, s5
                  subw         a6, t0, a2
                  xor          a4, s7, a7
                  rem          zero, tp, t6
                  addw         s4, s4, a2
                  auipc        s7, 22895
                  c.lui        s0, 21
                  c.sub        a5, a0
                  sltu         a1, s3, a6
                  bne          t2, a6, 3687f
                  c.bnez       s1, 3682f
                  xor          a5, s3, t6
                  remu         a6, t0, a7
                  c.lui        a6, 12
                  c.addw       s1, a0
                  srli         zero, t4, 14
                  c.addi4spn   s1, sp, 560
                  mulhsu       s1, s2, a3
                  sllw         t6, t5, s3
3682:             divu         s7, zero, a7
                  c.add        gp, a3
                  beq          a5, a1, 3685f
3685:             c.mv         t1, t6
                  c.sub        a5, a2
3687:             srai         s6, t0, 60
                  add          sp, t3, gp
                  remu         s8, gp, s2
                  sraiw        ra, s10, 6
                  slliw        a0, a1, 7
                  sraiw        sp, s7, 18
                  srli         s7, s1, 39
                  sll          t6, sp, s3
                  xor          s2, s5, t5
                  divw         a7, t3, sp
                  c.mv         s9, s5
                  divw         gp, ra, s1
                  slli         s5, s4, 4
                  nop
                  c.subw       a5, s0
                  c.beqz       s0, 3716f
                  or           t1, s3, a3
                  c.slli       gp, 24
                  bge          a6, s3, 3714f
                  slti         s11, tp, 799
                  slti         s5, s5, 707
                  remu         a2, t4, ra
                  c.srai       a3, 1
                  bge          a4, s9, 3720f
                  subw         ra, gp, a7
                  sllw         a5, s4, a1
                  mul          a2, s3, t2
3714:             divuw        gp, s6, a6
                  mulh         t3, t2, s5
3716:             srl          t1, t5, s10
                  slti         a2, a4, -2009
                  slti         t1, s7, -1337
                  or           tp, t0, t1
3720:             slti         a0, s11, 1898
                  c.srai       s1, 7
                  c.sub        a1, a1
                  c.add        s1, t5
                  and          a1, s6, s11
                  bltu         t3, s8, 3745f
                  addiw        t1, t1, -986
                  c.addi16sp   sp, 368
                  slli         t1, a0, 2
                  mul          t1, s5, s8
                  auipc        s11, 199048
                  c.and        a1, a4
                  xori         a1, s8, 294
                  addiw        t3, tp, 115
                  c.li         a2, 9
                  bgeu         a3, s8, 3736f
3736:             addw         a1, s7, s7
                  c.nop
                  remuw        a3, t6, t3
                  sllw         s7, s11, a4
                  andi         t3, t4, -302
                  sltu         s9, s6, gp
                  sltu         zero, tp, t1
                  c.and        a4, s1
                  c.mv         s5, s3
3745:             srli         s7, t3, 41
                  addiw        sp, s10, 1882
                  srai         t3, s1, 43
                  c.addw       a4, a0
                  sraiw        t3, t0, 2
                  mulhu        a3, s6, a2
                  c.add        s2, t4
                  divw         s8, s9, t3
                  lui          t6, 250270
                  c.lui        s3, 3
                  mulhu        s8, s7, a7
                  c.addw       s0, a5
                  bltu         a1, s0, 3758f
3758:             or           s8, s10, s10
                  nop
                  c.li         s5, 5
                  blt          s0, t0, 3767f
                  slti         s2, a0, 17
                  c.srli       a5, 15
                  c.or         a0, s0
                  c.subw       a4, a2
                  c.mv         s8, t3
3767:             c.or         a4, a5
                  slt          t1, s2, t4
                  remw         s8, s6, sp
                  blt          s3, s6, 3774f
                  sra          a4, t3, a4
                  or           a1, s8, t2
                  c.srli       s1, 1
3774:             remu         s0, t0, t4
                  slli         a4, s6, 41
                  sltu         t6, s8, s8
                  beq          s3, tp, 3781f
                  andi         s5, a2, 723
                  mulhu        s9, a5, a5
                  srai         t6, s1, 21
3781:             bgeu         s5, s7, 3783f
                  auipc        a0, 893797
3783:             rem          a3, a2, a7
                  c.lui        s7, 31
                  blt          t6, gp, 3799f
                  addi         t3, s8, -424
                  and          s6, s10, t2
                  c.andi       a3, -1
                  c.and        s0, s0
                  slt          t3, t0, s10
                  subw         a3, s1, t3
                  c.and        s1, s0
                  c.and        a0, s1
                  and          s6, tp, s1
                  addiw        s11, gp, 470
                  c.addi       gp, 3
                  c.sub        s0, a5
                  bltu         t2, s5, 3815f
3799:             addiw        t1, s11, 1773
                  div          s3, s8, a5
                  c.add        s8, s9
                  sllw         s5, a4, a1
                  mulw         a2, sp, s8
                  sra          tp, t5, t0
                  mulw         s7, s11, tp
                  subw         gp, s8, a1
                  c.beqz       s1, 3817f
                  lui          a1, 856269
                  c.nop
                  c.and        s1, a4
                  add          s4, s5, s11
                  sllw         s4, s5, a3
                  xor          s5, s10, a7
                  c.addiw      a0, 11
3815:             mulw         a7, s0, s1
                  sltiu        a0, a6, -490
3817:             slli         a1, zero, 6
                  sllw         a1, gp, s6
                  srliw        s9, s7, 6
                  xori         t6, a2, 1689
                  slti         a5, tp, -1330
                  c.and        a2, a5
                  sltu         t3, t4, a0
                  c.addiw      s8, 15
                  or           a1, t4, s9
                  srli         s6, s1, 2
                  div          s9, t0, t1
                  c.addi16sp   sp, 464
                  xor          s0, gp, gp
                  c.add        s11, s8
                  remw         a3, t1, a7
                  srl          gp, s4, s9
                  addiw        s7, ra, 1204
                  mulhu        tp, a6, tp
                  c.beqz       a0, 3849f
                  mul          t4, s11, s0
                  srl          s2, zero, s7
                  remuw        s6, t3, a3
                  xori         s5, s7, -1620
                  c.sub        a2, a0
                  slt          t4, tp, t4
                  sltu         s0, sp, sp
                  rem          sp, s4, s6
                  addiw        a0, s0, 1972
                  srliw        a2, a1, 28
                  mul          t6, zero, a4
                  nop
                  c.lui        a5, 22
3849:             bne          sp, s9, 3852f
                  lui          a2, 406874
                  c.lui        s2, 19
3852:             c.and        a0, s0
                  c.nop
                  remw         t3, s7, s2
                  c.li         t4, 15
                  sraiw        t6, s5, 28
                  sll          zero, a2, s3
                  xor          gp, a5, t2
                  slt          a4, s1, a0
                  bgeu         s0, a1, 3866f
                  nop
                  slti         gp, s9, 2039
                  subw         s0, a2, a2
                  mulhsu       a3, s1, t5
                  c.subw       a3, s0
3866:             sll          t6, t6, s7
                  auipc        sp, 908325
                  sltu         s11, s10, s11
                  divu         a7, t1, t1
                  c.xor        s1, a4
                  subw         s2, a2, s5
                  c.and        a2, s1
                  srlw         tp, s6, s10
                  xori         ra, t3, 1952
                  c.li         t4, -1
                  add          s7, t0, zero
                  divu         s0, s8, s6
                  c.and        a3, a2
                  or           zero, s9, t1
                  srl          a1, a0, a6
                  c.addi4spn   s0, sp, 672
                  remw         a6, a6, s2
                  mulhu        s1, t6, t5
                  c.bnez       a0, 3900f
                  c.srli       a4, 4
                  c.slli       s4, 25
                  divw         s5, s7, ra
                  add          ra, s0, a7
                  la           a6, amo_0+32 #start riscv_amo_instr_stream_0
                  la           s6, amo_0+40
                  la           a7, amo_0+32
                  la           t1, amo_0+56
                  amominu.w.aq  gp, s2, (t1)
                  amoand.w.rl   s9, gp, (s6)
                  amominu.d     s11, t1, (a6)
                  amoadd.w.rl   s5, t3, (a7)
                  c.xor        a0, s1
                  amoor.d.rl    a1, tp, (s6)
                  amoswap.w.rl  t4, t3, (s6)
                  amomin.d.rl   s0, t4, (a6)
                  amomax.d.aq   s5, t2, (t1) #end riscv_amo_instr_stream_0
                  c.addiw      t0, 10
                  sraiw        t3, s5, 28
                  xori         a3, ra, 889
                  sll          s7, t6, s9
                  mul          a1, s1, s7
                  sltiu        t6, s9, -392
                  sltiu        gp, s7, -1601
                  mulh         a7, t4, s4
                  subw         s0, a2, s7
                  mul          a5, gp, t3
                  bltu         t3, s9, 3918f
3900:             srli         s2, a0, 11
                  subw         s5, a5, s9
                  beq          s7, s4, 3906f
                  andi         sp, gp, 1039
                  c.add        a3, s6
                  sra          s5, t1, a3
3906:             add          s11, a4, s7
                  c.lui        a7, 8
                  sub          t3, s8, tp
                  remw         gp, ra, a7
                  sltiu        s4, a6, 555
                  c.and        a0, a3
                  c.li         s9, -1
                  bge          s2, s5, 3933f
                  bne          s5, t0, 3928f
                  ori          zero, s7, -961
                  mulh         tp, s2, s8
                  remu         s7, s5, s4
3918:             auipc        a6, 713454
                  c.addi       t0, 21
                  mulw         a4, s9, t2
                  c.addi       s9, -1
                  xori         t0, a1, 727
                  addiw        s2, s6, 1547
                  slt          zero, t2, a5
                  slli         s0, a0, 32
                  c.addi16sp   sp, -16
                  c.beqz       a5, 3931f
3928:             slli         zero, sp, 53
                  slt          s0, t0, s1
                  c.lui        a2, 31
3931:             divw         a1, a6, t1
                  sraiw        tp, a3, 5
3933:             subw         a5, s2, a2
                  sll          s5, s6, t5
                  c.beqz       s1, 3950f
                  sllw         s8, tp, a6
                  c.addi4spn   a5, sp, 48
                  srli         s4, sp, 17
                  c.addiw      t4, -1
                  and          ra, a2, t3
                  c.beqz       a5, 3960f
                  srli         s5, a2, 18
                  sub          t4, s4, s1
                  srlw         a1, a5, t3
                  mulhsu       a0, a4, a7
                  sltiu        t0, a6, -1585
                  beq          a5, s7, 3967f
                  remu         s0, t6, a1
                  sltiu        t4, s7, 1817
3950:             beq          t0, t3, 3954f
                  andi         gp, s8, -2013
                  divu         s11, s9, s3
                  srl          t0, a5, t0
3954:             c.srai       s1, 22
                  slliw        gp, a1, 9
                  bne          s10, a2, 3957f
3957:             addiw        t6, a6, -1593
                  auipc        a0, 723923
                  sra          s7, a4, s11
3960:             c.subw       s1, a4
                  c.xor        a3, a2
                  c.li         a4, 27
                  add          sp, s11, s10
                  xori         s8, a3, 525
                  ori          a6, t6, -775
                  divuw        s7, a7, a7
3967:             mulhu        s8, s3, s6
                  bgeu         s2, a1, 3969f
3969:             addiw        t6, s9, 1167
                  c.beqz       s0, 3972f
                  mul          a4, a2, sp
3972:             c.addw       a3, s1
                  mulhsu       s11, a6, t2
                  c.nop
                  mulhu        s1, t5, a3
                  and          s6, a6, a3
                  sraw         s9, s5, t1
                  c.and        s1, a0
                  mulh         s2, s2, t1
                  c.addiw      ra, -1
                  c.addi16sp   sp, -16
                  c.addiw      sp, 21
                  slli         a5, gp, 39
                  sra          sp, s3, s11
                  srai         t4, a1, 9
                  c.slli       s2, 13
                  auipc        s1, 186706
                  divuw        t6, t0, t0
                  c.nop
                  bge          sp, a7, 3996f
                  c.addi4spn   s1, sp, 160
                  slti         a0, ra, 1444
                  c.or         s1, a1
                  beq          s1, t1, 3998f
                  c.bnez       a0, 4004f
3996:             ori          a7, t6, -396
                  sra          s11, a5, a3
3998:             sra          s5, s8, s11
                  c.lui        a6, 16
                  c.srai       a4, 16
                  divu         a5, s4, t5
                  divu         s11, zero, t2
                  sub          a6, s8, s11
4004:             mulh         s4, s0, s1
                  c.li         s3, 8
                  sltu         s9, tp, t3
                  c.addi4spn   s1, sp, 576
                  nop
                  c.add        sp, t1
                  nop
                  c.slli       s4, 25
                  c.srai       a0, 17
                  c.or         a5, a1
                  c.lui        a7, 27
                  rem          s5, s9, s0
                  srlw         s1, a2, t0
                  sraw         s8, sp, s1
                  c.xor        a3, a0
                  remw         a2, a2, a6
                  add          a7, s7, a5
                  bltu         a4, s5, 4031f
                  c.mv         s4, s10
                  bne          s7, t1, 4029f
                  lui          s11, 724950
                  c.andi       a5, 30
                  slliw        sp, t0, 17
                  c.add        t6, a6
                  sllw         s11, s2, s5
4029:             c.bnez       a4, 4039f
                  c.andi       a5, -1
4031:             c.addi       a5, -1
                  sraiw        t6, sp, 21
                  nop
                  lui          sp, 978843
                  xori         t1, gp, 566
                  srli         s0, a6, 18
                  sltu         zero, a7, a0
                  bltu         a0, s9, 4052f
4039:             beq          s0, a1, 4040f
4040:             and          s7, s4, t1
                  remu         s6, tp, s2
                  addiw        t3, a5, -1411
                  c.lui        a1, 16
                  c.addi4spn   a5, sp, 368
                  sra          tp, s11, ra
                  slti         a7, a4, 532
                  remu         s6, gp, a4
                  sraw         t0, t1, a4
                  add          tp, s2, s9
                  remuw        t4, s1, s0
                  mul          s6, s3, zero
4052:             c.addiw      s9, -1
                  and          s11, t5, a1
                  addw         s5, t3, s5
                  c.mv         s1, s10
                  c.srai       a4, 30
                  divuw        tp, t1, a3
                  c.beqz       a2, 4075f
                  sub          s2, sp, s6
                  ori          t3, s2, 215
                  addi         t6, s0, -1817
                  lui          s1, 903893
                  c.andi       a5, 9
                  c.addi4spn   a5, sp, 64
                  c.slli       a1, 12
                  addi         s4, t0, -776
                  sra          a5, a6, s0
                  bgeu         s1, t6, 4077f
                  div          t0, s7, ra
                  c.add        ra, s8
                  remu         s2, a0, s9
                  divu         zero, t4, t2
                  and          s3, a2, s3
                  slti         s3, s0, -6
4075:             c.or         s0, s1
                  c.add        a4, s11
4077:             sra          t1, ra, a0
                  sltiu        gp, s0, -1481
                  c.mv         t4, ra
                  and          t6, ra, s3
                  c.mv         t4, a6
                  c.addi16sp   sp, 464
                  remu         t4, tp, s11
                  srliw        s8, zero, 16
                  slliw        zero, a4, 27
                  add          s9, a2, s6
                  remw         a2, s2, s9
                  mul          s2, ra, gp
                  or           s4, s10, tp
                  bge          tp, s5, 4093f
                  c.srli       a2, 30
                  xor          s8, s9, s6
4093:             lui          t6, 717122
                  sllw         s11, s4, t4
                  c.sub        a0, a4
                  mul          a4, t6, s5
                  bge          s0, a2, 4111f
                  srai         s5, t4, 28
                  bgeu         ra, a7, 4116f
                  and          s9, a0, a0
                  mulhu        s0, s1, t5
                  c.addi       s6, 31
                  addiw        a0, t1, 427
                  addiw        sp, s8, -1265
                  sra          t1, s11, t4
                  divw         a5, ra, a7
                  c.lui        gp, 3
                  sllw         a5, a1, t2
                  c.andi       a5, -1
                  nop
4111:             andi         t3, s3, 1752
                  slli         t3, t3, 19
                  addw         t0, ra, s6
                  c.addi16sp   sp, -16
                  mulhu        s2, t3, tp
4116:             auipc        a4, 108398
                  c.li         a3, -1
                  c.beqz       a0, 4122f
                  divw         s1, s7, a6
                  sltu         zero, a5, a6
                  srai         s4, a5, 44
4122:             bltu         t6, sp, 4132f
                  sraw         t3, s4, zero
                  divw         a4, gp, s7
                  c.lui        a3, 25
                  xori         t4, tp, 138
                  mulhu        t3, t5, a7
                  xori         s5, t2, 678
                  c.addiw      sp, 29
                  remuw        a0, ra, s11
                  divuw        a6, t3, s3
4132:             c.subw       a3, a5
                  addi         a7, zero, 2 #init loop 1 counter
                  nop
                  addi         s1, zero, 6 #init loop 1 limit
                  slli         sp, a6, 3
                  c.addi4spn   a0, sp, 16
main_98_1_t:      remw         s9, t0, t1
                  addi         a7, a7, 2 #update loop 1 counter
                  srli         ra, t5, 63
                  divuw        a1, a1, t4
                  addi         s2, zero, 9 #init loop 0 counter
                  addi         t0, zero, 5 #init loop 0 limit
                  slli         s3, t3, 17
main_98_0_t:      mulh         t6, s7, s10
                  addi         s2, s2, -2 #update loop 0 counter
                  bgeu         s2, t0, main_98_0_t #branch for loop 0
                  c.add        s8, s6
                  sll          gp, ra, a1
                  srlw         a0, gp, s0
                  bltu         a7, s1, main_98_1_t #branch for loop 1
                  lui          s8, 512861
                  mul          a6, a0, t5
                  slliw        a6, a3, 15
                  remu         s3, ra, ra
                  add          a5, zero, a0
                  addi         s7, zero, 1699
                  bge          t5, a7, 4147f
                  la           s11, region_0+1701 #start riscv_hazard_instr_stream_7
                  sb           sp, 160(s11)
                  lb           a5, -201(s11)
                  sra          a3, a4, s0
                  c.addw       s0, s0
                  rem          sp, s0, a5
                  lbu          a4, 220(s11)
                  lhu          s0, 199(s11)
                  lb           gp, 131(s11)
                  c.andi       a4, 9
                  c.li         a5, 17
                  lbu          a5, 22(s11)
                  lbu          a5, 52(s11)
                  rem          sp, s0, a4
                  sb           a3, -162(s11)
                  sltu         s0, gp, gp
                  sb           a3, 61(s11)
                  sraiw        s0, a3, 10
                  slliw        a3, a5, 26
                  lbu          a5, 101(s11)
                  sb           a4, 204(s11)
                  c.li         gp, 28
                  rem          a3, a3, a5
                  sh           gp, -105(s11)
                  lb           gp, 52(s11)
                  nop
                  sw           a5, -73(s11) #end riscv_hazard_instr_stream_7
                  beq          s0, t2, 4143f
                  c.srai       a1, 7
                  srai         ra, ra, 52
                  sub          s3, a7, t2
4143:             blt          s10, t3, 4149f
                  mul          a2, s2, s3
                  mulhsu       a0, t4, t4
                  c.addi16sp   sp, 112
4147:             lui          sp, 764868
                  c.addiw      a0, -1
4149:             andi         zero, t0, -436
                  mulhsu       s7, tp, t2
                  c.addi       s8, 8
                  c.srli       a1, 9
                  div          a6, t2, t5
                  c.addi4spn   s1, sp, 208
                  c.addiw      t0, -1
                  srli         s11, t1, 37
                  beq          zero, a6, 4177f
                  c.add        sp, ra
                  c.li         t6, 7
                  srai         gp, t5, 3
                  c.xor        a3, a3
                  c.nop
                  srl          t1, s0, a5
                  c.xor        s0, a0
                  sltiu        s4, s5, 1623
                  slliw        s9, s2, 7
                  c.addiw      sp, -1
                  auipc        t1, 340864
                  blt          a2, s5, 4178f
                  sraiw        a1, t5, 30
                  mulhu        ra, s11, t1
                  c.or         s0, a5
                  sltiu        a6, t1, -781
                  c.sub        a4, a1
                  bltu         s9, s6, 4191f
                  bne          s10, ra, 4190f
4177:             bltu         t0, zero, 4183f
4178:             mulh         s5, a6, s5
                  divw         a3, tp, tp
                  srai         tp, t5, 33
                  mulhu        a4, a1, a0
                  sraw         a5, s1, a4
4183:             xori         tp, t6, 1960
                  c.and        a3, a4
                  andi         s7, a7, 353
                  bne          s9, s11, 4200f
                  blt          tp, a3, 4197f
                  c.mv         gp, a3
                  c.andi       a2, 20
4190:             andi         t4, a6, 177
4191:             divuw        s0, zero, sp
                  slli         tp, s0, 10
                  c.srai       a2, 12
                  bne          a7, gp, 4210f
                  c.li         s7, -1
                  remw         zero, t1, a7
4197:             bge          t1, a4, 4201f
                  c.xor        s0, a0
                  srl          gp, s10, a6
4200:             c.or         s1, a1
4201:             c.subw       a3, a2
                  c.and        a0, a4
                  sraiw        s9, t6, 15
                  sllw         a5, s4, s7
                  div          t1, t3, t4
                  mulw         t3, s7, zero
                  bgeu         s2, s11, 4211f
                  mulw         t0, gp, tp
                  lui          s4, 516863
4210:             add          t6, s1, a5
4211:             c.lui        t0, 3
                  c.mv         tp, sp
                  c.xor        a1, a1
                  srliw        s4, t1, 23
                  slli         a6, a6, 6
                  slliw        s7, s4, 18
                  c.andi       s1, 25
                  add          s3, a5, s11
                  c.slli       s6, 3
                  mulhu        a4, a1, s1
                  c.add        a6, ra
                  c.or         a3, s0
                  divuw        s0, s1, a5
                  srli         a2, t4, 18
                  divuw        sp, s5, s4
                  bge          a5, a3, 4241f
                  c.and        a2, a0
                  slt          tp, s7, t0
                  mulw         t1, a3, a0
                  mulh         t1, t1, s6
                  divuw        t6, s1, a6
                  remw         a4, s4, s11
                  c.mv         t6, s1
                  c.srai       s0, 8
                  mul          t0, t3, s11
                  slt          t3, s8, s6
                  c.subw       a2, a0
                  slt          a7, a7, t6
                  c.addw       a0, a3
                  sra          zero, s3, s11
4241:             divu         a4, s10, a1
                  c.slli       t4, 2
                  c.srli       s0, 10
                  slli         gp, s11, 31
                  c.beqz       a4, 4255f
                  sltu         s2, s3, gp
                  sub          a0, t2, t5
                  mul          s0, t1, a6
                  bltu         a3, s8, 4258f
                  srliw        s4, ra, 9
                  mulh         t1, s7, s3
                  addiw        gp, s0, 1025
                  srliw        s5, a5, 6
                  xori         a3, a3, 1567
4255:             c.andi       s1, -1
                  divu         t3, s2, s1
                  c.slli       a1, 15
4258:             c.sub        a5, a4
                  bltu         ra, t5, 4278f
                  slt          a2, t6, ra
                  slt          a6, s10, s7
                  xori         t3, a4, 173
                  sll          a4, t2, a0
                  addiw        s0, t5, -1540
                  sraiw        sp, ra, 14
                  c.slli       a3, 20
                  slt          s0, zero, gp
                  c.lui        s8, 30
                  auipc        t3, 401508
                  c.sub        a0, a5
                  mulhsu       s6, s1, s4
                  srliw        s6, a2, 26
                  slli         a6, t0, 9
                  remw         t3, a1, t6
                  bge          s5, s9, 4279f
                  mulh         a2, a4, a2
                  beq          s11, t3, 4278f
4278:             c.beqz       a2, 4282f
4279:             c.mv         s0, sp
                  sltiu        a6, a6, 1683
                  sra          t3, s1, ra
4282:             sraiw        s8, t5, 12
                  c.andi       s1, 21
                  slliw        t1, a4, 10
                  addiw        tp, a6, 1676
                  srl          a3, a0, s6
                  slti         s11, s2, -356
                  or           tp, s3, s6
                  slti         ra, t0, -736
                  srliw        sp, t3, 18
                  remuw        t3, s2, s10
                  auipc        ra, 157116
                  srai         s6, ra, 22
                  blt          a1, s9, 4311f
                  c.add        a6, s6
                  nop
                  mulhsu       t4, t0, s6
                  slt          s6, a4, s10
                  c.addi16sp   sp, 384
                  or           a5, a5, t1
                  mul          s4, t1, t5
                  sltiu        a0, a2, 1809
                  mulhu        gp, s3, t3
                  c.bnez       s0, 4313f
                  c.subw       s1, a4
                  sllw         gp, s5, a3
                  rem          t3, sp, ra
                  slli         a4, tp, 4
                  c.addw       s1, s0
                  c.addw       a2, s1
4311:             c.li         s2, 13
                  c.addiw      s0, 27
4313:             c.addi       sp, -1
                  srai         s1, a2, 3
                  slli         a4, a1, 54
                  slli         s1, ra, 11
                  c.xor        s1, a5
                  c.and        a4, a2
                  sra          a3, a5, a6
                  addw         a6, a7, s3
                  c.nop
                  slti         t3, s9, -1052
                  mulhu        s6, s1, t0
                  sll          sp, s5, a3
                  c.addi16sp   sp, -16
                  c.add        a3, s5
                  c.add        s6, t0
                  xori         t4, ra, 1556
                  c.subw       s1, a0
                  auipc        t4, 970429
                  divu         s3, s11, t2
                  nop
                  add          a1, s2, a7
                  c.bnez       a0, 4343f
                  rem          t4, s6, s5
                  remuw        a6, s9, a3
                  mul          a0, s3, s5
                  divu         a0, a0, s9
                  addi         s5, s10, -1842
                  or           ra, a2, t2
                  beq          s0, s4, 4361f
                  add          a5, t1, s10
4343:             sltiu        s6, s1, 516
                  c.srai       a2, 9
                  xori         a5, a0, -313
                  c.add        t1, s2
                  add          s2, s4, s9
                  mul          s4, t4, s9
                  srliw        s3, t5, 19
                  div          gp, gp, s3
                  addw         a2, s9, s10
                  c.beqz       s0, 4353f
4353:             srlw         s5, zero, sp
                  sraw         s2, s0, a3
                  sraiw        s2, s6, 7
                  xor          t4, t6, s3
                  div          s5, s3, s11
                  addw         a4, s3, s7
                  slliw        a2, a2, 5
                  remuw        s7, a7, ra
4361:             c.addi       a5, 20
                  c.add        a4, gp
                  divuw        a6, zero, t3
                  bgeu         a1, s9, 4384f
                  auipc        t0, 746706
                  or           t6, s5, s2
                  div          zero, s7, s9
                  beq          a6, gp, 4370f
                  remw         zero, s10, s11
4370:             mulhsu       s6, ra, t5
                  mulh         sp, t0, sp
                  bge          a1, t0, 4381f
                  sllw         ra, tp, t0
                  remw         a5, a6, s9
                  div          a3, gp, s3
                  nop
                  c.lui        s0, 8
                  c.andi       a3, 10
                  beq          gp, t0, 4389f
                  c.xor        a1, a5
4381:             sraw         gp, s5, ra
                  divw         a7, a3, sp
                  sllw         a3, t2, tp
4384:             ori          s9, t0, 1060
                  ori          s2, s0, 569
                  rem          t0, s4, a6
                  la           t3, region_1+755 #start load_store_instr_stream_2
                  la           s1, region_1+1522 #start load_store_instr_stream_0
                  lb           a4, -37(t3)
                  la           s11, region_1+1712 #start load_store_instr_stream_1
                  lbu          s3, 22(t3)
                  sb           a7, -9(s11)
                  lb           s7, -235(s1)
                  ld           a0, -64(s11)
                  lb           t1, 201(s1)
                  lbu          a3, -239(s1)
                  lbu          ra, 27(s11)
                  sd           s3, 61(t3)
                  lb           t0, 75(s1)
                  lb           a3, 37(s11)
                  lbu          a1, -7(s11)
                  sb           sp, -5(t3)
                  lbu          s7, -22(s11)
                  sw           a4, -158(s1)
                  lb           s9, 135(s1)
                  lh           t4, -50(s11)
                  sh           a1, 28(s11)
                  sb           s6, -143(s1)
                  lw           t0, 32(s11) #end load_store_instr_stream_1
                  lhu          t1, -63(t3) #end load_store_instr_stream_2
                  lb           ra, 81(s1) #end load_store_instr_stream_0
                  lui          a1, 1005925
                  slti         a3, a2, -716
4389:             sraiw        a2, s4, 14
                  c.mv         a2, t0
                  srl          zero, s7, zero
                  subw         t6, a1, a1
                  beq          t1, t6, 4397f
                  bgeu         t5, s5, 4400f
                  c.subw       a4, a2
                  c.or         a4, a4
4397:             bne          s3, s3, 4414f
                  addiw        s7, gp, -1549
                  srai         s5, a3, 40
4400:             bltu         a7, s0, 4406f
                  mulh         a3, s4, s8
                  sltu         t6, s2, t3
                  div          zero, a3, s11
                  or           s4, s2, ra
                  srlw         a2, zero, s7
4406:             divu         s11, t4, s7
                  sltiu        a7, s5, 324
                  divu         s5, ra, tp
                  xor          a1, s8, s9
                  remuw        zero, a5, s11
                  sraiw        s7, t5, 4
                  or           t0, s11, s5
                  c.srai       a5, 1
4414:             srai         s0, s7, 27
                  sltu         t0, a3, s9
                  c.xor        a0, a0
                  c.add        a2, gp
                  srl          s6, a3, zero
                  c.lui        s11, 24
                  bne          s9, sp, 4434f
                  bltu         gp, t1, 4422f
4422:             slliw        s4, t1, 1
                  addi         t6, tp, 1754
                  divu         zero, s8, t0
                  c.srai       a2, 1
                  auipc        s11, 113336
                  srlw         ra, s7, s5
                  c.addi4spn   s0, sp, 496
                  c.add        a6, s10
                  andi         tp, s2, -784
                  bltu         a7, a6, 4434f
                  or           s11, s5, s5
                  divw         s3, s6, s9
4434:             c.li         t6, -1
                  slli         t3, a1, 14
                  divw         a0, s10, a4
                  c.slli       ra, 16
                  mulh         a2, a5, t0
                  divu         s0, gp, a6
                  srlw         a0, a5, ra
                  mul          s5, t3, a0
                  divuw        s4, a1, ra
                  c.add        s3, s4
                  srli         zero, s2, 53
                  c.or         a5, a4
                  slliw        s2, s11, 24
                  divuw        s11, sp, s4
                  sraiw        gp, s0, 22
                  c.addw       a3, s1
                  nop
                  c.srli       a5, 1
                  nop
                  subw         tp, s11, s5
                  divu         a2, s4, t3
                  c.xor        a1, a1
                  srl          a0, a5, ra
                  divuw        a3, a0, s3
                  xor          s3, a5, t1
                  c.srai       a1, 23
                  sltiu        s0, s7, 1512
                  mulw         s7, a3, sp
                  bne          t5, t5, 4482f
                  mulhsu       a5, t4, t6
                  or           t3, gp, s4
                  mulh         t0, t4, a1
                  sllw         t4, a7, t6
                  lui          a4, 869853
                  add          t3, s10, s4
                  mulw         s8, s11, s10
                  sra          a0, zero, zero
                  bne          t3, s4, 4475f
                  addiw        s0, a4, 1994
                  c.addi4spn   a0, sp, 304
                  c.srli       a4, 15
4475:             c.bnez       a5, 4481f
                  mulhu        a3, a2, t6
                  divw         a1, ra, s6
                  blt          s7, gp, 4480f
                  addi         sp, a3, -331
4480:             slliw        a0, a7, 3
4481:             c.bnez       s0, 4491f
4482:             addiw        s4, s5, 1344
                  c.mv         s2, s10
                  sra          a2, a6, s9
                  remw         s0, s8, s9
                  add          a7, t2, tp
                  andi         t6, a2, -480
                  bne          s11, s8, 4494f
                  c.nop
                  c.addiw      a3, 6
4491:             bltu         gp, s1, 4497f
                  c.sub        a4, a3
                  c.addi       t1, 2
4494:             srliw        t0, s2, 24
                  sll          zero, a2, tp
                  mulhsu       a0, a7, s6
4497:             mulhsu       a2, a0, gp
                  sra          t0, a6, a0
                  lui          a3, 635035
                  c.mv         s11, a7
                  c.srli       s0, 22
                  bgeu         s11, zero, 4511f
                  bgeu         sp, a2, 4504f
4504:             bgeu         a6, a4, 4508f
                  remu         a7, s6, a4
                  divuw        t6, s11, s1
                  bgeu         tp, a4, 4521f
4508:             srai         t1, s8, 3
                  c.lui        s5, 16
                  srai         a1, t3, 52
4511:             c.nop
                  ori          t4, s2, 290
                  addi         t6, a5, -1577
                  sll          t3, s3, s11
                  srlw         t3, a4, t1
                  sra          s2, s5, a3
                  bltu         s9, a4, 4526f
                  bne          sp, s3, 4522f
                  remuw        a5, s2, a7
                  bgeu         a6, t6, 4530f
4521:             xor          a1, zero, a3
4522:             blt          t0, s1, 4536f
                  c.addi16sp   sp, -16
                  addw         a1, t3, s3
                  addiw        a1, a4, 897
4526:             c.or         a1, s1
                  xori         a4, a3, -1049
                  remw         s4, s9, tp
                  c.addi16sp   sp, -16
4530:             sraw         a5, s1, sp
                  bge          ra, sp, 4535f
                  mulhu        t3, t2, a5
                  srlw         s7, a5, t1
                  divuw        a1, zero, a5
4535:             xori         a6, a1, 849
4536:             mul          s0, s11, a4
                  and          a4, a4, t5
                  c.lui        gp, 11
                  rem          sp, s3, s2
                  c.srai       a0, 20
                  c.subw       a4, s1
                  remw         tp, s6, s3
                  rem          a2, s6, t4
                  subw         s6, t4, s5
                  mulw         s4, s11, t3
                  xori         a6, a3, -903
                  c.xor        s1, a1
                  c.addi16sp   sp, -16
                  c.addiw      a1, 3
                  c.addi4spn   s0, sp, 912
                  beq          s10, s5, 4567f
                  xori         tp, a5, 1092
                  c.or         a5, a4
                  bgeu         t6, t3, 4555f
4555:             c.slli       a1, 11
                  mulw         s4, a1, t3
                  c.addi16sp   sp, -16
                  c.addi       s8, -1
                  ori          s2, gp, -147
                  c.add        s1, t6
                  srli         gp, sp, 59
                  bgeu         s6, s6, 4571f
                  c.addi4spn   s0, sp, 448
                  mul          s11, a2, s9
                  sltiu        s5, s0, -1148
                  blt          a6, a4, 4586f
4567:             bge          s2, a0, 4571f
                  c.li         tp, -1
                  addi         s1, s3, -504
                  c.addw       a2, s1
4571:             addiw        s3, s10, 1380
                  sub          s7, t4, a6
                  c.addi       a1, -1
                  lui          tp, 560684
                  sraw         s1, gp, a6
                  c.li         s7, -1
                  mulhu        a4, s4, s6
                  c.beqz       a5, 4593f
                  xori         a7, s6, 650
                  c.addi16sp   sp, -16
                  xori         t3, s8, 739
                  divuw        zero, gp, t4
                  c.beqz       a4, 4600f
                  auipc        a0, 710623
                  c.addw       s1, s0
4586:             remu         t3, s1, t5
                  mulhu        s8, s3, a1
                  c.sub        a3, s1
                  bne          s1, a2, 4590f
4590:             sraw         s8, a5, s11
                  nop
                  bgeu         t5, t3, 4606f
4593:             c.mv         sp, t3
                  srliw        a3, s6, 16
                  divuw        zero, s6, t1
                  srl          s7, s10, a7
                  slliw        a6, sp, 11
                  sllw         tp, t0, a7
                  c.sub        a1, a1
4600:             c.xor        a4, a2
                  c.or         a5, a0
                  c.nop
                  mulh         a6, t2, s10
                  mulhsu       tp, a5, ra
                  mulhsu       s9, s8, ra
4606:             xor          s3, gp, a1
                  mulh         a3, gp, t1
                  remuw        zero, tp, s11
                  mulw         gp, a5, s7
                  srli         s1, s7, 50
                  c.srai       a3, 10
                  bne          s0, a0, 4621f
                  c.bnez       s0, 4616f
                  sra          a1, t4, a2
                  remu         ra, a3, a5
4616:             divw         s4, t6, s6
                  and          s3, s4, a2
                  blt          s4, zero, 4637f
                  remu         a2, t2, s1
                  nop
4621:             sll          t0, s10, a1
                  sra          s5, a6, a0
                  auipc        a5, 275699
                  c.li         s2, -1
                  sraw         tp, t5, s7
                  andi         s8, tp, -2011
                  divuw        tp, t4, a6
                  sraiw        s6, t6, 16
                  c.bnez       s0, 4646f
                  and          t4, s11, s1
                  slti         t3, ra, -266
                  mulh         a0, a7, t4
                  c.subw       a1, a3
                  beq          t2, s3, 4644f
                  remw         s9, ra, zero
                  subw         s2, gp, s0
4637:             sra          s1, a2, t0
                  c.beqz       a1, 4647f
                  srli         s3, t5, 31
                  subw         s6, a4, a3
                  ori          ra, tp, 1427
                  subw         s1, zero, tp
                  mulh         t1, s2, a7
4644:             c.addiw      a5, -1
                  c.li         t6, -1
4646:             c.add        s1, s4
4647:             slli         t6, ra, 14
                  sltu         a1, t0, s6
                  remuw        a4, t0, a7
                  slli         t6, t0, 58
                  sraiw        a5, t4, 7
                  xor          t3, zero, t4
                  c.slli       t1, 14
                  c.sub        a2, a2
                  mulhu        sp, s9, s4
                  divuw        s11, s11, t6
                  c.bnez       s1, 4663f
                  c.addiw      s2, -1
                  c.addw       s1, a3
                  sllw         t6, t1, a2
                  srliw        a1, s10, 23
                  mulhu        a0, a1, a4
4663:             bltu         s0, t1, 4673f
                  slli         a2, s1, 4
                  xori         s6, s4, 532
                  c.li         s5, 13
                  rem          gp, t6, t5
                  c.addi16sp   sp, -16
                  blt          zero, a7, 4683f
                  c.bnez       a3, 4685f
                  xori         s9, t2, -531
                  blt          t4, a5, 4688f
4673:             nop
                  sra          s5, t5, s11
                  slliw        a6, a1, 26
                  c.addi4spn   a5, sp, 160
                  bne          tp, t6, 4679f
                  divuw        a4, gp, a2
4679:             slli         t3, a2, 36
                  c.andi       a3, 22
                  mulw         s11, s11, a1
                  ori          s3, s9, 1248
4683:             sllw         t4, t3, ra
                  addw         t6, a4, s4
4685:             sraiw        s7, a5, 17
                  c.beqz       a1, 4696f
                  nop
4688:             c.mv         a1, s9
                  ori          s9, a7, -994
                  slliw        a5, t0, 4
                  sraw         t6, sp, gp
                  remw         a7, a5, a4
                  c.add        s6, a3
                  c.mv         a3, t1
                  sra          s9, s8, a1
4696:             c.addi       t4, 31
                  c.addi4spn   a5, sp, 832
                  bne          a3, s8, 4699f
4699:             remuw        s6, t4, a4
                  sllw         s6, s0, s11
                  sraiw        t0, s8, 22
                  divu         s5, a5, s0
                  c.addi4spn   a2, sp, 656
                  divu         a3, a2, s8
                  slliw        s9, a7, 6
                  addiw        s4, s6, 1815
                  srlw         t3, s5, t0
                  mulw         s1, s4, a2
                  remw         s9, a2, s9
                  nop
                  auipc        zero, 461988
                  bne          s8, gp, 4718f
                  mulhsu       s1, a7, s2
                  or           a5, a2, a7
                  srl          s2, a1, s4
                  remuw        s1, t1, t3
                  c.lui        s0, 30
4718:             sraiw        s0, a6, 11
                  c.lui        a3, 22
                  lui          t4, 825655
                  sltiu        a7, a2, 72
                  srai         s6, a7, 61
                  nop
                  sra          s7, s6, s3
                  remu         s1, a2, a5
                  c.andi       a1, -1
                  slli         sp, t0, 13
                  c.lui        s8, 20
                  srliw        s4, a3, 14
                  sltu         zero, tp, s11
                  c.subw       a5, a2
                  srl          ra, sp, a7
                  add          gp, s4, s9
                  nop
                  and          s2, s10, s3
                  srli         s6, s7, 44
                  srai         a6, s0, 44
                  c.xor        a5, a1
                  c.slli       s1, 23
                  c.and        a1, a3
                  bltu         tp, t6, 4761f
                  sllw         a4, s0, a6
                  mulh         s6, a4, a7
                  c.addi16sp   sp, 160
                  c.subw       a3, a0
                  c.xor        a5, a1
                  addi         a1, s4, -1499
                  add          t3, s3, t6
                  bge          s11, t3, 4750f
4750:             addi         a0, s6, 1043
                  c.srai       a1, 24
                  c.or         a2, s0
                  srl          s2, a3, s1
                  mulhsu       s3, s5, s1
                  mulhsu       a2, tp, s4
                  c.li         a6, -1
                  slliw        a5, t2, 11
                  lui          s11, 44978
                  and          t4, a2, s8
                  mulh         a6, a5, t3
4761:             c.li         sp, -1
                  xor          gp, a4, s1
                  slti         s2, zero, -1429
                  nop
                  and          t4, a4, s8
                  c.lui        s0, 31
                  bne          t0, s5, 4770f
                  c.nop
                  c.andi       a1, -1
4770:             ori          a6, s7, -923
                  srl          t6, a2, s7
                  rem          s7, s7, s11
                  c.lui        s0, 25
                  mulhu        a5, t5, s1
                  c.addi       s3, -1
                  c.srai       a1, 9
                  c.mv         t6, sp
                  addi         a2, tp, 1392
                  rem          ra, s7, a2
                  c.mv         s11, s11
                  la x26, test_done
                  jalr x0, x26, 0
test_done:        
                  li gp, 1
                  ecall
sub_2:            addi         t2, t2, -40
                  andi         a6, a7, 1190
                  sd           s4, 8(t2)
                  mulw         ra, sp, a2
                  mulw         a7, s10, s5
                  divu         a1, s10, s6
                  srl          a1, a5, s3
                  divuw        zero, s1, sp
                  la           ra, region_1+1373 #start riscv_hazard_instr_stream_8
                  lb           sp, -2(ra)
                  slli         t4, a0, 43
                  rem          a0, a4, gp
                  sb           t4, -8(ra)
                  lb           a4, 36(ra)
                  sh           a4, 49(ra)
                  sltiu        a0, sp, 309
                  sraw         s4, s4, s4
                  sb           s4, -21(ra)
                  sra          a0, t4, a4
                  sllw         a4, s4, sp
                  rem          t4, t4, a4
                  sb           a0, 20(ra)
                  lb           a0, 56(ra)
                  sd           s4, -5(ra)
                  lbu          sp, 3(ra)
                  sw           a0, 19(ra)
                  lb           a4, -14(ra)
                  nop
                  lb           t4, 41(ra)
                  sd           sp, -45(ra)
                  sb           gp, 4(ra)
                  lb           a4, 10(ra)
                  lbu          a0, -31(ra)
                  sb           sp, 24(ra)
                  sb           a0, -16(ra)
                  sh           t4, 21(ra)
                  c.andi       a4, -1
                  lw           a4, 47(ra)
                  srliw        a4, s4, 18
                  lbu          s4, -49(ra)
                  lbu          sp, -18(ra)
                  rem          sp, gp, s4
                  c.addw       a4, a0
                  lb           sp, 58(ra)
                  lb           sp, 52(ra)
                  lb           a4, 20(ra)
                  sb           t4, -36(ra) #end riscv_hazard_instr_stream_8
                  la           s9, region_1+1434 #start riscv_load_store_rand_instr_stream_7
                  lb           s1, -4(s9)
                  sb           sp, -77(s9)
                  slli         s0, s5, 21
                  c.lui        t3, 28
                  mulhsu       sp, s3, tp
                  sraiw        s8, a0, 11
                  c.and        a3, a2
                  sb           a4, 65(s9)
                  slt          s0, t6, a6
                  lbu          a4, -41(s9)
                  divu         t1, a6, a4
                  div          a4, sp, tp
                  srl          s5, a4, a6
                  sb           ra, -33(s9)
                  c.andi       a4, -1
                  c.lui        s5, 2
                  lb           a5, 192(s9)
                  sb           s3, -187(s9)
                  lb           s0, 153(s9)
                  lb           t4, 65(s9)
                  sh           a3, 80(s9)
                  lh           t0, 252(s9)
                  srliw        s8, s1, 4
                  c.slli       t4, 4
                  sb           s8, 226(s9)
                  mulw         a4, a7, a5
                  sh           t2, -30(s9)
                  xori         a4, s9, -61
                  lb           s1, 45(s9)
                  c.addi4spn   a3, sp, 608
                  remu         t1, s9, a4
                  lhu          gp, -146(s9)
                  lh           s0, 154(s9)
                  lh           s6, 216(s9)
                  srli         ra, zero, 50
                  add          s0, a3, s8
                  lbu          s11, 193(s9)
                  lh           ra, 128(s9)
                  lui          sp, 136270
                  remuw        s5, a7, s7
                  addi         t4, s4, -1310
                  mulh         s7, s10, s2
                  lb           t0, -141(s9)
                  sltu         ra, s3, s7
                  lb           s7, 117(s9)
                  lhu          a0, -150(s9) #end riscv_load_store_rand_instr_stream_7
                  la           s3, amo_0+0 #start riscv_amo_instr_stream_3
                  la           s8, amo_0+48
                  mulh         a3, s0, s8
                  srl          a4, t5, s8
                  amoor.w       a5, zero, (s3)
                  amoadd.w.aq   a7, a1, (s3)
                  amominu.d.rl  sp, a3, (s8)
                  c.addi4spn   a2, sp, 448
                  amoxor.w.aq   s11, t6, (s8)
                  divu         t0, a0, a1
                  amomax.d.aq   t1, t6, (s3)
                  amomaxu.w.rl  a5, s8, (s3)
                  c.addw       s1, a3
                  srl          a7, s6, t4
                  xori         s4, t3, 1532
                  amomax.w      s1, s7, (s8)
                  amoor.d       s2, s5, (s8) #end riscv_amo_instr_stream_3
sub_2_24:         jal          s4, 9f
0:                jal          s0, 18f
1:                c.j          4f
2:                jal          ra, 15f
3:                jal          s1, 7f
4:                c.j          16f
5:                c.j          19f
6:                jal          t1, 2b
7:                c.j          13f
8:                jal          ra, 1b
9:                jal          t4, 3b
10:               c.j          5b
11:               jal          ra, 14f
12:               c.j          10b
13:               jal          ra, 0b
14:               jal          s5, 12b
15:               c.j          17f
16:               jal          s3, 6b
17:               c.j          11b
18:               c.j          8b
19:               andi         s5, s7, -1367
                  la           sp, region_1+1869 #start riscv_load_store_rand_instr_stream_9
                  lbu          gp, -16(sp)
                  lbu          t3, -5(sp)
                  c.lui        s2, 30
                  c.add        a6, s10
                  lw           t1, 3(sp)
                  lbu          s4, -4(sp)
                  lb           tp, 14(sp)
                  lh           gp, 7(sp)
                  lbu          a0, -6(sp)
                  c.lui        tp, 21
                  sb           tp, -10(sp)
                  c.and        a0, a2
                  lwu          a6, 11(sp)
                  divuw        t1, a2, zero
                  c.slli       a6, 7
                  sltu         s0, t1, a7
                  lb           a7, -15(sp)
                  sb           s11, 8(sp)
                  sb           s2, 1(sp)
                  lh           tp, 1(sp)
                  slliw        s8, t2, 17
                  lh           a4, 13(sp)
                  lbu          t0, -14(sp)
                  c.add        a5, ra
                  mul          s7, s3, tp
                  remw         a4, s9, a4
                  lbu          s7, 16(sp)
                  slt          t1, a0, sp
                  lhu          a4, 15(sp)
                  lbu          a4, -10(sp)
                  mulhsu       tp, ra, a4
                  lh           a2, -7(sp)
                  andi         a7, a4, 400
                  lb           a3, 0(sp)
                  srliw        ra, t2, 28
                  sub          s3, s10, s6
                  lbu          s8, 10(sp)
                  sb           a3, 0(sp)
                  lh           a0, -1(sp)
                  c.nop
                  lh           a6, 1(sp)
                  subw         s3, a2, a3
                  lb           a0, 11(sp)
                  lb           s5, 0(sp)
                  mulw         s9, s1, s11
                  sb           t4, 6(sp)
                  lb           s11, -8(sp)
                  lbu          a4, 16(sp)
                  lb           a1, 7(sp) #end riscv_load_store_rand_instr_stream_9
                  la           s2, region_1+760 #start riscv_load_store_hazard_instr_stream_0
                  sh           t2, -8(s2)
                  sb           t3, -8(s2)
                  lw           s4, -8(s2)
                  sb           t2, -8(s2)
                  lb           t3, -8(s2)
                  lbu          zero, -8(s2)
                  lhu          s3, -8(s2)
                  sw           s6, -8(s2)
                  sd           a2, -8(s2)
                  lhu          s6, -8(s2)
                  c.nop
                  sb           a1, -8(s2)
                  lhu          s3, -8(s2)
                  sw           a4, -8(s2)
                  sh           s5, -8(s2)
                  ld           a3, -8(s2)
                  lw           t3, -8(s2)
                  lw           zero, -8(s2)
                  sb           s3, -8(s2) #end riscv_load_store_hazard_instr_stream_0
                  la           a7, region_1+673 #start riscv_load_store_rand_instr_stream_5
                  sraiw        t0, a1, 28
                  andi         zero, s4, 464
                  sb           s0, -180(a7)
                  lbu          a2, 216(a7)
                  lbu          zero, 216(a7)
                  sraw         s4, t2, s11
                  sraiw        a4, t1, 1
                  andi         a4, s0, -1105
                  lb           s7, 184(a7)
                  c.addi       gp, 12
                  lb           s8, 138(a7)
                  addw         t6, t4, t6
                  xori         s3, s6, -1990
                  c.andi       a1, -1
                  slti         a5, t0, -1894
                  lb           s5, 48(a7)
                  sra          s1, ra, s0
                  c.xor        a2, a4
                  slliw        t3, tp, 6
                  lhu          t3, -137(a7)
                  rem          a4, a3, a2
                  sd           gp, -121(a7)
                  lh           s4, 87(a7)
                  mulw         s8, a2, a2
                  c.lui        s11, 15
                  lbu          t3, 91(a7)
                  lbu          s9, -128(a7)
                  sb           a3, -224(a7)
                  lh           zero, -223(a7)
                  c.mv         a3, ra
                  sll          gp, t3, t1
                  lb           a1, 124(a7)
                  xor          zero, s4, t2
                  mul          s4, a1, t5
                  srli         s4, s5, 21
                  lbu          s11, 91(a7)
                  remuw        t4, s2, s6
                  lb           a5, 88(a7)
                  lhu          s1, 31(a7)
                  lhu          s1, 215(a7)
                  lui          t0, 426537
                  lb           t3, -94(a7)
                  or           s6, s11, t0
                  lhu          s6, -85(a7)
                  srli         a4, s1, 1
                  srai         gp, s10, 5
                  lb           ra, -72(a7)
                  lbu          s9, 102(a7)
                  mul          s5, tp, s0
                  auipc        t4, 462525
                  c.slli       ra, 1
                  lbu          t4, -38(a7)
                  lb           t3, 132(a7)
                  lbu          s5, -132(a7) #end riscv_load_store_rand_instr_stream_5
                  la           s3, region_1+1498 #start load_store_instr_stream_0
                  lbu          s2, 11(s3)
                  lbu          s1, -1(s3)
                  la           a4, region_0+1737 #start load_store_instr_stream_1
                  sh           t3, -15(a4)
                  lwu          s0, -9(a4)
                  sh           s1, 8(s3)
                  sb           a3, 8(a4)
                  lhu          t6, -4(s3)
                  sb           zero, 10(a4)
                  lbu          a6, -8(a4)
                  sb           s7, 7(s3)
                  lb           t3, 14(a4) #end load_store_instr_stream_1
                  lbu          t3, 4(s3)
                  sb           s4, 11(s3) #end load_store_instr_stream_0
                  la           s0, region_0+917 #start riscv_load_store_hazard_instr_stream_5
                  sb           a3, -3(s0)
                  lbu          s11, -24(s0)
                  lb           t0, -24(s0)
                  lb           s3, -24(s0)
                  lbu          a3, -24(s0)
                  remu         a1, t5, ra
                  sb           a0, -24(s0)
                  lbu          a5, -24(s0)
                  divu         a3, s11, a1
                  lb           s2, -24(s0)
                  lb           s4, -24(s0)
                  xori         sp, a7, 1083
                  sb           s4, -24(s0)
                  lbu          t4, -24(s0)
                  sb           zero, -24(s0)
                  lbu          a5, -24(s0)
                  lbu          t4, -24(s0)
                  addi         s11, s0, -1995
                  mulw         t0, t4, a1
                  sb           s10, -24(s0)
                  lb           t1, -24(s0)
                  c.andi       a0, 7
                  sb           a7, -24(s0)
                  lb           s7, -24(s0)
                  remw         gp, s5, a1
                  lb           s5, -24(s0)
                  sb           t4, -24(s0) #end riscv_load_store_hazard_instr_stream_5
sub_2_18:         jal          s4, 3f
0:                jal          t1, 7f
1:                jal          a1, 0b
2:                jal          ra, 9f
3:                jal          ra, 1b
4:                jal          ra, 11f
5:                c.j          12f
6:                jal          ra, 16f
7:                c.j          5b
8:                jal          ra, 10f
9:                c.j          4b
10:               c.j          2b
11:               jal          t1, 14f
12:               jal          ra, 15f
13:               c.j          8b
14:               jal          ra, 6b
15:               c.j          13b
16:               slt          sp, t4, s10
                  la           s7, region_0+763 #start riscv_load_store_rand_instr_stream_3
                  sw           a5, 5(s7)
                  lbu          tp, 2(s7)
                  addw         s0, a6, a4
                  sb           a4, 14(s7)
                  sb           s7, 10(s7)
                  lh           gp, -9(s7)
                  sb           s3, 16(s7)
                  lb           s5, -12(s7)
                  srl          t1, s8, a1
                  srl          t4, t6, s10
                  sb           a4, 15(s7)
                  andi         a3, s10, -514
                  lbu          s1, -8(s7)
                  c.mv         s11, a3
                  sb           s10, 12(s7)
                  addiw        zero, a3, -1207
                  remu         a4, a3, s4
                  sw           a3, 9(s7)
                  sraiw        ra, t4, 30
                  subw         s11, s8, a6
                  sb           t6, -12(s7)
                  lb           zero, 6(s7)
                  lb           s5, 6(s7)
                  sltu         t1, t5, zero
                  lbu          s9, 6(s7)
                  mulh         a1, s3, a3
                  sb           a5, -16(s7)
                  or           s5, s2, s10
                  mulhsu       a2, t0, ra
                  lb           a2, 16(s7)
                  c.srli       a2, 14
                  lb           a2, -8(s7)
                  auipc        s1, 314673
                  sb           s8, 10(s7)
                  lw           sp, 5(s7)
                  ld           s5, -11(s7)
                  lb           t1, -15(s7) #end riscv_load_store_rand_instr_stream_3
                  addi         a5, zero, 8 #init loop 1 counter
                  mulhsu       tp, s6, gp
                  sraiw        s0, s7, 20
                  addi         zero, zero, 0 #init loop 1 limit
sub_2_51_1_t:     c.addiw      a7, 17
                  addi         a5, a5, -8 #update loop 1 counter
                  lui          a4, 756342
                  addi         sp, zero, 10 #init loop 0 counter
                  and          a0, a1, s4
                  addi         gp, zero, 9 #init loop 0 limit
sub_2_51_0_t:     remw         s8, s5, s10
                  addi         sp, sp, -7 #update loop 0 counter
                  c.xor        a4, a0
                  bgeu         sp, gp, sub_2_51_0_t #branch for loop 0
                  c.bnez       a5, sub_2_51_1_t #branch for loop 1
                  subw         a0, a5, s5
                  la           sp, region_0+256 #start riscv_load_store_rand_instr_stream_1
                  c.addi       a6, -1
                  addi         s2, s4, 604
                  ld           t0, 768(sp)
                  remu         ra, s7, s11
                  sb           a4, 1157(sp)
                  div          a2, sp, t6
                  lhu          a3, 196(sp)
                  sb           a4, 87(sp)
                  lhu          t6, 1638(sp)
                  slt          s5, s9, a2
                  slt          s9, a0, zero
                  nop
                  c.addi       a6, -1
                  sltiu        s3, t2, -243
                  lbu          s2, -199(sp)
                  auipc        a7, 100886
                  sd           s10, -24(sp)
                  srai         s3, a7, 27
                  or           a0, a5, s5
                  c.xor        s1, s0
                  srl          s11, tp, t4
                  c.srai       a3, 22
                  lb           tp, 1068(sp)
                  slti         t1, s0, -905
                  sra          s11, a1, t4
                  sraw         a4, s6, s10
                  and          t3, sp, s1
                  mulh         tp, s7, gp
                  lhu          s0, 1594(sp)
                  lbu          s3, -37(sp)
                  srai         zero, s10, 12
                  srai         tp, s2, 45
                  slliw        gp, s4, 17
                  lbu          a2, 753(sp)
                  lbu          a6, 1053(sp)
                  mulhsu       s11, s9, t3
                  lbu          a3, -223(sp)
                  sw           s8, 644(sp)
                  sltu         a6, a1, s3
                  sltu         t1, a3, s2
                  mul          s3, s5, a1
                  lbu          t3, 1509(sp)
                  mulw         s4, t0, gp
                  lb           tp, 530(sp)
                  srliw        t3, s6, 10
                  sh           ra, -198(sp)
                  mul          a6, a0, s3
                  sh           ra, -60(sp) #end riscv_load_store_rand_instr_stream_1
                  la           t1, region_0+1486 #start riscv_load_store_hazard_instr_stream_9
                  lb           a4, 15(t1)
                  lbu          s8, 15(t1)
                  c.andi       s1, -1
                  sllw         s11, a7, sp
                  lbu          a4, 15(t1)
                  lb           t0, 15(t1)
                  lb           s3, 15(t1)
                  lbu          a4, 15(t1)
                  lb           a4, 15(t1)
                  addiw        s5, s7, 375
                  lbu          sp, 15(t1)
                  lbu          s1, 15(t1)
                  sb           t5, 15(t1) #end riscv_load_store_hazard_instr_stream_9
sub_2_26:         jal          s4, 5f
0:                c.j          14f
1:                c.j          16f
2:                c.j          1b
3:                jal          t1, 11f
4:                jal          t6, 15f
5:                jal          ra, 7f
6:                jal          ra, 17f
7:                c.j          10f
8:                c.j          9f
9:                c.j          2b
10:               c.j          3b
11:               c.j          0b
12:               jal          ra, 4b
13:               c.j          8b
14:               jal          ra, 13b
15:               jal          s2, 6b
16:               c.j          12b
17:               c.addi16sp   sp, 272
                  la           a2, region_0+1378 #start load_store_instr_stream_1
                  la           t0, region_0+1373 #start load_store_instr_stream_0
                  lh           s0, -36(a2)
                  lb           zero, 15(a2)
                  lhu          a7, 5(t0)
                  sh           s5, -52(a2)
                  lb           t1, 50(t0)
                  lh           t6, -22(a2)
                  lhu          zero, -44(a2)
                  sb           t4, -37(a2)
                  lb           a3, 31(t0)
                  lbu          s7, 40(t0)
                  sb           a5, -46(t0)
                  lb           s3, 25(a2)
                  lbu          s0, 52(a2)
                  sb           t0, -64(t0)
                  lb           t4, -55(a2)
                  lhu          a5, 7(t0)
                  sb           t6, -13(a2) #end load_store_instr_stream_1
                  lbu          a1, -3(t0) #end load_store_instr_stream_0
                  la           t6, amo_0+24 #start riscv_amo_instr_stream_2
                  c.addi       a5, -1
                  amomin.d.aq   sp, s3, (t6) #end riscv_amo_instr_stream_2
                  addi         t1, zero, 1 #init loop 1 counter
                  lui          t6, 831219
                  addi         t0, zero, 16 #init loop 1 limit
                  sll          s11, s10, s4
sub_2_49_1_t:     remuw        s7, a5, a7
                  addi         t1, t1, 3 #update loop 1 counter
                  nop
                  addi         a6, zero, -1 #init loop 0 counter
                  c.or         a2, a1
                  addi         a7, zero, 10 #init loop 0 limit
                  c.or         a4, s0
                  mulh         zero, s7, a4
sub_2_49_0_t:     divuw        s3, sp, a4
                  slliw        s2, s3, 25
                  addi         a6, a6, 6 #update loop 0 counter
                  c.addi16sp   sp, 144
                  addw         a1, t2, a7
                  bltu         a6, a7, sub_2_49_0_t #branch for loop 0
                  c.or         a5, a0
                  divuw        s9, s11, a1
                  divw         a3, t0, t2
                  mulh         a4, t6, ra
                  blt          t1, t0, sub_2_49_1_t #branch for loop 1
                  c.mv         s7, t6
                  la           t4, region_0+619 #start riscv_hazard_instr_stream_2
                  sh           sp, -243(t4)
                  lb           s2, 134(t4)
                  c.subw       a2, a2
                  srlw         a2, s2, sp
                  lbu          t3, 246(t4)
                  sh           sp, -131(t4)
                  lhu          s3, -13(t4)
                  addiw        sp, a2, -1455
                  c.and        a2, s0
                  or           t3, a2, s2
                  lbu          s2, 148(t4)
                  andi         t3, s0, 1347
                  lb           s0, -156(t4)
                  lb           a2, -255(t4)
                  remuw        t3, s3, s0
                  c.add        s2, t3
                  addiw        s0, s2, -1668
                  lw           sp, 229(t4)
                  slt          s2, a2, t3
                  divuw        s2, s3, sp
                  srai         t3, a2, 60
                  sh           s0, -47(t4)
                  sb           s0, 136(t4)
                  ori          a2, s2, 1836
                  srliw        a2, a2, 3
                  mulhsu       a2, t3, sp
                  sb           s3, -129(t4)
                  lb           s3, 139(t4)
                  sb           s2, -220(t4)
                  addw         t3, s0, t3
                  sraiw        s3, s0, 16
                  c.add        a2, s0
                  c.or         a2, s0
                  lbu          sp, 26(t4)
                  lw           a2, 249(t4)
                  c.addi16sp   sp, -16
                  lbu          sp, -179(t4)
                  sub          sp, a2, s0
                  c.li         a2, -1
                  lb           t3, 220(t4)
                  lb           s3, 208(t4)
                  lbu          sp, -144(t4)
                  sb           t3, -218(t4)
                  lb           a2, -167(t4)
                  and          a2, a2, s0
                  c.li         t3, 14
                  sb           s3, -61(t4)
                  lhu          sp, -139(t4)
                  c.addw       a2, a2
                  sb           sp, 140(t4) #end riscv_hazard_instr_stream_2
                  la           s2, amo_0+32 #start riscv_amo_instr_stream_1
                  la           s8, amo_0+0
                  la           a1, amo_0+32
                  amoadd.d      s3, s6, (s2)
                  sraw         s3, s6, s6
                  amomin.d.rl   a4, s0, (s8)
                  amomax.w.aq   a7, gp, (s2) #end riscv_amo_instr_stream_1
                  la           s11, region_0+513 #start load_store_instr_stream_0
                  la           s9, region_1+23 #start load_store_instr_stream_1
                  lb           s7, -58(s11)
                  sb           t3, 1220(s9)
                  sh           a0, -27(s11)
                  lh           s8, 1563(s9)
                  lb           t4, 42(s11)
                  lhu          a4, 1053(s9)
                  lb           a6, 29(s11)
                  sb           t4, -59(s11)
                  lwu          a5, -49(s11)
                  sb           s11, 1508(s9)
                  sb           tp, -56(s11)
                  lbu          ra, 1542(s9)
                  lw           s5, 1405(s9)
                  lbu          t4, 9(s11)
                  lbu          s6, -39(s11)
                  lbu          a1, 1556(s9)
                  sh           s9, 299(s9)
                  sh           a2, 1831(s9) #end load_store_instr_stream_1
                  lb           s2, -36(s11) #end load_store_instr_stream_0
                  la           sp, region_1+105 #start riscv_hazard_instr_stream_0
                  c.and        a0, a0
                  sb           s9, -10(sp)
                  slliw        t3, ra, 12
                  c.srli       a0, 19
                  sb           ra, -1(sp)
                  auipc        a0, 192940
                  mul          a7, s8, ra
                  lhu          a0, 7(sp)
                  lb           a0, -3(sp)
                  lhu          s8, -15(sp)
                  c.andi       a0, 12
                  lw           t3, -13(sp)
                  sb           a7, 16(sp)
                  c.mv         a7, ra
                  sb           a7, 8(sp)
                  sh           t3, -7(sp)
                  slli         t3, ra, 21
                  sb           s8, 10(sp)
                  sb           s8, 4(sp)
                  c.mv         s9, s8
                  sll          t3, s9, t3
                  srai         ra, a0, 23
                  sw           s9, -13(sp)
                  lhu          t3, 9(sp)
                  c.subw       a0, a0
                  lhu          a0, -11(sp)
                  c.sub        a0, a0
                  sb           s9, 14(sp)
                  c.xor        a0, a0
                  divuw        ra, a7, a0
                  lb           a7, -12(sp)
                  slti         ra, s9, 225
                  sltu         a7, s8, t3
                  sltiu        t3, a0, 1100
                  or           s9, a0, s8
                  lbu          t3, 10(sp)
                  rem          ra, s9, t3
                  lbu          ra, 16(sp)
                  lh           ra, -7(sp)
                  sub          t3, a0, ra
                  c.xor        a0, a0
                  lb           a0, -6(sp)
                  sb           ra, -16(sp)
                  sb           a0, 5(sp)
                  c.mv         a0, t3
                  lb           t3, 7(sp)
                  lbu          ra, 13(sp)
                  sllw         s8, a0, a0
                  lbu          s9, -12(sp)
                  auipc        s9, 308200
                  xor          ra, s9, a7
                  c.lui        ra, 30
                  lb           t3, 10(sp)
                  sh           s8, -15(sp)
                  subw         t3, ra, t3
                  lbu          s9, 4(sp)
                  mulhsu       t3, a0, s8
                  lui          a0, 689990
                  sh           a0, 13(sp)
                  lb           s8, 16(sp) #end riscv_hazard_instr_stream_0
                  la           a5, region_0+1762 #start load_store_instr_stream_0
                  la           s5, region_0+414 #start load_store_instr_stream_3
                  sh           a4, 4(s5)
                  sh           a6, -14(s5)
                  la           a0, region_0+143 #start load_store_instr_stream_1
                  la           ra, region_0+476 #start load_store_instr_stream_2
                  lhu          sp, 60(a5)
                  sb           a6, -43(ra)
                  sb           t4, 35(s5)
                  lb           t0, 2(a0)
                  lb           s3, -40(ra)
                  sb           s0, 32(s5)
                  lb           s3, 3(a0)
                  lb           a7, -2(a5)
                  sh           t0, 28(ra)
                  sh           a4, -9(a0)
                  sb           s8, -23(ra)
                  lb           s8, -53(a5)
                  lhu          a1, -10(ra)
                  sh           s2, -52(s5)
                  sh           t5, 7(a0)
                  sb           s3, 59(a5)
                  lbu          sp, -25(a5)
                  sb           a6, 55(s5)
                  lhu          s6, 4(a5)
                  lb           s9, -43(ra)
                  sb           sp, -6(a0)
                  lbu          a3, -37(s5) #end load_store_instr_stream_3
                  sb           t4, -9(ra)
                  sb           s6, 8(a0)
                  sb           s1, 19(a5)
                  sb           sp, 10(a0) #end load_store_instr_stream_1
                  sb           t4, 40(ra) #end load_store_instr_stream_2
                  lhu          a2, -2(a5) #end load_store_instr_stream_0
                  la           s8, region_1+1739 #start riscv_load_store_hazard_instr_stream_1
                  sltiu        s4, t2, -1116
                  lh           s6, 239(s8)
                  lui          s5, 852188
                  lbu          t1, 239(s8)
                  div          zero, a4, s11
                  lb           a7, 102(s8)
                  sb           t1, -252(s8)
                  c.nop
                  lbu          t1, -252(s8)
                  lbu          zero, -253(s8)
                  sb           t2, 60(s8)
                  sb           s2, 60(s8)
                  lbu          t6, 60(s8)
                  ori          t1, ra, -169
                  lb           a6, 60(s8) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+1703 #start riscv_load_store_rand_instr_stream_4
                  lhu          a6, -11(sp)
                  c.andi       a4, 11
                  sub          t4, s11, zero
                  add          t4, t5, t5
                  lbu          a0, -10(sp)
                  lw           gp, 61(sp)
                  lbu          tp, 38(sp)
                  c.lui        s7, 12
                  lui          zero, 21697
                  lhu          a7, 19(sp)
                  sb           s3, -2(sp)
                  lui          s5, 864036
                  lui          zero, 712390
                  lbu          s0, -25(sp)
                  lb           a7, -19(sp)
                  c.srli       a3, 6
                  lb           t0, 8(sp)
                  lhu          zero, 15(sp)
                  lbu          t4, -25(sp)
                  mulh         ra, t6, zero
                  sb           s4, 6(sp)
                  and          t1, sp, a4
                  srli         s6, s6, 49
                  sb           s0, -48(sp)
                  sb           s10, 58(sp)
                  lbu          s1, 19(sp)
                  lbu          a2, -24(sp)
                  sd           t4, 9(sp)
                  sllw         a2, s5, t3
                  lb           a7, 42(sp)
                  sd           s9, -31(sp)
                  sb           a6, 12(sp)
                  lb           s11, 55(sp)
                  sb           s5, -14(sp)
                  lb           s3, -24(sp)
                  lb           s4, 57(sp)
                  c.lui        a3, 30
                  sb           tp, -28(sp)
                  sltiu        s2, a6, 1090
                  lhu          s9, 25(sp) #end riscv_load_store_rand_instr_stream_4
                  la           a0, region_1+837 #start riscv_load_store_hazard_instr_stream_6
                  sraw         zero, t2, t6
                  lb           s5, 13(a0)
                  lb           s6, 13(a0)
                  lb           sp, 13(a0)
                  lbu          s11, 13(a0)
                  lh           t3, 13(a0)
                  c.nop
                  lbu          s5, 13(a0)
                  lbu          a5, 13(a0)
                  mulhsu       s7, s4, ra
                  lh           tp, 13(a0)
                  lbu          ra, 13(a0)
                  lhu          s2, 13(a0)
                  lhu          t6, 13(a0)
                  auipc        a6, 206743
                  srli         s5, tp, 1
                  lhu          s4, 13(a0)
                  sb           s2, 13(a0)
                  c.lui        s6, 12
                  sb           s6, 13(a0) #end riscv_load_store_hazard_instr_stream_6
sub_2_20:         jal          s4, 2f
0:                jal          a1, 21f
1:                c.j          14f
2:                jal          ra, 8f
3:                jal          ra, 1b
4:                c.j          9f
5:                c.j          15f
6:                jal          ra, 10f
7:                c.j          24f
8:                c.j          22f
9:                c.j          7b
10:               c.j          13f
11:               c.j          12f
12:               jal          ra, 19f
13:               jal          a5, 20f
14:               jal          s6, 6b
15:               jal          ra, 3b
16:               jal          ra, 5b
17:               jal          ra, 16b
18:               jal          ra, 17b
19:               c.j          25f
20:               c.j          11b
21:               c.j          23f
22:               jal          ra, 4b
23:               jal          ra, 18b
24:               c.j          0b
25:               rem          s3, t6, t1
                  la           sp, region_1+938 #start riscv_load_store_rand_instr_stream_6
                  sh           s0, 28(sp)
                  lbu          a7, 41(sp)
                  sb           ra, 17(sp)
                  lhu          a1, -62(sp)
                  slliw        s11, t0, 10
                  lb           s0, 40(sp)
                  c.addw       s1, a3
                  lb           a6, 24(sp)
                  sb           a5, 18(sp)
                  c.lui        gp, 23
                  lbu          zero, 20(sp)
                  xori         a7, t3, -358
                  sltiu        a6, s2, 209
                  c.or         a0, a3
                  rem          s8, a3, ra
                  div          s11, s0, s5
                  lh           s4, -6(sp)
                  mul          gp, a5, t5
                  c.and        a0, a1
                  c.nop
                  lhu          t1, 32(sp)
                  sb           a7, -40(sp)
                  remw         a1, zero, tp
                  sh           s7, 44(sp)
                  lb           s1, -17(sp)
                  c.andi       a4, 16
                  c.sub        a2, a2
                  lbu          s1, -53(sp)
                  remu         a1, t4, s4
                  lwu          s2, -50(sp)
                  c.addiw      t6, -1
                  sb           t5, 64(sp)
                  c.sub        s1, s0
                  lhu          s0, -20(sp)
                  lhu          t1, 28(sp)
                  lbu          s9, -29(sp)
                  lh           s7, 8(sp)
                  srai         s0, s0, 18
                  sra          s3, s8, a7
                  lbu          s11, 37(sp)
                  srai         ra, sp, 17
                  slliw        a3, a6, 18
                  sb           s11, -31(sp)
                  remuw        gp, s0, sp
                  addi         t4, t0, -1928
                  lw           s2, -14(sp)
                  lbu          t0, 15(sp)
                  remuw        s11, gp, t6
                  rem          t6, s1, zero
                  ori          s11, ra, 163
                  c.nop
                  nop
                  srli         t1, a7, 31
                  lhu          t0, 2(sp)
                  lbu          s3, -29(sp) #end riscv_load_store_rand_instr_stream_6
sub_2_23:         jal          s4, 4f
0:                jal          ra, 7f
1:                c.j          5f
2:                jal          s6, 14f
3:                jal          ra, 1b
4:                jal          ra, 12f
5:                jal          ra, 10f
6:                c.j          11f
7:                c.j          13f
8:                c.j          3b
9:                jal          ra, 15f
10:               jal          t1, 6b
11:               jal          s4, 18f
12:               c.j          9b
13:               c.j          8b
14:               jal          t1, 17f
15:               jal          t1, 16f
16:               jal          ra, 2b
17:               jal          ra, 0b
18:               c.addi       t0, 9
                  la           s4, region_1+1406 #start riscv_hazard_instr_stream_9
                  srli         a1, zero, 51
                  slli         zero, a2, 43
                  c.subw       a1, a1
                  sraiw        zero, t1, 6
                  mul          t1, a1, a2
                  c.slli       a1, 15
                  lui          s8, 587564
                  remu         s8, a1, a2
                  lhu          s2, -1030(s4)
                  mul          zero, a1, a1
                  lbu          zero, -1112(s4)
                  c.sub        a2, a2
                  c.nop
                  sb           s8, -274(s4)
                  divuw        a1, a1, s2
                  c.subw       a2, a1
                  addi         t1, a1, 1883
                  lb           t1, -521(s4)
                  sb           a2, -277(s4)
                  sb           a2, -569(s4)
                  ori          s8, zero, -1630
                  or           s8, s2, t1
                  remw         a2, s2, zero
                  c.sub        a1, a2
                  c.addiw      a1, 4
                  divw         s2, s8, a1
                  xori         t1, s8, -405
                  rem          s8, s8, t1
                  sraw         t1, t1, a2
                  sllw         s8, zero, s8
                  lb           s8, 424(s4)
                  lb           zero, -1237(s4)
                  c.andi       a1, 2
                  slliw        s8, a2, 26
                  c.xor        a1, a1
                  sub          a2, a2, s2
                  sb           t1, 207(s4)
                  sraiw        a1, s8, 26
                  lbu          s8, -299(s4)
                  lbu          zero, -1381(s4)
                  lb           s8, -1046(s4) #end riscv_hazard_instr_stream_9
                  la           a3, amo_0+32 #start riscv_lr_sc_instr_stream_2
                  c.srai       a1, 21
                  srl          s7, s1, a3
                  slli         t1, a4, 50
                  srli         s7, a0, 2
                  c.subw       a2, a5
                  lr.w.rl       a5, (a3)
                  mulhu        a2, a7, a2
                  c.add        a6, sp
                  c.and        a0, a5
                  sra          a6, s8, s11
                  mul          s7, a3, t4
                  sc.w.rl       s2, ra, (a3) #end riscv_lr_sc_instr_stream_2
                  la           a1, region_1+1791 #start riscv_load_store_hazard_instr_stream_8
                  lh           a4, -1369(a1)
                  sll          a5, s9, s0
                  lbu          a7, -1369(a1)
                  lbu          s3, -1369(a1)
                  sh           ra, -1369(a1)
                  sh           gp, -1369(a1)
                  lbu          a5, -1369(a1)
                  lb           a6, -1369(a1)
                  sb           a6, -283(a1)
                  sb           s1, 60(a1)
                  lbu          s11, 60(a1)
                  addw         s9, t5, t4
                  lb           a5, 60(a1)
                  lb           a2, 60(a1) #end riscv_load_store_hazard_instr_stream_8
                  la           ra, region_0+1277 #start load_store_instr_stream_4
                  la           a1, region_0+1849 #start load_store_instr_stream_2
                  lb           t0, -216(a1)
                  lb           a4, 58(a1)
                  la           s8, region_0+1826 #start load_store_instr_stream_1
                  la           t1, region_0+142 #start load_store_instr_stream_3
                  lb           zero, -225(a1)
                  sb           s10, 13(t1)
                  lbu          s9, -1581(s8)
                  la           a6, region_0+976 #start load_store_instr_stream_0
                  sw           a6, -16(a6)
                  lbu          s9, -1617(s8)
                  ld           s5, 32(a6)
                  sd           s11, -1442(s8)
                  lbu          zero, -226(a1)
                  sh           t5, -15(ra)
                  lb           a3, -31(a6)
                  sb           a1, -1183(s8)
                  lb           tp, -3(ra)
                  lb           a5, -21(t1)
                  lhu          a3, 16(t1)
                  sw           a0, -169(a1)
                  sh           sp, -62(a6)
                  lh           s1, 133(a1)
                  sb           s1, -6(s8)
                  sb           zero, -7(ra)
                  lbu          t4, -10(ra)
                  lb           t4, -177(a1)
                  lhu          s11, 7(ra)
                  sb           sp, -8(a6)
                  lbu          s9, 6(t1)
                  sb           a6, -180(s8)
                  lb           t3, 10(ra)
                  lbu          s9, 21(t1)
                  sb           s9, -21(a6)
                  lb           sp, -182(a1)
                  sb           gp, -286(s8)
                  sb           s10, -53(a6)
                  sb           s5, -51(t1)
                  sb           s4, -2(ra) #end load_store_instr_stream_4
                  lh           s11, 36(t1)
                  lhu          t4, -52(a6)
                  sb           t5, 120(a1) #end load_store_instr_stream_2
                  sw           t5, -206(s8) #end load_store_instr_stream_1
                  lb           a3, -19(t1) #end load_store_instr_stream_3
                  lbu          t6, 49(a6) #end load_store_instr_stream_0
                  la           t6, region_1+1175 #start riscv_load_store_hazard_instr_stream_7
                  lw           s9, -11(t6)
                  and          s3, gp, zero
                  sw           t1, -11(t6)
                  sh           zero, -11(t6)
                  lbu          s8, -11(t6)
                  srli         s4, t0, 51
                  lbu          a5, -15(t6)
                  sh           a5, -15(t6)
                  ld           tp, -15(t6)
                  lbu          a6, -15(t6)
                  lh           s5, -15(t6)
                  sb           s7, 16(t6)
                  lbu          t0, 16(t6)
                  sb           t2, -2(t6)
                  lbu          s8, -2(t6)
                  lb           s8, -11(t6)
                  mulhsu       a6, s1, a7
                  c.srli       a1, 30
                  sw           t1, -11(t6)
                  lh           s4, -9(t6)
                  andi         gp, a3, 1532
                  xor          a1, a3, zero
                  lh           s2, -7(t6)
                  lb           s1, -7(t6) #end riscv_load_store_hazard_instr_stream_7
                  la           s1, amo_0+48 #start riscv_lr_sc_instr_stream_0
                  c.and        a2, s1
                  sub          a1, a5, t3
                  mulhsu       s2, a5, s3
                  c.andi       s0, -1
                  c.lui        s7, 25
                  c.srai       a1, 5
                  lr.w          zero, (s1)
                  remuw        a7, s4, gp
                  c.srli       a4, 27
                  c.or         a1, a2
                  sraw         s8, t4, t4
                  sc.w          a1, tp, (s1) #end riscv_lr_sc_instr_stream_0
                  la           s2, region_1+504 #start riscv_hazard_instr_stream_4
                  add          a0, a0, tp
                  c.lui        s9, 18
                  sd           s6, 16(s2)
                  sb           a2, -13(s2)
                  sb           s6, 14(s2)
                  auipc        a2, 628137
                  srli         a0, s6, 12
                  subw         tp, tp, a0
                  or           a0, s0, s0
                  lbu          a2, -13(s2)
                  c.subw       a2, a2
                  lb           a0, -8(s2)
                  lhu          s6, -2(s2)
                  lbu          s0, 11(s2)
                  lh           s0, 14(s2)
                  nop
                  lbu          s0, -2(s2)
                  c.sub        a2, a0
                  lb           a0, -15(s2)
                  nop
                  rem          s9, s6, s0
                  lb           s6, 11(s2)
                  lbu          tp, -14(s2)
                  or           a0, s6, tp
                  c.li         a0, -1
                  sh           s0, -6(s2)
                  c.srai       a0, 26
                  divw         a2, tp, a0
                  rem          tp, tp, s0
                  sra          s0, s0, s6
                  sb           s0, -1(s2) #end riscv_hazard_instr_stream_4
                  la           a5, region_1+1461 #start load_store_instr_stream_1
                  la           s6, region_0+959 #start load_store_instr_stream_0
                  lbu          a4, 4(a5)
                  lbu          s3, 78(a5)
                  lbu          t3, 115(s6)
                  sb           s11, -112(a5)
                  lhu          a7, 165(a5)
                  lb           a7, 92(s6)
                  sh           t5, -181(a5)
                  lbu          a2, -10(s6)
                  lb           s5, 13(a5)
                  sb           zero, -236(a5)
                  lbu          sp, 51(s6)
                  lb           a6, 96(a5)
                  lb           a0, -100(a5) #end load_store_instr_stream_1
                  lh           sp, 141(s6) #end load_store_instr_stream_0
                  la           ra, amo_0+16 #start riscv_lr_sc_instr_stream_1
                  c.srai       s0, 13
                  c.or         a0, s1
                  c.add        sp, t0
                  c.srai       s0, 15
                  auipc        a3, 144446
                  andi         gp, s6, -2022
                  add          s0, ra, t1
                  c.nop
                  c.addi4spn   s1, sp, 928
                  c.lui        a1, 25
                  lr.w          sp, (ra)
                  c.sub        a4, a2
                  sc.d.aq       a3, t3, (ra) #end riscv_lr_sc_instr_stream_1
                  la           t1, region_0+1103 #start load_store_instr_stream_3
                  la           s8, region_0+1086 #start load_store_instr_stream_1
                  lbu          s9, -1(t1)
                  la           s0, region_0+1125 #start load_store_instr_stream_2
                  lbu          t3, -101(s8)
                  sh           a3, -190(s8)
                  sh           s5, 186(s8)
                  lbu          a0, 10(t1)
                  la           sp, region_0+556 #start load_store_instr_stream_0
                  lbu          s7, -50(s0)
                  lbu          gp, -75(s8)
                  lh           s1, -76(s8)
                  lb           s3, -20(s8)
                  lh           tp, 11(t1)
                  lbu          s1, -56(s0)
                  sb           a6, -137(s8)
                  lb           a6, -2(sp)
                  lbu          a3, -9(sp)
                  lbu          a3, 6(sp)
                  sb           s11, -10(t1)
                  lhu          a6, 11(s0)
                  lh           a4, -252(s8) #end load_store_instr_stream_1
                  sb           a3, 2(t1)
                  lb           s2, 3(t1)
                  sb           t3, -18(s0)
                  lh           a6, -14(sp)
                  lb           t4, -8(t1)
                  lhu          s6, 13(t1) #end load_store_instr_stream_3
                  lb           s9, -54(s0)
                  sh           t2, -59(s0) #end load_store_instr_stream_2
                  lb           a2, 15(sp) #end load_store_instr_stream_0
                  la           t0, region_1+1713 #start riscv_hazard_instr_stream_6
                  sb           ra, 36(t0)
                  mulh         ra, ra, a4
                  lbu          a2, -173(t0)
                  sb           a0, 144(t0)
                  sltiu        a2, a0, -122
                  sb           gp, -144(t0)
                  c.and        a0, a2
                  sb           a4, 167(t0)
                  sb           ra, 19(t0)
                  lb           t3, -5(t0)
                  sb           ra, 44(t0)
                  sb           a0, -52(t0)
                  divuw        ra, a0, a4
                  srliw        a4, a0, 15
                  srlw         a4, a2, a2
                  sb           a4, 12(t0)
                  sh           a4, 33(t0)
                  sh           a0, 147(t0)
                  sraw         t3, a4, ra
                  remu         a0, a0, a0
                  lb           a2, 145(t0)
                  sh           gp, 63(t0)
                  sll          a4, a4, ra
                  sb           a0, 32(t0)
                  divuw        a2, t3, ra
                  addiw        gp, ra, -321
                  c.addiw      ra, -1
                  ld           a0, -225(t0)
                  lbu          a4, -241(t0)
                  lui          a4, 516006
                  srliw        a4, a4, 13
                  sb           ra, -30(t0)
                  sh           gp, -99(t0)
                  sraw         a4, a0, a4
                  lbu          ra, -222(t0)
                  lb           a4, 189(t0)
                  lw           t3, -181(t0)
                  or           a4, a4, t3
                  lb           ra, 66(t0)
                  mul          a2, a0, ra
                  lb           gp, -20(t0)
                  c.andi       a4, -1
                  lbu          gp, 187(t0)
                  mul          gp, ra, a0
                  lb           a0, -101(t0)
                  addw         ra, a0, a0
                  lb           gp, -248(t0) #end riscv_hazard_instr_stream_6
sub_2_19:         jal          s4, 7f
0:                c.j          6f
1:                jal          ra, 8f
2:                jal          a0, 14f
3:                c.j          11f
4:                jal          t0, 10f
5:                jal          s6, 0b
6:                c.j          1b
7:                jal          ra, 3b
8:                jal          t1, 12f
9:                jal          t1, 5b
10:               jal          ra, 2b
11:               c.j          9b
12:               c.j          13f
13:               c.j          4b
14:               sltiu        s4, t5, 1807
                  la           s11, amo_0+8 #start riscv_amo_instr_stream_6
                  la           a7, amo_0+8
                  amomax.w.rl   sp, s9, (s11)
                  amominu.w.aq  a3, s10, (a7)
                  amoor.d.aq    s5, a7, (a7)
                  c.or         a4, a4
                  subw         tp, s2, s5
                  c.li         t6, 25
                  amoxor.w.aq   a6, s0, (s11)
                  amoand.w.aq   zero, gp, (s11)
                  c.andi       a1, 22
                  amoadd.d      t3, a4, (a7)
                  remu         sp, t5, ra
                  andi         s2, a4, 579
                  mul          s6, a1, zero
                  amominu.w     a6, s1, (s11)
                  amoor.w       a0, s4, (s11)
                  amoxor.d.aq   zero, s1, (s11)
                  amomaxu.d.aq  s2, a4, (a7) #end riscv_amo_instr_stream_6
sub_2_22:         jal          s4, 9f
0:                jal          t1, 11f
1:                jal          ra, 6f
2:                jal          s5, 13f
3:                jal          ra, 12f
4:                c.j          1b
5:                jal          a1, 7f
6:                jal          ra, 10f
7:                c.j          8f
8:                jal          ra, 0b
9:                c.j          3b
10:               jal          t1, 2b
11:               jal          ra, 14f
12:               jal          ra, 4b
13:               jal          a6, 5b
14:               sraw         sp, s9, s8
                  la           s11, region_0+1160 #start load_store_instr_stream_1
                  la           s6, region_0+1605 #start load_store_instr_stream_2
                  la           a5, region_0+654 #start load_store_instr_stream_0
                  sh           zero, -14(s11)
                  lhu          s0, -1559(s6)
                  lb           s8, -145(a5)
                  lh           a6, -1115(s6)
                  ld           t1, -48(s11)
                  lbu          s9, 44(s6)
                  sb           s8, -688(s6)
                  lb           t6, 108(a5)
                  sh           ra, 136(a5)
                  sb           a4, -137(a5)
                  sb           t1, -1047(s6)
                  sh           a3, 30(s11)
                  lw           s1, -56(s11)
                  sh           t1, 28(a5)
                  lb           s8, -43(s11)
                  lbu          s5, -1374(s6)
                  lbu          t1, -239(a5)
                  lhu          s3, -263(s6)
                  lbu          s1, -39(s11)
                  lbu          sp, -1221(s6)
                  lb           s7, -135(a5)
                  lhu          s2, -859(s6)
                  lh           a0, -44(s11)
                  lbu          s0, 241(s6) #end load_store_instr_stream_2
                  lhu          s0, -108(a5)
                  lb           s5, 162(a5)
                  lb           s4, 3(s11) #end load_store_instr_stream_1
                  lbu          a6, -195(a5) #end load_store_instr_stream_0
                  la           s3, region_1+1180 #start load_store_instr_stream_1
                  la           tp, region_0+634 #start load_store_instr_stream_0
                  lbu          s5, -26(tp)
                  lh           s1, -80(s3)
                  lb           s9, 762(s3)
                  lbu          t1, 989(tp)
                  sh           s11, -728(s3)
                  lb           t0, -375(tp)
                  lbu          a6, -1169(s3)
                  lhu          ra, -314(tp)
                  lb           t0, 122(s3)
                  sb           s8, 1078(tp)
                  lb           sp, -505(s3) #end load_store_instr_stream_1
                  sb           t2, 269(tp) #end load_store_instr_stream_0
                  la           t6, region_1+1214 #start load_store_instr_stream_1
                  lb           a1, -731(t6)
                  la           t1, region_0+1226 #start load_store_instr_stream_0
                  lbu          sp, -894(t6)
                  sb           s10, -12(t1)
                  lb           s8, -217(t6)
                  lhu          gp, 0(t1)
                  lb           a3, -35(t1)
                  lwu          t0, 546(t6)
                  lw           s7, 2(t1)
                  sb           s7, 757(t6)
                  lhu          s8, -658(t6)
                  lb           a5, -380(t6)
                  lb           gp, -719(t6) #end load_store_instr_stream_1
                  sb           a0, -42(t1) #end load_store_instr_stream_0
                  la           s5, region_1+1186 #start load_store_instr_stream_1
                  la           tp, region_0+486 #start load_store_instr_stream_0
                  sh           t3, -156(tp)
                  sb           ra, -9(s5)
                  sd           s6, -206(tp)
                  lbu          s1, 241(tp)
                  lbu          a7, -235(tp)
                  lbu          ra, 192(tp)
                  lb           t3, -7(s5)
                  sb           s7, 90(tp)
                  lb           s9, -85(tp)
                  lhu          s1, 16(s5)
                  lb           t3, -1(s5)
                  lb           a3, -127(tp)
                  ld           a7, -10(s5)
                  sh           t6, 16(s5)
                  lbu          s9, 5(s5)
                  sb           s6, -217(tp)
                  sw           t5, 2(s5)
                  lh           a3, 12(s5) #end load_store_instr_stream_1
                  lb           t4, 252(tp) #end load_store_instr_stream_0
                  la           sp, region_0+1110 #start riscv_load_store_hazard_instr_stream_4
                  lbu          a7, 4(sp)
                  lbu          s2, 7(sp)
                  sh           s10, 8(sp)
                  sub          tp, a7, s4
                  lbu          s0, -6(sp)
                  sd           a3, -6(sp)
                  sw           gp, 10(sp)
                  sb           s7, -16(sp)
                  sb           a3, -11(sp)
                  sb           t0, -11(sp)
                  srai         gp, a2, 9
                  sraiw        s11, s2, 15
                  mulhu        a0, sp, s9
                  lb           t1, -15(sp)
                  sb           t2, 5(sp)
                  lbu          s6, 2(sp)
                  lb           ra, -9(sp)
                  lbu          t4, -9(sp)
                  sb           s3, -9(sp)
                  sltiu        a6, gp, 1153
                  lb           s11, -9(sp)
                  lbu          s8, -15(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           s0, amo_0+48 #start riscv_amo_instr_stream_5
                  divuw        s6, s8, s3
                  amominu.w.aq  s2, s6, (s0) #end riscv_amo_instr_stream_5
sub_2_17:         jal          s4, 8f
0:                jal          t1, 16f
1:                jal          ra, 2f
2:                jal          ra, 5f
3:                c.j          17f
4:                jal          ra, 7f
5:                jal          ra, 3b
6:                jal          ra, 10f
7:                c.j          12f
8:                c.j          4b
9:                jal          a5, 15f
10:               jal          sp, 1b
11:               c.j          6b
12:               jal          ra, 9b
13:               c.j          0b
14:               c.j          13b
15:               jal          sp, 14b
16:               jal          t1, 11b
17:               auipc        s9, 801089
                  la           s2, region_1+809 #start load_store_instr_stream_1
                  la           t6, region_0+774 #start load_store_instr_stream_0
                  sb           s5, 295(t6)
                  lw           a6, 518(t6)
                  lbu          s11, -402(s2)
                  lhu          sp, 1120(t6)
                  sb           s6, 512(s2)
                  lhu          t1, 612(t6)
                  lhu          a6, 1202(t6)
                  sb           s5, -397(t6)
                  lb           s4, 936(t6)
                  sh           gp, -503(s2)
                  sb           a1, 293(t6)
                  sb           s1, 782(s2)
                  lb           a5, -745(s2) #end load_store_instr_stream_1
                  sb           zero, 748(t6) #end load_store_instr_stream_0
                  addi         a6, zero, 5 #init loop 1 counter
                  addi         a5, zero, 15 #init loop 1 limit
                  sll          t6, s9, sp
                  c.addi4spn   s1, sp, 368
sub_2_50_1_t:     addw         t1, t2, a4
                  addi         a6, a6, 7 #update loop 1 counter
                  addi         a3, zero, 9 #init loop 0 counter
                  slti         s7, t6, 239
                  addi         zero, zero, 0 #init loop 0 limit
                  c.sub        s0, a3
                  c.andi       a1, 0
sub_2_50_0_t:     c.xor        s0, a5
                  c.srai       a4, 16
                  addi         a3, a3, -9 #update loop 0 counter
                  c.lui        gp, 31
                  c.beqz       a3, sub_2_50_0_t #branch for loop 0
                  c.addi       t0, 3
                  bltu         a6, a5, sub_2_50_1_t #branch for loop 1
                  mulw         s1, a0, gp
                  la           ra, region_1+1239 #start riscv_load_store_hazard_instr_stream_3
                  lb           a7, 42(ra)
                  sb           a1, 42(ra)
                  lb           a1, 42(ra)
                  c.add        a2, s2
                  nop
                  lb           s7, 42(ra)
                  lbu          s5, -43(ra)
                  lb           s7, -43(ra)
                  lhu          s9, 43(ra)
                  sb           s9, 46(ra)
                  sb           t5, -60(ra)
                  remu         t4, gp, t2
                  lb           s3, -60(ra)
                  lbu          s3, 58(ra)
                  lb           a7, -28(ra)
                  lb           sp, -8(ra)
                  sb           a6, -63(ra)
                  lh           s1, -63(ra)
                  lbu          s8, 53(ra)
                  sh           a1, -9(ra)
                  sw           a2, -15(ra)
                  lbu          s4, 52(ra) #end riscv_load_store_hazard_instr_stream_3
                  la           a3, region_0+1477 #start riscv_load_store_rand_instr_stream_0
                  lb           s3, -20(a3)
                  sb           a6, 46(a3)
                  remu         s5, s8, s7
                  divu         t1, t2, a7
                  addw         s5, t1, s9
                  sb           a3, 55(a3)
                  xori         s3, s7, -1876
                  lh           t4, 55(a3)
                  lbu          a7, -48(a3)
                  lb           t4, -52(a3)
                  c.or         a5, s0
                  lbu          s7, 6(a3)
                  ori          zero, t6, -1470
                  lh           t3, -15(a3)
                  lb           gp, -63(a3)
                  div          s9, a0, s6
                  ld           a2, -13(a3)
                  lh           zero, 31(a3)
                  sb           t5, 23(a3)
                  c.addiw      t3, -1
                  sw           s7, 35(a3)
                  xori         s7, t2, -686
                  sh           a1, 55(a3)
                  lbu          s0, 30(a3)
                  lbu          s6, 8(a3)
                  ld           a0, -29(a3)
                  lb           s11, 43(a3)
                  srliw        a1, s2, 15
                  lwu          t1, -61(a3)
                  lbu          t4, -20(a3)
                  sb           t2, -28(a3)
                  sb           s2, -16(a3)
                  srlw         s3, s10, t3
                  sltiu        t6, a2, 1167
                  lb           t6, -10(a3)
                  add          a5, a4, s0
                  lbu          t4, -38(a3)
                  addi         a2, s9, -1673
                  c.addiw      t3, -1
                  sltiu        s4, gp, -854
                  c.sub        s0, s1
                  sd           a0, 51(a3)
                  sb           a0, 12(a3)
                  slti         a5, s2, 3
                  lh           s5, -15(a3)
                  lbu          s4, 19(a3)
                  sb           s5, -43(a3)
                  lb           s9, 53(a3) #end riscv_load_store_rand_instr_stream_0
                  la           a7, amo_0+8 #start riscv_amo_instr_stream_0
                  la           t0, amo_0+16
                  la           a4, amo_0+24
                  amomaxu.w.rl  t6, t3, (t0)
                  amomin.d      s9, a0, (a4)
                  amoswap.w.aq  tp, a1, (t0)
                  srli         t1, s9, 14
                  amominu.d.rl  s1, s7, (t0)
                  amoor.w.aq    a2, sp, (t0)
                  c.srli       a3, 24
                  srliw        s4, a1, 31
                  amomin.d.rl   a5, t1, (a4)
                  slli         s6, t2, 18
                  srliw        s1, zero, 12
                  amoor.d       s0, s0, (a7)
                  amoxor.w.rl   s2, s2, (t0)
                  amoadd.d.rl   sp, t4, (a4) #end riscv_amo_instr_stream_0
                  la           s7, region_1+928 #start load_store_instr_stream_1
                  la           s3, region_1+1348 #start load_store_instr_stream_0
                  la           ra, region_1+0 #start load_store_instr_stream_2
                  lhu          t0, -24(s7)
                  lbu          a2, 50(s3)
                  sw           s5, -8(s3)
                  lb           sp, 59(ra)
                  lb           s6, -37(s7)
                  sb           s4, -50(s7)
                  lhu          tp, 228(ra)
                  lbu          a4, 1(s7)
                  lb           s4, 162(ra)
                  lb           t0, 57(s3)
                  sh           s0, 50(s7)
                  sb           t5, 113(ra)
                  lb           a5, 13(s3)
                  lb           gp, 186(ra)
                  lbu          t3, -7(s3)
                  sb           ra, -23(s7)
                  lb           a1, 29(s3)
                  lw           s11, 32(s3)
                  lhu          s11, 50(s7) #end load_store_instr_stream_1
                  lb           zero, 213(ra) #end load_store_instr_stream_2
                  sb           zero, 29(s3) #end load_store_instr_stream_0
                  addi         a1, zero, 6 #init loop 0 counter
                  srli         t4, s2, 43
                  c.addi4spn   s1, sp, 368
                  slt          s0, a3, t6
                  addi         zero, zero, 0 #init loop 0 limit
                  xor          s9, s0, a0
sub_2_47_0_t:     or           tp, tp, t6
                  xori         a3, s7, -1225
                  c.mv         a7, a2
                  c.addi       t6, 1
                  mul          a0, t1, a2
                  auipc        t4, 104473
                  sraiw        s5, zero, 8
                  c.mv         a5, s7
                  addi         a1, a1, -3 #update loop 0 counter
                  andi         s5, s10, -1482
                  c.slli       s3, 28
                  sll          t3, zero, ra
                  sub          tp, s1, gp
                  subw         a0, s3, t6
                  c.sub        a5, a5
                  c.subw       a4, a5
                  sraiw        sp, s1, 23
                  div          ra, s0, a4
                  c.beqz       a1, sub_2_47_0_t #branch for loop 0
                  c.addi16sp   sp, -16
                  la           a1, amo_0+56 #start riscv_lr_sc_instr_stream_6
                  mulhsu       t3, t6, t1
                  remu         s4, a2, a2
                  and          a7, tp, ra
                  ori          s0, t2, -157
                  lr.d.aq       s3, (a1)
                  c.mv         s2, s0
                  nop
                  sc.w.aq       t6, a6, (a1) #end riscv_lr_sc_instr_stream_6
                  la           s6, region_0+1098 #start load_store_instr_stream_0
                  la           t0, region_0+895 #start load_store_instr_stream_1
                  lh           t1, -292(s6)
                  lbu          s2, 125(t0)
                  lb           tp, -35(t0)
                  sh           t4, -634(s6)
                  lb           a2, 153(t0)
                  sb           s9, 631(s6)
                  lh           t4, 197(t0)
                  lb           ra, -417(s6)
                  sb           zero, 796(t0)
                  sh           t3, -756(s6)
                  lbu          s5, 760(s6)
                  lhu          a5, 455(t0)
                  sb           s1, 939(t0) #end load_store_instr_stream_1
                  lbu          a1, -336(s6)
                  lb           s2, 855(s6)
                  lbu          tp, 679(s6) #end load_store_instr_stream_0
                  la           sp, region_1+1680 #start riscv_load_store_rand_instr_stream_2
                  ori          s1, t6, -1667
                  mul          s9, a5, sp
                  lbu          a1, -35(sp)
                  sb           zero, -27(sp)
                  c.mv         s7, t4
                  c.xor        s0, a1
                  mul          s4, s9, s9
                  lb           s5, -17(sp)
                  sw           s8, -12(sp)
                  divu         a7, a3, a4
                  lb           t0, -12(sp)
                  sb           s11, 1(sp)
                  remuw        zero, a5, s3
                  mul          s9, zero, a1
                  mulhsu       s7, a5, s1
                  c.li         a1, -1
                  lhu          s3, -28(sp)
                  lb           a5, 57(sp)
                  and          t3, a3, ra
                  lbu          a6, -39(sp)
                  divu         s0, t5, t0
                  mul          ra, a4, s4
                  lh           s6, -54(sp)
                  srliw        a6, a6, 23
                  or           s3, sp, a6
                  sub          a3, a7, sp
                  srliw        t0, a0, 7
                  lbu          a4, -28(sp)
                  sb           t2, -22(sp)
                  lb           t6, 3(sp)
                  c.or         a0, a5
                  c.slli       t3, 18
                  lb           ra, 33(sp)
                  remuw        a7, s1, s1
                  addi         a5, sp, -404
                  c.nop
                  c.lwsp       t1, 44(sp)
                  c.swsp       ra, 52(sp)
                  lbu          s6, -38(sp) #end riscv_load_store_rand_instr_stream_2
                  la           s4, region_0+1819 #start load_store_instr_stream_1
                  la           s6, region_1+1736 #start load_store_instr_stream_0
                  sb           ra, -40(s4)
                  sb           t6, 116(s4)
                  lh           a7, 32(s6)
                  lbu          a5, -8(s4)
                  lh           t0, 72(s6)
                  ld           sp, -168(s6)
                  lw           zero, -223(s4)
                  lb           t1, 150(s4)
                  sh           s4, -250(s6)
                  lb           s9, 37(s6)
                  lb           gp, 119(s4)
                  sh           a3, 66(s6)
                  lb           a2, -52(s4)
                  lhu          zero, 90(s6)
                  sh           t1, 68(s6)
                  sb           a4, -24(s4)
                  lbu          a6, -197(s6)
                  lb           a1, 146(s4) #end load_store_instr_stream_1
                  sb           s3, -181(s6) #end load_store_instr_stream_0
                  la           s7, amo_0+0 #start riscv_lr_sc_instr_stream_4
                  auipc        sp, 942597
                  xori         s3, s5, -926
                  xor          a7, a6, s6
                  remw         a4, s6, t5
                  c.andi       a2, -1
                  and          gp, t3, s1
                  lr.w.rl       t6, (s7)
                  divu         s1, t4, s3
                  c.srai       s1, 8
                  sllw         a4, a6, s7
                  srl          a7, t1, s2
                  srli         a6, s4, 48
                  sll          t4, s1, t3
                  c.sub        a5, s0
                  nop
                  sc.d          a5, t0, (s7) #end riscv_lr_sc_instr_stream_4
                  la           sp, region_1+75 #start load_store_instr_stream_1
                  sb           zero, -10(sp)
                  la           t6, region_1+670 #start load_store_instr_stream_0
                  sb           s9, 16(sp)
                  lb           zero, 541(t6)
                  lbu          a3, -12(sp)
                  lhu          tp, 928(t6)
                  lb           s7, 4(sp)
                  lb           a7, -132(t6)
                  sb           a6, 122(t6)
                  sb           s8, -15(sp) #end load_store_instr_stream_1
                  lhu          s5, 370(t6) #end load_store_instr_stream_0
                  la           sp, region_0+1095 #start riscv_hazard_instr_stream_7
                  nop
                  lb           a4, -870(sp)
                  lb           a3, 647(sp)
                  lb           s5, -397(sp)
                  lui          s0, 772732
                  lbu          a4, -416(sp)
                  subw         a4, s0, s11
                  srliw        s11, s11, 23
                  lbu          s5, 392(sp)
                  sub          s5, a3, a4
                  lhu          a4, 605(sp)
                  c.subw       a3, s0
                  c.mv         s11, a4
                  c.addi       s0, -1
                  srl          s0, s0, s5
                  srli         a4, s2, 36
                  lbu          s5, 730(sp)
                  sb           s2, -980(sp)
                  rem          s5, s5, a4
                  mulhsu       s0, s2, s2
                  lbu          a4, -396(sp)
                  mulhu        s5, a3, s0
                  lbu          a4, -884(sp)
                  lhu          s11, -627(sp)
                  remuw        s2, a4, s0
                  lw           s11, 349(sp)
                  lbu          a4, -938(sp)
                  lbu          a4, 892(sp)
                  sh           a3, 195(sp)
                  lwu          s5, 177(sp)
                  lhu          s0, 223(sp)
                  lbu          s11, -300(sp)
                  lb           s11, -282(sp)
                  lb           a4, -138(sp)
                  mulhu        a4, s2, s5
                  lh           a4, -371(sp)
                  ori          s5, s11, 358
                  ld           s5, -135(sp)
                  lbu          s5, -780(sp)
                  sh           a4, 731(sp)
                  andi         s0, s11, -465
                  lbu          s11, 278(sp)
                  lw           s2, -267(sp) #end riscv_hazard_instr_stream_7
                  la           sp, region_0+213 #start riscv_hazard_instr_stream_1
                  sh           s1, 773(sp)
                  c.addiw      s11, -1
                  lbu          s1, 9(sp)
                  lbu          s11, 1771(sp)
                  and          s4, a5, a5
                  srai         s4, s11, 5
                  slliw        t6, s4, 15
                  xor          gp, a5, a5
                  lhu          t6, 985(sp)
                  sb           s11, 1609(sp)
                  sub          s11, s4, s1
                  xor          s4, s1, s4
                  lb           gp, 782(sp)
                  addw         gp, s11, a5
                  lbu          s11, 746(sp)
                  sltiu        s1, a5, -317
                  divuw        s4, gp, a5
                  c.nop
                  lhu          a5, 855(sp)
                  nop
                  lb           t6, 1327(sp)
                  sh           s11, 1317(sp)
                  c.xor        s1, a5
                  sltiu        t6, t6, -37
                  lw           gp, -121(sp)
                  lbu          s11, 884(sp)
                  sb           s4, 518(sp)
                  sltiu        gp, s4, 610
                  mulhu        s11, s1, a5
                  sb           s11, -194(sp)
                  lb           t6, 876(sp)
                  sb           a5, 126(sp)
                  lbu          gp, 1609(sp)
                  divuw        s11, t6, s1
                  sb           a5, 552(sp)
                  lw           a5, 1099(sp)
                  divu         a5, t6, t6
                  lbu          s11, 201(sp)
                  remu         a5, s11, a5
                  divu         t6, a5, s1
                  sltiu        a5, s4, -1891
                  add          t6, s4, gp
                  sb           t6, 454(sp)
                  sb           s11, 56(sp)
                  sb           s4, 1141(sp) #end riscv_hazard_instr_stream_1
                  la           tp, region_0+1987 #start load_store_instr_stream_3
                  sh           gp, -35(tp)
                  la           s6, region_0+898 #start load_store_instr_stream_2
                  la           a4, region_0+1707 #start load_store_instr_stream_4
                  sb           s11, 0(s6)
                  lbu          s7, -129(tp)
                  la           t4, region_0+1420 #start load_store_instr_stream_0
                  lb           s2, 554(t4)
                  sb           t1, -100(tp)
                  la           s1, region_0+368 #start load_store_instr_stream_1
                  lh           s0, 2(s1)
                  sb           t4, -35(s6)
                  lh           t3, -330(t4)
                  lb           s8, -41(s6)
                  lb           a3, -891(a4)
                  lbu          a7, -58(s6)
                  lbu          t0, -9(s1)
                  sb           t2, -15(s1)
                  lbu          s8, -1028(a4)
                  lbu          s0, -4(s6)
                  lb           s2, -59(s6)
                  lhu          s7, 103(a4)
                  lhu          sp, -52(s6)
                  sb           s8, -614(a4)
                  sb           t1, -1294(a4)
                  sb           t4, -167(tp)
                  lb           s2, -957(t4)
                  lbu          s11, -1668(a4)
                  lbu          t1, 459(t4)
                  sh           t1, -809(a4)
                  lh           a7, 14(s1)
                  lh           a3, -46(s6)
                  lh           a7, -105(tp)
                  lb           t6, -56(t4)
                  lbu          s3, -98(tp)
                  sb           a2, -1387(t4)
                  lbu          a3, 3(s1) #end load_store_instr_stream_1
                  lb           s9, -45(s6)
                  lh           s11, -4(s6) #end load_store_instr_stream_2
                  lb           s11, -606(a4) #end load_store_instr_stream_4
                  lb           a6, -741(t4)
                  sb           a6, -126(tp) #end load_store_instr_stream_3
                  sb           a1, -26(t4) #end load_store_instr_stream_0
                  la           s7, region_1+978 #start riscv_load_store_hazard_instr_stream_2
                  sb           s3, 57(s7)
                  lbu          gp, 57(s7)
                  lbu          t0, 57(s7)
                  c.li         t1, 29
                  lb           t0, 57(s7)
                  divu         gp, sp, s5
                  slliw        tp, sp, 10
                  sb           t0, 57(s7)
                  sb           t3, 57(s7)
                  lbu          t4, 57(s7)
                  divuw        sp, s5, s9
                  andi         s11, s11, -1981
                  sb           s9, 57(s7)
                  addiw        gp, a2, -236
                  lb           zero, 57(s7)
                  auipc        sp, 136886
                  sb           a3, 57(s7)
                  lbu          a7, 57(s7)
                  sb           s5, 57(s7) #end riscv_load_store_hazard_instr_stream_2
                  la           s11, region_0+398 #start load_store_instr_stream_1
                  la           t6, region_0+632 #start load_store_instr_stream_0
                  lb           a1, -243(s11)
                  la           a6, region_0+929 #start load_store_instr_stream_2
                  lhu          a1, 8(t6)
                  lb           tp, 180(s11)
                  sb           s3, 161(a6)
                  sw           t5, 36(t6)
                  la           t0, region_0+1131 #start load_store_instr_stream_3
                  lbu          t1, 138(a6)
                  lb           a0, 123(s11)
                  sb           ra, -984(t0)
                  sh           s1, 236(s11)
                  lhu          s1, 14(t6)
                  lb           a5, -109(s11)
                  lb           sp, 29(t6)
                  sh           s2, -253(a6)
                  lbu          a7, -173(s11)
                  lb           gp, -37(s11)
                  lb           a2, 75(a6)
                  sb           gp, -66(t0)
                  sb           s7, -107(a6)
                  lb           s2, -262(t0)
                  lbu          s9, -48(t6)
                  sb           t1, -982(t0)
                  sw           t4, -475(t0)
                  sb           tp, -146(a6)
                  lh           ra, 779(t0)
                  lb           s9, -93(a6) #end load_store_instr_stream_2
                  lwu          t4, 154(s11) #end load_store_instr_stream_1
                  lb           s2, 628(t0) #end load_store_instr_stream_3
                  lbu          t4, -28(t6) #end load_store_instr_stream_0
sub_2_25:         jal          s4, 15f
0:                jal          ra, 10f
1:                c.j          20f
2:                c.j          0b
3:                jal          t1, 4f
4:                c.j          7f
5:                jal          s2, 8f
6:                c.j          13f
7:                jal          ra, 26f
8:                jal          ra, 19f
9:                jal          sp, 6b
10:               jal          t1, 5b
11:               jal          ra, 18f
12:               jal          ra, 24f
13:               c.j          1b
14:               c.j          23f
15:               c.j          2b
16:               jal          a5, 14b
17:               c.j          22f
18:               c.j          17b
19:               c.j          9b
20:               jal          ra, 11b
21:               jal          t1, 3b
22:               c.j          16b
23:               c.j          12b
24:               jal          t1, 25f
25:               jal          t1, 21b
26:               c.addw       a5, a5
                  addi         t6, zero, 9 #init loop 1 counter
                  c.li         s0, 16
                  divuw        a0, gp, a7
                  sraiw        s1, t4, 26
                  addi         a2, zero, 8 #init loop 1 limit
                  mulhu        s3, s6, a4
                  srli         s5, s5, 9
sub_2_53_1_t:     c.mv         s4, s9
                  addi         t6, t6, -7 #update loop 1 counter
                  subw         t3, t4, ra
                  addi         s11, zero, 1 #init loop 0 counter
                  addi         a6, zero, 11 #init loop 0 limit
                  c.addw       a0, a3
sub_2_53_0_t:     c.addw       a4, a3
                  addiw        a4, t3, -1415
                  addi         s11, s11, 8 #update loop 0 counter
                  c.andi       a0, -1
                  bltu         s11, a6, sub_2_53_0_t #branch for loop 0
                  remw         s0, a2, t2
                  bgeu         t6, a2, sub_2_53_1_t #branch for loop 1
                  slti         sp, a4, 1044
                  la           t4, region_1+420 #start load_store_instr_stream_1
                  la           gp, region_0+1636 #start load_store_instr_stream_0
                  sb           a1, 49(t4)
                  sb           s5, 62(t4)
                  lb           s6, -13(t4)
                  lbu          t0, -10(gp)
                  lbu          s3, -29(t4)
                  sb           t3, -11(gp)
                  lb           s1, 1(t4)
                  sb           s7, -1(gp)
                  lh           a7, -32(t4)
                  lbu          a4, 11(gp)
                  lbu          a4, -29(t4)
                  lw           s5, 12(gp)
                  lbu          sp, -15(gp)
                  sb           s6, -19(t4)
                  lb           t6, 3(gp)
                  sb           s4, -36(t4) #end load_store_instr_stream_1
                  lbu          s1, 3(gp) #end load_store_instr_stream_0
                  la           s7, amo_0+40 #start riscv_amo_instr_stream_4
                  la           t1, amo_0+16
                  amoor.d.rl    s8, s5, (t1)
                  amoadd.d.aq   s6, ra, (t1)
                  amoadd.d.aq   s8, s4, (s7)
                  amominu.w.rl  s0, t4, (s7)
                  amomin.d.rl   a6, a5, (t1)
                  amoand.w.rl   tp, a6, (s7) #end riscv_amo_instr_stream_4
                  la           a3, region_1+1982 #start riscv_hazard_instr_stream_3
                  lb           ra, 16(a3)
                  lb           s3, -7(a3)
                  lbu          s3, -3(a3)
                  lhu          s3, -62(a3)
                  slti         a5, a2, 1751
                  divw         a5, a0, s3
                  lb           sp, 1(a3)
                  lbu          a0, -16(a3)
                  srl          s3, sp, sp
                  sh           s3, -6(a3)
                  slli         ra, ra, 20
                  lb           a2, -58(a3)
                  sh           a2, -6(a3)
                  c.addi4spn   a5, sp, 368
                  sub          a2, sp, a0
                  sh           a0, 16(a3)
                  c.addi4spn   a5, sp, 960
                  sra          ra, s3, a5
                  c.nop
                  lb           sp, -13(a3)
                  slti         sp, a0, 1477
                  c.andi       a0, 26
                  remuw        a0, ra, ra
                  addw         s3, s3, a2
                  ori          a2, a5, 355
                  srlw         ra, sp, sp
                  srl          a2, a2, ra
                  lbu          s3, 15(a3)
                  lbu          a5, -63(a3)
                  c.or         a2, a2
                  addw         s3, ra, sp
                  c.subw       a5, a0
                  sb           sp, 3(a3)
                  c.mv         a0, a0
                  divu         sp, sp, ra
                  lhu          a5, -18(a3) #end riscv_hazard_instr_stream_3
sub_2_21:         jal          s4, 16f
0:                jal          ra, 3f
1:                c.j          13f
2:                c.j          24f
3:                jal          ra, 4f
4:                jal          t1, 7f
5:                c.j          18f
6:                jal          t1, 20f
7:                c.j          11f
8:                c.j          14f
9:                jal          ra, 5b
10:               jal          ra, 23f
11:               jal          t4, 25f
12:               c.j          0b
13:               c.j          22f
14:               c.j          1b
15:               jal          t1, 19f
16:               c.j          17f
17:               jal          t1, 8b
18:               c.j          21f
19:               c.j          10b
20:               c.j          15b
21:               jal          a0, 6b
22:               c.j          12b
23:               c.j          2b
24:               c.j          26f
25:               c.j          9b
26:               divu         s11, gp, t0
                  la           s1, region_1+1303 #start riscv_load_store_rand_instr_stream_8
                  mul          s11, t3, t4
                  srliw        s6, t4, 26
                  lb           tp, 188(s1)
                  nop
                  c.nop
                  sb           s7, -140(s1)
                  remw         t4, zero, a3
                  divu         s0, a7, s2
                  sb           s5, -82(s1)
                  lb           a2, -136(s1)
                  lbu          a0, 196(s1)
                  and          s4, tp, ra
                  mulhu        a4, a3, t2
                  sb           s6, 84(s1)
                  lb           a7, 119(s1)
                  sb           s8, -192(s1)
                  c.mv         s0, s8
                  auipc        a3, 815808
                  lb           a3, -228(s1)
                  sh           sp, -3(s1)
                  lbu          t0, 112(s1)
                  lbu          s5, -16(s1)
                  lhu          t4, 235(s1)
                  lb           s11, 150(s1)
                  lb           tp, 48(s1)
                  c.subw       a3, a0
                  lb           a0, 230(s1)
                  remuw        a7, a2, ra
                  andi         a2, a1, 270
                  divuw        s2, s2, s1
                  divw         a2, t1, a7
                  mulh         sp, s8, zero
                  srai         t6, gp, 25
                  mulw         s2, a4, t0
                  lb           s2, 223(s1)
                  lbu          a7, 187(s1)
                  c.mv         a5, t1
                  auipc        tp, 662006
                  c.nop
                  lb           s0, -2(s1)
                  sub          a6, s6, a4
                  lb           a5, 109(s1) #end riscv_load_store_rand_instr_stream_8
                  la           s1, amo_0+16 #start riscv_lr_sc_instr_stream_3
                  addiw        ra, sp, 972
                  lui          t4, 172747
                  nop
                  srlw         ra, a7, s7
                  lr.w          s9, (s1)
                  c.nop
                  sltu         tp, gp, s10
                  c.xor        a5, a1
                  c.addiw      s4, 4
                  sc.w.aq       sp, s5, (s1) #end riscv_lr_sc_instr_stream_3
                  la           t6, amo_0+16 #start riscv_lr_sc_instr_stream_5
                  xori         s11, s5, 1910
                  slt          s4, s4, s4
                  lr.d          zero, (t6)
                  add          ra, a5, s2
                  sraw         s3, a0, s0
                  xor          s6, s9, t6
                  c.li         sp, -1
                  c.srai       a1, 13
                  div          s5, t2, t4
                  sc.d.rl       s5, gp, (t6) #end riscv_lr_sc_instr_stream_5
                  addi         s11, zero, 2 #init loop 1 counter
                  remu         s1, s4, t2
                  addi         t1, zero, 3 #init loop 1 limit
                  sltiu        a7, t2, 1389
sub_2_48_1_t:     c.andi       a3, -1
                  srlw         gp, a2, s8
                  addi         a7, s4, -524
                  c.and        a1, s1
                  addi         s11, s11, 7 #update loop 1 counter
                  slli         a3, s10, 11
                  lui          a7, 805983
                  addi         s0, zero, -6 #init loop 0 counter
                  andi         s4, s3, 1823
                  sltiu        a3, a0, -1281
                  addi         zero, zero, 0 #init loop 0 limit
                  mulhu        t6, s2, a3
sub_2_48_0_t:     auipc        a6, 961570
                  addi         s0, s0, 6 #update loop 0 counter
                  rem          a6, t4, s0
                  c.addw       a3, s0
                  sltu         s4, a7, a3
                  c.bnez       s0, sub_2_48_0_t #branch for loop 0
                  srliw        a3, s1, 11
                  c.add        s4, a5
                  bltu         s11, t1, sub_2_48_1_t #branch for loop 1
                  c.and        a5, a1
                  remuw        s3, a3, s6
                  c.beqz       a2, 17f
                  beq          t2, s3, 19f
                  srlw         tp, a6, s8
                  nop
                  divw         s3, gp, a6
                  mulhsu       a1, a6, s5
                  sll          tp, s10, s6
                  xori         s2, t3, 451
                  c.bnez       a2, 21f
                  lui          t4, 445369
                  nop
                  c.addi       t1, -1
                  add          s0, a1, a7
                  div          ra, s9, tp
                  addiw        sp, s3, -473
                  div          a1, s2, a2
17:               c.addi       a5, -1
                  remw         s3, a3, s4
19:               andi         s9, sp, 666
                  c.beqz       a1, 26f
21:               c.beqz       s0, 25f
                  bltu         s4, t5, 42f
                  divw         zero, a0, s1
                  add          ra, t5, a5
25:               slti         sp, a6, -763
26:               c.nop
                  srl          a0, zero, gp
                  blt          t1, s1, 38f
                  c.add        t6, a0
                  c.srli       a1, 31
                  c.addi       t1, -1
                  srai         a0, a1, 54
                  sllw         s3, s6, s2
                  beq          a4, s2, 39f
                  remu         s3, s2, s8
                  srli         t1, tp, 6
                  sraiw        a0, a4, 26
38:               blt          t0, t4, 49f
39:               srl          s8, t1, s9
                  c.andi       a4, -1
                  mulhsu       gp, gp, t5
42:               c.sub        s1, a2
                  c.andi       a5, -1
                  c.srai       a1, 6
                  or           s3, s9, t0
                  or           a7, zero, s6
                  c.sub        a5, a0
                  rem          s11, s4, gp
49:               bgeu         t0, s0, 65f
                  c.add        a4, a3
                  c.addiw      a4, -1
                  and          s4, t4, a3
                  bne          s1, a4, 62f
                  mul          a2, s3, a4
                  c.li         s4, -1
                  remu         s0, t3, s11
                  sltu         t4, sp, sp
                  addiw        sp, s9, -244
                  remw         tp, a3, a5
                  srlw         t6, a1, t6
                  divuw        s2, a6, a1
62:               and          t0, s4, s3
                  srl          s9, gp, a2
                  divuw        s8, a4, s6
65:               bltu         gp, a2, 66f
66:               c.li         s7, -1
                  c.xor        a3, a3
                  remuw        a2, t0, t2
                  srai         t3, t1, 27
                  sllw         t6, s7, a0
                  divuw        t1, ra, t3
                  c.bnez       s0, 79f
                  slliw        s11, s1, 30
                  bne          t4, s10, 81f
                  addiw        a6, s9, -1148
                  sll          a5, s3, s5
                  c.addi4spn   a0, sp, 624
                  srl          sp, s11, t4
79:               slliw        s4, a6, 22
                  srli         t1, zero, 32
81:               c.mv         s0, a2
                  c.addi4spn   a4, sp, 944
                  bltu         s10, a7, 88f
                  c.or         a5, a4
                  mul          tp, a7, s7
                  c.srai       a1, 22
                  slt          t1, s3, t5
88:               remw         s2, tp, s1
                  auipc        a0, 618106
                  c.li         s1, -1
                  sraw         s4, ra, s5
                  bne          a0, a0, 94f
                  slli         s2, s9, 24
94:               remuw        a5, t1, gp
                  c.addi16sp   sp, -16
                  c.xor        s0, a2
                  blt          a7, s0, 112f
                  sll          a1, a0, s1
                  bge          a1, gp, 105f
                  c.sub        a4, a4
                  sll          t6, t6, s2
                  divw         t4, s7, t6
                  and          s3, a3, a4
                  sra          t4, s7, s11
105:              sraw         zero, s6, s6
                  mulhsu       t6, s1, s10
                  remu         tp, t1, s9
                  c.beqz       a1, 128f
                  bne          s4, s2, 111f
                  addiw        ra, zero, 1126
111:              sraw         tp, a7, ra
112:              c.li         a7, -1
                  add          s2, t6, a0
                  nop
                  add          t3, t2, s4
                  c.addi       t4, 6
                  bge          t2, s8, 130f
                  c.xor        a0, s0
                  c.or         s0, s1
                  c.bnez       s1, 136f
                  mul          a6, s10, s9
                  div          t0, t6, t2
                  mulh         a1, s7, s6
                  c.srai       a4, 16
                  c.or         a4, a1
                  mulhu        a6, s10, a7
                  addiw        a6, s9, 1172
128:              addw         a6, s9, t0
                  nop
130:              srai         a6, a7, 12
                  addw         s7, t1, s0
                  rem          tp, a3, a5
                  c.subw       a3, a3
                  c.and        a1, a4
                  c.sub        a3, s1
136:              bgeu         a0, s5, 148f
                  sra          zero, t5, s8
                  c.srli       a2, 27
                  bne          s6, zero, 142f
                  c.xor        a1, a5
                  bge          s4, t4, 144f
142:              c.bnez       a1, 144f
                  c.addw       a0, a4
144:              divu         a2, t5, s6
                  sllw         ra, t5, t1
                  slti         a2, s10, -472
                  c.addi16sp   sp, -16
148:              sllw         tp, gp, s0
                  mul          a1, t2, a5
                  c.xor        a1, s0
                  remu         s4, s0, s2
                  bne          tp, ra, 156f
                  sub          s8, t6, s11
                  addw         t0, s4, s1
                  c.addi16sp   sp, 304
156:              sllw         s0, a6, t5
                  srli         s8, a2, 27
                  mul          zero, t2, s5
                  rem          a0, a0, a7
                  c.or         a1, a4
                  remw         ra, s10, s10
                  sll          s4, t5, gp
                  sllw         t0, s11, s5
                  srli         a4, sp, 63
                  sltiu        s5, s10, 1124
                  mul          s9, s6, gp
                  addi         a7, zero, -1
                  sllw         s4, sp, zero
                  slli         tp, a1, 31
                  divu         s11, s4, t6
                  xori         a3, s2, 291
                  sub          s4, tp, a0
                  addiw        sp, ra, 1102
                  blt          t4, t6, 192f
                  c.addi16sp   sp, -16
                  mulh         s7, s9, a0
                  sraiw        gp, ra, 0
                  nop
                  divu         s1, a7, t1
                  c.addi16sp   sp, 112
                  add          t3, a7, s8
                  c.xor        a5, s1
                  or           s3, s7, s9
                  c.subw       a0, a2
                  srl          a2, a3, a0
                  remu         t6, t5, s1
                  c.mv         t4, a7
                  srai         a7, ra, 63
                  sltu         gp, t3, t6
                  c.nop
                  rem          s6, s3, s1
192:              slt          a1, s1, s1
                  sraw         s1, a1, t2
                  srl          t4, t6, a4
                  c.mv         s8, a5
                  sraiw        t0, t1, 12
                  nop
                  divu         t0, s9, s4
                  c.and        a0, a2
                  mulhsu       t0, a3, t1
                  srai         s8, s11, 3
                  xor          s0, s8, s6
                  add          s5, zero, t1
                  mul          t4, s11, a3
                  mulw         s9, a7, t2
                  sll          s3, a7, sp
                  sub          t6, s9, a3
                  c.beqz       a1, 220f
                  sra          s6, t4, s6
                  c.subw       a2, a5
                  remu         t6, s10, a5
                  remuw        s11, s2, s6
                  nop
                  srai         a7, a7, 62
                  slti         t3, zero, -214
                  c.srli       a2, 6
                  addw         t0, t0, t3
                  bne          a4, ra, 222f
                  mulhu        t4, s11, sp
220:              mulw         a4, t5, s4
                  bne          a3, a4, 223f
222:              c.sub        s1, a3
223:              andi         s1, t1, -29
                  sltiu        a4, t1, -608
                  sltiu        s4, s3, 309
                  add          ra, s11, s0
                  bgeu         gp, zero, 236f
                  mul          zero, s0, s0
                  xori         s6, t5, -1151
                  c.addiw      t6, 26
                  c.slli       a5, 8
                  sltu         s8, t3, zero
                  bge          a6, a5, 239f
                  slti         s0, s2, 245
                  c.subw       a1, s0
236:              c.addi4spn   a2, sp, 528
                  remw         s6, t4, s9
                  c.mv         a7, s10
239:              lui          a1, 271142
                  mulhsu       a3, s4, a0
                  c.or         a1, a2
                  nop
                  c.add        tp, gp
                  blt          s0, a3, 259f
                  div          s9, a7, s7
                  c.lui        a3, 16
                  lui          s6, 870138
                  rem          a3, s3, a7
                  mulhsu       s1, s11, s10
                  c.add        t1, t0
                  remuw        t3, s3, s1
                  c.addiw      tp, 5
                  bne          sp, a2, 265f
                  bltu         s0, tp, 258f
                  sllw         s4, s11, s2
                  xor          s5, a3, a5
                  c.xor        a3, a1
258:              srlw         a1, t4, s7
259:              bltu         s3, s1, 275f
                  c.or         a3, a0
                  addiw        gp, a6, -2036
                  c.mv         s11, a7
                  bne          s10, t3, 281f
                  c.addiw      s1, -1
265:              remu         s2, t4, a5
                  blt          s5, t5, 279f
                  c.addi       a7, -1
                  nop
                  sll          tp, s5, a7
                  sraw         a4, s5, s9
                  or           a2, t3, a7
                  slliw        zero, t6, 29
                  andi         tp, tp, 696
                  bne          s9, tp, 286f
275:              c.addi       t0, -1
                  c.subw       a1, a0
                  lui          a7, 999971
                  addiw        ra, a4, -755
279:              xori         s5, s5, 854
                  and          s8, t2, t6
281:              bne          s2, s3, 293f
                  sltiu        s1, s0, 802
                  c.addi4spn   a4, sp, 752
                  c.xor        a0, s0
                  and          s5, t0, s11
286:              lui          t0, 838626
                  sraiw        a6, t4, 19
                  remu         s9, s1, s8
                  bne          t2, ra, 293f
                  mulhsu       sp, t2, s10
                  and          sp, tp, s11
                  ori          tp, zero, 1562
293:              c.li         t1, -1
                  srl          a5, tp, s11
                  addiw        s4, s4, -603
                  c.addi       a0, -1
                  sub          s9, s7, a7
                  mul          s11, zero, tp
                  c.and        a3, a5
                  div          a5, t0, t6
                  slti         s5, s8, -131
                  c.srai       a0, 14
                  c.addw       a1, a2
                  c.srli       a0, 1
                  c.or         s1, a0
                  div          s1, s4, ra
                  c.andi       a0, 6
                  blt          s0, ra, 311f
                  c.sub        s1, a4
                  blt          s11, s7, 314f
311:              sll          s3, a4, a6
                  c.beqz       a1, 314f
                  remw         a5, a1, s6
314:              mulhu        s5, ra, s6
                  addw         a0, s8, t3
                  blt          a1, s1, 323f
                  c.and        s0, a4
                  andi         ra, s2, 509
                  c.and        a0, s0
                  slliw        s3, s3, 23
                  c.srai       a4, 9
                  subw         s9, s11, tp
323:              addw         s8, a5, a5
                  srli         a7, a2, 5
                  remw         a4, s7, a5
                  xori         s6, s8, 1747
                  c.nop
                  c.xor        a5, a3
                  c.andi       a3, -1
                  srlw         s11, t0, s9
                  srai         a0, s1, 54
                  slliw        a6, s4, 15
                  bge          a5, a4, 343f
                  c.bnez       a4, 337f
                  la           a5, region_0+528 #start load_store_instr_stream_1
                  la           ra, region_1+1327 #start load_store_instr_stream_0
                  c.sd         s1, 8(a5)
                  lb           s4, 9(a5)
                  lbu          a7, 16(ra)
                  lbu          s2, -1(a5)
                  lbu          a6, 13(a5)
                  lb           s8, -11(a5)
                  sb           a4, -14(ra)
                  sb           s1, -6(ra)
                  lb           s4, 3(a5)
                  sh           s5, 14(a5)
                  lbu          a7, -16(ra)
                  sb           s7, 15(a5)
                  sh           t3, -8(a5) #end load_store_instr_stream_1
                  sb           gp, -1(ra)
                  sb           t5, 8(ra) #end load_store_instr_stream_0
                  c.srli       a1, 21
                  sllw         a5, s3, tp
337:              c.addi16sp   sp, -16
                  divuw        t4, s10, t1
                  c.add        a2, t5
                  slli         s1, gp, 23
                  c.srai       a4, 3
                  sraw         s3, sp, t5
343:              auipc        a7, 716875
                  c.or         a4, a4
                  beq          t2, gp, 365f
                  c.slli       a3, 9
                  c.and        a2, a2
                  remu         a1, s7, a4
                  lui          ra, 721587
                  xori         s9, a1, 883
                  bltu         t3, sp, 353f
                  c.xor        a3, a4
353:              auipc        s11, 311566
                  srli         s8, a5, 18
                  mul          s5, t0, s3
                  c.addi       a7, 24
                  c.lui        s2, 26
                  xor          a2, s2, a6
                  blt          a2, s11, 364f
                  sub          a5, a5, s1
                  srlw         s1, a2, s2
                  mulw         a7, s3, a6
                  c.subw       a2, a4
364:              sraw         a2, a6, t0
365:              or           t6, t4, t0
                  c.nop
                  c.addiw      s5, -1
                  c.li         s9, -1
                  sraw         t3, s6, ra
                  c.addi       a3, 23
                  remu         s9, t4, sp
                  c.lui        s6, 31
                  c.or         a4, a4
                  divuw        a1, t1, t0
                  sraiw        gp, a2, 7
                  ori          tp, a2, 487
                  andi         tp, t0, -1928
                  xori         t0, s0, -1848
                  bltu         s3, t6, 384f
                  remu         t1, s4, s6
                  c.addiw      a7, 3
                  srai         s0, s2, 27
                  bltu         s7, ra, 389f
384:              srli         t0, t0, 32
                  mulw         s7, s1, a5
                  nop
                  mulhu        gp, s2, t4
                  slli         zero, s11, 63
389:              srai         a7, t5, 33
                  div          ra, s11, a7
                  remw         a7, zero, s4
                  c.srli       a3, 13
                  ori          a4, s3, 1958
                  divuw        s0, s7, tp
                  or           a0, s4, ra
                  c.addi       s5, -1
                  c.subw       s1, a3
                  srl          a5, a0, s9
                  c.bnez       a4, 406f
                  c.nop
                  c.bnez       a0, 418f
                  divu         gp, t0, s6
                  slt          a1, s0, zero
                  c.nop
                  c.beqz       s0, 421f
406:              mulh         s9, t2, a7
                  slli         s5, t0, 49
                  sraiw        zero, a1, 24
                  slti         ra, a6, 1350
                  subw         t6, s11, t0
                  div          a1, s6, t5
                  remu         tp, a6, s1
                  c.xor        a3, a1
                  slti         a4, zero, -1807
                  addi         s11, zero, 780
                  and          a3, s8, s9
                  c.beqz       a4, 437f
418:              bgeu         t5, a5, 434f
                  c.lui        s11, 2
                  c.srli       a4, 26
421:              c.xor        a0, a0
                  c.srai       a2, 5
                  and          gp, a3, a6
                  c.srli       s0, 2
                  c.bnez       a5, 426f
426:              c.or         a0, a1
                  and          s0, t3, s2
                  sraw         a4, t3, s0
                  c.addi       s7, -1
                  c.mv         t4, s7
                  c.andi       a2, 11
                  mulhsu       t6, t0, s7
                  srli         t6, s1, 27
434:              c.bnez       a5, 445f
                  srlw         s6, a2, s11
                  addi         s6, gp, -570
437:              srl          t4, a5, t2
                  and          s0, a7, s3
                  c.addw       s1, a3
                  c.addw       a5, a5
                  c.add        t0, t5
                  mulh         ra, s1, a7
                  divu         a7, s3, zero
                  rem          sp, s2, t3
445:              sraiw        a5, a1, 22
                  srai         s8, s4, 11
                  srlw         ra, t0, t6
                  andi         t3, t6, -1878
                  div          a6, zero, a3
                  mulhsu       s9, t2, a1
                  c.addi16sp   sp, 320
                  rem          t6, ra, tp
                  mulh         s0, s4, s2
                  srl          s0, t0, s6
                  c.addiw      t4, 22
                  rem          a6, s9, a6
                  addiw        tp, a7, -1579
                  sub          t4, s1, t3
                  subw         s3, ra, s6
                  sub          s1, s6, a7
                  beq          s10, t5, 473f
                  sra          t4, a1, s10
                  lui          t0, 213529
                  subw         tp, zero, a4
                  slt          a7, s1, tp
                  c.addi4spn   a5, sp, 592
                  sll          a7, s7, tp
                  rem          tp, s4, t6
                  sraw         s4, sp, t3
                  sra          a0, s7, s5
                  subw         a3, t1, zero
                  xor          s4, a0, s1
473:              c.addi16sp   sp, -16
                  slliw        s7, gp, 24
                  add          s4, s9, a6
                  bltu         ra, s1, 479f
                  bgeu         s1, t1, 482f
                  xori         a6, zero, -1868
479:              c.addi       s8, 25
                  srl          zero, zero, t1
                  nop
482:              mulhu        t6, s4, a6
                  c.srai       a2, 10
                  lui          a2, 536041
                  mul          s2, t5, t2
                  ori          gp, a6, -1752
                  c.addi       s0, 17
                  c.srli       a5, 30
                  slti         s2, sp, -1693
                  c.addw       a1, a1
                  slli         a1, tp, 55
                  c.slli       a0, 4
                  addi         s0, tp, 884
                  or           t1, zero, s5
                  sll          s4, a0, s4
                  srl          s9, gp, tp
                  c.add        s5, s9
                  xor          s7, s1, t3
                  c.addiw      t0, 31
                  addw         s3, t5, a0
                  mul          t0, sp, gp
                  c.lui        s0, 13
                  c.addi16sp   sp, 64
                  srai         t1, s9, 3
                  addiw        s0, zero, -400
                  c.sub        a4, s0
                  c.srai       s1, 7
                  srliw        a6, a7, 10
                  slli         t1, a0, 40
                  mul          gp, a1, s2
                  c.addw       a3, a0
                  bgeu         t1, t5, 514f
                  c.andi       s0, 28
514:              srai         a1, s7, 37
                  c.andi       a3, 26
                  sll          s9, zero, s2
                  bgeu         gp, s7, 520f
                  sub          zero, a6, s5
                  sraiw        a5, a1, 17
520:              c.srli       s1, 21
                  sltiu        a7, s2, 1867
                  c.addi16sp   sp, 208
                  bne          t5, a2, 543f
                  divu         t3, t6, s1
                  c.beqz       a4, 529f
                  xor          s1, s4, sp
                  c.subw       s1, a1
                  rem          t6, a2, a7
529:              mulw         gp, a3, s4
                  c.subw       s1, a3
                  c.nop
                  c.li         s6, 22
                  srliw        s1, s2, 29
                  divuw        s7, s7, s7
                  c.addi16sp   sp, 48
                  addiw        t1, ra, -2045
                  auipc        a4, 568194
                  c.srli       s0, 17
                  or           t1, s1, s10
                  c.srli       a1, 5
                  bgeu         a7, s0, 547f
                  lui          s1, 627146
543:              sltiu        s7, sp, 1488
                  addiw        s5, t3, -219
                  mulhsu       s1, s1, s7
                  divu         sp, t0, a2
547:              c.andi       a1, 17
                  mulhsu       s9, zero, tp
                  nop
                  addw         gp, s7, s2
                  or           ra, t5, s6
                  auipc        sp, 873787
                  sraw         s6, t3, a6
                  xori         a6, a0, -1512
                  xor          gp, t6, a7
                  sllw         t0, t2, a6
                  sllw         s4, t4, s3
                  c.nop
                  remw         a5, tp, s11
                  mulw         tp, a4, t0
                  c.bnez       a0, 570f
                  remu         s1, sp, s7
                  nop
                  mulhsu       t0, a5, a3
                  auipc        s4, 207621
                  c.mv         t4, t2
                  slliw        t1, t6, 14
                  mulhsu       s5, s8, s6
                  mulhu        zero, s11, s0
570:              c.lui        tp, 16
                  remuw        t4, a6, gp
                  mulh         a7, a7, sp
                  c.lui        a5, 2
                  mulhsu       s6, a3, zero
                  ori          a5, t0, -1706
                  slt          s5, gp, s9
                  sub          s11, s0, t0
                  c.addi       s1, -1
                  slt          s4, t1, t1
                  c.addi       s6, -1
                  divw         s7, sp, a0
                  bne          s8, a5, 598f
                  sll          s4, ra, s5
                  c.addi16sp   sp, 112
                  remu         s7, a5, ra
                  sltu         gp, t6, s3
                  c.bnez       a5, 605f
                  sraiw        zero, ra, 2
                  c.lui        a1, 30
                  sraw         s1, s6, sp
                  sltiu        s11, s5, -559
                  xor          s11, a1, s2
                  c.addw       a3, s0
                  c.add        a6, t3
                  sra          s3, a7, a0
                  beq          s7, s8, 608f
                  c.xor        a5, s1
598:              sra          a7, a4, a5
                  mulhu        gp, s7, s0
                  divw         a0, s3, s3
                  srli         s0, zero, 36
                  srai         t1, t0, 9
                  xor          gp, s4, s8
                  nop
605:              c.mv         a6, tp
                  slt          s0, s9, tp
                  beq          ra, s8, 609f
608:              srlw         gp, s5, s2
609:              bge          a7, sp, 615f
                  addi         s5, s0, 99
                  div          a3, zero, a2
                  rem          a0, s5, t2
                  srai         s0, s1, 45
                  c.slli       s11, 3
615:              rem          gp, s4, a3
                  c.nop
                  c.bnez       a3, 627f
                  mulhsu       a2, s10, s8
                  mul          ra, s11, a2
                  sra          s4, a7, s10
                  c.nop
                  mulw         gp, s11, s2
                  c.addiw      s6, -1
                  c.lui        s11, 27
                  c.addi       s2, -1
                  remuw        s7, a2, zero
627:              c.addi16sp   sp, 336
                  sllw         t1, a0, t4
                  c.and        s0, s0
                  auipc        a3, 812487
                  remu         a2, t5, s2
                  mulw         a4, a6, tp
                  c.and        a0, a1
                  mulh         s5, a3, a7
                  blt          t4, t3, 651f
                  xor          a2, ra, s0
                  addw         a4, gp, t2
                  c.and        a3, a3
                  c.addiw      gp, 5
                  sraw         t6, t2, a5
                  bge          s7, a7, 643f
                  mulhsu       s1, sp, t3
643:              auipc        t0, 939707
                  c.slli       a5, 22
                  c.sub        a3, a0
                  bge          t6, s3, 647f
647:              blt          s9, s0, 664f
                  c.srli       s0, 24
                  bgeu         a4, a1, 661f
                  mulhsu       ra, t6, a6
651:              rem          s0, s4, a5
                  sltiu        a1, t2, -1465
                  c.nop
                  c.bnez       a4, 658f
                  c.addi       s11, -1
                  xor          s6, s10, a4
                  beq          t1, s9, 677f
658:              bgeu         a4, s11, 673f
                  mulhu        s5, s5, s8
                  c.addiw      sp, -1
661:              c.srli       a0, 13
                  add          a0, s10, a7
                  blt          sp, a5, 670f
664:              c.add        a6, a1
                  sra          a2, s6, s3
                  beq          t0, t5, 671f
                  mulhsu       a5, a2, tp
                  sraw         s0, ra, s4
                  auipc        t1, 460145
670:              c.addi16sp   sp, 272
671:              c.subw       a2, a3
                  addi         t4, s10, 28
673:              bgeu         t0, s0, 684f
                  sub          a1, sp, sp
                  c.srli       a4, 28
                  c.and        a1, a5
677:              bgeu         s4, s2, 681f
                  srliw        a6, s8, 22
                  srli         a6, t2, 53
                  c.addi       a2, -1
681:              mulw         a1, s0, s6
                  c.addi4spn   a4, sp, 176
                  beq          s5, s4, 699f
684:              srai         s0, zero, 38
                  remu         t1, s1, s8
                  slli         t0, s11, 8
                  andi         a3, a0, 1806
                  bge          s10, sp, 695f
                  mul          t1, a5, a6
                  sll          s5, s6, s2
                  c.bnez       a1, 704f
                  divw         tp, t0, s8
                  beq          gp, a3, 698f
                  c.nop
695:              c.slli       s5, 30
                  nop
                  c.slli       s6, 24
698:              c.beqz       a5, 714f
699:              c.beqz       a5, 701f
                  divuw        s9, t0, t3
701:              c.nop
                  sllw         a0, s6, t6
                  srli         s7, t6, 36
704:              addw         a6, a0, s9
                  c.addi4spn   a1, sp, 784
                  c.sub        s0, s0
                  addw         s9, s1, a6
                  c.mv         gp, t1
                  sub          t0, tp, tp
                  c.addw       a2, a4
                  auipc        s1, 690965
                  addiw        a4, s9, -2040
                  sra          s6, a0, t0
714:              mulhu        gp, a2, s7
                  divw         tp, s1, s4
                  beq          sp, s0, 732f
                  divuw        a0, t6, s2
                  mulhu        s4, t0, a1
                  slliw        a0, a7, 30
                  subw         a3, s7, s3
                  c.nop
                  c.addiw      ra, -1
                  c.andi       s1, 28
                  xor          tp, t5, t2
                  addw         s4, s5, gp
                  blt          t5, a0, 736f
                  srli         a2, s1, 41
                  srliw        s3, a1, 21
                  c.beqz       s0, 733f
                  div          s4, s11, t1
                  c.andi       a5, 9
732:              c.addiw      t4, -1
733:              bgeu         a4, s3, 740f
                  bgeu         t4, s7, 747f
                  c.addi16sp   sp, -16
736:              sub          s6, s10, gp
                  sltiu        t3, s6, -262
                  slli         s5, a6, 49
                  addi         s0, s1, -239
740:              ori          sp, s9, -1932
                  mulw         a3, s11, sp
                  blt          t2, a7, 757f
                  c.srli       s1, 4
                  addw         s4, a0, sp
                  c.subw       s0, a3
                  lui          t6, 280437
747:              slt          gp, a6, t3
                  c.slli       gp, 17
                  nop
                  srai         s8, t6, 56
                  c.andi       s0, -1
                  sub          a2, a3, a4
                  sltu         t3, s6, a7
                  bltu         tp, a0, 759f
                  andi         s6, s4, -582
                  bge          ra, sp, 774f
757:              sraiw        s6, tp, 17
                  c.addi       t1, -1
759:              mulh         s3, t3, s10
                  srai         t6, a2, 38
                  addw         a0, zero, s0
                  slti         t1, t1, -1639
                  sub          s11, t3, a7
                  bgeu         t3, a7, 784f
                  divuw        s6, s5, s1
                  c.or         s0, s1
                  c.srai       s0, 2
                  c.lui        s0, 15
                  mulw         s11, a6, t0
                  blt          a0, tp, 773f
                  sraiw        s3, t0, 20
                  srlw         s0, sp, t2
773:              divuw        zero, tp, gp
774:              c.lui        a7, 18
                  nop
                  c.beqz       a2, 783f
                  c.addiw      s5, -1
                  c.slli       a0, 10
                  bne          ra, s9, 782f
                  divu         a3, a6, a2
                  c.srli       a0, 28
782:              blt          a0, s3, 783f
783:              c.andi       a2, -1
784:              bne          ra, s8, 804f
                  div          s4, a6, tp
                  and          a4, t5, s11
                  remuw        t4, gp, a7
                  sllw         s7, s10, t1
                  sll          s6, s3, ra
                  srlw         s1, a1, s2
                  addi         tp, s11, -2044
                  auipc        s11, 706587
                  bltu         s5, a1, 799f
                  srlw         s3, s5, t0
                  bgeu         s10, t0, 799f
                  c.addi4spn   a5, sp, 336
                  c.srai       a1, 14
                  c.add        s6, t0
799:              sltiu        t4, s1, 477
                  c.bnez       a3, 812f
                  c.addiw      a0, 24
                  divw         s5, t4, s3
                  addi         zero, s8, -893
804:              sraw         a6, s3, a3
                  rem          t0, t6, s4
                  c.andi       s0, -1
                  ori          s5, t5, 61
                  addiw        a7, zero, -659
                  slti         t4, s9, -17
                  srli         s6, s0, 25
                  mulh         s4, s8, s6
812:              addiw        a6, gp, 174
                  sraw         a3, a6, ra
                  blt          s0, t6, 826f
                  sllw         s2, a1, tp
                  c.addi       t1, -1
                  sllw         s5, s9, a0
                  divw         a5, a1, s3
                  srliw        t1, a3, 8
                  addi         s3, t0, -500
                  c.addi       t6, -1
                  c.li         t6, 18
                  lui          a3, 356475
                  sltu         s1, s7, tp
                  blt          s10, s6, 827f
826:              c.addi       s1, 22
827:              bge          s8, t3, 844f
                  c.lui        s3, 2
                  c.subw       a3, a1
                  c.srai       a4, 7
                  mulhu        t4, t6, t3
                  andi         s3, a1, -1404
                  mulhu        t0, zero, a1
                  addi         s5, t6, -868
                  c.nop
                  div          s6, s4, t4
                  c.beqz       s1, 843f
                  srl          s3, s2, zero
                  andi         a2, s9, -1477
                  xor          a4, s8, a6
                  or           a5, sp, s3
                  c.srli       a3, 22
843:              or           s0, s11, gp
844:              sltiu        tp, s5, -1932
                  div          a3, zero, a7
                  subw         s3, s2, s6
                  c.andi       s0, 9
                  slli         t1, s3, 44
                  remw         a6, t0, s8
                  div          a5, s4, a2
                  sraiw        s5, s3, 23
                  sltiu        a2, s4, 1514
                  ori          t3, tp, -986
                  bgeu         a4, a5, 856f
                  c.xor        a2, s1
856:              sraw         s5, s2, t6
                  srl          gp, t1, s7
                  or           s3, t4, t4
                  subw         t3, a4, a4
                  c.bnez       a1, 864f
                  ori          t4, s0, 404
                  slli         a6, gp, 33
                  c.lui        a4, 28
864:              sll          a1, a3, t6
                  srli         a4, s5, 49
                  rem          s6, s7, ra
                  slli         s11, a4, 6
                  remu         s11, s7, s3
                  remuw        s8, s6, s1
                  remw         s9, tp, a0
                  div          t6, s4, s6
                  sltiu        s3, s7, -1783
                  sraiw        s7, sp, 6
                  c.mv         a4, s11
                  mulh         gp, a5, s9
                  addi         t0, a0, -1163
                  bltu         s0, s9, 889f
                  c.addiw      a7, 24
                  c.nop
                  c.srai       s0, 27
                  c.bnez       s0, 890f
                  mulhsu       tp, gp, a6
                  bltu         t3, ra, 899f
                  c.subw       a5, a3
                  divu         t3, a3, gp
                  lui          s7, 199955
                  remuw        s9, s6, s2
                  bne          gp, t0, 899f
889:              nop
890:              auipc        s8, 777263
                  divw         t3, tp, a5
                  c.addw       a2, a5
                  bltu         a1, t2, 898f
                  slliw        s2, s5, 3
                  bltu         a7, s7, 915f
                  remw         a0, tp, a2
                  nop
898:              divw         s6, a7, zero
899:              c.srli       s0, 15
                  auipc        a4, 879081
                  bgeu         a1, t3, 904f
                  srli         s6, s5, 45
                  addiw        s1, a6, -1828
904:              c.addi4spn   a2, sp, 464
                  srliw        a6, zero, 14
                  c.nop
                  addiw        ra, s2, -1757
                  lui          a4, 86109
                  addw         t0, tp, s9
                  subw         a7, gp, s11
                  and          s2, a4, a3
                  c.slli       s5, 5
                  slt          s8, sp, t0
                  remuw        s0, zero, s9
915:              c.srli       a4, 24
                  c.and        a0, a3
                  c.or         a0, a0
                  slt          t1, t5, s8
                  c.srai       a5, 30
                  mulhu        sp, t3, s9
                  remw         a1, t5, s10
                  ori          t3, a4, -1056
                  addw         t1, tp, s10
                  slt          ra, a1, a5
                  blt          a6, t0, 927f
                  srli         s6, a1, 52
927:              c.addi16sp   sp, 176
                  nop
                  bne          a3, a1, 935f
                  sltiu        s1, s0, 304
                  c.addi16sp   sp, -16
                  nop
                  slti         a5, t0, 1312
                  rem          sp, t5, a3
935:              divw         t4, s5, t3
                  mul          s4, s6, t6
                  bge          s5, ra, 947f
                  c.srai       s0, 7
                  c.lui        t6, 29
                  c.xor        a2, a3
                  c.addi4spn   a2, sp, 480
                  sub          s3, tp, tp
                  bgeu         s3, s7, 950f
                  slli         s0, gp, 33
                  xori         s1, t5, -383
                  lui          a5, 362050
947:              c.lui        s9, 14
                  remu         a5, sp, a6
                  bne          s6, s8, 956f
950:              srli         a0, a6, 55
                  xori         t0, s6, 1500
                  sltiu        t0, a3, 952
                  srli         t1, a1, 2
                  slt          s8, s7, s0
                  c.lui        s9, 25
956:              c.li         s1, 22
                  xor          t6, s7, sp
                  c.sub        a3, a0
                  mul          t4, a0, s1
                  c.mv         a3, t2
                  div          zero, a2, ra
                  remuw        s2, t0, t6
                  srliw        a0, s9, 3
                  rem          a6, tp, a7
                  sltiu        s0, s5, -201
                  remu         a6, s3, s5
                  ori          s1, s9, 1359
                  mulw         t0, s0, zero
                  c.addi4spn   a3, sp, 656
                  c.li         a3, 29
                  srlw         ra, s10, t4
                  sraiw        s0, tp, 21
                  sll          s9, zero, s2
                  srl          s3, sp, s4
                  sraiw        a2, s8, 27
                  beq          gp, a2, 980f
                  srlw         sp, s11, a6
                  blt          a7, a5, 994f
                  bge          tp, s0, 983f
980:              andi         t3, s6, -1977
                  c.and        a1, s0
                  bge          a4, a5, 994f
983:              xor          s3, a5, s10
                  addi         a3, ra, -793
                  c.beqz       s1, 998f
                  srlw         t6, s9, t4
                  c.add        t0, s6
                  srl          t4, s11, s10
                  slli         s5, s7, 14
                  addiw        s9, s10, 1482
                  xori         t3, t4, 1682
                  andi         t4, t1, 1582
                  divu         t1, a7, s4
994:              sltu         t3, gp, s6
                  c.srli       s1, 25
                  c.subw       a2, a2
                  sltu         s0, zero, t1
998:              slliw        tp, t2, 10
                  c.andi       s1, 27
                  c.addw       a4, a2
                  sllw         a3, a4, a1
                  c.add        tp, t4
                  c.beqz       a1, 1019f
                  sltu         a7, tp, a2
                  nop
                  subw         a5, a7, a3
                  c.xor        s1, s0
                  srlw         a1, t2, s7
                  c.add        a4, t0
                  c.addw       a5, a0
                  add          sp, s5, s0
                  remw         s9, a6, s1
                  or           tp, s9, a2
                  add          s8, a1, sp
                  srai         t3, s1, 15
                  srlw         t0, s3, a5
                  remw         t6, s4, s2
                  addiw        t1, a4, 81
1019:             sll          a0, a2, a2
                  srl          s8, a1, a5
                  xor          a5, a3, t1
                  srliw        gp, s3, 7
                  c.lui        a6, 30
                  remuw        tp, a2, a1
                  nop
                  mulhsu       s2, a0, t0
                  c.add        ra, s9
                  c.li         t4, -1
                  slli         s1, s3, 45
                  ori          a0, s6, -672
                  divuw        t3, s1, s2
                  divu         a0, t5, a3
                  sltiu        t4, t3, 487
                  srl          s6, t2, a4
                  srli         a4, a0, 9
                  slti         tp, ra, 360
                  c.andi       a4, -1
                  divu         a6, t1, s4
                  c.slli       s11, 8
                  addi         s5, s11, 43
                  slli         a5, t6, 17
                  sub          zero, t0, s8
                  sra          zero, a3, t1
                  c.sub        a3, a2
                  remu         t3, a7, zero
                  c.addi4spn   a0, sp, 448
                  c.srli       a0, 20
                  c.and        s0, a5
                  remuw        t3, s6, a1
                  slti         tp, s4, 1616
                  addi         s11, s9, -902
                  c.lui        s0, 4
                  auipc        s0, 558469
                  bge          s8, t4, 1072f
                  addw         t1, s1, s11
                  and          a2, s5, a3
                  bgeu         s4, sp, 1060f
                  c.addw       s1, a0
                  sllw         s7, a1, t0
1060:             lui          t6, 954081
                  sltu         a5, s9, a6
                  sltiu        s7, gp, -927
                  c.addi       s6, -1
                  c.addi16sp   sp, 208
                  c.bnez       a2, 1081f
                  sll          tp, t4, t4
                  mulw         t0, a7, s7
                  mulhu        s1, s8, a1
                  sll          a4, s7, s4
                  c.lui        a5, 4
                  c.andi       a0, -1
1072:             sub          gp, t2, t2
                  c.xor        a0, a2
                  c.sub        a4, a3
                  or           a0, s4, a6
                  divuw        a4, a7, a2
                  c.add        t3, t0
                  c.nop
                  nop
                  slliw        a6, sp, 17
1081:             srl          s3, gp, tp
                  nop
                  c.addi16sp   sp, 32
                  c.addi       sp, -1
                  or           sp, t2, a0
                  c.andi       s1, 13
                  sub          t4, a1, t2
                  or           s6, t3, t6
                  slliw        a1, a2, 12
                  c.sub        a1, s0
                  divu         s7, a1, s7
                  c.addiw      s9, -1
                  c.beqz       a2, 1097f
                  slt          t3, a7, a0
                  auipc        sp, 469880
                  sllw         s9, a0, t3
1097:             remw         t6, s6, s7
                  c.addi4spn   a2, sp, 288
                  c.lui        a6, 5
                  lui          a7, 366292
                  auipc        a7, 607490
                  c.nop
                  c.xor        a4, a0
                  c.addi4spn   a0, sp, 272
                  xori         a5, t0, -1176
                  slliw        a3, s0, 16
                  addw         ra, zero, a3
                  bltu         s11, s3, 1110f
                  divuw        ra, a4, t0
1110:             xor          a3, s9, s5
                  slli         tp, a3, 6
                  c.slli       a0, 22
                  sllw         t0, ra, s7
                  c.or         a3, a5
                  c.mv         a2, t5
                  sllw         gp, s0, t6
                  c.addi4spn   a1, sp, 576
                  divu         a3, a6, s6
                  srai         t4, s5, 28
                  c.addw       a5, a0
                  divu         ra, t5, t6
                  c.beqz       s0, 1123f
1123:             c.bnez       a0, 1135f
                  c.or         a2, a3
                  and          tp, t0, t1
                  srli         s8, s1, 14
                  div          a3, s11, t4
                  or           ra, t1, s2
                  mulhu        s5, a1, zero
                  xor          s9, s8, s11
                  srli         t6, s4, 53
                  mulh         s7, s0, a5
                  bge          a4, s3, 1145f
                  srl          sp, a0, s0
1135:             addi         a3, s7, -1424
                  c.lui        a1, 25
                  addiw        s3, tp, 373
                  srl          t6, s8, t5
                  c.addiw      s7, -1
                  c.or         a0, s1
                  mul          s9, t6, tp
                  remu         gp, a7, a4
                  bne          a1, t5, 1160f
                  sllw         sp, a1, a1
1145:             slt          sp, t3, zero
                  c.srli       a4, 10
                  sraiw        sp, s2, 22
                  divw         s4, a0, t6
                  c.addi4spn   a5, sp, 528
                  c.addiw      gp, 10
                  sltiu        t1, t2, 1231
                  c.beqz       a0, 1172f
                  c.nop
                  andi         t6, s9, -1187
                  nop
                  sll          a5, a2, a7
                  c.or         a1, a5
                  c.addw       a5, a3
                  c.andi       s0, -1
1160:             c.srli       a5, 13
                  or           a1, a7, t0
                  xor          s3, t1, a1
                  mulhsu       a7, a6, s4
                  addi         t0, t1, 1736
                  slti         s2, t0, -837
                  srl          s9, s2, s4
                  bltu         t5, s4, 1172f
                  bgeu         zero, t1, 1174f
                  sraiw        a2, s5, 24
                  sltiu        t6, s1, 1257
                  srlw         s6, s5, a1
1172:             c.subw       a1, a3
                  remw         s6, s10, tp
1174:             bge          s0, t1, 1185f
                  srliw        t3, gp, 6
                  c.addw       s1, a4
                  c.addi       a3, -1
                  blt          s1, s4, 1187f
                  slliw        s5, s2, 27
                  srli         a0, t5, 3
                  slli         s5, t5, 4
                  mulw         t4, s1, zero
                  addiw        zero, ra, -1142
                  blt          s8, gp, 1199f
1185:             c.beqz       a1, 1187f
                  slti         a2, t1, 1873
1187:             mulhsu       a4, a7, sp
                  divu         t0, s3, t3
                  ori          a2, s5, -1460
                  c.xor        a5, a0
                  mulh         s7, gp, tp
                  c.addiw      sp, -1
                  c.addiw      a6, -1
                  and          a2, s10, s4
                  auipc        t6, 177909
                  c.lui        a7, 15
                  andi         s5, a0, -333
                  mulw         sp, s1, a1
1199:             blt          sp, s2, 1201f
                  c.addi4spn   s0, sp, 992
1201:             c.li         t4, -1
                  ori          s9, s6, 1773
                  beq          s1, sp, 1208f
                  c.lui        t1, 29
                  srliw        gp, t3, 5
                  sltu         t4, a2, zero
                  xori         a6, t6, 118
1208:             remw         s9, s5, s2
                  c.srai       s1, 4
                  addi         s7, s10, 868
                  xori         s6, a1, -1723
                  c.nop
                  c.srai       s1, 13
                  sll          tp, s11, t3
                  add          a3, s1, t3
                  slliw        t6, s0, 9
                  srl          a1, a3, a2
                  sltu         t3, t2, s6
                  remu         s11, ra, a1
                  sraw         s11, a5, ra
                  xor          s6, t2, sp
                  divw         s11, s10, s3
                  mulhsu       a3, tp, a2
                  c.slli       a3, 14
                  nop
                  slliw        s8, a3, 25
                  subw         a1, s2, t0
                  lui          s3, 234146
                  sltiu        s0, a4, -1388
                  srai         t4, s5, 1
                  c.addi4spn   s1, sp, 32
                  c.slli       a7, 16
                  xori         sp, t4, 948
                  beq          t4, a5, 1239f
                  mulh         ra, a1, s7
                  c.subw       s1, a5
                  div          a4, a2, sp
                  and          tp, ra, a4
1239:             slt          t1, zero, zero
                  c.sub        a0, a2
                  addw         s7, a0, a7
                  add          a5, s4, s10
                  c.subw       a0, s0
                  c.add        gp, a0
                  c.bnez       a3, 1258f
                  sra          sp, tp, s6
                  c.add        t1, a0
                  slti         a2, s11, 1290
                  c.sub        a3, a1
                  slti         a3, ra, 315
                  sll          s9, a3, t6
                  and          a1, a5, s11
                  c.andi       a4, 4
                  remu         ra, s4, zero
                  bgeu         t0, s7, 1262f
                  remw         a7, t1, s3
                  sra          s2, s9, s9
1258:             mulhu        gp, sp, s0
                  mul          s6, sp, t2
                  c.srai       a5, 4
                  sraiw        t3, s6, 12
1262:             c.lui        s0, 25
                  slti         s5, t0, -2033
                  rem          sp, s0, t5
                  remw         s6, t5, a7
                  andi         s4, s11, 840
                  c.add        s8, s1
                  xori         s0, a7, -407
                  c.andi       a1, 17
                  c.lui        a5, 3
                  slliw        s2, t6, 18
                  mulhu        a2, ra, tp
                  sllw         s4, t4, a1
                  or           s1, t0, s0
                  c.beqz       a3, 1291f
                  remu         t6, s11, a2
                  subw         s9, a1, s10
                  sltu         s6, s5, sp
                  c.srli       a5, 31
                  remuw        s1, a7, gp
                  la           sp, region_0+991 #start riscv_hazard_instr_stream_5
                  c.add        tp, a6
                  and          s0, s3, s0
                  lhu          s7, -123(sp)
                  slliw        s3, a1, 30
                  lb           s3, -792(sp)
                  lbu          s0, -582(sp)
                  slti         tp, tp, -1674
                  sw           s7, -319(sp)
                  xor          tp, s7, s7
                  srli         s7, a6, 27
                  c.addiw      s7, 15
                  c.or         s0, a1
                  srai         s7, s0, 24
                  c.addi       a1, 21
                  mulw         a6, tp, a1
                  c.xor        a1, a1
                  sra          s3, tp, s0
                  lb           tp, 758(sp)
                  c.mv         s7, s0
                  subw         s7, s0, s7
                  addi         s3, a6, 56
                  lhu          a6, 323(sp)
                  c.xor        a1, a1
                  div          s3, s7, s7
                  srliw        a1, tp, 26
                  lb           s3, 632(sp)
                  lbu          a6, -380(sp)
                  lhu          tp, 881(sp)
                  sub          s0, s0, s0
                  lh           s7, 307(sp)
                  lbu          a1, 259(sp)
                  sb           tp, -268(sp)
                  srlw         s0, s0, s0
                  c.addw       a1, s0
                  c.slli       s7, 15
                  lwu          a1, -751(sp)
                  lbu          tp, 988(sp)
                  lb           a6, -504(sp)
                  sb           s3, 838(sp)
                  sb           a1, -570(sp)
                  lb           a1, -231(sp)
                  xori         s3, s0, 36
                  remuw        a1, tp, s0
                  sb           s7, 262(sp)
                  lbu          s0, 667(sp)
                  c.nop
                  sb           tp, 408(sp)
                  sltiu        a1, s0, 829
                  sraw         tp, s0, a6
                  sltiu        s0, s3, 406
                  sh           s7, -1(sp)
                  lb           a1, -313(sp)
                  lb           s3, 794(sp)
                  slli         a6, a1, 15
                  sb           a1, 262(sp)
                  sb           s3, -550(sp)
                  lbu          tp, 136(sp)
                  lb           s3, 68(sp) #end riscv_hazard_instr_stream_5
                  auipc        s5, 69257
                  bne          s10, t4, 1299f
                  srl          s7, t4, a1
                  c.or         a2, a0
                  sra          a2, t6, s9
                  slti         s1, s0, -31
                  mulw         s1, ra, s5
                  bltu         s3, s0, 1290f
                  srlw         s4, t6, s11
1290:             c.add        a5, s1
1291:             c.or         s0, a5
                  bne          ra, s1, 1304f
                  srliw        t1, t3, 4
                  c.addi16sp   sp, -16
                  c.slli       a2, 13
                  slliw        zero, t3, 31
                  c.slli       a5, 13
                  c.addi4spn   a1, sp, 848
1299:             add          s3, s10, s2
                  c.lui        a7, 28
                  srlw         a3, s0, t1
                  srl          s3, a6, tp
                  and          a4, a6, t0
1304:             slti         s2, tp, -1697
                  addiw        s7, a4, 760
                  c.slli       tp, 6
                  srai         s6, tp, 22
                  srai         a5, t2, 59
                  sll          t3, gp, ra
                  auipc        a5, 410122
                  divuw        a0, a0, a3
                  bne          t6, t1, 1313f
1313:             c.andi       a5, -1
                  divu         t3, a4, s4
                  c.nop
                  sltu         a5, a5, a6
                  sub          t0, s3, t6
                  addiw        s6, a6, -948
                  bgeu         t3, a6, 1328f
                  addi         tp, t0, 1734
                  srli         t6, s11, 0
                  nop
                  sltiu        s5, a1, 1171
                  c.nop
                  srlw         a4, ra, s5
                  c.bnez       a0, 1346f
                  c.srai       s1, 28
1328:             bltu         s4, t3, 1332f
                  bge          s5, s4, 1331f
                  srli         s7, a5, 56
1331:             c.sub        a4, a2
1332:             div          a0, s9, ra
                  nop
                  c.add        a4, s4
                  sll          zero, s11, a3
                  bge          a1, t2, 1351f
                  divw         s0, s2, s9
                  lui          t0, 568616
                  addw         s4, a5, sp
                  sraiw        t1, s8, 0
                  c.lui        t4, 11
                  c.slli       t3, 5
                  andi         a2, a3, -572
                  nop
                  slt          s9, t1, a2
1346:             andi         t4, s0, -678
                  sltu         s0, gp, s7
                  mulhu        a6, sp, gp
                  c.and        a4, s0
                  bge          t4, s3, 1361f
1351:             sllw         a7, a2, s7
                  sub          zero, t4, a0
                  mulw         a7, a3, s2
                  c.slli       gp, 2
                  srli         a2, a5, 54
                  or           s4, a7, a7
                  slli         t0, tp, 7
                  srai         sp, a1, 0
                  c.srli       a4, 20
                  c.li         a0, 13
1361:             sltiu        t4, ra, -1542
                  lui          s2, 902149
                  nop
                  sub          zero, s9, t0
                  remu         a7, a0, t3
                  andi         s6, a7, 1700
                  add          s7, s6, tp
                  sltiu        t3, s11, 1402
                  bltu         a7, s4, 1373f
                  remuw        s3, s0, t4
                  remw         s4, t5, a5
                  rem          a2, t5, a5
1373:             sltiu        s5, s8, 255
                  sraiw        s5, a3, 21
                  auipc        a6, 567772
                  andi         t6, s2, -290
                  addiw        zero, s6, -2036
                  addiw        ra, a2, -1137
                  divw         s1, a6, t6
                  lui          zero, 676995
                  remuw        t4, a5, t3
                  addi         tp, a6, -1562
                  and          s6, t5, t5
                  xor          s6, a6, s5
                  slt          a4, gp, a6
                  mulw         t6, a3, sp
                  srli         t0, s10, 35
                  c.addw       a4, a1
                  bne          s6, t4, 1395f
                  and          t4, s6, a0
                  rem          a3, s10, gp
                  c.or         s0, a0
                  addw         a5, zero, s10
                  xor          s5, t1, t6
1395:             auipc        t1, 149583
                  mulhu        s1, t4, s10
                  c.beqz       a4, 1404f
                  sll          tp, ra, s10
                  remw         a2, ra, a1
                  mulhsu       t0, s4, t1
                  divu         s3, tp, s1
                  c.mv         a5, s10
                  c.addw       a4, a4
1404:             c.andi       a2, 13
                  mulw         sp, s1, s1
                  srli         s0, sp, 53
                  sltiu        t6, gp, -202
                  remuw        a6, a7, a3
                  sub          s11, s1, t4
                  auipc        t4, 321455
                  mulhsu       a2, t5, a0
                  mul          t1, t5, t4
                  addw         a7, gp, s2
                  remw         s8, zero, a7
                  c.slli       gp, 3
                  c.mv         t4, t5
                  bge          a3, s6, 1429f
                  remu         ra, t4, a1
                  bgeu         ra, a1, 1431f
                  sllw         zero, s3, s3
                  c.srai       a2, 11
                  xori         s4, ra, -1715
                  addw         s5, t4, a5
                  bgeu         a0, a4, 1430f
                  bltu         s11, t2, 1445f
                  or           s7, sp, s6
                  slli         s7, ra, 2
                  andi         a0, ra, -248
1429:             subw         s5, a3, a2
1430:             rem          sp, t4, ra
1431:             slti         tp, a6, -838
                  c.subw       a4, a1
                  c.xor        a5, a2
                  rem          a0, zero, t3
                  beq          a1, t4, 1453f
                  sltiu        sp, sp, 1477
                  slt          s0, a6, t4
                  xori         a0, sp, 1576
                  c.and        a0, s0
                  addiw        s5, t6, -171
                  lui          s1, 429923
                  slti         s5, s10, 1704
                  bne          a4, t2, 1446f
                  addw         t4, a6, a4
1445:             sraw         a3, s4, s1
1446:             slli         a3, a1, 40
                  mulh         t4, s10, t1
                  c.sub        a4, a0
                  c.lui        t0, 9
                  c.bnez       a0, 1454f
                  c.addw       a4, a3
                  rem          t4, a4, a0
1453:             mulw         s6, s2, t6
1454:             sraw         s6, s7, ra
                  c.andi       a2, -1
                  addiw        t4, a7, 166
                  divuw        s8, ra, s10
                  div          s3, zero, a2
                  c.slli       ra, 29
                  div          a4, a5, s2
                  sra          t0, a5, t6
                  addiw        t0, s0, 1271
                  xori         a7, s2, 924
                  and          a5, sp, a7
                  srl          t1, a3, sp
                  c.subw       a0, a3
                  ori          ra, t1, 593
                  slliw        t4, a4, 13
                  beq          a3, a3, 1485f
                  and          s7, s4, t3
                  add          a2, s1, s0
                  c.addi4spn   a1, sp, 976
                  sltiu        a0, s2, 1899
                  bgeu         a5, s9, 1490f
                  bge          t4, a2, 1485f
                  sub          s9, s8, a2
                  ori          t6, sp, -9
                  beq          s5, a4, 1481f
                  remuw        t0, s6, tp
                  sltiu        s1, t4, 1071
1481:             beq          a4, t2, 1494f
                  srli         s1, gp, 23
                  add          t6, t3, t4
                  c.lui        a0, 13
1485:             sltu         s5, t3, s4
                  c.nop
                  c.addw       a5, a1
                  nop
                  remu         s3, s1, t1
1490:             sra          tp, gp, t2
                  slli         sp, a3, 58
                  c.xor        a4, a3
                  xor          a4, a0, s3
1494:             mulhu        s4, t3, a4
                  srliw        a3, sp, 24
                  bne          t4, s10, 1502f
                  sltu         a3, t3, a5
                  c.addw       a3, a1
                  remuw        t1, s3, a4
                  andi         s0, a1, -937
                  c.addw       a5, a2
1502:             bltu         s10, t2, 1518f
                  c.add        tp, a4
                  bgeu         zero, s0, 1511f
                  c.sub        a5, a1
                  c.xor        a4, s0
                  lui          s1, 776868
                  c.mv         s11, a7
                  c.addi4spn   a0, sp, 864
                  c.addi       s6, 12
1511:             c.lui        s7, 20
                  divw         s8, t0, s6
                  andi         t1, t0, -469
                  srli         s5, t4, 61
                  c.li         s1, 16
                  addi         a7, s11, -713
                  c.slli       t0, 21
1518:             c.beqz       a4, 1525f
                  mulw         s4, t2, a3
                  c.and        a2, s1
                  bne          s9, a3, 1541f
                  sllw         s9, a5, t3
                  srli         sp, s8, 52
                  bltu         s1, s11, 1527f
1525:             sraw         zero, s7, t4
                  lui          s4, 106302
1527:             c.andi       a0, -1
                  c.addi       gp, 9
                  c.beqz       s0, 1532f
                  c.subw       a4, a2
                  divu         s0, s2, s2
1532:             divu         a5, s11, tp
                  beq          ra, s1, 1545f
                  slti         s7, a2, -1593
                  c.lui        s5, 16
                  bne          a6, gp, 1537f
1537:             srli         t1, s5, 57
                  c.srai       a3, 3
                  auipc        a5, 44368
                  add          t6, gp, a5
1541:             srai         a6, a6, 38
                  slt          tp, t5, a3
                  srliw        s9, t2, 18
                  c.addw       s1, a0
1545:             mulh         s11, s1, t4
                  c.sub        a0, a5
                  divuw        s3, a7, s2
                  c.bnez       s1, 1564f
                  xori         a4, s10, 1096
                  srli         s11, s7, 15
                  srai         a4, s0, 59
                  c.addw       a1, a4
                  sltiu        s0, a4, -1793
                  auipc        s3, 57002
                  mulhsu       a1, ra, a4
                  slliw        s9, sp, 9
                  slt          sp, s0, gp
                  sllw         a6, a0, a7
                  slti         s11, a2, -587
                  mulhu        a5, s3, sp
                  auipc        s6, 378464
                  remu         s4, s6, s10
                  andi         a2, s0, 1840
1564:             c.xor        a3, s0
                  xor          a3, ra, s1
                  srli         t0, s7, 49
                  remw         t1, zero, s8
                  sllw         s5, tp, t6
                  blt          s9, s5, 1584f
                  c.add        tp, t5
                  sltu         a0, a4, s1
                  srli         a3, s0, 10
                  c.bnez       s0, 1591f
                  slt          s9, sp, s0
                  sraiw        s8, t4, 25
                  xori         ra, s4, -584
                  lui          t3, 424913
                  remuw        gp, t4, s2
                  and          a4, sp, s11
                  subw         s8, s8, t3
                  mulhsu       s5, s10, a7
                  sra          s9, s7, t0
                  remu         s6, a2, t4
1584:             add          s9, s10, t6
                  slti         a6, s0, 336
                  sll          a2, s6, s4
                  sltu         s7, t1, a7
                  auipc        a3, 777632
                  c.slli       t6, 6
                  sraw         tp, t6, gp
                  srai         s8, s3, 45
sub_2_j4:         jal          s4, sub_4 #jump sub_2 -> sub_4
                  bgeu         a1, t4, 1587f
                  c.andi       s0, 0
1587:             divw         s0, s0, t0
                  divu         s5, ra, gp
                  srli         s1, s1, 53
                  c.bnez       a2, 1596f
1591:             c.addi4spn   a4, sp, 64
                  subw         a3, t2, a3
                  remu         a7, t2, sp
                  addw         a4, sp, t5
                  mul          a2, s8, t4
1596:             c.addi4spn   a3, sp, 224
                  c.addiw      a6, -1
                  nop
                  remu         s4, t4, s5
                  sll          t1, t0, t3
                  c.li         t6, -1
                  sll          sp, zero, s0
                  c.subw       s0, a0
                  subw         t6, t4, t0
                  mulhu        a7, tp, t0
                  c.add        t1, gp
                  mulhu        a1, t2, s4
                  nop
                  sltu         s11, t4, s7
                  c.bnez       a1, 1630f
                  c.subw       a5, a3
                  c.sub        s0, a4
                  remw         a3, a0, a2
                  remuw        ra, a5, t6
                  c.addiw      s1, -1
                  divuw        a0, s3, s6
                  andi         a4, tp, 316
                  sll          s6, s11, a5
                  c.srli       s1, 3
                  srl          a2, zero, t3
                  divw         t1, s11, s3
                  c.mv         a4, a6
                  divu         t0, s4, a3
                  lui          t4, 339864
                  srli         s7, gp, 63
                  remu         t4, t2, s1
                  c.srli       a2, 3
                  c.addi4spn   s1, sp, 528
                  srai         ra, s2, 24
1630:             sltu         a3, s4, t0
                  bne          ra, t3, 1635f
                  srl          s1, zero, ra
                  mul          a4, t3, s3
                  blt          t3, a2, 1646f
1635:             c.sub        a1, a2
                  divuw        s7, s7, a4
                  remu         t4, s10, a5
                  addw         s8, gp, s9
                  srai         s6, a1, 39
                  blt          s4, a0, 1644f
                  srli         s11, s5, 5
                  slt          s7, ra, sp
                  divu         s11, a0, s0
1644:             c.addi       s0, -1
                  divu         a3, a1, s4
1646:             c.subw       a0, a5
                  sra          a4, s7, t0
                  bltu         t6, a3, 1660f
                  sltu         gp, t1, a5
                  c.sub        s0, s0
                  c.andi       a1, 22
                  xor          a2, a2, sp
                  add          a7, s1, t4
                  c.beqz       a1, 1656f
                  xori         t4, s1, 955
1656:             add          s9, a6, a1
                  bge          a1, t4, 1673f
                  c.addiw      s5, 2
                  beq          zero, a5, 1661f
1660:             or           a2, t0, s9
1661:             div          a6, sp, t0
                  sraiw        s9, gp, 29
                  bgeu         ra, s7, 1680f
                  c.addi       s3, -1
                  xor          a2, t6, a0
                  c.xor        a1, a0
                  c.li         s7, 26
                  c.addi4spn   a2, sp, 160
                  addiw        s8, s6, 39
                  c.li         s6, -1
                  c.add        t1, s4
                  xori         a1, a6, -1904
1673:             or           s8, t0, t0
                  srli         a5, s0, 37
                  sltiu        s1, t5, 1654
                  or           s2, s11, ra
                  sllw         zero, s2, t3
                  nop
                  divu         sp, t6, s1
1680:             add          ra, s6, ra
                  sraiw        s3, s2, 9
                  xori         a2, a3, -654
                  xori         sp, a0, -1661
                  blt          ra, s9, 1689f
                  auipc        a3, 201370
                  bge          s1, s4, 1696f
                  addw         t4, t6, sp
                  div          a4, t0, s4
1689:             mulh         s1, a5, s11
                  andi         tp, sp, -596
                  mulhsu       a4, s1, t0
                  c.or         a0, a5
                  ori          t4, s6, 430
                  c.mv         ra, t5
                  c.addi       tp, 26
1696:             div          s11, a5, a0
                  sraiw        a0, s3, 17
                  xori         t0, gp, 416
                  bltu         a4, s6, 1708f
                  divu         a3, sp, t4
                  divu         s0, s6, a0
                  c.srli       a1, 10
                  sraiw        t6, sp, 28
                  ori          s0, t0, -1622
                  beq          ra, s11, 1716f
                  ori          s2, t4, 1498
                  xori         a7, sp, -290
1708:             mulw         s0, sp, s0
                  sub          a7, s6, t0
                  divw         a6, a4, s11
                  c.addi       s11, -1
                  add          t0, s3, a3
                  srl          s5, gp, t6
                  remu         ra, a7, t6
                  beq          a1, t0, 1719f
1716:             div          sp, sp, s5
                  srl          a3, t3, s8
                  c.lui        s6, 1
1719:             lui          s8, 569206
                  addw         tp, a2, tp
                  addiw        a7, s10, -85
                  c.addi4spn   a5, sp, 528
                  lui          t0, 163999
                  remw         ra, s3, s4
                  c.addi16sp   sp, -16
                  lui          t6, 1025585
                  c.subw       a3, a1
                  c.add        a0, s4
                  c.or         a2, a2
                  srai         a5, s2, 29
                  c.add        t1, t1
                  srai         s7, s11, 45
                  srai         s0, s2, 56
                  mulhsu       a1, a7, a3
                  slliw        gp, a5, 3
                  c.or         a1, a3
                  slli         s0, t6, 35
                  c.nop
                  mulhsu       s8, t2, a2
                  div          s7, s5, s10
                  remu         a7, s2, s10
                  sraw         t1, a4, s6
                  c.srai       a2, 1
                  sltiu        t0, gp, -1392
                  c.addi16sp   sp, 32
                  mulh         t1, s7, t6
                  c.addi4spn   a0, sp, 816
                  add          a3, a7, t3
                  subw         tp, a5, zero
                  and          s0, a0, s6
                  c.or         a4, a1
                  srli         t3, t2, 4
                  slliw        ra, s1, 21
                  blt          t2, zero, 1759f
                  c.mv         s7, a7
                  srli         sp, t6, 14
                  c.nop
                  srl          s5, s1, a1
1759:             sllw         s8, ra, tp
                  c.beqz       s1, 1771f
                  sra          s5, sp, tp
                  sraw         s4, t1, a3
                  c.xor        s1, a2
                  and          a6, gp, a2
                  slliw        a7, t5, 0
                  c.mv         s8, s5
                  srai         a5, s5, 47
                  or           a6, s3, s1
                  srlw         a0, zero, sp
                  sub          s6, tp, s9
1771:             divw         s6, t1, s3
                  sltu         ra, s6, s4
                  c.srai       a5, 15
                  slli         a0, a2, 9
                  sltu         t4, s0, s11
                  srai         ra, s6, 2
                  beq          s9, a7, 1779f
                  subw         s5, s8, s7
1779:             divw         a7, s5, s11
                  c.sub        s0, a4
                  slli         a4, t4, 35
                  c.add        s0, s2
                  bne          sp, t5, 1798f
                  bgeu         s0, s0, 1785f
1785:             c.xor        a4, a4
                  xor          t3, a3, a5
                  ori          t0, a1, -550
                  c.and        a5, a4
                  rem          ra, s10, s6
                  bge          t0, t4, 1807f
                  subw         a6, s11, t6
                  sltu         a1, sp, s8
                  c.slli       s1, 25
                  srai         s4, t4, 46
                  mulhsu       a2, t4, a3
                  c.subw       s0, a2
                  c.andi       a0, 17
1798:             c.addw       a1, a3
                  sub          s8, a2, t1
                  c.slli       ra, 24
                  slli         s1, t5, 15
                  remuw        a4, s2, t3
                  c.li         s7, -1
                  mulw         a2, a5, t3
                  blt          tp, s7, 1818f
                  beq          s7, t1, 1822f
1807:             divu         t1, s7, a4
                  sll          a3, s5, zero
                  srli         a2, t4, 35
                  and          t3, s8, s4
                  c.addiw      a2, 9
                  remu         s1, s10, s5
                  mulhu        tp, s10, a6
                  slli         t1, a5, 3
                  srl          zero, a6, s6
                  rem          s0, zero, a4
                  srli         a2, t2, 46
1818:             c.addi4spn   a1, sp, 416
                  sltiu        tp, t4, 1567
                  c.add        a6, sp
                  c.and        a2, a1
1822:             divw         t4, t2, zero
                  add          s0, s5, s4
                  c.xor        a5, a0
                  c.li         a0, 21
                  slliw        a5, s11, 2
                  c.add        a6, a3
                  lui          a0, 59399
                  c.bnez       s1, 1838f
                  srai         a5, a3, 47
                  slti         s11, a7, 1136
                  mulhu        s8, s0, sp
                  c.xor        a0, a3
                  srliw        a0, a1, 13
                  c.beqz       s1, 1855f
                  slti         s5, s10, 1172
                  subw         s2, a6, s8
1838:             c.addi       s1, 30
                  c.subw       a2, a5
                  sltiu        a7, s0, 67
                  c.bnez       a4, 1847f
                  c.subw       a4, s1
                  c.srli       a1, 13
                  c.srli       a3, 1
                  add          tp, a7, a3
                  c.addi4spn   a3, sp, 32
1847:             or           t6, s7, a4
                  auipc        s3, 657064
                  c.addi       gp, 28
                  c.li         t3, 23
                  srlw         a6, s1, sp
                  sltiu        s3, s4, -552
                  remuw        s0, t4, s2
                  slliw        s8, ra, 23
1855:             lui          a0, 17528
                  or           a0, sp, t2
                  c.subw       a4, a4
                  sraiw        s4, t3, 1
                  bgeu         gp, a4, 1869f
                  c.subw       a3, s1
                  divw         s0, a7, t4
                  c.bnez       a3, 1865f
                  bne          s9, t3, 1867f
                  subw         t4, s4, a6
1865:             sub          s4, s6, s7
                  mulhsu       a5, a4, zero
1867:             c.or         a0, s0
                  bge          a0, s11, 1873f
1869:             c.li         sp, -1
                  divu         s4, t6, s9
                  add          s4, a6, t4
                  c.xor        a3, a0
1873:             c.beqz       a1, 1880f
                  c.addi16sp   sp, 416
                  subw         a6, s3, a1
                  ori          a1, a6, -337
                  div          s0, s2, s4
                  c.andi       a3, 3
                  bgeu         s3, s7, 1886f
1880:             sra          s5, a2, s10
                  remu         s2, zero, t3
                  lui          a7, 599036
                  divw         s5, s10, zero
                  xor          s5, s2, s3
                  c.subw       a1, a1
1886:             sltiu        a1, s6, -1396
                  xori         s9, t4, -1425
                  subw         s1, s9, t6
                  c.beqz       s1, 1893f
                  c.add        s4, a7
                  srlw         t1, s5, s10
                  div          s8, a1, s9
1893:             c.nop
                  remuw        s3, s8, a3
                  c.subw       a1, a2
                  sraiw        t4, t4, 28
                  divw         a5, t3, t5
                  c.lui        a3, 15
                  beq          a0, s6, 1919f
                  sraw         t6, s0, s10
                  c.bnez       a2, 1906f
                  beq          a4, zero, 1905f
                  bge          s9, s6, 1905f
                  add          gp, s3, zero
1905:             sltu         sp, t0, s8
1906:             div          a0, s0, a1
                  c.addi       t6, -1
                  sra          a3, t5, s11
                  auipc        s6, 766809
                  remu         s2, s6, s3
                  addiw        s9, t3, 911
                  remu         t6, t3, zero
                  slt          s8, a1, s4
                  c.or         a3, a2
                  sltiu        gp, sp, 861
                  bltu         t6, s11, 1920f
                  bne          a3, a7, 1919f
                  add          a0, a5, s1
1919:             c.andi       s0, -1
1920:             bltu         a0, s9, 1936f
                  c.srai       a1, 10
                  divu         s4, s2, gp
                  lui          zero, 835483
                  c.nop
                  slti         s5, a3, 1680
                  sltiu        tp, s1, -680
                  c.addi4spn   a1, sp, 624
                  c.nop
                  bltu         ra, a0, 1941f
                  c.li         s3, 4
                  c.lui        s9, 12
                  c.beqz       s0, 1944f
                  remuw        s7, a1, a3
                  blt          s2, a4, 1950f
                  c.li         ra, 13
1936:             c.add        s7, s3
                  c.lui        a1, 2
                  sub          s9, a6, gp
                  c.and        s1, s1
                  c.srli       a1, 3
1941:             addi         a2, t6, 1585
                  lui          s8, 980472
                  c.srai       a5, 21
1944:             addw         t4, t6, s2
                  mulw         zero, a0, ra
                  srlw         gp, s3, s0
                  c.addi4spn   a3, sp, 816
                  c.andi       a3, 15
                  mulhu        s7, t1, a0
1950:             xor          t4, s7, s11
                  c.andi       a4, -1
                  mulh         t6, t2, a4
                  c.addi4spn   a3, sp, 128
                  remuw        t6, s9, t2
                  and          a7, s2, s7
                  c.xor        s0, a2
                  divw         t0, gp, tp
                  sub          t6, s11, s4
                  addw         s0, s9, t1
                  or           a5, a0, s5
                  remu         t1, t1, s5
                  c.li         a0, -1
                  and          a3, t5, a5
                  c.or         a2, a3
                  sra          a4, tp, s11
                  rem          t3, s7, s6
                  slli         s4, s1, 39
                  addi         t0, a2, 684
                  bgeu         s11, s1, 1975f
                  c.beqz       a4, 1988f
                  sraw         a4, ra, s0
                  c.addi       s5, -1
                  c.beqz       a3, 1985f
                  c.slli       t0, 31
1975:             xor          zero, sp, a5
                  sraw         ra, s10, a1
                  c.sub        s0, a1
                  blt          a2, sp, 1981f
                  sraw         tp, t1, a6
                  div          s9, gp, a3
1981:             c.slli       t3, 10
                  sraiw        s2, s1, 17
                  c.slli       s5, 20
                  c.xor        a1, a2
1985:             sllw         a2, s1, t0
                  srliw        s6, s11, 18
                  or           t0, ra, s7
1988:             c.addi       t1, -1
                  andi         s6, t6, -536
                  nop
                  c.and        a4, a4
                  slli         a6, s7, 57
                  c.lui        s2, 20
                  c.srli       a2, 9
                  mulh         gp, a7, t6
                  divuw        a6, s1, sp
                  srai         s6, gp, 52
                  srliw        sp, s2, 0
                  c.and        a5, a2
                  sllw         a4, gp, ra
                  c.or         a2, a4
                  c.beqz       a3, 2014f
                  divuw        gp, a4, t3
                  andi         t4, s10, 1477
                  xor          a6, t3, t2
                  c.xor        s0, a1
                  c.add        a7, ra
                  bne          s0, t1, 2010f
                  sub          a6, t0, t3
2010:             sllw         a3, a0, s8
                  beq          s11, s10, 2013f
                  remuw        sp, tp, s3
2013:             c.mv         t1, s7
2014:             add          s3, s4, s1
                  or           a4, s3, t6
                  slt          t0, a7, a5
                  addw         a0, a1, gp
                  ori          a4, s1, -528
                  c.addiw      a0, 7
                  xori         ra, a2, 991
                  slti         ra, t0, 134
                  nop
                  sraiw        s1, gp, 9
                  c.nop
                  mulh         a6, a0, s1
                  c.addi4spn   a2, sp, 96
                  c.or         a0, a5
                  c.srai       a1, 24
                  and          s11, s10, t0
                  xor          s11, s7, s3
                  sraw         sp, t0, t0
                  nop
                  mulhu        s7, t3, a3
                  bne          a0, a3, 2050f
                  div          a3, gp, s11
                  ori          t4, t6, 1168
                  c.add        s8, t5
                  mulhu        zero, a1, a4
                  c.or         s1, s0
                  c.lui        s2, 18
                  slliw        t1, a3, 23
                  bgeu         t5, a3, 2047f
                  c.srli       a1, 14
                  c.xor        a4, a3
                  remw         s9, a6, s5
                  add          a1, s3, s11
2047:             srl          s6, s4, t0
                  bltu         s0, t4, 2052f
                  addiw        zero, a5, -889
2050:             c.bnez       a0, 2057f
                  remu         s4, t5, s4
2052:             divw         t4, a2, t4
                  bne          zero, a1, 2060f
                  auipc        s9, 913426
                  c.subw       a4, a4
                  divu         s4, t0, t1
2057:             lui          a4, 890141
                  xori         s2, a1, -1558
                  auipc        a6, 883193
2060:             remuw        zero, s5, a3
                  c.sub        a2, a1
                  srl          s9, s1, s4
                  sraiw        a6, s3, 2
                  c.xor        s1, a3
                  c.addiw      s11, 18
                  srai         tp, s5, 47
                  mulhu        t4, s11, t5
                  c.slli       a3, 3
                  beq          sp, tp, 2073f
                  sub          sp, gp, s2
                  c.andi       s1, 26
                  andi         s0, s11, -481
2073:             or           a5, s8, gp
                  remuw        ra, ra, a0
                  c.mv         s8, t0
                  div          s6, a4, s7
                  srliw        a3, gp, 7
                  c.addw       a5, a0
                  slli         s9, s1, 57
                  addiw        a4, s2, 1986
                  c.lui        a1, 24
                  c.li         s11, 17
                  rem          zero, t0, s6
                  bge          s2, t3, 2087f
                  c.srai       a1, 12
                  srl          s0, s10, s11
2087:             ori          a1, a7, 274
                  sraiw        t0, s9, 12
                  c.sub        a4, a1
                  divuw        zero, zero, a3
                  c.addw       s0, a4
                  c.xor        s0, a3
                  mulhu        t0, t0, t4
                  srliw        s0, t6, 8
                  ori          sp, gp, -22
                  c.srli       s1, 1
                  c.or         s0, a1
                  divuw        a6, a0, s4
                  c.addw       a2, a1
                  sll          tp, s10, s9
                  c.sub        a5, s1
                  rem          zero, s3, s4
                  add          s5, a7, a0
                  c.srli       a2, 1
                  xori         a0, s3, -955
                  c.subw       a3, a0
                  mulhsu       s11, s1, s4
                  c.addiw      a2, -1
                  c.srai       a1, 24
                  sltiu        a1, tp, -408
                  rem          t1, ra, s5
                  slliw        a4, t6, 19
                  bgeu         s7, gp, 2122f
                  rem          a3, s5, a7
                  mul          a0, a3, s4
                  xor          sp, t6, s11
                  ori          t6, s4, -307
                  c.beqz       s0, 2129f
                  mulhu        zero, zero, s6
                  c.add        t3, s3
                  c.li         s8, 15
2122:             slti         a7, sp, 5
                  lui          s2, 856690
                  c.addi4spn   s1, sp, 368
                  slti         s11, s4, 1031
                  c.or         a3, a5
                  divu         s2, a1, s8
                  srliw        t1, a6, 15
2129:             bge          gp, s10, 2149f
                  sraiw        t0, s10, 9
                  divu         s8, t5, a4
                  sltu         a5, s6, s9
                  c.nop
                  xor          a6, t5, a4
                  rem          t6, a2, zero
                  auipc        s7, 824719
                  beq          a5, t3, 2149f
                  slt          s1, gp, s8
                  c.addi4spn   a5, sp, 912
                  slli         t0, a1, 8
                  mul          a7, t4, t0
                  sll          s2, t5, t0
                  remw         s0, s10, a5
                  sub          t4, a6, s1
                  subw         a2, ra, s10
                  slti         a2, t1, -1174
                  srl          a2, s9, a1
                  subw         s2, t5, s3
2149:             c.beqz       a3, 2167f
                  addi         a6, zero, -9 #init loop 0 counter
                  mul          s2, a3, a2
                  mulh         s11, s5, a2
                  c.addw       s1, s0
                  divuw        a3, s6, s1
                  subw         a3, a7, s2
                  addiw        s3, t4, 1992
                  slti         gp, t6, 541
                  addi         s4, zero, -18 #init loop 0 limit
                  andi         t6, a1, -1297
                  slli         a1, s3, 60
                  c.srli       s1, 13
                  slli         sp, a0, 31
sub_2_52_0_t:     mulh         s2, t6, t5
                  c.addiw      a3, -1
                  sraw         s9, a1, a7
                  c.mv         s7, tp
                  c.srai       a3, 12
                  addi         a6, a6, -9 #update loop 0 counter
                  addi         a3, s9, -1797
                  xor          s7, a1, zero
                  c.mv         a7, a0
                  beq          a6, s4, sub_2_52_0_t #branch for loop 0
                  sraiw        s11, t4, 8
                  divuw        s9, t2, sp
                  c.nop
                  c.lui        s3, 10
                  beq          s9, sp, 2165f
                  xor          gp, s3, t4
                  and          a3, a2, a5
                  sraiw        s0, zero, 26
                  nop
                  srl          s7, s5, t1
                  c.subw       s1, s0
                  c.li         t6, -1
                  c.addiw      s8, -1
                  sll          s3, s3, ra
                  srl          s9, s11, t4
                  c.addi16sp   sp, -16
2165:             sraw         ra, ra, tp
                  ori          s6, a3, -138
2167:             sltiu        a3, s1, -579
                  divuw        a1, s3, s3
                  mulhsu       s8, t0, s11
                  c.beqz       s0, 2186f
                  mulw         zero, s6, t1
                  divw         ra, a0, s9
                  bge          a0, ra, 2177f
                  ori          ra, t5, 1069
                  mulh         a6, sp, t4
                  c.subw       a3, a0
2177:             c.lui        a6, 22
                  c.beqz       a5, 2193f
                  srl          ra, t2, s1
                  slliw        zero, t3, 13
                  c.sub        a4, a4
                  auipc        a0, 328988
                  xori         t4, s10, -1196
                  add          s9, a3, a6
                  addw         a2, a3, s7
2186:             c.and        a2, a2
                  c.xor        a5, a3
                  mulhsu       s6, s10, t0
                  nop
                  mulhsu       gp, t5, a7
                  c.nop
                  addiw        a1, a3, 1153
2193:             bne          s7, s4, 2199f
                  divu         a5, s5, a3
                  c.mv         t4, gp
                  xori         t3, s10, -1852
                  slliw        gp, s1, 3
                  c.beqz       a3, 2211f
2199:             and          s4, s11, t6
                  ori          sp, t1, 77
                  addi         s5, t4, -1801
                  c.sub        a0, a0
                  bltu         t2, s11, 2208f
                  lui          a0, 1015379
                  ori          a2, t0, 1486
                  c.addi4spn   a3, sp, 80
                  c.srli       a1, 4
2208:             c.srai       s0, 21
                  lui          s4, 623754
                  c.lui        s0, 20
2211:             bne          s2, s1, 2221f
                  c.slli       a6, 4
                  divw         a0, a4, t3
                  srli         a3, s3, 34
                  divw         a1, t1, s8
                  c.srli       a5, 25
                  divu         s2, a5, a7
                  slt          s5, sp, a1
                  beq          tp, s3, 2235f
                  mulhsu       s3, a6, a5
2221:             xori         ra, s0, -605
                  ori          s3, t6, -1968
                  srl          t4, t1, a7
                  xor          sp, s5, a4
                  mulhsu       ra, t0, s3
                  nop
                  sltiu        a1, a4, 512
                  c.addiw      ra, 18
                  xori         s5, s10, -500
                  c.lui        s7, 15
                  nop
                  rem          t1, a5, s6
                  c.lui        a1, 12
                  sllw         s7, s0, a1
2235:             srlw         s4, a4, s0
                  mul          t6, t3, t4
                  sltiu        a3, s6, 1865
                  srlw         s4, zero, s5
                  lui          zero, 574041
                  sub          a4, sp, s8
                  srli         s7, sp, 43
                  remuw        tp, t6, s0
                  c.add        a3, a0
                  remu         tp, a0, a7
                  c.xor        a4, s1
                  subw         s11, t5, a6
                  bltu         t6, a4, 2267f
                  rem          a2, a2, s9
                  and          tp, a5, t0
                  c.addw       a2, a3
                  or           t0, s6, a6
                  addiw        s11, s9, -1273
                  c.subw       a4, a1
                  andi         zero, a0, 1541
                  c.li         t0, 8
                  c.addi16sp   sp, -16
                  c.nop
                  c.addi4spn   a4, sp, 352
                  slti         a0, s0, -18
                  slliw        s9, t6, 14
                  and          t1, a0, a6
                  slli         t0, t5, 32
                  sraiw        s11, ra, 5
                  sll          a1, s4, s11
                  mulw         s9, s9, s0
                  sraiw        s4, a2, 9
2267:             c.nop
                  c.lui        a3, 2
                  bge          gp, t5, 2271f
                  mul          a2, t1, s8
2271:             mul          zero, t4, s4
                  sra          a2, a7, s5
                  sltiu        a7, s1, 472
                  rem          t3, s9, t0
                  divu         s11, t2, a4
                  xor          s1, s10, a4
                  mul          s5, s10, t3
                  mulh         ra, a3, t2
                  srai         s11, s9, 31
                  remw         s9, t0, t0
                  srliw        a4, gp, 8
                  and          sp, a4, t4
                  divw         s6, s8, a6
                  bge          s6, ra, 2301f
                  c.xor        a4, s1
                  mul          t4, t5, gp
                  c.sub        a1, s0
                  addi         s11, t2, -1695
                  sraiw        t1, s3, 12
                  c.addiw      a6, 24
                  andi         s0, a2, 579
                  mulhu        s6, gp, t2
                  subw         s6, t5, a3
                  beq          t1, s1, 2300f
                  xori         s7, s4, 333
                  sll          a1, t6, s10
                  remuw        sp, t6, t5
                  c.slli       s4, 31
                  c.add        s4, s9
2300:             c.mv         s4, tp
2301:             beq          a1, t2, 2302f
2302:             divw         sp, s8, s5
                  sraw         t4, s1, t6
                  bne          gp, s9, 2310f
                  c.addw       s0, s0
                  remw         a5, t4, s9
                  sraw         a0, t2, ra
                  sraiw        a7, s9, 9
                  c.slli       s9, 11
2310:             sltu         a6, zero, t2
                  sll          s5, s3, s10
                  sll          a3, a6, t2
                  c.srli       a1, 13
                  divu         a4, gp, s7
                  bge          t2, tp, 2327f
                  c.srli       s1, 2
                  divu         t1, s5, s4
                  sltiu        a4, s4, -650
                  bge          a2, s4, 2339f
                  xor          s3, s1, t1
                  and          s5, s2, s5
                  bge          t1, a4, 2324f
                  c.mv         s7, tp
2324:             lui          a2, 564283
                  sllw         a4, gp, sp
                  auipc        t0, 915115
2327:             c.beqz       a4, 2338f
                  sll          ra, a0, s11
                  c.or         a5, a0
                  sllw         tp, a7, t0
                  c.mv         gp, s4
                  divw         a6, a7, t0
                  sraw         s6, s9, a7
                  c.subw       a0, a4
                  c.addi4spn   a1, sp, 560
                  divu         s8, s1, a7
                  c.andi       a0, -1
2338:             c.addiw      ra, -1
2339:             xor          s9, gp, s10
                  srliw        s5, s6, 10
                  auipc        s11, 973911
                  c.mv         ra, s9
                  bltu         t0, t4, 2353f
                  sllw         sp, a7, sp
                  c.mv         t4, s4
                  srl          s1, s7, t1
                  bne          s11, t3, 2356f
                  sll          s5, s1, s6
                  auipc        sp, 128654
                  add          t3, tp, zero
                  mulhu        s3, t0, ra
                  c.srli       s0, 8
2353:             mulhu        t1, s10, s6
                  slli         s8, sp, 36
                  subw         a5, s10, t5
2356:             c.slli       s8, 7
                  sraw         t6, s1, a5
                  sllw         s8, sp, a0
                  c.sub        a2, s1
                  bne          s7, s8, 2376f
                  bgeu         a2, tp, 2365f
                  c.or         a1, a5
                  addw         a5, ra, t2
                  bltu         s10, s3, 2377f
2365:             c.nop
                  divu         s6, t0, s3
                  div          a3, a2, a4
                  and          gp, a0, a6
                  mulw         gp, s4, s9
                  nop
                  and          a2, a4, a5
                  lui          s3, 144538
                  add          t6, a4, t6
                  auipc        s11, 731791
                  c.addi4spn   a4, sp, 112
2376:             or           t0, s9, s11
2377:             xori         tp, t5, 225
                  c.andi       s0, -1
                  addw         gp, t0, tp
                  sltu         t4, ra, a1
                  sll          s6, a6, t5
                  slti         sp, zero, 1152
                  sltiu        s5, s7, 1795
                  sra          a1, t6, tp
                  add          sp, a5, ra
                  c.and        a3, s1
                  c.xor        s0, a2
                  c.and        a2, s1
                  divw         s3, a3, s3
                  c.addi4spn   s0, sp, 64
                  slt          s6, a0, s3
                  c.srai       a1, 3
                  c.and        a5, s1
                  c.srai       a0, 3
                  c.and        s1, a2
                  slli         tp, zero, 0
                  c.subw       s1, a1
                  c.subw       s1, s1
                  bne          t3, s3, 2404f
                  c.xor        a0, a4
                  bge          s1, s8, 2404f
                  remw         a0, t5, a4
                  mul          a3, a7, s4
2404:             c.addi16sp   sp, -16
                  c.li         s0, -1
                  c.srli       a3, 14
                  sltu         a3, s5, a5
                  sllw         zero, s8, tp
                  slti         s3, s9, 130
                  bge          a1, s10, 2425f
                  srai         t6, s10, 58
                  sra          t3, s4, a6
                  addiw        t6, s5, -2032
                  c.xor        a2, s0
                  lui          t1, 1009784
                  slti         a1, a6, 1338
                  rem          a2, t1, s4
                  ori          tp, t2, -1882
                  addiw        s7, t2, 1607
                  subw         t0, s6, t2
                  xori         gp, a6, 2001
                  sub          t4, s6, t1
                  sub          s1, t0, a7
                  subw         gp, a7, t1
2425:             mulw         a6, t5, sp
                  xori         a3, t1, 830
                  slti         a6, a3, -1056
                  sraiw        ra, s7, 18
                  addw         ra, tp, s4
                  c.or         a5, a5
                  lui          t1, 285568
                  c.and        a3, a4
                  slti         s9, s4, -676
                  bltu         s8, s2, 2451f
                  c.addw       a4, a1
                  sraw         a0, s10, s4
                  sra          t0, s11, a3
                  or           zero, t5, a6
                  beq          zero, t0, 2457f
                  bne          s1, ra, 2443f
                  xor          a1, s3, a5
                  subw         s0, t6, s6
2443:             c.andi       a4, 9
                  remu         t4, s6, ra
                  remu         a3, s6, s11
                  subw         gp, gp, a1
                  divu         s5, s0, s4
                  divw         t1, s4, a7
                  sraiw        s3, sp, 23
                  c.srai       a2, 7
2451:             remuw        a7, a2, t0
                  mulhu        sp, s1, s1
                  nop
                  c.addw       s1, a3
                  mulhsu       sp, t0, t6
                  or           s3, a5, zero
2457:             remuw        s2, gp, s5
                  andi         s7, a6, 767
                  andi         t0, s0, -294
                  addw         ra, a0, s7
                  srli         a6, s6, 31
                  xori         t3, s11, 552
                  andi         a4, zero, 1086
                  sub          s1, s7, s2
                  sllw         a2, s0, ra
                  c.bnez       a3, 2473f
                  sltu         tp, a1, s8
                  addiw        gp, a7, -294
                  nop
                  addiw        a6, zero, -1263
                  mulh         s11, ra, s5
                  c.srli       a5, 7
2473:             c.add        a3, a2
                  c.addi       s8, 7
                  bgeu         s10, a0, 2479f
                  c.xor        a1, a5
                  bge          gp, s5, 2484f
                  addw         a0, s11, gp
2479:             srlw         s9, s8, s4
                  xori         a1, t0, 1983
                  blt          gp, s7, 2483f
                  lui          a3, 348498
2483:             c.add        ra, t0
2484:             c.nop
                  c.addiw      a2, -1
                  mulw         s3, a6, t4
                  c.addi       a3, -1
                  c.or         s1, a1
                  c.lui        a4, 23
                  divuw        s11, s3, a5
                  mul          s1, t3, s1
                  c.beqz       a2, 2504f
                  divw         a6, s1, s2
                  c.andi       a0, 22
                  c.and        a3, a1
                  beq          t2, a3, 2498f
                  blt          s8, t6, 2502f
2498:             sra          t6, s1, a2
                  lui          s8, 9836
                  slt          s4, s3, s8
                  c.addi       a4, 14
2502:             divw         ra, a3, a1
                  addiw        a7, a7, -935
2504:             slt          a6, sp, ra
                  c.xor        a5, a0
                  c.xor        a3, a2
                  c.addiw      s4, 12
                  blt          a6, a4, 2524f
                  c.addi       t4, 13
                  divuw        a2, s3, s4
                  bltu         ra, a3, 2527f
                  mulh         a0, t5, a7
                  ori          a4, a4, -954
                  add          t6, s9, a6
                  remuw        s0, s4, a3
                  c.sub        a4, a1
                  c.xor        s0, a1
                  bne          t4, s6, 2538f
                  c.bnez       s1, 2531f
                  addiw        t1, s0, 76
                  xori         a4, s8, -1152
                  c.srli       a4, 24
                  c.slli       a6, 7
2524:             c.slli       t0, 9
                  c.xor        a5, s0
                  c.li         a0, 13
2527:             lui          ra, 652871
                  bltu         sp, ra, 2532f
                  sraiw        t6, s3, 11
                  c.srai       a3, 11
2531:             mulhsu       a5, s0, a7
2532:             sllw         a3, s11, a3
                  lui          a6, 693705
                  sra          s9, t6, t4
                  slt          zero, ra, s3
                  and          a5, a5, tp
                  subw         t6, s6, ra
                  c.lui        a6, 7
                  la           s9, sub_3
                  add          s2, s3, s6
                  addi         s9, s9, 451
                  c.addw       a3, a5
                  c.srli       a4, 23
                  sltiu        ra, tp, 459
                  beq          s2, ra, sub_2_j5 #branch to jump instr
                  c.or         a1, a5
                  lui          ra, 402113
sub_2_j5:         jalr         s4, s9, -451 #jump sub_2 -> sub_3
                  c.bnez       s0, 2536f
2536:             mulw         t4, s9, s3
                  xor          t4, t2, t1
2538:             slli         a3, a5, 44
                  c.add        t4, tp
                  bne          t1, s1, 2546f
                  mulw         s11, t1, gp
                  or           s1, a1, t1
                  mul          t6, s6, a4
                  or           a3, s10, a3
                  slt          a5, s3, a0
2546:             mulhsu       gp, a2, a6
                  c.addi4spn   a0, sp, 976
                  slti         s1, s8, -1162
                  c.andi       s1, 1
                  c.slli       a6, 3
                  divu         t1, t4, s9
                  addw         s6, s1, s4
                  c.xor        a5, s0
                  mulhu        s0, s9, gp
                  blt          gp, a0, 2558f
                  remu         s1, t6, a7
                  c.and        s1, s1
2558:             c.add        ra, s7
                  bge          sp, t0, 2561f
                  nop
2561:             c.srli       s0, 4
                  mulhu        a0, t5, s7
                  srli         s2, s8, 26
                  addiw        s7, a6, -1500
                  c.addi4spn   a4, sp, 368
                  c.andi       a3, 3
                  sllw         s7, s4, a3
                  c.xor        a3, a2
                  sllw         a6, a3, t5
                  bltu         t5, s8, 2590f
                  mulhu        s3, s10, a6
                  sllw         s2, tp, a1
                  andi         s2, s5, 851
                  sltu         s9, sp, t1
                  sltiu        a3, a3, -1724
                  divuw        ra, tp, gp
                  divu         s11, t6, s2
                  auipc        gp, 397901
                  ori          s1, s4, -945
                  sub          t3, s7, s8
                  add          s9, tp, tp
                  sraw         gp, t5, t2
                  mulw         s1, sp, a4
                  nop
                  c.sub        a4, s0
                  bgeu         s0, a2, 2604f
                  c.lui        a2, 4
                  c.beqz       a4, 2591f
                  c.addw       a5, a5
2590:             remu         a3, gp, s8
2591:             srliw        t1, a1, 27
                  c.li         s6, -1
                  bge          s2, t4, 2602f
                  c.mv         s8, s2
                  c.and        s0, a1
                  bge          a3, t4, 2612f
                  sraiw        a7, gp, 29
                  srl          t0, a7, t6
                  sraiw        t0, a6, 12
                  blt          s2, t6, 2604f
                  c.srli       s0, 8
2602:             bltu         a6, t6, 2608f
                  c.mv         a0, s8
2604:             div          t6, s1, a4
                  bne          sp, t4, 2607f
                  c.addi4spn   a0, sp, 48
2607:             c.slli       a7, 6
2608:             lui          s4, 265102
                  srlw         a0, a7, t2
                  sub          s4, s9, s6
                  subw         t6, ra, s10
2612:             c.slli       a2, 5
                  srai         t1, s8, 4
                  c.lui        a5, 25
                  blt          a7, s1, 2625f
                  lui          gp, 107211
                  remw         zero, t5, t1
                  div          gp, gp, s0
                  mulw         a7, tp, s11
                  c.subw       s1, a2
                  bltu         a0, s4, 2623f
                  c.and        a0, a3
2623:             srai         s11, zero, 51
                  c.sub        a5, s0
2625:             remuw        s5, a7, a4
                  addi         zero, ra, 1959
                  ld           s4, 8(t2)
                  srai         s2, a0, 42
                  addi         t2, t2, 40
                  mulhsu       s3, s5, a6
                  divw         t6, s5, zero
                  c.addi16sp   sp, -16
4791:             addi x8, x20, 1
4791:             c.jalr x8
sub_3:            bge          s11, t6, sub_3_stack_p
                  xori         s5, sp, -940
                  addw         a2, a5, t6
sub_3_stack_p:    addi         t2, t2, -96
                  c.addi4spn   a5, sp, 576
                  mulh         t1, a4, s2
                  sd           s4, 8(t2)
                  remu         a7, s11, a6
                  srliw        s11, tp, 8
                  sltu         t3, t2, t5
                  beq          s1, s4, 7f
                  xor          a0, a1, t1
                  and          a6, t2, s6
                  or           s5, s6, s11
                  c.addw       a2, a1
                  mulhsu       a4, ra, s2
7:                srliw        s11, s4, 4
                  slliw        tp, t0, 14
                  sraiw        s7, a6, 21
                  mulhsu       s8, a5, s2
                  sltiu        s7, a5, -1813
                  or           s1, t6, zero
                  c.sub        a5, a2
                  div          s0, s6, s4
                  sraiw        t0, t0, 10
                  sll          ra, a7, a4
                  remu         gp, t2, t6
                  sra          zero, gp, s11
                  c.addi4spn   a2, sp, 192
                  c.mv         tp, a2
                  srli         s2, a5, 37
                  slti         a7, s0, 1298
                  c.nop
                  blt          s1, a7, 31f
                  nop
                  bgeu         t0, sp, 36f
                  bne          a0, s8, 44f
                  sra          s0, s5, s9
                  c.sub        a0, a1
                  c.beqz       a2, 44f
31:               c.bnez       a2, 44f
                  divw         s2, s2, s5
                  c.sub        a4, a2
                  div          a4, s10, a3
                  mulw         s8, t2, a4
36:               mul          s4, s0, t2
                  bgeu         t4, s3, 45f
                  c.subw       s0, a4
                  sltu         s2, gp, a1
                  c.and        a1, a2
                  srai         t6, s9, 17
                  remuw        s8, tp, gp
                  divu         s1, s9, s3
44:               subw         s8, s3, s9
45:               nop
                  ld           s4, 8(t2)
                  sltu         sp, t5, sp
                  addi         t2, t2, 96
                  slti         s3, s1, 1532
                  and          t4, t3, a0
                  sraiw        t3, ra, 25
                  auipc        a0, 1012938
                  mul          t4, t0, t4
63:               addi x24, x20, 1
63:               jalr x24, x24, 0
sub_4:            c.sub        a2, a3
                  bgeu         t3, t4, sub_4_stack_p
                  ori          a1, a2, 1949
                  div          ra, t5, zero
sub_4_stack_p:    addi         t2, t2, -80
                  sd           s4, 8(t2)
                  slti         zero, a0, 860
                  la           t6, region_1+1219 #start load_store_instr_stream_1
                  lb           s4, 15(t6)
                  la           a3, region_1+1516 #start load_store_instr_stream_0
                  lb           tp, 163(a3)
                  la           s9, region_1+1673 #start load_store_instr_stream_2
                  sb           a3, 111(s9)
                  ld           gp, 13(t6)
                  sb           a6, -18(s9)
                  sh           s1, 45(s9)
                  lbu          a7, 12(t6)
                  lhu          s1, 9(t6)
                  sb           t0, -190(s9)
                  lbu          tp, 35(a3)
                  lb           s5, -88(s9)
                  lhu          tp, -210(a3)
                  sb           sp, -146(a3)
                  lbu          s0, 214(s9)
                  lb           t3, 2(t6)
                  sh           t3, -50(a3)
                  lbu          a6, 144(a3)
                  lhu          t1, 3(t6)
                  sh           s1, -9(t6)
                  sb           a5, 134(a3)
                  lb           s0, -159(s9) #end load_store_instr_stream_2
                  lb           t1, -10(t6)
                  lbu          s6, -6(t6) #end load_store_instr_stream_1
                  lbu          s0, 161(a3) #end load_store_instr_stream_0
                  addi         a5, zero, -10 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
sub_4_15_1_t:     and          s6, a0, t6
                  srli         gp, s10, 18
                  addi         a5, a5, 5 #update loop 1 counter
                  c.li         a2, 5
                  addi         t1, zero, 10 #init loop 0 counter
                  srl          s5, s7, a1
                  addi         tp, zero, -13 #init loop 0 limit
sub_4_15_0_t:     xor          t4, t4, s5
                  addi         t1, t1, -7 #update loop 0 counter
                  slti         a2, t1, 2032
                  bge          t1, tp, sub_4_15_0_t #branch for loop 0
                  c.bnez       a5, sub_4_15_1_t #branch for loop 1
                  srliw        s3, ra, 21
                  la           s9, region_1+1577 #start load_store_instr_stream_1
                  la           s4, region_0+254 #start load_store_instr_stream_0
                  sb           s9, -9(s4)
                  sb           a2, -33(s9)
                  lbu          t6, 313(s4)
                  lbu          a0, -252(s9)
                  lhu          a6, 133(s9)
                  lbu          t3, 25(s9)
                  lw           s11, 1358(s4)
                  lbu          a2, 225(s9)
                  lbu          a2, 1151(s4)
                  sb           gp, -26(s9)
                  lb           ra, 1509(s4)
                  lbu          s0, 27(s9)
                  lbu          t3, -154(s9) #end load_store_instr_stream_1
                  lbu          t0, 535(s4)
                  lb           a3, 661(s4)
                  lb           s7, 314(s4) #end load_store_instr_stream_0
                  la           a3, region_1+1313 #start riscv_load_store_hazard_instr_stream_0
                  lbu          zero, 18(a3)
                  lb           ra, -43(a3)
                  c.mv         ra, s3
                  sb           t4, -14(a3)
                  sb           gp, -10(a3)
                  lbu          sp, 42(a3)
                  sb           t3, 42(a3)
                  divw         t0, sp, t2
                  c.li         tp, 14
                  sb           ra, 42(a3)
                  sb           a7, -36(a3)
                  lb           s3, 38(a3)
                  sb           s1, 38(a3)
                  sb           s9, -22(a3)
                  lh           tp, -27(a3)
                  lbu          s6, 14(a3)
                  lbu          t0, 14(a3)
                  lb           t3, 14(a3)
                  lbu          sp, 14(a3)
                  srliw        a5, t1, 15
                  lbu          s2, 59(a3) #end riscv_load_store_hazard_instr_stream_0
                  la           s0, region_1+1041 #start load_store_instr_stream_1
                  sh           s10, -95(s0)
                  la           ra, region_0+1030 #start load_store_instr_stream_0
                  lb           a6, 9(ra)
                  lh           s1, 7(s0)
                  sw           t1, 211(s0)
                  sb           t1, -37(ra)
                  sb           t3, -43(ra)
                  lbu          s4, 9(ra)
                  lwu          t4, 10(ra)
                  lb           s2, 45(s0)
                  sb           s1, 25(ra)
                  sb           s2, -19(ra)
                  lbu          s7, -7(ra)
                  lb           a5, -202(s0) #end load_store_instr_stream_1
                  sb           a3, 47(ra) #end load_store_instr_stream_0
                  la           a1, region_0+420 #start load_store_instr_stream_0
                  la           a5, region_1+793 #start load_store_instr_stream_1
                  c.sw         s0, 116(a1)
                  sb           s10, -20(a5)
                  lw           s3, 80(a1)
                  lbu          s4, -68(a5)
                  lbu          s0, -58(a1)
                  sh           a5, -106(a1)
                  lb           s1, 38(a5)
                  sb           gp, 106(a5)
                  lb           ra, 65(a1)
                  lhu          a6, -165(a5)
                  sb           sp, -61(a1)
                  sh           a6, 151(a5) #end load_store_instr_stream_1
                  lb           t1, 183(a1) #end load_store_instr_stream_0
sub_4_7:          jal          s4, 3f
0:                c.j          18f
1:                jal          ra, 6f
2:                c.j          0b
3:                jal          ra, 8f
4:                jal          ra, 10f
5:                jal          a6, 13f
6:                jal          ra, 11f
7:                c.j          9f
8:                c.j          7b
9:                jal          ra, 1b
10:               c.j          2b
11:               jal          ra, 12f
12:               jal          s4, 14f
13:               c.j          17f
14:               jal          ra, 4b
15:               jal          ra, 5b
16:               jal          ra, 19f
17:               c.j          20f
18:               c.j          16b
19:               c.j          15b
20:               c.addiw      a0, -1
                  la           t4, region_0+1601 #start load_store_instr_stream_1
                  la           s11, region_0+46 #start load_store_instr_stream_0
                  lbu          s8, 41(t4)
                  sb           tp, 14(s11)
                  lbu          ra, -11(s11)
                  lbu          a2, 2(t4)
                  lbu          a0, -13(s11)
                  sh           t5, -55(t4)
                  sw           a0, -49(t4)
                  lbu          a6, -52(t4)
                  ld           s7, 15(t4)
                  lb           a1, -10(t4) #end load_store_instr_stream_1
                  sb           t4, 15(s11)
                  sb           a4, 3(s11) #end load_store_instr_stream_0
                  la           a6, region_1+1905 #start riscv_load_store_rand_instr_stream_0
                  div          a2, s0, a6
                  lbu          s5, -62(a6)
                  c.nop
                  sb           t5, 25(a6)
                  sw           a4, -5(a6)
                  lh           s0, -23(a6)
                  c.li         t6, -1
                  sb           sp, -31(a6)
                  srliw        s3, tp, 28
                  lbu          s5, -18(a6)
                  and          s3, a7, t2
                  sb           t1, 44(a6)
                  c.li         a2, 10
                  divuw        s1, sp, t3
                  rem          a4, t1, s5
                  lb           a0, -42(a6)
                  sb           tp, -23(a6)
                  c.xor        a3, a0
                  addw         t1, s8, sp
                  lb           s9, 26(a6)
                  lh           s11, -23(a6)
                  lb           s9, -15(a6)
                  lb           ra, -8(a6)
                  srlw         a7, a6, t6
                  c.addiw      s11, 22
                  sb           s5, -48(a6)
                  lbu          t4, 10(a6)
                  lb           s0, 8(a6)
                  nop
                  xori         sp, a3, -652
                  sw           zero, -29(a6)
                  c.xor        a5, a0
                  lbu          t4, 39(a6)
                  c.srai       a1, 22
                  divw         t6, s11, s5
                  lb           s2, 8(a6)
                  lh           s4, -63(a6)
                  sw           a3, -5(a6)
                  add          t6, s9, s4
                  sh           tp, -15(a6)
                  lbu          s3, 64(a6)
                  addw         a4, t6, s7
                  sb           tp, -58(a6) #end riscv_load_store_rand_instr_stream_0
                  la           a3, region_1+1320 #start riscv_load_store_rand_instr_stream_2
                  ori          zero, s7, 277
                  lh           a2, 230(a3)
                  lb           sp, 195(a3)
                  c.nop
                  lh           t4, 124(a3)
                  lbu          a2, 36(a3)
                  addi         t4, s7, -808
                  add          t4, ra, s9
                  sb           s10, -145(a3)
                  lb           a0, 249(a3)
                  sb           s8, -231(a3)
                  divuw        a7, s9, s9
                  srl          ra, s7, s11
                  sh           ra, 14(a3)
                  mul          zero, sp, ra
                  lbu          gp, 20(a3)
                  lb           gp, -49(a3)
                  sh           s10, -84(a3)
                  sra          s8, s9, s5
                  ori          s4, s4, 501
                  ori          s3, s4, 85
                  sd           a0, -96(a3)
                  lbu          s4, -251(a3)
                  lbu          a1, -7(a3)
                  lbu          t0, 225(a3)
                  sll          s4, t2, sp
                  sb           s11, -148(a3)
                  sll          zero, s1, a5
                  sltiu        s4, t1, -962
                  divu         gp, s6, ra
                  c.lui        a5, 19
                  addiw        t6, s10, 1912
                  auipc        sp, 1000450
                  c.nop
                  lbu          s8, 115(a3)
                  div          t4, s11, t2
                  sb           s2, 166(a3)
                  c.add        s9, t6
                  sb           s10, -161(a3) #end riscv_load_store_rand_instr_stream_2
                  la           s9, amo_0+24 #start riscv_amo_instr_stream_1
                  sltu         a3, s0, a7
                  amoadd.w.rl   t6, s2, (s9) #end riscv_amo_instr_stream_1
sub_4_6:          jal          s4, 0f
0:                c.j          1f
1:                jal          sp, 8f
2:                c.j          5f
3:                c.j          9f
4:                jal          ra, 16f
5:                c.j          13f
6:                c.j          11f
7:                jal          t6, 14f
8:                c.j          7b
9:                jal          ra, 2b
10:               c.j          15f
11:               c.j          12f
12:               c.j          17f
13:               jal          a2, 6b
14:               c.j          10b
15:               c.j          4b
16:               c.j          3b
17:               jal          t6, 18f
18:               sltiu        a2, t4, 467
                  la           s8, region_1+1999 #start load_store_instr_stream_1
                  la           gp, region_1+646 #start load_store_instr_stream_0
                  lb           t1, -8(s8)
                  sb           s5, -2(gp)
                  sw           t3, -43(s8)
                  lbu          a2, -4(gp)
                  la           t3, region_1+47 #start load_store_instr_stream_2
                  sb           s2, -28(s8)
                  sb           s3, -39(s8)
                  lbu          s0, -54(s8)
                  sb           s11, 6(t3)
                  lbu          a0, -49(s8)
                  sb           t2, -14(t3)
                  lbu          a4, -3(gp)
                  lbu          zero, -13(t3)
                  lb           a7, -62(s8)
                  sw           a3, 1(t3)
                  lbu          t6, -11(gp)
                  lb           s5, -14(t3)
                  lb           tp, -6(t3)
                  lb           t0, -54(s8)
                  lhu          s5, -8(gp)
                  lb           a4, -9(gp)
                  sh           s5, -19(s8)
                  lbu          ra, 1(gp)
                  lbu          sp, 11(t3) #end load_store_instr_stream_2
                  sb           a0, -28(s8) #end load_store_instr_stream_1
                  sb           s6, -10(gp) #end load_store_instr_stream_0
                  la           s1, region_1+1823 #start riscv_load_store_hazard_instr_stream_1
                  srl          gp, a0, a2
                  slli         s5, t1, 46
                  sb           a0, -1573(s1)
                  c.mv         tp, sp
                  sra          s0, s8, s11
                  nop
                  sh           a1, -835(s1)
                  sb           s11, 149(s1)
                  sb           s2, -470(s1)
                  sb           s7, -1572(s1)
                  lb           s7, -925(s1)
                  lb           s11, -396(s1)
                  lb           t4, -396(s1)
                  lbu          a1, -396(s1)
                  lw           ra, -1339(s1)
                  andi         a7, a4, 1815
                  lb           s4, -1339(s1)
                  sd           ra, -895(s1)
                  sh           a7, -857(s1) #end riscv_load_store_hazard_instr_stream_1
                  la           s5, amo_0+8 #start riscv_lr_sc_instr_stream_1
                  addi         a4, ra, 1905
                  and          s8, a4, a0
                  divuw        zero, t1, s10
                  srlw         s8, a2, s3
                  lr.d          s3, (s5)
                  or           s0, s2, s0
                  addiw        a3, ra, -414
                  srli         a7, a6, 49
                  c.subw       a5, a5
                  c.srli       a2, 2
                  auipc        t4, 654735
                  sc.d.aq       s0, t6, (s5) #end riscv_lr_sc_instr_stream_1
                  la           sp, region_0+1600 #start riscv_load_store_hazard_instr_stream_2
                  sllw         ra, a5, s1
                  remu         s11, s6, s0
                  lbu          a4, 45(sp)
                  c.sdsp       s6, 56(sp)
                  sb           tp, -20(sp)
                  sb           a6, -20(sp)
                  slti         s1, s1, 1138
                  mul          s2, ra, s6
                  lb           s5, -20(sp)
                  sb           t4, -20(sp)
                  sb           a5, 5(sp)
                  sltiu        a1, s4, -1914
                  lb           s1, 5(sp)
                  lbu          ra, 5(sp)
                  sb           s11, -60(sp)
                  div          t3, a6, zero
                  sb           t3, 15(sp)
                  sb           a4, 17(sp)
                  lb           s5, -29(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           s7, region_0+71 #start riscv_load_store_rand_instr_stream_1
                  remuw        s11, s2, t0
                  slt          t0, s1, a4
                  sllw         s11, zero, t5
                  lw           s0, 1377(s7)
                  sh           t6, 1071(s7)
                  lh           a7, 153(s7)
                  remw         a0, s1, gp
                  remw         sp, s9, t1
                  sb           a5, 579(s7)
                  mulhsu       t3, a5, s6
                  lbu          s6, 210(s7)
                  c.addiw      t4, 28
                  sb           t5, 308(s7)
                  nop
                  sw           t5, 173(s7)
                  c.addiw      s3, -1
                  lhu          s1, 1147(s7)
                  c.addiw      t1, 3
                  lb           a4, 1883(s7)
                  lb           gp, 1752(s7)
                  lh           sp, -69(s7)
                  auipc        s4, 743597
                  slli         a4, s0, 21
                  sb           t2, 1685(s7)
                  sub          s9, t1, t2
                  mul          s2, a7, t6
                  lbu          s2, 810(s7)
                  lhu          a2, 1223(s7)
                  sb           s4, 438(s7)
                  rem          s0, t4, s10
                  c.sub        a1, a2
                  lw           a7, 757(s7)
                  lw           s3, 1801(s7)
                  lbu          s1, 1235(s7)
                  lbu          s5, 1489(s7)
                  sw           a5, 957(s7)
                  sb           a7, 234(s7)
                  sh           sp, 1683(s7) #end riscv_load_store_rand_instr_stream_1
                  la           s5, region_1+767 #start riscv_hazard_instr_stream_2
                  srai         a4, a0, 58
                  mulh         a2, s11, a0
                  sb           s11, -140(s5)
                  and          s7, a2, a0
                  sllw         s2, a4, s2
                  ori          a2, s2, 1555
                  sb           s11, 660(s5)
                  sb           a0, 381(s5)
                  divuw        s2, a2, s11
                  slt          a4, a0, a4
                  div          s11, s2, a4
                  slliw        s7, a0, 25
                  slli         a0, s7, 8
                  srlw         s2, a4, a2
                  lbu          s7, 575(s5)
                  rem          s2, a4, s2
                  lbu          a0, 696(s5)
                  mulh         a4, s11, s7
                  c.add        s11, s2
                  c.sub        a4, a4
                  sra          a4, s11, a4
                  lhu          s11, -329(s5)
                  ori          s7, s11, -1165
                  mulhu        a4, s2, s7
                  slli         s2, a4, 41
                  c.andi       a4, 24
                  subw         a4, s11, s11
                  divw         s11, s7, a4
                  sb           s2, 764(s5)
                  slliw        s11, s2, 8
                  c.add        s2, s11
                  or           s2, s11, s2
                  lbu          s7, -562(s5)
                  c.li         a0, -1
                  srliw        a2, a2, 31
                  sb           s2, 278(s5)
                  mulw         a4, a2, s7
                  lh           s2, -67(s5) #end riscv_hazard_instr_stream_2
                  la           sp, region_1+988 #start riscv_hazard_instr_stream_0
                  lh           a0, 234(sp)
                  lb           t0, 224(sp)
                  sb           a0, -9(sp)
                  lbu          t3, -189(sp)
                  sb           a0, 253(sp)
                  mulhu        gp, t3, a0
                  sb           gp, -36(sp)
                  lb           t0, 151(sp)
                  sh           a0, -216(sp)
                  remu         t0, a0, gp
                  lb           a2, -249(sp)
                  sb           gp, 95(sp)
                  lb           gp, -83(sp)
                  sb           t0, 239(sp)
                  sw           tp, -252(sp)
                  sb           t3, 235(sp)
                  c.addw       a2, a0
                  c.subw       a2, a2
                  sb           gp, -207(sp)
                  lb           a2, 198(sp)
                  slt          a0, a2, tp
                  lhu          t0, 150(sp)
                  sb           t0, -48(sp)
                  lbu          gp, 51(sp)
                  c.addiw      a0, -1
                  lb           a2, 169(sp)
                  c.add        t0, tp
                  lbu          a2, 9(sp)
                  sb           t0, -201(sp)
                  or           a0, a0, a0
                  sb           t3, 66(sp)
                  srl          a0, t0, t0
                  lbu          tp, 232(sp)
                  c.addw       a0, a2
                  c.add        a2, t0
                  c.nop
                  nop
                  lbu          t3, 53(sp)
                  sb           a2, 231(sp)
                  lbu          a2, -249(sp) #end riscv_hazard_instr_stream_0
                  srliw        a0, t1, 10
                  xor          s1, s5, t1
                  srl          t0, s6, a2
                  addiw        s3, a7, 382
                  mul          t1, s5, s10
                  divuw        t0, a4, s8
                  subw         s9, t3, t3
                  c.addi4spn   a1, sp, 272
                  sll          t0, t2, t5
                  sltiu        s1, zero, -1331
                  sltiu        s2, a5, 1934
                  c.subw       s1, s1
                  add          s7, s7, zero
                  sllw         s5, s8, s3
                  c.addi16sp   sp, 496
                  c.and        a3, s0
                  sltiu        a1, ra, -1815
                  sra          a1, s0, gp
                  c.lui        gp, 11
                  mulh         s9, gp, s11
                  auipc        s5, 923338
                  c.nop
                  c.srli       s0, 14
                  sra          s7, s7, a1
                  srli         a7, s4, 20
                  srlw         a0, tp, s4
                  addi         ra, a5, -1960
                  addi         a6, t2, 1238
                  nop
                  subw         ra, a3, t6
                  xor          s5, t6, a1
                  slliw        a7, a4, 11
                  c.addw       a5, s1
                  srliw        s7, s9, 10
                  slli         s2, a7, 32
                  c.and        a5, a2
                  divu         s8, a1, a6
                  blt          gp, s7, 57f
                  sltiu        a4, s3, 487
                  c.addw       s1, a2
                  bge          s4, s4, 42f
                  slli         s11, s3, 47
42:               c.addi       ra, 20
                  c.addiw      ra, 2
                  c.beqz       s1, 53f
                  andi         a6, s8, -1200
                  slti         s3, a5, 1613
                  slli         gp, a4, 34
                  c.nop
                  div          zero, s9, a1
                  xor          a1, a4, a2
                  subw         t0, s4, s0
                  bne          t0, s6, 72f
53:               add          s0, t5, a7
                  sraw         t4, a7, t6
                  slt          s2, s6, s10
                  sub          tp, a5, t4
57:               slli         t3, t5, 14
                  remuw        a6, ra, a4
                  c.add        s9, a7
                  c.and        a5, a2
                  divw         a7, t2, t0
                  srai         s8, a7, 45
                  srli         a2, a3, 8
                  xor          a3, a7, s2
                  add          s3, t2, s11
                  xori         sp, zero, 691
                  c.srli       a3, 2
                  c.beqz       a4, 76f
                  c.subw       a4, a0
                  slti         t6, a0, -826
                  mul          a0, s7, tp
72:               remu         a4, a5, s2
                  c.srai       a4, 14
                  sub          a3, a3, t0
                  c.addi       a2, 25
76:               divw         gp, s4, t4
                  ori          t3, t5, -187
                  addi         t4, zero, 10 #init loop 1 counter
                  slti         gp, a0, -2044
                  addi         a0, zero, 10 #init loop 1 limit
sub_4_14_1_t:     mulhsu       a2, t1, t5
                  sltu         t3, a5, ra
                  addi         t4, t4, -4 #update loop 1 counter
                  slliw        s2, s3, 9
                  sra          s3, s8, ra
                  c.addiw      a7, -1
                  addi         s7, zero, 6 #init loop 0 counter
                  addi         s9, zero, -4 #init loop 0 limit
sub_4_14_0_t:     auipc        t0, 953871
                  sub          s4, s7, a7
                  divu         s0, a6, a4
                  addi         s7, s7, -5 #update loop 0 counter
                  beq          s7, s9, sub_4_14_0_t #branch for loop 0
                  srliw        sp, s6, 15
                  bgeu         t4, a0, sub_4_14_1_t #branch for loop 1
                  c.or         a4, a2
                  auipc        t3, 273979
                  slliw        ra, t5, 20
                  srai         ra, ra, 9
                  bgeu         ra, a4, 92f
                  c.sub        a0, a3
                  srli         t0, a5, 2
                  divu         s11, s1, a0
                  c.srli       a4, 20
                  srl          a1, t3, t4
                  subw         s11, a1, zero
                  div          zero, a7, s0
                  c.addw       s0, s0
                  subw         t1, t4, a6
                  sllw         tp, a1, zero
92:               remu         s2, s9, t6
                  slliw        t4, s6, 16
                  c.andi       a5, -1
                  c.nop
                  srlw         s9, s11, s4
                  c.xor        a3, s0
                  mulhu        a2, t1, t4
                  srlw         a1, t5, a4
                  slli         a1, a2, 40
                  mulhu        a7, a1, s8
                  blt          t3, gp, 115f
                  beq          a5, s2, 118f
                  c.addi4spn   a3, sp, 128
                  add          s11, t6, a2
                  c.slli       t3, 6
                  bge          t5, a2, 126f
                  c.addi16sp   sp, 80
                  srli         s11, sp, 28
                  slli         s0, a2, 63
                  rem          s7, gp, s1
                  c.subw       a1, a5
                  auipc        a5, 398171
                  c.addi4spn   a5, sp, 976
115:              div          t0, s4, zero
                  andi         s5, s10, 1586
                  beq          s4, ra, 135f
118:              blt          t6, s0, 131f
                  blt          s5, s10, 126f
                  srl          t1, a5, s5
                  c.beqz       a5, 134f
                  remuw        s7, a1, s3
                  slt          a0, s8, a6
                  c.sub        a0, s0
                  c.andi       a5, 17
126:              sra          a3, a6, s3
                  sllw         a1, s6, gp
                  c.mv         a7, a1
                  blt          a3, a4, 148f
                  c.add        a6, t3
131:              slli         ra, s0, 25
                  divu         s6, a6, t5
                  c.bnez       a4, 148f
134:              c.and        a1, a5
135:              sll          a2, t3, s5
                  srliw        a2, s1, 23
                  xori         ra, t6, -1747
                  srli         s6, s6, 50
                  c.addi16sp   sp, -16
                  slliw        zero, s6, 6
                  and          t6, a4, s5
                  sra          ra, s3, t1
                  sub          s3, a5, s0
                  auipc        t0, 871751
                  add          a0, s8, t3
                  sll          gp, s8, a6
                  xor          a0, s5, a1
148:              c.srai       a4, 24
                  c.addi4spn   s0, sp, 592
                  mulhu        s6, t6, s4
                  sra          a1, t3, s2
                  sltu         t0, s2, s0
                  ori          tp, a7, 785
                  srl          tp, zero, t5
                  c.xor        a2, a2
                  srliw        s4, s5, 27
                  add          s8, s0, s11
                  mul          a0, a4, s1
                  sltiu        a4, sp, 706
                  sraw         a5, a4, s5
                  or           t1, s3, s1
                  nop
                  remu         a5, tp, a5
                  c.subw       a1, a5
                  bltu         t4, t3, 167f
                  xori         a4, s1, 38
167:              addw         gp, s5, s11
                  mulw         s3, t3, t4
                  div          a4, a0, s11
                  sra          t0, a3, s1
                  bge          s2, s3, 175f
                  c.addi       t3, -1
                  remuw        s4, t0, s9
                  c.and        a3, s0
175:              slt          a7, t0, s5
                  c.srai       a2, 14
                  c.srai       a0, 8
                  divw         s5, t6, t0
                  mulhu        gp, s2, t1
                  c.lui        s4, 24
                  c.addi       t1, 3
                  c.or         a3, s1
                  c.addiw      sp, 22
                  sltu         gp, s5, s11
                  srai         a7, sp, 50
                  addiw        s6, s11, -1301
                  c.add        a5, s5
                  addi         s2, a3, -726
                  bge          zero, s3, 191f
                  c.lui        t6, 2
191:              bltu         s10, a7, 198f
                  sllw         t6, tp, t3
                  c.andi       a2, -1
                  c.lui        t1, 21
                  c.li         t0, 28
                  andi         s1, t1, -281
                  remu         s6, zero, t6
198:              remuw        a5, t1, s6
                  bne          s2, a7, 212f
                  c.and        s1, a0
                  auipc        s8, 1001557
                  addiw        s6, t0, 97
                  srliw        t6, a2, 3
                  mul          s3, tp, t6
                  c.sub        a3, a3
                  c.srli       a4, 26
                  c.mv         a3, s5
                  c.add        s7, ra
                  c.nop
                  add          s8, ra, a2
                  sra          a0, s11, a6
212:              remu         a5, s6, s1
                  nop
                  lui          t3, 470504
                  andi         s2, t4, -591
                  c.nop
                  sltu         t4, gp, s11
                  c.subw       a4, a1
                  sraw         t0, t5, s5
                  bgeu         t2, t0, 240f
                  c.and        s1, s1
                  or           a4, a6, sp
                  sra          s0, t5, s7
                  add          a4, s11, s4
                  c.and        s1, a2
                  bltu         t3, t6, 239f
                  divuw        s9, a7, s2
                  c.add        t4, s5
                  div          sp, s9, a2
                  c.addiw      s0, -1
                  c.addiw      t3, 23
                  sraiw        s7, s1, 29
                  c.srai       a4, 1
                  addiw        a6, t1, -256
                  and          gp, s2, tp
                  nop
                  c.andi       a1, -1
                  c.addi4spn   s1, sp, 208
239:              c.addi4spn   a5, sp, 800
240:              mul          a5, sp, a3
                  srlw         a6, s6, gp
                  c.sub        a3, a0
                  lui          a3, 438234
                  mulw         ra, gp, s7
                  la           t0, amo_0+16 #start riscv_lr_sc_instr_stream_0
                  divuw        zero, t0, gp
                  c.or         s1, a1
                  srli         t6, s7, 40
                  slliw        s9, a7, 26
                  c.mv         s7, a3
                  mulhu        s9, a3, a2
                  lr.d.rl       s0, (t0)
                  mulhu        gp, zero, s9
                  c.addi4spn   s1, sp, 112
                  nop
                  auipc        a3, 51839
                  c.li         s2, -1
                  sc.w.aq       s9, s7, (t0) #end riscv_lr_sc_instr_stream_0
                  c.srai       a5, 25
                  sub          a7, a1, s6
                  c.addi4spn   s0, sp, 528
                  blt          s11, tp, 259f
                  c.addi16sp   sp, -16
                  auipc        sp, 908796
                  slli         sp, s1, 19
                  c.li         t4, 5
                  remw         t6, gp, zero
                  blt          s6, a6, 270f
                  srli         a3, ra, 2
                  bltu         t4, t0, 260f
                  addiw        sp, t0, -1050
                  or           s8, tp, s11
259:              divuw        t3, a4, a5
260:              c.srai       s0, 10
                  c.andi       a0, 17
                  sltiu        sp, s0, 128
                  srlw         s1, s10, t1
                  addi         s0, s3, 848
                  c.srli       s1, 22
                  srl          a3, t2, t2
                  sraw         s3, s3, ra
                  c.xor        a2, a2
                  addi         a7, ra, 1693
270:              c.li         a4, -1
                  addi         zero, s5, -1219
                  c.addw       s1, a2
                  slliw        a6, a1, 5
                  blt          gp, t3, 282f
                  c.li         s11, 3
                  srlw         s11, t0, t3
                  addi         t1, s3, -816
                  div          t4, t1, a5
                  srl          s9, a4, s8
                  addiw        a4, a6, 1269
                  mulh         a1, zero, zero
282:              or           a2, s3, t0
                  c.srli       s0, 16
                  slliw        s1, a4, 3
                  c.and        a4, a1
                  c.nop
                  c.addi16sp   sp, 64
                  sub          t6, s1, s3
                  srai         s6, t0, 12
                  c.addiw      a2, -1
                  mulhsu       s0, s6, s4
                  c.xor        a5, a4
                  c.addw       s0, s1
                  srliw        s3, t6, 15
                  c.slli       s5, 29
                  la           a7, amo_0+0 #start riscv_amo_instr_stream_0
                  la           tp, amo_0+0
                  amomaxu.d     s9, a2, (tp)
                  divuw        t4, s6, zero
                  sub          t0, a7, s6
                  amominu.w     a1, t6, (tp) #end riscv_amo_instr_stream_0
                  sub          a3, a2, sp
                  mul          t6, a5, t2
                  add          zero, ra, s5
                  sraw         ra, s0, s4
                  slti         s2, s3, -757
                  subw         t6, a7, a7
                  c.nop
                  slti         s6, s2, 618
                  sll          t4, s8, s6
                  nop
                  c.addi       a3, -1
                  c.subw       a2, a0
                  sltiu        zero, t6, -91
                  div          a1, t2, a1
                  sltu         a2, ra, s3
                  bltu         s8, s11, 328f
                  sllw         t0, s11, a7
                  bne          s2, s11, 324f
                  lui          a0, 345472
                  slt          a3, s4, t5
                  mulhu        a2, ra, tp
                  srliw        a7, gp, 25
                  add          s5, ra, t5
                  sub          a0, s1, a0
                  sra          sp, a2, s0
                  mulh         a7, t2, s11
                  srl          gp, a0, a1
                  slli         s4, s3, 52
324:              c.addiw      a2, -1
                  xori         s6, a0, -563
                  div          s7, a4, s1
                  c.srli       a3, 20
328:              addi         a7, a2, -2007
                  addiw        gp, a5, 581
                  bltu         s9, zero, 350f
                  c.li         s8, 12
                  slti         sp, a6, -358
                  c.xor        a3, a1
                  remu         a3, sp, s2
                  mulhsu       s7, s7, t2
                  lui          ra, 1042117
                  slli         a4, s2, 26
                  slliw        a0, s0, 1
                  addiw        s11, s3, -1600
                  c.srli       a5, 10
                  c.bnez       s0, 349f
                  remu         s2, a0, s10
                  remw         s4, t4, ra
                  bge          gp, sp, 359f
                  mulw         s6, s6, s9
                  c.andi       a0, 26
                  c.sub        s1, a1
                  slti         s3, a5, -642
349:              slti         a1, a2, -846
350:              nop
                  lui          t4, 612158
                  mulh         s11, s11, t0
                  mulh         s5, gp, zero
                  c.or         a1, a0
                  xor          t0, s0, t0
                  c.srai       a2, 17
                  mulh         s11, ra, zero
                  remw         t4, s10, s8
359:              c.lui        a6, 3
                  remuw        s11, s2, a2
                  sra          a1, a1, t4
                  divuw        t0, t0, s7
                  srl          t3, s7, a1
                  c.lui        s9, 29
                  c.srai       a1, 29
                  c.xor        a5, s1
                  slt          s5, a0, t6
                  slli         s7, a6, 16
                  divu         t1, t2, a0
                  c.addi4spn   s0, sp, 368
                  divw         s7, sp, tp
                  sraiw        tp, s10, 18
                  slliw        s1, t0, 8
                  sra          a6, s5, t4
                  c.add        t4, s1
                  mulhsu       s6, a6, ra
                  c.and        a0, a5
                  sllw         ra, s4, t0
                  ori          a4, s4, 268
                  ori          s9, s7, -1218
                  xor          s2, t6, s0
                  subw         s8, s10, t6
                  srliw        a2, t3, 19
                  c.lui        s9, 11
                  and          a1, a6, s9
                  c.addi16sp   sp, 320
                  c.andi       a5, 12
                  srlw         gp, zero, s6
                  addw         a5, t4, a0
                  remuw        ra, a7, a3
                  c.mv         ra, a6
                  c.srai       a2, 8
                  xor          a0, a6, a1
                  slli         s3, s11, 36
                  andi         t4, s0, 508
                  add          s0, a7, t3
                  divu         t6, zero, s2
                  addw         a3, a5, s11
                  divuw        a6, s2, s7
                  c.or         a4, a5
                  blt          t0, t3, 403f
                  rem          sp, ra, s3
403:              c.addiw      a4, -1
                  auipc        a1, 559123
                  remw         t6, s7, zero
                  c.bnez       a5, 423f
                  auipc        t6, 647003
                  beq          gp, zero, 424f
                  srlw         tp, sp, sp
                  c.addw       a2, a0
                  c.addi       s6, -1
                  c.addi4spn   a4, sp, 224
                  c.andi       a4, -1
                  sra          gp, a1, zero
                  c.mv         s0, t3
                  c.beqz       a2, 429f
                  srli         s8, sp, 25
                  slli         a7, t6, 32
                  bgeu         a0, zero, 426f
                  srliw        s11, t4, 28
                  rem          sp, s6, s5
                  xor          a1, t2, t6
423:              remw         s11, t4, t6
424:              sra          a5, s2, s8
                  addiw        a2, a3, -1811
426:              andi         zero, s7, 438
                  sll          gp, a3, a5
                  srli         a3, s4, 57
429:              c.li         s3, -1
                  sllw         s8, t5, a1
                  blt          gp, s4, 433f
                  div          s11, a6, a7
433:              div          s0, s3, a6
                  sll          t6, s10, s0
                  auipc        t3, 575504
                  c.addiw      sp, 10
                  lui          s4, 197693
                  slti         s7, a0, 704
                  slti         a2, gp, 297
                  or           s5, s3, zero
                  c.li         s0, 17
                  srli         a3, s4, 62
                  xor          s8, a6, s1
                  addw         a0, a2, a1
                  addiw        t1, a1, -1057
                  c.addi       ra, 22
                  sra          s8, s3, t0
                  bge          t5, s4, 466f
                  c.nop
                  c.or         s1, a0
                  srl          t4, zero, t6
                  c.mv         s9, tp
                  srli         t4, t4, 34
                  c.slli       s0, 23
                  divuw        ra, s2, t0
                  divuw        s0, t3, s1
                  slt          s0, a6, a6
                  c.addi       a4, 1
                  mulw         zero, a2, gp
                  bge          s1, t6, 475f
                  xori         s2, a7, 641
                  c.sub        s0, s0
                  c.li         a1, 10
                  mulhu        s5, s4, s0
                  sra          zero, a2, s3
466:              c.addiw      s0, -1
                  c.addiw      a6, 6
                  mulw         a2, t3, t0
                  c.andi       s0, -1
                  c.addw       a4, s0
                  addw         t1, a1, a5
                  bltu         s2, gp, 480f
                  c.li         s9, 20
                  c.add        a1, s6
475:              srlw         t0, s9, s4
                  slt          a6, s8, zero
                  lui          t1, 333588
                  add          a7, s1, s11
                  c.nop
480:              c.bnez       a3, 489f
                  or           a4, t3, s6
                  srai         gp, a3, 31
                  nop
                  c.beqz       a5, 503f
                  beq          t5, tp, 492f
                  c.bnez       s0, 506f
                  srlw         s0, a6, t2
                  c.mv         s11, s9
489:              c.xor        a4, s0
                  slliw        a4, zero, 4
                  divuw        tp, t4, s6
492:              sllw         s5, t3, a3
                  andi         gp, a4, -976
                  slliw        s2, t1, 24
                  c.addw       a2, a0
                  mulh         s11, t4, s8
                  bne          gp, s5, 505f
                  mulh         t6, t5, s10
                  sra          a4, gp, a2
                  addi         t0, t6, -524
                  subw         a4, gp, s10
                  c.bnez       a5, 522f
503:              mulhu        a2, a3, t3
                  c.and        a5, a0
505:              remu         ra, s11, t2
506:              xor          t6, t0, a3
                  sraw         tp, s7, gp
                  bge          t6, s8, 521f
                  ori          tp, s1, 1049
                  c.and        a4, s0
                  slti         tp, a2, 902
                  sraiw        t1, a3, 18
                  c.sub        s0, a3
                  c.slli       s2, 12
                  addiw        a6, a4, -1645
                  c.li         a4, -1
                  c.srli       a4, 13
                  c.addw       a4, s1
                  xori         ra, t5, 1470
                  mul          t1, a6, t3
521:              nop
522:              c.nop
                  c.addi16sp   sp, 208
                  addi         s8, a4, 1439
                  or           s9, a4, a6
                  sra          zero, t1, tp
                  c.lui        t0, 24
                  c.and        s1, s1
                  sll          t6, tp, s0
                  bgeu         s8, a6, sub_4_j6 #branch to jump instr
                  mulhsu       s2, t2, s10
                  mulw         s3, s1, s2
                  srai         sp, t6, 17
                  xor          s11, tp, sp
                  xor          gp, a2, t4
                  mul          a7, s5, tp
                  xori         s2, tp, -1465
sub_4_j6:         jal          s4, sub_5 #jump sub_4 -> sub_5
                  remw         s2, s0, t2
                  addiw        a3, a7, 1419
                  c.srai       a1, 24
                  bge          s5, a0, 552f
                  divw         s3, s8, sp
                  ori          t4, s2, -905
                  sraw         t6, a7, t6
                  xor          s2, t3, s11
                  remw         s1, a3, s6
                  c.beqz       s0, 540f
                  srlw         s3, t5, a2
540:              beq          a1, t3, 551f
                  and          s3, t5, sp
                  or           s1, t1, s4
                  srliw        a0, a0, 29
                  nop
                  auipc        a5, 771880
                  c.and        a5, a2
                  c.bnez       a0, 566f
                  beq          t4, a4, 552f
                  sraiw        zero, s11, 18
                  c.addi16sp   sp, 16
551:              srliw        a2, t1, 25
552:              srli         s6, a2, 32
                  mulw         a2, s0, s2
                  c.addiw      s3, 24
                  c.li         s9, 28
                  srlw         a2, a0, t2
                  slt          s0, t5, s4
                  lui          ra, 1017874
                  sllw         t1, a7, a2
                  c.andi       a5, -1
                  slti         s3, sp, 1091
                  c.addw       a5, s0
                  xori         s8, t1, 783
                  bgeu         t4, s8, 575f
                  mulhu        t1, a0, a0
566:              c.and        a0, a0
                  divu         a5, ra, s11
                  c.nop
                  mulhsu       t3, ra, t3
                  c.add        a0, s8
                  c.andi       a4, 18
                  sll          s9, s0, t2
                  srli         s4, a1, 17
                  div          t0, s1, s1
575:              addw         s9, ra, s11
                  or           a0, gp, tp
                  c.srli       a5, 14
                  slt          s1, t5, a2
                  sub          zero, a6, a4
                  c.li         s3, -1
                  c.addi4spn   s0, sp, 688
                  c.addw       s0, a5
                  mulw         s8, a2, t6
                  c.or         a2, a3
                  bltu         s7, s5, 593f
                  slti         t1, a7, -174
                  divuw        s6, a2, a5
                  srlw         a5, s6, s0
                  c.addi16sp   sp, -16
                  c.srai       a1, 27
                  blt          ra, ra, 604f
                  bne          s0, tp, 596f
593:              c.addi4spn   s0, sp, 384
                  c.sub        a3, a0
                  xori         a4, ra, -350
596:              c.addi       a0, -1
                  and          s0, t2, a2
                  remuw        t1, a7, s2
                  or           t0, s0, t1
                  srliw        a4, s9, 5
                  sub          a2, ra, t6
                  srli         a0, tp, 50
                  nop
604:              c.addi16sp   sp, 32
                  c.li         ra, 22
                  sll          sp, s2, a3
                  c.srai       a1, 10
                  add          a1, s0, a3
                  c.or         s1, a0
                  slt          a2, t0, s7
                  srli         t4, a5, 12
                  auipc        a0, 594708
                  c.sub        a4, a1
                  remuw        s4, s3, s6
                  sll          s9, tp, t0
                  c.addi       s8, 30
                  c.and        a3, a0
                  remuw        t0, a0, a6
                  slli         ra, a7, 35
                  c.nop
                  c.addiw      tp, -1
                  sltu         s8, t3, sp
                  srli         a0, a3, 24
                  mulhsu       s4, a0, t5
                  remu         s5, a3, s4
                  c.addw       a5, s0
                  divw         a3, t0, a1
                  or           a6, a6, s6
                  srliw        s9, a2, 21
                  subw         s3, s7, zero
                  sub          tp, s6, a6
                  addiw        a5, t6, -1564
                  bgeu         s2, s1, 644f
                  c.beqz       a5, 654f
                  c.add        a7, t2
                  subw         a3, gp, s2
                  c.addi4spn   a4, sp, 800
                  addw         t4, a4, s9
                  slt          s6, s4, s3
                  slti         a7, t0, 468
                  remw         s9, ra, a2
                  srai         gp, a2, 25
                  c.addw       a5, a0
644:              srl          tp, a5, s4
                  div          sp, a0, t1
                  c.add        a0, s3
                  c.and        a3, a2
                  remw         a0, t0, s2
                  c.srai       a4, 6
                  c.xor        a3, s1
                  c.and        a5, a0
                  srai         a6, t5, 30
                  slliw        s2, s6, 20
654:              c.bnez       a2, 667f
                  addi         s7, ra, 285
                  c.srai       a4, 25
                  slt          a6, t5, s5
                  subw         s5, s1, s7
                  c.srai       s0, 24
                  c.srai       a2, 1
                  c.srli       s0, 15
                  subw         zero, a5, s0
                  sraiw        tp, a0, 28
                  c.xor        a0, a3
                  remw         s7, a7, t3
                  divu         t0, s8, t2
667:              remuw        s9, a1, s8
                  mulw         s7, s11, s1
                  c.addw       a0, s1
                  slt          a6, gp, t0
                  divuw        s11, s1, zero
                  la           sp, region_0+1662 #start riscv_hazard_instr_stream_1
                  addiw        t6, gp, -1971
                  div          a3, s2, gp
                  lb           a3, -103(sp)
                  lb           t6, -207(sp)
                  addi         gp, t0, 1763
                  c.xor        a0, a3
                  lhu          t6, -26(sp)
                  lbu          a0, -167(sp)
                  ld           a0, -1222(sp)
                  subw         t0, t0, s2
                  slt          a0, a0, gp
                  sb           a0, -1049(sp)
                  addi         t6, a0, -1990
                  divuw        a0, a0, s2
                  c.add        s2, a0
                  remuw        a3, gp, t6
                  remuw        a3, a3, t0
                  or           a0, t0, a0
                  xori         gp, t6, 1328
                  lb           a3, 337(sp)
                  sb           gp, -349(sp)
                  sltu         a3, gp, a0
                  sb           a3, -306(sp)
                  lb           t6, -636(sp)
                  sh           a3, -1552(sp)
                  lbu          a3, -1391(sp)
                  divuw        gp, s2, t0
                  c.li         t0, -1
                  lbu          a3, 109(sp)
                  sw           gp, -1334(sp)
                  auipc        a3, 686523
                  c.slli       a3, 15
                  c.subw       a3, a3
                  and          a0, a3, t6
                  mul          a3, t6, t0
                  sb           t0, -1423(sp)
                  andi         t0, t0, 411
                  lb           a3, -1318(sp)
                  srliw        s2, gp, 18
                  addiw        gp, gp, -934
                  sb           t6, -367(sp)
                  slti         a3, t0, 365
                  lb           a3, -1115(sp)
                  slti         t6, t6, 1530
                  lbu          a3, -549(sp)
                  xor          t0, gp, s2
                  lhu          s2, -48(sp)
                  lbu          t6, -1234(sp)
                  lh           a0, -878(sp)
                  sb           t6, 323(sp)
                  sb           t6, -841(sp) #end riscv_hazard_instr_stream_1
                  bltu         sp, t3, 685f
                  nop
                  xor          gp, t2, t6
                  divu         s8, a5, a3
                  bne          t5, s10, 680f
                  divw         s2, zero, s2
                  c.lui        t6, 30
                  c.andi       a0, -1
680:              and          s9, t2, t2
                  sll          t3, a5, t1
                  nop
                  c.bnez       a1, 694f
                  div          s7, a7, tp
685:              sra          t1, s10, s6
                  addiw        s6, a4, 1159
                  xor          s0, gp, t3
                  sra          s7, t3, gp
                  divu         a7, s3, t5
                  mul          t3, s0, t3
                  c.addi16sp   sp, 16
                  bne          s3, a3, 700f
                  c.add        a5, a6
694:              bltu         s0, s2, 714f
                  bltu         s10, sp, 712f
                  srliw        t3, t3, 18
                  c.or         a4, a5
                  c.sub        a4, a3
                  beq          s3, s1, 701f
700:              auipc        a6, 951841
701:              bltu         a4, zero, 709f
                  srli         a0, gp, 43
                  c.subw       a1, a2
                  c.lui        s9, 2
                  sllw         s11, t5, zero
                  and          t1, ra, t3
                  slti         s3, a7, 334
                  or           t0, s3, s2
709:              add          a6, s11, ra
                  xori         ra, s0, 521
                  c.xor        s0, a5
712:              bne          t4, t3, 732f
                  c.addi16sp   sp, 336
714:              c.addw       a0, s1
                  c.addiw      a5, -1
                  and          tp, s5, a3
                  addw         s7, t6, zero
                  c.bnez       s1, 731f
                  remu         ra, s8, a6
                  add          a0, s5, a7
                  c.srli       a5, 22
                  mulw         sp, s7, t3
                  divuw        s8, s4, t2
                  srli         ra, a3, 13
                  srlw         s4, t4, a7
                  div          a3, s10, s10
                  ori          s4, sp, -1153
                  slli         t4, s8, 7
                  c.andi       a5, -1
                  bne          s4, t2, 738f
731:              c.mv         s11, t0
732:              xor          t1, s7, ra
                  slti         s1, a3, -959
                  lui          a1, 644766
                  bge          s11, a4, 755f
                  sltiu        a3, s2, -17
                  mulhu        s4, t1, zero
738:              bgeu         t6, t1, 740f
sub_4_5:          jal          s4, 6f
0:                c.j          18f
1:                c.j          16f
2:                jal          ra, 8f
3:                jal          t1, 2b
4:                c.j          9f
5:                jal          t1, 23f
6:                jal          ra, 17f
7:                jal          ra, 4b
8:                c.j          5b
9:                jal          ra, 10f
10:               jal          ra, 13f
11:               jal          t1, 12f
12:               c.j          21f
13:               c.j          19f
14:               jal          ra, 3b
15:               jal          s7, 22f
16:               jal          ra, 7b
17:               c.j          11b
18:               c.j          14b
19:               c.j          24f
20:               jal          gp, 1b
21:               jal          ra, 0b
22:               jal          ra, 20b
23:               jal          t1, 15b
24:               c.j          25f
25:               c.j          26f
26:               sll          s11, a6, a4
                  bgeu         s5, ra, 759f
740:              subw         a7, s9, s10
                  ori          s4, a7, -1961
                  addiw        a3, s10, 568
                  srl          zero, t4, t6
                  c.nop
                  bne          s4, t2, 764f
                  slliw        s11, s2, 17
                  remw         s6, a7, a7
                  srl          a6, s5, t0
                  bne          s2, s4, 762f
                  c.li         a1, 7
                  blt          t1, ra, 767f
                  c.addiw      t1, 20
                  sraiw        s1, s10, 25
                  subw         s0, s9, t4
755:              slt          s4, s8, t4
                  mulh         a0, a0, a3
                  slti         a1, t6, -898
                  sraiw        s9, s10, 26
759:              nop
                  slt          t3, a1, s9
                  mulw         s1, zero, t3
762:              c.beqz       s0, 767f
                  c.add        s9, a6
764:              srlw         s5, a0, sp
                  bne          t4, zero, 767f
                  mulhsu       a1, s0, t4
767:              mul          a6, a5, s10
                  sltiu        zero, a5, -1939
                  ld           s4, 8(t2)
                  addiw        s7, t6, 1610
                  addi         t2, t2, 80
                  or           s6, t6, t4
1365:             addi x1, x20, 0
1365:             c.jalr x1
sub_5:            div          s1, t4, gp
                  bne          s9, a3, sub_5_stack_p
                  remw         s8, s9, s7
sub_5_stack_p:    addi         t2, t2, -16
                  c.nop
                  remuw        s11, tp, a0
                  remuw        s9, a1, a6
                  sub          s5, s1, s0
                  slti         t4, a7, 784
                  sd           s4, 8(t2)
                  mulhsu       s3, s3, gp
                  la           sp, region_0+1311 #start riscv_hazard_instr_stream_1
                  slliw        a7, a7, 8
                  lbu          a0, -88(sp)
                  c.nop
                  lbu          a7, -158(sp)
                  lw           a3, 129(sp)
                  lui          s3, 2145
                  remu         a6, a7, a3
                  divu         a3, a0, a7
                  c.andi       a4, -1
                  add          a4, a3, a6
                  mulh         s3, a0, a4
                  remw         a6, a6, a6
                  lh           a7, 137(sp)
                  c.mv         a3, s3
                  c.lui        a6, 13
                  sw           a6, -107(sp)
                  lhu          a7, 145(sp)
                  c.addi       a3, -1
                  mulhsu       a7, a6, a4
                  nop
                  or           a4, a0, a6
                  lhu          a4, 219(sp)
                  xori         a0, a4, -1667
                  sraiw        a0, a3, 14
                  add          a3, a0, s3
                  slt          s3, s3, a7
                  div          a4, a7, a7
                  lb           a6, 24(sp)
                  sll          a0, a4, a0
                  sub          a4, a6, a4
                  c.srai       a4, 28
                  sll          a7, a4, a7
                  sh           a3, -111(sp)
                  lb           a3, -73(sp)
                  xori         a4, a4, -834
                  remw         a3, a6, a7
                  lb           a7, 0(sp) #end riscv_hazard_instr_stream_1
                  la           s5, amo_0+0 #start riscv_amo_instr_stream_0
                  la           t3, amo_0+0
                  amoor.d.aq    s6, s7, (t3)
                  amoor.d.aq    a5, s8, (t3) #end riscv_amo_instr_stream_0
                  la           sp, region_1+1719 #start riscv_load_store_hazard_instr_stream_1
                  lb           gp, -36(sp)
                  xori         a3, t1, 1962
                  sb           t0, -36(sp)
                  slli         t1, a7, 58
                  slt          s1, t1, a2
                  lb           a0, 18(sp)
                  c.add        gp, a3
                  lb           gp, 8(sp)
                  sb           a3, -33(sp)
                  sh           s7, -5(sp)
                  sb           a6, -5(sp)
                  lbu          s2, 2(sp)
                  c.nop
                  sub          t3, t1, a0
                  sb           s0, -32(sp)
                  sb           t3, -34(sp)
                  lbu          s1, -34(sp)
                  addi         a2, t2, 1023
                  lbu          s11, -34(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           t0, region_0+218 #start load_store_instr_stream_1
                  la           a5, region_1+740 #start load_store_instr_stream_0
                  sb           t2, 5(a5)
                  lb           s4, 1(a5)
                  lhu          gp, -164(t0)
                  lb           ra, -1(a5)
                  sw           t4, 1390(t0)
                  lb           s8, -15(a5)
                  lbu          s5, 793(t0)
                  lbu          s5, 286(t0)
                  lh           s7, 1294(t0)
                  sw           s2, 12(a5)
                  lb           a4, -11(a5)
                  sh           s8, 1700(t0)
                  sb           sp, -1(a5)
                  sb           s0, -7(a5)
                  sb           s9, 1771(t0)
                  sb           sp, -9(a5)
                  lbu          s5, -28(t0)
                  sb           t6, -9(t0) #end load_store_instr_stream_1
                  lbu          a7, -12(a5) #end load_store_instr_stream_0
                  la           ra, region_0+1415 #start load_store_instr_stream_3
                  la           sp, region_0+514 #start load_store_instr_stream_4
                  la           gp, region_0+1375 #start load_store_instr_stream_2
                  lb           a6, -142(gp)
                  lb           a2, -142(gp)
                  lb           s2, 104(gp)
                  lb           a4, 36(ra)
                  sh           t1, -63(ra)
                  la           s5, region_0+1306 #start load_store_instr_stream_1
                  la           a7, region_0+1402 #start load_store_instr_stream_0
                  lb           a3, 509(s5)
                  lbu          t0, -254(gp)
                  lbu          s8, 667(s5)
                  lb           a2, 37(a7)
                  lw           s6, -63(ra)
                  sb           t0, 0(sp)
                  lbu          s6, -108(gp)
                  sb           t3, 255(s5)
                  lhu          s1, 220(s5)
                  lbu          a3, -253(gp)
                  lbu          s7, -22(gp)
                  lb           t0, 42(a7)
                  lb           a1, -44(ra)
                  lbu          a1, 9(sp)
                  lb           s2, 213(gp)
                  lbu          a3, 3(sp)
                  lbu          a0, 22(ra)
                  lbu          t3, -1051(s5)
                  lwu          a2, 225(gp)
                  lhu          s3, 26(a7)
                  sb           a0, -11(sp)
                  lh           s2, 610(s5)
                  lb           s9, -6(sp) #end load_store_instr_stream_4
                  lbu          t1, -403(s5)
                  lhu          a1, -119(gp) #end load_store_instr_stream_2
                  sb           a3, 159(s5)
                  lb           t0, 8(ra) #end load_store_instr_stream_3
                  sb           sp, 5(a7)
                  lb           s11, -1177(s5) #end load_store_instr_stream_1
                  sh           s11, -32(a7) #end load_store_instr_stream_0
                  la           s8, amo_0+32 #start riscv_lr_sc_instr_stream_1
                  sllw         s9, t5, t4
                  lui          s5, 686229
                  divw         t0, s3, a7
                  divuw        a4, ra, a2
                  addw         s2, a4, tp
                  auipc        s9, 173465
                  lr.w.aq       a7, (s8)
                  mulhu        s11, zero, a0
                  c.addi16sp   sp, 80
                  divw         sp, s2, gp
                  sc.d.aq       s5, a7, (s8) #end riscv_lr_sc_instr_stream_1
                  addi         s2, zero, 10 #init loop 1 counter
                  addi         a3, zero, -14 #init loop 1 limit
sub_5_11_1_t:     ori          t3, t2, -1646
                  addi         s2, s2, -4 #update loop 1 counter
                  addi         a2, zero, -5 #init loop 0 counter
                  addi         s4, zero, 20 #init loop 0 limit
                  sraw         a6, s2, a3
sub_5_11_0_t:     and          a5, zero, t5
                  addi         a2, a2, 5 #update loop 0 counter
                  bltu         a2, s4, sub_5_11_0_t #branch for loop 0
                  bne          s2, a3, sub_5_11_1_t #branch for loop 1
                  c.andi       a5, -1
sub_5_5:          jal          s4, 0f
0:                jal          t1, 5f
1:                c.j          2f
2:                c.j          6f
3:                c.j          8f
4:                jal          ra, 1b
5:                c.j          7f
6:                jal          ra, 9f
7:                jal          t1, 4b
8:                jal          ra, 10f
9:                jal          t1, 3b
10:               srli         a3, a6, 53
                  la           s7, region_1+1930 #start riscv_load_store_rand_instr_stream_0
                  lh           s5, -100(s7)
                  slli         gp, s7, 63
                  srai         t6, tp, 56
                  sb           a4, -200(s7)
                  c.sub        a3, a1
                  lb           ra, -71(s7)
                  lb           gp, 30(s7)
                  sw           gp, -126(s7)
                  lbu          t0, -231(s7)
                  c.subw       a2, a3
                  sh           s11, -156(s7)
                  sraw         t4, t0, t4
                  lh           a0, -228(s7)
                  mulhsu       s11, a0, s8
                  srlw         s11, t1, s0
                  sh           s4, 60(s7)
                  lbu          s1, -57(s7)
                  lb           t3, 33(s7)
                  lbu          s4, -103(s7)
                  lw           a4, -114(s7)
                  slliw        s11, zero, 2
                  lh           t4, -72(s7)
                  sh           a2, -60(s7)
                  lh           s9, -116(s7)
                  lbu          a0, -151(s7)
                  sb           s9, -133(s7)
                  lhu          a2, 64(s7)
                  mulw         s0, ra, t0
                  ld           a2, 6(s7)
                  lb           s2, 38(s7)
                  sb           s4, 26(s7)
                  c.addi       s9, 8
                  slt          a4, s11, s2
                  sh           a3, -188(s7)
                  lb           s5, -120(s7)
                  lb           a6, -153(s7)
                  lwu          t6, -202(s7)
                  ori          s9, a5, -1973
                  c.addw       a2, a0
                  lbu          a1, 39(s7)
                  srli         ra, s8, 55
                  c.slli       s3, 12
                  sb           a7, -203(s7)
                  lbu          a6, -43(s7) #end riscv_load_store_rand_instr_stream_0
                  la           s7, region_0+527 #start riscv_hazard_instr_stream_0
                  sb           t3, 473(s7)
                  c.or         a4, a5
                  sh           t3, 1167(s7)
                  sraw         t3, s3, s3
                  sb           a5, 915(s7)
                  lb           s1, 40(s7)
                  andi         a4, a3, -1674
                  nop
                  srlw         s3, s1, a4
                  lh           s1, 545(s7)
                  ori          a3, a4, 1148
                  lw           t3, -27(s7)
                  remu         a5, s1, t3
                  sb           a4, 102(s7)
                  lbu          a3, -373(s7)
                  lbu          a4, -36(s7)
                  remuw        t3, t3, a3
                  slliw        a3, s1, 0
                  remuw        a5, a3, a4
                  sra          a4, s1, s3
                  or           a4, t3, t3
                  lhu          s1, 431(s7)
                  auipc        s3, 614421
                  c.sub        a4, a3
                  lhu          t3, 1307(s7)
                  c.slli       s3, 22
                  sb           a5, 1001(s7)
                  auipc        a3, 261230
                  sraw         a5, s3, t3
                  slti         a3, a5, -828
                  sltu         s1, a4, t3
                  xori         s3, a4, 498
                  sh           s1, 43(s7)
                  lbu          t3, 1115(s7)
                  sb           a3, 334(s7)
                  divuw        a4, s3, t3
                  or           s3, a3, t3
                  sb           s1, 814(s7)
                  sh           t3, 1119(s7)
                  add          a3, s3, a4
                  remuw        s3, a4, t3
                  lb           a4, 344(s7)
                  sb           s1, 1468(s7) #end riscv_hazard_instr_stream_0
                  addi         s0, zero, 7 #init loop 1 counter
                  sltu         a2, a6, ra
                  addi         t6, s9, -1210
                  div          s7, a4, a4
                  c.srai       a0, 1
                  addi         s2, zero, -8 #init loop 1 limit
                  srai         a2, s7, 63
sub_5_10_1_t:     addiw        a4, s2, -1645
                  addi         s0, s0, -5 #update loop 1 counter
                  xori         a1, tp, 1966
                  addi         a5, zero, -9 #init loop 0 counter
                  sub          a4, s11, zero
                  srai         s6, s11, 19
                  addi         zero, zero, 0 #init loop 0 limit
                  mulhsu       a1, t0, zero
                  lui          a6, 364811
                  slt          ra, s2, t4
                  remu         s9, s8, s3
                  div          s3, a1, s1
sub_5_10_0_t:     c.addw       a4, a3
                  sraw         s6, s0, t0
                  addi         a5, a5, 9 #update loop 0 counter
                  auipc        a6, 592988
                  mulh         tp, t4, a2
                  c.addi16sp   sp, -16
                  c.or         a0, a3
                  sra          s11, s4, zero
                  c.beqz       a5, sub_5_10_0_t #branch for loop 0
                  slli         tp, a4, 44
                  sllw         s11, t4, a3
                  mulhsu       ra, s10, s6
                  c.srai       s1, 17
                  beq          s0, s2, sub_5_10_1_t #branch for loop 1
                  c.srai       a2, 13
                  la           tp, region_1+87 #start riscv_load_store_hazard_instr_stream_0
                  lh           t4, 23(tp)
                  lhu          t3, 23(tp)
                  sh           t1, 23(tp)
                  lhu          s0, 23(tp)
                  sb           a4, -44(tp)
                  sb           s5, 26(tp)
                  lb           s5, 26(tp)
                  lb           a4, 26(tp)
                  lbu          s7, 26(tp)
                  lb           s4, 26(tp)
                  sb           a3, 26(tp)
                  lbu          s3, 26(tp)
                  lbu          s2, 26(tp)
                  addi         s7, s1, -622
                  sb           tp, 26(tp)
                  lb           s9, 26(tp)
                  lbu          a3, 0(tp)
                  lbu          a3, 0(tp)
                  lhu          zero, 47(tp)
                  sb           t2, 20(tp) #end riscv_load_store_hazard_instr_stream_0
                  la           s4, region_1+1954 #start load_store_instr_stream_1
                  la           s7, region_1+796 #start load_store_instr_stream_3
                  la           s0, region_1+1620 #start load_store_instr_stream_0
                  lb           s5, -161(s7)
                  la           t6, region_1+1885 #start load_store_instr_stream_4
                  sw           a1, -32(s7)
                  la           s6, region_1+1831 #start load_store_instr_stream_2
                  lhu          a5, 55(s6)
                  sb           a1, -186(s4)
                  lbu          s1, 128(s6)
                  sb           sp, -251(s4)
                  lbu          s8, -231(s7)
                  lbu          zero, -195(t6)
                  lb           a0, -173(s4)
                  lb           tp, 108(s6)
                  lbu          a5, 237(s0)
                  sh           a3, -13(s6)
                  lb           t3, 247(s0)
                  sb           gp, -51(s0)
                  lb           t1, -168(s6)
                  lbu          t3, 114(t6)
                  lbu          sp, 105(s7)
                  lbu          a6, -161(s4)
                  sw           t6, -235(s6)
                  lbu          t4, -45(s4)
                  lb           a5, -120(s6)
                  sb           a4, -67(s4)
                  sh           a3, -88(s4)
                  lb           a2, 133(s7)
                  lb           s5, -153(s7)
                  sw           s7, -3(s6)
                  sb           s7, -132(t6)
                  lb           t4, 77(s7)
                  lb           a6, 118(s6)
                  sb           ra, -133(s0)
                  lb           gp, 227(s7)
                  lbu          sp, -152(t6)
                  sb           s2, -152(s4)
                  lb           a0, 22(s7)
                  lb           a0, -185(s4)
                  lb           t4, -52(s0)
                  lbu          s11, -199(s7) #end load_store_instr_stream_3
                  sh           sp, -29(t6) #end load_store_instr_stream_4
                  lh           s11, 8(s4) #end load_store_instr_stream_1
                  lbu          s11, 35(s6) #end load_store_instr_stream_2
                  sh           tp, 78(s0) #end load_store_instr_stream_0
                  la           sp, region_0+48 #start riscv_load_store_rand_instr_stream_1
                  sb           a2, 55(sp)
                  c.add        a1, gp
                  slti         a2, zero, 712
                  sraw         s9, t4, s8
                  mulhsu       tp, t3, a6
                  lbu          tp, 41(sp)
                  lb           a7, -39(sp)
                  lui          tp, 436788
                  sb           s9, 13(sp)
                  sb           a7, 29(sp)
                  mulhsu       a1, s9, s7
                  sltiu        s7, t1, 430
                  sltu         s2, s5, a2
                  lb           t3, -43(sp)
                  c.sdsp       a1, 32(sp)
                  lh           a4, -34(sp)
                  mulhu        t3, s1, a0
                  c.nop
                  c.add        a1, s3
                  c.lui        s2, 28
                  srliw        t6, s11, 10
                  lbu          a5, -45(sp)
                  xori         a5, a7, -543
                  lbu          tp, 6(sp)
                  c.add        s7, s2
                  sb           s10, 33(sp)
                  andi         s2, t0, 1907
                  c.ldsp       a7, 40(sp)
                  lb           a4, -1(sp)
                  sb           t6, 50(sp)
                  sb           a7, -42(sp)
                  lb           s11, -32(sp)
                  lh           s9, -30(sp)
                  mulw         t3, s2, a7
                  remw         s6, s1, s11
                  srli         s5, s9, 39
                  lbu          tp, 13(sp)
                  sb           s11, -11(sp)
                  lb           a5, 33(sp)
                  mulhsu       s1, t4, a0
                  sh           tp, 6(sp)
                  mulh         ra, tp, s9
                  c.lwsp       s6, 60(sp)
                  nop
                  lbu          s11, 45(sp)
                  lbu          t3, 51(sp)
                  lhu          a1, -14(sp)
                  lbu          s1, -5(sp)
                  lbu          s0, 11(sp)
                  mulhu        s9, t0, s11
                  lbu          a4, -15(sp)
                  sw           a1, -44(sp) #end riscv_load_store_rand_instr_stream_1
                  la           t1, amo_0+24 #start riscv_amo_instr_stream_1
                  la           a4, amo_0+56
                  la           s7, amo_0+24
                  amoand.w      s11, zero, (a4)
                  amoand.w      a5, a5, (s7)
                  sub          s5, s0, s4
                  amominu.w.aq  s11, s8, (s7)
                  amominu.d.rl  a0, t3, (t1) #end riscv_amo_instr_stream_1
                  la           s4, amo_0+48 #start riscv_lr_sc_instr_stream_0
                  c.li         t1, -1
                  mul          s2, a0, s7
                  mulw         zero, a7, t3
                  c.xor        a1, a3
                  sllw         t0, s6, sp
                  slti         a3, s5, 1998
                  subw         s8, a1, s1
                  remw         s1, s6, t0
                  c.addiw      a5, -1
                  c.mv         t1, s8
                  lr.d.aq       tp, (s4)
                  c.mv         s9, a7
                  c.addiw      sp, 27
                  div          s8, t3, t2
                  sc.d.rl       s11, s2, (s4) #end riscv_lr_sc_instr_stream_0
                  c.andi       a5, 11
                  andi         s6, a2, 1259
                  slli         a7, s7, 55
                  c.xor        a0, a4
                  srai         s4, a7, 12
                  c.addi16sp   sp, -16
                  sub          a6, a7, ra
                  lui          ra, 138002
                  c.or         s0, a5
                  srai         t1, a4, 4
                  c.addi16sp   sp, -16
                  remuw        s11, s4, gp
                  ori          t1, a2, -188
                  mulh         a1, t2, a3
                  andi         a5, t1, -931
                  sltiu        s6, a1, -1142
                  c.addi4spn   s1, sp, 640
                  bgeu         sp, zero, 34f
                  c.xor        s0, s0
                  c.add        gp, t2
                  c.nop
                  addw         a5, t2, ra
                  c.sub        a1, a2
                  c.andi       a4, -1
                  mulhu        s0, t1, t1
                  c.addi16sp   sp, 48
                  or           a4, sp, t6
                  remu         s5, s7, t2
                  slli         s7, s0, 13
                  divu         s3, a4, gp
                  bgeu         zero, a6, 50f
                  sub          sp, ra, s9
                  c.bnez       s1, 44f
                  c.srai       a2, 8
34:               slt          gp, sp, s10
                  slliw        a2, a1, 4
                  c.and        a1, a0
                  c.addi16sp   sp, 64
                  sltiu        a0, t1, 1785
                  c.mv         s6, a2
                  bgeu         t2, s8, 49f
                  lui          s0, 907231
                  sllw         a4, t0, s11
                  mulhsu       a6, s1, t0
44:               slli         t0, s7, 12
                  sra          gp, t1, s10
                  c.slli       t1, 2
                  subw         a0, s7, s6
sub_5_4:          jal          s4, 6f
0:                jal          ra, 15f
1:                jal          t1, 12f
2:                jal          ra, 11f
3:                c.j          8f
4:                c.j          19f
5:                jal          ra, 17f
6:                c.j          5b
7:                jal          ra, 18f
8:                jal          ra, 16f
9:                jal          s9, 21f
10:               jal          ra, 0b
11:               c.j          3b
12:               c.j          4b
13:               jal          ra, 2b
14:               jal          s6, 7b
15:               c.j          14b
16:               jal          ra, 9b
17:               jal          ra, 20f
18:               c.j          13b
19:               c.j          10b
20:               jal          ra, 1b
21:               mulhu        s5, t2, s7
                  sllw         s4, s3, s7
49:               remw         s1, t3, s7
50:               bne          a7, sp, 52f
                  c.mv         a5, a5
52:               lui          s6, 247578
                  c.subw       a0, a0
                  c.addi4spn   a0, sp, 544
                  xori         t3, ra, -1200
                  andi         a2, s6, 884
                  c.sub        a5, a2
                  remuw        sp, a2, a7
                  c.slli       a3, 12
                  addw         s6, s9, t2
                  mulhu        t4, t1, s5
                  lui          s9, 458259
                  beq          s0, a2, 74f
                  bge          s8, s2, 74f
                  divw         s7, s0, s1
                  and          s5, a0, s0
                  divw         sp, s5, a3
                  beq          s7, t3, 77f
                  sraiw        a4, a6, 17
                  addi         a7, a1, -671
                  c.sub        a3, s0
                  rem          s11, sp, a6
                  c.sub        a2, a1
74:               c.xor        a3, a0
                  srli         t6, a5, 20
                  addi         a6, a1, 19
77:               c.addi4spn   a4, sp, 112
                  subw         a7, s7, t1
                  or           s11, a3, a1
                  andi         sp, a3, 946
                  beq          s8, a6, 89f
                  lui          t3, 727226
                  beq          tp, s9, 92f
                  sll          zero, a7, t3
                  mulw         s6, s0, s10
                  remu         gp, ra, t6
                  c.andi       a1, -1
                  sub          s4, t0, a5
89:               addiw        s3, s6, -249
                  c.addiw      s3, -1
                  bge          a1, a2, 93f
92:               rem          s4, s5, s6
93:               slt          s11, s6, a5
                  blt          s3, s0, 97f
                  sub          sp, s9, s0
                  mulhsu       gp, s9, s10
97:               c.srli       s0, 11
                  sll          s4, a1, t6
                  c.addiw      a2, 7
                  c.li         s6, -1
                  c.sub        a5, a3
                  c.and        a4, a1
                  c.and        a4, s1
                  c.srli       a1, 30
                  c.nop
                  slti         a2, a1, 395
                  slti         t6, gp, 657
                  mulh         a4, a2, s10
                  mul          a6, t6, s7
                  subw         a0, gp, zero
                  lui          s0, 398585
                  lui          sp, 87586
                  c.xor        s1, s0
                  slliw        s2, t0, 10
                  divw         t3, ra, t6
                  c.or         a3, s0
                  c.xor        a2, a3
                  c.subw       a0, a3
                  bge          s6, s4, 123f
                  sllw         t6, s4, zero
                  sraw         s9, s7, t5
                  c.addiw      a4, 8
123:              remu         s9, a5, s6
                  xor          a1, a7, t2
                  c.lui        gp, 27
                  remw         s11, zero, sp
                  xor          s5, a6, s7
                  slliw        ra, s7, 16
                  c.addiw      t1, -1
                  divuw        a5, gp, s5
                  bgeu         s6, a2, 141f
                  mulhsu       s0, t6, t3
                  c.or         a1, a1
                  c.lui        ra, 9
                  andi         a3, a6, 1518
                  c.bnez       s1, 153f
                  c.addi4spn   a2, sp, 384
                  nop
                  c.sub        a0, a4
                  c.mv         t1, a6
141:              c.andi       a1, -1
                  sltiu        a5, a4, 1405
                  c.xor        s1, a5
                  c.andi       a2, -1
                  c.addw       a0, a4
                  sraiw        a6, s0, 29
                  sub          s4, a7, s10
                  srai         a6, t0, 55
                  sltiu        s11, s10, -1444
                  srai         ra, s6, 58
                  sltu         t6, s2, s2
                  mulhu        t0, s6, a2
153:              sltiu        a6, a7, -987
                  c.li         a4, -1
                  remu         t4, s7, a0
                  mulhsu       t0, ra, t2
                  c.addi4spn   a3, sp, 128
                  remu         sp, a5, s10
                  srliw        a1, a5, 4
                  lui          s4, 557146
                  srliw        a7, a5, 19
                  c.xor        s1, a4
                  ori          s9, t5, -1643
                  subw         t3, gp, t4
                  c.bnez       a5, 183f
                  c.slli       s0, 20
                  c.srli       a0, 10
                  and          a3, a5, a1
                  c.addi4spn   s0, sp, 480
                  srai         s1, s1, 58
                  slti         s6, tp, 1727
                  mulhu        a7, a4, s3
                  bge          t3, a4, 188f
                  srl          a1, t3, a6
                  div          s9, a2, s2
                  c.slli       a4, 3
                  addw         a3, tp, s4
                  subw         t6, tp, sp
                  bge          t4, sp, 180f
180:              divu         s5, s8, a7
                  srl          s11, t3, gp
                  blt          a4, a4, 188f
183:              addw         a2, s1, s3
                  c.addiw      s5, 5
                  and          gp, s4, a1
                  sllw         s3, s6, s1
                  mulw         tp, a2, s5
188:              addi         t1, s0, -1347
                  or           s5, a0, t2
                  srli         zero, s2, 47
                  c.addiw      gp, 25
                  slti         a1, s1, 681
                  srli         ra, s8, 63
                  c.mv         ra, s4
                  auipc        s4, 599437
                  slliw        s1, s8, 2
                  c.addi       a3, -1
                  c.addi16sp   sp, 240
                  div          s2, s10, t4
                  sltiu        s5, a7, -1914
                  sllw         s0, s1, s7
                  add          s1, a4, s11
                  xor          a1, s0, zero
                  c.or         a2, a5
                  beq          t3, tp, 223f
                  c.or         a1, a1
                  slti         zero, tp, 1411
                  srli         t0, s7, 37
                  c.andi       s0, -1
                  sltu         sp, t5, t5
                  sll          a7, a1, s9
                  divuw        a0, t4, a0
                  mulhsu       sp, s1, a0
                  c.lui        s2, 5
                  c.lui        gp, 29
                  rem          t3, a3, t0
                  andi         s8, a2, 110
                  sltu         a3, s8, s2
                  subw         t0, s4, sp
                  sllw         a2, a5, a5
                  srliw        tp, gp, 7
                  nop
223:              addi         a1, a4, 1730
                  c.srai       s0, 10
                  bgeu         a0, t5, 241f
                  c.srli       a3, 2
                  bge          s3, s3, 246f
                  subw         s0, a2, s3
                  srliw        t3, s1, 8
                  addi         ra, s7, 568
                  c.sub        a4, s0
                  sraw         s0, s9, t4
                  nop
                  andi         t0, t2, 161
                  c.and        a2, a5
                  xor          s5, s7, ra
                  sllw         a7, a4, s4
                  rem          s7, s1, s7
                  srl          a0, s9, t1
                  remuw        t4, s8, a6
241:              srai         t0, s6, 43
                  xori         a3, tp, 304
                  slli         s0, s11, 26
                  beq          s10, tp, 247f
                  sltiu        t1, s0, -45
246:              c.add        a6, s8
247:              srli         a7, t6, 28
                  remw         s3, a6, t3
                  lui          s2, 552724
                  blt          s0, s11, 256f
                  blt          a5, gp, 264f
                  c.lui        s6, 11
                  slt          s0, tp, s0
                  or           s5, t2, s2
                  nop
256:              or           a2, t3, sp
                  mulhsu       tp, t6, t1
                  c.addi4spn   a1, sp, 176
                  c.mv         s9, a6
                  c.subw       a2, s0
                  srai         s2, ra, 4
                  mul          t4, s4, gp
                  sub          gp, gp, s3
264:              sltiu        a5, a6, -1819
                  add          s4, a1, t6
                  srai         zero, t4, 19
                  addiw        s0, s6, 1358
                  bgeu         t3, s4, 270f
                  sraiw        zero, s5, 30
270:              slli         t1, a3, 55
                  mul          a1, s7, s5
                  bne          sp, zero, 284f
                  mul          s0, sp, s2
                  bgeu         t2, t6, 276f
                  slti         s0, s2, 2039
276:              sltiu        a2, s7, 1678
                  c.add        a0, s3
                  add          s8, a3, s10
                  addw         t1, s3, t0
                  rem          s0, t0, a3
                  addw         a6, s3, s7
                  srliw        t0, s7, 26
                  slti         a1, s7, 742
284:              divu         a0, sp, s4
                  slt          a7, t5, s7
                  auipc        s4, 580068
                  c.srai       s1, 31
                  bne          s9, s7, 297f
                  remu         t4, s1, s10
                  c.addiw      a4, 25
                  subw         s7, s4, s8
                  sll          s11, s6, t0
                  divu         sp, gp, tp
                  blt          s10, s7, 300f
                  slti         s5, a4, -865
                  c.addi4spn   a1, sp, 32
297:              sltu         s0, s3, a4
                  remw         a0, s7, s2
                  xori         a7, s10, -884
300:              addw         sp, s8, s6
                  slliw        t6, t0, 26
                  c.subw       a3, a1
                  sraiw        t1, t6, 16
                  mulw         t1, t6, s2
                  mulhu        t3, s2, a0
                  c.and        a1, s0
                  slliw        s9, sp, 23
                  slti         a7, a1, 1055
                  sll          s0, t5, gp
                  mulw         t6, ra, s3
                  sltiu        sp, a5, 1633
                  lui          t0, 195643
                  ori          s2, s5, 870
                  c.subw       a2, a4
                  auipc        a4, 654307
                  bltu         a7, t2, 318f
                  c.li         s0, 4
318:              addiw        t1, s2, -1539
                  c.mv         s6, s1
                  rem          a3, sp, t4
                  slli         a2, s7, 62
                  divuw        s7, s7, s10
                  sllw         tp, a3, t4
                  mul          t1, s9, a1
                  addw         s5, s4, t5
                  c.mv         s9, s3
                  c.sub        a2, s1
                  mul          s3, gp, s1
                  c.lui        a6, 9
                  c.sub        a2, s0
                  c.addi       a0, -1
                  remuw        a2, s8, a6
                  sltu         zero, s5, s0
                  c.nop
                  srliw        a7, sp, 9
                  subw         gp, t5, a1
                  sll          t4, t5, s1
                  c.mv         gp, s11
                  c.subw       a4, a0
                  bgeu         t6, s2, 346f
                  c.addw       a0, a4
                  bgeu         s11, a5, 351f
                  sraiw        s1, gp, 24
                  div          s4, s8, t1
                  c.srli       a4, 3
346:              slli         s3, a0, 47
                  divuw        a2, a7, t0
                  c.subw       a2, a4
                  ori          a7, a2, -1795
                  c.srli       s1, 6
351:              c.addi       sp, -1
                  auipc        ra, 217025
                  c.and        s0, a3
                  sll          t1, t3, s4
                  c.add        a7, t5
                  andi         tp, s7, 653
                  xor          a1, s3, a2
                  blt          t2, sp, 361f
                  remw         a0, s5, t4
                  c.slli       t0, 2
361:              c.addw       s0, a1
                  bgeu         zero, s5, 371f
                  srlw         t1, a4, t1
                  sra          s1, tp, tp
                  lui          zero, 867361
                  remuw        sp, a5, t5
                  rem          a3, s7, t0
                  xori         a5, t0, -184
                  auipc        a1, 896730
                  srliw        s2, s3, 8
371:              bge          a6, a1, 380f
                  c.srli       s0, 26
                  mulhu        a3, s0, a3
                  c.srai       a3, 19
                  divuw        s1, tp, s11
                  sra          a1, ra, a1
                  nop
                  srlw         s0, a0, s3
                  addi         s5, a4, -666
380:              and          t6, t2, s2
                  c.xor        a5, a5
                  c.addw       s1, a3
                  c.li         t0, 7
                  remuw        tp, a5, s8
                  bgeu         a1, sp, 397f
                  mulw         t0, t4, a7
                  c.addi       a4, -1
                  sll          t1, t5, s1
                  auipc        t4, 882098
                  c.srai       a2, 26
                  slti         a5, a7, 307
                  sraiw        s9, a1, 2
                  or           s5, t4, t2
                  add          t1, t1, a1
                  div          a3, s1, zero
                  srliw        gp, a1, 3
397:              mulh         s1, t0, a4
                  slt          s1, s0, s6
                  srli         s3, s0, 21
                  rem          s9, a6, t5
                  c.addw       s0, s1
                  srai         tp, a6, 12
                  c.sub        s1, s0
                  sltu         a6, tp, a3
                  or           s0, t2, t6
                  c.or         a3, a2
                  add          a3, s9, a3
                  c.addi       a2, -1
                  c.sub        a3, a4
                  mulw         s2, a6, s10
                  xori         s5, tp, -47
                  divw         s0, a2, a2
                  sraw         a6, gp, s10
                  sraw         s0, sp, a5
                  srliw        s2, t4, 22
                  beq          t4, sp, 422f
                  beq          t1, s9, 437f
                  c.add        a7, tp
                  c.lui        s11, 1
                  divw         a1, s5, zero
                  c.subw       a1, a0
422:              c.nop
                  addiw        tp, t6, -830
                  c.srai       a0, 1
                  rem          tp, a4, gp
                  divuw        a3, t3, a3
                  xori         t3, a1, -2009
                  rem          t4, s1, t1
                  c.xor        a0, a5
                  c.addw       s1, a0
                  divw         a6, s9, s1
                  bne          gp, s3, 440f
                  divu         a0, ra, s5
                  c.srli       a4, 27
                  c.addi       s9, -1
                  nop
437:              c.beqz       a3, 455f
                  c.addi16sp   sp, 128
                  c.and        s0, s1
440:              sub          tp, s4, t5
                  srli         gp, s6, 13
                  slli         a1, t6, 40
                  slt          s11, a1, a2
                  div          gp, s7, t5
                  blt          tp, s6, 457f
                  xori         s2, a0, 1811
                  srlw         s11, a5, s0
                  c.slli       ra, 27
                  nop
                  c.lui        s2, 10
                  remu         zero, sp, t4
                  c.sub        a0, a4
                  sraiw        s8, s2, 30
                  c.add        s9, a7
455:              c.xor        a2, a1
                  addw         s8, a7, s1
457:              c.addi4spn   a5, sp, 736
                  srliw        tp, t6, 9
                  c.lui        tp, 31
                  sraiw        s4, t1, 15
                  c.add        t0, s7
                  c.addi16sp   sp, 272
                  slliw        t3, s9, 24
                  bne          s2, a1, 473f
                  c.add        a0, ra
                  c.srli       a4, 8
                  slliw        a4, s6, 10
                  c.subw       a0, a2
                  add          t6, a5, ra
                  sra          t1, a3, s4
                  c.and        s0, a1
                  xor          a3, a1, t6
473:              srliw        sp, zero, 6
                  addw         s2, s9, ra
                  c.xor        a3, a2
                  mul          a4, s10, s6
                  andi         tp, a2, 512
                  mulhu        zero, t1, t2
                  andi         t0, t4, -1445
                  mul          s8, t1, s0
                  subw         s3, a4, gp
                  mul          t4, a7, s7
                  sltu         a1, s7, tp
                  srai         gp, s0, 61
                  mul          t0, a2, s2
                  sltu         ra, a7, a4
                  xori         s7, t3, -1126
                  sub          t0, ra, t5
                  remuw        s4, s8, s2
                  divw         s2, s4, t5
                  bne          a4, a3, 493f
                  beq          tp, s4, 498f
493:              or           a1, s2, s1
                  srl          a7, t4, s10
                  ori          gp, zero, -629
                  sltiu        tp, a1, 1253
                  xor          a5, t5, t6
498:              divw         s8, t0, a2
                  slt          t3, tp, gp
                  slti         t3, s3, 572
                  c.srai       a4, 2
                  remw         a0, a3, a2
                  addi         a7, s0, 346
                  c.mv         s2, tp
                  remu         a5, tp, s2
                  xori         a7, zero, -1768
                  sra          gp, t5, s10
                  c.srli       a3, 6
                  c.slli       a5, 7
                  c.li         gp, 5
                  divu         s8, s2, a5
                  slli         tp, sp, 4
                  ori          a2, a1, -616
                  c.addi16sp   sp, 304
                  srai         s0, zero, 13
                  c.and        a1, a1
                  slli         s0, t2, 49
                  mul          s6, gp, s5
                  rem          a6, a4, s5
                  slti         s7, t5, 941
                  mulh         t1, s3, s2
                  or           s1, sp, s1
                  sra          t1, t5, s11
                  mulh         s0, s3, s9
                  c.lui        a2, 11
                  slliw        sp, ra, 8
                  andi         a1, sp, -1042
                  srliw        t4, s0, 14
                  c.addw       a2, s0
                  slti         s5, ra, 276
                  c.add        s0, a7
                  xor          t0, sp, a5
                  c.srli       a2, 3
                  sltiu        t3, s0, -798
                  c.addw       a0, s0
                  add          s0, s7, a3
                  sraiw        t1, a0, 27
                  srlw         a3, s2, s3
                  auipc        t6, 1026751
                  bge          s7, a6, 555f
                  c.addiw      s5, 30
                  c.add        t1, a7
                  and          a3, s4, t4
                  divw         sp, s7, a0
                  bne          t2, a1, 562f
                  rem          s0, s10, t5
                  sllw         a6, a5, s7
                  c.sub        s0, s0
                  c.mv         a5, s8
                  bge          t2, t1, 554f
                  sra          a6, a7, gp
                  sltu         a7, a7, t3
                  c.addi       s7, 12
554:              c.nop
555:              srli         s3, s0, 8
                  slt          tp, s1, zero
                  div          zero, a1, a2
                  div          s4, s2, s1
                  mulw         s8, t0, s9
                  c.xor        a1, a2
                  mulhsu       a3, t0, s2
562:              c.addi       sp, -1
                  divu         t6, t3, s3
                  c.srai       a3, 19
                  srlw         t0, a4, s11
                  c.lui        t1, 20
                  c.addiw      t3, 22
                  c.and        a3, s1
                  sraiw        a2, t6, 28
                  sraiw        ra, s6, 23
                  mulw         s1, a5, t6
                  slli         ra, s4, 5
                  lui          a5, 170317
                  sltiu        gp, s0, 509
                  bgeu         t5, t4, 593f
                  c.xor        a2, a4
                  beq          gp, s5, 578f
578:              addw         s1, t1, a4
                  c.add        sp, s8
                  ori          t0, a2, -1260
                  c.addi4spn   a3, sp, 240
                  srai         t0, a3, 44
                  c.addi16sp   sp, 304
                  mulw         a0, a0, s0
                  bgeu         a3, s3, 595f
                  divw         a3, s6, ra
                  bne          s9, a0, 600f
                  remuw        s1, a4, s9
                  and          t6, a7, a6
                  c.bnez       a2, 592f
                  beq          sp, a6, 594f
592:              andi         s2, t5, 1497
593:              bge          s9, t1, 612f
594:              c.addi16sp   sp, -16
595:              mulh         a6, a5, a1
                  div          zero, s2, t0
                  slt          t3, a5, gp
                  blt          s2, s5, 614f
                  divuw        t6, s8, s10
600:              lui          s4, 304310
                  divuw        s5, a2, a3
                  c.mv         a0, a4
                  c.addi       a7, 22
                  c.srli       a3, 24
                  c.subw       a5, a3
                  remuw        t3, sp, a4
                  ori          a5, s3, -133
                  slli         s8, t1, 43
                  andi         a6, s6, 601
                  srl          s6, t2, s5
                  c.slli       s0, 1
612:              lui          sp, 278121
                  srai         s0, t4, 42
614:              andi         a5, zero, -1111
                  bge          t4, t1, 626f
                  c.addw       a1, s0
                  sltiu        s3, a5, -377
                  add          s1, s7, ra
                  div          t1, s6, s7
                  mulw         gp, s3, t3
                  remuw        t4, t4, a5
                  srli         t3, s5, 49
                  lui          ra, 853968
                  c.bnez       a2, 641f
                  sraw         a0, tp, a3
626:              bne          s6, a3, 636f
                  bge          t1, s8, 629f
                  andi         a5, s0, 985
629:              c.nop
                  c.addi       s7, -1
                  c.and        a3, a1
                  add          ra, s6, s8
                  beq          t3, t0, 652f
                  bgeu         t6, a2, 646f
                  slt          s8, s2, s7
636:              mulhu        s0, a2, s0
                  c.li         t6, 29
                  xori         t4, ra, 1374
                  divu         a1, s1, tp
                  c.srli       s1, 25
641:              c.or         a5, a1
                  div          s8, a1, a3
                  remw         tp, t2, s9
                  xori         t4, s11, -783
                  c.bnez       a3, 665f
646:              addiw        a3, a4, -1567
                  c.and        a0, a3
                  rem          zero, s0, a7
                  c.nop
                  c.srai       a5, 23
                  rem          a0, s3, sp
652:              mulh         t4, sp, t1
                  c.addi       a7, 5
                  remuw        zero, ra, s6
                  srl          s5, t4, tp
                  sraw         zero, s2, a4
                  slt          t1, zero, s9
                  la           s3, region_0+1675 #start load_store_instr_stream_1
                  la           a3, region_1+663 #start load_store_instr_stream_0
                  lhu          a6, -1(a3)
                  sb           t4, 96(s3)
                  lbu          a1, -124(s3)
                  lb           s2, -64(a3)
                  lbu          s7, -255(s3)
                  lh           t6, -35(a3)
                  lbu          t0, -146(s3)
                  lb           t6, -126(s3)
                  lbu          s8, -25(s3)
                  sb           sp, 59(a3)
                  sw           a1, -87(s3)
                  sd           s4, 13(s3) #end load_store_instr_stream_1
                  lbu          s4, 19(a3) #end load_store_instr_stream_0
                  bgeu         t1, gp, 676f
                  c.bnez       s1, 663f
                  c.srai       a3, 15
                  mulhsu       a5, s3, t3
                  c.and        a3, a2
663:              slli         s4, t1, 11
                  remuw        ra, t4, s11
665:              srli         zero, s11, 49
                  addiw        t6, a0, 1625
                  addw         a7, s6, s1
                  sra          t3, t6, t0
                  c.srai       a3, 5
                  c.and        a0, s0
                  srliw        a3, a0, 2
                  mulhu        s1, a3, tp
                  c.nop
                  sllw         sp, a6, s9
                  beq          a6, zero, 681f
676:              mulw         s5, tp, gp
                  c.and        s0, a3
                  mulhu        t0, s5, s6
                  div          t3, a2, a7
                  sraiw        gp, s7, 7
681:              c.srli       s1, 24
                  div          t6, a5, t6
                  sub          tp, s10, a3
                  mulhsu       t6, t3, a6
                  addi         t1, s2, -528
                  beq          zero, s2, 695f
                  c.or         s0, s1
                  addi         t4, t6, 1885
                  c.srai       a1, 10
                  bge          s1, s8, 705f
                  divu         s6, tp, zero
                  srl          s1, a0, zero
                  remu         s0, t3, a5
                  slli         s4, zero, 56
695:              beq          s7, a5, 706f
                  sll          s11, t2, s11
                  srli         a7, s0, 22
                  xor          t0, tp, a2
                  c.addw       a2, s1
                  and          a4, s5, t5
                  bltu         s7, a7, 706f
                  beq          s4, t6, 706f
                  sub          s9, gp, s7
                  srli         s4, a2, 13
705:              rem          s6, tp, a5
706:              divu         s9, s7, a3
                  ld           s4, 8(t2)
                  divuw        s1, s6, t4
                  sllw         a7, t0, s8
                  addi         t2, t2, 16
                  or           gp, a2, s2
                  c.sub        s1, a5
                  lui          s8, 456182
                  c.lui        a5, 12
                  mul          ra, a6, t2
1191:             addi x11, x20, 0
1191:             jalr x11, x11, 0
sub_1:            c.addi4spn   s0, sp, 1008
                  addi         t2, t2, -32
                  c.addi       sp, 11
                  c.mv         a1, s3
                  sd           s4, 8(t2)
                  sraw         a5, a1, a2
                  la           s5, amo_0+40 #start riscv_amo_instr_stream_1
                  la           s7, amo_0+32
                  la           t3, amo_0+8
                  la           s11, amo_0+24
                  amoswap.d     t0, s8, (s7)
                  amominu.d.aq  gp, t6, (t3)
                  sltu         tp, s9, s6
                  auipc        sp, 556579
                  amoand.w.rl   s2, sp, (s11)
                  c.slli       t0, 24
                  amomax.d      tp, s2, (s7) #end riscv_amo_instr_stream_1
                  la           t0, region_1+1352 #start riscv_load_store_rand_instr_stream_2
                  lbu          s1, 509(t0)
                  srliw        t3, t6, 27
                  lb           a4, 369(t0)
                  lb           a6, 628(t0)
                  remu         s1, s0, s2
                  xor          gp, s9, a7
                  sraiw        zero, a1, 28
                  lbu          s1, -389(t0)
                  sb           s7, -703(t0)
                  mulw         t3, s4, s4
                  divuw        s1, t3, a7
                  c.lui        s1, 17
                  lbu          gp, -747(t0)
                  lb           t3, -190(t0)
                  slliw        t1, s4, 24
                  sb           s0, -295(t0)
                  lb           a0, -113(t0)
                  div          t6, s3, s1
                  lbu          sp, 295(t0)
                  lb           s11, 367(t0)
                  c.slli       t6, 15
                  c.lui        t6, 14
                  lh           s8, 604(t0)
                  c.addi16sp   sp, 224
                  xori         s6, a2, -736
                  and          a1, a5, s11
                  c.or         a1, a2
                  addiw        t4, a3, -1685
                  lb           sp, 548(t0)
                  nop
                  sb           a0, -86(t0)
                  mulhu        s1, s7, a2
                  lb           s2, -908(t0)
                  c.srai       a0, 18
                  lw           a2, 60(t0)
                  c.addi16sp   sp, 128
                  lb           s4, -366(t0)
                  srai         zero, zero, 1
                  lwu          a4, 624(t0) #end riscv_load_store_rand_instr_stream_2
                  la           t0, region_1+31 #start riscv_load_store_hazard_instr_stream_0
                  lb           t1, 1180(t0)
                  lb           t1, 564(t0)
                  remw         a1, s6, s10
                  lhu          a6, 609(t0)
                  sraiw        t4, tp, 25
                  or           zero, t3, gp
                  lb           s9, 1210(t0)
                  rem          ra, a3, t3
                  c.sub        a5, a0
                  lw           t4, 1849(t0)
                  sw           t5, 1849(t0)
                  lbu          a3, 558(t0)
                  sraw         a5, tp, a2
                  lbu          zero, 558(t0)
                  sw           s1, -11(t0)
                  lb           a7, 1413(t0)
                  sh           s5, 1413(t0)
                  c.and        a3, a1
                  lbu          a0, 311(t0)
                  lwu          s9, 105(t0) #end riscv_load_store_hazard_instr_stream_0
                  la           tp, region_0+1895 #start riscv_hazard_instr_stream_0
                  ori          s7, s7, -1365
                  auipc        t4, 1000716
                  divuw        s3, s3, t4
                  mulh         s2, ra, ra
                  sb           a0, 77(tp)
                  c.mv         s7, t4
                  c.or         a0, a0
                  srlw         ra, ra, t4
                  c.add        s7, ra
                  c.srli       a0, 9
                  lhu          t4, -227(tp)
                  addw         s3, s2, a0
                  c.mv         ra, s2
                  sb           a0, 80(tp)
                  divuw        s3, s2, s7
                  c.addi       ra, -1
                  c.lui        s7, 18
                  slliw        s3, s3, 28
                  lhu          t4, -173(tp)
                  divuw        s3, s7, ra
                  addi         s2, s3, 1077
                  sh           s7, -153(tp)
                  sll          s7, s3, s3
                  c.and        a0, a0
                  slt          t4, a0, s2
                  rem          t4, ra, t4
                  sra          t4, ra, a0
                  lb           s2, 98(tp)
                  sb           s3, -174(tp)
                  mulh         ra, ra, s2
                  addi         s3, a0, 612
                  mul          ra, a0, s2
                  remu         s2, s2, s7
                  srl          a0, s3, s3
                  lb           a0, 29(tp)
                  c.addiw      t4, 12
                  slti         t4, t4, 429
                  sh           t4, -173(tp)
                  remw         t4, ra, a0
                  sb           ra, -120(tp)
                  lb           s2, 56(tp)
                  lb           a0, -96(tp) #end riscv_hazard_instr_stream_0
                  la           s5, region_0+1649 #start load_store_instr_stream_1
                  lbu          a6, 210(s5)
                  sw           ra, -49(s5)
                  la           s11, region_1+1811 #start load_store_instr_stream_0
                  lb           a7, -1326(s11)
                  lw           s0, -143(s11)
                  lb           t3, -230(s5)
                  lbu          a6, -184(s5)
                  sb           s3, -1122(s11)
                  sd           s8, -217(s5)
                  sb           a5, 104(s5)
                  lw           t0, -699(s11)
                  lb           a2, 231(s5)
                  lb           s2, -481(s11)
                  lb           a7, -23(s5) #end load_store_instr_stream_1
                  sb           s6, -1177(s11) #end load_store_instr_stream_0
sub_1_8:          jal          s4, 1f
0:                c.j          13f
1:                jal          t1, 18f
2:                jal          t3, 19f
3:                jal          ra, 15f
4:                c.j          22f
5:                c.j          2b
6:                c.j          27f
7:                jal          t4, 17f
8:                jal          ra, 24f
9:                c.j          8b
10:               jal          ra, 14f
11:               jal          ra, 4b
12:               c.j          6b
13:               c.j          16f
14:               jal          ra, 0b
15:               c.j          7b
16:               jal          s5, 21f
17:               jal          ra, 23f
18:               c.j          25f
19:               jal          ra, 20f
20:               jal          s4, 26f
21:               c.j          3b
22:               c.j          28f
23:               c.j          12b
24:               jal          t1, 11b
25:               c.j          5b
26:               c.j          10b
27:               jal          ra, 9b
28:               srlw         sp, a3, a2
sub_1_7:          jal          s4, 10f
0:                c.j          14f
1:                c.j          21f
2:                jal          s6, 5f
3:                c.j          16f
4:                c.j          12f
5:                c.j          7f
6:                jal          ra, 13f
7:                jal          s1, 8f
8:                c.j          6b
9:                c.j          0b
10:               c.j          9b
11:               jal          ra, 20f
12:               jal          s8, 2b
13:               jal          s4, 3b
14:               c.j          19f
15:               c.j          4b
16:               jal          ra, 18f
17:               c.j          15b
18:               jal          gp, 1b
19:               jal          sp, 11b
20:               jal          ra, 17b
21:               addi         a6, a2, -320
                  la           sp, region_0+585 #start riscv_hazard_instr_stream_1
                  slti         s1, s1, -1878
                  divu         t6, t1, t6
                  addw         s0, t6, t6
                  lbu          ra, 10(sp)
                  lbu          s1, 6(sp)
                  sltiu        t1, s1, 449
                  lb           s0, 10(sp)
                  mulw         ra, t1, s1
                  c.nop
                  lb           s0, 16(sp)
                  sb           s0, 2(sp)
                  c.and        s1, s0
                  c.sub        s0, s0
                  addi         t6, t6, -828
                  sh           ra, 11(sp)
                  lb           t6, 1(sp)
                  lbu          s0, 14(sp)
                  lh           ra, -13(sp)
                  lbu          ra, -10(sp)
                  lb           s0, 9(sp)
                  sb           s1, 7(sp)
                  c.or         s0, a3
                  lh           t1, -13(sp)
                  c.slli       ra, 14
                  lb           s1, -4(sp)
                  sw           s0, 15(sp)
                  subw         ra, t6, ra
                  lh           t1, -7(sp)
                  sra          s1, t1, ra
                  lbu          a3, -4(sp)
                  lb           s0, -3(sp)
                  lb           ra, 8(sp)
                  andi         ra, s1, -1837
                  mulw         t1, t1, a3
                  lhu          s0, 9(sp)
                  sb           a3, -3(sp) #end riscv_hazard_instr_stream_1
                  la           s8, amo_0+32 #start riscv_lr_sc_instr_stream_1
                  c.addiw      s11, -1
                  xori         a0, t6, -662
                  sltu         gp, s5, s4
                  xori         t4, t2, -1594
                  c.nop
                  rem          tp, t3, sp
                  mulh         s4, ra, a3
                  or           t6, t4, s4
                  c.srai       a4, 29
                  c.nop
                  divw         a5, a0, tp
                  srlw         t4, t4, t1
                  sub          a4, s10, s1
                  mulh         t4, zero, s1
                  lr.w.rl       s6, (s8)
                  addw         tp, t3, a2
                  sc.w.rl       s0, s1, (s8) #end riscv_lr_sc_instr_stream_1
                  la           t6, region_0+1400 #start load_store_instr_stream_1
                  la           s9, region_0+1271 #start load_store_instr_stream_0
                  lbu          a0, 23(s9)
                  lbu          a3, -13(t6)
                  la           gp, region_0+1274 #start load_store_instr_stream_2
                  sb           s3, 6(s9)
                  lb           s7, 15(gp)
                  sb           zero, 52(gp)
                  lb           a1, 45(t6)
                  lb           s6, -12(gp)
                  sb           a6, -165(s9)
                  lbu          t3, 7(t6)
                  sb           a5, 31(gp)
                  lb           s6, -50(t6)
                  lb           s3, -48(gp)
                  sb           t5, -401(s9)
                  lbu          a2, 57(gp)
                  lbu          sp, 24(gp)
                  lbu          ra, -20(t6)
                  lhu          a1, 44(gp)
                  lbu          t4, 668(s9)
                  lb           s8, -345(s9)
                  lb           a7, -1095(s9)
                  lhu          s5, -32(gp)
                  sb           s1, -27(gp) #end load_store_instr_stream_2
                  lhu          tp, 26(t6) #end load_store_instr_stream_1
                  sh           s2, -701(s9)
                  lbu          s8, -98(s9) #end load_store_instr_stream_0
                  la           s8, region_1+216 #start load_store_instr_stream_1
                  la           a2, region_0+354 #start load_store_instr_stream_0
                  lb           a5, -21(s8)
                  lb           s5, 10(a2)
                  lh           tp, -8(a2)
                  sb           t1, -167(s8)
                  sh           tp, 184(s8)
                  sd           t2, 14(a2)
                  lh           a1, 0(a2)
                  sw           s4, 108(s8)
                  sh           a7, 14(a2)
                  lbu          s3, -84(s8) #end load_store_instr_stream_1
                  lw           a3, -14(a2) #end load_store_instr_stream_0
sub_1_10:         jal          s4, 4f
0:                jal          tp, 1f
1:                jal          t0, 2f
2:                c.j          7f
3:                jal          ra, 8f
4:                jal          sp, 11f
5:                jal          t1, 6f
6:                jal          ra, 12f
7:                jal          sp, 13f
8:                c.j          0b
9:                jal          s11, 3b
10:               jal          s5, 5b
11:               jal          ra, 10b
12:               jal          t1, 9b
13:               c.andi       a3, 13
                  la           s3, region_0+1450 #start load_store_instr_stream_2
                  la           sp, region_0+217 #start load_store_instr_stream_0
                  la           s8, region_0+462 #start load_store_instr_stream_1
                  lb           t6, -152(sp)
                  lb           t0, 232(s3)
                  lbu          a4, -32(s8)
                  lbu          a6, -103(s3)
                  sd           s8, 151(sp)
                  sh           s11, 88(s3)
                  lwu          zero, -114(s3)
                  sh           a0, -39(sp)
                  lhu          s5, -108(s3)
                  sb           s5, -1(s8)
                  lhu          zero, 52(s3)
                  lbu          a6, 24(sp)
                  sb           s9, -26(sp)
                  lb           a1, 99(s3)
                  lhu          s4, -117(sp)
                  sh           s7, -56(s8)
                  lh           s6, 166(s3)
                  lh           a6, -75(sp)
                  lb           a4, 5(s3)
                  sb           s5, -21(s8)
                  sb           s0, -159(sp)
                  sb           s4, 165(s3) #end load_store_instr_stream_2
                  lwu          s2, 50(s8)
                  lbu          a6, 254(sp)
                  lbu          t3, 60(s8) #end load_store_instr_stream_1
                  lb           s9, 0(sp) #end load_store_instr_stream_0
                  la           s0, amo_0+56 #start riscv_lr_sc_instr_stream_2
                  add          s8, s8, tp
                  c.li         s1, -1
                  lr.w.aq       a1, (s0)
                  sc.w.aq       s7, a2, (s0) #end riscv_lr_sc_instr_stream_2
                  la           ra, region_1+1600 #start riscv_load_store_rand_instr_stream_1
                  lbu          gp, 87(ra)
                  lb           a4, -1567(ra)
                  sw           t1, -1104(ra)
                  c.nop
                  lh           s6, 192(ra)
                  lbu          a0, 69(ra)
                  sh           zero, -320(ra)
                  rem          s5, s6, s5
                  lh           a7, -596(ra)
                  c.lui        gp, 5
                  sb           a1, -946(ra)
                  lbu          a1, -303(ra)
                  lbu          s4, -1244(ra)
                  lw           a4, -812(ra)
                  slti         t0, t5, -1265
                  lhu          a7, 330(ra)
                  lw           s6, -388(ra)
                  sltu         a4, s4, ra
                  lbu          s11, -1050(ra)
                  lbu          t1, -30(ra)
                  lh           a0, 220(ra)
                  addi         s0, a5, 244
                  lb           a3, -698(ra)
                  sb           gp, -431(ra)
                  slliw        t0, s4, 23
                  c.xor        a4, s1
                  addw         s11, t0, s1
                  lh           a4, 76(ra)
                  lh           s8, -988(ra)
                  sb           s5, -649(ra)
                  sb           s10, -1199(ra)
                  and          s8, a7, a3
                  c.addi4spn   s0, sp, 32
                  lbu          s3, -1050(ra)
                  c.srli       s1, 9
                  sh           t1, 270(ra)
                  lbu          t1, -1433(ra) #end riscv_load_store_rand_instr_stream_1
                  la           s2, region_1+1851 #start riscv_load_store_hazard_instr_stream_3
                  lb           t1, -64(s2)
                  lbu          a3, 2(s2)
                  lb           t1, -6(s2)
                  lbu          ra, -33(s2)
                  lhu          zero, -33(s2)
                  lb           s7, -10(s2)
                  lbu          s9, 44(s2)
                  lb           zero, 42(s2)
                  c.xor        s0, s0
                  sh           s7, 31(s2)
                  sb           a2, 8(s2)
                  sb           s5, -44(s2)
                  lh           s11, -41(s2)
                  sd           a7, -19(s2)
                  lbu          sp, 24(s2)
                  srliw        t6, a4, 11
                  lhu          s11, -35(s2)
                  lb           t0, 32(s2)
                  sb           a6, -57(s2)
                  sb           t0, 32(s2)
                  lbu          s0, -36(s2)
                  lhu          t4, -27(s2) #end riscv_load_store_hazard_instr_stream_3
                  la           gp, region_0+836 #start load_store_instr_stream_1
                  la           a4, region_0+1721 #start load_store_instr_stream_0
                  lh           sp, 14(gp)
                  lbu          s4, -58(a4)
                  sw           s10, -4(gp)
                  lh           t0, -61(a4)
                  lhu          t1, 16(gp)
                  sb           t3, -45(a4)
                  sb           s2, 50(a4)
                  sh           a1, 16(gp)
                  lh           sp, 8(gp)
                  lb           zero, 5(gp)
                  lh           t1, -55(a4)
                  sh           ra, 0(gp)
                  lb           s8, 8(gp) #end load_store_instr_stream_1
                  lhu          s8, 45(a4)
                  sw           s10, -53(a4) #end load_store_instr_stream_0
                  la           a6, amo_0+8 #start riscv_amo_instr_stream_2
                  amoadd.d.rl   gp, sp, (a6)
                  andi         a2, t2, -34
                  or           a1, s3, a4
                  c.addi       a1, 30
                  or           s4, s7, a4
                  amomin.w.aq   a3, s7, (a6)
                  amomin.d.aq   ra, s3, (a6)
                  amoxor.d.aq   tp, s6, (a6)
                  sraiw        s3, t4, 5
                  amoand.w      s9, tp, (a6)
                  amoor.w       s8, a2, (a6) #end riscv_amo_instr_stream_2
                  addi         a6, zero, 0 #init loop 0 counter
                  rem          s9, a6, a0
                  add          s8, t4, s5
                  addi         a7, zero, -14 #init loop 0 limit
                  nop
                  remw         s4, t2, s11
                  sltiu        s9, t4, -1747
sub_1_20_0_t:     slt          s4, a1, a7
                  nop
                  sllw         tp, a0, t3
                  remw         sp, s1, a1
                  addi         a6, a6, -7 #update loop 0 counter
                  slti         s2, s4, -1078
                  slti         a3, zero, -466
                  mulhu        s6, a1, t1
                  bne          a6, a7, sub_1_20_0_t #branch for loop 0
                  srli         t1, s3, 47
                  addi         a3, zero, 9 #init loop 0 counter
                  c.addi16sp   sp, -16
                  addi         gp, zero, 13 #init loop 0 limit
                  mulhu        s4, s5, s1
sub_1_19_0_t:     xor          zero, s3, s11
                  addi         a3, a3, 9 #update loop 0 counter
                  slt          s4, s0, t4
                  blt          a3, gp, sub_1_19_0_t #branch for loop 0
                  sraw         s4, t2, t1
                  la           sp, region_1+599 #start riscv_load_store_hazard_instr_stream_2
                  or           tp, t2, s6
                  sb           a5, -50(sp)
                  lb           ra, -50(sp)
                  sb           a4, 2(sp)
                  lbu          s2, 2(sp)
                  remuw        a4, s8, ra
                  sb           ra, -10(sp)
                  lbu          t1, -10(sp)
                  lbu          s9, -23(sp)
                  sh           t1, -23(sp)
                  lb           a0, 2(sp)
                  lb           s6, -18(sp)
                  lbu          t4, -30(sp)
                  lui          a4, 917350
                  sb           t5, 26(sp)
                  sllw         t1, a1, s2
                  sw           s0, 13(sp)
                  sb           s5, 51(sp)
                  sh           s4, -17(sp)
                  remu         a6, ra, s9
                  sb           s7, 46(sp)
                  lhu          t4, 7(sp)
                  c.li         t4, -1
                  lbu          a2, 62(sp)
                  sb           tp, 62(sp)
                  sb           t3, 62(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           s5, region_0+1628 #start riscv_hazard_instr_stream_2
                  slli         zero, s11, 14
                  srai         zero, zero, 34
                  or           s1, s11, t4
                  c.add        t4, tp
                  sh           s1, 6(s5)
                  lw           zero, 16(s5)
                  sub          a2, zero, s11
                  lbu          s1, 3(s5)
                  lbu          t4, 12(s5)
                  sb           a2, -8(s5)
                  lh           a2, 2(s5)
                  sw           tp, 8(s5)
                  sltiu        a2, zero, 1479
                  lbu          a2, -3(s5)
                  c.mv         s1, t4
                  sllw         s1, s1, a2
                  lhu          t4, -2(s5)
                  lh           a2, 10(s5)
                  divuw        t4, tp, a2
                  nop
                  lbu          tp, 7(s5)
                  sb           t4, 7(s5)
                  sb           s11, 2(s5)
                  srl          zero, s11, s11
                  srl          zero, tp, t4
                  ori          s11, tp, -228
                  lh           s1, 14(s5)
                  divu         tp, t4, tp
                  lb           a2, 7(s5)
                  c.andi       s1, 30
                  mulhsu       a2, a2, s1
                  srlw         s1, tp, s1
                  lb           s1, -15(s5)
                  srli         s1, s11, 21
                  lw           zero, 16(s5)
                  c.or         a2, a2
                  and          s1, s1, tp
                  lb           t4, -14(s5)
                  sh           t4, -4(s5)
                  and          t4, zero, zero
                  c.sub        s1, s1
                  mulh         tp, zero, zero
                  sb           tp, -9(s5)
                  lw           s1, -4(s5)
                  lhu          s11, 12(s5)
                  sraw         s11, zero, tp
                  lhu          s1, -6(s5)
                  lbu          zero, 7(s5)
                  lh           tp, -16(s5)
                  srl          t4, a2, s1
                  mulw         s1, tp, s1
                  sb           s11, -10(s5)
                  xori         s1, t4, -1407
                  c.add        t4, a2
                  or           zero, t4, a2
                  lh           s11, 16(s5)
                  lbu          zero, -3(s5)
                  sh           s1, 10(s5) #end riscv_hazard_instr_stream_2
                  la           sp, region_1+1450 #start riscv_load_store_hazard_instr_stream_1
                  lw           tp, 218(sp)
                  lbu          s1, 218(sp)
                  sb           s10, 27(sp)
                  lbu          s6, -707(sp)
                  lwu          a3, -1090(sp)
                  lbu          s7, -457(sp)
                  lbu          s3, -457(sp)
                  lbu          tp, -1172(sp)
                  divw         a3, a7, t1
                  sb           sp, -1172(sp)
                  sb           s8, 219(sp)
                  lb           a2, 219(sp)
                  lbu          a1, 219(sp)
                  lhu          a2, -264(sp)
                  lhu          a6, -264(sp)
                  lbu          s7, -49(sp)
                  lbu          a7, -49(sp)
                  lbu          s6, -49(sp)
                  c.nop
                  lbu          s5, -906(sp)
                  lb           s5, -164(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           t4, region_1+984 #start load_store_instr_stream_1
                  lhu          s2, 12(t4)
                  lbu          s3, 13(t4)
                  la           tp, region_0+1520 #start load_store_instr_stream_0
                  lh           a2, -1180(tp)
                  sb           t6, 271(tp)
                  lb           sp, 277(tp)
                  lbu          a3, 14(t4)
                  sb           tp, -609(tp)
                  lb           ra, -5(t4)
                  lb           a1, -1375(tp)
                  lhu          a4, 12(t4)
                  sh           s1, 278(tp)
                  lbu          a5, -4(t4)
                  lbu          zero, -1102(tp)
                  lh           s7, -2(t4) #end load_store_instr_stream_1
                  lb           s8, -1379(tp) #end load_store_instr_stream_0
                  la           s7, amo_0+32 #start riscv_lr_sc_instr_stream_0
                  sra          tp, gp, zero
                  rem          sp, gp, s3
                  subw         t6, t3, a4
                  subw         s2, s3, t2
                  sraiw        s0, ra, 12
                  xori         sp, a3, 1378
                  slt          gp, s7, t0
                  slt          t6, t0, s7
                  srai         t1, s7, 16
                  lr.d          s11, (s7)
                  c.andi       s0, 1
                  sraiw        a7, zero, 5
                  sraiw        sp, s5, 12
                  sc.d.aq       a2, t4, (s7) #end riscv_lr_sc_instr_stream_0
                  la           a1, amo_0+16 #start riscv_amo_instr_stream_0
                  la           s8, amo_0+16
                  la           s3, amo_0+16
                  la           sp, amo_0+48
                  amominu.d     gp, a2, (sp)
                  amoxor.d.rl   zero, s7, (s3)
                  c.srli       a4, 8
                  amoand.d.aq   gp, s4, (a1)
                  amoor.d       s9, s10, (sp)
                  amominu.d.aq  zero, sp, (a1)
                  amomin.w.aq   a7, s6, (a1)
                  mulh         t4, s6, sp
                  mulw         a4, t3, a6
                  amoadd.d      s5, s2, (s8)
                  amoxor.w      s4, t2, (a1)
                  srliw        a7, a3, 25
                  c.li         a3, 22
                  amoswap.d.aq  zero, t4, (s3) #end riscv_amo_instr_stream_0
                  sra          a7, s2, s7
                  mulw         zero, s1, a6
                  blt          tp, s7, 18f
                  bgeu         a0, s8, 23f
                  c.slli       gp, 14
                  blt          a3, s8, 22f
                  remuw        s6, s5, gp
                  c.srai       a5, 12
                  nop
                  blt          t2, s2, 28f
                  nop
                  srlw         s5, s3, a7
                  sraw         s4, ra, a6
                  div          t0, s9, s4
                  and          sp, t3, s6
                  c.subw       s1, s0
                  rem          s5, t5, sp
                  sltiu        a0, t3, -1315
18:               c.addi4spn   a3, sp, 640
                  mulh         t1, a6, s8
                  remu         t6, t6, t3
                  sllw         s11, a4, s8
22:               c.addi16sp   sp, 96
23:               nop
                  srai         s6, s2, 31
                  xori         a0, a5, -829
                  c.xor        a4, s0
                  c.addiw      a1, 29
28:               c.srli       a4, 28
                  srliw        t4, s7, 12
                  lui          a0, 596887
                  divw         a2, a3, s6
                  c.addi       s2, 19
                  mulhsu       t0, t0, gp
                  c.and        a1, a4
                  slli         tp, s5, 7
                  blt          t6, a1, 42f
                  la           a7, region_0+1712 #start load_store_instr_stream_2
                  la           t4, region_0+605 #start load_store_instr_stream_0
                  la           s11, region_0+349 #start load_store_instr_stream_1
                  sd           a7, 8(a7)
                  sb           s5, -50(a7)
                  lb           ra, -30(s11)
                  sb           t4, -64(s11)
                  sh           t3, -20(a7)
                  lbu          zero, 58(t4)
                  sb           a5, -12(a7)
                  lb           t3, -4(s11)
                  lbu          ra, -62(s11)
                  lb           s9, 27(a7)
                  lhu          s0, -24(a7)
                  sh           s9, -43(t4)
                  sb           s8, 48(s11)
                  sh           t5, -35(s11)
                  sh           s1, 15(t4)
                  sw           s1, -40(a7)
                  lbu          s8, 12(s11)
                  lb           t6, -57(a7)
                  lhu          t6, 13(s11)
                  lw           s1, -17(t4)
                  sh           a6, -42(a7)
                  lhu          sp, -49(t4)
                  sb           a3, 30(t4)
                  sb           s10, 33(s11)
                  lb           s8, 5(a7) #end load_store_instr_stream_2
                  lb           t0, -20(s11) #end load_store_instr_stream_1
                  lh           a6, 5(t4) #end load_store_instr_stream_0
                  srl          s2, t4, t3
                  c.lui        s5, 11
                  remu         s5, t5, a3
                  sub          t4, sp, s11
                  ori          a4, a2, 59
42:               mulw         t0, a2, s8
                  c.andi       a5, 4
                  xor          tp, a5, s1
                  beq          s3, ra, 50f
                  remw         s7, t5, ra
                  c.subw       a1, a2
                  srai         s1, ra, 34
                  bgeu         t0, ra, 58f
50:               or           gp, a3, s5
                  sra          a1, s7, s1
                  bge          ra, s10, 64f
                  c.subw       a0, s1
                  c.xor        s1, s1
                  nop
                  xori         s5, t1, -1908
                  sll          s2, t5, a5
58:               or           s2, t1, t5
                  rem          s11, gp, s2
                  slti         zero, ra, 445
                  c.mv         t6, a1
                  srlw         t1, a3, t2
                  xori         s8, t6, 636
64:               beq          s7, t6, 70f
                  sllw         s7, s7, gp
                  c.or         a5, a2
                  sltiu        t0, s10, 736
                  srai         a6, a7, 0
                  rem          ra, t0, a6
70:               srai         t3, s8, 55
                  or           t4, ra, s9
                  srlw         a0, a3, s1
                  c.add        sp, s2
                  sltiu        t4, a5, 1505
                  c.nop
                  mulw         t6, s8, s8
                  sra          ra, a5, t3
                  beq          zero, s1, 82f
                  bgeu         sp, s1, 81f
                  xori         zero, a2, -1796
81:               sll          s7, a4, a5
82:               andi         s11, tp, 1881
                  c.addi16sp   sp, 48
                  add          s0, a5, t4
                  c.nop
                  srli         t1, a5, 23
                  c.add        sp, t3
sub_1_9:          jal          s4, 11f
0:                c.j          5f
1:                jal          t1, 14f
2:                jal          ra, 4f
3:                c.j          1b
4:                jal          s11, 10f
5:                c.j          6f
6:                c.j          13f
7:                jal          sp, 9f
8:                jal          ra, 3b
9:                c.j          8b
10:               c.j          7b
11:               c.j          0b
12:               jal          ra, 2b
13:               c.j          12b
14:               ori          ra, ra, -1590
                  mulhu        s4, s6, t6
                  c.xor        a5, a3
                  bltu         sp, s0, 109f
                  blt          s0, t3, 104f
                  remu         s6, t1, s4
                  lui          t0, 936064
                  mulhu        s11, a4, t2
                  remu         t6, t6, tp
                  sra          tp, s3, a5
                  auipc        t4, 856422
                  srlw         s9, s8, s0
                  sltiu        t1, a5, -1486
                  divu         s2, gp, t4
                  lui          s11, 549596
                  mulw         a5, s5, s9
                  sraw         ra, sp, s4
104:              addiw        s2, a3, 1395
                  add          a3, s0, s5
                  c.beqz       a1, 110f
                  and          s8, s4, s8
                  ori          zero, s7, 502
109:              bge          s1, ra, 120f
110:              add          gp, s6, s8
                  nop
                  c.srli       a1, 3
                  c.subw       a2, a2
                  c.slli       t0, 26
                  andi         a7, ra, 1747
                  divu         a2, s9, s5
                  c.and        s0, s1
                  remw         gp, a4, s10
                  c.nop
120:              mul          s7, t2, t2
                  xor          a4, s2, t4
                  c.mv         ra, a3
                  srl          a5, a3, s1
                  mulh         s1, tp, s9
                  xor          s0, s11, a0
                  addiw        s7, t5, 973
                  c.srai       s1, 2
                  c.or         a1, a1
                  sltiu        t4, t4, -1269
                  c.addw       s1, a4
                  xori         a6, s4, -604
                  bge          s8, t2, 145f
                  c.and        a5, a0
                  c.srli       s0, 5
                  bgeu         s3, s10, 147f
                  c.li         s2, 21
                  srlw         s2, s11, t4
                  bge          t3, t0, 154f
                  bne          s11, t4, 153f
                  and          t3, sp, s1
                  c.addi       t0, -1
                  xori         s0, s7, -951
                  srlw         zero, a2, a6
                  divu         s5, s1, t1
145:              srl          tp, gp, tp
                  srlw         s6, tp, zero
147:              addi         a2, ra, 1185
                  remu         t0, a2, s11
                  blt          a5, t3, 154f
                  slliw        t1, t4, 14
                  slli         a5, a2, 3
                  c.xor        a4, a3
153:              divw         s4, a1, a4
154:              c.addw       s1, a5
                  xor          sp, s9, a5
                  div          a4, a1, t2
                  c.bnez       a2, 176f
                  slliw        s3, s10, 16
                  blt          a0, t4, 165f
                  divuw        s0, a4, t0
                  addw         zero, a5, tp
                  bge          s1, zero, 173f
                  srli         a6, tp, 55
                  xor          tp, ra, s3
165:              xor          t4, zero, a3
                  slliw        s3, t3, 23
                  c.mv         a0, a2
                  sll          tp, s2, a2
                  c.or         a0, a2
                  srlw         a3, s1, t0
                  c.subw       a3, a0
                  c.sub        s1, a0
173:              blt          t1, s5, 178f
                  blt          ra, a0, 186f
                  mulhu        t4, ra, s2
176:              divw         s5, t6, a3
                  sraw         sp, t6, a2
178:              c.mv         gp, s4
                  remuw        s7, s10, s7
                  mul          s8, gp, s10
                  divuw        a2, tp, a3
                  mulhu        t0, a6, a5
                  remu         s8, s3, a6
                  ori          gp, t2, -621
                  srlw         s4, s1, a4
186:              div          s2, a5, tp
                  add          t4, gp, t1
                  div          zero, s11, gp
                  c.or         a0, a0
                  c.andi       a5, 26
                  bgeu         s11, t4, 194f
                  subw         a4, a2, s10
                  c.li         tp, -1
194:              slliw        s2, a1, 12
                  addiw        a6, s2, 1645
                  and          s3, sp, s2
                  srliw        a2, s5, 10
                  c.mv         a3, tp
                  c.nop
                  c.addi4spn   s1, sp, 176
                  c.and        a1, a5
                  c.slli       t4, 3
                  remuw        s3, a1, s0
                  andi         s9, s4, -587
                  sub          a6, s3, ra
                  remw         s8, a7, a4
                  c.or         a0, a0
                  add          s6, s9, s0
                  srl          s0, sp, a0
                  sll          s4, t3, a7
                  or           t4, a1, t2
                  add          s5, s0, s3
                  c.srai       s0, 24
                  c.bnez       s0, 226f
                  mulhu        a5, zero, a7
                  c.nop
                  nop
                  remuw        a5, a1, s6
                  srli         zero, a4, 23
                  c.addi16sp   sp, 304
                  sub          a6, a2, a0
                  rem          s4, gp, a6
                  sltiu        a0, t4, -949
                  srlw         tp, t6, s6
                  addw         a2, s4, sp
226:              c.bnez       a4, 228f
                  c.srai       a0, 31
228:              divuw        a5, t1, s3
                  beq          s2, s8, 234f
                  c.addi       s4, 14
                  rem          s4, t3, zero
                  c.srai       a1, 4
                  slt          s4, s11, t4
234:              c.addi16sp   sp, -16
                  xori         s1, t5, -1691
                  srai         s11, t0, 1
                  c.andi       a1, 19
                  bltu         t2, s9, 249f
                  auipc        gp, 43697
                  c.addi4spn   a4, sp, 544
                  mulw         a5, a1, s9
                  slti         t3, s9, 1218
                  xori         a5, s4, -814
                  divw         a1, a6, sp
                  c.xor        s0, a3
                  and          a7, a2, s6
                  la           s7, region_1+569 #start riscv_load_store_rand_instr_stream_0
                  addw         t4, s6, s0
                  slti         a2, s8, 1167
                  lbu          a3, 38(s7)
                  sw           a1, 43(s7)
                  mul          a2, s1, s7
                  c.srli       s0, 22
                  sll          a4, s2, s11
                  lhu          s6, 45(s7)
                  sll          a2, s8, s8
                  lb           t0, -10(s7)
                  sb           t0, 44(s7)
                  lb           a0, -23(s7)
                  nop
                  divw         sp, a2, s9
                  lb           a6, -58(s7)
                  c.addi16sp   sp, 32
                  sb           tp, -14(s7)
                  sb           s8, -24(s7)
                  lbu          tp, -44(s7)
                  srai         zero, t3, 24
                  sb           s3, -47(s7)
                  lbu          sp, 54(s7)
                  lbu          ra, -28(s7)
                  c.slli       s9, 31
                  add          a3, s10, t6
                  c.li         t0, -1
                  c.nop
                  sltiu        s9, s0, 293
                  sb           s11, -4(s7)
                  lhu          s3, 47(s7)
                  addw         a5, s0, gp
                  srli         t6, a5, 33
                  slliw        s3, s7, 28
                  auipc        s5, 810730
                  sub          s0, a6, a7
                  c.slli       sp, 5
                  lb           s6, -55(s7)
                  lb           zero, -11(s7)
                  lbu          s2, 48(s7)
                  c.or         a2, s1
                  lb           s0, -63(s7)
                  lbu          a5, -52(s7)
                  sh           a3, -29(s7)
                  sw           ra, -17(s7) #end riscv_load_store_rand_instr_stream_0
                  srliw        t6, s7, 12
                  c.srli       a2, 16
249:              c.sub        a1, a1
                  c.slli       s7, 28
                  mulhsu       a0, a4, a4
                  c.srli       s0, 4
                  c.or         a4, a4
                  remw         a0, t5, t0
                  srai         s0, tp, 23
                  c.sub        a3, s1
                  bge          t2, a2, 263f
                  c.addi16sp   sp, -16
                  subw         s4, s6, a6
                  subw         s2, t3, s8
                  c.beqz       a3, 274f
                  c.slli       a7, 7
263:              slliw        a1, s8, 30
                  bne          s9, a5, 273f
                  div          t0, a6, s0
                  addw         s0, a5, sp
                  c.srli       a5, 17
                  c.subw       s1, a0
                  c.nop
                  divu         a0, t4, tp
                  xori         a0, a5, 1972
                  mulhu        s2, a3, s4
273:              mulhsu       t0, s10, t4
274:              srli         s7, s8, 31
                  sllw         t4, t2, a4
                  mul          s6, s7, t3
                  xor          a2, s9, t0
                  sll          s6, s9, a3
                  rem          a2, s6, t1
                  c.addi       sp, 5
                  xori         t4, t0, 781
                  c.addi       sp, -1
                  slt          t0, s1, t3
                  mul          a5, s10, a4
                  remuw        a4, a2, t2
                  div          a7, t2, s7
                  slti         t3, a1, -1015
                  divw         sp, tp, t6
                  xor          a6, s0, s8
                  sraw         s11, t6, s8
                  srl          a6, a0, gp
                  bge          s11, s6, 308f
                  mul          a4, s7, gp
                  xori         a7, a7, -1675
                  srlw         t3, a7, t2
                  sra          zero, s1, s6
                  divu         a3, a5, s2
                  c.lui        t1, 12
                  xor          t4, t4, t2
                  c.and        s0, a2
                  la           a2, region_1+1342 #start riscv_load_store_rand_instr_stream_3
                  lb           s7, -39(a2)
                  mulhu        tp, s5, t0
                  ld           s3, 34(a2)
                  sb           t3, 25(a2)
                  lb           t1, 27(a2)
                  sb           t1, -19(a2)
                  lui          s7, 753364
                  lbu          s5, -36(a2)
                  lbu          a4, -19(a2)
                  divu         zero, a6, s9
                  lb           gp, -35(a2)
                  lb           s1, -4(a2)
                  c.addw       s0, a5
                  lbu          a0, -53(a2)
                  sb           a1, -3(a2)
                  lbu          a4, 38(a2)
                  sraw         s9, a2, a1
                  lb           s2, -37(a2)
                  subw         a3, s7, sp
                  sb           s6, -57(a2)
                  c.addi       t3, -1
                  sb           s5, 5(a2)
                  slti         s7, a4, -1390
                  c.addiw      sp, -1
                  sltiu        t1, s1, -422
                  lb           s0, 32(a2)
                  lhu          s8, 14(a2)
                  sh           s0, 56(a2)
                  sb           a0, 31(a2)
                  lhu          t3, 34(a2)
                  lbu          t1, -27(a2) #end riscv_load_store_rand_instr_stream_3
                  sltiu        a7, s10, -1056
                  slti         t0, a6, -1769
                  xor          a0, t0, s7
                  blt          t0, t4, 323f
                  remuw        a1, s2, a5
                  c.mv         s2, a1
                  rem          s9, t4, s6
308:              sltu         s0, t4, gp
                  addw         t1, t5, s0
                  addw         a6, s11, zero
                  bge          a5, s1, 325f
                  ori          s4, s2, 1462
                  xori         a5, a2, 1348
                  sra          s7, a7, s11
                  andi         a1, s1, 1640
                  sll          a4, s10, s8
                  divu         s1, s7, tp
                  c.beqz       a3, 337f
                  and          sp, t0, t3
                  srlw         t0, s1, t4
                  slliw        s7, ra, 21
                  auipc        s4, 800524
323:              c.beqz       a5, 335f
                  c.srai       a1, 15
325:              mulhu        zero, s11, a6
                  sltu         t4, t2, a2
                  divu         t4, t4, tp
                  srai         s7, a7, 5
                  c.addi4spn   a4, sp, 448
                  or           s11, a0, a0
                  c.srli       s1, 2
                  remw         a0, a1, s9
                  mulh         sp, a6, t3
                  c.nop
                  mulhsu       a3, sp, a4
                  sllw         s1, t3, a0
                  la           t0, sub_3
                  mul          a0, a3, s2
                  auipc        a3, 952264
                  addi         t0, t0, -673
                  mulhsu       s0, s4, sp
sub_1_j3:         jalr         s4, t0, 674 #jump sub_1 -> sub_3
                  srli         s6, t4, 46
                  bge          t5, s6, 349f
                  c.addi4spn   a4, sp, 192
                  andi         tp, s3, -1241
335:              subw         s11, a2, a5
                  remuw        a0, t5, t6
337:              divw         t4, t1, s11
                  addiw        s2, s2, -1370
                  remuw        s3, s8, t2
                  c.lui        s7, 6
                  divuw        s8, sp, t0
                  srai         gp, a6, 26
                  c.slli       s4, 31
                  andi         s11, t0, 49
                  divu         s11, t4, t6
                  slliw        a2, t3, 27
                  srli         ra, s5, 55
                  bge          sp, t5, 351f
349:              c.and        a5, a3
                  mulw         zero, a0, a0
351:              srl          a7, a0, zero
                  lui          s5, 162882
                  xor          t0, s10, t4
                  c.li         t1, 30
                  remw         a6, s7, t6
                  mulhsu       a2, t3, s10
                  c.add        t0, t5
                  c.li         t6, 31
                  divw         s11, zero, zero
                  srli         a5, a3, 38
                  srli         a4, s8, 63
                  slli         t1, sp, 30
                  srai         t3, s9, 30
                  addiw        s9, zero, 1817
                  mul          t6, a5, t2
                  andi         a2, ra, -1095
                  c.beqz       a0, 371f
                  sra          s3, s9, s5
                  c.addiw      a2, -1
                  c.xor        a4, s0
371:              mulhsu       gp, s7, t5
                  srlw         tp, s1, t5
                  andi         a6, a4, 883
                  andi         a4, s11, 544
                  mul          a1, t6, s11
                  andi         s4, t6, 1016
                  srl          sp, t1, a4
                  srlw         s6, s7, s1
                  rem          t6, zero, t1
                  sraw         s8, t0, s11
                  sltiu        a7, t0, -1379
                  srai         a5, s4, 9
                  c.sub        s1, s0
                  sraiw        a7, t0, 26
                  slt          s9, a0, a1
                  nop
                  nop
                  or           a7, t5, a0
                  divu         t4, s10, t5
                  c.or         a3, a2
                  c.andi       a0, 5
                  c.lui        gp, 31
                  sltiu        s1, t0, 1947
                  c.addw       a0, s0
                  mulhu        s4, a1, s8
                  divuw        gp, ra, t2
                  c.mv         a5, a2
                  xor          s0, s4, t6
                  bne          s1, t4, 410f
                  c.li         t3, 8
                  c.and        a3, a3
                  nop
                  mulhsu       s6, s11, zero
                  slti         s8, a4, -1652
                  addi         ra, s9, 98
                  nop
                  c.addi16sp   sp, -16
                  sltiu        s9, s9, -480
                  addw         a1, a3, a6
410:              srlw         tp, t5, s9
                  ori          s3, sp, -199
                  c.slli       s7, 4
                  c.addi16sp   sp, -16
                  c.lui        tp, 26
                  c.nop
                  c.srai       s0, 14
                  or           t0, a5, a3
                  mulhsu       a5, a7, a7
                  c.addi4spn   s0, sp, 832
                  sub          s5, ra, s5
                  c.lui        t6, 9
                  c.addi16sp   sp, 176
                  c.addw       a4, a5
                  mulhu        t1, a1, tp
                  bgeu         s7, s9, 445f
                  mulh         a3, s6, ra
                  addiw        a2, s7, 344
                  divw         s0, s4, s6
                  sraw         s6, a5, a4
                  xor          s4, s6, gp
                  c.mv         s6, a7
                  c.srai       a2, 16
                  add          s2, s10, s7
                  srli         s3, t3, 14
                  divu         t6, t1, a7
                  sraiw        t1, t2, 20
                  sub          s3, tp, a7
                  c.addi16sp   sp, 368
                  addi         a2, s10, -1947
                  srliw        s5, a2, 21
                  remuw        gp, t5, sp
                  srliw        sp, s10, 11
                  addi         s9, s10, -85
                  beq          t3, s4, 448f
445:              bge          s1, s6, 456f
                  mulhu        t0, s10, a7
                  c.addw       a4, a0
448:              lui          t1, 387780
                  mulhu        s2, t4, t4
                  remu         s6, a7, s10
                  sll          t3, gp, s5
                  bgeu         s10, t3, 463f
                  remu         gp, s10, s4
                  c.srli       a5, 27
                  sraiw        a0, t3, 31
456:              c.add        s1, s5
                  remu         t1, s1, s10
                  addw         t4, a4, t3
                  ori          t6, s11, 139
                  bge          a3, s8, 465f
                  rem          s4, s5, gp
                  c.sub        s1, a4
463:              or           t6, sp, s3
                  c.addi4spn   a5, sp, 112
465:              mul          gp, zero, t4
                  c.beqz       a5, 468f
                  srli         sp, tp, 46
468:              add          a2, s4, t1
                  remuw        t6, s0, a0
                  divu         ra, a6, a0
                  c.addw       a3, a0
                  lui          s6, 886672
                  c.addi4spn   a5, sp, 368
                  slt          t6, s1, a2
                  c.subw       a0, s1
                  sltiu        a6, s0, -471
                  c.sub        s1, a3
                  add          s7, t2, tp
                  c.or         s0, a5
                  c.addi       s7, 21
                  c.addi       s6, 10
                  mulhsu       s5, zero, ra
                  bne          s0, ra, 488f
                  la           t4, region_1+880 #start riscv_hazard_instr_stream_3
                  srli         s7, a1, 38
                  lbu          a4, 50(t4)
                  sb           s2, 607(t4)
                  lb           s5, 497(t4)
                  sltiu        s7, a1, -1091
                  sra          s7, s7, s2
                  sh           s2, -730(t4)
                  lw           s5, 564(t4)
                  sh           s5, 804(t4)
                  rem          s5, s2, s7
                  c.lui        s2, 17
                  c.sub        a1, a4
                  sh           ra, 326(t4)
                  lwu          a4, -824(t4)
                  or           ra, a4, s5
                  lb           a1, -253(t4)
                  lwu          ra, 296(t4)
                  lhu          a4, 286(t4)
                  c.andi       a4, -1
                  sh           s2, 1052(t4)
                  sh           a1, 326(t4)
                  c.sub        a4, a4
                  sd           s5, 224(t4)
                  c.slli       a1, 18
                  lhu          s5, -858(t4)
                  lh           ra, -650(t4)
                  andi         a4, s5, 822
                  lw           s5, 900(t4)
                  lb           s5, -201(t4)
                  sb           s7, -45(t4)
                  sw           s2, -524(t4)
                  remw         s5, a1, s5
                  sraw         s7, s2, s5
                  lbu          s5, 101(t4) #end riscv_hazard_instr_stream_3
                  c.addw       s0, a1
                  or           s9, a7, t4
                  or           a0, s5, s4
                  sllw         t1, tp, ra
488:              mulhsu       a3, s4, s2
                  subw         a3, s9, s8
                  rem          s9, t3, s7
                  addw         s2, t5, a6
                  bgeu         s9, sp, 497f
                  div          s1, t0, s0
                  addi         t0, sp, -727
                  sltu         t0, ra, s1
                  c.andi       a2, 13
497:              divw         a5, a3, s8
                  addiw        s11, zero, 1322
                  sraiw        s0, s7, 5
                  c.or         a0, a2
                  bgeu         a0, s6, 507f
                  c.sub        a1, a5
                  slti         s9, s8, -999
                  mulhu        sp, a4, gp
                  srl          s2, s1, t4
                  sll          t4, t5, a3
507:              srai         zero, t4, 26
                  c.slli       gp, 5
                  mulh         s0, a1, t2
                  slti         a0, s3, 697
                  sraw         s3, a5, t6
                  divw         s5, t0, s9
                  bne          s11, zero, 515f
                  addi         a2, zero, 10 #init loop 1 counter
                  addi         a5, zero, 8 #init loop 1 limit
                  divu         s6, t6, t5
sub_1_21_1_t:     mulhu        a3, s10, s3
                  c.mv         s9, s11
                  addi         a2, a2, -2 #update loop 1 counter
                  addi         t3, zero, -4 #init loop 0 counter
                  addi         s5, zero, 11 #init loop 0 limit
                  andi         a4, s4, -1026
sub_1_21_0_t:     mulhsu       t0, ra, s7
                  addi         t3, t3, 6 #update loop 0 counter
                  remw         s3, t5, s0
                  bltu         t3, s5, sub_1_21_0_t #branch for loop 0
                  mulh         t1, s6, s1
                  bgeu         a2, a5, sub_1_21_1_t #branch for loop 1
                  subw         sp, t3, a0
                  c.bnez       s1, 526f
515:              mulh         a0, ra, s2
                  mulh         s0, s5, s1
                  c.xor        a4, s0
                  beq          t1, ra, 530f
                  beq          s8, t4, 524f
                  slliw        t4, t1, 18
                  c.addw       a2, a3
                  mulw         t4, s2, s10
                  c.nop
524:              add          sp, t2, s8
                  slliw        t4, tp, 10
526:              rem          gp, s5, sp
                  beq          t5, t0, 546f
                  c.addiw      s11, 23
                  c.add        sp, t4
530:              slliw        s1, sp, 15
                  sra          s5, s4, a1
                  c.slli       s6, 2
                  c.sub        a4, a2
                  blt          a2, a4, 540f
                  sraiw        s2, s5, 24
                  xor          s5, s9, a2
                  mulh         t3, s0, a2
                  c.srli       a0, 1
                  c.or         a2, a4
540:              rem          t0, t1, s5
                  sltiu        s6, s3, 375
                  sll          s0, t2, t2
                  srai         s3, s1, 8
                  c.srli       s0, 30
                  sll          t6, ra, s8
546:              slliw        a5, s4, 0
                  mul          t0, a1, s4
                  srlw         ra, a7, a7
                  remw         t6, s8, t6
                  divu         s2, tp, s2
                  c.addi4spn   a1, sp, 560
                  srai         t0, t3, 47
                  c.andi       a5, -1
                  slti         s0, t0, -1352
                  lui          s7, 405450
                  blt          s5, t5, 568f
                  c.addiw      t3, -1
                  srl          a7, s5, a0
                  xor          s9, s8, a4
                  c.sub        a4, a1
                  mul          s4, sp, gp
                  sra          a3, s9, a0
                  sub          s4, zero, t5
                  divw         t1, t5, a0
                  sraw         t6, a5, s0
                  sub          s3, a0, t4
                  addi         a4, t1, 1529
568:              c.mv         s9, a3
                  blt          t4, a6, 585f
                  subw         s6, s10, t3
                  slliw        a3, s11, 12
                  c.addiw      s4, -1
                  c.slli       a3, 23
                  or           s8, s11, s6
                  mul          s0, s8, t4
                  sltu         a7, gp, s10
                  c.srli       s1, 16
                  c.add        s8, a4
                  subw         s1, a0, gp
                  c.subw       a1, s0
                  c.bnez       a1, 594f
                  srai         t1, s1, 32
                  addw         s1, a7, t3
                  and          a3, s0, tp
585:              c.addiw      a3, -1
                  sltiu        t4, s3, 364
                  sltiu        tp, s11, 583
                  sra          s4, ra, s7
                  divw         a5, s5, ra
                  srl          s3, a2, a2
                  srlw         s7, a5, s9
                  mulw         s6, a4, s6
                  c.and        s0, s1
594:              srai         a3, a2, 49
                  c.mv         s11, t1
                  slliw        sp, a6, 26
                  c.addi4spn   s1, sp, 864
                  c.andi       s0, -1
                  sub          s8, s2, a1
                  addi         s6, s9, 1205
                  bgeu         a4, t1, 603f
                  sll          tp, s8, s6
603:              divu         gp, s5, ra
                  c.add        s8, t5
                  xor          sp, t5, a3
                  c.slli       s2, 18
                  c.srai       a3, 2
                  c.beqz       a2, 627f
                  bltu         t5, a4, 628f
                  mulw         t6, a5, s9
                  c.bnez       a5, 623f
                  subw         s11, a7, s8
                  sltu         s3, sp, s6
                  div          t0, a2, s5
                  blt          s8, ra, 620f
                  slt          tp, s8, t5
                  xor          s6, gp, t1
                  slt          a0, t6, tp
                  mulhsu       ra, a2, s5
620:              c.srai       s0, 12
                  slt          s11, s7, t2
                  mulh         s9, s11, gp
623:              addiw        t4, s4, -1221
                  c.lui        s2, 31
                  srliw        t0, sp, 0
                  andi         ra, s7, -512
627:              mulw         a6, t6, s4
628:              sltiu        a2, a4, -1008
                  c.addiw      a2, -1
                  addiw        a3, ra, 250
                  mul          t4, tp, s10
                  c.addi16sp   sp, 352
                  sraw         s7, a1, t0
                  sra          s0, a0, tp
                  c.subw       a2, a1
                  c.addi       t3, 25
                  c.sub        a3, a1
                  bgeu         a4, s1, 652f
                  mulw         s1, s7, s10
                  divu         t4, s10, t4
                  c.addw       a2, s1
                  and          s6, t0, a2
                  beq          s5, t4, 649f
                  lui          s0, 556698
                  slti         a4, t5, -2033
                  sltiu        s9, zero, 485
                  addi         s7, s7, 1047
                  sraw         a0, s0, t4
649:              c.addw       s1, a0
                  c.mv         a2, s4
                  srl          s11, a5, s7
652:              c.slli       s5, 10
                  srl          a7, s10, s2
                  c.andi       a1, 19
                  c.andi       a0, -1
                  c.beqz       a2, 659f
                  srai         s6, s2, 3
                  lui          t6, 69951
659:              addiw        a0, s6, -1938
                  c.slli       a0, 17
                  c.addi16sp   sp, -16
                  blt          s9, t6, 678f
                  divuw        s8, ra, a1
                  slti         a3, s9, -434
                  srlw         s7, s8, s1
                  lui          zero, 1046549
                  remw         a6, s5, t0
                  subw         s6, sp, t0
                  or           a5, a3, ra
                  addi         s11, s6, -1645
                  mulw         s5, a0, a1
                  addiw        s4, a6, -1441
                  c.nop
                  divw         s5, zero, gp
                  addw         a2, a2, t0
                  c.add        s6, t0
                  bgeu         a1, a7, 679f
678:              remuw        gp, t1, t4
679:              bgeu         a2, sp, 683f
                  bge          ra, sp, 685f
                  or           a3, t0, s2
                  c.mv         s4, s4
683:              c.addiw      a3, 7
                  div          s4, t2, t1
685:              c.add        s6, a0
                  sub          s6, t4, s9
                  xori         s1, s8, 111
                  srlw         s5, s6, a3
                  srl          s4, t5, a5
                  c.slli       gp, 12
                  divw         t4, t6, s5
                  beq          s2, zero, 698f
                  xor          s11, s5, t0
                  c.nop
                  c.and        s0, s1
                  sltiu        s0, s7, -160
                  bgeu         t5, s1, 713f
698:              c.srai       a2, 17
                  addw         t0, zero, s5
                  slt          zero, sp, a2
                  c.or         a3, s1
                  addi         a2, t1, 70
                  ori          s9, s9, -238
                  lui          a5, 626406
                  remw         t3, tp, s8
                  c.subw       a2, a4
                  c.lui        a6, 30
                  mulhu        zero, a7, s4
                  bgeu         s5, s5, 720f
                  xori         tp, a7, 1652
                  lui          s3, 381153
                  addiw        s1, a6, 873
713:              srlw         s9, sp, a0
                  auipc        s5, 1026345
                  addi         s3, a6, 1400
                  c.addw       s1, a3
                  sll          s6, t1, ra
                  c.addi       t0, 11
                  srliw        a7, s1, 24
720:              mulhu        tp, s5, zero
                  c.sub        a1, a5
                  c.addi16sp   sp, -16
                  or           t1, t1, a4
                  divuw        a0, s4, t4
                  srli         a6, t4, 17
                  c.beqz       a1, 732f
                  c.sub        a5, s1
                  c.beqz       a4, 737f
                  sltiu        s4, zero, -588
                  divuw        a2, t1, t4
                  nop
732:              sraw         a1, a1, zero
                  c.or         s0, a3
                  sltu         a3, s3, tp
                  sllw         sp, s11, a1
                  auipc        t0, 261623
737:              blt          s10, ra, 750f
                  slti         s2, a7, 548
                  mulhsu       s5, s4, t5
                  divw         s9, s8, gp
                  sraw         gp, s11, t5
                  slli         s6, a3, 59
                  remw         s1, a1, a0
                  rem          t0, t0, a0
                  sraiw        s8, a0, 20
                  mul          t4, s0, t4
                  add          a6, zero, t1
                  srli         s11, gp, 16
                  mulhu        s0, t6, t4
750:              c.sub        a2, a2
                  remuw        s7, s6, s10
                  remw         t3, s3, s3
                  subw         a5, s9, a7
                  sraiw        zero, a2, 27
                  c.bnez       s1, 766f
                  c.bnez       a5, 775f
                  c.srli       s0, 4
                  srli         t4, ra, 27
                  mul          a7, a5, s4
                  addiw        a3, s2, 987
                  sltu         s0, t0, s4
                  mul          a4, s4, a6
                  c.addi       t4, 13
                  c.sub        a5, s0
                  addiw        a5, gp, 228
766:              xor          t6, tp, a4
                  c.addi4spn   a2, sp, 640
                  sraiw        s3, a6, 18
                  bltu         a0, sp, 789f
                  divw         s3, s8, s3
                  c.xor        s0, a4
                  remw         a4, t2, a2
                  addw         s11, ra, s10
                  srlw         t1, ra, s10
775:              c.slli       s3, 6
                  mulh         a6, tp, sp
                  beq          s7, s4, 782f
                  c.li         s5, -1
                  ori          s7, t6, 714
                  beq          s10, a7, 793f
                  c.nop
782:              sraiw        s1, tp, 31
                  sltu         a3, s4, a4
                  c.addiw      s7, 25
                  xor          s11, a4, a4
                  lui          a4, 453150
                  sltu         t4, a6, zero
                  addw         s4, ra, a5
789:              srai         a6, s3, 39
                  c.addiw      t3, -1
                  bgeu         s0, s9, 796f
                  slt          zero, t4, t0
793:              sra          s1, a1, t2
                  mul          s9, s8, t4
                  c.lui        a5, 18
796:              remu         a5, a1, s7
                  bltu         a2, s1, 808f
                  c.addi       s4, 24
                  slliw        s3, s6, 18
                  slt          s4, a4, s1
                  blt          a3, a3, 813f
                  c.subw       a0, a5
                  mulw         a6, s0, t4
                  c.mv         a5, s1
                  sll          sp, sp, t6
                  c.nop
                  srli         gp, a6, 29
808:              beq          t2, s7, 820f
                  addiw        a5, a5, 200
                  c.beqz       a4, 822f
                  or           s9, s0, s2
                  c.bnez       a3, 816f
813:              c.add        s0, s7
                  sltu         a3, s5, a2
                  c.addi4spn   a5, sp, 304
816:              c.lui        a4, 17
                  mulhsu       t4, t0, t2
                  add          ra, t3, s3
                  slti         a4, t0, -1924
820:              mulw         a6, a6, s6
                  sltiu        s7, s0, -523
822:              c.addi16sp   sp, -16
                  c.srai       a5, 6
                  and          a7, s5, s0
                  xori         a5, s11, -1766
                  sraw         gp, s3, a0
                  c.addw       a2, a1
                  addi         a0, gp, -85
                  c.and        a0, a4
                  sll          a7, s7, t1
                  c.bnez       s0, 848f
                  div          s4, t0, s7
                  la           t1, region_0+1842 #start load_store_instr_stream_1
                  lb           s5, 13(t1)
                  lh           s11, -6(t1)
                  la           a0, region_1+1486 #start load_store_instr_stream_0
                  lb           s7, 16(t1)
                  lh           s11, -14(a0)
                  sb           t3, 6(t1)
                  lb           s3, -15(a0)
                  lbu          s11, -9(t1)
                  sb           sp, 3(t1)
                  lb           zero, -13(a0)
                  sb           s8, 15(t1)
                  lh           s9, 12(t1)
                  lh           zero, 14(a0)
                  lh           ra, 14(t1) #end load_store_instr_stream_1
                  sb           s1, 9(a0) #end load_store_instr_stream_0
                  slti         t4, ra, 1938
                  mulw         a4, s2, a6
                  div          a1, s2, s5
                  c.addiw      a7, 16
                  and          a5, s7, ra
                  c.xor        a2, a5
                  bne          s10, a6, 844f
                  c.bnez       s0, 852f
                  sub          s1, a1, sp
                  add          t4, a3, a5
                  slti         s2, a0, -1516
844:              div          s9, t1, gp
                  sub          s0, t2, t0
                  srlw         tp, s11, s1
                  c.li         t6, -1
848:              sra          a0, s2, tp
                  xori         a2, s11, -712
                  beq          a2, a1, 853f
                  sraw         zero, a5, s1
852:              addi         s1, zero, -529
853:              remw         s8, s1, a2
                  c.srai       a1, 27
                  xor          s4, s0, t1
                  sltiu        a5, a3, -313
                  mul          t0, a5, t2
                  c.beqz       a4, 877f
                  sllw         a3, t1, t6
                  srli         t0, s11, 27
                  srl          s0, s1, s8
                  subw         s1, zero, s4
                  beq          t1, a7, 882f
                  srli         s9, zero, 40
                  and          s9, a4, s1
                  c.addiw      t1, 22
                  c.addi16sp   sp, -16
                  ori          t6, t2, 614
                  sltiu        a5, a1, -1782
                  sltiu        a3, a5, 1191
                  add          t0, a3, a0
                  mulhu        a2, t5, zero
                  c.xor        s1, a3
                  bgeu         s4, sp, 879f
                  c.xor        a1, a4
                  c.or         s0, a0
877:              mulhu        s8, a1, t5
                  c.sub        a2, a0
879:              c.addi       s11, 1
                  sllw         a5, t4, a6
                  srli         t0, s6, 1
882:              c.addw       a5, a4
                  sraiw        a5, t4, 29
                  sraw         s1, s11, s8
                  remu         ra, t1, zero
                  sraiw        a4, s0, 20
                  ori          a3, s5, -633
                  mulhsu       a5, t6, a4
                  c.srli       a3, 20
                  slt          sp, zero, s11
                  bne          a7, sp, 908f
                  bgeu         a5, gp, 894f
                  nop
894:              nop
                  sraw         a2, a0, sp
                  mulw         zero, s0, s1
                  slli         s2, s8, 4
                  c.srli       a2, 5
                  srliw        a0, sp, 18
                  c.slli       t4, 13
                  addi         s5, t5, 211
                  remuw        a7, t1, a2
                  c.sub        a2, a1
                  mulh         a7, s10, a2
                  remu         t0, a1, s2
                  srlw         s8, t2, t3
                  sllw         s11, s8, a7
908:              bltu         s1, ra, 913f
                  c.slli       s5, 29
                  c.lui        a5, 21
                  remu         s0, s7, ra
                  lui          s7, 534901
913:              c.xor        a0, a5
                  bge          s11, a1, 933f
                  c.srli       a3, 26
                  c.addi16sp   sp, -16
                  mulhu        t0, a5, t5
                  c.add        t6, s10
                  c.srai       s0, 27
                  nop
                  mulh         a6, a5, s0
                  c.subw       a2, a1
                  slt          tp, s0, s2
                  sll          t0, s1, s10
                  c.li         a5, -1
                  or           s2, t1, t5
                  c.addi       t0, 8
                  bne          s11, s9, 930f
                  divu         zero, tp, s3
930:              remw         sp, s5, t1
                  mulw         a5, t5, a5
                  sltiu        sp, t6, -881
933:              mulh         a6, s9, ra
                  addiw        t1, s2, 1684
                  remuw        sp, s5, ra
                  div          t4, s10, t4
                  rem          zero, a0, t5
                  blt          ra, t4, 954f
                  mulw         s11, a7, t0
                  c.addiw      a1, 3
                  addw         s9, s10, s3
                  srl          zero, s8, t1
                  addw         s11, s4, t4
                  bgeu         ra, s10, 957f
                  add          s3, a4, s6
                  c.andi       a3, -1
                  sraw         sp, t3, t6
                  c.nop
                  c.addw       a4, a0
                  c.srai       a3, 9
                  c.and        a3, a3
                  div          s4, t1, sp
                  xor          a0, s7, s2
954:              addi         a5, a5, -516
                  addi         s11, s6, 1962
                  c.srli       a2, 2
957:              div          a6, t5, s8
                  or           a3, a1, s10
                  sltu         a5, t5, s11
                  remuw        s3, a4, s5
                  c.subw       a3, a4
                  remu         s6, t6, tp
                  addw         ra, sp, s2
                  c.mv         ra, s7
                  mulw         a6, a3, s3
                  slli         zero, t4, 32
                  c.li         a1, -1
                  slli         s0, s5, 63
                  sllw         s1, t0, t1
                  sltu         a6, s9, t3
                  rem          t4, t2, s0
                  sltiu        s2, s7, -113
                  divu         s6, s7, s9
                  rem          a3, tp, gp
                  c.xor        a0, a5
                  c.addi       tp, 23
                  rem          t3, s6, s6
                  addw         a6, t3, s1
                  div          s11, a5, t0
                  slti         s7, s10, 1527
                  c.add        t6, a2
                  ori          s2, a1, -1326
                  addiw        a1, a2, 83
                  c.lui        s3, 11
                  sraiw        gp, t2, 16
                  blt          tp, a4, 995f
                  c.srli       a0, 6
                  divuw        a6, gp, a0
                  c.mv         s7, gp
                  c.subw       a3, s1
                  c.srai       a4, 3
                  slti         t3, t2, -515
                  bltu         s3, t4, 997f
                  and          s1, s0, a0
995:              mulhu        s11, s10, s5
                  mul          s1, s11, a4
997:              mulh         s7, zero, s2
                  srliw        zero, t1, 16
                  c.slli       a6, 26
                  c.addw       a4, a1
                  c.xor        s0, a1
                  addi         t6, s8, 1142
                  c.mv         a1, s7
                  c.mv         a3, s0
                  sra          ra, t2, t2
                  addw         s2, a1, s0
                  c.andi       s1, -1
                  c.addiw      s7, 15
                  c.addi16sp   sp, 64
                  auipc        s11, 27348
                  c.srli       s1, 1
                  c.addi16sp   sp, -16
                  subw         s3, s1, s11
                  auipc        a5, 761589
                  sltiu        a7, s10, 1423
                  div          a1, s11, t5
                  lui          a7, 131049
                  c.addi4spn   a2, sp, 560
                  beq          s11, a4, 1024f
                  andi         a0, s6, -1891
                  lui          a2, 646900
                  addiw        s2, s11, -1871
                  lui          s5, 405677
1024:             remuw        tp, gp, a4
                  slt          s5, t6, s11
                  bltu         zero, t1, 1046f
                  c.sub        s1, s1
                  c.sub        a0, a3
                  c.andi       a0, -1
                  or           t4, s7, t5
                  beq          a2, a2, 1043f
                  xori         s5, gp, 232
                  sub          s5, gp, s1
                  remuw        a2, ra, ra
                  slli         t6, zero, 51
                  lui          t3, 747780
                  divu         t4, s6, s6
                  c.addi       s4, 10
                  c.addi4spn   a0, sp, 160
                  bge          a2, s4, 1053f
                  ori          s6, a0, 506
                  bgeu         s7, s0, 1053f
1043:             addi         s0, s2, -1560
                  sll          s6, a7, s2
                  or           a6, t6, t3
1046:             rem          a1, s3, s3
                  add          gp, sp, s1
                  srli         a6, a1, 18
                  sraiw        a0, t6, 18
                  mulhsu       s1, s5, t2
                  c.addi       s1, -1
                  c.addi16sp   sp, -16
1053:             addiw        sp, t5, -1894
                  and          a7, s11, a7
                  remw         t6, s2, a1
                  xor          sp, a3, a3
                  mul          s3, a5, s4
                  c.mv         sp, tp
                  c.nop
                  bge          zero, a7, 1068f
                  sllw         s9, a0, a6
                  mulw         s1, s1, a3
                  sltu         s6, a3, s1
                  srl          s1, gp, t5
                  bge          a3, s5, 1068f
                  mulw         s4, s5, a5
                  c.slli       a4, 29
1068:             c.li         t1, -1
                  srlw         t6, t6, s11
                  ld           s4, 8(t2)
                  c.addw       a2, a5
                  nop
                  c.add        a3, t2
                  mulhu        a0, s8, s0
                  c.slli       s3, 13
                  sllw         s11, t3, t6
                  mulhsu       a0, s10, a2
                  addi         t2, t2, 32
                  auipc        t1, 1024194
                  srai         sp, t2, 17
1892:             addi x15, x20, 0
1892:             c.jr x15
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
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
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
                  add x30, x7, zero
                  csrr x14, 0x300 # MSTATUS
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 63
                  bne x14, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x14, 0x341 # MEPC
                  csrr x14, 0x342 # MCAUSE
                  li x15, 0x3 # BREAKPOINT
                  beq x14, x15, ebreak_handler
                  li x15, 0x8 # ECALL_UMODE
                  beq x14, x15, ecall_handler
                  li x15, 0x9 # ECALL_SMODE
                  beq x14, x15, ecall_handler
                  li x15, 0xb # ECALL_MMODE
                  beq x14, x15, ecall_handler
                  li x15, 0x1
                  beq x14, x15, instr_fault_handler
                  li x15, 0x5
                  beq x14, x15, load_fault_handler
                  li x15, 0x7
                  beq x14, x15, store_fault_handler
                  li x15, 0xc
                  beq x14, x15, pt_fault_handler
                  li x15, 0xd
                  beq x14, x15, pt_fault_handler
                  li x15, 0xf
                  beq x14, x15, pt_fault_handler
                  li x15, 0x2 # ILLEGAL_INSTRUCTION
                  beq x14, x15, illegal_instr_handler
                  csrr x15, 0x343 # MTVAL
                  1: la x26, test_done
                  jalr x1, x26, 0

ecall_handler:    
                  la x14, _start
                  sd x0, 0(x14)
                  sd x1, 8(x14)
                  sd x2, 16(x14)
                  sd x3, 24(x14)
                  sd x4, 32(x14)
                  sd x5, 40(x14)
                  sd x6, 48(x14)
                  sd x7, 56(x14)
                  sd x8, 64(x14)
                  sd x9, 72(x14)
                  sd x10, 80(x14)
                  sd x11, 88(x14)
                  sd x12, 96(x14)
                  sd x13, 104(x14)
                  sd x14, 112(x14)
                  sd x15, 120(x14)
                  sd x16, 128(x14)
                  sd x17, 136(x14)
                  sd x18, 144(x14)
                  sd x19, 152(x14)
                  sd x20, 160(x14)
                  sd x21, 168(x14)
                  sd x22, 176(x14)
                  sd x23, 184(x14)
                  sd x24, 192(x14)
                  sd x25, 200(x14)
                  sd x26, 208(x14)
                  sd x27, 216(x14)
                  sd x28, 224(x14)
                  sd x29, 232(x14)
                  sd x30, 240(x14)
                  sd x31, 248(x14)
                  la x26, write_tohost
                  jalr x0, x26, 0

instr_fault_handler:
                  add x7, x30, zero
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
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

load_fault_handler:
                  add x7, x30, zero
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
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

store_fault_handler:
                  add x7, x30, zero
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
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

ebreak_handler:   
                  csrr  x14, 0x341
                  addi  x14, x14, 4
                  csrw  0x341, x14
                  add x7, x30, zero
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
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

illegal_instr_handler:
                  csrr  x14, 0x341
                  addi  x14, x14, 4
                  csrw  0x341, x14
                  add x7, x30, zero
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
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x14, 0x300 # MSTATUS;
                  csrr  x14, 0x304 # MIE;
                  csrr  x14, 0x344 # MIP;
                  csrrc x14, 0x344, x14 # MIP;
                  add x7, x30, zero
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
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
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
