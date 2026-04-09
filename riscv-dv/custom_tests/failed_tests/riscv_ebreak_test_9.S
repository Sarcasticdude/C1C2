.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x4, h0_start
jalr x0, x4, 0
h0_start:
                  li x24, 0x8000000000001105
                  csrw 0x301, x24
kernel_sp:        
                  la x27, kernel_stack_end

trap_vec_init:    
                  la x24, mtvec_handler
                  ori x24, x24, 1
                  csrw 0x305, x24 # MTVEC

mepc_setup:       
                  la x24, init
                  csrw 0x341, x24

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x24, 0x1800
                  csrw 0x300, x24 # MSTATUS
                  li x24, 0x0
                  csrw 0x304, x24 # MIE
                  mret
init:             
                  li x0, 0x4
                  li x1, 0x0
                  li x2, 0xa51eb223
                  li x3, 0x6
                  li x4, 0x80000000
                  li x5, 0x1
                  li x6, 0x80000000
                  li x7, 0x80000000
                  li x8, 0xf76a5f45
                  li x9, 0xcfc2f918
                  li x10, 0x80000000
                  li x11, 0x0
                  li x12, 0xd
                  li x13, 0x0
                  li x14, 0x9917e9d8
                  li x15, 0x9eb433fc
                  li x16, 0x3
                  li x17, 0x1
                  li x18, 0xf559ee33
                  li x19, 0xf
                  li x20, 0x0
                  li x21, 0x114169f3
                  li x22, 0x37e494dc
                  li x23, 0xf60fdec2
                  li x24, 0xd45e8743
                  li x25, 0x3
                  li x26, 0x8
                  li x28, 0x80000000
                  li x29, 0xcb730553
                  li x30, 0x80000000
                  la x31, user_stack_end
main:             la           t3, region_0+220 #start riscv_hazard_instr_stream_13
                  lh           s5, 1590(t3)
                  sh           a4, 1632(t3)
                  divuw        a4, a4, a7
                  lb           t5, -131(t3)
                  c.add        s5, a7
                  sw           a7, -60(t3)
                  lhu          s2, 1408(t3)
                  slt          a7, a4, s5
                  andi         a7, s2, -630
                  ld           s5, -36(t3)
                  ld           t5, 732(t3)
                  nop
                  lbu          s2, 507(t3)
                  c.mv         t5, a4
                  lui          a4, 175310
                  lhu          a7, 0(t3)
                  divu         a7, s2, s2
                  c.sub        a4, a4
                  sb           t5, 371(t3)
                  addiw        t5, t1, -294
                  c.or         a4, a4
                  sb           a4, 503(t3)
                  csrrw        t5, 0x340, t1
                  sll          s5, s5, t5
                  xori         t1, s2, -1919
                  lh           s5, 1666(t3)
                  lui          s5, 404331
                  ld           t1, 244(t3) #end riscv_hazard_instr_stream_13
                  la           t3, region_1+544 #start load_store_instr_stream_2
                  la           t4, region_1+134 #start load_store_instr_stream_1
                  lh           s1, -8(t3)
                  la           a4, region_1+70 #start load_store_instr_stream_0
                  la           t5, region_1+1478 #start load_store_instr_stream_3
                  lbu          s5, 2(t4)
                  lb           a5, 57(t3)
                  lb           s10, 434(t5)
                  sd           s11, -246(t5)
                  lb           a3, -13(t4)
                  sb           t5, -17(t3)
                  lbu          zero, 15(t4)
                  lbu          s7, -1423(t5)
                  ld           a1, 48(t3)
                  lb           a5, -25(t3)
                  lhu          a6, 360(t5)
                  lbu          s6, -8(a4)
                  lw           a2, -56(t3)
                  sb           s0, -1(t4)
                  lbu          zero, 54(t3)
                  sb           a7, 219(t5)
                  sh           s3, -40(t3)
                  sh           t2, 0(a4)
                  lhu          sp, -16(a4)
                  lb           t1, 8(t4)
                  sb           a4, -1238(t5) #end load_store_instr_stream_3
                  sb           a7, -10(t4)
                  lb           s6, -5(a4)
                  sd           ra, -14(t4)
                  sw           s5, -14(a4)
                  lw           t1, 16(t3) #end load_store_instr_stream_2
                  lb           a3, -7(t4) #end load_store_instr_stream_1
                  sh           t5, -12(a4) #end load_store_instr_stream_0
                  la           a3, region_1+325 #start riscv_load_store_hazard_instr_stream_10
                  sh           a4, 57(a3)
                  csrrw        t2, 0x340, s6
                  lbu          s8, 202(a3)
                  sb           s7, 202(a3)
                  sb           t4, 157(a3)
                  sh           s11, 157(a3)
                  sb           t4, 36(a3)
                  mulhu        s10, s8, a5
                  lbu          t3, 24(a3)
                  lb           s10, 24(a3)
                  lbu          s9, -38(a3)
                  lhu          s7, 43(a3) #end riscv_load_store_hazard_instr_stream_10
                  la           s2, region_0+68 #start riscv_hazard_instr_stream_20
                  lbu          s0, -16(s2)
                  lbu          s4, -16(s2)
                  lbu          s9, 11(s2)
                  or           s0, s9, s9
                  lb           s4, 3(s2)
                  c.addw       s0, s0
                  lb           a4, 3(s2)
                  andi         s0, t1, -1882
                  c.srai       a4, 29
                  lh           s0, -4(s2)
                  lb           s4, -2(s2)
                  ori          s0, s4, 873
                  divuw        s7, s9, t1
                  lb           a4, -14(s2)
                  addw         a4, s7, s7
                  nop
                  lbu          s7, -2(s2)
                  sraw         s7, s9, a4
                  slti         s9, s4, -1536
                  sb           s7, 13(s2)
                  lhu          s4, 8(s2)
                  c.sub        a4, s0
                  c.srli       s0, 17
                  subw         s9, t1, s9
                  mulh         s9, s4, s7
                  lhu          s4, 8(s2)
                  sb           t1, 10(s2) #end riscv_hazard_instr_stream_20
                  la           t4, region_1+777 #start load_store_instr_stream_1
                  la           a3, region_1+1333 #start load_store_instr_stream_2
                  la           s10, region_1+75 #start load_store_instr_stream_0
                  lb           gp, -12(s10)
                  sb           s7, -64(a3)
                  lb           a5, 0(s10)
                  lbu          s1, 14(t4)
                  lbu          t0, 10(t4)
                  sh           s2, -15(s10)
                  sw           t0, -53(a3)
                  sb           t2, -9(s10)
                  lb           s5, 12(t4)
                  lb           s1, 0(t4)
                  sb           s7, 45(a3)
                  lbu          a0, -6(t4)
                  lb           s8, -12(s10)
                  lb           zero, 11(s10)
                  sb           t5, 44(a3)
                  lhu          a0, 15(s10)
                  lb           zero, 0(a3)
                  ld           s8, 7(t4) #end load_store_instr_stream_1
                  sb           s4, -1(s10)
                  lw           a1, 47(a3) #end load_store_instr_stream_2
                  sb           t5, 12(s10)
                  sb           s5, 10(s10) #end load_store_instr_stream_0
main_49:          jal          gp, 15f
0:                jal          ra, 6f
1:                c.j          18f
2:                jal          t1, 3f
3:                c.j          26f
4:                jal          ra, 19f
5:                c.j          2b
6:                c.j          13f
7:                jal          sp, 22f
8:                jal          t1, 24f
9:                jal          ra, 8b
10:               c.j          25f
11:               c.j          23f
12:               c.j          4b
13:               c.j          10b
14:               c.j          12b
15:               c.j          5b
16:               jal          t1, 9b
17:               c.j          28f
18:               c.j          27f
19:               jal          t1, 0b
20:               jal          t1, 14b
21:               jal          t1, 1b
22:               c.j          17b
23:               c.j          7b
24:               c.j          11b
25:               jal          t1, 16b
26:               c.j          21b
27:               jal          ra, 20b
28:               nop
                  la           a6, region_0+1385 #start load_store_instr_stream_1
                  la           s3, region_0+1001 #start load_store_instr_stream_0
                  sb           s4, -3(a6)
                  lh           s9, -3(s3)
                  lb           a5, -29(s3)
                  la           a3, region_0+145 #start load_store_instr_stream_2
                  sb           a5, 26(s3)
                  lb           a0, -6(a6)
                  sh           s2, 1827(a3)
                  lbu          s6, 2(a6)
                  lw           sp, 1055(a3)
                  lbu          zero, 8(a6)
                  lhu          a0, 49(s3)
                  lbu          s10, -4(a6)
                  lb           s0, 36(s3)
                  lb           sp, -16(a6)
                  sb           a3, -15(a6)
                  lbu          s8, 348(a3)
                  sb           a6, -63(s3)
                  lbu          a0, -1(a6)
                  lb           s0, 510(a3)
                  sh           ra, -55(s3)
                  sb           s11, -4(s3)
                  sb           s7, 1159(a3) #end load_store_instr_stream_2
                  lbu          t4, 12(a6) #end load_store_instr_stream_1
                  sh           a5, -55(s3) #end load_store_instr_stream_0
                  la           a6, region_0+369 #start load_store_instr_stream_1
                  la           t3, region_0+1749 #start load_store_instr_stream_0
                  lb           s9, 10(t3)
                  sb           s8, 36(t3)
                  sh           s6, 225(a6)
                  sb           t3, 906(a6)
                  lb           s3, 0(t3)
                  sb           s1, 452(a6)
                  sb           s4, -31(t3)
                  sh           a2, -293(a6)
                  lbu          s4, 32(t3)
                  lbu          zero, 108(a6)
                  lbu          s3, -42(t3)
                  sb           a1, 353(a6)
                  lb           a5, -36(t3)
                  lbu          t4, 439(a6) #end load_store_instr_stream_1
                  sw           t5, -25(t3)
                  lw           s7, 47(t3) #end load_store_instr_stream_0
                  la           gp, region_0+454 #start load_store_instr_stream_0
                  lhu          a2, 1410(gp)
                  la           a1, region_0+1469 #start load_store_instr_stream_1
                  lw           t2, -157(a1)
                  lb           t5, 483(gp)
                  sw           a5, 7(a1)
                  sb           s10, 753(gp)
                  sh           t1, 688(gp)
                  lbu          t4, -74(a1)
                  sb           zero, -43(a1)
                  lbu          zero, 96(a1) #end load_store_instr_stream_1
                  lb           a4, 843(gp) #end load_store_instr_stream_0
                  la           a6, region_1+1509 #start load_store_instr_stream_1
                  la           s6, region_0+172 #start load_store_instr_stream_0
                  lh           s9, 1(a6)
                  lbu          s0, -10(a6)
                  lb           s1, 1613(s6)
                  sh           a6, 354(s6)
                  sw           t3, -5(a6)
                  sb           t4, 991(s6)
                  sb           s3, -2(a6)
                  lb           zero, 1433(s6)
                  sb           s3, 969(s6)
                  lbu          a3, 1225(s6)
                  lh           gp, -5(a6)
                  sb           s10, 333(s6)
                  lbu          t0, -12(a6)
                  sh           s0, 5(a6)
                  lb           a3, 1506(s6)
                  lb           a1, 15(a6)
                  sb           s0, -10(a6) #end load_store_instr_stream_1
                  lhu          a3, 944(s6)
                  lhu          s5, 252(s6) #end load_store_instr_stream_0
main_45:          jal          gp, 11f
0:                c.j          7f
1:                c.j          15f
2:                c.j          3f
3:                jal          ra, 4f
4:                jal          t1, 9f
5:                jal          t1, 14f
6:                jal          ra, 2b
7:                jal          t0, 10f
8:                c.j          0b
9:                jal          ra, 13f
10:               jal          a4, 12f
11:               jal          s6, 8b
12:               c.j          6b
13:               c.j          5b
14:               jal          ra, 1b
15:               divu         s9, a0, s11
                  la           a0, region_1+1947 #start riscv_hazard_instr_stream_6
                  lbu          s3, -8(a0)
                  lbu          t2, 0(a0)
                  lhu          s0, 9(a0)
                  lbu          a4, -14(a0)
                  lb           t2, -4(a0)
                  c.andi       s0, 28
                  lw           s3, 9(a0)
                  lb           gp, -12(a0)
                  c.xor        a4, s0
                  sub          s9, s3, s9
                  sh           gp, 15(a0)
                  c.addi       s3, -1
                  sb           s0, 12(a0)
                  srlw         s9, s3, s0
                  c.and        s0, a4
                  sb           a4, 9(a0)
                  lb           t2, -14(a0)
                  sb           s0, -2(a0)
                  nop
                  lbu          s3, -16(a0)
                  .4byte 0x00100073 # ebreak
                  divuw        gp, s3, a4
                  lb           gp, -10(a0)
                  lb           t2, 9(a0)
                  sb           s9, 2(a0)
                  sb           s3, 7(a0)
                  ld           a4, 5(a0)
                  sb           gp, -14(a0)
                  csrrc        s3, 0x340, a4
                  lbu          s9, 16(a0)
                  lui          s3, 386584
                  sb           s3, -10(a0)
                  add          s9, t2, s9
                  lb           gp, -13(a0)
                  lw           gp, 13(a0)
                  ld           gp, -3(a0)
                  lbu          gp, -5(a0)
                  sh           gp, -15(a0)
                  slli         a4, gp, 37
                  sb           s0, 8(a0)
                  sb           s0, 8(a0) #end riscv_hazard_instr_stream_6
main_33:          jal          gp, 13f
0:                c.j          12f
1:                c.j          10f
2:                jal          gp, 22f
3:                jal          t1, 27f
4:                jal          s1, 7f
5:                c.j          9f
6:                c.j          17f
7:                c.j          0b
8:                c.j          20f
9:                c.j          25f
10:               jal          ra, 24f
11:               c.j          18f
12:               c.j          21f
13:               c.j          19f
14:               c.j          2b
15:               c.j          14b
16:               c.j          1b
17:               c.j          4b
18:               jal          ra, 23f
19:               jal          ra, 16b
20:               jal          ra, 11b
21:               jal          ra, 3b
22:               c.j          8b
23:               jal          ra, 28f
24:               jal          sp, 6b
25:               c.j          26f
26:               jal          ra, 15b
27:               c.j          5b
28:               c.srli       a1, 30
                  la           t5, region_1+1289 #start riscv_load_store_rand_instr_stream_6
                  lh           a1, -7(t5)
                  fence.i
                  c.subw       a5, a5
                  sb           s11, 0(t5)
                  subw         s6, s11, s10
                  csrrsi       s3, 0x340, 0
                  csrrsi       t1, 0x340, 0
                  csrrw        a3, 0x340, s11
                  csrrwi       gp, 0x340, 6
                  lb           s5, 2(t5)
                  slliw        a1, a0, 2
                  sra          s7, ra, s3
                  sra          s5, s3, ra
                  sb           s10, 0(t5)
                  lbu          zero, -8(t5)
                  sh           t4, 1(t5)
                  lw           s10, -1(t5)
                  xori         s9, t3, -39
                  sll          a1, a6, a1
                  auipc        s3, 805730
                  sd           t2, -9(t5)
                  subw         a5, s11, s6
                  csrrci       s2, 0x340, 0
                  sb           t0, -12(t5)
                  mulhu        gp, t0, a3
                  srai         s3, ra, 38
                  sb           s6, -6(t5)
                  lh           s7, -11(t5)
                  sb           gp, 16(t5)
                  sh           a5, 5(t5)
                  sltiu        s4, a7, 1265
                  add          gp, s0, t2
                  lhu          t3, -11(t5)
                  slti         zero, a0, 1213
                  lb           s1, -6(t5)
                  srl          s4, s5, a0
                  srai         t0, zero, 30
                  sw           tp, -5(t5)
                  lbu          t3, 16(t5)
                  andi         s9, t5, -1314
                  lhu          a7, 9(t5)
                  lbu          s8, 2(t5) #end riscv_load_store_rand_instr_stream_6
                  la           sp, region_1+686 #start riscv_load_store_rand_instr_stream_1
                  c.add        s7, gp
                  srai         a4, gp, 60
                  slt          gp, ra, t3
                  lbu          a4, 1233(sp)
                  lhu          s10, 744(sp)
                  lw           s9, 286(sp)
                  sb           a4, 1019(sp)
                  sb           s1, 399(sp)
                  c.nop
                  srli         s7, zero, 14
                  lb           s8, 594(sp)
                  sb           a0, 846(sp)
                  c.sub        a5, s1
                  lb           ra, 771(sp)
                  sb           s11, 99(sp)
                  addiw        s0, a6, 1465
                  lb           a3, 313(sp)
                  sllw         a3, s1, a7
                  lbu          s9, 237(sp)
                  lhu          t4, 1210(sp)
                  lb           zero, 1065(sp)
                  xor          a3, a5, a3
                  slt          t2, a1, s2
                  sb           a2, 973(sp)
                  sb           t2, 726(sp)
                  sraiw        t4, tp, 10
                  div          a4, s8, s11
                  lb           a1, 276(sp)
                  srlw         s3, s6, s2
                  sw           a3, 86(sp)
                  nop
                  lhu          a6, 918(sp)
                  sra          t5, t2, t0
                  or           s0, t4, tp
                  lbu          a7, 219(sp)
                  lui          t2, 70949
                  sb           a2, 607(sp)
                  sub          s5, a5, a3
                  sh           s6, 474(sp)
                  lb           a3, -73(sp)
                  c.ebreak;c.nop;
                  sb           s4, 687(sp) #end riscv_load_store_rand_instr_stream_1
                  la           s6, region_1+1781 #start load_store_instr_stream_1
                  lbu          t3, 0(s6)
                  la           s4, region_0+573 #start load_store_instr_stream_0
                  sb           s9, 3(s6)
                  sb           a5, 64(s4)
                  lw           a7, 39(s4)
                  sb           s4, -38(s4)
                  lw           t0, -13(s6)
                  lbu          gp, 4(s6)
                  sb           s7, 0(s6)
                  lbu          s0, 5(s4)
                  sb           s4, -9(s6)
                  lbu          s10, 63(s4)
                  lb           s1, 10(s6)
                  sh           s11, 5(s6)
                  lb           ra, 12(s6) #end load_store_instr_stream_1
                  lbu          s8, 42(s4)
                  lh           t4, -7(s4) #end load_store_instr_stream_0
                  la           t5, region_0+1116 #start riscv_load_store_rand_instr_stream_24
                  sw           t3, -48(t5)
                  addi         a7, tp, 1638
                  sraiw        a7, a1, 18
                  sb           a5, -37(t5)
                  lh           a7, 16(t5)
                  addw         a5, sp, s4
                  sb           ra, -43(t5)
                  divuw        t1, a6, s9
                  sw           t3, 12(t5)
                  c.nop
                  c.ebreak;c.nop;
                  sb           a4, -5(t5)
                  nop
                  and          a4, zero, a6
                  mulw         s4, s11, a3
                  csrrci       s7, 0x340, 18
                  mulw         a3, t5, a4
                  c.xor        a0, a0
                  lhu          s7, -22(t5)
                  divuw        s8, a1, s2
                  mul          t3, s11, a6
                  lh           a4, 2(t5)
                  or           s2, a6, s7
                  divw         s10, tp, s3
                  sb           t4, 30(t5)
                  c.sub        a5, s0
                  sb           a2, -1(t5)
                  sb           t0, 63(t5)
                  lw           s3, 40(t5)
                  c.addi       s8, 29
                  sb           sp, 61(t5)
                  .4byte 0x00100073 # ebreak
                  remu         s1, t4, a3
                  lh           s2, 4(t5)
                  sb           a3, -31(t5)
                  slti         sp, a6, 7
                  fence
                  fence.i
                  sb           zero, -35(t5)
                  nop
                  c.andi       a0, -1
                  divuw        gp, s7, s6
                  lhu          s8, 32(t5) #end riscv_load_store_rand_instr_stream_24
                  la           sp, region_1+277 #start riscv_hazard_instr_stream_10
                  lbu          s5, -23(sp)
                  mulhu        a2, a2, a2
                  c.xor        a2, a2
                  fence.i
                  lbu          s2, -58(sp)
                  sb           a4, 39(sp)
                  mulhu        a4, a2, a2
                  sb           a2, 54(sp)
                  lbu          a6, -54(sp)
                  sb           s5, -32(sp)
                  lb           a4, 23(sp)
                  slli         t0, s2, 10
                  sra          s5, a4, a2
                  lbu          a6, 34(sp)
                  sb           a6, -50(sp)
                  divw         a6, a2, t0
                  sb           a6, -8(sp)
                  xor          s2, a2, s5
                  lbu          a4, -6(sp)
                  lb           a6, -30(sp)
                  sb           a4, -40(sp)
                  sh           s5, 15(sp)
                  lb           s2, -20(sp)
                  lb           a6, -41(sp)
                  lbu          a2, 48(sp)
                  c.mv         s2, t0
                  c.nop
                  lbu          t0, -30(sp)
                  sraiw        a4, a6, 12
                  sh           a2, 31(sp)
                  add          s5, t0, t0
                  nop
                  lh           a6, -53(sp)
                  lbu          s2, -20(sp)
                  sh           a6, -9(sp)
                  remuw        s5, a2, t0
                  xori         s2, a2, 1719
                  lb           t0, -8(sp)
                  lb           a2, 6(sp)
                  c.lui        a6, 14
                  lh           t0, -1(sp)
                  lh           s2, 37(sp)
                  remuw        a2, a6, a4
                  xor          s2, s2, a6
                  c.sub        a4, a2
                  sb           a2, -39(sp)
                  csrrw        a2, 0x340, a4
                  lbu          s2, -40(sp)
                  lbu          s5, 53(sp) #end riscv_hazard_instr_stream_10
main_46:          jal          gp, 4f
0:                c.j          13f
1:                c.j          12f
2:                c.j          10f
3:                jal          ra, 2b
4:                c.j          3b
5:                c.j          1b
6:                jal          ra, 0b
7:                jal          ra, 8f
8:                c.j          14f
9:                jal          ra, 7b
10:               c.j          5b
11:               c.j          9b
12:               c.j          6b
13:               c.j          11b
14:               csrrc        a2, 0x340, a3
                  addi         sp, zero, 2 #init loop 0 counter
                  addi         a3, zero, -18 #init loop 0 limit
main_115_0_t:     c.addw       a2, a1
                  csrrsi       s8, 0x340, 16
                  addi         sp, sp, -7 #update loop 0 counter
                  remw         t0, s4, t5
                  bge          sp, a3, main_115_0_t #branch for loop 0
                  divuw        ra, s1, gp
                  la           a6, region_1+151 #start riscv_hazard_instr_stream_25
                  remuw        zero, sp, s7
                  c.srli       a5, 14
                  sb           s3, 35(a6)
                  srai         a5, zero, 43
                  lwu          s3, -95(a6)
                  lh           zero, -115(a6)
                  lh           t3, 123(a6)
                  srliw        sp, a5, 14
                  lbu          sp, 88(a6)
                  lbu          zero, 40(a6)
                  lb           s3, -113(a6)
                  lbu          s3, 60(a6)
                  lb           s3, 149(a6)
                  lb           t3, -125(a6)
                  sb           zero, 155(a6)
                  lbu          s3, 204(a6)
                  sraiw        t3, t3, 29
                  sb           s7, -25(a6)
                  remu         a5, zero, s7
                  srlw         a5, t3, a5
                  csrrw        s7, 0x340, sp
                  lwu          a5, 185(a6)
                  sb           zero, 231(a6)
                  lh           s3, -53(a6)
                  lh           sp, 59(a6)
                  slt          zero, s3, sp
                  mulhsu       zero, t3, s7
                  sraw         zero, t3, s7
                  divu         t3, s3, s3
                  sb           zero, 199(a6)
                  lb           s3, 121(a6)
                  c.mv         s7, t3
                  lhu          sp, 173(a6)
                  xori         s3, s3, 1201
                  lbu          s3, 120(a6)
                  remu         a5, s3, a5
                  csrrc        zero, 0x340, zero
                  c.addi16sp   sp, -16
                  sb           sp, 66(a6)
                  c.addiw      a5, 27
                  c.xor        a5, a5
                  fence.i
                  sh           s7, -101(a6) #end riscv_hazard_instr_stream_25
                  addi         s2, zero, -7 #init loop 0 counter
                  div          t2, s8, t6
                  sll          s4, s9, a6
                  .4byte 0x00100073 # ebreak
                  addi         t0, zero, 14 #init loop 0 limit
                  csrrwi       a5, 0x340, 13
                  remuw        t5, a1, a2
main_122_0_t:     xor          zero, s7, t2
                  addi         s2, s2, 7 #update loop 0 counter
                  c.addi4spn   a4, sp, 80
                  csrrsi       t5, 0x340, 28
                  c.slli       a4, 24
                  divw         s5, s6, s6
                  subw         t5, zero, gp
                  beq          s2, t0, main_122_0_t #branch for loop 0
                  srl          t2, s6, t6
                  la           sp, region_1+269 #start riscv_load_store_rand_instr_stream_13
                  xor          s8, s9, s7
                  csrrsi       t5, 0x340, 0
                  lbu          a7, 16(sp)
                  lb           gp, -10(sp)
                  lh           s10, -13(sp)
                  sb           t5, 2(sp)
                  lb           ra, -2(sp)
                  csrrci       s9, 0x340, 14
                  lh           t1, 13(sp)
                  c.subw       a4, a4
                  sll          s8, s11, t0
                  c.lui        t1, 2
                  c.subw       a5, s1
                  lb           t3, -3(sp)
                  c.subw       a5, a0
                  sll          t2, s3, s0
                  mulhu        a4, ra, s1
                  csrrs        a1, 0x340, s8
                  sraiw        s9, s4, 5
                  sd           ra, -5(sp)
                  and          a7, a3, a6
                  slli         s10, s2, 35
                  sraw         a6, s7, t6
                  srliw        s3, s1, 22
                  lh           a6, 13(sp)
                  addi         t5, a5, 1405
                  sb           a3, 0(sp)
                  addw         a0, a7, t0
                  mulhsu       a4, s8, s11
                  sh           zero, -15(sp)
                  c.or         a0, a0
                  lb           t1, 5(sp)
                  remu         s6, a7, a7
                  addi         s5, t5, 86
                  c.add        s3, s4
                  ld           a6, 11(sp) #end riscv_load_store_rand_instr_stream_13
                  la           ra, region_0+1019 #start riscv_load_store_hazard_instr_stream_7
                  lb           t4, -33(ra)
                  lh           a6, -33(ra)
                  lb           s10, 22(ra)
                  lb           s6, 22(ra)
                  sraw         s10, s7, t5
                  sb           zero, 22(ra)
                  lbu          zero, 22(ra)
                  lb           t3, 22(ra)
                  lbu          zero, 22(ra)
                  sb           s7, -27(ra)
                  sd           ra, -27(ra)
                  lb           t5, -27(ra)
                  lb           s10, 19(ra)
                  lh           t2, 19(ra)
                  lb           t4, 19(ra)
                  lh           a2, 19(ra)
                  sw           zero, 37(ra)
                  sb           t6, -9(ra)
                  lhu          s7, -9(ra)
                  sb           zero, -9(ra) #end riscv_load_store_hazard_instr_stream_7
                  la           s0, region_1+1536 #start load_store_instr_stream_1
                  la           t4, region_0+1043 #start load_store_instr_stream_0
                  lb           s10, -228(t4)
                  lb           a6, -39(t4)
                  sw           a3, 57(t4)
                  lbu          a0, -197(t4)
                  lw           s5, -219(t4)
                  lhu          s8, 44(s0)
                  lbu          a4, 11(s0)
                  lbu          a0, -149(t4)
                  sb           s7, 201(t4)
                  lb           s2, 11(s0)
                  lbu          t2, -47(s0)
                  lw           s2, 113(t4)
                  lb           s4, 58(s0)
                  sh           t0, -243(t4)
                  lbu          a3, -11(s0) #end load_store_instr_stream_1
                  sh           s11, -121(t4) #end load_store_instr_stream_0
main_42:          jal          gp, 7f
0:                c.j          12f
1:                c.j          11f
2:                c.j          0b
3:                jal          t1, 10f
4:                c.j          3b
5:                jal          t0, 6f
6:                c.j          2b
7:                jal          ra, 8f
8:                jal          t1, 9f
9:                c.j          4b
10:               jal          ra, 1b
11:               jal          ra, 5b
12:               srliw        t1, s3, 28
                  la           a1, region_1+871 #start load_store_instr_stream_0
                  la           s8, region_1+1458 #start load_store_instr_stream_2
                  la           a0, region_1+705 #start load_store_instr_stream_1
                  sb           s9, 374(a0)
                  la           gp, region_1+298 #start load_store_instr_stream_3
                  lb           s3, 572(a1)
                  sb           s10, -236(a0)
                  sd           s1, -1226(s8)
                  lh           a7, 102(gp)
                  sb           s7, -438(a1)
                  lh           s10, 969(a0)
                  lb           s7, 163(gp)
                  lbu          zero, -63(gp)
                  lhu          t2, -898(s8)
                  sh           t1, 54(gp)
                  sb           tp, 818(a1)
                  lb           s7, -183(s8)
                  lb           a2, -126(gp)
                  lbu          t4, -700(a0)
                  sh           s5, 1075(a1)
                  lbu          s6, 141(s8)
                  lhu          s3, -637(a0)
                  lb           s0, -560(a1)
                  lbu          s10, 123(gp)
                  sb           s6, 882(a0)
                  lbu          t4, -1395(s8)
                  lbu          a5, -350(a1)
                  lbu          t0, 449(s8)
                  lb           a2, 195(gp)
                  lbu          a2, 749(a0)
                  lb           t4, -210(s8)
                  sb           ra, -68(a1)
                  sb           zero, 73(gp)
                  lhu          a7, -378(s8) #end load_store_instr_stream_2
                  sb           s7, -491(a1)
                  sd           s0, 111(a0)
                  lbu          a5, -538(a0) #end load_store_instr_stream_1
                  lb           zero, 207(gp) #end load_store_instr_stream_3
                  lbu          a7, 632(a1) #end load_store_instr_stream_0
                  la           t1, region_1+641 #start riscv_load_store_rand_instr_stream_2
                  lbu          s4, 1012(t1)
                  srl          s7, a3, s9
                  addw         s9, s7, t5
                  sb           a1, 810(t1)
                  lbu          s10, 469(t1)
                  or           s7, a5, s4
                  lbu          zero, 570(t1)
                  andi         s9, t2, 816
                  lb           a1, -216(t1)
                  sltu         gp, s1, s4
                  lb           t2, -180(t1)
                  sb           s8, -609(t1)
                  srl          a1, t4, t5
                  lbu          s6, -438(t1)
                  addw         zero, a1, a7
                  lbu          a3, 482(t1)
                  slti         t5, t3, -1713
                  remu         zero, s9, a4
                  c.mv         a3, t5
                  lbu          s1, -279(t1)
                  remw         gp, t5, s0
                  sb           s7, 0(t1)
                  mulhsu       t5, t6, s0
                  csrrs        t2, 0x340, s10
                  remw         a4, a6, a7
                  sllw         a7, t6, s4
                  lhu          s9, 757(t1)
                  csrrwi       gp, 0x340, 17
                  c.srli       a5, 31
                  mulh         gp, a4, tp
                  lwu          s10, 495(t1)
                  srliw        t4, a1, 25
                  sb           a6, 396(t1)
                  csrrwi       s5, 0x340, 10
                  lb           s5, 763(t1)
                  sb           s5, -36(t1)
                  rem          s9, t6, tp
                  remuw        s1, s8, ra
                  andi         ra, s2, -1434
                  c.srli       a0, 19
                  sb           a3, 482(t1)
                  c.addi       s10, 7
                  subw         t0, s8, zero
                  lb           t4, 225(t1) #end riscv_load_store_rand_instr_stream_2
                  la           a3, region_0+1454 #start riscv_hazard_instr_stream_23
                  csrrc        t3, 0x340, a1
                  sraw         a0, s10, s10
                  sb           t3, 30(a3)
                  lb           a1, 191(a3)
                  slt          s3, s10, s10
                  add          s10, s10, a0
                  sb           s10, 129(a3)
                  lb           a0, 115(a3)
                  c.srai       a4, 26
                  lb           a1, -17(a3)
                  c.nop
                  sraw         a1, t3, a4
                  lbu          a1, 207(a3)
                  and          s10, a0, s10
                  c.subw       a0, a0
                  c.add        a4, a4
                  remuw        a4, a0, s10
                  addiw        a1, a4, 1148
                  add          s10, s3, s3
                  lhu          a4, -250(a3)
                  c.and        a0, a0
                  lbu          s10, -256(a3)
                  lb           a1, 39(a3)
                  remu         t3, a4, a1
                  mulw         a1, s10, a0
                  lw           a0, -198(a3)
                  sub          s10, a0, t3
                  lbu          t3, 152(a3)
                  sltu         s3, a0, a0
                  div          a4, s3, s3
                  lh           s3, -22(a3)
                  lhu          s3, -164(a3)
                  lh           a4, 14(a3)
                  sllw         a1, a4, s3
                  divw         t3, t3, s3
                  srliw        s10, a1, 18
                  lbu          s10, 160(a3)
                  sltu         a4, s3, a0
                  lh           a4, 58(a3) #end riscv_hazard_instr_stream_23
                  la           sp, region_1+82 #start riscv_load_store_rand_instr_stream_9
                  lbu          t2, -4(sp)
                  sb           s4, 13(sp)
                  lb           s7, -3(sp)
                  sra          s7, a2, s4
                  sb           a2, 15(sp)
                  c.addi       t2, -1
                  sra          s6, tp, s7
                  subw         a6, a4, a0
                  andi         s10, t1, 1970
                  lbu          s10, -1(sp)
                  lh           t2, 16(sp)
                  slt          s4, s1, t0
                  div          s1, t2, s11
                  lb           t0, 10(sp)
                  lb           a3, 9(sp)
                  lb           a5, -14(sp)
                  sraiw        a0, a0, 29
                  lhu          t0, 14(sp)
                  c.nop
                  sllw         t4, s0, gp
                  or           a4, a5, a0
                  sltiu        a5, zero, 1500
                  c.lui        a1, 26
                  .4byte 0x00100073 # ebreak
                  lbu          a2, -9(sp)
                  lhu          t1, 6(sp)
                  lbu          t3, 16(sp)
                  lbu          s5, 13(sp)
                  lui          s7, 948614
                  addw         ra, s6, a3
                  rem          t5, s5, s9
                  and          s7, t6, s0
                  sltiu        s6, a4, -547
                  lb           t5, 5(sp)
                  lhu          s5, -12(sp)
                  lh           t1, 8(sp)
                  lb           s0, 4(sp)
                  sh           s0, 4(sp)
                  xori         s4, zero, -303
                  mulw         a5, t2, sp
                  srlw         s6, s1, t3
                  sb           a7, 4(sp)
                  srli         a4, s11, 9
                  add          a6, s8, t4
                  csrrwi       s9, 0x340, 18
                  c.addi       s9, 14
                  lbu          s10, 13(sp)
                  csrrci       a3, 0x340, 0
                  lb           s5, 12(sp)
                  sh           t2, 8(sp)
                  sh           t2, -12(sp) #end riscv_load_store_rand_instr_stream_9
                  la           sp, region_1+477 #start riscv_hazard_instr_stream_17
                  sltu         s2, t4, a2
                  srlw         s2, t1, t1
                  fence
                  and          t4, a7, a7
                  c.addw       a2, a2
                  lh           a7, -13(sp)
                  nop
                  sw           a7, 3(sp)
                  srliw        a2, t1, 2
                  div          a2, a7, t4
                  lbu          t1, 4(sp)
                  addi         s2, s2, 1789
                  c.ebreak;c.nop;
                  lbu          t1, -16(sp)
                  lwu          s2, -5(sp)
                  lbu          t1, 8(sp)
                  c.sub        a2, a2
                  csrrwi       s2, 0x340, 3
                  c.addi       a7, -1
                  lb           t1, 4(sp)
                  lb           t4, 14(sp)
                  sb           a7, 2(sp)
                  remu         a2, a2, a7
                  c.and        a2, a2
                  lbu          a7, -6(sp)
                  slliw        t1, t1, 0
                  srl          t4, t1, s2
                  lb           t4, -10(sp) #end riscv_hazard_instr_stream_17
                  la           sp, region_0+1268 #start riscv_load_store_hazard_instr_stream_9
                  lhu          a1, -318(sp)
                  lhu          a1, 688(sp)
                  sltiu        a7, s2, -59
                  lbu          a4, 688(sp)
                  sb           t6, -213(sp)
                  lhu          a5, 282(sp)
                  csrrs        s5, 0x340, a3
                  sb           a3, 277(sp)
                  lb           a1, 277(sp)
                  lw           ra, 372(sp)
                  xor          s2, s2, s7
                  lbu          a7, -119(sp)
                  lbu          s8, -317(sp)
                  csrrci       s7, 0x340, 0
                  sb           a2, -84(sp)
                  lwu          gp, -84(sp)
                  csrrc        gp, 0x340, a4
                  sh           sp, 178(sp)
                  sd           t0, 476(sp)
                  sb           a3, 476(sp)
                  sb           s0, -1107(sp)
                  lh           a6, 284(sp) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_1+1539 #start riscv_load_store_rand_instr_stream_26
                  andi         zero, s6, -123
                  sb           sp, -27(sp)
                  c.slli       a0, 10
                  lbu          s1, -21(sp)
                  remu         s8, s1, ra
                  xor          s0, s9, s1
                  addw         s10, s10, zero
                  sd           t0, -27(sp)
                  lbu          s5, 36(sp)
                  sltu         s4, s0, a2
                  lbu          a7, -17(sp)
                  sb           s6, 30(sp)
                  mulhsu       t5, ra, t0
                  lb           s7, -28(sp)
                  lbu          s0, -45(sp)
                  sb           a1, 22(sp)
                  c.subw       a5, s0
                  lbu          s9, 64(sp)
                  lbu          zero, 0(sp)
                  lhu          a4, 63(sp)
                  lb           s8, -16(sp)
                  remuw        a5, a2, s11
                  lhu          s1, -35(sp)
                  xori         a6, s0, 1729
                  lb           a5, 0(sp)
                  lbu          a1, -42(sp)
                  sraiw        s9, s11, 6
                  sraw         t3, zero, s10
                  sra          a7, zero, ra
                  sb           gp, -22(sp)
                  lbu          ra, 21(sp)
                  sb           a6, 51(sp)
                  lbu          zero, -38(sp) #end riscv_load_store_rand_instr_stream_26
main_32:          jal          gp, 9f
0:                jal          t1, 3f
1:                c.j          6f
2:                jal          ra, 4f
3:                jal          t0, 8f
4:                c.j          5f
5:                c.j          7f
6:                c.j          0b
7:                jal          ra, 10f
8:                c.j          2b
9:                c.j          1b
10:               srlw         s5, a2, s3
                  la           sp, region_0+512 #start riscv_hazard_instr_stream_24
                  lbu          s0, 665(sp)
                  sltiu        a3, ra, 1693
                  c.xor        s0, a2
                  xor          a2, t4, a3
                  lh           a3, 878(sp)
                  slt          t4, s9, s9
                  lb           a2, 551(sp)
                  srai         s9, a3, 19
                  xor          s9, t4, s9
                  lb           a2, 573(sp)
                  lhu          t4, 1438(sp)
                  mulhu        s0, s0, t4
                  lb           a3, -191(sp)
                  lh           ra, 1246(sp)
                  mulh         ra, a2, a3
                  csrrw        ra, 0x340, a2
                  mulh         a2, a3, ra
                  c.mv         ra, a2
                  sraw         a2, t4, a3
                  andi         t4, s9, -1126
                  lh           t4, 944(sp)
                  lbu          t4, -341(sp)
                  csrrsi       ra, 0x340, 0
                  subw         ra, s9, s0
                  or           t4, a2, ra
                  c.ebreak;c.nop;
                  addw         s9, s9, s0
                  auipc        s9, 458119
                  sb           s0, -443(sp)
                  sltu         s0, t4, a2
                  sb           ra, -369(sp)
                  lbu          a3, 264(sp)
                  lbu          s0, 663(sp)
                  sb           ra, 821(sp)
                  sll          s0, t4, a3
                  c.addiw      s0, 1
                  remu         s0, a3, s0
                  addiw        t4, ra, 1132
                  srlw         a3, a3, a2
                  sb           s9, -301(sp)
                  addw         s9, s0, s0
                  c.addi       a2, 18
                  lb           t4, 854(sp)
                  xori         s0, s0, 958
                  lh           s9, 1358(sp)
                  lb           s9, 292(sp) #end riscv_hazard_instr_stream_24
                  la           s5, region_1+38 #start riscv_load_store_hazard_instr_stream_5
                  sh           t6, 1080(s5)
                  sb           s8, 365(s5)
                  c.mv         t3, s11
                  c.and        a1, a0
                  lb           t1, 365(s5)
                  sw           s10, 498(s5)
                  c.or         a5, a4
                  lb           t0, 498(s5)
                  c.andi       a4, -1
                  add          s4, s6, t3
                  c.or         a4, s1
                  sh           t5, 498(s5)
                  lhu          a0, 498(s5)
                  lb           s6, 1762(s5)
                  lhu          s3, 1762(s5)
                  lhu          t0, 1762(s5)
                  lb           t3, 1762(s5) #end riscv_load_store_hazard_instr_stream_5
                  addi         a2, zero, -1 #init loop 1 counter
                  or           a6, zero, a4
                  c.addi       t1, -1
                  c.lui        s4, 1
                  sllw         s9, t4, a3
                  c.addi4spn   s1, sp, 16
                  addi         t0, zero, 17 #init loop 1 limit
main_111_1_t:     c.addi       t4, 28
                  auipc        s7, 766435
                  addi         a2, a2, 6 #update loop 1 counter
                  slliw        s4, t2, 24
                  addi         s0, zero, 6 #init loop 0 counter
                  c.sub        a5, s0
                  csrrs        t3, 0x340, s5
                  addi         zero, zero, 0 #init loop 0 limit
main_111_0_t:     xor          sp, tp, s8
                  addi         s0, s0, -6 #update loop 0 counter
                  slti         s2, s10, 1574
                  c.beqz       s0, main_111_0_t #branch for loop 0
                  sraw         t1, t1, a4
                  c.nop
                  bne          a2, t0, main_111_1_t #branch for loop 1
                  divw         a0, tp, gp
                  la           t5, region_0+608 #start load_store_instr_stream_4
                  la           a4, region_0+82 #start load_store_instr_stream_0
                  la           t2, region_0+1151 #start load_store_instr_stream_2
                  lb           a0, -333(t5)
                  la           s6, region_0+424 #start load_store_instr_stream_3
                  lbu          t0, 6(t2)
                  la           s10, region_0+1216 #start load_store_instr_stream_1
                  sd           t6, 9(t2)
                  lbu          s7, 1281(t5)
                  lb           zero, -709(s10)
                  lbu          zero, -10(t2)
                  lbu          t3, -265(t5)
                  lb           a1, 222(a4)
                  lb           gp, 10(t2)
                  sb           a6, 294(s10)
                  sh           a2, -58(s6)
                  lbu          t1, -404(t5)
                  ld           t0, 48(s6)
                  lb           a1, -1003(s10)
                  lw           s4, 9(t2)
                  sb           s5, 173(a4)
                  sb           s11, 115(a4)
                  sb           a5, -16(t2)
                  lh           t1, -40(s10)
                  lb           a7, -14(t2)
                  lh           s3, -10(s6)
                  lb           a2, 438(s10)
                  lb           a0, 44(a4)
                  lb           a5, -1043(s10)
                  lb           a6, 38(s6)
                  lb           t0, -1185(s10)
                  lbu          s8, -43(s6)
                  sw           s3, 13(t2)
                  lhu          t1, 28(s6) #end load_store_instr_stream_3
                  lbu          s1, 71(t5) #end load_store_instr_stream_4
                  sw           t1, 66(a4)
                  sb           s4, 14(t2) #end load_store_instr_stream_2
                  sb           s9, 125(a4)
                  lh           a0, 438(s10) #end load_store_instr_stream_1
                  sb           t1, 190(a4) #end load_store_instr_stream_0
                  la           sp, region_1+1597 #start riscv_hazard_instr_stream_19
                  csrrwi       a5, 0x340, 3
                  auipc        a5, 682662
                  sw           s8, 67(sp)
                  addw         t4, s8, s0
                  c.nop
                  lhu          s4, -123(sp)
                  sb           s4, 126(sp)
                  csrrs        s0, 0x340, s4
                  lb           s8, -186(sp)
                  xori         s0, a5, -839
                  lbu          s0, -148(sp)
                  lbu          a5, -36(sp)
                  c.andi       s0, -1
                  lh           a5, 183(sp)
                  lbu          a5, 43(sp)
                  lb           s8, -44(sp)
                  sh           s8, -213(sp)
                  lb           s1, 234(sp)
                  lbu          t4, -106(sp)
                  add          a5, s0, s8
                  sub          s1, s8, s4
                  sh           s1, 73(sp)
                  sh           s0, 53(sp)
                  lw           s1, -57(sp)
                  srlw         a5, s0, a5
                  csrrc        s8, 0x340, s0
                  slt          a5, s0, s4
                  lbu          t4, 34(sp)
                  c.or         s1, s0
                  sw           s1, -57(sp)
                  addi         s1, s0, 1155
                  lb           t4, -17(sp)
                  srli         t4, t4, 58
                  sra          t4, s4, a5
                  lb           s8, 19(sp)
                  lb           s1, -87(sp)
                  lbu          s1, -99(sp)
                  lui          s1, 582599
                  c.mv         s0, s1
                  sb           s8, 146(sp) #end riscv_hazard_instr_stream_19
                  addi         t2, zero, 10 #init loop 1 counter
                  c.addi16sp   sp, -16
                  csrrw        t4, 0x340, t3
                  c.xor        a0, a4
                  sra          sp, t6, a6
                  srli         s1, s11, 20
                  addi         s3, zero, 20 #init loop 1 limit
                  c.add        a7, s3
                  c.addi4spn   s1, sp, 80
                  c.li         s6, 23
main_123_1_t:     c.addw       a5, s1
                  sra          zero, t0, t2
                  addi         t2, t2, 2 #update loop 1 counter
                  sltu         t1, s0, s2
                  c.andi       a3, 6
                  c.xor        a2, s1
                  addi         t5, zero, -1 #init loop 0 counter
                  c.slli       s1, 29
                  sraiw        t0, s4, 18
                  addi         a6, zero, 14 #init loop 0 limit
main_123_0_t:     c.or         s0, a5
                  addi         t5, t5, 2 #update loop 0 counter
                  div          a5, zero, s7
                  c.addw       a1, a3
                  nop
                  bltu         t5, a6, main_123_0_t #branch for loop 0
                  sraiw        a2, tp, 3
                  addiw        t0, s10, 723
                  nop
                  blt          t2, s3, main_123_1_t #branch for loop 1
                  mulhu        a2, s11, ra
                  la           a2, region_1+1383 #start load_store_instr_stream_1
                  sb           t2, -40(a2)
                  la           a6, region_0+607 #start load_store_instr_stream_0
                  lh           t3, -227(a2)
                  sb           tp, 170(a6)
                  lbu          s10, -116(a2)
                  lbu          a7, 54(a2)
                  sh           s4, -137(a6)
                  lbu          a3, 236(a6)
                  lb           s2, -119(a6)
                  lbu          s8, -47(a2) #end load_store_instr_stream_1
                  lbu          s1, 8(a6)
                  sb           tp, 44(a6) #end load_store_instr_stream_0
                  la           t3, region_1+1907 #start riscv_load_store_hazard_instr_stream_2
                  lw           zero, -251(t3)
                  lh           t5, -63(t3)
                  sb           s10, -42(t3)
                  lhu          s9, -185(t3)
                  sb           s9, -250(t3)
                  lb           t2, -202(t3)
                  sb           s6, -202(t3)
                  lh           a4, 3(t3)
                  c.xor        a4, a4
                  sh           a5, 3(t3)
                  sh           s6, 3(t3) #end riscv_load_store_hazard_instr_stream_2
main_44:          jal          gp, 22f
0:                c.j          8f
1:                c.j          25f
2:                jal          ra, 27f
3:                c.j          16f
4:                jal          t1, 29f
5:                c.j          6f
6:                c.j          13f
7:                c.j          12f
8:                jal          s6, 15f
9:                c.j          1b
10:               c.j          11f
11:               jal          ra, 17f
12:               c.j          2b
13:               jal          ra, 28f
14:               c.j          7b
15:               jal          t1, 24f
16:               c.j          10b
17:               c.j          21f
18:               c.j          4b
19:               jal          ra, 26f
20:               jal          ra, 9b
21:               jal          s7, 14b
22:               jal          t1, 23f
23:               c.j          5b
24:               c.j          3b
25:               jal          t1, 18b
26:               c.j          0b
27:               c.j          20b
28:               c.j          19b
29:               mulw         s8, a7, a0
                  la           s7, region_1+660 #start load_store_instr_stream_0
                  la           a7, region_0+1530 #start load_store_instr_stream_1
                  lb           gp, -31(a7)
                  lw           a6, 26(a7)
                  lhu          a2, 356(s7)
                  lb           t4, -13(a7)
                  lh           s4, 828(s7)
                  lbu          s6, -43(a7)
                  lbu          a6, -169(s7)
                  lbu          s4, 433(s7)
                  lbu          a2, -15(a7)
                  lbu          s1, 350(s7)
                  lbu          t3, 421(s7)
                  lhu          s2, -62(a7)
                  lw           t3, -504(s7)
                  lbu          t4, -19(a7)
                  sb           tp, 53(a7)
                  sb           s4, 1249(s7)
                  sh           s10, -36(a7) #end load_store_instr_stream_1
                  lhu          s5, 256(s7) #end load_store_instr_stream_0
                  la           t3, region_1+164 #start load_store_instr_stream_2
                  la           s7, region_1+1362 #start load_store_instr_stream_0
                  la           a1, region_1+1119 #start load_store_instr_stream_3
                  la           a4, region_1+1843 #start load_store_instr_stream_1
                  sb           a4, -85(t3)
                  lb           sp, -1056(a4)
                  lbu          a7, 16(a1)
                  lhu          zero, -90(t3)
                  lbu          s3, 61(s7)
                  lb           s8, 106(t3)
                  lb           a2, -8(a1)
                  sb           s1, 33(s7)
                  sd           a2, -34(s7)
                  sb           gp, 37(s7)
                  lbu          s8, -16(a1)
                  sb           a2, 123(t3)
                  sb           s10, -1(a1)
                  lbu          a6, -713(a4)
                  sb           t5, -911(a4)
                  lbu          a6, 92(a4)
                  lbu          s10, -120(t3)
                  lb           s10, -43(s7)
                  sh           a6, -138(t3)
                  sb           a2, -57(s7)
                  sb           s0, 14(a1)
                  sw           zero, -1023(a4)
                  sb           s9, -73(t3)
                  lb           t2, -1531(a4)
                  lbu          s6, 196(t3) #end load_store_instr_stream_2
                  lhu          a2, -9(a1)
                  lb           t2, 14(a1)
                  sw           zero, -3(a1)
                  lbu          a5, 45(s7)
                  sb           s8, -936(a4)
                  lbu          s6, -60(s7)
                  sb           t2, -1602(a4) #end load_store_instr_stream_1
                  lb           ra, -1(a1) #end load_store_instr_stream_3
                  lhu          sp, -40(s7) #end load_store_instr_stream_0
                  la           sp, region_0+1120 #start load_store_instr_stream_1
                  la           a6, region_1+216 #start load_store_instr_stream_0
                  c.ldsp       t4, 16(sp)
                  lbu          t5, -1(sp)
                  lb           t3, -60(a6)
                  sb           a3, -13(sp)
                  sb           s3, 5(sp)
                  lh           a2, -16(sp)
                  c.swsp       a3, 12(sp)
                  lb           t0, -35(a6)
                  sb           t5, 11(sp)
                  lb           a2, -63(a6)
                  lb           a5, -13(sp) #end load_store_instr_stream_1
                  sh           s10, 34(a6)
                  lhu          s9, -46(a6) #end load_store_instr_stream_0
                  la           s3, region_0+1836 #start riscv_hazard_instr_stream_8
                  srl          s4, a1, s4
                  sltiu        a1, s1, -416
                  c.srai       a3, 9
                  lb           t3, 3(s3)
                  c.sub        a3, s1
                  addiw        s4, sp, 630
                  c.addi       a1, -1
                  lbu          sp, 10(s3)
                  lbu          t3, -13(s3)
                  lb           a3, -10(s3)
                  c.lui        t3, 5
                  div          a1, s1, t3
                  nop
                  sb           s1, -11(s3)
                  sb           a3, -11(s3)
                  addiw        a1, a1, -778
                  lb           s1, 3(s3)
                  lbu          s1, -8(s3)
                  lb           a3, 11(s3)
                  div          sp, sp, t3
                  c.andi       s1, -1
                  c.subw       a3, s1
                  sb           s1, -9(s3)
                  lbu          a1, -3(s3)
                  c.nop
                  c.add        s4, a1
                  lhu          s4, 10(s3)
                  sb           t3, 6(s3)
                  lb           a1, -5(s3)
                  lb           s1, -1(s3)
                  lhu          t3, 2(s3)
                  remu         a3, s1, s4
                  mulhsu       t3, a3, a1
                  sw           s1, -4(s3)
                  remw         t3, s1, a1
                  sb           a3, 11(s3) #end riscv_hazard_instr_stream_8
                  la           a7, region_1+458 #start riscv_hazard_instr_stream_15
                  divu         gp, s6, gp
                  divu         t0, s9, s1
                  lb           s9, 1(a7)
                  ld           s6, -2(a7)
                  lbu          gp, -3(a7)
                  srl          t0, a1, s6
                  lh           s1, 14(a7)
                  sb           gp, -5(a7)
                  lb           t0, -15(a7)
                  sb           t0, 1(a7)
                  c.ebreak;c.nop;
                  sra          t0, s6, gp
                  c.srli       s1, 8
                  sltiu        t0, gp, -567
                  sb           gp, 14(a7)
                  c.lui        t0, 5
                  lb           t0, 9(a7)
                  sh           a1, 0(a7)
                  lh           s6, 14(a7)
                  lhu          s9, -16(a7)
                  lb           a1, 1(a7)
                  sh           gp, -10(a7)
                  lhu          a1, 8(a7)
                  lhu          gp, -12(a7)
                  subw         gp, s6, s6
                  fence.i
                  sb           t0, 16(a7)
                  lbu          gp, -14(a7)
                  sw           t0, -10(a7) #end riscv_hazard_instr_stream_15
main_51:          jal          gp, 8f
0:                c.j          12f
1:                jal          s9, 5f
2:                jal          ra, 15f
3:                c.j          6f
4:                c.j          13f
5:                jal          t1, 2b
6:                jal          s3, 19f
7:                jal          ra, 4b
8:                jal          ra, 18f
9:                c.j          16f
10:               c.j          3b
11:               c.j          0b
12:               c.j          17f
13:               c.j          1b
14:               jal          t4, 10b
15:               c.j          14b
16:               c.j          11b
17:               c.j          7b
18:               jal          ra, 9b
19:               c.slli       ra, 20
main_40:          jal          gp, 17f
0:                c.j          19f
1:                jal          a4, 6f
2:                c.j          0b
3:                c.j          10f
4:                jal          ra, 21f
5:                c.j          9f
6:                c.j          2b
7:                c.j          8f
8:                c.j          12f
9:                jal          ra, 13f
10:               c.j          4b
11:               jal          s3, 16f
12:               c.j          11b
13:               jal          t2, 1b
14:               c.j          15f
15:               jal          ra, 5b
16:               jal          ra, 18f
17:               c.j          14b
18:               jal          s7, 20f
19:               c.j          7b
20:               c.j          3b
21:               c.lui        s10, 21
                  addi         ra, zero, -4 #init loop 1 counter
                  c.ebreak;c.nop;
                  c.addi       t0, 29
                  srlw         t5, t6, a3
                  div          t0, s5, s11
                  addi         s9, zero, 15 #init loop 1 limit
main_110_1_t:     slt          s7, s6, a4
                  sra          a1, s4, s7
                  addi         ra, ra, 5 #update loop 1 counter
                  remw         gp, a4, s8
                  addiw        s8, s6, 251
                  srl          a0, t0, a6
                  remw         t2, sp, s1
                  addi         a4, zero, 6 #init loop 0 counter
                  c.srai       a2, 26
                  nop
                  mulhsu       s8, s10, gp
                  addi         zero, zero, 0 #init loop 0 limit
                  srliw        t4, a7, 10
                  and          a6, a7, s2
                  div          a5, a3, zero
main_110_0_t:     auipc        s1, 633174
                  srai         t3, a0, 24
                  c.srai       a1, 30
                  sra          t5, t2, s8
                  mulw         t1, a1, s7
                  addi         a4, a4, -1 #update loop 0 counter
                  sraw         t5, s4, tp
                  c.bnez       a4, main_110_0_t #branch for loop 0
                  auipc        gp, 904004
                  bltu         ra, s9, main_110_1_t #branch for loop 1
                  srlw         t0, a6, s9
                  la           s4, region_0+31 #start riscv_load_store_hazard_instr_stream_1
                  lb           a1, -5(s4)
                  sh           s10, -7(s4)
                  lb           gp, -7(s4)
                  lhu          s8, -7(s4)
                  lw           t5, -7(s4)
                  sb           a5, -7(s4)
                  lhu          t3, -7(s4)
                  lh           a7, -7(s4)
                  lbu          t5, -7(s4)
                  lbu          t4, -4(s4)
                  lbu          t1, -4(s4)
                  sb           a2, -4(s4)
                  lbu          s10, -4(s4)
                  lbu          a1, -4(s4)
                  c.lui        t2, 23
                  c.slli       t4, 30
                  lb           t3, -4(s4)
                  lb           t0, -4(s4)
                  sb           s9, -4(s4)
                  lbu          zero, -4(s4)
                  sb           a7, 8(s4) #end riscv_load_store_hazard_instr_stream_1
                  la           s2, region_1+1300 #start load_store_instr_stream_0
                  la           s6, region_1+636 #start load_store_instr_stream_4
                  la           t4, region_1+1421 #start load_store_instr_stream_2
                  la           t3, region_1+1947 #start load_store_instr_stream_1
                  lb           t2, 240(t4)
                  sb           tp, -142(s2)
                  la           s10, region_1+1682 #start load_store_instr_stream_3
                  sb           sp, -137(s2)
                  lh           a7, 11(t3)
                  sb           a7, -10(s2)
                  lbu          a7, 9(s10)
                  sb           zero, 12(t3)
                  sb           s9, -7(s10)
                  lb           a5, -249(s6)
                  lbu          s9, -226(t4)
                  sb           a6, -213(s2)
                  sb           a0, 162(t4)
                  lb           a4, 5(s10)
                  lb           a4, -16(t3)
                  lh           s1, 1350(s6)
                  lbu          sp, -29(t4)
                  lbu          a1, 2(t3)
                  lhu          s4, 3(t3)
                  sh           s8, 0(s10)
                  lb           a5, 277(s6)
                  sb           s9, 148(t4)
                  sh           s4, 154(s2)
                  lw           s0, 272(s6)
                  sb           a4, -7(s10)
                  lb           t1, -5(s10)
                  sb           tp, 10(t3)
                  lb           a2, -6(t3)
                  lhu          a5, -93(t4) #end load_store_instr_stream_2
                  lbu          s1, 552(s6)
                  sb           s11, 10(s10)
                  sb           s0, 3(s10) #end load_store_instr_stream_3
                  sb           t0, 696(s6) #end load_store_instr_stream_4
                  lbu          t1, -8(t3) #end load_store_instr_stream_1
                  sb           s3, 28(s2) #end load_store_instr_stream_0
                  la           sp, region_1+925 #start riscv_hazard_instr_stream_9
                  remu         a0, ra, a2
                  slli         gp, s7, 10
                  csrrw        zero, 0x340, ra
                  slli         a2, s7, 53
                  c.srli       a2, 29
                  lbu          ra, 24(sp)
                  lb           a2, -41(sp)
                  c.mv         a0, s7
                  mulh         a2, zero, zero
                  srli         s7, a0, 40
                  sb           gp, 8(sp)
                  mulhu        gp, zero, zero
                  lb           ra, -8(sp)
                  mulhu        s7, a2, ra
                  sb           a2, 8(sp)
                  lb           zero, 30(sp)
                  lbu          a2, -2(sp)
                  sra          gp, ra, ra
                  mulw         gp, gp, s7
                  and          a0, a2, a0
                  sb           gp, 45(sp)
                  addi         zero, zero, -1275
                  divuw        zero, gp, s7
                  andi         a2, ra, 1957
                  remuw        a2, s7, s7
                  lbu          a0, -13(sp)
                  sub          gp, gp, s7
                  sw           s7, -5(sp)
                  c.srai       a2, 25
                  lb           ra, 29(sp)
                  lhu          a2, 51(sp)
                  divw         a0, ra, a0
                  fence.i
                  div          gp, a0, a2
                  lhu          zero, 45(sp)
                  sltiu        zero, gp, 452
                  srliw        gp, s7, 25
                  lb           ra, 32(sp)
                  lhu          zero, 1(sp)
                  lb           ra, 32(sp)
                  c.sub        a2, a0
                  nop
                  slliw        gp, ra, 14
                  c.slli       s7, 8
                  lb           a2, -42(sp)
                  sb           gp, -9(sp) #end riscv_hazard_instr_stream_9
                  la           t2, region_1+145 #start riscv_load_store_rand_instr_stream_12
                  lhu          a4, 209(t2)
                  xori         a7, gp, -1957
                  c.addi16sp   sp, -16
                  lbu          a1, 214(t2)
                  c.ebreak;c.nop;
                  sb           t0, 106(t2)
                  lbu          s2, 250(t2)
                  c.addw       a1, a4
                  sb           s7, -74(t2)
                  lbu          s9, 196(t2)
                  lbu          sp, 141(t2)
                  sh           zero, -57(t2)
                  mulhu        gp, a5, a1
                  sraiw        t3, a4, 4
                  c.addi16sp   sp, 224
                  sltiu        t5, s6, -1756
                  lhu          a1, 165(t2)
                  c.andi       a0, -1
                  lb           t1, 164(t2)
                  ori          a2, t0, 1912
                  csrrc        t4, 0x340, t2
                  sub          s8, tp, a1
                  and          a2, a1, a5
                  srli         t3, a3, 29
                  auipc        a0, 426870
                  c.xor        a4, a5
                  sh           s5, -99(t2)
                  lb           t1, 78(t2)
                  csrrsi       a0, 0x340, 5
                  lbu          a6, 226(t2)
                  sh           a7, -37(t2)
                  srli         t4, s3, 0
                  lb           t3, 90(t2)
                  lbu          a6, -90(t2)
                  csrrwi       s1, 0x340, 1
                  sb           s6, -122(t2)
                  sltu         s2, zero, s11
                  addi         gp, a3, 1900
                  sw           tp, -117(t2)
                  sh           sp, -65(t2)
                  divw         s3, t6, t2
                  sb           gp, 139(t2)
                  lwu          s3, 7(t2) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_1+1229 #start riscv_load_store_hazard_instr_stream_8
                  sb           s2, 5(sp)
                  sh           s6, -3(sp)
                  sh           a1, -3(sp)
                  lb           s3, -14(sp)
                  sd           zero, -5(sp)
                  ld           s10, -5(sp)
                  fence.i
                  lbu          t2, -5(sp)
                  lbu          a3, -5(sp)
                  c.and        a1, a4
                  lbu          ra, -6(sp)
                  lb           s6, -6(sp) #end riscv_load_store_hazard_instr_stream_8
main_38:          jal          gp, 3f
0:                jal          t1, 17f
1:                c.j          10f
2:                jal          t1, 16f
3:                c.j          2b
4:                c.j          12f
5:                c.j          8f
6:                c.j          7f
7:                c.j          24f
8:                c.j          21f
9:                jal          a0, 6b
10:               c.j          15f
11:               c.j          13f
12:               c.j          1b
13:               jal          ra, 19f
14:               c.j          5b
15:               c.j          11b
16:               c.j          14b
17:               c.j          4b
18:               jal          a1, 0b
19:               jal          a2, 9b
20:               c.j          22f
21:               jal          t3, 20b
22:               jal          t1, 23f
23:               jal          ra, 18b
24:               slliw        a1, s2, 10
                  la           a7, region_1+36 #start riscv_load_store_hazard_instr_stream_11
                  sb           t0, 1897(a7)
                  lhu          s7, 1004(a7)
                  lhu          a0, 1004(a7)
                  sb           gp, 1915(a7)
                  sb           s8, 1118(a7)
                  lh           t5, 1118(a7)
                  lbu          a4, 1955(a7)
                  xor          t0, t1, a4
                  sb           t4, 1558(a7)
                  lui          s1, 389308
                  lb           t4, 1479(a7)
                  lb           gp, 1671(a7)
                  sltu         s8, a4, t1
                  lbu          s10, 231(a7)
                  lhu          t5, 1704(a7)
                  lbu          t4, 1895(a7)
                  remu         gp, s9, a3
                  lbu          s3, 1189(a7)
                  andi         s2, sp, -1481
                  slt          t2, s8, ra
                  lb           s6, 233(a7)
                  lw           t4, 864(a7)
                  lhu          t3, 864(a7)
                  sb           s1, 1000(a7)
                  .4byte 0x00100073 # ebreak
                  lb           t4, 1524(a7)
                  lb           s5, 1707(a7) #end riscv_load_store_hazard_instr_stream_11
                  la           t1, region_1+1132 #start riscv_load_store_hazard_instr_stream_24
                  lbu          s10, -71(t1)
                  sb           s9, -71(t1)
                  lb           gp, -71(t1)
                  slli         sp, t4, 58
                  c.slli       t2, 16
                  lbu          a6, 135(t1)
                  lbu          a3, -63(t1)
                  and          zero, s0, a2
                  lbu          s2, -63(t1)
                  addiw        t4, t6, -810
                  sb           a6, -63(t1)
                  sb           t1, -63(t1)
                  fence
                  sb           a0, 59(t1)
                  lhu          s1, 40(t1)
                  sb           sp, 40(t1)
                  lbu          t2, 31(t1) #end riscv_load_store_hazard_instr_stream_24
                  la           a6, region_1+390 #start load_store_instr_stream_1
                  la           t3, region_0+234 #start load_store_instr_stream_0
                  lh           ra, -22(a6)
                  lb           s4, 238(a6)
                  sh           s1, -136(t3)
                  sb           s7, -125(t3)
                  sh           s2, 1450(t3)
                  lbu          s6, -89(a6)
                  sb           s10, 864(t3)
                  lhu          a0, 120(a6)
                  sb           a6, 1050(t3)
                  sb           s7, 185(a6)
                  lh           a5, 1484(t3)
                  lh           gp, 96(a6) #end load_store_instr_stream_1
                  sb           t2, 1547(t3)
                  lb           a2, 1719(t3) #end load_store_instr_stream_0
                  la           s1, region_1+1546 #start load_store_instr_stream_3
                  la           s10, region_1+1163 #start load_store_instr_stream_1
                  lhu          t3, 16(s1)
                  la           a6, region_1+846 #start load_store_instr_stream_4
                  lhu          s3, 962(a6)
                  la           a4, region_1+1241 #start load_store_instr_stream_2
                  lw           t0, 10(s1)
                  sw           a6, -10(s1)
                  lb           a0, -242(s10)
                  lwu          sp, -10(s1)
                  lhu          a5, 768(a6)
                  lb           a7, 165(s10)
                  lbu          a2, 34(a4)
                  lhu          s5, -660(a6)
                  la           t4, region_1+1588 #start load_store_instr_stream_0
                  lbu          a3, 33(s1)
                  sb           tp, 34(a4)
                  lhu          a0, 187(s10)
                  lb           s3, -397(a6)
                  lbu          s4, -18(t4)
                  lw           a7, -450(a6)
                  lb           sp, 15(t4)
                  lb           s6, 21(t4)
                  sh           gp, 44(s1)
                  lbu          s5, -61(a4)
                  lh           s5, 23(a4)
                  lhu          t5, 109(s10)
                  sh           zero, 1146(a6)
                  lbu          s6, 49(s1) #end load_store_instr_stream_3
                  sb           t6, 575(a6)
                  sb           s2, -180(s10)
                  lbu          sp, 47(t4)
                  sb           s0, -12(a4)
                  lb           s8, 51(a4)
                  lbu          t5, -221(a6) #end load_store_instr_stream_4
                  sb           a5, -39(a4) #end load_store_instr_stream_2
                  sb           s3, -238(s10) #end load_store_instr_stream_1
                  lbu          a7, -63(t4) #end load_store_instr_stream_0
                  la           s2, region_1+1217 #start load_store_instr_stream_0
                  la           a0, region_0+1863 #start load_store_instr_stream_1
                  lh           a2, -13(s2)
                  lbu          a6, -217(a0)
                  lh           a3, -907(a0)
                  sb           t2, -12(s2)
                  lbu          a2, 0(s2)
                  lb           s5, -104(a0)
                  lb           a3, 6(s2)
                  sb           a4, -679(a0)
                  lhu          s4, -15(s2)
                  sb           s3, -281(a0)
                  lbu          s6, -138(a0)
                  lb           t2, -1491(a0)
                  sb           zero, -1138(a0)
                  sb           a7, 4(s2)
                  lbu          zero, -872(a0)
                  sh           t6, -709(a0) #end load_store_instr_stream_1
                  lbu          s6, 8(s2) #end load_store_instr_stream_0
                  la           t1, region_0+443 #start load_store_instr_stream_1
                  sb           s4, 36(t1)
                  lb           a5, -26(t1)
                  sb           s11, -174(t1)
                  la           s8, region_1+364 #start load_store_instr_stream_0
                  sb           zero, 235(t1)
                  sb           s4, 103(s8)
                  sb           t4, 203(t1)
                  sb           s2, 29(s8)
                  lh           t0, -151(t1)
                  sw           t5, -176(s8)
                  sb           s0, -255(s8)
                  ld           a4, -76(s8)
                  lbu          a3, 130(t1)
                  lbu          t2, -241(s8)
                  lbu          a7, 3(s8)
                  lb           a3, 25(s8)
                  sb           a2, 150(t1) #end load_store_instr_stream_1
                  sw           t2, -76(s8) #end load_store_instr_stream_0
                  la           t4, region_1+1620 #start load_store_instr_stream_1
                  la           s8, region_1+660 #start load_store_instr_stream_0
                  lh           s9, 58(s8)
                  sb           t5, 30(t4)
                  la           s2, region_1+1425 #start load_store_instr_stream_2
                  lbu          a0, -14(s2)
                  lhu          zero, 22(s8)
                  sb           a3, -46(s2)
                  sd           s7, -36(s8)
                  lb           s4, -56(s2)
                  sh           a0, 38(t4)
                  sh           s9, -9(s2)
                  lb           a7, -44(s2)
                  lhu          a0, -52(s8)
                  sb           tp, 61(s2)
                  lh           t3, -40(t4)
                  sb           s4, -51(t4)
                  sb           t3, -45(t4)
                  sh           s11, -14(s8)
                  lb           t2, 58(s2)
                  sb           t1, 46(s2)
                  sb           s7, 23(t4)
                  lbu          ra, 16(s2)
                  lbu          a3, -18(s8)
                  lb           s6, -3(t4)
                  sb           t3, 44(s2) #end load_store_instr_stream_2
                  sb           t3, 25(s8)
                  sb           t2, 40(t4) #end load_store_instr_stream_1
                  sb           t0, 64(s8) #end load_store_instr_stream_0
                  la           s7, region_0+1241 #start load_store_instr_stream_0
                  ld           s6, 23(s7)
                  la           s0, region_0+6 #start load_store_instr_stream_1
                  lb           a5, 59(s7)
                  lbu          a4, 1499(s0)
                  lhu          t1, 1274(s0)
                  lb           a5, 326(s0)
                  lb           sp, 28(s7)
                  lh           s4, 996(s0)
                  lb           gp, 9(s7)
                  sh           s11, 63(s7)
                  lbu          s1, 1268(s0)
                  sw           a4, -41(s7)
                  lbu          ra, 1135(s0) #end load_store_instr_stream_1
                  lb           t0, -16(s7)
                  sb           s1, -34(s7)
                  lw           t1, -13(s7) #end load_store_instr_stream_0
                  la           a5, region_1+1048 #start riscv_load_store_rand_instr_stream_16
                  lb           s2, -9(a5)
                  lb           a1, 2(a5)
                  srl          a4, tp, t4
                  csrrc        a1, 0x340, s11
                  divu         t1, zero, a6
                  addi         a1, s2, 142
                  lb           s0, 11(a5)
                  lbu          s5, -6(a5)
                  lw           a4, -12(a5)
                  c.andi       a0, -1
                  lb           t2, -9(a5)
                  c.li         a3, -1
                  ori          a3, s11, 1908
                  c.or         a4, a0
                  c.srai       s1, 30
                  auipc        s10, 918278
                  lbu          s10, -11(a5)
                  csrrci       a1, 0x340, 12
                  addiw        ra, s8, 1496
                  lbu          s1, 9(a5)
                  c.addi4spn   a2, sp, 640
                  mulh         t3, sp, s2
                  lbu          s4, 10(a5)
                  or           a6, a4, t6
                  lw           a7, -12(a5)
                  lh           a7, -14(a5)
                  or           s4, s10, zero
                  csrrs        s6, 0x340, s7
                  lb           s6, 13(a5)
                  addiw        a7, t5, 950
                  divw         sp, s6, t3
                  sltu         a1, t6, sp
                  xor          a4, t4, t6
                  c.addi16sp   sp, -16
                  lui          a2, 500796
                  lb           s8, -5(a5)
                  c.addw       a2, a1
                  lw           t1, -4(a5)
                  lh           a3, -6(a5)
                  lb           s2, 1(a5)
                  and          t0, t6, sp
                  sh           a6, -16(a5)
                  c.sw         a1, 4(a5)
                  c.nop
                  sb           zero, 0(a5) #end riscv_load_store_rand_instr_stream_16
main_52:          jal          gp, 8f
0:                c.j          7f
1:                jal          t1, 17f
2:                c.j          12f
3:                jal          ra, 19f
4:                c.j          18f
5:                jal          sp, 4b
6:                c.j          15f
7:                jal          ra, 3b
8:                c.j          0b
9:                jal          ra, 10f
10:               jal          t1, 21f
11:               c.j          1b
12:               jal          t0, 11b
13:               c.j          16f
14:               jal          ra, 5b
15:               c.j          9b
16:               jal          ra, 2b
17:               c.j          6b
18:               jal          ra, 13b
19:               jal          s5, 20f
20:               c.j          14b
21:               sraw         zero, s10, s9
main_30:          jal          gp, 3f
0:                jal          ra, 5f
1:                jal          ra, 8f
2:                c.j          15f
3:                c.j          6f
4:                jal          ra, 11f
5:                c.j          1b
6:                jal          t1, 0b
7:                c.j          13f
8:                jal          t1, 14f
9:                c.j          10f
10:               c.j          12f
11:               c.j          2b
12:               jal          ra, 7b
13:               jal          ra, 16f
14:               jal          ra, 4b
15:               jal          s5, 9b
16:               c.addi       s0, 17
                  addi         t1, zero, 9 #init loop 0 counter
                  c.nop
                  srai         s8, t4, 21
                  csrrc        t0, 0x340, s11
                  csrrs        s9, 0x340, s10
                  slt          a6, t4, s5
                  sllw         s10, s7, s1
                  addi         s4, zero, 3 #init loop 0 limit
                  c.addw       a1, s0
                  or           zero, s11, s5
main_120_0_t:     c.subw       a0, s1
                  c.nop
                  addi         t1, t1, -2 #update loop 0 counter
                  csrrsi       zero, 0x340, 10
                  c.nop
                  addi         gp, s9, -425
                  c.addi       t3, -1
                  csrrci       s1, 0x340, 0
                  divw         a1, a6, a5
                  c.andi       a4, -1
                  sra          t2, s11, t0
                  bgeu         t1, s4, main_120_0_t #branch for loop 0
                  mulw         t5, a2, s11
                  la           ra, region_0+1558 #start riscv_load_store_rand_instr_stream_15
                  lbu          s1, 1(ra)
                  csrrsi       s2, 0x340, 20
                  nop
                  addi         zero, s4, -1094
                  lw           t2, 62(ra)
                  c.subw       a0, a0
                  srai         t4, t1, 49
                  sb           t2, -10(ra)
                  xor          s9, sp, s2
                  lbu          a5, 61(ra)
                  ori          s7, a7, 755
                  sb           s3, 24(ra)
                  lbu          a0, -25(ra)
                  sh           a1, 10(ra)
                  lhu          s6, -52(ra)
                  csrrci       a4, 0x340, 0
                  sh           t5, -46(ra)
                  lbu          s2, 27(ra)
                  c.addi16sp   sp, 432
                  c.sub        a4, s0
                  sh           s3, -16(ra)
                  lbu          t0, 55(ra)
                  c.addw       a1, a0
                  lhu          a0, 22(ra)
                  lui          s10, 566547
                  c.srai       a2, 31
                  sb           t3, -3(ra)
                  sb           a7, 31(ra)
                  sb           a0, -47(ra) #end riscv_load_store_rand_instr_stream_15
                  la           sp, region_1+392 #start riscv_load_store_rand_instr_stream_20
                  sb           a2, 11(sp)
                  c.lui        s6, 17
                  csrrsi       a6, 0x340, 0
                  c.mv         t3, t1
                  sb           s7, 5(sp)
                  add          a5, t4, sp
                  csrrwi       s8, 0x340, 8
                  srai         t3, zero, 35
                  fence
                  sb           s9, -4(sp)
                  csrrsi       t0, 0x340, 3
                  sltiu        s10, a5, 153
                  sub          t3, t2, tp
                  lbu          gp, -12(sp)
                  lbu          a6, -1(sp)
                  sra          s8, sp, t0
                  rem          a7, a0, s9
                  mulw         s5, s2, t6
                  c.nop
                  mulhu        s3, s1, s0
                  nop
                  lhu          s0, 14(sp)
                  lbu          s5, 2(sp)
                  sraw         s6, a1, s9
                  sb           a1, 5(sp)
                  remuw        a2, a2, t1
                  lbu          t3, 7(sp)
                  c.nop
                  sb           t4, -5(sp)
                  andi         s8, a5, -1099
                  lwu          a1, -16(sp)
                  xor          t1, a3, s2
                  c.addw       a3, a2
                  divw         ra, t6, tp
                  sb           gp, 3(sp)
                  lbu          t1, 10(sp) #end riscv_load_store_rand_instr_stream_20
                  la           sp, region_1+19 #start riscv_load_store_rand_instr_stream_10
                  addi         a2, s4, -1185
                  c.nop
                  sb           zero, 64(sp)
                  slli         a6, t3, 22
                  sb           a1, 211(sp)
                  srlw         a0, a0, s2
                  csrrsi       a0, 0x340, 18
                  rem          s3, s0, t5
                  c.addi       t4, 21
                  lh           a1, 227(sp)
                  lhu          a3, 219(sp)
                  lb           s3, 124(sp)
                  divu         a0, t1, a2
                  sb           s1, 106(sp)
                  lbu          s1, 244(sp)
                  divuw        s2, gp, t1
                  srai         s0, tp, 30
                  slti         s2, s11, 643
                  sllw         s9, a2, s8
                  sb           a7, 251(sp)
                  mul          zero, t4, s5
                  lbu          t1, 107(sp)
                  c.and        a4, a0
                  lb           a2, 192(sp)
                  xor          ra, sp, t2
                  lh           a3, 173(sp)
                  mul          s4, zero, t5
                  and          t1, s11, s8
                  c.subw       s0, a1
                  divw         t0, t6, a0
                  sb           tp, 222(sp)
                  c.nop
                  lbu          s0, 90(sp)
                  lbu          s4, 220(sp)
                  lhu          s6, 147(sp)
                  csrrs        s0, 0x340, s4
                  lbu          s10, 34(sp)
                  sra          a3, s8, s6
                  sb           ra, 87(sp)
                  sb           a1, 232(sp)
                  sltiu        t1, a0, -1366
                  lb           s10, 207(sp)
                  lbu          s2, 112(sp)
                  csrrci       zero, 0x340, 0
                  fence.i
                  ld           s10, 245(sp)
                  lb           t1, 15(sp)
                  lbu          t0, 2(sp)
                  lw           s5, 9(sp)
                  c.addiw      a7, 18
                  lh           a7, -19(sp) #end riscv_load_store_rand_instr_stream_10
                  la           sp, region_1+1031 #start riscv_load_store_rand_instr_stream_19
                  c.andi       s1, 22
                  sra          a2, t5, ra
                  lb           t1, 944(sp)
                  mul          a2, a3, t6
                  sh           t2, -913(sp)
                  srl          a0, sp, a3
                  csrrw        ra, 0x340, a0
                  lbu          zero, -852(sp)
                  sh           a5, -753(sp)
                  sh           a3, 967(sp)
                  rem          ra, a1, s9
                  csrrci       s5, 0x340, 0
                  srli         a7, t0, 12
                  slliw        s0, t2, 9
                  lb           s4, 763(sp)
                  lbu          zero, -824(sp)
                  lbu          a1, 324(sp)
                  c.srli       a4, 6
                  divu         s3, s11, t0
                  srliw        a7, ra, 0
                  lh           t5, -411(sp)
                  lbu          gp, 596(sp)
                  lhu          s1, 101(sp)
                  lbu          s9, 722(sp)
                  c.ebreak;c.nop;
                  sh           s8, 227(sp)
                  c.addi       a5, 1
                  srliw        s2, s11, 29
                  c.subw       a1, s1
                  lhu          s8, 269(sp)
                  srl          a0, tp, sp
                  lbu          s5, -249(sp)
                  lbu          gp, 26(sp)
                  csrrc        s4, 0x340, a7
                  and          s3, s0, gp
                  lbu          a1, -84(sp)
                  srli         a0, s5, 55
                  csrrsi       s4, 0x340, 21
                  slli         zero, t6, 63
                  lbu          s3, 189(sp)
                  lbu          s8, -985(sp)
                  sb           s3, 348(sp)
                  andi         t0, t5, 1408
                  srli         s5, s11, 28
                  lwu          s3, -351(sp)
                  lh           t3, -931(sp)
                  lbu          a4, -306(sp)
                  sb           t0, -278(sp)
                  lbu          s7, 218(sp)
                  sw           s9, 837(sp)
                  lb           s10, -468(sp)
                  lbu          s10, 870(sp) #end riscv_load_store_rand_instr_stream_19
main_35:          jal          gp, 19f
0:                jal          t0, 28f
1:                c.j          20f
2:                c.j          29f
3:                c.j          15f
4:                c.j          21f
5:                c.j          23f
6:                jal          ra, 0b
7:                jal          t1, 10f
8:                jal          ra, 18f
9:                c.j          8b
10:               jal          ra, 4b
11:               c.j          13f
12:               jal          gp, 11b
13:               jal          ra, 17f
14:               c.j          25f
15:               jal          sp, 1b
16:               jal          s1, 3b
17:               jal          ra, 14b
18:               jal          a7, 30f
19:               c.j          2b
20:               c.j          9b
21:               jal          a0, 24f
22:               c.j          12b
23:               jal          ra, 16b
24:               jal          ra, 22b
25:               jal          a3, 27f
26:               jal          t1, 7b
27:               c.j          5b
28:               jal          ra, 26b
29:               c.j          6b
30:               c.lui        a7, 18
                  la           sp, region_1+1708 #start riscv_load_store_rand_instr_stream_7
                  sh           a6, 86(sp)
                  c.lui        a3, 3
                  lb           s6, 253(sp)
                  c.sub        a5, s0
                  sub          s7, s2, s5
                  andi         t0, zero, -735
                  csrrwi       a3, 0x340, 1
                  sh           a5, 54(sp)
                  lhu          t2, 50(sp)
                  fence
                  lbu          a0, 172(sp)
                  sb           gp, 95(sp)
                  sh           a7, 190(sp)
                  c.lui        s8, 21
                  lhu          s2, -152(sp)
                  c.andi       s1, 5
                  divw         ra, t2, s5
                  .4byte 0x00100073 # ebreak
                  add          t3, t5, s7
                  lh           t2, -80(sp)
                  slliw        s9, s9, 22
                  lbu          s2, 208(sp)
                  mulhsu       s0, s6, t0
                  c.lwsp       t4, 80(sp)
                  mulh         a2, s4, sp
                  auipc        s2, 767995
                  sd           t0, 20(sp)
                  addw         s1, s0, s10
                  addw         a0, a4, a5
                  lb           t2, 47(sp)
                  c.addi       s3, 31
                  c.and        a4, s0
                  lb           s4, 19(sp)
                  mulhu        ra, t0, s5
                  lbu          a7, 152(sp)
                  lb           gp, -30(sp)
                  lb           t3, 241(sp)
                  c.swsp       s1, 32(sp)
                  lb           zero, -125(sp)
                  divw         s0, ra, t4
                  srai         a5, t0, 47
                  csrrsi       t0, 0x340, 0
                  lbu          ra, 177(sp)
                  sb           s0, 85(sp)
                  srl          t2, t2, t4
                  c.add        s9, s8
                  csrrs        gp, 0x340, s7
                  sb           t2, -248(sp)
                  sb           t5, -207(sp)
                  lb           s10, -91(sp)
                  sh           a7, 114(sp) #end riscv_load_store_rand_instr_stream_7
                  la           s9, region_0+1590 #start load_store_instr_stream_1
                  lbu          a0, -1559(s9)
                  lbu          s1, -366(s9)
                  la           sp, region_1+932 #start load_store_instr_stream_0
                  lbu          a2, -911(s9)
                  lb           t0, 10(sp)
                  lwu          a4, -870(s9)
                  lb           s1, -729(s9)
                  c.swsp       s5, 36(sp)
                  lh           s0, 26(sp)
                  lh           s2, -748(s9)
                  lb           t4, -1097(s9)
                  lb           a7, -1155(s9)
                  lh           t2, -8(sp)
                  lbu          s8, -185(s9) #end load_store_instr_stream_1
                  sh           a1, -42(sp)
                  sb           s1, -35(sp)
                  lbu          t2, -21(sp) #end load_store_instr_stream_0
                  la           sp, region_0+205 #start riscv_load_store_hazard_instr_stream_21
                  lb           ra, -16(sp)
                  lh           a5, 5(sp)
                  lbu          t1, 5(sp)
                  srl          ra, sp, sp
                  lh           t5, 5(sp)
                  lhu          zero, 5(sp)
                  lbu          s8, 5(sp)
                  lhu          a6, 5(sp)
                  lbu          s8, -13(sp)
                  ld           s4, -13(sp)
                  sd           sp, -13(sp)
                  lb           s7, -10(sp)
                  lb           gp, -10(sp)
                  sb           s11, -10(sp)
                  lbu          s10, -10(sp)
                  sb           t1, -2(sp)
                  sb           s4, -2(sp)
                  sb           s4, -2(sp) #end riscv_load_store_hazard_instr_stream_21
                  la           a3, region_0+906 #start load_store_instr_stream_0
                  sb           a2, 2(a3)
                  sw           s3, 34(a3)
                  la           t4, region_0+1258 #start load_store_instr_stream_1
                  lb           t1, 128(a3)
                  lb           s8, -68(a3)
                  lhu          t5, -4(t4)
                  lb           s1, 37(a3)
                  lbu          s8, 57(a3)
                  lb           sp, 10(t4)
                  lb           s8, 21(t4)
                  lbu          s8, -203(a3)
                  lbu          s3, 25(t4)
                  lbu          s1, -48(t4) #end load_store_instr_stream_1
                  lhu          s3, 236(a3)
                  lb           a7, 199(a3) #end load_store_instr_stream_0
main_36:          jal          gp, 4f
0:                c.j          7f
1:                c.j          18f
2:                c.j          22f
3:                jal          t1, 23f
4:                c.j          16f
5:                c.j          19f
6:                c.j          9f
7:                c.j          6b
8:                jal          s6, 11f
9:                jal          ra, 15f
10:               c.j          20f
11:               c.j          17f
12:               jal          t0, 0b
13:               c.j          1b
14:               jal          t3, 5b
15:               jal          ra, 2b
16:               jal          s10, 21f
17:               jal          ra, 12b
18:               c.j          8b
19:               c.j          25f
20:               jal          ra, 14b
21:               c.j          3b
22:               jal          ra, 10b
23:               c.j          24f
24:               c.j          13b
25:               c.or         a0, s0
                  la           ra, region_0+1403 #start riscv_hazard_instr_stream_5
                  ori          a5, a4, -1571
                  sh           s1, -1(ra)
                  sb           a5, 12(ra)
                  sra          t1, a4, a4
                  c.or         s1, a5
                  sub          t1, a4, t1
                  sraw         t3, a5, a4
                  sb           a4, -12(ra)
                  csrrc        t1, 0x340, a4
                  lbu          s6, 10(ra)
                  lbu          a5, 51(ra)
                  srliw        s1, t3, 21
                  csrrsi       s6, 0x340, 0
                  c.ebreak;c.nop;
                  csrrs        t3, 0x340, t1
                  slti         a5, t1, -1003
                  lbu          a4, -63(ra)
                  csrrw        a4, 0x340, t3
                  srai         s1, t1, 31
                  remu         t3, a5, t1
                  srli         s1, s6, 44
                  lb           a4, 50(ra)
                  sb           s1, -22(ra)
                  c.ebreak;c.nop;
                  remuw        s1, s1, a4
                  lbu          a4, 22(ra)
                  remu         s1, a4, a5
                  lbu          t3, 22(ra) #end riscv_hazard_instr_stream_5
main_31:          jal          gp, 11f
0:                c.j          4f
1:                jal          ra, 7f
2:                c.j          9f
3:                jal          a2, 5f
4:                c.j          6f
5:                jal          ra, 14f
6:                c.j          2b
7:                c.j          0b
8:                c.j          3b
9:                jal          ra, 8b
10:               jal          ra, 12f
11:               c.j          10b
12:               jal          t1, 13f
13:               jal          s0, 1b
14:               addiw        s4, ra, -1354
                  la           sp, region_0+727 #start riscv_load_store_rand_instr_stream_5
                  lbu          s1, -574(sp)
                  c.sub        s1, s0
                  lw           t0, 441(sp)
                  c.add        a2, s6
                  sb           s3, 389(sp)
                  slt          s3, s4, s4
                  mulhsu       s1, s0, tp
                  lb           s0, -194(sp)
                  lbu          gp, -239(sp)
                  divw         s1, a3, t5
                  sb           t6, -355(sp)
                  lw           t4, 1001(sp)
                  div          a6, s4, t3
                  remuw        a7, s11, tp
                  lb           t1, -549(sp)
                  nop
                  lbu          s3, -672(sp)
                  lhu          s9, -95(sp)
                  remuw        a5, t5, t4
                  xori         a4, t6, -1921
                  c.srai       s0, 20
                  srai         zero, t2, 44
                  remw         s6, a7, s0
                  and          s0, t5, s7
                  c.addi       a3, 25
                  sllw         t0, s2, tp
                  lb           a3, 254(sp)
                  remuw        s6, s11, s9
                  sb           t3, -153(sp)
                  sb           t1, -280(sp)
                  csrrsi       s1, 0x340, 29
                  lb           a1, 1055(sp)
                  lb           a1, 594(sp)
                  lbu          a1, 1234(sp)
                  lb           s6, -637(sp)
                  mulh         t2, s5, a1
                  sb           t0, -287(sp)
                  lbu          a6, -266(sp)
                  mulw         t5, a2, t2
                  lbu          s0, 932(sp)
                  slli         a2, s2, 1
                  subw         s7, gp, s8
                  c.add        s7, s3
                  rem          a7, s0, s1
                  srl          a4, a5, t4
                  lbu          ra, 144(sp)
                  lb           s9, -637(sp)
                  lbu          t5, -200(sp)
                  slliw        s7, zero, 16
                  csrrci       t3, 0x340, 0
                  csrrwi       s0, 0x340, 19
                  lh           s9, 531(sp)
                  lhu          s8, 303(sp)
                  lh           t0, 971(sp)
                  andi         a4, s6, 1610
                  sb           zero, 150(sp) #end riscv_load_store_rand_instr_stream_5
                  addi         a2, zero, -10 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  csrrsi       s9, 0x340, 9
main_124_0_t:     addiw        a4, a5, 29
                  addi         a2, a2, 10 #update loop 0 counter
                  divuw        t4, s5, s4
                  fence.i
                  c.beqz       a2, main_124_0_t #branch for loop 0
                  csrrwi       s6, 0x340, 19
                  la           a1, region_1+1389 #start load_store_instr_stream_1
                  la           a4, region_1+420 #start load_store_instr_stream_3
                  la           s9, region_1+1805 #start load_store_instr_stream_2
                  lb           s0, 11(a4)
                  sd           ra, -149(s9)
                  la           t2, region_1+427 #start load_store_instr_stream_4
                  lh           t5, 9(a1)
                  lhu          a5, 171(t2)
                  la           t1, region_1+859 #start load_store_instr_stream_0
                  lwu          s0, 437(t2)
                  ld           t5, 11(a1)
                  sb           ra, 16(s9)
                  sh           t2, 731(t2)
                  lbu          a0, 52(t1)
                  ld           a0, 11(a1)
                  sb           a6, 62(t1)
                  sb           sp, 5(a1)
                  lhu          sp, -35(t1)
                  lb           a7, -3(s9)
                  lw           a0, 1133(t2)
                  sw           zero, 5(t1)
                  sb           s1, -10(t1)
                  lbu          a7, -12(a4)
                  sb           s7, -153(s9)
                  lbu          ra, 3(a1)
                  lb           a3, 1164(t2)
                  lb           a3, 6(a4)
                  lbu          a2, -4(a4)
                  lhu          s5, -15(a1)
                  lh           s3, 39(t1)
                  lb           a0, 1177(t2)
                  lhu          a7, 33(s9)
                  lbu          ra, 2(a1)
                  lbu          s2, 18(s9)
                  lbu          s2, 42(t1)
                  lb           s7, -2(a1) #end load_store_instr_stream_1
                  lb           a6, -9(a4) #end load_store_instr_stream_3
                  lbu          s1, -98(s9) #end load_store_instr_stream_2
                  lbu          t0, -13(t1)
                  lb           s8, 1192(t2) #end load_store_instr_stream_4
                  sh           a2, -57(t1) #end load_store_instr_stream_0
                  addi         s5, zero, 6 #init loop 1 counter
                  andi         s0, s4, -1166
                  addi         s3, zero, 19 #init loop 1 limit
                  csrrc        ra, 0x340, ra
                  c.addi       s7, -1
main_126_1_t:     c.subw       a3, a5
                  divuw        t0, s7, gp
                  addi         s5, s5, 1 #update loop 1 counter
                  sltiu        t0, gp, -83
                  or           s7, t4, t4
                  addi         s1, zero, 6 #init loop 0 counter
                  c.addiw      gp, -1
                  addi         zero, zero, 0 #init loop 0 limit
                  slt          t5, s10, a0
main_126_0_t:     c.mv         s10, gp
                  addi         s1, s1, -1 #update loop 0 counter
                  mulw         s2, a3, a5
                  c.addiw      a0, -1
                  add          a1, s4, ra
                  c.addi4spn   a0, sp, 736
                  c.addiw      a0, 12
                  c.bnez       s1, main_126_0_t #branch for loop 0
                  xori         s9, a7, 1348
                  divuw        a2, zero, a0
                  blt          s5, s3, main_126_1_t #branch for loop 1
                  csrrw        a7, 0x340, zero
main_34:          jal          gp, 0f
0:                jal          ra, 16f
1:                c.j          3f
2:                c.j          28f
3:                c.j          22f
4:                jal          ra, 19f
5:                jal          s8, 11f
6:                jal          s6, 10f
7:                c.j          24f
8:                c.j          23f
9:                c.j          14f
10:               c.j          13f
11:               jal          ra, 20f
12:               c.j          4b
13:               jal          ra, 7b
14:               jal          ra, 5b
15:               c.j          2b
16:               c.j          9b
17:               c.j          1b
18:               jal          t1, 17b
19:               jal          t1, 15b
20:               jal          ra, 26f
21:               jal          s4, 12b
22:               c.j          6b
23:               jal          t1, 27f
24:               jal          gp, 8b
25:               c.j          18b
26:               c.j          25b
27:               c.j          21b
28:               c.add        a7, s11
                  addi         t3, zero, -7 #init loop 1 counter
                  lui          t1, 120716
                  mul          t1, a6, s2
                  sllw         s10, zero, t2
                  addi         t2, zero, 14 #init loop 1 limit
                  or           t1, s6, tp
                  fence
                  c.and        a0, a2
                  lui          t5, 258586
main_117_1_t:     mulhsu       s3, t6, a7
                  remw         s4, zero, t3
                  addi         t3, t3, 7 #update loop 1 counter
                  addi         s7, zero, 10 #init loop 0 counter
                  addi         s6, zero, 9 #init loop 0 limit
main_117_0_t:     c.mv         s1, sp
                  remuw        a0, t4, s1
                  csrrs        t0, 0x340, a1
                  addi         s7, s7, -7 #update loop 0 counter
                  csrrw        t5, 0x340, s7
                  bgeu         s7, s6, main_117_0_t #branch for loop 0
                  srli         a1, a5, 49
                  beq          t3, t2, main_117_1_t #branch for loop 1
                  csrrwi       s4, 0x340, 4
                  la           a7, region_1+1014 #start load_store_instr_stream_2
                  la           t2, region_1+422 #start load_store_instr_stream_3
                  la           a2, region_1+331 #start load_store_instr_stream_1
                  la           sp, region_1+1025 #start load_store_instr_stream_4
                  la           t3, region_1+1181 #start load_store_instr_stream_0
                  lw           a4, -171(a2)
                  lh           s1, 1492(t2)
                  lb           a4, 62(a2)
                  sb           a2, 59(a7)
                  lh           s1, 15(t3)
                  sb           s11, -159(sp)
                  lb           s10, -81(t2)
                  lbu          s5, -40(a2)
                  lb           s3, 962(sp)
                  lb           s6, 4(t3)
                  sh           a2, -551(sp)
                  lh           s8, -21(a2)
                  lhu          a1, 1(t3)
                  lb           ra, -114(a2)
                  lb           zero, -3(t3)
                  ld           s6, -73(sp)
                  lhu          zero, -52(t2)
                  lbu          s9, 700(sp)
                  sh           s7, -34(a7)
                  lbu          zero, -16(a7)
                  lhu          a3, 463(sp)
                  sh           s5, -101(a2)
                  lb           zero, 505(t2)
                  lb           s1, -43(a7)
                  lbu          s7, 127(t2)
                  sb           gp, 220(a2)
                  lbu          t5, 12(t3)
                  sb           sp, -194(t2) #end load_store_instr_stream_3
                  sh           t5, -211(sp)
                  lhu          a0, -3(t3)
                  sb           t5, -34(a7)
                  sb           zero, -128(a2)
                  lhu          s9, 58(a7)
                  lh           t1, -12(a7)
                  lbu          s0, 15(t3)
                  lb           a3, 91(a2)
                  lbu          s0, 41(a7) #end load_store_instr_stream_2
                  sb           t4, -724(sp) #end load_store_instr_stream_4
                  sh           a7, -121(a2) #end load_store_instr_stream_1
                  lh           a3, 9(t3) #end load_store_instr_stream_0
                  la           a4, region_1+1996 #start load_store_instr_stream_1
                  lb           s5, -1946(a4)
                  sh           a3, -1768(a4)
                  la           sp, region_1+145 #start load_store_instr_stream_0
                  la           a6, region_1+601 #start load_store_instr_stream_2
                  lb           t2, -190(a4)
                  lbu          t5, -1905(a4)
                  lb           t0, -512(a6)
                  la           a1, region_1+1281 #start load_store_instr_stream_3
                  lh           a3, -27(a1)
                  lbu          s1, -14(sp)
                  sh           s7, -1064(a4)
                  lbu          s7, -5(sp)
                  sb           s8, 13(sp)
                  sb           t3, 56(a1)
                  sh           s9, 1(sp)
                  lb           s3, -1871(a4)
                  sb           s2, -122(a4)
                  lh           a7, 185(a6)
                  sb           sp, -14(a1)
                  sb           s10, -14(sp)
                  lbu          s7, -5(a1)
                  lbu          t5, 104(a6)
                  sb           tp, -514(a6)
                  lbu          t2, -1529(a4)
                  sb           ra, 396(a6) #end load_store_instr_stream_2
                  sb           a2, -8(sp)
                  lb           s6, -1875(a4)
                  lbu          t4, 26(a1) #end load_store_instr_stream_3
                  sb           t0, -1169(a4) #end load_store_instr_stream_1
                  sb           s3, -2(sp) #end load_store_instr_stream_0
                  la           sp, region_1+1252 #start riscv_load_store_hazard_instr_stream_15
                  ld           a0, -772(sp)
                  lwu          a0, -772(sp)
                  mulhu        s4, s4, s10
                  sw           s4, -772(sp)
                  sb           s3, -772(sp)
                  sraiw        s10, s2, 23
                  lw           s6, -772(sp)
                  lw           s0, -772(sp)
                  sw           s6, -772(sp)
                  divw         s7, s10, s7
                  sb           t1, -772(sp)
                  lw           a2, -772(sp)
                  lbu          s6, 676(sp)
                  sh           t1, 676(sp)
                  lwu          a2, 676(sp)
                  ld           a6, 676(sp)
                  ld           s0, 676(sp)
                  slti         s6, a5, 483
                  ld           s9, 676(sp)
                  lw           s2, 676(sp)
                  lb           t2, 676(sp)
                  add          a2, t6, a0
                  lb           a6, 676(sp)
                  lwu          ra, 676(sp)
                  lw           s7, 676(sp) #end riscv_load_store_hazard_instr_stream_15
                  la           a1, region_0+497 #start load_store_instr_stream_0
                  la           ra, region_1+775 #start load_store_instr_stream_1
                  lh           s4, -11(ra)
                  sb           t6, -16(ra)
                  sh           a1, -53(a1)
                  lbu          s5, -8(ra)
                  lb           s1, -47(a1)
                  lhu          s1, 21(ra)
                  lw           s9, -7(ra)
                  lb           s2, 42(a1)
                  lb           s6, 5(ra)
                  lhu          a2, -19(a1)
                  sb           t2, 24(ra)
                  sb           s8, 28(a1)
                  lb           s0, -6(ra)
                  lb           t1, -34(a1)
                  sw           s4, -29(a1)
                  ld           s10, -23(ra)
                  lb           t1, -53(a1)
                  lb           t0, -10(a1)
                  sb           s0, -51(ra) #end load_store_instr_stream_1
                  lbu          s9, -54(a1) #end load_store_instr_stream_0
                  la           sp, region_1+885 #start riscv_load_store_rand_instr_stream_0
                  sb           t1, -182(sp)
                  lb           a0, 1(sp)
                  c.xor        a4, a4
                  sh           s8, 1(sp)
                  lhu          s4, 43(sp)
                  sb           s5, 221(sp)
                  nop
                  lbu          a1, -202(sp)
                  lbu          t4, -124(sp)
                  lb           s10, -51(sp)
                  c.andi       s1, -1
                  c.subw       a5, s0
                  ori          t5, a1, -330
                  lb           a6, -30(sp)
                  lh           a4, 73(sp)
                  divuw        a3, a3, t2
                  slli         t4, t0, 40
                  subw         s7, s5, s6
                  csrrc        a1, 0x340, s6
                  slt          s3, s11, a4
                  c.lui        t4, 30
                  lh           t5, -3(sp)
                  lb           t1, 130(sp)
                  c.addw       a1, a1
                  lb           t3, 66(sp)
                  subw         s2, a2, a2
                  lhu          s3, 131(sp)
                  sb           s9, 188(sp)
                  sb           s2, -38(sp)
                  sb           t0, -66(sp)
                  xor          s10, s11, sp
                  lh           s2, -43(sp)
                  sraw         t2, a3, s10
                  lh           s5, -79(sp)
                  lb           s6, -5(sp)
                  nop
                  and          s1, ra, s10
                  lbu          t0, 52(sp)
                  lbu          a4, 9(sp)
                  addiw        a3, t4, 1124
                  lbu          s7, 233(sp)
                  slt          s4, gp, s3
                  andi         t5, a3, 1440
                  sb           gp, -68(sp)
                  lb           t3, 21(sp)
                  c.add        t3, a2
                  sllw         s9, a7, t6
                  slti         s3, a0, 323
                  c.subw       a1, s0
                  lbu          t1, 156(sp) #end riscv_load_store_rand_instr_stream_0
                  la           s3, region_0+127 #start riscv_load_store_rand_instr_stream_23
                  subw         s7, s5, s5
                  srai         s2, t2, 23
                  lbu          a2, 670(s3)
                  sh           t5, -13(s3)
                  sw           s6, 49(s3)
                  sraw         s9, s11, s9
                  sb           tp, 474(s3)
                  lbu          s4, 217(s3)
                  c.srli       a5, 23
                  xori         t2, s0, -347
                  sb           t0, 772(s3)
                  sb           t0, 528(s3)
                  mulw         s9, s7, sp
                  srl          a0, sp, s3
                  lb           s8, 38(s3)
                  lbu          ra, 441(s3)
                  c.addiw      s5, -1
                  c.mv         a7, t6
                  lhu          ra, 1773(s3)
                  csrrw        gp, 0x340, t0
                  lh           a7, 1245(s3)
                  c.addi4spn   s1, sp, 240
                  sb           s1, 690(s3)
                  remu         gp, a6, t4
                  lbu          s4, 39(s3)
                  c.addw       a3, a1
                  lb           a7, 1300(s3)
                  lbu          sp, 98(s3)
                  mulw         t3, t3, sp
                  sw           a4, 41(s3)
                  lbu          gp, 555(s3)
                  sb           s6, 500(s3) #end riscv_load_store_rand_instr_stream_23
                  la           sp, region_0+1966 #start load_store_instr_stream_2
                  la           s10, region_0+1899 #start load_store_instr_stream_1
                  sb           s4, 27(sp)
                  la           a6, region_0+655 #start load_store_instr_stream_3
                  la           t2, region_0+1919 #start load_store_instr_stream_0
                  sw           tp, 13(s10)
                  lh           t0, 6(sp)
                  lbu          zero, 50(s10)
                  sb           a2, 38(a6)
                  sh           s7, -5(t2)
                  lb           t4, -36(t2)
                  lb           gp, 25(sp)
                  lb           s3, 46(a6)
                  sb           s11, -58(a6)
                  lbu          a3, 42(t2)
                  sb           zero, -49(sp)
                  lbu          s2, -50(t2)
                  lbu          a1, 60(s10)
                  sb           s2, 36(a6)
                  lh           s2, -64(sp)
                  lbu          a7, 52(t2)
                  lb           ra, 50(a6)
                  lw           s2, -3(s10)
                  lbu          s4, -35(sp)
                  lb           s5, -22(a6)
                  lbu          t4, 17(s10)
                  lb           ra, 34(a6)
                  lb           s9, 10(t2)
                  sb           t2, -14(t2)
                  lb           t3, -58(s10)
                  lbu          gp, -36(sp)
                  lhu          s6, -24(sp)
                  lh           a0, -55(a6)
                  lbu          s4, -48(a6)
                  lb           s7, -12(t2)
                  lbu          s2, 44(t2)
                  lbu          a1, 49(s10) #end load_store_instr_stream_1
                  sb           t1, -47(a6) #end load_store_instr_stream_3
                  sb           t2, -7(sp) #end load_store_instr_stream_2
                  lb           ra, 29(t2) #end load_store_instr_stream_0
                  la           s9, region_0+1371 #start riscv_load_store_rand_instr_stream_25
                  remuw        a0, a2, s7
                  c.slli       t5, 5
                  sb           t6, 226(s9)
                  c.or         a3, a5
                  c.subw       a0, a3
                  c.slli       t5, 1
                  mul          a4, s9, a6
                  lb           a4, -226(s9)
                  sb           ra, 246(s9)
                  lb           a5, -125(s9)
                  lb           t2, 38(s9)
                  c.addw       a3, a5
                  and          t1, s0, s11
                  sd           t6, 133(s9)
                  sll          a0, s0, t2
                  slt          a6, sp, t4
                  or           s1, s3, s1
                  mulhu        s1, zero, a2
                  c.addi       a0, 15
                  lbu          s6, 255(s9)
                  nop
                  sll          zero, s11, t0
                  remuw        a3, t1, s5
                  lbu          s10, -223(s9)
                  lb           s10, -19(s9)
                  lb           ra, 5(s9)
                  sb           s0, 219(s9)
                  mulhsu       gp, s0, a6
                  lb           t0, -42(s9)
                  addw         s3, a2, sp
                  lbu          a3, 154(s9)
                  sh           ra, 45(s9)
                  lw           a5, 237(s9)
                  divu         a3, a0, t6
                  divw         s2, s6, t1
                  lhu          t4, 181(s9)
                  lb           ra, 199(s9)
                  lb           a5, -25(s9)
                  sb           gp, -186(s9) #end riscv_load_store_rand_instr_stream_25
main_37:          jal          gp, 8f
0:                jal          t1, 11f
1:                jal          ra, 5f
2:                jal          t1, 1b
3:                jal          t1, 6f
4:                jal          t1, 13f
5:                jal          ra, 15f
6:                c.j          14f
7:                c.j          3b
8:                c.j          9f
9:                jal          t1, 12f
10:               jal          ra, 7b
11:               jal          s6, 16f
12:               c.j          2b
13:               c.j          0b
14:               jal          ra, 17f
15:               c.j          4b
16:               c.j          10b
17:               div          s8, a5, t4
                  la           s2, region_1+1359 #start load_store_instr_stream_2
                  lh           t1, -1161(s2)
                  la           s0, region_1+900 #start load_store_instr_stream_1
                  la           t4, region_1+1999 #start load_store_instr_stream_0
                  sb           s7, -15(s0)
                  sb           a5, 510(s2)
                  c.lw         s1, 0(s0)
                  lbu          t3, -912(t4)
                  sb           tp, -1583(t4)
                  lbu          s9, -49(s0)
                  lbu          gp, 502(s2)
                  sb           t6, -1490(t4)
                  lbu          t0, -862(t4)
                  sb           tp, 51(s0)
                  sb           tp, -952(s2)
                  sb           s5, -177(t4)
                  sw           s0, -851(s2)
                  lb           s3, -15(s0)
                  lbu          a5, -404(s2)
                  sb           a1, -1294(t4)
                  lbu          a6, -985(s2)
                  lhu          s4, -62(s0) #end load_store_instr_stream_1
                  lb           s3, -446(s2) #end load_store_instr_stream_2
                  lb           a5, -194(t4) #end load_store_instr_stream_0
                  la           s7, region_1+1963 #start riscv_load_store_rand_instr_stream_4
                  sb           s7, -232(s7)
                  srl          s8, a0, tp
                  mul          a4, ra, t2
                  srai         sp, gp, 48
                  subw         t4, s0, gp
                  sltiu        zero, a7, -1400
                  srlw         a0, s4, s1
                  sh           t5, -249(s7)
                  lbu          s3, -108(s7)
                  andi         t4, t2, -780
                  sb           s0, -30(s7)
                  div          s2, a6, s9
                  sb           s8, -234(s7)
                  srlw         s0, a4, s4
                  sh           t5, -67(s7)
                  sraw         a3, tp, s9
                  lui          s3, 709196
                  lbu          t3, -58(s7)
                  sb           t2, -142(s7)
                  lbu          s9, -231(s7)
                  addi         a3, s7, -792
                  sw           s11, 21(s7)
                  div          a7, s2, a2
                  or           sp, a0, s1
                  mulhsu       s6, a0, a6
                  c.srai       a0, 22
                  ld           s9, -19(s7)
                  xori         t3, t5, -1703
                  lb           t5, -140(s7)
                  sra          t1, s7, s10
                  lw           t2, -207(s7)
                  nop
                  c.and        a3, a2
                  xor          t0, zero, a6
                  sltu         zero, s5, a7
                  remuw        s1, s3, a1
                  sll          s9, t5, s5
                  c.or         a2, a1
                  csrrw        a7, 0x340, s10
                  lbu          s9, -221(s7)
                  lb           gp, -125(s7)
                  c.slli       s5, 22
                  c.nop
                  sw           s2, -187(s7) #end riscv_load_store_rand_instr_stream_4
                  la           s0, region_1+893 #start load_store_instr_stream_1
                  la           a6, region_1+111 #start load_store_instr_stream_0
                  sb           ra, -12(s0)
                  la           sp, region_1+834 #start load_store_instr_stream_3
                  sb           a2, -16(s0)
                  lh           t2, 5(s0)
                  la           s3, region_1+1444 #start load_store_instr_stream_2
                  sw           gp, -5(s0)
                  sh           t1, -134(s3)
                  sh           a5, 1669(a6)
                  sb           t1, -795(sp)
                  lb           t1, 15(s0)
                  lwu          s9, -68(s3)
                  ld           t0, -13(s0)
                  lb           a3, 8(s0)
                  sb           t1, 652(a6)
                  sb           s3, 1498(a6)
                  lbu          t1, 1190(a6)
                  lb           ra, -165(s3)
                  lh           s1, 16(sp)
                  sb           a7, -4(s0)
                  lbu          t5, -228(s3)
                  sb           ra, -519(sp)
                  lb           a3, 779(sp)
                  sh           t3, 1179(a6)
                  lbu          a5, 856(sp)
                  sb           a2, 1856(a6)
                  lbu          t0, 101(s3)
                  lhu          s7, 688(sp) #end load_store_instr_stream_3
                  lhu          t1, -3(s0) #end load_store_instr_stream_1
                  lb           t1, 746(a6)
                  lb           a4, -133(s3) #end load_store_instr_stream_2
                  lhu          s9, 1499(a6) #end load_store_instr_stream_0
                  addi         s4, zero, 9 #init loop 0 counter
                  remuw        s10, s4, s1
                  c.xor        a5, a1
                  andi         s6, a5, -1395
                  divu         a5, s7, s6
                  c.ebreak;c.nop;
                  div          a0, s4, sp
                  c.mv         t3, s8
                  addi         a6, zero, -14 #init loop 0 limit
                  fence.i
                  mulw         s10, s4, ra
                  c.addw       s1, a4
main_119_0_t:     c.addi4spn   a2, sp, 448
                  mulh         sp, s7, s8
                  sra          t3, s5, t4
                  c.subw       s0, a3
                  c.addi       gp, 28
                  xor          t5, t4, s6
                  c.addi16sp   sp, 496
                  .4byte 0x00100073 # ebreak
                  addi         s4, s4, -9 #update loop 0 counter
                  c.addw       a0, a1
                  c.srai       a2, 31
                  slti         s0, zero, 1611
                  bge          s4, a6, main_119_0_t #branch for loop 0
                  sllw         ra, s10, t2
main_27:          jal          gp, 19f
0:                jal          t1, 11f
1:                jal          ra, 2f
2:                jal          a5, 22f
3:                jal          s7, 20f
4:                jal          s0, 3b
5:                jal          ra, 12f
6:                jal          t0, 18f
7:                c.j          10f
8:                c.j          4b
9:                jal          t1, 21f
10:               c.j          14f
11:               c.j          9b
12:               c.j          0b
13:               jal          t1, 7b
14:               jal          s2, 8b
15:               c.j          6b
16:               c.j          1b
17:               c.j          15b
18:               c.j          5b
19:               jal          sp, 17b
20:               jal          t0, 16b
21:               jal          ra, 13b
22:               mulh         t5, t6, a7
                  la           gp, region_1+96 #start load_store_instr_stream_1
                  lw           s9, -4(gp)
                  la           ra, region_0+983 #start load_store_instr_stream_0
                  lhu          t3, -6(gp)
                  sb           a7, 15(gp)
                  sb           tp, -13(gp)
                  sb           a3, -13(ra)
                  lh           a5, 17(ra)
                  lb           a3, 7(gp)
                  lhu          t4, -2(gp)
                  sb           a6, -16(ra)
                  sb           s6, 15(gp)
                  lbu          s0, -41(ra)
                  lh           a2, 35(ra)
                  lbu          s1, -20(ra)
                  lhu          s9, 27(ra)
                  sh           s8, 8(gp) #end load_store_instr_stream_1
                  sb           a0, 18(ra)
                  sw           s0, -35(ra) #end load_store_instr_stream_0
                  addi         t4, zero, -3 #init loop 1 counter
                  addi         sp, zero, -11 #init loop 1 limit
main_108_1_t:     c.sub        a2, a1
                  addi         t4, t4, -2 #update loop 1 counter
                  addi         a0, zero, 7 #init loop 0 counter
                  c.add        t3, t3
                  addi         t5, zero, 20 #init loop 0 limit
main_108_0_t:     divu         t1, s4, s11
                  c.srli       s1, 3
                  sltu         ra, t1, sp
                  addi         a0, a0, 7 #update loop 0 counter
                  csrrc        a3, 0x340, s1
                  subw         s1, gp, t5
                  bltu         a0, t5, main_108_0_t #branch for loop 0
                  bne          t4, sp, main_108_1_t #branch for loop 1
                  or           s9, t3, s0
                  la           s2, region_0+267 #start load_store_instr_stream_1
                  la           s0, region_1+1202 #start load_store_instr_stream_0
                  lbu          sp, -13(s0)
                  lbu          gp, 15(s2)
                  lhu          t1, -10(s0)
                  lbu          a4, 0(s2)
                  lb           a6, 14(s2)
                  lbu          s10, -12(s0)
                  ld           s8, 6(s0)
                  lhu          a0, 15(s2)
                  lbu          t3, -5(s0)
                  lh           zero, -9(s2)
                  lbu          a6, 5(s0)
                  sb           a6, -10(s2)
                  lhu          t2, 14(s0)
                  sd           a2, 14(s0)
                  lbu          sp, 7(s0)
                  sb           s3, 4(s2)
                  lb           gp, 5(s2) #end load_store_instr_stream_1
                  sb           t1, 7(s0) #end load_store_instr_stream_0
                  la           sp, region_0+1296 #start riscv_hazard_instr_stream_11
                  srai         zero, t3, 12
                  sd           s3, -48(sp)
                  xori         t1, t3, -941
                  sw           t1, -16(sp)
                  rem          t3, s3, a0
                  lbu          t1, -5(sp)
                  c.lui        a0, 1
                  lhu          t3, -10(sp)
                  sllw         s2, s2, t1
                  sb           t3, 45(sp)
                  addw         s2, s2, t1
                  subw         t3, t1, s2
                  c.addiw      t1, -1
                  lbu          t1, -39(sp)
                  sb           zero, -40(sp)
                  sb           t1, -23(sp)
                  add          t3, zero, t3
                  sb           s2, 45(sp)
                  .4byte 0x00100073 # ebreak
                  lb           a0, -7(sp)
                  sra          t3, t3, a0
                  lhu          s3, -6(sp)
                  remuw        s2, t3, t1
                  lb           s3, 30(sp)
                  andi         a0, zero, -1019
                  lbu          t3, -62(sp)
                  lh           a0, 22(sp)
                  c.srai       a0, 2
                  lbu          t3, -5(sp)
                  c.swsp       s3, 44(sp)
                  c.xor        a0, a0
                  divw         t1, t3, s2
                  lbu          t1, -23(sp)
                  c.ldsp       s3, 16(sp)
                  lbu          s3, -13(sp)
                  sltu         t1, s3, t1
                  lb           a0, -11(sp)
                  rem          s3, s3, t1
                  lhu          s3, -38(sp)
                  addw         zero, t1, zero
                  sb           a0, -15(sp)
                  sb           s2, 45(sp)
                  lbu          s2, -34(sp)
                  lbu          a0, 21(sp)
                  c.or         a0, a0
                  c.add        s2, t3
                  slli         s3, t1, 59
                  c.xor        a0, a0
                  c.ldsp       t3, 24(sp) #end riscv_hazard_instr_stream_11
                  la           sp, region_0+927 #start riscv_hazard_instr_stream_18
                  divu         a1, a1, t5
                  srli         s9, a1, 45
                  lb           t5, -16(sp)
                  srli         a3, a2, 22
                  sub          a3, a2, s3
                  sb           a3, -8(sp)
                  c.srai       a1, 1
                  sb           s3, 8(sp)
                  lb           s9, -4(sp)
                  lb           a2, -3(sp)
                  srli         s3, a3, 39
                  sh           t5, 3(sp)
                  nop
                  lhu          a1, 7(sp)
                  lbu          s9, -6(sp)
                  lhu          a3, 15(sp)
                  lw           a2, 9(sp)
                  lbu          a1, -6(sp)
                  ori          a3, a3, 1616
                  lh           a2, 13(sp)
                  sh           a2, -3(sp)
                  sra          a1, a1, t5
                  srliw        s3, a3, 30
                  slli         a3, a1, 28
                  c.subw       a3, a3
                  c.mv         t5, a3
                  srliw        a3, s9, 22
                  lbu          t5, 16(sp)
                  c.srli       a2, 6
                  sh           s9, -1(sp)
                  sub          s3, a1, a1
                  lb           a3, -11(sp)
                  c.mv         t5, s9
                  c.li         a1, 8
                  slt          a3, t5, a1
                  sra          t5, t5, t5
                  xori         s3, a3, 1561
                  lb           s9, 7(sp)
                  sb           a3, 2(sp)
                  slt          t5, a1, a1
                  sh           a1, 7(sp)
                  sh           a2, -5(sp)
                  lhu          s3, 1(sp)
                  sb           a2, -16(sp)
                  sllw         s3, t5, a1
                  lbu          s3, -4(sp)
                  sb           a1, -3(sp) #end riscv_hazard_instr_stream_18
main_53:          jal          gp, 13f
0:                jal          a2, 16f
1:                jal          ra, 15f
2:                jal          ra, 0b
3:                c.j          2b
4:                c.j          5f
5:                c.j          19f
6:                jal          ra, 10f
7:                jal          ra, 1b
8:                c.j          3b
9:                jal          t1, 7b
10:               c.j          8b
11:               c.j          9b
12:               jal          s5, 17f
13:               jal          ra, 4b
14:               c.j          11b
15:               jal          ra, 6b
16:               jal          ra, 12b
17:               jal          ra, 22f
18:               c.j          21f
19:               jal          gp, 20f
20:               jal          ra, 18b
21:               c.j          14b
22:               lui          a3, 778587
                  la           t0, region_0+33 #start riscv_load_store_hazard_instr_stream_19
                  c.li         t2, -1
                  sb           s9, -11(t0)
                  lh           t2, -11(t0)
                  subw         s1, t4, s8
                  lb           a2, -11(t0)
                  sb           a5, -11(t0)
                  lbu          a2, -11(t0)
                  lbu          s2, -11(t0)
                  sraiw        sp, s5, 5
                  lbu          s7, -14(t0)
                  lbu          s0, -14(t0)
                  lbu          zero, -14(t0)
                  csrrsi       a1, 0x340, 0
                  lb           t2, -14(t0)
                  sb           s11, -14(t0)
                  lb           a2, -14(t0)
                  sb           s4, -14(t0)
                  sb           t1, -14(t0)
                  lb           a4, -14(t0)
                  sh           t6, -7(t0) #end riscv_load_store_hazard_instr_stream_19
                  la           sp, region_0+1798 #start riscv_load_store_hazard_instr_stream_17
                  lhu          a1, -58(sp)
                  sw           s10, -10(sp)
                  lbu          t0, -28(sp)
                  lhu          s9, 16(sp)
                  sb           s0, -28(sp)
                  c.add        a3, s10
                  sb           s1, -17(sp)
                  lb           zero, -17(sp)
                  lbu          a4, -17(sp)
                  lbu          t3, 27(sp)
                  lbu          s7, -50(sp)
                  lb           t1, -50(sp) #end riscv_load_store_hazard_instr_stream_17
                  la           a2, region_0+1560 #start riscv_load_store_rand_instr_stream_21
                  lh           sp, 10(a2)
                  lbu          a3, -9(a2)
                  divuw        a4, a3, s1
                  sb           t0, -4(a2)
                  sub          zero, tp, s4
                  lbu          gp, -5(a2)
                  ori          s4, a3, -1430
                  lb           a6, -15(a2)
                  auipc        s1, 359408
                  sb           s5, 9(a2)
                  rem          s1, t3, a3
                  c.sw         a4, 4(a2)
                  lwu          ra, -16(a2)
                  or           s6, a7, s7
                  lb           ra, 7(a2)
                  c.add        a6, s9
                  lbu          t5, 13(a2)
                  lb           t4, -1(a2)
                  sh           a3, -10(a2)
                  slli         s4, s3, 28
                  xori         s4, gp, -774
                  sb           s8, 1(a2)
                  lw           s0, -12(a2)
                  c.and        a4, a3
                  sb           s1, 7(a2)
                  addiw        s0, s10, -1470
                  lb           a4, -15(a2)
                  sw           s9, -8(a2)
                  lb           a4, 7(a2)
                  lhu          s5, -10(a2)
                  addw         t0, a0, s6
                  sw           s8, 8(a2)
                  addi         a1, s4, -168
                  c.sub        a5, s0
                  c.xor        s1, a4
                  sb           t4, -8(a2) #end riscv_load_store_rand_instr_stream_21
main_29:          jal          gp, 20f
0:                c.j          2f
1:                c.j          18f
2:                c.j          3f
3:                c.j          12f
4:                c.j          17f
5:                c.j          11f
6:                c.j          8f
7:                c.j          5b
8:                jal          t0, 14f
9:                c.j          1b
10:               jal          t1, 7b
11:               jal          t1, 19f
12:               jal          ra, 4b
13:               c.j          9b
14:               jal          ra, 10b
15:               c.j          16f
16:               c.j          0b
17:               jal          ra, 6b
18:               c.j          15b
19:               jal          s6, 21f
20:               c.j          13b
21:               c.addi4spn   a1, sp, 160
                  la           sp, region_0+834 #start riscv_load_store_hazard_instr_stream_0
                  lh           ra, 142(sp)
                  lwu          s8, 142(sp)
                  lw           a0, 142(sp)
                  c.and        s1, s0
                  slti         t2, s0, -1830
                  csrrsi       t4, 0x340, 5
                  ld           s3, 142(sp)
                  lbu          t4, 213(sp)
                  sub          s8, zero, s3
                  lb           a6, 113(sp)
                  lb           s3, 113(sp)
                  sltu         a5, s3, ra
                  sb           a3, -427(sp)
                  lbu          s5, -427(sp)
                  csrrs        s1, 0x340, s0
                  sb           tp, -427(sp)
                  csrrc        t2, 0x340, gp
                  lbu          t2, -427(sp)
                  lbu          s9, -427(sp)
                  lb           a5, -427(sp)
                  lbu          ra, 124(sp)
                  sb           s4, 1095(sp) #end riscv_load_store_hazard_instr_stream_0
main_43:          jal          gp, 8f
0:                c.j          14f
1:                c.j          7f
2:                c.j          5f
3:                c.j          13f
4:                jal          t0, 9f
5:                jal          t1, 3b
6:                c.j          10f
7:                c.j          2b
8:                c.j          1b
9:                c.j          6b
10:               c.j          11f
11:               c.j          0b
12:               jal          ra, 4b
13:               jal          ra, 12b
14:               c.j          15f
15:               divu         zero, t3, t0
                  la           sp, region_1+1231 #start riscv_load_store_rand_instr_stream_11
                  div          zero, t2, s11
                  lhu          s10, -5(sp)
                  lhu          t1, -13(sp)
                  nop
                  lb           t4, 2(sp)
                  sb           s2, 0(sp)
                  slti         t2, t0, -375
                  mulhu        gp, t3, tp
                  lb           s4, 16(sp)
                  sb           t6, -9(sp)
                  remu         t2, s10, a2
                  sb           s0, -15(sp)
                  lbu          t0, -8(sp)
                  lbu          a7, -12(sp)
                  srl          a3, s4, s10
                  and          a7, ra, a3
                  c.srli       a5, 17
                  lbu          a4, 6(sp)
                  sw           t1, -11(sp)
                  lb           a7, -4(sp)
                  sh           t5, -15(sp)
                  slti         a5, gp, 1847
                  lb           s10, 10(sp)
                  lb           a4, 15(sp)
                  sraiw        s9, zero, 31
                  c.srli       s0, 9
                  srlw         t3, a0, gp
                  c.lui        s2, 1
                  sb           tp, -11(sp)
                  lb           a2, -13(sp)
                  lh           a6, 3(sp)
                  c.addi       s2, 8
                  fence
                  c.or         s0, a2
                  sllw         s8, t1, a6
                  c.srai       s0, 15
                  rem          t2, t0, a1
                  remw         s4, t4, ra
                  c.lui        a1, 16
                  sb           a0, -2(sp)
                  sh           s4, -7(sp)
                  sllw         s6, t0, ra
                  sw           t0, 5(sp)
                  sh           a1, -7(sp)
                  mulhsu       a1, t3, s8
                  sb           t6, 11(sp)
                  sb           s4, 14(sp)
                  sb           tp, 15(sp)
                  or           s8, s1, s2
                  lb           a2, -5(sp) #end riscv_load_store_rand_instr_stream_11
                  la           sp, region_1+1627 #start riscv_load_store_rand_instr_stream_8
                  lb           s4, -54(sp)
                  sb           a4, -144(sp)
                  slti         s7, s5, -1955
                  sb           a3, -192(sp)
                  and          s1, s7, s0
                  xor          t0, tp, a5
                  srliw        a6, s4, 21
                  c.addi       a0, -1
                  lbu          a7, -122(sp)
                  andi         s0, s4, 581
                  sltiu        s10, sp, -664
                  lhu          a2, -253(sp)
                  lw           a4, 113(sp)
                  sw           tp, 205(sp)
                  fence.i
                  lhu          a4, 75(sp)
                  c.add        a6, a0
                  c.addi       a6, -1
                  lb           s8, -48(sp)
                  lb           ra, 164(sp)
                  lh           ra, -197(sp)
                  lb           a2, -60(sp)
                  lb           zero, -31(sp)
                  lb           a7, 132(sp)
                  xori         s5, t0, -1875
                  lbu          s7, -224(sp)
                  lb           t2, -69(sp)
                  sb           s0, -214(sp)
                  csrrwi       s1, 0x340, 5
                  sb           t0, 60(sp)
                  lb           a7, 211(sp)
                  sh           tp, 55(sp)
                  sh           s7, -133(sp) #end riscv_load_store_rand_instr_stream_8
                  la           t3, region_1+1596 #start load_store_instr_stream_3
                  lbu          sp, -119(t3)
                  la           a6, region_1+257 #start load_store_instr_stream_2
                  la           t1, region_1+252 #start load_store_instr_stream_1
                  la           a2, region_1+331 #start load_store_instr_stream_0
                  lb           gp, -244(t3)
                  lb           a3, -222(t3)
                  sb           t4, -47(a6)
                  sb           a5, -2(a2)
                  lb           s5, -56(a6)
                  sb           s9, 33(t1)
                  lbu          s3, 0(a2)
                  lb           s4, 37(a6)
                  lb           a7, 10(t1)
                  sb           a5, 107(t3)
                  sb           s7, 14(a2)
                  lbu          s9, 45(a6)
                  lb           s8, 9(a2)
                  lb           zero, 71(t3)
                  sb           t4, 0(t1)
                  lb           s7, 13(a6)
                  lhu          s9, -57(a6)
                  lb           s8, 56(a6)
                  lbu          s5, -12(a2)
                  lbu          a5, -1(t1)
                  sh           a2, -31(a6)
                  lb           t0, 34(t1)
                  sb           a5, 163(t3)
                  lbu          t0, -47(t1)
                  sb           s10, -56(a6)
                  lbu          a3, -124(t3)
                  lh           t2, -15(a2)
                  lb           sp, 40(a6) #end load_store_instr_stream_2
                  sb           s1, -91(t3)
                  lbu          s10, -121(t3)
                  sb           a2, -19(t1)
                  lb           a4, -69(t3) #end load_store_instr_stream_3
                  lbu          sp, 36(t1) #end load_store_instr_stream_1
                  lbu          a0, -2(a2) #end load_store_instr_stream_0
                  addi         s9, zero, -2 #init loop 0 counter
                  addi         s0, t1, -1614
                  c.addw       a1, a3
                  csrrci       t3, 0x340, 28
                  csrrsi       s4, 0x340, 0
                  c.addi       t1, -1
                  sub          s4, a3, a6
                  andi         t1, t5, -1493
                  c.addw       s1, a3
                  add          a3, zero, t5
                  subw         t2, s2, t0
                  srai         t2, a1, 27
                  slliw        s2, a1, 3
                  addi         t4, zero, 6 #init loop 0 limit
                  srl          a7, ra, t1
main_112_0_t:     sltiu        a0, a3, 172
                  sub          t2, s10, s11
                  addi         s9, s9, 4 #update loop 0 counter
                  remuw        t1, s4, a6
                  addi         s0, a5, 2008
                  ori          a7, t3, -1137
                  srl          zero, a5, zero
                  c.addi4spn   s1, sp, 992
                  csrrs        t2, 0x340, s10
                  c.addw       a0, s1
                  div          s5, a1, tp
                  and          s6, s8, t6
                  bltu         s9, t4, main_112_0_t #branch for loop 0
                  mul          a0, s6, s11
main_50:          jal          gp, 8f
0:                jal          s8, 12f
1:                c.j          18f
2:                c.j          14f
3:                jal          s8, 19f
4:                jal          s4, 0b
5:                c.j          15f
6:                c.j          5b
7:                c.j          13f
8:                jal          ra, 2b
9:                jal          t1, 7b
10:               c.j          17f
11:               jal          a2, 10b
12:               c.j          20f
13:               c.j          3b
14:               jal          ra, 1b
15:               jal          a0, 9b
16:               c.j          11b
17:               jal          ra, 6b
18:               jal          ra, 16b
19:               jal          ra, 4b
20:               c.ebreak;c.nop;
                  la           s5, region_0+214 #start riscv_load_store_rand_instr_stream_22
                  sw           t2, 30(s5)
                  div          s6, a7, t2
                  sb           s5, 9(s5)
                  lb           a0, 9(s5)
                  xor          t3, a5, s11
                  c.nop
                  remu         s10, t5, s3
                  lbu          t2, 43(s5)
                  c.srli       s1, 6
                  lbu          a6, 48(s5)
                  xori         t4, s11, 689
                  sb           s7, 62(s5)
                  c.subw       s1, a4
                  c.lui        t0, 15
                  divu         sp, s5, a1
                  lbu          a4, -17(s5)
                  div          a2, s3, a2
                  lb           t0, 46(s5)
                  sh           s6, -48(s5)
                  ld           ra, 42(s5)
                  sb           t0, 14(s5)
                  nop
                  c.addw       a4, a4
                  srliw        a1, t4, 17
                  sb           s6, 19(s5)
                  lui          s7, 223037
                  lb           a5, -3(s5)
                  c.and        a3, a2
                  sub          t0, t1, zero
                  lwu          s10, 2(s5)
                  sd           s10, -54(s5)
                  sh           s9, 8(s5)
                  remw         a5, t5, gp
                  lb           s1, 6(s5) #end riscv_load_store_rand_instr_stream_22
                  la           a6, region_0+612 #start load_store_instr_stream_1
                  la           gp, region_0+1665 #start load_store_instr_stream_0
                  sb           t6, 0(gp)
                  sb           s10, 144(gp)
                  lb           s6, -512(gp)
                  lh           a0, 14(a6)
                  lh           a2, -1145(gp)
                  sb           s0, -1(a6)
                  lb           s8, -1256(gp)
                  lbu          a3, -3(a6)
                  lb           sp, -684(gp)
                  lw           s7, -4(a6)
                  lb           t2, -929(gp)
                  lb           a2, -10(a6) #end load_store_instr_stream_1
                  lbu          s5, 116(gp)
                  lb           t4, -1550(gp) #end load_store_instr_stream_0
main_28:          jal          gp, 19f
0:                jal          t1, 2f
1:                c.j          7f
2:                jal          a2, 8f
3:                c.j          18f
4:                c.j          11f
5:                c.j          6f
6:                jal          a3, 4b
7:                jal          gp, 16f
8:                jal          ra, 1b
9:                c.j          5b
10:               jal          ra, 3b
11:               c.j          14f
12:               c.j          15f
13:               c.j          21f
14:               jal          a6, 0b
15:               jal          ra, 9b
16:               c.j          10b
17:               c.j          12b
18:               c.j          13b
19:               c.j          17b
20:               jal          ra, 22f
21:               jal          ra, 20b
22:               div          a4, t2, t5
                  la           s8, region_0+1639 #start load_store_instr_stream_1
                  la           t0, region_1+1058 #start load_store_instr_stream_0
                  sb           s3, 184(t0)
                  sb           ra, -444(s8)
                  lw           a2, -1003(s8)
                  lbu          s9, 903(t0)
                  lbu          zero, -478(s8)
                  lbu          t5, -251(t0)
                  sb           t2, 299(t0)
                  lbu          zero, -614(s8)
                  sb           a3, 515(t0)
                  lb           s4, -1372(s8)
                  lw           gp, 454(t0)
                  sh           s9, -363(s8)
                  lb           s6, -315(t0)
                  lhu          a1, -389(s8)
                  sb           zero, 29(t0)
                  sh           s2, -1609(s8)
                  lbu          a7, -430(s8)
                  lbu          gp, -75(s8) #end load_store_instr_stream_1
                  lhu          s4, 160(t0) #end load_store_instr_stream_0
                  la           s6, region_1+1188 #start load_store_instr_stream_1
                  lwu          a5, -4(s6)
                  la           a2, region_1+218 #start load_store_instr_stream_0
                  lb           t3, 1722(a2)
                  lbu          t0, 686(a2)
                  sb           zero, -157(a2)
                  lbu          a6, 949(a2)
                  sb           a2, -7(s6)
                  lh           t5, 752(a2)
                  lbu          t2, 940(a2)
                  lw           t3, 734(a2)
                  sb           t2, -1(s6)
                  sb           a1, 1579(a2)
                  sb           t6, 6(s6)
                  ld           s5, -12(s6) #end load_store_instr_stream_1
                  lhu          s3, 1084(a2) #end load_store_instr_stream_0
                  la           s1, region_0+1626 #start riscv_load_store_hazard_instr_stream_22
                  ld           s0, -2(s1)
                  sb           a0, -10(s1)
                  lwu          a5, -10(s1)
                  lwu          zero, -10(s1)
                  sd           t2, -10(s1)
                  lbu          s10, 1(s1)
                  sb           s0, -11(s1)
                  lbu          s9, -10(s1)
                  sw           s4, -10(s1)
                  lb           a7, -8(s1)
                  lb           s0, -8(s1)
                  lh           s8, -8(s1)
                  sh           a1, -8(s1)
                  lb           s3, 10(s1)
                  lw           t0, 10(s1)
                  lbu          gp, 8(s1)
                  sh           s2, 8(s1)
                  c.addi16sp   sp, 448
                  sh           s1, 2(s1)
                  lb           s3, 3(s1)
                  lb           s4, -9(s1) #end riscv_load_store_hazard_instr_stream_22
                  la           ra, region_0+9 #start riscv_load_store_rand_instr_stream_18
                  lb           s8, 768(ra)
                  sub          s6, a5, sp
                  mulh         s3, s3, s7
                  lbu          zero, 562(ra)
                  lhu          t3, 1961(ra)
                  lh           t0, 1053(ra)
                  ld           a7, 191(ra)
                  lb           a1, 1480(ra)
                  srai         t0, zero, 24
                  sra          s0, t0, a3
                  c.or         a0, s0
                  lb           s2, 1692(ra)
                  lb           s0, 1580(ra)
                  lb           a5, 129(ra)
                  lb           a0, 958(ra)
                  mul          a5, t3, a0
                  lbu          a4, 1842(ra)
                  sb           s6, 70(ra)
                  nop
                  c.mv         a7, a4
                  sllw         zero, t4, s10
                  lhu          t1, 89(ra)
                  remw         s10, a2, tp
                  srl          s2, a4, s3
                  auipc        a5, 642764
                  add          gp, zero, t2
                  slt          t5, s6, tp
                  lw           a3, 515(ra)
                  c.andi       a2, -1
                  divw         t1, t0, ra
                  srlw         s6, s5, s4
                  c.addi16sp   sp, 128
                  sh           gp, 1581(ra)
                  sb           s3, -6(ra)
                  lb           a0, 42(ra)
                  lb           s8, 1844(ra)
                  sh           a2, 1339(ra)
                  add          a1, a5, a5
                  lh           a4, 1267(ra)
                  sb           a4, 754(ra)
                  ld           s2, 1551(ra)
                  sb           s8, 1811(ra)
                  sb           tp, 1704(ra)
                  sb           ra, 874(ra)
                  addw         a7, s5, ra
                  sb           a5, 908(ra) #end riscv_load_store_rand_instr_stream_18
                  la           a6, region_1+233 #start load_store_instr_stream_1
                  la           gp, region_0+712 #start load_store_instr_stream_0
                  lb           ra, -54(a6)
                  lh           a0, 17(a6)
                  sb           s9, 6(a6)
                  sb           s3, -12(a6)
                  lbu          s10, -61(a6)
                  lbu          a3, 8(a6)
                  lbu          s2, 70(gp)
                  lw           s10, 1204(gp)
                  lb           s0, -22(a6)
                  lb           zero, -16(a6)
                  sh           sp, -50(gp)
                  lb           a1, -7(a6)
                  lb           t4, 18(a6) #end load_store_instr_stream_1
                  lb           a2, 441(gp)
                  lhu          sp, 758(gp) #end load_store_instr_stream_0
                  addi         t3, zero, -4 #init loop 0 counter
                  mulw         s6, t0, s8
                  csrrc        s8, 0x340, gp
                  slti         s8, a2, 1549
                  addi         a3, zero, 7 #init loop 0 limit
                  addiw        a6, a7, -1095
                  sra          a2, s5, a4
main_109_0_t:     c.add        t4, s7
                  c.and        s1, s1
                  .4byte 0x00100073 # ebreak
                  srlw         gp, t5, zero
                  addi         t3, t3, 5 #update loop 0 counter
                  blt          t3, a3, main_109_0_t #branch for loop 0
                  addi         t0, t5, 453
                  la           sp, region_1+467 #start riscv_load_store_hazard_instr_stream_3
                  lhu          gp, 1057(sp)
                  lwu          zero, 1525(sp)
                  lb           s2, -250(sp)
                  sd           a7, 1173(sp)
                  lb           t3, 590(sp)
                  sb           t1, 590(sp)
                  slt          a5, s9, t5
                  lbu          gp, -458(sp)
                  lbu          t4, -458(sp)
                  sb           a0, 287(sp)
                  lhu          t0, 287(sp)
                  sw           a7, 801(sp)
                  sb           gp, 250(sp)
                  sb           s1, 1510(sp)
                  lbu          s6, 1082(sp)
                  sb           s1, 452(sp)
                  sll          a5, t1, t3
                  lbu          t4, 242(sp)
                  lb           zero, -80(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           a5, region_1+335 #start load_store_instr_stream_1
                  la           a1, region_0+1038 #start load_store_instr_stream_0
                  lbu          s5, -28(a1)
                  sh           s4, 163(a5)
                  lh           s9, -18(a1)
                  lbu          sp, 52(a5)
                  sb           a4, 164(a5)
                  sb           s4, 31(a1)
                  lhu          s7, -28(a1)
                  lb           s5, -153(a5)
                  lbu          s4, -61(a1)
                  lb           s6, 57(a1)
                  lbu          t3, -10(a5) #end load_store_instr_stream_1
                  lbu          s6, 48(a1) #end load_store_instr_stream_0
                  la           s5, region_0+27 #start load_store_instr_stream_1
                  la           s10, region_1+598 #start load_store_instr_stream_0
                  lbu          t2, 625(s10)
                  lbu          s6, 194(s5)
                  sb           s3, 110(s5)
                  sb           a1, 1191(s10)
                  sd           gp, -70(s10)
                  sb           t4, 959(s10)
                  lw           a0, -518(s10)
                  lbu          zero, -403(s10)
                  sb           s5, 132(s5)
                  sb           a0, -7(s5)
                  lbu          a3, 254(s5)
                  lbu          zero, 970(s10)
                  lbu          t5, 230(s5)
                  lbu          a1, 151(s5)
                  lbu          t2, 351(s10)
                  lb           s9, 114(s5) #end load_store_instr_stream_1
                  lwu          t5, -422(s10) #end load_store_instr_stream_0
                  la           a2, region_0+1124 #start riscv_load_store_hazard_instr_stream_26
                  sb           sp, -166(a2)
                  sb           sp, -166(a2)
                  lbu          s10, 3(a2)
                  sb           a3, 3(a2)
                  lb           ra, 3(a2)
                  sb           a3, 3(a2)
                  lbu          s10, 3(a2)
                  lb           s7, 3(a2)
                  lbu          s9, 3(a2)
                  c.mv         a7, t2
                  sb           s8, 3(a2)
                  lbu          t5, 3(a2)
                  sb           ra, 3(a2)
                  sb           s11, 3(a2)
                  lb           zero, 3(a2) #end riscv_load_store_hazard_instr_stream_26
                  la           a3, region_0+1651 #start riscv_hazard_instr_stream_14
                  c.sub        s1, s1
                  c.ebreak;c.nop;
                  lb           s2, -198(a3)
                  ori          a7, gp, -570
                  .4byte 0x00100073 # ebreak
                  mulhu        t2, a7, gp
                  lbu          zero, 82(a3)
                  c.or         s1, s1
                  nop
                  mul          s2, s2, a7
                  lbu          a7, 246(a3)
                  lbu          t2, 20(a3)
                  sb           s1, -181(a3)
                  lbu          gp, 74(a3)
                  srlw         t2, s2, s1
                  mul          a7, zero, t2
                  remu         gp, s2, s1
                  lh           s1, 187(a3)
                  ori          gp, t2, -508
                  csrrsi       t2, 0x340, 1
                  lhu          gp, -75(a3)
                  lh           t2, -69(a3)
                  lw           s1, 249(a3)
                  slli         zero, s1, 23
                  sd           gp, -115(a3)
                  xori         zero, s2, -1978
                  ld           zero, -179(a3)
                  lbu          a7, 216(a3)
                  addi         s1, zero, -1061
                  lbu          t2, 210(a3)
                  lbu          s1, 216(a3)
                  lbu          t2, -16(a3)
                  sb           t2, 244(a3)
                  sb           zero, 144(a3)
                  lhu          a7, 223(a3)
                  auipc        gp, 628078
                  remu         s1, s1, gp
                  sh           s1, 251(a3)
                  lb           s1, -74(a3)
                  srai         s2, s2, 5
                  srl          zero, a7, gp
                  lh           t2, 17(a3)
                  lh           t2, -107(a3)
                  lbu          gp, -28(a3)
                  lb           s1, -170(a3)
                  mulw         gp, gp, t2
                  sb           t2, -60(a3)
                  addiw        s1, s1, -961
                  csrrs        s1, 0x340, a7
                  nop
                  c.addi       gp, 11
                  sb           zero, -102(a3)
                  ori          zero, s1, 32
                  sb           gp, -12(a3)
                  sb           gp, -66(a3)
                  lb           a7, -182(a3) #end riscv_hazard_instr_stream_14
                  la           sp, region_1+1355 #start riscv_load_store_rand_instr_stream_3
                  srliw        ra, s3, 26
                  or           ra, s1, zero
                  divw         a2, s0, s4
                  slt          s0, sp, s1
                  sb           s2, -207(sp)
                  andi         a4, ra, 1299
                  sb           t6, 19(sp)
                  sraw         s9, s8, s8
                  remuw        a3, s7, tp
                  lb           s8, -112(sp)
                  sb           tp, -177(sp)
                  lhu          t1, 71(sp)
                  mulhsu       s1, s2, t0
                  lbu          s5, -39(sp)
                  c.add        s8, a7
                  rem          s9, s5, t6
                  sh           t3, 95(sp)
                  sb           s8, -33(sp)
                  lb           a1, 70(sp)
                  sb           gp, -189(sp)
                  sd           a5, -219(sp)
                  fence
                  lbu          s1, 136(sp)
                  sb           t4, 146(sp)
                  c.subw       a4, s0
                  lhu          zero, -105(sp)
                  sh           t4, 13(sp)
                  c.sub        s0, s1
                  lbu          s0, 114(sp)
                  lbu          a4, 3(sp)
                  sb           s6, -207(sp)
                  csrrwi       s2, 0x340, 9
                  lb           t4, 221(sp)
                  c.li         s7, 12
                  sra          s10, zero, s5
                  sb           zero, -18(sp)
                  sltu         s0, s9, tp
                  rem          t3, s1, s8
                  mulw         s6, a6, t0
                  lb           a1, -42(sp)
                  divu         t0, t2, ra
                  lhu          s6, -223(sp)
                  lbu          s1, 178(sp)
                  sll          s4, a1, t0
                  sb           sp, -204(sp)
                  fence
                  lbu          s7, 54(sp)
                  lhu          s6, -107(sp)
                  c.or         s1, a4
                  csrrsi       s10, 0x340, 0
                  sb           t2, -76(sp) #end riscv_load_store_rand_instr_stream_3
                  addi         s1, zero, -1 #init loop 0 counter
                  ori          t2, s4, -2046
                  divuw        a7, s6, t1
                  addi         zero, zero, 0 #init loop 0 limit
                  sllw         a6, s11, t2
                  sltu         a3, s11, s0
                  c.lui        t1, 27
                  sub          t0, s3, a4
main_114_0_t:     c.or         a5, a2
                  addi         s1, s1, 1 #update loop 0 counter
                  c.beqz       s1, main_114_0_t #branch for loop 0
                  fence
                  la           t1, region_0+239 #start riscv_load_store_rand_instr_stream_14
                  c.addw       a5, a4
                  lw           a1, -7(t1)
                  srl          a4, gp, gp
                  lhu          t0, -5(t1)
                  lhu          s9, -5(t1)
                  lbu          s0, -11(t1)
                  slliw        a4, sp, 25
                  c.mv         s10, s5
                  sub          a0, a3, t6
                  sraw         a0, ra, s0
                  slli         s1, a0, 41
                  c.slli       s2, 11
                  lbu          sp, 12(t1)
                  lbu          s5, 10(t1)
                  mulhu        s0, t6, s11
                  c.srli       a5, 5
                  lbu          s1, 13(t1)
                  lb           s6, 16(t1)
                  sb           a4, -15(t1)
                  lbu          s3, 6(t1)
                  sub          s4, t5, a1
                  lb           a7, -9(t1)
                  slt          s1, a0, s3
                  lb           a1, 16(t1)
                  addw         s2, s8, sp
                  sll          a4, s3, a5
                  sh           tp, -3(t1)
                  lbu          s3, -16(t1)
                  lbu          s9, 13(t1)
                  sub          s1, t3, s8
                  lb           s2, 2(t1)
                  csrrci       s6, 0x340, 0
                  lh           a7, 9(t1)
                  srlw         t4, a7, ra
                  lbu          t4, -7(t1)
                  lhu          a5, -9(t1)
                  sb           tp, 4(t1)
                  lb           s0, -8(t1)
                  lh           sp, 11(t1)
                  fence.i
                  c.nop
                  csrrci       s1, 0x340, 0
                  sb           s4, 16(t1)
                  sb           t6, -10(t1)
                  sw           s11, -3(t1)
                  sra          s1, a6, s3
                  c.addiw      t0, -1
                  csrrsi       s2, 0x340, 0
                  csrrci       t5, 0x340, 9
                  lbu          sp, -11(t1)
                  sub          t4, a2, t3
                  lh           a5, -3(t1) #end riscv_load_store_rand_instr_stream_14
                  la           gp, region_1+241 #start load_store_instr_stream_1
                  la           t0, region_0+1489 #start load_store_instr_stream_0
                  lb           s9, 0(gp)
                  sh           s10, 27(t0)
                  sb           a3, 155(gp)
                  sb           a2, 0(t0)
                  sh           s1, 189(gp)
                  lbu          s10, 33(t0)
                  sd           t0, -1(t0)
                  lhu          t4, -123(gp)
                  lbu          sp, 184(gp)
                  sb           s3, 4(t0)
                  sb           a7, 6(t0)
                  sb           s9, -148(gp)
                  lb           t4, 86(gp)
                  lbu          s6, 30(t0)
                  lw           s4, -93(gp) #end load_store_instr_stream_1
                  sw           zero, 27(t0) #end load_store_instr_stream_0
                  la           t0, region_0+386 #start riscv_load_store_hazard_instr_stream_16
                  lbu          s1, -144(t0)
                  lb           t1, -144(t0)
                  lbu          s0, -131(t0)
                  sb           s7, -131(t0)
                  .4byte 0x00100073 # ebreak
                  sb           s9, -131(t0)
                  lbu          s9, -131(t0)
                  lb           a0, -131(t0)
                  lbu          a1, -131(t0)
                  sb           a4, -131(t0)
                  addw         t2, a2, a6
                  sb           a3, -131(t0)
                  lbu          s0, -131(t0)
                  c.sub        a2, s1
                  lb           a5, -131(t0)
                  c.addi       a6, 1
                  fence.i
                  lbu          s6, -131(t0)
                  lb           a7, -131(t0) #end riscv_load_store_hazard_instr_stream_16
                  la           s1, region_0+1121 #start riscv_load_store_hazard_instr_stream_12
                  lhu          a0, 101(s1)
                  sb           t4, 101(s1)
                  lh           s8, 101(s1)
                  lbu          t0, 101(s1)
                  addi         s0, t1, -1221
                  lb           a1, 101(s1)
                  lbu          s3, 101(s1)
                  lh           t1, -961(s1)
                  sw           s10, -961(s1)
                  sh           s11, -961(s1)
                  lw           a4, -961(s1)
                  lbu          a0, 738(s1)
                  lb           s4, 738(s1)
                  lbu          a3, 738(s1)
                  lbu          s9, 738(s1)
                  sb           a6, 738(s1) #end riscv_load_store_hazard_instr_stream_12
                  la           s3, region_1+1394 #start load_store_instr_stream_0
                  la           a1, region_0+1450 #start load_store_instr_stream_1
                  lbu          s2, 11(a1)
                  lbu          a4, -1(a1)
                  lb           ra, 1(a1)
                  lhu          t5, -18(s3)
                  lbu          s2, 49(s3)
                  lbu          s10, -3(a1)
                  sh           a2, -12(a1)
                  lh           a2, 30(s3)
                  lbu          t4, -15(a1) #end load_store_instr_stream_1
                  sb           s0, 57(s3)
                  lbu          a0, -25(s3) #end load_store_instr_stream_0
                  la           s5, region_0+822 #start load_store_instr_stream_1
                  la           s9, region_1+51 #start load_store_instr_stream_0
                  lbu          a0, 1534(s9)
                  lbu          a0, -453(s5)
                  lhu          sp, 583(s9)
                  lbu          a2, 294(s9)
                  sb           s2, -429(s5)
                  lb           s0, 606(s9)
                  lbu          t5, -193(s5)
                  lb           a2, 497(s9)
                  sh           a1, 944(s5)
                  sb           ra, -29(s5)
                  lh           a2, 485(s9)
                  lb           t1, 110(s5)
                  lbu          t2, -97(s5)
                  sb           s1, 1107(s9)
                  lb           t1, 1001(s5)
                  sb           s6, 852(s9)
                  lb           t5, 61(s5) #end load_store_instr_stream_1
                  lh           s0, 655(s9) #end load_store_instr_stream_0
                  la           a3, region_0+1459 #start load_store_instr_stream_3
                  la           s7, region_0+14 #start load_store_instr_stream_2
                  sh           a7, 40(s7)
                  la           t1, region_0+1089 #start load_store_instr_stream_0
                  lh           sp, 50(s7)
                  lh           s6, -165(a3)
                  sb           a3, 27(t1)
                  lbu          t4, -163(t1)
                  la           s4, region_0+50 #start load_store_instr_stream_1
                  lbu          a2, 105(a3)
                  lbu          s3, 207(s7)
                  lbu          a6, 136(a3)
                  lh           a5, -6(s4)
                  lhu          t4, 49(a3)
                  lh           t0, 6(s7)
                  sb           t2, -193(t1)
                  lh           t2, -2(s4)
                  sb           s9, 11(s4)
                  lh           ra, -49(a3)
                  sb           t3, 70(s7)
                  lhu          s10, 12(s4)
                  lbu          a6, -118(t1)
                  lbu          a4, 59(a3)
                  lb           t2, 119(s7)
                  lbu          a1, 21(s7)
                  lbu          t3, -7(s4)
                  lh           t2, 72(s7)
                  lhu          zero, 52(s7) #end load_store_instr_stream_2
                  lwu          s9, -171(a3)
                  lbu          gp, 9(s4) #end load_store_instr_stream_1
                  lb           a2, -60(a3)
                  lb           a4, -24(t1)
                  lbu          s9, -226(a3) #end load_store_instr_stream_3
                  lbu          t3, -66(t1) #end load_store_instr_stream_0
main_47:          jal          gp, 17f
0:                c.j          23f
1:                c.j          0b
2:                c.j          6f
3:                jal          s4, 18f
4:                jal          ra, 20f
5:                c.j          4b
6:                c.j          3b
7:                c.j          14f
8:                jal          t1, 5b
9:                jal          ra, 13f
10:               c.j          19f
11:               c.j          8b
12:               c.j          11b
13:               c.j          24f
14:               c.j          22f
15:               jal          t1, 1b
16:               jal          ra, 15b
17:               jal          s0, 7b
18:               jal          t0, 10b
19:               c.j          9b
20:               jal          t1, 16b
21:               c.j          12b
22:               c.j          21b
23:               jal          t1, 2b
24:               remuw        t3, zero, s10
                  la           t1, region_1+1294 #start load_store_instr_stream_0
                  la           a6, region_0+1263 #start load_store_instr_stream_1
                  lbu          s3, 45(t1)
                  sb           s0, 428(a6)
                  lb           s4, 44(t1)
                  lb           s9, -358(a6)
                  sb           a0, 29(t1)
                  lhu          t2, -921(a6)
                  lbu          s0, -1160(a6)
                  lb           s8, -590(a6)
                  sw           s6, 229(a6)
                  lhu          gp, 44(t1)
                  ld           a5, -839(a6)
                  lbu          zero, -486(a6)
                  sh           t3, -58(t1)
                  lb           s5, 39(t1)
                  sb           a2, -605(a6) #end load_store_instr_stream_1
                  lhu          s8, -22(t1) #end load_store_instr_stream_0
                  la           s0, region_0+405 #start load_store_instr_stream_2
                  la           a2, region_0+1387 #start load_store_instr_stream_1
                  lhu          t1, 1433(s0)
                  la           t4, region_0+1043 #start load_store_instr_stream_0
                  sh           s3, 237(a2)
                  ld           a7, -3(t4)
                  lb           a0, 1440(s0)
                  sb           a6, -244(a2)
                  lbu          s10, -6(t4)
                  sd           a0, 411(s0)
                  lh           s3, -11(s0)
                  sb           t0, -104(a2)
                  sw           s2, -7(t4)
                  sb           s7, 700(s0)
                  lb           s1, -1(t4)
                  sh           a6, 155(a2)
                  lbu          a3, 42(a2)
                  lw           ra, -11(t4)
                  sb           s1, 66(s0)
                  lb           a1, -240(a2)
                  lb           s3, -10(t4)
                  lbu          s4, 865(s0)
                  sb           t2, 1060(s0) #end load_store_instr_stream_2
                  lb           a0, 13(t4)
                  lbu          t5, -4(t4)
                  sb           s5, -84(a2) #end load_store_instr_stream_1
                  sh           t1, -13(t4) #end load_store_instr_stream_0
                  la           s4, region_1+1861 #start riscv_load_store_hazard_instr_stream_13
                  lb           a4, -60(s4)
                  lb           a0, -60(s4)
                  sb           t4, -60(s4)
                  lb           sp, -60(s4)
                  or           s1, a0, s5
                  sb           a7, -2(s4)
                  lh           a6, -59(s4)
                  lb           a5, -39(s4)
                  lb           a3, -39(s4)
                  sb           gp, -39(s4)
                  sb           t0, -42(s4)
                  lb           sp, -42(s4)
                  lb           a1, -42(s4)
                  sb           t4, -42(s4)
                  sb           t2, -42(s4)
                  sb           a5, -42(s4)
                  sb           s2, -42(s4)
                  lw           t4, 15(s4)
                  sb           a5, 15(s4)
                  lb           s2, 15(s4) #end riscv_load_store_hazard_instr_stream_13
                  addi         s1, zero, -8 #init loop 0 counter
                  csrrci       s2, 0x340, 0
                  xori         a2, a0, 1421
                  addi         zero, zero, 0 #init loop 0 limit
main_121_0_t:     c.add        t3, a4
                  addi         s1, s1, 8 #update loop 0 counter
                  c.slli       s6, 3
                  c.slli       a2, 17
                  c.bnez       s1, main_121_0_t #branch for loop 0
                  c.slli       s5, 1
main_41:          jal          gp, 12f
0:                c.j          6f
1:                jal          a2, 14f
2:                jal          t0, 4f
3:                c.j          11f
4:                jal          a0, 5f
5:                c.j          13f
6:                c.j          9f
7:                c.j          10f
8:                c.j          0b
9:                c.j          2b
10:               c.j          16f
11:               jal          a1, 17f
12:               jal          t1, 7b
13:               jal          ra, 1b
14:               jal          ra, 15f
15:               jal          t1, 3b
16:               jal          t1, 8b
17:               remw         s6, s6, s5
                  la           s9, region_1+1777 #start riscv_load_store_hazard_instr_stream_23
                  lhu          s2, -13(s9)
                  sraw         s8, s9, ra
                  mulh         s4, s8, t2
                  sh           zero, 29(s9)
                  slti         t3, a1, -876
                  lwu          a0, -9(s9)
                  sh           a0, -9(s9)
                  lhu          a7, -9(s9)
                  lhu          a0, -27(s9)
                  lbu          s0, 58(s9)
                  lbu          a3, -43(s9)
                  sb           s2, 25(s9)
                  sh           s1, 25(s9)
                  lbu          t2, 16(s9)
                  ld           a7, -33(s9)
                  lh           s7, -33(s9)
                  lhu          s5, -33(s9)
                  lw           t4, -33(s9)
                  sb           s3, 31(s9)
                  lb           s2, 31(s9)
                  lbu          t2, -45(s9)
                  sh           tp, -45(s9)
                  lh           a4, -45(s9) #end riscv_load_store_hazard_instr_stream_23
                  la           s10, region_0+1448 #start riscv_hazard_instr_stream_26
                  sll          a0, a2, a2
                  sb           a1, -179(s10)
                  c.slli       sp, 24
                  csrrc        sp, 0x340, a2
                  lb           sp, 137(s10)
                  sltu         sp, a1, a0
                  lb           t5, 13(s10)
                  sb           s7, 39(s10)
                  sb           s7, -221(s10)
                  nop
                  srl          t5, a2, a0
                  sra          t5, sp, s7
                  srai         a1, s7, 35
                  sb           t5, -37(s10)
                  lhu          t5, -68(s10)
                  sltu         a0, t5, s7
                  lbu          a2, 47(s10)
                  xor          a0, a2, s7
                  sh           s7, -32(s10)
                  xori         a2, t5, 1589
                  lbu          s7, -162(s10)
                  lbu          sp, 113(s10)
                  slt          a2, a1, a0
                  c.li         a0, 0
                  lw           a2, 76(s10)
                  lbu          a1, 76(s10)
                  sraw         a0, a2, a1
                  lb           s7, -233(s10)
                  sraiw        a0, a1, 30
                  sb           sp, -211(s10)
                  lh           a1, 212(s10)
                  lb           a1, 69(s10)
                  sw           sp, 100(s10)
                  fence
                  sb           t5, -183(s10)
                  divu         t5, a1, t5
                  lhu          s7, -98(s10)
                  fence.i
                  sra          t5, a1, a1
                  csrrc        s7, 0x340, s7
                  nop
                  csrrci       s7, 0x340, 0
                  lbu          a0, -203(s10) #end riscv_hazard_instr_stream_26
                  la           s3, region_0+1339 #start riscv_hazard_instr_stream_3
                  lhu          t2, -5(s3)
                  lb           s8, 4(s3)
                  or           a5, a5, a5
                  sb           t4, 4(s3)
                  c.lui        t4, 21
                  remw         s8, s8, s8
                  sh           a1, 9(s3)
                  sb           s8, 14(s3)
                  c.nop
                  slliw        t2, a5, 28
                  slli         a1, s8, 5
                  c.xor        a5, a1
                  lbu          a1, -6(s3)
                  sb           t4, -14(s3)
                  sra          t4, t2, a1
                  lb           a1, -1(s3)
                  slliw        t4, t4, 24
                  add          a1, a1, s8
                  lbu          a5, 15(s3)
                  div          s8, s8, t4
                  lb           t4, -4(s3)
                  lb           a5, 13(s3)
                  lhu          t4, -9(s3)
                  csrrc        zero, 0x340, t2
                  c.addw       a5, a1
                  sb           t2, -14(s3)
                  sllw         t2, a1, s8
                  slti         s8, a5, -1726
                  lb           a5, -12(s3)
                  lw           s8, -7(s3)
                  c.lui        t4, 9
                  divw         zero, s8, t2
                  sb           zero, 1(s3)
                  lbu          s8, 11(s3)
                  lbu          t2, 10(s3)
                  lw           t2, 1(s3)
                  slt          a1, s8, t4
                  sw           s8, -15(s3)
                  lui          t2, 241457
                  sb           a5, -2(s3)
                  sb           a5, 14(s3)
                  srl          a5, s8, t4
                  lhu          t4, -5(s3) #end riscv_hazard_instr_stream_3
                  la           s7, region_1+1316 #start riscv_load_store_rand_instr_stream_17
                  sb           tp, -15(s7)
                  sw           a5, 12(s7)
                  sltu         t3, t2, s3
                  srli         a6, a7, 30
                  lw           s10, -8(s7)
                  sra          ra, gp, s4
                  nop
                  lbu          s2, 3(s7)
                  lhu          s0, -6(s7)
                  c.sub        a5, s1
                  ld           s1, -4(s7)
                  slt          s2, s1, s1
                  c.andi       s0, 11
                  sll          t0, t4, a1
                  sltu         t2, s6, s5
                  c.addi16sp   sp, 16
                  subw         sp, t4, s5
                  c.sub        a3, s1
                  divuw        t4, t0, s0
                  slt          sp, a3, a5
                  sltu         s2, t2, t0
                  remu         ra, s9, s11
                  csrrsi       s8, 0x340, 0
                  sraiw        t5, gp, 7
                  c.slli       sp, 5
                  c.xor        s1, a3
                  srl          s9, s2, t3
                  sh           t3, 6(s7)
                  csrrci       a0, 0x340, 0
                  c.nop
                  srli         zero, gp, 54
                  c.addi4spn   a0, sp, 288
                  lb           a6, -9(s7)
                  lb           a3, -1(s7)
                  sraiw        s1, t2, 11
                  c.addw       a1, a1
                  sllw         a3, a1, s8
                  lbu          s6, -13(s7)
                  lh           s5, -14(s7)
                  sltiu        s6, s2, 1440
                  rem          s4, t6, s0
                  lh           s5, 2(s7) #end riscv_load_store_rand_instr_stream_17
                  la           s4, region_0+1326 #start load_store_instr_stream_0
                  la           t3, region_1+458 #start load_store_instr_stream_1
                  sb           a4, 1(s4)
                  lbu          s0, 7(s4)
                  lbu          s6, 11(s4)
                  lh           a0, -4(s4)
                  lw           t1, 26(t3)
                  lw           s1, 50(t3)
                  lbu          sp, -13(t3)
                  lbu          s2, -8(s4)
                  lb           ra, -8(s4)
                  lbu          a4, -5(s4)
                  lhu          s0, 64(t3)
                  lb           a7, 15(s4)
                  lb           s2, 48(t3) #end load_store_instr_stream_1
                  lbu          s9, -1(s4) #end load_store_instr_stream_0
                  la           a5, region_1+1922 #start riscv_load_store_hazard_instr_stream_25
                  csrrci       a0, 0x340, 0
                  sh           tp, 16(a5)
                  sb           t3, 16(a5)
                  sb           zero, 16(a5)
                  sb           zero, 16(a5)
                  c.addi16sp   sp, -16
                  slt          zero, gp, gp
                  lbu          t3, 16(a5)
                  lhu          a0, 26(a5)
                  lh           a6, -24(a5)
                  sb           s3, 61(a5)
                  sh           s0, 56(a5)
                  divuw        t5, t5, s4
                  lh           a6, 56(a5)
                  srlw         ra, s10, s2
                  lh           t3, -2(a5)
                  lb           s0, -29(a5)
                  c.srai       a2, 30
                  divuw        s8, s8, s0
                  sd           a3, 62(a5)
                  lb           t1, -7(a5)
                  sh           s8, -6(a5)
                  lbu          s5, 51(a5)
                  lb           gp, 51(a5)
                  lb           s7, 51(a5) #end riscv_load_store_hazard_instr_stream_25
                  la           s8, region_0+360 #start load_store_instr_stream_1
                  la           s4, region_0+348 #start load_store_instr_stream_2
                  sb           t3, -180(s8)
                  la           a4, region_0+1381 #start load_store_instr_stream_0
                  sb           t1, 221(s8)
                  lbu          s6, -6(s4)
                  lb           s10, -882(a4)
                  la           s0, region_0+485 #start load_store_instr_stream_3
                  lb           s6, -302(a4)
                  lb           t3, -251(s8)
                  sb           a5, -181(s8)
                  lbu          a7, -1(s4)
                  lbu          t2, 329(a4)
                  lb           ra, 59(s8)
                  sb           a0, -9(s4)
                  lh           a5, -140(s8)
                  lbu          a2, -213(s8)
                  sb           a6, 197(s0)
                  sb           gp, -390(s0)
                  sh           s8, 425(s0)
                  lb           t2, 10(s4)
                  lbu          s10, 620(s0)
                  sd           t5, -1245(a4)
                  lhu          t0, 239(s0)
                  sb           t2, -16(s4)
                  lhu          gp, -154(s8)
                  sh           s8, -126(s8) #end load_store_instr_stream_1
                  lh           s9, -16(s4)
                  sb           tp, -39(s0)
                  lh           gp, -1223(a4)
                  lb           s6, -236(a4)
                  lb           a5, -192(s0) #end load_store_instr_stream_3
                  sb           t4, -568(a4)
                  sb           a2, 158(a4)
                  lb           a7, -14(s4) #end load_store_instr_stream_2
                  sd           a2, 579(a4) #end load_store_instr_stream_0
                  la           a0, region_0+1305 #start riscv_load_store_hazard_instr_stream_18
                  csrrsi       a3, 0x340, 25
                  andi         zero, sp, 1454
                  lh           s8, 535(a0)
                  lb           t0, 92(a0)
                  sb           s8, 92(a0)
                  divu         s8, s6, a0
                  lb           t3, -116(a0)
                  lb           s9, -116(a0)
                  lbu          t0, -116(a0)
                  lb           s5, -36(a0)
                  lb           s9, -36(a0)
                  lbu          t3, -377(a0)
                  xori         a5, t5, -1408
                  lbu          t2, -284(a0) #end riscv_load_store_hazard_instr_stream_18
                  addi         s6, zero, 10 #init loop 0 counter
                  andi         zero, s0, -586
                  c.lui        s4, 3
                  nop
                  c.ebreak;c.nop;
                  andi         s7, s9, 839
                  sub          t1, s9, s0
                  nop
                  addi         sp, zero, 1 #init loop 0 limit
                  slli         a1, s4, 61
main_116_0_t:     xor          t4, zero, zero
                  div          a4, t4, t3
                  c.mv         t4, a6
                  c.xor        a5, a5
                  addi         s6, s6, -3 #update loop 0 counter
                  remuw        t4, t5, s11
                  csrrs        a6, 0x340, gp
                  bge          s6, sp, main_116_0_t #branch for loop 0
                  auipc        a2, 166299
                  addi         a3, zero, -8 #init loop 1 counter
                  c.addi16sp   sp, -16
                  addi         zero, zero, 0 #init loop 1 limit
main_113_1_t:     divu         s0, s8, t4
                  c.or         a5, a4
                  addi         a3, a3, 4 #update loop 1 counter
                  addi         a2, zero, -1 #init loop 0 counter
                  addi         a6, zero, 1 #init loop 0 limit
main_113_0_t:     add          a1, t0, a5
                  addi         a2, a2, 9 #update loop 0 counter
                  bltu         a2, a6, main_113_0_t #branch for loop 0
                  addi         s4, s11, -581
                  c.bnez       a3, main_113_1_t #branch for loop 1
                  slt          s9, ra, sp
                  la           a6, region_1+1427 #start riscv_load_store_hazard_instr_stream_14
                  sb           t6, 14(a6)
                  sb           s1, -2(a6)
                  c.slli       a0, 21
                  .4byte 0x00100073 # ebreak
                  auipc        s2, 163281
                  lbu          s0, -2(a6)
                  sb           s6, 11(a6)
                  lhu          t4, 15(a6)
                  sb           t0, 8(a6)
                  sb           t5, 8(a6)
                  sd           t3, 5(a6)
                  rem          s2, s11, t5
                  sd           a6, 5(a6)
                  srai         t4, sp, 51
                  lb           zero, -12(a6)
                  sb           t4, -12(a6)
                  sb           gp, -14(a6)
                  lb           t1, -14(a6)
                  srl          gp, s5, t0
                  lhu          s6, 15(a6)
                  slli         a5, s9, 34
                  sd           a3, 13(a6)
                  lb           t0, 7(a6)
                  lbu          s10, 16(a6) #end riscv_load_store_hazard_instr_stream_14
                  la           t3, region_0+1132 #start riscv_hazard_instr_stream_22
                  lbu          t0, -150(t3)
                  lb           ra, -89(t3)
                  addw         a0, a0, t4
                  lb           a4, 83(t3)
                  sb           a4, 74(t3)
                  lb           ra, -97(t3)
                  sh           a4, -14(t3)
                  sb           t0, 175(t3)
                  lw           a5, 132(t3)
                  divuw        t0, a0, t4
                  srli         a5, t0, 0
                  lbu          t4, 61(t3)
                  lb           a4, 9(t3)
                  sh           ra, 218(t3)
                  lb           t0, -15(t3)
                  lbu          a5, 231(t3)
                  sh           a4, 138(t3)
                  sd           t0, -164(t3)
                  sw           a4, 240(t3)
                  lbu          a4, 80(t3)
                  mul          a5, a5, a0
                  lbu          t0, 85(t3)
                  sb           a0, 127(t3)
                  mulhu        a4, a0, a5
                  lh           ra, -184(t3)
                  c.mv         ra, t0
                  lb           a5, 179(t3)
                  csrrs        ra, 0x340, ra
                  c.addw       a0, a4
                  sb           a0, 106(t3)
                  lwu          t0, -100(t3)
                  or           a5, t0, t4
                  csrrw        a4, 0x340, t4
                  lbu          a5, 237(t3)
                  lb           ra, 222(t3)
                  sb           a0, -191(t3)
                  lbu          t4, -77(t3)
                  div          ra, ra, ra
                  c.addw       a0, a4
                  sh           a0, 202(t3)
                  c.mv         a5, a5
                  lbu          ra, -96(t3) #end riscv_hazard_instr_stream_22
                  sra          gp, a5, a5
                  bne          t0, s8, 3f
                  c.andi       a3, -1
3:                csrrc        a5, 0x340, s1
                  remu         s8, tp, s4
                  sltu         t5, t2, a3
                  c.sub        s1, a2
                  sra          zero, sp, s0
                  auipc        a2, 784957
                  or           s8, s10, a2
                  c.subw       a3, a4
                  divuw        t0, a0, tp
                  sraw         s6, s7, t3
                  c.or         a4, a2
                  csrrwi       s1, 0x340, 16
                  ori          a1, t5, 36
                  c.subw       a1, s1
                  c.addi4spn   a0, sp, 784
                  addi         t5, s8, 1730
                  sra          s5, t5, tp
                  add          a7, gp, a6
                  c.addw       a3, s0
                  c.addi       s5, -1
                  slt          a3, s1, t0
                  sll          gp, s9, a6
                  mulhu        s7, s9, t4
                  c.addw       s1, a5
                  or           s8, tp, a2
                  csrrsi       s0, 0x340, 26
                  c.addi       a0, 20
                  sll          s10, s7, a4
                  c.addi4spn   s1, sp, 320
                  bltu         gp, a2, 50f
                  c.srai       s0, 1
                  fence.i
                  slli         gp, t4, 47
                  c.beqz       s0, 55f
                  srliw        s2, t4, 8
                  c.addi16sp   sp, 320
                  sltu         s1, a2, s1
                  c.lui        s0, 5
                  andi         a6, s9, 41
                  sltu         t3, t3, a0
                  fence
                  sltiu        a7, tp, 225
                  div          a1, s6, t3
                  c.li         t4, -1
                  c.sub        a4, a3
                  c.and        a1, a0
                  divu         a4, s10, s4
50:               div          a7, sp, a7
                  c.addi       s6, 3
                  add          s2, t1, s10
                  remu         sp, s4, a3
                  csrrc        s3, 0x340, ra
55:               srli         ra, a0, 35
                  bge          tp, sp, 61f
                  mulw         s0, sp, t3
                  c.mv         s2, gp
                  remuw        s8, t5, a3
                  mulh         s10, a1, zero
61:               sllw         s9, s1, gp
                  sraiw        a7, t4, 6
                  addi         s8, ra, 1784
                  csrrs        t0, 0x340, s6
                  beq          a6, t0, 83f
                  and          s0, s7, s5
                  c.xor        a5, a4
                  andi         s5, t2, -1659
                  c.andi       s0, 9
                  mulhu        s5, s11, tp
                  subw         s0, s8, zero
                  c.nop
                  c.addi16sp   sp, -16
                  remu         t1, t5, t0
                  subw         t2, s4, a0
                  c.addi4spn   a1, sp, 160
                  auipc        s6, 607934
                  srli         a6, t1, 1
                  csrrc        s2, 0x340, s0
                  c.srli       a5, 25
                  c.srai       a1, 15
                  fence.i
83:               sll          t3, t5, a7
                  c.srli       a5, 30
                  remu         a3, s0, s7
                  csrrwi       t5, 0x340, 13
                  sll          gp, t3, a5
                  csrrc        a2, 0x340, ra
                  csrrci       s4, 0x340, 23
                  csrrci       s10, 0x340, 31
                  c.addi       a5, 29
                  bne          a0, t0, 95f
                  sra          s1, t4, s6
                  c.ebreak;c.nop;
95:               slli         a0, t3, 33
                  mulhsu       t2, s3, s11
                  c.and        a1, a1
                  andi         t3, a2, -1796
                  andi         s0, s10, 191
                  xor          sp, a3, gp
                  slt          a4, s11, a2
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  remu         a0, sp, a4
                  mulhu        s5, a1, t2
                  slli         s2, a2, 49
                  srliw        t2, s10, 30
                  sra          a7, t5, t2
                  remu         a4, t2, a7
                  c.bnez       a2, 118f
                  mulh         s7, s11, a5
                  remu         t4, a1, s5
                  csrrw        zero, 0x340, s7
                  c.slli       sp, 26
                  addw         t2, t4, t2
                  c.addi       s3, -1
118:              c.addi4spn   s1, sp, 272
                  srlw         s5, t2, a1
                  sltu         a3, s0, a7
                  c.sub        a3, s0
                  remu         a3, t0, t6
                  mulhsu       s9, a1, s4
                  divw         s5, a1, s5
                  c.sub        a0, a4
                  ori          t1, t6, -774
                  remw         s5, s11, t5
                  xor          s4, tp, a5
                  csrrsi       a7, 0x340, 9
                  csrrsi       s5, 0x340, 0
                  mulhsu       a4, s7, s2
                  c.srai       a2, 23
                  divw         s6, s7, s5
                  sltiu        a3, t0, 1833
                  c.addi4spn   a2, sp, 608
                  srliw        gp, tp, 2
                  sraiw        s5, s9, 28
                  divu         a6, s2, t3
                  mul          a3, s11, s1
                  c.nop
                  sllw         t5, a2, s7
                  .4byte 0x00100073 # ebreak
                  srliw        ra, s3, 24
                  add          zero, s3, s3
                  c.add        s9, a5
                  csrrwi       ra, 0x340, 13
                  slli         a7, t5, 60
                  xor          t0, s10, sp
                  c.slli       t4, 5
                  mulhu        s0, a3, s6
                  sll          s6, a2, a6
                  c.addi       s4, 13
                  sraiw        s1, s10, 7
                  rem          s6, sp, ra
                  divuw        t4, s1, t3
                  ori          s9, tp, 1990
                  c.li         s3, -1
                  c.beqz       a3, 178f
                  c.bnez       a3, 175f
                  c.andi       s0, 8
                  bgeu         tp, a0, 178f
                  slti         t3, sp, 1606
                  sub          s10, tp, a5
                  c.srli       a5, 15
                  sraw         t2, t3, s1
                  sub          sp, t4, t5
                  csrrci       a1, 0x340, 0
                  sllw         a5, t1, s6
                  la           a1, region_0+499 #start riscv_load_store_hazard_instr_stream_6
                  sb           t1, 155(a1)
                  lh           a2, 155(a1)
                  sh           t0, 155(a1)
                  lb           a0, -248(a1)
                  lb           t4, -210(a1)
                  sb           s8, -53(a1)
                  lb           a7, 152(a1)
                  sb           t4, 152(a1)
                  lbu          gp, 13(a1)
                  mulhu        s6, t5, a2
                  c.srli       a0, 11
                  sb           s6, 13(a1)
                  sh           a0, 13(a1)
                  lbu          a3, -202(a1)
                  remw         t0, t2, sp
                  sb           a0, -202(a1)
                  sltu         a3, s0, a1
                  lbu          zero, 103(a1)
                  lbu          s3, 242(a1) #end riscv_load_store_hazard_instr_stream_6
                  srl          a4, s8, t6
                  divuw        ra, a4, t0
                  fence.i
                  c.srli       a3, 19
                  slli         sp, t2, 61
                  fence.i
175:              sltu         s0, ra, a5
                  andi         a4, a1, 226
                  sraw         t3, t6, s7
178:              slliw        gp, s4, 26
                  sraw         s9, s7, s2
                  csrrc        t5, 0x340, s10
                  fence.i
                  and          s2, t4, t0
                  c.beqz       a5, 187f
                  c.slli       s7, 7
                  slti         a5, s5, -374
                  bge          s8, gp, 191f
187:              c.beqz       a0, 203f
                  divw         s0, s6, a1
                  sub          zero, sp, s3
                  divu         s5, s1, a1
191:              xor          zero, s5, a5
                  sltu         s6, s11, a3
                  fence
                  sraiw        ra, a3, 5
                  srlw         s7, ra, a1
                  lui          a0, 435846
                  .4byte 0x00100073 # ebreak
                  sllw         s1, a3, zero
                  bne          s4, s6, 202f
                  sra          s2, s9, a4
                  srai         s5, ra, 11
202:              srli         s8, s5, 1
203:              fence
                  c.addw       s1, a4
                  c.nop
                  mul          s7, s7, a6
                  c.li         ra, 10
                  nop
                  c.and        a3, a3
                  bgeu         s10, a4, 218f
                  slti         t5, s3, -1771
                  mulhsu       ra, s10, tp
                  slti         a1, s2, -1535
                  nop
                  xor          gp, s3, s4
                  c.subw       a0, a5
                  bgeu         s11, s9, 236f
218:              c.li         ra, 7
                  c.li         t1, 7
                  srliw        s5, t3, 29
                  div          t3, s7, s11
                  c.sub        a2, a2
                  divuw        a3, s9, t6
                  csrrw        t3, 0x340, t4
                  mulw         ra, a7, a1
                  c.addi4spn   a3, sp, 896
                  c.li         a5, 3
                  csrrw        s7, 0x340, s2
                  rem          s0, s10, s1
                  xori         t1, s6, 1213
                  mulhsu       a6, s8, tp
                  c.and        a2, a0
                  c.lui        s3, 6
                  sltu         zero, a6, s10
                  mulhu        a3, s7, a1
236:              slliw        s10, a7, 15
                  mulhsu       t3, t6, zero
                  c.ebreak;c.nop;
                  sra          a0, s9, t2
                  csrrs        ra, 0x340, gp
                  c.addi       s2, -1
                  bgeu         s8, s7, 255f
                  c.srai       a3, 26
                  divu         s10, a1, s2
                  blt          s5, a3, 265f
                  sub          t5, tp, s8
                  slliw        s6, s3, 29
                  c.sub        a5, a2
                  c.addiw      t2, -1
                  csrrci       a6, 0x340, 0
                  andi         sp, s6, -1047
                  sraw         s0, a6, gp
                  and          a1, s4, t3
                  sltiu        gp, t6, -795
255:              c.addi       t0, 3
                  mulw         s1, s1, s9
                  sub          s8, gp, t1
                  bge          s5, s5, 268f
                  c.addi16sp   sp, -16
                  mul          t2, s11, tp
                  fence
                  remu         s9, a6, a3
                  addi         a4, s0, -853
                  or           t0, a3, tp
265:              .4byte 0x00100073 # ebreak
                  c.srli       a4, 19
                  sll          t0, t4, s11
268:              c.and        a2, a4
                  c.add        a4, s10
                  c.xor        a3, a1
                  c.addi4spn   a1, sp, 336
                  div          sp, t6, tp
                  csrrw        t4, 0x340, a0
                  slli         s2, s5, 41
                  sraw         ra, s3, a4
                  c.or         a2, a0
                  or           s9, zero, t0
                  add          a1, t3, t2
                  fence.i
                  mulhu        t3, a7, s7
                  c.srli       s0, 4
                  c.andi       a2, -1
                  sltiu        s6, s9, -552
                  sraw         s7, a0, s6
                  sltiu        s4, s7, 1314
                  c.nop
                  c.subw       a2, a5
                  sltiu        s7, s11, 114
                  rem          a5, a5, ra
                  c.bnez       a0, 307f
                  slti         t0, a1, 609
                  c.ebreak;c.nop;
                  c.xor        a0, a1
                  sltu         t4, a4, s11
                  c.ebreak;c.nop;
                  mulh         a5, sp, a4
                  remu         t4, ra, a3
                  c.addi16sp   sp, -16
                  csrrs        s1, 0x340, a4
                  c.mv         a0, a0
                  ori          a6, sp, 1973
                  mulw         s5, sp, gp
                  rem          s4, t6, t1
                  c.xor        a5, a0
                  divu         a3, s8, s9
                  c.srai       s1, 26
307:              add          s2, s5, s11
                  sraiw        t1, s5, 27
                  srl          s7, s7, a3
                  bne          a7, zero, 326f
                  srlw         a3, ra, t3
                  lui          s6, 155508
                  c.lui        s0, 13
                  csrrc        t4, 0x340, s3
                  remu         zero, a3, t1
                  mulh         s7, s9, s6
                  addi         t0, s4, 1111
                  xori         a7, s5, -111
                  c.addiw      a6, 19
                  xori         s8, t3, 385
                  mulw         a7, t4, ra
                  addi         a6, t3, 132
                  sll          t0, s3, s6
                  c.addw       a5, s1
                  c.addiw      s7, 30
326:              add          s2, s3, sp
                  ori          s4, s2, 429
                  c.mv         s9, t0
                  fence.i
                  c.addw       s0, a3
                  addi         a3, a2, 550
                  csrrw        sp, 0x340, t3
                  sraiw        s0, a6, 22
                  slt          a4, a6, s7
                  remw         a2, s7, a7
                  bne          s7, t5, 353f
                  srai         s9, a6, 10
                  or           a5, t6, s4
                  srliw        t5, zero, 9
                  c.addw       a0, s0
                  fence
                  c.and        a5, a1
                  or           s4, s11, s9
                  c.srli       a2, 11
                  auipc        s8, 386768
                  .4byte 0x00100073 # ebreak
                  csrrw        gp, 0x340, a3
                  addiw        t0, a3, -1141
                  ori          s9, a5, 1748
                  sllw         s0, s10, t2
                  c.addi4spn   a1, sp, 816
                  xori         a3, s1, 1005
353:              c.xor        a2, a2
                  c.andi       a5, 7
                  fence
                  blt          s4, t4, 370f
                  c.addi       a1, -1
                  add          t2, s3, t5
                  c.and        a2, s0
                  c.and        a3, a4
                  srli         t0, t6, 31
                  sltiu        t2, s4, -1105
                  fence.i
                  slt          s10, a3, t3
                  beq          gp, a4, 383f
                  csrrci       t3, 0x340, 0
                  c.srli       s0, 24
                  c.mv         gp, s0
                  bltu         t0, sp, 383f
370:              slli         t0, t4, 4
                  csrrs        zero, 0x340, t1
                  slliw        a1, t2, 5
                  sltu         s4, s7, zero
                  mulw         a2, s3, a6
                  mulh         a5, t6, s9
                  divuw        s2, a5, s7
                  c.ebreak;c.nop;
                  slliw        s0, t3, 7
                  rem          s0, a7, t5
                  sra          s8, t5, t4
                  remuw        t4, s9, a5
                  c.addi16sp   sp, -16
383:              remuw        a1, a6, s2
                  c.slli       s2, 12
                  sll          s2, a2, s9
                  c.sub        s0, a3
                  sub          t3, a4, zero
                  slt          s10, t3, t0
                  addiw        t1, a7, -1394
                  c.andi       a0, -1
                  xor          s4, s5, ra
                  csrrwi       a4, 0x340, 17
                  la           sp, region_0+575 #start riscv_hazard_instr_stream_16
                  remw         a6, ra, a0
                  div          ra, a0, a0
                  c.and        a0, a0
                  sh           s3, 831(sp)
                  slliw        ra, s3, 21
                  sub          t3, t2, a0
                  srai         t2, ra, 44
                  lb           ra, -440(sp)
                  subw         t2, a0, a0
                  c.addi       t3, -1
                  srl          s3, s3, s3
                  divuw        t3, t3, a0
                  lui          t3, 948951
                  lw           a6, 1413(sp)
                  lbu          a6, 816(sp)
                  c.addw       a0, a0
                  ld           s3, 465(sp)
                  lb           ra, -269(sp)
                  subw         a0, s3, t3
                  lbu          t2, -160(sp)
                  csrrw        t2, 0x340, a6
                  ori          t2, a0, -1504
                  fence.i
                  ori          t3, t2, -894
                  lbu          t3, 162(sp)
                  ld           ra, 793(sp)
                  srliw        a6, t2, 19
                  sraiw        a0, t2, 19
                  c.addi       t2, -1
                  lbu          s3, 652(sp)
                  sb           t3, 442(sp)
                  srl          ra, ra, ra
                  sb           a6, 662(sp)
                  remu         a0, s3, s3
                  sh           t2, 1039(sp)
                  lb           ra, 55(sp) #end riscv_hazard_instr_stream_16
                  xor          a7, s4, s11
                  c.ebreak;c.nop;
                  c.andi       s1, -1
                  c.addi       a3, -1
                  c.bnez       a3, 417f
                  c.ebreak;c.nop;
                  c.nop
                  srlw         s7, s3, s0
                  csrrci       a1, 0x340, 24
                  c.ebreak;c.nop;
                  c.srli       a4, 28
                  c.srli       a0, 30
                  addi         t5, t6, 461
                  sll          sp, s3, s3
                  beq          s9, s7, 420f
                  sltu         a2, gp, t1
                  slliw        a7, t1, 9
                  c.addi4spn   a2, sp, 48
                  c.xor        a1, a0
                  andi         gp, a1, -696
                  c.or         a5, a2
                  andi         a5, t4, -1986
                  c.andi       s0, 25
                  bgeu         t0, t3, 424f
417:              and          s2, t3, s4
                  sraw         s1, t6, t0
                  .4byte 0x00100073 # ebreak
420:              blt          sp, t5, 433f
                  csrrsi       t1, 0x340, 0
                  divw         ra, s8, t4
                  fence.i
424:              c.bnez       s1, 428f
                  bltu         s4, t6, 433f
                  c.lui        ra, 4
                  srai         s6, a3, 27
428:              lui          a2, 902036
                  sub          gp, tp, ra
                  c.srai       a1, 21
                  fence.i
                  add          s0, s1, s11
433:              c.sub        s1, s1
                  csrrci       s3, 0x340, 21
                  c.slli       sp, 24
                  divw         s1, a7, t2
                  csrrw        a2, 0x340, a2
                  xor          ra, ra, t3
                  bltu         t2, s10, 453f
                  srlw         s2, s4, t0
                  srli         t1, t1, 57
                  c.srli       s0, 7
                  beq          s9, a6, 456f
                  c.addi       s8, -1
                  c.andi       s1, 20
                  remw         gp, a2, s0
                  bne          s9, a7, 454f
                  bgeu         a7, s8, 465f
                  sraiw        t3, t4, 16
                  c.addw       a2, a2
                  lui          a6, 713341
                  mulhsu       a0, a2, tp
453:              and          s9, a5, t6
454:              addiw        t2, a6, 1013
                  addi         a1, s0, 1311
456:              c.li         s9, 22
                  addw         s9, a7, s2
                  sllw         a4, a1, s11
                  csrrwi       a3, 0x340, 3
                  remuw        a6, s1, s2
                  csrrwi       s4, 0x340, 19
                  addw         ra, t6, s4
                  srai         s5, a6, 20
                  remw         a6, s5, s1
465:              sltiu        zero, a7, -1739
                  addw         t2, s9, t6
                  divu         t1, t0, gp
                  c.bnez       a5, 472f
                  slli         a6, s10, 58
                  div          ra, gp, a5
                  c.srai       s1, 2
472:              c.srai       s0, 4
                  c.srai       a3, 20
                  srlw         t2, t3, t3
                  c.beqz       a2, 494f
                  mul          a5, sp, a5
                  csrrs        s8, 0x340, t2
                  c.and        a0, a3
                  c.mv         a5, s10
                  remuw        ra, t2, a1
                  csrrw        a2, 0x340, a7
                  addi         t3, sp, 1516
                  divu         a6, s3, s8
                  slti         zero, a2, 1587
                  addi         s3, zero, 5 #init loop 1 counter
                  and          t4, a6, t1
                  csrrc        gp, 0x340, tp
                  csrrsi       a2, 0x340, 15
                  csrrsi       s8, 0x340, 5
                  addi         a0, zero, 13 #init loop 1 limit
                  andi         t0, tp, -741
                  divw         ra, s6, t0
main_125_1_t:     mulh         t3, a1, t0
                  srl          s2, t3, t0
                  addi         s3, s3, 6 #update loop 1 counter
                  addiw        a6, t2, -558
                  addi         a1, zero, 6 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  mulhu        a2, a4, s3
                  rem          a5, s10, s1
main_125_0_t:     add          t4, s0, a0
                  addi         a1, a1, -6 #update loop 0 counter
                  xor          s5, a3, a3
                  sraw         t4, t3, s4
                  c.beqz       a1, main_125_0_t #branch for loop 0
                  slli         s2, a5, 4
                  lui          s2, 57319
                  fence
                  andi         gp, a0, -1140
                  mulh         s10, t3, a4
                  c.ebreak;c.nop;
                  srli         gp, t3, 29
                  mulw         s0, s9, s11
                  srl          t5, t3, sp
                  bltu         s3, a0, main_125_1_t #branch for loop 1
                  srlw         gp, a7, t5
                  slti         t1, a3, 1300
                  mul          a6, s6, a4
                  c.ebreak;c.nop;
                  c.srai       a0, 24
                  remu         a3, ra, t0
                  la           t3, region_0+1541 #start load_store_instr_stream_0
                  la           s10, region_1+1134 #start load_store_instr_stream_1
                  lbu          s3, -10(t3)
                  lbu          s0, -223(s10)
                  lbu          t1, 6(t3)
                  sb           s3, -212(s10)
                  sb           t1, -253(s10)
                  sh           s2, -140(s10)
                  lbu          a7, 91(s10)
                  lh           a1, 252(s10)
                  ld           t4, -54(s10)
                  lb           a5, 11(t3)
                  sb           a3, -217(s10)
                  lb           a6, 4(t3)
                  lbu          t4, 129(s10) #end load_store_instr_stream_1
                  lbu          a6, -4(t3) #end load_store_instr_stream_0
                  slt          a0, sp, s9
                  fence.i
                  c.addi16sp   sp, -16
                  c.sub        a1, s0
494:              divuw        s2, a7, t2
                  addiw        t5, a5, -187
                  c.bnez       a2, 499f
                  c.addiw      a1, 7
                  mulhsu       s5, s11, t4
499:              divuw        t5, s6, a4
                  add          a4, s3, s5
                  c.xor        a2, a0
                  add          a3, s1, s2
                  slliw        t3, a5, 11
                  sltiu        s5, a3, -497
                  c.add        a1, a0
                  nop
                  nop
                  rem          t3, a1, a7
                  add          s2, a7, gp
                  fence
                  c.srli       a0, 24
                  sll          s8, ra, s9
                  slt          a3, a7, t1
                  mul          zero, t0, a2
                  remu         a6, s5, a3
                  c.addiw      s4, 23
                  andi         a3, s10, -1882
                  c.addi16sp   sp, -16
                  c.addi       a7, -1
                  srli         zero, a5, 17
                  subw         gp, zero, a6
                  srai         s10, t4, 54
                  csrrw        a5, 0x340, s7
                  divuw        t4, s2, tp
                  blt          a2, s0, 543f
                  fence
                  srli         ra, s8, 32
                  divuw        t2, t2, a5
                  divw         s1, a3, t4
                  mulhu        t5, s6, s9
                  divw         t2, tp, t3
                  mulhsu       s8, a5, t2
                  csrrs        s9, 0x340, t2
                  sllw         zero, s9, a1
                  beq          sp, s1, 555f
                  srlw         s7, t0, s7
                  slli         s9, s9, 13
                  c.slli       s9, 5
                  csrrci       sp, 0x340, 27
                  csrrs        gp, 0x340, a3
                  addw         s6, a6, t0
                  csrrc        t3, 0x340, gp
543:              csrrsi       t4, 0x340, 14
                  bge          s9, a5, 557f
main_48:          jal          gp, 14f
0:                jal          ra, 21f
1:                c.j          17f
2:                c.j          18f
3:                jal          ra, 1b
4:                c.j          12f
5:                jal          t0, 10f
6:                jal          t5, 20f
7:                jal          t1, 19f
8:                c.j          13f
9:                jal          t1, 0b
10:               jal          t1, 11f
11:               c.j          2b
12:               c.j          5b
13:               c.j          9b
14:               c.j          7b
15:               c.j          22f
16:               c.j          4b
17:               c.j          16b
18:               jal          ra, 6b
19:               jal          ra, 8b
20:               jal          t1, 15b
21:               jal          ra, 3b
22:               c.srai       s1, 1
                  c.srli       a3, 13
                  remu         a1, s5, t0
                  ori          s1, s3, 1181
                  c.addi16sp   sp, -16
                  c.mv         t1, a5
                  c.addi16sp   sp, 192
                  fence
                  ori          a3, s8, -1330
                  csrrs        s2, 0x340, a7
                  csrrw        s10, 0x340, a7
555:              c.srai       a3, 19
                  and          t1, a3, s7
557:              c.subw       s0, a1
                  div          a1, a3, s6
                  csrrs        sp, 0x340, t6
                  c.and        s1, a1
                  sll          s3, tp, s3
                  csrrci       t2, 0x340, 0
                  xor          a7, s6, s11
                  c.addi4spn   s1, sp, 64
                  c.ebreak;c.nop;
                  mulh         t4, a2, s9
                  c.nop
                  mulw         t4, s1, t5
                  beq          gp, s11, 583f
                  blt          s3, tp, 588f
                  slti         a7, s6, 121
                  sra          a6, a4, ra
                  bne          t1, t6, 590f
                  mulhu        t4, tp, s9
                  c.add        s10, t3
                  csrrsi       s2, 0x340, 8
                  xor          t5, s10, a0
                  mulhsu       t5, s11, a2
                  nop
                  rem          a6, s0, a0
                  srai         s4, s4, 51
                  c.slli       s3, 29
583:              sltiu        gp, s1, -456
                  c.and        s0, a0
                  c.nop
                  divw         t1, s1, t5
                  c.subw       a3, a2
588:              ori          a5, s7, 440
                  addiw        a3, ra, 809
590:              c.addiw      t1, 15
                  c.xor        a2, a2
                  auipc        s4, 187412
                  slt          a4, sp, t5
                  bge          t1, sp, 596f
                  remuw        t1, a1, s2
596:              c.sub        s1, a1
                  lui          a5, 426742
                  addw         s9, a7, s1
                  nop
                  bltu         t0, a4, 618f
                  csrrs        a6, 0x340, zero
                  slliw        t0, t1, 8
                  c.addiw      s1, -1
                  mulhsu       a6, ra, s11
                  csrrw        s9, 0x340, a0
                  c.or         a4, a3
                  c.addi       a6, -1
                  slliw        a6, s11, 6
                  .4byte 0x00100073 # ebreak
                  csrrw        sp, 0x340, ra
                  sra          t4, s9, a1
                  c.li         s1, 2
                  sltu         a2, s2, a0
                  auipc        a1, 692805
                  csrrc        s7, 0x340, s9
                  srliw        a6, t4, 2
                  slti         s7, t4, -846
618:              c.addi       a4, 23
                  beq          t0, a2, 632f
                  .4byte 0x00100073 # ebreak
                  srl          s2, tp, t1
                  c.beqz       s0, 638f
                  c.subw       s0, a5
                  addiw        s9, a5, -1539
                  divw         a4, a4, t5
                  div          a4, s8, t0
                  c.or         a3, a2
                  c.sub        s1, a5
                  slt          t1, s2, s9
                  c.sub        a2, a3
                  c.xor        a2, a1
632:              csrrci       a5, 0x340, 26
                  mul          t1, s0, s1
                  remu         t4, t6, t0
                  sub          sp, t5, a7
                  slti         s9, t5, 1921
                  and          t2, a0, s1
638:              srlw         ra, s1, a3
                  c.mv         s6, ra
                  beq          a4, t0, 643f
                  sra          t0, a2, sp
                  c.lui        gp, 9
643:              sltu         zero, t3, gp
                  or           s10, a4, a5
                  addiw        a7, sp, 219
                  remw         a0, s0, s4
                  divu         a4, gp, a1
                  srlw         t1, a5, s9
                  div          a3, t1, a6
                  xor          a7, s2, t6
                  andi         s0, t0, 378
                  srl          a2, s7, t6
                  c.addw       a5, a1
                  slt          t2, t0, t5
                  bge          a1, s11, 663f
                  c.sub        a4, a3
                  sra          t4, a2, a3
                  remw         s0, t2, s9
                  c.xor        s0, a4
                  c.andi       a3, -1
                  csrrwi       a0, 0x340, 25
                  csrrs        s1, 0x340, s4
663:              xor          a0, a1, s6
                  mulhu        sp, t1, ra
                  divu         a2, s4, s7
                  divuw        s5, s4, t0
                  csrrw        t1, 0x340, a7
                  sltiu        a4, a1, 1444
                  srlw         s1, s5, t6
                  sra          a3, a4, s5
                  div          s2, s10, a4
                  remw         a7, s3, s0
                  csrrc        s7, 0x340, s6
                  csrrs        a6, 0x340, tp
                  c.nop
                  srlw         s0, a2, s10
                  slti         a4, s7, 1421
                  divw         ra, gp, s10
                  csrrwi       ra, 0x340, 31
                  add          zero, t4, ra
                  sraiw        gp, s0, 9
                  csrrw        s3, 0x340, zero
                  c.addi4spn   a5, sp, 816
                  srli         s7, a2, 25
                  c.or         a4, a4
                  beq          t0, sp, 702f
                  c.andi       a4, -1
                  sltiu        t5, a7, -923
                  mul          a3, s2, zero
                  c.slli       s4, 18
                  srli         a6, t3, 5
                  divuw        a6, s7, zero
                  c.li         sp, 11
                  c.addi16sp   sp, -16
                  c.andi       s0, 5
                  srliw        t4, s5, 14
                  srl          a4, a0, t5
                  lui          t1, 188233
                  sltiu        s7, t4, -142
                  c.sub        a0, a4
                  csrrsi       t4, 0x340, 0
702:              c.srai       a1, 16
                  sllw         t1, t1, a2
                  slti         a4, sp, -924
                  srl          ra, s10, t3
                  c.add        t1, s6
                  bltu         a1, t5, 727f
                  rem          gp, a0, t2
                  xor          a2, s1, s9
                  c.addw       a3, a0
                  fence
                  srli         a1, tp, 0
                  c.sub        a3, a3
                  beq          s4, s0, 731f
                  mulhsu       zero, t3, a7
                  c.li         sp, 0
                  c.bnez       a3, 733f
                  c.nop
                  div          a5, t1, s9
                  c.or         a3, a4
                  divu         t5, a1, t4
                  mulhu        a3, s5, a4
                  c.or         s1, s0
                  blt          a3, a0, 743f
                  c.li         a4, 27
                  c.lui        a4, 10
727:              sra          t0, a1, s7
                  blt          t1, s6, 748f
                  slti         a4, a3, 580
                  c.srai       a2, 21
731:              sllw         a0, s8, zero
                  divuw        s1, s4, ra
733:              c.addi16sp   sp, -16
                  and          s6, sp, s9
                  c.sub        a0, a1
                  mulh         a0, s3, a3
                  c.mv         a5, ra
                  c.bnez       a4, 742f
                  fence
                  c.addiw      t5, 15
                  c.srai       s0, 18
742:              remuw        s0, ra, a3
743:              slti         t5, gp, -1951
                  bltu         a0, s3, 749f
                  divw         zero, t4, tp
                  c.nop
                  div          sp, a0, sp
748:              csrrw        s10, 0x340, a4
749:              sra          s0, s1, a2
                  sllw         t2, s5, s7
                  mulw         s0, s0, t4
                  c.subw       a0, a3
                  srli         s9, s7, 23
                  c.nop
                  divuw        t2, s2, t0
                  mulhu        a3, ra, a4
                  lui          s6, 549259
                  sraw         a7, s5, a7
                  c.addiw      a3, -1
                  lui          s4, 693353
                  divuw        a6, ra, sp
                  remuw        t1, s4, t1
                  csrrwi       sp, 0x340, 20
                  mulw         t3, a5, a4
                  c.mv         s0, t2
                  bge          a5, a3, 771f
                  .4byte 0x00100073 # ebreak
                  beq          tp, s4, 778f
                  sraw         a4, t5, s3
                  slliw        t5, sp, 16
771:              c.sub        a0, a5
                  ori          t4, s4, -1664
                  srli         s4, s2, 57
                  bne          t3, t5, 778f
                  .4byte 0x00100073 # ebreak
                  bne          a5, a5, 792f
                  c.ebreak;c.nop;
778:              c.addi16sp   sp, -16
                  c.srli       a1, 25
                  csrrwi       s10, 0x340, 28
                  add          a6, s10, a3
                  c.addi16sp   sp, 272
                  sltiu        a6, a1, -76
                  mulhu        t0, t3, a5
                  c.srli       a1, 17
                  divu         t4, a1, s7
                  c.addi       a7, 1
                  c.sub        a1, s1
                  slli         gp, t6, 34
                  fence.i
                  lui          s0, 2541
792:              c.xor        a1, s0
                  addw         gp, t1, a7
                  sll          t4, s8, s10
                  srli         t0, a0, 40
                  sraiw        gp, s4, 20
                  add          zero, s3, s3
                  xori         s5, zero, 1587
                  subw         s9, s0, s0
                  c.add        a4, t0
                  csrrci       a5, 0x340, 0
                  sllw         s9, s8, t0
                  c.sub        s0, a2
                  c.nop
                  sra          t4, t5, zero
                  sllw         t4, s2, gp
                  blt          tp, a6, 821f
                  csrrwi       a7, 0x340, 15
                  c.addi       a6, 19
                  c.srli       s0, 1
                  lui          s7, 911595
                  divu         ra, s0, a0
                  c.and        a4, s0
                  mulw         t1, s10, t6
                  sll          a7, ra, a3
                  sltiu        a7, s0, 125
                  c.srli       s1, 3
                  c.addw       a1, a4
                  blt          tp, s5, 839f
                  xor          s10, tp, a7
821:              c.and        a3, s0
                  slti         s3, t2, 1829
                  lui          s4, 375928
                  bltu         a2, zero, 832f
                  subw         s2, s9, t0
                  sll          t5, s1, s9
                  srai         s4, s7, 61
                  andi         a5, ra, 1032
                  c.bnez       a5, 839f
                  divu         a3, a2, sp
                  c.srai       a1, 28
832:              mulh         s9, s4, gp
                  sltu         s10, s8, s6
                  mulw         s1, a5, t4
                  c.beqz       a2, 848f
                  beq          tp, s8, 855f
                  or           t1, s5, s7
                  slliw        s2, sp, 4
839:              sltu         a1, s3, a0
                  c.add        a0, t4
                  csrrwi       a7, 0x340, 21
                  lui          s2, 967985
                  addiw        t3, t2, 1465
                  sltu         zero, tp, gp
                  sra          s8, a3, ra
                  divw         t3, a2, a6
                  c.srai       a5, 29
848:              c.srai       a0, 20
                  sltu         s1, t1, a7
                  xori         t3, t5, 1480
                  sub          t2, t3, a7
                  c.srli       a1, 28
                  csrrwi       t4, 0x340, 17
                  c.ebreak;c.nop;
855:              c.mv         t2, a7
                  sub          s5, t1, s7
                  remw         a4, a1, a1
                  c.srli       s1, 24
                  c.lui        a6, 6
                  remu         s9, s11, a6
                  sllw         sp, s0, s3
                  c.or         a2, s1
                  bltu         s6, a6, 865f
                  or           s7, s1, s5
865:              c.bnez       a3, 870f
                  bltu         t3, a3, 869f
                  c.subw       s0, s0
                  sub          t0, sp, s1
869:              xor          t2, t0, s1
870:              rem          s4, a3, a0
                  andi         a0, ra, 1595
                  remu         t0, a5, s2
                  c.addi16sp   sp, 240
                  xori         s6, a2, 1859
                  c.andi       a4, -1
                  remw         t3, a5, t3
                  csrrc        s9, 0x340, s8
                  bgeu         s6, s10, 892f
                  c.mv         t0, s9
                  sra          s2, s4, gp
                  c.subw       s1, a5
                  remuw        a1, sp, s11
                  srliw        s4, a4, 5
                  csrrw        ra, 0x340, ra
                  blt          t2, s5, 905f
                  addi         ra, s11, -1338
                  remu         a6, ra, s3
                  slliw        t0, s1, 22
                  xor          t5, a3, t1
                  c.nop
                  srl          s6, a3, s9
892:              bne          a1, s5, 909f
                  addw         t0, s11, a4
                  c.add        s6, a2
                  sraiw        a4, tp, 4
                  slti         s0, a3, -1692
                  divuw        t5, t0, a7
                  bge          s2, s8, 916f
                  c.sub        s0, a2
                  srli         a6, t1, 12
                  srli         s5, s6, 51
                  .4byte 0x00100073 # ebreak
                  addi         t1, gp, -886
                  mul          zero, a5, ra
905:              c.add        s10, s6
                  srai         t3, t0, 24
                  sra          s10, s3, a3
                  csrrc        sp, 0x340, zero
909:              sub          s1, s0, t3
                  xori         a2, a4, 1530
                  slliw        t1, a2, 9
                  divuw        s10, t0, s1
                  c.ebreak;c.nop;
                  beq          t3, t4, 922f
                  div          s5, s1, zero
916:              srlw         s7, ra, s2
                  lui          t2, 914082
                  slti         a3, s10, 313
                  csrrci       a2, 0x340, 0
                  and          sp, t4, s9
                  srai         t5, s9, 53
922:              or           sp, gp, s8
                  .4byte 0x00100073 # ebreak
                  blt          a6, zero, 931f
                  c.li         t0, -1
                  add          s5, s11, s0
                  c.srli       a0, 14
                  divuw        s0, s9, a3
                  mulw         s6, a2, t5
                  fence
931:              bge          zero, ra, 948f
                  or           s2, s9, a1
                  srai         s10, t3, 18
                  lui          a6, 271668
                  auipc        s3, 837385
                  c.addi16sp   sp, -16
                  c.addi       s7, -1
                  c.and        s0, a1
                  divuw        s9, gp, a1
                  sllw         s7, s11, a6
                  slliw        s6, s3, 9
                  ori          sp, s8, 1039
                  subw         s9, a3, a4
                  sltiu        a3, a5, -289
                  c.or         a2, a4
                  blt          s4, s8, 959f
                  csrrci       gp, 0x340, 7
948:              ori          s8, a5, -863
                  add          a5, t1, s8
                  add          a5, t3, a7
                  mulh         s6, tp, s1
                  add          t5, a3, tp
                  rem          sp, a0, a0
                  c.mv         sp, sp
                  c.ebreak;c.nop;
                  blt          t4, a2, 959f
                  c.addw       a5, a2
                  c.li         t4, -1
959:              sra          s0, sp, s4
                  or           s4, t5, a4
                  c.li         ra, 7
                  slti         a5, t6, 1562
                  bne          s8, s9, 979f
                  slt          a3, tp, a1
                  c.slli       s9, 7
                  sltiu        s7, a7, -1296
                  slti         s3, a3, 476
                  sraw         t3, a1, t3
                  bge          s0, a2, 982f
                  fence.i
                  addiw        s4, s10, 280
                  srl          s1, s9, ra
                  ori          s3, t0, 1874
                  srli         ra, s5, 43
                  nop
                  c.addi16sp   sp, 352
                  auipc        s10, 646525
                  c.srai       a2, 24
979:              srliw        t4, s3, 23
                  xor          t0, a2, s10
                  srai         ra, a3, 35
982:              srl          s6, s4, s4
                  auipc        s2, 313849
                  addw         zero, t4, s7
                  srl          s9, s0, a0
                  fence.i
                  c.addi16sp   sp, 336
                  c.and        a4, a0
                  c.addiw      s5, -1
                  c.ebreak;c.nop;
                  mulh         t5, a6, ra
                  csrrsi       a1, 0x340, 17
                  divuw        ra, t2, sp
                  xor          t4, a2, gp
                  c.xor        a0, a0
                  c.nop
                  sltiu        s9, sp, -374
                  sraiw        s5, a1, 26
                  sll          t1, a1, s10
                  csrrsi       t2, 0x340, 0
                  mulh         a6, s3, s6
                  srai         a3, zero, 0
                  sub          t5, t3, gp
                  subw         s10, a4, a2
                  mul          sp, s0, s7
                  c.andi       a2, 14
                  slli         s10, a1, 25
                  c.andi       a0, 0
                  csrrwi       s1, 0x340, 20
                  c.addi16sp   sp, -16
                  srli         a7, s10, 32
                  subw         a2, gp, t5
                  div          gp, t1, t5
                  sraw         t1, s4, s7
                  mulw         s5, ra, s1
                  srli         a6, gp, 62
                  sll          a3, s10, a2
                  sraw         s10, s10, ra
                  mulhsu       a4, t1, s11
                  c.xor        a0, a5
                  or           t2, s8, s2
                  sra          a6, a5, t6
                  c.addw       a5, a1
                  xori         s8, a5, 1884
                  lui          a3, 893893
                  slli         a2, s9, 28
                  srai         t3, a7, 54
                  slt          a3, a3, a6
                  remw         t4, t2, t3
                  addw         t0, tp, s2
                  c.addi       a2, 25
                  or           a6, t4, t5
                  srl          a3, tp, a6
                  lui          a3, 194354
                  sra          s7, s5, a3
                  sra          gp, a5, a7
                  bltu         s10, s7, 1055f
                  c.or         a0, a4
                  c.addi16sp   sp, -16
                  mulh         a3, s1, ra
                  sll          a0, s7, s11
                  c.nop
                  srliw        s1, t0, 2
                  addw         t0, t3, s8
                  addiw        s5, gp, 1613
                  csrrw        s5, 0x340, a3
                  andi         a5, a4, 1368
                  c.bnez       a0, 1066f
                  addi         s5, zero, -2
                  srli         s5, t1, 14
                  csrrw        s6, 0x340, t4
                  slti         t3, t4, -104
                  csrrci       zero, 0x340, 0
                  xor          a3, zero, t3
1055:             slli         t3, t4, 11
                  csrrci       s3, 0x340, 0
                  srli         ra, a3, 50
                  bgeu         t0, t0, 1078f
                  sraiw        t0, a2, 23
                  c.ebreak;c.nop;
                  sltiu        s7, t5, 1591
                  slliw        t1, s5, 24
                  sltiu        s9, a5, 502
                  srliw        s8, s1, 6
                  c.addi       t3, -1
1066:             mulhu        t3, a4, t6
                  csrrwi       sp, 0x340, 21
                  subw         a3, a2, a2
                  slti         s8, t0, 958
                  mulh         sp, s2, a3
                  c.xor        a0, a4
                  lui          s10, 758211
                  remw         s3, s5, s7
                  srlw         ra, a5, a2
                  fence.i
                  csrrs        s3, 0x340, t0
                  slliw        s6, ra, 10
1078:             c.ebreak;c.nop;
                  remw         s9, t1, s10
                  csrrw        s7, 0x340, t3
                  csrrwi       a2, 0x340, 14
                  c.srli       a5, 18
                  c.and        a1, a2
                  ori          s5, sp, -1041
                  csrrci       s7, 0x340, 11
                  sraiw        a2, sp, 0
                  c.addi16sp   sp, -16
                  srli         gp, s3, 14
                  sub          ra, gp, a6
                  srl          a6, s11, t1
                  mulhsu       t4, s5, a1
                  slti         a1, gp, -1020
                  divuw        gp, s10, s11
                  c.nop
                  c.srai       a2, 1
                  srliw        s2, a0, 2
                  beq          a6, a7, 1114f
                  mulh         t1, s4, a3
                  slli         s6, t5, 41
                  auipc        t5, 335575
                  srai         a2, a5, 41
                  addw         a3, t2, a5
                  sllw         t2, t0, s11
                  srl          s10, s11, a4
                  c.mv         a7, a4
                  remu         a6, tp, a2
                  c.addi16sp   sp, 128
                  sllw         gp, tp, s1
                  subw         s0, s8, t0
                  mulw         t3, ra, sp
                  c.beqz       a2, 1127f
                  remw         zero, t1, s8
                  remuw        s8, s5, t0
1114:             c.add        s7, s11
                  addi         a4, t0, -2008
                  srl          s2, s3, a3
                  c.subw       a2, a3
                  fence
                  bltu         a3, s9, 1123f
                  xori         a4, sp, 1211
                  sllw         s9, a0, s1
                  c.or         a3, a5
1123:             fence
                  add          t0, zero, a6
                  bltu         a6, t4, 1144f
                  c.beqz       a1, 1131f
1127:             subw         s1, s3, a6
                  beq          s6, s7, 1144f
                  srlw         s8, s7, s4
                  csrrsi       s0, 0x340, 8
1131:             sraiw        a6, t4, 3
                  remu         zero, gp, t1
                  mulhsu       zero, s10, s11
                  divu         s6, s3, tp
                  add          t0, a5, s7
                  sraiw        s3, a2, 17
                  c.ebreak;c.nop;
                  divw         s7, sp, a2
                  sltu         a4, a0, s1
                  sll          s4, a3, s11
                  c.subw       s1, a3
                  mulhsu       s4, zero, t3
                  csrrw        a5, 0x340, s0
1144:             bge          ra, s10, 1163f
                  sll          t0, a1, t3
                  sraw         a2, t1, sp
                  sltiu        a6, zero, -647
                  fence.i
                  c.lui        a1, 21
                  sllw         s0, a4, zero
                  c.li         t4, -1
                  div          a5, a5, a1
                  csrrsi       s0, 0x340, 20
                  c.andi       a5, -1
                  bltu         s8, s4, 1165f
                  andi         s4, t3, 1362
                  csrrci       s4, 0x340, 0
                  c.or         a5, a1
                  add          s9, s6, tp
                  remu         t2, t2, sp
                  csrrwi       a4, 0x340, 8
                  csrrwi       a6, 0x340, 3
1163:             div          s3, a7, s10
                  sra          a0, a5, sp
1165:             c.addiw      s10, -1
                  csrrsi       s4, 0x340, 0
                  divuw        s7, s3, ra
                  csrrci       t1, 0x340, 13
                  ori          s5, s7, -269
                  csrrs        s2, 0x340, a6
                  c.srai       a5, 13
                  auipc        s6, 311067
                  sltiu        zero, s1, 1259
                  csrrci       a5, 0x340, 5
                  c.addi16sp   sp, 160
                  slli         ra, a4, 22
                  srl          zero, a3, sp
                  c.bnez       a2, 1198f
                  c.addw       a4, s0
                  mul          s5, s0, ra
                  add          s6, a7, s4
                  sltiu        s9, s3, 2040
                  divu         zero, t5, sp
                  beq          s9, s0, 1200f
                  nop
                  fence
                  c.ebreak;c.nop;
                  c.addw       a4, a4
                  c.srai       s0, 17
                  sra          s6, s4, a4
                  csrrci       ra, 0x340, 7
                  c.ebreak;c.nop;
                  lui          s1, 797699
                  c.sub        a4, s1
                  c.nop
                  c.andi       a5, -1
                  nop
1198:             c.addi16sp   sp, -16
                  srai         t4, ra, 9
1200:             c.andi       a1, -1
                  remu         a5, s6, s0
                  c.add        s7, t4
                  bge          tp, s9, 1221f
                  xor          s2, a2, a6
                  and          a3, s6, a2
                  c.and        s1, a3
                  c.slli       gp, 20
                  rem          sp, sp, t3
                  beq          ra, t0, 1229f
                  auipc        s2, 421965
                  c.and        a0, a5
                  beq          s7, t0, 1220f
                  bne          ra, tp, 1226f
                  nop
                  slliw        t2, a5, 19
                  sub          s8, a4, s7
                  c.sub        a0, a2
                  c.mv         t0, s9
                  fence.i
1220:             sllw         sp, zero, s5
1221:             slli         a6, sp, 42
                  divw         s6, s7, s7
                  blt          sp, t2, 1227f
                  c.addi4spn   s1, sp, 784
                  c.addi4spn   a4, sp, 880
1226:             mulhu        t3, a7, t6
1227:             srli         s0, a4, 19
                  mulhu        t2, sp, t1
1229:             sllw         gp, s11, s2
                  mulh         a2, s6, s1
                  addi         s2, s3, 402
                  sll          s3, a5, s6
                  slti         t2, s0, 1385
                  sra          s4, s2, a1
                  divu         s4, s10, t3
                  c.nop
                  mulh         sp, s0, a0
                  slli         ra, a1, 8
                  csrrsi       a6, 0x340, 0
                  c.xor        s0, a3
                  add          a2, s2, a0
                  fence
                  srliw        s7, t6, 5
                  c.andi       a5, 20
                  c.addiw      s3, -1
                  srlw         t5, s11, a6
                  slt          a3, a6, gp
                  bge          s10, s10, 1255f
                  slli         a4, s3, 33
                  and          s9, s9, a2
                  .4byte 0x00100073 # ebreak
                  c.beqz       a4, 1271f
                  divw         a4, a0, t3
                  mulw         a2, t1, a7
1255:             c.and        s1, a5
                  sll          t0, sp, zero
                  lui          s2, 362421
                  fence.i
                  c.nop
                  div          t1, s3, t1
                  c.srli       a4, 7
                  ori          a2, tp, -492
                  addw         a7, t2, t6
                  c.addiw      gp, 19
                  csrrw        s7, 0x340, s3
                  c.addw       a0, a1
                  bne          a6, a3, 1275f
                  addi         s4, tp, -1977
                  fence.i
                  c.mv         t3, a5
1271:             slliw        s8, a1, 10
                  csrrw        t3, 0x340, s11
                  addw         a3, a6, zero
                  c.andi       a3, 16
1275:             addw         t5, t5, t4
                  c.add        s8, a2
                  c.addiw      a4, 9
                  c.nop
                  mulhu        s7, a5, a2
                  sub          a3, a6, s11
                  divu         a3, s2, s11
                  andi         s7, tp, -2000
                  c.or         s0, a0
                  c.add        t1, a5
                  c.mv         a1, tp
                  c.addiw      t0, -1
                  mul          t0, sp, zero
                  slti         s2, s11, 1077
                  sraiw        t4, s8, 21
                  divuw        s9, s7, t6
                  c.slli       a1, 8
                  csrrci       sp, 0x340, 0
                  sraw         s2, a7, s6
                  blt          a1, s4, 1310f
                  c.bnez       a1, 1300f
                  mulhsu       a5, a7, a5
                  bge          s3, s10, 1311f
                  slt          s4, s1, t3
                  c.srli       a4, 12
1300:             c.ebreak;c.nop;
                  bge          s5, sp, 1304f
                  and          s0, t1, ra
                  divuw        t5, s6, a1
1304:             xori         s0, tp, -177
                  xor          a2, t4, zero
                  blt          s6, zero, 1319f
                  divuw        a3, s0, t0
                  c.nop
                  c.addi4spn   a4, sp, 784
1310:             sltu         s7, s2, s9
1311:             c.addiw      s6, 1
                  c.srli       a0, 12
                  c.bnez       a0, 1333f
                  remw         s7, a0, s6
                  ori          s10, s0, 641
                  csrrsi       s0, 0x340, 31
                  ori          s4, a0, -1322
                  c.add        s8, a6
1319:             nop
                  addi         s0, t0, -917
                  c.beqz       a0, 1339f
                  mulh         a4, a6, s5
                  sub          a2, s9, a5
                  c.nop
                  c.addiw      s3, -1
                  and          a7, s7, a1
                  xori         t0, zero, -599
                  c.li         a3, -1
                  sraiw        ra, t4, 17
                  mul          sp, a4, s8
                  andi         t3, ra, 1844
                  divuw        a5, sp, s1
1333:             c.addiw      a7, -1
                  xor          a0, a4, s5
                  fence.i
                  c.addi4spn   s0, sp, 736
                  rem          ra, a6, a7
                  c.subw       a2, a1
1339:             slli         s3, s5, 21
                  c.lui        s10, 5
                  csrrci       a6, 0x340, 0
                  bgeu         a6, s7, 1344f
                  sllw         t2, a5, t4
1344:             fence
                  sllw         gp, s8, s5
                  slti         s10, s10, -899
                  csrrs        t0, 0x340, t1
                  c.addi4spn   a5, sp, 416
                  bne          s5, sp, 1352f
                  c.addiw      t0, 12
                  bge          s6, s3, 1369f
1352:             fence
                  sraw         a0, t3, a6
                  c.andi       s1, 2
                  csrrc        s3, 0x340, a4
                  subw         s0, a0, s5
                  c.nop
                  c.lui        t5, 2
                  csrrc        s3, 0x340, s3
                  c.andi       a3, 21
                  mul          a3, t3, a3
                  slli         s8, sp, 45
                  srliw        s3, t2, 19
                  fence
                  mul          t3, a3, gp
                  c.bnez       a5, 1370f
                  c.lui        a1, 6
                  sll          a4, s10, a5
1369:             mulhsu       a0, t3, s10
1370:             c.beqz       a0, 1387f
                  addw         a7, t5, t5
                  c.and        a1, a1
                  c.subw       a1, a2
                  or           s7, s5, s4
                  c.srli       s1, 7
                  bge          t0, t1, 1389f
                  csrrsi       a0, 0x340, 15
                  slliw        s0, s11, 26
                  divu         s9, t3, s7
                  c.xor        a3, s1
                  c.srli       a4, 22
                  c.subw       s0, a4
                  bge          t0, a6, 1388f
                  xori         t0, t4, -941
                  addw         a7, s11, t4
                  subw         t3, t5, tp
1387:             bge          tp, a0, 1401f
1388:             c.srai       s0, 8
1389:             srliw        t5, s4, 17
                  c.addiw      s2, 14
                  csrrc        s6, 0x340, s0
                  rem          zero, s7, tp
                  c.srli       a4, 30
                  c.add        t1, sp
                  csrrs        s9, 0x340, gp
                  srli         s0, t5, 59
                  sllw         a5, t1, s7
                  slt          t1, t0, s1
                  c.addw       a0, a1
                  remu         t4, s1, a5
1401:             c.subw       s1, a0
                  sllw         a1, t1, a7
                  c.addi       a6, 11
                  and          s8, tp, s11
                  ori          s8, a3, 860
                  c.subw       a1, a3
                  rem          s7, s6, t2
                  lui          s8, 26677
                  c.add        a7, gp
                  and          t0, a6, a6
                  c.xor        s1, a4
                  c.sub        a0, a3
                  c.slli       s2, 12
                  ori          t4, t1, -1202
                  c.addi4spn   s0, sp, 336
                  and          s8, ra, t0
                  andi         s6, a7, -1904
                  sraiw        s7, t3, 0
                  c.addiw      a2, -1
                  csrrci       ra, 0x340, 0
                  ori          t2, zero, 1841
                  xori         a2, a3, -1724
                  mulw         s4, t0, t6
                  csrrsi       a6, 0x340, 21
                  sltu         t2, t5, a3
                  slti         a5, sp, 549
                  csrrc        s3, 0x340, tp
                  c.add        s10, s8
                  fence.i
                  addiw        t4, a7, -1466
                  c.ebreak;c.nop;
                  slli         ra, t0, 59
                  lui          a6, 1027030
                  slliw        s4, s11, 21
                  xor          s9, a2, s8
                  sltu         zero, s11, tp
                  c.add        s3, a2
                  mulw         a2, tp, gp
                  c.srli       a1, 13
                  remu         t2, s0, t0
                  c.nop
                  c.li         a6, 19
                  csrrci       s5, 0x340, 0
                  slti         ra, t5, 2003
                  bgeu         t3, s1, 1462f
                  nop
                  sltiu        s4, s7, 67
                  and          s0, a2, s6
                  slti         t1, t1, 1724
                  beq          s9, s1, 1467f
                  c.andi       a1, -1
                  csrrc        a1, 0x340, s5
                  andi         s0, a1, -1359
                  srlw         zero, s9, a4
                  c.xor        a3, a2
                  subw         s10, gp, a0
                  bgeu         sp, tp, 1462f
                  bne          a0, a5, 1477f
                  div          ra, t3, t0
                  slti         a3, zero, 767
                  nop
1462:             c.addi       a2, 13
                  c.ebreak;c.nop;
                  mul          t2, zero, s2
                  and          s0, t0, a0
                  srl          s8, s3, s2
1467:             bge          a0, s11, 1480f
                  bltu         t1, s10, 1482f
                  c.and        s1, a5
                  mulw         a5, t6, t2
                  csrrc        t0, 0x340, s9
                  sltiu        a0, t6, 1737
                  slliw        s4, t0, 11
                  c.mv         a0, s10
                  slliw        gp, ra, 3
                  divuw        a2, s7, a1
1477:             mulw         s2, s8, s5
                  csrrwi       s1, 0x340, 22
                  and          gp, a0, t4
1480:             c.beqz       a5, 1498f
                  srli         s5, t2, 48
1482:             c.sub        a0, s0
                  sraw         s4, s10, ra
                  csrrci       t0, 0x340, 31
                  slli         s4, a3, 31
                  srai         a3, zero, 22
                  slt          a7, tp, t4
                  or           s8, s7, t0
                  divw         s10, s0, ra
                  c.or         a0, a1
                  remuw        a1, t3, s11
                  c.sub        a4, s1
                  slti         s9, sp, -1123
                  .4byte 0x00100073 # ebreak
                  c.and        s1, a0
                  c.addi       a7, 25
                  remw         s2, s0, ra
1498:             c.addw       a2, s0
                  xor          t2, a0, a0
                  srli         t2, a5, 61
                  slti         ra, s10, 504
                  fence.i
                  csrrwi       s6, 0x340, 0
                  c.bnez       s0, 1520f
                  add          s4, a5, s9
                  csrrs        sp, 0x340, a7
                  sll          s4, t6, s11
                  slt          s2, s5, gp
                  nop
                  auipc        a7, 45491
                  c.lui        a4, 24
                  c.addi       t2, 17
                  c.srli       s0, 31
                  blt          tp, s4, 1532f
                  nop
                  mul          t2, t2, s2
                  sra          t0, a1, a0
                  slli         s1, t5, 38
                  bltu         a0, s10, 1523f
1520:             slt          s1, t2, a1
                  c.xor        a5, a4
                  .4byte 0x00100073 # ebreak
1523:             srlw         s0, a7, a0
                  andi         a7, s6, -468
                  c.addi16sp   sp, -16
                  remuw        s8, t0, gp
                  srai         gp, gp, 41
                  c.add        t3, a5
                  c.beqz       a1, 1539f
                  lui          s1, 54138
                  addw         t1, t5, s6
1532:             c.li         s1, 28
                  or           s3, s7, s7
                  subw         t1, s8, s1
                  bge          zero, s1, 1552f
                  nop
                  c.and        a4, a0
                  ori          s1, s6, -459
1539:             c.sub        a3, a2
                  c.addi16sp   sp, -16
                  sltu         s1, t6, s2
                  sll          t3, a4, a0
                  c.slli       a4, 17
                  slti         s5, a6, -1673
                  mulhu        t3, s1, zero
                  slt          s2, s4, s6
                  csrrc        s9, 0x340, s3
                  beq          a4, a2, 1564f
                  c.add        s10, a6
                  c.add        s9, gp
                  sll          s4, a2, t0
1552:             rem          s4, s8, a4
                  c.and        a5, a5
                  .4byte 0x00100073 # ebreak
                  c.or         a5, a0
                  c.li         t3, 15
                  c.or         a0, a2
                  c.addi16sp   sp, -16
                  c.sub        a1, a4
                  remw         t1, a7, gp
                  la           t3, region_1+1263 #start load_store_instr_stream_1
                  sb           s5, 8(t3)
                  la           a1, region_0+1357 #start load_store_instr_stream_0
                  lb           a6, -35(t3)
                  lbu          gp, -6(t3)
                  lbu          a4, -390(a1)
                  lhu          a5, 513(a1)
                  lb           s2, 20(t3)
                  lbu          a6, -38(t3)
                  lbu          zero, 600(a1)
                  lb           a7, -174(a1)
                  lbu          t2, 20(t3)
                  sb           s5, 59(t3)
                  sb           ra, 515(a1)
                  lbu          s8, 50(t3)
                  lb           a0, -6(t3)
                  lbu          a0, -640(a1)
                  lb           a6, 46(t3) #end load_store_instr_stream_1
                  lbu          s7, 527(a1)
                  sh           s8, -165(a1)
                  lbu          sp, -254(a1) #end load_store_instr_stream_0
                  srl          s5, s2, s4
                  c.subw       a3, s0
                  .4byte 0x00100073 # ebreak
1564:             mulhsu       s0, a4, t3
                  slliw        s9, a7, 30
                  slli         ra, s9, 58
                  c.lui        s9, 2
                  srliw        s10, a1, 12
                  slt          gp, s11, s0
                  sub          a5, s0, ra
                  csrrs        s7, 0x340, t5
                  c.addw       s1, s1
                  fence.i
                  csrrw        t3, 0x340, a6
                  remu         s5, s9, s2
                  csrrsi       t2, 0x340, 29
                  addiw        t1, s9, -1253
                  c.nop
                  auipc        a6, 945961
                  div          gp, s7, t5
                  subw         s0, t4, a4
                  c.mv         t5, s10
                  bge          t2, t2, 1596f
                  sltu         t1, t4, t6
                  add          t0, s5, t4
                  .4byte 0x00100073 # ebreak
                  nop
                  c.and        a3, s0
                  mulhsu       a3, gp, t6
                  c.li         s5, 10
                  c.addi16sp   sp, 176
                  bltu         s3, s4, 1612f
                  andi         s10, t2, -1942
                  srliw        s10, s3, 12
                  or           sp, a7, a2
1596:             c.andi       s0, -1
                  c.sub        a5, a3
                  sltiu        s2, a5, -1424
                  add          t3, t4, t1
                  sraiw        t4, s3, 15
                  nop
                  xori         sp, t2, 641
                  mul          a1, gp, t0
                  sll          t0, a1, zero
                  c.or         a1, a0
                  c.add        a7, s4
                  lui          s4, 674923
                  c.and        a3, s0
                  mulw         s10, a6, s11
                  c.srli       a1, 18
                  c.sub        s1, s0
1612:             c.mv         t4, a6
                  lui          a4, 782323
                  fence.i
                  mulw         s5, s6, s10
                  fence
                  xor          s2, ra, tp
                  c.slli       a5, 25
                  divuw        s8, s3, s1
                  addw         s10, s2, gp
                  mul          s4, t0, s4
                  remu         t0, a0, a0
                  c.sub        s1, a5
                  c.add        t3, s7
                  rem          a6, sp, a3
                  c.mv         a6, gp
                  c.slli       s7, 23
                  sra          t0, t5, t4
                  c.and        a5, a4
                  c.subw       a1, a5
                  slt          a3, s11, sp
                  sltiu        sp, t1, 111
                  slliw        s8, zero, 10
                  sra          s9, s4, s0
                  rem          s5, gp, tp
                  divw         s1, t0, a3
                  csrrwi       a1, 0x340, 18
                  c.xor        a3, s0
                  fence
                  divu         a2, t3, s9
                  xori         ra, sp, 657
                  c.beqz       a3, 1645f
                  xor          s9, ra, s5
                  c.lui        s8, 7
1645:             mulw         a6, a6, t6
                  c.mv         t1, s10
                  sraw         s1, a2, s11
                  sltu         sp, s11, ra
                  bltu         t0, s0, 1666f
                  c.xor        a5, s1
                  csrrci       gp, 0x340, 16
                  divw         s4, s8, a7
                  c.and        s1, a1
                  srl          s0, a1, gp
                  mul          a3, t0, a7
                  beq          s8, a7, 1675f
                  sra          t0, t1, t6
                  sltu         a4, t2, a0
                  mulhsu       zero, tp, s5
                  sraiw        s10, s7, 9
                  or           s7, s6, s3
                  andi         t4, a1, -140
                  remu         a4, a2, ra
                  addiw        s10, tp, -1041
                  ori          s3, s1, -446
1666:             c.ebreak;c.nop;
                  blt          a5, a4, 1671f
                  c.nop
                  or           zero, s7, t2
                  sll          t1, t6, s8
1671:             lui          s8, 88825
                  srai         t2, a2, 7
                  la           sp, region_1+562 #start riscv_load_store_hazard_instr_stream_4
                  csrrs        a5, 0x340, a1
                  lbu          a1, -8(sp)
                  c.li         a1, 15
                  srl          a0, gp, s6
                  lb           s1, -8(sp)
                  lb           s9, -8(sp)
                  ld           a4, 14(sp)
                  sw           s9, 14(sp)
                  csrrsi       s3, 0x340, 0
                  lb           a6, 14(sp)
                  slliw        s10, sp, 10
                  lw           a1, 14(sp)
                  sd           t0, 14(sp)
                  c.andi       a5, -1
                  ori          t1, a2, 309
                  sb           t1, 14(sp)
                  lhu          a3, -16(sp)
                  lh           t1, -16(sp)
                  lhu          s7, -16(sp)
                  lb           a4, -16(sp)
                  sh           s11, -16(sp)
                  lb           a7, -16(sp)
                  lbu          a4, 1(sp) #end riscv_load_store_hazard_instr_stream_4
                  srl          a0, sp, a3
                  c.addi4spn   s0, sp, 32
1675:             c.nop
                  csrrc        a1, 0x340, s3
                  c.beqz       a0, 1690f
                  csrrci       sp, 0x340, 23
                  addi         t0, t4, -1820
                  srliw        s10, s0, 9
                  mul          a0, a5, a5
                  c.addiw      a7, 11
                  lui          a5, 160667
                  addiw        t2, a7, -1249
                  beq          zero, t1, 1687f
                  remu         a2, a6, tp
1687:             nop
                  andi         zero, s4, 1590
                  c.andi       a3, -1
1690:             sltiu        s6, t2, 921
                  mulw         t1, s4, a4
                  slliw        a2, s0, 29
                  mulhsu       a0, a0, t2
                  divuw        s9, s11, t6
                  csrrc        a3, 0x340, s1
                  rem          a7, t6, t4
                  blt          a0, a0, 1715f
                  srl          a0, a2, a2
                  remuw        a6, t5, sp
                  ori          a6, gp, 1090
                  c.sub        a1, a4
                  c.beqz       a2, 1710f
                  srai         a4, s11, 5
                  or           s2, t0, s11
                  sltu         s0, a5, a5
                  csrrw        s6, 0x340, t2
                  csrrw        s6, 0x340, ra
                  sra          t4, s7, a2
                  remuw        t2, s8, tp
1710:             ori          gp, t6, -1839
                  slt          t0, a7, t6
                  c.xor        s0, a4
                  c.lui        s0, 27
                  beq          ra, a6, 1731f
1715:             fence.i
                  srai         a6, a4, 4
                  slt          s6, s10, a1
                  mulw         gp, s1, sp
                  add          sp, t2, s7
                  c.srai       a2, 19
                  divu         s8, a3, s8
                  nop
                  slti         t3, t3, 688
                  and          s6, t6, a3
                  sllw         zero, zero, a1
                  c.and        s0, s1
                  c.srai       a4, 20
                  mulw         t4, s7, sp
                  c.bnez       a2, 1745f
                  mul          t2, a6, a5
1731:             fence
                  csrrsi       a0, 0x340, 0
                  c.mv         s2, a4
                  blt          s10, t1, 1742f
                  c.ebreak;c.nop;
                  sub          s8, tp, a6
                  add          t3, s10, sp
                  fence
                  sltiu        s7, t2, -1311
                  c.add        a3, a0
                  and          s10, t6, s3
1742:             .4byte 0x00100073 # ebreak
                  c.addi4spn   s1, sp, 848
                  c.andi       a5, 15
1745:             c.addw       a3, s1
                  sltiu        s3, ra, 324
                  divu         s6, s7, t0
                  c.srli       a1, 13
                  csrrci       sp, 0x340, 27
                  remu         t5, t6, t0
                  div          a1, tp, t5
                  c.sub        s1, a2
                  addi         s3, t3, 42
                  c.and        a2, a5
                  c.li         t2, 10
                  or           s8, a0, a5
                  c.srai       s0, 1
                  c.subw       s0, s0
                  xori         s3, t3, 1121
                  csrrc        t4, 0x340, a2
                  mulh         t5, s9, a0
                  c.subw       s0, a0
                  beq          s10, s7, 1777f
                  beq          s6, tp, 1769f
                  div          s9, s4, a6
                  bge          t4, tp, 1773f
                  bge          s6, a5, 1770f
                  fence.i
1769:             bge          s1, s0, 1789f
1770:             mul          a5, a7, s0
                  csrrc        a3, 0x340, a2
                  sraiw        s5, t1, 11
1773:             c.addi16sp   sp, 400
                  c.subw       a0, a5
                  slliw        t4, s7, 5
                  remuw        t4, s3, a4
1777:             c.li         s0, -1
                  divuw        s8, tp, t6
                  sraiw        a3, s10, 0
                  c.ebreak;c.nop;
                  sltiu        s2, s11, -771
                  divuw        a2, a7, sp
                  srai         a4, s0, 51
                  c.li         s6, -1
                  c.and        a1, a1
                  slli         sp, s1, 5
                  mulw         a7, s9, s10
                  subw         s4, a4, s9
1789:             srliw        s4, a2, 20
                  nop
                  fence
                  ori          s10, t6, 1100
                  c.and        a4, a3
                  c.subw       a0, a1
                  csrrci       a5, 0x340, 0
                  addw         s9, s9, s7
                  bgeu         t4, zero, 1817f
                  subw         a7, ra, s5
                  divw         ra, gp, t0
                  add          t2, s9, gp
                  c.or         a2, a3
                  c.srli       s0, 3
                  beq          s11, s3, 1817f
                  and          ra, a5, s7
                  blt          s2, t3, 1818f
                  mulhu        t1, s9, tp
                  fence.i
                  c.xor        a1, a5
                  slli         s7, a0, 20
                  slliw        s3, a4, 30
                  srliw        a1, ra, 8
                  fence.i
                  addw         a2, ra, s4
                  fence.i
                  csrrc        s3, 0x340, t0
                  csrrci       t0, 0x340, 0
1817:             divw         a0, a5, a3
1818:             sra          ra, t6, s9
                  subw         s0, s4, t2
                  fence
                  beq          a1, s3, 1829f
                  c.mv         s8, t5
                  c.li         s9, 22
                  c.xor        a1, a1
                  remu         s9, t2, s10
                  csrrs        t4, 0x340, t2
                  divu         s8, a5, s3
                  c.lui        s5, 11
1829:             auipc        s2, 763977
                  c.subw       s0, s0
                  c.andi       s1, -1
                  c.mv         t0, s7
                  divw         a5, zero, a1
                  csrrsi       s4, 0x340, 2
                  srlw         s9, s1, s5
                  mulw         t1, a2, sp
                  add          a4, s4, t4
                  rem          s9, s0, s9
                  c.or         a4, s1
                  c.mv         s2, t1
                  divu         a5, s4, ra
                  c.mv         s6, ra
                  slli         s0, t2, 49
                  remu         t3, a3, s10
                  csrrs        a4, 0x340, a6
                  csrrc        s6, 0x340, sp
                  csrrwi       s6, 0x340, 11
                  sraiw        a7, s4, 23
                  div          a5, s4, a7
                  div          gp, t0, s1
                  mul          s8, zero, t3
                  blt          s7, s10, 1854f
                  divu         ra, s0, a3
1854:             sraiw        s8, gp, 25
                  srliw        t0, a7, 21
                  fence.i
                  csrrsi       s5, 0x340, 20
                  lui          s10, 802512
                  xori         s3, tp, 1605
                  nop
                  mulh         a7, s2, a6
                  srliw        a0, t4, 28
                  blt          a4, s6, 1879f
                  mulh         t3, zero, ra
                  add          t0, a2, s1
                  csrrw        gp, 0x340, s2
                  sltu         zero, t1, t4
                  sltiu        a4, t4, -1746
                  bne          a3, a3, 1872f
                  c.sub        a5, a3
                  lui          s6, 156001
1872:             c.addi4spn   a0, sp, 112
                  c.and        a5, s1
                  rem          ra, s0, a7
                  c.addi       t0, 24
                  c.or         a5, a1
                  srlw         a0, s10, s1
                  c.addi16sp   sp, 272
1879:             sllw         t3, s8, s11
                  csrrci       a3, 0x340, 28
                  auipc        s5, 795304
                  c.addw       a1, a3
                  slt          t4, s10, t4
                  c.addi16sp   sp, -16
                  c.mv         s2, ra
                  remu         t0, a6, s9
                  bne          ra, a5, 1890f
                  bgeu         s2, s10, 1906f
                  beq          s8, t5, 1906f
1890:             sltu         t4, s9, t1
                  nop
                  csrrwi       zero, 0x340, 17
                  csrrw        a2, 0x340, a0
                  sll          a2, t1, sp
                  csrrw        t5, 0x340, t5
                  slti         t2, gp, 1069
                  c.lui        t4, 30
                  csrrwi       s6, 0x340, 28
                  andi         a1, zero, -1217
                  c.xor        s1, a4
                  addw         a3, sp, s5
                  divu         a5, s8, s11
                  sub          t2, tp, tp
                  rem          a1, s11, s5
                  .4byte 0x00100073 # ebreak
1906:             c.nop
                  addw         gp, t5, ra
                  sra          a7, t6, a7
                  c.beqz       s1, 1914f
                  c.srai       a4, 1
                  slt          zero, s7, s7
                  c.addi       s1, 15
                  csrrs        t4, 0x340, a0
1914:             c.slli       s0, 25
                  remu         s5, a6, a5
                  sub          s7, t1, a5
                  srli         a6, sp, 51
                  sra          t1, zero, s1
                  srl          t3, a2, s2
                  sraiw        a3, sp, 26
                  srai         s0, tp, 42
                  c.subw       a5, a3
                  div          a0, a6, t5
                  c.ebreak;c.nop;
                  blt          s11, gp, 1944f
                  xori         s6, ra, 693
                  mulhu        s4, tp, t1
                  divuw        s3, t6, s3
                  divw         a4, a0, t1
                  rem          zero, a4, s1
                  remuw        t5, s4, t0
                  xori         gp, s1, 1774
                  bltu         a6, s3, 1949f
                  csrrsi       a6, 0x340, 0
                  and          a7, a7, a0
                  srlw         s7, s7, t4
                  c.addi16sp   sp, 160
                  c.addi4spn   a2, sp, 96
                  c.slli       ra, 29
                  andi         s5, t3, 604
                  .4byte 0x00100073 # ebreak
                  csrrsi       a3, 0x340, 31
                  c.nop
1944:             blt          s9, t3, 1960f
                  beq          s3, s7, 1950f
                  bge          t3, t4, 1966f
                  sra          t3, sp, t5
                  div          zero, s5, t5
1949:             remu         s9, tp, zero
1950:             c.slli       t0, 7
                  remw         a1, a2, s3
                  addiw        a0, s9, 505
                  lui          s10, 653045
                  sltu         a3, s1, t0
                  c.and        a2, s0
                  remu         s4, a0, s0
                  c.nop
                  sltu         ra, a7, zero
                  rem          a6, a7, s4
1960:             mulhu        t2, s6, s7
                  c.li         t1, 6
                  addw         s10, t0, t6
                  div          s1, s0, t2
                  lui          s6, 510850
                  c.srli       a3, 28
1966:             srl          s6, a5, s10
                  slti         a1, a7, 401
                  blt          s7, s7, 1981f
                  fence
                  srliw        t0, a3, 22
                  and          s0, gp, zero
                  slli         a6, t5, 27
                  csrrci       s4, 0x340, 0
                  blt          zero, t4, 1987f
                  csrrc        a2, 0x340, a1
                  divu         s8, s3, s2
                  c.slli       s4, 4
                  sll          ra, sp, s6
                  c.addi4spn   a3, sp, 464
                  mulw         t0, s6, t2
1981:             divuw        t3, s2, s6
                  mul          s4, s11, s1
                  csrrci       a3, 0x340, 13
                  c.nop
                  nop
                  and          a1, s8, t6
1987:             fence
                  mulhu        a7, zero, sp
                  c.addiw      s4, -1
                  csrrci       t1, 0x340, 0
                  mul          a6, gp, s11
                  srai         a4, a7, 36
                  srai         t5, s0, 48
                  c.addi4spn   a2, sp, 432
                  c.addi16sp   sp, -16
                  srli         sp, a1, 49
                  c.xor        a3, a1
                  mulhu        s10, t5, s7
                  bge          t2, a2, 2017f
                  c.slli       a2, 24
                  addw         s1, a5, tp
                  c.xor        a4, s1
                  bgeu         zero, s5, 2013f
                  c.and        a0, s0
                  c.addi4spn   a4, sp, 144
                  c.andi       a2, 26
                  c.beqz       a5, 2011f
                  mulhsu       zero, a3, s10
                  slli         s0, a0, 23
                  bge          s7, t4, 2030f
2011:             srliw        t1, sp, 27
                  c.andi       a2, -1
2013:             div          s2, s6, a6
                  mulhu        a0, s6, t0
                  sra          s3, s7, tp
                  c.andi       a1, -1
2017:             remu         a0, a0, t6
                  divu         t3, ra, tp
                  divu         t1, ra, t2
                  srl          sp, t5, tp
                  c.srai       a0, 17
                  beq          s3, s10, 2026f
                  c.add        a5, sp
                  srl          a5, t5, s3
                  div          s2, tp, ra
2026:             c.slli       sp, 17
                  c.addi16sp   sp, 16
                  c.or         a3, a0
                  c.bnez       a3, 2036f
2030:             divuw        a7, s9, a0
                  c.sub        s0, a3
                  c.addi       s9, 28
                  subw         t3, s11, a7
                  sltiu        ra, t1, 91
                  sra          t0, sp, sp
2036:             slt          t4, ra, t1
                  c.srai       a2, 13
                  c.srli       a3, 1
                  bgeu         a3, s6, 2059f
                  csrrw        s7, 0x340, s2
                  slliw        a5, tp, 1
                  c.addi       t2, 8
                  div          s0, a4, t3
                  .4byte 0x00100073 # ebreak
                  slt          a5, a4, a5
                  c.slli       t4, 5
                  c.addiw      a2, -1
                  addw         t0, s2, s11
                  c.mv         t5, t1
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  ori          s7, s8, 1725
                  divuw        t1, a5, t0
                  fence
                  ori          a0, t5, 1567
                  and          t4, sp, sp
                  c.slli       t0, 15
                  sllw         s3, t3, s9
2059:             slli         a3, a6, 28
                  sltiu        t4, sp, 1829
                  addi         gp, s8, 6
                  csrrwi       a7, 0x340, 26
                  ori          s8, tp, -1448
                  bltu         zero, ra, 2081f
                  mulhsu       s5, t6, ra
                  nop
                  ori          s9, zero, 1953
                  sllw         t0, t6, a6
                  sllw         sp, t0, s2
                  bgeu         s5, t0, 2089f
                  remw         s10, t1, t3
                  c.mv         s7, a5
                  srliw        ra, a6, 10
                  sll          a7, s10, gp
                  fence
                  sll          a4, a4, t6
                  srliw        t1, s10, 13
                  csrrci       a2, 0x340, 0
                  c.sub        a1, a5
                  addiw        t1, t4, -563
2081:             remu         s4, t6, a5
                  c.bnez       a4, 2099f
                  c.srai       a2, 22
                  auipc        s2, 469327
                  c.lui        a7, 20
                  srli         gp, t0, 1
                  c.addi16sp   sp, 80
                  mulh         a0, s1, a3
2089:             c.srli       s0, 31
                  sra          s7, t0, s11
                  slti         s6, t0, -1733
                  slti         a4, a1, 2047
                  c.bnez       a5, 2111f
                  c.bnez       s0, 2108f
                  sra          s8, s1, s4
                  csrrwi       s2, 0x340, 13
                  c.sub        s0, a3
                  addiw        t0, s3, 1460
2099:             bgeu         t1, ra, 2107f
                  blt          a6, s11, 2103f
                  c.addi       s7, 19
                  sltiu        sp, a2, 221
2103:             csrrci       zero, 0x340, 0
                  or           a6, a6, s0
                  csrrc        s9, 0x340, s3
                  srl          t3, t3, a6
2107:             divw         s10, s5, a2
2108:             c.srai       a5, 17
                  srli         t4, t1, 7
                  c.addi16sp   sp, -16
2111:             fence.i
                  csrrci       a0, 0x340, 8
                  slli         zero, a0, 10
                  sltiu        ra, s11, 1134
                  bge          s4, t5, 2131f
                  bne          s0, a3, 2130f
                  blt          a2, s7, 2121f
                  bltu         a6, t1, 2136f
                  c.and        a1, a5
                  fence.i
2121:             csrrs        t1, 0x340, s7
                  .4byte 0x00100073 # ebreak
                  csrrs        s0, 0x340, s4
                  remuw        a7, a3, a5
                  remuw        a1, s11, sp
                  sraiw        a1, s8, 27
                  auipc        s10, 305064
                  csrrci       s5, 0x340, 12
                  slti         sp, a4, -2022
2130:             c.srli       a1, 17
2131:             and          t2, a4, a2
                  slli         t0, a5, 55
                  bge          tp, a7, 2150f
                  auipc        sp, 979498
                  and          a5, a5, t4
2136:             slti         a6, t3, 30
                  fence
                  c.srli       a2, 18
                  divu         a4, a4, s3
                  csrrc        s8, 0x340, tp
                  slti         a7, s5, 612
                  rem          ra, s6, t2
                  or           a6, s8, tp
                  sltiu        s7, a6, -1529
                  c.nop
                  xor          s4, t0, s11
                  fence
                  c.or         a1, a0
                  subw         t2, zero, s6
2150:             bne          a2, s0, 2168f
                  .4byte 0x00100073 # ebreak
                  c.srai       a5, 11
                  c.xor        a1, a2
                  remuw        s2, a1, s11
                  c.addiw      a6, 16
                  slt          t5, t5, a4
                  c.and        a0, s1
                  mulw         s10, s7, a2
                  sra          a7, sp, t3
                  addi         zero, s5, 522
                  bltu         tp, s6, 2171f
                  slli         t0, s2, 23
                  c.xor        a0, s1
                  c.addi16sp   sp, -16
                  c.nop
                  blt          a4, sp, 2170f
                  mul          s6, s8, s2
2168:             sraw         s7, a1, s6
                  csrrs        gp, 0x340, s2
2170:             c.sub        a1, a4
2171:             c.addi       a7, 12
                  c.slli       gp, 31
                  sltiu        a1, t6, 1550
                  andi         t3, s7, -1949
                  csrrsi       s0, 0x340, 0
                  ori          a2, a7, 1845
                  fence
                  sll          a4, t2, s1
                  csrrw        s3, 0x340, ra
                  srl          t0, s10, s7
                  la           sp, region_1+314 #start riscv_load_store_hazard_instr_stream_20
                  lb           s6, -18(sp)
                  sb           s5, -55(sp)
                  lb           a7, -55(sp)
                  sb           a7, -55(sp)
                  lbu          s1, -55(sp)
                  lb           s2, -55(sp)
                  lb           zero, 45(sp)
                  sd           a6, 54(sp)
                  srli         a6, sp, 7
                  lw           t5, 54(sp)
                  lw           s2, 54(sp)
                  lhu          a4, 54(sp)
                  sw           s6, 54(sp)
                  lb           a2, 54(sp)
                  c.srli       s1, 14
                  sd           s7, 54(sp)
                  csrrwi       a2, 0x340, 3
                  sraw         t0, s4, t5
                  lhu          t5, -46(sp)
                  lhu          a0, -46(sp)
                  lhu          zero, -2(sp) #end riscv_load_store_hazard_instr_stream_20
                  csrrw        s9, 0x340, a4
                  mulh         t3, t5, s7
                  c.addw       a5, s0
                  c.slli       s9, 8
                  sraw         s2, s1, s1
                  bne          s5, t1, 2202f
                  c.or         a3, a4
                  srai         s6, s4, 35
                  fence
                  beq          t5, t2, 2203f
                  c.li         a4, 9
                  srli         a7, s2, 11
                  sraw         zero, a6, zero
                  slt          s6, s7, s9
                  csrrsi       s2, 0x340, 7
                  bne          ra, s8, 2203f
                  c.mv         s5, t4
                  c.addiw      s7, -1
                  csrrc        s5, 0x340, t2
                  remu         s2, a6, s9
                  fence
2202:             sll          s0, tp, s3
2203:             c.andi       a4, -1
                  mulh         a5, a6, gp
                  c.sub        a5, a5
                  srli         t3, t1, 24
                  .4byte 0x00100073 # ebreak
                  bltu         sp, a3, 2211f
                  subw         s4, t4, a5
                  addiw        t1, s9, 1293
2211:             remuw        a6, a3, s2
                  c.mv         a1, t4
                  c.li         gp, -1
                  sra          t3, t6, zero
                  div          s5, t1, s1
                  c.srai       s1, 18
                  sll          t2, s4, s11
                  sra          s6, s8, a4
                  c.nop
                  csrrsi       s4, 0x340, 0
                  remw         s10, t2, s8
                  or           t4, a3, s6
                  subw         a1, a7, a2
                  srl          a5, zero, s9
                  addi         a3, t6, 572
                  c.subw       a4, s1
                  remw         s10, a5, s7
                  rem          a4, a1, s4
                  and          t3, sp, t4
                  c.ebreak;c.nop;
                  c.addw       a2, a3
                  c.addw       s0, a0
                  csrrsi       s7, 0x340, 0
                  divu         s10, s4, s1
                  fence.i
                  blt          tp, s1, 2255f
                  csrrs        ra, 0x340, sp
                  c.beqz       a4, 2246f
                  slt          t1, a1, s7
                  add          t2, s6, s7
                  bne          t6, s3, 2255f
                  remw         s7, s3, t5
                  c.srai       a3, 11
                  c.nop
                  csrrw        a2, 0x340, s1
2246:             xor          a5, s6, s5
                  mulh         t1, t3, t4
                  mulhu        s5, sp, zero
                  c.li         sp, -1
                  c.li         a0, 16
                  ori          s5, gp, -632
                  and          s9, a0, t4
                  addiw        s5, t5, 1378
                  divw         s1, s7, s4
2255:             subw         ra, t2, s0
                  div          s10, t4, s11
                  c.sub        a3, a5
                  c.andi       a0, -1
                  div          gp, a7, a6
                  c.srai       a0, 12
                  c.lui        s7, 21
                  sltu         s6, gp, s9
                  slt          s2, t5, s9
                  c.subw       a4, a2
                  c.addi4spn   a0, sp, 896
                  nop
                  blt          s5, s3, 2286f
                  sltiu        s10, zero, 869
                  c.bnez       a0, 2289f
                  c.add        ra, a2
                  slliw        a0, a0, 15
                  srai         ra, tp, 11
                  sraiw        sp, a0, 3
                  csrrs        a1, 0x340, zero
                  c.li         gp, 31
                  c.li         t5, 9
                  fence.i
                  csrrw        s9, 0x340, tp
                  c.nop
                  .4byte 0x00100073 # ebreak
                  remu         s3, sp, t2
                  c.addw       a0, s1
                  add          t3, s6, t5
                  csrrci       s3, 0x340, 0
                  xor          s2, a7, a6
2286:             lui          a3, 1019844
                  sll          a7, t5, t5
                  remu         t3, s4, a7
2289:             slli         a2, t0, 41
                  sub          a7, s7, s4
                  csrrw        s8, 0x340, s0
                  andi         t5, s9, 1027
                  c.andi       a0, -1
                  csrrw        a6, 0x340, s0
                  c.srli       s1, 23
                  remw         ra, t4, s10
                  c.andi       a2, 16
                  bne          t3, a4, 2315f
                  c.srli       s0, 13
                  mulhsu       s3, s2, t3
                  sltu         a0, t5, s6
                  c.mv         s8, a5
                  and          t5, s2, a3
                  bge          s9, s6, 2309f
                  c.addi       a6, -1
                  remuw        a0, s10, a5
                  mul          a2, s4, s0
                  bltu         a4, t0, 2313f
2309:             c.addiw      t0, 20
                  sltu         s5, a2, s6
                  sub          a2, a4, s6
                  sub          s7, s0, s0
2313:             xori         s5, t1, -288
                  c.li         s9, 17
2315:             c.nop
                  lui          s4, 828820
                  sll          a6, s5, ra
                  rem          t2, t1, t6
                  bge          s10, s6, 2337f
                  addw         s4, t3, t4
                  slt          zero, a6, s10
                  sltiu        t0, a1, -1280
                  remu         t1, a3, s2
                  bgeu         a7, a1, 2340f
                  c.li         s10, -1
                  c.and        a5, a0
                  sra          s10, s8, s11
                  and          t5, s3, t1
                  c.ebreak;c.nop;
                  fence.i
                  div          a2, s7, zero
                  auipc        a2, 826691
                  div          s6, t3, a3
                  bltu         s2, t3, 2347f
                  auipc        a1, 93855
                  sltu         s3, s5, s11
2337:             divu         a6, s4, s10
                  srliw        s1, s8, 12
                  c.add        a6, a5
2340:             c.nop
                  lui          s0, 193436
                  fence.i
                  divu         a0, ra, s6
                  divuw        s3, s1, gp
                  slliw        zero, t0, 13
                  bltu         s0, a1, 2348f
2347:             srlw         a7, s10, t6
2348:             blt          a1, s6, 2361f
                  c.lui        s10, 12
                  c.slli       a1, 2
                  auipc        a1, 872742
                  lui          s5, 667309
                  add          s10, a4, sp
                  c.sub        a3, a5
                  divuw        a1, s7, s9
                  add          s5, s4, a3
                  bne          s10, tp, 2377f
                  sraw         t3, s3, a2
                  fence.i
                  c.subw       a4, a2
2361:             div          s0, a2, t2
                  sltiu        t5, a7, 32
                  bltu         tp, s10, 2371f
                  addi         a4, gp, 387
                  blt          a0, t5, 2385f
                  srai         a7, t3, 23
                  csrrc        a0, 0x340, a5
                  sub          s10, t0, s4
                  c.xor        a5, a5
                  slti         s5, t2, 1129
2371:             sltu         ra, s7, s5
                  addiw        a5, s7, 1421
                  ori          a4, ra, 504
                  c.addi       s0, -1
                  sltu         sp, a0, t1
                  c.subw       a1, a4
2377:             bltu         s6, a7, 2394f
                  mulhu        a0, s4, gp
                  c.subw       a4, a3
                  fence.i
                  csrrci       zero, 0x340, 25
                  mulhsu       s7, t5, a4
                  ori          t1, t4, -1884
                  addw         t2, s6, s7
2385:             c.ebreak;c.nop;
                  csrrc        t2, 0x340, zero
                  c.subw       a5, a2
                  rem          s6, t1, t2
                  c.or         a1, s0
                  slliw        a1, s6, 31
                  mulhu        s6, s8, s0
                  auipc        t3, 486400
                  slli         zero, s7, 62
2394:             divw         a6, a7, sp
                  c.bnez       a2, 2409f
                  sraw         s10, t5, s0
                  xori         ra, sp, -50
                  andi         a2, s4, -115
                  and          s5, t5, gp
                  c.beqz       a4, 2418f
                  slti         s5, a1, -785
                  c.addi16sp   sp, 96
                  mulw         t4, s8, s2
                  lui          t2, 669413
                  c.subw       a2, a0
                  slti         t4, s10, -684
                  c.add        s10, s1
                  slti         s6, sp, 534
2409:             c.subw       a3, a0
                  csrrsi       s8, 0x340, 24
                  addi         t4, a0, 1906
                  csrrc        a2, 0x340, a3
                  c.addi16sp   sp, -16
                  bge          s0, a0, 2431f
                  c.beqz       a2, 2434f
                  c.addi16sp   sp, -16
                  mul          a3, a5, s7
2418:             sraw         s1, a4, t2
                  mulh         t0, tp, s8
                  c.xor        a1, s0
                  c.ebreak;c.nop;
                  divw         s8, t6, a1
                  c.add        t3, s11
                  csrrs        s7, 0x340, s3
                  c.lui        s0, 17
                  csrrwi       a3, 0x340, 14
                  remuw        s5, t0, a2
                  sllw         t1, s8, a0
                  remw         a1, t2, tp
                  c.addi16sp   sp, 480
2431:             srl          s0, tp, a5
                  csrrci       a0, 0x340, 0
                  c.or         a2, s0
2434:             add          a1, zero, t4
                  sra          s10, t4, a3
                  c.bnez       a2, 2439f
                  remuw        a4, a3, t0
                  sltu         t4, a7, t1
2439:             mulhu        s9, a4, s1
                  remu         zero, a1, s11
                  c.srli       a3, 13
                  bge          a0, a5, 2462f
                  c.beqz       a5, 2457f
                  add          t1, s0, s4
                  slt          t5, s6, t0
                  and          s4, a4, tp
                  sub          gp, s10, s6
                  csrrwi       ra, 0x340, 16
                  blt          gp, s1, 2467f
                  csrrsi       zero, 0x340, 11
                  c.addiw      t4, 23
                  divw         s0, s3, zero
                  c.srai       a1, 18
                  xor          s6, t2, s4
                  and          t0, s3, sp
                  c.xor        s1, s1
2457:             divw         sp, s9, s1
                  beq          s1, a0, 2466f
                  csrrsi       sp, 0x340, 0
                  and          a7, s7, s6
                  remw         a6, s4, s5
2462:             mulhsu       t2, a4, s4
                  subw         a3, s9, a5
                  or           t4, t2, t4
                  csrrs        a4, 0x340, s9
2466:             sra          s0, t3, a2
2467:             remu         s8, s5, a7
                  srliw        s5, t5, 19
                  remu         ra, s11, t4
                  c.ebreak;c.nop;
                  addi         s4, t1, -142
                  srliw        s7, tp, 12
                  bgeu         gp, s7, 2489f
                  csrrci       a4, 0x340, 13
                  c.srai       s0, 26
                  sllw         a5, a4, a6
                  sll          a6, t1, t0
                  ori          s10, s4, 1918
                  c.li         a7, 18
                  c.mv         s0, s5
                  srl          gp, a0, s8
                  fence
                  xor          s8, a4, s1
                  srlw         t0, t0, sp
                  blt          t6, s2, 2502f
                  slliw        sp, s2, 12
                  and          s1, s3, t1
                  addi         t0, gp, -232
2489:             sllw         s0, t2, s8
                  remuw        a4, s8, zero
                  csrrci       a2, 0x340, 0
                  sllw         zero, s8, t6
                  fence
                  bgeu         a6, t3, 2511f
                  sllw         t4, s4, s6
                  c.addiw      a6, 4
                  remuw        a7, s5, t5
                  .4byte 0x00100073 # ebreak
                  c.lui        gp, 7
                  c.andi       a2, 21
                  csrrsi       sp, 0x340, 0
2502:             or           s8, sp, s7
                  divw         a1, s1, s0
                  fence.i
                  andi         s2, a2, 1433
                  c.lui        s10, 4
                  c.mv         a0, s1
                  sll          s6, s1, a0
                  csrrc        s10, 0x340, a3
                  c.andi       s0, 22
2511:             srliw        s0, zero, 15
                  sltu         t5, t4, s9
                  .4byte 0x00100073 # ebreak
                  remu         a5, a6, s11
                  beq          a7, s6, 2528f
                  subw         a5, s2, t1
                  c.or         a3, a1
                  mul          a2, s1, t0
                  slt          s5, a2, t6
                  sraiw        s0, zero, 5
                  sraw         a5, t4, a3
                  srai         s9, t1, 18
                  mulhsu       a5, t3, a0
                  csrrc        s9, 0x340, s2
                  c.andi       a5, 18
                  sraiw        s4, s7, 26
                  addiw        t4, a7, -1173
2528:             srli         s6, a2, 58
                  c.li         a0, -1
                  subw         t5, t5, t6
                  slli         s8, a2, 21
                  div          s1, sp, gp
                  sltu         sp, sp, a7
                  c.xor        a1, a2
                  add          a6, t4, t3
main_39:          jal          gp, 8f
0:                c.j          10f
1:                jal          ra, 12f
2:                jal          ra, 4f
3:                c.j          6f
4:                jal          s5, 13f
5:                c.j          0b
6:                jal          ra, 11f
7:                jal          ra, 2b
8:                c.j          3b
9:                c.j          1b
10:               jal          ra, 9b
11:               c.j          5b
12:               jal          sp, 7b
13:               csrrsi       s3, 0x340, 22
                  c.addw       s0, a4
                  sltiu        t4, t2, -200
                  c.addi16sp   sp, 416
                  divw         sp, a7, s6
                  lui          s0, 698623
                  csrrw        s4, 0x340, a6
                  bge          tp, s2, 2561f
                  c.xor        a5, a3
                  divu         s8, sp, t5
                  c.add        a5, a1
                  sub          ra, t6, s4
                  c.addi4spn   a2, sp, 496
                  c.li         t0, 27
                  remuw        s10, a1, s5
                  slli         a2, gp, 61
                  mul          s9, a0, s5
                  add          s3, t2, s10
                  c.or         s0, a5
                  c.addi16sp   sp, -16
                  sra          t2, tp, t2
                  srlw         s9, a6, a5
                  csrrc        s5, 0x340, t6
                  c.and        a2, a1
                  c.slli       gp, 30
                  c.sub        s1, s0
2561:             csrrsi       a2, 0x340, 6
                  divu         a5, a5, s3
                  c.nop
                  csrrci       ra, 0x340, 0
                  remuw        s9, a7, s1
                  fence.i
                  srli         t5, t4, 35
                  c.xor        a5, a5
                  c.srli       a0, 23
                  add          s9, tp, gp
                  c.addi16sp   sp, 416
                  c.bnez       a2, 2580f
                  c.srai       s0, 18
                  srl          t0, s6, s9
                  divuw        s6, a4, s1
                  sraiw        s10, s3, 5
                  bne          t3, tp, 2581f
                  c.mv         t1, t4
                  .4byte 0x00100073 # ebreak
2580:             auipc        a5, 770028
2581:             c.srli       a4, 8
                  srli         a4, t0, 40
                  c.beqz       s0, 2588f
                  or           s4, s1, t6
                  c.lui        s5, 10
                  xor          a0, s8, s7
                  fence.i
2588:             fence
                  nop
                  c.add        s0, t5
                  div          s10, s4, zero
                  srai         s1, a0, 35
                  c.bnez       a1, 2595f
                  andi         a6, s8, 464
2595:             remuw        gp, s10, ra
                  .4byte 0x00100073 # ebreak
                  c.srai       a5, 3
                  div          s0, a7, s5
                  mulw         s2, s11, t5
                  sll          s10, s7, sp
                  andi         s4, a7, 347
                  c.subw       a1, s0
                  c.srli       s1, 31
                  sltiu        gp, s8, -827
                  remu         s7, t5, a0
                  c.addi4spn   a0, sp, 784
                  div          sp, tp, s1
                  sub          s4, s7, a5
                  addw         sp, a5, t3
                  c.subw       a5, a1
                  c.beqz       s1, 2631f
                  c.sub        a5, a3
                  c.andi       a2, -1
                  xor          s7, a5, a5
                  csrrwi       s2, 0x340, 0
                  beq          a7, t6, 2620f
                  c.addi4spn   a3, sp, 368
                  remuw        s9, s0, t4
                  c.subw       a4, a0
2620:             .4byte 0x00100073 # ebreak
                  sraiw        s6, s5, 25
                  c.andi       a5, 27
                  c.addw       a2, a0
                  bne          t2, a7, 2642f
                  xori         a7, s0, 468
                  addi         t5, zero, 1564
                  auipc        zero, 70490
                  mulh         ra, s0, t2
                  c.addw       s0, a5
                  divw         t1, t2, a0
2631:             addw         t5, a7, tp
                  c.bnez       a0, 2648f
                  xor          s1, t4, s6
                  srai         sp, a5, 4
                  slt          ra, a6, a5
                  sraw         a2, a2, tp
                  addi         s7, tp, -1078
                  c.srai       a1, 23
                  and          t4, s6, s1
                  srli         s6, s8, 15
                  addiw        a7, s6, -1389
2642:             csrrsi       s5, 0x340, 0
                  srli         t2, a7, 59
                  fence
                  slliw        t4, a5, 16
                  c.addiw      gp, -1
                  mulw         a0, gp, s11
2648:             c.sub        s0, a3
                  lui          t5, 388411
                  fence.i
                  div          t5, a4, s2
                  slli         s5, t5, 36
                  blt          t3, tp, 2666f
                  bge          s2, t4, 2670f
                  sltu         a7, s0, s3
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  c.addi4spn   s1, sp, 144
                  c.bnez       a2, 2679f
                  sra          a0, t2, s10
                  srlw         a1, s0, t1
                  c.and        a1, s0
                  nop
                  remuw        t1, t5, tp
                  srlw         t3, a5, s11
2666:             slli         s0, t0, 13
                  c.bnez       a3, 2674f
                  bgeu         a6, a3, 2681f
                  csrrwi       ra, 0x340, 2
2670:             c.addi16sp   sp, 112
                  .4byte 0x00100073 # ebreak
                  c.srli       a2, 2
                  c.and        a2, a1
2674:             srliw        a0, s4, 24
                  andi         zero, a5, -673
                  auipc        t2, 647102
                  sraw         s10, s10, a6
                  sraw         s4, s6, s5
2679:             mulw         t4, ra, a7
                  divu         a3, a7, s2
2681:             slti         s10, s2, -1021
                  or           t3, t2, s2
                  srlw         a0, t1, zero
                  bgeu         t2, s11, 2694f
                  sll          t5, t3, a1
                  lui          t0, 95278
                  c.addw       a5, s1
                  remw         a3, a1, t6
                  sll          s10, zero, t2
                  c.subw       a3, s0
                  c.addi16sp   sp, 32
                  c.bnez       a5, 2695f
                  andi         a5, a3, -558
2694:             and          t5, s8, zero
2695:             c.and        a4, a0
                  mulh         t1, a7, tp
                  c.lui        t4, 4
                  csrrwi       s4, 0x340, 8
                  remuw        a5, a1, s6
                  c.addi16sp   sp, -16
                  srliw        a4, s7, 30
                  bne          s1, s2, 2707f
                  remu         a6, a5, s2
                  or           s3, t6, tp
                  csrrsi       s0, 0x340, 0
                  c.addi4spn   a0, sp, 192
2707:             c.andi       s1, 13
                  csrrc        a2, 0x340, t4
                  remw         s3, s9, ra
                  slti         s4, a0, -1374
                  .4byte 0x00100073 # ebreak
                  csrrci       a5, 0x340, 0
                  c.andi       a5, 5
                  addw         sp, a2, ra
                  mulhu        zero, s6, t0
                  beq          a6, t0, 2732f
                  sll          s7, a1, s5
                  mul          s1, a2, s9
                  csrrw        a2, 0x340, t1
                  csrrci       a4, 0x340, 0
                  bltu         t0, a0, 2738f
                  mulh         a7, a2, a1
                  mulhsu       ra, s7, ra
                  slli         t0, a5, 29
                  remuw        s3, t1, s0
                  add          s5, s1, t1
                  c.add        s1, s10
                  c.subw       s1, a4
                  ori          s10, a5, 1856
                  srai         t4, t2, 53
                  add          a7, a0, s11
2732:             slt          a3, a6, sp
                  csrrci       a7, 0x340, 0
                  slli         t3, t2, 44
                  add          ra, t1, s4
                  xori         a6, s7, 1757
                  divw         t0, s11, a3
2738:             xori         s10, a2, -25
                  beq          s9, t5, 2747f
                  mulhsu       s1, sp, s0
                  c.beqz       a5, 2745f
                  c.slli       s0, 2
                  c.bnez       a5, 2748f
                  mulw         a2, ra, t5
2745:             xori         t5, a6, -1685
                  csrrsi       a2, 0x340, 0
2747:             remuw        s4, s7, s2
2748:             c.and        a1, a3
                  srli         s1, s9, 4
                  csrrci       s10, 0x340, 18
                  blt          t6, sp, 2765f
                  sra          a7, s0, zero
                  bge          sp, s2, 2766f
                  xori         a2, sp, -1212
                  nop
                  xori         a7, s11, 11
                  mulh         s5, a5, s10
                  lui          s6, 152399
                  remu         t1, s9, t3
                  sub          a3, a4, s6
                  ori          s1, s7, 260
                  add          a3, a3, a5
                  c.nop
                  beq          s4, a7, 2782f
2765:             divu         s4, s10, a5
2766:             c.or         a2, a2
                  slli         t3, a2, 39
                  bgeu         a5, t3, 2771f
                  mulhsu       s3, s6, s3
                  sraw         zero, s5, s9
2771:             c.add        a4, a6
                  bgeu         t6, s11, 2790f
                  csrrwi       s10, 0x340, 1
                  bltu         ra, t3, 2794f
                  csrrc        a6, 0x340, t4
                  c.or         a2, s0
                  srli         s8, s6, 56
                  csrrci       t2, 0x340, 0
                  c.sub        a0, a0
                  xor          t5, t2, a4
                  fence.i
2782:             c.sub        s1, a1
                  csrrs        a0, 0x340, s4
                  bltu         s2, gp, 2794f
                  csrrci       a1, 0x340, 0
                  srai         a0, s4, 44
                  c.addiw      s9, -1
                  divw         t0, a1, s9
                  bne          t0, s10, 2809f
2790:             srliw        ra, s2, 20
                  nop
                  remw         gp, s0, s1
                  csrrwi       a5, 0x340, 2
2794:             csrrwi       s4, 0x340, 14
                  c.and        a4, a4
                  mulhu        s2, t0, t6
                  c.xor        a4, a2
                  c.srai       s0, 8
                  remuw        a7, gp, a2
                  blt          s10, s10, 2805f
                  c.slli       s2, 20
                  sllw         a6, t1, sp
                  slliw        ra, a7, 24
                  .4byte 0x00100073 # ebreak
2805:             lui          zero, 399651
                  slt          t5, s5, zero
                  mulw         s8, a4, sp
                  srli         s6, s5, 9
2809:             csrrc        t5, 0x340, s5
                  csrrci       zero, 0x340, 0
                  add          s4, a1, s9
                  blt          zero, s11, 2831f
                  csrrw        gp, 0x340, t5
                  mulh         t2, a7, s0
                  slti         s0, s9, 282
                  add          s4, t1, s7
                  sll          s1, t4, a7
                  xor          t4, gp, t1
                  lui          t1, 680446
                  srlw         s2, a5, s11
                  mul          t0, ra, t4
                  csrrw        s0, 0x340, a7
                  c.ebreak;c.nop;
                  xor          a2, s1, s0
                  c.or         a2, a4
                  divuw        t5, zero, zero
                  addi         zero, s9, 61
                  mulh         sp, t2, ra
                  beq          t4, t3, 2849f
                  csrrw        t5, 0x340, s2
2831:             auipc        sp, 445166
                  bge          s6, zero, 2849f
                  c.beqz       a0, 2846f
                  sll          s4, s2, t4
                  ori          a4, a6, -506
                  c.addi4spn   a4, sp, 64
                  c.mv         s2, s7
                  divu         a2, a3, a3
                  c.or         a1, a5
                  add          s1, a4, t1
                  csrrsi       s7, 0x340, 0
                  auipc        a1, 50516
                  c.and        a5, s1
                  c.add        s9, s10
                  c.nop
2846:             bltu         a6, zero, 2850f
                  c.lui        s10, 16
                  csrrs        s7, 0x340, s5
2849:             srl          t3, t2, t3
2850:             blt          a4, s1, 2866f
                  auipc        s6, 352737
                  bgeu         ra, a7, 2870f
                  divu         a5, s11, s5
                  c.nop
                  sub          ra, zero, s11
                  c.or         s0, a5
                  c.andi       a1, -1
                  srl          ra, t0, s0
                  c.addiw      a5, 20
                  and          ra, ra, zero
                  sll          s3, a6, a7
                  c.addi       s1, 18
                  c.add        a4, tp
                  csrrs        a0, 0x340, ra
                  and          a4, s9, zero
2866:             rem          s8, s1, a7
                  mulhu        s1, s10, t0
                  lui          s10, 569785
                  sub          a1, a2, s3
2870:             sraw         s0, a4, a6
                  ori          t2, zero, -1364
                  addiw        a2, a7, 1646
                  sraw         s4, a6, a4
                  c.lui        a5, 21
                  bltu         s10, s7, 2891f
                  c.add        s6, s4
                  rem          s6, tp, s0
                  mul          a3, a2, t6
                  addiw        gp, s2, 1016
                  c.andi       a4, -1
                  c.andi       a4, -1
                  ori          s8, a5, -1396
                  sll          zero, sp, zero
                  addi         a7, a3, -987
                  bge          a2, t4, 2892f
                  mulhsu       t1, zero, zero
                  subw         sp, a3, t1
                  remu         s4, t0, s10
                  fence
                  add          a0, s5, s9
2891:             divu         s6, s4, s3
2892:             divuw        t3, a1, a0
                  add          s9, t3, a0
                  srl          s5, t3, t6
                  subw         t3, sp, t6
                  sllw         a5, t6, a5
                  c.mv         sp, tp
                  c.xor        a0, a3
                  c.beqz       s0, 2916f
                  sltu         s7, a3, a6
                  divu         s9, a7, t2
                  c.li         s1, -1
                  addw         t1, a0, a6
                  c.addi16sp   sp, -16
                  slti         a4, s8, -329
                  sraiw        t2, s10, 8
                  beq          sp, a0, 2926f
                  csrrc        s0, 0x340, gp
                  sra          sp, s8, sp
                  bne          s2, a5, 2918f
                  divuw        t3, s1, t1
                  remu         s2, s9, a6
                  xori         gp, zero, 15
                  fence
                  fence.i
2916:             c.nop
                  csrrs        a4, 0x340, s0
2918:             bne          zero, a6, 2921f
                  and          s3, a5, s2
                  mul          s8, ra, tp
2921:             c.and        a5, a2
                  add          a7, t4, s2
                  mulh         ra, s7, a4
                  c.srai       a5, 23
                  sra          s0, t4, s2
2926:             nop
                  remuw        a3, t2, s6
                  c.andi       a5, -1
                  c.beqz       a4, 2931f
                  .4byte 0x00100073 # ebreak
2931:             c.addw       a1, a0
                  csrrsi       a5, 0x340, 26
                  slti         s3, s5, 377
                  srliw        s9, t6, 11
                  xor          t5, s7, t1
                  auipc        t4, 70001
                  remuw        s10, t3, s11
                  bgeu         s9, a3, 2951f
                  sraiw        a1, s1, 20
                  slt          s2, s11, s5
                  rem          zero, sp, t3
                  subw         a3, a7, t2
                  andi         a0, s6, 1122
                  sub          t3, s5, s5
                  c.addiw      s0, -1
                  c.srli       a2, 17
                  csrrw        s4, 0x340, zero
                  sltu         sp, s1, s2
                  srlw         a3, s5, s7
                  sraw         a4, a1, s6
2951:             fence.i
                  auipc        s9, 493120
                  bge          gp, s11, 2967f
                  sllw         a2, a5, a3
                  slli         t5, t4, 52
                  c.ebreak;c.nop;
                  beq          tp, gp, 2959f
                  csrrs        a6, 0x340, tp
2959:             divw         gp, a2, sp
                  blt          a1, a1, 2973f
                  c.addi       ra, -1
                  addiw        t1, s10, -102
                  addiw        t5, t5, -490
                  lui          s2, 658577
                  sltiu        a0, s9, 58
                  bne          t6, ra, 2974f
2967:             sltiu        s10, a7, 1945
                  fence
                  c.or         a3, a2
                  bne          s7, t3, 2973f
                  srlw         s0, s0, t5
                  c.slli       a6, 31
2973:             csrrw        gp, 0x340, a2
2974:             subw         a0, t5, s2
                  c.srai       a4, 3
                  c.xor        a0, s1
                  c.slli       a4, 22
                  subw         s5, s9, s2
                  srai         t0, a5, 8
                  slliw        sp, t1, 28
                  srai         a7, s3, 51
                  fence.i
                  csrrci       a0, 0x340, 0
                  mul          t5, sp, t0
                  c.bnez       a5, 3002f
                  mulw         a2, a1, t1
                  .4byte 0x00100073 # ebreak
                  sll          a6, a4, s2
                  c.addw       a1, a0
                  csrrwi       s5, 0x340, 19
                  srlw         sp, a1, a1
                  csrrsi       t5, 0x340, 0
                  ori          s4, t2, 1196
                  sllw         s10, t2, gp
                  sraw         s10, s8, s11
                  sltiu        t1, t6, -993
                  bge          s8, a1, 3011f
                  c.sub        s0, a5
                  andi         s4, ra, 1376
                  srai         s10, a7, 57
                  fence
3002:             divu         t2, s8, t2
                  lui          s10, 779708
                  sltu         a1, s3, a2
                  c.li         a5, 23
                  or           t0, ra, s7
                  srlw         s4, a4, tp
                  remu         s10, s6, a7
                  blt          s11, a4, 3013f
                  addi         s2, a7, 92
3011:             bne          s3, s2, 3016f
                  and          s9, sp, t0
3013:             c.slli       s6, 9
                  bge          a4, s6, 3024f
                  blt          t3, s7, 3034f
3016:             c.ebreak;c.nop;
                  c.mv         s9, t4
                  srliw        s3, a0, 30
                  c.add        a2, a6
                  auipc        t4, 901469
                  c.and        a4, a0
                  mulw         s0, a0, a0
                  csrrw        s10, 0x340, t5
3024:             divw         ra, t2, a1
                  srai         a2, t4, 23
                  bltu         a4, s4, 3044f
                  c.beqz       a0, 3044f
                  xor          ra, a6, s9
                  xor          t5, s10, t6
                  bltu         s4, t4, 3048f
                  mulhsu       a4, a6, s5
                  slt          s1, t6, a5
                  c.li         a7, 24
3034:             auipc        s5, 312350
                  c.srli       s0, 7
                  mul          s5, a5, s0
                  c.bnez       a0, 3053f
                  nop
                  bne          a7, t6, 3044f
                  csrrc        a4, 0x340, ra
                  addiw        s1, s0, 397
                  c.addiw      a3, 16
                  c.addi4spn   a5, sp, 496
3044:             addiw        a1, a3, -1324
                  remu         s7, s7, t3
                  andi         a3, zero, -1461
                  c.xor        s0, a2
3048:             c.ebreak;c.nop;
                  rem          s4, sp, t3
                  divu         a3, a0, a6
                  mulhu        a2, tp, s11
                  csrrsi       a3, 0x340, 0
3053:             c.srai       s1, 25
                  mul          a4, t1, s8
                  csrrwi       s7, 0x340, 21
                  csrrsi       s7, 0x340, 22
                  c.addi       s5, 3
                  add          s9, a0, s8
                  addi         a5, tp, 1882
                  c.xor        a5, a5
                  c.xor        s1, a5
                  fence.i
                  c.addiw      sp, 6
                  or           a7, s9, a2
                  remw         a2, t4, s6
                  sraiw        s7, a2, 22
                  addiw        t0, tp, -337
                  mulh         zero, ra, gp
                  divuw        s3, s8, t5
                  bge          s7, a1, 3090f
                  sltiu        s0, a3, -1898
                  c.mv         s2, a1
                  bge          ra, t4, 3086f
                  mulhu        s4, s9, s9
                  andi         t3, a5, -989
                  srlw         s2, a7, t5
                  c.ebreak;c.nop;
                  c.bnez       a3, 3081f
                  csrrci       s0, 0x340, 29
                  addiw        a4, s1, -301
3081:             sltiu        t5, s6, -286
                  bgeu         zero, t2, 3096f
                  ori          a7, a5, 1874
                  mulh         s9, t0, gp
                  srliw        a1, a6, 30
3086:             fence.i
                  mulh         a2, s1, t3
                  c.bnez       a3, 3106f
                  bltu         s5, t5, 3109f
3090:             or           s7, a0, s4
                  c.beqz       s1, 3111f
                  mulw         t5, t2, s8
                  lui          gp, 762488
                  blt          a1, s9, 3098f
                  srai         s6, s1, 4
3096:             div          zero, s4, s2
                  mulw         t1, a2, a6
3098:             sra          t3, s6, sp
                  divu         s10, a5, a4
                  c.bnez       a1, 3116f
                  xori         s0, s6, -1803
                  divw         a3, t5, s9
                  bgeu         a2, a2, 3111f
                  and          ra, sp, gp
                  srliw        s3, a3, 31
3106:             sllw         t1, t4, s5
                  sltiu        gp, s6, 1005
                  sllw         a2, s11, a5
3109:             bgeu         t1, s9, 3122f
                  and          s3, s2, s9
3111:             blt          s8, a2, 3118f
                  addi         t1, s11, -1128
                  slt          a0, s4, a0
                  sub          s9, a4, t1
                  remuw        a5, s6, a0
3116:             addi         t0, s8, -829
                  c.addi4spn   a0, sp, 352
3118:             c.slli       s2, 28
                  csrrs        s3, 0x340, a4
                  bne          a5, zero, 3137f
                  bgeu         a4, s4, 3137f
3122:             andi         s4, s4, -1458
                  bgeu         t1, a3, 3142f
                  sll          a2, s10, a5
                  remw         zero, s3, a3
                  c.addi16sp   sp, 384
                  bne          s4, a4, 3145f
                  csrrw        gp, 0x340, t1
                  blt          t1, a6, 3132f
                  c.add        t5, gp
                  csrrci       s6, 0x340, 0
3132:             fence.i
                  srliw        a5, s8, 14
                  divw         s5, s3, t4
                  slli         a4, t6, 40
                  addiw        a7, t6, -995
3137:             slti         t3, s9, 1679
                  div          ra, t6, s7
                  remu         a5, zero, a7
                  c.addi       s8, -1
                  lui          s1, 201439
3142:             bgeu         zero, sp, 3155f
                  mul          a4, t2, s4
                  andi         t2, a6, -1612
3145:             c.and        a3, a5
                  c.ebreak;c.nop;
                  mulh         s1, t5, a7
                  divuw        s0, s6, t0
                  addw         s0, s7, a7
                  sltu         ra, a1, a6
                  and          a7, t2, zero
                  sltiu        t5, ra, -1704
                  c.and        a3, a3
                  c.addi       s10, 24
3155:             bltu         a1, s0, 3160f
                  csrrs        a0, 0x340, t6
                  bgeu         sp, a5, 3159f
                  slliw        a1, s3, 4
3159:             slt          a3, s0, t1
3160:             addiw        a5, a5, 1431
                  sllw         s2, gp, s4
                  c.add        a7, a2
                  divw         s3, t2, a5
                  csrrci       a6, 0x340, 0
                  rem          gp, s8, a3
                  c.beqz       a1, 3183f
                  c.addw       s0, a1
                  c.srli       a0, 16
                  c.subw       s0, a5
                  c.nop
                  csrrsi       t1, 0x340, 12
                  csrrw        a6, 0x340, s11
                  csrrci       t3, 0x340, 0
                  andi         t0, t6, -1940
                  sll          s6, t4, s5
                  c.lui        t0, 14
                  c.and        a0, a2
                  ori          a2, s6, 641
                  addw         s1, zero, s3
                  add          a3, gp, a6
                  sltiu        s7, s10, 903
                  bgeu         s10, zero, 3192f
3183:             remw         a3, s11, t2
                  mulhsu       s3, t6, a6
                  mul          s9, t2, s3
                  bge          a1, t2, 3202f
                  rem          t0, t6, s6
                  lui          t5, 169150
                  sllw         s9, s9, a3
                  c.mv         t2, t1
                  remu         t0, t2, a0
3192:             csrrc        a3, 0x340, a4
                  beq          s7, a4, 3200f
                  srlw         s10, s9, s8
                  sraw         s5, sp, s8
                  sraw         a2, a2, a6
                  div          s3, a0, a2
                  c.addi4spn   a2, sp, 880
                  sltiu        t4, s11, 158
3200:             csrrw        a5, 0x340, s11
                  c.addi4spn   a2, sp, 240
3202:             srliw        s10, zero, 6
                  csrrsi       s0, 0x340, 17
                  auipc        t1, 571609
                  c.slli       t1, 16
                  slliw        t1, gp, 20
                  c.sub        s1, a2
                  c.addi4spn   a0, sp, 528
                  addiw        ra, s4, -81
                  divu         a2, s7, t2
                  addw         s5, a5, tp
                  xori         ra, s4, 43
                  ori          a2, ra, 718
                  c.li         t2, 8
                  fence
                  c.subw       a1, a0
                  csrrs        a0, 0x340, a0
                  sll          t2, s9, s7
                  bge          a1, a1, 3223f
                  c.slli       t4, 2
                  bgeu         t2, t3, 3237f
                  divw         sp, s6, s9
3223:             addiw        a1, t3, -465
                  csrrsi       sp, 0x340, 21
                  c.addw       a1, a4
                  csrrw        a4, 0x340, ra
                  addw         s3, t5, s1
                  csrrci       s10, 0x340, 24
                  c.addi       s8, -1
                  c.subw       s1, s0
                  csrrc        s4, 0x340, t6
                  sltu         t4, t3, a5
                  slt          zero, s7, a5
                  csrrc        a6, 0x340, s5
                  ori          a7, a6, -1267
                  srl          s4, a1, a6
3237:             bge          s1, t2, 3245f
                  sll          ra, sp, s1
                  c.srai       s1, 15
                  subw         s1, s8, s0
                  fence.i
                  divw         a1, a6, t3
                  divuw        t4, t5, ra
                  c.ebreak;c.nop;
3245:             subw         s1, t3, s0
                  srliw        s5, t5, 11
                  c.mv         a3, s8
                  divu         t0, s1, s11
                  c.srai       s1, 27
                  divu         t3, t4, t0
                  rem          s7, t2, a2
                  divw         gp, s8, s0
                  mulh         a5, a0, s9
                  csrrw        a2, 0x340, t2
                  c.slli       a4, 12
                  sra          t0, s8, t2
                  c.and        s1, a3
                  c.slli       s8, 1
                  c.mv         t1, s8
                  csrrsi       a6, 0x340, 4
                  slli         s5, s10, 7
                  bne          s2, s6, 3282f
                  mulhsu       s4, s6, s8
                  sub          a3, a3, s2
                  addi         s6, s7, -105
                  la           s6, region_0+255 #start riscv_hazard_instr_stream_4
                  .4byte 0x00100073 # ebreak
                  sb           s9, -170(s6)
                  srl          a0, gp, ra
                  lb           gp, 801(s6)
                  srliw        gp, a3, 22
                  lhu          gp, 413(s6)
                  lhu          gp, 1699(s6)
                  lw           s9, 1565(s6)
                  slt          s0, s9, s0
                  sh           s0, 1615(s6)
                  divw         gp, ra, s9
                  sh           gp, 607(s6)
                  lhu          a3, 1571(s6)
                  c.andi       a0, 6
                  lh           ra, 381(s6)
                  mulh         a3, gp, ra
                  csrrs        a0, 0x340, ra
                  fence
                  sb           a3, 388(s6)
                  csrrwi       s9, 0x340, 10
                  lb           s9, 1698(s6)
                  c.addw       a3, s0
                  sb           ra, 694(s6)
                  srliw        s0, s0, 18
                  lbu          ra, 630(s6)
                  lb           a0, 1575(s6)
                  nop
                  csrrwi       s9, 0x340, 28
                  c.srli       s0, 6
                  lh           s0, 1617(s6) #end riscv_hazard_instr_stream_4
                  slliw        sp, s9, 28
                  c.subw       s1, a0
                  rem          sp, t5, a1
                  remw         s7, t4, s10
                  xor          a2, t0, zero
                  srli         s4, a0, 34
                  bltu         t1, s1, 3286f
                  slti         s0, a2, 988
                  c.li         a6, -1
                  c.addi       t5, -1
                  remw         s8, s10, gp
                  sra          s3, t6, a2
                  divu         a6, zero, a0
                  c.addiw      s10, -1
                  andi         sp, a6, -102
                  c.addi16sp   sp, 352
3282:             c.addi16sp   sp, -16
                  c.addiw      sp, -1
                  divw         gp, ra, s6
                  div          a1, zero, s7
3286:             rem          t5, a4, zero
                  bge          t5, t1, 3304f
                  remuw        t3, s7, sp
                  csrrw        s7, 0x340, s5
                  srai         a3, zero, 49
                  .4byte 0x00100073 # ebreak
                  remu         a2, t1, t4
                  c.andi       a1, 3
                  c.or         a2, a3
                  csrrci       t2, 0x340, 15
                  slli         t5, a2, 8
                  andi         t5, s6, 1436
                  addi         t5, s1, 1933
                  and          t2, a5, s5
                  add          a3, s3, a5
                  c.sub        a0, s1
                  remw         s9, gp, gp
                  bge          s5, s1, 3323f
3304:             xor          s2, s8, t6
                  la           s10, region_1+599 #start load_store_instr_stream_2
                  la           sp, region_1+1056 #start load_store_instr_stream_1
                  la           s0, region_1+1058 #start load_store_instr_stream_0
                  sb           s10, -762(s0)
                  lhu          s8, -229(s10)
                  lb           a3, -843(s0)
                  sb           a1, -643(s0)
                  lh           ra, 165(s10)
                  sb           a4, 21(sp)
                  lbu          ra, 65(s10)
                  lb           ra, -857(s0)
                  lbu          s6, -3(sp)
                  sb           a4, -54(sp)
                  lbu          s7, -35(sp)
                  lbu          t0, 39(sp)
                  sh           tp, -151(s10)
                  sb           ra, -1(s0)
                  sb           t2, 13(sp) #end load_store_instr_stream_1
                  sb           s2, -790(s0)
                  lb           zero, 236(s10)
                  sb           s11, 144(s10) #end load_store_instr_stream_2
                  lbu          gp, -327(s0) #end load_store_instr_stream_0
                  c.andi       s0, -1
                  sllw         a5, a6, s11
                  csrrwi       ra, 0x340, 30
                  srl          s9, s2, s0
                  c.andi       a4, -1
                  c.slli       s0, 2
                  srlw         a4, t0, s9
                  c.addi       a1, -1
                  csrrci       a3, 0x340, 0
                  add          t5, s1, s7
                  mulhu        s7, t5, a1
                  ori          sp, a4, -1999
                  csrrci       s0, 0x340, 0
                  slliw        sp, a0, 25
                  sra          s6, s4, s10
                  slti         a4, s5, -1268
                  divw         gp, t4, a6
                  c.slli       s1, 31
3323:             ori          sp, s1, -375
                  csrrsi       s5, 0x340, 29
                  bne          s9, gp, 3339f
                  c.srai       s1, 4
                  bne          s0, a4, 3345f
                  divw         a3, s9, t0
                  csrrwi       s4, 0x340, 18
                  add          t4, t6, a3
                  c.addw       a5, s1
                  c.add        s3, a1
                  mul          a2, t2, a7
                  mul          s0, t0, s8
                  mulhsu       t2, s8, s7
                  sltiu        a0, s0, -1127
                  c.andi       a5, 18
                  c.beqz       a4, 3351f
3339:             sra          a3, t4, t2
                  sll          a6, s6, a3
                  and          a2, s6, sp
                  csrrwi       t4, 0x340, 3
                  and          t4, t3, s4
                  c.lui        a6, 24
3345:             c.mv         a5, t3
                  c.beqz       a1, 3364f
                  csrrs        a7, 0x340, a7
                  srai         t5, s4, 45
                  slti         ra, t3, -1022
                  c.ebreak;c.nop;
3351:             fence
                  c.bnez       a1, 3357f
                  addi         t0, zero, 875
                  mulhsu       zero, s7, s6
                  slli         s7, s1, 21
                  c.addi       t5, -1
3357:             andi         a5, t2, -232
                  lui          gp, 473962
                  c.slli       a7, 22
                  rem          gp, t0, t2
                  c.andi       s1, -1
                  c.or         a1, a4
                  c.srai       a2, 14
3364:             fence.i
                  c.bnez       s0, 3368f
                  xor          a2, gp, s3
                  c.addi16sp   sp, 480
3368:             sltu         s4, s0, a1
                  srl          s4, s10, a4
                  slliw        t5, s4, 12
                  csrrs        a2, 0x340, t4
                  sra          s5, s11, a7
                  bgeu         s5, s5, 3381f
                  fence.i
                  slt          t2, t2, tp
                  sllw         s0, t4, ra
                  addiw        s6, s9, -1767
                  mulhu        s9, t1, a2
                  csrrci       s0, 0x340, 0
                  c.sub        a0, s1
3381:             auipc        s1, 405276
                  csrrsi       a6, 0x340, 2
                  c.lui        t1, 13
                  fence.i
                  c.add        a7, gp
                  ori          s3, a4, 1985
                  addi         s0, a2, -773
                  and          a4, t0, t6
                  remuw        s10, t3, s5
                  slti         a6, a5, -935
                  slliw        a3, zero, 30
                  c.xor        s0, a4
                  addiw        s5, s1, -880
                  sub          t5, s0, a1
                  xor          s5, t5, ra
                  divuw        s8, s7, s3
                  c.addiw      s10, 8
                  sra          a2, s0, s11
                  csrrw        s1, 0x340, s9
                  csrrw        a4, 0x340, s5
                  sltiu        t2, s4, -1607
                  srli         gp, sp, 54
                  c.bnez       a2, 3422f
                  beq          gp, s11, 3424f
                  mulh         s4, a7, s11
                  srlw         s2, t2, t0
                  fence.i
                  sltiu        s2, s5, -1335
                  c.li         a4, 28
                  bge          s11, tp, 3429f
                  csrrw        ra, 0x340, t4
                  fence
                  fence
                  lui          a5, 142997
                  csrrsi       s1, 0x340, 0
                  divuw        a2, sp, ra
                  mulhu        a7, sp, a0
                  srlw         a3, s0, s5
                  slt          zero, s3, zero
                  blt          s0, s1, 3433f
                  remu         a4, t3, t6
3422:             add          sp, s1, a2
                  c.nop
3424:             srliw        t2, zero, 9
                  fence.i
                  bne          tp, a6, 3442f
                  and          s9, s4, s5
                  auipc        a6, 722441
3429:             add          a3, s0, zero
                  bgeu         t2, a4, 3447f
                  c.bnez       s1, 3435f
                  c.subw       a4, s1
3433:             c.addi       s10, 28
                  srlw         a0, s11, ra
3435:             c.slli       s4, 28
                  addiw        gp, zero, 1905
                  add          s3, t2, t0
                  sraw         s10, sp, s0
                  .4byte 0x00100073 # ebreak
                  c.srli       a0, 12
                  xori         s6, t4, 1658
3442:             c.addw       a3, a1
                  mul          a7, a4, s3
                  csrrwi       a4, 0x340, 10
                  c.add        a2, t3
                  c.addi       a1, -1
3447:             fence
                  slt          t3, s4, t6
                  c.srli       s1, 26
                  andi         a1, s11, 1903
                  slti         sp, s0, -1904
                  xor          ra, s8, s7
                  slti         a4, t0, 1226
                  mulhu        a7, s5, t2
                  or           a3, a5, t5
                  c.addiw      sp, 31
                  divuw        s6, a3, s7
                  c.or         s0, s0
                  subw         t4, t6, s4
                  srli         s6, a2, 29
                  c.add        ra, a3
                  nop
                  blt          s5, ra, 3479f
                  mulhu        a1, s2, s5
                  sra          t1, a3, ra
                  c.beqz       a1, 3486f
                  addw         s4, s1, a3
                  sltiu        a2, s1, -575
                  beq          t3, tp, 3474f
                  srlw         gp, a0, s11
                  srai         t4, t1, 30
                  sraiw        t4, t5, 15
                  or           s6, tp, a2
3474:             fence
                  blt          sp, s5, 3491f
                  c.add        s0, a3
                  bltu         a0, zero, 3493f
                  slti         ra, t1, -1126
3479:             and          ra, a0, t5
                  divuw        t2, zero, a1
                  srli         t3, t4, 0
                  mulhsu       a0, a5, a6
                  slli         zero, t2, 54
                  sllw         s2, t4, ra
                  sltu         s5, s8, s0
3486:             rem          ra, s2, sp
                  c.bnez       a5, 3495f
                  divuw        t3, a1, ra
                  mul          t2, a5, a5
                  c.nop
3491:             srli         zero, a3, 2
                  c.slli       s7, 27
3493:             addiw        a7, ra, -1487
                  c.bnez       a2, 3511f
3495:             srli         t5, a7, 2
                  sub          a7, a5, t2
                  and          a1, s4, a6
                  c.add        s1, t3
                  csrrwi       a1, 0x340, 2
                  auipc        a4, 606135
                  c.addiw      a1, -1
                  c.addi4spn   a3, sp, 144
                  srliw        ra, s4, 29
                  slli         s3, tp, 11
                  c.andi       s0, 28
                  c.andi       a4, -1
                  c.bnez       a1, 3524f
                  csrrw        s9, 0x340, t1
                  sltu         gp, t6, a4
                  c.and        a1, a0
3511:             beq          t4, tp, 3516f
                  addiw        t0, a6, -538
                  divw         a3, ra, s1
                  sra          t3, t4, a5
                  xor          a3, a6, s2
3516:             c.addi4spn   a1, sp, 80
                  andi         a7, a1, -1141
                  csrrw        s2, 0x340, a4
                  .4byte 0x00100073 # ebreak
                  c.nop
                  nop
                  csrrwi       s6, 0x340, 24
                  sltu         a0, a4, s11
3524:             c.subw       a0, a5
                  csrrci       t4, 0x340, 19
                  c.subw       a1, a0
                  c.mv         s6, a4
                  c.slli       a5, 28
                  srl          s8, s0, a6
                  bgeu         t3, tp, 3550f
                  c.sub        a4, a5
                  addw         s10, s1, a0
                  lui          s6, 551438
                  addiw        s6, tp, -1374
                  blt          t1, s4, 3537f
                  c.li         ra, -1
3537:             c.subw       a3, a4
                  csrrci       a4, 0x340, 0
                  csrrci       t5, 0x340, 0
                  c.sub        s0, s0
                  mulhu        zero, tp, t1
                  sllw         gp, s10, gp
                  bgeu         gp, s7, 3556f
                  divuw        a4, a7, zero
                  bge          ra, t1, 3549f
                  ori          t4, t5, -1713
                  sltiu        s5, s8, 553
                  ori          s4, t2, 583
3549:             srai         ra, s3, 8
3550:             bgeu         s1, s10, 3563f
                  bne          s2, s7, 3569f
                  csrrs        a6, 0x340, a4
                  sraw         a4, ra, t4
                  mul          zero, a1, a6
                  sraiw        a3, s1, 22
3556:             c.addi16sp   sp, -16
                  slti         a7, a0, 976
                  addiw        a7, a0, 666
                  c.subw       s0, a0
                  slliw        a3, s8, 3
                  c.addi4spn   a1, sp, 368
                  csrrc        sp, 0x340, a5
3563:             srl          a4, a4, a2
                  c.andi       s0, 6
                  c.andi       s1, 17
                  c.li         t2, -1
                  c.bnez       a4, 3575f
                  mulh         s5, s7, t1
3569:             divu         s4, s5, a6
                  slliw        s1, t2, 21
                  nop
                  sra          s10, a2, s10
                  subw         t5, zero, a3
                  srliw        ra, a0, 6
3575:             c.bnez       s0, 3579f
                  c.li         s0, 12
                  csrrsi       t4, 0x340, 0
                  bne          a4, a1, 3597f
3579:             slti         zero, a3, -1178
                  andi         s8, t0, -973
                  c.srli       a5, 1
                  auipc        sp, 921906
                  mulhu        s6, s6, a2
                  c.lui        a3, 19
                  div          a7, s3, a5
                  csrrs        s1, 0x340, s0
                  mulhu        s2, a6, t6
                  c.addi       s4, 15
                  or           s1, a6, a1
                  c.subw       a2, s0
                  remw         t0, s11, t0
                  bne          a2, s8, 3610f
                  sra          s7, s3, s7
                  xori         t2, t1, 1056
                  mulw         s0, a2, a4
                  mulhsu       t4, s5, gp
3597:             c.addw       s1, a4
                  sllw         t0, s8, s5
                  mul          t4, s11, gp
                  remuw        s10, s2, s3
                  mulhsu       s4, a0, s1
                  c.slli       t2, 21
                  andi         s2, s10, 1695
                  c.lui        a6, 21
                  slli         t5, s8, 23
                  srl          a7, a1, t3
                  divuw        t4, s8, t0
                  mulhsu       t0, a6, s0
                  sll          t1, t4, sp
3610:             auipc        a4, 871589
                  blt          ra, s8, 3618f
                  c.xor        a2, a3
                  lui          s3, 314127
                  c.mv         sp, a2
                  addi         a7, a7, -1770
                  srli         t1, t5, 4
                  slt          s6, sp, s4
3618:             ori          s9, t1, -193
                  slt          gp, a7, s6
                  slliw        t1, t3, 4
                  c.nop
                  remuw        t0, s10, zero
                  csrrw        a5, 0x340, t6
                  bltu         s3, s8, 3644f
                  mulhsu       a7, t5, sp
                  csrrsi       a1, 0x340, 13
                  and          s4, a1, s4
                  andi         t4, a5, 1789
                  slti         s10, a2, -1016
                  or           t2, a1, s0
                  subw         sp, s1, a0
                  mulhu        gp, s11, t6
                  sub          s3, gp, t1
                  divuw        a5, a4, a1
                  slti         t5, s11, 832
                  c.beqz       a4, 3650f
                  fence
                  addiw        s9, t6, -269
                  slliw        s8, t6, 1
                  srliw        t0, s3, 26
                  c.addi4spn   a1, sp, 928
                  c.srai       a2, 29
                  fence.i
                  la           s1, region_0+396 #start riscv_hazard_instr_stream_1
                  c.sub        a5, a5
                  sub          a5, a7, a5
                  sub          a7, s8, s2
                  lh           s9, -8(s1)
                  lb           s9, 15(s1)
                  csrrwi       s8, 0x340, 11
                  sra          s8, a7, a7
                  c.lui        s9, 5
                  csrrsi       s9, 0x340, 0
                  lbu          s8, 13(s1)
                  csrrc        ra, 0x340, s8
                  lhu          a5, -12(s1)
                  sub          s8, s9, a7
                  sb           a5, 4(s1)
                  c.add        ra, s8
                  sb           a7, 9(s1)
                  c.or         a5, a5
                  sb           a7, 6(s1)
                  lh           a7, -16(s1)
                  sraiw        s2, s2, 6
                  lb           s8, -11(s1)
                  addi         ra, s9, 377
                  sb           a5, -9(s1)
                  ori          s2, ra, 1952
                  srai         a7, s8, 17
                  mulhsu       s8, s9, s8
                  sw           ra, -8(s1)
                  sll          s9, ra, s2
                  sb           a5, 11(s1)
                  srai         a5, a7, 48
                  c.addi       ra, -1
                  c.nop
                  slt          s2, ra, s9
                  lb           ra, 5(s1)
                  c.ebreak;c.nop;
                  csrrci       a5, 0x340, 0
                  sra          s8, ra, s2
                  c.sub        a5, a5
                  fence
                  remuw        s8, ra, s8
                  lbu          a7, -9(s1)
                  lbu          a7, -13(s1)
                  c.srli       a5, 10
                  sll          ra, s2, s9
                  sh           a5, 8(s1) #end riscv_hazard_instr_stream_1
3644:             csrrsi       zero, 0x340, 0
                  c.ebreak;c.nop;
                  mul          a6, tp, s4
                  slliw        s9, s6, 19
                  remuw        s7, a3, s8
                  la           a1, region_1+623 #start load_store_instr_stream_1
                  la           s0, region_0+1724 #start load_store_instr_stream_0
                  lhu          t0, -41(a1)
                  lbu          t4, -51(s0)
                  lb           s10, -62(a1)
                  lb           s3, -38(a1)
                  sw           t4, 44(s0)
                  sb           a5, -56(a1)
                  lhu          a4, -52(s0)
                  lhu          s6, 53(a1)
                  lh           s2, 22(s0)
                  sb           t2, -51(a1)
                  sb           s7, -50(s0)
                  lbu          sp, -49(a1)
                  lh           a0, 49(a1)
                  lb           a6, 28(a1)
                  lbu          a6, -21(s0)
                  lh           a7, 15(a1) #end load_store_instr_stream_1
                  sb           s0, 2(s0)
                  sb           s5, 30(s0) #end load_store_instr_stream_0
                  c.beqz       a0, 3666f
3650:             sraw         a1, s8, a5
                  addiw        t2, a0, 1088
                  c.li         sp, 21
                  c.addi       t2, 9
                  sraw         s5, a5, t0
                  c.slli       a6, 16
                  slliw        ra, s4, 11
                  sltu         gp, a2, t6
                  c.ebreak;c.nop;
                  fence.i
                  c.nop
                  c.addiw      sp, 29
                  mulhsu       s10, s8, a0
                  c.srai       s1, 4
                  c.li         t5, -1
                  andi         s10, t2, 1484
3666:             c.xor        s1, a2
                  mul          s8, t6, t2
                  fence.i
                  bge          a1, a7, 3672f
                  sltiu        t0, a3, -1192
                  c.mv         gp, a4
3672:             and          ra, a3, a2
                  .4byte 0x00100073 # ebreak
                  subw         s4, t1, t4
                  c.addi       a1, -1
                  mulh         a0, a5, s9
                  and          a2, s0, s9
                  .4byte 0x00100073 # ebreak
                  divu         s1, a2, s4
                  or           a3, a7, t2
                  csrrw        sp, 0x340, a5
                  c.srli       a3, 25
                  c.mv         s10, s9
                  xori         t0, a7, 1769
                  div          a3, zero, s7
                  addw         s5, gp, t5
                  divw         a4, s2, s2
                  c.and        a2, a0
                  csrrci       a6, 0x340, 0
                  c.xor        a1, a5
                  .4byte 0x00100073 # ebreak
                  bltu         t5, zero, 3695f
                  c.mv         gp, sp
                  fence
                  addi         s10, zero, -4 #init loop 1 counter
                  mulhsu       t0, tp, t5
                  addi         a4, zero, -13 #init loop 1 limit
main_118_1_t:     mulhu        t3, s6, t1
                  addi         s10, s10, -9 #update loop 1 counter
                  c.nop
                  addi         s3, zero, -2 #init loop 0 counter
                  c.ebreak;c.nop;
                  fence
                  addi         a6, zero, 8 #init loop 0 limit
                  divuw        a5, s6, s11
main_118_0_t:     remw         sp, t1, s5
                  sraiw        t5, s10, 6
                  subw         sp, sp, s6
                  addi         s3, s3, 5 #update loop 0 counter
                  blt          s3, a6, main_118_0_t #branch for loop 0
                  mulw         a7, t3, t3
                  c.li         a0, 24
                  beq          s10, a4, main_118_1_t #branch for loop 1
                  sra          a7, s2, s7
3695:             c.lui        a7, 26
                  xori         t3, tp, 1475
                  csrrc        t1, 0x340, sp
                  srli         ra, s8, 14
                  sub          a7, t0, t5
                  c.add        s6, a1
                  mulh         gp, s11, a5
                  addiw        t1, s0, -1314
                  csrrci       s3, 0x340, 7
                  c.li         t2, 16
                  sltu         sp, a7, t3
                  div          a1, s6, t2
                  lui          a5, 470160
                  rem          s4, a1, a6
                  srl          ra, gp, t3
                  add          t0, s0, t6
                  and          s6, t6, t3
                  slti         s8, s1, -524
                  divw         t0, tp, a1
                  c.addi4spn   a4, sp, 128
                  c.srai       s0, 21
                  xori         a4, t1, -361
                  srai         s4, s11, 9
                  c.andi       s0, 21
                  srli         a0, tp, 6
                  sllw         s2, s2, s6
                  c.addw       a2, s0
                  sub          s6, a2, s7
                  c.beqz       a5, 3733f
                  or           s4, s4, s6
                  c.bnez       s1, 3744f
                  c.li         ra, 15
                  divuw        t0, t4, a6
                  c.srai       s0, 3
                  remuw        s0, a1, a0
                  andi         t4, a1, -810
                  c.or         a0, s1
                  sub          s9, t3, t4
3733:             auipc        t2, 970881
                  bge          s10, a4, 3747f
                  remu         t5, a7, t6
                  subw         s0, s2, a6
                  or           a7, t3, a5
                  remu         s9, t3, ra
                  beq          s7, s10, 3757f
                  andi         s10, s5, -82
                  .4byte 0x00100073 # ebreak
                  mulhu        gp, a3, a2
                  srl          s7, t1, ra
3744:             divuw        s10, t6, t4
                  subw         t5, s0, t3
                  c.addi       a7, 16
3747:             sraw         a1, s0, a6
                  srliw        t1, gp, 28
                  sllw         s10, sp, s2
                  bgeu         gp, ra, 3764f
                  beq          t1, a6, 3768f
                  srli         a4, t6, 17
                  sraw         s2, s9, s11
                  addw         s2, s3, a0
                  c.beqz       a1, 3771f
                  c.mv         t3, t2
3757:             c.andi       a1, 27
                  ori          s6, s6, 898
                  c.addi       a3, -1
                  csrrs        sp, 0x340, t6
                  auipc        sp, 639278
                  fence.i
                  c.addi4spn   a1, sp, 576
3764:             c.mv         sp, s8
                  c.sub        s1, a2
                  beq          t3, zero, 3779f
                  c.and        a3, a1
3768:             c.sub        a1, s0
                  addi         ra, s9, -1528
                  csrrc        t1, 0x340, s8
3771:             sraiw        s2, t3, 5
                  fence
                  csrrc        t3, 0x340, a5
                  sra          t2, s4, s10
                  slliw        sp, a2, 1
                  c.srli       a3, 8
                  sllw         t1, s4, s4
                  sra          t5, t4, tp
3779:             mul          t5, t1, t5
                  addw         a2, ra, sp
                  and          a4, s8, s4
                  srlw         gp, s3, a2
                  bne          s0, tp, 3797f
                  auipc        s8, 589734
                  mulhsu       a1, a2, s5
                  sltiu        a0, t3, -85
                  mul          sp, s0, s5
                  bge          sp, a5, 3807f
                  c.add        ra, a2
                  csrrci       s1, 0x340, 18
                  c.addi16sp   sp, -16
                  bltu         zero, a6, 3812f
                  la           a7, sub_1
                  c.li         t2, -1
                  addi         a7, a7, -899
                  sll          s4, s2, s11
                  sll          t4, t1, a3
                  bltu         a3, a0, main_j1 #branch to jump instr
                  or           a3, s6, t2
                  slti         s4, s11, 469
                  remuw        s9, s7, s10
                  srai         s5, a5, 9
main_j1:          jalr         gp, a7, 899 #jump main -> sub_1
                  csrrci       a5, 0x340, 0
                  remw         a6, a7, ra
                  xor          s5, t5, zero
                  sraiw        a2, t2, 8
3797:             and          a1, a6, t6
                  bne          t2, a4, 3800f
                  c.andi       a5, 11
3800:             csrrwi       a2, 0x340, 9
                  subw         zero, a7, a0
                  sraw         t4, a0, ra
                  xor          s6, tp, t5
                  rem          s7, a1, s7
                  addw         a5, s3, zero
                  sllw         s3, s5, a6
3807:             c.srli       s0, 1
                  addiw        s4, t0, 880
                  slli         a0, s8, 14
                  c.add        s1, s10
                  srli         t0, a5, 21
3812:             srlw         t5, s3, s11
                  c.add        gp, a6
                  srliw        s0, a4, 17
                  addi         t1, t3, -1083
                  c.lui        s7, 13
                  csrrw        s0, 0x340, t2
                  srai         a4, t3, 11
                  c.andi       a1, -1
                  nop
                  sltu         a7, s9, s1
                  csrrsi       s3, 0x340, 0
                  add          s5, s0, t3
                  sll          s9, t3, s2
                  c.bnez       a2, 3833f
                  slli         t3, s8, 45
                  divw         s3, t4, a5
                  auipc        s6, 233149
                  c.xor        a1, s1
                  c.addi       t3, 13
                  csrrs        a5, 0x340, t2
                  c.beqz       a1, 3835f
3833:             fence.i
                  divu         s6, a1, a0
3835:             remw         s4, s1, a0
                  mulh         a1, s9, s4
                  sltiu        a4, tp, -1485
                  c.or         a0, a5
                  sraiw        s4, a6, 6
                  sub          a2, t0, t3
                  c.mv         s3, s5
                  lui          a0, 334117
                  add          s8, t0, s11
                  c.ebreak;c.nop;
                  sltu         s7, s9, a3
                  csrrc        a0, 0x340, sp
                  mulw         a3, tp, sp
                  c.addi16sp   sp, -16
                  c.addw       a5, a4
                  c.addw       s0, a4
                  bne          s0, t5, 3859f
                  mulhu        s7, a5, t3
                  slt          zero, s2, s9
                  sraw         a5, s9, tp
                  div          a2, t3, a0
                  addi         zero, gp, -1162
                  remuw        t2, t6, ra
                  remw         t0, a6, s9
3859:             c.nop
                  lui          a3, 16653
                  c.beqz       a5, 3865f
                  sllw         s7, a7, s8
                  c.srai       a0, 16
                  sltu         s0, t0, a5
3865:             addi         s5, a1, 1025
                  .4byte 0x00100073 # ebreak
                  c.and        a5, a5
                  fence
                  fence.i
                  c.addiw      a2, -1
                  c.beqz       s1, 3887f
                  srl          a4, sp, t4
                  c.or         s0, a3
                  addiw        s10, s1, -38
                  subw         t1, sp, s10
                  csrrsi       s2, 0x340, 21
                  c.srli       s0, 18
                  c.slli       s5, 26
                  mulhu        t3, a7, a7
                  blt          t2, a3, 3896f
                  sub          s10, s5, a5
                  c.andi       a0, -1
                  csrrs        s7, 0x340, t5
                  divw         t5, a2, s2
                  divw         sp, t1, a6
                  divuw        s0, s6, s7
3887:             ori          sp, s10, -532
                  sraw         t1, s0, t2
                  srli         s6, s8, 27
                  c.lui        a4, 16
                  csrrw        s6, 0x340, t2
                  c.ebreak;c.nop;
                  c.addi       t4, 25
                  mulhu        a1, s2, s11
                  mulhu        a6, t2, a1
3896:             mulhsu       s5, t5, t3
                  c.mv         ra, a4
                  csrrsi       t1, 0x340, 0
                  csrrci       a1, 0x340, 0
                  csrrs        s8, 0x340, t2
                  remuw        s6, s7, a2
                  c.and        s1, a5
                  addiw        a7, a7, -2014
                  addi         t4, s1, 1975
                  beq          zero, gp, 3910f
                  c.sub        a2, s1
                  c.or         a0, s0
                  div          a1, t1, t2
                  fence
3910:             c.and        a1, a0
                  c.add        s5, gp
                  c.xor        a1, a1
                  c.addw       a1, a1
                  c.slli       s2, 4
                  mulhsu       s4, s5, sp
                  c.slli       t1, 8
                  srl          t3, zero, s5
                  srli         zero, t6, 56
                  srlw         s4, a6, s2
                  srai         a3, s2, 15
                  slti         s4, t0, -1633
                  c.bnez       a0, 3927f
                  c.addi16sp   sp, 32
                  c.ebreak;c.nop;
                  c.add        s8, a6
                  c.bnez       s1, 3946f
3927:             div          a6, s7, t6
                  mulhu        s9, zero, s0
                  andi         s3, t0, -1609
                  sraw         s1, s6, s6
                  auipc        a3, 833835
                  csrrc        s5, 0x340, s0
                  c.addi16sp   sp, 320
                  csrrs        s8, 0x340, s7
                  c.xor        a1, a0
                  srlw         s7, s3, t2
                  c.addw       a2, s1
                  c.and        a3, a0
                  sub          a5, s8, zero
                  c.xor        a4, a1
                  c.ebreak;c.nop;
                  csrrci       a5, 0x340, 17
                  c.lui        s4, 29
                  remw         a1, t2, s6
                  addw         s9, gp, sp
3946:             slt          s9, t5, a1
                  srai         s7, t2, 31
                  sllw         a1, t5, s4
                  slt          a6, s11, s4
                  div          gp, a3, gp
                  csrrsi       s6, 0x340, 26
                  and          s10, s0, a2
                  auipc        s0, 261316
                  sllw         s10, s3, a2
                  remuw        t4, s8, t5
                  mulhsu       zero, s2, gp
                  c.slli       a4, 24
                  sltu         s7, a2, s6
                  divw         s3, t0, s3
                  slli         s8, a1, 43
                  bne          s0, s7, 3978f
                  rem          a0, gp, s1
                  div          a2, a4, zero
                  c.addiw      s5, 25
                  c.subw       a2, s0
                  csrrw        s1, 0x340, s11
                  subw         a5, tp, a4
                  divu         gp, s10, a2
                  c.or         a5, a0
                  bge          s1, a3, 3990f
                  mulhu        a6, sp, a7
                  auipc        a0, 602209
                  nop
                  sltu         a7, a3, zero
                  srli         s8, s10, 22
                  srliw        a1, a4, 19
                  c.srli       a2, 10
3978:             bge          a1, s5, 3992f
                  mulhsu       ra, a1, a1
                  .4byte 0x00100073 # ebreak
                  c.addi       t1, -1
                  c.lui        t5, 31
                  srlw         s4, a0, a3
                  csrrs        zero, 0x340, s5
                  srliw        s6, gp, 5
                  c.addiw      ra, 21
                  sltu         s9, t2, a4
                  lui          t1, 718683
                  sra          t2, zero, a2
3990:             csrrw        t5, 0x340, s4
                  srl          a3, t5, t6
3992:             c.lui        a0, 26
                  c.sub        a1, a1
                  ori          s5, t0, -273
                  sltiu        s1, s2, -1845
                  bge          ra, a4, 4014f
                  bne          s7, a7, 4001f
                  sllw         t5, t6, s9
                  bne          gp, a7, 4012f
                  srai         t0, s0, 17
4001:             srliw        s10, a4, 22
                  remu         a7, a5, t3
                  mul          s10, s3, s11
                  bne          zero, a3, 4007f
                  c.xor        a0, a3
                  blt          t3, t5, 4024f
4007:             addw         t0, tp, s7
                  c.addi16sp   sp, 112
                  addw         s1, s4, s0
                  c.ebreak;c.nop;
                  lui          ra, 1026330
4012:             c.subw       a2, a4
                  beq          s6, t3, 4032f
4014:             c.subw       a1, a2
                  c.srli       a3, 18
                  c.lui        t0, 12
                  addw         gp, s2, s5
                  c.sub        a3, a1
                  lui          t1, 1029828
                  sltiu        a4, tp, 1687
                  auipc        zero, 375062
                  beq          a1, s7, 4035f
                  slli         s8, t3, 29
4024:             bne          t1, s7, 4031f
                  slti         s7, s6, -1992
                  sllw         a4, t4, s1
                  c.and        a5, a0
                  xor          s2, a7, t2
                  bgeu         s6, a5, 4046f
                  srli         sp, s11, 31
4031:             c.addi4spn   s1, sp, 240
4032:             csrrci       a0, 0x340, 24
                  srai         ra, s11, 44
                  c.nop
4035:             bgeu         a1, a5, 4045f
                  fence
                  c.and        a2, s1
                  blt          a2, a6, 4056f
                  sllw         s6, s4, zero
                  and          s10, t6, t0
                  c.addi4spn   s1, sp, 544
                  mulh         s2, tp, a3
                  remu         t2, a6, a7
                  slliw        s2, s11, 1
4045:             c.ebreak;c.nop;
4046:             csrrwi       t0, 0x340, 29
                  mul          s4, s10, s9
                  sltu         s7, s0, ra
                  and          s0, a7, s2
                  .4byte 0x00100073 # ebreak
                  csrrsi       s10, 0x340, 11
                  xori         s3, t6, 400
                  slli         s1, a5, 35
                  srl          s2, s5, s8
                  divuw        a4, t1, zero
4056:             c.srli       a4, 28
                  c.or         a5, a4
                  srli         s10, t3, 22
                  and          sp, a6, s3
                  c.lui        a4, 30
                  .4byte 0x00100073 # ebreak
                  csrrci       a1, 0x340, 0
                  mulw         t5, a1, t1
                  la           sp, region_0+1454 #start riscv_hazard_instr_stream_0
                  sb           t1, -13(sp)
                  lb           t4, 5(sp)
                  and          s8, t4, s5
                  lbu          t4, -16(sp)
                  lh           zero, 2(sp)
                  srl          a4, t4, t1
                  csrrci       s8, 0x340, 22
                  lh           t1, -2(sp)
                  mulh         t4, s5, a4
                  lh           t4, -16(sp)
                  sllw         s5, s5, t4
                  lb           s5, 7(sp)
                  srliw        s8, t4, 3
                  lb           s5, 1(sp)
                  lbu          t1, -7(sp)
                  lbu          t1, -13(sp)
                  lb           t1, -13(sp)
                  lb           t1, -11(sp)
                  lhu          s5, -8(sp)
                  csrrc        s5, 0x340, a4
                  c.and        a4, a4
                  c.addi       s5, 3
                  sh           s5, -2(sp)
                  addw         t1, zero, zero
                  lbu          s5, -4(sp)
                  sra          a4, a4, t4
                  sw           t4, 2(sp)
                  sb           t4, 1(sp)
                  lbu          s5, 13(sp)
                  lw           t1, 2(sp)
                  lbu          a4, 8(sp)
                  subw         a4, s8, s5
                  c.srli       a4, 9
                  lhu          s8, -2(sp)
                  c.andi       a4, 23
                  lb           zero, 3(sp)
                  slt          t4, t1, s8
                  lbu          s5, -3(sp) #end riscv_hazard_instr_stream_0
                  c.ebreak;c.nop;
                  beq          s8, t4, 4068f
                  srlw         s2, a5, s11
                  c.add        s4, s2
4068:             c.addi4spn   s0, sp, 32
                  c.srli       s1, 25
                  xor          a6, ra, s6
                  fence
                  mul          s7, t5, a0
                  mulw         a2, t5, a1
                  srli         s4, s4, 30
                  mul          zero, a4, s1
                  slliw        zero, s11, 18
                  xori         s6, tp, 803
                  sltiu        zero, ra, 103
                  addi         s6, t1, -665
                  mulw         s7, a5, s9
                  c.nop
                  c.sub        a0, s0
                  add          t5, s5, a3
                  bgeu         t1, s11, 4103f
                  .4byte 0x00100073 # ebreak
                  c.lui        ra, 13
                  bgeu         s10, a2, 4104f
                  csrrsi       s6, 0x340, 17
                  andi         t3, s2, 1043
                  xori         t2, s11, -81
                  mulhsu       t1, a4, t6
                  remu         a6, a1, s4
                  c.andi       s0, -1
                  c.sub        a0, s0
                  mulw         a2, a0, gp
                  csrrsi       s2, 0x340, 0
                  sra          a7, t1, t2
                  c.srai       s1, 20
                  addiw        s4, sp, 1050
                  subw         s6, s6, a0
                  sltu         t3, tp, ra
                  csrrw        t1, 0x340, sp
4103:             divu         a3, s10, sp
4104:             addw         a0, s5, s7
                  c.addiw      t3, 10
                  srli         a3, gp, 44
                  divuw        sp, gp, tp
                  sraw         s9, s9, t2
                  c.srli       a1, 28
                  beq          tp, t3, 4126f
                  ori          a1, a1, 1228
                  mul          t3, tp, s8
                  addi         t5, s4, -2008
                  c.srai       a5, 17
                  mulh         t4, s7, t1
                  sllw         a3, s10, s2
                  c.mv         s1, a6
                  andi         t0, a4, -1439
                  sraw         t2, s4, sp
                  c.srli       s0, 4
                  add          s5, t6, a0
                  sraiw        t5, s3, 11
                  sraw         s6, t2, a1
                  c.add        t4, s7
                  bne          tp, s3, 4133f
4126:             ori          s0, t1, 1852
                  c.beqz       a0, 4140f
                  sub          a5, s11, s11
                  csrrc        s9, 0x340, s1
                  sltiu        t1, s9, -876
                  c.subw       a0, a4
                  divu         s7, s1, s5
4133:             beq          a3, a5, 4146f
                  auipc        s8, 886463
                  sraw         s10, s9, gp
                  csrrwi       t0, 0x340, 21
                  sltiu        t2, s8, 1791
                  .4byte 0x00100073 # ebreak
                  xori         t4, s8, 1323
4140:             c.addi4spn   s1, sp, 720
                  c.addiw      t0, 28
                  srai         a2, s1, 41
                  sllw         s5, a3, a7
                  bge          s6, ra, 4149f
                  rem          s3, a0, t0
4146:             sraw         s5, s2, s10
                  mulw         s6, gp, a1
                  csrrsi       t3, 0x340, 0
4149:             sub          ra, s5, s8
                  sraiw        s2, zero, 17
                  addw         s10, t2, a7
                  bgeu         t2, a7, 4156f
                  and          ra, a0, s1
                  auipc        t2, 35001
                  srlw         s0, t4, t3
4156:             sllw         t4, t1, s9
                  rem          s7, a5, s10
                  csrrs        a1, 0x340, ra
                  mul          s2, s8, s4
                  c.beqz       a0, 4168f
                  divuw        s3, t1, a6
                  add          a4, gp, s3
                  mulw         t3, s0, a5
                  csrrw        s0, 0x340, s8
                  c.subw       a3, s1
                  c.and        a2, s0
                  c.addi       a7, 8
4168:             addi         a4, t4, 415
                  sub          zero, s5, a4
                  addi         gp, s5, 1701
                  sltu         a4, ra, tp
                  auipc        t5, 207690
                  csrrs        a5, 0x340, t0
                  xor          t3, s11, s7
                  fence
                  subw         s4, a1, t5
                  slt          s2, t3, a3
                  addiw        a0, t4, 726
                  addi         s1, t1, -1249
                  c.addi       ra, 27
                  lui          t5, 1004290
                  bgeu         t1, t2, 4195f
                  or           a7, s0, s11
                  or           a2, t2, s1
                  sllw         a1, sp, gp
                  addi         ra, s3, -878
                  rem          t5, t0, tp
                  srlw         t0, t5, a4
                  slti         s7, a2, -1311
                  slliw        t3, a6, 14
                  slli         t4, a7, 2
                  mulhsu       t4, a0, s6
                  c.sub        s0, a5
                  c.add        s3, a5
4195:             addi         s3, s2, 949
                  c.sub        a1, a2
                  bge          gp, gp, 4201f
                  sraw         s2, s3, s8
                  c.sub        s0, a4
                  c.nop
4201:             divu         s1, s6, a4
                  slliw        a7, s6, 13
                  rem          s2, s6, s8
                  addw         s3, zero, t2
                  mulhsu       zero, s8, ra
                  nop
                  srliw        a2, s10, 10
                  c.addi       a4, 3
                  sltiu        s8, s11, 866
                  c.xor        a4, s1
                  ori          a5, a5, -911
                  sra          t1, tp, gp
                  addiw        a4, a3, -329
                  slt          s4, s3, a2
                  sllw         s0, s4, s5
                  c.sub        a0, a1
                  csrrw        t5, 0x340, a1
                  csrrc        a3, 0x340, a4
                  c.addiw      s3, 25
                  csrrwi       s5, 0x340, 18
                  sraiw        s5, a1, 8
                  add          s0, gp, s10
                  csrrci       s9, 0x340, 3
                  nop
                  c.ebreak;c.nop;
                  xori         s8, s3, 590
                  c.sub        a1, a0
                  c.ebreak;c.nop;
                  addi         s4, a2, 1544
                  csrrwi       zero, 0x340, 5
                  c.sub        a4, a4
                  divw         s10, s1, a7
                  c.slli       s4, 11
                  c.srli       a2, 21
                  c.li         s1, -1
                  add          s10, s5, s2
                  c.srai       a5, 22
                  srli         zero, t2, 5
                  c.addi       s1, -1
                  subw         ra, s5, a7
                  sraiw        s6, s5, 31
                  csrrsi       zero, 0x340, 31
                  csrrci       s5, 0x340, 0
                  blt          ra, s8, 4258f
                  sllw         a5, t0, s0
                  mulw         a2, t4, t0
                  add          sp, t4, s1
                  mulw         s6, s9, s2
                  c.mv         t1, t0
                  c.slli       t2, 9
                  auipc        t1, 227941
                  sra          t3, gp, a0
                  andi         s10, s4, -172
                  ori          a0, a2, -1526
                  bge          s2, t0, 4271f
                  c.addiw      s8, 29
                  csrrsi       t0, 0x340, 0
4258:             srl          s9, s4, s4
                  remw         a3, a4, t3
                  addw         a1, t0, s6
                  divw         t0, sp, sp
                  c.subw       s0, s1
                  bne          a2, t5, 4282f
                  add          a1, s1, s3
                  srlw         s3, s5, t2
                  csrrw        t4, 0x340, s1
                  divuw        a3, s9, s10
                  c.srai       s0, 23
                  remu         sp, a6, t0
                  or           a3, t0, s2
4271:             mulhu        t5, t6, s0
                  c.xor        a4, s1
                  sll          sp, s4, s9
                  ori          s10, a3, -103
                  bne          s7, a6, 4289f
                  c.bnez       a3, 4296f
                  sltu         s1, a6, t0
                  lui          a5, 621582
                  divu         ra, s5, t1
                  and          s6, s2, zero
                  c.addi16sp   sp, -16
4282:             div          t4, t4, t3
                  csrrci       a5, 0x340, 0
                  sllw         a4, s2, s4
                  rem          s6, s2, a2
                  sub          zero, tp, t0
                  div          ra, s5, t0
                  csrrw        t2, 0x340, s5
4289:             c.ebreak;c.nop;
                  and          s6, a3, s9
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  bltu         sp, s3, 4303f
                  sltiu        t0, a3, 1860
                  bltu         s5, a5, 4298f
4296:             c.subw       a1, a1
                  c.nop
4298:             addw         s2, a4, sp
                  csrrw        a3, 0x340, s2
                  slliw        s10, gp, 7
                  sltiu        a5, s1, -807
                  addiw        t3, zero, 90
4303:             c.li         a1, -1
                  sra          s6, s1, s7
                  c.nop
                  beq          s10, s7, 4323f
                  mulhu        zero, s0, t6
                  c.li         a7, -1
                  c.addi       s9, 3
                  addw         sp, a4, t0
                  fence.i
                  blt          s9, gp, 4319f
                  c.srli       a3, 6
                  csrrci       zero, 0x340, 11
                  and          s5, s9, a5
                  c.slli       sp, 15
                  c.addiw      t5, -1
                  nop
4319:             c.addi       t4, -1
                  beq          s0, t1, 4340f
                  andi         s10, a5, -1907
                  srlw         s7, ra, ra
4323:             csrrci       a1, 0x340, 8
                  bne          s11, s9, 4344f
                  c.addi16sp   sp, 272
                  subw         t1, t0, a2
                  c.li         a7, 23
                  slti         a2, t2, 775
                  lui          a2, 116957
                  c.add        gp, t2
                  xor          t1, s5, a4
                  divw         t2, t1, s1
                  subw         sp, s2, s4
                  c.addiw      s6, -1
                  mulh         a0, a4, s8
                  sllw         s9, tp, a1
                  divu         s9, tp, s11
                  c.beqz       a5, 4356f
                  xori         gp, sp, 874
4340:             and          s7, a6, zero
                  sll          s9, s11, s9
                  divu         s3, s7, zero
                  lui          s3, 921641
4344:             srai         a0, t2, 0
                  c.nop
                  sll          a0, sp, t5
                  c.andi       s1, 20
                  c.addi4spn   a5, sp, 624
                  sll          a5, t2, s10
                  fence
                  sra          t3, s3, t0
                  .4byte 0x00100073 # ebreak
                  sltiu        a5, s5, -1758
                  bge          t1, zero, 4372f
                  csrrs        s1, 0x340, s2
4356:             sltu         s0, t5, a0
                  blt          a7, gp, 4375f
                  csrrsi       s2, 0x340, 5
                  c.and        a0, a3
                  c.add        a7, t3
                  remu         s7, s5, t1
                  csrrw        s10, 0x340, s4
                  sltu         a4, a6, s4
                  mulh         ra, s3, t3
                  blt          s8, t5, 4367f
                  sub          a6, t0, t4
4367:             c.and        a3, s0
                  c.addiw      t1, 20
                  ori          s8, a2, 1924
                  c.nop
                  srliw        a7, t1, 15
4372:             rem          t1, a1, a7
                  c.lui        s9, 5
                  bltu         a1, s4, 4379f
4375:             c.srai       a4, 14
                  c.addi4spn   a1, sp, 848
                  sltu         t0, s9, s3
                  add          t0, s10, t6
4379:             sll          a5, s1, a4
                  sltiu        s1, s1, -1748
                  mulw         a3, s4, a3
                  csrrc        a1, 0x340, s5
                  bgeu         s4, t3, 4399f
                  c.bnez       a5, 4401f
                  mul          s8, a2, t5
                  nop
                  rem          a0, t2, s6
                  c.srli       s1, 25
                  xor          s1, gp, tp
                  srli         a6, a1, 43
                  c.addw       s0, a4
                  csrrci       s3, 0x340, 0
                  blt          s0, s1, 4412f
                  sltiu        s4, a2, -561
                  sltu         s6, a0, s3
                  sub          s1, s7, sp
                  c.addw       s0, a3
                  addw         s5, s9, gp
4399:             xor          t0, t6, t2
                  sub          s9, a7, tp
4401:             addw         t2, zero, s8
                  c.subw       a1, a5
                  xor          a7, a0, a6
                  slti         s4, s11, 300
                  rem          t3, s3, s2
                  c.andi       a2, -1
                  auipc        s8, 173281
                  auipc        s3, 749318
                  srai         s1, zero, 29
                  remuw        t3, s8, t1
                  c.beqz       a4, 4429f
4412:             xori         s9, a6, 362
                  c.subw       a0, s0
                  xori         zero, s5, -951
                  div          sp, a6, s1
                  c.and        s0, a4
                  c.slli       a4, 19
                  csrrci       a2, 0x340, 20
                  divw         a3, s4, a3
                  c.andi       a0, 14
                  remw         a1, a2, s9
                  slli         ra, s7, 4
                  mulhu        a6, s9, s9
                  mul          s8, s9, s7
                  srai         s1, a2, 59
                  csrrc        s8, 0x340, a1
                  c.ebreak;c.nop;
                  bltu         tp, s7, 4444f
4429:             sraiw        a4, t1, 2
                  bltu         s7, s3, 4435f
                  lui          a3, 462585
                  divuw        s9, t1, t2
                  divuw        s8, t2, t0
                  c.nop
4435:             remw         t0, ra, s10
                  auipc        a6, 1029611
                  c.srai       a2, 8
                  c.slli       t4, 27
                  remuw        zero, a4, s2
                  c.srli       s0, 9
                  remu         s1, s7, a6
                  addw         a4, zero, sp
                  mulw         a6, ra, a7
4444:             c.xor        a4, a1
                  sltu         zero, s6, a2
                  remu         a4, gp, t1
                  fence.i
                  c.bnez       a1, 4464f
                  andi         t0, s10, -850
                  c.addi       s4, -1
                  c.addi4spn   a3, sp, 992
                  c.ebreak;c.nop;
                  srliw        a5, s8, 10
                  bgeu         a2, a6, 4456f
                  c.or         a0, a5
4456:             rem          a4, s1, a7
                  c.srai       a2, 27
                  div          s7, s8, t5
                  srliw        s10, ra, 17
                  or           t1, a7, s1
                  xori         gp, gp, -1813
                  c.srai       a3, 25
                  sub          s6, t6, t0
4464:             and          a6, gp, s5
                  remu         s2, s1, s6
                  fence
                  c.mv         s8, a4
                  c.add        a3, s10
                  divw         t0, s4, a4
                  bne          s9, s1, 4478f
                  slliw        sp, s3, 24
                  mulh         t3, sp, s2
                  or           s0, a5, sp
                  c.slli       ra, 28
                  srl          ra, t3, t6
                  beq          a3, a2, 4486f
                  c.bnez       a5, 4485f
4478:             csrrs        s9, 0x340, s9
                  c.beqz       a4, 4497f
                  sll          s10, s5, gp
                  addi         s3, s0, 1563
                  add          gp, t6, t6
                  rem          s1, s4, a5
                  bge          gp, t5, 4487f
4485:             fence.i
4486:             fence
4487:             mulhu        a2, a2, a5
                  .4byte 0x00100073 # ebreak
                  c.xor        a5, a0
                  csrrs        s5, 0x340, s5
                  div          a6, s10, t1
                  slt          s1, a6, t3
                  div          zero, s3, t5
                  and          t3, t0, a5
                  c.addi4spn   a1, sp, 816
                  c.and        a4, a4
4497:             .4byte 0x00100073 # ebreak
                  fence.i
                  sub          a5, a6, a1
                  c.srli       a1, 11
                  blt          t3, t1, 4521f
                  c.beqz       s0, 4519f
                  sub          s0, zero, a3
                  bltu         s4, t0, 4517f
                  mulhu        s4, zero, t0
                  sllw         s8, a1, s4
                  mulhsu       a0, s11, gp
                  divw         ra, t6, s10
                  c.bnez       s1, 4525f
                  sra          a4, gp, t6
                  andi         a0, s8, -1834
                  mulh         t1, a3, t3
                  c.mv         s1, t1
                  addw         a0, t0, s8
                  sltiu        s10, a3, 419
                  c.andi       a0, 9
4517:             sub          a5, gp, a3
                  xori         s10, tp, -197
4519:             slliw        s5, sp, 30
                  remw         a3, a7, s3
4521:             srlw         sp, zero, s4
                  mul          s4, s6, s4
                  divuw        s1, t3, sp
                  mul          t1, a3, a2
4525:             addw         s7, s1, t4
                  c.or         a5, a3
                  srliw        ra, a2, 12
                  csrrw        s1, 0x340, a2
                  srl          t1, s7, t6
                  c.addw       a1, s0
                  div          s6, a3, a4
                  c.lui        s10, 11
                  sraw         a5, s8, s3
                  slt          t5, ra, s8
                  remu         s9, t0, t3
                  c.li         a4, -1
                  bgeu         a3, sp, 4541f
                  and          a3, t1, ra
                  beq          a7, t2, 4559f
                  mulw         s3, t0, a4
4541:             slli         a4, a7, 11
                  c.bnez       s1, 4555f
                  mulh         a0, s8, s7
                  xor          t5, t0, t4
                  c.addi       ra, 28
                  c.sub        a3, s0
                  c.addiw      s2, 1
                  sltiu        gp, s9, 530
                  sltu         a3, a1, sp
                  srlw         t5, t3, tp
                  .4byte 0x00100073 # ebreak
                  sra          zero, a5, s5
                  c.bnez       s1, 4556f
                  csrrwi       s5, 0x340, 15
4555:             or           zero, a1, a3
4556:             c.and        a4, a5
                  srl          t2, s5, t0
                  c.or         a2, a2
4559:             csrrw        s1, 0x340, a0
                  ori          gp, s9, -1827
                  divuw        s1, ra, t6
                  c.mv         t2, a4
                  div          s1, s0, t1
                  c.and        a2, a0
                  srlw         s0, t6, a2
                  slti         gp, gp, 1023
                  c.srai       a3, 2
                  divuw        s5, t2, s4
                  addi         s6, a6, 2030
                  auipc        s10, 77121
                  addiw        a3, tp, -1932
                  c.addi       t0, 13
                  mul          s8, s8, a6
                  bge          s6, a4, 4587f
                  c.beqz       a1, 4592f
                  csrrwi       a7, 0x340, 12
                  remu         t3, t0, s1
                  csrrsi       s1, 0x340, 8
                  c.subw       a2, a2
                  slli         a4, s10, 29
                  slliw        a7, s1, 21
                  ori          s9, a0, 624
                  addiw        a0, s10, -782
                  c.addi       t3, 22
                  csrrci       t4, 0x340, 20
                  or           s2, s2, t6
4587:             addw         sp, a5, s6
                  srl          gp, s1, s2
                  sub          a0, tp, a7
                  c.mv         s3, t5
                  fence
4592:             remuw        gp, a7, a4
                  addw         a3, a2, a6
                  auipc        s3, 730746
                  sraw         a2, s11, a6
                  add          s1, a4, sp
                  divw         s4, a3, s10
                  addi         s0, gp, 56
                  beq          s0, zero, 4606f
                  c.beqz       a5, 4619f
                  c.srli       a1, 11
                  c.addi4spn   a3, sp, 688
                  c.or         a2, a3
                  c.beqz       a2, 4608f
                  sllw         a2, t5, s3
4606:             c.srai       a2, 4
                  c.subw       a2, a1
4608:             c.addi       ra, 7
                  addw         a1, s0, s6
                  c.beqz       a1, 4630f
                  ori          t0, t6, -84
                  subw         a0, gp, a3
                  sra          zero, a7, a3
                  and          gp, s10, s10
                  c.nop
                  csrrw        t2, 0x340, t0
                  .4byte 0x00100073 # ebreak
                  srl          s0, s6, t2
4619:             c.mv         a6, t1
                  addw         s5, a6, gp
                  sllw         zero, sp, t1
                  remw         a2, gp, s6
                  mulhsu       ra, s5, t6
                  c.addiw      sp, 26
                  remu         a2, a3, a4
                  c.addw       a2, a3
                  fence.i
                  c.ebreak;c.nop;
                  csrrw        s9, 0x340, a5
4630:             mulhu        s0, zero, s3
                  c.or         s1, s0
                  csrrs        a1, 0x340, t2
                  remw         s5, s10, s1
                  c.bnez       a2, 4652f
                  c.addw       a2, s1
                  la           s3, region_0+1819 #start load_store_instr_stream_4
                  la           s10, region_0+447 #start load_store_instr_stream_1
                  la           s9, region_0+756 #start load_store_instr_stream_3
                  la           a5, region_0+1823 #start load_store_instr_stream_2
                  lb           s0, -16(a5)
                  lb           s1, -79(s9)
                  la           t0, region_0+111 #start load_store_instr_stream_0
                  lbu          s5, 12(s10)
                  lb           t5, -18(t0)
                  lbu          s0, 48(t0)
                  ld           s7, -7(s10)
                  lb           t2, 10(s9)
                  lb           s5, -23(s3)
                  lb           gp, -7(s10)
                  lbu          s5, -15(s9)
                  sb           s7, -34(a5)
                  sh           tp, 66(s9)
                  lw           s0, 5(s10)
                  lh           s1, 43(t0)
                  sb           gp, -24(a5)
                  lbu          s7, -246(s9)
                  lb           a2, -42(s3)
                  sb           gp, -24(s9)
                  lw           s7, -11(s10)
                  sb           ra, -8(s3)
                  lbu          zero, 58(s3)
                  sb           t3, 43(a5)
                  sb           s3, -153(s9)
                  sh           t3, 35(t0)
                  lwu          a1, 21(s3)
                  lbu          a0, -57(s9) #end load_store_instr_stream_3
                  sb           s2, 46(s3) #end load_store_instr_stream_4
                  sb           t6, 43(a5) #end load_store_instr_stream_2
                  sb           s7, 8(s10) #end load_store_instr_stream_1
                  lw           s6, 25(t0) #end load_store_instr_stream_0
                  subw         a0, t1, a1
                  slli         s9, a3, 12
                  srlw         s2, t5, t1
                  divw         a1, tp, a5
                  subw         t2, tp, s0
                  beq          s3, a4, 4655f
                  add          sp, s6, s11
                  c.and        a0, a1
                  srliw        s8, t3, 5
                  c.xor        a2, a5
                  c.subw       a5, a4
                  c.xor        a5, a3
                  sub          a0, t3, tp
                  c.addi4spn   s1, sp, 688
                  srai         a5, t3, 47
                  c.or         a1, s0
4652:             beq          tp, s2, 4657f
                  csrrsi       s10, 0x340, 0
                  subw         s10, t3, s6
4655:             sllw         s1, s2, s8
                  c.ebreak;c.nop;
4657:             c.xor        s1, s1
                  divu         a4, t5, a7
                  sub          a0, t4, zero
                  c.nop
                  c.addi16sp   sp, 352
                  or           a1, gp, s10
                  beq          s10, s4, 4677f
                  csrrsi       s6, 0x340, 4
                  sll          sp, s4, t5
                  srlw         s8, a3, s1
                  sraw         s6, a2, a6
                  mul          s8, s8, s6
                  srliw        ra, t4, 15
                  bltu         a0, sp, 4687f
                  remuw        s10, t4, s4
                  csrrsi       s8, 0x340, 0
                  slli         s5, ra, 46
                  c.addi       gp, -1
                  srai         s2, sp, 27
                  addiw        zero, s1, 510
4677:             c.mv         gp, a5
                  bgeu         a1, s3, 4686f
                  srlw         a7, t6, a7
                  c.addi16sp   sp, 480
                  c.add        s8, t6
                  mulh         s6, t0, a2
                  c.li         s8, -1
                  bne          s8, gp, 4689f
                  bgeu         s10, zero, 4701f
4686:             addi         t2, t5, -1163
4687:             slti         t2, s8, -1429
                  rem          a5, t4, s3
4689:             srlw         s7, s3, a4
                  sra          t5, s1, s0
                  c.ebreak;c.nop;
                  srl          t2, s4, a5
                  c.srai       s1, 12
                  c.and        s0, s0
                  addiw        sp, sp, 1673
                  c.addiw      s4, -1
                  csrrsi       t3, 0x340, 2
                  or           a5, t0, s11
                  c.srli       a3, 4
                  mulh         a5, a0, s3
4701:             .4byte 0x00100073 # ebreak
                  xori         ra, s2, 1392
                  mulw         t1, t4, ra
                  beq          gp, s7, 4717f
                  .4byte 0x00100073 # ebreak
                  c.lui        s9, 1
                  blt          zero, a2, 4724f
                  or           gp, t0, s11
                  slt          s10, s2, a0
                  bgeu         sp, t5, 4714f
                  c.srai       a5, 22
                  add          s9, s10, s0
                  divuw        s0, s9, a2
4714:             c.subw       a0, a5
                  rem          a2, s8, s3
                  c.addiw      s4, 11
4717:             lui          s4, 328281
                  fence.i
                  c.addi16sp   sp, -16
                  addi         a5, tp, 387
                  mulw         s8, s2, t4
                  srl          s5, a1, tp
                  slt          a4, a1, zero
4724:             c.slli       s6, 2
                  fence
                  c.slli       t1, 5
                  divu         a1, ra, s5
                  andi         s5, a5, 1232
                  sub          s10, a3, ra
                  sraiw        zero, s5, 17
                  fence
                  c.andi       a2, 4
                  c.xor        s0, a0
                  srlw         s8, a3, a5
                  ori          t5, a6, 795
                  mulw         t5, s10, t2
                  c.beqz       a2, 4753f
                  csrrwi       a5, 0x340, 6
                  c.addi       s4, 27
                  remw         a5, a5, s8
                  csrrw        a4, 0x340, a4
                  remw         s4, s2, a4
                  sll          a3, s9, s1
                  c.beqz       a0, 4760f
                  slli         a4, tp, 6
                  slt          a4, s8, a3
                  xor          a6, s7, s3
                  andi         gp, a6, -789
                  srlw         t1, t2, s10
                  srliw        s9, zero, 24
                  c.addi16sp   sp, 80
                  div          s2, s8, t4
4753:             srliw        a5, a0, 18
                  c.and        a3, s0
                  remw         a7, a4, t3
                  c.addw       a0, a5
                  .4byte 0x00100073 # ebreak
                  bgeu         s1, s5, 4771f
                  add          t5, t1, a1
4760:             slti         ra, s3, -1726
                  mulw         s2, t6, s6
                  rem          s10, t5, t4
                  c.andi       s0, 0
                  c.slli       a0, 11
                  remuw        s6, s10, s6
                  sraw         a0, a6, t0
                  c.bnez       a1, 4770f
                  sllw         s6, gp, sp
                  sll          a7, t2, s8
4770:             divu         s10, gp, a4
4771:             srl          a4, t4, tp
                  mulh         t5, t3, a6
                  sub          gp, tp, t1
                  slliw        s5, s6, 28
                  divuw        s9, zero, s11
                  srliw        s7, a5, 14
                  c.add        s8, t1
                  csrrw        t2, 0x340, t0
                  srai         s6, t6, 15
                  blt          tp, t3, 4799f
                  fence
                  xori         a3, zero, 1456
                  c.ebreak;c.nop;
                  csrrci       a3, 0x340, 0
                  csrrci       s7, 0x340, 0
                  c.and        a0, s0
                  srl          a3, s9, sp
                  mulw         s7, s9, t2
                  addw         s6, sp, zero
                  c.xor        a5, s0
                  xori         a2, s2, -1920
                  fence.i
                  mul          s7, s6, s9
                  remuw        t3, a0, t4
                  c.lui        s9, 15
                  mulh         t0, tp, t4
                  csrrci       s10, 0x340, 0
                  sltu         a5, t6, t3
4799:             addi         s1, t4, -907
                  c.sub        a3, a5
                  c.li         s0, -1
                  addi         t4, s7, -699
                  fence.i
                  c.beqz       a5, 4824f
                  srli         a0, s10, 5
                  c.srli       a2, 28
                  c.bnez       a5, 4820f
                  xori         t4, t0, 1484
                  c.addi16sp   sp, 96
                  lui          s8, 509599
                  auipc        t3, 324973
                  sub          s5, t3, s3
                  srli         a5, t1, 44
                  srlw         s4, s7, s6
                  subw         a7, t2, t6
                  srliw        t4, a6, 29
                  sltu         ra, zero, a2
                  csrrci       s9, 0x340, 0
                  addw         s7, s4, a1
4820:             remu         t5, t5, a0
                  c.sub        a1, a1
                  c.ebreak;c.nop;
                  mul          gp, t5, sp
4824:             mulhsu       s5, t2, a0
                  .4byte 0x00100073 # ebreak
                  c.srai       a0, 9
                  slli         t5, s9, 18
                  c.bnez       a1, 4846f
                  mulh         s3, s10, s0
                  fence
                  c.xor        a1, a3
                  xor          ra, s1, t2
                  c.andi       a2, -1
                  c.lui        s10, 21
                  c.addw       s0, a1
                  c.beqz       a5, 4850f
                  slliw        t2, t2, 27
                  c.beqz       a2, 4848f
                  ori          a5, s10, -349
                  sraiw        ra, s4, 17
                  c.li         s9, -1
                  srli         a1, t1, 44
                  sll          a2, s3, s7
                  csrrs        zero, 0x340, a4
                  c.slli       s4, 26
4846:             srli         a0, a2, 40
                  csrrwi       a0, 0x340, 4
4848:             c.addiw      t1, 31
                  or           t3, tp, t2
4850:             remu         s2, a3, t4
                  c.addi16sp   sp, 192
                  blt          a3, s3, 4866f
                  srliw        s3, sp, 0
                  andi         s6, s0, -1624
                  csrrci       s10, 0x340, 23
                  and          gp, a3, sp
                  c.sub        a0, a2
                  sllw         s3, a7, s8
                  remuw        a4, gp, t6
                  sltiu        t3, a1, 775
                  addi         s6, ra, 1163
                  c.srli       s0, 15
                  nop
                  auipc        s6, 249348
                  xor          t4, s6, s10
4866:             .4byte 0x00100073 # ebreak
                  csrrw        t3, 0x340, t5
                  slti         s6, s4, 1396
                  la           t5, sub_1
                  c.ebreak;c.nop;
                  or           s2, tp, s4
                  srliw        sp, t5, 18
                  addi         t5, t5, -1009
                  divu         t0, a2, s3
                  rem          s5, a6, s11
                  remw         s10, ra, s7
                  mulhsu       t4, a3, s4
                  mulhu        s1, s5, t0
                  bge          a4, a5, main_j2 #branch to jump instr
                  remuw        a2, s8, s9
                  c.sub        a5, a4
main_j2:          jalr         gp, t5, 1009 #jump main -> sub_1
                  sraw         a3, a7, s6
                  c.nop
                  c.slli       s3, 9
                  sll          s4, s9, zero
                  bge          s2, s11, 4890f
                  mul          zero, s8, a2
                  slti         s8, a0, -601
                  fence
                  c.addiw      t3, -1
                  ori          t4, a1, -1427
                  csrrwi       a2, 0x340, 1
                  ori          sp, tp, 627
                  c.andi       a1, -1
                  divuw        s2, t1, ra
                  bne          zero, t0, 4903f
                  xor          t3, s2, sp
                  srl          gp, s6, gp
                  mulh         s7, sp, t1
                  slti         t2, a1, 1536
                  c.sub        a3, a5
                  sra          s8, tp, a2
4890:             ori          gp, tp, 1841
                  div          a7, s4, t2
                  c.addw       s0, a1
                  srl          s3, s5, s3
                  c.ebreak;c.nop;
                  addw         s4, s3, a2
                  csrrs        t3, 0x340, a7
                  divuw        t2, s11, a4
                  beq          s4, s6, 4901f
                  bne          t2, a6, 4907f
                  srli         s9, a4, 17
4901:             c.and        s0, a5
                  add          t5, s3, t5
4903:             mulhu        s5, s6, gp
                  sltu         t5, s8, a0
                  xor          s10, t1, a3
                  c.addiw      a4, -1
4907:             addw         a6, s6, sp
                  divw         gp, s10, s6
                  sraiw        s8, t6, 7
                  c.mv         s6, s0
                  sltiu        s0, s4, -1068
                  divw         s0, t4, ra
                  and          s9, t1, a3
                  or           s3, s9, a7
                  divw         s0, a1, a2
                  mulhu        s10, a7, zero
                  bge          a6, t1, 4935f
                  auipc        ra, 530664
                  .4byte 0x00100073 # ebreak
                  xor          s9, s9, sp
                  slliw        a7, a2, 9
                  c.xor        a2, a3
                  or           zero, a3, s3
                  rem          ra, a3, s7
                  addw         ra, a7, a1
                  c.beqz       s0, 4930f
                  beq          s3, ra, 4944f
                  c.sub        a4, a3
                  mul          a4, t3, s5
4930:             addw         t4, s7, a2
                  bne          a5, a6, 4950f
                  sltu         s3, a3, s10
                  and          t4, a6, tp
                  .4byte 0x00100073 # ebreak
4935:             subw         s2, a0, s4
                  mulhsu       a1, tp, t0
                  bge          gp, s1, 4944f
                  addi         s8, s3, 579
                  srai         t4, zero, 10
                  slli         s6, s4, 63
                  c.bnez       a3, 4961f
                  remuw        a3, s3, sp
                  c.ebreak;c.nop;
4944:             c.srai       a4, 9
                  slli         zero, t6, 55
                  c.nop
                  c.addi4spn   a5, sp, 128
                  div          a6, s4, t4
                  bltu         a1, s10, 4967f
4950:             divu         a4, t0, s9
                  csrrs        s3, 0x340, tp
                  slliw        s4, sp, 31
                  mulhsu       a1, t2, s1
                  csrrci       s0, 0x340, 16
                  csrrs        s8, 0x340, tp
                  nop
                  c.srai       a2, 12
                  c.or         a3, a0
                  c.slli       s8, 26
                  sub          ra, s3, a1
4961:             slti         zero, a0, -1460
                  c.addi       s5, 4
                  c.bnez       s1, 4965f
                  c.ebreak;c.nop;
4965:             srliw        t2, s0, 6
                  slliw        t1, s8, 26
4967:             c.andi       s0, 24
                  ori          t2, s3, 465
                  xori         a1, s4, 1952
                  c.mv         a3, a1
                  csrrs        gp, 0x340, s10
                  addiw        sp, t6, 252
                  addiw        s1, s0, -268
                  divw         t5, a1, s10
                  c.slli       gp, 5
                  addiw        ra, a1, -1292
                  .4byte 0x00100073 # ebreak
                  andi         a1, a6, 445
                  c.lui        gp, 13
                  c.add        t0, s11
                  mulhu        s10, a6, t6
                  sub          t4, t6, a5
                  fence.i
                  bge          a2, t2, 4989f
                  remuw        a1, a1, s10
                  mulw         zero, s5, s3
                  ori          s5, s4, 963
                  bne          a4, s6, 5005f
4989:             csrrs        s1, 0x340, zero
                  divuw        ra, s1, a5
                  c.bnez       a4, 5011f
                  fence.i
                  xor          s10, t3, zero
                  srai         a2, sp, 21
                  c.and        s1, a4
                  ori          a0, tp, -1882
                  .4byte 0x00100073 # ebreak
                  addi         s7, s11, -81
                  blt          zero, s8, 5015f
                  c.srai       a1, 21
                  divw         a5, a0, s7
                  c.li         t4, 5
                  sub          s10, a3, sp
                  sll          s7, s6, t3
5005:             mul          a2, gp, t6
                  .4byte 0x00100073 # ebreak
                  ori          s7, s11, -1898
                  c.bnez       a2, 5016f
                  c.beqz       a3, 5023f
                  c.nop
5011:             sll          s4, s11, s6
                  slt          s8, a5, s4
                  c.nop
                  or           s9, s7, t2
5015:             c.nop
5016:             slti         s1, a4, 1
                  c.addi4spn   a1, sp, 368
                  csrrsi       a3, 0x340, 5
                  remw         t2, a1, gp
                  bgeu         tp, s7, 5038f
                  divuw        s4, a5, s4
                  srli         s6, s1, 34
5023:             divu         a2, ra, gp
                  c.addi4spn   a0, sp, 624
                  c.sub        a1, a4
                  divu         s6, t0, s5
                  ori          a6, t6, -512
                  mulhu        a5, t6, sp
                  c.add        t0, t3
                  csrrsi       sp, 0x340, 24
                  c.add        a6, t6
                  sraw         s3, t4, s0
                  add          s1, s7, a4
                  beq          t0, tp, 5039f
                  auipc        s2, 990633
                  c.and        a4, a3
                  blt          t5, t0, 5050f
5038:             sraw         s10, s2, a0
5039:             c.subw       s0, a2
                  srai         ra, s5, 11
                  csrrc        s3, 0x340, a5
                  div          s4, s4, a0
                  addiw        s1, a3, 417
                  c.sub        a5, a4
                  c.or         a5, s1
                  c.addi4spn   a3, sp, 736
                  nop
                  mul          a6, s6, a7
                  c.addw       s0, a2
5050:             sraiw        s8, a6, 4
                  subw         t3, ra, t4
                  srliw        zero, a0, 15
                  slliw        s10, t0, 2
                  c.bnez       a1, 5061f
                  c.ebreak;c.nop;
                  sraiw        t0, t4, 28
                  c.add        t4, s7
                  sraiw        ra, t4, 24
                  remuw        s4, t1, a4
                  andi         s8, s9, 99
5061:             slliw        s7, s5, 28
                  csrrc        t4, 0x340, gp
                  mul          s6, s4, t2
                  lui          s8, 459549
                  csrrsi       t5, 0x340, 0
                  lui          zero, 965731
                  slt          a5, s11, s9
                  blt          s8, gp, 5085f
                  fence.i
                  mulhsu       a1, s3, a4
                  c.subw       s1, a0
                  c.srai       s1, 26
                  csrrwi       t2, 0x340, 5
                  c.add        a4, s8
                  andi         t2, s4, 1210
                  or           gp, ra, s4
                  sraw         a2, s4, ra
                  csrrc        s10, 0x340, s7
                  mulw         a0, t3, t3
                  nop
                  remu         sp, t6, s11
                  blt          t1, tp, 5085f
                  c.addi       s9, 31
                  subw         s2, s10, s7
5085:             divw         s9, s9, s0
                  sltu         t5, s6, a6
                  srlw         a5, t2, a2
                  .4byte 0x00100073 # ebreak
                  c.addi       a7, 6
                  divu         s7, s2, a5
                  rem          a6, zero, a6
                  lui          s5, 571397
                  csrrc        a2, 0x340, s4
                  remu         t3, ra, s3
                  c.and        a1, a0
                  srliw        t5, sp, 20
                  srl          zero, a7, gp
                  srli         sp, a0, 5
                  c.beqz       s1, 5103f
                  add          a0, t3, a0
                  c.nop
                  c.and        a4, a3
5103:             beq          s4, a3, 5106f
                  rem          s7, gp, s4
                  divuw        s0, ra, t5
5106:             c.srli       a3, 19
                  div          t2, s3, s11
                  sraw         a0, t5, gp
                  c.or         s0, s1
                  bltu         s5, a7, 5129f
                  c.subw       a0, s1
                  c.xor        s0, a5
                  sraiw        s10, s5, 30
                  ori          a2, ra, -943
                  sub          ra, t4, s5
                  sllw         sp, a1, t5
                  slli         s5, a0, 45
                  and          s9, a7, t4
                  c.xor        a5, s0
                  divuw        a7, tp, t6
                  c.beqz       a2, 5123f
                  divuw        a6, tp, a1
5123:             c.addi       s4, 15
                  c.add        ra, ra
                  sltiu        a1, a5, 880
                  bne          zero, s8, 5136f
                  c.lui        a6, 26
                  mul          t3, gp, a5
5129:             xor          t5, t3, a1
                  csrrs        t3, 0x340, a1
                  fence.i
                  sraw         t4, s1, a4
                  divuw        s5, a6, ra
                  ori          a0, s8, -1026
                  nop
5136:             sll          s3, s8, t0
                  sll          sp, t6, a4
                  divw         s1, ra, t0
                  c.beqz       a4, 5143f
                  xor          ra, t4, a4
                  slli         zero, t4, 33
                  sltiu        s6, s5, -454
5143:             c.bnez       s1, 5163f
                  sub          s7, s3, s2
                  ori          s0, s8, 215
                  sraw         ra, a1, a0
                  csrrwi       s1, 0x340, 9
                  mulhsu       s8, ra, gp
                  add          s1, s6, a5
                  xor          t2, a3, a7
                  auipc        t3, 360215
                  xor          t0, s9, t3
                  remu         a5, s2, s9
                  c.lui        t2, 17
                  blt          s4, t3, 5169f
                  bge          a1, tp, 5172f
                  csrrsi       s0, 0x340, 0
                  or           a0, s4, s0
                  rem          t0, t0, t2
                  c.addi4spn   a5, sp, 64
                  csrrw        zero, 0x340, s9
                  beq          s3, t6, 5180f
5163:             c.add        s5, t6
                  slt          ra, t3, s7
                  divu         ra, zero, s5
                  c.mv         s0, tp
                  xor          a1, zero, a2
                  srai         s5, s3, 27
5169:             c.lui        s1, 11
                  bgeu         s3, s6, 5187f
                  srai         a1, t2, 52
5172:             c.andi       a5, 22
                  mulh         s8, s10, ra
                  srliw        s2, t6, 6
                  c.mv         s1, s7
                  sra          a6, tp, s6
                  ori          s10, a3, -875
                  addiw        t1, s6, 129
                  c.beqz       a3, 5187f
5180:             fence
                  fence.i
                  xor          s8, s7, t4
                  c.slli       s0, 20
                  sll          s7, t6, t3
                  blt          s11, s5, 5190f
                  xor          t1, sp, a4
5187:             subw         s2, gp, a4
                  c.addi4spn   a0, sp, 80
                  blt          ra, s9, 5208f
5190:             sltiu        a2, s8, -11
                  addiw        s4, t6, -1049
                  c.addi       t3, -1
                  divuw        a5, a4, s2
                  .4byte 0x00100073 # ebreak
                  c.sub        a3, a2
                  slli         t4, t2, 60
                  c.addi4spn   s0, sp, 816
                  mulhsu       a6, sp, a5
                  nop
                  bltu         a3, a5, 5218f
                  divu         a0, a1, s10
                  c.xor        a2, a0
                  mulw         t2, t2, s4
                  slt          s6, s8, t0
                  lui          s1, 334599
                  sra          sp, t6, a4
                  auipc        a4, 948143
5208:             srlw         zero, a6, sp
                  fence
                  slliw        a2, sp, 0
                  csrrci       t2, 0x340, 0
                  mulhu        t2, a1, a0
                  sllw         t2, t4, s5
                  remw         a2, a0, t1
                  remuw        ra, t2, s8
                  c.xor        a3, a2
                  c.addi       t1, 20
5218:             sub          a5, t6, a6
                  c.andi       s0, -1
                  srl          s7, s2, a6
                  divu         s7, s8, a6
                  nop
                  c.li         ra, -1
                  c.addiw      t1, -1
                  sllw         a4, s2, s1
                  remw         a4, zero, a7
                  andi         a7, a7, 270
                  mulhu        s3, gp, a1
                  rem          s2, s8, a7
                  bne          s9, s5, 5246f
                  srl          a3, t5, sp
                  ori          t2, t0, -735
                  blt          a2, a2, 5246f
                  c.li         sp, -1
                  c.li         a2, 22
                  mulh         a2, a7, a0
                  c.mv         s6, sp
                  add          s5, zero, a7
                  bge          s11, s1, 5252f
                  c.addi16sp   sp, -16
                  fence
                  c.addiw      a6, 19
                  c.slli       s4, 6
                  c.add        a1, t6
                  xori         s1, a3, -1763
5246:             srli         sp, a7, 20
                  c.or         a2, a5
                  bne          a7, s3, 5268f
                  sra          sp, s10, s2
                  divu         a2, s6, s3
                  srli         s1, s2, 46
5252:             .4byte 0x00100073 # ebreak
                  srai         a5, sp, 10
                  bne          t1, a7, 5262f
                  csrrsi       s5, 0x340, 1
                  c.addi       gp, 30
                  nop
                  mulhu        a2, a5, zero
                  csrrc        t2, 0x340, s8
                  sraiw        t1, s7, 1
                  bge          s9, s11, 5277f
5262:             mulh         a6, a1, a1
                  sraiw        s10, a6, 15
                  ori          a7, s10, 479
                  ori          a4, t3, -662
                  csrrwi       s2, 0x340, 7
                  csrrc        s6, 0x340, a4
5268:             bltu         tp, s5, 5288f
                  bge          a4, s4, 5276f
                  c.subw       s0, s1
                  c.bnez       a4, 5289f
                  c.srli       s1, 31
                  srli         s7, s1, 6
                  xor          s5, s3, gp
                  rem          s6, s11, sp
5276:             c.add        a3, s2
5277:             c.lui        a2, 31
                  c.mv         s10, a0
                  mulhsu       a7, zero, a0
                  c.li         s8, -1
                  slt          s10, s6, s8
                  lui          s5, 480587
                  divuw        t5, s7, s9
                  fence.i
                  c.or         a4, a5
                  slliw        a7, s7, 24
                  sltiu        a1, s6, -1943
5288:             addiw        s2, s2, 1154
5289:             bltu         a6, t6, 5294f
                  c.nop
                  srlw         t0, ra, tp
                  srai         t4, t5, 40
                  csrrc        t2, 0x340, s1
5294:             beq          s11, tp, 5307f
                  sltu         a7, t5, a2
                  srli         s6, a0, 21
                  slti         s3, ra, 1462
                  divu         s6, gp, a6
                  div          s9, a3, s0
                  mul          a6, t4, s10
                  sraw         t1, t2, a3
                  c.sub        a2, s0
                  or           ra, t1, s2
                  c.lui        t4, 16
                  c.addi16sp   sp, 128
                  addiw        t2, t4, 886
5307:             slli         ra, s2, 34
                  srl          a7, s5, t3
                  c.srai       s1, 11
                  c.andi       a3, -1
                  bne          s2, s5, 5329f
                  remw         a1, zero, a4
                  addw         t2, a1, a3
                  div          a7, a6, a7
                  bge          a2, t6, 5331f
                  mul          a6, s11, a1
                  srlw         s2, s10, s3
                  subw         s9, t2, s1
                  sraiw        a5, a4, 15
                  nop
                  addi         a7, t2, 1572
                  c.bnez       a4, 5339f
                  xori         sp, a7, 1099
                  addi         s5, a3, -1592
                  c.sub        a2, a1
                  c.add        sp, ra
                  slti         s6, s10, -1227
                  rem          s0, gp, ra
5329:             csrrwi       a0, 0x340, 21
                  slli         t0, s2, 37
5331:             c.and        s0, a4
                  fence.i
                  slti         gp, tp, 5
                  csrrc        t1, 0x340, a6
                  remu         zero, s3, s10
                  remu         s2, a2, a2
                  nop
                  c.or         s0, a3
5339:             c.bnez       a4, 5353f
                  c.subw       a4, a4
                  sub          t2, t0, a4
                  addi         a5, sp, 1813
                  srlw         a4, s0, s1
                  sltu         s2, a1, t5
                  bne          s8, a6, 5348f
                  srli         a6, t1, 1
                  csrrw        s7, 0x340, a6
5348:             sra          a3, a5, t0
                  sllw         t3, zero, a5
                  slli         a5, t0, 5
                  .4byte 0x00100073 # ebreak
                  csrrs        a5, 0x340, a0
5353:             c.addiw      s10, 16
                  slliw        sp, a5, 11
                  slti         t5, a4, 1703
                  mulhu        a6, a4, ra
                  c.beqz       a4, 5371f
                  divw         zero, t3, s1
                  mulhu        s2, t2, s3
                  bne          a4, a1, 5379f
                  remw         a3, s11, a7
                  rem          s5, a3, s4
                  sraiw        s6, a6, 25
                  mulh         a6, s6, t3
                  srl          gp, t3, t0
                  subw         a1, s2, s0
                  .4byte 0x00100073 # ebreak
                  sltiu        s8, tp, -97
                  remw         t2, t3, s11
                  div          s7, s9, t0
5371:             sll          s9, t4, t3
                  mulw         t5, a1, a6
                  c.mv         s10, s3
                  lui          ra, 728620
                  c.addi16sp   sp, 416
                  bne          s2, a7, 5379f
                  csrrw        s6, 0x340, zero
                  c.subw       s1, s1
5379:             sra          s3, t6, a6
                  xor          s1, t3, zero
                  divu         s0, s5, s11
                  bne          tp, t0, 5398f
                  c.subw       a3, a0
                  mulhsu       s0, zero, s1
                  srli         s0, t6, 39
                  addi         s7, s2, 800
                  c.add        sp, s10
                  ori          a0, a5, 1851
                  or           s4, s0, s11
                  fence.i
                  c.addi4spn   s0, sp, 336
                  addi         t3, s9, 1846
                  beq          t1, a0, 5403f
                  csrrwi       zero, 0x340, 16
                  c.srli       a2, 1
                  c.li         s3, 21
                  and          s5, a5, tp
5398:             csrrci       a6, 0x340, 1
                  c.addi4spn   a0, sp, 288
                  c.mv         gp, s3
                  subw         a5, a7, s10
                  sub          zero, s3, t6
5403:             mulw         s10, s5, s10
                  c.or         s0, a0
                  c.addw       a3, a4
                  sllw         a5, s7, s10
                  c.lui        a1, 10
                  .4byte 0x00100073 # ebreak
                  sra          t5, s11, a6
                  remw         a4, zero, s2
                  bge          s10, t0, 5416f
                  sllw         ra, s10, sp
                  remuw        s5, s0, t6
                  srliw        t2, s6, 23
                  sraw         s1, t2, s3
5416:             add          s2, a4, s9
                  c.sub        a0, a4
                  sll          zero, t0, a7
                  blt          zero, a0, 5423f
                  srliw        s2, t4, 26
                  slli         sp, a4, 42
                  auipc        zero, 556663
5423:             xor          s10, t2, s7
                  sub          s8, tp, s6
                  divuw        ra, s4, a2
                  mulh         t4, a6, tp
                  c.and        a3, a3
                  lui          a4, 869504
                  bne          t3, t5, 5437f
                  blt          a6, a7, 5443f
                  c.addiw      t1, -1
                  srai         t5, s0, 30
                  c.mv         s2, s0
                  bltu         s10, a6, 5451f
                  div          a5, s0, s5
                  csrrwi       s10, 0x340, 0
5437:             lui          s3, 875303
                  c.bnez       a1, 5457f
                  .4byte 0x00100073 # ebreak
                  and          s9, a6, s0
                  c.bnez       a5, 5459f
                  csrrs        t4, 0x340, t3
5443:             bgeu         s8, s3, 5463f
                  c.mv         a7, s3
                  divuw        s10, gp, s7
                  csrrci       t1, 0x340, 0
                  subw         s1, s7, t0
                  sub          s7, a3, t2
                  ori          t4, a1, -157
                  srl          s6, s7, s8
5451:             c.add        a6, s4
                  c.beqz       a1, 5469f
                  mul          a0, t4, s4
                  srlw         s4, a4, s7
                  c.sub        a4, s1
                  fence
5457:             remw         a7, t0, sp
                  auipc        a4, 143823
5459:             addw         a6, t0, s11
                  divu         s5, ra, a7
                  c.beqz       s1, 5474f
                  c.ebreak;c.nop;
5463:             c.nop
                  divuw        a0, a3, a6
                  c.slli       s2, 27
                  divw         a5, a0, s5
                  xor          a0, s6, s11
                  c.and        s0, a5
5469:             fence
                  csrrw        s9, 0x340, a1
                  srliw        a0, s8, 27
                  fence.i
                  slt          s6, a6, s2
5474:             srlw         s1, t2, zero
                  c.or         a2, a2
                  c.nop
                  sub          a6, t6, tp
                  c.add        a3, s10
                  c.andi       a2, -1
                  c.lui        t2, 21
                  sltu         a5, t3, s8
                  c.andi       s0, -1
                  c.or         a0, s1
                  beq          s9, t4, 5504f
                  csrrsi       ra, 0x340, 8
                  c.sub        a4, s0
                  csrrw        s5, 0x340, s10
                  slti         a5, a5, -1008
                  c.mv         s4, ra
                  c.addw       a3, s1
                  c.mv         gp, gp
                  srai         s6, s9, 37
                  sllw         s0, gp, ra
                  c.xor        a3, a4
                  xori         a1, t6, 1027
                  fence
                  c.xor        a1, a2
                  c.nop
                  c.srli       s1, 26
                  c.or         s0, a5
                  csrrc        zero, 0x340, t0
                  srli         t1, t4, 16
                  c.nop
5504:             c.srli       a5, 12
                  remuw        a0, t0, a4
                  srlw         t0, a7, a4
                  csrrci       s8, 0x340, 0
                  mulh         a5, s10, s5
                  sraiw        t2, s1, 24
                  c.add        a4, s1
                  sllw         sp, a5, a7
                  addiw        a0, t3, -1946
                  c.addiw      gp, -1
                  c.beqz       a4, 5516f
                  slliw        a5, t4, 31
5516:             sraiw        t0, s4, 30
                  bltu         s6, a0, 5521f
                  c.add        t0, s0
                  and          t1, tp, gp
                  divw         a0, ra, t1
5521:             c.bnez       a5, 5528f
                  nop
                  addiw        s1, s8, 1971
                  c.addi4spn   s0, sp, 928
                  srai         a0, t0, 37
                  csrrci       s0, 0x340, 3
                  srai         a5, a4, 30
5528:             sraiw        t1, t6, 27
                  bgeu         a4, a5, 5546f
                  div          a3, t0, s1
                  add          s10, t6, tp
                  divu         s1, a0, t3
                  bltu         zero, s0, 5551f
                  c.ebreak;c.nop;
                  divuw        s7, t3, a1
                  subw         s8, a5, s8
                  bne          a3, t1, 5555f
                  beq          t2, s0, 5541f
                  c.addiw      s9, -1
                  sra          t2, t4, t3
5541:             bne          s4, ra, 5555f
                  remu         a1, ra, s8
                  c.ebreak;c.nop;
                  csrrwi       sp, 0x340, 0
                  divw         a5, t4, a3
5546:             c.nop
                  auipc        t2, 599498
                  csrrwi       s3, 0x340, 5
                  add          zero, a1, s9
                  c.addi4spn   a4, sp, 640
5551:             srl          a2, t3, s6
                  srliw        s10, a2, 5
                  sltiu        s1, t6, 57
                  sltiu        t3, zero, -550
5555:             c.beqz       a3, 5571f
                  csrrsi       a2, 0x340, 0
                  add          gp, t2, t0
                  csrrsi       zero, 0x340, 0
                  c.and        a3, s1
                  bne          a7, t6, 5565f
                  c.and        a1, a3
                  sra          s1, s11, s6
                  c.add        a1, s7
                  c.li         s1, 28
5565:             c.ebreak;c.nop;
                  divuw        ra, s4, s5
                  addi         a5, t5, 694
                  addw         a0, a7, s7
                  lui          s5, 275251
                  addi         s5, s9, 1097
5571:             csrrci       a5, 0x340, 4
                  and          s2, a2, a1
                  beq          s9, s3, 5593f
                  divu         gp, t0, zero
                  c.addi       a6, 12
                  csrrwi       s0, 0x340, 1
                  and          s9, s3, a2
                  bne          s1, s6, 5594f
                  blt          s7, a3, 5599f
                  c.bnez       a2, 5583f
                  mulhsu       s2, s3, s6
                  srli         s6, s2, 19
5583:             blt          t2, s7, 5591f
                  c.bnez       a4, 5604f
                  slt          s0, a7, t1
                  srl          a1, s5, a2
                  srliw        ra, zero, 28
                  sltiu        a3, a5, 623
                  c.sub        a4, a0
                  nop
5591:             c.mv         a5, s7
                  sraw         t3, a0, zero
5593:             and          s7, sp, a3
5594:             divuw        t0, s9, s10
                  ori          zero, ra, 936
                  addw         sp, s4, t0
                  div          s6, a7, s11
                  srlw         s10, a6, t5
5599:             c.srli       a3, 27
                  mulh         t3, t1, t3
                  c.nop
                  beq          t0, t0, 5612f
                  slliw        t0, t6, 26
5604:             bltu         s8, s1, 5621f
                  bgeu         s4, a2, 5621f
                  c.addi4spn   s0, sp, 928
                  rem          s4, a3, s0
                  nop
                  mulhsu       s8, s4, s8
                  c.subw       a2, a1
                  xor          s6, sp, zero
5612:             slliw        s10, tp, 4
                  c.addiw      a1, -1
                  and          s1, t2, s8
                  sltiu        s7, a7, 1011
                  c.subw       a3, a2
                  sra          a2, a1, t3
                  fence
                  xor          ra, s11, s5
                  sraiw        a3, zero, 1
5621:             auipc        ra, 196601
                  mul          s2, a7, s7
                  blt          s1, s9, 5627f
                  c.addi4spn   s1, sp, 128
                  remu         s5, s11, s11
                  c.and        a0, a2
5627:             bgeu         a4, gp, 5629f
                  sltu         s3, s9, s2
5629:             mulw         s3, zero, s10
                  rem          a0, sp, s9
                  remu         t4, t3, a0
                  sll          s7, t2, s6
                  srli         a4, t5, 23
                  fence
                  lui          s1, 764473
                  xor          t1, ra, s0
                  srlw         t1, s6, a1
                  .4byte 0x00100073 # ebreak
                  csrrsi       a0, 0x340, 28
                  addiw        s6, t3, 1955
                  sraw         a0, t1, t3
                  c.or         a0, a2
                  c.slli       t5, 12
                  srl          s10, tp, s3
                  sub          s2, a2, s9
                  csrrw        a1, 0x340, a3
                  bge          tp, a0, 5652f
                  xori         t5, a7, 1707
                  lui          s7, 985545
                  bltu         t0, a7, 5669f
                  or           sp, s8, gp
5652:             add          a1, a5, t0
                  addw         s5, s7, s0
                  bltu         gp, sp, 5673f
                  c.srli       s1, 7
                  sll          t5, t0, t3
                  mulh         s5, s3, tp
                  c.and        a5, a3
                  sltu         t4, t1, a3
                  c.addi16sp   sp, 288
                  csrrwi       t4, 0x340, 10
                  subw         zero, a2, ra
                  c.slli       s5, 11
                  sll          s6, s8, tp
                  sraiw        t1, s3, 28
                  sraw         a1, t4, s11
                  mulw         a3, t1, a3
                  fence
5669:             sllw         t2, a3, s6
                  nop
                  sltiu        gp, a4, -304
                  and          t1, s9, gp
5673:             divw         s7, gp, a3
                  xori         gp, gp, -69
                  add          t2, tp, a1
                  sraw         s4, zero, s1
                  c.subw       a2, s0
                  beq          t5, t5, 5691f
                  mulh         s5, t6, t3
                  divu         s0, a7, a4
                  c.addiw      a4, 12
                  or           s9, zero, a0
                  c.ebreak;c.nop;
                  slli         a7, s9, 11
                  c.addiw      t0, -1
                  .4byte 0x00100073 # ebreak
                  c.addiw      t0, 19
                  addiw        a0, tp, 1733
                  csrrs        s2, 0x340, t2
                  lui          s9, 671359
5691:             c.addi       gp, -1
                  c.slli       s5, 2
                  c.addi16sp   sp, 32
                  sraiw        s10, t4, 28
                  c.slli       s7, 22
                  beq          gp, a2, 5709f
                  csrrc        zero, 0x340, s9
                  srli         zero, t3, 11
                  la           sp, region_0+1473 #start riscv_hazard_instr_stream_7
                  sll          s1, t3, s0
                  slti         s1, t3, 115
                  .4byte 0x00100073 # ebreak
                  lbu          s10, -170(sp)
                  lw           a1, 59(sp)
                  lh           s10, 9(sp)
                  sb           t3, 206(sp)
                  c.ebreak;c.nop;
                  rem          t3, t3, s1
                  lbu          a7, 52(sp)
                  c.addw       a1, a1
                  or           s0, s1, s10
                  remw         s10, s1, a1
                  lbu          t3, -46(sp)
                  remw         s0, a1, s10
                  c.addi       a1, 14
                  lbu          a7, -56(sp)
                  csrrc        t3, 0x340, s10
                  fence.i
                  lbu          a1, -18(sp)
                  c.sub        s0, a1
                  c.and        a1, s0
                  srliw        a7, s0, 31
                  lhu          s10, 179(sp)
                  lb           s10, 114(sp)
                  lbu          t3, -58(sp)
                  sb           s1, 254(sp) #end riscv_hazard_instr_stream_7
                  xori         s5, s5, -413
                  mulhsu       a6, a5, s3
                  sraw         s7, s1, s0
                  sltu         s8, s4, t4
                  c.addi       a5, -1
                  c.addi       ra, -1
                  sub          a1, a5, t4
                  c.addiw      a5, -1
                  sra          s3, s2, s10
                  c.slli       a0, 1
5709:             xor          s3, s11, a5
                  mulhu        a1, a2, s9
                  c.ebreak;c.nop;
                  c.xor        a5, a0
                  bltu         gp, a7, 5727f
                  c.addi       s8, 9
                  csrrs        ra, 0x340, tp
                  .4byte 0x00100073 # ebreak
                  addiw        s3, t0, 185
                  bge          s4, a6, 5722f
                  sltu         a7, s11, s3
                  c.addi16sp   sp, -16
                  c.addiw      t0, -1
5722:             srl          t2, t4, t2
                  c.li         a7, -1
                  srai         a6, t6, 55
                  addw         t0, t5, a2
                  remuw        a3, ra, ra
5727:             bgeu         gp, s9, 5740f
                  c.lui        s0, 5
                  add          zero, s11, gp
                  bge          a5, t0, 5738f
                  subw         zero, s9, s11
                  nop
                  remu         s9, a4, s1
                  sltiu        s2, s10, -858
                  c.srai       a3, 17
                  sub          s3, a6, a3
                  srlw         a4, t1, ra
5738:             bgeu         a3, a0, 5756f
                  c.add        t3, s11
5740:             c.slli       s4, 1
                  mulhu        s2, t2, t4
                  srliw        t5, a0, 5
                  slliw        t4, s11, 7
                  csrrwi       s5, 0x340, 2
                  srlw         t0, a3, zero
                  ori          s7, a6, 1759
                  rem          zero, sp, a7
                  c.addiw      s6, 30
                  remu         s8, s9, t4
                  c.beqz       a1, 5767f
                  c.addiw      a6, -1
                  c.addi16sp   sp, 48
                  csrrw        s6, 0x340, a5
                  c.lui        a5, 16
                  c.sub        a0, s0
5756:             ori          t2, a2, -1692
                  divu         s5, ra, s3
                  divw         t0, s6, zero
                  sraiw        a5, t3, 27
                  divu         t5, t2, a1
                  c.xor        a5, a3
                  blt          sp, s5, 5780f
                  c.or         a2, a2
                  xori         t5, s8, 1150
                  c.nop
                  srl          sp, tp, s7
5767:             bgeu         sp, t1, 5772f
                  srliw        a4, a0, 0
                  slliw        s0, t2, 2
                  sllw         sp, s10, s2
                  c.subw       a5, a0
5772:             c.srli       s0, 15
                  csrrci       a7, 0x340, 20
                  c.or         s0, s1
                  slti         t0, t4, 678
                  srl          s5, t3, t5
                  auipc        zero, 145160
                  remw         a7, a4, ra
                  c.addi16sp   sp, 192
5780:             mulhsu       s9, t6, t4
                  add          t0, t6, a7
                  c.bnez       a5, 5799f
                  mul          a4, s5, t1
                  c.andi       a0, 0
                  mul          a3, ra, s11
                  xori         s7, t0, 344
                  sllw         a6, a2, t2
                  bgeu         s5, zero, 5807f
                  srliw        s6, s3, 16
                  c.lui        s3, 10
                  sra          s10, t0, a6
                  remw         s9, s3, a6
                  nop
                  and          a7, a6, a1
                  sltu         ra, s11, s8
                  c.addw       a2, a5
                  c.andi       a5, 18
                  c.beqz       s0, 5812f
5799:             c.lui        t3, 23
                  sll          t0, ra, a0
                  srai         s7, s4, 35
                  div          a3, tp, t5
                  sra          t1, t6, a1
                  c.subw       s1, a3
                  sltu         s9, t4, ra
                  ori          a2, a1, 1923
5807:             xori         a3, t3, -1358
                  c.xor        a5, a4
                  addiw        s5, t1, -576
                  srli         s5, a6, 29
                  xori         gp, ra, -1457
5812:             bne          s11, s1, 5825f
                  c.add        a7, a7
                  divu         s1, t2, tp
                  bne          zero, a3, 5819f
                  c.bnez       a5, 5821f
                  c.srli       a2, 31
                  slt          a1, s1, s6
5819:             srai         s8, s4, 46
                  addi         sp, sp, 714
5821:             beq          a0, a2, 5823f
                  c.srai       a0, 1
5823:             mulw         gp, t2, a4
                  slliw        sp, t5, 13
5825:             sll          a2, t6, s6
                  .4byte 0x00100073 # ebreak
                  c.addw       a2, a3
                  srl          s8, t2, s6
                  c.srli       a5, 12
                  c.xor        s1, a1
                  addiw        s5, a3, -1388
                  .4byte 0x00100073 # ebreak
                  remw         a1, a3, a2
                  c.add        a4, s5
                  csrrc        s5, 0x340, s11
                  div          s10, s7, s4
                  c.srli       a4, 19
                  c.addi4spn   s1, sp, 96
                  add          zero, s5, ra
                  sllw         a7, sp, s2
                  c.addi4spn   a2, sp, 960
                  c.li         s9, -1
                  mulhsu       t0, t4, s3
                  .4byte 0x00100073 # ebreak
                  mulhsu       s0, t5, tp
                  srl          t3, s1, t3
                  srliw        a3, t2, 11
                  sltu         s6, t2, a0
                  csrrw        s3, 0x340, s10
                  c.add        t0, a3
                  divw         ra, t2, s0
                  remw         gp, a3, a3
                  andi         a1, s6, -686
                  c.slli       sp, 21
                  add          s4, s2, s11
                  sraw         t1, s8, a5
                  csrrwi       t4, 0x340, 20
                  srl          s3, t3, tp
                  remuw        zero, a3, a0
                  addiw        t3, s1, 324
                  bltu         a1, s3, 5877f
                  add          t0, t4, a5
                  .4byte 0x00100073 # ebreak
                  subw         s9, t4, t5
                  mulh         a0, s1, t5
                  andi         s3, t5, -1080
                  c.xor        a2, a3
                  mul          ra, t5, zero
                  c.mv         gp, t5
                  sraw         s9, a7, t0
                  srliw        a7, s11, 21
                  divuw        t2, t0, a3
                  sra          s6, t0, ra
                  remuw        s6, s7, s9
                  c.mv         s1, a1
                  srai         a6, a4, 13
5877:             csrrci       a0, 0x340, 0
                  bltu         a7, s8, 5894f
                  la           s5, region_1+29 #start riscv_hazard_instr_stream_2
                  lbu          a1, 10(s5)
                  lbu          t4, 10(s5)
                  sw           t4, 23(s5)
                  lhu          a0, -5(s5)
                  lb           s0, 57(s5)
                  lwu          t4, 59(s5)
                  sb           t0, 55(s5)
                  c.or         a0, a0
                  lh           s0, 21(s5)
                  slliw        t4, a0, 1
                  sb           t0, 52(s5)
                  lb           t0, 0(s5)
                  lbu          t0, 30(s5)
                  lh           a0, -21(s5)
                  sb           a0, 54(s5)
                  lui          s9, 711729
                  sw           a0, 55(s5)
                  slti         a1, a0, -259
                  sb           s0, 38(s5)
                  lb           s9, 62(s5)
                  lb           a1, -1(s5)
                  csrrw        t4, 0x340, t0
                  lb           s0, 53(s5)
                  lb           s9, -26(s5)
                  c.and        s0, a0
                  divw         t4, t4, a1
                  lbu          t4, 18(s5)
                  sb           t4, -28(s5)
                  c.and        a1, a0
                  sraiw        a1, t0, 11
                  fence
                  sll          s0, t0, t0
                  sb           s0, -14(s5)
                  add          a1, a1, s9
                  mul          a0, s0, a0
                  add          a1, s0, t4
                  lh           t0, 51(s5)
                  lb           s0, 41(s5)
                  lb           t4, 37(s5)
                  sb           t0, 12(s5)
                  lb           t0, 34(s5) #end riscv_hazard_instr_stream_2
                  c.addw       a3, s1
                  divw         a0, s7, s10
                  bgeu         s10, a0, 5895f
                  csrrci       a1, 0x340, 0
                  csrrw        a3, 0x340, a7
                  c.addi16sp   sp, 352
                  mulhu        zero, a2, zero
                  fence.i
                  sltu         s8, s6, t1
                  subw         a7, t0, zero
                  csrrwi       ra, 0x340, 13
                  c.ebreak;c.nop;
                  or           t1, gp, s2
                  addiw        s6, s9, -1195
                  bgeu         gp, a5, 5909f
5894:             mulhsu       zero, s2, t2
5895:             andi         t3, a2, -1347
                  csrrwi       a4, 0x340, 11
                  c.addiw      sp, 8
                  bne          s9, s8, 5902f
                  mulw         s8, tp, t5
                  addi         ra, a2, -1157
                  c.mv         a5, gp
5902:             csrrsi       t2, 0x340, 31
                  slt          t3, s6, a1
                  sraw         s9, s3, a2
                  bge          tp, gp, 5925f
                  c.ebreak;c.nop;
                  c.mv         sp, s8
                  auipc        t4, 295786
5909:             andi         s1, t4, -1332
                  remw         s4, gp, a5
                  remu         a6, a3, t3
                  c.sub        s1, a3
                  c.nop
                  fence.i
                  nop
                  beq          s8, t4, 5929f
                  blt          s2, s10, 5936f
                  divuw        a5, s5, s3
                  c.addi16sp   sp, 240
                  srl          a0, a5, sp
                  c.slli       s9, 2
                  andi         gp, s5, 1768
                  divu         a4, s3, s8
                  slt          a3, a1, ra
5925:             fence
                  slti         a1, a6, -250
                  divuw        s9, t1, s2
                  divuw        s10, s5, s7
5929:             auipc        t3, 975693
                  mulhu        t5, a5, s11
                  c.srli       a3, 10
                  mulh         s10, zero, s3
                  bne          t2, t2, 5951f
                  c.nop
                  mulhsu       s10, a7, t1
5936:             csrrwi       s3, 0x340, 13
                  c.li         t4, 3
                  addi         a3, t1, 659
                  c.lui        t3, 3
                  srliw        t5, t0, 18
                  addi         zero, s9, -1657
                  bge          s5, s0, 5962f
                  sra          sp, s3, a3
                  c.addi16sp   sp, 432
                  addw         s2, a2, s4
                  c.addi4spn   a3, sp, 288
                  c.ebreak;c.nop;
                  auipc        s8, 760336
                  c.subw       a3, a2
                  lui          a4, 429655
5951:             c.addi       s9, 4
                  mulh         s3, s7, s8
                  c.nop
                  c.andi       a5, -1
                  bne          a5, s8, 5958f
                  divu         s6, a2, a5
                  srl          s10, s8, s11
5958:             c.srai       s1, 19
                  fence
                  sraw         t4, s8, a1
                  bge          t4, s1, 5964f
5962:             sraiw        ra, s2, 2
                  c.addi16sp   sp, 112
5964:             auipc        a7, 631514
                  c.ebreak;c.nop;
                  csrrs        t2, 0x340, s9
                  c.srai       a4, 29
                  c.ebreak;c.nop;
                  c.mv         a4, s5
                  fence
                  sltiu        t2, s9, -5
                  c.add        a4, s5
                  slliw        a1, zero, 21
                  srl          gp, s7, s8
                  csrrs        s10, 0x340, t3
                  rem          ra, a2, s1
                  c.slli       t3, 9
                  srli         t1, a2, 45
                  sub          a3, t0, a1
                  xor          a1, s10, t0
                  addi         s10, a4, -1699
                  addw         s1, t6, a4
                  csrrwi       t0, 0x340, 24
                  mulh         s4, s6, zero
                  c.subw       a4, s1
                  c.mv         s7, a5
                  lui          a4, 833017
                  bge          a0, zero, 5995f
                  sraiw        s7, s4, 19
                  c.addw       a5, a0
                  c.addw       s0, a0
                  bge          gp, zero, 6010f
                  mulhsu       t1, s10, s8
                  bltu         s1, s10, 6002f
5995:             sraiw        a5, s0, 28
                  lui          a3, 111938
                  srl          a5, s2, s2
                  c.srli       a2, 16
                  srliw        a3, zero, 0
                  subw         s10, gp, ra
                  c.srai       a3, 1
6002:             srlw         t2, t6, a7
                  sub          t3, t6, a2
                  sll          s8, tp, gp
                  mulw         s5, a7, s2
                  la           a7, region_1+580 #start riscv_hazard_instr_stream_21
                  mulhsu       t4, s4, t4
                  lb           zero, -37(a7)
                  remuw        s8, s8, a2
                  c.srai       a2, 27
                  c.srli       a2, 16
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  c.addi       t4, 29
                  slt          s5, s8, s4
                  slliw        s4, s8, 13
                  sb           a2, 4(a7)
                  nop
                  lb           s8, 27(a7)
                  sb           s5, 8(a7)
                  mulh         s5, a2, t4
                  lbu          t4, 23(a7)
                  .4byte 0x00100073 # ebreak
                  lbu          s8, 42(a7)
                  c.andi       a2, 30
                  slli         s4, zero, 52
                  divu         t4, zero, s8
                  sb           a2, -19(a7)
                  sw           s4, -36(a7)
                  sb           a2, 54(a7)
                  lh           t4, -8(a7)
                  sh           a2, -50(a7)
                  divuw        s5, zero, t4
                  lhu          s8, 58(a7)
                  sb           s8, 25(a7)
                  sb           zero, 41(a7)
                  remw         s8, s5, zero
                  lb           a2, -37(a7) #end riscv_hazard_instr_stream_21
                  c.slli       s5, 21
                  sra          t1, sp, s4
                  c.srai       a2, 17
                  lui          a0, 129069
6010:             auipc        s10, 787149
                  c.addw       a5, s1
                  csrrwi       a3, 0x340, 25
                  bne          sp, s4, 6033f
                  bne          tp, s10, 6022f
                  xori         a0, t2, 2035
                  bgeu         sp, a3, 6026f
                  slliw        a3, s9, 18
                  c.addi       t0, -1
                  remuw        sp, s0, t2
                  c.xor        a4, a3
                  c.beqz       s1, 6038f
6022:             c.subw       a2, s1
                  csrrci       a7, 0x340, 9
                  c.nop
                  divuw        a4, t3, a4
6026:             csrrsi       t5, 0x340, 12
                  divuw        sp, a0, s1
                  c.lui        s3, 9
                  c.sub        a0, a4
                  xori         s2, a7, 91
                  divu         s9, t4, a2
                  c.and        s1, a4
6033:             srlw         a5, s5, t6
                  auipc        t5, 857233
                  c.beqz       s0, 6052f
                  csrrwi       a0, 0x340, 18
                  c.addi       s6, -1
6038:             bne          s6, s9, 6051f
                  bgeu         t4, gp, 6055f
                  c.lui        t3, 3
                  c.lui        a1, 29
                  lui          zero, 683169
                  c.addi4spn   s1, sp, 400
                  c.nop
                  mulw         a3, s11, s7
                  c.slli       t5, 22
                  c.xor        a0, a4
                  andi         s0, a2, 785
                  remw         a3, s3, ra
                  blt          t3, s9, 6068f
6051:             c.srai       a0, 18
6052:             c.addw       a0, a4
                  c.slli       s2, 17
                  addw         t5, s3, s5
6055:             add          s8, t2, t1
                  c.subw       a0, a2
                  c.mv         a2, t2
                  c.andi       a3, 30
                  divuw        sp, t6, s0
                  divw         a5, a5, s11
                  c.srai       s1, 20
                  sllw         s7, s4, t2
                  srl          a4, s7, t1
                  sltu         a6, tp, s8
                  csrrc        t0, 0x340, s10
                  slt          a3, s0, a6
                  divuw        a1, s11, s9
6068:             c.sub        s1, a2
                  lui          s2, 1013922
                  slti         a1, t6, 1632
                  srliw        a5, s0, 21
                  srai         s0, a0, 55
                  srlw         t4, a4, s2
                  c.beqz       s1, 6087f
                  c.or         a0, s0
                  xor          s3, t5, s8
                  csrrs        sp, 0x340, a7
                  slliw        a0, gp, 27
                  c.addiw      s4, 24
                  beq          s4, s9, 6100f
                  auipc        s1, 742965
                  srlw         a0, sp, sp
                  bltu         a2, s9, 6099f
                  subw         gp, t5, t3
                  c.slli       a7, 29
                  bge          s1, s4, 6091f
6087:             c.add        a1, s7
                  beq          ra, a0, 6091f
                  fence
                  addw         zero, s10, t2
6091:             sraiw        s9, a3, 24
                  slt          s8, t4, tp
                  c.lui        a1, 22
                  divu         s2, s11, t5
                  fence
                  fence
                  slti         t1, a5, 1530
                  mulhu        a5, a4, a1
6099:             sraiw        s10, a3, 7
6100:             c.nop
                  c.xor        a4, a0
                  slli         t4, t4, 40
                  auipc        a3, 746420
                  remuw        a0, a2, a0
                  divuw        a5, s0, a5
                  csrrwi       s5, 0x340, 15
                  mul          t3, t4, s9
                  fence.i
                  auipc        t0, 652671
                  add          s8, s9, t2
                  fence
                  sll          a0, s5, s8
                  srliw        t1, a7, 9
                  c.addi16sp   sp, -16
                  bge          sp, gp, 6123f
                  c.xor        a2, s0
                  sltu         s5, s7, a7
                  and          a0, zero, s6
                  .4byte 0x00100073 # ebreak
                  rem          a3, t3, t4
                  csrrs        a5, 0x340, t0
                  fence
6123:             c.add        ra, s1
                  c.addw       a2, s0
                  sltiu        zero, t3, -542
                  remw         gp, s6, ra
                  sub          a7, sp, a0
                  sltiu        a0, s7, -1570
                  remuw        t2, s0, t3
                  srlw         sp, t3, zero
                  lui          a3, 1001506
                  addi         t5, t1, -116
                  mul          s9, t0, zero
                  c.nop
                  sub          s9, s9, zero
                  c.addi       s7, -1
                  mulw         sp, a7, s11
                  bgeu         s9, t6, 6151f
                  csrrs        zero, 0x340, t1
                  auipc        gp, 1007143
                  csrrw        s6, 0x340, ra
                  csrrsi       s3, 0x340, 0
                  remu         a3, s7, s8
                  bltu         t1, a5, 6161f
                  xori         a7, a3, 1442
                  andi         ra, t3, 252
                  subw         a1, t0, a1
                  xor          a2, t1, s6
                  mulhu        s10, s0, gp
                  c.andi       a1, -1
6151:             csrrci       s5, 0x340, 0
                  srl          t2, t2, gp
                  remw         s7, a7, a5
                  slli         s6, a5, 50
                  addiw        a3, t1, 73
                  slli         t4, t6, 14
                  c.add        a4, s0
                  mulhu        a0, ra, s4
                  or           t2, s4, s2
                  sllw         t2, s8, a1
6161:             c.addiw      a7, 9
                  c.and        a0, a5
                  nop
                  c.nop
                  c.xor        a1, a0
                  c.subw       a0, s0
                  sub          s10, t3, a5
                  and          a4, t2, t2
                  srl          t0, t2, a2
                  csrrwi       s2, 0x340, 31
                  addw         sp, t4, s3
                  divuw        t5, a3, t4
                  c.bnez       s0, 6191f
                  c.bnez       a1, 6193f
                  mulh         s0, s9, a0
                  slliw        a2, ra, 4
                  bltu         s5, t1, 6196f
                  slt          a7, t3, a7
                  c.sub        a3, a1
                  lui          a3, 797115
                  c.subw       a5, a1
                  c.addi16sp   sp, -16
                  andi         a7, t2, -1695
                  fence
                  c.srai       s1, 21
                  divw         a0, s5, s6
                  slti         s8, a5, 1696
                  bgeu         t6, s1, 6204f
                  sub          a6, tp, s1
                  srl          a3, s6, s7
6191:             c.or         s0, a1
                  srli         sp, t4, 19
6193:             andi         a7, a6, 659
                  c.ebreak;c.nop;
                  c.beqz       a5, 6213f
6196:             c.bnez       a3, 6200f
                  c.subw       a3, a2
                  sltiu        a0, s4, -1465
                  c.add        t2, t0
6200:             subw         a5, tp, a0
                  remw         t0, s7, s8
                  bne          s8, s9, 6204f
                  c.xor        a4, a0
6204:             srliw        s0, a6, 18
                  nop
                  div          s7, t2, a6
                  sll          t1, a6, s3
                  c.srli       a5, 29
                  csrrci       s10, 0x340, 22
                  divu         a6, s2, a3
                  fence.i
                  sub          t0, tp, t3
6213:             nop
                  div          s1, ra, s1
                  bne          a2, s1, 6229f
                  blt          t3, s10, 6224f
                  slliw        s6, t3, 2
                  c.and        s0, a1
                  slli         t5, s9, 1
                  sraw         t0, s5, a0
                  sltu         gp, s11, s3
                  divuw        s3, t2, s0
                  xori         a6, s11, -418
6224:             blt          s2, t5, 6241f
                  c.srai       a5, 19
                  sub          ra, a3, a2
                  remuw        a1, a2, s10
                  addi         t1, a4, -1555
6229:             div          t3, sp, a7
                  ori          sp, a6, 1345
                  csrrw        s8, 0x340, t1
                  div          t0, s11, t0
                  nop
                  c.addw       a2, a3
                  c.or         s0, a5
                  divuw        s8, s8, a6
                  subw         t2, s9, s6
                  sllw         t5, gp, t6
                  csrrci       zero, 0x340, 0
                  c.lui        a5, 3
6241:             addi         s2, gp, -963
                  sraw         s9, a6, a4
                  c.addi4spn   a3, sp, 128
                  divw         a3, t6, a6
                  c.subw       a0, a1
                  csrrsi       t3, 0x340, 0
                  c.andi       s0, 15
                  fence.i
                  c.nop
                  auipc        a6, 518461
                  csrrsi       t4, 0x340, 5
                  subw         a1, a6, t2
                  sra          t0, s0, s3
                  or           t3, a5, gp
                  div          s2, s5, a4
                  srliw        a3, s0, 13
                  c.xor        s0, a5
                  and          ra, sp, s1
                  slliw        a5, a2, 25
                  remu         a4, s5, sp
                  xor          t2, t0, s8
                  c.subw       a5, s1
                  mulhsu       s9, a2, a4
                  c.lui        a2, 25
                  csrrs        sp, 0x340, s7
                  csrrw        a3, 0x340, s4
                  nop
                  sraw         gp, s10, s1
                  sltiu        t1, s5, -1866
                  blt          s7, tp, 6287f
                  bltu         s6, s11, 6291f
                  .4byte 0x00100073 # ebreak
                  bge          a3, a7, 6283f
                  c.ebreak;c.nop;
                  bne          s4, sp, 6295f
                  .4byte 0x00100073 # ebreak
                  sltiu        s4, s6, 1817
                  mulhu        sp, s4, t0
                  remw         t0, a3, t4
                  c.ebreak;c.nop;
                  sltu         a0, s10, t4
                  c.addiw      a7, -1
6283:             c.xor        s1, s1
                  addw         t4, s2, s6
                  mulhsu       t5, s6, zero
                  rem          s2, t5, zero
6287:             slli         a2, gp, 40
                  c.subw       a4, s1
                  mulw         t1, gp, a7
                  srai         a1, t2, 41
6291:             c.srli       a5, 24
                  csrrs        s4, 0x340, s6
                  mulh         s5, t0, s7
                  csrrci       sp, 0x340, 26
6295:             c.subw       a0, a5
                  mulh         a7, s1, a1
                  divuw        a0, s4, a1
                  bne          a1, zero, 6303f
                  c.or         s0, a3
                  mulhu        s6, t0, a7
                  slt          s9, s4, t0
                  csrrc        t1, 0x340, t2
6303:             sllw         s2, s10, t1
                  srai         s0, t1, 9
                  c.addi4spn   a0, sp, 176
                  divw         sp, a6, t0
                  xori         a7, t4, 1001
                  slli         sp, t1, 46
                  c.addi       t4, 29
                  sllw         s9, t5, s8
                  slt          ra, t5, a3
                  sra          t2, s9, t2
                  c.or         s1, a5
                  c.li         s6, 16
                  mul          s9, ra, t6
                  c.or         a0, s1
                  c.beqz       a1, 6331f
                  beq          a1, s2, 6325f
                  subw         a3, t4, s11
                  auipc        a4, 100917
                  sra          a3, s6, a5
                  c.addi4spn   a3, sp, 384
                  bltu         s5, s5, 6336f
                  sra          t4, s8, t1
6325:             and          s9, a3, t2
                  csrrsi       s6, 0x340, 21
                  srliw        s0, a1, 1
                  slt          a4, a5, s4
                  c.addi16sp   sp, 160
                  c.addi16sp   sp, 464
6331:             bne          a6, a7, 6335f
                  csrrs        a4, 0x340, s11
                  csrrci       a0, 0x340, 5
                  c.slli       a7, 27
6335:             c.andi       a0, -1
6336:             c.addi16sp   sp, -16
                  c.xor        s0, a1
                  xor          a1, s7, s10
                  c.slli       t0, 20
                  addw         a1, t5, a4
                  divw         t4, tp, t2
                  c.addi16sp   sp, 96
                  c.addw       s0, s0
                  beq          a5, a7, 6347f
                  beq          s9, a4, 6359f
                  ori          s3, t5, 2008
6347:             addi         s7, a6, 1706
                  mulh         t0, t5, t6
                  slt          zero, s5, s1
                  c.addi4spn   a4, sp, 576
                  remu         s7, s0, t0
                  remw         t2, t0, s5
                  srli         a1, t6, 26
                  divuw        t3, a3, a0
                  slli         s1, s4, 54
                  divuw        ra, t4, s7
                  remu         a4, s11, a0
                  nop
6359:             c.ebreak;c.nop;
                  xor          gp, s9, s1
                  la           t4, region_0+1474 #start load_store_instr_stream_1
                  la           s7, region_1+293 #start load_store_instr_stream_0
                  sb           s1, 107(t4)
                  lbu          s2, 116(t4)
                  lb           t3, -174(s7)
                  lh           s3, 1357(s7)
                  lh           gp, 559(s7)
                  sw           s8, 130(t4)
                  sh           s7, -232(t4)
                  lb           a4, -156(s7)
                  lb           s6, 226(t4) #end load_store_instr_stream_1
                  lb           a7, 246(s7) #end load_store_instr_stream_0
                  srl          t1, s2, ra
                  srliw        a3, s1, 6
                  sltiu        a0, t2, -1071
                  c.and        a4, a4
                  addw         a7, sp, tp
                  remu         t3, t4, t4
                  sltu         s5, t1, sp
                  c.xor        a0, s1
                  c.nop
                  rem          s6, a0, gp
                  mul          s6, a0, t1
                  blt          a7, s11, 6385f
                  csrrw        s6, 0x340, t2
                  c.xor        a5, a0
                  sltu         s4, t1, a7
                  csrrwi       s4, 0x340, 25
                  slli         t1, t5, 11
                  sra          t2, s0, s10
                  srai         s0, a3, 62
                  c.add        t5, a2
                  sraw         a3, s4, a4
                  lui          t1, 572013
                  divu         s2, s2, a3
                  slti         s2, a5, 593
6385:             addiw        zero, a3, -1376
                  c.srli       a3, 2
                  slt          t2, ra, t5
                  sltu         ra, t3, s7
                  sraw         a5, s4, s0
                  c.addw       a4, s1
                  sra          a2, a1, ra
                  xor          s4, s2, s4
                  c.ebreak;c.nop;
                  csrrci       a0, 0x340, 20
                  c.add        a0, s4
                  slliw        s7, s4, 23
                  rem          s6, s3, s4
                  divw         t5, a3, sp
                  sub          s2, a7, t2
                  add          a7, s9, gp
                  remuw        t4, gp, t4
                  andi         s4, t4, -512
                  rem          t2, s10, t4
                  csrrci       a7, 0x340, 0
                  divu         a7, s8, t2
                  divuw        a5, a4, a7
                  srlw         s8, sp, a2
                  csrrc        zero, 0x340, t1
                  sltu         a7, s8, t2
                  divuw        s4, s7, s1
                  c.add        ra, tp
                  mulw         a3, a5, t2
                  srl          t0, s1, a7
                  srli         s4, t2, 14
                  c.xor        a5, a3
                  c.and        a2, s0
                  slt          zero, t6, sp
                  c.addi4spn   s0, sp, 608
                  sltiu        s1, gp, 1250
                  addi         a0, zero, -10 #init loop 0 counter
                  c.srli       s0, 19
                  rem          a1, s11, a2
                  c.mv         t4, t5
                  c.addiw      a7, 8
                  remuw        gp, s8, t6
                  addi         zero, zero, 0 #init loop 0 limit
                  addiw        sp, tp, -1391
                  addiw        a4, a1, -54
                  c.srli       a4, 15
                  srl          t0, s11, a3
                  mulh         s0, s9, a1
                  .4byte 0x00100073 # ebreak
main_127_0_t:     ori          sp, gp, 1230
                  addi         a0, a0, 5 #update loop 0 counter
                  slt          t2, a4, s2
                  mulhsu       t1, s10, s7
                  c.bnez       a0, main_127_0_t #branch for loop 0
                  addiw        t3, a6, -834
                  c.xor        a4, a0
                  csrrc        s9, 0x340, s7
                  c.slli       s4, 27
                  slti         s10, t6, -2004
                  csrrci       t3, 0x340, 0
                  mulhsu       a2, s8, s2
                  addiw        zero, s4, -1160
                  auipc        t0, 122171
                  lui          a7, 941465
                  c.addi4spn   a1, sp, 960
                  csrrw        ra, 0x340, a4
                  sraw         s6, a0, ra
                  c.andi       a3, -1
                  rem          t4, t5, a6
                  srli         a5, s5, 4
                  bgeu         s6, s8, 6452f
                  la           ra, region_1+872 #start load_store_instr_stream_1
                  la           a7, region_0+1176 #start load_store_instr_stream_0
                  sd           s1, -8(ra)
                  sb           zero, -118(a7)
                  lh           a1, 10(ra)
                  lbu          s7, 15(ra)
                  lbu          s9, 54(a7)
                  sb           a7, -15(ra)
                  lbu          t4, 117(a7)
                  lb           a1, -122(a7)
                  lbu          s9, 74(a7)
                  sw           s2, 40(a7)
                  lbu          s7, 1(ra)
                  sb           a4, -5(ra) #end load_store_instr_stream_1
                  lb           a6, 178(a7) #end load_store_instr_stream_0
                  divu         s5, t2, ra
                  sll          gp, t6, s5
                  remu         t3, a1, t1
                  addiw        a6, t0, 710
                  srlw         t0, s8, s8
                  c.lui        t2, 3
                  csrrci       s5, 0x340, 28
                  sraiw        a4, s4, 3
                  srli         t4, t5, 36
                  mulh         ra, a6, s2
                  csrrc        a4, 0x340, s10
                  c.and        a5, a3
                  srlw         t0, sp, s11
                  c.addi4spn   a3, sp, 896
                  bne          a4, t2, 6466f
                  csrrw        t3, 0x340, a0
6452:             c.srai       a1, 15
                  c.srai       a5, 2
                  div          a1, a5, s8
                  srliw        s10, s8, 19
                  c.addiw      a1, -1
                  slt          a6, t1, tp
                  nop
                  c.addi16sp   sp, -16
                  c.lui        a4, 19
                  c.andi       a1, 17
                  c.bnez       a3, 6479f
                  c.addw       a2, a5
                  c.lui        s2, 16
                  c.and        a5, a5
6466:             srliw        a2, a4, 7
                  ori          zero, s3, 1349
                  srlw         s1, s11, s6
                  subw         a3, tp, t5
                  xori         s2, s9, -335
                  auipc        a4, 81158
                  div          t3, t1, a7
                  addi         a1, s9, -440
                  rem          s2, s9, s4
                  and          a6, s6, s6
                  csrrci       t3, 0x340, 26
                  bge          a5, s1, 6480f
                  div          t3, a3, s3
6479:             nop
6480:             mulhsu       a5, s5, s2
                  divw         s0, a3, a6
                  mulhu        a3, s5, s7
                  c.nop
                  .4byte 0x00100073 # ebreak
                  fence
                  csrrs        t5, 0x340, zero
                  c.and        a5, a5
                  slli         t0, a3, 23
                  c.lui        a1, 27
                  slliw        s8, t5, 26
                  bge          s1, zero, 6498f
                  sraiw        s8, a3, 24
                  divw         s4, ra, s1
                  sraw         a5, s5, a4
                  sllw         a3, t5, s9
                  c.li         s5, 12
                  c.addiw      s1, 25
6498:             fence
                  c.andi       s1, -1
                  c.mv         s5, a4
                  divuw        s2, s1, a3
                  srlw         a1, s7, a6
                  fence
                  csrrsi       a4, 0x340, 31
                  slliw        a6, s9, 22
                  bltu         t5, gp, 6524f
                  c.lui        t3, 13
                  sll          ra, s6, s9
                  csrrs        gp, 0x340, a4
                  and          t5, a7, t5
                  c.subw       s1, s1
                  c.subw       a0, a2
                  c.andi       a3, 25
                  c.or         a5, a5
                  c.andi       a5, 8
                  csrrci       t2, 0x340, 0
                  bge          t3, a5, 6525f
                  c.slli       t1, 19
                  csrrci       a0, 0x340, 17
                  mulh         s9, ra, s11
                  addi         s9, t6, 1832
                  c.li         a3, -1
                  sraw         t2, tp, s3
6524:             csrrci       s0, 0x340, 27
6525:             csrrci       a2, 0x340, 22
                  c.slli       s3, 27
                  slt          a0, s0, s1
                  fence
                  mulhu        s2, gp, s1
                  bltu         a7, a5, 6546f
                  c.xor        s1, s0
                  c.lui        a6, 2
                  mul          a6, s4, a4
                  sraiw        s10, s1, 0
                  divu         t5, t5, t4
                  csrrw        s6, 0x340, a1
                  div          a0, a3, ra
                  .4byte 0x00100073 # ebreak
                  remuw        t0, a5, a0
                  c.slli       t0, 7
                  c.mv         gp, a1
                  addi         s10, s3, -1030
                  sltu         zero, a7, gp
                  bge          s9, t6, 6560f
                  c.slli       s7, 1
6546:             lui          a7, 464477
                  remw         a3, t0, s5
                  slti         s7, a2, -546
                  c.addi16sp   sp, -16
                  sll          a4, tp, s3
                  c.addi4spn   a5, sp, 720
                  c.add        t0, t4
                  csrrw        s10, 0x340, tp
                  slliw        a3, s5, 5
                  div          a7, t4, a7
                  c.mv         t1, t1
                  c.srli       a1, 25
                  subw         ra, a3, t5
                  c.beqz       a4, 6569f
6560:             csrrwi       t2, 0x340, 29
                  addi         a4, s8, 1106
                  divw         t5, a2, t6
                  addi         a4, s6, -987
                  c.subw       s0, a5
                  csrrc        t5, 0x340, ra
                  c.addi       s9, 17
                  andi         a0, a7, -1279
                  remu         t4, s4, a3
6569:             srl          t4, ra, t0
                  c.ebreak;c.nop;
                  srai         s3, s0, 20
                  c.beqz       a0, 6574f
                  addw         s4, t5, s8
6574:             fence
                  xori         a4, s3, -433
                  srai         s5, t0, 47
                  mul          t3, s0, zero
                  csrrsi       a6, 0x340, 0
                  c.addiw      a3, 30
                  div          zero, t3, s9
                  divw         t0, a4, zero
                  srai         a4, sp, 8
                  or           t0, a0, a1
                  csrrci       s7, 0x340, 0
                  blt          ra, gp, 6602f
                  slli         s3, t2, 7
                  bltu         sp, t0, 6605f
                  .4byte 0x00100073 # ebreak
                  c.and        a1, a4
                  csrrsi       a6, 0x340, 0
                  auipc        a4, 830262
                  remw         t5, a5, s4
                  slt          sp, s9, a4
                  srliw        s3, tp, 21
                  add          s9, a2, t0
                  fence
                  add          ra, a4, t1
                  bne          a7, sp, 6618f
                  srai         s8, s1, 33
                  divw         s3, a1, t1
                  bltu         tp, t3, 6605f
6602:             addw         t2, t1, s3
                  srliw        ra, zero, 26
                  and          t1, s8, s10
6605:             c.lui        t1, 4
                  mulh         t3, s6, a6
                  c.add        s10, s3
                  csrrs        s9, 0x340, s3
                  srli         a1, t1, 51
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, 48
                  divw         s9, t1, zero
                  srai         sp, a6, 7
                  c.bnez       a4, 6619f
                  rem          a5, s9, s3
                  csrrw        a4, 0x340, a4
                  srliw        t1, s0, 26
6618:             and          a3, t1, s9
6619:             slli         a5, s5, 14
                  srl          t4, s10, a2
                  div          s2, s6, a0
                  srlw         s0, s8, a0
                  slli         s5, a1, 50
                  slti         s5, t6, -1392
                  csrrci       a1, 0x340, 22
                  c.lui        t2, 16
                  mulhsu       a1, t3, a2
                  mulw         t1, t2, gp
                  sra          t3, zero, s11
                  c.sub        a3, a3
                  sub          s4, a4, tp
                  slli         a7, a0, 32
                  bltu         s2, s7, 6641f
                  c.srai       a0, 1
                  sltu         t5, t2, s3
                  srl          t1, a3, sp
                  div          gp, gp, s1
                  csrrci       s9, 0x340, 12
                  c.beqz       a4, 6644f
                  c.beqz       a4, 6654f
6641:             csrrsi       s6, 0x340, 0
                  sltu         s0, t4, sp
                  c.subw       a5, a2
6644:             slt          a4, a1, a1
                  srliw        a5, s2, 5
                  csrrs        s8, 0x340, a5
                  c.addi       s0, 20
                  c.subw       a3, a1
                  mulw         s5, s0, ra
                  c.srli       a2, 25
                  c.slli       s10, 26
                  c.addi16sp   sp, 48
                  c.slli       a7, 28
6654:             mulw         a6, a6, t3
                  csrrs        t1, 0x340, s11
                  remw         s1, s2, t3
                  c.andi       a5, 15
                  slliw        t2, t0, 28
                  xor          s2, a5, a5
                  c.addi       ra, 1
                  slliw        s6, s10, 6
                  remw         gp, s8, s9
                  c.addi       gp, -1
                  xor          t1, t1, s0
                  c.add        t3, t2
                  csrrci       t4, 0x340, 29
                  xor          ra, s8, s10
                  slt          a3, t6, t6
                  add          s7, a6, zero
                  lui          s7, 243957
                  csrrwi       s7, 0x340, 0
                  srliw        s4, t0, 10
                  c.addw       a5, s1
                  sltiu        sp, t1, -949
                  bltu         gp, a3, 6694f
                  bne          s4, zero, 6694f
                  slliw        t0, s7, 26
                  sub          zero, gp, s11
                  c.beqz       a4, 6692f
                  nop
                  bne          t0, s10, 6684f
                  c.sub        a0, s1
                  sub          t1, s9, zero
6684:             lui          s1, 1015621
                  srlw         zero, t5, a2
                  c.slli       a5, 18
                  csrrwi       s5, 0x340, 30
                  srl          t2, gp, sp
                  c.add        s3, a6
                  divw         s1, s0, s0
                  remu         s1, ra, a4
6692:             divw         a2, gp, t3
                  c.beqz       a5, 6713f
6694:             sltiu        t5, t6, 1917
                  la           s4, region_0+177 #start riscv_hazard_instr_stream_12
                  lb           a7, 49(s4)
                  lb           a7, 44(s4)
                  sltiu        a7, s1, -93
                  sh           s3, -31(s4)
                  srlw         t5, s3, s3
                  srlw         s3, a7, t5
                  lbu          a7, -20(s4)
                  lbu          t5, 61(s4)
                  c.ebreak;c.nop;
                  xor          s1, s7, s3
                  c.subw       a0, a0
                  sw           a7, 27(s4)
                  ld           s7, 63(s4)
                  sw           a0, -1(s4)
                  addiw        s7, s1, -205
                  sb           s3, -39(s4)
                  lh           a7, 1(s4)
                  lhu          a0, 41(s4)
                  lbu          s7, 40(s4)
                  srl          a0, a7, a0
                  sb           t5, 21(s4)
                  lh           t5, -31(s4)
                  lb           s7, -36(s4)
                  remu         s1, s1, t5
                  lb           s3, -40(s4)
                  lb           s3, 15(s4)
                  divu         s1, a7, a0
                  sb           t5, -33(s4)
                  lh           a0, -43(s4)
                  mulw         s1, a0, a0
                  lbu          a7, -12(s4)
                  lbu          s7, 24(s4)
                  slti         s3, s1, -703
                  lb           s7, 51(s4)
                  srli         t5, a0, 35
                  lh           a7, 53(s4)
                  c.sub        a0, s1
                  lui          t5, 327966
                  rem          a7, s3, t5
                  xor          t5, a7, s1
                  lw           s3, 63(s4)
                  lb           a7, 23(s4)
                  sb           a7, 10(s4)
                  sw           a7, 23(s4)
                  addiw        s7, s3, -905
                  or           s3, s7, s3
                  addiw        s7, s1, 62
                  slt          a7, t5, s3
                  sb           s7, -42(s4) #end riscv_hazard_instr_stream_12
                  nop
                  add          s5, s0, s0
                  sltiu        s2, a5, 1573
                  slli         a6, a6, 40
                  csrrci       t2, 0x340, 0
                  sltiu        s6, tp, 1103
                  rem          t0, a7, sp
                  c.ebreak;c.nop;
                  sra          s1, a1, s0
                  nop
                  addiw        t3, s5, -1679
                  c.addw       s0, a3
                  c.li         t1, 28
                  c.sub        a0, a0
                  csrrci       a0, 0x340, 7
                  mulh         t5, t4, s10
                  bltu         s6, a2, 6730f
                  add          ra, s3, s5
6713:             slt          a5, tp, s11
                  mulw         s5, s4, a6
                  blt          t2, t4, 6719f
                  srliw        ra, s11, 9
                  c.li         s8, 9
                  remu         s7, a2, s4
6719:             sltiu        s2, t3, 268
                  and          s9, s5, s5
                  c.mv         s4, s6
                  remw         ra, t2, s11
                  c.addw       s1, a4
                  bgeu         s4, s6, 6744f
                  c.xor        a4, a1
                  nop
                  divw         t5, s0, gp
                  slli         s9, s4, 32
                  beq          s1, s6, 6742f
6730:             addiw        s4, s8, -777
                  sllw         sp, s0, t5
                  remuw        s3, t5, s5
                  slliw        t5, s6, 14
                  mulw         a6, ra, a2
                  c.sub        a3, a5
                  c.mv         s4, a3
                  addiw        a6, t6, 966
                  c.mv         s8, sp
                  divu         a4, tp, t1
                  sra          t1, s4, s11
                  divuw        s1, s0, s9
6742:             srli         s6, s7, 33
                  bge          t2, s3, 6756f
6744:             sltu         s10, s2, a0
                  mulw         ra, s0, s4
                  mulw         t5, s7, a4
                  csrrci       s4, 0x340, 0
                  csrrwi       s10, 0x340, 8
                  mulh         s5, s6, t0
                  slti         s9, s7, -1621
                  csrrsi       s3, 0x340, 0
                  xor          s7, a3, a5
                  sra          a7, gp, s7
                  remuw        s4, s6, s11
                  c.or         s1, a1
6756:             c.addiw      t1, 23
                  csrrw        s9, 0x340, s2
                  sltiu        s0, t3, 766
                  c.addw       s1, a0
                  srli         s7, s6, 13
                  remuw        a2, a7, s5
                  .4byte 0x00100073 # ebreak
                  blt          s6, s9, 6767f
                  or           s6, s8, t5
                  csrrwi       a1, 0x340, 23
                  c.srai       s1, 12
6767:             xor          s5, s7, a1
                  lui          s0, 436385
                  fence.i
                  csrrwi       t0, 0x340, 12
                  andi         t2, s11, -1630
                  addi         s6, a6, -74
                  divw         s3, s9, ra
                  c.and        a3, s1
                  mulh         t4, s10, gp
                  slli         s8, s4, 48
                  beq          t3, s11, 6795f
                  srl          s4, t3, gp
                  slliw        s5, s8, 17
                  sraw         gp, s3, gp
                  c.nop
                  csrrwi       s10, 0x340, 8
                  addiw        a5, a0, -942
                  blt          ra, s8, 6786f
                  lui          s1, 547163
6786:             addw         a6, s3, s11
                  bne          ra, a7, 6803f
                  div          a0, gp, s4
                  c.addi4spn   a3, sp, 192
                  addw         t1, t6, s0
                  fence
                  sllw         t0, t0, s11
                  sraw         s10, a1, a3
                  addiw        t5, a0, 1600
6795:             c.and        a4, s1
                  c.nop
                  sub          s6, s9, s0
                  xori         s6, s3, -476
                  slt          a1, s11, t2
                  divw         s0, a0, a2
                  lui          s2, 873169
                  add          t4, t0, s10
6803:             c.xor        a4, a0
                  c.srli       a0, 19
                  remu         s1, ra, tp
                  or           t2, s2, s6
                  or           a1, t0, ra
                  mulh         a1, s11, a0
                  addw         t4, a2, s11
                  c.beqz       a3, 6830f
                  mul          s3, sp, a3
                  slt          a0, gp, t0
                  slliw        t0, t1, 9
                  remw         a5, tp, a4
                  fence.i
                  sll          s9, zero, ra
                  fence
                  bge          t3, gp, 6826f
                  srl          a3, a7, t4
                  bgeu         s7, a4, 6823f
                  bltu         s1, t6, 6837f
                  sub          sp, s8, s8
6823:             divu         s10, zero, s1
                  fence.i
                  sll          t0, s3, s2
6826:             srai         a1, s6, 30
                  mul          s10, zero, ra
                  auipc        s8, 153054
                  c.nop
6830:             c.or         s1, a5
                  c.xor        a4, a3
                  slt          s5, t2, a3
                  xori         s0, a5, -890
                  c.andi       a4, -1
                  bne          a4, t2, 6852f
                  csrrci       s4, 0x340, 29
6837:             divuw        t0, t1, s5
                  c.or         a5, a1
                  .4byte 0x00100073 # ebreak
                  nop
                  c.nop
                  sll          s3, t5, gp
                  sltu         a6, t3, s5
                  c.li         a1, -1
                  c.xor        a2, a5
                  mulhu        a3, a1, s0
                  c.srai       s1, 20
                  addi         s2, a5, 1241
                  c.sub        a1, a5
                  c.mv         s4, sp
                  sltiu        s9, a5, -1704
6852:             c.srli       a3, 3
                  c.addi4spn   a1, sp, 560
                  andi         a3, t6, -1484
                  remu         sp, t5, zero
                  mulw         s10, a6, t0
                  remw         ra, a0, t6
                  c.add        s0, tp
                  c.addiw      a1, -1
                  divu         sp, ra, t3
                  mulw         a7, s2, s2
                  c.add        a3, s6
                  slli         t4, t0, 54
                  auipc        t0, 345084
                  or           s10, tp, t0
                  add          s5, s6, a3
                  c.srli       a0, 3
                  c.or         a1, a0
                  mulhsu       a2, t5, a1
                  add          t2, a0, t4
                  addiw        s1, zero, -1483
                  srl          a0, ra, s11
                  srli         t5, s10, 31
                  srai         a1, tp, 22
                  c.srli       a4, 1
                  addi         a2, sp, 394
                  remu         s7, gp, s10
                  srliw        a3, s3, 22
                  remuw        s3, s1, a2
                  c.xor        a2, a4
                  mulw         a2, t0, ra
                  addiw        a7, s6, -625
                  sra          a2, s8, s0
                  c.ebreak;c.nop;
                  bltu         tp, a4, 6892f
                  sub          a3, t3, t2
                  bgeu         s0, s3, 6892f
                  c.srli       a1, 18
                  divuw        t3, s4, a0
                  c.xor        a5, a1
                  sraiw        s8, sp, 19
6892:             divuw        s10, s10, s2
                  la x4, test_done
                  jalr x0, x4, 0
test_done:        
                  li gp, 1
                  ecall
sub_4:            addi         t6, t6, -80
                  .4byte 0x00100073 # ebreak
                  divw         s10, a5, s0
                  sra          t4, a7, a5
                  sd           gp, 8(t6)
                  csrrs        t1, 0x340, sp
                  c.andi       a4, -1
                  sltu         a2, a4, s1
                  csrrwi       a1, 0x340, 15
                  sraw         s8, gp, a2
                  auipc        s3, 992573
                  c.li         s0, 29
                  srl          t3, a4, sp
                  addiw        t0, t3, 51
sub_4_j8:         jal          gp, sub_5 #jump sub_4 -> sub_5
                  la           t1, region_0+1243 #start riscv_hazard_instr_stream_3
                  addiw        s0, t3, -819
                  lhu          a6, -85(t1)
                  c.ebreak;c.nop;
                  sraw         s1, gp, s9
                  c.ebreak;c.nop;
                  ori          gp, s0, -714
                  lbu          t3, 10(t1)
                  c.lui        s9, 11
                  nop
                  csrrwi       a6, 0x340, 12
                  sh           t3, -101(t1)
                  lh           s1, -129(t1)
                  sw           s1, -243(t1)
                  lhu          t3, 177(t1)
                  lb           s1, -94(t1)
                  addiw        gp, s0, 1449
                  sh           s1, -17(t1)
                  lh           gp, -109(t1)
                  csrrw        t3, 0x340, s9
                  lb           s1, -48(t1)
                  addiw        gp, s9, -842
                  xor          gp, t3, s9
                  sb           gp, 82(t1)
                  lhu          s9, 115(t1)
                  lbu          s0, -28(t1)
                  csrrc        s0, 0x340, t3
                  c.srai       s0, 10
                  mul          a6, a6, gp
                  lhu          gp, -101(t1)
                  div          a6, t3, s0
                  sb           gp, 188(t1)
                  lb           s9, 63(t1)
                  c.addw       s0, s0
                  sub          t3, s0, s9
                  sraw         s1, a6, s0
                  lb           t3, -219(t1)
                  c.addw       s1, s1
                  lb           a6, 186(t1)
                  slliw        t3, s0, 17
                  ori          a6, s9, -451
                  div          s9, s0, a6
                  lb           t3, 191(t1)
                  lb           gp, -46(t1)
                  c.sub        s1, s1
                  sb           gp, 87(t1)
                  lb           a6, -177(t1) #end riscv_hazard_instr_stream_3
                  la           a0, region_1+1595 #start load_store_instr_stream_1
                  la           s6, region_0+258 #start load_store_instr_stream_0
                  sb           t2, 46(a0)
                  lbu          s2, -1541(a0)
                  sb           s8, 7(s6)
                  lb           s9, -1044(a0)
                  sh           s8, -12(s6)
                  sb           a2, 259(a0)
                  lhu          a4, 143(a0)
                  lbu          a6, 2(s6)
                  ld           t5, 269(a0)
                  sb           s0, -7(s6)
                  sw           s1, -155(a0)
                  lbu          a6, -1391(a0)
                  sb           tp, -2(s6)
                  lbu          s2, -816(a0) #end load_store_instr_stream_1
                  sb           s3, -9(s6) #end load_store_instr_stream_0
                  la           s6, region_1+119 #start riscv_load_store_hazard_instr_stream_3
                  sb           a0, 62(s6)
                  c.addi4spn   a3, sp, 960
                  lb           s1, -55(s6)
                  or           a5, s4, s2
                  lw           s9, -55(s6)
                  lhu          s8, -13(s6)
                  lb           gp, 4(s6)
                  lbu          a2, -36(s6)
                  lbu          s0, -36(s6)
                  slt          s7, s11, t6
                  rem          t3, s3, s8
                  lb           a3, -36(s6)
                  sb           s11, -36(s6)
                  sb           s1, -36(s6)
                  lbu          t0, 34(s6)
                  lb           s7, 40(s6)
                  sb           t5, 40(s6)
                  sd           s7, -31(s6)
                  lhu          s5, 25(s6) #end riscv_load_store_hazard_instr_stream_3
                  la           s2, region_1+57 #start load_store_instr_stream_1
                  la           s10, region_0+1270 #start load_store_instr_stream_0
                  sb           s7, 721(s10)
                  lbu          t0, 50(s2)
                  lhu          s3, 43(s2)
                  sb           s7, -41(s2)
                  lb           s4, 23(s2)
                  sb           s11, -941(s10)
                  lbu          ra, 14(s2)
                  sb           a1, -625(s10)
                  lb           s0, 34(s2)
                  sb           sp, -297(s10)
                  lb           t5, 40(s2) #end load_store_instr_stream_1
                  sb           s2, 447(s10) #end load_store_instr_stream_0
                  la           t5, region_0+1301 #start load_store_instr_stream_1
                  la           t2, region_1+1263 #start load_store_instr_stream_0
                  lbu          ra, -20(t5)
                  sw           t1, 49(t2)
                  lbu          s8, -16(t5)
                  lhu          s3, -49(t5)
                  sb           a2, -6(t2)
                  sb           s10, 64(t5)
                  lw           s3, -9(t5)
                  lhu          a1, -57(t2)
                  sh           t4, -61(t5)
                  sw           a2, 51(t5)
                  lhu          a7, 41(t2)
                  sh           a2, 23(t5) #end load_store_instr_stream_1
                  sb           a1, -60(t2) #end load_store_instr_stream_0
                  la           a2, region_1+1075 #start load_store_instr_stream_2
                  la           t2, region_1+690 #start load_store_instr_stream_0
                  lbu          s2, 16(a2)
                  la           a3, region_1+76 #start load_store_instr_stream_3
                  sb           s8, 117(a3)
                  la           t4, region_1+1481 #start load_store_instr_stream_4
                  lb           s2, 147(t2)
                  la           a0, region_1+347 #start load_store_instr_stream_1
                  sb           s9, -2(a2)
                  lw           a7, -15(a2)
                  lb           s4, 2(t4)
                  lb           gp, -37(a3)
                  sb           t2, -13(t4)
                  lb           s10, -12(a2)
                  lbu          t3, 214(t2)
                  lbu          s1, 14(a0)
                  sh           zero, -5(t4)
                  lbu          sp, 9(a3)
                  lbu          s10, -76(a0)
                  sh           a0, 208(a3)
                  lh           t5, 9(t4)
                  lb           t3, -7(a2)
                  sb           s7, 201(t2)
                  lbu          a6, 10(t4)
                  lwu          t1, -275(a0)
                  sb           gp, 168(t2)
                  lh           s10, 13(a2)
                  lb           s7, -5(t4)
                  lh           ra, -211(a0)
                  sb           t0, 12(t4) #end load_store_instr_stream_4
                  lh           a1, -13(a2)
                  lh           a4, -224(t2)
                  lb           t0, -10(a2)
                  lb           t0, 16(a2) #end load_store_instr_stream_2
                  lb           sp, 68(t2)
                  lb           s3, 55(a3) #end load_store_instr_stream_3
                  lbu          ra, 568(a0) #end load_store_instr_stream_1
                  lb           a7, 188(t2)
                  lbu          s10, 39(t2) #end load_store_instr_stream_0
                  la           a6, region_0+511 #start riscv_hazard_instr_stream_6
                  sll          a3, t3, a3
                  lb           s6, 60(a6)
                  divuw        t0, s6, a3
                  addi         s6, a3, 1977
                  add          t0, a0, a0
                  lbu          a3, 26(a6)
                  lb           t0, 21(a6)
                  lb           s0, 2(a6)
                  lb           a0, -50(a6)
                  sd           s0, 17(a6)
                  lbu          a3, -4(a6)
                  lhu          a3, -15(a6)
                  lbu          t3, 39(a6)
                  sh           s0, -55(a6)
                  lb           a3, -30(a6)
                  c.mv         a0, a0
                  c.ebreak;c.nop;
                  c.subw       s0, a0
                  lh           a3, -35(a6)
                  slli         s6, a0, 2
                  sb           s0, -20(a6)
                  csrrc        t3, 0x340, a0
                  rem          t3, a0, t3
                  sub          t0, t0, s6
                  fence.i
                  sh           s0, -9(a6)
                  lbu          s0, 54(a6)
                  sb           a0, -14(a6)
                  sraiw        a0, t3, 13
                  sb           t3, 59(a6)
                  lb           s0, -6(a6)
                  srai         a0, a0, 45
                  csrrwi       a3, 0x340, 1
                  c.nop
                  addiw        t0, a0, -714
                  sh           a3, 13(a6)
                  sb           t0, 4(a6)
                  lb           s0, -30(a6)
                  c.srai       s0, 16
                  c.addi       s6, 18
                  andi         s0, t3, 2019
                  lb           t3, 22(a6)
                  lb           t0, 18(a6)
                  remw         t3, a3, t0
                  mulw         s0, s6, s6
                  sh           t0, 55(a6)
                  divu         a3, t0, t0
                  mulh         a0, a0, a0
                  sh           s0, -47(a6)
                  sh           t0, 43(a6) #end riscv_hazard_instr_stream_6
sub_4_13:         jal          gp, 0f
0:                c.j          22f
1:                jal          ra, 8f
2:                jal          t1, 4f
3:                c.j          10f
4:                jal          ra, 24f
5:                jal          ra, 11f
6:                c.j          5b
7:                jal          ra, 19f
8:                c.j          16f
9:                jal          ra, 23f
10:               c.j          7b
11:               jal          ra, 3b
12:               c.j          9b
13:               c.j          20f
14:               jal          ra, 18f
15:               jal          t1, 13b
16:               c.j          14b
17:               c.j          1b
18:               c.j          12b
19:               c.j          2b
20:               jal          ra, 21f
21:               jal          ra, 17b
22:               c.j          15b
23:               c.j          6b
24:               mulhsu       s1, a7, t5
                  la           s2, region_0+1639 #start load_store_instr_stream_1
                  la           s3, region_1+1745 #start load_store_instr_stream_0
                  sb           t2, -39(s3)
                  lw           gp, -17(s3)
                  sb           t0, -18(s3)
                  sb           s0, 26(s2)
                  lbu          s9, -14(s3)
                  lh           gp, -9(s2)
                  sb           t6, 48(s2)
                  sh           a2, -41(s2)
                  lbu          a6, -32(s2)
                  lbu          gp, -30(s3)
                  lw           t4, 9(s2)
                  sb           t3, 25(s3)
                  sh           a0, -5(s2)
                  sb           a1, 16(s3)
                  lb           t1, 10(s2) #end load_store_instr_stream_1
                  lb           sp, 38(s3)
                  sb           s5, -51(s3) #end load_store_instr_stream_0
                  la           a6, region_0+1249 #start riscv_hazard_instr_stream_0
                  sb           t3, -1(a6)
                  auipc        t3, 379018
                  sllw         s3, s1, s1
                  c.lui        s1, 19
                  c.and        a2, a3
                  lb           t4, 16(a6)
                  sra          s3, s1, t4
                  sb           t4, 6(a6)
                  srai         a3, a3, 0
                  xor          s3, t3, s1
                  srai         t4, t4, 19
                  lw           a2, -5(a6)
                  lh           t3, -7(a6)
                  c.and        a3, a3
                  c.li         t3, 21
                  sraiw        s1, t3, 10
                  rem          t4, s3, a3
                  lh           s1, 15(a6)
                  lb           s1, -13(a6)
                  slti         s1, t3, 504
                  c.subw       s1, a2
                  lwu          t3, 7(a6)
                  sllw         t4, a3, t4
                  c.ebreak;c.nop;
                  subw         t3, s3, t4
                  divw         a3, t3, s3
                  srai         s1, s1, 26
                  sraiw        a3, t3, 0
                  lhu          s3, 5(a6)
                  lb           a2, 14(a6)
                  lb           a3, -4(a6) #end riscv_hazard_instr_stream_0
                  la           a1, region_0+199 #start load_store_instr_stream_0
                  la           a4, region_0+998 #start load_store_instr_stream_3
                  la           t4, region_0+435 #start load_store_instr_stream_2
                  la           s1, region_0+1784 #start load_store_instr_stream_1
                  sb           t4, -93(a4)
                  lb           a5, -3(a1)
                  lbu          zero, -167(a4)
                  lhu          t1, 16(s1)
                  la           a3, region_0+1138 #start load_store_instr_stream_4
                  lb           s6, 2(s1)
                  lbu          t5, -14(s1)
                  lhu          s7, -27(a1)
                  lw           a6, -346(a4)
                  lbu          s4, 44(a1)
                  lb           s3, 5(s1)
                  sh           a3, -53(t4)
                  sb           tp, -7(t4)
                  lbu          a7, -33(t4)
                  lb           a7, -219(a3)
                  lb           s5, -6(s1)
                  lbu          s3, -376(a3)
                  lb           s9, -4(t4)
                  lb           a6, -4(a1)
                  sb           a0, -473(a4)
                  lb           gp, -52(t4)
                  lbu          s9, 32(a1)
                  sb           a7, -449(a4)
                  sd           t5, -3(t4)
                  lbu          s6, 15(s1)
                  lbu          t2, 859(a3)
                  sb           t6, 54(a1)
                  lb           t0, -21(a4)
                  c.sw         a5, 4(s1)
                  lbu          a2, -15(s1)
                  lb           s5, 650(a3)
                  lbu          zero, 18(t4)
                  lbu          s6, -62(a1)
                  lbu          s9, -179(a3)
                  lbu          t5, -4(t4)
                  lbu          zero, 28(t4)
                  lh           t0, -188(a3)
                  sb           t1, -2(s1)
                  lb           a5, 630(a4)
                  lb           sp, -715(a3)
                  lb           s2, 16(a1)
                  ld           zero, 1(a1)
                  lbu          s6, 10(s1) #end load_store_instr_stream_1
                  sb           t1, 43(a3)
                  sh           s5, -828(a4)
                  lb           s9, -76(a4) #end load_store_instr_stream_3
                  lh           ra, -1032(a3) #end load_store_instr_stream_4
                  sb           a3, 54(t4) #end load_store_instr_stream_2
                  lb           a5, 26(a1) #end load_store_instr_stream_0
                  la           sp, region_1+71 #start riscv_load_store_hazard_instr_stream_6
                  csrrw        t0, 0x340, a2
                  sb           sp, 428(sp)
                  sb           zero, 1611(sp)
                  sw           t2, -3(sp)
                  divuw        t0, t1, s9
                  sb           s1, -4(sp)
                  lb           s8, -4(sp)
                  lhu          t3, 1135(sp)
                  sb           s9, 201(sp)
                  lh           s3, 201(sp)
                  slliw        a2, zero, 12
                  sd           a1, 201(sp)
                  lbu          s6, 1550(sp)
                  lb           ra, 222(sp)
                  c.and        a3, a2
                  lh           ra, 271(sp)
                  c.andi       a3, -1
                  sb           a4, 271(sp)
                  lh           s7, 271(sp)
                  rem          t5, a5, s7
                  sb           s10, 271(sp)
                  lbu          s1, 271(sp)
                  ori          t1, t1, 735
                  lb           s3, 241(sp)
                  sh           s2, 241(sp)
                  lhu          a2, 1661(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           t4, region_0+381 #start load_store_instr_stream_1
                  la           s7, region_1+1611 #start load_store_instr_stream_0
                  lbu          t3, -206(t4)
                  sb           s4, 38(t4)
                  sh           zero, 307(s7)
                  sd           sp, 19(t4)
                  sb           t1, 180(s7)
                  sb           s1, 147(t4)
                  lbu          a5, -208(t4)
                  sb           gp, -1125(s7)
                  lh           s4, -1159(s7)
                  lhu          s10, -93(s7)
                  lbu          s10, -228(t4)
                  lbu          s6, -424(s7)
                  lb           t1, -91(t4)
                  lb           s0, 114(t4)
                  lb           a1, -1184(s7)
                  sb           a3, -132(t4) #end load_store_instr_stream_1
                  sb           s0, -840(s7) #end load_store_instr_stream_0
                  la           s8, region_0+1600 #start load_store_instr_stream_3
                  la           t4, region_0+1964 #start load_store_instr_stream_2
                  la           a5, region_0+357 #start load_store_instr_stream_1
                  sh           t5, -16(t4)
                  sb           s0, 843(a5)
                  la           a6, region_0+807 #start load_store_instr_stream_0
                  sb           t0, 14(a6)
                  la           ra, region_0+1493 #start load_store_instr_stream_4
                  sb           s9, 438(a5)
                  lhu          s7, -4(t4)
                  lbu          s5, -4(ra)
                  sw           a1, -236(s8)
                  lbu          s9, 6(a6)
                  lb           s3, -12(a6)
                  lb           t1, 2(ra)
                  lbu          t0, 3(a6)
                  lb           t1, 8(a6)
                  sb           s7, 6(a6)
                  lb           s9, 6(ra)
                  lb           a7, 16(ra)
                  lbu          s10, -136(a5)
                  sb           t1, 884(a5)
                  lb           s6, 115(s8)
                  lb           s6, 171(s8)
                  lh           s7, -12(t4)
                  sb           t4, -73(s8)
                  lb           t2, 10(a6)
                  sb           a2, 16(ra)
                  lh           s1, -252(s8)
                  lhu          t2, -59(a5)
                  sb           a2, -6(a6)
                  lw           t2, 208(s8) #end load_store_instr_stream_3
                  lbu          sp, -6(ra)
                  sb           sp, 13(t4)
                  lbu          t2, 1577(a5)
                  lb           a3, 6(ra) #end load_store_instr_stream_4
                  lhu          zero, 1177(a5) #end load_store_instr_stream_1
                  sb           s11, -9(t4) #end load_store_instr_stream_2
                  sb           a3, -5(a6) #end load_store_instr_stream_0
                  la           s6, region_1+352 #start load_store_instr_stream_0
                  lb           s2, 189(s6)
                  la           a7, region_0+715 #start load_store_instr_stream_1
                  sh           a4, 70(s6)
                  lb           s5, -164(a7)
                  sh           tp, 222(s6)
                  lbu          t0, -26(a7)
                  lbu          zero, -42(s6)
                  lb           sp, -136(a7)
                  lhu          a2, 49(a7)
                  lb           a0, -226(s6)
                  lbu          s4, 38(a7)
                  sb           gp, -150(s6)
                  lb           s1, 25(s6)
                  lhu          s2, 87(a7)
                  sd           a4, -216(s6)
                  sb           s7, 164(a7) #end load_store_instr_stream_1
                  lb           a5, 169(s6) #end load_store_instr_stream_0
                  addi         a1, zero, -8 #init loop 0 counter
                  addw         t0, s8, a6
                  auipc        s2, 521524
                  slli         s10, a2, 18
                  addi         zero, zero, 0 #init loop 0 limit
                  andi         a4, s9, 570
sub_4_35_0_t:     c.sub        s0, a3
                  c.xor        s0, a1
                  lui          s3, 568124
                  c.and        a3, a1
                  xori         a2, s2, 95
                  addiw        a0, tp, 958
                  mulh         a7, t6, a0
                  slli         t1, tp, 44
                  and          a6, a4, s3
                  c.addw       a3, a1
                  addi         a1, a1, 1 #update loop 0 counter
                  sltu         gp, a6, s7
                  slliw        s9, s10, 11
                  or           t5, s2, a4
                  add          a5, a2, a5
                  srl          s6, zero, t0
                  c.xor        a0, s1
                  c.bnez       a1, sub_4_35_0_t #branch for loop 0
                  fence.i
                  la           a0, region_0+1281 #start riscv_hazard_instr_stream_7
                  sb           a2, -662(a0)
                  divuw        a6, a5, s3
                  srai         a6, a3, 55
                  sraiw        a6, a2, 12
                  lui          s3, 876701
                  sw           a3, -389(a0)
                  sb           a5, -272(a0)
                  ld           a3, -9(a0)
                  c.xor        s0, s0
                  rem          a5, s0, s3
                  mulw         a5, a6, a2
                  c.srai       a3, 5
                  subw         a5, a5, a3
                  lb           s3, 311(a0)
                  divuw        a6, s3, s3
                  div          a6, a6, s3
                  lw           a6, 143(a0)
                  sraw         a3, a2, a5
                  auipc        s3, 170306
                  lbu          a5, -136(a0)
                  c.sub        a2, s0
                  srli         a5, a5, 61
                  csrrc        a5, 0x340, a3
                  lhu          s0, 395(a0)
                  lbu          a5, -824(a0)
                  sh           a5, 223(a0)
                  c.sub        a5, a2
                  sh           s3, -983(a0)
                  slti         a5, s0, -24
                  div          s0, a2, a6
                  sh           a5, -829(a0)
                  lb           a6, -1190(a0)
                  c.sub        a5, s0
                  lwu          a6, 703(a0)
                  csrrw        a6, 0x340, a5
                  lhu          a5, -739(a0)
                  lbu          a2, -611(a0)
                  lbu          a2, 388(a0)
                  sb           s3, -1150(a0)
                  lb           a5, -770(a0) #end riscv_hazard_instr_stream_7
                  la           sp, region_1+1840 #start riscv_load_store_hazard_instr_stream_7
                  nop
                  lhu          a2, -100(sp)
                  sltiu        s2, sp, -1388
                  lw           a3, -100(sp)
                  c.addw       a4, a4
                  lw           s8, -100(sp)
                  lb           ra, 1(sp)
                  divu         s6, t0, s11
                  lb           ra, -167(sp)
                  sb           tp, 63(sp)
                  lb           a1, -34(sp)
                  lb           s2, -34(sp)
                  sllw         a7, gp, s10
                  lb           gp, -34(sp)
                  lui          s5, 257574
                  lb           t2, -34(sp)
                  sh           a6, -240(sp) #end riscv_load_store_hazard_instr_stream_7
                  addi         a0, zero, -6 #init loop 0 counter
                  c.srli       a2, 26
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_37_0_t:     c.nop
                  c.subw       a4, a2
                  addi         a0, a0, 2 #update loop 0 counter
                  c.li         a5, -1
                  c.beqz       a0, sub_4_37_0_t #branch for loop 0
                  sltu         s0, s4, t4
sub_4_15:         jal          gp, 4f
0:                c.j          10f
1:                c.j          0b
2:                c.j          3f
3:                c.j          1b
4:                jal          s1, 9f
5:                c.j          8f
6:                jal          ra, 7f
7:                jal          ra, 2b
8:                jal          ra, 6b
9:                jal          t0, 5b
10:               .4byte 0x00100073 # ebreak
                  la           a7, region_1+1287 #start load_store_instr_stream_1
                  lbu          t2, 16(a7)
                  la           s10, region_0+870 #start load_store_instr_stream_0
                  lb           gp, 950(s10)
                  lb           sp, 87(s10)
                  lbu          t1, 40(a7)
                  lbu          t2, 875(s10)
                  sh           ra, 59(a7)
                  lw           a2, -670(s10)
                  lb           s0, -40(a7)
                  lb           a6, -499(s10)
                  sb           gp, -53(a7)
                  lhu          s8, 47(a7) #end load_store_instr_stream_1
                  sh           s9, 494(s10)
                  lbu          s2, -141(s10) #end load_store_instr_stream_0
                  la           s9, region_1+608 #start riscv_load_store_hazard_instr_stream_1
                  sh           a4, 44(s9)
                  lb           a3, 37(s9)
                  sb           s8, -1(s9)
                  sb           sp, -1(s9)
                  sh           s3, -54(s9)
                  andi         s3, zero, -856
                  csrrci       gp, 0x340, 0
                  sw           s6, 40(s9)
                  lbu          s3, -9(s9)
                  lhu          t5, 18(s9)
                  lbu          a3, 33(s9)
                  lb           s8, 40(s9)
                  ld           a0, -64(s9)
                  ld           zero, -64(s9)
                  sb           a5, 40(s9)
                  sraiw        a7, t5, 19
                  lhu          t0, -42(s9) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_1+1297 #start riscv_load_store_hazard_instr_stream_5
                  lb           a0, -56(sp)
                  lb           s1, -56(sp)
                  lhu          a2, -39(sp)
                  sb           s7, -33(sp)
                  and          a0, t5, a4
                  ld           t2, -33(sp)
                  lbu          a7, -44(sp)
                  lb           a5, -44(sp)
                  lb           t0, 21(sp)
                  sb           s0, -16(sp)
                  lb           gp, 54(sp)
                  sb           t5, 1(sp)
                  lbu          s9, 51(sp)
                  sb           a3, -38(sp)
                  lwu          s5, -33(sp)
                  sh           a7, -33(sp)
                  sh           t0, -33(sp)
                  ld           t1, -33(sp)
                  sb           s5, -26(sp)
                  lbu          s10, 35(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_1+1389 #start riscv_load_store_hazard_instr_stream_4
                  sb           tp, 476(sp)
                  sb           t5, 476(sp)
                  sb           t1, 476(sp)
                  c.or         s1, a1
                  c.addw       s1, a3
                  lbu          a0, -536(sp)
                  sb           t3, 354(sp)
                  sb           t6, 354(sp)
                  sh           a5, -945(sp)
                  sb           gp, -1307(sp)
                  c.andi       s1, -1
                  sb           s0, -1207(sp)
                  lbu          s6, -614(sp)
                  sb           t2, 168(sp)
                  lbu          zero, -26(sp)
                  sb           s11, -26(sp)
                  addi         s8, tp, 477
                  sw           a5, 347(sp)
                  sw           s5, -813(sp)
                  lbu          ra, -1368(sp)
                  sb           s2, -1368(sp)
                  lb           t1, -1368(sp) #end riscv_load_store_hazard_instr_stream_4
                  addi         a1, zero, -10 #init loop 0 counter
                  srlw         s7, ra, s1
                  c.xor        a2, a1
                  andi         s7, s8, 641
                  srai         s2, ra, 18
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_32_0_t:     mulw         s6, a6, s3
                  srli         s2, s9, 58
                  sub          s8, a0, a4
                  c.nop
                  addi         a1, a1, 5 #update loop 0 counter
                  c.subw       a5, a4
                  xori         s7, s4, -642
                  c.beqz       a1, sub_4_32_0_t #branch for loop 0
                  auipc        t3, 300052
                  la           sp, region_0+1454 #start riscv_load_store_rand_instr_stream_3
                  sw           s5, 10(sp)
                  lhu          a4, 12(sp)
                  sb           s7, 63(sp)
                  sb           t5, 28(sp)
                  c.srli       a1, 17
                  lb           s7, -47(sp)
                  sb           sp, -31(sp)
                  lb           s6, 4(sp)
                  mulhsu       t2, a6, s0
                  c.srli       a4, 9
                  auipc        s2, 697590
                  lbu          a3, 53(sp)
                  sltu         s8, s5, s8
                  lb           a3, -44(sp)
                  lui          a1, 644831
                  sb           t3, -20(sp)
                  lh           s10, -52(sp)
                  lb           a7, -7(sp)
                  remuw        s2, a5, s3
                  mulhu        a7, a1, s11
                  lbu          s8, 55(sp)
                  lbu          s8, -3(sp)
                  sh           t1, -18(sp)
                  lb           a6, -61(sp)
                  sb           s7, -35(sp)
                  srai         a6, s0, 59
                  andi         a7, ra, 713
                  lb           a2, -12(sp)
                  sh           s7, 20(sp)
                  lb           a7, 4(sp)
                  divu         s4, zero, sp
                  lw           t3, -62(sp)
                  sh           s11, -42(sp)
                  lbu          s1, -11(sp)
                  fence.i
                  sb           tp, 58(sp)
                  csrrsi       ra, 0x340, 18
                  lhu          a1, -2(sp)
                  slliw        gp, s0, 16
                  lb           t1, 45(sp) #end riscv_load_store_rand_instr_stream_3
                  la           s9, region_0+659 #start riscv_load_store_rand_instr_stream_2
                  lwu          a5, -11(s9)
                  lbu          t5, 14(s9)
                  slti         a1, a6, -1809
                  c.and        a3, a1
                  c.subw       a1, a1
                  lbu          a2, -16(s9)
                  lw           zero, 61(s9)
                  sb           t3, 54(s9)
                  c.srai       a5, 19
                  lb           s8, -64(s9)
                  csrrci       sp, 0x340, 0
                  remuw        t5, tp, t5
                  ld           s7, -59(s9)
                  sb           s11, -35(s9)
                  sd           s10, -35(s9)
                  c.andi       a4, -1
                  lb           t2, 56(s9)
                  srl          a5, ra, t5
                  lhu          s1, -13(s9)
                  mulhsu       s3, s5, s4
                  c.srli       a4, 2
                  remuw        s1, s7, sp
                  lb           a2, 2(s9)
                  c.addiw      t3, -1
                  sb           t2, -26(s9)
                  lbu          t4, -20(s9)
                  csrrsi       zero, 0x340, 1
                  sb           t1, -41(s9)
                  lbu          a0, -56(s9)
                  addi         a0, sp, -1791
                  lb           s0, -24(s9)
                  c.or         a4, a2
                  sltu         t0, a4, tp
                  c.addi16sp   sp, -16
                  lh           s2, -45(s9)
                  c.addi16sp   sp, 304
                  sllw         t2, a7, a5
                  lbu          a1, -63(s9)
                  lbu          t0, 26(s9)
                  sb           t2, 60(s9) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_1+9 #start riscv_hazard_instr_stream_5
                  sb           t3, -4(sp)
                  sltiu        t1, a1, -315
                  lh           a1, -9(sp)
                  c.lui        a1, 21
                  lbu          a7, 0(sp)
                  csrrwi       ra, 0x340, 12
                  mulw         t1, ra, a0
                  lhu          t1, 11(sp)
                  csrrsi       a0, 0x340, 7
                  add          t1, t1, a0
                  and          a1, a7, a7
                  lbu          ra, 8(sp)
                  lb           ra, 4(sp)
                  lui          a0, 68471
                  sh           a1, 15(sp)
                  lh           a7, 13(sp)
                  .4byte 0x00100073 # ebreak
                  sh           ra, -7(sp)
                  lb           a1, 9(sp)
                  lh           a7, 5(sp)
                  c.lui        a7, 18
                  c.subw       a0, a0
                  c.srli       a1, 25
                  sw           ra, -5(sp)
                  nop
                  lbu          t3, -5(sp)
                  lbu          t3, 6(sp)
                  mul          t1, t1, a1
                  lhu          a0, 5(sp)
                  sb           ra, 5(sp)
                  div          a7, a7, a7
                  lhu          a7, -9(sp) #end riscv_hazard_instr_stream_5
sub_4_10:         jal          gp, 9f
0:                c.j          10f
1:                jal          t1, 0b
2:                c.j          1b
3:                c.j          7f
4:                jal          ra, 3b
5:                c.j          14f
6:                c.j          11f
7:                jal          s2, 15f
8:                jal          ra, 5b
9:                c.j          16f
10:               c.j          17f
11:               c.j          12f
12:               jal          t1, 18f
13:               c.j          8b
14:               c.j          6b
15:               jal          ra, 19f
16:               jal          a6, 4b
17:               jal          t1, 13b
18:               jal          ra, 20f
19:               jal          s6, 2b
20:               ori          sp, t2, -1649
sub_4_11:         jal          gp, 9f
0:                c.j          18f
1:                c.j          10f
2:                jal          t1, 12f
3:                jal          ra, 2b
4:                c.j          5f
5:                c.j          15f
6:                jal          t1, 7f
7:                jal          ra, 11f
8:                c.j          1b
9:                c.j          17f
10:               jal          t1, 14f
11:               jal          ra, 19f
12:               jal          sp, 8b
13:               jal          ra, 3b
14:               c.j          6b
15:               c.j          13b
16:               c.j          0b
17:               c.j          16b
18:               jal          ra, 4b
19:               c.addi       s7, 23
                  addi         t5, zero, 9 #init loop 0 counter
                  c.slli       ra, 9
                  c.subw       a1, s1
                  c.or         a3, a3
                  andi         s8, t6, -242
                  srliw        gp, t5, 6
                  addiw        a3, t2, 953
                  ori          s7, s11, -1127
                  c.addi16sp   sp, -16
                  sub          a6, t4, t6
                  xor          zero, zero, t3
                  fence.i
                  mulw         t4, ra, tp
                  slliw        gp, t2, 13
                  addiw        s6, ra, 1384
                  sltu         s8, s10, gp
                  sllw         s5, s1, t3
                  c.addi16sp   sp, -16
                  c.slli       ra, 7
                  div          s6, s4, t1
                  addi         t0, zero, -5 #init loop 0 limit
                  mulhsu       s9, gp, s4
sub_4_36_0_t:     slti         a1, t2, 828
                  c.lui        s2, 30
                  addi         t5, t5, -9 #update loop 0 counter
                  addiw        s6, a4, -334
                  bge          t5, t0, sub_4_36_0_t #branch for loop 0
                  sub          a7, s7, a7
                  la           a3, region_0+213 #start riscv_load_store_rand_instr_stream_6
                  lb           ra, 20(a3)
                  or           sp, a3, t0
                  csrrwi       a6, 0x340, 31
                  ori          s7, s10, 873
                  lbu          ra, 1653(a3)
                  sb           t0, 498(a3)
                  xor          t4, ra, t0
                  lb           s5, 784(a3)
                  sh           a0, 963(a3)
                  lui          a4, 609051
                  sh           sp, 1351(a3)
                  divuw        t2, a5, a0
                  ori          t3, a2, -178
                  slli         t5, s9, 1
                  remuw        t4, s1, t6
                  lb           s0, 353(a3)
                  sb           a1, 1226(a3)
                  sb           t0, 198(a3)
                  mulhu        s9, a7, a4
                  sb           gp, -96(a3)
                  ori          t5, s0, -672
                  slliw        s1, gp, 2
                  lh           s10, 999(a3)
                  c.xor        a5, a0
                  sb           s6, 1642(a3)
                  lbu          s10, 162(a3)
                  sh           t3, -195(a3)
                  lbu          s7, 65(a3)
                  c.nop
                  c.lui        a1, 28
                  csrrsi       s4, 0x340, 18
                  c.and        a4, a4
                  lh           s9, 625(a3)
                  ori          a0, sp, 604
                  lui          a1, 157255
                  lh           a0, 1587(a3)
                  sb           s10, 982(a3)
                  c.subw       a2, s0
                  slli         a7, s1, 54
                  sltiu        s9, a1, 404
                  sd           a1, 1347(a3)
                  lb           s4, -158(a3)
                  sb           s1, -174(a3) #end riscv_load_store_rand_instr_stream_6
                  la           s6, region_0+1101 #start load_store_instr_stream_3
                  la           a7, region_0+1701 #start load_store_instr_stream_2
                  lbu          a5, 2(s6)
                  lb           s10, 8(a7)
                  la           t3, region_0+959 #start load_store_instr_stream_1
                  sb           a3, 1(a7)
                  la           t1, region_0+809 #start load_store_instr_stream_0
                  lbu          t4, 104(t3)
                  sh           s9, -1(a7)
                  lbu          a2, 198(t1)
                  ld           a4, -5(a7)
                  sw           s6, -231(t3)
                  lb           sp, 8(s6)
                  lbu          a2, -4(s6)
                  sb           a4, -129(t3)
                  sb           ra, 16(s6)
                  sb           tp, -198(t1)
                  sh           s3, 13(a7)
                  lhu          s5, 235(t3)
                  lbu          ra, 114(t3)
                  lb           ra, -212(t3)
                  lb           a1, 184(t1)
                  lb           a6, 24(t1)
                  sb           a2, 148(t1)
                  sw           a5, -13(a7)
                  sb           ra, 62(t3)
                  lwu          t5, 3(a7)
                  lbu          a1, -35(t3) #end load_store_instr_stream_1
                  sb           s11, 14(s6) #end load_store_instr_stream_3
                  lbu          s0, -2(a7) #end load_store_instr_stream_2
                  sh           s3, -119(t1)
                  lb           gp, 172(t1) #end load_store_instr_stream_0
                  la           s3, region_1+1740 #start load_store_instr_stream_2
                  lh           a7, -10(s3)
                  la           gp, region_1+123 #start load_store_instr_stream_1
                  lbu          s5, 44(s3)
                  la           t5, region_1+1943 #start load_store_instr_stream_3
                  la           s8, region_1+1549 #start load_store_instr_stream_4
                  la           s10, region_1+422 #start load_store_instr_stream_0
                  sb           s10, 6(gp)
                  sb           s1, 110(s8)
                  lb           t1, -1430(t5)
                  lbu          a1, 48(gp)
                  lb           s7, -1734(t5)
                  lh           sp, 241(s8)
                  lb           t0, -61(s10)
                  lhu          s2, -25(gp)
                  sw           zero, -30(s10)
                  lbu          t4, 63(s3)
                  sh           s11, 11(gp)
                  lbu          s9, -1910(t5)
                  lb           a1, -96(s8)
                  lb           s7, -1763(t5)
                  lw           s1, -443(t5)
                  lhu          a3, 39(gp)
                  sb           a7, -47(gp)
                  lb           a3, -125(t5)
                  lbu          t1, -923(t5)
                  lb           s5, 18(s8)
                  lb           s4, 42(s3)
                  sh           a7, -8(s10)
                  sh           s0, 49(gp)
                  lb           s4, -205(s8)
                  lbu          t2, -780(t5)
                  sw           a4, 8(s3)
                  lh           s6, 48(s3)
                  lbu          s6, -1558(t5)
                  lbu          a4, 3(gp)
                  lh           a1, -22(s3)
                  sb           t4, 29(s3) #end load_store_instr_stream_2
                  lb           a6, 26(s8)
                  sh           s11, -48(s10)
                  sh           a5, -61(gp) #end load_store_instr_stream_1
                  lw           a0, -1839(t5) #end load_store_instr_stream_3
                  sw           t3, 7(s8)
                  lwu          t1, -197(s8) #end load_store_instr_stream_4
                  sh           s1, -62(s10) #end load_store_instr_stream_0
                  la           sp, region_1+1262 #start riscv_load_store_hazard_instr_stream_0
                  sb           s10, -149(sp)
                  sb           a3, -149(sp)
                  lbu          t4, -149(sp)
                  sb           zero, -149(sp)
                  lbu          s1, -247(sp)
                  lb           t0, 101(sp)
                  lb           s10, 101(sp)
                  c.mv         s3, t1
                  lb           a0, 45(sp)
                  lb           s2, 45(sp)
                  srli         s1, s11, 4
                  lbu          s0, 45(sp)
                  lb           s5, 231(sp)
                  lb           gp, 196(sp)
                  lhu          zero, 196(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+1711 #start riscv_load_store_rand_instr_stream_4
                  lbu          s7, 28(sp)
                  sh           t3, -15(sp)
                  lb           s4, -49(sp)
                  c.srai       s0, 20
                  remw         a3, a3, a2
                  sub          t0, s4, t0
                  lh           t0, 5(sp)
                  andi         s4, s9, -141
                  sb           a4, 21(sp)
                  sb           s9, -19(sp)
                  sb           s9, 30(sp)
                  lb           a4, -60(sp)
                  lwu          s9, -39(sp)
                  lbu          ra, 44(sp)
                  lb           a6, 51(sp)
                  lbu          s7, -60(sp)
                  sll          s8, s0, a3
                  lbu          a0, -36(sp)
                  lb           t1, -56(sp)
                  sb           tp, 12(sp)
                  lw           gp, -23(sp)
                  lhu          s4, 57(sp)
                  sb           s6, 55(sp)
                  mulh         s9, s3, tp
                  sb           a3, 20(sp)
                  lb           t1, -52(sp)
                  divu         s5, s2, s2
                  c.add        s7, ra
                  lbu          a7, 62(sp)
                  lb           s10, 20(sp)
                  slt          t4, s4, a7
                  lw           a1, 37(sp)
                  lbu          s3, -52(sp)
                  lh           t3, 1(sp)
                  srlw         s6, a0, s2
                  c.addw       a0, a3
                  sw           t6, 17(sp)
                  sb           a4, 52(sp)
                  c.mv         s5, a5
                  lb           t2, 28(sp)
                  remuw        a2, s3, s7
                  lhu          s3, -17(sp)
                  sb           ra, 41(sp) #end riscv_load_store_rand_instr_stream_4
                  la           s7, region_0+1813 #start load_store_instr_stream_2
                  la           s9, region_0+758 #start load_store_instr_stream_1
                  la           t4, region_0+934 #start load_store_instr_stream_0
                  la           a0, region_0+1970 #start load_store_instr_stream_3
                  lb           s3, 11(s7)
                  sb           s6, -51(a0)
                  lbu          t0, -11(a0)
                  sh           t5, -2(t4)
                  lb           a3, 7(a0)
                  sh           t5, 12(a0)
                  lbu          t3, 0(s7)
                  sw           s9, -13(s7)
                  sb           a5, 31(s9)
                  lh           a6, -90(s9)
                  lh           a4, 12(t4)
                  sb           zero, 9(a0)
                  lb           t1, 237(s9)
                  lbu          a1, 3(t4)
                  lbu          s5, 76(s9)
                  sb           s11, 2(s7)
                  lbu          s5, -37(a0)
                  lb           sp, 1(t4)
                  lbu          t5, -14(s7)
                  lbu          a2, -10(t4)
                  lb           t2, -10(s7)
                  lb           a5, 6(t4)
                  lbu          ra, -61(a0)
                  lbu          a4, -11(t4)
                  sw           s4, 7(s7) #end load_store_instr_stream_2
                  lbu          t5, 29(s9)
                  sb           s11, -12(t4)
                  sh           s9, 24(s9)
                  sb           s10, 13(a0)
                  sb           t1, 133(s9) #end load_store_instr_stream_1
                  lb           t3, -7(a0) #end load_store_instr_stream_3
                  lb           s10, -8(t4) #end load_store_instr_stream_0
                  addi         a0, zero, 6 #init loop 0 counter
                  c.lui        t4, 25
                  sltu         a2, s4, a1
                  addi         zero, zero, 0 #init loop 0 limit
                  div          t2, s7, a0
                  divu         gp, a5, t1
sub_4_33_0_t:     addiw        a2, ra, -1584
                  andi         s4, s3, -95
                  c.nop
                  fence.i
                  c.sub        a3, a4
                  csrrs        s6, 0x340, t4
                  addi         a0, a0, -2 #update loop 0 counter
                  lui          t4, 644009
                  or           s10, a5, s6
                  andi         a2, s0, -1927
                  c.bnez       a0, sub_4_33_0_t #branch for loop 0
                  sltiu        t2, s7, 1621
                  la           t2, region_1+779 #start riscv_load_store_rand_instr_stream_5
                  sb           sp, 259(t2)
                  csrrc        t4, 0x340, s6
                  c.lui        s9, 8
                  c.sub        a2, s1
                  lb           t1, 832(t2)
                  c.slli       ra, 21
                  subw         s6, t1, sp
                  csrrs        a5, 0x340, t6
                  mulh         s4, t1, s0
                  sb           sp, 98(t2)
                  .4byte 0x00100073 # ebreak
                  lb           a5, -290(t2)
                  sh           t0, -285(t2)
                  sb           s9, 242(t2)
                  sraw         a3, s10, s0
                  nop
                  lbu          s10, 513(t2)
                  sll          s6, a2, a7
                  mul          s0, s1, t5
                  sb           gp, 1190(t2)
                  .4byte 0x00100073 # ebreak
                  sb           a2, 416(t2)
                  lhu          s6, 517(t2)
                  divw         s8, t0, s5
                  c.slli       s1, 30
                  lb           zero, 1074(t2)
                  mulhsu       a6, a0, s8
                  fence.i
                  c.and        a0, s1
                  c.srli       a1, 5
                  add          s10, a1, s0
                  csrrc        a1, 0x340, s0
                  c.and        a5, a3
                  sll          a7, sp, t6
                  fence.i
                  lbu          s3, 450(t2)
                  sll          a7, s0, t1
                  lh           t3, -221(t2)
                  xor          t3, s2, s3
                  lbu          s7, -682(t2)
                  andi         s9, t0, -1939
                  xor          a0, s3, zero
                  sw           t3, -379(t2)
                  div          s7, a2, t5
                  lhu          a2, -365(t2)
                  c.and        a3, s1
                  lb           zero, 193(t2) #end riscv_load_store_rand_instr_stream_5
                  la           t1, region_0+1232 #start riscv_load_store_rand_instr_stream_1
                  addw         ra, s1, t2
                  lbu          ra, 9(t1)
                  lbu          gp, -47(t1)
                  lb           t2, -61(t1)
                  c.nop
                  sllw         t3, s8, a5
                  lbu          zero, -23(t1)
                  csrrwi       a1, 0x340, 20
                  lb           s10, 59(t1)
                  c.addi       s6, -1
                  sb           sp, 19(t1)
                  lb           a6, -39(t1)
                  sraiw        s10, zero, 12
                  .4byte 0x00100073 # ebreak
                  sb           t6, -63(t1)
                  srai         s1, s0, 33
                  c.or         a5, a4
                  c.add        s6, s11
                  c.addi       s5, 24
                  sraiw        t2, s1, 8
                  lb           t5, 34(t1)
                  auipc        t0, 67043
                  remw         zero, s1, s0
                  srai         s6, zero, 27
                  nop
                  c.addw       s0, a0
                  sb           s2, 34(t1)
                  div          s6, a7, a0
                  c.srai       a0, 14
                  divu         a6, s0, s4
                  sub          s0, t0, a6
                  lbu          a0, -40(t1)
                  sb           gp, -34(t1)
                  lbu          gp, -9(t1)
                  lb           gp, -23(t1)
                  subw         t4, t6, s4
                  c.andi       a5, 27
                  lhu          sp, 48(t1)
                  lbu          s2, -64(t1)
                  lhu          s3, 58(t1)
                  c.srli       s1, 9
                  lbu          t5, -29(t1) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_1+164 #start riscv_hazard_instr_stream_2
                  fence
                  c.nop
                  lwu          t5, 12(sp)
                  sb           t2, 6(sp)
                  lb           a3, 41(sp)
                  lb           a3, 55(sp)
                  remu         s3, a3, t5
                  sb           zero, -11(sp)
                  c.or         a3, a3
                  slti         t2, t5, -1492
                  remuw        zero, t5, t2
                  rem          t2, zero, s3
                  slli         s8, a3, 44
                  lbu          zero, -35(sp)
                  c.sub        a3, a3
                  lbu          t2, 31(sp)
                  lui          t5, 860174
                  srl          t5, zero, zero
                  fence.i
                  lhu          t5, -62(sp)
                  c.sub        a3, a3
                  c.swsp       s8, 0(sp)
                  c.xor        a3, a3
                  sh           t5, 54(sp)
                  ld           a3, 20(sp)
                  lbu          zero, -9(sp)
                  sb           s3, -9(sp)
                  div          s3, a3, s3
                  sllw         t2, t2, a3
                  c.addi       t2, -1
                  ld           t5, 44(sp)
                  c.lwsp       s3, 60(sp)
                  c.lwsp       a3, 48(sp)
                  sll          s8, zero, zero
                  sb           t5, -50(sp)
                  csrrc        s8, 0x340, s3
                  remw         s3, t2, s8
                  sb           a3, -7(sp)
                  srai         t2, a3, 33
                  srl          s8, t2, t5
                  remu         s3, s3, s8
                  sra          s8, s3, s3
                  c.addiw      s3, -1
                  mul          t5, s8, a3
                  sh           a3, 22(sp)
                  slti         s3, a3, -193
                  lbu          s3, 51(sp)
                  lui          s8, 772763
                  c.lwsp       t2, 20(sp)
                  lbu          s8, -45(sp) #end riscv_hazard_instr_stream_2
                  la           a4, region_0+1413 #start load_store_instr_stream_0
                  lh           a2, -119(a4)
                  la           t0, region_0+925 #start load_store_instr_stream_2
                  la           s0, region_0+595 #start load_store_instr_stream_1
                  lhu          s1, -165(a4)
                  lhu          s4, -611(t0)
                  sw           a1, 17(s0)
                  lb           t5, 480(t0)
                  lb           zero, 55(a4)
                  lbu          sp, -679(t0)
                  lb           t2, -38(s0)
                  lh           a5, 11(s0)
                  lbu          zero, -38(t0)
                  sb           ra, -98(a4)
                  sb           t4, 3(s0)
                  lhu          zero, -213(a4)
                  lb           a3, 62(s0)
                  sb           tp, -12(a4)
                  lb           sp, 218(a4)
                  sh           t4, -25(s0)
                  lb           t2, 531(t0)
                  sb           s9, 47(s0)
                  lhu          s8, -45(s0) #end load_store_instr_stream_1
                  lbu          a1, -132(t0) #end load_store_instr_stream_2
                  lbu          s8, -253(a4) #end load_store_instr_stream_0
                  la           sp, region_0+198 #start riscv_hazard_instr_stream_1
                  ori          a6, a6, -353
                  lbu          s0, -129(sp)
                  slt          a6, s3, a6
                  sb           s1, 68(sp)
                  lwu          s4, 218(sp)
                  srl          s3, s1, s0
                  csrrwi       s6, 0x340, 11
                  lh           s6, 20(sp)
                  csrrs        s1, 0x340, a6
                  sltiu        s3, s1, -1856
                  csrrci       s6, 0x340, 26
                  addi         s0, s4, -69
                  lb           s1, 149(sp)
                  sb           s6, 109(sp)
                  c.add        s1, s3
                  c.mv         s6, s3
                  lh           a6, -66(sp)
                  or           s1, s6, s1
                  sh           s0, 246(sp)
                  sb           s4, -61(sp)
                  lh           s3, -20(sp)
                  lh           s1, 190(sp)
                  sraw         s3, s0, s4
                  lbu          s0, -57(sp)
                  addiw        s0, a6, -1058
                  sb           a6, -42(sp)
                  or           a6, s4, s1
                  subw         s4, s4, s6
                  .4byte 0x00100073 # ebreak
                  c.or         s1, s1
                  lbu          a6, -88(sp)
                  c.li         s3, -1
                  sb           s6, 157(sp)
                  lbu          s0, -161(sp)
                  c.andi       s0, -1
                  sra          s1, s3, s4
                  sb           s0, -125(sp)
                  lb           s3, 248(sp)
                  lbu          s6, 49(sp)
                  lbu          s4, 199(sp)
                  lb           s6, 222(sp)
                  lb           s3, -131(sp)
                  c.andi       s0, 14
                  lhu          s1, -56(sp)
                  sltiu        a6, s3, 1888
                  sb           s3, 79(sp)
                  nop
                  sd           s1, 202(sp)
                  lh           s0, 100(sp)
                  c.addi       s4, 6
                  sraw         s4, a6, s3
                  lbu          s4, -138(sp)
                  lbu          s3, 178(sp)
                  lb           a6, 35(sp) #end riscv_hazard_instr_stream_1
                  la           a0, region_1+1773 #start riscv_load_store_rand_instr_stream_0
                  mulhu        t0, a7, s3
                  lbu          sp, -66(a0)
                  c.xor        a1, a0
                  lb           s4, 125(a0)
                  lbu          s9, 136(a0)
                  lw           s0, 119(a0)
                  subw         s1, t3, s2
                  divw         a1, t2, a3
                  sub          a4, a4, s3
                  lbu          a1, -48(a0)
                  sw           s2, -33(a0)
                  srai         t1, t3, 14
                  lb           gp, -143(a0)
                  lh           gp, 123(a0)
                  lhu          gp, -37(a0)
                  lb           s10, -70(a0)
                  lbu          s2, -88(a0)
                  ld           t4, -141(a0)
                  sb           a6, 221(a0)
                  c.ebreak;c.nop;
                  lw           t1, -145(a0)
                  sb           t2, 37(a0)
                  lb           sp, -162(a0)
                  sb           a5, -156(a0)
                  sh           s5, -241(a0)
                  lbu          s0, 164(a0)
                  lbu          gp, -240(a0)
                  c.mv         t0, s6
                  lbu          zero, 122(a0)
                  sb           a4, -60(a0)
                  auipc        a2, 125690
                  srli         t4, s4, 59
                  divuw        a4, s10, a6
                  lhu          s7, -3(a0)
                  lbu          s0, -213(a0)
                  lb           sp, -102(a0)
                  sb           s10, -40(a0)
                  fence
                  lbu          s6, 4(a0)
                  lh           zero, -51(a0) #end riscv_load_store_rand_instr_stream_0
                  la           a2, region_1+1417 #start riscv_hazard_instr_stream_4
                  lbu          a7, -15(a2)
                  sraw         gp, t5, s5
                  addi         s5, s5, -1307
                  lwu          s5, -1(a2)
                  sd           gp, 15(a2)
                  lb           gp, 3(a2)
                  c.li         s5, -1
                  lbu          t5, -2(a2)
                  c.li         t5, 29
                  .4byte 0x00100073 # ebreak
                  sra          s5, s6, t5
                  sh           gp, 3(a2)
                  lb           s6, -10(a2)
                  nop
                  sh           t5, -11(a2)
                  c.and        a3, a3
                  lb           gp, 8(a2)
                  div          s6, gp, s5
                  lh           t5, 13(a2)
                  c.sub        a3, a3
                  csrrc        s5, 0x340, a3
                  csrrwi       a7, 0x340, 26
                  sb           s6, -15(a2)
                  rem          t5, a7, a3
                  sb           s5, -7(a2)
                  sb           a7, 16(a2)
                  lhu          s6, -11(a2)
                  c.lui        gp, 14
                  sb           a3, 9(a2)
                  sh           s6, 15(a2)
                  sb           s6, 7(a2)
                  or           a7, gp, a7
                  slli         s6, s6, 4
                  mulhsu       a7, a7, s5
                  srl          gp, a7, gp
                  csrrci       s5, 0x340, 27
                  sw           a7, -5(a2)
                  .4byte 0x00100073 # ebreak
                  lbu          t5, 8(a2)
                  csrrci       s5, 0x340, 0
                  lbu          t5, 2(a2)
                  lhu          s6, 1(a2)
                  slliw        t5, a7, 23
                  lbu          t5, 14(a2) #end riscv_hazard_instr_stream_4
sub_4_8:          jal          gp, 9f
0:                jal          a0, 3f
1:                jal          s7, 6f
2:                c.j          7f
3:                jal          ra, 2b
4:                c.j          11f
5:                c.j          10f
6:                jal          ra, 4b
7:                jal          a3, 12f
8:                c.j          5b
9:                c.j          1b
10:               jal          ra, 0b
11:               jal          t1, 8b
12:               csrrc        t4, 0x340, s10
                  la           t0, region_1+1544 #start load_store_instr_stream_1
                  la           s5, region_0+761 #start load_store_instr_stream_0
                  lb           s1, 1(t0)
                  sh           s9, -2(t0)
                  lbu          s10, -78(s5)
                  lb           s2, -42(s5)
                  lb           s1, -9(t0)
                  lb           s2, 1(s5)
                  lbu          a1, 39(s5)
                  sh           sp, 0(t0)
                  lh           t3, -4(t0)
                  lbu          a0, -162(s5)
                  sw           s10, 8(t0) #end load_store_instr_stream_1
                  lb           a3, 52(s5) #end load_store_instr_stream_0
                  lui          a6, 851046
                  auipc        s5, 945078
                  rem          gp, a2, a2
                  csrrs        s2, 0x340, s4
                  c.bnez       a2, 21f
                  divuw        s4, s11, a4
                  rem          s10, t4, a5
                  c.or         s0, a1
                  c.nop
                  lui          t4, 898304
                  c.beqz       a1, 29f
                  .4byte 0x00100073 # ebreak
                  bge          t5, s11, 16f
                  subw         s7, s10, t0
                  blt          s4, ra, 31f
                  subw         gp, a4, t0
16:               bltu         sp, t6, 26f
                  sllw         t4, s9, sp
                  sub          a7, ra, a1
                  mulhsu       t1, a3, s2
                  rem          s7, tp, s11
21:               c.li         t1, -1
                  and          s8, a2, s7
                  bgeu         s0, sp, 32f
                  .4byte 0x00100073 # ebreak
                  remu         s5, a7, t0
26:               lui          s4, 442303
                  csrrc        t2, 0x340, s10
                  divuw        s2, gp, s2
29:               sll          a4, a7, tp
                  mulhu        s6, s0, a6
31:               ori          s8, s11, 1002
32:               nop
                  addi         a4, s1, 1191
                  divuw        t3, s3, t2
                  auipc        sp, 969508
                  c.and        a5, a2
                  csrrwi       s8, 0x340, 22
                  csrrsi       a4, 0x340, 16
                  sltu         zero, s0, s10
                  bne          s11, sp, 48f
                  c.addw       a0, a1
                  nop
                  remuw        t4, s6, s1
                  c.addi16sp   sp, 80
                  csrrwi       ra, 0x340, 11
                  c.add        ra, a2
                  c.sub        a5, a3
48:               c.lui        a1, 26
                  bgeu         t4, s1, 68f
                  bltu         a6, a4, 56f
                  c.ebreak;c.nop;
                  andi         s6, s3, 1574
                  c.addi4spn   s0, sp, 944
                  .4byte 0x00100073 # ebreak
                  c.nop
56:               csrrsi       a0, 0x340, 0
                  fence.i
                  srl          a4, s9, s0
                  fence.i
                  sraw         s2, t5, a7
                  mulhu        gp, s9, t2
                  mulhu        t3, s0, t4
                  divu         t2, a4, t2
                  c.addw       a3, a1
                  slt          ra, zero, t2
                  c.andi       a3, 9
                  ori          t3, t0, 1013
68:               srlw         s8, s11, sp
                  xori         t0, a0, 1985
                  addiw        a2, t5, -1035
                  c.beqz       a4, 79f
                  sllw         a2, sp, s7
                  c.li         s2, -1
                  addiw        a6, zero, 985
                  mul          s4, t6, s10
                  c.andi       a5, -1
                  xor          s3, a3, a4
                  .4byte 0x00100073 # ebreak
79:               and          s7, a5, s10
                  addi         a4, s5, 240
                  rem          t2, a1, sp
                  fence.i
                  srli         t3, s3, 52
                  csrrc        s5, 0x340, tp
                  c.addiw      s7, 11
                  c.or         s1, a5
                  slt          s10, a1, s5
                  csrrci       s7, 0x340, 0
                  c.srai       a1, 31
                  sll          s0, s8, a5
                  sll          a6, t0, ra
                  sllw         s3, a7, s8
                  c.slli       a0, 31
                  csrrsi       t3, 0x340, 0
                  bge          t0, sp, 101f
                  c.li         s6, -1
                  blt          s3, tp, 103f
                  c.xor        s0, a5
                  addi         a4, a2, 1077
                  slt          t1, s0, ra
101:              c.slli       t3, 6
                  mulw         t5, t0, a5
103:              c.srli       a2, 29
                  c.addw       a1, a3
                  c.and        a3, a5
                  sltiu        t1, t6, 1954
                  divuw        a1, t5, sp
                  slt          t2, t1, tp
                  xori         a2, a6, 876
                  c.srli       a3, 14
                  srliw        s7, a4, 7
                  c.beqz       a3, 119f
                  or           s4, a6, s0
                  c.addw       a2, a1
                  divuw        t3, tp, a2
                  blt          gp, a0, 130f
                  c.xor        a1, a0
                  c.addi4spn   a1, sp, 560
119:              ori          s2, gp, 589
                  sub          s2, s9, s6
                  c.sub        a3, a1
                  csrrw        s1, 0x340, sp
                  addiw        s8, a5, 1868
                  c.or         a0, s0
                  sraw         a5, s1, a5
                  lui          s3, 453911
                  bgeu         s1, a2, 145f
                  csrrci       s5, 0x340, 0
                  c.li         s4, 23
130:              remw         s9, a4, gp
                  slli         ra, zero, 63
                  slli         sp, s6, 59
                  mulhu        s10, s9, s10
                  sra          zero, a5, ra
                  slt          t3, s5, t0
                  srli         gp, s8, 46
                  remu         t4, t2, t3
                  c.addiw      s4, -1
                  c.add        a7, a3
                  sraw         s10, t5, s4
                  csrrc        t3, 0x340, t0
                  mulh         gp, a1, a1
                  c.addw       a3, a3
                  bne          s8, s11, 159f
145:              csrrsi       s4, 0x340, 0
                  mulw         t1, a0, s2
                  c.srli       s1, 13
                  srlw         s0, s6, s8
                  remu         s1, s6, s9
                  srli         a6, s1, 33
                  sub          t3, s2, s6
                  srl          t4, s7, s6
                  c.add        s10, s7
                  lui          a1, 205552
                  c.addi16sp   sp, -16
                  c.srli       a3, 6
                  mulw         s4, s7, a1
                  slti         s2, s11, -362
159:              sraiw        t1, zero, 30
                  sll          sp, tp, s4
                  xori         gp, s4, 1042
                  c.li         a0, 25
                  c.bnez       a3, 166f
                  csrrc        zero, 0x340, a6
                  xori         zero, t3, -43
166:              sltu         t3, t6, a3
                  bltu         s2, t1, 168f
168:              andi         sp, sp, -551
                  bge          s2, s8, 189f
                  .4byte 0x00100073 # ebreak
                  addiw        s10, t4, 472
                  div          s7, tp, zero
                  csrrci       a7, 0x340, 8
                  c.addiw      s1, 10
                  c.lui        t2, 28
                  xor          s8, s0, s9
                  srl          a4, a4, tp
                  addw         a4, s5, tp
                  div          s1, s2, a4
                  c.subw       a2, s1
                  c.li         t4, 12
                  subw         zero, s3, s0
                  slt          t2, t0, s1
                  srai         ra, s1, 56
                  slli         s1, a0, 14
                  beq          s1, s10, 206f
                  mulh         t1, s8, a5
                  bgeu         a3, zero, 189f
189:              sltu         a5, s2, s1
                  xor          zero, a6, s11
                  c.addw       a4, a0
                  c.slli       a7, 13
                  csrrw        t3, 0x340, s2
                  bge          t0, zero, 201f
                  bge          a2, s9, 214f
                  sll          s4, t1, gp
                  subw         a0, a1, ra
                  c.xor        a2, a3
                  mulh         a6, s2, s10
                  sllw         s1, t2, t1
201:              divu         a4, gp, t4
                  bltu         s3, a6, 217f
                  and          gp, t3, ra
                  csrrs        s9, 0x340, gp
                  bne          a4, a7, 221f
206:              sraw         t5, a2, s11
                  srli         s5, a0, 32
                  c.or         a2, a5
                  subw         s3, sp, s7
                  auipc        t3, 785540
                  slti         s10, a3, 436
                  c.li         t5, 9
                  c.srli       a3, 30
214:              xor          t3, a4, s8
                  bltu         ra, a2, 234f
                  blt          a6, s11, 226f
217:              csrrci       t1, 0x340, 7
                  sltu         ra, s8, t5
                  sltiu        t0, t4, 1962
                  xor          a1, tp, s11
221:              c.srai       s0, 1
                  c.srai       a5, 22
                  sltu         a6, t5, s7
                  c.srai       s1, 10
                  c.bnez       a3, 227f
226:              srliw        sp, zero, 22
227:              c.beqz       a1, 236f
                  bne          s8, tp, 235f
                  la           a7, region_1+1306 #start riscv_load_store_rand_instr_stream_7
                  lbu          t0, 9(a7)
                  xor          s3, zero, s7
                  fence
                  sh           t5, 0(a7)
                  lhu          s10, 6(a7)
                  csrrci       s1, 0x340, 11
                  slti         a4, t5, -997
                  sub          a3, a5, s10
                  csrrwi       a4, 0x340, 0
                  lb           s0, -16(a7)
                  lh           zero, -8(a7)
                  c.addw       a1, s1
                  divw         s3, s0, s11
                  csrrc        a5, 0x340, a6
                  lbu          s0, 8(a7)
                  mulhsu       a5, s5, t6
                  lh           s2, -16(a7)
                  c.addi4spn   a2, sp, 896
                  rem          sp, a3, s9
                  mulw         a2, s5, a3
                  sll          t3, s3, gp
                  slli         a0, s10, 23
                  lb           a2, -3(a7)
                  csrrw        t4, 0x340, a6
                  divw         t3, s8, a7
                  fence
                  lh           a0, 2(a7)
                  csrrci       a6, 0x340, 0
                  lh           a6, -14(a7)
                  and          s6, s8, t2
                  and          s5, s10, t3
                  csrrw        ra, 0x340, t1
                  slli         s3, a1, 52
                  sb           s9, 9(a7)
                  sltu         s5, a0, s3
                  lb           t3, -7(a7)
                  sh           s7, 4(a7)
                  mul          s6, gp, t4
                  csrrsi       s1, 0x340, 0
                  c.srai       a2, 19
                  lw           t2, 14(a7) #end riscv_load_store_rand_instr_stream_7
                  c.li         t4, 27
                  c.add        gp, s11
                  bne          t1, a1, 239f
                  bltu         a6, t0, 239f
                  mulhu        a3, s7, s3
234:              div          a2, s2, t5
235:              csrrwi       t3, 0x340, 7
236:              sllw         s9, t5, s7
                  slli         t0, s9, 24
                  divu         t1, a4, s2
239:              c.add        s8, t2
                  bltu         gp, s2, 249f
                  lui          s7, 822640
                  c.addi4spn   a3, sp, 896
                  c.xor        s1, s0
                  csrrw        s2, 0x340, a6
                  csrrci       a0, 0x340, 24
                  c.srai       a4, 7
                  csrrc        a2, 0x340, t2
                  c.slli       t3, 26
249:              fence.i
                  slti         t0, t6, 601
                  srai         a1, tp, 56
                  c.xor        s0, a5
                  mulhsu       s7, a0, s5
                  srai         s1, s7, 0
                  bne          s3, a2, 265f
                  sllw         a1, t2, s5
                  c.ebreak;c.nop;
                  remu         a2, tp, s1
                  mulhu        s0, a1, s2
                  c.srai       s0, 28
                  sraiw        a5, s9, 23
                  srai         ra, a5, 23
                  c.subw       s1, a4
                  mulh         t0, s4, t4
265:              c.addi16sp   sp, -16
                  sltiu        sp, s5, 121
                  addi         a4, ra, 1582
                  remuw        a5, t1, a2
                  mulw         s9, t0, a1
                  remu         s7, s7, t1
                  c.ebreak;c.nop;
                  andi         s2, s11, -1112
                  slti         s3, s11, -1126
                  c.add        a6, s3
                  auipc        s3, 292167
                  c.beqz       a4, 282f
                  xori         a1, t1, -1555
                  mul          s4, s10, a3
                  remu         t2, t2, s7
                  or           s2, t4, s1
                  bgeu         s5, s9, 300f
282:              csrrc        s10, 0x340, sp
                  csrrw        s2, 0x340, s9
                  andi         a4, a1, 569
                  c.ebreak;c.nop;
                  or           a0, t1, t3
                  c.addw       a4, a2
                  div          s6, s11, t6
                  mulh         sp, t2, s8
                  c.addi4spn   a2, sp, 160
                  c.mv         s9, ra
                  slti         s8, s2, 207
                  csrrci       s1, 0x340, 0
                  slti         a3, zero, 1874
                  mulhsu       a1, s1, t3
                  addw         s1, t6, s5
                  divw         t1, ra, a4
                  c.srai       a4, 30
                  c.ebreak;c.nop;
300:              subw         a1, s8, ra
                  c.addiw      a3, 1
                  remuw        s8, s5, a1
                  fence.i
                  subw         s7, t1, zero
                  c.add        gp, sp
                  divuw        s6, s5, a3
                  addw         a7, s7, s5
                  beq          s10, s9, 323f
                  bge          a1, s9, 315f
                  c.subw       a0, a2
                  auipc        s4, 355270
                  sra          t3, s6, s5
                  bge          t6, t6, 330f
                  fence
315:              remuw        t2, t2, s10
                  mulw         s3, s6, s5
                  srai         t4, sp, 7
                  c.addi4spn   a5, sp, 576
                  c.or         a0, a0
                  sltiu        ra, t1, -1627
                  mulhsu       gp, s3, gp
                  sll          s0, s3, a1
323:              sll          s8, s7, s6
                  c.and        a5, a2
                  sra          a5, t1, s0
                  bltu         s1, t2, 332f
                  csrrw        s3, 0x340, s4
                  c.ebreak;c.nop;
                  fence.i
330:              sll          t3, zero, a1
                  c.or         a1, a2
332:              c.and        a3, a3
                  mulhsu       s5, s6, a2
                  andi         a6, s2, -670
                  c.addi       gp, -1
                  sltiu        t0, t5, -1715
                  csrrw        t0, 0x340, t2
                  sra          a3, s4, a1
                  c.andi       a4, 7
                  bge          s8, t2, 356f
                  mulh         t0, a1, t2
                  and          t0, t2, a7
                  sltu         s0, s0, t3
                  mulhsu       t2, t0, t5
                  remu         a3, zero, t4
                  c.addi16sp   sp, 240
                  c.nop
                  c.li         sp, 14
                  bgeu         t5, t2, 366f
                  remuw        t4, t4, s1
                  sra          s5, a5, a4
                  mulhu        gp, s1, s0
                  srliw        s2, t3, 1
                  mulw         t4, t2, a5
                  sll          s7, a4, a5
356:              or           a4, s0, t2
                  remw         a4, t3, a5
                  c.bnez       a1, 366f
                  slti         t0, gp, -1778
                  c.bnez       a5, 364f
                  rem          a7, s2, zero
                  subw         s0, s4, t1
                  remuw        a0, ra, s0
364:              sll          a1, t5, s4
                  c.mv         t4, a3
366:              fence
                  add          t2, t1, a1
                  and          ra, t3, t3
                  sllw         t3, zero, a1
                  subw         s9, a0, a5
                  mulh         t1, t5, s11
                  divu         sp, a1, a6
                  divuw        s9, gp, s7
                  c.lui        a5, 19
                  csrrs        sp, 0x340, s11
                  csrrc        a2, 0x340, a7
                  sll          s1, t1, t5
                  srlw         t5, s2, ra
                  nop
                  andi         a5, a4, -1378
                  c.beqz       a2, 384f
                  and          t0, t2, s2
                  c.slli       t2, 2
384:              xori         a7, s0, -1556
                  c.addi16sp   sp, -16
                  bge          a3, t3, 393f
                  xori         zero, t6, -1986
                  c.addi       a3, 13
                  c.add        s8, ra
                  c.subw       a1, s0
                  fence
                  divuw        t5, s1, t4
393:              c.subw       a4, a0
                  csrrsi       zero, 0x340, 0
                  fence
                  c.lui        s1, 4
                  c.addi       s5, 26
                  csrrsi       s10, 0x340, 10
                  c.add        t4, a0
                  bgeu         s4, a7, 410f
                  slli         s2, t3, 35
                  c.li         s9, -1
                  lui          t4, 235115
                  mulw         a7, s8, ra
                  auipc        gp, 813583
                  csrrc        s5, 0x340, a3
                  c.subw       a4, a3
                  sra          t0, a0, s10
                  mul          a5, s1, t2
410:              srl          s5, zero, s11
                  and          s0, a6, s4
                  mul          s8, a4, gp
                  slli         t3, zero, 19
                  c.add        s8, s6
                  c.sub        s0, a2
                  sllw         s5, s2, s8
                  mul          a0, a2, a6
                  sltiu        s1, t5, 1770
                  c.srli       a3, 1
                  mul          a7, s0, a2
                  xori         s2, sp, -400
                  xor          zero, s8, sp
                  bge          s2, s4, 442f
                  bgeu         sp, t1, 425f
425:              csrrw        sp, 0x340, t4
                  sraw         a5, s6, s5
                  addw         s1, t2, a0
                  fence.i
                  c.addiw      a7, 24
                  bne          t6, a4, 449f
                  c.addi       a5, 10
                  c.addiw      t5, -1
                  c.add        t2, s9
                  subw         s7, a2, s11
                  mulw         ra, t5, s10
                  c.nop
                  andi         t4, s7, 131
                  c.and        a1, a1
                  mulhsu       s2, s11, t1
                  c.li         s2, 24
                  c.srli       a3, 16
442:              remu         s0, s1, s2
                  or           a3, t0, s7
                  or           ra, t3, a3
                  sll          s5, s8, a5
                  c.srai       a4, 15
                  c.addi       a4, 18
                  xori         a1, s9, 1229
449:              divu         s0, s7, s3
                  csrrw        s3, 0x340, a7
                  sltu         a6, ra, s8
                  sllw         t0, s10, zero
                  srai         t2, s10, 61
                  sub          t1, s1, s6
                  slli         t3, s3, 20
                  sraiw        s6, tp, 30
                  c.addi       sp, 31
                  divu         s6, a0, s3
                  auipc        s10, 826314
                  divu         s7, t0, a0
                  bge          a5, s4, 480f
                  csrrsi       s0, 0x340, 7
                  c.addi4spn   a2, sp, 416
                  c.addiw      s5, -1
                  add          t5, t3, a3
                  sltiu        t1, s5, 730
                  c.beqz       a4, 487f
                  c.ebreak;c.nop;
                  addiw        t1, s9, -1008
                  divw         s1, a2, s10
                  c.srli       a3, 27
                  c.lui        a7, 5
                  csrrwi       a1, 0x340, 12
                  bltu         a1, t5, 492f
                  c.addi16sp   sp, 208
                  or           s2, s6, gp
                  mulhu        a5, s4, s11
                  bne          s4, t0, 480f
                  .4byte 0x00100073 # ebreak
480:              div          ra, t3, s4
                  blt          s8, s1, 488f
                  fence
                  la           s9, region_1+199 #start load_store_instr_stream_1
                  la           a6, region_1+1452 #start load_store_instr_stream_3
                  la           a1, region_1+1334 #start load_store_instr_stream_2
                  sh           t2, -180(a1)
                  lb           sp, -189(s9)
                  lb           s7, 475(a6)
                  la           s1, region_1+22 #start load_store_instr_stream_0
                  lbu          s5, 209(a1)
                  sb           t0, 1752(s1)
                  lb           s6, 369(s1)
                  sb           s10, 1860(s1)
                  lhu          sp, -82(a1)
                  lhu          sp, 321(s9)
                  lb           t2, -1018(a6)
                  lbu          s3, 737(s1)
                  lbu          t0, 239(a6)
                  lbu          t3, 116(s9)
                  lhu          ra, 1208(s1)
                  sb           a2, 662(s1)
                  lb           s4, 65(a1)
                  lbu          a2, 68(s9)
                  lbu          s2, 47(a1)
                  lbu          a5, -1097(a6)
                  lh           s5, 776(s1)
                  lh           a3, -1420(a6)
                  sb           s6, 880(s9)
                  lb           s4, -231(a1) #end load_store_instr_stream_2
                  sb           a6, 929(s1)
                  sw           a1, 1241(s9) #end load_store_instr_stream_1
                  sh           s5, -632(a6) #end load_store_instr_stream_3
                  sw           a6, 1178(s1)
                  sb           t2, 141(s1) #end load_store_instr_stream_0
                  sraiw        zero, s10, 12
                  c.xor        a2, a0
                  srl          s5, s4, a0
                  bge          s2, s6, 487f
487:              auipc        s1, 259056
488:              c.nop
                  c.addi16sp   sp, -16
                  slli         t4, s1, 16
                  srli         s3, s8, 18
492:              sll          a3, s5, ra
                  mulhsu       ra, ra, s4
                  sub          sp, s6, s9
                  srliw        s1, t2, 11
                  addw         s2, s0, t0
                  c.mv         a7, s1
                  addw         a7, s11, s11
                  csrrc        t4, 0x340, a3
                  c.srli       a3, 13
                  addiw        s3, a7, -714
                  csrrwi       s8, 0x340, 13
                  sraiw        a1, s7, 22
                  c.sub        a1, a2
                  c.beqz       s1, 514f
                  c.or         s1, a4
                  and          t1, s0, s8
                  csrrc        a5, 0x340, a5
                  srliw        s7, a0, 8
                  bge          a6, s6, 530f
                  divu         a7, t1, a2
                  remu         s0, s8, s6
                  c.ebreak;c.nop;
514:              c.srli       a5, 17
                  c.srai       a2, 28
                  divuw        t0, a2, t3
                  sll          s4, s0, s11
                  fence
                  addiw        a3, t6, -1235
                  c.mv         s7, s3
                  subw         a2, s2, s9
                  c.nop
                  sll          s4, t3, sp
                  rem          s9, sp, s0
                  addi         zero, a7, 21
                  c.and        a3, a2
                  .4byte 0x00100073 # ebreak
                  c.addi       a3, -1
                  nop
530:              csrrs        s10, 0x340, s3
                  andi         zero, a0, -2037
                  csrrwi       t5, 0x340, 5
                  c.addi       a3, 2
                  remuw        a2, s4, s3
                  c.subw       a1, a2
                  xori         a5, a2, 592
                  slli         s9, gp, 60
                  bgeu         a3, t5, 552f
                  c.srli       a4, 2
                  fence
                  c.and        s1, a1
                  c.addi       gp, 29
                  c.nop
                  csrrc        s9, 0x340, s2
                  c.sub        a4, a1
                  slt          ra, s9, s0
                  bgeu         a5, gp, 562f
                  sllw         t5, a4, s1
                  div          t1, t5, a0
                  csrrwi       t5, 0x340, 14
                  c.addiw      s0, -1
552:              c.or         a4, a3
                  c.lui        s9, 26
                  divw         s8, a0, s7
                  div          a6, t4, t6
                  c.lui        a5, 28
                  csrrw        s10, 0x340, a7
                  c.and        a5, s1
                  sra          a6, s3, a7
                  divuw        t0, t0, ra
                  beq          a2, gp, 577f
562:              divu         s0, sp, a1
                  sra          t4, a0, a0
                  bltu         s5, t4, 571f
                  c.mv         s3, t3
                  csrrwi       a7, 0x340, 9
                  sllw         a5, t0, s4
                  mulh         a6, t2, s8
                  c.or         a1, s1
                  mulhsu       s6, t4, t0
571:              slliw        s5, s9, 20
                  csrrs        a3, 0x340, s5
                  c.lui        s5, 3
                  remw         a7, t6, s3
                  c.nop
                  ori          s5, s11, -1398
577:              c.add        a6, t4
                  and          s10, a2, t4
                  mul          s4, s8, a5
                  c.srai       a5, 19
                  nop
                  divu         a2, s9, ra
                  xor          s8, s3, a6
                  mulh         a0, s1, a0
                  ori          s10, sp, -478
                  sll          s4, gp, a0
                  c.or         a3, s0
                  c.srai       a4, 31
                  auipc        a4, 647066
                  or           a4, s0, a6
                  c.addi16sp   sp, -16
                  mulw         t5, s11, sp
                  remuw        s1, sp, sp
                  srlw         s1, s7, a2
                  or           t0, t5, t5
                  csrrci       s7, 0x340, 3
                  divuw        t0, s1, a7
                  c.nop
                  add          s7, a5, sp
                  or           s8, tp, t1
                  slti         a5, t1, -1003
                  c.sub        a0, s1
                  srai         s0, a4, 62
                  xor          s3, s4, t4
                  divu         a4, s3, t1
                  and          a0, a1, a2
                  sra          t1, s1, t3
                  csrrwi       a4, 0x340, 29
                  c.addi4spn   a3, sp, 912
                  mulh         s8, a1, a2
                  sra          s2, t1, a1
                  csrrs        s6, 0x340, tp
                  and          zero, s6, s7
                  mulh         s7, s8, s9
                  c.mv         a1, s4
                  c.srai       a1, 9
                  sraw         s1, s9, t3
                  addiw        a4, s1, -500
                  subw         gp, s9, s5
                  .4byte 0x00100073 # ebreak
                  mul          s0, a0, s1
                  divuw        t2, s5, t1
                  c.nop
                  divu         a0, tp, s8
                  mulhsu       a5, ra, s9
                  slti         s10, s5, -518
                  sraiw        a3, t3, 29
                  slt          t1, s2, s11
                  c.or         a0, a5
                  slt          a2, s8, t5
                  addw         s8, tp, zero
                  slli         s3, sp, 63
                  mul          s10, ra, a6
                  lui          s3, 107677
                  csrrw        zero, 0x340, s7
                  and          sp, a2, gp
                  c.addw       a0, a3
                  and          ra, s7, s2
                  or           t2, a0, s7
                  slliw        t2, zero, 16
                  remuw        s0, zero, a1
                  sll          s7, s2, a5
                  c.ebreak;c.nop;
                  srlw         sp, t1, a7
                  c.mv         s6, s10
                  c.beqz       s1, 666f
                  divuw        a4, s3, s6
                  c.add        t3, ra
                  c.srli       a3, 10
                  srlw         t4, a7, s1
                  sllw         a0, s8, t3
                  fence.i
                  divu         a1, s3, t0
                  c.addi16sp   sp, -16
                  csrrci       a7, 0x340, 28
                  slti         s10, s7, 1701
                  sltiu        a2, s4, -747
                  csrrc        t3, 0x340, s7
                  and          a1, s10, s11
                  mulw         ra, s3, a4
                  srliw        sp, t4, 31
                  c.andi       a2, 13
                  csrrs        t5, 0x340, s11
                  xor          a5, a7, s6
                  remuw        a1, s0, a3
666:              auipc        sp, 529977
                  sra          a0, s10, t5
                  c.add        s4, s5
                  add          t2, t5, ra
                  fence.i
                  bgeu         s7, s11, 678f
                  c.addw       s0, a5
                  blt          s4, s6, 692f
                  blt          zero, t6, 688f
                  c.addi4spn   s0, sp, 320
                  sraiw        s5, s7, 30
                  slliw        s5, gp, 11
678:              csrrci       s3, 0x340, 0
                  c.slli       t4, 1
                  remw         t2, s10, t2
                  csrrsi       s5, 0x340, 14
                  c.and        a5, a4
                  subw         a3, t5, a3
                  divu         s0, s6, t6
                  csrrs        s10, 0x340, t4
                  addi         s2, a5, 643
                  c.xor        a2, a0
688:              srai         a7, t2, 40
                  c.li         s3, -1
                  csrrwi       t1, 0x340, 30
                  divw         s6, a1, a5
692:              addw         t0, s1, a1
                  sll          a5, t0, a5
                  srli         a4, a2, 38
                  sra          gp, tp, s4
                  c.add        s3, a4
                  c.subw       s0, a5
                  srai         s10, a0, 58
                  c.mv         a5, sp
                  c.andi       s0, -1
                  c.addiw      a4, -1
                  addi         s7, a5, -114
                  auipc        a5, 955076
                  c.sub        a1, s0
                  mulhu        a4, t5, t4
                  remuw        t1, s5, t1
                  c.srai       a5, 3
                  beq          tp, s2, 709f
709:              srai         zero, s5, 48
                  c.addw       a0, a1
                  andi         a1, a7, -2006
                  c.bnez       a5, 721f
                  fence
                  c.srai       a1, 23
                  .4byte 0x00100073 # ebreak
                  blt          a5, t1, 735f
                  c.nop
                  blt          s9, t0, 726f
                  subw         s3, tp, s2
                  sllw         s2, s3, s4
721:              bge          s3, a6, 725f
                  blt          t6, a7, 728f
                  c.mv         s7, a3
                  slti         s7, s1, -196
725:              slt          t1, s5, ra
726:              bgeu         t4, t1, 741f
                  sllw         t3, s4, t1
728:              srl          t2, s5, t0
                  c.mv         s7, a3
                  c.xor        a2, a4
                  bge          t3, sp, 748f
                  div          a3, ra, t0
                  and          a4, s10, a4
                  c.mv         a1, t0
735:              sra          t1, s6, s1
                  csrrwi       s9, 0x340, 25
                  subw         s9, a4, zero
                  rem          t3, s4, s11
                  c.and        s0, a5
                  sraw         t1, zero, a5
741:              bne          sp, s5, 750f
                  c.ebreak;c.nop;
                  blt          s7, a2, 751f
                  add          t2, a0, s5
                  slli         a4, a1, 61
                  c.li         s2, -1
                  c.addi       s2, 5
748:              srliw        s10, t0, 6
                  mulhu        t4, s7, s11
750:              sra          t0, s2, a4
751:              c.or         a5, a3
                  c.or         a5, a0
                  srliw        s10, a1, 25
                  c.srai       a2, 12
                  c.xor        a4, s1
                  bltu         a6, s3, 762f
                  bne          zero, t3, 759f
                  divuw        zero, t3, s1
759:              fence
                  bge          s7, t6, 766f
                  sltiu        a3, ra, 1548
sub_4_14:         jal          gp, 19f
0:                c.j          27f
1:                c.j          22f
2:                c.j          10f
3:                jal          t1, 8f
4:                jal          ra, 14f
5:                jal          ra, 20f
6:                c.j          13f
7:                c.j          16f
8:                c.j          17f
9:                c.j          7b
10:               jal          t1, 24f
11:               jal          s5, 4b
12:               jal          ra, 23f
13:               jal          ra, 25f
14:               jal          sp, 5b
15:               jal          ra, 12b
16:               c.j          28f
17:               c.j          1b
18:               c.j          21f
19:               c.j          0b
20:               jal          a6, 15b
21:               c.j          9b
22:               c.j          18b
23:               jal          s10, 26f
24:               jal          t0, 6b
25:               jal          ra, 3b
26:               c.j          2b
27:               c.j          11b
28:               c.srli       s1, 19
762:              addi         t3, ra, 1391
                  c.addi4spn   a5, sp, 224
                  bgeu         t2, a1, 783f
                  csrrci       a4, 0x340, 21
766:              csrrc        s3, 0x340, s11
                  c.nop
                  srli         gp, a3, 16
                  nop
                  xori         a4, t0, 2008
                  sraiw        s2, ra, 4
                  c.sub        a5, a3
                  nop
                  csrrci       s7, 0x340, 30
                  fence
                  c.addi4spn   a5, sp, 976
                  c.srai       s1, 14
                  srlw         s5, a0, s8
                  srliw        s7, t4, 27
                  blt          s10, t3, 781f
781:              sltiu        a2, a0, 1631
                  c.nop
783:              mul          zero, a3, t0
                  sltu         a5, zero, s8
                  bgeu         a6, zero, 803f
                  srl          t0, t5, s11
                  csrrw        s1, 0x340, s1
                  bge          a5, t6, 795f
                  c.addi4spn   a5, sp, 288
                  c.ebreak;c.nop;
                  mulw         a7, s3, s9
                  c.bnez       a1, 802f
                  blt          s1, s6, 812f
                  csrrc        t5, 0x340, s2
795:              c.ebreak;c.nop;
                  divuw        s10, s8, a2
                  fence
                  remuw        a7, t2, a7
                  c.bnez       a1, 814f
                  slliw        s4, t2, 23
                  srliw        t0, a3, 18
802:              xori         gp, s9, -247
803:              srl          s7, ra, a3
                  c.andi       a3, -1
                  addi         s7, s10, 1497
                  mulhsu       s9, t6, t3
                  c.andi       a0, -1
                  mulw         a6, sp, t2
                  sltu         s6, s4, t1
                  mulh         a0, t1, s8
                  .4byte 0x00100073 # ebreak
812:              remu         a1, s2, s11
                  rem          a2, s5, s2
814:              srai         t1, a7, 49
                  add          a1, t2, s9
                  c.bnez       a2, 833f
                  slti         a7, a6, 1018
                  xori         ra, t0, 1576
                  subw         s10, s9, t2
                  srliw        t2, s9, 13
                  mulhu        s3, a6, s8
                  mulh         s10, a7, s1
                  beq          ra, t6, sub_4_j9 #branch to jump instr
                  addi         s6, a3, -461
                  addiw        a5, t4, 1876
                  sub          a6, t5, s4
                  c.srai       s1, 3
                  mul          s4, s5, s11
                  c.addw       a5, a0
sub_4_j9:         jal          gp, sub_5 #jump sub_4 -> sub_5
                  sll          a2, a6, sp
                  bne          s1, t3, 844f
                  srliw        a2, t1, 13
                  c.or         s1, a2
                  c.addw       a0, a4
                  srlw         s10, a0, s8
                  c.addi       t3, 6
                  divu         s8, gp, sp
                  srlw         a5, s10, a4
                  ori          a1, t6, -1054
833:              srli         gp, s7, 14
                  bge          zero, s3, 844f
                  add          t3, a7, s11
                  c.and        a1, s0
                  slt          ra, t5, a1
                  c.bnez       a4, 841f
                  sub          s10, t1, tp
                  csrrs        a6, 0x340, s0
841:              c.andi       s1, 24
                  srl          s3, ra, a3
                  c.andi       s1, -1
844:              rem          t1, zero, t0
                  c.srai       a1, 3
                  rem          s6, t5, t5
                  c.mv         t5, gp
                  c.srai       a1, 27
                  c.mv         t3, t1
                  auipc        s0, 1011982
                  auipc        a4, 118518
                  sraiw        s1, t4, 16
                  mul          a1, s10, t0
                  c.mv         s5, s5
                  mulhsu       a4, tp, a7
                  c.slli       ra, 8
                  srli         s8, s2, 57
                  csrrwi       a0, 0x340, 26
                  xori         s9, t4, -300
                  beq          sp, s11, 861f
861:              xor          zero, a5, s11
                  addiw        t3, a7, -231
                  c.add        a5, t4
                  c.addiw      s10, -1
                  or           ra, s2, s4
                  divw         gp, s9, s3
                  c.addi       t2, -1
                  add          s9, tp, a7
                  csrrsi       t0, 0x340, 0
                  csrrsi       s0, 0x340, 11
                  mulh         ra, s5, s2
                  csrrwi       a7, 0x340, 25
                  slli         a3, s10, 32
                  c.nop
                  c.slli       s1, 24
                  c.addi       gp, 13
                  addiw        s4, gp, 211
                  fence
                  c.slli       a2, 28
                  c.addi16sp   sp, -16
                  c.and        a5, a0
                  srai         s5, s6, 38
                  beq          s8, s6, 889f
                  sraiw        s4, t1, 29
                  c.srai       a3, 2
                  sra          s9, a1, a3
                  c.ebreak;c.nop;
                  ori          s4, a0, 72
889:              mulhu        ra, a4, t3
                  divu         s9, s8, s2
                  blt          s10, a7, 910f
                  slliw        s7, t3, 20
                  subw         s8, s6, s8
                  csrrsi       ra, 0x340, 27
                  c.slli       t0, 9
                  c.ebreak;c.nop;
                  c.addi4spn   s1, sp, 848
                  sltu         s3, s3, a2
                  sub          s3, t1, s5
                  rem          sp, a3, a6
                  blt          ra, t4, 910f
                  c.subw       a0, s0
                  csrrs        gp, 0x340, t5
                  c.and        s1, a0
                  c.beqz       a4, 922f
                  add          t1, t5, a2
                  sub          a3, s9, tp
                  addiw        gp, s10, 1733
                  c.subw       a1, a4
910:              sub          s10, s6, a6
                  srl          a2, a6, s11
                  add          s9, a5, s7
                  c.addiw      ra, 19
                  bne          t1, s10, 934f
                  rem          t4, t2, ra
                  c.addi4spn   s0, sp, 528
                  sraiw        a0, t1, 23
                  .4byte 0x00100073 # ebreak
                  srli         t5, s1, 46
                  c.add        a2, s8
                  auipc        s10, 526457
922:              c.slli       t4, 8
                  bltu         s6, a0, 929f
                  c.nop
                  c.addiw      s5, -1
                  c.mv         s1, s4
                  blt          s4, s8, 929f
                  srliw        a7, s11, 14
929:              sub          s4, a5, s11
                  c.addi4spn   s0, sp, 736
                  ori          t1, t6, 609
                  c.slli       a5, 27
                  bne          s10, t4, 940f
934:              c.ebreak;c.nop;
                  c.nop
                  bne          t2, gp, 943f
                  slliw        s0, s0, 29
                  csrrsi       a4, 0x340, 9
                  and          a4, s0, t4
940:              mulh         a1, t5, a7
                  csrrwi       a4, 0x340, 12
                  addw         s9, s3, a5
943:              beq          a2, t4, 953f
                  srli         s7, s8, 42
                  divu         s0, t3, tp
                  remw         s8, a4, t1
                  andi         zero, s11, 14
                  csrrci       zero, 0x340, 9
                  sraw         a7, tp, t0
                  addi         s0, tp, -1923
                  csrrw        a7, 0x340, s7
                  sub          a7, sp, s10
953:              ori          zero, s1, -1685
                  sraiw        t5, t2, 13
                  lui          s9, 32335
                  c.addw       a3, a3
                  fence.i
                  csrrw        t4, 0x340, s11
                  csrrsi       t0, 0x340, 1
                  c.andi       a1, -1
                  bge          s4, a6, 976f
                  csrrwi       t1, 0x340, 26
                  c.add        t1, t4
                  slti         a3, t4, 1673
                  c.subw       a3, a1
                  divu         s2, a6, a7
                  c.subw       s0, s0
                  sraiw        t4, a6, 12
                  srlw         a4, a1, t2
                  fence
                  csrrwi       s7, 0x340, 29
                  c.li         s8, 13
                  c.ebreak;c.nop;
                  slti         a0, s4, -1794
                  c.beqz       a0, 978f
976:              mulhsu       a3, t3, s1
                  slt          a6, s11, s7
978:              csrrwi       s3, 0x340, 3
                  sraw         s2, s9, a7
                  sra          a1, t3, t0
                  srli         t2, t5, 40
                  c.nop
                  csrrs        ra, 0x340, s1
                  divu         zero, s7, s1
                  mul          ra, s0, s1
                  xor          s0, s3, s10
                  c.sub        a4, a3
                  srliw        a7, t3, 0
                  sll          s7, s11, t0
                  srli         s3, s9, 55
                  c.xor        a0, a1
                  fence.i
                  c.sub        a4, a1
                  bne          s4, s8, 1004f
                  c.subw       a0, a1
                  nop
                  nop
                  c.andi       a5, -1
                  beq          s10, a6, 1008f
                  csrrwi       a2, 0x340, 21
                  bne          ra, a3, 1020f
                  sub          a2, s2, t5
                  csrrc        t1, 0x340, s1
1004:             div          ra, s2, s7
                  sltiu        a3, sp, 1528
                  addi         s10, a1, 1010
                  c.nop
1008:             sraw         a1, s9, a6
                  csrrwi       a1, 0x340, 21
                  or           a5, ra, s5
                  c.sub        a0, a0
                  bgeu         a7, s7, 1018f
                  c.add        a7, t3
                  remw         s7, gp, t1
                  slt          s10, s10, ra
                  c.mv         a0, a1
                  c.nop
1018:             csrrs        a5, 0x340, s0
                  fence
1020:             c.ebreak;c.nop;
                  c.lui        ra, 27
                  sllw         s9, t0, s8
                  beq          s7, s5, 1037f
                  csrrsi       zero, 0x340, 0
                  c.ebreak;c.nop;
                  divw         s0, a4, a2
                  addi         gp, t2, -1266
                  sra          s0, gp, t3
                  remuw        t5, s5, ra
                  csrrci       a7, 0x340, 10
                  xori         t2, a2, -778
                  srl          ra, a3, a2
                  c.addi16sp   sp, -16
                  csrrc        a7, 0x340, t0
                  c.li         t3, 4
                  nop
1037:             c.addw       a3, a0
                  .4byte 0x00100073 # ebreak
                  fence.i
                  csrrc        t2, 0x340, tp
                  c.srai       a4, 7
                  bgeu         s7, s1, 1043f
1043:             c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  csrrw        s10, 0x340, t2
                  bge          ra, a3, 1065f
                  addi         t0, s7, -1935
                  sra          t5, a1, t3
                  c.andi       a4, -1
                  mul          a6, s9, s8
                  c.mv         a3, a3
                  remuw        a2, t6, s10
                  c.addi16sp   sp, 128
                  bgeu         ra, s6, 1062f
                  c.li         t3, -1
                  addiw        t5, s5, 2034
                  c.add        a1, s1
                  srlw         s5, s0, a2
                  bne          s3, a6, 1067f
                  mulw         t5, s4, a4
                  mul          a4, t0, a3
1062:             sltiu        s4, t1, -1036
                  c.srai       s0, 6
                  c.or         s1, a3
1065:             c.addw       a2, a3
                  subw         a2, s3, tp
1067:             bgeu         s2, a4, 1074f
                  div          t2, tp, s0
                  remu         sp, t5, s2
                  slli         s8, t1, 51
                  c.xor        a1, a3
                  c.srli       a3, 11
                  c.bnez       a4, 1077f
1074:             srliw        t5, a3, 12
                  c.addw       a0, a3
                  add          t4, t4, s9
1077:             c.addi4spn   s1, sp, 992
                  nop
                  csrrs        a7, 0x340, s8
                  c.addi4spn   a3, sp, 496
                  sltiu        s9, a5, -1087
                  addi         s5, t2, 772
                  csrrci       t3, 0x340, 17
                  mulw         s4, tp, a7
                  mulhsu       a2, s6, s7
                  c.and        a4, s0
                  c.nop
                  sltiu        zero, s1, 635
                  c.mv         t3, a4
                  divuw        s0, s8, t3
                  divuw        t2, t4, t2
                  rem          s8, ra, a2
                  csrrs        a1, 0x340, t0
                  srlw         t0, s2, s10
                  fence
                  bltu         t0, zero, 1111f
                  bltu         t6, s7, 1116f
                  c.ebreak;c.nop;
                  div          a3, s0, t1
                  sraw         s1, zero, s5
                  c.bnez       a0, 1118f
                  c.subw       a1, a1
                  csrrs        s2, 0x340, t4
                  addiw        a4, t2, 258
                  divw         t3, a4, a2
                  sllw         a7, s7, t1
                  c.or         a1, a5
                  and          zero, tp, s9
                  sraw         t4, t4, s11
                  csrrsi       a2, 0x340, 0
1111:             .4byte 0x00100073 # ebreak
                  c.addw       a0, a0
                  mulhu        a2, t3, zero
                  csrrsi       t1, 0x340, 0
                  c.mv         t5, t0
1116:             srai         s4, gp, 57
                  lui          a3, 273610
1118:             slt          gp, a4, t4
                  remu         a5, s10, s7
                  c.or         a0, a4
                  sllw         a2, s3, t5
                  sll          t5, s8, a5
                  bne          a6, t2, 1139f
                  c.add        s9, s3
                  c.andi       a0, 18
                  beq          s11, zero, 1144f
                  beq          s11, t2, 1147f
                  csrrs        s10, 0x340, s10
                  slti         s5, a6, -1221
                  mulw         t0, s6, zero
                  c.subw       s0, a3
                  csrrw        s0, 0x340, t1
                  c.addiw      a7, -1
                  fence
                  slli         a1, gp, 27
                  sra          s4, s9, a3
                  c.nop
                  xor          a0, a7, s0
1139:             c.mv         a1, tp
                  remu         zero, gp, t2
                  bne          t2, gp, 1160f
                  sra          s10, s11, a2
                  c.srai       s1, 12
1144:             remw         t2, s8, s6
                  sra          t1, s0, s9
                  srliw        gp, a7, 20
1147:             c.lui        t0, 14
                  divw         s1, a4, s0
                  srai         s5, t2, 16
                  c.add        s1, a2
                  srliw        s5, a6, 16
                  csrrw        a5, 0x340, tp
                  c.or         s0, a4
                  srlw         a7, s8, a0
                  andi         s5, t6, 371
                  csrrc        s10, 0x340, t3
                  bne          zero, s9, 1175f
                  c.lui        gp, 11
                  c.mv         s3, s7
1160:             c.addi       a7, 11
                  c.add        ra, s11
                  andi         s2, sp, 153
                  slt          a2, t0, s9
                  srli         gp, s0, 27
                  sltu         a0, s9, s1
                  srli         a4, s2, 29
                  fence
                  bge          s8, a0, 1172f
                  c.and        s1, a2
                  srai         t2, s8, 40
                  rem          s0, s5, t4
sub_4_9:          jal          gp, 26f
0:                jal          a1, 11f
1:                c.j          27f
2:                jal          ra, 14f
3:                jal          s9, 8f
4:                jal          ra, 12f
5:                c.j          4b
6:                jal          a5, 5b
7:                jal          ra, 22f
8:                c.j          7b
9:                jal          ra, 21f
10:               jal          ra, 30f
11:               c.j          29f
12:               c.j          23f
13:               c.j          0b
14:               c.j          19f
15:               jal          ra, 16f
16:               jal          s2, 2b
17:               jal          ra, 20f
18:               jal          t0, 9b
19:               c.j          17b
20:               jal          t1, 18b
21:               jal          s10, 24f
22:               c.j          10b
23:               c.j          3b
24:               c.j          1b
25:               c.j          15b
26:               c.j          25b
27:               c.j          13b
28:               jal          t1, 6b
29:               jal          ra, 28b
30:               addiw        s5, t2, -817
1172:             mul          s8, a0, t4
                  sltiu        s2, s4, 302
                  mul          a3, s3, a0
1175:             add          t5, s2, t2
                  c.ebreak;c.nop;
                  remw         a2, tp, a0
                  addiw        ra, t3, 356
                  xor          s4, t2, a2
                  div          s8, s2, t1
                  addi         s6, tp, -24
                  c.srli       s0, 10
                  divu         s10, s3, a5
                  mulw         ra, t0, s9
                  slliw        t1, s7, 6
                  remu         t4, a6, s0
                  c.nop
                  sllw         t1, t6, a1
                  addw         s10, s10, t3
                  mulhu        s1, t6, t6
                  addiw        s4, tp, -1112
                  c.andi       a3, -1
                  addiw        t2, s11, 1972
                  slti         zero, a3, -1913
                  sltu         t4, a0, a6
                  addiw        t1, gp, 389
                  mul          a6, t4, sp
                  subw         s0, t0, s5
                  slti         s3, s2, -1044
                  .4byte 0x00100073 # ebreak
                  c.sub        a2, s0
                  c.add        a7, s0
                  add          s7, s7, s5
                  ori          gp, s5, -124
                  nop
                  ori          t1, t3, 415
                  c.addiw      s4, 18
                  addi         s5, a7, -547
                  csrrci       t3, 0x340, 0
                  mulhsu       ra, gp, s8
                  add          a4, ra, s10
                  xor          a6, s7, a5
                  xor          a6, s4, s1
                  sraiw        t2, a3, 23
                  bltu         gp, s11, 1221f
                  csrrci       t4, 0x340, 0
                  remu         t5, a5, s6
                  csrrc        s7, 0x340, a7
                  bltu         a3, s2, 1221f
                  c.andi       a4, 15
1221:             divuw        s7, gp, s3
                  csrrsi       s2, 0x340, 14
                  bltu         s7, s10, 1243f
                  remw         t5, s0, t6
                  sll          t2, a4, a5
                  slli         ra, a3, 35
                  sraiw        t2, s0, 7
                  andi         s7, sp, 314
                  c.xor        a5, s0
                  and          s4, t5, ra
                  xori         a4, a4, 1822
                  csrrwi       sp, 0x340, 2
                  slti         a3, s10, -402
                  fence
                  sraw         s6, t4, t1
                  addiw        s7, a5, -972
                  .4byte 0x00100073 # ebreak
                  c.nop
                  c.beqz       a5, 1247f
                  csrrsi       a1, 0x340, 0
                  c.addw       a0, s0
                  addw         t3, gp, a6
1243:             c.addw       a5, s0
                  c.add        gp, s10
                  or           ra, a1, ra
                  addw         a4, t2, s10
1247:             addi         a2, t2, 912
                  fence.i
                  subw         s10, s3, a6
                  c.subw       a0, a3
                  addiw        s1, s1, 1783
                  bltu         sp, gp, 1255f
                  sra          s2, s1, a0
                  auipc        a1, 10253
1255:             srai         zero, ra, 42
                  mulh         t2, t3, s6
                  srlw         ra, t6, s7
                  rem          s1, a5, s0
                  c.slli       a4, 26
                  slti         s8, t0, 1556
                  srl          t0, t1, sp
                  c.xor        a2, a0
                  slt          t0, s4, zero
                  mulhsu       a3, t4, s7
                  rem          t4, s2, t5
                  add          s8, tp, s10
                  ori          t0, a0, -1876
                  andi         a3, s3, -1966
                  divu         a4, s8, t0
                  c.srai       a1, 26
                  c.addw       a4, a1
                  sra          a0, s2, a3
                  blt          s8, a7, 1289f
                  srl          s0, s6, t3
                  remu         a5, a0, s6
                  sltu         t2, s9, ra
                  bgeu         t6, a7, 1278f
1278:             mulhsu       ra, s3, a3
                  srlw         ra, a2, a5
                  mulh         gp, s10, s1
                  slt          s5, s1, t5
                  slt          t4, s8, s4
                  c.srai       a0, 5
                  srliw        a6, s7, 17
                  beq          s5, a1, 1286f
1286:             csrrci       s0, 0x340, 0
                  bne          s10, t1, 1306f
                  srliw        ra, s10, 26
1289:             slli         s7, s6, 3
                  c.nop
                  addw         t2, s6, t6
                  beq          a6, sp, 1299f
                  remu         a0, a7, s11
                  sraw         s10, s1, a6
                  divu         t5, t1, t5
                  c.ebreak;c.nop;
                  c.srai       a0, 30
                  csrrci       t2, 0x340, 2
1299:             c.addi       s3, -1
                  bgeu         tp, s8, 1310f
                  srlw         a3, a6, a0
                  c.addw       a5, a2
                  srai         t2, a6, 41
                  mulh         sp, s7, s7
                  bne          ra, t0, 1324f
1306:             .4byte 0x00100073 # ebreak
                  slli         a4, a2, 17
                  bgeu         t5, s10, 1316f
                  c.li         a6, -1
1310:             bge          a2, a5, 1319f
                  c.nop
                  csrrwi       t3, 0x340, 0
                  fence.i
                  sllw         s8, zero, s7
                  c.addi       a0, 16
1316:             sraw         ra, s8, a1
                  xor          a0, t1, t5
                  sltu         a3, a2, t5
1319:             fence.i
                  c.subw       s1, a1
                  c.or         a1, s0
                  c.addiw      a5, -1
                  addiw        s7, s6, -834
1324:             sraw         t3, s8, s11
                  c.lui        s7, 22
                  srl          t5, s11, s10
                  srliw        s10, s1, 21
                  csrrci       s7, 0x340, 0
                  auipc        s4, 754250
                  c.slli       s7, 3
                  ori          s6, s3, -1103
                  .4byte 0x00100073 # ebreak
                  ori          s2, tp, -936
                  bge          s5, a3, 1348f
                  c.nop
                  csrrs        a6, 0x340, s4
                  sraw         t5, t6, a2
                  add          a0, a6, s1
                  addiw        a2, zero, 1096
                  c.addw       a4, a4
                  c.sub        a2, a3
                  c.nop
                  sraw         zero, s10, s2
                  srlw         s10, t5, s8
                  mulw         s1, s6, t2
                  c.ebreak;c.nop;
                  sll          s7, s10, t6
1348:             csrrs        a2, 0x340, s4
                  c.slli       t2, 17
                  sraw         ra, sp, s3
                  csrrs        gp, 0x340, a7
                  sllw         a6, sp, a4
                  c.srli       a0, 23
                  addi         s10, s4, -1091
                  andi         a4, s2, 1967
                  blt          t3, t3, 1366f
                  csrrc        sp, 0x340, zero
                  sllw         gp, a7, s7
                  blt          s8, t4, 1366f
                  sra          a1, gp, a6
                  bge          s4, s8, 1367f
                  xor          zero, t3, sp
                  csrrwi       t0, 0x340, 18
                  add          s4, t6, t3
                  remu         t2, s1, s2
1366:             c.srai       s0, 24
1367:             c.mv         t4, t6
                  c.addw       s0, a3
                  or           s9, s6, ra
                  c.addw       a0, s0
                  addw         t5, a4, a0
                  mulhsu       a3, s11, zero
                  sraw         s7, s3, sp
                  andi         gp, s8, -193
                  sraw         s5, s0, s3
                  sraiw        zero, s1, 17
                  c.addi       t1, 26
                  srliw        s3, s7, 21
                  divw         a5, s2, s1
                  slli         s7, a2, 59
                  c.xor        a1, a0
                  csrrs        s3, 0x340, gp
                  mulhsu       s2, s6, a5
                  .4byte 0x00100073 # ebreak
                  srlw         zero, t3, s3
                  csrrs        t1, 0x340, t3
                  mul          a3, t0, ra
                  sltu         s10, t5, ra
                  slliw        t3, s5, 20
                  c.subw       s1, a2
                  sll          s4, zero, a1
                  c.addi       a5, 14
                  c.andi       a5, 24
                  remu         s1, s9, gp
                  sll          s9, s1, gp
                  sltu         t4, a1, t0
                  c.and        a4, a4
                  c.andi       a0, 29
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a2, sp, 272
                  c.li         t5, 23
                  mulhsu       s0, gp, s3
                  sllw         s7, t0, t3
                  csrrci       t5, 0x340, 0
                  c.lui        t4, 6
                  slliw        t0, a7, 2
                  c.subw       a5, a2
                  srai         s8, s2, 15
                  c.andi       s0, -1
                  sll          t3, a4, s9
                  bgeu         s8, a0, 1431f
                  bgeu         s2, gp, 1418f
                  c.addi4spn   a3, sp, 848
                  c.lui        t4, 1
                  addi         s1, s7, -427
                  c.ebreak;c.nop;
                  divuw        s6, s5, a7
                  la           s8, region_1+501 #start riscv_load_store_hazard_instr_stream_2
                  lbu          a0, -221(s8)
                  lh           s6, -221(s8)
                  lbu          s4, 7(s8)
                  sh           t3, 7(s8)
                  lbu          a0, 50(s8)
                  lb           a1, -122(s8)
                  sb           a3, -122(s8)
                  sb           t0, -122(s8)
                  sb           a2, -122(s8)
                  lbu          s5, -104(s8)
                  lbu          a7, -202(s8)
                  lb           s4, -82(s8)
                  lbu          a3, -82(s8)
                  lbu          a3, -82(s8)
                  lbu          a5, -66(s8)
                  c.addi       a7, -1
                  lbu          s0, -66(s8)
                  sb           sp, -5(s8)
                  sb           s4, -252(s8)
                  lb           t5, -169(s8)
                  csrrsi       s9, 0x340, 0
                  sb           s7, -158(s8) #end riscv_load_store_hazard_instr_stream_2
1418:             remu         s3, ra, a0
                  andi         s3, a7, -1423
                  divw         a2, t2, a0
                  sraw         sp, s8, t6
                  .4byte 0x00100073 # ebreak
                  mulh         t3, s3, a0
                  sll          s3, t0, a1
                  srliw        t5, s0, 22
                  csrrci       a6, 0x340, 0
                  c.bnez       a4, 1434f
                  slli         s5, a7, 31
                  andi         s9, a3, -660
                  c.xor        a4, a4
1431:             sllw         s0, a3, s0
                  csrrwi       a5, 0x340, 29
                  c.slli       t1, 4
1434:             xori         t0, t0, 1130
                  auipc        s7, 749931
                  nop
                  add          s10, zero, a7
                  divuw        a2, s10, s3
                  andi         s7, a2, -1978
                  sltiu        s4, a5, 258
                  csrrsi       s6, 0x340, 7
                  c.andi       a4, 12
                  mulw         a5, s10, s8
                  c.beqz       s0, 1463f
                  c.subw       a3, a0
                  c.srli       a4, 7
                  srl          t1, a7, t0
                  beq          sp, sp, 1465f
                  c.addi       t2, 12
                  c.addw       a2, a2
                  and          sp, a6, t1
                  c.sub        s1, a3
                  csrrwi       t5, 0x340, 2
                  mulhsu       s10, t4, a4
                  auipc        s7, 1000548
                  addiw        s4, s4, -404
                  mul          a3, s0, s10
                  mulhu        sp, a5, t5
                  csrrci       t2, 0x340, 8
                  csrrs        a6, 0x340, t2
                  slli         a2, s9, 11
                  c.beqz       a4, 1479f
1463:             bgeu         t0, a7, 1472f
                  sub          t1, s11, s8
1465:             xori         sp, s1, -1911
                  c.mv         s2, s6
                  c.sub        a0, s1
                  sllw         s6, s5, a3
                  beq          s5, sp, 1484f
                  srliw        s0, s9, 9
                  and          zero, a4, a1
1472:             beq          t2, ra, 1487f
                  addw         a7, t2, s9
                  sltiu        t5, s11, -216
                  csrrci       a0, 0x340, 1
                  srl          a7, s11, t2
                  sub          s1, zero, s4
                  c.sub        a0, a1
1479:             c.xor        a0, s1
                  mulw         a3, a2, s5
                  mulh         s5, a3, ra
                  bge          t0, a7, 1499f
                  c.add        t4, a0
1484:             c.addi4spn   s0, sp, 736
                  mulhu        a4, t0, a3
                  c.addw       a4, s0
1487:             sub          s4, s4, sp
                  .4byte 0x00100073 # ebreak
                  c.srai       a5, 28
                  blt          a6, a6, 1500f
                  mulh         a6, tp, s10
                  c.addi       s2, -1
                  mulhu        s7, s0, s5
                  c.slli       s8, 20
                  c.beqz       a1, 1496f
1496:             srli         ra, t5, 37
                  mulw         s10, s6, s10
                  c.addi       t4, -1
1499:             mulhu        sp, s1, s5
1500:             div          s3, gp, t4
                  sub          ra, a4, t4
                  add          t0, a1, t1
                  c.srai       a3, 11
                  sraiw        a0, s10, 4
                  srai         t1, a0, 57
                  sra          gp, a5, s2
                  or           t2, s6, t5
                  bltu         s4, s11, 1511f
                  sraw         t0, t0, s10
                  bge          t6, s1, 1527f
1511:             mulw         s0, s5, a6
                  xor          s1, t1, gp
                  sra          s2, t1, a2
                  srlw         a0, tp, a4
                  c.add        a0, s9
                  auipc        s5, 248349
                  or           zero, zero, t5
                  remuw        s6, s6, tp
                  mulh         s1, s6, s10
                  addiw        a4, sp, 1303
                  mulh         ra, s7, s7
                  mulw         zero, s2, s11
                  slliw        t5, s4, 29
                  or           t1, t3, s1
                  c.srli       a5, 30
                  c.or         a3, s0
1527:             c.addi4spn   a4, sp, 704
                  ori          s4, gp, 1215
                  srli         s2, a6, 55
                  slliw        a7, s5, 13
                  lui          s6, 492739
                  c.addi16sp   sp, 272
                  srl          ra, a0, s3
                  csrrs        a5, 0x340, ra
                  c.add        a4, a3
                  c.and        s1, a0
                  remu         t1, t6, t5
                  blt          t3, a0, 1545f
                  bne          s4, a2, 1549f
                  csrrw        a2, 0x340, t1
                  c.and        s1, a4
                  sllw         t4, t3, a5
                  c.add        s6, a1
                  divu         t1, s7, a5
1545:             mulw         a6, s3, t4
                  auipc        t3, 246040
                  mulhu        a3, a6, sp
                  sllw         t0, sp, s2
1549:             divu         a1, a0, a7
                  srli         ra, s5, 27
                  andi         s4, gp, -191
                  sltu         t0, t2, s9
                  bge          a0, t0, 1559f
                  c.bnez       s0, 1560f
                  mulw         a0, a1, s6
                  andi         t3, s2, 1105
                  c.ebreak;c.nop;
                  c.srai       a5, 31
1559:             csrrsi       a6, 0x340, 11
1560:             c.mv         a6, s4
                  c.srli       a1, 5
                  sltu         gp, t2, s5
                  srai         s5, a5, 51
                  c.bnez       a3, 1572f
                  c.addi       a3, 23
                  c.add        t1, a7
                  remu         t5, s10, s9
                  csrrci       s6, 0x340, 15
                  c.addi       a4, 19
                  addi         s4, a6, -154
                  c.addi       s8, -1
1572:             xori         s5, a4, 1232
                  sltu         sp, s6, s5
                  mulh         t1, a2, s5
                  c.addiw      t4, -1
                  addiw        a1, s10, 618
                  c.beqz       a3, 1596f
                  c.sub        s1, a2
                  csrrci       t1, 0x340, 0
                  remw         ra, t5, s1
                  divw         a4, a4, s5
                  sub          s8, a5, a2
                  addi         s2, s0, 1471
                  sltu         t2, s0, t6
                  bge          t2, t4, 1605f
                  .4byte 0x00100073 # ebreak
                  c.lui        a7, 9
                  sraiw        a7, t1, 10
                  slliw        gp, ra, 11
                  csrrsi       a0, 0x340, 0
                  c.ebreak;c.nop;
                  c.srli       a0, 8
                  c.slli       a7, 5
                  c.or         a5, a1
                  srli         s10, a0, 24
1596:             xor          s9, tp, s5
                  slliw        s9, s8, 26
                  sltiu        a4, ra, 1398
                  blt          tp, tp, 1606f
                  c.mv         s2, s7
                  lui          s10, 536635
                  divu         s1, s3, t2
                  slti         s7, a3, 695
                  xori         t3, sp, -1091
1605:             csrrci       a1, 0x340, 2
1606:             slti         a1, s8, 1713
                  c.slli       a6, 5
                  sraiw        s1, s1, 16
                  div          t5, s10, ra
                  addw         sp, a5, s0
                  xor          a4, gp, t3
                  srl          s5, t5, a0
                  c.addw       a5, a3
                  c.sub        a5, s1
                  andi         a6, s11, -540
                  slliw        s1, ra, 8
                  rem          s9, s5, a2
                  csrrw        t5, 0x340, s3
                  c.li         s8, -1
                  bne          s3, a4, 1634f
                  subw         s1, s9, s11
                  sub          s0, t4, s9
                  divuw        s2, t4, zero
                  subw         t1, t0, a6
                  c.andi       a4, -1
                  .4byte 0x00100073 # ebreak
                  csrrc        s3, 0x340, tp
                  mulw         ra, t6, a5
                  csrrci       sp, 0x340, 0
                  bne          t4, t0, 1649f
                  c.lui        s1, 27
                  blt          s7, s4, 1651f
                  mul          t2, a1, t6
1634:             sraiw        t4, t6, 31
                  mulw         t5, s11, a3
                  divw         t2, t4, t1
                  srl          s7, s9, t0
                  add          a5, s3, s4
                  fence.i
                  c.andi       a2, -1
                  c.addi       ra, -1
                  sraiw        s0, tp, 11
                  c.beqz       a2, 1662f
                  c.addi       s9, 26
                  c.slli       a3, 6
                  c.and        a2, s1
                  nop
                  sraiw        t0, s11, 4
1649:             slt          a0, s5, a7
                  slti         a3, t4, -462
1651:             bne          t4, t0, 1657f
                  bgeu         s9, a1, 1661f
                  divuw        s8, t3, a3
                  fence.i
                  c.beqz       a0, 1662f
                  c.subw       a3, a3
1657:             .4byte 0x00100073 # ebreak
                  c.andi       s1, -1
                  lui          s8, 410520
                  csrrw        t5, 0x340, t4
1661:             blt          s6, t4, 1665f
1662:             c.add        a2, a6
                  c.andi       a5, 27
                  remw         s4, t6, s11
1665:             c.lui        s4, 13
                  c.or         a3, a1
                  addiw        t1, a0, -1359
                  addw         t5, tp, t3
                  csrrci       t0, 0x340, 0
                  nop
                  addw         a1, sp, zero
                  remw         s3, tp, a7
                  c.or         s1, a2
                  slliw        s7, s5, 26
                  divuw        s2, s8, s6
                  ori          gp, s5, -1862
                  bge          t5, t2, 1679f
                  c.and        a3, a2
1679:             fence
                  blt          sp, s6, 1689f
                  divu         s7, t0, s0
                  c.nop
                  .4byte 0x00100073 # ebreak
                  c.bnez       a2, 1685f
sub_4_12:         jal          gp, 1f
0:                jal          ra, 4f
1:                jal          a1, 0b
2:                c.j          9f
3:                c.j          7f
4:                c.j          2b
5:                c.j          3b
6:                c.j          8f
7:                jal          t1, 6b
8:                jal          ra, 10f
9:                jal          a1, 5b
10:               sub          a4, t3, s8
1685:             c.subw       s1, a0
                  slti         zero, t5, 939
                  csrrw        a6, 0x340, zero
                  csrrs        a3, 0x340, s7
1689:             c.add        s8, a7
                  c.lui        ra, 6
                  sra          t3, s0, s7
                  bgeu         gp, s10, 1707f
                  divuw        a4, a3, s11
                  subw         gp, s1, a7
                  sraw         s7, a4, s5
                  lui          a3, 573649
                  ori          a0, s11, -1351
                  fence
                  c.addi4spn   a0, sp, 64
                  mulh         t1, a6, zero
                  fence.i
                  nop
                  c.bnez       a3, 1711f
                  subw         s10, gp, t2
                  div          s3, s5, a1
                  .4byte 0x00100073 # ebreak
1707:             .4byte 0x00100073 # ebreak
                  remuw        s5, s9, t5
                  csrrw        t2, 0x340, s7
                  rem          s0, a3, t3
1711:             auipc        zero, 859213
                  mul          t1, a5, s11
                  bltu         s11, t1, 1728f
                  addi         s5, gp, -1222
                  slti         s9, s7, 887
                  c.nop
                  c.addw       a1, a2
                  csrrwi       s4, 0x340, 6
                  srl          s8, s0, a6
                  bge          a4, gp, 1738f
                  c.or         a4, a4
                  or           s8, a1, s10
                  c.beqz       s0, 1743f
                  c.addi4spn   a0, sp, 672
                  and          a2, s6, t6
                  bgeu         t6, a1, 1742f
                  andi         s7, a5, -556
1728:             slli         s6, t2, 21
                  csrrw        a1, 0x340, t2
                  sraiw        ra, ra, 26
                  sllw         ra, s5, t5
                  c.lui        t2, 24
                  c.xor        a2, a2
                  lui          s6, 822876
                  csrrc        t3, 0x340, tp
                  c.srai       s0, 2
                  addw         s0, t4, t0
1738:             sltiu        sp, t5, -1786
                  add          s3, gp, a4
                  srai         s7, s2, 33
                  bgeu         sp, s9, 1758f
1742:             bltu         s10, a7, 1749f
1743:             sltu         a5, s9, a0
                  c.slli       t5, 16
                  fence
                  slli         s10, a0, 4
                  srl          s9, a3, a7
                  c.xor        a5, s0
1749:             lui          a4, 867271
                  divu         t0, s0, s9
                  rem          s6, s9, a0
                  c.add        a5, t4
                  blt          a0, a5, 1760f
                  c.or         s1, s0
                  c.lui        a5, 23
                  srl          s5, s7, sp
                  mulh         s4, s1, s3
1758:             c.ebreak;c.nop;
                  addw         s6, s11, a3
1760:             mul          ra, t6, t2
                  c.andi       s1, 30
                  and          t2, s5, t1
                  c.ebreak;c.nop;
                  c.subw       a4, s0
                  c.addi       s4, -1
                  c.slli       s1, 24
                  c.addw       s1, a4
                  csrrwi       t3, 0x340, 20
                  c.lui        t2, 25
                  bge          a1, sp, 1779f
                  c.bnez       a2, 1781f
                  sltu         s6, t2, a4
                  bne          s6, s7, 1779f
                  c.beqz       a2, 1794f
                  c.or         a5, s0
                  c.xor        a1, s0
                  add          t1, s7, t5
                  lui          s5, 383699
1779:             .4byte 0x00100073 # ebreak
                  xor          ra, a1, s10
1781:             nop
                  mulhu        s10, t3, s3
                  slti         s9, s4, 1838
                  csrrwi       s4, 0x340, 21
                  c.xor        a3, a5
                  csrrw        t4, 0x340, tp
                  xori         s7, s2, 43
                  sllw         t5, a3, s3
                  srli         s1, s4, 40
                  c.subw       a2, a1
                  nop
                  addw         sp, a7, a5
                  subw         a4, s10, gp
1794:             lui          s6, 644400
                  slti         t4, t0, -1444
                  srliw        a6, zero, 4
                  xori         zero, t2, -1894
                  mul          s5, s7, t1
                  auipc        a1, 406211
                  xori         s7, s2, -1108
                  mulw         s2, t1, a3
                  andi         t3, s0, -1995
                  c.and        s1, s1
                  bltu         t3, s10, 1812f
                  c.srai       a5, 3
                  csrrw        t4, 0x340, t6
                  mul          a0, a5, t4
                  bge          t3, s11, 1827f
                  mulhu        s2, s4, t3
                  andi         a5, tp, 1459
                  c.bnez       a5, 1812f
1812:             c.li         a5, 0
                  remw         t1, tp, s1
                  sra          a0, t3, zero
                  add          a3, s1, s5
                  fence
                  add          s1, t5, s2
                  sraiw        a6, gp, 24
                  c.add        a3, t3
                  sub          zero, a4, a0
                  srliw        s3, t1, 20
                  remuw        s6, s7, s6
                  and          s7, t0, a1
                  bge          s3, a5, 1833f
                  subw         t1, ra, a3
                  c.and        a5, s0
1827:             sub          a2, ra, zero
                  xor          s6, t4, a6
                  mulw         t2, t0, a5
                  c.or         s0, s1
                  sllw         sp, sp, s8
                  slt          sp, zero, t0
1833:             sraw         s8, s10, a3
                  bne          a3, s2, 1849f
                  c.or         a1, a1
                  slli         t4, t1, 31
                  srliw        gp, s9, 25
                  c.li         s6, -1
                  blt          a0, t2, 1843f
                  c.mv         t4, t4
                  sub          s4, s5, sp
                  fence.i
1843:             c.or         a3, s1
                  c.li         t5, -1
                  rem          a4, sp, s10
                  mulw         s0, t2, a0
                  c.addiw      a1, -1
                  bne          s7, t1, 1865f
1849:             srlw         s4, s1, t5
                  bge          tp, s2, 1869f
                  c.lui        a3, 3
                  bltu         a5, a1, 1853f
1853:             sltiu        a3, s8, -1074
                  srai         t4, s11, 62
                  c.srai       a3, 4
                  .4byte 0x00100073 # ebreak
                  or           sp, a6, zero
                  c.beqz       a4, 1864f
                  c.xor        a5, a0
                  addi         s9, t4, 313
                  div          t2, s2, t4
                  addiw        t3, t3, 849
                  remuw        s6, t2, t2
1864:             sltiu        sp, t4, 70
1865:             slti         s10, s10, 1698
                  mulh         s10, t0, t1
                  remw         t2, t2, a7
                  c.addw       s0, a3
1869:             c.bnez       a4, 1883f
                  c.addw       a2, a0
                  c.subw       a3, a4
                  mulhu        a3, s3, t0
                  sltu         t4, s8, a7
                  mulhu        s4, t0, t4
                  mulhsu       t1, tp, s2
                  slliw        s1, a2, 0
                  ori          s10, s3, -1246
                  auipc        s9, 259780
                  mulhsu       zero, gp, a5
                  mulhsu       a3, t3, s5
                  c.and        a2, a0
                  c.nop
1883:             c.andi       s0, -1
                  sltiu        t4, ra, -434
                  remuw        zero, s0, s4
                  sra          s5, t5, s5
                  srlw         s0, a1, t0
                  srlw         t4, s10, s1
                  mulw         s10, gp, s0
                  ori          a0, t2, -1322
                  blt          s1, t0, 1899f
                  c.addw       s1, a5
                  c.bnez       a3, 1909f
                  divw         s9, zero, zero
                  srlw         a6, zero, a1
                  or           t0, s1, gp
                  c.and        a3, a1
                  csrrw        s7, 0x340, t6
1899:             c.subw       a5, a1
                  addi         a2, t2, 1305
                  c.lui        a7, 7
                  bgeu         gp, t0, 1920f
                  c.mv         s5, s3
                  remw         s0, t1, zero
                  c.li         a1, 21
                  c.addi16sp   sp, 224
                  bne          s8, s7, 1922f
                  beq          t0, s10, 1914f
1909:             csrrci       s9, 0x340, 0
                  andi         s4, tp, -1380
                  slliw        t3, a2, 4
                  c.subw       a3, a1
                  c.li         s10, 0
1914:             subw         zero, a1, s7
                  mulh         a2, t2, t3
                  c.sub        a3, a4
                  csrrci       a6, 0x340, 0
                  srlw         gp, t2, a2
                  csrrw        t3, 0x340, gp
1920:             c.addi4spn   a3, sp, 528
                  rem          gp, a6, ra
1922:             lui          s7, 344189
                  mulhsu       t5, t5, t5
                  csrrwi       s2, 0x340, 9
                  c.addi       a7, 3
                  c.addi       s0, 12
                  add          s7, t6, a1
                  csrrs        a0, 0x340, s5
                  mulhu        a4, s3, a3
                  fence
                  slti         a7, t2, 1425
                  bltu         s8, ra, 1952f
                  mul          a3, t1, s8
                  rem          s1, t5, t0
                  mul          a0, a1, t0
                  bne          a7, s6, 1939f
                  c.or         s0, a0
                  slli         s4, s8, 36
1939:             bne          s6, t0, 1958f
                  mulhu        t4, s7, t3
                  blt          a0, s6, 1951f
                  sllw         gp, s11, a7
                  c.ebreak;c.nop;
                  c.add        s6, t0
                  xor          s9, t0, a2
                  blt          t0, t2, 1965f
                  c.mv         a4, s8
                  bgeu         s6, s5, 1950f
                  and          a5, t3, s10
1950:             srai         s1, t5, 51
1951:             sraw         a2, ra, s9
1952:             fence.i
                  c.or         a2, a1
                  srli         s1, t2, 2
                  c.and        a3, a0
                  csrrci       s0, 0x340, 0
                  mulw         t1, s6, gp
1958:             csrrci       ra, 0x340, 3
                  divu         s6, s2, sp
                  div          zero, zero, a3
                  c.srai       a0, 28
                  bgeu         s1, t3, 1969f
                  c.ebreak;c.nop;
                  mul          s4, s8, s1
1965:             addw         a4, s8, s7
                  c.add        s3, s8
                  mulh         a1, t1, a5
                  fence.i
1969:             c.or         s0, a3
                  sltu         s8, s3, sp
                  remu         t5, s10, s4
                  csrrsi       s2, 0x340, 0
                  srlw         t3, zero, s11
                  div          t2, t6, a2
                  beq          t2, a1, 1992f
                  c.mv         t0, t3
                  c.xor        a1, a4
                  c.addiw      sp, -1
                  c.or         a5, a1
                  c.addi       s6, -1
                  csrrs        s1, 0x340, t4
                  div          t3, a5, s11
                  mul          a5, s5, a0
                  c.add        a6, a3
                  addw         t2, t3, s10
                  c.ebreak;c.nop;
                  fence
                  sra          s8, t3, tp
                  divu         a5, a7, a0
                  bltu         gp, s5, 2009f
                  c.li         s2, 6
1992:             mul          t5, s3, a4
                  mulhu        s8, a6, t5
                  mulhsu       sp, t3, tp
                  c.bnez       s0, 2002f
                  c.addi4spn   a2, sp, 16
                  c.addi4spn   s0, sp, 64
                  srli         s4, sp, 27
                  slt          ra, a2, s10
                  csrrwi       a4, 0x340, 26
                  beq          t3, tp, 2005f
2002:             sltiu        t3, t3, -746
                  slliw        s0, a0, 12
                  mulhu        s5, s4, t2
2005:             c.beqz       s0, 2011f
                  andi         a3, a1, -1004
                  bltu         s11, t2, 2023f
                  divw         s3, a6, a3
2009:             c.addi4spn   s1, sp, 208
                  rem          s4, a5, s7
2011:             sllw         a2, a4, a6
                  .4byte 0x00100073 # ebreak
                  rem          t0, a3, a7
                  csrrsi       t5, 0x340, 20
                  nop
                  c.srli       s0, 9
                  bge          zero, s6, 2025f
                  mulhsu       s9, s5, gp
                  blt          a6, gp, 2028f
                  fence
                  or           s0, a5, s4
                  beq          s1, a5, 2025f
2023:             csrrc        s9, 0x340, s2
                  bge          t6, t2, 2034f
2025:             csrrsi       s7, 0x340, 0
                  csrrci       t5, 0x340, 0
                  mulh         a7, a6, t3
2028:             mulhsu       sp, s0, a3
                  csrrsi       s3, 0x340, 0
                  add          a0, a1, a6
                  divw         a7, s5, s6
                  sltu         s5, t4, a2
                  bgeu         a3, s5, 2050f
2034:             c.or         s0, s1
                  divuw        s1, a0, a4
                  blt          t3, t2, 2037f
2037:             c.and        a1, a2
                  xor          a7, t3, tp
                  c.addi4spn   s0, sp, 432
                  sra          s10, s0, sp
                  divw         t3, s10, s7
                  c.addiw      a7, -1
                  slli         t5, a2, 24
                  sub          a2, a3, t1
                  mulw         a4, t0, a2
                  sub          s6, s0, a4
                  srliw        t2, t5, 29
                  and          s1, s10, s9
                  srli         t2, s7, 11
2050:             csrrw        t0, 0x340, t0
                  c.bnez       s0, 2070f
                  remu         a6, t5, t4
                  srl          t4, t1, s5
                  slli         gp, s5, 46
                  remw         a7, a3, t3
                  addiw        t3, t1, 678
                  remuw        zero, s6, a7
                  c.addi16sp   sp, -16
                  fence.i
                  blt          a0, a1, 2066f
                  srliw        gp, gp, 1
                  bltu         t2, s10, 2064f
                  csrrsi       t4, 0x340, 0
2064:             slt          a2, sp, t3
                  srli         t0, t4, 58
2066:             c.andi       a3, -1
                  mulh         a3, t2, t6
                  add          t1, s11, s11
                  mulw         a7, s3, s1
2070:             bgeu         s3, s5, 2090f
                  sraw         s2, t6, a1
                  srliw        a4, s6, 25
                  c.addw       a5, s0
                  andi         t0, zero, -614
                  mulw         s6, s10, sp
                  sllw         s1, s11, t3
                  sub          s4, a3, s8
                  sra          t1, s8, t3
                  slliw        t2, a7, 24
                  div          a1, s4, zero
                  c.xor        a1, a2
                  mulh         a2, s0, t3
                  sll          t2, t3, t0
                  remu         ra, a4, a7
                  slli         s4, s7, 23
                  c.nop
                  add          s9, s0, s11
                  slti         t3, a0, 376
                  addiw        s1, zero, -210
2090:             xori         a3, sp, -871
                  csrrsi       a7, 0x340, 27
                  sltiu        zero, sp, -63
                  csrrsi       a3, 0x340, 25
                  mulw         t3, a5, tp
                  remu         s0, t6, a3
                  slliw        s6, ra, 16
                  mulw         s7, s0, t3
                  c.li         t5, 27
                  c.addw       a2, a4
                  div          zero, t2, s5
                  remu         s0, a6, zero
                  sub          a4, a1, s7
                  c.addiw      gp, 21
                  csrrc        s8, 0x340, t1
                  c.bnez       a2, 2115f
                  srlw         a7, t1, t3
                  c.addiw      s1, 3
                  c.addw       a1, a0
                  sltiu        s6, a2, 74
                  remw         s2, s1, zero
                  c.and        s1, a5
                  c.addiw      a3, -1
                  c.addi4spn   a3, sp, 48
                  and          gp, t5, t2
2115:             c.andi       a5, -1
                  c.addi4spn   a1, sp, 912
                  blt          a2, ra, 2135f
                  c.slli       s5, 15
                  slliw        s8, s0, 2
                  addi         s5, a6, 1382
                  addiw        t0, a1, -257
                  ori          s6, t0, -850
                  div          s2, gp, s1
                  c.sub        a0, a3
                  addi         a0, a1, -229
                  csrrci       a4, 0x340, 0
                  mulh         s6, s5, a0
                  c.or         a5, a5
                  csrrwi       sp, 0x340, 7
                  mulw         a2, t3, zero
                  c.addiw      t1, -1
                  auipc        s3, 538498
                  sltiu        s6, t4, -1859
                  c.addi16sp   sp, 336
2135:             sll          a5, a0, a4
                  mul          t4, ra, a2
                  c.add        a6, s6
                  sra          a5, t5, t4
                  c.li         a1, 27
                  lui          a0, 821691
                  slli         a7, s8, 24
                  sltu         a5, t6, s4
                  sraw         s6, t3, s0
                  divw         a1, s5, s10
                  sraw         t2, a5, s10
                  sraw         gp, s11, a0
                  .4byte 0x00100073 # ebreak
                  srl          t5, ra, t1
                  c.bnez       a0, 2158f
                  sraiw        s2, a4, 2
                  c.nop
                  c.beqz       a2, 2158f
                  subw         gp, s4, t1
                  addi         s5, zero, -7 #init loop 1 counter
                  mulhsu       s10, a3, zero
                  c.add        a2, s11
                  srl          a7, s3, sp
                  divu         a7, tp, t0
                  sll          s7, s0, t5
                  addi         a4, zero, -9 #init loop 1 limit
                  remw         t0, s8, s5
sub_4_34_1_t:     lui          a2, 218392
                  divu         gp, t0, tp
                  srl          t3, a7, s10
                  addw         a7, tp, s11
                  addi         s5, s5, -5 #update loop 1 counter
                  xori         a5, a2, 857
                  addi         t4, zero, -4 #init loop 0 counter
                  slt          s1, a5, s0
                  addi         sp, zero, 15 #init loop 0 limit
sub_4_34_0_t:     mulh         t3, s10, zero
                  addi         t4, t4, 1 #update loop 0 counter
                  sraw         t3, t4, t4
                  blt          t4, sp, sub_4_34_0_t #branch for loop 0
                  bge          s5, a4, sub_4_34_1_t #branch for loop 1
                  andi         t5, a7, 587
                  .4byte 0x00100073 # ebreak
                  rem          t5, s11, s6
                  nop
                  c.mv         s2, s7
2158:             div          gp, sp, t0
                  sub          s1, a4, t3
                  subw         t0, s5, a2
                  div          s5, s5, s3
                  c.mv         a2, a0
                  sllw         zero, s2, gp
                  auipc        s10, 842227
                  slti         s4, s11, -1251
                  c.andi       a5, -1
                  mulhsu       t3, a0, a3
                  mulw         a4, t6, sp
                  c.slli       t0, 18
                  addw         gp, s6, s4
                  beq          s6, a0, 2172f
2172:             mulh         s10, t3, a6
                  c.lui        s2, 27
                  slli         s0, s0, 52
                  c.srli       a5, 13
                  srliw        a6, s8, 25
                  csrrwi       sp, 0x340, 26
                  c.add        ra, s0
                  c.xor        s0, a5
                  lui          a4, 345287
                  bltu         s0, s9, 2196f
                  sllw         ra, s6, s7
                  csrrw        sp, 0x340, zero
                  mulh         s5, a7, s0
                  xor          a3, a4, s4
                  slt          t5, t1, t2
                  slli         sp, s0, 58
                  mulw         s4, s11, a4
                  ori          a0, s3, -1390
                  or           s5, zero, t2
                  c.li         t2, -1
                  divuw        s10, s6, t5
                  c.addw       a2, s0
                  srlw         gp, s4, t2
                  c.xor        a0, a2
2196:             c.srli       s0, 18
                  srai         s5, s7, 56
                  sltiu        zero, t0, 1352
                  or           s10, s8, s4
                  srl          s0, s8, s10
                  c.addi4spn   a1, sp, 480
                  ld           gp, 8(t6)
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  sltu         s5, s5, a3
                  addi         t6, t6, 80
                  srl          s0, s10, a0
3815:             addi x8, x3, 0
3815:             c.jalr x8
sub_1:            addi         t6, t6, -104
                  c.srai       a5, 1
                  divw         t4, s10, zero
                  sd           gp, 8(t6)
                  slli         t1, s11, 2
                  csrrci       s6, 0x340, 0
                  mulhsu       a4, a4, a5
                  la           s7, sub_2
                  sll          a6, s6, a3
                  remw         a0, a6, zero
                  c.andi       a3, 17
                  sra          t0, zero, a0
                  addi         s7, s7, 297
                  c.add        s9, t3
                  divuw        t5, s0, s9
                  sltiu        s5, s8, -482
                  slti         s0, a7, -1648
sub_1_j3:         jalr         gp, s7, -296 #jump sub_1 -> sub_2
                  and          a2, a0, t1
                  remu         a1, s10, t5
                  bltu         a7, s8, 20f
                  slt          s6, s4, a4
                  bne          t2, a5, 20f
                  andi         s9, s8, -1238
                  c.srai       a4, 19
                  c.xor        a2, a2
                  srliw        s8, s5, 13
                  srliw        a2, s4, 15
                  c.subw       a4, a1
                  slliw        s3, s11, 1
                  srliw        t0, sp, 25
                  sub          a3, sp, a0
                  c.andi       a4, -1
                  remw         ra, s11, gp
                  lui          ra, 514230
                  fence
                  c.srai       s1, 18
                  srai         s10, sp, 52
20:               srliw        s4, s9, 30
                  sub          s5, zero, t1
                  sllw         s5, t5, a0
                  bltu         a6, t1, 27f
                  c.srli       s1, 25
                  sra          s4, a3, t5
                  c.xor        a5, a0
27:               fence
                  sra          s0, t0, s4
                  divu         zero, gp, s1
                  bge          a2, t6, 32f
                  sll          s1, tp, s10
32:               c.xor        a1, a2
                  auipc        s5, 775853
                  c.bnez       a4, 52f
                  divw         sp, t3, a3
                  csrrwi       s3, 0x340, 20
                  divu         s3, ra, s7
                  slli         t1, t6, 18
                  c.subw       a4, s1
                  c.subw       a5, a3
                  c.nop
                  mulh         sp, t1, t6
                  c.li         gp, 27
                  c.add        s2, t2
                  c.slli       s7, 22
                  mul          a5, s10, s9
                  ori          s4, a7, 567
                  sra          t1, s6, s0
                  remuw        t3, s6, a7
                  c.addiw      a6, 8
                  c.addw       s0, a1
52:               slliw        s5, sp, 12
                  c.andi       a4, 27
                  remw         ra, s3, t4
                  divuw        a2, t0, s6
                  c.ebreak;c.nop;
                  rem          s6, s3, s0
                  c.srai       a1, 5
                  slti         a6, a7, -727
                  beq          a1, t4, 72f
                  csrrsi       a0, 0x340, 0
                  c.addiw      a7, -1
                  c.xor        a4, a2
                  mulh         s0, a7, s9
                  addw         s5, ra, t5
                  add          t5, tp, s7
                  csrrsi       a0, 0x340, 0
                  slt          a4, zero, s1
                  c.xor        a5, a0
                  div          a7, s11, a1
                  c.or         a3, a1
72:               remu         t4, s2, t6
                  blt          a0, s0, 86f
                  slliw        s0, s1, 26
                  c.mv         t0, gp
                  and          zero, a0, sp
                  xori         s5, s10, 1514
                  srl          a6, t3, t0
                  sraiw        t1, a3, 29
                  sll          a0, sp, s11
                  c.srai       a2, 30
                  srai         s7, t4, 13
                  csrrci       s1, 0x340, 0
                  c.ebreak;c.nop;
                  nop
86:               mulw         s2, s1, s7
                  ori          t0, s10, 1949
                  divuw        s6, a6, a2
                  c.addiw      a1, 6
                  remw         a7, a7, gp
                  nop
                  sltiu        a1, a3, 1953
                  bgeu         t3, tp, 99f
                  fence.i
                  sltiu        s1, a2, -1918
                  rem          s9, t6, a4
                  srlw         s2, t1, a2
                  divuw        t5, a7, s10
99:               c.mv         a5, t3
                  remu         t3, gp, t3
                  slt          t3, s1, s7
                  srliw        a2, s3, 6
                  sraw         s8, a1, a3
                  bltu         a6, s1, 118f
                  srlw         s5, sp, tp
                  remw         t1, a6, a7
                  sllw         s5, zero, s0
                  c.nop
                  c.addiw      s3, 7
                  c.and        a0, a0
                  divw         ra, s6, ra
                  sraiw        a6, s7, 14
                  sltiu        s3, a5, -1582
                  mul          t0, s2, t6
                  c.nop
                  csrrci       s4, 0x340, 0
                  xor          s5, s9, a2
118:              xor          t3, t4, t5
                  sltu         s1, a7, a6
                  srl          a2, t6, a4
                  mulhu        s8, a3, t6
                  addi         s1, t3, 1932
                  mulhsu       ra, gp, a5
                  divu         s2, a6, s2
                  slli         s4, t0, 19
                  divw         a4, s6, s3
                  nop
                  nop
                  sltu         a0, ra, s4
                  ld           gp, 8(t6)
                  addi         t6, t6, 104
                  remu         a4, s7, s10
                  c.andi       s1, 30
                  c.ebreak;c.nop;
                  div          s2, s0, s10
                  mulhsu       s1, a5, t4
                  csrrs        t5, 0x340, s1
156:              addi x10, x3, 0
156:              c.jalr x10
sub_5:            srliw        ra, s4, 24
                  bne          s8, gp, sub_5_stack_p
sub_5_stack_p:    addi         t6, t6, -80
                  addi         t4, t1, -1427
                  sd           gp, 8(t6)
                  c.lui        s3, 6
                  mulhu        s9, t3, s1
                  sltu         s9, a7, s1
                  c.slli       t3, 6
                  auipc        t0, 259719
                  xor          a7, a1, ra
                  bge          a2, ra, 6f
6:                c.mv         t2, s5
                  divuw        s0, s6, s3
                  mulhsu       t4, sp, a5
                  auipc        s8, 593169
                  mulhu        ra, s3, a4
                  slti         s2, a7, 1290
                  mulhsu       t3, s5, t2
                  ld           gp, 8(t6)
                  or           a3, s3, t3
                  mul          s2, s9, s8
                  csrrsi       a2, 0x340, 0
                  srli         t1, t3, 45
                  addi         t6, t6, 80
                  mul          a6, a5, a3
                  andi         s1, t4, 2002
27:               addi x18, x3, 1
27:               c.jalr x18
sub_2:            divw         s10, a2, t1
                  csrrwi       a1, 0x340, 9
                  addi         t6, t6, -56
                  c.addiw      a3, 2
                  c.or         a1, a0
                  addi         s8, t2, 1676
                  sd           gp, 8(t6)
                  add          a3, s9, t2
                  c.addiw      t3, 31
                  or           t3, s10, s9
                  srlw         s1, t1, s10
                  sllw         zero, t5, t3
                  srli         s7, a2, 42
                  bltu         a5, s7, sub_2_j4 #branch to jump instr
                  and          t2, gp, s11
                  sll          s0, t4, s2
                  auipc        sp, 211991
sub_2_j4:         jal          gp, sub_3 #jump sub_2 -> sub_3
                  c.or         a4, a5
                  srlw         s6, s2, a6
                  csrrci       a5, 0x340, 23
                  c.li         t1, -1
                  addw         s9, s3, gp
                  sub          t2, zero, sp
                  la           s5, sub_3
                  addi         s5, s5, -800
                  csrrwi       a1, 0x340, 31
                  sraiw        a6, a5, 1
                  mulhsu       s6, s10, s2
                  csrrc        t1, 0x340, ra
sub_2_j5:         jalr         gp, s5, 801 #jump sub_2 -> sub_3
                  c.li         t2, -1
                  csrrsi       gp, 0x340, 0
                  sltiu        s0, a6, 679
                  bgeu         s8, s6, 4f
4:                div          a3, a2, t1
                  c.addw       a1, s0
                  c.slli       a3, 11
                  subw         t0, a3, t3
                  c.addw       a0, a1
                  c.subw       a4, a4
                  slli         a4, sp, 27
                  c.srai       s0, 9
                  c.srli       a4, 13
                  c.slli       s8, 24
                  c.or         s0, a0
                  c.slli       a7, 13
                  sra          s7, gp, t2
                  c.addw       a2, s0
                  c.lui        a2, 30
                  csrrw        t5, 0x340, s11
                  c.addw       a2, a4
                  c.srai       s0, 1
                  csrrwi       t0, 0x340, 12
                  c.bnez       s1, 32f
                  mulhsu       s8, a2, s7
                  slti         t5, tp, 2037
                  addiw        s7, a6, 1788
                  mulw         gp, t6, tp
                  c.srli       a2, 26
                  srliw        a1, zero, 6
                  c.beqz       a3, 43f
                  divu         t2, s4, sp
32:               div          ra, s4, s10
                  subw         s3, a1, s1
                  mulhu        t1, t3, s3
                  mulh         gp, s11, t0
                  add          sp, a4, a7
                  csrrs        a4, 0x340, sp
                  addi         s6, s11, 459
                  srl          s2, gp, a0
                  sraw         a5, gp, gp
                  csrrsi       a0, 0x340, 12
                  slli         t1, tp, 46
43:               c.addw       a1, s1
                  xori         s5, tp, 1463
                  remu         s8, tp, t4
                  c.sub        a4, s0
                  c.or         a4, a0
                  addiw        a3, s0, -1123
                  csrrc        a1, 0x340, s6
                  c.addi       ra, 18
                  remw         s9, t5, s10
                  mulh         t2, t3, s6
                  divuw        a6, t6, s7
                  c.ebreak;c.nop;
                  blt          s2, s9, 71f
                  slt          s7, t5, t5
                  nop
                  bgeu         t0, s3, 65f
                  srli         t4, tp, 61
                  sub          s9, t0, t2
                  and          s4, sp, a0
                  fence.i
                  mul          zero, t2, sp
                  csrrwi       s1, 0x340, 21
65:               ori          s3, s4, -14
                  addw         s9, s1, s4
                  slti         s10, a6, 370
                  c.addi16sp   sp, -16
                  fence.i
                  bne          a5, t6, 86f
71:               csrrc        t1, 0x340, s11
                  srli         s6, a4, 31
                  c.nop
                  sltiu        t1, sp, 506
                  srliw        ra, s4, 27
                  c.sub        a3, a0
                  slti         t4, a3, 1843
                  bgeu         s8, s7, 93f
                  and          s8, t1, a4
                  divuw        t5, s6, s0
                  csrrs        a7, 0x340, s10
                  c.subw       s0, a3
                  c.lui        t4, 23
                  mulw         a0, a0, zero
                  c.nop
86:               srai         s9, s2, 60
                  c.addi       s10, -1
                  srliw        s10, gp, 21
                  sub          t0, a4, t3
                  divw         s7, s1, a4
                  c.andi       a3, 2
                  .4byte 0x00100073 # ebreak
93:               slt          ra, t1, ra
                  bltu         s0, s11, 108f
                  bgeu         s11, gp, 100f
                  c.srli       a5, 31
                  c.xor        s1, a3
                  sraw         t1, s3, s3
                  div          t3, s2, s0
100:              c.and        s0, a5
                  srai         t5, a5, 35
                  csrrwi       s5, 0x340, 24
                  csrrci       s2, 0x340, 0
                  blt          gp, sp, 106f
                  bne          s10, s0, 112f
106:              mulh         a5, a4, s11
                  slli         t4, a3, 53
108:              addw         s7, s3, s4
                  bgeu         a1, t2, 114f
                  divu         sp, a4, a6
                  c.addi4spn   a1, sp, 912
112:              c.addi       s8, 21
                  div          t3, gp, s3
114:              xori         gp, s10, -902
                  c.lui        t2, 19
                  blt          t4, ra, 131f
                  c.addi       s3, -1
                  srai         t5, a6, 46
                  andi         a2, a4, -1717
                  slti         t4, t0, -1356
                  c.li         s2, -1
                  xori         s6, s11, 24
                  bne          sp, t6, 134f
                  c.addi16sp   sp, -16
                  slt          s8, a6, t0
                  mulw         a7, s9, t6
                  beq          zero, a6, 138f
                  xori         zero, s1, 1672
                  mulhsu       t1, s8, s8
                  csrrci       s8, 0x340, 0
131:              c.addiw      gp, 14
                  ori          s10, t5, -1199
                  xori         s9, sp, 1255
134:              c.andi       s1, -1
                  srl          s7, a1, t0
                  bgeu         a3, tp, 153f
                  remuw        s8, s11, s6
138:              divuw        t5, s0, t3
                  c.add        s1, s3
                  subw         s3, zero, t2
                  c.and        s1, s0
                  ori          t3, tp, 1527
                  slti         s7, s6, 258
                  c.addw       a3, a0
                  srai         s4, sp, 31
                  rem          zero, t6, t2
                  srli         t5, t3, 14
                  and          a3, s9, s7
                  slli         a0, gp, 10
                  mul          t3, t5, t1
                  c.addi4spn   s0, sp, 976
                  c.or         a4, a1
153:              sltu         sp, a3, s6
                  sub          s3, a4, a1
                  andi         t0, t5, 420
                  c.addi4spn   s0, sp, 640
                  slt          ra, t5, s5
                  mulhsu       a4, s0, s9
                  sltu         a0, s11, t4
                  bltu         s5, zero, 168f
                  or           a7, s5, a5
                  sll          a1, a5, t4
                  divw         s10, s11, a5
                  c.nop
                  ori          s6, s3, -1183
                  c.bnez       a1, 170f
                  xori         t5, a6, 1254
168:              bge          s0, a3, 188f
                  subw         zero, tp, t6
170:              csrrsi       s3, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  csrrci       s9, 0x340, 0
                  fence
                  remw         gp, s6, s5
                  c.addiw      a2, 24
                  mulh         t5, zero, s9
                  sraw         t5, s0, a7
                  .4byte 0x00100073 # ebreak
                  addw         t5, gp, s3
                  c.bnez       s1, 189f
                  srliw        s1, sp, 31
                  sltiu        a0, s4, -1540
                  c.or         s1, s1
                  c.sub        s1, a4
                  mul          a1, t3, s1
                  csrrsi       t5, 0x340, 22
                  sraw         t2, s10, tp
188:              c.nop
189:              divuw        s0, gp, s4
                  csrrw        a5, 0x340, s1
                  c.ebreak;c.nop;
                  c.srai       a0, 20
                  ld           gp, 8(t6)
                  c.andi       a5, 11
                  addi         t6, t6, 56
                  csrrsi       s7, 0x340, 29
                  sraw         a7, s11, t6
                  c.srli       a1, 21
                  sraiw        t3, a0, 11
                  addiw        s3, t3, 288
232:              addi x18, x3, 0
232:              jalr x18, x18, 0
sub_3:            bltu         tp, sp, sub_3_stack_p
                  c.addi       a2, 23
                  csrrci       s9, 0x340, 0
                  addw         a1, s3, t4
                  srli         a7, gp, 18
sub_3_stack_p:    addi         t6, t6, -128
                  sd           gp, 8(t6)
                  slti         a2, s5, -50
                  .4byte 0x00100073 # ebreak
                  slt          t4, a4, s8
                  mulhu        s1, a3, s8
                  c.lui        s0, 22
                  c.subw       a2, s0
                  mulhu        sp, s6, t3
                  srlw         a3, ra, t1
                  slt          a4, gp, a2
                  srliw        s9, a7, 15
                  andi         t2, s2, 1914
                  addiw        t2, s8, 1774
                  lui          a0, 221056
                  c.srli       s0, 7
                  sraiw        s2, s0, 10
sub_3_j7:         jal          gp, sub_4 #jump sub_3 -> sub_4
                  la           s7, region_1+738 #start riscv_load_store_hazard_instr_stream_1
                  lbu          a5, -1(s7)
                  addiw        gp, a7, 1871
                  lb           t2, 1(s7)
                  xori         zero, s11, 1570
                  sb           a5, -11(s7)
                  ld           a2, 6(s7)
                  sw           t1, 6(s7)
                  lhu          s9, 6(s7)
                  lw           t2, 6(s7)
                  fence
                  lbu          a4, -11(s7)
                  divu         sp, s1, a2
                  sb           s9, 14(s7)
                  ld           s5, 14(s7)
                  lw           s3, -6(s7)
                  sb           s8, 13(s7)
                  csrrsi       a6, 0x340, 3
                  c.nop
                  sb           s11, 0(s7)
                  lb           gp, 0(s7)
                  ld           t1, -10(s7)
                  lb           zero, -10(s7)
                  sd           gp, -10(s7) #end riscv_load_store_hazard_instr_stream_1
                  la           t0, region_0+1557 #start riscv_load_store_rand_instr_stream_0
                  sh           gp, -1065(t0)
                  fence
                  mulhu        a3, s2, zero
                  c.li         s5, -1
                  sb           s10, -944(t0)
                  sltiu        a7, t4, -622
                  lb           s10, -838(t0)
                  lbu          a0, -760(t0)
                  lbu          s5, 290(t0)
                  csrrc        a0, 0x340, a2
                  lb           t2, -1471(t0)
                  sraiw        gp, s6, 19
                  lb           s5, -594(t0)
                  lui          s1, 258117
                  rem          s7, a4, tp
                  sh           t5, -933(t0)
                  andi         s8, t2, -894
                  lb           s9, -1390(t0)
                  srai         a7, s10, 50
                  sb           a2, -1423(t0)
                  mulhu        a5, s5, s3
                  ld           t3, -341(t0)
                  addw         s9, s4, a6
                  lb           s4, -239(t0)
                  sltu         a2, s5, s2
                  lb           s4, -867(t0)
                  lhu          s0, -1279(t0)
                  c.srli       a0, 11
                  divuw        t3, t0, tp
                  sh           ra, -1519(t0)
                  c.sub        a1, a0
                  csrrwi       s7, 0x340, 5
                  rem          s0, t0, s10
                  divu         s9, s11, sp
                  lbu          a1, -854(t0)
                  divu         s2, s3, a1
                  lhu          s7, -321(t0)
                  sh           t5, -735(t0)
                  mulh         t4, t6, s10
                  .4byte 0x00100073 # ebreak
                  sub          t5, sp, s5
                  lb           t4, -878(t0)
                  sd           s9, -821(t0)
                  lhu          t3, -627(t0) #end riscv_load_store_rand_instr_stream_0
                  la           t2, region_0+1046 #start riscv_load_store_rand_instr_stream_1
                  lh           a7, -12(t2)
                  lbu          s10, -7(t2)
                  c.srai       a0, 16
                  and          s3, a4, s9
                  andi         t0, s8, 1139
                  sb           s4, -11(t2)
                  sb           s3, 5(t2)
                  lb           t5, -11(t2)
                  c.andi       a1, -1
                  lbu          s6, 15(t2)
                  .4byte 0x00100073 # ebreak
                  lb           t3, -11(t2)
                  lb           s3, 15(t2)
                  lbu          a6, 3(t2)
                  sb           a1, 4(t2)
                  lbu          a6, 5(t2)
                  c.ebreak;c.nop;
                  sh           s6, 14(t2)
                  sraiw        a0, zero, 12
                  lh           s3, -16(t2)
                  sb           t3, -7(t2)
                  lbu          a1, -10(t2)
                  sh           s6, 16(t2)
                  lbu          a6, -1(t2)
                  sraiw        sp, t2, 0
                  sraw         zero, zero, zero
                  slt          sp, gp, s4
                  sb           a3, -5(t2)
                  c.subw       a3, s1
                  sb           s1, 11(t2)
                  rem          a6, s5, t1
                  sb           t2, 0(t2)
                  ori          s2, a0, 231
                  csrrs        sp, 0x340, s5
                  sltu         a3, zero, t0
                  sb           t3, -5(t2)
                  c.addi16sp   sp, -16
                  c.mv         s10, a7
                  srl          ra, t6, t4
                  lh           s6, -2(t2)
                  sb           s8, -5(t2)
                  slliw        zero, t3, 12
                  c.addiw      a0, -1
                  sb           t1, -15(t2)
                  c.addi4spn   a0, sp, 784
                  csrrw        a4, 0x340, t0
                  fence
                  sltu         t0, tp, s9
                  slt          t4, a2, t4
                  addw         a2, s9, s3
                  lb           s8, 16(t2) #end riscv_load_store_rand_instr_stream_1
                  addi         t2, zero, -8 #init loop 1 counter
                  remuw        t1, a7, a3
                  add          s0, s7, s7
                  addi         s10, zero, 16 #init loop 1 limit
                  sraiw        a6, t3, 18
                  c.and        a4, a5
sub_3_8_1_t:      c.addw       a4, a0
                  remw         s2, a3, t1
                  addi         t2, t2, 7 #update loop 1 counter
                  srai         s6, s3, 29
                  andi         s3, s10, -614
                  addi         s1, zero, 8 #init loop 0 counter
                  mulw         s4, t2, sp
                  csrrw        s3, 0x340, s9
                  addi         zero, zero, 0 #init loop 0 limit
                  add          s9, s5, s4
                  c.addi       s9, -1
                  mulhsu       a7, t2, t2
sub_3_8_0_t:      c.addi4spn   s0, sp, 448
                  addi         s1, s1, -8 #update loop 0 counter
                  c.sub        a1, s1
                  c.andi       a5, -1
                  c.bnez       s1, sub_3_8_0_t #branch for loop 0
                  fence.i
                  srlw         a4, t5, ra
                  addiw        gp, t0, 419
                  c.add        s2, s3
                  divuw        a3, s3, s9
                  and          s4, zero, t3
                  c.addw       a3, s1
                  rem          a6, a1, a0
                  sub          t5, sp, s10
                  blt          t2, s10, sub_3_8_1_t #branch for loop 1
                  slt          a3, a5, a7
sub_3_2:          jal          gp, 16f
0:                c.j          5f
1:                jal          ra, 4f
2:                jal          ra, 17f
3:                jal          sp, 21f
4:                jal          t1, 3b
5:                jal          t1, 26f
6:                c.j          8f
7:                jal          ra, 29f
8:                jal          t1, 22f
9:                jal          ra, 2b
10:               c.j          19f
11:               jal          ra, 23f
12:               jal          ra, 10b
13:               c.j          12b
14:               jal          ra, 27f
15:               c.j          24f
16:               c.j          11b
17:               c.j          20f
18:               c.j          14b
19:               c.j          30f
20:               jal          ra, 25f
21:               jal          t1, 7b
22:               jal          ra, 15b
23:               jal          t1, 28f
24:               c.j          1b
25:               jal          t1, 13b
26:               jal          t1, 9b
27:               c.j          6b
28:               jal          gp, 18b
29:               c.j          0b
30:               ori          a3, s7, -997
                  la           s8, region_1+738 #start load_store_instr_stream_0
                  sh           t5, 704(s8)
                  la           s10, region_0+216 #start load_store_instr_stream_1
                  lb           a3, 1285(s10)
                  sb           a7, 679(s8)
                  sb           ra, 1017(s10)
                  lbu          t4, 235(s8)
                  sb           t2, 1667(s10)
                  sb           a7, 802(s8)
                  sh           sp, 244(s10)
                  lb           gp, -517(s8)
                  lbu          a4, 203(s10) #end load_store_instr_stream_1
                  sb           ra, 963(s8) #end load_store_instr_stream_0
                  la           t1, region_1+200 #start load_store_instr_stream_1
                  la           s0, region_1+74 #start load_store_instr_stream_0
                  lhu          s10, -130(t1)
                  lh           a4, 116(t1)
                  lb           t0, -15(s0)
                  lbu          s8, 60(t1)
                  lh           s1, 4(s0)
                  lb           a0, 9(s0)
                  lb           s4, -121(t1)
                  lhu          t5, -8(s0)
                  sb           s8, 6(s0)
                  lh           a4, -8(s0)
                  lb           s8, -43(t1) #end load_store_instr_stream_1
                  lb           s7, -11(s0) #end load_store_instr_stream_0
                  la           a2, region_0+260 #start riscv_hazard_instr_stream_0
                  lwu          s3, 12(a2)
                  lw           a4, 8(a2)
                  sh           s3, -10(a2)
                  lbu          t1, 11(a2)
                  sb           s6, 6(a2)
                  sb           gp, 15(a2)
                  mulw         a5, a4, a5
                  lbu          a4, -6(a2)
                  lbu          a5, 16(a2)
                  sd           gp, -4(a2)
                  sll          s3, gp, gp
                  slti         t1, gp, 114
                  mulh         t1, a5, a5
                  c.li         a4, 30
                  lbu          s6, 7(a2)
                  slli         gp, t1, 26
                  lb           a4, -7(a2)
                  lhu          s3, -2(a2)
                  lbu          a5, -3(a2)
                  c.lui        a4, 4
                  c.sw         a4, 0(a2)
                  ld           t1, 12(a2)
                  sw           a4, 0(a2)
                  lb           s6, 9(a2)
                  sb           gp, 8(a2)
                  lb           t1, -1(a2)
                  lw           s3, 16(a2)
                  slti         a5, a5, -720
                  c.sub        a5, a4
                  lh           s6, -16(a2)
                  slli         t1, gp, 50
                  sb           a5, -1(a2)
                  sb           gp, -5(a2)
                  c.addiw      t1, -1
                  c.sw         a5, 4(a2) #end riscv_hazard_instr_stream_0
sub_3_3:          jal          gp, 12f
0:                c.j          6f
1:                jal          t1, 4f
2:                c.j          10f
3:                c.j          15f
4:                c.j          7f
5:                jal          sp, 17f
6:                jal          ra, 8f
7:                c.j          9f
8:                c.j          2b
9:                jal          ra, 3b
10:               jal          ra, 5b
11:               jal          ra, 1b
12:               c.j          13f
13:               jal          ra, 0b
14:               c.j          16f
15:               c.j          14b
16:               c.j          18f
17:               c.j          11b
18:               c.addw       a5, a3
                  la           s4, region_0+221 #start load_store_instr_stream_4
                  la           s9, region_0+1865 #start load_store_instr_stream_0
                  la           s0, region_0+1484 #start load_store_instr_stream_2
                  la           s1, region_0+1744 #start load_store_instr_stream_3
                  lb           a6, -4(s0)
                  lb           sp, -350(s1)
                  lh           t0, -39(s9)
                  la           gp, region_0+1189 #start load_store_instr_stream_1
                  sb           a0, 185(s1)
                  sh           zero, 49(s9)
                  sb           t1, 16(gp)
                  lb           s3, 16(s0)
                  lh           a3, -49(s9)
                  lbu          zero, -11(s0)
                  sb           s10, 13(s9)
                  sb           a5, 660(s4)
                  lb           s2, -11(s1)
                  sb           zero, 1726(s4)
                  sb           s10, 402(s4)
                  lb           s6, -1643(s1)
                  lb           zero, 11(gp)
                  sb           a1, 1704(s4)
                  sw           gp, 563(s4)
                  sw           a3, -8(s0)
                  lb           a6, 64(s9)
                  lh           a0, -878(s1)
                  lbu          a2, -1679(s1)
                  sh           a7, -14(s0)
                  lwu          t3, -5(gp)
                  sb           s1, -9(s0)
                  lw           a2, 51(s4)
                  lb           a3, -10(s9)
                  lbu          s3, 0(gp)
                  sh           gp, -302(s1)
                  lbu          t4, 1602(s4)
                  lh           a1, -1572(s1)
                  lb           t4, -56(s9)
                  lbu          sp, -8(gp)
                  lbu          t0, 935(s4) #end load_store_instr_stream_4
                  lb           a2, -1715(s1)
                  lb           a4, 14(gp)
                  lb           s7, -7(s9)
                  lb           s8, -28(s9)
                  lb           t0, 8(s0) #end load_store_instr_stream_2
                  lbu          s7, -1221(s1) #end load_store_instr_stream_3
                  lbu          t5, 14(gp) #end load_store_instr_stream_1
                  sb           s11, -41(s9) #end load_store_instr_stream_0
                  la           a2, region_1+434 #start riscv_load_store_hazard_instr_stream_0
                  csrrsi       s8, 0x340, 0
                  sb           t1, 567(a2)
                  lbu          zero, 567(a2)
                  sb           a5, 982(a2)
                  sh           a2, -258(a2)
                  mul          t1, a0, tp
                  sd           a7, -258(a2)
                  lh           t2, -258(a2)
                  lbu          s7, 773(a2)
                  lb           s10, 773(a2)
                  lbu          a5, 773(a2)
                  lb           a7, 1123(a2)
                  sh           s7, 978(a2)
                  c.slli       s10, 8
                  csrrci       a7, 0x340, 3
                  sw           gp, 978(a2)
                  lb           s6, -76(a2) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_1+1961 #start riscv_hazard_instr_stream_1
                  mulh         a0, s3, s9
                  c.add        s9, s3
                  lh           t0, -57(sp)
                  xori         a0, a1, 973
                  lb           s3, 34(sp)
                  c.nop
                  lbu          s3, -46(sp)
                  fence
                  c.ebreak;c.nop;
                  sb           s9, -60(sp)
                  lh           a0, -25(sp)
                  or           s9, s1, s9
                  lbu          s1, -16(sp)
                  sltu         a0, s1, s1
                  sb           s1, 29(sp)
                  lbu          a1, -32(sp)
                  c.subw       a0, s1
                  sltiu        t0, s1, -574
                  lw           t0, -61(sp)
                  sb           s3, -32(sp)
                  lbu          a0, -20(sp)
                  sb           a0, 33(sp)
                  sb           s1, -43(sp)
                  lhu          s3, -23(sp)
                  sb           a0, 21(sp)
                  c.slli       s9, 28
                  lb           t0, -49(sp)
                  lb           a0, -15(sp)
                  lbu          a1, -54(sp)
                  sb           t0, -32(sp)
                  sb           a1, -42(sp)
                  c.addiw      s9, -1
                  lbu          a1, 36(sp)
                  lhu          s1, -29(sp)
                  lb           a0, 18(sp)
                  sh           t0, -25(sp)
                  lh           s1, 35(sp)
                  andi         s3, s1, 390
                  mulh         s1, s1, s3
                  lb           s3, 22(sp)
                  xor          s3, s9, s9
                  lb           s9, 38(sp) #end riscv_hazard_instr_stream_1
                  la           a2, region_0+996 #start load_store_instr_stream_1
                  la           s2, region_1+1533 #start load_store_instr_stream_0
                  lb           a5, -9(a2)
                  sh           s8, 29(s2)
                  lw           a1, 12(a2)
                  sd           a7, 4(a2)
                  lwu          s4, -13(s2)
                  sh           s2, -17(s2)
                  lhu          a5, 49(s2)
                  lbu          t5, -6(s2)
                  sb           a3, -22(s2)
                  sb           s0, 14(s2)
                  lhu          s9, -2(a2)
                  sb           t0, 64(s2)
                  sw           ra, 16(a2) #end load_store_instr_stream_1
                  lb           s6, 54(s2)
                  sw           t0, 59(s2) #end load_store_instr_stream_0
                  or           s10, s2, a7
                  mulh         s9, t4, t0
                  mulw         s10, tp, s9
                  c.addi       t5, 13
                  c.slli       ra, 23
                  bltu         s5, a6, 9f
                  bne          s6, s2, 11f
                  fence.i
                  blt          t3, t5, 27f
9:                c.srli       a1, 28
                  c.xor        a2, a1
11:               mulh         zero, ra, t1
                  remw         a1, t4, s8
                  mulh         a3, gp, s10
                  srl          sp, t6, s9
                  blt          t5, a0, 31f
                  sraw         s5, a2, s1
                  c.sub        a4, a1
                  beq          a0, gp, 25f
                  sraw         zero, t1, t3
                  bltu         t3, s8, 36f
                  mulw         t2, s1, t3
                  addi         a3, a6, -1152
                  slliw        s6, s9, 13
                  c.nop
25:               srai         a2, a7, 38
                  sltiu        s7, s5, 1236
27:               srlw         a3, a3, t5
                  c.nop
                  c.li         s4, 16
                  bne          t5, zero, 40f
31:               slti         s1, sp, -910
                  slli         t5, s0, 9
                  srlw         t1, a1, t3
                  csrrsi       a5, 0x340, 6
                  srai         t2, s4, 63
36:               c.xor        a3, s1
                  mulh         t1, a6, a3
                  c.beqz       a1, 46f
                  sub          ra, sp, s5
40:               divu         t0, a3, zero
                  beq          s2, gp, 51f
                  mulhsu       s3, a1, s8
                  c.or         a5, a2
                  srlw         zero, a6, t3
                  sub          a2, a1, t2
46:               c.mv         a6, s7
                  c.xor        a0, a4
                  csrrs        a1, 0x340, a6
                  and          s6, a3, t0
                  srlw         a4, s5, gp
51:               sllw         s5, s11, t4
                  bltu         a0, t0, 59f
                  mulhsu       s5, s11, a4
                  csrrwi       a5, 0x340, 26
                  divu         a2, sp, a6
                  csrrsi       s8, 0x340, 31
                  sltiu        t5, s10, -1085
                  c.nop
59:               divuw        t2, t2, t2
                  fence
                  ori          gp, t2, 392
                  mul          t1, s3, s11
                  subw         t1, a1, s3
                  bge          s11, t2, 71f
                  addi         t0, a1, 1145
                  mulhu        a4, s2, a6
                  ori          t5, t5, 784
                  auipc        t2, 465751
                  sllw         a1, s2, s9
                  addiw        s1, a7, 1470
71:               c.andi       a3, -1
                  sraw         s7, t2, a1
                  csrrci       zero, 0x340, 0
                  nop
                  divu         a5, t2, a6
                  csrrsi       s10, 0x340, 15
                  sltu         s10, t3, a6
                  sltiu        t4, s6, 1967
                  remw         s3, a6, s10
                  c.addi4spn   a3, sp, 32
                  c.mv         s2, s2
                  csrrc        zero, 0x340, s9
                  slt          a5, t4, a7
                  srliw        t3, a7, 6
                  andi         s1, s1, -1153
                  divw         ra, s9, s1
                  sub          s8, s2, t3
                  csrrc        t4, 0x340, a2
                  ori          a6, zero, -1706
                  c.srli       s0, 7
                  sltu         zero, s10, a3
                  bgeu         sp, t1, 99f
                  bgeu         s2, s9, 112f
                  c.or         s1, a1
                  mul          t1, tp, a7
                  fence
                  xor          gp, s2, s0
                  c.li         a7, 23
99:               c.addiw      a1, 4
                  bge          s2, ra, 120f
                  sll          s9, s6, s10
                  bgeu         t2, s11, 120f
                  fence.i
                  fence.i
                  c.addiw      gp, -1
                  sltu         a4, s2, a3
                  c.srli       a3, 30
                  c.slli       s2, 13
                  bltu         zero, a2, 118f
                  c.sub        a5, a3
                  bge          t1, s5, 120f
112:              fence
                  csrrw        a7, 0x340, s4
                  lui          zero, 414685
                  sub          s2, a5, s3
                  sllw         a2, t3, zero
                  slti         t0, a2, -469
118:              xori         s10, t6, -1360
                  c.nop
120:              slt          ra, s10, sp
                  add          s1, a7, s4
                  .4byte 0x00100073 # ebreak
                  divuw        s3, s3, s4
                  sub          t2, a7, t5
                  c.and        a4, a5
                  lui          gp, 758300
                  mulh         sp, a7, s8
                  xor          a6, s2, a7
                  c.nop
                  c.beqz       a0, 144f
                  blt          s7, s4, 147f
                  mulh         s7, s10, s11
                  mulh         s5, s1, s5
                  addw         s5, s10, ra
                  c.addi4spn   a5, sp, 128
                  srliw        s6, a5, 3
                  csrrsi       s8, 0x340, 0
                  beq          zero, gp, 151f
                  fence
                  c.addi4spn   a0, sp, 464
                  blt          a0, a6, 155f
                  sraw         s7, a4, t6
                  mulhsu       a5, t4, s11
144:              subw         s9, a4, s2
                  bgeu         a6, gp, 159f
                  csrrsi       t3, 0x340, 24
147:              .4byte 0x00100073 # ebreak
                  or           a6, a2, sp
                  mulhu        s6, a0, t3
                  sraiw        ra, a6, 26
151:              c.addw       s0, s1
                  bgeu         s1, s6, 170f
                  mulhsu       s5, sp, t5
                  srl          a5, a4, s8
155:              rem          ra, t5, zero
                  lui          a7, 970585
                  .4byte 0x00100073 # ebreak
                  div          a7, tp, a0
159:              sltiu        a1, t1, 1539
                  mulh         a1, s3, s0
                  xor          s6, a2, s6
                  c.lui        a6, 18
                  addi         s4, ra, 548
                  csrrc        ra, 0x340, a4
                  slliw        s5, t5, 19
                  divu         s8, s1, s10
                  csrrs        a7, 0x340, t1
                  csrrw        t5, 0x340, a5
                  add          a1, s7, a4
170:              c.andi       a4, -1
                  c.slli       t2, 10
                  c.srli       a4, 4
                  lui          t2, 451241
                  bgeu         s4, s7, 189f
                  c.li         s6, 4
                  sraw         t0, s5, zero
                  ori          t2, ra, -1851
                  divuw        a7, a4, s1
                  sll          s4, ra, a1
                  mulw         t2, ra, a2
                  sltiu        s6, a4, -516
                  sltiu        s10, a3, 1071
                  c.srai       a0, 5
                  addiw        s8, a1, 1515
                  csrrw        s5, 0x340, s7
                  c.addi       t0, -1
                  sll          s4, gp, gp
                  c.and        a1, s1
189:              mulh         gp, a4, t0
                  fence.i
                  andi         a3, t1, 1316
                  divuw        a2, a7, t4
                  slliw        s10, tp, 28
                  c.addi       s0, 5
                  bltu         sp, a0, 213f
                  or           s7, a0, a0
                  slti         sp, a6, 1068
                  div          s7, t3, a4
                  csrrwi       t4, 0x340, 3
                  c.srli       a5, 31
                  c.srai       a1, 14
                  c.ebreak;c.nop;
                  bne          sp, t3, 212f
                  rem          s7, s7, a6
                  sllw         a7, t5, s5
                  andi         a5, a4, -792
                  c.slli       s5, 20
                  slti         a2, t4, 240
                  add          s2, s5, s0
                  c.slli       s9, 3
                  bltu         a7, t6, 226f
212:              sub          s1, s0, s11
213:              mulh         a2, s8, s11
                  csrrsi       t1, 0x340, 0
                  csrrw        a4, 0x340, a0
                  csrrw        s2, 0x340, s10
                  xor          sp, t4, t1
                  blt          t1, t5, 222f
                  rem          s3, a5, t5
                  sll          zero, a5, s11
                  csrrc        zero, 0x340, s7
222:              remw         s3, ra, a0
                  csrrwi       a1, 0x340, 15
                  csrrwi       s5, 0x340, 31
                  sll          zero, tp, s1
226:              srl          s0, s6, s1
                  c.and        s1, a2
                  mulhsu       t4, t4, t5
                  c.sub        s1, s1
                  mulhsu       s6, a4, s10
                  and          s8, s4, s0
                  addi         s0, t3, 1778
                  and          s10, s1, zero
                  sub          a6, t4, s2
                  c.nop
                  c.beqz       a0, 254f
                  csrrci       t4, 0x340, 0
                  bge          tp, s7, 254f
                  ori          s5, a1, -672
                  remu         a6, t5, sp
                  bge          s0, s10, 259f
                  beq          s2, sp, 260f
                  remuw        t2, t1, a4
                  csrrs        a7, 0x340, s4
                  sltu         s3, t0, s6
                  and          s2, a3, sp
                  slt          a6, s1, a7
                  csrrs        a5, 0x340, t6
                  subw         a7, t6, sp
                  sub          a5, a1, s6
                  c.and        a1, s0
                  csrrc        a5, 0x340, t5
                  c.sub        s1, a3
254:              sra          a6, zero, a7
                  bge          zero, s3, 271f
                  divu         s6, s9, t1
                  remu         s6, s6, t3
                  csrrw        a5, 0x340, s2
259:              bge          a4, a1, 266f
260:              c.subw       a3, a3
                  bltu         t2, gp, 274f
                  fence
                  sllw         a1, s11, gp
                  auipc        ra, 131861
                  ori          t0, t3, -529
266:              c.lui        a7, 29
                  fence.i
                  and          t2, a1, tp
                  c.add        t0, s6
                  c.sub        a2, a0
271:              c.lui        gp, 10
                  div          s6, t5, t0
                  mul          t3, s9, a3
274:              srlw         s2, t3, t3
                  srli         s7, a6, 38
                  divuw        sp, s11, zero
                  fence
                  beq          s6, s6, 285f
                  remw         t2, t2, a3
                  slli         a7, s2, 2
                  divu         a0, s10, s10
                  csrrc        s8, 0x340, s11
                  slt          s1, sp, a7
                  add          s1, a7, s5
                  sltiu        s5, s1, 628
                  sltu         ra, s8, a3
                  addiw        t1, a3, -558
sub_3_j6:         jal          gp, sub_4 #jump sub_3 -> sub_4
                  sub          a2, s10, a3
                  csrrc        t1, 0x340, t0
                  addi         s1, a3, -649
                  c.beqz       a0, 289f
                  sllw         t4, t6, s10
                  c.or         a3, s0
285:              fence.i
                  bne          a1, s1, 295f
                  c.srai       a1, 4
                  c.slli       s4, 26
289:              c.srli       a4, 1
                  nop
                  bne          s0, s11, 307f
                  c.andi       s1, 4
                  andi         s10, ra, 291
                  bltu         s5, s11, 308f
295:              slliw        ra, s11, 12
                  sltu         t2, zero, ra
                  xor          t2, s1, sp
                  .4byte 0x00100073 # ebreak
                  slli         a4, t6, 3
                  and          s9, a7, a3
                  ori          t5, s8, 1920
                  .4byte 0x00100073 # ebreak
                  srl          a0, s2, s4
                  c.addiw      s2, 16
                  mul          s9, a2, t3
                  c.ebreak;c.nop;
307:              bge          t1, t5, 315f
308:              sub          gp, s5, a1
                  c.lui        s2, 21
                  srliw        t1, s6, 4
                  bge          t0, t2, 331f
                  beq          zero, a2, 321f
                  csrrc        s5, 0x340, sp
                  c.and        a0, s1
315:              mulh         s8, s1, t6
                  and          a3, s0, a7
                  c.li         a4, -1
                  fence.i
                  mul          s0, ra, t0
                  mulh         s7, s3, s6
321:              divu         t0, s2, s0
                  add          s10, s6, s11
                  c.nop
                  auipc        ra, 22543
                  c.beqz       a1, 330f
                  bge          t5, s3, 333f
                  csrrw        a7, 0x340, a5
                  divuw        a5, s7, s10
                  c.sub        a3, s1
330:              or           t4, s4, s0
331:              addw         s7, s3, a7
                  addi         a6, a2, 1966
333:              c.bnez       a3, 348f
                  slliw        s4, a1, 24
                  remuw        ra, s7, tp
                  srli         sp, a5, 26
                  c.add        s3, t1
                  remw         gp, t2, t2
                  ori          t4, tp, 920
                  beq          ra, s5, 350f
                  addi         t5, s1, 701
                  xor          s5, s10, t3
                  bgeu         s10, t1, 361f
                  rem          t1, t1, a6
                  addi         s1, s8, 1077
                  mulh         sp, s2, a0
                  .4byte 0x00100073 # ebreak
348:              ori          a0, s1, -420
                  or           a2, s8, t5
350:              mulhu        a5, s11, sp
                  c.addi4spn   s0, sp, 528
                  c.addw       a4, a2
                  csrrc        s2, 0x340, s8
                  slti         sp, t4, 1029
                  csrrci       a1, 0x340, 0
                  divw         a3, s0, a2
                  c.and        s0, a4
                  divuw        s8, gp, a7
                  div          t2, s4, a0
                  divu         s10, t3, tp
361:              c.bnez       a5, 377f
                  c.xor        s0, a0
                  div          zero, a3, s0
                  mul          s5, s9, s3
                  c.srli       a0, 15
                  mul          sp, a2, a0
                  c.andi       a5, -1
                  c.sub        a5, a1
                  xori         a5, gp, -1364
                  beq          ra, a4, 379f
                  xori         a7, gp, -570
                  csrrsi       s3, 0x340, 0
                  slliw        gp, a3, 1
                  c.srli       s0, 21
                  c.mv         s10, t0
                  c.mv         a5, t6
377:              mulh         s5, s4, t3
                  xor          s0, s9, t2
379:              xori         s6, ra, -295
                  rem          t3, a7, s4
                  sub          t2, t6, t5
                  mul          t0, s0, s2
                  rem          a1, a4, a2
                  div          a4, a4, ra
                  fence
                  remu         t2, t2, t5
                  auipc        a3, 886164
                  fence
                  c.or         a1, s0
                  c.addw       a2, a0
                  csrrci       a5, 0x340, 0
                  c.subw       s1, a5
                  slli         s10, t2, 15
                  bge          gp, a4, 413f
                  lui          s5, 591442
                  or           s7, s1, a5
                  c.beqz       a2, 416f
                  addi         a4, s3, 1558
                  csrrci       t2, 0x340, 23
                  srli         ra, s5, 58
                  addi         s9, ra, -1175
                  sltiu        s6, a2, -1380
                  addi         t1, zero, -1721
                  srai         s7, s10, 60
                  srliw        s6, s6, 14
                  divu         a7, a6, a6
                  sra          s3, s7, ra
                  c.beqz       a2, 422f
                  addw         s3, ra, t6
                  divu         zero, a3, sp
                  bne          a2, a0, 421f
                  srli         t2, a6, 49
413:              slti         a7, s6, -470
                  slli         s3, sp, 5
                  csrrc        a7, 0x340, t4
416:              c.addi       a6, 13
                  mulhsu       t1, t3, s8
                  sraiw        a6, a4, 15
                  blt          s6, a1, 423f
                  csrrci       s4, 0x340, 10
421:              xori         t1, ra, -267
422:              mul          a4, s5, a1
423:              c.beqz       a5, 427f
                  or           gp, s11, s1
                  ori          s8, tp, 1760
                  mulhu        t2, a7, t1
427:              srliw        s5, a0, 26
                  auipc        t3, 740100
                  and          t4, s10, s3
                  c.slli       a3, 11
                  bltu         s10, t3, 445f
                  divu         t2, s5, s6
                  divw         a6, s10, a6
                  c.slli       a3, 12
                  subw         a4, s2, s6
                  sra          a3, s5, zero
                  slt          a3, s1, t6
                  mulh         a5, sp, a5
                  slt          t2, a2, gp
                  c.addi4spn   a4, sp, 320
                  ori          t0, t1, -236
                  slli         s8, sp, 36
                  nop
                  ori          s8, a6, -644
445:              srlw         s5, a2, s5
                  sltiu        a7, s1, 1707
                  xori         t5, a6, -1608
                  c.addi       a5, 2
                  c.andi       a4, 20
                  xori         gp, s0, 373
                  sllw         a1, a4, gp
                  addiw        s8, s10, 141
                  divw         a2, s0, sp
                  srai         s3, a1, 20
                  sraiw        a3, a2, 28
                  add          a3, sp, a2
                  csrrsi       s7, 0x340, 0
                  c.addw       a2, a4
                  bne          t0, zero, 474f
                  csrrwi       t5, 0x340, 17
                  div          t4, tp, s11
                  csrrw        s8, 0x340, a0
                  c.addw       a1, s0
                  c.beqz       a3, 482f
                  c.mv         a0, a0
                  divu         s9, t1, s2
                  c.srai       s0, 5
                  c.addiw      gp, 31
                  bgeu         s11, s11, 485f
                  c.xor        s1, a5
                  c.addiw      t1, 8
                  c.lui        t2, 25
                  blt          s2, sp, 491f
474:              srlw         a3, a2, a0
                  c.lui        ra, 29
                  slli         a1, t2, 28
                  andi         s2, sp, 1634
                  remuw        s5, s9, s5
                  csrrci       gp, 0x340, 20
                  c.srli       a3, 10
                  bge          zero, zero, 491f
482:              xori         t4, a4, -1836
                  c.and        a1, s1
                  csrrs        a1, 0x340, s3
485:              blt          t2, s1, 503f
                  c.mv         a3, s11
                  c.slli       s2, 6
                  mulhsu       t3, a1, s11
                  c.addi       a1, -1
                  c.addiw      s10, 3
491:              bge          s4, a0, 511f
                  sltiu        a7, s0, 1795
                  csrrwi       gp, 0x340, 20
                  c.addiw      s7, -1
                  xor          ra, sp, ra
                  slli         a1, a6, 35
                  and          s2, t1, t4
                  .4byte 0x00100073 # ebreak
                  c.addiw      a6, 29
                  mulhsu       s6, a3, s0
                  remw         s6, zero, s8
                  c.or         a1, a3
503:              remu         t5, tp, t6
                  slli         s2, s5, 53
                  beq          s4, t2, 524f
                  mulhu        t0, a0, sp
                  c.li         s8, 19
                  bne          t6, s0, 523f
                  mul          s10, a1, tp
                  c.subw       a3, s1
511:              mulhu        t5, gp, t4
                  addiw        a7, a4, -68
                  c.sub        a4, a4
                  csrrs        a0, 0x340, zero
                  c.addiw      t4, 3
                  sltiu        s0, a0, -1659
                  xor          a5, t1, a3
                  c.xor        a5, a4
                  mulw         s5, gp, t6
                  bltu         s7, s6, 533f
                  mulhu        a0, s6, t2
                  sraiw        gp, a6, 29
523:              c.addiw      t4, -1
524:              slli         t2, a5, 37
                  csrrc        s9, 0x340, t1
                  sltiu        t0, s3, -496
                  srli         zero, s1, 56
                  auipc        a6, 724477
                  mulh         a3, t5, a4
                  srli         s4, s7, 58
                  rem          t2, s11, a7
                  c.sub        s1, a3
533:              sll          s9, s9, gp
                  c.xor        a5, a4
                  andi         t5, a3, 570
                  bge          s1, s6, 554f
                  div          a6, a6, s9
                  c.ebreak;c.nop;
                  slli         a2, s2, 16
                  sub          a6, s9, s0
                  sltu         a7, s3, sp
                  csrrw        s1, 0x340, s11
                  c.sub        s1, a3
                  add          s10, t6, a4
                  csrrci       s9, 0x340, 3
                  c.srli       a3, 15
                  c.ebreak;c.nop;
                  lui          a3, 445125
                  fence
                  or           zero, s6, sp
                  subw         zero, a5, s1
                  xor          zero, a7, s5
                  c.bnez       s1, 560f
554:              c.nop
                  sll          t1, t4, s2
                  bge          s7, t3, 571f
                  c.and        s0, a0
                  beq          sp, s6, 563f
                  nop
560:              c.mv         a7, s5
                  c.bnez       a5, 577f
                  addiw        gp, a1, 1222
563:              c.addw       a4, a2
                  divw         a6, s6, t0
                  mulw         s5, a4, t5
                  xor          s3, tp, s1
                  addw         a4, a7, s8
                  csrrwi       sp, 0x340, 27
                  csrrc        s10, 0x340, t2
                  sub          t1, ra, s7
571:              c.xor        a0, s0
                  div          t0, t4, t0
                  mulw         s5, a6, s6
                  c.xor        a5, a4
                  divw         s5, s2, s9
                  beq          zero, s6, 578f
577:              beq          s3, s11, 578f
578:              srliw        ra, s3, 7
                  ld           gp, 8(t6)
                  addi         t6, t6, 128
                  srli         a7, s3, 46
                  c.sub        a2, s0
                  sraw         s1, s6, s3
                  srlw         a2, a4, s1
                  c.and        a0, a0
                  mulhsu       a6, s11, a5
                  mulh         a7, s6, t6
                  slliw        t1, t0, 0
                  mulhsu       sp, s3, a1
1018:             addi x5, x3, 1
1018:             c.jr x5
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
.word 0xe8962689, 0x1b9bded5, 0x39cd41b4, 0xb37d9f0c, 0xd0f4c2d0, 0x6e709b75, 0xa3ea0cda, 0xc425bb7c
.word 0x4dc63ab4, 0x43557cc0, 0xe467433a, 0x63244ee8, 0x24fe00f7, 0x9e40747a, 0xf88d0fe0, 0x98fb9c46
.word 0x8673b112, 0xf3da06f3, 0x7a291c67, 0xc3e68ce8, 0xd8be07b6, 0x399a9c59, 0x40fea7f1, 0x6ef2df3f
.word 0x271e1630, 0x307437ee, 0x705ab43e, 0x3db3d637, 0x62ddd4b9, 0x1ad72df6, 0x0750bec5, 0x231c2ee7
.word 0x43f240d4, 0x96351866, 0x9bcf7ae4, 0x3b0c3aa2, 0xea14729c, 0x8456501b, 0xbf028fcf, 0xfbfb5f35
.word 0x735c37fa, 0x347f160e, 0xa0b377f9, 0x08b7c93f, 0xee1cb740, 0x52cfe99e, 0x7f4413ec, 0xa8f62f9e
.word 0x4dc19b40, 0x487d40e4, 0x23b835d3, 0xc2b00c6b, 0xfcad9dce, 0x5c6dce0f, 0xf928bd2b, 0xaff7d37f
.word 0xd8f7e95c, 0x12720ad8, 0xf1aa3926, 0xac7a9675, 0x5d6a227c, 0x55d1b7a9, 0xaff2b556, 0xac0e5685
.word 0x221052c4, 0x9a508567, 0x994052e5, 0x2d077cd0, 0x3873e96f, 0xb5a06950, 0xb91e7907, 0x779b3dd3
.word 0x479c7488, 0xf15d2981, 0xe96ebf9b, 0x0992e63b, 0x602511e9, 0x728a7c60, 0xf327386c, 0x04c01b12
.word 0x5fd0a457, 0x59c5207e, 0x72aba9c4, 0x8f7e2edf, 0xa37731e5, 0x22153b1b, 0x7c7b249c, 0xd5d3b654
.word 0x1c626c9b, 0x3aefdbb8, 0x32d00d7d, 0x0a3172cf, 0x410318a5, 0x170b7566, 0x26fc8fb1, 0x86d2b39f
.word 0x86af4951, 0x3cd69f32, 0x8565e36d, 0x53a01c33, 0x5d1f6e9d, 0x582c63a5, 0xd8ed390e, 0xdd97c6d3
.word 0x39b242dc, 0x81010deb, 0xe27233a4, 0x298b3fa2, 0xa9d66af7, 0x70a294ba, 0xc3ce830c, 0xa70a4408
.word 0x0dd34d1d, 0xebee0cce, 0xb5cd93e9, 0xb0620564, 0x99246882, 0x774c030b, 0x8dbb31b2, 0x394cbd64
.word 0xf71f250e, 0xbd4475db, 0x4efcd685, 0x9a9af456, 0xff77ed78, 0x004948c0, 0x6f2b40e2, 0xf1ccdd92
.word 0x5ce546a1, 0xcbf35550, 0x42519695, 0x3e9469a3, 0x626421d9, 0xf37ae64d, 0xeeb4d10e, 0xc11d650e
.word 0x549ee857, 0x71b018f7, 0xe6555de8, 0xf58c212d, 0x1480892d, 0xf8559868, 0x26215389, 0xe5eeff36
.word 0xc0245bfd, 0xc9f28908, 0xfa9de42f, 0xa8674b3f, 0xbf34dba6, 0xdeafacb3, 0xfff17806, 0xa9af76aa
.word 0x8b4345b8, 0x3405c518, 0xa43f2c60, 0x504d024e, 0x0ddf15b2, 0xa4fdcc0e, 0x3560c3ac, 0xa96f1747
.word 0x2b2ea816, 0xa3eeae58, 0x0611af04, 0xba0c42e2, 0xa6df002b, 0xca2fe1b9, 0x92fe53d0, 0x72070d34
.word 0x201a6629, 0xf1c28162, 0x6caf6f42, 0x5cd78852, 0xc382ddb9, 0x96b97b45, 0xafc13087, 0xfdc701e1
.word 0x1b39cdd7, 0xa4948d4c, 0xb826e4ee, 0x22058d39, 0x400595f6, 0x4c5451b1, 0x42f3cf13, 0xf2bde274
.word 0x388fc154, 0x7ed01cf0, 0x5ae2abb8, 0x79a15047, 0x6f62b1e9, 0x0fdd992d, 0x500436df, 0xaefd4b40
.word 0xc3e629b4, 0xa1a7eeca, 0xa3822933, 0x9ce8fdd8, 0x8e72927a, 0x40ea42d5, 0xf46a067f, 0x485073a0
.word 0xd16eb193, 0xf74e55b9, 0xdac63312, 0x15737f7d, 0xa88a5e1a, 0x524e0a5f, 0x551442cc, 0xade7ab1e
.word 0xf9babbeb, 0x7d209b6f, 0xfe0d3d10, 0x0e13babb, 0x3090ad7b, 0x2c9bfc4b, 0x1bda033d, 0x752ca003
.word 0x0670ed6e, 0xa61ed195, 0x94e8c219, 0x7d985ef5, 0x049ffb4c, 0x3b01782e, 0x6df9c3b8, 0x03b469f6
.word 0xa987d1a1, 0x115f491e, 0xd8e2f96a, 0x9d73d217, 0x59975bda, 0x8cd79856, 0xb457dfc8, 0x4dccdbf0
.word 0x338ddc1e, 0x2e354d86, 0x6260efb9, 0x09b826f5, 0x8a369856, 0x3d12a6d6, 0x8a9138cb, 0x89f8803f
.word 0x1306dc41, 0x375d03b2, 0xca2de8b4, 0x8a9826bb, 0xe404f957, 0x587fd5eb, 0x419f0149, 0xbf9df633
.word 0xef1f3474, 0x223b9e38, 0x65a06b49, 0xb20cfc5b, 0x473493b5, 0x9b0737a8, 0xbaa6a1ff, 0x4c6045d6
.word 0x1e2f01d8, 0xf3fb610d, 0x77bf8175, 0x592a565a, 0xed8619ff, 0xa4e9c6d9, 0x1dc0471b, 0xaea41972
.word 0xd891f9f8, 0xd7eb84c2, 0x440cb816, 0x1e0a5871, 0x15e52ef6, 0xf534d8e3, 0xedd7da7c, 0xd9119c42
.word 0x9eabf62a, 0xa786c62e, 0x0e7d3a6c, 0xe1d1abe1, 0xbe8bb293, 0xa6569243, 0xea3d4894, 0xb8e84408
.word 0x650f8611, 0x6259d8c0, 0xc1db2a4d, 0xd064704d, 0x712b64ed, 0x20244d54, 0xa49e31a1, 0x4c271e96
.word 0xbceb5ac9, 0xa8e7aaab, 0x732f9407, 0xaf92c6a8, 0x1372c00b, 0x34398f46, 0xcd94c087, 0x2c8567a1
.word 0x92f69c04, 0x9ed32932, 0xf3d99714, 0x6dfcc35d, 0xc592dec4, 0xf2d893f3, 0x608bf1ca, 0xa9706835
.word 0x92bcf5b1, 0xbe6272bf, 0x6eb53fd4, 0x0071525c, 0xe95e6bc0, 0x1127792e, 0xb873256c, 0xe5116a31
.word 0x54e00e24, 0x579b2878, 0x659cb0cc, 0x233b3dbf, 0xb8ec4427, 0xf26f62a8, 0x605babff, 0xc8606ec6
.word 0x230aca38, 0x28c3bc26, 0x94934360, 0x32d680e4, 0xeb3d2aae, 0x20d7dc97, 0x76a1bfad, 0x09ceb5af
.word 0xc22663f3, 0x76f1702e, 0x2418d505, 0x136483f1, 0x206cf000, 0xa1c7f740, 0xadfc1916, 0x661b5fa6
.word 0xadc82230, 0xd46f2dbf, 0x8a6f7a18, 0x38440511, 0xd4df9843, 0xa344b7fc, 0x304b9dd4, 0x8f36c1df
.word 0x6f2e5037, 0x4f2c09af, 0xa0bc14a6, 0x90a8bb9b, 0xb6467a8f, 0x65b113f6, 0x1936333d, 0xc1ebb5b8
.word 0xe6d6d994, 0xc13d5328, 0xf7c9fb0b, 0x1e039788, 0x8cd84bc6, 0x30e18c52, 0x442303d8, 0x44b1204d
.word 0xfe54901a, 0xfea0eb2e, 0x2229a8e6, 0x07fe0a43, 0x07f630e1, 0xdb8ddd0e, 0x5a986386, 0xa7705900
.word 0x79f42ead, 0x9d3956da, 0xd09ce9f2, 0xb50857a7, 0x7809ef10, 0xc4268e1b, 0x9dfc3e3a, 0x27ab831d
.word 0x263283d7, 0x7654db5f, 0x9f9afc11, 0xcf34090b, 0x750b8e25, 0x2c29b3cb, 0xfaa2244e, 0xff5103ae
.word 0xc63d9c60, 0x504d1ae9, 0x794764c5, 0x0dfc07d1, 0xbc149c2a, 0x359d77e6, 0x1aadd604, 0x71e16736
.word 0xe7946c26, 0xa14cc308, 0x629d164b, 0x5d618695, 0x4a1bae34, 0x2d0aa883, 0x503ef553, 0x567719a6
.word 0xc39801f9, 0x05cd8d3b, 0x84fed8fb, 0xbc580f79, 0xf728052b, 0x99995c84, 0x761289c2, 0x4455d4a4
.word 0x643cb890, 0x17988171, 0xa890f071, 0x95bee081, 0x268c0265, 0xcc9c1fbb, 0xb9a24a7b, 0x087388e0
.word 0xfeeb7bb2, 0x7f00e3af, 0x831762de, 0x2240aa7e, 0x97bbc46a, 0x1d14aa03, 0x7e99e724, 0x13a1dfcf
.word 0x2459e82c, 0x23b63764, 0x9110c703, 0xa62225b8, 0x077180ce, 0x45963d45, 0xed574518, 0xd9dbfa5e
.word 0x3187fd52, 0x04b07fc3, 0x0bea0403, 0xc093f5d1, 0x3d6c6c93, 0x57f161a5, 0x1c522e41, 0xae519fa3
.word 0x39028f43, 0x8586216a, 0x8e25ea0d, 0x4de40860, 0x157fc1d6, 0x31b03c2d, 0x17e0d237, 0xca9b4e6f
.word 0x3fbfb364, 0xcf725c7f, 0xdb516ad9, 0x9b549b06, 0x9a1e6bb1, 0xf11bda2d, 0x786b4ade, 0xee8af8ab
.word 0x8cddda5f, 0x7d75475e, 0x7c8c05b7, 0x8d72b94b, 0xcfb14e65, 0x1748aaa6, 0x02b0514d, 0xe54be2c8
.word 0x8884ed51, 0xa078c708, 0xc0838d82, 0xf383aa8a, 0xb2929055, 0x6e38be31, 0xf29a2e07, 0x8553bbc9
.word 0xfb4a34f1, 0xa007ff4c, 0x060d051f, 0xd6250218, 0xdde844a2, 0x021d57c4, 0x872c93ca, 0x0985d91d
.word 0xe968a6b0, 0x6d476a06, 0x13a753aa, 0x593ca95d, 0x072ab0fa, 0x6a60fa22, 0x2556708c, 0x220439c1
.word 0x0cca2d86, 0x28b4e4d5, 0xde3b524d, 0xf3dd25c1, 0x4c4910fc, 0x7a73afd2, 0x5920a883, 0xbd6dda12
.word 0x102c053a, 0x566661b1, 0x49117924, 0x8be8f6ff
.section .region_1,"aw",@progbits;
region_1:
.word 0x8f22a5b7, 0x846bfcc1, 0x0f257265, 0x64ef6087, 0xa0b15150, 0x9b8f7aaa, 0x1c61fdaf, 0x3cec4b05
.word 0xe83bc2f9, 0x0a5beeae, 0x7a40f1ab, 0xd391e146, 0x1d3e585a, 0x3aef9a7a, 0x43e5b238, 0x7248760a
.word 0xbdf0371e, 0x9c26cf72, 0xd882970b, 0x08c1694e, 0xada4a020, 0xadc4a2a7, 0x4c7156e7, 0x39b1aee0
.word 0xfedff89d, 0x9bfeb72e, 0xc110484b, 0x870a067a, 0xde951ff0, 0x94ef31e2, 0x731605fa, 0xeacb43ca
.word 0x9643fc3e, 0xc1778c7c, 0x7ff1f4a1, 0xde0321e5, 0x0980cc9e, 0x1b3befa2, 0x2e1759c7, 0x7a7016e3
.word 0x06579915, 0x68f9a183, 0x687ae8a2, 0xc4021fc0, 0xacf86d95, 0xabb5b9b6, 0x87b55a9d, 0x93cd5802
.word 0x3eb3b515, 0xadfe4f3c, 0xb2f89457, 0x00072058, 0xf222e58a, 0x8fa885fb, 0xf690f9dc, 0xbd1511f2
.word 0x12fe4476, 0x5263cd12, 0x45fc7cef, 0x0af0a304, 0x509e3f78, 0x65c0a488, 0xf16b9e17, 0x5260324f
.word 0xf0e4cbe1, 0x30b46d07, 0xae97f5f8, 0xb5f1b390, 0x868a0643, 0xd17f5fac, 0x94fb400c, 0x2e6dca15
.word 0x9f4bdb22, 0x242f89d5, 0xe4f211f9, 0x2c2ee020, 0x1797e46e, 0x9f85fcb1, 0xaa2a7064, 0x91c41528
.word 0xbec1709e, 0x1676e2f0, 0x7cc037db, 0x18071f30, 0xe1ef6b54, 0x765599e1, 0x9afb5b33, 0xa7bf6414
.word 0x32cd4502, 0xf8cecb96, 0x6f1cd8d7, 0x0167074d, 0x1f80fbc8, 0x252322f2, 0x2b4de3bf, 0x49f13428
.word 0x95be7878, 0x4fad689d, 0xcfe06e1a, 0xcbc57fef, 0xf7ddfb8a, 0x1845f4ed, 0xb5c18642, 0x6499144b
.word 0xbb0e5959, 0x273e8b7f, 0x1bd696ef, 0x25a7e1d7, 0xb349931c, 0x670ee4cf, 0xe19da731, 0xbe8a20f1
.word 0x5dcb5d72, 0xf5b58082, 0x7a58d59c, 0xc8a0207d, 0x1978202c, 0xaff86db4, 0x874129d8, 0x912be82a
.word 0xbc6208de, 0xfc619fad, 0xec0cb037, 0x603bd069, 0x11bef781, 0xc6f4c0c2, 0xb55f06b0, 0x1d8af4e8
.word 0xd7843f4c, 0x97df2cf2, 0x932400af, 0xa6162d5c, 0xb8ee0eed, 0x16c618f6, 0xd81998f4, 0x88452377
.word 0xc6d8cc6a, 0x6de8c8da, 0x212c895f, 0x35c423f3, 0x0ca90241, 0xb13ee834, 0x28a01d18, 0xf81ebef7
.word 0xfc2c49df, 0xb7f11d89, 0xb8dd77bc, 0xd6f84c36, 0xb9612f05, 0xa41ad128, 0x70e96585, 0x03056e2f
.word 0x3495260b, 0x50569bf8, 0x1cc7edd9, 0xb7fec675, 0xd842831a, 0xeac9cbfb, 0x79bc0bf8, 0x896c8a1b
.word 0x8de2cd61, 0xc395e1fb, 0x46082502, 0xde2100cb, 0x6a3664db, 0xf286b6bc, 0xa6fdbb53, 0x6035ac09
.word 0x21fd036d, 0xb9474896, 0xf1ce7037, 0x98579fc5, 0x011545ab, 0x0b283b05, 0xb0229ac8, 0x43999c04
.word 0x1c833fd1, 0xf52cc314, 0xcd823ca3, 0xebc02d01, 0x0bad4aaa, 0x474fb517, 0x7980cf9a, 0xf2e2e0d1
.word 0xa51c7b5d, 0x86fb1f7c, 0x9c17ea47, 0xd47f7828, 0x720c53e7, 0x72d54ec3, 0x50cdf30c, 0xc9d8f2bf
.word 0x4d9d5755, 0x138a9ac4, 0x390746bb, 0x2d7042f9, 0x556bea45, 0x29273baa, 0x2100fa79, 0x3f0b2785
.word 0x5bded66d, 0x1debf31b, 0x865c90bd, 0x348c8ef6, 0x56ff52e2, 0x291e7a9a, 0x0b553be2, 0x3e83fabe
.word 0xe391b7c6, 0xab003ad6, 0x5d6bb8d0, 0x466ba4b7, 0xc7077acc, 0x8070d79f, 0x67a0929f, 0x473b6813
.word 0x81533315, 0x14d33d0b, 0xc032e475, 0xf51138f1, 0x7c1d808c, 0x460912c9, 0x2b49949f, 0xb22078fe
.word 0x6f369336, 0x53e0a51f, 0xdf59f96b, 0x2d7ad197, 0xbe9f33d7, 0x173d740a, 0x51f131fe, 0xc4dd9724
.word 0x1297d4c2, 0x6ca16fd0, 0xad4b2391, 0xf300201c, 0x75f9d265, 0x4e6c01ec, 0x7f9941c3, 0x57e9383a
.word 0x4f4dd7fd, 0x124a617b, 0x9f46968a, 0x0375d561, 0xfdd6dbd6, 0xafca29d3, 0x8ad7bda2, 0x702b96a4
.word 0x59f7b3b2, 0x5214c2e5, 0x830f36b9, 0xd1e8c29b, 0x23482a17, 0x64d1a91f, 0x733cb8b2, 0xe0f5b022
.word 0x24727027, 0x70d25c33, 0xc6d3db30, 0xfa38a7f9, 0xdb7a7613, 0x3ac53503, 0x829974c7, 0xd7238b81
.word 0xd2227a1f, 0xd2cfa13b, 0x1257f0bc, 0xe859142e, 0x3ab0b561, 0x23bab0b3, 0x8bae15a6, 0xfa9143db
.word 0xbd74f790, 0xdf6462b8, 0x31911735, 0xd667b85b, 0xb4251355, 0xb27f11ad, 0xb5f74e70, 0xcab84b39
.word 0xf956f87d, 0x55958bef, 0xfe8a088f, 0xaa9e0e9b, 0x3d681d7e, 0x267eb227, 0x45cf7de6, 0x313abf5a
.word 0xeba71650, 0x801fa547, 0x0070f959, 0x8ac42ca3, 0x32e71ffe, 0xbb05f5f6, 0xf8293513, 0x8702fd90
.word 0x8b77d858, 0xa7519832, 0xaa586bee, 0x0ab58e69, 0x9df6bf8e, 0x56ba813e, 0xdf85f0ec, 0x9c52b1b7
.word 0xb6b147e0, 0x9def9cd4, 0xea462500, 0x4e8d1926, 0xf9d4848a, 0x13364c10, 0x0de26159, 0xb0b19f1b
.word 0xae8850bf, 0x82464edc, 0x3b5453fd, 0x081af2de, 0xddf76a45, 0x65b82005, 0x3f4e7471, 0x59bce155
.word 0xd883697e, 0x5fa835da, 0x725f6ff9, 0x9a9886dc, 0xfa40739d, 0xccab466d, 0x33f826d1, 0x656f107c
.word 0xefaedca0, 0x41e4d743, 0x72cc888a, 0xf1288b08, 0x79fb13dc, 0x2a398043, 0xf931f6a5, 0xae25af6d
.word 0xb0c9f5f0, 0xb335ad4a, 0x97734794, 0x2fe2133f, 0x5dbfb533, 0xd2c9a434, 0x8034c679, 0x87b6f65a
.word 0x6d0e831b, 0xfafc22aa, 0x7edd5463, 0x8bc44844, 0x4ce5a7ac, 0x35128e20, 0x2cbd351c, 0xe58c40e2
.word 0xf219c15f, 0x930b841d, 0x3f113f9e, 0x50e43bcc, 0xcc4803b7, 0xeaefd438, 0x7954267a, 0x46536285
.word 0x8c42525e, 0x1d0fe48d, 0x34b1064d, 0x80b99396, 0xa99c4f31, 0x03fd217b, 0x8eeb0324, 0xb726a6ea
.word 0x09d232ee, 0x4a1182ff, 0x0421d830, 0x4fce2f43, 0x63cfd6d9, 0xe6a8d51f, 0x950d382a, 0xbc30ee9a
.word 0xf0ca7a0d, 0x297a9bd1, 0x7a756197, 0xe5fa9423, 0x059d72eb, 0x1c8a8d6f, 0x53fb7fba, 0xcb5cc8a6
.word 0xeb77fc94, 0xb5ed6a07, 0xbfc75040, 0x44b5ca8b, 0x223f351a, 0x6d584f0a, 0x5be5a9ab, 0x708d247a
.word 0x1ec83417, 0x5f77aff8, 0xd1a20759, 0x82906415, 0x8729cd1e, 0xc5fea69d, 0x515b8986, 0xeeb8212f
.word 0xfbe4b5f9, 0x2e6e7234, 0xab486fad, 0x7891dea9, 0x4f345282, 0xfe0bfb26, 0x2df8ef17, 0xc3505cf5
.word 0x525df9b5, 0x2ac5f342, 0xd7318936, 0x4fcb0da6, 0x2776701d, 0x6e9919d1, 0xc32037b0, 0xcfd93820
.word 0xae58704e, 0x44e976d4, 0x6a565b5d, 0x2ac1a61b, 0x4f61ff5d, 0x5b00d646, 0xf4f235a9, 0x0a0d50bf
.word 0x4ddc575a, 0x0c33fd98, 0x93d0c9bd, 0xc7897e20, 0xa029654a, 0x93f34a31, 0xa6d96a26, 0xcb314a2f
.word 0xfb927c76, 0xde4338e5, 0xc73518c4, 0x71e96ca7, 0x0807942b, 0xdb3f66a2, 0xe6b63feb, 0xf9863b13
.word 0xe589fbba, 0x7b2085f9, 0xdc8fdb5d, 0x6ad21ce2, 0xb2f53831, 0xa743d7c5, 0x7a022ae8, 0xe1c1a0b7
.word 0xff94322f, 0x381b3853, 0x94bdbfdd, 0xbfbf54e6, 0x7009ee31, 0x8c068f84, 0x8ce25228, 0xf16adbfb
.word 0x6f93a6c4, 0x08ab2c63, 0x57b84df7, 0x19bf1cdc, 0xaf14dca6, 0x9d66a3be, 0xdf2ee2c0, 0x5dd400ce
.word 0x35bb6967, 0x206f43ad, 0x3754986a, 0x09c4e4e8, 0x3fe3b6ca, 0xc8d87b3a, 0x7e12f1f1, 0xac197ad6
.word 0x94b03083, 0xc12c63b9, 0x1ab10365, 0x7a0ac02d, 0xe76dc19d, 0xec7774bf, 0xb16c7b00, 0x44a04fed
.word 0xef613862, 0xb0443820, 0xce7ca77e, 0x18e5915d, 0x2b1edabb, 0x87f4bf0e, 0xb96b3610, 0xfb2e1392
.word 0x0d91160c, 0xd615fbc4, 0x2254f1f6, 0x9341e9a2, 0x4097042b, 0x0d0f593b, 0x7aa18766, 0x37d37b7d
.word 0xa6feaeb6, 0x5c1e4daf, 0xd5edaca7, 0x0670d1f2
.section .amo_0,"aw",@progbits;
amo_0:
.word 0x6519b057, 0x65f6ce3f, 0x7c1da044, 0x7ef0c2b0, 0x74ebab98, 0x1c1bc090, 0x8ed120db, 0xd233ead6
.word 0xddae761f, 0xc4992917, 0x9f6aa803, 0x262cc36b, 0x546f3837, 0xdbc0b5dc, 0x3ab3bee7, 0x2a88b989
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
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_2:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_3:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_4:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_5:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_6:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_7:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_8:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_9:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_10:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_11:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_12:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_13:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_14:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

mmode_intr_vector_15:
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x342 # MCAUSE
                  srli x24, x24, 0x3f
                  beqz x24, 1f
                  j mmode_intr_handler
                  1: la x4, test_done
                  jalr x0, x4, 0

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
                  addi x27, x27, -4
                  sd  x31, (x27)
                  add x31, x27, zero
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
                  add x27, x31, zero
                  csrr x24, 0x341 # MEPC
                  csrr x24, 0x342 # MCAUSE
                  li x29, 0x3 # BREAKPOINT
                  beq x24, x29, ebreak_handler
                  li x29, 0x8 # ECALL_UMODE
                  beq x24, x29, ecall_handler
                  li x29, 0x9 # ECALL_SMODE
                  beq x24, x29, ecall_handler
                  li x29, 0xb # ECALL_MMODE
                  beq x24, x29, ecall_handler
                  li x29, 0x1
                  beq x24, x29, instr_fault_handler
                  li x29, 0x5
                  beq x24, x29, load_fault_handler
                  li x29, 0x7
                  beq x24, x29, store_fault_handler
                  li x29, 0xc
                  beq x24, x29, pt_fault_handler
                  li x29, 0xd
                  beq x24, x29, pt_fault_handler
                  li x29, 0xf
                  beq x24, x29, pt_fault_handler
                  li x29, 0x2 # ILLEGAL_INSTRUCTION
                  beq x24, x29, illegal_instr_handler
                  csrr x29, 0x343 # MTVAL
                  1: la x4, test_done
                  jalr x1, x4, 0

ecall_handler:    
                  la x24, _start
                  sd x0, 0(x24)
                  sd x1, 8(x24)
                  sd x2, 16(x24)
                  sd x3, 24(x24)
                  sd x4, 32(x24)
                  sd x5, 40(x24)
                  sd x6, 48(x24)
                  sd x7, 56(x24)
                  sd x8, 64(x24)
                  sd x9, 72(x24)
                  sd x10, 80(x24)
                  sd x11, 88(x24)
                  sd x12, 96(x24)
                  sd x13, 104(x24)
                  sd x14, 112(x24)
                  sd x15, 120(x24)
                  sd x16, 128(x24)
                  sd x17, 136(x24)
                  sd x18, 144(x24)
                  sd x19, 152(x24)
                  sd x20, 160(x24)
                  sd x21, 168(x24)
                  sd x22, 176(x24)
                  sd x23, 184(x24)
                  sd x24, 192(x24)
                  sd x25, 200(x24)
                  sd x26, 208(x24)
                  sd x27, 216(x24)
                  sd x28, 224(x24)
                  sd x29, 232(x24)
                  sd x30, 240(x24)
                  sd x31, 248(x24)
                  la x4, write_tohost
                  jalr x0, x4, 0

instr_fault_handler:
                  add x31, x27, zero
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
                  add x27, x31, zero
                  ld  x31, (x27)
                  addi x27, x27, 4
                  mret

load_fault_handler:
                  add x31, x27, zero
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
                  add x27, x31, zero
                  ld  x31, (x27)
                  addi x27, x27, 4
                  mret

store_fault_handler:
                  add x31, x27, zero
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
                  add x27, x31, zero
                  ld  x31, (x27)
                  addi x27, x27, 4
                  mret

ebreak_handler:   
                  csrr  x24, 0x341
                  addi  x24, x24, 4
                  csrw  0x341, x24
                  add x31, x27, zero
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
                  add x27, x31, zero
                  ld  x31, (x27)
                  addi x27, x27, 4
                  mret

illegal_instr_handler:
                  csrr  x24, 0x341
                  addi  x24, x24, 4
                  csrw  0x341, x24
                  add x31, x27, zero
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
                  add x27, x31, zero
                  ld  x31, (x27)
                  addi x27, x27, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x24, 0x300 # MSTATUS;
                  csrr  x24, 0x304 # MIE;
                  csrr  x24, 0x344 # MIP;
                  csrrc x24, 0x344, x24 # MIP;
                  add x31, x27, zero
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
                  add x27, x31, zero
                  ld  x31, (x27)
                  addi x27, x27, 4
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
